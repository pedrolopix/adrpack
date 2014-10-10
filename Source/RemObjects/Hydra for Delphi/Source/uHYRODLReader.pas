unit uHYRODLReader;

{$I RemObjects.inc}
{.$DEFINE DEBUGMODE_MERGERODL}
interface

uses
  Windows, Classes, uHYModuleManager, uRODL, uROClient;

const
  CRLF = #13#10;

  sect_Services = 0;
  sect_Structs = 1;
  sect_Enums = 2;
  sect_Arrays = 3;
  sect_Exceptions = 4;

  RODLSections: array[0..4] of string = (
    'Services',
    'Structs',
    'Enums',
    'Arrays',
    'Exceptions');

  RODLLibraryNodeName = 'Library';

type
  { THYRODLReader }
  THYRODLReader = class(TROCustomRODLReader)
  private
    fModuleManager: THYModuleManager;
    fXSLDocument: TStringList;
    fHydraMainInstance: THandle;

    procedure SetModuleManager(const Value: THYModuleManager);
   // procedure InvalidRODL;
    function GetXSLDocument: TStrings;
    procedure SetXSLDocument(const Value: TStrings);

  protected
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;
    procedure DoReadRODLResource(aStream: TStream); override;

  public
    constructor Create(aOwner: TComponent); override;
    destructor Destroy; override;

    { Methods to read RODLs from the current process or DLLs }
    function ReadFullRODL: string; overload;
    function ReadMainRODL: string; overload;
    function ReadModuleRODL(aModuleHandle: cardinal): string; overload;

    procedure ReadFullRODL(out aLibrary: TRODLLibrary); overload;
    procedure ReadMainRODL(out aLibrary: TRODLLibrary); overload;
    procedure ReadModuleRODL(aModuleHandle: cardinal; out aLibrary: TRODLLibrary); overload;

    { Conversion and parsing }
    function RODLStringToLibrary(const aRODL: string): TRODLLibrary;

    function CreateEmptyRODL(const aLibraryName: string = ''; const aLibraryDescription: string = ''): string;

    procedure MergeRODLs(var MainRODL: string; const SubRODLs: array of string);
   // function ExtractRODLSection(const SourceRODL: string; SectionID: integer): string;
   // procedure InsertRODLSection(var MainRODL: string; const Section: string; SectionID: integer);

    { XSL support }
    function Transform(const aRODL, anXSLDocument: string): string; overload;
    function Transform(const aRODL: string): string; overload;
                
    property HydraMainInstance: THandle read fHydraMainInstance write fHydraMainInstance; 

  published
    property ModuleManager: THYModuleManager read fModuleManager write SetModuleManager;
    property XSLDocument: TStrings read GetXSLDocument write SetXSLDocument;

  end;

implementation

uses uRORes, uHYRes, uHYConsts, Forms, SysUtils, uROXMLIntf, uRODLToXML;

{ THYRODLReader }
constructor THYRODLReader.Create(aOwner: TComponent);
begin
  inherited;
  fXSLDocument := TStringList.Create;
end;

destructor THYRODLReader.Destroy;
begin
  fXSLDocument.Free;
  inherited;
end;

procedure THYRODLReader.Notification(AComponent: TComponent;
  Operation: TOperation);
begin
  inherited;

  if (Operation=opRemove) and (AComponent=fModuleManager)
    then fModuleManager := NIL;
end;

procedure THYRODLReader.SetModuleManager(const Value: THYModuleManager);
begin
  fModuleManager := Value;
  if (fModuleManager<>NIL)
    then fModuleManager.FreeNotification(Self);
