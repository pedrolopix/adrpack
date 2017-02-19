//////////////////////////////////////////////////
//  Copyright © 1998-2016 Devart. All right reserved.
//////////////////////////////////////////////////

{$I Dac.inc}
unit CRVio;

interface

uses
{$IFDEF MSWINDOWS}
  Windows,
{$ENDIF}
  Classes, SysUtils, SyncObjs,
{$IFDEF PERF_COUNTER}
  Debug,
{$ENDIF}
{$IFDEF VIO_DEBUG}
  Debug,
{$ENDIF}
  CLRClasses, CRTypes;

resourcestring
  SVioError = 'Input/Output error';
  SCannotCreateEvent = 'Cannot create event';
  SNotOverriden = 'Not overriden in an inherited class';

{$DEFINE BUFFERED_READ}

{$IFDEF BUFFERED_READ}
const
  // Copied from MySQL 5.0 client for performance reason
  VIO_READ_BUFFER_SIZE = 32768;
  VIO_UNBUFFERED_READ_MIN_SIZE = 2048;
{$ENDIF}

type
  TIPVersion = (ivIPv4, ivIPv6, ivIPBoth);
const
  DefValIPVersion = ivIPv4;

type
  SocketException = class(Exception)
  protected
    FErrorCode: integer;
  public
    constructor Create(const Msg: string); overload;
    constructor Create(const Msg: string; ErrorCode: integer{$IFDEF BCB}; AHelpContext: Integer = 0{$ENDIF}{$IFDEF VER10P}; AHelpContext: Integer = 0{$ENDIF}); overload;
    {$EXTERNALSYM SocketException.Create}
    constructor CreateFmt(const Msg: string; const Args: array of const; ErrorCode: integer);
    {$EXTERNALSYM SocketException.CreateFmt}

    property ErrorCode: integer read FErrorCode;
  end;

  TAsyncThread = class;

  TCRVio = class
  private
    FClosing: Boolean;

    FBeginSend: Boolean;
    FBeginReceive: Boolean;
    FReceiveThread: TAsyncThread;
    FSendThread: TAsyncThread;

  protected
    FEvClose: TCriticalSection;
    FLastError: string;
    FLastErrorCode: integer;

  {$IFDEF BUFFERED_READ}
    FBuffer: TBytes;
    FBufferLen{read_end}, FBufferPos {read_pos}: integer;
  {$ENDIF}

    function GetTimeout: integer; virtual;
    procedure SetTimeout(Value: integer); virtual;
    function GetConnectionTimeout: integer; virtual;
    procedure SetConnectionTimeout(Value: integer); virtual;
    function GetSendTimeout: integer; virtual;
    procedure SetSendTimeout(Value: integer); virtual;
    function GetReceiveTimeout: integer; virtual;
    procedure SetReceiveTimeout(Value: integer); virtual;

    function GetConnected: boolean; virtual;

    procedure BeforeClosing; virtual;
    procedure InternalClose; virtual;
    function GetAvailable: Integer; virtual;

  public
    constructor Create;
    destructor Destroy; override;

    function TryConnect: Boolean; virtual;
    procedure Connect; virtual; abstract;
    procedure Close; virtual;

    function ReadNoWait(const buffer: TValueArr; offset, count: integer): integer; virtual; abstract;
    function WriteNoWait(const buffer: TValueArr; offset, count: integer): integer; virtual; abstract;
    function Read(const buffer: TValueArr; offset, count: integer): integer; virtual;
    function Write(const buffer: TValueArr; offset, count: integer): integer; virtual;
    function WaitForData(Timeout: integer = -1): boolean; virtual;

    function BeginSend(const Buffer: TBytes; const Offset, Size: Integer; Callback: AsyncCallback; State: TObject): IScAsyncResult;
    function EndSend(AsyncResult: IScAsyncResult): Integer;
    function BeginReceive(var Buffer: TBytes; const Offset, Size: Integer; Callback: AsyncCallback; State: TObject): IScAsyncResult;
    function EndReceive(AsyncResult: IScAsyncResult): Integer;

    property Available: Integer read GetAvailable;
    property Connected: boolean read GetConnected;
    property ConnectionTimeout: integer read GetConnectionTimeout write SetConnectionTimeout;
    property SendTimeout: integer read GetSendTimeout write SetSendTimeout;
    property ReceiveTimeout: integer read GetReceiveTimeout write SetReceiveTimeout;
    property Timeout: integer read GetTimeout write SetTimeout;
    property LastError: string read FLastError;
    property LastErrorCode: integer read FLastErrorCode;
  end;

  TCRIOHandle = TObject;
  THttpOptions = class;
  TSSLOptions = class;
  TSSHOptions = class;

  TCRIOHandler = class (TComponent)
  protected
    procedure RegisterClient(Client: TObject); virtual;
    procedure UnRegisterClient(Client: TObject); virtual;

    class procedure SetIsSecure(Handle: TCRIOHandle; const Value: Boolean); virtual;
    class function GetIsSecure(Handle: TCRIOHandle): Boolean; virtual;
    function GetHandlerType: string; virtual;

  public
    function Connect(const Server: string; const Port: integer;
      HttpOptions: THttpOptions; SSLOptions: TSSLOptions; SSHOptions: TSSHOptions): TCRIOHandle; virtual; abstract;
    procedure Disconnect(Handle: TCRIOHandle); virtual;
    class function ReadNoWait(Handle: TCRIOHandle; const buffer: TValueArr; offset, count: integer): integer; virtual;
    class function Read(Handle: TCRIOHandle; const buffer: TValueArr; offset, count: integer): integer; virtual;
    class function Write(Handle: TCRIOHandle; const buffer: TValueArr; offset, count: integer): integer; virtual;
    class function WaitForData(Handle: TCRIOHandle; Timeout: integer = -1): boolean; virtual;

    class function GetTimeout(Handle: TCRIOHandle): integer; virtual;
    class procedure SetTimeout(Handle: TCRIOHandle; Value: integer); virtual;
    property HandlerType: string read GetHandlerType;
  end;

  TCRVioHandler = class (TCRVio)
  protected
    FIOHandler: TCRIOHandler;
    FHandle: TCRIOHandle;
    Fhostname: string;
    Fport: integer;
    FTimeout: integer;
    FIPVersion: TIPVersion;
    FHttpOptions: THttpOptions;
    FSSLOptions: TSSLOptions;
    FSSHOptions: TSSHOptions;

    function GetTimeout: integer; override;
    procedure SetTimeout(Value: integer); override;
    function GetReceiveTimeout: integer; override;
    procedure SetReceiveTimeout(Value: integer); override;
    procedure SetIsSecure(const Value: Boolean);
    function GetIsSecure: Boolean;
  public
    constructor Create(const hostname: string; const port: integer;
      IOHandler: TCRIOHandler; HttpOptions: THttpOptions; SSLOptions: TSSLOptions; SSHOptions: TSSHOptions;
      IPVersion: TIPVersion = ivIPv4);
    destructor Destroy; override;

    procedure Connect; override;
    procedure Close; override;

    function ReadNoWait(const buffer: TValueArr; offset, count: integer): integer; override;
    function WriteNoWait(const buffer: TValueArr; offset, count: integer): integer; override;
    function Read(const buffer: TValueArr; offset, count: integer): integer; override;
    function Write(const buffer: TValueArr; offset, count: integer): integer; override;
    function WaitForData(Timeout: integer = -1): boolean; override;
    property IsSecure: Boolean read GetIsSecure write SetIsSecure;
  end;

  TCRIOHandlerUtils = class
    class procedure RegisterClient(Obj: TCRIOHandler; Client: TObject);
    class procedure UnRegisterClient(Obj: TCRIOHandler; Client: TObject);
  end;

  TProxyOptions = class(TPersistent)
  private
    FHostname: string;
    FPort: integer;
    FUsername: string;
    FPassword: string;
  protected
    procedure AssignTo(Dest: TPersistent); override;
  published
    property Hostname: string read FHostname write FHostname;
    property Port: integer read FPort write FPort default 0;
    property Username: string read FUsername write FUsername;
    property Password: string read FPassword write FPassword;
  end;

  THttpOptions = class(TPersistent)
  private
    FEnabled: boolean;
    FUrl: string;
    FUsername: string;
    FPassword: string;
    FProxyOptions: TProxyOptions;
    procedure SetProxyOptions(Value: TProxyOptions);
  protected
    procedure AssignTo(Dest: TPersistent); override;

  public
    constructor Create;
    destructor Destroy; override;
    function Equals(HttpOptions: THttpOptions): boolean; reintroduce;

    property Enabled: boolean read FEnabled write FEnabled default False;

  published
    property Url: string read FUrl write FUrl;
    property Username: string read FUsername write FUsername;
    property Password: string read FPassword write FPassword;
    property ProxyOptions: TProxyOptions read FProxyOptions write SetProxyOptions;
  end;

  TSSLOptions = class(TPersistent)
  private
    FEnabled: boolean;
    FCA: string;
    FCert: string;
    FKey: string;
    FCipher: string;
  protected
    procedure AssignTo(Dest: TPersistent); override;
  published
    property Enabled: boolean read FEnabled write FEnabled;
    property CA: string read FCA write FCA;
    property Cert: string read FCert write FCert;
    property Key: string read FKey write FKey;
    property Cipher: string read FCipher write FCipher;
  end;

  TSSHOptions = class(TPersistent)
  private
    FEnabled: boolean;
    FHostname: string;
    FPort: integer;
    FUsername: string;
    FPassword: string;
    FClientKey: string;
    FServerKey: string;
    FPath: string;
  protected
    procedure AssignTo(Dest: TPersistent); override;
  published
    property Enabled: boolean read FEnabled write FEnabled;
    property Hostname: string read FHostname write FHostname;
    property Port: integer read FPort write FPort;
    property Username: string read FUsername write FUsername;
    property Password: string read FPassword write FPassword;
    property ClientKey: string read FClientKey write FClientKey;
    property ServerKey: string read FServerKey write FServerKey;
    property Path: string read FPath write FPath;
  end;

  TAsyncThread = class(TThread)
  private
    FFinished: boolean;
  protected
    FDataAvailable: TEvent;
    {$IFDEF AUTOREFCOUNT}[weak]{$ENDIF}
    FVio: TCRVio;
    FCallbackProc: AsyncCallback;
    FBuffer: TBytes;
    FOffset: Integer;
    FSize: Integer;
    FSent: Integer;

  public
    constructor Create(out Addr: TAsyncThread; Vio: TCRVio; CallbackProc: AsyncCallback;
      const Buffer: TBytes; Offset, Size: Integer);
    destructor Destroy; override;
    procedure Restart(Vio: TCRVio; CallbackProc: AsyncCallback;
      const Buffer: TBytes; Offset, Size: Integer);
  end;

  TAsyncReceiveThread = class(TAsyncThread)
  protected
    procedure Execute; override;
  end;

  TAsyncSendThread = class(TAsyncThread)
  protected
    procedure Execute; override;
  end;

