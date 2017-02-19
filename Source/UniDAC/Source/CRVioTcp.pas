//////////////////////////////////////////////////
//  Copyright © 1998-2016 Devart. All right reserved.
//////////////////////////////////////////////////

{$I Dac.inc}
unit CRVioTcp;

interface

uses
  Classes, SysUtils,
{$IFDEF POSIX}
  Posix.SysTypes, Posix.Pthread, Posix.SysSocket,
{$ENDIF}
{$IFDEF MSWINDOWS}
  {$IFNDEF FPC}
  {$IFNDEF BCB}
  {$NOINCLUDE winsock}
  {$HPPEMIT '#include <winsock2.h>'}
  {$ENDIF}
  {$ENDIF}
  WinSock,
{$ENDIF}
{$IFDEF UNIX}
  sockets, baseunix, unix, netdb,
{$ENDIF}
  SyncObjs,
  CLRClasses, CRTypes, CRVio, CRVioSocket;

resourcestring
  SUnknownSocketError = 'Unknown socket error';
  SWSAStartupFailed = 'WSAStartup failed.'#$D#$A'Socket Error Code: %d';
  SUnknownHost = 'Unknown host ''%s''.'#$D#$A'Socket Error Code: %d($%X)';
  SCannotCreateSocket = 'Cannot create TCP/IP socket:'#$D#$A'%s.'#$D#$A'Socket Error Code: %d($%X)';
  SCannotBind = 'Cannot bind to address ''%s'':'#$D#$A'%s.'#$D#$A'Socket Error Code: %d($%X)';
  SCannotConnect = 'Cannot connect to server on host ''%s'':'#$D#$A'%s.'#$D#$A'Socket Error Code: %d($%X)';
  SConnectionTimeout = 'Cannot connect to server on host ''%s'': Connection timed out';
  SErrorOnListening = 'Error on listening for incoming connection:'#$D#$A'%s.'#$D#$A'Socket Error Code: %d($%X)';
  SErrorOnAccepting = 'Error on accepting of incoming connection attempt:'#$D#$A'%s.'#$D#$A'Socket Error Code: %d($%X)';
  SErrorOnSettingOptions = 'Error on setting socket options:'#$D#$A'%s.'#$D#$A'Socket Error Code: %d($%X)';
  SErrorOnRetrievingOptions = 'Error on retrieving socket options:'#$D#$A'%s.'#$D#$A'Socket Error Code: %d($%X)';
  SErrorOnDataReading = 'Error on data reading from the connection:'#$D#$A'%s.'#$D#$A'Socket Error Code: %d($%X)';
  SErrorOnDataWriting = 'Error on data writing to the connection:'#$D#$A'%s.'#$D#$A'Socket Error Code: %d($%X)';
  SInvalidDataWriting = 'Error on data writing to the connection: Invalid socket';

type
  TCRConnectMode = (cmBind, cmConnect);

  TCRVioTcp = class(TCRVioSocket)
  private
    FRemoteSockAddr: PSockAddr;
    FConnectMode: TCRConnectMode;

    FBeginConnect: Boolean;
    FBeginAccept: Boolean;
    FAcceptedSocket: TCRVioTcp;

    class function InternalConnect(const Host: string; Port: integer; IPVersion: TIPVersion; ConnectMode: TCRConnectMode;
      out SockAddr: PSockAddr; var Sd: NativeInt; var LastError: string; var LastErrorCode: integer): boolean;

    function GetRemoteSockAddr: PSockAddr;
    procedure SetRemoteSockAddr(Value: PSockAddr);

  protected
    procedure Init; override;
    procedure CloseSocket; override;
    function GetAvailable: Integer; override;

  public
    function CreateNew(NewSd: NativeInt; From: PSockAddr): TCRVioTcp;
    function TryConnect: Boolean; override;
    procedure Connect; override;
    procedure Bind;
    procedure ShutDown(how: Integer);

    class function GetSockAddrSize(SockAddr: PSockAddr): {$IFDEF POSIX}socklen_t{$ELSE}Integer{$ENDIF};

    procedure Listen(Backlog: Integer);
    procedure Accept(out NewSd: NativeInt; out From: PSockAddr);
    function GetSocketOption(OptionLevel, OptionName: integer): integer;
    procedure SetSocketOption(OptionLevel, OptionName, OptionValue: integer);
    function BeginConnect(const AHost: string; APort: Integer; AIPVersion: TIPVersion;
      Callback: AsyncCallback; State: TObject): IScAsyncResult;
    procedure EndConnect(AsyncResult: IScAsyncResult);
    function BeginAccept(Callback: AsyncCallback; State: TObject): IScAsyncResult;
    function EndAccept(AsyncResult: IScAsyncResult): TCRVioTcp;

    function ReadNoWait(const buffer: TValueArr; offset, count: integer): integer; override;
    function WriteNoWait(const buffer: TValueArr; offset, count: integer): integer; override;
    function Write(const buffer: TValueArr; offset, count: integer): integer; override;

    property RemoteSockAddr: PSockAddr read GetRemoteSockAddr;
  end;

  TConnector = class(TThread)
  private
  {$IFNDEF MSWINDOWS}
    FEndEvent: TEvent;
  {$ENDIF}

    FConnectMode: TCRConnectMode;
    FHostname: string;
    FPort: integer;
    FIPVersion: TIPVersion;
    FSd: NativeInt;
    FSockAddr: PSockAddr;
    FLastError: string;
    FLastErrorCode: integer;
  protected
    procedure Execute; override;
  public
    constructor Create(const Hostname: string; Port: integer; IPVersion: TIPVersion; ConnectMode: TCRConnectMode);
    destructor Destroy; override;
    function Wait(Timeout: Cardinal): boolean;
  end;

