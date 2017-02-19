
//////////////////////////////////////////////////
//  ASE Data Access Components
//  Copyright © 2008-2016 Devart. All right reserved.
//////////////////////////////////////////////////

{$I ASEDac.inc}
unit ASEConnectionUni;

interface

uses
{$IFDEF MSWINDOWS}
  Windows,
{$ENDIF}
  CLRClasses,
  Classes, SysUtils, Variants, SyncObjs,
  CRTypes, MemData, CRAccess, CRParser, CRFunctions, CRVio,
{$IFNDEF LITE}
  CRDataTypeMap,
{$ENDIF}
{$IFNDEF UNIDACPRO}
  {$IFDEF TDS}Tds5Consts,{$ENDIF}
  {$IFDEF ODBC_PROVIDER}ODBCDataTypeMap, ODBCClasses, ODBCProps,{$ENDIF}
  ASEConsts, ASEProps, ASEDataTypeMap, ASEParser;
{$ELSE}
  {$IFDEF TDS}Tds5ConstsUni,{$ENDIF}
  {$IFDEF ODBC_PROVIDER}ODBCDataTypeMapUni, ODBCClassesUni, ODBCPropsUni,{$ENDIF}
  ASEConstsUni, ASEPropsUni, ASEDataTypeMapUni, ASEParserUni;
{$ENDIF}