{ $DEFINE VIO_DEBUG}
{ $DEFINE VIO_TIME}

{$IFDEF VIO_TIME}
var
  VIO_WriteTime: Int64;
  VIO_ReadTime: Int64;
{$ENDIF}

implementation

uses
  Math,
  CRFunctions;

{$IFDEF VER16P}
{$IFNDEF MSWINDOWS}
function GetCurrentThreadID: TThreadID;
begin
  Result := TThread.CurrentThread.ThreadID;
end;
{$ENDIF}
{$ENDIF}

{ SocketException }

constructor SocketException.Create(const Msg: string);
begin
  inherited Create(Msg);
  FErrorCode := 0;
end;

constructor SocketException.Create(const Msg: string; ErrorCode: integer{$IFDEF BCB}; AHelpContext: Integer = 0{$ENDIF}{$IFDEF VER10P}; AHelpContext: Integer = 0{$ENDIF});
begin
  inherited Create(Msg);
  FErrorCode := ErrorCode;
end;

constructor SocketException.CreateFmt(const Msg: string; const Args: array of const; ErrorCode: integer);
begin
  inherited CreateFmt(Msg, Args);
  FErrorCode := ErrorCode;
end;

{ TAsyncThread }

constructor TAsyncThread.Create(out Addr: TAsyncThread; Vio: TCRVio; CallbackProc: AsyncCallback;
  const Buffer: TBytes; Offset, Size: Integer);