function GetHostName: string;

const
  {$EXTERNALSYM SD_SEND}
  SD_SEND = 1;
  {$EXTERNALSYM SD_BOTH}
  SD_BOTH = 2;
{$IFNDEF MSWINDOWS}
  SOCKET_ERROR = -1;
  {$EXTERNALSYM SOCKET_ERROR}
{$ENDIF}

implementation

uses
{$IFDEF MSWINDOWS}
  Windows,
{$ENDIF}
{$IFDEF POSIX}
  Posix.ArpaInet, Posix.Errno, Posix.Fcntl,
  Posix.NetDB, Posix.NetinetIn, Posix.NetinetTCP,
  Posix.UniStd, Posix.SysTime, Posix.SysSelect,
{$ENDIF}
  CRFunctions;

{$I CRSocketImpl.inc}

function GetHostName: string;
{$IFNDEF UNIX}
var
  str: array [0..63] of AnsiChar;
{$ENDIF}
{$IFDEF MSWINDOWS}
  Res: integer;
{$ENDIF}
begin
{$IFDEF MSWINDOWS}
  Res := Startup;
  if Res <> 0 then
    raise SocketException.CreateFmt(SWSAStartupFailed, [Res], Res);
{$ENDIF}

{$IFDEF UNIX}
  Result := Unix.GetHostName;
{$ELSE}
  Result := '';
  if {$IFDEF POSIX}Posix.Unistd.{$ELSE}WinSock.{$ENDIF}gethostname({$IFNDEF NEXTGEN}str{$ELSE}PAnsiChar(@str[0]){$ENDIF}, 64) = 0 then
    Result := string(AnsiString({$IFNDEF NEXTGEN}str{$ELSE}PAnsiChar(@str[0]){$ENDIF}));
{$ENDIF}
end;

{ TCRVioTcp }

procedure TCRVioTcp.Init;
begin
  inherited;

  FConnectMode := cmConnect;
end;

procedure TCRVioTcp.CloseSocket;
begin
  inherited;

  SetRemoteSockAddr(nil);
end;


class function TCRVioTcp.GetSockAddrSize(SockAddr: PSockAddr): {$IFDEF POSIX}socklen_t{$ELSE}Integer{$ENDIF};
begin
  if (SockAddr <> nil) and ({$IFDEF POSIX}Psockaddr_in{$ENDIF}(SockAddr).sin_family = AF_INET6) then
    Result := sizeof(sockaddr_in6)
  else
    Result := sizeof(sockaddr_in);
end;


function TCRVioTcp.GetRemoteSockAddr: PSockAddr;
begin
  if FRemoteSockAddr = nil then
    raise SocketException.Create(SSocketNotConnected);

  Result := FRemoteSockAddr;
end;

procedure TCRVioTcp.SetRemoteSockAddr(Value: PSockAddr);
begin
  if FRemoteSockAddr <> nil then
    FreeMem(FRemoteSockAddr);

  FRemoteSockAddr := Value;
end;

class function TCRVioTcp.InternalConnect(const Host: string; Port: integer; IPVersion: TIPVersion; ConnectMode: TCRConnectMode;
  out SockAddr: PSockAddr; var Sd: NativeInt; var LastError: string; var LastErrorCode: integer): boolean;
