{$I MyDac.inc}
unit MyServicesUni;

interface

uses
{$IFDEF VER6P}
  Variants, DateUtils,
{$ENDIF}
  SysUtils, Classes, DB,
  CLRClasses, CRXml, CRTypes, MemData, CRAccess,
  {$IFDEF FPC}MemDataSet{$ELSE}MemDS{$ENDIF}, DBAccess, DADump, DASQLGenerator,
{$IFNDEF UNIDACPRO}
  MyClasses, MySQLGenerator;
{$ELSE}
  MyClassesUni, MySQLGeneratorUni;
{$ENDIF}

const
  prCheckRowVersion = 101;
  prLockRecordType  = 102;
  prAutoIncrementReadOnly = 103;
  prBackupTables    = 104;
  prBackupViews     = 105;
  prBackupData      = 106;
  prAddLock         = 107;
  prDisableKeys     = 108;
  prHexBlob         = 109;
  prUseExtSyntax    = 110;
  prUseDelayedIns   = 111;
  prCommitBatchSize = 112;
  prInsertType      = 113;
  prSaveBlobsAsHex  = 114;

type
  TCustomMyDataSetService = class;

  TCustomMyDataSetUpdater = class(TDADataSetUpdater)
  protected
    {$IFDEF AUTOREFCOUNT}[weak]{$ENDIF}
    FDataSetService: TCustomMyDataSetService;

    function ReturnParamsAsFields: boolean; override;
    function GetIdentityFieldValue(out Value: variant): boolean; override;

    procedure CheckUpdateQuery(const StatementType: TStatementType); override;
    procedure SetUpdateQueryOptions(const StatementType: TStatementType); override;
    procedure CheckUpdateSQL(const SQL: string; const StatementTypes: TStatementTypes;
      UseGenerator: boolean = True); override;

    function IsRefreshQuickField(FieldDesc: TFieldDesc): boolean; override;
    procedure SaveMaxRefreshQuickValue(FieldDesc: TFieldDesc; const Value: variant); override;

    function PerformLock: boolean; override;
    function LockCompare(const Value1, Value2: variant): boolean; override;

  public
    constructor Create(AOwner: TDataSetService); override;
  end;

  TCustomMyDataSetService = class(TDADataSetService)
  protected
    FInGetRecCount: boolean;
    FUpdater: TCustomMyDataSetUpdater;

    FAutoIncrementReadOnly: boolean;
    FSaveBlobsAsHex: boolean;

    procedure CreateDataSetUpdater; override;
    procedure SetDataSetUpdater(Value: TDataSetUpdater); override;
    procedure CreateSQLGenerator; override;

    function GetIConnection: TMySQLConnection;
    function GetIRecordSet: TMySQLRecordSet;

    function DetectCanModify: boolean; override;

    procedure InitCursor; override;
    procedure FillFieldsDefaultValues; override;
    procedure SetFieldOrigin(Field: TField; FieldDesc: TCRFieldDesc); override;

    function GetRecCount: integer; override;
    procedure BreakExec; override;
    function Executing: boolean; override;

    procedure SetNumberRange(FieldDef: TFieldDef); override;

  { XML }
    procedure WriteFieldXMLDataType(Field: TField; FieldDesc: TFieldDesc; const FieldAlias: string; XMLWriter: XMLTextWriter); override;
    procedure WriteFieldXMLAttributeType(Field: TField; FieldDesc: TFieldDesc; const FieldAlias: string;
      XMLWriter: XMLTextWriter); override;
    function GetFieldXMLValue(Field: TField; FieldDesc: TFieldDesc): WideString; override;

  public
    constructor Create(AOwner: TMemDataSet); override;
    destructor Destroy; override;

    function SetProp(Prop: integer; const Value: variant): boolean; override;

    function OpenNext: boolean; override;
  end;

  TCustomMyFieldTypeMap = class(TDAFieldTypeMap)
    class function GetDataType(FieldType: TFieldType; SubDataType: Word = 0): integer; override;
  end;

  _TMyInsertType = (_itInsert, _itInsertIgnore, _itReplaceInto);

  TCustomMyDumpProcessor = class(TDADumpProcessor)
  protected
    FBackupTables: boolean;
    FBackupViews: boolean;
    FBackupData: boolean;
    FAddLock: boolean;
    FDisableKeys: boolean;
    FHexBlob: boolean;
    FUseExtSyntax: boolean;
    FUseDelayedIns: boolean;
    FCommitBatchSize: integer;
    FInsertType: _TMyInsertType;
    FFieldsAsString: boolean;
    FUseUnicode: boolean;
    FCharset: string;

  {$IFDEF VER12P}
    FEncoding: Encoding;
    procedure Add(const Line: string); override;
  {$ENDIF}
  {$IFNDEF NEXTGEN}
    procedure AddAnsiLine(const Line: AnsiString);
  {$ENDIF}

    procedure Backup(Query: string); override;
    function CreateQuery: TCustomDADataSet; override;
    procedure AddSettings; override;
    procedure RestoreSettings; override;
    procedure BackupObjects(const Query: string); override;

  public
    constructor Create(Owner: TDADump); override;

    function SetProp(Prop: integer; const Value: variant): boolean; override;
    function GetProp(Prop: integer; var Value: variant): boolean; override;
  end;

implementation

uses
  Math, MemUtils, CRProps, CRFunctions, CRParser, DAConsts, DASQLMonitor,
{$IFNDEF UNIDACPRO}
  MyProps, MyCall, MyConsts;
{$ELSE}
  MyPropsUni, MyCallUni, MyConstsUni;
{$ENDIF}

{ TCustomMyFieldTypeMap }

class function TCustomMyFieldTypeMap.GetDataType(FieldType: TFieldType; SubDataType: Word = 0): integer;
begin
  Result := inherited GetDataType(FieldType, SubDataType);
  if (Result = dtDateTime) and (SubDataType = dtTime) then
    Result := dtTime;
end;

{ TCustomMyDataSetUpdater }

constructor TCustomMyDataSetUpdater.Create(AOwner: TDataSetService);
begin
  inherited;

  FDataSetService := TCustomMyDataSetService(AOwner);
end;

function TCustomMyDataSetUpdater.ReturnParamsAsFields: boolean;
begin
  Result := True;
end;

function TCustomMyDataSetUpdater.GetIdentityFieldValue(out Value: variant): boolean;
var
  v: variant;
  id: int64;
begin
  Result := False;
  BeginConnection;
  try
    FDataSetService.GetIConnection.GetProp(prLastInsertId, v);
  {$IFDEF VER6P}
    id := v;
  {$ELSE}
    id := PInt64(@TVarData(v).VInteger)^;
  {$ENDIF}
    if id <> 0 then begin
    {$IFDEF VER6P}
      Value := id;
    {$ELSE}
      Value := Integer(id); // Int64 not supported if Delphi5 variants
    {$ENDIF}
      Result := True;
    end;
  finally
    EndConnection;
  end;
end;

procedure TCustomMyDataSetUpdater.CheckUpdateQuery(const StatementType: TStatementType);
begin
  inherited;

  if FUpdateQuery is TCustomDADataSet then begin
    TDBAccessUtils.SetFetchAll(TCustomDADataSet(FUpdateQuery), True);
  end;
end;

