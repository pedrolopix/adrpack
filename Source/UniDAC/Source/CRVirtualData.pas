
//////////////////////////////////////////////////
//  Virtual Data Access Components
//  Copyright © 2008-2016 Devart. All right reserved.
//////////////////////////////////////////////////

{$I Dac.inc}
{$I VirtualQuery.inc}
unit CRVirtualData;

interface

uses
  SysUtils, Classes,
{$IFDEF FPC}
  variants,
{$ENDIF}
  CRTypes, MemData, CLRClasses,
  CRVirtualConsts;

type
  EVirtualQueryError = class(Exception);

  TVirtualType = (vrNull, vrInteger, vrFloat, vrString, vrBlob);

  TVirtualValue = record
    ValueType: TVirtualType;
    Value: Variant;
  end;
  TVirtualValues = array of TVirtualValue;

  TVirtualConstraint = record
    FieldIndex: integer;
    Operation: TExpressionType;
    Value: TVirtualValue;
  end;
  TVirtualConstraints = array of TVirtualConstraint;

  TVirtualBookmark = IntPtr;
  TVirtualRowid = {$IFDEF VER16P}Int64{$ELSE}{$IFDEF CPU64}Int64{$ELSE}integer{$ENDIF}{$ENDIF};

  TVirtualFieldDesc = record
    Name: string;
    DataType,
    Length,
    Scale: word;
    IsKey,
    IsAutoIncrement,
    Required,
    ReadOnly,
    Hidden: boolean;
    Default: Variant;
  {$IFDEF AUTOREFCOUNT}[weak]{$ENDIF}
    FieldObject: TObject;
  end;
  TVirtualFieldDescs = array of TVirtualFieldDesc;

  TSpecificTypeDesc = class
  private
    FDataTypeName: string;
    FDataType: word;
    FLength,
    FScale: integer;
  public
    constructor Create(ADataTypeName: string; ADataType: word; ALength, AScale: integer);

    property DataTypeName: string read FDataTypeName;
    property DataType: word read FDataType;
    property Length: integer read FLength;
    property Scale: integer read FScale;
  end;
  TSpecificTypes = TStringList;

  TVirtualData = class
  private
    function CompareFieldValue(const Constraint: TVirtualConstraint): boolean;
    procedure ConvertConstraintValue(const Constraint: TVirtualConstraint; out Value: variant);
  protected
    FFields: TVirtualFieldDescs;

    function OmitRecord(const Filter: TVirtualConstraints): boolean;
    function GetNextRecord(const Filter: TVirtualConstraints): boolean; virtual;

    procedure InternalGetCurrentRecord; virtual;
    procedure InternalGetNextRecord; virtual; abstract;
    function InternalEof: boolean; virtual; abstract;

    function IsSupportedDataType(DataType: word): boolean; virtual;
    function InternalCompareFieldValue(FieldIndex: integer; Operation: TExpressionType; const Value: variant): boolean; virtual; abstract;

    function GetFieldDataTypeName(const Field: TVirtualFieldDesc): string; virtual;
    function GetFieldDefinition(const Field: TVirtualFieldDesc): string; virtual;
  public
    function Active: boolean; virtual; abstract;
    function GetCreateSQL: string;

    procedure DescribeFields(const SpecificTypes: TSpecificTypes); virtual;
    procedure PrepareConstraints(const Filter: TVirtualConstraints; StartIndex, Count: integer; var Cost: integer); virtual;

    function Open(const Filter: TVirtualConstraints): TVirtualBookmark; virtual;
    procedure Close; virtual;
    function Next(const Bookmark: TVirtualBookmark; const Filter: TVirtualConstraints): TVirtualBookmark; virtual;
    function Eof(const Bookmark: TVirtualBookmark): boolean;

    function GetBookmark: TVirtualBookmark; virtual; abstract;
    procedure GotoBookmark(const Bookmark: TVirtualBookmark); virtual; abstract;

    function GetRecordCount: integer; virtual; abstract;
    function GetFieldType(FieldIndex: integer): word; virtual;
    function GetFieldNull(FieldIndex: integer): boolean; virtual; abstract;
    function GetFieldValue(FieldIndex: integer): variant; virtual; abstract;
    procedure FreeFieldValue(Value: variant); virtual;

    procedure DisableControls(SaveRecNo: boolean); virtual;
    procedure EnableControls; virtual;

    procedure EditRecord(const Values: TVirtualValues); virtual; abstract;
    procedure InsertRecord(const Values: TVirtualValues); virtual; abstract;
    procedure DeleteRecord; virtual; abstract;

    function InTransaction: boolean; virtual; abstract;
    procedure StartTransaction; virtual; abstract;
    procedure Commit; virtual; abstract;
    procedure Rollback; virtual; abstract;

    property Fields: TVirtualFieldDescs read FFields;
  end;