begin
  FDataAvailable := TEvent.Create(nil, True, False, '');
{$IFDEF MSWINDOWS}
  if GetLastError <> 0 then
    raise Exception.Create(SCannotCreateEvent);
{$ENDIF}

  Restart(Vio, CallbackProc, Buffer, Offset, Size);

  Addr := Self; /// for non-Windows platforms
  inherited Create(False); /// Input\Output error(5) for non-Windows platforms
end;

destructor TAsyncThread.Destroy;
begin
  inherited;

  FDataAvailable.Free;
end;

procedure TAsyncThread.Restart(Vio: TCRVio; CallbackProc: AsyncCallback;
  const Buffer: TBytes; Offset, Size: Integer);
begin
  FVio := Vio;
  FCallbackProc := CallbackProc;
  FBuffer := Buffer;
  FOffset := Offset;
  FSize := Size;
  FSent := -1;
  FDataAvailable.SetEvent;
end;

{ TAsyncReceiveThread }

procedure TAsyncReceiveThread.Execute;
begin
  try
    while not Terminated do begin
      if (FDataAvailable.WaitFor($FFFFFFFF) = wrSignaled) and not Terminated then begin
      {$IFDEF ANDROID}
        while not FVio.WaitForData(1) and not Terminated do ;
        if not Terminated then begin
      {$ELSE}
        if FVio.WaitForData(-1) and not Terminated then begin
      {$ENDIF}
          FDataAvailable.ResetEvent;
          if Assigned(FCallbackProc) then
            FCallbackProc(nil);
        end;
      end;
    end;
  finally
    FFinished := True;
  end;
