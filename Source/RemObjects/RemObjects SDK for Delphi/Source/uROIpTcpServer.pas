unit uROIpTcpServer;

{----------------------------------------------------------------------------}
{ RemObjects SDK Library - Synapse Components                                }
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
  Classes, uROServer, uROClientIntf, uIPAsyncSocket,
  uROThreadPool;

type
  TROIpTCPServer = class(TROServer)
  private
    fServeRodl: Boolean;
    fSocket4,
    fSocket6: TIPAsyncSocket;
    fThreadPool: TROThreadPool;
    fPort: Integer;
    fOwnsThreadPool: Boolean;
    fOnManualBindSocket: TNotifyEvent;
    fActive: Boolean;
    fBindV4,
    fBindV6: Boolean;
    fClients: TInterfaceList;
    fMaxRequestsize: Integer;
    fTimeout: Integer;
    procedure cbAccept(aSender: TIPBaseAsyncSocket);
    procedure SetThreadPool(const Value: TROThreadPool);
    procedure DisconnectClients;
  protected
    procedure IntSetActive(const Value: boolean); override;
    function IntGetActive : boolean; override;

    function GetPort: Integer;override;
    procedure SetPort(const Value: Integer);override;
    function GetServerType: TROServerType; override;
  public
    constructor Create(aComponent: TComponent); override;
    destructor Destroy; override;

    property SocketV4: TIPAsyncSocket read fSocket4;
    property SocketV6: TIPAsyncSocket read fSocket6;
  published
    property Port;
    property BindV6: Boolean read fBindV6 write fBindV6 default false;
    property BindV4: Boolean read fBindV4 write fBindV4 default true;
    property ServeRodl : Boolean read fServeRodl write fServeRodl default true;
    property OnGetRODLReader;
    property MaxRequestSize: Integer read fMaxRequestSize write fMaxRequestSize default 5 * 1024 * 1024;
    property Timeout: Integer read fTimeout write fTimeout default 120;

    property ThreadPool: TROThreadPool read fThreadPool write SetThreadPool;

    property OnManualBindSocket: TNotifyEvent read fOnManualBindSocket write fOnManualBindSocket;
  end;
  TByteArray = array of Byte;
  TByteArrayWrapper = class(TStream)
  private
    fPosition: Integer;
    fData: TByteArray;
  protected
{$IFDEF DELPHI7UP}
    function GetSize: Int64; override;
{$ENDIF}
  public
    constructor Create(const aData: TByteArray);
    function Read(var Buffer; Count: Integer): Integer; override;
    function Write(const Buffer; Count: Integer): Integer; override;
    function Seek(Offset: Integer; Origin: Word): Integer; override;
  end;


implementation
uses
  {$IFDEF MSWINDOWS}Windows,{$ENDIF}
  uROHTTPTools, uROHTTPDispatch, SysUtils, uROClasses;
type
  TIPTCPContext = class;
  IIPTCPContext = interface
    ['{EC581981-DF92-4929-8480-D738E2519175}']
    function GetSelf: TIPTCPContext;
  end;
  TIPTCPContext = class(TInterfacedObject, IIPTCPContext, IROTransport, IROTCPTransport)
  private
    fConnection: TIPBaseAsyncSocket;
    fDisconnected: Boolean;
    fOwner: TROIpTCPServer;
    fRequestData: TByteArray;
    fResponseData: TMemoryStream;
    procedure cbDisconnect(sender: TIPBaseAsyncSocket);
    procedure cbRequestSize(sender: TIPBaseAsyncSocket);
    procedure cbRequest(sender: TIPBaseAsyncSocket);
    procedure cbResponseSent(Sender: TIPBaseAsyncSocket);
  public
    constructor Create(aOwner: TROIpTCPServer; aConnection: TIPBaseAsyncSocket);
    destructor Destroy; override;
    procedure Disconnect;
    procedure SendResponse;
    function GetSelf: TIPTCPContext;
    property Connection: TIPBaseAsyncSocket read fConnection write fConnection;
    property Owner: TROIpTCPServer read fOwner;
    property ResponseData: TMemoryStream read fResponseData;
    function GetClientAddress: String;
    function GetTransportObject: TObject;
  end;


{ TROIpTCPServer }

constructor TROIpTCPServer.Create(aComponent: TComponent);
begin
  inherited Create(aComponent);
  fMaxRequestsize := 5 * 1024 * 1024;
  fPort := 8090;
  fBindV4 := true;
  fBindV6 := false;
  fClients := TInterfaceList.Create;
end;

destructor TROIpTCPServer.Destroy;
begin
  fActive := False;
  DisconnectClients;
  FreeAndNil(fSocket4);
  FreeAndNil(fSocket6);
  fClients.Free;
  if fOwnsThreadPool then
    fThreadPool.Free;
  inherited Destroy;
end;

function TROIpTCPServer.GetPort: Integer;
begin
  result := fPort;
end;

function TROIpTCPServer.GetServerType: TROServerType;
begin
  Result := rstTCP;
