
//////////////////////////////////////////////////
//  Oracle Data Access Components
//  Copyright (c) 1998-2016 Devart. All right reserved.
//  Connection Pool
//////////////////////////////////////////////////

{$I Odac.inc}
unit OraConnectionPoolUni;

interface

uses
{$IFDEF MSWINDOWS}
  Windows,
{$ENDIF}
  Classes, SyncObjs, {$IFDEF VER6P}Variants,{$ENDIF}
  CRTypes, CLRClasses, CRConnectionPool, CRVio, CRAccess,
{$IFNDEF UNIDACPRO}
  OraCall, OraClasses;
{$ELSE}
  OraCallUni, OraClassesUni;
{$ENDIF}

const
  prPoolingType = 101;

type
  TOraPoolingType = (optLocal, optOCI{$IFNDEF LITE}{$IFDEF MSWINDOWS}, optMTS{$ENDIF}{$ENDIF});

  TOraConnectionParameters = class(TCRConnectionParameters)
  protected
    procedure AssignTo(Dest: TPersistent); override;
  public
    Direct: boolean;
    IPVersion: TIPVersion;
    HomeName: string;
    Charset: string;
    CharLength: word;
    UseUnicode: boolean;
    UnicodeEnvironment: boolean;
    SubscriptionPort: Integer;
    ConnectMode: TConnectMode;
    UseOCI7: boolean;
    PoolingType: TOraPoolingType;
    StatementCache: boolean;
    StatementCacheSize: integer;
    ConnectionTimeout: integer;
    OptimizerMode: TOptimizerMode;
    ClientIdentifier: string;
    Schema: string;
    ProxyUserName: string;
    ProxyPassword: string;

    function Equals(Obj: TCRConnectionParameters): boolean; override;
    function SetProp(Prop: integer; const Value: variant): boolean; override;
  end;

  TOraLocalConnectionPool = class(TCRLocalConnectionPool)
  protected
    class function GetConnectorClass: TCRConnectionClass; override;
    class procedure InitConnectorOraParams(Connector: TCRConnection; Parameters: TCRConnectionParameters);
    procedure InitConnectorParams(Connector: TCRConnection); override;
  end;

  TOraOCIConnectionPool = class(TCRConnectionPool)
  private
    FEnvironment: TOCIEnvironment;
    FhOCIError: pOCIError;
    FhOCISPool: pOCISPool;
    FPoolName: string;

    function GetOCI8: TOCI8API;
    function GetHome: TOracleHome;
    function AllocPoolHandle: pOCISPool;
    procedure FreePoolHandle(hOCISPool: pOCISPool);
    procedure CreateOCIPool;
    procedure FreeOCIPool;
  protected
    procedure InternalPutConnection(CRConnection: TCRConnection); override;

    property OCI8: TOCI8API read GetOCI8;
  public
    destructor Destroy; override;

    function GetConnection: TCRConnection; override;
  end;

{$IFNDEF LITE}
{$IFDEF MSWINDOWS}
  TOraMTSConnectionPool = class(TCRConnectionPool)
  protected
    procedure InternalPutConnection(CRConnection: TCRConnection); override;
  public
    function GetConnection: TCRConnection; override;
  end;
{$ENDIF}
{$ENDIF}

  TOraConnectionPoolManager = class(TCRConnectionPoolManager)
  protected
    class function GetPoolManagerIndex: Integer; override;
    class procedure SetPoolManagerIndex(Value: Integer); override;
    function CreateConnectionPool(ConnectionParameters: TCRConnectionParameters): TCRConnectionPool; override;

    function InternalGetConnection(ConnectionParameters: TCRConnectionParameters): TCRConnection; override;
    function InternalCheckConnection(var Connection: TCRConnection): TCRConnection; override;
  end;

implementation

uses
  SysUtils,
  CRProps, CRFunctions, MemData, DAConsts,
{$IFNDEF UNIDACPRO}
  OraConsts, OraProps, OraError;
{$ELSE}
  OraConstsUni, OraPropsUni, OraErrorUni;
{$ENDIF}