end;

{ TAsyncSendThread }

procedure TAsyncSendThread.Execute;
begin
  try
    while not Terminated do begin
      if (FDataAvailable.WaitFor($FFFFFFFF) = wrSignaled) and not Terminated then begin
        try
          FSent := FVio.Write(TValueArr(FBuffer), FOffset, FSize);
          if (FSent <> FSize) and (FVio.LastError <> '') then
            raise SocketException.Create(FVio.LastError, FVio.LastErrorCode);
        finally
          FDataAvailable.ResetEvent;
          if Assigned(FCallbackProc) and not Terminated then
            FCallbackProc(nil);
        end;
      end;
    end;
  finally
    FFinished := True;
  end;
end;

{ TCRVio }

constructor TCRVio.Create;
begin
  inherited;

  FEvClose := TCriticalSection.Create;
end;

destructor TCRVio.Destroy;
begin
  try
    Close;
  except
  end;

  FreeAndNil(FReceiveThread);
  FreeAndNil(FSendThread);
  FEvClose.Free;

  inherited;
end;

function TCRVio.GetConnected: boolean;
begin
  Result := not FClosing;
end;

procedure TCRVio.BeforeClosing;
begin
end;

procedure TCRVio.InternalClose;
begin
end;

procedure TCRVio.Close;
  procedure TerminateThreads;
  begin
    if (FSendThread <> nil) and (FSendThread.ThreadID <> GetCurrentThreadID) then
      if (FReceiveThread = nil) or (FReceiveThread.ThreadID <> GetCurrentThreadID) then
        if not FSendThread.FFinished then
          FSendThread.WaitFor;

    if (FReceiveThread <> nil) and (FReceiveThread.ThreadID <> GetCurrentThreadID) then
      if (FSendThread = nil) or (FSendThread.ThreadID <> GetCurrentThreadID) then
        if not FReceiveThread.FFinished then
          FReceiveThread.WaitFor;
  end;

begin
  if FClosing then begin
    TerminateThreads;
    Exit;
  end;

  FEvClose.Acquire;
  try
    if FClosing then begin
      TerminateThreads;
      Exit;
    end;

    FClosing := True;
  finally
    FEvClose.Release;
  end;

  BeforeClosing;

  if FSendThread <> nil then begin
    FSendThread.Terminate;
    FSendThread.FDataAvailable.SetEvent;

    if FSendThread.ThreadID <> GetCurrentThreadID then begin
      if (FReceiveThread = nil) or (FReceiveThread.ThreadID <> GetCurrentThreadID) then begin
        FSendThread.WaitFor;
        FSendThread.FFinished := True;
      end;
    end;
  end;

  if FReceiveThread <> nil then begin
    FReceiveThread.Terminate;
    FReceiveThread.FDataAvailable.SetEvent;

    if FReceiveThread.ThreadID <> GetCurrentThreadID then begin
      if (FSendThread = nil) or (FSendThread.ThreadID <> GetCurrentThreadID) then begin
        InternalClose;
        FReceiveThread.WaitFor;
        FReceiveThread.FFinished := True;
      end;
    end;
  end;

  InternalClose;
end;

function TCRVio.TryConnect: Boolean;
begin
  FClosing := False;

