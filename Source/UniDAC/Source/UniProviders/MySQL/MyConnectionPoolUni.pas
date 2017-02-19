
//////////////////////////////////////////////////
//  MySQL Data Access Components
//  Copyright © 1998-2016 Devart. All right reserved.
//////////////////////////////////////////////////

{$I MyDac.inc}
unit MyConnectionPoolUni;

interface

uses
  Classes, CRConnectionPool, CRAccess, CRTypes, MemData, CRVio,
{$IFDEF VER6P}
  Variants,
{$ENDIF}
{$IFNDEF UNIDACPRO}
  MyClasses;
{$ELSE}
  MyClassesUni;
{$ENDIF}

type
  TMyConnectionParameters = class(TCRConnectionParameters)
  protected
    FEmbParams: TStrings;
    procedure SetEmbParams(Value: TStrings);
    procedure AssignTo(Dest: TPersistent); override;
    function ConnectParamsToString: string; override;
    property HttpOptions: THttpOptions read FHttpOptions;

  public
    Database: string;
    Port: integer;
    ConnectionTimeout: integer;
    Compress: boolean;
    UseUnicode: boolean;
    Charset: string;
    Protocol: TMyProtocol;
    Embedded: boolean;
  {$IFDEF HAVE_DIRECT}
    Direct: boolean;
    IPVersion: TIPVersion;
  {$ENDIF}
    Interactive: boolean;
    IsolationLevel: TCRIsolationLevel;
    SSLCipher: string;
    SSLCA: string;
    SSLKey: string;
    SSLCert: string;
    property EmbParams: TStrings read FEmbParams write SetEmbParams;

    constructor Create; override;
    destructor Destroy; override;
    function Equals(Obj: TCRConnectionParameters): boolean; override;
    function SetProp(Prop: integer; const Value: variant): boolean; override;
  end;

  TMyLocalConnectionPool = class(TCRLocalConnectionPool)
  protected
    class function GetConnectorClass: TCRConnectionClass; override;
    procedure InitConnectorParams(Connector: TCRConnection); override;
  end;

  TMyConnectionPoolManager = class(TCRConnectionPoolManager)
  protected
    class function GetPoolManagerIndex: Integer; override;
    class procedure SetPoolManagerIndex(Value: Integer); override;

    function CreateConnectionPool(ConnectionParameters: TCRConnectionParameters): TCRConnectionPool; override;
  end;

implementation

uses
{$IFDEF MSWINDOWS}
  Windows,
{$ENDIF}
{$IFDEF HAVE_DIRECT}
  {$IFNDEF UNIDACPRO}MySqlApiDirect,{$ELSE}MySqlApiDirectUni,{$ENDIF}
{$ENDIF}
  SysUtils, SyncObjs, CRProps, CRFunctions,
  {$IFNDEF UNIDACPRO}MyProps, MySqlApi;{$ELSE}MyPropsUni, MySqlApiUni;{$ENDIF}

var
  PoolManagerIndex: Integer;

{ TMyConnectionParameters}

constructor TMyConnectionParameters.Create;
begin
  inherited;
  FEmbParams := TStringList.Create;
  Direct := True;
end;

destructor TMyConnectionParameters.Destroy;
begin
  FEmbParams.Free;
  inherited;
end;

procedure TMyConnectionParameters.SetEmbParams(Value: TStrings);
begin
  FEmbParams.Assign(Value);
end;