var
  PoolManagerIndex: Integer;

{ TOraConnectionParameters}

procedure TOraConnectionParameters.AssignTo(Dest: TPersistent);
begin
  if Dest is TOraConnectionParameters then begin
  {$IFDEF NET}
    TOraConnectionParameters(Dest).Direct := Direct;
  {$ENDIF}
    TOraConnectionParameters(Dest).IPVersion := IPVersion;
    TOraConnectionParameters(Dest).HomeName := HomeName;
    TOraConnectionParameters(Dest).Charset := Charset;
    TOraConnectionParameters(Dest).CharLength := CharLength;
    TOraConnectionParameters(Dest).UseUnicode := UseUnicode;
    TOraConnectionParameters(Dest).UnicodeEnvironment := UnicodeEnvironment;
    TOraConnectionParameters(Dest).SubscriptionPort := SubscriptionPort;
    TOraConnectionParameters(Dest).ConnectMode := ConnectMode;
    TOraConnectionParameters(Dest).UseOCI7 := UseOCI7;
    TOraConnectionParameters(Dest).PoolingType := PoolingType;
    TOraConnectionParameters(Dest).StatementCache := StatementCache;
    TOraConnectionParameters(Dest).StatementCacheSize := StatementCacheSize;
    TOraConnectionParameters(Dest).ConnectionTimeout := ConnectionTimeout;
    TOraConnectionParameters(Dest).OptimizerMode := OptimizerMode;
    TOraConnectionParameters(Dest).ClientIdentifier := ClientIdentifier;
    TOraConnectionParameters(Dest).Schema := Schema;
  end;

  inherited;
end;

function TOraConnectionParameters.Equals(Obj: TCRConnectionParameters): boolean;
var
  O: TOraConnectionParameters;
begin
  Result := False;
  if Obj <> nil then begin
    O := TOraConnectionParameters(obj);
    Result :=
      (MinPoolSize = O.MinPoolSize) and
      (MaxPoolSize = O.MaxPoolSize) and
      (ConnectionLifeTime = O.ConnectionLifeTime) and
      (Validate = O.Validate) and
      SameText(Server, O.Server) and
      (IPVersion = O.IPVersion) and
      (ConnectMode = O.ConnectMode) and
      (UseOCI7 = O.UseOCI7) and
      (PoolingType = O.PoolingType) and
      (StatementCache = O.StatementCache) and
      (StatementCacheSize = O.StatementCacheSize)and
      (ConnectionTimeout = O.ConnectionTimeout) and
      (OptimizerMode = O.OptimizerMode) and
      (ClientIdentifier = O.ClientIdentifier) and
      SameText(Schema, O.Schema) and
      ((SameText(Username, O.Username) and
      (Password = O.Password)) or (PoolingType = optOCI)) and
      SameText(Charset, O.Charset) and
      (CharLength = O.CharLength) and
      (UseUnicode = O.UseUnicode) and
      (UnicodeEnvironment = O.UnicodeEnvironment) and
      (SubscriptionPort = O.SubscriptionPort);
  end;
end;

function TOraConnectionParameters.SetProp(Prop: integer; const Value: variant): boolean;
begin
  Result := True;
  case Prop of
  {$IFDEF NET}
    prDirect: begin
    {$IFDEF NET}
      Direct := Value;
    {$ELSE}
      if Value = True then
        raise Exception.Create(SDirectModeNotSupported);
    {$ENDIF}
    end;
  {$ENDIF}
    prIPVersion:
      IPVersion := Value;
    prHomeName:
      HomeName := Value;
    prCharset:
      Charset := Value;
    prCharLength:
      CharLength := Value;
    prUseUnicode:
      UseUnicode := Value;
    prUnicodeEnvironment:
      UnicodeEnvironment:= Value;
    prSubscriptionPort:
      SubscriptionPort := Value;
    prConnectMode:
      ConnectMode := TConnectMode(Value);
    prUseOCI7:
      UseOCI7 := Value;
    prPoolingType:
      PoolingType := TOraPoolingType(Value);
    prStatementCache:
      StatementCache := Value;
    prStatementCacheSize:
      StatementCacheSize := Value;
    prConnectionTimeout:
      ConnectionTimeout := Value;
    prOptimizerMode:
      OptimizerMode := TOptimizerMode(Value);
    prClientIdentifier:
      ClientIdentifier := Value;
    prSchema:
      Schema := Value;
  else
    Result := inherited SetProp(Prop, Value);
  end;