type
  TASESelectMethod = (smCursor, smDirect);
  TASEEncryptPassword = (epDisable, epRequire, epPrefer);
  TASEPrepareMethod = (pmNone, pmPartial, pmFull, pmFullatPrepare);

  TASEInfoMessageProc = procedure (E: Exception) of object;
  TTDS5CursorType = (ctDefaultResultSet, ctStatic, ctKeyset, ctDynamic, ctBaseTable);
  TTDS5CursorTypes = set of TTDS5CursorType;
  TCursorTypeChangedProc = procedure of object;

  TASESQLInfo = class({$IFDEF ODBC_PROVIDER}TODBCSQLInfo{$ELSE}TSQLInfo{$ENDIF})
  public
    function LeftQuote: Char; override;
    function RightQuote: Char; override;
    function IsQuoted(const Value: string): boolean; override;
    function IdentCase: TIdentCase; override;
    function ParamQuoteAllowed: boolean; override;

    procedure SplitObjectName(const Name: string; out DataBase: string; out Owner: string; out ObjName: string); reintroduce;
    function NamesFromList(List: TStrings): string; override;
    procedure NamesToList(Value: string; List: TStrings); override;
  end;

  TASEConnection = class;

  TASEDirectConnector = class
  protected
    {$IFDEF AUTOREFCOUNT}[weak]{$ENDIF}
    FOwner: TASEConnection;

    FServerName: string;
    FServerVer: string;
    FServerMajorVer: integer;
    FServerMinorVer: integer;

  public
    constructor Create(Owner: TASEConnection); virtual;

    procedure Connect; virtual; abstract;
    procedure Disconnect; virtual; abstract;

    procedure SetDatabase(const Value: string); virtual; abstract;
    procedure AssignConnect(Source: TASEDirectConnector); virtual; abstract;
    class function CloneException(E: Exception): Exception; virtual;

    property Connection: TASEConnection read FOwner;

    property ServerName: string read FServerName;
    property ServerVer: string read FServerVer;
    property ServerMajorVer: integer read FServerMajorVer;
    property ServerMinorVer: integer read FServerMinorVer;
  end;

  TASEConnection = class({$IFDEF ODBC_PROVIDER}TODBCConnection{$ELSE}TCRConnection{$ENDIF})
  private
    FDatabase: string;
    FPort: integer;
    FAnsiNull: Boolean;
    FServiceConnection: TASEConnection;
    FApplicationName: string;
    FSelectMethod: TASESelectMethod;
    FEncryptPassword: TASEEncryptPassword;
    FPreparedMethod: TASEPrepareMethod;
    FClientHostName: string;
    FCharSet: string;
    FConnector: TASEDirectConnector;
    FDirect: boolean;
    FIPVersion: TIPVersion;
  {$IFNDEF ODBC_PROVIDER}
    FUseUnicode: boolean;
    FConnectionTimeout: integer;
  {$ENDIF}

    procedure SetAnsiNull(const Value: boolean);
  protected
    FOnInfoMessage: TASEInfoMessageProc;
    FCommand: TCRCommand; // Used for ExecSQL. Created on first use

  {$IFNDEF ODBC_PROVIDER}
    FRecordSet: TCRRecordSet; // TTDS5RecordSet;
    FCachedCatalog: string;
    FCachedSchema: string;

    procedure CheckRecordSet;
  {$ENDIF}

    procedure SetDirect(const Value: Boolean);

  {$IFDEF ODBC_PROVIDER}
    function GetConnectionString: string; override;
    function OutParamIsInOut: boolean; override;
  {$ENDIF}
    procedure SetDatabase(const Value: string);
    procedure SetTextSize(const Value: string);
    procedure InternalSetAnsiNull(const Value: boolean);
    procedure CreateConnector;
    function GetCommand: TCRCommand;
  public
    constructor Create; override;
    destructor Destroy; override;

    function GetCommandClass: TCRCommandClass; override;
    function GetRecordSetClass: TCRRecordSetClass; override;
    function GetTransactionClass: TCRTransactionClass; override;
    function GetLoaderClass: TCRLoaderClass; override;
    function GetMetaDataClass: TCRMetaDataClass; override;
    class function GetMapRulesClass: TCRMapRulesClass; override;

    procedure Connect(const ConnectString: string); override;
    procedure Disconnect; override;
    procedure Ping; override;
    function CheckIsValid: boolean; override;
    function GetServiceConnection: TASEConnection;
    procedure SetIsolationLevel(const Value: TCRIsolationLevel); override;

    function GetProp(Prop: integer; out Value: variant): boolean; override;
    function SetProp(Prop: integer; const Value: variant): boolean; override;

    procedure Assign(Source: TCRConnection); override;
    procedure AssignConnect(Source: TCRConnection); override;

    function CanChangeDatabase: boolean; override;

    function GetCurrentCatalog: string; {$IFDEF ODBC_PROVIDER}override;{$ENDIF}
    function GetCachedCatalog: string; {$IFDEF ODBC_PROVIDER}override;{$ENDIF}
    function GetCurrentSchema: string; {$IFDEF ODBC_PROVIDER}override;{$ENDIF}
    function GetCachedSchema: string; {$IFDEF ODBC_PROVIDER}override;{$ENDIF}

    function GetServerVersion: string; override;
    function GetServerVersionFull: string; override;
    function GetClientVersion: string; override;

    procedure ExecSQL(const Text: string);

    property EnableBCD;
    property EnableFMTBCD;
    property Direct: boolean read FDirect;
    property IPVersion: TIPVersion read FIPVersion;
    property Connector: TASEDirectConnector read FConnector;
    property Database: string read FDatabase write FDatabase;
    property Server: string read FServer;
    property ClientHostName: string read FClientHostName;
    property Port: integer read FPort write FPort;
    property ApplicationName: string read FApplicationName;
    property EncryptPassword: TASEEncryptPassword read FEncryptPassword;

    property OnInfoMessage: TASEInfoMessageProc read FOnInfoMessage write FOnInfoMessage;
  end;

const
  DefaultASEPort = 5000;
  TDS5ServerCursorTypes: TTDS5CursorTypes = [ctStatic, ctKeyset, ctDynamic];

implementation

uses
{$IFNDEF UNIDACPRO}
  {$IFDEF TDS}Tds5Classes,{$ENDIF}
  {$IFDEF ODBC_PROVIDER}ASEClasses,{$ENDIF}
{$ELSE}
  {$IFDEF TDS}Tds5ClassesUni,{$ENDIF}
  {$IFDEF ODBC_PROVIDER}ASEClassesUni,{$ENDIF}
{$ENDIF}
  DAConsts, CRProps;

{ TASESQLInfo }

function TASESQLInfo.LeftQuote: Char;
begin
  Result := '[';
end;

function TASESQLInfo.RightQuote: Char;
begin
  Result := ']';
end;

function TASESQLInfo.IsQuoted(const Value: string): boolean;
var
  len: integer;