procedure TMyConnectionParameters.AssignTo(Dest: TPersistent);
begin
  if Dest is TMyConnectionParameters then begin
    TMyConnectionParameters(Dest).Database := Database;
    TMyConnectionParameters(Dest).Port := Port;
    TMyConnectionParameters(Dest).ConnectionTimeout := ConnectionTimeout;
    TMyConnectionParameters(Dest).Compress := Compress;
    TMyConnectionParameters(Dest).UseUnicode := UseUnicode;
    TMyConnectionParameters(Dest).Charset := Charset;
    TMyConnectionParameters(Dest).Protocol := Protocol;
    TMyConnectionParameters(Dest).Embedded := Embedded;

  {$IFDEF HAVE_DIRECT}
    TMyConnectionParameters(Dest).Direct := Direct;
    TMyConnectionParameters(Dest).IPVersion := IPVersion;
  {$ENDIF}
    TMyConnectionParameters(Dest).Interactive := Interactive;
    TMyConnectionParameters(Dest).IsolationLevel := IsolationLevel;
    TMyConnectionParameters(Dest).SSLCipher := SSLCipher;
    TMyConnectionParameters(Dest).SSLCA := SSLCA;
    TMyConnectionParameters(Dest).SSLKey := SSLKey;
    TMyConnectionParameters(Dest).SSLCert := SSLCert;
    TMyConnectionParameters(Dest).EmbParams.Assign(EmbParams);
  end;

  inherited;
end;

function TMyConnectionParameters.ConnectParamsToString: string;
begin
  Result := inherited ConnectParamsToString + Format(
    'Port=%d'#13'Database=%s'#13,
    [Port, Database]);
end;

function TMyConnectionParameters.Equals(Obj: TCRConnectionParameters): boolean;
var
  O: TMyConnectionParameters;
begin
  Result := inherited Equals(Obj);
  if Result and (Obj is TMyConnectionParameters) then begin
    O := TMyConnectionParameters(obj);
    Result :=
      (AnsiCompareText(O.Database, Database) = 0) and
      (O.Port = Port) and
      (O.ConnectionTimeout = ConnectionTimeout) and
      (O.Compress = Compress) and
      (O.UseUnicode = UseUnicode) and
      (O.Charset = Charset) and
      (O.Protocol = Protocol) and
      (O.Embedded = Embedded) and
      (O.Interactive = Interactive) and
      (O.IsolationLevel = IsolationLevel)
    {$IFDEF HAVE_DIRECT}
      and (O.Direct = Direct)
      and (O.IPVersion = IPVersion)
    {$ENDIF}
      and (
        (Protocol <> mpSSL) or
        ((O.SSLCipher = SSLCipher) and
         (O.SSLCA = SSLCA) and
         (O.SSLKey = SSLKey) and
         (O.SSLCert = SSLCert))
      )
      ;
  end;
end;

function TMyConnectionParameters.SetProp(Prop: integer; const Value: variant): boolean;
begin
  Result := True;
  case Prop of
    prDatabase:
      Database := Value;
    prPort:
      Port := Value;
    prConnectionTimeout:
      ConnectionTimeout := Value;
    prCharset:
      Charset := Value;
    prUseUnicode:
      UseUnicode := Value;
    prCompress:
      Compress := Value;
    prProtocol:
      Protocol := TMyProtocol(Value);
    prEmbedded:
      Embedded := Value;
    prEmbParams:
      FEmbParams.Text := Trim(string(Value));
  {$IFDEF HAVE_DIRECT}
    prDirect:
      Direct := Value;
    prIPVersion:
      IPVersion := Value;
  {$ENDIF}
    prInteractive:
      Interactive := Value;
    prIsolationLevel:
      IsolationLevel := Value;
    prSSLCipher:
      SSLCipher := Value;
    prSSLCA:
      SSLCA := Value;
    prSSLKey:
      SSLKey := Value;
    prSSLCert:
      SSLCert := Value;
    prHttpUrl:
      FHttpOptions.Url := Value;
    prHttpUsername:
      FHttpOptions.Username := Value;
    prHttpPassword:
      FHttpOptions.Password := Value;
    prProxyHostname:
      FHttpOptions.ProxyOptions.Hostname := Value;
    prProxyPort:
      FHttpOptions.ProxyOptions.Port := integer(Value);
    prProxyUsername:
      FHttpOptions.ProxyOptions.Username := Value;
    prProxyPassword:
      FHttpOptions.ProxyOptions.Password := Value;
  else
    Result := inherited SetProp(Prop, Value);
  end;