end;

{ TOraLocalConnectionPool }

class function TOraLocalConnectionPool.GetConnectorClass: TCRConnectionClass;
begin
  Result := TOCIConnection;
end;

class procedure TOraLocalConnectionPool.InitConnectorOraParams(Connector: TCRConnection; Parameters: TCRConnectionParameters);
begin
  Connector.SetProp(prUseOCI7, TOraConnectionParameters(Parameters).UseOCI7);
  Connector.SetProp(prConnectMode, Variant(TOraConnectionParameters(Parameters).ConnectMode));
{$IFDEF NET}
  Connector.SetProp(prDirect, TOraConnectionParameters(Parameters).Direct);
{$ENDIF}
  Connector.SetProp(prIPVersion, TOraConnectionParameters(Parameters).IPVersion);
  Connector.SetProp(prHomeName, TOraConnectionParameters(Parameters).HomeName);
  Connector.SetProp(prCharset, TOraConnectionParameters(Parameters).Charset);
  Connector.SetProp(prCharLength, TOraConnectionParameters(Parameters).CharLength);
  Connector.SetProp(prUseUnicode, TOraConnectionParameters(Parameters).UseUnicode);
  Connector.SetProp(prStatementCache, TOraConnectionParameters(Parameters).StatementCache);
  Connector.SetProp(prStatementCacheSize, TOraConnectionParameters(Parameters).StatementCacheSize);
  Connector.SetProp(prConnectionTimeOut, TOraConnectionParameters(Parameters).ConnectionTimeout);
  Connector.SetProp(prOptimizerMode, Variant(TOraConnectionParameters(Parameters).OptimizerMode));
  Connector.SetProp(prClientIdentifier, TOraConnectionParameters(Parameters).ClientIdentifier);
  Connector.SetProp(prSchema, TOraConnectionParameters(Parameters).Schema);
  Connector.OnError := TOraConnectionParameters(Parameters).OnError;
end;

procedure TOraLocalConnectionPool.InitConnectorParams(Connector: TCRConnection);
begin
  inherited;

  InitConnectorOraParams(Connector, ConnectionParameters);
end;

{ TOraOciConnectionPool }

destructor TOraOCIConnectionPool.Destroy;
begin
  FreeOCIPool;

  inherited;
end;

function TOraOCIConnectionPool.GetOCI8: TOCI8API;
begin
  Result := FEnvironment.Home.OCI8;
end;

function TOraOCIConnectionPool.GetHome: TOracleHome;
begin
{$IFDEF NET}
  if TOraConnectionParameters(ConnectionParameters).Direct then
    RaiseError(SOCIPoolNotSupportedWithDirect);
{$ENDIF}

  Result := OracleHomes.GetHome(TOraConnectionParameters(ConnectionParameters).HomeName);
  Result.Init;
  if Result.OCIVersion < 9200 then
    RaiseError(SOCIPoolNotSupported);
end;

function TOraOCIConnectionPool.AllocPoolHandle: pOCISPool;
var
  Res: Integer;
begin
  Res := OCI8.OCIHandleAlloc(FEnvironment.hOCIEnv, Result, OCI_HTYPE_SPOOL, 0, nil);
  TOraError.Check(
    @OCI8.OCIErrorGet,
    Res,
    FEnvironment.UnicodeEnv,
    FhOCIError
  );