implementation

uses
{$IFDEF OFS}
{$IFNDEF LOG}
  Debug,
{$ELSE}
  Unit4,
{$ENDIF}
{$ENDIF}
  LiteClassesVirtual;

{ TSpecificTypeDesc }

constructor TSpecificTypeDesc.Create(ADataTypeName: string; ADataType: word; ALength, AScale: integer);
begin
  inherited Create;

  FDataTypeName := ADataTypeName;
  FDataType := ADataType;
  FLength := ALength;
  FScale := AScale;
end;

{ TVirtualData }

function TVirtualData.CompareFieldValue(const Constraint: TVirtualConstraint): boolean;
var
  Value: Variant;
  Rowid: TVirtualRowid;
begin
  if Constraint.FieldIndex = -1 then begin
    Rowid := TVirtualRowid(GetBookmark);
    Value := TVirtualRowid(Constraint.Value.Value);

    case Constraint.Operation of
      ntEqual: Result := Rowid = Value;
      ntMore: Result := Rowid > Value;
      ntLess: Result := Rowid < Value;
      ntMoreEqual: Result := Rowid >= Value;
      ntLessEqual: Result := Rowid <= Value;
      ntNoEqual: Result := Rowid <> Value;
    else
      Result := False;
    end;
  end
  else begin
    ConvertConstraintValue(Constraint, Value);
    Result := InternalCompareFieldValue(Constraint.FieldIndex, Constraint.Operation, Value);
  end;
end;

procedure TVirtualData.ConvertConstraintValue(const Constraint: TVirtualConstraint; out Value: variant);
var
{$IFDEF USE_TFORMATSETTINGS}
  FmtSet: TFormatSettings;
{$ELSE}
  OldDateSeparator, OldTimeSeparator, OldDecimalSeparator: char;
  OldDateFormat, OldTimeFormat: string;
{$ENDIF}

  procedure SetSeparators;
  begin
  {$IFDEF USE_TFORMATSETTINGS}
    FmtSet.DateSeparator := '-';
    FmtSet.ShortDateFormat := 'yyyy-mm-dd';
    FmtSet.TimeSeparator := ':';
    FmtSet.ShortTimeFormat := 'hh:nn:ss';
    FmtSet.DecimalSeparator := '.';
  {$ELSE}
    OldDateSeparator := DateSeparator;
    OldDateFormat := ShortDateFormat;
    OldTimeSeparator := TimeSeparator;
    OldTimeFormat := LongTimeFormat;
    OldDecimalSeparator := DecimalSeparator;
    DateSeparator := '-';
    ShortDateFormat := 'yyyy-mm-dd';
    TimeSeparator := ':';
    ShortTimeFormat := 'hh:nn:ss';
    DecimalSeparator := '.';
  {$ENDIF}
  end;