procedure TCustomMyDataSetUpdater.SetUpdateQueryOptions(const StatementType: TStatementType);
var
  DestRecordSet, SourceRecordSet: TCRRecordSet;

  procedure CopyPropR(Prop: integer);
  var
    v: variant;
  begin
    SourceRecordSet.GetProp(Prop, v);
    DestRecordSet.SetProp(Prop, v);
  end;

begin
  SourceRecordSet := GetIRecordSet;
  DestRecordSet := TDBAccessUtils.GetIRecordSet(FUpdateQuery as TCustomDADataSet);

  CopyPropR(prEnableBoolean);
end;

procedure TCustomMyDataSetUpdater.CheckUpdateSQL(const SQL: string;
  const StatementTypes: TStatementTypes; UseGenerator: boolean = True);
var
  ICommand: TCRCommand;
  ParamInfo: TDAParamInfo;
  Offset, i: integer;
begin
  inherited;

  if FParamsInfo.Count = 0 then
    Exit;

  if UseSQLGeneratorParams(StatementTypes) and
    not ((stRefresh in StatementTypes) and (TDBAccessUtils.GetFullRefresh(FDataSet) or FDataSet.ReadOnly)) then begin
    ICommand := TDBAccessUtils.GetICommand(FUpdateQuery);
    for i := 0 to FParamsInfo.Count - 1 do begin
      ParamInfo := FParamsInfo.Items[i];
      Offset := FDataSetService.SQLGenerator.GetParamOffset(ParamInfo);
      ParamInfo.StartPosition := ParamInfo.StartPosition + Offset;
      ParamInfo.EndPosition := ParamInfo.EndPosition + Offset;
    end;
    ICommand.ParamsInfo.Assign(FParamsInfo);
  end;
end;

function TCustomMyDataSetUpdater.IsRefreshQuickField(FieldDesc: TFieldDesc): boolean;
begin
  Result := TMySQLFieldDesc(FieldDesc).MySQLType = FIELD_TYPE_TIMESTAMP;
end;

procedure TCustomMyDataSetUpdater.SaveMaxRefreshQuickValue(FieldDesc: TFieldDesc; const Value: variant);
var
  Field: TMySQLFieldDesc;
  CurrValue: TDateTime;
begin
  CurrValue := 0;
  if (not VarIsEmpty(Value)) and (not VarIsNull(Value)) then
    CurrValue := Value;
  Field := TMySQLFieldDesc(GetIRecordSet.FindField(FieldDesc.Name));
  if (Field <> nil) and (Field.TableInfo <> nil) and (Field = TMyTableInfo(Field.TableInfo).TimestampField) then begin
    if TMyTableInfo(Field.TableInfo).MaxTimestamp < CurrValue then
      TMyTableInfo(Field.TableInfo).MaxTimestamp := CurrValue;
  end;
end;

function TCustomMyDataSetUpdater.PerformLock: boolean;
begin
//  if not TDBAccessUtils.GetFetchAll(FDataSet) then
//    DatabaseError(SLockVsFetchAll);

  Result := inherited PerformLock;
end;

function TCustomMyDataSetUpdater.LockCompare(const Value1, Value2: variant): boolean;
var
  DateTime1, DateTime2: TDateTime;
  Hour, Min, Sec1, MSec1, Sec2, MSec2: Word;
begin
  Result := inherited LockCompare(Value1, Value2);
  if not Result and (VarType(Value1) = varDate) and (VarType(Value2) = varDate) then begin
    DateTime1 := Value1;
    DecodeTime(DateTime1, Hour, Min, Sec1, MSec1);
    ReplaceTime(DateTime1, EncodeTime(Hour, Min, 0, 0));
    DateTime2 := Value2;
    DecodeTime(DateTime2, Hour, Min, Sec2, MSec2);
    ReplaceTime(DateTime2, EncodeTime(Hour, Min, 0, 0));
    Result := (DateTime1 = DateTime2) and (Abs(Sec1 * 1000 + MSec1 - (Sec2 * 1000 + MSec2)) < 1000);
  end;
end;

{ TCustomMyDataSetService }

constructor TCustomMyDataSetService.Create(AOwner: TMemDataSet);
begin
  inherited;

  FAutoIncrementReadOnly := True;
  FSaveBlobsAsHex := True;
end;

destructor TCustomMyDataSetService.Destroy;
begin
  FUpdater := nil;
  inherited;
end;

procedure TCustomMyDataSetService.CreateDataSetUpdater;
begin
  SetDataSetUpdater(TCustomMyDataSetUpdater.Create(Self));
end;

procedure TCustomMyDataSetService.SetDataSetUpdater(Value: TDataSetUpdater);
begin
  inherited;

  FUpdater := TCustomMyDataSetUpdater(Value);
end;

procedure TCustomMyDataSetService.CreateSQLGenerator;
begin
  SetSQLGenerator(TCustomMySQLGenerator.Create(TDASQLGeneratorService));
end;

function TCustomMyDataSetService.DetectCanModify: boolean;
begin
  Assert(GetIRecordSet <> nil, 'FIRecordSet must be setted to this time');

  Result := inherited DetectCanModify or
    not (FDataSet.ReadOnly or FDataSet.UniDirectional) and
    (FIsAnyFieldCanBeModified or
    (FDataSet.SQLInsert.Count > 0) or
    (FDataSet.SQLUpdate.Count > 0) or
    (FDataSet.SQLDelete.Count > 0));
end;

procedure TCustomMyDataSetService.InitCursor;
var
  Field: TField;
  FieldDesc: TMySQLFieldDesc;
  i: integer;
begin
  inherited;

  for i := FDataSet.Fields.Count - 1 downto 0 do begin
    Field := FDataSet.Fields[i];

    if Field.FieldKind = fkData then begin
      FieldDesc := TMySQLFieldDesc(FDataSet.GetFieldDesc(Field));

      if FieldDesc.IsAutoIncrement then begin
        if FDataSet.Options.SetFieldsReadOnly and FAutoIncrementReadOnly then
          Field.ReadOnly := True;

      {$IFNDEF FPC}
        Field.AutoGenerateValue := arAutoInc;
      {$ENDIF}
      end;
    end;
  end;
end;