{$IFDEF BUFFERED_READ}
  FBufferLen := 0;
  FBufferPos := 0;
  SetLength(FBuffer, VIO_READ_BUFFER_SIZE);
{$ENDIF}

  Result := False;
end;

function TCRVio.Read(const buffer: TValueArr; offset, count: integer): integer;
{$IFDEF BUFFERED_READ}
  procedure ReadFromBuffer;
  var
    rc: integer;
  begin
    if FBufferPos >= FBufferLen then
      Exit;

    rc := Min(FBufferLen - FBufferPos, count);
    Move(FBuffer[FBufferPos], buffer[offset], rc);

    Inc(offset, rc);
    Inc(Result, rc);
    Dec(count, rc);
    Inc(FBufferPos, rc);
    if FBufferPos = FBufferLen then begin
      FBufferPos := 0;
      FBufferLen := 0;
    end;
  end;
{$ENDIF}

var
{$IFDEF VIO_DEBUG}
  o, c, c1,
{$ENDIF}
  readCount: integer;
{$IFDEF VIO_TIME}
  tc1, tc2: Int64;
{$ENDIF}
begin
{$IFDEF VIO_DEBUG}
try
  o := offset;
  c := count;//}
  // OFS('+' + Format(ClassName + '.Read (%d, %d). Self = %s', [o, c, IntToHex(Integer(Self), 8)]));
  OFS('+' + Format(ClassName + '.Read (%d, %d)', [o, c]));
{$ENDIF}
{$IFDEF PERF_COUNTER}
  PerfCounters[1].Start;
{$ENDIF}
{$IFDEF VIO_TIME}
  QueryPerformanceCounter(tc1);
{$ENDIF}

  Result := 0;
{$IFDEF BUFFERED_READ}
  ReadFromBuffer; // read cached data from FBuffer
  if count = 0 then // All data readed from FBuffer
    Exit;

  Assert(FBufferPos = 0);
  if count < VIO_UNBUFFERED_READ_MIN_SIZE then begin
    FBufferLen := ReadNoWait(@FBuffer[0], 0, VIO_READ_BUFFER_SIZE);
    if (FBufferLen = 0) and (LastErrorCode <> 0) then
      Exit;

    ReadFromBuffer; // read cached data from FBuffer
  end;
{$ENDIF}

  while count > 0 do begin
    readCount := ReadNoWait(buffer, offset, count);
    if readCount = 0 then
      Break;

    Inc(Result, readCount);
    Inc(offset, readCount);
    Dec(count, readCount);
  end;

{$IFDEF VIO_TIME}
  QueryPerformanceCounter(tc2);
  VIO_ReadTime := VIO_ReadTime + tc2 - tc1;
{$ENDIF}
{$IFDEF PERF_COUNTER}
  PerfCounters[1].Stop;
{$ENDIF}
{$IFDEF VIO_DEBUG}
finally
  OFS('-' + Format(ClassName + '.Read (%d, %d) = %d', [o, c, Result]));
  c1 := Result;
  if c1 > 200 then
    c1 := 200;
  OFS(Copy(buffer, o, c1));
end;
{$ENDIF}
end;

function TCRVio.Write(const buffer: TValueArr; offset, count: integer): integer;
var
  writeCount: integer;
  retryCount: integer;
{$IFDEF VIO_DEBUG}
  o, c, c1: integer;
{$ENDIF}
{$IFDEF VIO_TIME}
  tc1, tc2: Int64;
{$ENDIF}
begin
{$IFDEF VIO_DEBUG}
  try
    o := offset;
    c := count;
    //OFS('+' + Format(ClassName + '.Write (%d, %d). Self = %s', [o, c, IntToHex(Integer(Self), 8)]));
    OFS('+' + Format(ClassName + '.Write (%d, %d)', [o, c]));
    c1 := c;
    if c > 200 then
      c1 := 200;
    OFS(buffer + o, c1);
{$ENDIF}
{$IFDEF VIO_TIME}
  QueryPerformanceCounter(tc1);
{$ENDIF}
{$IFDEF PERF_COUNTER}
  PerfCounters[1].Start;
{$ENDIF}

  retryCount := 3;
  Result := 0;

  while count > 0 do begin
    writeCount := WriteNoWait(buffer, offset, count);

    if writeCount <= 0 then begin
      if LastErrorCode <> 0 then
        Exit;

      Dec(retryCount);
      if retryCount = 0 then
        Exit;
      Sleep(10); // silent error handling
    end
    else begin
      Inc(Result, writeCount);
      Inc(offset, writeCount);
      Dec(count, writeCount);
      retryCount := 3;
    end;
  end;