var
  HostAddrInfo: PAddrInfo;
  RetVal: integer;
begin
  Result := False;
  SockAddr := nil;

  RetVal := GetHostAddrInfo(Host, IPVersion, HostAddrInfo);
  if (RetVal <> 0) or (HostAddrInfo = nil) then begin
    LastErrorCode := GetSocketError;
    LastError := Format(SUnknownHost, [Host, LastErrorCode, LastErrorCode]);
    Exit;
  end;

  try
    if Sd = SOCKET_ERROR then begin
      Sd := SocketCreate({$IFDEF POSIX}Psockaddr_in{$ENDIF}(HostAddrInfo.ai_addr).sin_family, SOCK_STREAM, IPPROTO_TCP);
      if Sd = SOCKET_ERROR then begin
        LastErrorCode := GetSocketError;
        LastError := Format(SCannotCreateSocket, [SysErrorMessage(LastErrorCode), LastErrorCode, LastErrorCode]);
        Exit;
      end;
      SocketKeepalive(Sd, True);
    end;

    {$IFDEF POSIX}Psockaddr_in{$ENDIF}(HostAddrInfo.ai_addr).sin_port := htons(Port);

    try
      if ConnectMode = cmBind then begin
        // Bind the Socket to the desired port
      {$IFDEF UNIX}
        if (fpbind(Sd, HostAddrInfo.ai_addr, HostAddrInfo.ai_addrlen) < 0)
      {$ENDIF}
      {$IFDEF POSIX}
        if (Posix.SysSocket.bind(Sd, HostAddrInfo.ai_addr^, HostAddrInfo.ai_addrlen) < 0)
      {$ENDIF}
      {$IFDEF MSWINDOWS}
        if (WinSock.bind(Sd, HostAddrInfo.ai_addr^, HostAddrInfo.ai_addrlen) < 0)
      {$ENDIF}
        then begin
          LastErrorCode := GetSocketError;
          LastError := Format(SCannotBind, [Host, SysErrorMessage(LastErrorCode), LastErrorCode, LastErrorCode]);
          Exit;
        end;
      end
      else begin
      {$IFDEF UNIX}
        if (fpconnect(Sd, HostAddrInfo.ai_addr, HostAddrInfo.ai_addrlen) < 0)
      {$ENDIF}
      {$IFDEF POSIX}
        if (Posix.SysSocket.connect(Sd, HostAddrInfo.ai_addr^, HostAddrInfo.ai_addrlen) < 0)
      {$ENDIF}
      {$IFDEF MSWINDOWS}
        if (WinSock.connect(Sd, HostAddrInfo.ai_addr^, HostAddrInfo.ai_addrlen) < 0)
          and (WSAGetLastError <> WSAEWOULDBLOCK)
      {$ELSE}
          {and ??? errno = EWOUDLBLOCK}
      {$ENDIF}
        then begin
          LastErrorCode := GetSocketError;
          LastError := Format(SCannotConnect, [Host, SysErrorMessage(LastErrorCode), LastErrorCode, LastErrorCode]);
          Exit;
        end;
      end;

      Result := True;
    finally
      if not Result then begin
        SocketClose(Sd);
        Sd := SOCKET_ERROR;
      end;
    end;

    GetMem(SockAddr, HostAddrInfo.ai_addrlen);
    Move(HostAddrInfo.ai_addr^, SockAddr^, HostAddrInfo.ai_addrlen);

  finally
  {$IFDEF MSWINDOWS}
    if not IsAddrInfoSupported then
      ApiFreeAddrInfo(HostAddrInfo)
    else
  {$ENDIF}
      FreeAddrInfo(HostAddrInfo{$IFDEF POSIX}^{$ENDIF});
  end;
end;

function TCRVioTcp.TryConnect: Boolean;
var
{$IFDEF MSWINDOWS}
  Res: integer;
{$ENDIF}
  Connector: TConnector;
  OldValue: integer;
  SockAddr: PSockAddr;
  Host: string;
  ConnectionTimeoutMSec: cardinal;