begin
  len := Length(Value);
  if (len <= 1) then
    Result := False
  else
    Result := ((Value[1] = LeftQuote) and (Value[len] = RightQuote)) or  // [ ]
              ((Value[1] = '"') and (Value[len] = '"')) // " "
end;

function TASESQLInfo.IdentCase: TIdentCase;
begin
  Result := icMixedCaseSensitive;
end;

function TASESQLInfo.ParamQuoteAllowed: boolean;
begin
  Result := False;
end;

procedure TASESQLInfo.SplitObjectName(const Name: string; out DataBase: string; out Owner: string; out ObjName: string);
var
  Info: TSQLObjectInfo;
begin
  inherited SplitObjectName(Name, Info);

  DataBase := Info.Catalog;
  Owner := Info.Schema;
  ObjName := Info.Name;
end;

function TASESQLInfo.NamesFromList(List: TStrings): string;
var
  i: integer;
begin
  Result := '';
  for i := 0 to List.Count - 1 do begin
    if i > 0 then
      Result := Result + ', ';
    Result := Result + NormalizeName(List[i]);
  end;
end;

procedure TASESQLInfo.NamesToList(Value: string; List: TStrings);
var
  St: string;
  i: integer;
begin
  Value := Trim(Value);
  List.Clear;

  St := '';
  for i := 1 to Length(Value) do
    if (Value[i] = ',') or (Value[i] = ';') then begin
      St := NormalizeName(Trim(St), False, True);
      if St <> '' then
        List.Add(St);
      St := '';
    end
    else
      St := St + Value[i];

  St := NormalizeName(Trim(St), False, True);
  if St <> '' then
    List.Add(St);
end;

{ TASEConnector }

constructor TASEDirectConnector.Create(Owner: TASEConnection);
begin
  inherited Create;

  FOwner := Owner;
end;


class function TASEDirectConnector.CloneException(E: Exception): Exception;
begin
  Result := Exception.Create(E.Message);
end;

{ TASEConnection }

constructor TASEConnection.Create;
begin
  inherited;

  FAnsiNull := True; // Set the AnsiNull option to On by default (old behavior)
  FDirect := False;
  FIPVersion := ivIPv4;
  FPort := DefaultASEPort;
  FDatabase := '';
end;

destructor TASEConnection.Destroy;
begin
  FreeAndNil(FServiceConnection);

  inherited;

  FCommand.Free;
  if FNativeConnection then
    FConnector.Free;
end;

function TASEConnection.GetCommandClass: TCRCommandClass;
begin
  if FDirect then
  {$IFDEF TDS}
    Result := TTDS5Command
  {$ELSE}
    raise Exception.Create(SDirectNotSupported)
  {$ENDIF}
  else
  {$IFDEF ODBC_PROVIDER}
    Result := TASECommand;
  {$ELSE}
    raise Exception.Create(SNonDirectNotSupported);
  {$ENDIF}
end;

function TASEConnection.GetRecordSetClass: TCRRecordSetClass;
begin
  if FDirect then
  {$IFDEF TDS}
    Result := TTDS5RecordSet
  {$ELSE}
    raise Exception.Create(SDirectNotSupported)
  {$ENDIF}
  else
  {$IFDEF ODBC_PROVIDER}
    Result := TASERecordSet;
  {$ELSE}
    raise Exception.Create(SNonDirectNotSupported);
  {$ENDIF}
end;

function TASEConnection.GetTransactionClass: TCRTransactionClass;
begin
  if FDirect then
  {$IFDEF TDS}
    Result := TTDS5Transaction
  {$ELSE}
    Result := TASETransaction
  {$ENDIF}
  else
  {$IFDEF ODBC_PROVIDER}
    Result := TASETransaction;
  {$ELSE}
    Result := TTDS5Transaction;
  {$ENDIF}
end;

function TASEConnection.GetLoaderClass: TCRLoaderClass;
begin
  if FDirect then
  {$IFDEF TDS}
    Result := TTDS5Loader
  {$ELSE}
    raise Exception.Create(SDirectNotSupported)
  {$ENDIF}
  else
  {$IFDEF ODBC_PROVIDER}
    Result := TASELoader;
  {$ELSE}
    raise Exception.Create(SNonDirectNotSupported);
  {$ENDIF}