end;

procedure TOraOCIConnectionPool.FreePoolHandle(hOCISPool: pOCISPool);
begin
  OCI8.OCIHandleFree(hOCISPool, OCI_HTYPE_SPOOL);
end;

procedure TOraOCIConnectionPool.CreateOCIPool;
var
  PoolName, p: IntPtr;
  PoolNameLen: Cardinal;
  Mode: Cardinal;
  Res, Size: integer;
begin
  FEnvironment := GetHome.AllocEnvironment(False, TOraConnectionParameters(ConnectionParameters).UnicodeEnvironment, SubscriptionPort);
{$IFNDEF AUTOREFCOUNT}
  FEnvironment.AddRef;
{$ENDIF}
  try
    FEnvironment.Init;

    FhOCIError := FEnvironment.AllocErrorHandle;
    try
      FhOCISPool := AllocPoolHandle;
      try
        Mode := OCI_DEFAULT;
        if TOraConnectionParameters(ConnectionParameters).StatementCache then
          Mode := OCI_SPC_STMTCACHE;

        with TOraConnectionParameters(ConnectionParameters) do begin
          p := StringToHGlobalOCI(Server, Size, FEnvironment.UnicodeEnv);
          Res := OCI8.OCISessionPoolCreate(FEnvironment.hOCIEnv, FhOCIError, FhOCISPool, PoolName, PoolNameLen,
            p, Size, MinPoolSize, MaxPoolSize, 0, nil, 0, nil, 0, Mode);
          Marshal.FreeCoTaskMem(p);
          TOraError.Check(
            @OCI8.OCIErrorGet,
            Res,
            FEnvironment.UnicodeEnv,
            FhOCIError
          );
        end;

        FPoolName := PtrToStringOCI(PoolName, FEnvironment.UnicodeEnv);
      except
        FreePoolHandle(FhOCISPool);
        FhOCISPool := nil;
        raise;
      end;
    except
      FEnvironment.FreeErrorHandle(FhOCIError);
      FhOCIError := nil;
      raise;
    end;
  except
  {$IFNDEF AUTOREFCOUNT}
    FEnvironment.ReleaseRef;
  {$ENDIF}
    FEnvironment := nil;
    raise;
  end;
end;

procedure TOraOCIConnectionPool.FreeOCIPool;
begin
  if FPoolName <> '' then begin
    TOraError.Check(
      @OCI8.OCIErrorGet,
      OCI8.OCISessionPoolDestroy(FhOCISPool, FhOCIError, OCI_DEFAULT),
      FEnvironment.UnicodeEnv,
      FhOCIError
    );
    FPoolName := '';
  end;

  if FhOCISPool <> nil then begin
    OCI8.OCIHandleFree(FhOCISPool, OCI_HTYPE_SPOOL);
    FhOCISPool := nil;
  end;

  if FhOCIError <> nil then begin
    if FhOCIError <> nil then begin
      FEnvironment.FreeErrorHandle(FhOCIError);
      FhOCIError := nil;
    end;

  {$IFNDEF AUTOREFCOUNT}
    FEnvironment.ReleaseRef;
  {$ENDIF}
    FEnvironment := nil;
  end;
end;

function TOraOCIConnectionPool.GetConnection: TCRConnection;
begin
  if FPoolName = '' then
    CreateOCIPool;

  Result := TOCIConnection.Create;
  try
    Result.SetUsername(ConnectionParameters.Username);
    Result.SetPassword(ConnectionParameters.Password);
    TOraLocalConnectionPool.InitConnectorOraParams(Result, ConnectionParameters);

    TOCIConnection(Result).SetConnectionType(ctOCIPooled);
    TOCIConnection(Result).Connect(FPoolName);
    Result.Pool := Self;
    InterlockedIncrement(FTakenConnectionsCount);
  except
    Result.Free;
    raise;
  end;
end;