begin
  Result := inherited TryConnect;

  FLastError := '';
  FLastErrorCode := 0;
  if FHostname = '' then
    FHostname := LOCAL_HOST;

  try
  {$IFDEF MSWINDOWS}
    Res := Startup;
    if Res <> 0 then begin
      FLastErrorCode := Res;
      FLastError := Format(SWSAStartupFailed, [Res]);
      Exit;
    end;
    LoadWS2_32Lib; // load WSAIoctl function
  {$ENDIF}

    if FConnectMode = cmBind then
      Host := FBindAddress
    else
      Host := FHostName;

    if FConnectionTimeout > 0 then begin
      Connector := TConnector.Create(Host, FPort, FIPVersion, FConnectMode);
      try
        if (Int64(FConnectionTimeout) * 1000) > MaxInt then
          ConnectionTimeoutMSec := MaxInt
        else
          ConnectionTimeoutMSec := FConnectionTimeout * 1000;

        if Connector.Wait(ConnectionTimeoutMSec) then begin
        {$IFDEF MSWINDOWS}
          TerminateThread(Connector.Handle, 0);
        {$ENDIF}
        {$IFDEF POSIX}
          pthread_detach(pthread_t(Connector.ThreadID));
          Connector.FreeOnTerminate := True;
        {$ENDIF POSIX}
          FLastError := Format(SConnectionTimeout, [Host]);
        end
        else begin
          FLastError := Connector.FLastError;
          FLastErrorCode := Connector.FLastErrorCode;
          FSd := Connector.FSd;
          SockAddr := Connector.FSockAddr;
          Result := FLastError = '';
        end;
      finally
        if not Connector.FreeOnTerminate then
          Connector.Free;
      end;
    end
    else
      Result := InternalConnect(Host, FPort, FIPVersion, FConnectMode, SockAddr, FSd, FLastError, FLastErrorCode);

    if not Result then
      Exit;

    try
      SetRemoteSockAddr(SockAddr);

      if FConnectMode = cmConnect then
        SocketFastsend(FSd);

      // Force to set timeout
      OldValue := FSendTimeout;
      try
        FSendTimeout := -1;
        SetSendTimeout(OldValue);
      finally
        FSendTimeout := OldValue;
      end;

      OldValue := FReceiveTimeout;
      try
        FReceiveTimeout := -1;
        SetReceiveTimeout(OldValue);
      finally
        FReceiveTimeout := OldValue;
      end;

      if FSendBuffer <> DefaultBuffer then begin
        OldValue := FSendBuffer;
        try
          FSendBuffer := -1;
          SetSendBuffer(OldValue);
        finally
          FSendBuffer := OldValue;
        end;
      end;

      if FReceiveBuffer <> DefaultBuffer then begin
        OldValue := FReceiveBuffer;
        try
          FReceiveBuffer := -1;
          SetReceiveBuffer(OldValue);
        finally
          FReceiveBuffer := OldValue;
        end;
      end;

    except
      Result := False;
      raise;
    end;

  finally
    if not Result then
      CloseSocket;
  end;
end;

procedure TCRVioTcp.Connect;
begin
  if not TryConnect then
    if FLastError <> '' then
      raise SocketException.Create(FLastError, FLastErrorCode)
    else
      raise SocketException.Create(SUnknownSocketError);
end;

procedure TCRVioTcp.Bind;
begin
  FConnectMode := cmBind;
  try
    Assert(FSd = SOCKET_ERROR);

    if not TryConnect then
      if FLastError <> '' then
        raise SocketException.Create(FLastError, FLastErrorCode)
      else
        raise SocketException.Create(SUnknownSocketError);
  finally
    FConnectMode := cmConnect;
  end;
end;

procedure TCRVioTcp.ShutDown(how: Integer);
begin
  SocketShutdown(FSd, how);
end;

procedure TCRVioTcp.Listen(Backlog: Integer);
var
  opt: linger;
begin
  Assert(FSd <> SOCKET_ERROR);

  try
    // We try to make the port reusable and have it Close as fast as possible
    // without waiting in unnecessary wait states on Close.
    //opt := 1;
    //setsockopt(FSd, SOL_SOCKET, SO_REUSEADDR, PAnsiChar(@opt), sizeof(opt));
    opt.l_onoff := 1;
    opt.l_Linger := 5;
    setsockopt(FSd, SOL_SOCKET, SO_LINGER, PAnsiChar(@opt), sizeof(opt));

  {$IFDEF UNIX}
    if fplisten(FSd, Backlog) < 0 then
  {$ELSE}
    if {$IFDEF POSIX}Posix.SysSocket.{$ELSE}WinSock.{$ENDIF}listen(FSd, Backlog) < 0 then
  {$ENDIF}
    begin
      FLastErrorCode := GetSocketError;
      FLastError := Format(SErrorOnListening, [SysErrorMessage(FLastErrorCode), FLastErrorCode, FLastErrorCode]);
      raise SocketException.Create(FLastError, FLastErrorCode);
    end;
  except
    CloseSocket;
    raise;
  end;