end;

function TASEConnection.GetMetaDataClass: TCRMetaDataClass;
begin
  if FDirect then
  {$IFDEF TDS}
    Result := TTDS5MetaData
  {$ELSE}
    raise Exception.Create(SDirectNotSupported)
  {$ENDIF}
  else
  {$IFDEF ODBC_PROVIDER}
    Result := TASEMetaData;
  {$ELSE}
    raise Exception.Create(SNonDirectNotSupported);
  {$ENDIF}
end;

class function TASEConnection.GetMapRulesClass: TCRMapRulesClass;
begin
  Result := TASEMapRules;
end;

procedure TASEConnection.SetAnsiNull(const Value: boolean);
begin
  if FAnsiNull <> Value then
  begin
    FAnsiNull := Value;
    if FConnected then
      InternalSetAnsiNull(FAnsiNull);
  end;
end;

{$IFNDEF ODBC_PROVIDER}

procedure TASEConnection.CheckRecordSet;
begin
  if FRecordSet = nil then begin
    FRecordSet := GetRecordSetClass.Create;
    FRecordSet.SetConnection(Self);
  end;
end;

{$ENDIF}

procedure TASEConnection.SetDirect(const Value: Boolean);
begin
{$IFNDEF TDS}
  if Value then
    raise Exception.Create(SDirectNotSupported);
{$ENDIF}

{$IFNDEF ODBC_PROVIDER}
  if not Value then
    raise Exception.Create(SNonDirectNotSupported);
{$ENDIF}

  if Value <> FDirect then begin
    FDirect := Value;

    if not (FInternalTransaction is GetTransactionClass) then begin
      FInternalTransaction.Free;
      FInternalTransaction := GetTransactionClass.Create;
      FInternalTransaction.AddConnection(Self);
    end;
  end;
end;

{$IFDEF ODBC_PROVIDER}

function TASEConnection.GetConnectionString: string;
var
  Port: integer;
  Server: string;
  Database: string;
  ApplicationName: string;
  SelectMethod: TASESelectMethod;
  EncryptPassword: TASEEncryptPassword;
  PrepareMethod: TASEPrepareMethod;
  ClientHostName: string;
  CharSet: String;
begin
  Server := Trim(FServer);
  if Server = '' then
    Server := 'localhost';

  Port := FPort;
  if Port = 0 then
    Port := 5000;

  Database := Trim(FDatabase);
  ApplicationName := Trim(FApplicationName);
  SelectMethod := FSelectMethod;
  EncryptPassword := FEncryptPassword;
  PrepareMethod := FPreparedMethod;
  ClientHostName := FClientHostName;
  CharSet := Trim(FCharSet);

  if IsDriverPresent('Adaptive Server Enterprise') then begin
    Result := Format('DRIVER={Adaptive Server Enterprise};UID=%s;PWD=%s;server=%s;port=%d',
      [FUsername, FPassword, Server, Port]);
    if Database <> '' then
      Result := Result + ';database=' + Database;
    if EncryptPassword = epRequire then
      Result := Result + ';EncryptPassword=1'
    else if EncryptPassword = epPrefer then
      Result := Result + ';EncryptPassword=2'
    else
      Result := Result + ';EncryptPassword=0';
  end
  else begin
    Result := Format('DRIVER={Sybase ASE ODBC Driver};UID=%s;PWD=%s;NA=%s,%d',
      [FUsername, FPassword, Server, Port]);
    if Database <> '' then
      Result := Result + ';DB=' + Database;
    if SelectMethod = smCursor then
      Result := Result + ';SM=1'
    else
      Result := Result + ';SM=0';
    if EncryptPassword in [epRequire, epPrefer] then
      Result := Result + ';PasswordEncryption=1'
    else
      Result := Result + ';PasswordEncryption=0';
    Result := Result + ';OptimizePrepare=';
    case PrepareMethod of
      pmPartial: Result := Result + '1';
      pmFull: Result := Result + '2';
      pmFullatPrepare: Result := Result + '3';
      else
        Result := Result + '0';
    end;
  end;

  if ApplicationName <> '' then
    Result:= Result + ';App=' + ApplicationName;

  if ClientHostName <> '' then
    Result:= Result + ';WKID=' + ClientHostName;

  if CharSet <> '' then
    Result := Result + ';CharSet=' + CharSet;

  Result := Result + ';EnableDescribeParam=1';