procedure TOraOCIConnectionPool.InternalPutConnection(CRConnection: TCRConnection);
begin
  CRConnection.Disconnect;
  CRConnection.Free;
  InterlockedDecrement(FTakenConnectionsCount);
end;

{$IFNDEF LITE}
{$IFDEF MSWINDOWS}

{ TOraMTSConnectionPool }

function TOraMTSConnectionPool.GetConnection: TCRConnection;
begin
{$IFDEF NET}
  if TOraConnectionParameters(ConnectionParameters).Direct then
    RaiseError(SMTSPoolNotSupportedWithDirect);
{$ENDIF}

  Result := TOCIConnection.Create;
  try
    Result.SetUsername(ConnectionParameters.Username);
    Result.SetPassword(ConnectionParameters.Password);
    Result.SetServer(ConnectionParameters.Server);
    TOraLocalConnectionPool.InitConnectorOraParams(Result, ConnectionParameters);
    TOCIConnection(Result).SetConnectionType(ctMTSPooled);
    TOCIConnection(Result).Connect('');
    Result.Pool := Self;
    InterlockedIncrement(FTakenConnectionsCount);
  except
    Result.Free;
    raise;
  end;
end;

procedure TOraMTSConnectionPool.InternalPutConnection(CRConnection: TCRConnection);
begin
  CRConnection.Disconnect;
  CRConnection.Free;
  InterlockedDecrement(FTakenConnectionsCount);
end;
{$ENDIF}
{$ENDIF}

{ TOraConnectionPoolManager }

class function TOraConnectionPoolManager.GetPoolManagerIndex: Integer;
begin
  Result := PoolManagerIndex;
end;

class procedure TOraConnectionPoolManager.SetPoolManagerIndex(Value: Integer);
begin
  PoolManagerIndex := Value;
end;

function TOraConnectionPoolManager.CreateConnectionPool(ConnectionParameters: TCRConnectionParameters): TCRConnectionPool;
begin
  case TOraConnectionParameters(ConnectionParameters).PoolingType of
    optLocal : Result := TOraLocalConnectionPool.Create(Self, ConnectionParameters);
    optOCI   : Result := TOraOciConnectionPool.Create(Self, ConnectionParameters);
  {$IFNDEF LITE}
  {$IFDEF MSWINDOWS}
    optMTS   : Result := TOraMTSConnectionPool.Create(Self, ConnectionParameters);
  {$ENDIF}
  {$ENDIF}
  else
    Result := nil;
    Assert(False);
  end;
end;

function TOraConnectionPoolManager.InternalGetConnection(
  ConnectionParameters: TCRConnectionParameters): TCRConnection;
var
  ProxyConnection: TCRConnection;
  OraConnectionParams: TOraConnectionParameters;
begin
  FLockGet.Enter;
  try
    Result := inherited InternalGetConnection(ConnectionParameters);
    OraConnectionParams := TOraConnectionParameters(ConnectionParameters);

    if (OraConnectionParams.ProxyUserName <> '') or (OraConnectionParams.ProxyPassword <> '') then begin
      ProxyConnection := Result;
      Result := TOCIConnection.Create;
      Result.SetUsername(OraConnectionParams.ProxyUserName);
      Result.SetPassword(OraConnectionParams.ProxyPassword);
      TOraLocalConnectionPool.InitConnectorOraParams(Result, ConnectionParameters);
      TOCIConnection(Result).ProxyConnection := TOCIConnection(ProxyConnection);
      Result.Pool := ProxyConnection.Pool;
      Result.Connect('');
    end;
  finally
    FLockGet.Leave;
  end;
end;

function TOraConnectionPoolManager.InternalCheckConnection(var Connection: TCRConnection): TCRConnection;
begin
  if TOCIConnection(Connection).ProxyConnection <> nil then begin
    Result := TOCIConnection(Connection).ProxyConnection;
    Connection.Free;
  end
  else
    Result := inherited InternalCheckConnection(Connection);
end;

initialization
  PoolManagerIndex := -1;

end.