end;

{ TMyLocalConnectionPool }

class function TMyLocalConnectionPool.GetConnectorClass: TCRConnectionClass;
begin
  Result := TMySQLConnection;
end;

procedure TMyLocalConnectionPool.InitConnectorParams(Connector: TCRConnection);
begin
  Connector.SetProp(prDatabase, TMyConnectionParameters(ConnectionParameters).Database);
  Connector.SetProp(prConnectionTimeout, TMyConnectionParameters(ConnectionParameters).ConnectionTimeout);
  Connector.SetProp(prPort, TMyConnectionParameters(ConnectionParameters).Port);
  Connector.SetProp(prEmbedded, TMyConnectionParameters(ConnectionParameters).Embedded);
{$IFDEF HAVE_DIRECT}
  Connector.SetProp(prDirect, TMyConnectionParameters(ConnectionParameters).Direct);
  Connector.SetProp(prIPVersion, TMyConnectionParameters(ConnectionParameters).IPVersion);
{$ENDIF}
  Connector.SetProp(prCompress, TMyConnectionParameters(ConnectionParameters).Compress);
  Connector.SetProp(prUseUnicode, TMyConnectionParameters(ConnectionParameters).UseUnicode);
  Connector.SetProp(prCharset, TMyConnectionParameters(ConnectionParameters).Charset);
  Connector.SetProp(prProtocol, Integer(TMyConnectionParameters(ConnectionParameters).Protocol));
  Connector.SetProp(prInteractive, TMyConnectionParameters(ConnectionParameters).Interactive);
  Connector.SetProp(prIsolationLevel, TMyConnectionParameters(ConnectionParameters).IsolationLevel);

  Connector.IOHandler := ConnectionParameters.IOHandler;
  Connector.SetProp(prSSLCipher, TMyConnectionParameters(ConnectionParameters).SSLCipher);
  Connector.SetProp(prSSLCA, TMyConnectionParameters(ConnectionParameters).SSLCA);
  Connector.SetProp(prSSLKey, TMyConnectionParameters(ConnectionParameters).SSLKey);
  Connector.SetProp(prSSLCert, TMyConnectionParameters(ConnectionParameters).SSLCert);

  Connector.SetProp(prHttpUrl, TMyConnectionParameters(ConnectionParameters).HttpOptions.Url);
  Connector.SetProp(prHttpUsername, TMyConnectionParameters(ConnectionParameters).HttpOptions.Username);
  Connector.SetProp(prHttpPassword, TMyConnectionParameters(ConnectionParameters).HttpOptions.Password);
  Connector.SetProp(prProxyHostname, TMyConnectionParameters(ConnectionParameters).HttpOptions.ProxyOptions.Hostname);
  Connector.SetProp(prProxyPort, TMyConnectionParameters(ConnectionParameters).HttpOptions.ProxyOptions.Port);
  Connector.SetProp(prProxyUsername, TMyConnectionParameters(ConnectionParameters).HttpOptions.ProxyOptions.Username);
  Connector.SetProp(prProxyPassword, TMyConnectionParameters(ConnectionParameters).HttpOptions.ProxyOptions.Password);

  Connector.SetProp(prEmbParams, TMyConnectionParameters(ConnectionParameters).EmbParams.Text);
  Connector.OnError := ConnectionParameters.OnError;

  inherited;
end;

{ TMyConnectionPoolManager }

class function TMyConnectionPoolManager.GetPoolManagerIndex: Integer;
begin
  Result := PoolManagerIndex;
end;

class procedure TMyConnectionPoolManager.SetPoolManagerIndex(Value: Integer);
begin
  PoolManagerIndex := Value;
end;

function TMyConnectionPoolManager.CreateConnectionPool(ConnectionParameters: TCRConnectionParameters): TCRConnectionPool;
begin
  Result := TMyLocalConnectionPool.Create(Self, ConnectionParameters);
end;

initialization
  PoolManagerIndex := -1;

end.
