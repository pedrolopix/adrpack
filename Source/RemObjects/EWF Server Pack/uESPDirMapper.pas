unit uESPDirMapper;

{----------------------------------------------------------------------------}
{ RemObjects EWF Server Pack 2.0 - Core Library
{
{ compiler: Delphi 6 and up
{ platform: Win32
{
{ (c)opyright RemObjects Software. All rights reserved.
{
{ Using this code requires a valid license of RemObjects EWF Server Pack 2.0
{ which can be obtained at http://www.remobjects.com.
{----------------------------------------------------------------------------}

{$INCLUDE EWFServerPack.inc}

interface

uses
  Windows,
  SysUtils,
  Messages,
  Classes,
  Graphics,
  Controls,
  Forms,
  Dialogs,
  Menus,
  StdCtrls,
  ExtCtrls,
  uESPConsts;

const
  cRecordLimitForKBDisplay = 1000;

resourcestring
  rsBytes = 'Bytes';
  rsKBytes = 'KB';
  rsDirectory = '[Directory]';

type
  TESPDirMapper = class;
  TDirMapps = class;

  TDirMapp = class(TCollectionItem)
  private
    FLocalDir: string;
    FRemoteDir: string;
    FShowSubDirs: boolean;
    FAllowDownload: boolean;
    function GetCollection: TDirMapps;
    procedure SetCollection(const Value: TDirMapps); reintroduce;
    procedure SetLocalDir(const Value: string);
    procedure SetRemoteDir(const Value: string);
    procedure SetShowSubDirs(const Value: boolean);
    procedure SetAllowDownload(const Value: boolean);
  protected
    function GetDisplayName: string; override;
  public
    constructor Create(Collection: TCollection); override;
    procedure Assign(Source: TPersistent); override;
    property Collection: TDirMapps read GetCollection write SetCollection;
  published
    property LocalDir: string read FLocalDir write SetLocalDir;
    property RemoteDir: string read FRemoteDir write SetRemoteDir;
    property ShowSubDirs: boolean read FShowSubDirs write SetShowSubDirs;
    property AllowDownload: boolean read FAllowDownload write SetAllowDownload;
  end; { TDirMapp }

  TDirMapps = class(TCollection)
  private
    fESPDirMapper: TESPDirMapper;
    function GetItem(Index: Integer): TDirMapp;
    procedure SetItem(Index: Integer; const Value: TDirMapp);
  protected
    function GetOwner: TPersistent; override;
    procedure Update(Item: TCollectionItem); override;
  public
    constructor Create(AOwner: TESPDirMapper);
    function Add: TDirMapp;
    function FindItemID(ID: Integer): TDirMapp;
    function Insert(Index: Integer): TDirMapp;
    property Items[Index: Integer]: TDirMapp read GetItem write SetItem; default;
    function Owner: TESPDirMapper; reintroduce;
  published
  end; { TDirMapps }

  TESPDirMapper = class(TComponent)
  private
    FDirectoryImage: string;
    FFileImage: string;
    FFiles: TList;
    FDirMapps: TDirMapps;
    procedure SetDirMapps(const Value: TDirMapps);
  protected
    function GetFiles: TList; virtual;
    procedure SetFiles(newValue: TList); virtual;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    function DirIsMapped(aRemoteDir: string; var aRootDir: string;
      var ReadSubDirs, AllowDownload: boolean): boolean;
    function RemoteDirToLocalDir(aRemoteDir: string): string;
    function LoadData(DirPath: string; ReadSubDirs: boolean): boolean;
    function GetDisplayText(ARecordHandle: integer; AColumnHandle: integer): string;
    property Files: TList read GetFiles write SetFiles;
  published
    property DirMapps: TDirMapps read FDirMapps write SetDirMapps;
    property DirectoryImage: string read FDirectoryImage write FDirectoryImage; { Published }
    property FileImage: string read FFileImage write FFileImage; { Published }
  end; { TESPDirMapper }

  //Structure 4 File records
  PFileSourceRecord = ^TFileSourceRecord;
  TFileSourceRecord = record
    Time: Integer;
    Size: Integer;
    Attr: Integer;
    Name: TFileName;
  end;

implementation

destructor TESPDirMapper.Destroy;
begin
  FFiles.Free;
  inherited Destroy;
end; { Destroy }

constructor TESPDirMapper.Create(AOwner: TComponent);
{ Creates an object of type TESPDirMapper, and initializes properties. }
begin
  inherited Create(AOwner);
  FFiles := TList.Create;
  FDirMapps := TDirMapps.create(self);
end; { Create }

{ TDirMapp }

procedure TDirMapp.Assign(Source: TPersistent);
begin
  if Source is TDirMapp then begin
    // Copy properties here
    FLocalDir := TDirMapp(Source).LocalDir;
    FRemoteDir := TDirMapp(Source).RemoteDir;
    FShowSubDirs := TDirMapp(Source).ShowSubDirs;
    Changed(False);
  end
  else
    inherited Assign(Source);
end;

constructor TDirMapp.Create(Collection: TCollection);
begin
  inherited;

end;

function TDirMapp.GetCollection: TDirMapps;
begin
  result := TDirMapps(inherited Collection);
end;

function TDirMapp.GetDisplayName: string;
begin
  result := '"' + FRemoteDir + '" -> "' + FLocalDir + '"';
end;

procedure TDirMapp.SetAllowDownload(const Value: boolean);
begin
  if Value <> AllowDownload then begin
    FAllowDownload := Value;
    Changed(False);
  end;
end;

procedure TDirMapp.SetCollection(const Value: TDirMapps);
begin
  inherited Collection := Value;
end;

procedure TDirMapp.SetLocalDir(const Value: string);
begin
  if Value <> LocalDir then begin
    FLocalDir := Value;
    Changed(False);

    if (FRemoteDir = '') then FRemoteDir := ExtractFileName(FLocalDir);
  end;
end;

procedure TDirMapp.SetRemoteDir(const Value: string);
begin
  if Value <> RemoteDir then begin
    FRemoteDir := Value;
    Changed(False);
  end;
end;

procedure TDirMapp.SetShowSubDirs(const Value: boolean);
begin
  if Value <> ShowSubDirs then begin
    FShowSubDirs := Value;
    Changed(False);
  end;
end;

{ TDirMapps }

function TDirMapps.Add: TDirMapp;
begin
  result := TDirMapp(inherited Add);
end;

constructor TDirMapps.Create(AOwner: TESPDirMapper);
begin
  inherited Create(TDirMapp);
  fESPDirMapper := AOwner;
end;

function TDirMapps.FindItemID(ID: Integer): TDirMapp;
begin
  result := TDirMapp(inherited FindItemID(ID));
end;

function TDirMapps.GetItem(Index: Integer): TDirMapp;
begin
  result := TDirMapp(inherited Items[Index]);
end;

function TDirMapps.GetOwner: TPersistent;
begin
  result := fESPDirMapper;
end;

function TDirMapps.Insert(Index: Integer): TDirMapp;
begin
  result := TDirMapp(inherited Insert(Index));
end;

function TDirMapps.Owner: TESPDirMapper;
var
  AOwner: TPersistent;
begin
  AOwner := inherited Owner;
  if AOwner is TESPDirMapper then
    result := TESPDirMapper(AOwner)
  else
    result := nil;
end;

procedure TDirMapps.SetItem(Index: Integer; const Value: TDirMapp);
begin
  inherited Items[Index] := Value;
end;

procedure TDirMapps.Update(Item: TCollectionItem);
begin
  inherited;

end;

{TESPDirMapper}

function TESPDirMapper.GetDisplayText(ARecordHandle,
  AColumnHandle: integer): string;
var
  ADateTime: TDateTime;
  ARecord: PFileSourceRecord;
begin
  result := '';
  if FFiles.Count > ARecordHandle then begin
    ARecord := PFileSourceRecord(FFiles[Integer(ARecordHandle)]);
    case AColumnHandle of
      1: Result := ARecord^.Name;
      2: begin
          if ARecord^.Attr and faDirectory = faDirectory then
            Result := rsDirectory
          else begin
            if ARecord^.Size < cRecordLimitForKBDisplay then
              Result := IntToStr(ARecord^.Size) + rsBytes
            else
              Result := IntToStr(ARecord^.Size div cRecordLimitForKBDisplay) + rsKBytes;
          end;
        end;
      3: begin
          ADateTime := FileDateToDateTime(ARecord^.Time);
          Result := DateToStr(ADateTime);
        end;
    end;
  end;
end;

function TESPDirMapper.LoadData(DirPath: string; ReadSubDirs: boolean): boolean;
var
  ASearchRec: TSearchRec;
  ARes: Integer;

  procedure AddFile;
  var
    ARecord: PFileSourceRecord;
  begin
    ARecord := new(PFileSourceRecord);
    FFiles.Add(ARecord);
    ARecord.Name := ASearchRec.Name;
    ARecord.Attr := ASearchRec.Attr;
    ARecord.Time := ASearchRec.Time;
    ARecord.Size := ASearchRec.Size;
  end;
begin
  result := false;
  FFiles.Clear;
  if (DirPath <> '') and (DirectoryExists(DirPath)) then begin
    if ReadSubDirs then {//read all directories first} begin
      ARes := FindFirst(DirPath + '\*.', faDirectory, ASearchRec);
      while ARes = 0 do begin
        AddFile;
        ARes := FindNext(ASearchRec);
      end;
      FindClose(ASearchRec);
    end;

    //read files only
    ARes := FindFirst(DirPath + '\*.*',
      faAnyFile and not faHidden and not faDirectory, ASearchRec);
    while ARes = 0 do begin
      AddFile;
      ARes := FindNext(ASearchRec);
    end;
    FindClose(ASearchRec);

    if FFiles.Count = 0 then begin
      ASearchRec.Name := '..';
      ASearchRec.Attr := faDirectory;
      ASearchRec.Time := 0;
      ASearchRec.Size := 0;
    end;
    result := true;
  end;
end;

function TESPDirMapper.DirIsMapped(aRemoteDir: string; var aRootDir: string;
  var ReadSubDirs, AllowDownload: boolean): boolean;
var
  I: Integer;
begin
  result := false;

  for I := 0 to FDirMapps.Count - 1 do {// Iterate} begin
    if SameText(FDirMapps.Items[i].RemoteDir,
      Copy(aRemoteDir, 1, Length(FDirMapps.Items[i].RemoteDir))) then begin
      aRootDir := FDirMapps.Items[i].RemoteDir;
      ReadSubDirs := FDirMapps.Items[i].ShowSubDirs;
      AllowDownload := FDirMapps.Items[i].AllowDownload;

      if (FDirMapps.Items[i].ShowSubDirs) or
        (Length(aRemoteDir) = Length(FDirMapps.Items[i].RemoteDir)) then
        result := true
    end;
  end; // for
end;

procedure TESPDirMapper.SetDirMapps(const Value: TDirMapps);
begin
  FDirMapps := Value;
end;

function TESPDirMapper.GetFiles: TList;
begin
  { ToDo: Add query/calculation code here and/or modify result below. }
  GetFiles := FFiles;
end;

procedure TESPDirMapper.SetFiles(newValue: TList);
begin
  if FFiles <> newValue then begin
    FFiles := newValue;
    { ToDo: Add display update code here if needed. }
  end;
end;

function TESPDirMapper.RemoteDirToLocalDir(aRemoteDir: string): string;
var
  I: Integer;
begin
  result := '';

  for I := 0 to FDirMapps.Count - 1 do // Iterate
    if SameText(FDirMapps.Items[i].RemoteDir,
      Copy(aRemoteDir, 1, Length(FDirMapps.Items[i].RemoteDir))) then begin
      if Length(aRemoteDir) = Length(FDirMapps.Items[i].RemoteDir) then
        result := FDirMapps.Items[i].LocalDir
      else begin
        aRemoteDir := StringReplace(aRemoteDir, '/', '\', [rfReplaceAll]);
        result := ExcludeTrailingPathDelimiter(FDirMapps.Items[i].LocalDir) +
          Copy(aRemoteDir, Length(FDirMapps.Items[i].RemoteDir) + 1,
          Length(aRemoteDir));
      end;
    end; // for
end;

initialization
finalization
end.