end;

function TASEConnection.OutParamIsInOut: boolean;
begin
  Result := True;
end;

{$ENDIF}

procedure TASEConnection.SetDatabase(const Value: string);
const
  SWrongDatabaseName = 'Changing database name to default value is not allowed';
begin
  FDatabase := Value;

  if FDirect and FConnected then
    FConnector.SetDatabase(Value);
end;

procedure TASEConnection.SetTextSize(const Value: string);
begin
  ExecSQL('set textsize ' + Value);
end;

procedure TASEConnection.InternalSetAnsiNull(const Value: boolean);
begin
  if Value then
    ExecSQL('set ansinull on')
  else
    ExecSQL('set ansinull off');
end;

procedure TASEConnection.CreateConnector;
begin
  Assert(FDirect);
{$IFDEF TDS}
  FConnector := TTDS5Connector.Create(Self);
{$ENDIF}
end;

function TASEConnection.GetCommand: TCRCommand;
begin
  if not IsClass(FCommand, GetCommandClass) then
    FreeAndNil(FCommand);

  if FCommand = nil then begin
    FCommand := GetCommandClass.Create;
    FCommand.SetConnection(Self);
  end;
  Result := FCommand;
end;

procedure TASEConnection.Connect(const ConnectString: string);
var
  ClassOld: TClass;
type
  PClass = ^TClass;
begin
  if not FDirect then begin
    inherited;
    InternalSetAnsiNull(FAnsiNull);
  end
  else
  if not FConnected then begin
    try
      if FNativeConnection then begin
        FreeAndNil(FConnector);
        CreateConnector;
      end;
      FConnector.Connect;

      // instead of inherited parent of parent here
      ClassOld := PClass(Self)^;
      PClass(Self)^ := TCRConnection;
      (Self as TCRConnection).Connect(ConnectString);
      PClass(Self)^ := ClassOld;

      FConnected := True;

      if FDatabase <> '' then
        SetDatabase(FDatabase);
      SetTextSize('2147483647');

      if FIsolationLevel <> ilReadCommitted then
        SetIsolationLevel(FIsolationLevel);
      // what about actual ExecSQL('set transaction isolation level 1');

    except
      on EFailOver do;
      else begin
        FConnected := False;
        raise;
      end;
    end;
  end;
end;

procedure TASEConnection.Disconnect;
begin
  if not FConnected then
    Exit;

  FConnected := False;

  if FDirect and FNativeConnection then
    FConnector.Disconnect
  else begin
    if FServiceConnection <> nil then
      FServiceConnection.Disconnect;

    inherited;
  end;
end;

procedure TASEConnection.Ping;
begin
  if FDirect then
    ExecSQL('SELECT 1')
  else
    inherited;
end;

function TASEConnection.CheckIsValid: boolean;
const
  SCheckConnection = '/* Check connection */';
begin
  if FDirect then begin
  {$IFDEF TDS}
    FIsValid := FConnected;
    if FIsValid then
      try
        ExecSQL(SCheckConnection);
      except
        FIsValid := False;
      end;
    Result := FIsValid;
  {$ELSE}
    raise Exception.Create(SDirectNotSupported);
  {$ENDIF}
  end
  else
  {$IFDEF ODBC_PROVIDER}
    Result := inherited CheckIsValid;
  {$ELSE}
    raise Exception.Create(SNonDirectNotSupported);
  {$ENDIF}
end;

function TASEConnection.GetServiceConnection;
begin
  if FServiceConnection = nil then
    FServiceConnection := TASEConnection.Create;

  if not FServiceConnection.FConnected then begin
    FServiceConnection.Assign(Self);
    FServiceConnection.Connect('');
  end;

  Result := FServiceConnection;
end;