procedure TCustomMyDataSetService.FillFieldsDefaultValues;

  // Must be sync with MyClasses ConvertToDateTime!!!
  function DateTimeFromStr(const Def: string; FieldDesc: TMySQLFieldDesc; var Res: TDateTime): boolean;

    function WordAt(Off: integer): word;
    begin
      Result := Byte(Def[Off + 1]) - $30 {Ord('0')};
      Result := Result * 10 + (Byte(Def[Off + 2]) - $30);
    end;

    function IntAt(Off: integer): integer;
    begin
      Result := Byte(Def[Off + 1]) - $30 {Ord('0')};
      Result := Result * 10 + (Byte(Def[Off + 2]) - $30);
      Result := Result * 10 + (Byte(Def[Off + 3]) - $30);
      Result := Result * 10 + (Byte(Def[Off + 4]) - $30);
    end;

    function HourAt(var Off: integer): cardinal;
    begin
      if Byte(Def[Off + 1]) = Byte('-') then
        Inc(Off);
      Result := 0;
      while Byte(Def[Off + 1]) <> Byte(':') do begin
        if Result >= 1000 then
          DatabaseErrorFmt('Wrong time format at field %s', [FieldDesc.Name]);

        Result := Result * 10 + cardinal(Byte(Def[Off + 1]) - $30 {Ord('0')});
        Inc(Off);
      end;
    end;

    function MSecAt(Off: integer; Decimals: integer): cardinal;
    var
      i: integer;
    begin
      Result := 0;
      if Decimals > 0 then begin
        for i := 1 to Decimals do
          Result := Result * 10 + cardinal(Byte(Def[Off + i]) - $30 {Ord('0')});
        for i := Decimals + 1 to 6 do
          Result := Result * 10;
      end;
    end;

    function Year2: integer;
    begin
      Result := WordAt(0);
      if Result >= 70 then
        Result := 1900 + Result
      else
        Result := 2000 + Result;
    end;

  const
    HoursPerDay = 24;

  var
    IsNegative: boolean;
    Hour: Cardinal;
    dt: TDateTime;
    Off: integer;
  begin
    Result := True;

    case FieldDesc.MySQLType of
      FIELD_TYPE_TIMESTAMP:
        case FieldDesc.Length of
          21..26: // YYYY-MM-DD HH:MM:SS.Z ..  YYYY-MM-DD HH:MM:SS.ZZZZZZ
            Result := TryEncodeDateTime(IntAt(0), WordAt(5), WordAt(8), WordAt(11), WordAt(14), WordAt(17),
              MSecAt(20, FieldDesc.Scale) div 1000, Res);
          19: // YYYY-MM-DD HH:MM:SS
            Result := TryEncodeDateTime(IntAt(0), WordAt(5), WordAt(8), WordAt(11), WordAt(14), WordAt(17), 0, Res);
          14: // YYYYMMDDHHMMSS
            Result := TryEncodeDateTime(IntAt(0), WordAt(4), WordAt(6), WordAt(8), WordAt(10), WordAt(12), 0, Res);
          12: // YYMMDDHHMMSS
            Result := TryEncodeDateTime(Year2, WordAt(2), WordAt(4), WordAt(6), WordAt(8), WordAt(10), 0, Res);
          10: // YYMMDDHHMM
            Result := TryEncodeDateTime(Year2, WordAt(2), WordAt(4), WordAt(6), WordAt(8), 0, 0, Res);
          8:  // YYYYMMDD
            Result := TryEncodeDate(IntAt(0), WordAt(4), WordAt(6), Res);
          6:  // YYMMDD
            Result := TryEncodeDate(Year2, WordAt(2), WordAt(4), Res);
          4:  // YYMM
            Result := TryEncodeDate(Year2, WordAt(2), 1, Res);
          2:  // YY
            Result := TryEncodeDate(Year2, 1, 1, Res);
          else
            Assert(False, 'Invalid FIELD_TYPE_TIMESTAMP FieldDesc.Length (' + IntToStr(FieldDesc.Length) + ')');
        end;
      FIELD_TYPE_DATETIME: begin // YYYY-MM-DD HH:MM:SS
        Result := TryEncodeDate(IntAt(0), WordAt(5), WordAt(8), Res);
        if Result then begin
          Result := TryEncodeTime(WordAt(11), WordAt(14), WordAt(17), 0, dt);
          if Res >= 0 then
            Res := Res + dt
          else
            Res := Res - dt;
        end;
      end;
      FIELD_TYPE_DATE, FIELD_TYPE_NEWDATE: begin // YYYY-MM-DD
        Result := TryEncodeDate(IntAt(0), WordAt(5), WordAt(8), Res);
      end;
      FIELD_TYPE_TIME: begin // HH:MM:SS
        IsNegative := Byte(Def[1]) = Byte('-');
        Off := 0;
        Hour := HourAt(Off); // don't replace - Off is var parameter
        Res := (Hour * 3600 + WordAt(Off + 1) * 60 + WordAt(Off + 4)) / SecsPerDay;
        if IsNegative then
          Res := - Res;
      end;
    end;
  end;

var
  MetaData: TDAMetaData;
  TableName, Schema: string;
  p: integer;
  NameField, DefField: TField;
  Field: TField;
  FieldDesc: TMySQLFieldDesc;
  FldName, Def: string;
  dt: TDateTime;
  v: Variant;