{$IFDEF VIO_TIME}
  QueryPerformanceCounter(tc2);
  VIO_WriteTime := VIO_WriteTime + tc2 - tc1;
{$ENDIF}
{$IFDEF PERF_COUNTER}
  PerfCounters[1].Stop;
{$ENDIF}
{$IFDEF VIO_DEBUG}
  finally
    OFS('-' + Format(ClassName + '.Write (%d, %d) = %d', [o, c, Result]));
  end;
{$ENDIF}
end;

function TCRVio.WaitForData(Timeout: integer = -1): boolean;
begin
  Assert(False);
  Result := False;
end;

function TCRVio.GetAvailable: Integer;
begin
  if WaitForData(0) then
    Result := 1
  else
    Result := 0;
end;

function TCRVio.BeginSend(const Buffer: TBytes; const Offset, Size: Integer; Callback: AsyncCallback; State: TObject): IScAsyncResult;
begin
  if FBeginSend then
    raise Exception.Create(SVioError);

  Result := nil;
  FBeginSend := True;

  if FSendThread = nil then
    FSendThread := TAsyncSendThread.Create(FSendThread, Self, Callback, Buffer, Offset, Size)
  else
    FSendThread.Restart(Self, Callback, Buffer, Offset, Size);
end;

function TCRVio.EndSend(AsyncResult: IScAsyncResult): Integer;
begin
  if not FBeginSend then
    raise Exception.Create(SVioError);

  if FSendThread <> nil then begin
    Result := FSendThread.FSent;
    if (Result <= 0) and (FLastError <> '') then
      raise SocketException.Create(FLastError, FLastErrorCode);
  end
  else
    Result := 0;

  FBeginSend := False;
end;

function TCRVio.BeginReceive(var Buffer: TBytes; const Offset, Size: Integer; Callback: AsyncCallback; State: TObject): IScAsyncResult;
begin
  if FBeginReceive then
    raise Exception.Create(SVioError);

  Result := nil;
  FBeginReceive := True;

  if FReceiveThread = nil then
    FReceiveThread := TAsyncReceiveThread.Create(FReceiveThread, Self, Callback, Buffer, Offset, Size)
  else
    FReceiveThread.Restart(Self, Callback, Buffer, Offset, Size);
end;

function TCRVio.EndReceive(AsyncResult: IScAsyncResult): Integer;
begin
  if not FBeginReceive then
    raise Exception.Create(SVioError);

  Result := 0;
  if FReceiveThread <> nil then begin
    Result := ReadNoWait(TValueArr(FReceiveThread.FBuffer), FReceiveThread.FOffset, FReceiveThread.FSize);

    if Result <= 0 then begin
      FReceiveThread.Terminate;
      if FLastError <> '' then
        raise SocketException.Create(FLastError, FLastErrorCode);
    end;
  end;

  FBeginReceive := False;
end;

function TCRVio.GetTimeout: integer;
begin
  Result := GetReceiveTimeout;
end;

procedure TCRVio.SetTimeout(Value: integer);
begin
  SetReceiveTimeout(Value);
  SetConnectionTimeout(Value);
end;

function TCRVio.GetConnectionTimeout: integer;
begin
  Result := 0;
end;

procedure TCRVio.SetConnectionTimeout(Value: integer);
begin
end;

function TCRVio.GetSendTimeout: integer;
begin
  Result := 0;
end;

procedure TCRVio.SetSendTimeout(Value: integer);
begin
end;

function TCRVio.GetReceiveTimeout: integer;
begin
  Result := 0;
end;

procedure TCRVio.SetReceiveTimeout(Value: integer);
begin
end;

{ TCRIOHandler }

procedure TCRIOHandler.Disconnect(Handle: TCRIOHandle);
begin
  Assert(False, SNotOverriden);
end;

class function TCRIOHandler.ReadNoWait(Handle: TCRIOHandle; const buffer: TValueArr; offset, count: integer): integer;
begin
  Assert(False, SNotOverriden);
  Result := 0;
end;


class function TCRIOHandler.Read(Handle: TCRIOHandle; const buffer: TValueArr; offset, count: integer): integer;
begin
  Assert(False, SNotOverriden);
  Result := 0;