procedure TASEConnection.SetIsolationLevel(const Value: TCRIsolationLevel);
begin
  {[read uncommitted | 0] |
	[read committed | 1] | by default
	[repeatable read | 2] |
	[serializable | 3]}
  if FConnected then
    case Value of
      ilReadCommitted:
        ExecSQL('SET TRANSACTION ISOLATION LEVEL READ COMMITTED');
      ilReadUnCommitted:
        ExecSQL('SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED');
      ilRepeatableRead:
        ExecSQL('SET TRANSACTION ISOLATION LEVEL REPEATABLE READ');
      ilIsolated:
        ExecSQL('SET TRANSACTION ISOLATION LEVEL SERIALIZABLE');
      //ilSnapshot:
      //  ExecSQL('SET TRANSACTION ISOLATION LEVEL SNAPSHOT');
      else
        raise Exception.Create(SUnsupportedIsolationLevel);
    end;

  FIsolationLevel := Value;
end;

function TASEConnection.GetProp(Prop: integer; out Value: variant): boolean;
begin
  Result := True;
  case Prop of
    prDatabase:
      Value := FDatabase;
    prPort:
      Value := FPort;
    prAnsiNull:
      Value := FAnsiNull;
    prMaxStringSize:
      Value := 1960;
    prApplicationName:
      Value := FApplicationName;
    prSelectMethod:
      Value := Variant(FSelectMethod);
    prEncryptPassword:
      Value := Variant(FEncryptPassword);
    prPrepareMethod:
      Value := Variant(FPreparedMethod);
    prClientHostName:
      Value := FClientHostName;
    prCharSet:
      Value := FCharSet;
    prDirect:
      Value := FDirect;
    prIPVersion:
      Value := FIPVersion;
  {$IFNDEF ODBC_PROVIDER}
    prUseUnicode:
      Value := FUseUnicode;
    prConnectionTimeout:
      Value := FConnectionTimeout;
  {$ENDIF}
  else
    Result := inherited GetProp(Prop, Value);
  end;
end;

function TASEConnection.SetProp(Prop: Integer; const Value: variant): Boolean;
begin
  Result := True;
  case Prop of
    prDatabase: begin
      if Value <> FDatabase then begin
        if GetConnected then
          SetDatabase(Value);
        FDatabase := Value;
      end;
    end;
    prPort:
      FPort := Value;
    prAnsiNull:
      SetAnsiNull(Value);
    prApplicationName:
      FApplicationName := Value;
    prSelectMethod:
      FSelectMethod := TASESelectMethod(Value);
    prEncryptPassword:
      FEncryptPassword := TASEEncryptPassword(Value);
    prPrepareMethod:
      FPreparedMethod := TASEPrepareMethod(Value);
    prClientHostName:
      FClientHostName := Value;
    prCharSet:
      FCharSet := Value;
    prDirect:
      SetDirect(Value);
    prIPVersion:
      FIPVersion := Value;
  {$IFNDEF ODBC_PROVIDER}
    prUseUnicode:
      FUseUnicode := Value;
    prConnectionTimeout:
      FConnectionTimeout := Value;
  {$ENDIF}
  else
    Result := inherited SetProp(Prop, Value);
  end;
end;

procedure TASEConnection.Assign(Source: TCRConnection);
var
  Src: TASEConnection;
begin
  inherited;

  FDatabase := TASEConnection(Source).FDatabase;
  FPort := TASEConnection(Source).FPort;
  FAnsiNull := TASEConnection(Source).FAnsiNull;
  FApplicationName := TASEConnection(Source).FApplicationName;
  FSelectMethod := TASEConnection(Source).FSelectMethod;
  FEncryptPassword := TASEConnection(Source).FEncryptPassword;
  FPreparedMethod := TASEConnection(Source).FPreparedMethod;
  FClientHostName := TASEConnection(Source).FClientHostName;
  FCharSet := TASEConnection(Source).FCharSet;

  Src := TASEConnection(Source);
  FDatabase := Src.FDatabase;
  FPort := Src.FPort;
  SetDirect(Src.FDirect);
end;

