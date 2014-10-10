unit uROTypes;

{----------------------------------------------------------------------------}
{ RemObjects SDK Library - Core Library                                      }
{                                                                            }
{ compiler: Delphi 5 and up, Kylix 2 and up                                  }
{ platform: Win32, Linux                                                     }
{                                                                            }
{ (c)opyright RemObjects Software. all rights reserved.                      }
{                                                                            }
{ Using this code requires a valid license of the RemObjects SDK             }
{ which can be obtained at http://www.remobjects.com.                        }
{----------------------------------------------------------------------------}

{$I RemObjects.inc}

interface

uses
  Classes, TypInfo, 
  uRODL, uROClasses, SysUtils;

// begin from uROClasses
const
  rtInteger = uROClasses.rtInteger deprecated;
  rtDateTime = uROClasses.rtDateTime deprecated;
  rtDouble = uROClasses.rtDouble deprecated;
  rtCurrency = uROClasses.rtCurrency deprecated;
  rtWidestring = uROClasses.rtWidestring deprecated;
  rtString = uROClasses.rtString deprecated;
  rtInt64 = uROClasses.rtInt64 deprecated;
  rtBoolean = uROClasses.rtBoolean deprecated;
  rtVariant = uROClasses.rtVariant deprecated;
  rtBinary = uROClasses.rtBinary deprecated;
  rtXML = uROClasses.rtXML deprecated;
  rtGuid = uROClasses.rtGuid deprecated;
  rtDecimal = uROClasses.rtDecimal deprecated;
  rtUTF8String = uROClasses.rtUTF8String deprecated;
  rtXsDateTime = uROClasses.rtXsDateTime deprecated;
  rtUserDefined = uROClasses.rtUserDefined deprecated;

var
  DataTypeNames: DataTypeNames_Array deprecated; //uROClasses.DataTypeNames;
  DataTypeRemapping :DataTypeRemapping_Array deprecated;// uROClasses.DataTypeRemapping;

type
  TRODataType = uROClasses.TRODataType;
  TRODataTypeMapping = uROClasses.TRODataTypeMapping;
// end from uROClasses

type
     {$IFNDEF UNICODE}
     UnicodeString = WideString;
     {$ENDIF}

     // Utf8String is already defined in system.pas and declared as "Utf8String = string;" in d6-bds2007 and as  "Utf8String = AnsiString;" in tiburon
     {$IFDEF CBUILDER}
     Utf8String = UTF8String;
     {$ENDIF}
     Guid = type string;
     TGuidString = Guid;
     Decimal = type Variant;
     TDecimalVariant = Decimal;

const
      SimpleTypes = tkProperties;

      PasFlagNames : array[TRODLParamFlag] of string =
        ('const', 'out', 'var', 'result');

      BoolStr : array[boolean] of string = ('false','true');

type { Forwards }
     TROComplexType = class;
     TROComplexTypeClass = class of TROComplexType;

     { TROComplexType }
     //TROComplexType = class(TPersistent)
     TROComplexType = class(TCollectionItem)
     private
       fFieldCount : integer;
       fFieldList : PPropList;

       function GetFieldCount: integer;
       function GetFieldInfo(Index: integer): PTypeInfo;
       function GetFieldName(Index: integer): string;
       function GetContentAsXml: String;
       function GetContentAsStrings: TStrings;
       function GetContentAsString: String;

     protected
       procedure FreeInternalProperties; virtual;

     public
       constructor Create; reintroduce; overload; virtual;
       constructor Create(aCollection : TCollection); overload; override;
       procedure ReadComplex(ASerializer: TObject); virtual;
       procedure WriteComplex(ASerializer: TObject); virtual;

       destructor Destroy; override;

       procedure GetFieldNames(aList : TStrings);

       procedure SetFieldValue(const aFieldName : string; const aValue : Variant);
       function GetFieldValue(const aFieldName : string) : Variant;

       procedure SmartAssign(Source : TPersistent; TypeKinds: TTypeKinds = SimpleTypes);

       procedure AssignTo(iDest:TPersistent); override;
       procedure Assign(iSource:TPersistent); override;

       class function GetAttributeCount: Integer; virtual;
       class function GetAttributeName(aIndex: Integer): string; virtual;
       class function GetAttributeValue(aIndex: Integer): string; virtual;

       function Clone:TROComplexType;

       property FieldName[Index : integer] : string read GetFieldName;
       property FieldInfo[Index : integer] : PTypeInfo read GetFieldInfo;
       property FieldCount : integer read GetFieldCount;
       property ContentAsXml : String read GetContentAsXml;
       property ContentAsString : String read GetContentAsString;
     end;

     { TROArray }
     TROArray = class(TROComplexType)
     private
       function GetContentAsXml(): String;
       function GetContentAsStrings(): TStrings;

     protected
       function GetCount : integer; virtual; abstract;

     public
       destructor Destroy; override;
       class function GetItemType : PTypeInfo; virtual; {$IFNDEF DELPHI10UP}abstract;{$ENDIF}
       class function GetItemClass : TClass; virtual;
       class function GetItemSize : integer; virtual; {$IFNDEF DELPHI10UP}abstract;{$ENDIF}
       function GetItemRef(Index : integer) : pointer; virtual; abstract;
       procedure SetItemRef(Index: integer; Ref : pointer); virtual;
       procedure Resize(ElementCount : integer); virtual; abstract;
       procedure ReadComplex(ASerializer: TObject); override;
       procedure WriteComplex(ASerializer: TObject); override;
       procedure Delete(Index : integer); virtual; abstract;
       procedure Clear; virtual; abstract;
       function Clone: TROArray;

       function Search(const aPropertyName : string;
                       const aPropertyValue : Variant;
                       StartFrom : integer = 0;
                       Options : TROSearchOptions = [soIgnoreCase]) : TCollectionItem;
       function GetIndex(const aPropertyName : string;
                         const aPropertyValue : Variant;
                         StartFrom : integer = 0;
                         Options : TROSearchOptions = [soIgnoreCase]) : integer; virtual;

       property Count : integer read GetCount;
       property ContentAsXml: String read GetContentAsXml;
     end;
     TROArrayClass = class of TROArray;


     Binary = uROClasses.TROBinaryMemoryStream; { Alias for the TMemoryStream type }
     TROBinaryMemoryStream = uROClasses.TROBinaryMemoryStream;
     BinaryClass = class of Binary;

     {$IFDEF DELPHI10UP}
     EROAbstractMethodCalled = class(EROException);
     {$ENDIF}
    { XsDateTime }
    XsDateTime = class(TROComplexType)
    private
      fDateTime: TDateTime;
      fTimeZoneOffset: Integer;
      function GetWriteTimeZone: Boolean;
      procedure SetWriteTimeZone(const Value: Boolean);
    public
      procedure Assign(iSource: TPersistent); override;
      procedure ReadComplex(ASerializer: TObject); override;
      procedure WriteComplex(ASerializer: TObject); override;
      property WriteTimeZone: Boolean read GetWriteTimeZone write SetWriteTimeZone;

      constructor Create(aDateTime: TDateTime = 0; aTimeZone: Integer = MaxInt);
      {$IFDEF MSWINDOWS}
      function AsLocalDateTime: TDateTime;
      function AsUTCDateTime: TDateTime;
      {$ENDIF}
    published
      property DateTime:TDateTime read fDateTime write fDateTime;
      property TimeZoneOffset:Integer read fTimeZoneOffset write fTimeZoneOffset;
    end;

{$WARN SYMBOL_DEPRECATED OFF}
function StrToDataType(const aString : string) : TRODataType; deprecated;
{$WARN SYMBOL_DEPRECATED ON}
procedure SmartAssign(aSource, aDestination : TPersistent; TypeKinds: TTypeKinds = SimpleTypes);

function IsSimpleType(const aTypeName:string; aLibrary:TRODLLibrary):boolean;

function IsStruct(var aTypeName : string; aLibrary : TRODLLibrary) : boolean;
function IsArray(var aTypeName : string; aLibrary : TRODLLibrary) : boolean; overload;
function IsArray(var aTypeName : string; aLibrary : TRODLLibrary; out oElementType:string) : boolean; overload;
function IsEnum(var aTypeName : string; aLibrary : TRODLLibrary) : boolean;

function IsImplementedAsClass(const aTypeName : string; aLibrary : TRODLLibrary) : boolean;
function IsUserDefinedType(var aTypeName:string; aLibrary:TRODLLibrary):boolean;

function GetFullyQualifiedTypeName(const aTypeName:string; aLibrary:TRODLLibrary; const iDefault:string):string;

function IsInputFlag(Flag : TRODLParamFlag) : boolean;
function IsOutputFlag(Flag : TRODLParamFlag) : boolean;

procedure RegisterROClass(aComplexTypeClass : TROComplexTypeClass);
procedure UnregisterROClass(aComplexTypeClass : TROComplexTypeClass);
function FindROClass(const aClassName: string):  TROComplexTypeClass;
function FindROArray(const anItemClassName: string):  TROArrayClass;
function GetComplexTypes: TList;
{$IFDEF MSWINDOWS}
function GetUTCOffset: Integer;
function LocalDateTimeToUtc(dt: TDateTime): TDateTime;
function UtcDateTimeToLocal(dt: TDateTime): TDateTime;
{$ENDIF}
implementation

uses
  {$IFDEF MSWINDOWS}Windows, {$ENDIF}
  {$IFDEF REMOBJECTS_TRIAL}
  Forms, Dialogs,
  {$ENDIF REMOBJECTS_TRIAL}
  Variants, uRORes, uROSerializer;

var _ComplexTypes : TList;

procedure RegisterROClass(aComplexTypeClass : TROComplexTypeClass);
var clsname: string;
begin
  with _ComplexTypes do
    while (IndexOf(aComplexTypeClass)=-1) do begin
      clsname := aComplexTypeClass.ClassName;

      if GetClass(clsname) <> nil then
        RaiseError(err_ClassAlreadyRegistered, [clsname]);

      Add(aComplexTypeClass);
    end;
end;

procedure UnregisterROClass(aComplexTypeClass : TROComplexTypeClass);
begin
  _ComplexTypes.Remove(aComplexTypeClass);
end;

function FindROClass(const aClassName: string): TROComplexTypeClass;
var i: Integer;
begin
  result := NIL;

  with _ComplexTypes do
    for i := 0 to (Count-1) do begin
      if (CompareText(TClass(Items[i]).ClassName, aClassName)=0) then begin
        result := TROComplexTypeClass(Items[I]);
        Exit;
      end;
    end;
end;

function FindROArray(const anItemClassName: string):  TROArrayClass;
var i: Integer;
    itmn, cn : string;
begin
  result := NIL;

  with _ComplexTypes do
    for i := 0 to (Count-1) do begin
      cn := TROComplexTypeClass(Items[i]).ClassParent.ClassName;
      if (cn='TROArray') then begin
        itmn := {$IFDEF UNICODE}UTF8ToString{$ENDIF}(TROArrayClass(Items[i]).GetItemType^.Name);
        if (CompareText(itmn, anItemClassName)=0) then begin
          result := TROArrayClass(Items[I]);
          Exit;
        end;
      end;
  end;
end;

function GetComplexTypes: TList;
begin
  result := _ComplexTypes;
end;

procedure SmartAssign(aSource, aDestination : TPersistent; TypeKinds: TTypeKinds = SimpleTypes);
var props : PPropList;
    cnt, i : integer;
    subsource, subdest : TPersistent;
    lName: String;
begin
  cnt := GetTypeData(aSource.ClassInfo).PropCount;
  if (cnt=0) then Exit;
  {$IFDEF FPC}
  Props := nil;
  {$ENDIF}
  GetMem(props, cnt*SizeOf(PPropInfo));
  try
    cnt := GetPropList(aSource.ClassInfo, TypeKinds, props);

    for i := 0 to (cnt-1) do begin
      with props^[i]^ do begin
        lName := {$IFDEF UNICODE}UTF8ToString{$ENDIF}(Name);
        if (PropType^.Kind=tkClass) then begin
          subdest := TPersistent(GetObjectProp(aDestination, lName));
          if (subdest=NIL) then Continue;

          subsource := TPersistent(GetObjectProp(aSource, lName)); // RO properties are necessarily TPersistents
          if (subsource<>NIL)
            then subdest.Assign(subsource);
        end
        else SetPropValue(aDestination, lName, GetPropValue(aSource, lName, FALSE));
      end;
    end;
  finally
    FreeMem(props, cnt*SizeOf(PPropInfo));
  end;
end;

{$WARN SYMBOL_DEPRECATED OFF}
function StrToDataType(const aString : string) : TRODataType;
begin
  Result := uROClasses.StrToDataType(aString);
end;
{$WARN SYMBOL_DEPRECATED ON}

function IsInputFlag(Flag : TRODLParamFlag) : boolean;
begin
  result := Flag in [fIn, fInOut]
end;

function IsOutputFlag(Flag : TRODLParamFlag) : boolean;
begin
  result := Flag in [fOut, fInOut, fResult]
end;

function IsSimpleType(const aTypeName:string; aLibrary:TRODLLibrary):boolean;
{var dt : TRODataType;}
begin
  result := not IsImplementedAsClass(aTypeName,aLibrary);
  {for dt := Low(DataTypeNames) to High(DataTypeNames) do begin
    result := (CompareText(aTypeName, DataTypeNames[dt])=0);
    if result then Break;
  end;}
end;

function IsUserDefinedType(var aTypeName:string; aLibrary:TRODLLibrary):boolean;
begin
  result := IsStruct(aTypeName, aLibrary) or
            IsEnum(aTypeName, aLibrary) or
            IsArray(aTypeName, aLibrary);
end;

function GetFullyQualifiedTypeName(const aTypeName:string; aLibrary:TRODLLibrary; const iDefault:string):string;
var i : integer;
begin
  for i := 0 to (aLibrary.Count-1) do
    with aLibrary.Items[i] do
      if (CompareText(aLibrary.Items[i].Info.Name, aTypeName)=0) then begin
        if IsFromUsedRodl then
          result := LocatedInRodlUse.LoadedRodlLibraryName + '_Intf.' + Info.Name
        else
          result := iDefault+'.'+Info.Name;
        exit;
      end;
  result := iDefault+'.'+aTypeName;
end;

function IsStruct(var aTypeName : string; aLibrary : TRODLLibrary) : boolean;
var i : integer;
begin
  result := FALSE;
  for i := 0 to (aLibrary.StructCount-1) do
    if (CompareText(aLibrary.Structs[i].Info.Name, aTypeName)=0) then begin
      aTypeName := aLibrary.Structs[i].Info.Name;
      result := TRUE;
      Exit;
    end
end;

function IsEnum(var aTypeName : string; aLibrary : TRODLLibrary) : boolean;
var i : integer;
begin
  result := FALSE;
  for i := 0 to (aLibrary.EnumCount-1) do
    if (CompareText(aLibrary.Enums[i].Info.Name, aTypeName)=0) then begin
      aTypeName := aLibrary.Enums[i].Info.Name;
      result := TRUE;
      Exit;
    end
end;

function IsArray(var aTypeName : string; aLibrary : TRODLLibrary) : boolean;
var i : integer;
begin
  result := FALSE;
  for i := 0 to (aLibrary.ArrayCount-1) do
    if (CompareText(aLibrary.Arrays[i].Info.Name, aTypeName)=0) then begin
      aTypeName := aLibrary.Arrays[i].Info.Name;
      result := TRUE;
      Exit;
    end
end;

function IsArray(var aTypeName : string; aLibrary : TRODLLibrary; out oElementType:string) : boolean;
var i : integer;
begin
  result := FALSE;
  for i := 0 to (aLibrary.ArrayCount-1) do
    if (CompareText(aLibrary.Arrays[i].Info.Name, aTypeName)=0) then begin
      oElementType := aLibrary.Arrays[i].ElementType;
      aTypeName := aLibrary.Arrays[i].Info.Name;
      result := TRUE;
      Exit;
    end
end;


function IsImplementedAsClass(const aTypeName:string; aLibrary:TRODLLibrary):boolean;
var
  lTypeName:string;
begin
  lTypeName := aTypeName;
  result := (CompareText(lTypeName, uROClasses.DataTypeNames[uROClasses.rtBinary]) = 0) or //'Binary'
            (CompareText(lTypeName, uROClasses.DataTypeNames[uROClasses.rtXsDateTime]) = 0) or //XsDateTime
            IsStruct(lTypeName, aLibrary) or
            IsArray(lTypeName, aLibrary);
end;

{ TROComplexType }

procedure TROComplexType.Assign(iSource:TPersistent);
begin
  if not (iSource is TROComplexType) then inherited Assign(iSource);
{
  if not (iSource.InheritsFrom(ClassType)) then
    inherited Assign(iSource);
}
end;

procedure TROComplexType.AssignTo(iDest: TPersistent);
begin
  inherited;
end;

function TROComplexType.Clone: TROComplexType;
begin
  Result := ClassType.Create() as TROComplexType;
  Result.Assign(self);
end;

constructor TROComplexType.Create;
begin
{
  inherited Create(NIL);
  fFieldCount := -1;
  fFieldList := NIL;
}
  Create(nil);  
end;

constructor TROComplexType.Create(aCollection: TCollection);
begin
  inherited Create(aCollection);
  fFieldCount := -1;
  fFieldList := NIL;
end;

destructor TROComplexType.Destroy;
begin
  FreeInternalProperties;

  if (fFieldCount<>-1) and (fFieldList<>NIL)
    then FreeMem(fFieldList, fFieldCount*SizeOf(PPropInfo));

  inherited;
end;

procedure TROComplexType.FreeInternalProperties;
var props : PPropList;
    cnt, i : integer;
    sub : TObject;
begin
  cnt := GetTypeData(ClassInfo).PropCount;
  if (cnt=0) then Exit;
  {$IFDEF FPC}
  props := nil;
  {$ENDIF}
  GetMem(props, cnt*SizeOf(PPropInfo));
  try
    cnt := GetPropList(ClassInfo, [tkClass], props);

    for i := 0 to (cnt-1) do begin
      with props^[i]^ do
        if (PropType^.Kind=tkClass) then begin
          sub := GetObjectProp(Self, {$IFDEF UNICODE}UTF8ToString{$ENDIF}(Name));
          sub.Free;
        end;
    end;
  finally
    FreeMem(props, cnt*SizeOf(PPropInfo));
  end;
end;

function TROComplexType.GetFieldCount: integer;
begin
  if (fFieldCount=-1) then begin
    fFieldCount := GetTypeData(ClassInfo).PropCount;
    if (fFieldCount>0) then begin
      GetMem(fFieldList, fFieldCount*SizeOf(PPropInfo));
      GetPropList(PTypeInfo(ClassInfo), tkProperties, fFieldList);
    end;
  end;

  result := fFieldCount;
end;

function TROComplexType.GetFieldInfo(Index: integer): PTypeInfo;
begin
  result := NIL;
  if (Index<FieldCount)
    then result := fFieldList[Index]^.PropType{$IFNDEF FPC}^{$ENDIF};
end;

function TROComplexType.GetFieldName(Index: integer): string;
begin
  if (Index<FieldCount) then
    result := {$IFDEF UNICODE}UTF8ToString{$ENDIF}(fFieldList^[Index]^.Name)
  else
    Result := '';  
end;

// AlexK: 0001837: Contents logging for TROComplexType items
function TROComplexType.GetContentAsStrings: TStrings;
var
  fieldNames: TStringList;
  i: integer;
  typeKind: TTypeKind;
  subItem: TROComplexType;
  tmpStr: TStrings;

    function makeIndent(value: String): String; overload;
  begin
    Result := StringOfChar(' ', 2) + value;
  end;

  function makeIndent(indent: integer; value: String): String; overload;
  begin
    Result := StringOfChar(' ', 2*indent) + value;
  end;

  function makeIndent(value: TStrings): TStrings; overload;
  var i: Integer;
  begin
    for i := 0 to value.count - 1 do
      value[i] := makeindent(value[i]);
    result := value;
  end;

  function makeIndent(indent: integer; value: TStrings): TStrings; overload;
  var i: Integer;
  begin
    for i := 0 to value.count - 1 do
      value[i] := makeindent(indent, value[i]);
    result := value;
  end;


begin
  result := TStringList.Create();
  fieldNames := TStringList.Create();

  Self.GetFieldNames(fieldNames);
  try
      result.Add(Format('structure %s', [Self.ClassName]));
      for i := 0 to Self.FieldCount - 1 do begin
        typeKind := Self.GetFieldInfo(i)^.Kind;
        if typeKind <> tkClass then begin

          result.Add(
            makeIndent(
              Format(
                'field%d %s: %s = %s',
                [
                  i + 1,
                  fieldNames[i],
                  Self.GetFieldInfo(i)^.Name,
                  VarToStr(Self.GetFieldValue(fieldNames[i]))
                ]
              )
            )
          );


        end else begin
          subItem := TROComplexType(
            GetObjectProp(
              Self,
              fieldNames[i],
              TROComplexType
            )
          );

          if not Assigned(subItem) then continue;
          if (subItem is TROArray) then begin

            result.Add(
              makeIndent(
                Format(
                  'field%d %s',
                  [
                    i + 1,
                    fieldNames[i]
                  ]
                )
              )
            );

            tmpStr := (subItem as TROArray).GetContentAsStrings();
            result.AddStrings(
              makeIndent(2, tmpStr)
            );
            tmpStr.Free;

            result.Add(
              makeIndent('end')
            );


          end else begin

            result.Add(
              makeIndent(
                Format(
                  'field%d %s',
                  [
                    i + 1,
                    fieldNames[i]
                  ]
                )
              )
            );

            tmpStr := (subItem as TROComplexType).GetContentAsStrings();
            result.AddStrings(
              makeIndent(2, tmpStr)
            );
            tmpStr.Free;

            result.Add(
              makeIndent('end')
            );
          end;
        end;
      end;

      result.Add('end');// Structure

  finally
    fieldNames.Free();
  end;
end;

function TROComplexType.GetContentAsString: String;
var sl:TStrings;
begin
  sl := Self.GetContentAsStrings();
  result :=  sl.Text;
  sl.Free();
end;

function TROComplexType.GetContentAsXml: String;
var
  fieldNames: TStringList;
  i: integer;
  typeKind: TTypeKind;
  subItem: TROComplexType;
begin
  fieldNames := TStringList.Create();

  Self.GetFieldNames(fieldNames);
  try
      result := Format('<struct name=%s>', [Self.ClassName]);
      for i := 0 to Self.FieldCount - 1 do begin
        typeKind := Self.GetFieldInfo(i)^.Kind;
        if typeKind <> tkClass then begin

          result := result +
            Format('<field name=%s type=%s>%s</field>',
              [fieldNames[i], Self.GetFieldInfo(i)^.Name, VarToStr(Self.GetFieldValue(fieldNames[i]))]
            );


        end else begin
          subItem := TROComplexType(
            GetObjectProp(
              Self,
              fieldNames[i],
              TROComplexType
            )
          );

          if not Assigned(subItem) then continue;
          if (subItem is TROArray) then begin

            result := result +
              Format('<field name=%s type=%s>%s</field>',
                [
                  fieldNames[i],
                  Self.GetFieldInfo(i)^.Name,
                  (subItem as TROArray).ContentAsXml
                ]
              );


          end else

            result := result +
              Format('<field name=%s type=%s>%s</field>',
                [
                  fieldNames[i],
                  Self.GetFieldInfo(i)^.Name,
                  (subItem as TROComplexType).GetContentAsXml()
                ]
              );
        end;
      end;
      result := result + '</struct>';

  finally
    fieldNames.Free();
  end;
end;

procedure TROComplexType.GetFieldNames(aList: TStrings);
var count:    integer;
    data:     PTypeData;
    i:        integer;
    info:     PTypeInfo;
    propList: PPropList;
begin
  aList.Clear;

  info := ClassInfo;
  data := GetTypeData(info);
  {$IFDEF FPC}
  propList := nil;
  {$ENDIF}
  GetMem(propList, data^.PropCount * SizeOf(PPropInfo));
  try
    count := GetPropList(info, tkProperties,  propList);

    for i := 0 to (count-1) do aList.Add({$IFDEF UNICODE}UTF8ToString{$ENDIF}(propList^[i]^.Name));

  finally
    FreeMem(propList, data^.PropCount * SizeOf(PPropInfo));
  end;
end;

function TROComplexType.GetFieldValue(const aFieldName: string): Variant;
begin
  if (aFieldName<>'') then result := GetPropValue(Self, aFieldName)
                      else result := '';
end;

procedure TROComplexType.SetFieldValue(const aFieldName: string;
  const aValue: Variant);
begin
  if (aFieldName<>'')
    then SetPropValue(Self, aFieldName, aValue);
end;

procedure TROComplexType.SmartAssign(Source: TPersistent;
  TypeKinds: TTypeKinds);
begin
  uROTypes.SmartAssign(Source, Self, TypeKinds);
end;



procedure TROComplexType.ReadComplex(ASerializer: TObject);
begin
  ReadObjectFromSerializer(TROSerializer(ASerializer),Self);
end;

procedure TROComplexType.WriteComplex(ASerializer: TObject);
begin
  WriteObjectToSerializer(TROSerializer(ASerializer),Self);
end;

class function TROComplexType.GetAttributeCount: Integer;
begin
  result := 0;
end;

class function TROComplexType.GetAttributeName(aIndex: Integer): string;
begin
  {$IFDEF FPC}
  if aIndex = 0 then result := '' else // for preventing warning in FPC
  {$ENDIF}
  result := '';
end;

class function TROComplexType.GetAttributeValue(aIndex: Integer): string;
begin
  {$IFDEF FPC}
  if aIndex = 0 then result := '' else // for preventing warning in FPC
  {$ENDIF}
  result := '';
end;

{ TROArray }
destructor TROArray.Destroy;
begin
  Clear;

  inherited;
end;

function TROArray.Clone: TROArray;
begin
  Result := ClassType.Create() as TROArray;
  Result.Assign(self);
end;

class function TROArray.GetItemClass : TClass;
begin
  result := nil;
end;

{$IFDEF DELPHI10UP}
class function TROArray.GetItemType : PTypeInfo;
begin
  raise EROAbstractMethodCalled.Create('Abstract method called: TROArray.GetItemType.');
end;

class function TROArray.GetItemSize : integer;
begin
  raise EROAbstractMethodCalled.Create('Abstract method called: TROArray.GetItemSize.');
end;
{$ENDIF DELPHI10UP}

procedure TROArray.SetItemRef(Index: integer; Ref: pointer);
begin
  { NOOP. MUST be overwritten for arrays of non-simple types }
end;

function TROArray.GetIndex(const aPropertyName: string;
  const aPropertyValue: Variant; StartFrom: integer;
  Options: TROSearchOptions): integer;
var i : integer;
    val : Variant;
    curritem : TObject;
begin
  result := -1;

  for i := StartFrom to (Count-1) do begin
    curritem := GetItemRef(i);
    if (curritem=NIL) then Continue;

    val := GetPropValue(curritem, aPropertyName, FALSE);

    if (soIgnoreCase in Options) then begin
      if (VarToStr(val)=VarToStr(aPropertyValue)) then begin
        result := i;
        Exit;
      end;
    end
    else begin
      if (val=aPropertyValue) then begin
        result := i;
        Exit;
      end;
    end;
  end;
end;

function TROArray.GetContentAsXml(): String;
var
  i: integer;
  pPtr: Pointer;
  iTypeInfo: PTypeInfo;
  s: String;
begin

    iTypeInfo:= Self.GetItemType;
    result := Format('<array name=%s type=%s>', [Self.ClassName, iTypeInfo.Name]);
    s := Self.ClassName;
    if (s = 'StringArrayField') then begin
    end;
    for i:=0 to Self.Count - 1 do begin
      pPtr:= Self.GetItemRef(i);
      case iTypeInfo.Kind of
        {$IFDEF UNICODE}
        tkUString:
          result := result + Format('<item id=%d>%s</item>', [i + 1, UnicodeString(pPtr^)]);
        {$ENDIF}
        tkWString:
          result := result + Format('<item id=%d>%s</item>', [i + 1, WideString(pPtr^)]);
        tkInteger:
          result := result + Format('<item id=%d>%d</item>', [i + 1, Integer(pPtr^)]);
        {$IFDEF FPC}tkAString,{$ENDIF}
        tkString,
        tkLString:
          result := result + Format('<item id=%d>%s</item>', [i + 1, AnsiString(pPtr^)]);
        tkClass: begin
          if TObject(pPtr) is TROArray then begin
            result := result + Format('<item id=%d>%s</item>', [i + 1, TROArray(pPtr).ContentAsXml]);
          end else begin
            if (TObject(pPtr) is TROComplexType) then begin
              result := result + Format('<item id=%d>%s</item>', [i + 1, (TObject(pPtr) as TROComplexType).ContentAsXml]);
            end;
          end;
        end;
        // other kind of tkxxx should be implemented
      end;
    end;
    result := result + '</array>';
end;

function TROArray.GetContentAsStrings(): TStrings;
var
  i: integer;
  pPtr: Pointer;
  iTypeInfo: PTypeInfo;

  function makeIndent(value: String): String; overload;
  begin
    Result := StringOfChar(' ', 2) + value;
  end;

  function makeIndent(indent: integer; value: String): String; overload;
  begin
    Result := StringOfChar(' ', 2*indent) + value;
  end;

  function makeIndent(value: TStrings): TStrings; overload;
  var i: Integer;
  begin
    for i := 0 to value.count - 1 do
      value[i] := makeindent(value[i]);
    result := value;
  end;

  function makeIndent(indent: integer; value: TStrings): TStrings; overload;
  var i: Integer;
  begin
    for i := 0 to value.count - 1 do
      value[i] := makeindent(indent, value[i]);
    result := value;
  end;

begin
    result := TStringList.Create();
    iTypeInfo:= Self.GetItemType;
    result.Add(Format('%s:%s', [Self.ClassName, iTypeInfo.Name]));
    for i:=0 to Self.Count - 1 do begin
      pPtr:= Self.GetItemRef(i);
      case iTypeInfo.Kind of
        {$IFDEF UNICODE}
        tkUString:
          result.Add(makeIndent(Format('item%d=%s', [i + 1, UnicodeString(pPtr^)])));
        {$ENDIF}

        tkWString:
          result.Add(makeIndent(Format('item%d=%s', [i + 1, WideString(pPtr^)])));

        tkInteger:
          result.Add(makeIndent(Format('item%d=%d', [i + 1, Integer(pPtr^)])));

        {$IFDEF FPC}tkAString,{$ENDIF}
        tkString,
        tkLString:
          result.Add(makeIndent(Format('item%d=%s', [i + 1, AnsiString(pPtr^)])));

        tkFloat:
          result.Add(makeIndent(Format('item%d=%f', [i + 1, Double(pPtr^)])));

        tkChar:
           result.Add(makeIndent(Format('item%d=%s', [i + 1, String(pPtr^)]))); // ????

        tkClass: begin
          if TObject(pPtr) is TROArray then begin
            result.Add(makeIndent(Format('item%d=array1', [i])));
            result.AddStrings(makeIndent(2, TROArray(pPtr).GetContentAsStrings()));
          end else begin
            if (TObject(pPtr) is TROComplexType) then begin
              result.Add(makeIndent(Format('item%d=structure1', [i])));
              result.AddStrings(makeIndent(2,(TObject(pPtr) as TROComplexType).GetContentAsStrings()));
            end;
          end;
        end;
        // other kind of tkxxx should be implemented
      end;
    end;
end;

function TROArray.Search(const aPropertyName : string;
  const aPropertyValue : Variant; StartFrom : integer = 0;
  Options : TROSearchOptions = [soIgnoreCase]) : TCollectionItem;
var idx : integer;
begin
  idx := GetIndex(aPropertyName, aPropertyValue, StartFrom, Options);
  if (idx>=0)
    then result := GetItemRef(idx)
    else result := NIL;
end;


procedure TROArray.ReadComplex(ASerializer: TObject);
var
  i : integer;
  itemref : pointer;
begin
  inherited;
  if (GetItemClass<>NIL) then begin
    for i := 0 to (Count-1) do begin
      itemref := NIL;
      TROSerializer(ASerializer).Read(TROSerializer(ASerializer).GetArrayElementName(GetItemType, itemref), GetItemType, itemref, i);
      SetItemRef(i, itemref);
    end;
  end
  else begin
    for i := 0 to (Count-1) do begin
      itemref := GetItemRef(i);
      TROSerializer(ASerializer).Read(TROSerializer(ASerializer).GetArrayElementName(GetItemType, itemref), GetItemType, itemref^, i);
    end;
  end;
end;

procedure TROArray.WriteComplex(ASerializer: TObject);
var
  i : integer;
  itemref : pointer;
begin
  inherited;
  if (GetItemClass<>NIL) then begin
    for i := 0 to (Count-1) do begin
      itemref := GetItemRef(i);
      TROSerializer(ASerializer).Write(TROSerializer(ASerializer).GetArrayElementName(GetItemType, itemref), GetItemType, itemref, i);
    end;
  end
  else begin
    for i := 0 to (Count-1) do begin
      itemref := GetItemRef(i);
      TROSerializer(ASerializer).Write(TROSerializer(ASerializer).GetArrayElementName(GetItemType, itemref), GetItemType, itemref^, i);
    end;
  end;
end;

{$IFDEF RemObjects_Trial}
{$INCLUDE RemObjects_Trial.inc}
{$ENDIF RemObjects_Trial}

{ XsDateTime }

procedure XsDateTime.Assign(iSource: TPersistent);
var lSource: XsDateTime;
begin
  inherited Assign(iSource);
  if (iSource is XsDateTime) then begin
    lSource := XsDateTime(iSource);
    DateTime := lSource.DateTime;
    TimeZoneOffset := lSource.TimeZoneOffset;
  end;
end;

procedure XsDateTime.ReadComplex(ASerializer: TObject);
var
  l_DateTime: TDateTime;
  l_TimeZoneOffset: Integer;
begin
  if TROSerializer(ASerializer).RecordStrictOrder then begin
    l_DateTime := DateTime;
    TROSerializer(ASerializer).ReadDateTime('DateTime', l_DateTime);
    DateTime := l_DateTime;
    l_TimeZoneOffset := TimeZoneOffset;
    TROSerializer(ASerializer).ReadInteger('TimeZoneOffset', otSLong, l_TimeZoneOffset);
    TimeZoneOffset := l_TimeZoneOffset;
  end
  else begin
    l_DateTime := DateTime;
    TROSerializer(ASerializer).ReadDateTime('DateTime', l_DateTime);
    DateTime := l_DateTime;
    l_TimeZoneOffset := TimeZoneOffset;
    TROSerializer(ASerializer).ReadInteger('TimeZoneOffset', otSLong, l_TimeZoneOffset);
    TimeZoneOffset := l_TimeZoneOffset;
  end;
end;

procedure XsDateTime.WriteComplex(ASerializer: TObject);
var
  l_DateTime: TDateTime;
  l_TimeZoneOffset: Integer;
begin
  if TROSerializer(ASerializer).RecordStrictOrder then begin
    TROSerializer(ASerializer).ChangeClass(XsDateTime);
    l_DateTime := DateTime;
    TROSerializer(ASerializer).WriteDateTime('DateTime', l_DateTime);
    l_TimeZoneOffset := TimeZoneOffset;
    TROSerializer(ASerializer).WriteInteger('TimeZoneOffset', otSLong, l_TimeZoneOffset);
  end
  else begin
    l_DateTime := DateTime;
    TROSerializer(ASerializer).WriteDateTime('DateTime', l_DateTime);
    l_TimeZoneOffset := TimeZoneOffset;
    TROSerializer(ASerializer).WriteInteger('TimeZoneOffset', otSLong, l_TimeZoneOffset);
  end;
end;

constructor XsDateTime.Create(aDateTime: TDateTime; aTimeZone: Integer);
begin
  fDateTime := aDateTime;
  fTimeZoneOffset := aTimeZone;
end;

{$IFDEF MSWINDOWS}
function XsDateTime.AsLocalDateTime: TDateTime;
begin
  if WriteTimeZone then begin
    result := fDateTime - ((1.0 / 1440.0) * (fTimeZoneOffset - GetUTCOffset));
  end else
    result := fDateTime;
end;

function XsDateTime.AsUTCDateTime: TDateTime;
begin
  if WriteTimeZone then begin
    result := fDateTime - ((1.0 / 1440.0) * fTimeZoneOffset);
  end else
    result := fDateTime; // no way to determine the offset here
end;
{$ENDIF}


function XsDateTime.GetWriteTimeZone: Boolean;
begin
  result := fTimeZoneOffset <> MaxInt;
end;

procedure XsDateTime.SetWriteTimeZone(const Value: Boolean);
begin
  if Value then begin
    if fTimeZoneOffset = MaxInt then fTimeZoneOffset := 0;
  end else begin
    fTimeZoneOffset := MaxInt;
  end;
end;

{$IFDEF MSWINDOWS}
function GetUTCOffset: Integer;
var
  lInfo: TIME_ZONE_INFORMATION;
begin
  case GetTimeZoneInformation(lInfo) of
    TIME_ZONE_ID_DAYLIGHT: result := lInfo.Bias + lInfo.DaylightBias;
    TIME_ZONE_ID_STANDARD: result := lInfo.Bias + lInfo.StandardBias;
  else
    result := lInfo.Bias;
  end;
end;


function LocalDateTimeToUtc(dt: TDateTime): TDateTime;
begin
  result := dt - (GetUTCOffset * (1.0 / (1440.0)));
end;

function UtcDateTimeToLocal(dt: TDateTime): TDateTime;
begin
  result := dt + (GetUTCOffset * (1.0 / (1440.0)));
end;
{$ENDIF}
initialization
  {$IFDEF RemObjects_Trial}
  Check();
  {$ENDIF RemObjects_Trial}
  _ComplexTypes := TList.Create;
  {$WARN SYMBOL_DEPRECATED OFF}
  DataTypeNames:= uROClasses.DataTypeNames;
  DataTypeRemapping :=uROClasses.DataTypeRemapping;
  {$WARN SYMBOL_DEPRECATED ON}
  RegisterROClass(XsDateTime);
finalization
  _ComplexTypes.Free;

end.