{$IFNDEF USE_TFORMATSETTINGS}
  procedure RestoreSeparators;
  begin
    DateSeparator := OldDateSeparator;
    ShortDateFormat := OldDateFormat;
    LongTimeFormat := OldTimeFormat;
    TimeSeparator := OldTimeSeparator;
    DecimalSeparator := OldDecimalSeparator;
  end;
{$ENDIF}

  function ConvertDateValue(const Str: string): variant;
  var
    ValDate: TDateTime;
  begin
    SetSeparators;
    try
      if not TryStrToDate(Str, ValDate{$IFDEF USE_TFORMATSETTINGS}, FmtSet{$ENDIF}) then begin
      {$IFNDEF USE_TFORMATSETTINGS}
        RestoreSeparators;
      {$ENDIF}
        ValDate := StrToDate(Str);
      end;

      Result := ValDate;
    finally
    {$IFNDEF USE_TFORMATSETTINGS}
      RestoreSeparators;
    {$ENDIF}
    end;
  end;

  function ConvertTimeValue(const Str: string): variant;
  var
    ValDate: TDateTime;
  begin
    SetSeparators;
    try
      if not TryStrToTime(Str, ValDate{$IFDEF USE_TFORMATSETTINGS}, FmtSet{$ENDIF}) then begin
      {$IFNDEF USE_TFORMATSETTINGS}
        RestoreSeparators;
      {$ENDIF}
        ValDate := StrToTime(Str);
      end;

      Result := ValDate;
    finally
    {$IFNDEF USE_TFORMATSETTINGS}
      RestoreSeparators;
    {$ENDIF}
    end;
  end;

  function ConvertDateTimeValue(const Str: string): variant;
  var
    ValDate: TDateTime;
  begin
    SetSeparators;
    try
      if not TryStrToDateTime(Str, ValDate{$IFDEF USE_TFORMATSETTINGS}, FmtSet{$ENDIF}) then begin
      {$IFNDEF USE_TFORMATSETTINGS}
        RestoreSeparators;
      {$ENDIF}
        ValDate := StrToDateTime(Str);
      end;

      Result := ValDate;
    finally
    {$IFNDEF USE_TFORMATSETTINGS}
      RestoreSeparators;
    {$ENDIF}
    end;
  end;

begin
  case FFields[Constraint.FieldIndex].DataType of
//    dtUnknown,
//    dtVariant,
//    dtObject,
//    dtReference,
//    dtArray,
//    dtTable,
//    dtGuid,
//    dtCursor,
//    dtXML,
//    dtBlob: Result := 'BLOB';
    dtString,
    dtExtString,
    dtFixedChar,
    dtWideString,
    dtExtWideString,
    dtFixedWideChar: begin
      case Constraint.Value.ValueType of
        vrString: Value := string(Constraint.Value.Value);
        vrInteger: Value := IntToStr(Constraint.Value.Value);
        vrFloat: Value := FloatToStr(Constraint.Value.Value);
      else
        VarClear(Value);
      end;
    end;
    dtByte,
    dtInt8,
    dtWord,
    dtSmallint,
    dtLongWord,
    dtInteger,
    dtLargeint,
    dtUInt64: begin
      case Constraint.Value.ValueType of
        vrString: Value := StrToInt64(Constraint.Value.Value);
        vrInteger: Value := TVirtualRowid(Constraint.Value.Value);
        vrFloat: Value := double(Constraint.Value.Value);
      else
        VarClear(Value);
      end;
    end;
    dtSingle,
    dtFloat,
    dtExtended: begin
      case Constraint.Value.ValueType of
        vrString: Value := StrToFloat(Constraint.Value.Value);
        vrInteger: Value := TVirtualRowid(Constraint.Value.Value);
        vrFloat: Value := Extended(Constraint.Value.Value);
      else
        VarClear(Value);
      end;
    end;
    dtCurrency: begin
      case Constraint.Value.ValueType of
        vrString: Value := StrToCurr(Constraint.Value.Value);
        vrInteger: Value := TVirtualRowid(Constraint.Value.Value);
        vrFloat: Value := Currency(Constraint.Value.Value);
      else
        VarClear(Value);
      end;
    end;
    dtDate: begin
      case Constraint.Value.ValueType of
        vrString: Value := ConvertDateValue(string(Constraint.Value.Value));
        vrInteger,
        vrFloat: Value := TDateTime(double(Constraint.Value.Value));
      else
        VarClear(Value);
      end;
    end;
    dtTime: begin
      case Constraint.Value.ValueType of
        vrString: Value := ConvertTimeValue(string(Constraint.Value.Value));
        vrInteger,
        vrFloat: Value := TDateTime(double(Constraint.Value.Value));
      else
        VarClear(Value);
      end;
    end;
    dtDateTime: begin
      case Constraint.Value.ValueType of
        vrString: Value := ConvertDateTimeValue(string(Constraint.Value.Value));
        vrInteger,
        vrFloat: Value := TDateTime(double(Constraint.Value.Value));
      else
        VarClear(Value);
      end;
    end;
    dtBoolean: begin
      case Constraint.Value.ValueType of
        vrString: Value := StrToBool(Constraint.Value.Value);
        vrInteger: Value := boolean(Constraint.Value.Value);
        vrFloat: Value := boolean(Constraint.Value.Value);
      else
        VarClear(Value);
      end;
    end;