begin
  if not FDataSet.Options.DefaultValues or (FDataSet.Fields.Count = 0) or (GetIRecordSet.UpdatingTableInfo = nil) then
    Exit;

  TableName := GetIRecordSet.UpdatingTableInfo.TableNameFull;
  p := Pos('.', TableName);
  if p > 0 then begin
    Schema := Copy(TableName, 1, p - 1);
    TableName := Copy(TableName, p + 1, Length(TableName));
  end
  else begin
    GetIConnection.GetProp(prDatabase, v);
    Schema := v;
  end;

  MetaData := UsedConnection.CreateMetaData;
  try
    MetaData.MetaDataKind := 'Columns';
    MetaData.Restrictions.Text := 'table_schema=' + Schema +
      #13#10'table_name=' + TableName;

    MetaData.Open;
    NameField := MetaData.FieldByName('COLUMN_NAME');
    DefField := MetaData.FieldByName('DEFAULT_VALUE');
    while not MetaData.Eof do begin
      if not DefField.IsNull then begin
        FldName := NameField.AsString;
        FieldDesc := GetIRecordSet.FindField(FldName) as TMySQLFieldDesc;

        if FieldDesc <> nil then begin
          Field := FDataSet.GetField(FieldDesc);
          if Field <> nil then begin
            Def := DefField.AsString;
            if DefaultExpressionOldBehavior then begin
              case Field.DataType of
                ftBoolean:
                  Field.DefaultExpression := BoolToStr(Def <> '0', True);
                ftFloat, ftBCD{$IFDEF VER6P}, ftFMTBCD{$ENDIF}:
                  Field.DefaultExpression := StringReplace(Def, '.', {$IFDEF USE_FORMATSETTINGS}FormatSettings.{$ENDIF}DecimalSeparator, [rfReplaceAll]);
                ftDateTime:
                  if (Def <> '') and DateTimeFromStr(Def, FieldDesc, dt) then
                    Field.DefaultExpression := DateTimeToStr(dt);
                ftDate:
                  if (Def <> '') and DateTimeFromStr(Def, FieldDesc, dt) then
                    Field.DefaultExpression := DateToStr(dt);
                ftTime:
                  if (Def <> '') and DateTimeFromStr(Def, FieldDesc, dt) then
                    Field.DefaultExpression := TimeToStr(dt);
                else
                  Field.DefaultExpression := Def;
              end;
            end
            else begin
              if Def <> 'CURRENT_TIMESTAMP' then
                if (Field.DataType in [ftDateTime, ftDate, ftTime]) and
                  ((Def = '') or not DateTimeFromStr(Def, FieldDesc, dt)) then
                  Def := ''
                else
                  Def := AnsiQuotedStr(Def, '''');
              Field.DefaultExpression := Def;
            end;
          end;
        end;
      end;
      MetaData.Next;
    end;
  finally
    MetaData.Free;
  end;
end;

procedure TCustomMyDataSetService.SetFieldOrigin(Field: TField; FieldDesc: TCRFieldDesc);
var
  TblAlias: string;
begin
  if FieldDesc.TableInfo <> nil then begin
    TblAlias := FieldDesc.TableInfo.TableAlias;
    if TblAlias = '' then
      TblAlias := FieldDesc.TableInfo.TableName;
    TblAlias := MySQLInfo.NormalizeName(TblAlias, False, True);
    Field.Origin := TblAlias + '.' + FieldDesc.ActualName;
  end
  else
    Field.Origin := FieldDesc.ActualName;
end;

function TCustomMyDataSetService.GetRecCount: integer;
var
  UQ: TCustomDADataSet;
  i: integer;
  MonitorClass: TDASQLMonitorClass;
  MessageID: cardinal;
  s: string;
begin
  Result := 0;
  if (not IsFetchAll and FDataSet.Options.QueryRecCount) // DefaultResultSet with FetchAll = False
    and not ((FDataSet.Params.Count > 0) and (FDataSet.Params[0].ParamType = ptResult)) then begin // Current SQL does not have RETURN parameter

    FUpdater.CheckUpdateQuery(stCustom);
    UQ := FUpdater.UpdateQuery as TCustomDADataSet;

    s := Trim(FDataSet.SQLRecCount.Text);
    if s = '' then
      s := FSQLGenerator.GenerateRecCountSQL;
    if s = '' then
      Exit;
    UQ.SQL.Text := s;

    UQ.Macros.Assign(FDataSet.Macros);
    for i := 0 to FDataSet.Params.Count - 1 do
      UQ.Params[i].Assign(FDataSet.Params[i]);

    MonitorClass := TDASQLMonitorClass(TDBAccessUtils.SQLMonitorClass(UsedConnection));
    if not TDBAccessUtils.GetLockDebug(FDataSet) and (MonitorClass.HasMonitor or FDataSet.Debug) then
      MonitorClass.SQLExecute(FDataSet, s, UQ.Params, 'Get RecCount', MessageID, True);

    FInGetRecCount := True;
    try
      UQ.Execute;
      Result := UQ.Fields[0].AsInteger;
    finally
      FInGetRecCount := False;
    end;

    if not TDBAccessUtils.GetLockDebug(FDataSet) and (MonitorClass.HasMonitor or FDataSet.Debug) then
      MonitorClass.SQLExecute(FDataSet, s, UQ.Params, 'Get RecCount', MessageID, False);
  end
  else
    Result := inherited GetRecCount;
end;

procedure TCustomMyDataSetService.BreakExec;
var
  UQ: TCustomDADataSet;
begin
  if FInGetRecCount then
    if FUpdater.UpdateQuery <> nil then begin
      UQ := FUpdater.UpdateQuery as TCustomDADataSet;
      UQ.BreakExec;
    end;
end;

function TCustomMyDataSetService.Executing: boolean;
begin
  Result := FInGetRecCount;
end;

procedure TCustomMyDataSetService.SetNumberRange(FieldDef: TFieldDef);
var
  Field: TField;
  FieldDesc: TMySQLFieldDesc;
{$IFDEF VER6P}
{$IFNDEF FPC}
  e: Extended;
{$ENDIF}
{$ENDIF}

begin
  Field := FDataSet.FindField(FieldDef.Name);
  if (Field <> nil)
    and (Field is TNumericField) then begin
    FieldDesc := TMySQLFieldDesc(FDataSet.GetFieldDesc(Field));
    case FieldDesc.MySQLType of // Must be sync with ConvertMySQLTypeToInternalFormat
      // Integer fields
      FIELD_TYPE_DECIMAL, FIELD_TYPE_NEWDECIMAL: begin // DECIMAL
        if Field is TFloatField then begin
          TFloatField(Field).MaxValue :=
            IntPower(10, FieldDesc.Length - FieldDesc.Scale) -
            IntPower(10, - Integer(FieldDesc.Scale));
          TFloatField(Field).MinValue := - TFloatField(Field).MaxValue;
        end
        else
        if Field is TBCDField then begin
          TBCDField(Field).MaxValue :=
            IntPower(10, FieldDesc.Length - FieldDesc.Scale) -
            IntPower(10, - Integer(FieldDesc.Scale));
          TBCDField(Field).MinValue := - TBCDField(Field).MaxValue;
        end
        else
      {$IFDEF VER6P}
      {$IFNDEF FPC}
        if Field is TFMTBCDField then begin
          e :=
            IntPower(10, FieldDesc.Length - FieldDesc.Scale) -
            IntPower(10, - Integer(FieldDesc.Scale));
          TFMTBCDField(Field).MaxValue := FloatToStr(e);
          TFMTBCDField(Field).MinValue := FloatToStr(- e);
        end
        else
      {$ENDIF}
      {$ENDIF}
          Assert(False, Field.ClassName);
      end;
      FIELD_TYPE_TINY: // TINYINT
        if FieldDesc.IsUnsigned then
        begin
          TIntegerField(Field).MinValue := 0;
          TIntegerField(Field).MaxValue := 255;
        end
        else
        begin
          TIntegerField(Field).MinValue := -128;
          TIntegerField(Field).MaxValue := 127;
        end;

      FIELD_TYPE_SHORT: // SMALLINT
        if FieldDesc.IsUnsigned then
        begin
          TIntegerField(Field).MinValue := 0;
          TIntegerField(Field).MaxValue := 65535;
        end
        else
        begin
          TIntegerField(Field).MinValue := -32768;
          TIntegerField(Field).MaxValue := 32767;
        end;

      FIELD_TYPE_LONG, FIELD_TYPE_LONGLONG: // INT
        if Field is {$IFNDEF FPC}TIntegerField{$ELSE}TLongintField{$ENDIF} then
          if FieldDesc.IsUnsigned then
          begin
            TIntegerField(Field).MinValue := 0;
            TIntegerField(Field).MaxValue := 0; // 4294967295; - not supported by Delphi
          end
          else
          begin
            TIntegerField(Field).MinValue := -2147483647;
            TIntegerField(Field).MaxValue := 2147483647;
          end;

      // FIELD_TYPE_LONGLONG:; // BIGINT - does not need to set bounds

      FIELD_TYPE_INT24: begin// MEDIUMINT
        // ??? Error in Delphi? Does not set range value
        // May be d5/d6?

        Assert(Field is {$IFNDEF FPC}TIntegerField{$ELSE}TLongintField{$ENDIF});
        if FieldDesc.IsUnsigned then
        begin
          TIntegerField(Field).MinValue := 0;
          TIntegerField(Field).MaxValue := 16777215;
        end
        else
        begin
          TIntegerField(Field).MinValue := -8388608;
          TIntegerField(Field).MaxValue := 8388607;
        end;
      end;

      // Float fields
      FIELD_TYPE_FLOAT: // FLOAT
      begin
        TFloatField(Field).Precision := FieldDesc.Length;
        TFloatField(Field).MinValue := -3.402823466E+38;
        TFloatField(Field).MaxValue :=  3.402823466E+38;
      end;
      FIELD_TYPE_DOUBLE: // DOUBLE
      begin
        TFloatField(Field).Precision := FieldDesc.Length;
        TFloatField(Field).MinValue := -1.7976931348623157E+308;
        TFloatField(Field).MaxValue :=  1.7976931348623157E+308;
      end;

      FIELD_TYPE_YEAR:
      begin
        Assert(Field is {$IFNDEF FPC}TIntegerField{$ELSE}TLongintField{$ENDIF});
        case FieldDesc.Length of
          2: begin
            TIntegerField(Field).MinValue := 0;
            TIntegerField(Field).MaxValue := 99;
          end;
          4: begin
            TIntegerField(Field).MinValue := 0;
            TIntegerField(Field).MaxValue := 255;
          end;
          else
            Assert(False);
        end;
      end;
    end;
  end;
end;

procedure TCustomMyDataSetService.WriteFieldXMLDataType(Field: TField; FieldDesc: TFieldDesc; const FieldAlias: string; XMLWriter: XMLTextWriter);
begin
  inherited;

  if FieldDesc is TMySQLFieldDesc then begin
    if TMySQLFieldDesc(FieldDesc).IsAutoIncrement
      and not (Field.Required and not Field.ReadOnly) // Already writed in MemDS
    then
      XmlWriter.WriteAttributeString('rs:maybenull', 'false');
  end;
end;

procedure TCustomMyDataSetService.WriteFieldXMLAttributeType(Field: TField; FieldDesc: TFieldDesc; const FieldAlias: string; XMLWriter: XMLTextWriter);
begin
  inherited;

  if FieldDesc is TMySQLFieldDesc then begin
    if TMySQLFieldDesc(FieldDesc).MySQLType = FIELD_TYPE_TIMESTAMP then
      XmlWriter.WriteAttributeString('rs:rowver', 'true');
  end;
end;

function TCustomMyDataSetService.GetFieldXMLValue(Field: TField; FieldDesc: TFieldDesc): WideString;
begin
  if (FieldDesc.DataType = dtBlob) and not FSaveBlobsAsHex then
    Result := TMemDSUtils.GetBlob(FDataSet, FieldDesc).AsWideString
  else
    Result := inherited GetFieldXMLValue(Field, FieldDesc);
end;

function TCustomMyDataSetService.SetProp(Prop: integer; const Value: variant): boolean;
begin
  Result := True;
  case Prop of
    prCheckRowVersion:
      TCustomMySQLGenerator(SQLGenerator).CheckRowVersion := Value;
    prLockRecordType:
      TCustomMySQLGenerator(SQLGenerator).LockRecordType := TLockRecordTypeI(Value);
    prAutoIncrementReadOnly:
      FAutoIncrementReadOnly := Value;
    prSaveBlobsAsHex:
      FSaveBlobsAsHex := Value;
  else
    Result := inherited SetProp(Prop, Value);
  end;
end;

// Open next rowset in statement. if rowset is not returned then OpenNext returns False. If statement has error, then exception is raised
function TCustomMyDataSetService.OpenNext: boolean;
var
  v: variant;
begin
  if not FDataSet.Active then begin
    FDataSet.Open;
    Result := True;
  end
  else begin
    BeginConnection;
    try
      if FDataSet.Prepared then
        DatabaseError(SOpenNextPreparedSQL);
      if IsFetchAll then
        DatabaseError(SOpenNextVsFetchAll);

      FDataSet.Close;
      FDataSet.Unprepare;

      GetIRecordSet.GetProp(prIsCanOpenNext, v);
      Result := v;

      if Result then
        try
          GetIRecordSet.SetProp(prOpenNext, True);
          FDataSet.FieldDefs.Updated := False;
          FDataSet.Open;
        finally
          GetIRecordSet.SetProp(prOpenNext, False);
        end;
    finally
      EndConnection;
    end;
  end;
end;

function TCustomMyDataSetService.GetIConnection: TMySQLConnection;
begin
  Result := TMySQLConnection(TDBAccessUtils.GetIConnection(UsedConnection));
  Assert(Result <> nil); //upd should be error
end;

function TCustomMyDataSetService.GetIRecordSet: TMySQLRecordSet;
begin
  Result := TMySQLRecordSet(inherited GetIRecordSet);
end;

{ TCustomMyDumpProcessor }

constructor TCustomMyDumpProcessor.Create(Owner: TDADump);
begin
  inherited;

  FBackupData := True;
{$IFDEF VER12P}
  FEncoding := Encoding.Default;
{$ENDIF}
end;

function TCustomMyDumpProcessor.SetProp(Prop: integer; const Value: variant): boolean;
begin
  Result := True;
  case Prop of
    prBackupTables:
      FBackupTables := Value;
    prBackupViews:
      FBackupViews := Value;
    prBackupData:
      FBackupData := Value;
    prAddLock:
      FAddLock := Value;
    prDisableKeys:
      FDisableKeys := Value;
    prHexBlob:
      FHexBlob := Value;
    prUseExtSyntax:
      FUseExtSyntax := Value;
    prUseDelayedIns:
      FUseDelayedIns := Value;
    prCommitBatchSize:
      FCommitBatchSize := Value;
    prInsertType:
      FInsertType := _TMyInsertType(Value);
    prFieldsAsString:
      FFieldsAsString := Value;
  else
    Assert(False, IntToStr(Prop));
    Result := False;
  end;
end;

function TCustomMyDumpProcessor.GetProp(Prop: integer; var Value: variant): boolean;
begin
  Result := True;
  case Prop of
    prBackupTables:
      Value := FBackupTables;
    prBackupViews:
      Value := FBackupViews;
    prBackupData:
      Value := FBackupData;
    prAddLock:
      Value := FAddLock;
    prDisableKeys:
      Value := FDisableKeys;
    prHexBlob:
      Value := FHexBlob;
    prUseExtSyntax:
      Value := FUseExtSyntax;
    prUseDelayedIns:
      Value := FUseDelayedIns;
    prCommitBatchSize:
      Value := FCommitBatchSize;
    prInsertType:
      Value := Variant(FInsertType);
    prFieldsAsString:
      Value := FFieldsAsString;
  else
    Assert(False, IntToStr(Prop));
    Result := False;
  end;
end;

procedure TCustomMyDumpProcessor.Backup(Query: string);
{$IFDEF VER12P}
const
  Utf8BOM: array[1..3] of byte = ($EF, $BB, $BF);
  UnicodeBOM: array[1..2] of byte = ($FF, $FE);
{$ENDIF}
var
  IConnection: TMySQLConnection;
  v: Variant;
begin
  IConnection := TMySQLConnection(TDBAccessUtils.GetIConnection(GetConnection));
  IConnection.GetProp(prUseUnicode, v);
  FUseUnicode := v;

  if FUseUnicode then
    FCharset := 'utf8'
  else begin
    IConnection.GetProp(prCharset, v);
    FCharset := LowerCase(v);
  end;

{$IFDEF VER12P}
  if GetStream <> nil then begin
    if FUseUnicode then begin
      FEncoding := Encoding.Unicode;
      GetStream.WriteBuffer(UnicodeBOM, Length(UnicodeBOM));
    end
    else
    if LowerCase(FCharset) = 'utf8' then begin
      FEncoding := Encoding.UTF8;
      GetStream.WriteBuffer(Utf8BOM, Length(Utf8BOM));
    end
    else
      FEncoding := Encoding.Default;
  end;

  inherited;
{$ELSE}
  IConnection.SetProp(prUseUnicode, False);
  try
    inherited;
  finally
    IConnection.SetProp(prUseUnicode, FUseUnicode);
  end;
{$ENDIF}
end;

{$IFDEF VER12P}
procedure TCustomMyDumpProcessor.Add(const Line: string);
var
  buf: TBytes;
begin
  if GetStream = nil then
    inherited
  else begin
    buf := FEncoding.GetBytes(Line + #$D#$A);
    GetStream.WriteBuffer(buf[0], Length(buf));
  end;
end;
{$ENDIF}

{$IFNDEF NEXTGEN}
procedure TCustomMyDumpProcessor.AddAnsiLine(const Line: AnsiString);
{$IFDEF VER12P}
var
  ws: WideString;
{$ENDIF}
begin
  if GetStream = nil then begin
    if FUseUnicode then
      Add(string(CRFunctions.UTF8Decode(Line)))
    else
      Add(string(Line))
  end
  else begin
  {$IFDEF VER12P}
    if FUseUnicode then begin
      ws := CRFunctions.UTF8Decode(Line) + #$D#$A;
      GetStream.WriteBuffer(ws[1], Length(ws) * sizeof(WideChar));
    end
    else
  {$ENDIF}
    begin
      GetStream.WriteBuffer(Line[1], Length(Line));
      GetStream.WriteBuffer(AnsiString(#$D#$A), 2);
    end;
  end
end;
{$ENDIF}

function TCustomMyDumpProcessor.CreateQuery: TCustomDADataSet;
var
  RecordSet: TCRRecordSet;
begin
  Result := GetConnection.CreateDataSet;
  TDBAccessUtils.CheckConnection(Result);
  Result.ReadOnly := True;
  Result.UniDirectional := True;
  Result.Options.QueryRecCount := False;
  Result.Options.LongStrings := False; // To prevent MySQL bug

  RecordSet := TDBAccessUtils.GetIRecordSet(Result);
  RecordSet.SetProp(prNullForZeroDate, False);
  RecordSet.SetProp(prCreateConnection, False);
  RecordSet.SetProp(prEnableBoolean, False);
  RecordSet.SetProp(prBinaryAsString, False);
end;

procedure TCustomMyDumpProcessor.AddSettings;
begin
  if FCharset <> '' then begin
    Add('/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;');
    Add('/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;');
    Add('/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;');
    Add('/*!40101 SET NAMES ' + FCharset + ' */;')
  end;

  if FBackupTables or FBackupData or FBackupViews then begin
    Add('/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;');
    Add('/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE=''NO_AUTO_VALUE_ON_ZERO'' */;');
  end;
end;

procedure TCustomMyDumpProcessor.RestoreSettings;
begin
  if FBackupTables or FBackupData or FBackupViews then begin
    Add('/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;');
    Add('/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;');
  end;

  if FCharset <> '' then begin
    Add('/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;');
    Add('/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;');
    Add('/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;');
  end;
end;

procedure TCustomMyDumpProcessor.BackupObjects(const Query: string);
var
  IConnection: TMySQLConnection;
  TableCount: integer;
{$IFNDEF NEXTGEN}
  TmpBuf: AnsiString;
{$ENDIF}

  procedure BackupTablesAndData;
  var
    MyQueryView: TCustomDADataSet;

    function GetIsView(const TableName: string; TablesList: TStringList = nil): boolean;
    var
      Database: string;
      ObjName: string;
      NewSQL, WhereSQL: string;
      v: variant;
      i: integer;
    begin
      Result := False;
      if (IConnection.ServerPrimaryVer < 5) or (TableName = '') then
        Exit;

      MySQLInfo.SplitObjectName(TableName, Database, ObjName);
      Database := MySQLInfo.NormalizeName(Database, False, True);
      ObjName := MySQLInfo.NormalizeName(ObjName, False, True);

      if MyQueryView = nil then begin
        MyQueryView := GetConnection.CreateDataSet;
        MyQueryView.ReadOnly := True;
        //MyQueryView.FetchAll := True;

        if Database = '' then begin
          IConnection.GetProp(prDatabase, v);
          Database := v;
        end;

        NewSQL := 'SHOW TABLE STATUS FROM ' + QuoteName(Database);
        if (GetTables.Count <> 0) and Assigned(TablesList) and (TablesList.Count > 0) then begin
          WhereSQL := 'WHERE NAME IN (';
          for i := 0 to TablesList.Count - 1 do begin
            WhereSQL := WhereSQL +  AnsiQuotedStr(TablesList[i], '''');
            if (i = TablesList.Count - 1) then
              WhereSQL := WhereSQL + ')'
            else
              WhereSQL := WhereSQL + ',';
          end;
          NewSQL := NewSQL + DALineSeparator + WhereSQL;
        end;
        MyQueryView.SQL.Text := NewSQL;
        MyQueryView.Open;
      end;

      if MyQueryView.LocateEx('Name', ObjName, [lxCaseInsensitive]) then
        Result := MyQueryView.FieldByName('Engine').AsString = '';
    end;

    procedure BackupTable(TableName: string; TableNum: integer; IsView: boolean);
    var
      KeyAndDataFields: TKeyAndDataFields;

      procedure GetCurrentRow(CurrentRowSB: {$IFDEF NEXTGEN}StringBuilder{$ELSE}AnsiStringBuilder{$ENDIF});
      var
        OldCurrentRowSBLen: integer;

        procedure ProcessField(Field: TField);
        var
          SValue: {$IFDEF NEXTGEN}string{$ELSE}AnsiString{$ENDIF};
          sa: AnsiString;
          FieldDesc: TMySQLFieldDesc;
          Blob: TBlob;
          sbOffset: integer;
        {$IFDEF VER12P}
          ws: WideString;
        {$ENDIF}
          Piece: PPieceHeader;
          Value: variant;
        {$IFNDEF NEXTGEN}
          Len: integer;
        {$ENDIF}
        begin
          if CurrentRowSB.Length > OldCurrentRowSBLen then
            CurrentRowSB.Append(',');

          if Field.DataSet = FQuery then
            FieldDesc := FQuery.GetFieldDesc(Field) as TMySQLFieldDesc
          else
            FieldDesc := FQuery.GetFieldDesc(Field.FieldName) as TMySQLFieldDesc; // Just in case.

          Blob := nil;
          if FieldDesc.IsBlob then
            Blob := TMemDSUtils.GetBlob(FQuery, FieldDesc);

          if Field.IsNull then
            CurrentRowSB.Append('NULL')
          else begin
            if FHexBlob and
              ((FieldDesc.IsBinary and (FieldDesc.MySQLType in [FIELD_TYPE_VAR_STRING, FIELD_TYPE_VARCHAR, FIELD_TYPE_STRING])) or
               (FieldDesc.DataType = dtBlob)) then begin
              if FieldDesc.DataType = dtBlob then begin
                Piece := Blob.FirstPiece;
                SetLength(SValue, Integer(Blob.Size) * 2);
                sbOffset := 0;
                while Piece <> nil do begin
                  BinToHex(PtrOffset(Piece, sizeof(TPieceHeader)), {$IFDEF NEXTGEN}PChar{$ELSE}PAnsiChar{$ENDIF}({$IFDEF NEXTGEN}PChar{$ELSE}PAnsiChar{$ENDIF}(SValue) + sbOffset), Piece.Used);
                  sbOffset := sbOffset + Integer(Piece.Used) * 2;
                  Piece := Piece.Next;
                end;
              end
              else begin
                // dtString, dtExtString, dtWideString, dtExtWideString, dtBytes, dtVarBytes, dtExtVarBytes
              {$IFDEF NEXTGEN}
                if FieldDesc.DataType in [dtBytes, dtVarBytes, dtExtVarBytes] then
                  sa := AnsiString(Field.AsBytes)
                else
                  sa := AnsiString(Field.AsString);
              {$ELSE}
                sa := AnsiString(Field.{$IFDEF VER12P}AsAnsiString{$ELSE}AsString{$ENDIF});
              {$ENDIF}

                SetLength(SValue, Length(sa) * 2);
                BinToHex(PAnsiChar(sa), {$IFDEF NEXTGEN}PChar{$ELSE}PAnsiChar{$ENDIF}(SValue), Length(sa));
              end;

              if Length(SValue) > 0 then begin
                CurrentRowSB.Append('0x');
                CurrentRowSB.Append(SValue);
              end
              else
                CurrentRowSB.Append('''''');
            end
            else begin
            {$IFDEF VER12P}
              if FUseUnicode and
                (FieldDesc.DataType in [dtWideString, dtExtWideString]) then begin
                ws := Field.AsString;
                ws := IConnection.EscapeAndQuoteWideStr(ws, Length(ws));
                CurrentRowSB.Append(CRFunctions.UTF8Encode(ws));
              end
              else
            {$ENDIF}
            {$IFNDEF NEXTGEN}
              if (FieldDesc.DataType in [dtString, dtExtString]) then begin
                if Field.DataSize > Length(TmpBuf) then
                  SetLength(TmpBuf, Field.DataSize);
                if not Field.GetData(PAnsiChar(TmpBuf)) then
                  Len := 0
                else
                  Len := StrLen(PAnsiChar(TmpBuf));

                if FieldDesc.MySQLType in [FIELD_TYPE_DECIMAL, FIELD_TYPE_TINY, FIELD_TYPE_SHORT,
                  FIELD_TYPE_LONG, FIELD_TYPE_FLOAT,  FIELD_TYPE_DOUBLE,
                  FIELD_TYPE_LONGLONG, FIELD_TYPE_INT24, FIELD_TYPE_YEAR, FIELD_TYPE_NEWDECIMAL]
                then
                  CurrentRowSB.Append(TmpBuf, 0, Len)
                else
                if FieldDesc.MySQLType in [FIELD_TYPE_TIMESTAMP, FIELD_TYPE_DATE, FIELD_TYPE_TIME,
                  FIELD_TYPE_DATETIME, FIELD_TYPE_NEWDATE]
                then begin
                  CurrentRowSB.Append('''');
                  CurrentRowSB.Append(TmpBuf, 0, Len);
                  CurrentRowSB.Append('''');
                end
                else
                  CurrentRowSB.Append(IConnection.EscapeAndQuoteStr(TmpBuf, Len));
              end
              else
            {$ENDIF}
              begin
                Value := Unassigned;
                if Blob = nil then
                  Value := Field.AsVariant
                else begin
                  TVarData(Value).VType := varSharedObject;
                  TVarData(Value).VPointer := Blob;
                end;

                // Data already is encoded in Unicode, therefore there's no need to encode it once again
                IConnection.AppendValueToSQL(CurrentRowSB, FieldDesc.DataType, Value, False,
                  {$IFDEF VER12P}(Blob <> nil) and FUseUnicode{$ELSE}False{$ENDIF} {$IFDEF HAVE_COMPRESS}, False{$ENDIF});
              end;
            end;
          end;
        end;

      var
        i: integer;
      begin
        OldCurrentRowSBLen := CurrentRowSB.Length;

        if Length(KeyAndDataFields.DataFieldDescs) = 0 then begin
          for i := 0 to FQuery.FieldCount - 1 do
            ProcessField(FQuery.Fields[i]);
        end
        else
          for i := 0 to Length(KeyAndDataFields.DataFieldDescs) - 1 do
            ProcessField(FQuery.GetField(KeyAndDataFields.DataFieldDescs[i]));
      end;

    var
      InsSize, RecordCount: integer;
      s: string;
      CurrentRowSB: {$IFDEF NEXTGEN}StringBuilder{$ELSE}AnsiStringBuilder{$ENDIF};
      InsHeader: string;
      NeedInsHeader: boolean;
      FieldList, FieldName: string;
      i, p: integer;
      SQLSelect1: string;
      ShortTableName: string;
      dbName: string;
      ReplaceTableNameNeed: boolean;
      v: variant;

      procedure GetFieldList(var List: string);
      var
        j: integer;
      begin
        TDBAccessUtils.GetKeyAndDataFields(FQuery, KeyAndDataFields, False);
        for j := 0 to Length(KeyAndDataFields.DataFieldDescs) - 1 do begin
          FieldName := QuoteName(KeyAndDataFields.DataFieldDescs[j].Name);
          if List = '' then
            List := FieldName
          else
            List := List + ', ' + FieldName;
        end;
      end;

    begin
      if Query <> '' then begin  // if BackupQuery, no optimization
        FQuery.SQL.Text := Query;
        FQuery.AddWhere('0=1');
        FQuery.Open;

        if TDBAccessUtils.GetTablesInfo(FQuery).Count > 0 then begin
          TableName := QuoteName(TDBAccessUtils.GetTablesInfo(FQuery)[0].TableName);
          IsView := GetIsView(TableName);
        end;
      end;

      if (FBackupTables and not IsView) or (FBackupViews and IsView) then begin
        ReplaceTableNameNeed := False;
        if TableName[1] = '`' then begin
          i := 0;
          for p := 2 to Length(TableName) - 1 do
            if TableName[p] = '`' then begin
              if TableName[p + 1] = '.' then
                i := p + 1;
              break;
            end;
        end
        else
          i := Pos('.', TableName);

        if i <> 0 then begin
          dbName := SQLInfo.UnQuote(Copy(TableName, 1, i - 1));
          IConnection.GetProp(prDatabase, v);
          if dbName <> v then begin
            ReplaceTableNameNeed := True;
            ShortTableName := '`' + SQLInfo.UnQuote(Copy(TableName, i + 1, Length(TableName) - i)) + '`';
            TableName := '`' + dbName + '`' + '.' + ShortTableName;
          end;
        end;

        if FOwner.Options.GenerateHeader then
          AddLineToSQL(SBHTableStruct, [TableName]);

        if FOwner.Options.AddDrop then begin
          if IsView then
            Add('DROP VIEW IF EXISTS ' + TableName + ';')
          else
            Add('DROP TABLE IF EXISTS ' + TableName + ';');
        end;

        FQuery.SQL.Text := 'SHOW CREATE TABLE ' + TableName;
        FQuery.Open;

      {$IFDEF VER12P}
        if FQuery.Fields[1].DataType = ftVarBytes then // for MySQL ver 4.x
          s := string(AnsiString(FQuery.Fields[1].{$IFDEF NEXTGEN}AsBytes{$ELSE}AsAnsiString{$ENDIF})) + ';'
        else
      {$ENDIF}
          s := FQuery.Fields[1].AsString + ';';

        if ReplaceTableNameNeed then
          s := StringReplace(s, ShortTableName, TableName, []);

        AddLineToSQL(s);
        Add('');

        DoBackupProgress(TableName, TableNum, TableCount, 0);
      end;

      if FBackupData and not IsView then begin
        if FOwner.Options.GenerateHeader then
          AddLineToSQL(SBHTableData, [TableName]);

        if FOwner.Options.AddDrop and not FBackupTables then
          Add('TRUNCATE TABLE ' + TableName + ';');

        FQuery.SQL.Text := 'SELECT COUNT(*) FROM ' + TableName;
        FQuery.Open;
        RecordCount := FQuery.Fields[0].AsInteger;

        DoBackupProgress(TableName, TableNum, TableCount, 0);

        if RecordCount > 0 then begin
          if FAddLock and not FUseDelayedIns then
            Add('LOCK TABLES ' + TableName + ' WRITE;');
          if FDisableKeys then
            Add('/*!40000 ALTER TABLE ' + TableName + ' DISABLE KEYS */;');

          if Query = '' then
            SQLSelect1 := 'SELECT * FROM ' + TableName
          else
            SQLSelect1 := Query;

          FQuery.SQL.Text := SQLSelect1;
          TDBAccessUtils.GetIRecordSet(FQuery).SetProp(prFieldsAsString, FFieldsAsString);
          TDBAccessUtils.GetIRecordSet(FQuery).SetProp(prNumberFieldsAsString, True);
          TDBAccessUtils.GetIRecordSet(FQuery).DataTypeMap.Enabled := False;
          FQuery.Open;
          FieldList := '';
          if (Query <> '') or FOwner.Options.CompleteInsert then
            GetFieldList(FieldList);

          case FInsertType of
            _itInsert:
              if FUseDelayedIns then
                InsHeader := 'INSERT DELAYED INTO '
              else
                InsHeader := 'INSERT INTO ';
            _itInsertIgnore:
              if FUseDelayedIns then
                InsHeader := 'INSERT DELAYED IGNORE INTO '
              else
                InsHeader := 'INSERT IGNORE INTO ';
            _itReplaceInto:
              if FUseDelayedIns then
                InsHeader := 'REPLACE DELAYED INTO '
              else
                InsHeader := 'REPLACE INTO ';
          else
            Assert(False);
          end;

          if FieldList = '' then
            InsHeader := InsHeader + TableName + ' VALUES'
          else
            InsHeader := InsHeader + TableName + '(' + FieldList + ') VALUES';

          if FieldList <> '' then
            TDBAccessUtils.GetKeyAndDataFields(FQuery, KeyAndDataFields, False);

          CurrentRowSB := {$IFDEF NEXTGEN}StringBuilder{$ELSE}AnsiStringBuilder{$ENDIF}.Create;
          try
            if not FUseExtSyntax then begin
              while not FQuery.Eof do begin
                DoBackupProgress(TableName, TableNum, TableCount, Trunc((FQuery.RecNo / RecordCount) * 100));

                if (FCommitBatchSize > 0) and (FQuery.RecNo mod FCommitBatchSize = 1) then
                  Add('BEGIN;');

                CurrentRowSB.Length := 0;
              {$IFDEF VER12P}
                if FUseUnicode then
                  CurrentRowSB.Append(CRFunctions.UTF8Encode(InsHeader))
                else
              {$ENDIF}
                  CurrentRowSB.Append(AnsiString(InsHeader));
                CurrentRowSB.Append(' (');
                GetCurrentRow(CurrentRowSB);
                CurrentRowSB.Append(');');

                {$IFDEF NEXTGEN}Add{$ELSE}AddAnsiLine{$ENDIF}(CurrentRowSB.ToString);
                FQuery.Next;

                if (FCommitBatchSize > 0) and ((FQuery.RecNo mod FCommitBatchSize = 1) or FQuery.Eof) then
                  Add('COMMIT;');
              end;
            end
            else begin
              InsSize := 0;
              NeedInsHeader := True;
              while not FQuery.Eof do begin
                DoBackupProgress(TableName, TableNum, TableCount, Trunc((FQuery.RecNo / RecordCount) * 100));

                if NeedInsHeader then begin
                  if FCommitBatchSize > 0 then
                    Add('BEGIN;');

                  Add(InsHeader);
                  InsSize := Length(InsHeader) + 2;
                  NeedInsHeader := False;
                end;

                CurrentRowSB.Length := 0;
                CurrentRowSB.Append(' (');
                GetCurrentRow(CurrentRowSB);
                CurrentRowSB.Append(')');
                FQuery.Next;

                Inc(InsSize, CurrentRowSB.Length + 2);
                if FQuery.Eof or (InsSize > 16384 {default net_buffer_length value} - 2 * CurrentRowSB.Length) then begin
                  NeedInsHeader := True;
                  CurrentRowSB.Append(';');

                  if FCommitBatchSize > 0 then
                    CurrentRowSB.Append(#$D#$A'COMMIT;');
                end
                else
                  CurrentRowSB.Append(',');

                {$IFDEF NEXTGEN}Add{$ELSE}AddAnsiLine{$ENDIF}(CurrentRowSB.ToString);
              end
            end;
          finally
            CurrentRowSB.Free;
            TDBAccessUtils.GetIRecordSet(FQuery).SetProp(prFieldsAsString, False);
            TDBAccessUtils.GetIRecordSet(FQuery).SetProp(prNumberFieldsAsString, False);
          end;

          if FDisableKeys then
            Add('/*!40000 ALTER TABLE ' + TableName + ' ENABLE KEYS */;');
          if FAddLock and not FUseDelayedIns then
            Add('UNLOCK TABLES;');
          Add('');
        end
        else
          if FOwner.Options.AddDrop and not FBackupTables then
            Add('');
      end;
    end;

  var
    i: integer;
    TablesList: TStringList;
    TableName: string;
    IsView: boolean;
    ExactNames: boolean;

  begin
  {$IFNDEF NEXTGEN}
    SetLength(TmpBuf, dsMaxStringSize + 1);
  {$ENDIF}
    MyQueryView := nil;
    try
      if Query = '' then begin
        TablesList := nil;
        try
          TablesList := TStringList.Create;

          if GetTables.Count = 0 then begin
            GetConnection.GetTableNames(TablesList);
            ExactNames := True;
          end
          else begin
            TablesList.Assign(GetTables);
            ExactNames := False;
          end;

          for i := 0 to TablesList.Count - 1 do begin
            if ExactNames then
              TablesList[i] := QuoteName(TablesList[i])
            else
              TablesList[i] := SQLInfo.NormalizeName(TablesList[i], FOwner.Options.QuoteNames);

            TablesList.Objects[i] := TObject(GetIsView(TablesList[i], TablesList));
          end;

          for IsView := False to True do begin
            for i := 0 to TablesList.Count - 1 do begin
              if Boolean({$IFDEF FPC}Integer{$ENDIF}(TablesList.Objects[i])) <> IsView then
                Continue;
              if (not FBackupTables and not FBackupData)
                and (not Boolean({$IFDEF FPC}Integer{$ENDIF}(TablesList.Objects[i]))) then
                Continue;
              if (not FBackupViews) and (Boolean({$IFDEF FPC}Integer{$ENDIF}(TablesList.Objects[i]))) then
                Continue;

              TableName := TablesList[i];
              DoBackupProgress(TableName, i, TablesList.Count, 0);

              TableCount := TablesList.Count;
              BackupTable(TableName, i, Boolean({$IFDEF FPC}Integer{$ENDIF}(TablesList.Objects[i])));
            end;
          end;

        finally
          TablesList.Free;
        end;
      end
      else begin
        TableCount := 1;
        BackupTable('', 0, False);
      end;
    finally
      MyQueryView.Free;
      FQuery.Close;
    end;
  end;

begin
  IConnection := TMySQLConnection(TDBAccessUtils.GetIConnection(GetConnection));
  CheckQuery;

  if FBackupTables or FBackupData or FBackupViews then
    BackupTablesAndData;
end;

end.