end;

function TROIpTCPServer.IntGetActive: boolean;
begin
  result := fActive;
end;

procedure TROIpTCPServer.DisconnectClients;
var
  i: integer;
  ctx: TIPTCPContext;
begin
  fClients.Lock;
  try
    for i := fClients.Count-1 downto 0 do begin
      ctx := IIPTCPContext(fClients[i]).GetSelf;
      ctx.fOwner := nil;
      ctx.Disconnect;
    end;
  finally
    fClients.Unlock;
  end;
  fClients.Clear;
end;


procedure TROIpTCPServer.IntSetActive(const Value: boolean);
var lActualPort: integer;
begin
  inherited;
  if Value = fActive then exit;
  fActive := value;
  if Value then begin
    if fThreadPool = nil then begin
      fThreadPool := TROThreadPool.Create(nil);
      fOwnsThreadPool := true;
    end;
    lActualPort := fPort;
    if fBindV4 then begin
      fSocket4 := TIPAsyncSocket.Create(rsmTCPIP4);
      if not assigned(fOnManualBindSocket) then begin
        fSocket4.Bind('0.0.0.0', fPort);
        lActualPort := fSocket4.GetLocalPort;
      end;
    end;
    if fBindV6 then begin
      fSocket6 := TIPAsyncSocket.Create(rsmTCPIP6);
      if not assigned(fOnManualBindSocket) then begin
        fSocket6.Bind('::', fPort);
        lActualPort := fSocket6.GetLocalPort;
      end;
    end;
    if fPort <> lActualPort then fPort := lActualPort; 
    if assigned(fOnManualBindSocket) then fOnManualBindSocket(self);
    if assigned(fSocket4) then begin
      fSocket4.Listen(10);
      fSocket4.BeginAccept(cbAccept);
    end;
    if assigned(fSocket6) then begin
      fSocket6.Listen(10);
      fSocket6.BeginAccept(cbAccept);
    end;
  end else begin
    DisconnectClients;
    FreeAndNil(fSocket4);
    FreeAndNil(fSocket6);
  end;
end;

procedure TROIpTCPServer.SetPort(const Value: Integer);
begin
  fPort := Value;
end;

procedure TROIpTCPServer.SetThreadPool(const Value: TROThreadPool);
begin
  if fOwnsThreadPool then begin
    FreeAndNil(fThreadPool);
  end;
  fOwnsThreadPool := false;
  fThreadPool := Value;
end;

procedure TROIpTCPServer.cbAccept(aSender: TIPBaseAsyncSocket);
var
  lSock: TIPBaseAsyncSocket;
  lContext: IIPTCPContext;
begin
  try
    lSock := aSender.EndAccept;
  except
    on e: EIPSocketError do
      exit;
      // We're shutting down, exit now.
  end;
  lContext := TIPTCPContext.Create(self, lSock);
  lSock.NoDelay := true;
  fClients.Add(lContext);
  aSender.BeginAccept(cbAccept);
end;

{ TIPTCPContext }

procedure TIPTCPContext.cbDisconnect(sender: TIPBaseAsyncSocket);
var
  lConn: TIPBaseAsyncSocket;
  lRef: integer;
begin
  if FRefCount <> 0 then lRef := _AddRef else lRef := -1;
  try
    fDisconnected := true;
    lConn := fConnection;
    fConnection := nil;
    if lConn <> nil then begin
      lConn.EndDisconnect;
      lConn.Free;
    end;
    if assigned(fOwner) then begin
      fOwner.fClients.Remove(IIPTCPContext(self));
      fOwner:=nil;
    end;
  finally
    if lRef <> -1 then _Release;
  end;
end;

procedure TIPTCPContext.cbRequestSize(sender: TIPBaseAsyncSocket);
var
  lRequest: Integer;
begin
  if sender.EndReceive <> 4 then begin
    cbDisconnect(sender);
    exit;
  end;
  lRequest := fRequestData[3] or
    (fRequestData[2] shl 8) or
    (fRequestData[1] shl 16) or
    (fRequestData[0] shl 24);
  if lRequest > fOwner.MaxRequestSize then begin
    cbDisconnect(sender);
    exit;
  end;
  SetLength(fRequestData, lRequest);
  fConnection.BeginReceive(@fRequestData[0], 0, lRequest, cbRequest);
end;

type
  TIPTCPWorker = class(TInterfacedObject, IROThreadPoolCallback)
  private
    fContext: IIPTCPContext;
  public
    constructor Create(aContext: IIPTCPContext);
    procedure Callback(Caller: TROThreadPool; aThread: TThread);
  end;

procedure TIPTCPContext.cbRequest(sender: TIPBaseAsyncSocket);
begin
  if sender.EndReceive <> Length(fRequestData) then begin
    cbDisconnect(sender);
    exit;
  end;
  try
    fOwner.fThreadPool.QueueItem(TIPTCPWorker.Create(Self));
  except
    cbDisconnect(sender);
    exit;
  end;
end;