end;

class function TCRIOHandler.Write(Handle: TCRIOHandle; const buffer: TValueArr; offset, count: integer): integer;
begin
  Assert(False, SNotOverriden);
  Result := 0;
end;

class function TCRIOHandler.WaitForData(Handle: TCRIOHandle; Timeout: integer = -1): boolean;
begin
  Assert(False, SNotOverriden);
  Result := False;
end;

class function TCRIOHandler.GetTimeout(Handle: TCRIOHandle): integer;
begin
  Assert(False, SNotOverriden);
  Result := 0;
end;

class procedure TCRIOHandler.SetTimeout(Handle: TCRIOHandle; Value: integer);
begin
  Assert(False, SNotOverriden);
end;

procedure TCRIOHandler.RegisterClient(Client: TObject);
begin
end;

procedure TCRIOHandler.UnRegisterClient(Client: TObject);
begin
end;

class procedure TCRIOHandler.SetIsSecure(Handle: TCRIOHandle; const Value: Boolean);
begin
end;

class function TCRIOHandler.GetIsSecure(Handle: TCRIOHandle): Boolean;
begin
  Result := False;
end;

function TCRIOHandler.GetHandlerType: string;
begin
  Result := '';
end;

{ TCRVioHandler }

constructor TCRVioHandler.Create(const hostname: string; const port: integer;
  IOHandler: TCRIOHandler; HttpOptions: THttpOptions; SSLOptions: TSSLOptions; SSHOptions: TSSHOptions;
  IPVersion: TIPVersion);
begin
  inherited Create;

  Fhostname := hostname;
  Fport := port;
  FIPVersion := IPVersion;
  FIOHandler := IOHandler;
  Assert(FIOHandler <> nil);

  FHttpOptions := THttpOptions.Create;
  FSSLOptions := TSSLOptions.Create;
  FSSHOptions := TSSHOptions.Create;

  if HttpOptions <> nil then
    FHttpOptions.Assign(HttpOptions);
  if SSLOptions <> nil then
    FSSLOptions.Assign(SSLOptions);
  if SSHOptions <> nil then
    FSSHOptions.Assign(SSHOptions);
end;

destructor TCRVioHandler.Destroy;
begin
  FHttpOptions.Free;
  FSSLOptions.Free;
  FSSHOptions.Free;
  inherited;
end;

function TCRVioHandler.GetTimeout: integer;
begin
  if FHandle = nil then
    Result := FTimeout
  else
    Result := FIOHandler.GetTimeout(FHandle);
end;

procedure TCRVioHandler.SetTimeout(Value: integer);
begin
  if FHandle = nil then
    FTimeout := Value
  else
    FIOHandler.SetTimeout(FHandle, Value);
end;

function TCRVioHandler.GetReceiveTimeout: integer;
begin
  Result := GetTimeout;
end;

procedure TCRVioHandler.SetReceiveTimeout(Value: integer);
begin
  SetTimeout(Value);
end;

function TCRVioHandler.ReadNoWait(const buffer: TValueArr; offset, count: integer): integer;
begin
  if FHandle = nil then // To avoid assertion on closing connection
    Result := 0
  else
    Result := FIOHandler.ReadNoWait(FHandle, buffer, offset, count);
end;

function TCRVioHandler.WriteNoWait(const{performance opt} buffer: TValueArr; offset, count: integer): integer;
begin
  Assert(False, 'Not implemented');
  Result := 0;
end;

procedure TCRVioHandler.Connect;
begin
  TryConnect;

  Assert(FHandle = nil);
  FHandle := FIOHandler.Connect(Fhostname, Fport, FHttpOptions, FSSLOptions, FSSHOptions);
  if FTimeout > 0 then
    FIOHandler.SetTimeout(FHandle, FTimeout);
end;

procedure TCRVioHandler.Close;
begin
  if FHandle = nil then // To avoid assertion on closing connection
    Exit;
  FIOHandler.Disconnect(FHandle);
  FHandle := nil;
end;

function TCRVioHandler.Read(const buffer: TValueArr; offset,
  count: integer): integer;
begin
  if FHandle = nil then // To avoid assertion on closing connection
    Result := 0
  else
    Result := inherited Read(buffer, offset, count);
end;

function TCRVioHandler.Write(const buffer: TValueArr; offset,
  count: integer): integer;
