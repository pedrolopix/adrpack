unit uDSDebugServerComm;

{----------------------------------------------------------------------------}
{ RemObjects DebugServer Core Library                                        }
{                                                                            }
{ compiler: Delphi 3 and up, Kylix 1 and up                                  }
{ platform: Win32, Linux                                                     }
{                                                                            }
{ (c)opyright elitedevelopments software. all rights reserved.               }
{ (c)opyright RemObjects Software. all rights reserved.                      }
{                                                                            }
{ Using this code requires a valid license of RemObjects DebugServer         }
{ which can be obtained at http://www.remobjects.com.                        }
{----------------------------------------------------------------------------}

{$I DebugServer.inc}

interface

uses SyncObjs,
  {$IFDEF MSWINDOWS}Windows, {$ENDIF} // for InterlockedInc/Dec
  SysUtils,
  {$IFDEF DEBUG_USE_Indy}
  IdTCPClient;
  {$ENDIF}
  {$IFDEF DEBUG_USE_TTCpClient}
  Socket;
  {$ENDIF}
  {$IFDEF DEBUG_USE_TClientSocket}
  ScktComp;
  {$ENDIF}

{ Description: This is the default port used by \DebugServer }
const
  SOCKET_DEBUGSERVER = 1666;
  EMPTY_GUID: TGuid = '{00000000-0000-0000-0000-000000000000}';

  {$IFDEF DEBUG_USE_Indy}
type
  TSocketClass = TIdTcpClient;
  {$ENDIF}
  {$IFDEF DEBUG_USE_TTCpClient}
type
  TSocketClass = TTcpClient;
  {$ENDIF}
  {$IFDEF DEBUG_USE_TClientSocket}
type
  TSocketClass = TClientSocket;
  {$ENDIF}

type
  IDebugServerCommunication = interface ['{0547237C-7A52-41AA-96AA-F18E4E75B6A3}']
    procedure SendMessageRawCategories(const iCategories: array of string; const iName, iMessage: string; iType: TGuid; iData: pointer = nil; iSize: integer = 0; iCode: integer = 0);
    procedure SendPacket(iPacket: string; iRetry: boolean = true);
  end;

  { Description:
      This class implements the TCP/IP communication with the \DebugServer running
      on the local or a remote host. For each Thread, a seperate copy of this
      class will be instantiated }
type
  TDSDebugServerCommunication = class(TInterfacedObject, IDebugServerCommunication)
  private
    fServer: string;
    fSocket: integer;
    {$IFDEF DEBUG_LOG_TO_FILE}
    fDebugLogFilename: string;
    fDebugLogCriticalSection: TCriticalSection;
    {$ELSE}
    fClientSocket: TSocketClass;
    procedure ConnectToServer();
    procedure DisconnectFromServer;
    procedure GetServerAndSocket;
    function HandleCommunicationFailed: boolean;
    {$ENDIF DEBUG_LOG_TO_FILE}

    procedure SendPacket(iPacket: string; iRetry: boolean = true);

    class function TimeStamp: string;
    class function BuildString(const iString: string): string;
    class function BuildData(const iData: pointer; iSize: integer): string;

    class procedure CreateThreadInstance;
  public
    constructor Create; overload;
    constructor Create(iServer: string; iSocket: integer = SOCKET_DEBUGSERVER); overload;
    destructor Destroy; override;
    class procedure SendMessage(const iCategories: array of string; const iName, iMessage: string; iType: TGuid; iData: pointer = nil; iSize: integer = 0; iCode: integer = 0); overload;
    class procedure SendMessage(const iCategories: array of string; const iName, iMessage: string; iType: TGuid; iData: string; iCode: integer = 0); overload;
    class procedure SendMessage(const iCategories: array of string; const iMessage: string); overload;
    class procedure SendMessage(const iMessage: string); overload;
    class procedure ThreadSendMessageRawCategories(const iCategories: array of string; const iName, iMessage: string; iType: TGuid; iData: pointer = nil; iSize: integer = 0; iCode: integer = 0); overload;
    procedure SendMessageRawCategories(const iCategories: array of string; const iName, iMessage: string; iType: TGuid; iData: pointer = nil; iSize: integer = 0; iCode: integer = 0);
  end;

threadvar
  ThreadName: string;
  ThreadNameInitialized: boolean;

var
  ProjectName: string;
  ModuleName: string;
  MachineName: string;

var
  DebugServerCommunicationCount: integer { defauts to = 0 };

implementation

uses{$IFDEF MSWINDOWS}ActiveX, ComObj, {$ENDIF} // for GuidToString())
  IniFiles,
  {$IFDEF DEBUG}uDSDebugServer, {$ENDIF}uDSDebugServerHelpers;

resourcestring
  sxErrorCommunicatingWithDebugServer = 'There was a problem connecting to the DebugServer at %s:%s:'#13'Error %d.';

  {$IFDEF DEBUG_ONE_COMM_FOR_ALL_THREADS}
var
  DebugServerCommunication: TDSDebugServerCommunication;
  {$ELSE}
threadvar
  DebugServerCommunication: TDSDebugServerCommunication;
  {$ENDIF}

  {$IFDEF DEBUG_ONE_COMM_FOR_ALL_THREADS}
  gCriticalSection: TCriticalSection;
  {$ENDIF DEBUG_ONE_COMM_FOR_ALL_THREADS}

  //var DebugServerHost : string = 'localhost';
      //DebugServerSocket : integer = SOCKET_DEBUGSERVER;

  { TDSDebugServerCommunication }

  { Description:
      Creates an instance of the TDSDebugServerCommunication class and connects
      to the passed Host and Socket
    Parameters:
      iServer - hostname or ip address of the machine running DebugServer
      iSocket - the socket number (port number) that DebugServer is listening on. }

constructor TDSDebugServerCommunication.Create(iServer: string; iSocket: integer);
begin
  InterlockedIncrement(DebugServerCommunicationCount);

  {$IFDEF DEBUG_LOG_TO_FILE}
  fDebugLogFilename := ChangeFileExt(GetModuleName(hInstance), '.debugserver.log');
  fDebugLogCriticalSection := TCriticalSection.Create();
  {$ELSE}
  {$IFDEF DEBUG_USE_Indy}
  fClientSocket := TIdTcpClient.Create(nil);
  fClientSocket.Host := iServer;
  fClientSocket.Port := iSocket;
  ConnectToServer();
  {$ENDIF}
  {$IFDEF DEBUG_USE_TTcpClient}
  fClientSocket := TTcpClient.Create(nil);
  fClientSocket.BlockMode := bmBlocking;
  fClientSocket.RemoteHost := iServer;
  fClientSocket.RemotePort := IntToStr(iSocket);
  {$ENDIF}
  {$IFDEF DEBUG_USE_TClientSocket}
  fClientSocket := TClientSocket.Create(nil);
  fClientSocket.ClientType := ctBlocking;
  fClientSocket.Host := iServer;
  fClientSocket.Port := iSocket;
  {$ENDIF}
  {$ENDIF DEBUG_LOG_TO_FILE}

  inherited Create();
end;

{ Description:
    Creates an instance of the TDSDebugServerCOmmunication class and connects
    to the Host and Socket optained from the applications .ini file using
    GetServerAndSocket. }

constructor TDSDebugServerCommunication.Create;
begin
  {$IFNDEF DEBUG_LOG_TO_FILE}
  GetServerAndSocket();
  {$ENDIF DEBUG_LOG_TO_FILE}
  Create(fServer, fSocket);
end;

{ Description:
    Disconnects from the DebugServer and destroys the instance of the object.
    You should not directly call the Destroy destructor, but call the virtual
    Free method of TObject, instead. }

destructor TDSDebugServerCommunication.Destroy;
begin
  {$IFDEF DEBUG_LOG_TO_FILE}
  fDebugLogCriticalSection.Free();
  {$ELSE}
  DisconnectFromServer();
  fClientSocket.Free();
  {$ENDIF DEBUG_LOG_TO_FILE}
  InterlockedDecrement(DebugServerCommunicationCount);
  inherited;
end;

{ Description:
    Reads the hostname and socket number that should be used to connect to DebugServer.
    This function first checks for a .ini file specific to the current module
    (<modulename>.debugserver.ini). if this is not found, it checks a global file
    (c:\debugserver.ini under Windows, and /etc/debugserver.ini under Linux).

    The obtained values are stored in private fields for future reference. }
{$IFNDEF DEBUG_LOG_TO_FILE}

procedure TDSDebugServerCommunication.GetServerAndSocket;
var
  lEnv, Filename: string;
begin
  fServer := 'localhost';
  fSocket := SOCKET_DEBUGSERVER;

  {$IFDEF MSWINDOWS}
  Filename := ChangeFileExt(GetModuleNameAndPath, '.debugserver.ini');
  if not FileExists(Filename) then Filename := 'c:\debugserver.ini';
  {$ENDIF MSWINDOWS}
  {$IFDEF LINUX}
  Filename := ChangeFileExt(GetModuleNameAndPath, '.debugserver.ini');
  if not FileExists(Filename) then Filename := '/etc/debugserver.ini';
  {$ENDIF LINUX}
  if FileExists(Filename) then
    with TMemIniFile.Create(Filename) do try
      fServer := ReadString('DebugServer', 'Host', fServer);
      fSocket := StrToInt(ReadString('DebugServer', 'Port', IntToStr(fSocket)));
      exit;
    finally
      Free();
    end;
  lEnv := GetEnvironmentVariable('REMOBJECTS_DEBUGSERVER_HOST');
  if lEnv <> '' then begin
    if Pos(':', lEnv) <> 0 then begin
      fSocket := StrToInt(Copy(lEnv, Pos(':', lEnv)+1, MaxInt));
      fServer := Copy(lEnv, 1, pos(':', lEnv)-1);
    end else
      fServer := lEnv;
  end;
end;

{ Description:
    Tries to establish a connection to the DebugServer host. If the connect fails,
    and TDSDebugServerCommunication is used in the contect of the TDSDebugServer class,
    Debugging mode is disabled, so no future attempts to connect will be made. }

procedure TDSDebugServerCommunication.ConnectToServer();
begin
  try
    {$IFDEF DEBUG_USE_Indy}
    fClientSocket.Connect();
    {$ELSE}
    fClientSocket.Open();
    {$ENDIF}
  except
    {$IFDEF DEBUG}
    DebugServer.Debugging := false;
    {$ENDIF DEBUG}
    raise;
  end
end;

{ Description:
    Closes an existing connection to the DebugServer host. }

procedure TDSDebugServerCommunication.DisconnectFromServer;
begin
  {$IFDEF DEBUG_USE_Indy}
  fClientSocket.Disconnect();
  {$ELSE}
  fClientSocket.Close();
  {$ENDIF}
end;
{$ENDIF DEBUG_LOG_TO_FILE}

{ Description:
    Handles a communication failure with the DebugServer. The existing connection is
    closed and a new connection is opened. If opening a new connection fails,
    and TDSDebugServerCommunication is used in the contect of the TDSDebugServer class,
    Debugging mode is disabled, so no future attempts to connect will be made.
  Result:
    returns True if a new connection to DebugServer could be established, false
    otherwise. }
{$IFNDEF DEBUG_LOG_TO_FILE}

function TDSDebugServerCommunication.HandleCommunicationFailed: boolean;
begin
  DisconnectFromServer();
  try
    ConnectToServer();
    result := true;
  except
    {$IFDEF DEBUG}
    DebugServer.Debugging := false;
    {$ENDIF DEBUG}
    result := false;
  end;
end;
{$ENDIF DEBUG_LOG_TO_FILE}

{ Description:
    Sends a prebuilt data packet to the DebugServer host.
  Parameters:
    iPacket - the data packet to be sent, in binary format.
    iRetry - specifies if a reconnect and second resend should be attempted,
             if the first transmission fails. }

procedure TDSDebugServerCommunication.SendPacket(iPacket: string; iRetry: boolean = true);
{$IFDEF DEBUG_LOG_TO_FILE}
var
  lTextFile: TextFile;
  {$ENDIF DEBUG_LOG_TO_FILE}
begin
  {$IFDEF DEBUG_LOG_TO_FILE}
  fDebugLogCriticalSection.Enter();
  try
    try
      AssignFile(lTextFile, fDebugLogFilename);
      try
      Append(lTextFile)except Rewrite(lTextFile);
      end;
      try
        WriteLn(lTextFile, iPacket)
      finally
        CloseFile(lTextFile);
      end;
    except
      DebugServer.Debugging := false;
    end;
  finally
    fDebugLogCriticalSection.Leave();
  end;
  {$ELSE}
  try
    {$IFDEF DEBUG_USE_Indy}
    {$IFDEF DEBUG_USE_Indy10}
    fClientSocket.IOHandler.Write(iPacket);
    {$ELSE}
    fClientSocket.Write(iPacket);
    {$ENDIF}
    {$ENDIF}
    {$IFDEF DEBUG_USE_TTcpClient}
    fClientSocket.SendLn(iPacket);
    {$ENDIF}
    {$IFDEF DEBUG_USE_TClientSocket}
    fClientSocket.Socket.SendText(iPacket);
    {$ENDIF}
  except
    on E: Exception do begin
      if iRetry and HandleCommunicationFailed() then begin
        SendPacket(iPacket, false);
      end;
    end;
  end;
  {$ENDIF}
end;

{ Description:
    Sends a message to DebugServer using the TDSDebugServerCommunication object
    for the current thread. If the object for this thread does not exist yet,
    it will be created using CreateThreadInstance.
  Parameters:
    iCategories - The categories the message belongs to.
    iName - The named of the message, if it is named. Usually blank.
    iMessage - the text of the message.
    iType - The type of the message. This can be any of the types predefined in
            eDebugServerTypes.pas, or a custom type.
    iData - Pointer to binary data accompanying the message. Optional.
    iSize - Size of the binary data pointed to by iData. Optional.
    iCode - severity code of the message. Optional. }

class procedure TDSDebugServerCommunication.SendMessage(const iCategories: array of string; const iName, iMessage: string; iType: TGuid; iData: pointer; iSize: integer; iCode: integer);
var
  Packet: string;
  i: integer;
begin
  {$IFDEF DEBUG_ONE_COMM_FOR_ALL_THREADS}
  gCriticalSection.Enter();
  try
    {$ENDIF DEBUG_ONE_COMM_FOR_ALL_THREADS}
    try
      CreateThreadInstance;

      if not ThreadNameInitialized then begin
        ThreadName := IntToHex(GetCurrentThreadID, 8);
        ThreadNameInitialized := True;
      end;

      with DebugServerCommunication do begin

        Packet := #$02 + Timestamp +
          #$04 + BuildString(iName) +
          #$04 + BuildString(iMessage) +
          #$04 + BuildData(iData, iSize) +
          #$04 + GuidToString(iType) +
          #$04 + HexLongword(iCode) +
          #$04 + BuildString(ProjectName) +
          #$04 + BuildString(MachineName) +
          #$04 + BuildString(ModuleName) +
          #$04 + BuildString(ThreadName);
        for i := Low(iCategories) to High(iCategories) do
          Packet := Packet + #$04 + BuildString(iCategories[i]);
        Packet := Packet + #$03 + 'C0DE';

        SendPacket(Packet);

      end;

    except
    end;
    {$IFDEF DEBUG_ONE_COMM_FOR_ALL_THREADS}
  finally
    gCriticalSection.Leave();
  end
  {$ENDIF DEBUG_ONE_COMM_FOR_ALL_THREADS}
end;

{ Description:
    Sends a message to DebugServer using the TDSDebugServerCommunication object
    for the current thread. If the object for this thread does not exist yet,
    it will be created using CreateThreadInstance.
  Parameters:
    iCategories - The categories the message belongs to.
    iName - The named of the message, if it is named. Usually blank.
    iMessage - the text of the message.
    iType - The type of the message. This can be any of the types predefined in
            eDebugServerTypes.pas, or a custom type.
    iData - string containing the binary data accompanying the message. Optional.
    iCode - severity code of the message. Optional. }

class procedure TDSDebugServerCommunication.SendMessage(const iCategories: array of string; const iName, iMessage: string; iType: TGuid; iData: string; iCode: integer);
begin
  SendMessage(iCategories, iName, iMessage, iType, @iData[1], Length(iData), iCode);
end;

{ Description:
    Sends a message to DebugServer using the TDSDebugServerCommunication object
    for the current thread. If the object for this thread does not exist yet,
    it will be created using CreateThreadInstance.

    In contrast to SendMessage, this function does not automatically include
    ProjectName, MahcineName, ModuleName and ThreadName as the categories for the
    first four dimensions. Instead the caller can define these.
  Parameters:
    iCategories - The categories the message belongs to.
    iName - The named of the message, if it is named. Usually blank.
    iMessage - the text of the message.
    iType - The type of the message. This can be any of the types predefined in
            eDebugServerTypes.pas, or a custom type.
    iData - Pointer to binary data accompanying the message. Optional.
    iSize - Size of the binary data pointed to by iData. Optional.
    iCode - severity code of the message. Optional. }

procedure TDSDebugServerCommunication.SendMessageRawCategories(const iCategories: array of string; const iName, iMessage: string; iType: TGuid; iData: pointer; iSize: integer; iCode: integer);
var
  Packet: string;
  i: integer;
begin
  {$IFDEF DEBUG_ONE_COMM_FOR_ALL_THREADS}
  gCriticalSection.Enter();
  try
    {$ENDIF DEBUG_ONE_COMM_FOR_ALL_THREADS}

    try
      Packet := #$02 + Timestamp +
        #$04 + BuildString(iName) +
        #$04 + BuildString(iMessage) +
        #$04 + BuildData(iData, iSize) +
        #$04 + GuidToString(iType) +
        #$04 + HexLongword(iCode);
      for i := Low(iCategories) to High(iCategories) do
        Packet := Packet + #$04 + BuildString(iCategories[i]);
      Packet := Packet + #$03 + 'C0DE';

      SendPacket(Packet);

    except
    end;

    {$IFDEF DEBUG_ONE_COMM_FOR_ALL_THREADS}
  finally
    gCriticalSection.Leave();
  end
  {$ENDIF DEBUG_ONE_COMM_FOR_ALL_THREADS}

end;

{ Description:
    Sends a message to DebugServer using the TDSDebugServerCommunication object
    for the current thread. If the object for this thread does not exist yet,
    it will be created using CreateThreadInstance.

    In contrast to SendMessage, this function does not automatically include
    ProjectName, MahcineName, ModuleName and ThreadName as the categories for the
    first four dimensions. Instead the caller can define these.
  Parameters:
    iCategories - The categories the message belongs to.
    iName - The named of the message, if it is named. Usually blank.
    iMessage - the text of the message.
    iType - The type of the message. This can be any of the types predefined in
            eDebugServerTypes.pas, or a custom type.
    iData - string containing the binary data accompanying the message. Optional.
    iCode - severity code of the message. Optional. }

class procedure TDSDebugServerCommunication.ThreadSendMessageRawCategories(const iCategories: array of string; const iName, iMessage: string; iType: TGuid; iData: pointer; iSize: integer; iCode: integer);
begin
  try
    CreateThreadInstance;
    with DebugServerCommunication do
      SendMessageRawCategories(iCategories, iName, iMessage, iType, iData, iSize, iCode);

  except
  end;
end;

{ Description:
    Sends a message to DebugServer using the TDSDebugServerCommunication object
    for the current thread. If the object for this thread does not exist yet,
    it will be created using CreateThreadInstance.
  Parameters:
    iCategories - The categories the message belongs to.
    iMessage - the text of the message. }

class procedure TDSDebugServerCommunication.SendMessage(const iCategories: array of string; const iMessage: string);
begin
  SendMessage(iCategories, '', iMessage, EMPTY_GUID);
end;

{ Description:
    Sends a message to DebugServer using the TDSDebugServerCommunication object
    for the current thread. If the object for this thread does not exist yet,
    it will be created using CreateThreadInstance.
  Parameters:
    iMessage - the text of the message. }

class procedure TDSDebugServerCommunication.SendMessage(const iMessage: string);
begin
  SendMessage([], '', iMessage, EMPTY_GUID);
end;

{ Description:
    Converts the passed string into a clean string that can be used to build a
    data packet. This is currently a NO OP and must still be implemented.
  Parameters:
    iString - the string to be converted.
  Result:
    the converted string.}

class function TDSDebugServerCommunication.BuildString(const iString: string): string;
begin
  result := iString;
end;

{ Description:
    Converts the passed binary data into a clean hex string that can be
    used to build a data packet.
  Parameters:
    iString - the binary data to be converted.
  Result:
    the converted string. }

class function TDSDebugServerCommunication.BuildData(const iData: pointer; iSize: integer): string;
begin
  result := HexString(iData, iSize);
end;

{ Description:
    Converts the current TDateTime into a string that can be used to build a
    data packet.
  Result:
    the current date, formatted as string in "yyyymmddhhnnsszzz" format. }

class function TDSDebugServerCommunication.TimeStamp: string;
begin
  result := FormatDateTime('yyyymmddhhnnsszzz', Now);
end;

{ Description:
    Creates an instance of TDSDebugServerCommunication for the current thread,
    if one does not already exist. The instance will be stored in a thread local
    variable. }

class procedure TDSDebugServerCommunication.CreateThreadInstance;
begin
  if not Assigned(DebugServerCommunication) then
    DebugServerCommunication := TDSDebugServerCommunication.Create();
end;

initialization
  {$IFDEF DEBUG_ONE_COMM_FOR_ALL_THREADS}
  gCriticalSection := TCriticalSection.Create();
  {$ENDIF DEBUG_ONE_COMM_FOR_ALL_THREADS}
finalization
  FreeAndNil(DebugServerCommunication);
  {$IFDEF DEBUG_ONE_COMM_FOR_ALL_THREADS}
  FreeAndNil(gCriticalSection);
  {$ENDIF DEBUG_ONE_COMM_FOR_ALL_THREADS}
end.