end;
(*
procedure THYRODLReader.InvalidRODL;
begin
  raise EHYException.Create(err_InvalidRODLFormat);
end;

function THYRODLReader.ExtractRODLSection(const SourceRODL: string; SectionID: integer): string;
var startpos, endpos: integer;
begin
  result := '';
  startpos := Pos(RODLSections[SectionID], SourceRODL);
  if (startpos=0) then InvalidRODL; // All sections should be there!!!
  startpos := startpos+Length(RODLSections[SectionID])+1;

  endpos := Pos('</'+RODLSections[SectionID], SourceRODL);
  if (endpos=0) then InvalidRODL; // All sections should be terminated by another tag like </XXX>!!

  result := Trim(Copy(SourceRODL, startpos, endpos-startpos));
end;

procedure THYRODLReader.InsertRODLSection(var MainRODL: string; const Section: string; SectionID: integer);
var insertpos: integer;
begin
  insertpos := Pos('</'+RODLSections[SectionID], MainRODL);
  if (insertpos<2) then InvalidRODL;

  Insert(Section, MainRODL, insertpos);
end;
*)

procedure THYRODLReader.MergeRODLs(var MainRODL: string; const SubRODLs: array of string);

  function AddNode(ARootNode, ANode: IXMLNode): IXMLNode;
  var
    i: integer;
  begin
    if (ANode.Name = '#text') and (ANode.LocalName = '') then begin
      Result := nil;
      Exit;
    end;
    try
      Result := ARootNode.Add(ANode.Name);
      for i := 0 to ANode.AttributeCount - 1 do
        Result.AddAttribute(ANode.Attributes[i].Name, ANode.Attributes[i].Value);
      for i := 0 to ANode.ChildrenCount - 1 do
        AddNode(Result, ANode.Children[i]);
    except
      Result := nil;
    end;
  end;

  procedure ReadNode(AMainRootNode, ARootNode: IXMLNode; s_NodeItems, s_NodeItem: widestring{$IFDEF DEBUGMODE_MERGERODL}; AErrorNode, ADuplicateNode: IXMLNode{$ENDIF});
  const
    s_NodeName = 'Name';
    s_NodeUID = 'UID';
  var
    MainSectionNode, SectionNode: IXMLNode;
    MainList, List: IXMLNodeList;
    i, j: integer;
    nodeName: string;
    Node: IXMLNode;
  begin
    MainSectionNode := AMainRootNode.GetNodeByName(s_NodeItems);
    if MainSectionNode = nil then MainSectionNode := AMainRootNode.Add(s_NodeItems);
    SectionNode := ARootNode.GetNodeByName(s_NodeItems);
    if Assigned(SectionNode) then begin
      List := SectionNode.GetNodesByName(s_NodeItem);
      if Assigned(List) then begin
        for i := 0 to (List.Count - 1) do begin
          nodeName := List.Nodes[i].GetAttributeValue(s_NodeName, '');
          if (nodeName = '') then begin
{$IFDEF DEBUGMODE_MERGERODL}
            if AErrorNode <> nil then
              Node := AddNode(AErrorNode.Add(s_NodeItems), List.Nodes[i]);
            if Node <> nil then Node.AddAttribute('Merge_Error', s_NodeName + ' = ''''');
{$ENDIF}
          end
          else begin
            node := nil;
            MainList := MainSectionNode.GetNodesByName(s_NodeItem);
            for j := 0 to MainList.Count - 1 do
              if MainList.Nodes[j].GetAttributeValue(s_NodeName, '') = nodeName then begin
                Node := MainList.Nodes[j];
                Break;
              end;
            if Node = nil then
              AddNode(MainSectionNode, List.Nodes[i])
            else begin
{$IFDEF DEBUGMODE_MERGERODL}
              if (Node.GetAttributeValue(s_NodeUID, s_NodeUID) = List.Nodes[i].GetAttributeValue(s_NodeUID, s_NodeUID)) then begin

                if Node.ChildrenCount = List.Nodes[i].ChildrenCount then begin
                  if ADuplicateNode <> nil then
                    AddNode(ADuplicateNode.Add(s_NodeItems), List.Nodes[i]);
                end
                else if AErrorNode <> nil then begin
                  Node := AddNode(AErrorNode.Add(s_NodeItems), List.Nodes[i]);
                  if Node <> nil then
                    Node.AddAttribute('Merge_Error', 'count of children is differ');
                end;
              end
              else if AErrorNode <> nil then begin
                Node := AddNode(AErrorNode.Add(s_NodeItems), List.Nodes[i]);
                if Node <> nil then
                  Node.AddAttribute('Merge_Error', 'item with different UID is exist');
              end;
{$ENDIF}
            end;
          end;
        end;
      end;
    end;
  end;

var
  i: integer;
  MainXMLDocument, XMLDocument: IXMLDocument;
  MainRootXMLNode, RootXMLNode: IXMLNode;
{$IFDEF DEBUGMODE_MERGERODL}
  ErrorNode, DuplicateNode: IXMLNode;
{$ENDIF}
begin
  if (MainRODL = '') then
    MainRODL := CreateEmptyRODL();

  MainRODL := StringReplace(MainRoDl, '>' + sLineBreak + '<', '><', [rfReplaceAll]);

  MainXMLDocument := NewROXmlDocument;
  MainXMLDocument.New;
  MainXMLDocument.XML := MainRODL;
  MainRootXMLNode := MainXMLDocument.DocumentNode;
{$IFDEF DEBUGMODE_MERGERODL}
  ErrorNode := MainRootXMLNode.Add('Errors');
  DuplicateNode := MainRootXMLNode.Add('Duplicate');
{$ENDIF DEBUGMODE_MERGERODL}
  for i := 0 to High(SubRODLs) do begin
    if (Trim(SubRODLs[i]) = '') then Continue;
    XMLDocument := NewROXmlDocument;
    XMLDocument.New;
    XMLDocument.XML := StringReplace(SubRODLs[i], '>' + sLineBreak + '<', '><', [rfReplaceAll]);
    RootXMLNode := XMLDocument.GetDocumentNode;
    ReadNode(MainRootXMLNode, RootXMLNode, 'Structs', 'Struct'{$IFDEF DEBUGMODE_MERGERODL}, ErrorNode, DuplicateNode{$ENDIF});
    ReadNode(MainRootXMLNode, RootXMLNode, 'Services', 'Service'{$IFDEF DEBUGMODE_MERGERODL}, ErrorNode, DuplicateNode{$ENDIF});
    ReadNode(MainRootXMLNode, RootXMLNode, 'Enums', 'Enum'{$IFDEF DEBUGMODE_MERGERODL}, ErrorNode, DuplicateNode{$ENDIF});
    ReadNode(MainRootXMLNode, RootXMLNode, 'Arrays', 'Array'{$IFDEF DEBUGMODE_MERGERODL}, ErrorNode, DuplicateNode{$ENDIF});
    ReadNode(MainRootXMLNode, RootXMLNode, 'Exceptions', 'Exception'{$IFDEF DEBUGMODE_MERGERODL}, ErrorNode, DuplicateNode{$ENDIF});
    ReadNode(MainRootXMLNode, RootXMLNode, 'Uses', 'Use'{$IFDEF DEBUGMODE_MERGERODL}, ErrorNode, DuplicateNode{$ENDIF});
    ReadNode(MainRootXMLNode, RootXMLNode, 'EventSinks', 'EventSink'{$IFDEF DEBUGMODE_MERGERODL}, ErrorNode, DuplicateNode{$ENDIF});
    ReadNode(MainRootXMLNode, RootXMLNode, 'CallbackSinks', 'CallbackSink'{$IFDEF DEBUGMODE_MERGERODL}, ErrorNode, DuplicateNode{$ENDIF});
  end;
  MainRODL := MainXMLDocument.XML;
end;

function THYRODLReader.ReadModuleRODL(aModuleHandle: cardinal): string;
var rs: TResourceStream;
    x: integer;
begin
  result := '';
  if FindResource(aModuleHandle, res_RODLFile, RT_RCDATA)<>0 then begin
    rs := TResourceStream.Create(aModuleHandle, res_RODLFile, RT_RCDATA);
    try
      rs.Position := 0;
      SetLength(result, rs.Size);
      if (rs.Size>0) then begin
        rs.Read(result[1], rs.Size);

        // Adjusts the "Exceptions" part which is not currently being added by the SB!!! Marc should fix that
        if (Pos(RODLSections[sect_Exceptions], result)=0) then begin
          x := Pos('</'+RODLLibraryNodeName+'>', result);
          Insert('<'+RODLSections[sect_Exceptions]+'></'+RODLSections[sect_Exceptions]+'>', result, x);
        end;
      end;
    finally
      rs.Free;
    end;
  end;
end;

function THYRODLReader.ReadMainRODL: string;
var
  modulehandle: cardinal;
begin
  result := '';

  if HydraMainInstance <> 0 then
    modulehandle := HydraMainInstance
  else
    modulehandle := GetModuleHandle(PChar(Application.ExeName));

  result := ReadModuleRODL(modulehandle);
end;

function THYRODLReader.CreateEmptyRODL(const aLibraryName,
  aLibraryDescription: string): string;
var libid: TGUID;
    libname: string;
    i: integer;
begin
  CreateGUID(libid);
  libname := Trim(aLibraryName);
  if (libname='')
    then libname := ChangeFileExt(ExtractFileName(Application.ExeName), '');

  result := Format('<Library Name="%s" UID="%s" Documentation="%s">', [libname, GUIDToString(libid), aLibraryDescription])+CRLF;

  for i := 0 to High(RODLSections) do
    result := result+'  <'+RODLSections[i]+'>'+CRLF+'  </'+RODLSections[i]+'>'+CRLF;

  result := result+'</Library>';
end;

procedure THYRODLReader.DoReadRODLResource(aStream: TStream);
var i: Integer;
    module: THYModule;
    fullrodl,
    currrodl: string;
begin
  fullrodl := ReadMainRODL;
  if (Trim(fullrodl)='')
    then fullrodl := CreateEmptyRODL;

  if (fModuleManager<>NIL) then begin
    // Processes every Hydra module that has been loaded
    for i:= 0 to fModuleManager.ModuleCount-1 do begin
      module := fModuleManager.Modules[i];
      currrodl := ReadModuleRODL(module.Handle);

      MergeRODLs(fullrodl, [currrodl]);
    end;
  end;

  // Returns the merged RODL
  if (Length(fullrodl)>0)
    then aStream.Write(fullrodl[1], Length(fullrodl));
end;

function THYRODLReader.RODLStringToLibrary(const aRODL: string): TRODLLibrary;
var stream: TStringStream;
    conv: TXMLToRODL;
begin
  stream := TStringStream.Create(aRODL);
  conv := TXMLToRODL.Create;
  try
    result := conv.ReadFromString(aRODL)
  finally
    stream.Free;
    conv.Free;
  end;
end;

procedure THYRODLReader.ReadMainRODL(out aLibrary: TRODLLibrary);
begin
  aLibrary := RODLStringToLibrary(ReadMainRODL);
end;

procedure THYRODLReader.ReadModuleRODL(aModuleHandle: cardinal;
  out aLibrary: TRODLLibrary);
begin
  aLibrary := RODLStringToLibrary(ReadModuleRODL(aModuleHandle));
end;

function THYRODLReader.ReadFullRODL: string;
var ss: TStringStream;
begin
  ss := TStringStream.Create('');
  try
    ReadRODLResource(ss);
    result := ss.DataString;
  finally
    ss.Free;
  end;
end;

procedure THYRODLReader.ReadFullRODL(out aLibrary: TRODLLibrary);
begin
  aLibrary := RODLStringToLibrary(ReadFullRODL);
end;

function THYRODLReader.Transform(const aRODL, anXSLDocument: string): string;
var xmldoc: IXMLDocument;
begin
  xmldoc := NewROXmlDocument;
  xmldoc.New('RODL');
  xmldoc.XML := aRODL;
  result := xmldoc.Transform(anXSLDocument);
end;

function THYRODLReader.GetXSLDocument: TStrings;
begin
  result := fXSLDocument
end;

procedure THYRODLReader.SetXSLDocument(const Value: TStrings);
begin
  fXSLDocument.Assign(Value);
end;

function THYRODLReader.Transform(const aRODL: string): string;
begin
  result := Transform(aRODL, fXSLDocument.Text)
end;

end.