end;

procedure TCRVioTcp.Accept(out NewSd: NativeInt; out From: PSockAddr);
var
  FromLen: {$IFDEF POSIX}socklen_t{$ELSE}Integer{$ENDIF};
begin
  Assert(FSd <> SOCKET_ERROR);

  FromLen := GetSockAddrSize(FRemoteSockAddr);
  GetMem(From, FromLen);
  try
    NewSd :=
    {$IFDEF UNIX}
      fpaccept(FSd, From, @FromLen);
    {$ENDIF}
    {$IFDEF POSIX}
      Posix.SysSocket.accept(FSd, From^, FromLen);
    {$ENDIF}
    {$IFDEF MSWINDOWS}
      WinSock.accept(FSd, From, @FromLen);
     {$ENDIF}
    if NewSd < 0 then begin
      FLastErrorCode := GetSocketError;
      FLastError := Format(SErrorOnAccepting, [SysErrorMessage(FLastErrorCode), FLastErrorCode, FLastErrorCode]);
      raise SocketException.Create(FLastError, FLastErrorCode);
    end;
  except
    FreeMem(From);
    raise;
  end;
end;

function TCRVioTcp.CreateNew(NewSd: NativeInt; From: PSockAddr): TCRVioTcp;
var
  opt: integer;
begin
  Result := TCRVioTcp.Create;
  try
    Result.FSd := NewSd;
    Result.SetRemoteSockAddr(From);
    SocketFastsend(NewSd);

    opt := GetSocketOption(SOL_SOCKET, SO_KEEPALIVE);
    Result.SetSocketOption(SOL_SOCKET, SO_KEEPALIVE, opt);
  except
    Result.Free;
    raise;
  end;
end;

function TCRVioTcp.GetSocketOption(OptionLevel, OptionName: integer): integer;
var
  Size: {$IFDEF MSWINDOWS}integer{$ELSE}socklen_t{$ENDIF};
begin
  Size := sizeof(Result);
  if getsockopt(FSd, OptionLevel, OptionName, PAnsiChar(@Result), Size) <> 0 then begin
    FLastErrorCode := GetSocketError;
    FLastError := Format(SErrorOnRetrievingOptions, [SysErrorMessage(FLastErrorCode), FLastErrorCode, FLastErrorCode]);
    raise SocketException.Create(FLastError, FLastErrorCode);
  end;
end;

procedure TCRVioTcp.SetSocketOption(OptionLevel, OptionName, OptionValue: integer);
begin
  if setsockopt(FSd, OptionLevel, OptionName, PAnsiChar(@OptionValue), sizeof(OptionValue)) <> 0 then
  {$IFDEF MSWINDOWS}
  begin
    FLastErrorCode := GetSocketError;
    FLastError := Format(SErrorOnSettingOptions, [SysErrorMessage(FLastErrorCode), FLastErrorCode, FLastErrorCode]);
    raise SocketException.Create(FLastError, FLastErrorCode);
  end;
  {$ENDIF}
end;

function TCRVioTcp.ReadNoWait(const buffer: TValueArr; offset, count: integer): integer;

  function InernalReceive(Loop: integer): integer;
  begin
    Result := recv(FSd, buffer[offset], count, 0);

    if Result = SOCKET_ERROR then begin
    {$IFDEF UNIX}
      if (GetSocketError = ESysEINTR) and (Loop > 0) then begin
        sleep(50);
        Result := InernalReceive(Loop - 1);
      end
      else
    {$ENDIF}
      begin
        FLastErrorCode := GetSocketError;
        FLastError := Format(SErrorOnDataReading, [SysErrorMessage(FLastErrorCode), FLastErrorCode, FLastErrorCode]);
        Result := 0; // silent error handling
      end;
    end;
  end;

begin
  if FSd = SOCKET_ERROR then
    raise SocketException.Create(SSocketNotConnected);

  FLastError := '';
  FLastErrorCode := 0;
  Result := InernalReceive(3);
end;

function TCRVioTcp.WriteNoWait(const buffer: TValueArr; offset, count: integer): integer;
begin
  if FSd = SOCKET_ERROR then
    raise SocketException.Create(SSocketNotConnected);

  FLastError := '';
  FLastErrorCode := 0;
  Result := send(FSd, buffer[offset], count, 0);
  if Result = SOCKET_ERROR then begin
    FLastErrorCode := GetSocketError;
    FLastError := Format(SErrorOnDataWriting, [SysErrorMessage(FLastErrorCode), FLastErrorCode, FLastErrorCode]);
    Result := 0; // silent error handling
  end;