constructor TIPTCPContext.Create(aOwner: TROIpTCPServer;
  aConnection: TIPBaseAsyncSocket);
begin
  fOwner := aOwner;
  fConnection := aConnection;
  fconnection.Buffered := true;
  fConnection.OnTimeout := cbDisconnect;
  fConnection.OnDisconnected := cbDisconnect;
  fConnection.IdleTimeout := fOwner.Timeout;
  SetLength(fRequestData, 4);
  fResponseData := TMemoryStream.Create;
  fConnection.BeginReceive(@fRequestData[0], 0, 4, cbRequestSize);
end;

destructor TIPTCPContext.Destroy;
begin
  if fConnection<>nil then cbDisconnect(fConnection);
  fResponseData.Free;
  inherited;
end;

procedure TIPTCPContext.Disconnect;
begin
  fDisconnected := true;

  if assigned(fConnection) then
    fConnection.BeginDisconnect(cbDisconnect);
end;

function TIPTCPContext.GetSelf: TIPTCPContext;
begin
  result := self;
end;

procedure TIPTCPContext.SendResponse;
var
  lLength: Integer;
begin
  lLength := fResponseData.Size;
  fResponseData.Position := 0;
  if fResponseData.Size < 1020 then begin
    SetLength(fRequestData, 4 + fResponseData.Size);
  end else
    SetLength(fRequestData, 1024);
  fRequestData[3] := Byte(lLength);
  fRequestData[2] := Byte(Integer(lLength shr 8));
  fRequestData[1] := Byte(Integer(lLength shr 16));
  fRequestData[0] := Byte(Integer(lLength shr 24));
  fResponseData.Read(fRequestData[4], Length(fRequestData)-4);
  fConnection.BeginSend(@fRequestData[0], 0, Length(fRequestData), cbResponseSent);
end;

procedure TIPTCPContext.cbResponseSent(Sender: TIPBaseAsyncSocket);
var
  lLength: Integer;
begin
  if fConnection.EndSend <= 0 then begin
    cbDisconnect(fConnection);
    exit;
  end;

  lLength := fResponseData.Read(fRequestData[0], 1024);
  if lLength = 0 then begin
    if Length(fRequestData) < 4 then SetLength(fRequestData, 4);
    fResponseData.Clear;
    fConnection.BeginReceive(@fRequestData[0], 0, 4, cbRequestSize);
  end else begin
    fConnection.BeginSend(@fRequestData[0], 0, lLength, cbResponseSent);
  end;
end;

function TIPTCPContext.GetClientAddress: String;
begin
  Result := fConnection.GetRemoteIp;
end;

function TIPTCPContext.GetTransportObject: TObject;
begin
  Result := fOwner;
end;

{ TIPTCPWorker }

procedure TIPTCPWorker.Callback(Caller: TROThreadPool; aThread: TThread);
var
  lWrapper: TROBinaryMemoryStream;
  ctx: TIPTCPContext;
begin
  ctx :=fContext.GetSelf;
  lWrapper := TROBinaryMemoryStream.Create;
  try
    lWrapper.Write(ctx.fRequestData[0], Length(ctx.fRequestData));
    try
      if (ctx.fOwner.ServeRodl) or ((lWrapper.Size <> 0) and (lWrapper.Size <> 4)) then
        ctx.fOwner.DispatchMessage(ctx, lWrapper, ctx.ResponseData);
      ctx.SendResponse;
    except
      // can't have exceptions escape
    end;
  finally
    lWrapper.Free;
  end;
end;

constructor TIPTCPWorker.Create(aContext: IIPTCPContext);
begin
  fContext := aContext;
end;

{ TByteArrayWrapper }

constructor TByteArrayWrapper.Create(const aData: TByteArray);
begin
  inherited Create;
  fData := aData;
end;

{$IFDEF DELPHI7UP}
function TByteArrayWrapper.GetSize: Int64;
begin
  result := Length(fData);
end;
{$ENDIF}

function TByteArrayWrapper.Read(var Buffer; Count: Integer): Integer;
begin
  if fPosition + Count > Length(fData) then
    Count := Length(fData) - fPosition;
  Move(fData[fPosition], Buffer, Count);
  fPosition := fPosition + Count;
  result := Count;
end;

function TByteArrayWrapper.Seek(Offset: Integer; Origin: Word): Integer;
begin
  case Origin of
    soFromBeginning: fPosition := Offset;
    soFromCurrent: fPosition := fPosition + Offset;
    soFromEnd: fPosition := Length(fData) + Offset;
  end;
  if fPosition < 0 then fPosition := 0 else
  if fPosition > Length(fData) then fPosition := Length(fData); 
  result := fPosition;
end;

function TByteArrayWrapper.Write(const Buffer; Count: Integer): Integer;
begin
  {$IFDEF FPC}
  Result := 0;
  {$ENDIF}
  raise Exception.Create('Not Implemented');
end;

initialization
  RegisterServerClass(TROIpTCPServer);
finalization
  UnregisterServerClass(TROIpTCPServer);
end.