//    dtSQLTimeStamp,
//    dtSQLTimeStampOffset: Result := 'TIMESTAMP';
    dtBCD,
    dtFMTBCD: begin
      Value := double(Constraint.Value.Value);
    end;
//    dtBytes: Result := 'BINARY';
//    dtVarBytes,
//    dtExtVarBytes: Result := 'VARBINARY';
//    dtMemo,
//    dtWideMemo: Result := 'TEXT';
  else
    VarClear(Value);
  end;
end;

function TVirtualData.OmitRecord(const Filter: TVirtualConstraints): boolean;
var
  i: integer;
begin
  Result := False;

  if Length(Filter) = 0 then
    Exit;

  for i := 0 to Length(Filter) - 1 do
    if not CompareFieldValue(Filter[i]) then begin
      Result := True;
      Break;
    end;
end;

function TVirtualData.GetNextRecord(const Filter: TVirtualConstraints): boolean;
begin
  repeat
    Result := not InternalEof;
    if not Result then
      Break;

    InternalGetNextRecord;

    Result := not InternalEof;
    if not Result then
      Break;

    Result := not OmitRecord(Filter);
    if Result then
      Break;
  until False;
end;

procedure TVirtualData.InternalGetCurrentRecord;
begin
  // do nothing
end;

function TVirtualData.IsSupportedDataType(DataType: word): boolean;
begin
  Result := DataType in [dtString .. dtWideMemo];
end;

function TVirtualData.GetFieldDataTypeName(const Field: TVirtualFieldDesc): string;
begin
  case Field.DataType of
    dtObject: Result := 'OBJECT';
    dtArray: Result := 'ARRAY';
    dtTable: Result := 'ATABLE';
    dtGuid: Result := 'GUID';
    dtCursor: Result := 'CURSOR';
    dtXML: Result := 'XML';
    dtBlob: Result := 'BLOB';
    dtString: Result := 'VARCHAR';
    dtExtString: Result := 'EXTVARCHAR';
    dtWideString: Result := 'WVARCHAR';
    dtExtWideString: Result := 'EXTWVARCHAR';
    dtFixedChar: Result := 'CHAR';
    dtFixedWideChar: Result := 'WCHAR';
    dtByte: Result := 'BYTE';
    dtInt8: Result := 'TINYINT';
    dtWord: Result := 'WORD';
    dtSmallint: Result := 'SMALLINT';
    dtBoolean: Result := 'BOOLEAN';
    dtLongWord: Result := 'LONGWORD';
    dtInteger: Result := 'INTEGER';
    dtLargeint: Result := 'BIGINT';
    dtUInt64: Result := 'UBIGINT';
    dtSingle: Result := 'REAL';
    dtFloat:
      if Field.Scale = 0 then
        Result := 'FLOAT'
      else
        Result := 'NUMERIC';
    dtExtended: Result := 'EXTENDED';
    dtCurrency: Result := 'MONEY';
    dtBCD: Result := 'BCD';
    dtFMTBCD: Result := 'FMTBCD';
    dtDate: Result := 'DATE';
    dtTime: Result := 'TIME';
    dtDateTime: Result := 'DATETIME';
    dtSQLTimeStamp: Result := 'TIMESTAMP';
    dtSQLTimeStampOffset: Result := 'TIMESTAMPOFFSET';
    dtBytes: Result := 'BYTES';
    dtVarBytes: Result := 'VARBYTES';
    dtExtVarBytes: Result := 'EXTVARBYTES';
    dtMemo: Result := 'TEXT';
    dtWideMemo: Result := 'WTEXT';
  else
    Result := 'BLOB';
  end;
end;

function TVirtualData.GetFieldDefinition(const Field: TVirtualFieldDesc): string;
begin
  case Field.DataType of
    dtString,
    dtExtString,
    dtWideString,
    dtExtWideString,
    dtFixedChar,
    dtFixedWideChar,
    dtVarBytes,
    dtExtVarBytes: Result := GetFieldDataTypeName(Field) + '(' + IntToStr(Field.Length) + ')';
    dtBCD,
    dtFMTBCD: Result := GetFieldDataTypeName(Field) + '(' + IntToStr(Field.Length) + ', ' + IntToStr(Field.Scale) + ')';
    dtFloat: begin
      Result := GetFieldDataTypeName(Field);
      Result := Result + '(' + IntToStr(Field.Length) + ', ' + IntToStr(Field.Scale) + ')';
    end;
  else
    Result := GetFieldDataTypeName(Field);
  end;