begin
  if FHandle = nil then // To avoid assertion on closing connection
    Result := 0
  else
    Result := FIOHandler.Write(FHandle, buffer, offset, count);
end;

function TCRVioHandler.WaitForData(Timeout: integer = -1): boolean;
begin
  if FHandle = nil then // To avoid assertion on closing connection
    Result := False
  else
    Result := FIOHandler.WaitForData(FHandle, Timeout);
end;

procedure TCRVioHandler.SetIsSecure(const Value: Boolean);
begin
  if FHandle <> nil then
    FIOHandler.SetIsSecure(FHandle, Value);
end;

function TCRVioHandler.GetIsSecure: Boolean;
begin
  if FHandle = nil then
    Result := False
  else
    Result := FIOHandler.GetIsSecure(FHandle);
end;

{ TCRIOHandlerUtils }

class procedure TCRIOHandlerUtils.RegisterClient(Obj: TCRIOHandler; Client: TObject);
begin
  Obj.RegisterClient(Client);
end;

class procedure TCRIOHandlerUtils.UnRegisterClient(Obj: TCRIOHandler; Client: TObject);
begin
  Obj.UnRegisterClient(Client);
end;

{ TProxyOptions }

procedure TProxyOptions.AssignTo(Dest: TPersistent);
begin
  if Dest.ClassName = TProxyOptions.ClassName then begin
    TProxyOptions(Dest).FHostname := FHostname;
    TProxyOptions(Dest).FPort := FPort;
    TProxyOptions(Dest).FUsername := FUsername;
    TProxyOptions(Dest).FPassword := FPassword;
  end
  else
    inherited;
end;

{ THttpOptions }

constructor THttpOptions.Create;
begin
  inherited;
  FProxyOptions := TProxyOptions.Create;
end;

destructor THttpOptions.Destroy;
begin
  FProxyOptions.Free;
  inherited;
end;

procedure THttpOptions.AssignTo(Dest: TPersistent);
begin
  if Dest.ClassName = THttpOptions.ClassName then begin
    THttpOptions(Dest).FEnabled := FEnabled;
    THttpOptions(Dest).FUrl := FUrl;
    THttpOptions(Dest).FUsername := FUsername;
    THttpOptions(Dest).FPassword := FPassword;
    THttpOptions(Dest).FProxyOptions.Assign(FProxyOptions);
  end
  else
    inherited;
end;

procedure THttpOptions.SetProxyOptions(Value: TProxyOptions);
begin
  FProxyOptions.Assign(Value);
end;

function THttpOptions.Equals(HttpOptions: THttpOptions): boolean;
begin
  Result := False;
  if HttpOptions <> nil then
    Result :=
      (Url = HttpOptions.Url) and
      (Username = HttpOptions.Username) and
      (Password = HttpOptions.Password) and
      (ProxyOptions.Hostname = HttpOptions.ProxyOptions.Hostname) and
      (ProxyOptions.Port = HttpOptions.ProxyOptions.Port) and
      (ProxyOptions.Username = HttpOptions.ProxyOptions.Username) and
      (ProxyOptions.Password = HttpOptions.ProxyOptions.Password);
end;

{ TSSLOptions }

procedure TSSLOptions.AssignTo(Dest: TPersistent);
begin
  if Dest.ClassName = TSSLOptions.ClassName then begin
    TSSLOptions(Dest).FEnabled := FEnabled;
    TSSLOptions(Dest).FCA := FCA;
    TSSLOptions(Dest).FCert := FCert;
    TSSLOptions(Dest).FKey := FKey;
    TSSLOptions(Dest).FCipher := FCipher;
  end
  else
    inherited;
end;

{ TSSHOptions }

procedure TSSHOptions.AssignTo(Dest: TPersistent);
begin
  if Dest.ClassName = TSSHOptions.ClassName then begin
    TSSHOptions(Dest).FEnabled := FEnabled;
    TSSHOptions(Dest).FHostname := FHostname;
    TSSHOptions(Dest).FPort := FPort;
    TSSHOptions(Dest).FUsername := FUsername;
    TSSHOptions(Dest).FPassword := FPassword;
    TSSHOptions(Dest).FClientKey := FClientKey;
    TSSHOptions(Dest).FServerKey := FServerKey;
    TSSHOptions(Dest).FPath := FPath;
  end
  else
    inherited;
end;

end.