end;

function TCRVioTcp.Write(const buffer: TValueArr; offset, count: integer): integer;
begin
  if FSd = SOCKET_ERROR then begin
    FLastErrorCode := 0;
    FLastError := SInvalidDataWriting;
    Result := 0;
  end
  else
    Result := inherited Write(buffer, offset, count);
end;

function TCRVioTcp.GetAvailable: Integer;
{$IFDEF MSWINDOWS}
var
  er: Integer;
{$ENDIF}
begin
{$IFDEF MSWINDOWS}
  Assert(FSd <> SOCKET_ERROR);
  Result := 0;
  er := ioctlsocket(FSd, FIONREAD, Result);
  if er <> 0 then begin
    FLastErrorCode := GetSocketError;
    FLastError := Format(SErrorOnRetrievingOptions, [SysErrorMessage(FLastErrorCode), FLastErrorCode, FLastErrorCode]);
    raise SocketException.Create(FLastError, FLastErrorCode);
  end;
{$ELSE}
  if WaitForData(0) then
    Result := 1
  else
    Result := 0;
{$ENDIF}
end;

function TCRVioTcp.BeginConnect(const AHost: string; APort: Integer; AIPVersion: TIPVersion;
  Callback: AsyncCallback; State: TObject): IScAsyncResult;
begin
  if FBeginConnect then
    raise SocketException.Create(SSocketError);

  FBeginConnect := True;
  Host := AHost;
  Port := APort;
  IPVersion := AIPVersion;
  Connect();
  if Assigned(Callback) then
    Callback(nil);
  Result := nil;
end;

procedure TCRVioTcp.EndConnect(AsyncResult: IScAsyncResult);
begin
  if not FBeginConnect then
    raise SocketException.Create(SSocketError);

  FBeginConnect := False;
end;

function TCRVioTcp.BeginAccept(Callback: AsyncCallback; State: TObject): IScAsyncResult;
var
  NewSd: NativeInt;
  From: PSockAddr;
begin
  if FBeginAccept or (FAcceptedSocket <> nil) then
    raise SocketException.Create(SSocketError);

  FBeginAccept := True;
  Accept(NewSd, From);
  FAcceptedSocket := CreateNew(NewSd, From);
  if Assigned(Callback) then
    Callback(nil);
  Result := nil;
end;

function TCRVioTcp.EndAccept(AsyncResult: IScAsyncResult): TCRVioTcp;
begin
  if not FBeginAccept or (FAcceptedSocket = nil) then
    raise SocketException.Create(SSocketError);

  Result := FAcceptedSocket;
  FBeginAccept := False;
end;

{ TConnector }

constructor TConnector.Create(const Hostname: string; Port: integer; IPVersion: TIPVersion; ConnectMode: TCRConnectMode);
begin
  FConnectMode := ConnectMode;
  FHostname := HostName;
  FPort := Port;
  FIPVersion := IPVersion;
  FLastError := '';
  FLastErrorCode := 0;
  FSd := SOCKET_ERROR;

{$IFNDEF MSWINDOWS}
  FEndEvent := TEvent.Create(nil, True, False, '');
{$ENDIF}

  inherited Create(False); /// Input\Output error(5) for non-Windows platforms
end;

destructor TConnector.Destroy;
begin
  inherited;

{$IFNDEF MSWINDOWS}
  FEndEvent.Free;
{$ENDIF}
end;

function TConnector.Wait(Timeout: Cardinal): boolean;
begin
{$IFDEF MSWINDOWS}
  Result := WaitForSingleObject(Handle, Timeout) <> WAIT_OBJECT_0;
{$ELSE}
  Result := FEndEvent.WaitFor(Timeout) <> wrSignaled;
{$ENDIF}
end;

procedure TConnector.Execute;
begin
  TCRVioTcp.InternalConnect(FHostname, FPort, FIPVersion, FConnectMode, FSockAddr, FSd, FLastError, FLastErrorCode);
{$IFNDEF MSWINDOWS}
  FEndEvent.SetEvent;
{$ENDIF}
end;

{$IFDEF MSWINDOWS}
initialization

finalization
  FreeWS2_32Lib;
{$ENDIF}

end.