end;

function TVirtualData.GetCreateSQL: string;
const
  Separator: array[boolean] of string = (', ', '');
var
  i, n: integer;
  Builder: StringBuilder;
  KeyFields: TStrings;
begin
  Builder := StringBuilder.Create(1024);
  KeyFields := TStringList.Create;

  try
    n := Length(FFields) - 1;

    for i := 0 to n do
      if FFields[i].IsKey and (KeyFields.IndexOf(FFields[i].Name) < 0) then
        KeyFields.Add(FFields[i].Name);

    Builder.Append('CREATE TABLE VT(');

    n := Length(FFields) - 1;
    for i := 0 to n do begin
      Builder.Append(FFields[i].Name);
      Builder.Append(' ');
      if FFields[i].Hidden then
        Builder.Append('HIDDEN ');
      Builder.Append(GetFieldDefinition(FFields[i]));
      if FFields[i].IsKey and (KeyFields.Count = 1) then
        Builder.Append(' PRIMARY KEY');
      Builder.Append(Separator[i = n]);
    end;

    if KeyFields.Count > 1 then begin
      Builder.Append(', PRIMARY KEY(');
      for i := 0 to KeyFields.Count - 1 do begin
        Builder.Append(KeyFields[i]);
        Builder.Append(Separator[i = (KeyFields.Count - 1)]);
      end;
      Builder.Append(')');
    end;

    Builder.Append(')');

    Result := Builder.ToString;
  {$IFDEF OFS}
    OFS(Result);
  {$ENDIF}
  finally
    Builder.Free;
    KeyFields.Free;
  end;
end;

procedure TVirtualData.DescribeFields(const SpecificTypes: TSpecificTypes);
begin
  if not Active then
    raise EVirtualQueryError.Create(SDataSetNotOpened);
end;

procedure TVirtualData.PrepareConstraints(const Filter: TVirtualConstraints; StartIndex, Count: integer; var Cost: integer);
var
  i: integer;
begin
  Cost := 0;

  for i := 0 to Count - 1 do begin
    if Filter[StartIndex + i].FieldIndex = -1 then
      Cost := Cost + 1
    else if (FFields[Filter[StartIndex + i].FieldIndex].IsKey) or (FFields[Filter[StartIndex + i].FieldIndex].IsAutoIncrement) then
      Cost := Cost + 5
    else
      Cost := Cost + 10;
  end;

  if Cost = 0 then
    Cost := Length(FFields) * 10;
end;

function TVirtualData.Open(const Filter: TVirtualConstraints): TVirtualBookmark;
begin
  // performance optimization on record editing
  if (Length(Filter) = 1) and (Filter[0].FieldIndex = -1) and (Filter[0].Operation = ntEqual) then begin
    Result := TVirtualBookmark(TVirtualRowid(Filter[0].Value.Value));
    GotoBookmark(Result);
    InternalGetCurrentRecord;
  end
  else if GetNextRecord(Filter) then
    Result := GetBookmark
  else
    Result := nil;
end;

procedure TVirtualData.Close;
begin
  // do nothing
end;

function TVirtualData.Next(const Bookmark: TVirtualBookmark; const Filter: TVirtualConstraints): TVirtualBookmark;
begin
  if Bookmark <> nil then begin
    GotoBookmark(Bookmark);

    if GetNextRecord(Filter) then
      Result := GetBookmark
    else
      Result := nil;
  end
  else
    Result := nil;
end;

function TVirtualData.Eof(const Bookmark: TVirtualBookmark): boolean;
begin
  Result := Bookmark = nil;
end;

function TVirtualData.GetFieldType(FieldIndex: integer): word;
begin
  Result := FFields[FieldIndex].DataType;
end;

procedure TVirtualData.FreeFieldValue(Value: variant);
begin
  // do nothing
end;

procedure TVirtualData.DisableControls(SaveRecNo: boolean);
begin
  // do nothing
end;

procedure TVirtualData.EnableControls;
begin
  // do nothing
end;

end.