procedure TASEConnection.AssignConnect(Source: TCRConnection);
begin
  if Source <> Self then begin
    Disconnect;
    if Source <> nil then begin
      Assign(Source);
      FInternalTransaction.AssignConnect(TASEConnection(Source).FInternalTransaction);
      FConnector := TASEConnection(Source).FConnector;
      if FConnector <> nil then
        FConnector.AssignConnect(TASEConnection(Source).FConnector);

      FConnected := TASEConnection(Source).FConnected;
      FNativeConnection := False;
    end;
  end;
end;

function TASEConnection.CanChangeDatabase: boolean;
begin
  Result := True;
end;

function TASEConnection.GetCurrentCatalog: string;
var
  RecBuf: IntPtr;
  v: variant;
begin
  if not FConnected then
    raise Exception.Create(SConnectionIsClosed);

  CheckRecordSet;
  FRecordSet.SetSQL('SELECT db_name()');
  FRecordSet.Open;
  FRecordSet.AllocRecBuf(RecBuf);
  try
    FRecordSet.GetNextRecord(RecBuf);
    if FRecordSet.Eof then begin
      Result := '';
      exit;
    end;
    FRecordSet.GetFieldAsVariant(FRecordSet.Fields[0], RecBuf, v);
    Result := Trim(VarToStr(v));
    FRecordSet.Close;
  finally
    Marshal.FreeHGlobal(RecBuf);
  end;
end;

function TASEConnection.GetCachedCatalog: string;
begin
  if FCachedCatalog = '' then
    if FDatabase <> '' then
      FCachedCatalog := FRecordSet.GetCommand.SQLInfo.NormalizeName(FDatabase, False, True)
    else
      FCachedCatalog := GetCurrentCatalog;

  Result := FCachedCatalog;
end;

function TASEConnection.GetCachedSchema: string;
begin
  if FCachedSchema = '' then
    FCachedSchema := GetCurrentSchema;

  Result := FCachedSchema;
end;

function TASEConnection.GetCurrentSchema: string;
var
  RecBuf: IntPtr;
  v: variant;
begin
  if not FConnected then
    raise Exception.Create(SConnectionIsClosed);

  CheckRecordSet;
  FRecordSet.SetSQL('SELECT USER');
  FRecordSet.Open;
  FRecordSet.AllocRecBuf(RecBuf);
  try
    FRecordSet.GetNextRecord(RecBuf);
    if FRecordSet.Eof then begin
      Result := '';
      exit;
    end;
    FRecordSet.GetFieldAsVariant(FRecordSet.Fields[0], RecBuf, v);
    Result := Trim(VarToStr(v));
    FRecordSet.Close;
  finally
    Marshal.FreeHGlobal(RecBuf);
  end;
end;

function TASEConnection.GetServerVersion: string;
begin
  if FDirect then
  {$IFDEF TDS}
    Result := IntToStr(FConnector.ServerMajorVer)
  {$ELSE}
    raise Exception.Create(SDirectNotSupported)
  {$ENDIF}
  else
  {$IFDEF ODBC_PROVIDER}
    Result := inherited GetServerVersion;
  {$ELSE}
    raise Exception.Create(SNonDirectNotSupported);
  {$ENDIF}
end;

function TASEConnection.GetServerVersionFull: string;
begin
  if FDirect then
  {$IFDEF TDS}
    Result := FConnector.ServerVer
  {$ELSE}
    raise Exception.Create(SDirectNotSupported)
  {$ENDIF}
  else
  {$IFDEF ODBC_PROVIDER}
    Result := inherited GetServerVersionFull;
  {$ELSE}
    raise Exception.Create(SNonDirectNotSupported);
  {$ENDIF}
end;

function TASEConnection.GetClientVersion: string;
begin
  if FDirect then
  {$IFDEF TDS}
    Result := ''
  {$ELSE}
    raise Exception.Create(SDirectNotSupported)
  {$ENDIF}
  else
  {$IFDEF ODBC_PROVIDER}
    Result := inherited GetClientVersion;
  {$ELSE}
    raise Exception.Create(SNonDirectNotSupported);
  {$ENDIF}
end;

procedure TASEConnection.ExecSQL(const Text: string);
begin
  FCommand := GetCommand;

  FCommand.SetCursorState(csInactive); // To prevent blocking execute after previous exec
  FCommand.SetSQL(Text);
  FCommand.Execute;
end;

end.
