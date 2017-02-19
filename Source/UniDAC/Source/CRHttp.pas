/////////////////////////////////////////////////
//  Copyright © 1998-2016 Devart. All right reserved.
//////////////////////////////////////////////////

{$I Dac.inc}
unit CRHttp;

interface

//{$DEFINE USE_SSL}

uses
{$IFDEF MSWINDOWS}
  ActiveX,
  {$IFNDEF BCB}{$IFNDEF FPC}
    {$NOINCLUDE ActiveX}
  {$ENDIF}{$ENDIF}
  Windows,
{$ENDIF}
  Classes, SysUtils, SyncObjs, Types,
  CLRClasses, CRTypes, CRFunctions, CRBase64, CRVio, CRVioTcp
  {$IFDEF USE_SSL}, CRSSLIOHandler{$ENDIF}
  ;

const
  DefValMaxPoolSize = 100;
  StatisticsCount = 8;

type
  //!!! Sync with SRequestMethod
  TCRRequestMethod = (rmGET, rmHEAD, rmOPTIONS, rmPOST, rmPUT, rmDELETE, rmTRACE, rmCONNECT);

  //!!! Sync with Http_Status_Code
  TCRHttpStatusCode = (
    scAccepted, scAmbiguous, scBadGateway, scBadRequest, scConflict, scContinue,
    scCreated, scExpectationFailed, scForbidden, scFound, scGatewayTimeout,
    scGone, scHttpVersionNotSupported, scInternalServerError, scLengthRequired,
    scMethodNotAllowed, scMoved, scMovedPermanently, scMultipleChoices, scNoContent,
    scNonAuthoritativeInformation, scNotAcceptable, scNotFound, scNotImplemented,
    scNotModified, scOK, scPartialContent, scPaymentRequired, scPreconditionFailed,
    scProxyAuthenticationRequired, scRedirect, scRedirectKeepVerb, scRedirectMethod,
    scRequestedRangeNotSatisfiable, scRequestEntityTooLarge, scRequestTimeout,
    scRequestUriTooLong, scResetContent, scSeeOther, scServiceUnavailable,
    scSwitchingProtocols, scTemporaryRedirect, scUnauthorized,
    scUnsupportedMediaType, scUnused, scUpgradeRequired, scUseProxy, scUnknown
  );

  TCRHttpWebRequest = class;
  TCRHttpWebResponse = class;

  TCRVersion = class(TPersistent)
  private
    FMajor: integer;
    FMinor: integer;
    FBuild: integer;
    FRevision: integer;

  protected
    procedure AssignTo(Dest: TPersistent); override;
  public
    constructor Create; overload;
    constructor Create(AMajor, AMinor: integer); overload;
    constructor Create(AMajor, AMinor, ABuild: integer); overload;
    constructor Create(AMajor, AMinor, ABuild, ARevision: integer); overload;

    function IsEqual(Obj: TCRVersion): boolean;
    procedure Parse(const Value: string);
    function ToString: string; {$IFDEF VER12P}override;{$ENDIF} {$IFDEF FPC}reintroduce;{$ENDIF}

    property Major: integer read FMajor write FMajor;
    property Minor: integer read FMinor write FMinor;
    property Build: integer read FBuild write FBuild;
    property Revision: integer read FRevision write FRevision;
  end;

  TCRNetworkCredential = class(TPersistent)
  private
    FDomain: string;
    FPassword: string;
    FUserName: string;
  protected
    procedure AssignTo(Dest: TPersistent); override;
  public
    property Domain: string read FDomain write FDomain;
    property Password: string read FPassword write FPassword;
    property UserName: string read FUserName write FUserName;
  end;

  TCRWebProxy = class(TPersistent)
  private
    FAddress: string;
    FPort: integer;
    FCredentials: TCRNetworkCredential;
    procedure SetCredentials(Value: TCRNetworkCredential);
  protected
    procedure AssignTo(Dest: TPersistent); override;
  public
    constructor Create;
    destructor Destroy; override;

    property Address: string read FAddress write FAddress;
    property Port: integer read FPort write FPort;
    property Credentials: TCRNetworkCredential read FCredentials write SetCredentials;
  end;

  TCRRequestCacheLevel = (clDefault, clNoCacheNoStore, clReload);

  TCRRequestCachePolicy = class(TPersistent)
  private
    FLevel: TCRRequestCacheLevel;
  protected
    procedure AssignTo(Dest: TPersistent); override;
  public
    constructor Create(RequestCacheLevel: TCRRequestCacheLevel = clDefault);

    property Level: TCRRequestCacheLevel read FLevel write FLevel;
  end;

  TCRWebHeaderCollection = class(TStrValueStringList)
  private
    SB: StringBuilder;
  public
    constructor Create;
    destructor Destroy; override;

    function ToString: string; {$IFDEF VER12P}override;{$ELSE}{$IFDEF FPC}reintroduce;{$ENDIF}virtual;{$ENDIF}
  end;

  TCRWebRequestHeaderCollection = class(TCRWebHeaderCollection)
  private
    FOwner: TCRHttpWebRequest;
  protected
    procedure CheckNewValue(const Key, Value: string); override;
  public
    constructor Create(Owner: TCRHttpWebRequest);

    function ToString: string; override;
  end;

  TCRWebResponseHeaderCollection = class(TCRWebHeaderCollection)
  private
    FOwner: TCRHttpWebResponse;
  public
    constructor Create(Owner: TCRHttpWebResponse);

    function ToString: string; override;
  end;

  { Pool }

  ICRTcpConnection = interface;

  TCRTcpConnectionPool = class;
  TCRTcpConnectionPoolManager = class;

  TCRTcpConnectionsArray = array of ICRTcpConnection;
  TIntegerArray = array of integer;
  TStatisticsArray = array [0..StatisticsCount-1] of integer;

  TCRTcpConnectionParameters = class(TPersistent)
  protected
    procedure AssignTo(Dest: TPersistent); override;

  public
    MinPoolSize: integer;
    MaxPoolSize: integer;
    ConnectionLifeTime: integer;
    Validate: boolean;

    ConnectionGroupName: string;
    Hostname: string;
    Port: integer;
    IPVersion: TIPVersion;
    IsSecure: boolean;
    Timeout: integer;

    constructor Create;
    function Equals(ConnectionParameters: TCRTcpConnectionParameters): boolean; reintroduce;
  end;

  TCRTcpConnectionPool = class
  private
    FConnectionParameters: TCRTcpConnectionParameters;
    {$IFDEF AUTOREFCOUNT}[weak]{$ENDIF}
    FManager: TCRTcpConnectionPoolManager;

    FPooledConnections: TCRTcpConnectionsArray;
    FPooledConnectionsCount, FHead, FTail: integer;
    FVersions: TIntegerArray;
    FVersion: integer;
    FStatistics: TStatisticsArray;
    FDoomedConnectionsCount: integer;
    FInvalidateVersion, FClearVersion: integer;

    hBusy: TEvent;
    FLockPooled, FLockTaken, FLockVersion: TCriticalSection;

    function IsLive(Connection: ICRTcpConnection): boolean;
    function CheckIsValid(Connection: ICRTcpConnection): boolean;
    procedure ReserveConnection;
    function InternalGetConnection(out Connection: ICRTcpConnection; out Version: integer;
      Reserve: boolean = True): boolean;
    procedure InternalFreeConnection(var Connection: ICRTcpConnection; Reserved: boolean = False);

  protected
    FTakenConnectionsCount: integer;

    procedure Validate;
    procedure Clear;
    function GetTotalConnectionsCount: integer;
    procedure InternalPutConnection(Connection: ICRTcpConnection);
    procedure InternalReturnConnection(Connection: ICRTcpConnection; Version: integer);

    function CreateNewConnector: ICRTcpConnection;
    procedure OpenConnector(Connector: ICRTcpConnection);

  public
    constructor Create(Manager: TCRTcpConnectionPoolManager; ConnectionParameters: TCRTcpConnectionParameters);
    destructor Destroy; override;

    function GetConnection: ICRTcpConnection;
    procedure PutConnection(Connection: ICRTcpConnection);
    procedure Invalidate;

    property TotalConnectionsCount: integer read GetTotalConnectionsCount;
    property Manager: TCRTcpConnectionPoolManager read FManager;
    property ConnectionParameters: TCRTcpConnectionParameters read FConnectionParameters;
    property PooledConnectionsCount: integer read FPooledConnectionsCount;
  end;

  TCRValidateThread = class(TThread)
  private
    {$IFDEF AUTOREFCOUNT}[weak]{$ENDIF}
    FManager: TCRTcpConnectionPoolManager;
    FEvent: TEvent;
  protected
    procedure Execute; override;
  public
    constructor Create(Manager: TCRTcpConnectionPoolManager);
    destructor Destroy; override;
    procedure Terminate;
  end;

  TCRTcpConnectionPoolManager = class
  private
    FPools: TCRObjectList;
    FValidateThread: TCRValidateThread;

  protected
    FLockGet: TCriticalSection;
    FLockList: TCriticalSection;

  protected
    class function GetPoolManagerIndex: Integer;
    class procedure SetPoolManagerIndex(Value: Integer);
    function CreateConnectionPool(ConnectionParameters: TCRTcpConnectionParameters): TCRTcpConnectionPool;
    function GetConnectionPool(ConnectionParameters: TCRTcpConnectionParameters): TCRTcpConnectionPool;

    procedure InternalClear;
    function InternalGetConnection(ConnectionParameters: TCRTcpConnectionParameters): ICRTcpConnection;
  public
    constructor Create;
    destructor Destroy; override;

    class function GetConnection(ConnectionParameters: TCRTcpConnectionParameters): ICRTcpConnection;
    class procedure Clear;
  end;

  { Connection }

  ICRTcpConnection = interface
  ['{BBB4ACB4-8E80-45C1-A2EC-A317EA377497}']
    procedure CreateVio(const Hostname: string; Port: integer; IPVersion: TIPVersion; IsSecure: boolean; Timeout: integer);
    procedure Connect;
    procedure Abort;
    procedure Disconnect;
    procedure TryReturnToPool;
    function GetLastError: string;
    function Vio: TCRVio;
    function CheckIsValid: boolean;

    function Get_ConnectionTime: integer;
    procedure Set_ConnectionTime(Value: integer);
    property ConnectionTime: integer read Get_ConnectionTime write Set_ConnectionTime;

    function Get_PoolVersion: integer;
    procedure Set_PoolVersion(Value: integer);
    property PoolVersion: integer read Get_PoolVersion write Set_PoolVersion;

    function Get_Pool: TCRTcpConnectionPool;
    procedure Set_Pool(Value: TCRTcpConnectionPool);
    property Pool: TCRTcpConnectionPool read Get_Pool write Set_Pool;

    function Get_IsValid: boolean;
    procedure Set_IsValid(Value: boolean);
    property IsValid: boolean read Get_IsValid write Set_IsValid;
  end;

  TCRTcpConnection = class(TInterfacedObject, ICRTcpConnection)
  protected
    FVio: TCRVio;
    FLock: TCriticalSection;
    FLastError: string;
  {$IFDEF USE_SSL}
    FSSLIOHandler: TCRSSLIOHandler;
    FSSLOptions: TSSLOptions;
  {$ENDIF}

    FIsSecure: boolean;

    FConnectionTime: integer;
    FPoolVersion: integer;
    FPool: TCRTcpConnectionPool;
    FIsValid: boolean;

    function Get_ConnectionTime: integer;
    procedure Set_ConnectionTime(Value: integer);
    function Get_PoolVersion: integer;
    procedure Set_PoolVersion(Value: integer);
    function Get_Pool: TCRTcpConnectionPool;
    procedure Set_Pool(Value: TCRTcpConnectionPool);
    function Get_IsValid: boolean;
    procedure Set_IsValid(Value: boolean);

    function CheckIsValid: boolean;
  public
    constructor Create;
    destructor Destroy; override;

    procedure CreateVio(const Hostname: string; Port: integer; IPVersion: TIPVersion; IsSecure: boolean; Timeout: integer);
    procedure Connect;
    procedure Abort;
    procedure Disconnect;
    procedure TryReturnToPool;
    function GetLastError: string;
    function Vio: TCRVio;
  end;

  TCRHttpWebRequest = class(TInterfacedPersistent, ISequentialStream)
  private
    FAccept: string;
    FCachePolicy: TCRRequestCachePolicy;
    // FClientCertificates: ClientCertificates;
    FConnection: string;
    FContentLength: Int64;
    FContentType: string;
    FCookies: string;
    FCredentials: TCRNetworkCredential;
    FDate: TDateTime;
    FExpect: string;
    FFrom: string;
    FHeaders: TCRWebHeaderCollection;
    FHost: string;
    FIfModifiedSince: TDateTime;
    FKeepAlive: boolean;
    FMethod: TCRRequestMethod;
    FProtocolVersion: TCRVersion;
    FProxy: TCRWebProxy;
    FReadWriteTimeout: Integer;
    FReferer: string;
    FTransferEncoding: string;
    FUserAgent: string;
    FConnectionGroupName: string;
    FIPVersion: TIPVersion;

    FStatusCode: integer;
    FStatusDescription: string;

    FOnConnected: TNotifyEvent;
    FOnAuthenticationNeeded: TNotifyEvent;

    function GetStatusCode: TCRHttpStatusCode;
    procedure SetCachePolicy(Value: TCRRequestCachePolicy);
    procedure SetCredentials(Value: TCRNetworkCredential);
    procedure SetProtocolVersion(Value: TCRVersion);
    procedure SetProxy(Value: TCRWebProxy);
    procedure SetReadWriteTimeout(Value: Integer);

  protected
    FTcpConnection: ICRTcpConnection;

    FURL: string;
    // URL specifics
    FScheme: string;
    FPort: string;
    FQuery: string;
    FResource: string;
    FParameters: string;
    FPath: string;
    FFragment: string;

    FNetworkLocation: string;
    FPortNo: Integer;
    FBuffer: TBytes;

    procedure SendRequest;

    class function DefaultPort(const Scheme: string): string;
    class function DateTimeToHttpStr(const Value: TDateTime): string;
    class function GetToEnd(const FindChar: Char; var ParseString: string; const KeepFirst: Boolean): string;
    class function ParseFragment(var ParseString: string): string;
    class function ParseScheme(var ParseString: string): string;
    class function ParseNetworkLocation(var ParseString: string): string;
    class function ParseQuery(var ParseString: string): string;
    class function ParseParameters(var ParseString: string): string;
    class function ParseResource(var ParseString: string): string;
    class function ParsePath(var ParseString: string): string;
    class function ParsePassword(var ParseString: string): string;
    class function ParseUserPassword(var ParseString: string): string;
    class function ParsePort(var ParseString: string): string;
    class procedure ParseURL(const URL: string; var Scheme, User, Password,
      NetworkLocation, Port, Path, Resource, Parameters, Query, Fragment: string);

  public
  {$IFNDEF FPC}
    {$IFDEF VER22P}
    function Read(pv: IntPtr; cb: FixedUInt; pcbRead: PFixedUInt): HResult; stdcall;
    {$ELSE}
    function Read(pv: IntPtr; cb: Longint; pcbRead: PLongint): HResult; stdcall;
    {$ENDIF}
  {$ELSE}
    function Read(pv: Pointer; cb: DWord; pcbRead: PDWord): HRESULT; stdcall;
  {$ENDIF}
  {$IFNDEF FPC}
    {$IFDEF VER22P}
    function Write(pv: IntPtr; cb: FixedUInt; pcbWritten: PFixedUInt): HResult; overload; stdcall;
    {$ELSE}
    function Write(pv: IntPtr; cb: Longint; pcbWritten: PLongint): HResult; overload; stdcall;
    {$ENDIF}
  {$ELSE}
    function Write(pv: Pointer; cb: DWord; pcbWritten: PDWord): HRESULT; overload; stdcall;
  {$ENDIF}
    function Write(const Buffer: TValueArr; Offset, Count: integer): integer; overload;

     procedure WriteBuf(const Data: TBytes);
  public
    constructor Create(const URL: string);
    destructor Destroy; override;

    function GetRequestStream: ISequentialStream;
    function GetResponse: TCRHttpWebResponse;
    function GetLastError: string;
    procedure Abort;
    procedure Disconnect;

    property Accept: string read FAccept write FAccept;
    property CachePolicy: TCRRequestCachePolicy read FCachePolicy write SetCachePolicy;
    // property ClientCertificates: ClientCertificates read FClientCertificates;
    property Connection: string read FConnection write FConnection;
    property ContentLength: Int64 read FContentLength write FContentLength default -1;
    property ContentType: string read FContentType write FContentType;
    property Cookies: string read FCookies write FCookies;
    property Credentials: TCRNetworkCredential read FCredentials write SetCredentials;
    property Date: TDateTime read FDate write FDate;
    property Expect: string read FExpect write FExpect;
    property From: string read FFrom write FFrom;
    property Headers: TCRWebHeaderCollection read FHeaders;
    property Host: string read FHost write FHost;
    property IfModifiedSince: TDateTime read FIfModifiedSince write FIfModifiedSince;
    property KeepAlive: boolean read FKeepAlive write FKeepAlive default True;
    property Method: TCRRequestMethod read FMethod write FMethod;
    property ProtocolVersion: TCRVersion read FProtocolVersion write SetProtocolVersion;
    property Proxy: TCRWebProxy read FProxy write SetProxy;
    property ReadWriteTimeout: Integer read FReadWriteTimeout write SetReadWriteTimeout default 15;
    property Referer: string read FReferer write FReferer;
    property TransferEncoding: string read FTransferEncoding write FTransferEncoding;
    property UserAgent: string read FUserAgent write FUserAgent;
    property ConnectionGroupName: string read FConnectionGroupName write FConnectionGroupName;
    property IPVersion: TIPVersion read FIPVersion write FIPVersion;

    property StatusCode: TCRHttpStatusCode read GetStatusCode;
    property StatusDescription: string read FStatusDescription;

    property OnConnected: TNotifyEvent read FOnConnected write FOnConnected;
    property OnAuthenticationNeeded: TNotifyEvent read FOnAuthenticationNeeded write FOnAuthenticationNeeded;
  end;

  TCRHttpWebResponse = class(TInterfacedPersistent, ISequentialStream)
  private
    FCookies: string;
    // FCookies: CookieCollection;
    FHeaders: TCRWebHeaderCollection;
    FMethod: TCRRequestMethod;
    FProtocolVersion: TCRVersion;
    FLocation: string;
    FStatusCode: integer;
    FStatusDescription: string;

    FContentLength: Int64;
    FContentRead: Int64;
    FChunked: boolean;
    FBuffer: TBytes;
    FReadPos: integer;
    FWritePos: integer;

    FTmpBuf: TBytes;

    function GetContentEncoding: string;
    function GetContentType: string;
    function GetLastModified: TDateTime;
    function GetServer: string;
    function GetStatusCode: TCRHttpStatusCode;

  protected
    FTcpConnection: ICRTcpConnection;

    procedure ClearBuffer;
    procedure DefragBuffer;

    function ReadLine: string;
    function ReadChunk(const Buffer: TValueArr; Offset, Count: integer): integer;
    function InternalRead(const Buffer: TValueArr; Offset, Count: integer): integer;
    procedure SkipAll;

    procedure RetrieveHeaders;
    class function HttpStrToDateTime(const Value: string): TDateTime;

  public
  {$IFNDEF FPC}
    {$IFDEF VER22P}
    function Read(pv: IntPtr; cb: FixedUInt; pcbRead: PFixedUInt): HResult; overload; stdcall;
    {$ELSE}
    function Read(pv: IntPtr; cb: Longint; pcbRead: PLongint): HResult; overload; stdcall;
    {$ENDIF}
  {$ELSE}
    function Read(pv: Pointer; cb: DWord; pcbRead: PDWord): HRESULT; overload; stdcall;
  {$ENDIF}
  {$IFNDEF FPC}
    {$IFDEF VER22P}
    function Write(pv: IntPtr; cb: FixedUInt; pcbWritten: PFixedUInt): HResult; stdcall;
    {$ELSE}
    function Write(pv: IntPtr; cb: Longint; pcbWritten: PLongint): HResult; stdcall;
    {$ENDIF}
  {$ELSE}
    function Write(pv: Pointer; cb: DWord; pcbWritten: PDWord): HRESULT; stdcall;
  {$ENDIF}

    function Read(const Buffer: TValueArr; Offset, Count: integer): integer; overload;
    function ReadAsString: string;

  public
    constructor Create;
    destructor Destroy; override;

    property ContentEncoding: string read GetContentEncoding;
    property ContentLength: Int64 read FContentLength;
    property ContentType: string read GetContentType;
    property Cookies: string read FCookies;
    // property Cookies: CookieCollection read FCookies;
    property Headers: TCRWebHeaderCollection read FHeaders;
    property LastModified: TDateTime read GetLastModified;
    property Method: TCRRequestMethod read FMethod;
    property ProtocolVersion: TCRVersion read FProtocolVersion;
    property Server: string read GetServer;
    property StatusCode: TCRHttpStatusCode read GetStatusCode;
    property StatusDescription: string read FStatusDescription;

    function GetResponseHeader(const HeaderName: string): string;
    function GetResponseStream: ISequentialStream;
    function WaitForData(Timeout: integer): boolean;
    procedure Abort;
  end;

  HttpException = class(Exception);

function NthWord(const InputString: string; const Delimiter: Char; Number: Integer): string;
function WordsCount(const InputString: string; const Delimiter: Char): Integer;

const
  BUF_SIZE = 32 * 1024;

const
  Content_Type_WWWForm = 'application/x-www-form-urlencoded';
  Content_Type_Octet = 'application/octet-stream';
  Accept_MediaRange1 = 'www/source, text/html, video/mpeg, image/jpeg, image/x-tiff';
  Accept_MediaRange2 = 'image/x-rgb, image/x-xbm, image/gif, */*, application/postscript';

implementation

resourcestring
  SMaxConnectionsReached  = 'Maximum connections reached in pool';
  SInvalidMessage = 'Protocol error: message is invalid';
  SInvalidMessageLength = 'Protocol error: message length is invalid';
  SUnknownProtocol = 'Unknown protocol';
  SDateEncodeError = 'Invalid date format';
  SInvalidVersion = 'Invalid version format';
  SSetProtectedHeader = 'The ''%s'' header must be modified using the appropriate property or method';
  SCannotSendContent = 'Cannot send a content-body with the %s verb-type';
  SInvalidContentBuffer = 'You must write ContentLength bytes to the request stream before calling GetResponse';
  SHeaderNameNotFound = 'Header name is not found';
  SCollectionReadonly = 'Collection is readonly';

const
  General_Header_Cache = 'Cache-Control';
  General_Header_Connection = 'Connection';
  General_Header_Date = 'Date';
  General_Header_Pragma = 'Pragma';
  General_Header_Trailer = 'Trailer';
  General_Header_TransferEncoding = 'Transfer-Encoding';
  General_Header_Upgrade = 'Upgrade';
  General_Header_Via = 'Via';
  General_Header_Warning = 'Warning';

  Request_Header_Accept = 'Accept';
  Request_Header_AcceptCharset = 'Accept-Charset';
  Request_Header_AcceptEncoding = 'Accept-Encoding';
  Request_Header_AcceptLanguage = 'Accept-Language';
  Request_Header_Authorization = 'Authorization';
  Request_Header_Expect = 'Expect';
  Request_Header_From = 'From';
  Request_Header_Host = 'Host';
  Request_Header_Port = 'Port';
  Request_Header_IfMatch = 'If-Match';
  Request_Header_IfModifiedSince = 'If-Modified-Since';
  Request_Header_IfNoneMatch = 'If-None-Match';
  Request_Header_IfRange = 'If-Range';
  Request_Header_IfUnmodifiedSince = 'If-Unmodified-Since';
  Request_Header_MaxForwards = 'Max-Forwards';
  Request_Header_ProxyAuthorization = 'Proxy-Authorization';
  Request_Header_Range = 'Range';
  Request_Header_Referer = 'Referer';
  Request_Header_TE = 'TE';
  Request_Header_UserAgent = 'User-Agent';
  Request_Header_Cookie = 'Cookie';
  Request_Header_ProxyConnection = 'Proxy-Connection';

  Response_Header_AcceptRanges = 'Accept-Ranges';
  Response_Header_Age = 'Age';
  Response_Header_ETag = 'ETag';
  Response_Header_Location = 'Location';
  Response_Header_ProxyAuthenticate = 'Proxy-Authenticate';
  Response_Header_RetryAfter = 'Retry-After';
  Response_Header_Server = 'Server';
  Response_Header_Vary = 'Vary';
  Response_Header_WWWAuthenticate = 'WWW-Authenticate';
  Response_Header_SetCookie = 'Set-Cookie';

  Entity_Header_Allow = 'Allow';
  Entity_Header_ContentBase = 'Content-Base';
  Entity_Header_ContentEncoding = 'Content-Encoding';
  Entity_Header_ContentLanguage = 'Content-Language';
  Entity_Header_ContentLength = 'Content-Length';
  Entity_Header_ContentLocation = 'Content-Location';
  Entity_Header_ContentMD5 = 'Content-MD5';
  Entity_Header_ContentRange = 'Content-Range';
  Entity_Header_ContentType = 'Content-Type';
  Entity_Header_ETag = 'ETag';
  Entity_Header_Expires = 'Expires';
  Entity_Header_LastModified = 'Last-Modified';

  NoCache = 'no-cache';
  NoStore = 'no-store';
  KeepAlive = 'Keep-Alive';

  HeaderSeparator = ': ';
  CRLF = #13#10;

  SRequestMethod: array [TCRRequestMethod] of string =
    ('GET', 'HEAD', 'OPTIONS', 'POST', 'PUT', 'DELETE', 'TRACE', 'CONNECT');

  Http_Status_Code: array[TCRHttpStatusCode] of integer = (
    202, 300, 502, 400, 409, 100, 201, 417, 403, 302, 504, 410, 505, 500,
    411, 405, 301, 301, 300, 204, 203, 406, 404, 501, 304, 200, 206, 402,
    412, 407, 302, 307, 303, 416, 413, 408, 414, 205, 303, 503, 101, 307,
    401, 415, 306, 426, 305, 0
  );

  MonthNames: array[1..12] of string =
    ('Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec');

  WkDay: array[1..7] of string = ('Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat');

  PortDefault = '80';
  SchemeDefault = 'http:';
  PORTS: array[1..16, 1..2] of string = (
    ('http:',    '80'),
    ('https:',  '443'),
    ('ftp:',     '21'),
    ('telnet:',  '23'),
    ('smtp:',    '25'),
    ('whois:',   '43'),
    ('whois++:', '63'),
    ('gopher:',  '70'),
    ('pop3:',   '110'),
    ('nntp:',   '119'),
    ('news:',   '119'),
    ('imap2:',  '143'),
    ('irc:',    '194'),
    ('wais:',   '210'),
    ('imap3:',  '220'),
    ('ldap:',   '389')
  );

var
  CreateLock: TCriticalSection;
  PoolManagerList: TCRObjectList;
  PoolManagerIndex: integer = -1;

function ConvertToStatusCode(Value: integer): TCRHttpStatusCode;
var
  sc: TCRHttpStatusCode;
begin
  for sc := Low(TCRHttpStatusCode) to High(TCRHttpStatusCode) do
    if Value = Http_Status_Code[sc] then begin
      Result := sc;
      Exit;
    end;

  Result := scUnknown;
end;

{ TCRVersion }

constructor TCRVersion.Create;
begin
  inherited Create;

  FMajor := 0;
  FMinor := 0;
  FBuild := -1;
  FRevision := -1;
end;

constructor TCRVersion.Create(AMajor, AMinor: integer);
begin
  inherited Create;

  FMajor := AMajor;
  FMinor := AMinor;
  FBuild := -1;
  FRevision := -1;
end;

constructor TCRVersion.Create(AMajor, AMinor, ABuild: integer);
begin
  inherited Create;

  FMajor := AMajor;
  FMinor := AMinor;
  FBuild := ABuild;
  FRevision := -1;
end;

constructor TCRVersion.Create(AMajor, AMinor, ABuild, ARevision: integer);
begin
  inherited Create;

  FMajor := AMajor;
  FMinor := AMinor;
  FBuild := ABuild;
  FRevision := ARevision;
end;

procedure TCRVersion.AssignTo(Dest: TPersistent);
begin
  if IsClass(Dest, TCRVersion) then begin
    TCRVersion(Dest).FMajor := FMajor;
    TCRVersion(Dest).FMinor := FMinor;
    TCRVersion(Dest).FBuild := FBuild;
    TCRVersion(Dest).FRevision := FRevision;
  end
  else
    inherited;
end;

function TCRVersion.IsEqual(Obj: TCRVersion): boolean;
begin
  Result := (Obj.FMajor = FMajor) and (Obj.FMinor = FMinor) and
    (Obj.FBuild = FBuild) and (Obj.FRevision = FRevision);
end;

function TCRVersion.ToString: string;
begin
  Result := IntToStr(FMajor) + '.' + IntToStr(FMinor);
  if FBuild > -1 then
    Result := Result + '.' + IntToStr(FBuild);
  if FRevision > -1 then
    Result := Result + '.' + IntToStr(FRevision);
end;

procedure TCRVersion.Parse(const Value: string);
var
  Pos: array[1..4] of integer;
  DotCount: integer;
  i: integer;
begin
  DotCount := 0;
  for i := 1 to Length(Value) do begin
    if Value[i] = '.' then begin
      Inc(DotCount);
      if DotCount > 3 then
        raise EConvertError.CreateRes(@SInvalidVersion);
      Pos[DotCount] := i;
      Pos[DotCount + 1] := Length(Value) + 1;
    end
    else
    if not CharInSet(Value[i], ['0'..'9']) then
      raise EConvertError.CreateRes(@SInvalidVersion);
  end;
  
  if DotCount = 0 then
    raise EConvertError.CreateRes(@SInvalidVersion);
    
  if not TryStrToInt(Copy(Value, 1, Pos[1] - 1), FMajor) then
    raise EConvertError.CreateRes(@SInvalidVersion);
  if not TryStrToInt(Copy(Value, Pos[1] + 1, Pos[2] - Pos[1] - 1), FMinor) then
    raise EConvertError.CreateRes(@SInvalidVersion);

  if DotCount >= 2 then begin
    if not TryStrToInt(Copy(Value, Pos[2] + 1, Pos[3] - Pos[2] - 1), FBuild) then
      raise EConvertError.CreateRes(@SInvalidVersion);
  end
  else
    FBuild := -1;

  if DotCount = 3 then begin
    if not TryStrToInt(Copy(Value, Pos[3] + 1, Length(Value) - Pos[3]), FRevision) then
      raise EConvertError.CreateRes(@SInvalidVersion);
  end
  else
    FRevision := -1;
end;


{ TCRNetworkCredential }

procedure TCRNetworkCredential.AssignTo(Dest: TPersistent);
begin
  if IsClass(Dest, TCRNetworkCredential) then begin
    TCRNetworkCredential(Dest).FDomain := FDomain;
    TCRNetworkCredential(Dest).FPassword := FPassword;
    TCRNetworkCredential(Dest).FUserName := FUserName;
  end
  else
    inherited;
end;

{ TCRWebProxy }

constructor TCRWebProxy.Create;
begin
  inherited;

  FCredentials := TCRNetworkCredential.Create;
  FPort := 8080;
end;

destructor TCRWebProxy.Destroy;
begin
  FCredentials.Free;
  inherited;
end;

procedure TCRWebProxy.AssignTo(Dest: TPersistent);
begin
  if IsClass(Dest, TCRWebProxy) then begin
    TCRWebProxy(Dest).FAddress := FAddress;
    TCRWebProxy(Dest).FPort := FPort;
    TCRWebProxy(Dest).FCredentials.Assign(FCredentials);
  end
  else
    inherited;
end;

procedure TCRWebProxy.SetCredentials(Value: TCRNetworkCredential);
begin
  FCredentials.Assign(Value);
end;

{ TCRRequestCachePolicy }

constructor TCRRequestCachePolicy.Create(RequestCacheLevel: TCRRequestCacheLevel = clDefault);
begin
  inherited Create;

  FLevel := RequestCacheLevel;
end;

procedure TCRRequestCachePolicy.AssignTo(Dest: TPersistent);
begin
  if IsClass(Dest, TCRRequestCachePolicy) then begin
    TCRRequestCachePolicy(Dest).FLevel := FLevel;
  end
  else
    inherited;
end;

{ TCRWebHeaderCollection }

constructor TCRWebHeaderCollection.Create;
begin
  inherited Create;
  SB := StringBuilder.Create(1024);
end;

destructor TCRWebHeaderCollection.Destroy;
begin
  SB.Free;
  inherited;
end;

function TCRWebHeaderCollection.ToString: string;
var
  i: integer;
begin
  SB.Length := 0;

  for i := 0 to Count - 1 do begin
    SB.Append(Keys[i]);
    SB.Append(HeaderSeparator);
    SB.Append(Values[i]);
    SB.Append(CRLF);
  end;

  Result := SB.ToString;
end;

{ TCRWebRequestHeaderCollection }

constructor TCRWebRequestHeaderCollection.Create(Owner: TCRHttpWebRequest);
begin
  inherited Create;

  FOwner := Owner;
end;

procedure TCRWebRequestHeaderCollection.CheckNewValue(const Key, Value: string);
const
  ProtectedHeaders: array [1..18] of string =
    (Request_Header_Accept, General_Header_Connection, Entity_Header_ContentLength, Entity_Header_ContentType,
     Request_Header_Expect, General_Header_Date, Request_Header_Host, Request_Header_IfModifiedSince,
     Request_Header_Range, Request_Header_Referer, General_Header_TransferEncoding, Request_Header_UserAgent,
     Request_Header_ProxyConnection, Request_Header_Port, General_Header_Cache, General_Header_Pragma,
     Request_Header_From, Request_Header_Cookie);
var
  i: integer;
begin
  for i := Low(ProtectedHeaders) to High(ProtectedHeaders) do
    if AnsiCompareText(Key, ProtectedHeaders[i]) = 0 then
      raise Exception.CreateFmt(SSetProtectedHeader, [Key]);
end;

function TCRWebRequestHeaderCollection.ToString: string;
var
  AuthBuf: TBytes;
  s: string;
  i: integer;
begin
  SB.Length := 0;

  if FOwner.Proxy.Address <> '' then begin
    SB.Append(Request_Header_ProxyConnection);
    SB.Append(HeaderSeparator);
    SB.Append(KeepAlive);
    SB.Append(CRLF);
  end;

  if FOwner.Host <> '' then begin
    SB.Append(Request_Header_Host);
    SB.Append(HeaderSeparator);
    SB.Append(FOwner.Host);
    SB.Append(CRLF);
  end
  else begin
    SB.Append(Request_Header_Host);
    SB.Append(HeaderSeparator);
    SB.Append(FOwner.FNetworkLocation);
    SB.Append(CRLF);
  end;

  if FOwner.Proxy.Address <> '' then begin
    SB.Append(Request_Header_Port);
    SB.Append(HeaderSeparator);
    SB.Append(IntToStr(FOwner.FPortNo));
    SB.Append(CRLF);
  end;

  case FOwner.CachePolicy.Level of
    clDefault:
      ;
    clNoCacheNoStore: begin
      SB.Append(General_Header_Cache + HeaderSeparator + NoStore + ',' + NoCache + CRLF);
      SB.Append(General_Header_Pragma + HeaderSeparator + NoCache + CRLF);
    end;
    clReload: begin
      SB.Append(General_Header_Cache + HeaderSeparator + NoCache + CRLF);
      SB.Append(General_Header_Pragma + HeaderSeparator + NoCache + CRLF);
    end
  else
    Assert(False);
  end;

  if FOwner.Connection <> '' then begin
    SB.Append(General_Header_Connection);
    SB.Append(HeaderSeparator);
    SB.Append(FOwner.Connection);
    SB.Append(CRLF);
  end;

  if FOwner.Date <> 0 then begin
    SB.Append(General_Header_Date);
    SB.Append(HeaderSeparator);
    SB.Append(FOwner.DateTimeToHttpStr(FOwner.Date));
    SB.Append(CRLF);
  end;

  if FOwner.TransferEncoding <> '' then begin
    SB.Append(General_Header_TransferEncoding);
    SB.Append(HeaderSeparator);
    SB.Append(FOwner.TransferEncoding);
    SB.Append(CRLF);
  end;

  if FOwner.Accept <> '' then begin
    SB.Append(Request_Header_Accept);
    SB.Append(HeaderSeparator);
    SB.Append(FOwner.Accept);
    SB.Append(CRLF);
  end;

  SetLength(AuthBuf, 0);
  if (FOwner.Credentials.UserName <> '') and (FOwner.Credentials.Password <> '') then begin
    s := FOwner.Credentials.UserName + ':' + FOwner.Credentials.Password;
    AuthBuf := TBase64.Encode(Encoding.Default.GetBytes(s));

    SB.Append(Request_Header_Authorization);
    SB.Append(HeaderSeparator);
    SB.Append('Basic ');
    SB.Append(Encoding.Default.GetString(AuthBuf));
    SB.Append(CRLF);
  end;

  if (FOwner.Proxy.Credentials.UserName <> '') and (FOwner.Proxy.Credentials.Password <> '') then begin
    s := FOwner.Proxy.Credentials.UserName + ':' + FOwner.Proxy.Credentials.Password;
    AuthBuf := TBase64.Encode(Encoding.Default.GetBytes(s));

    SB.Append(Request_Header_ProxyAuthorization);
    SB.Append(HeaderSeparator);
    SB.Append('Basic ');
    SB.Append(Encoding.Default.GetString(AuthBuf));
    SB.Append(CRLF);
  end;

  if FOwner.Expect <> '' then begin
    SB.Append(Request_Header_Expect);
    SB.Append(HeaderSeparator);
    SB.Append(FOwner.Expect);
    SB.Append(CRLF);
  end;

  if FOwner.From <> '' then begin
    SB.Append(Request_Header_From);
    SB.Append(HeaderSeparator);
    SB.Append(FOwner.From);
    SB.Append(CRLF);
  end;

  if FOwner.IfModifiedSince <> 0 then begin
    SB.Append(Request_Header_IfModifiedSince);
    SB.Append(HeaderSeparator);
    SB.Append(FOwner.DateTimeToHttpStr(FOwner.IfModifiedSince));
    SB.Append(CRLF);
  end;

  if FOwner.Referer <> '' then begin
    SB.Append(Request_Header_Referer);
    SB.Append(HeaderSeparator);
    SB.Append(FOwner.Referer);
    SB.Append(CRLF);
  end;

  if FOwner.UserAgent <> '' then begin
    SB.Append(Request_Header_UserAgent);
    SB.Append(HeaderSeparator);
    SB.Append(FOwner.UserAgent);
    SB.Append(CRLF);
  end;

  if FOwner.Cookies <> '' then begin
    SB.Append(Request_Header_Cookie);
    SB.Append(HeaderSeparator);
    SB.Append(FOwner.Cookies);
    SB.Append(CRLF);
  end;

  case FOwner.Method of
    rmOPTIONS, rmPOST, rmPUT, rmDELETE, rmTRACE: begin
      if FOwner.ContentType <> '' then begin
        SB.Append(Entity_Header_ContentType);
        SB.Append(HeaderSeparator);
        SB.Append(FOwner.ContentType);
        SB.Append(CRLF);
      end;

      if FOwner.ContentLength > -1 then begin
        SB.Append(Entity_Header_ContentLength);
        SB.Append(HeaderSeparator);
        SB.Append(IntToStr(FOwner.ContentLength));
        SB.Append(CRLF);
      end;
    end;
  end;

  for i := 0 to Count - 1 do begin
    SB.Append(Keys[i]);
    SB.Append(HeaderSeparator);
    SB.Append(Values[i]);
    SB.Append(CRLF);
  end;

  Result := SB.ToString;
end;

{ TCRWebResponseHeaderCollection }

constructor TCRWebResponseHeaderCollection.Create(Owner: TCRHttpWebResponse);
begin
  inherited Create;

  FOwner := Owner;
end;

function TCRWebResponseHeaderCollection.ToString: string;
var
  i: integer;
begin
  SB.Length := 0;

  for i := 0 to Count - 1 do begin
    SB.Append(Keys[i]);
    SB.Append(HeaderSeparator);
    SB.Append(Values[i]);
    SB.Append(CRLF);
  end;

  Result := SB.ToString;
end;

{ TCRTcpConnectionParameters }

constructor TCRTcpConnectionParameters.Create;
begin
  inherited Create;

  MaxPoolSize := DefValMaxPoolSize;
end;

function TCRTcpConnectionParameters.Equals(ConnectionParameters: TCRTcpConnectionParameters): boolean;
begin
  Result := False;
  if ConnectionParameters <> nil then
    Result :=
      (MinPoolSize = ConnectionParameters.MinPoolSize) and
      (MaxPoolSize = ConnectionParameters.MaxPoolSize) and
      (ConnectionLifeTime = ConnectionParameters.ConnectionLifeTime) and
      SameText(ConnectionGroupName, ConnectionParameters.ConnectionGroupName) and
      SameText(Hostname, ConnectionParameters.Hostname) and
      (Port = ConnectionParameters.Port) and
      (IPVersion = ConnectionParameters.IPVersion) and
      (IsSecure = ConnectionParameters.IsSecure);
end;

procedure TCRTcpConnectionParameters.AssignTo(Dest: TPersistent);
begin
  if Dest is TCRTcpConnectionParameters then begin
    TCRTcpConnectionParameters(Dest).MinPoolSize := MinPoolSize;
    TCRTcpConnectionParameters(Dest).MaxPoolSize := MaxPoolSize;
    TCRTcpConnectionParameters(Dest).ConnectionLifeTime := ConnectionLifeTime;
    TCRTcpConnectionParameters(Dest).Validate := Validate;

    TCRTcpConnectionParameters(Dest).ConnectionGroupName := ConnectionGroupName;
    TCRTcpConnectionParameters(Dest).Hostname := Hostname;
    TCRTcpConnectionParameters(Dest).Port := Port;
    TCRTcpConnectionParameters(Dest).IPVersion := IPVersion;
    TCRTcpConnectionParameters(Dest).IsSecure := IsSecure;
    TCRTcpConnectionParameters(Dest).Timeout := Timeout;
  end
  else
    inherited;
end;

{ TCRTcpConnectionPool }

constructor TCRTcpConnectionPool.Create(Manager: TCRTcpConnectionPoolManager; ConnectionParameters: TCRTcpConnectionParameters);
begin
  inherited Create;

  FConnectionParameters := TCRTcpConnectionParameters.Create;
  FConnectionParameters.Assign(ConnectionParameters);
  FManager := Manager;

  SetLength(FPooledConnections, Self.ConnectionParameters.MaxPoolSize);
  SetLength(FVersions, Self.ConnectionParameters.MaxPoolSize);
  hBusy := TEvent.Create(nil, True, True, '');
  FLockPooled := TCriticalSection.Create;
  FLockTaken := TCriticalSection.Create;
  FLockVersion := TCriticalSection.Create;
end;

destructor TCRTcpConnectionPool.Destroy;
begin
  Clear;

  FLockVersion.Free;
  FLockTaken.Free;
  FLockPooled.Free;
  hBusy.Free;
  FConnectionParameters.Free;

  inherited;
end;

function TCRTcpConnectionPool.GetTotalConnectionsCount: integer;
begin
  FLockPooled.Enter;
  try
    FLockTaken.Enter;
    try
      Result := FTakenConnectionsCount + FPooledConnectionsCount;
    finally
      FLockTaken.Leave;
    end;
  finally
    FLockPooled.Leave;
  end;
end;

procedure TCRTcpConnectionPool.Invalidate;
begin
  Inc(FInvalidateVersion);
end;

procedure TCRTcpConnectionPool.Validate;
var
  Connection: ICRTcpConnection;
  i, FirstVersion, LastVersion, Doomed, Removed, Version: integer;
begin
  FirstVersion := FStatistics[0];
  LastVersion := FStatistics[StatisticsCount - 1];
  for i := StatisticsCount - 1 downto 1 do
    FStatistics[i] := FStatistics[i - 1];
  FStatistics[0] := FVersion;
  Doomed := (FDoomedConnectionsCount + StatisticsCount - 2) div StatisticsCount;
  FDoomedConnectionsCount := FPooledConnectionsCount - ConnectionParameters.MinPoolSize - Doomed;

  i := FTail;
  Removed := 0;
  while (FHead <> i) and InternalGetConnection(Connection, Version) do begin
    if (Version <= LastVersion) or not IsLive(Connection) or
      (Connection.PoolVersion < FClearVersion) or
      ((Version <= FirstVersion) or (Connection.PoolVersion < FInvalidateVersion))
      and not CheckIsValid(Connection)
    then begin
      InternalFreeConnection(Connection);
      Inc(Removed);
    end
    else
      InternalReturnConnection(Connection, Version);
  end;

  if Removed < Doomed then begin
    Doomed := Doomed - Removed;
    for i := 0 to Doomed - 1 do
      if InternalGetConnection(Connection, Version) then
        InternalFreeConnection(Connection)
      else
        break;
  end;
end;

procedure TCRTcpConnectionPool.Clear;
var
  Connection: ICRTcpConnection;
  Version: integer;
begin
  while InternalGetConnection(Connection, Version) do
    InternalFreeConnection(Connection);
end;

procedure TCRTcpConnectionPool.PutConnection(Connection: ICRTcpConnection);
begin
  InternalPutConnection(Connection);
end;

function TCRTcpConnectionPool.IsLive(Connection: ICRTcpConnection): boolean;
var
  LifeTime: Cardinal;
begin
  Result := FConnectionParameters.ConnectionLifeTime = 0;
  if Result then // If connector life time is zero then does not remove connector
    Exit;

  LifeTime := GetTickInterval(Connection.ConnectionTime, GetTickCount);
  Result := LifeTime <= Cardinal(FConnectionParameters.ConnectionLifeTime);
end;

function TCRTcpConnectionPool.CheckIsValid(Connection: ICRTcpConnection): boolean;
begin
  Result := Connection.CheckIsValid;
  Connection.PoolVersion := FInvalidateVersion;
end;

procedure TCRTcpConnectionPool.ReserveConnection;
begin
  Inc(FTakenConnectionsCount);
  if FTakenConnectionsCount >= ConnectionParameters.MaxPoolSize then
    hBusy.ResetEvent;
end;

function TCRTcpConnectionPool.InternalGetConnection(out Connection: ICRTcpConnection;
  out Version: integer; Reserve: boolean = True): boolean;
begin
  FLockPooled.Enter;
  try
    if Reserve then
      FLockTaken.Enter;
    try
      Result := False;
      if not Reserve or (FTakenConnectionsCount < ConnectionParameters.MaxPoolSize) then
        if FPooledConnectionsCount > 0 then begin
          Connection := FPooledConnections[FHead];
          FPooledConnections[FHead] := nil;
          Version := FVersions[FHead];
          Inc(FHead);
          if FHead = ConnectionParameters.MaxPoolSize then
            FHead := 0;
          Dec(FPooledConnectionsCount);
          if Reserve then
            ReserveConnection;
          Result := True;
        end;
    finally
      if Reserve then
        FLockTaken.Leave;
    end;
  finally
    FLockPooled.Leave;
  end;
end;

procedure TCRTcpConnectionPool.InternalFreeConnection(var Connection: ICRTcpConnection; Reserved: boolean = False);
begin
  try
    try
      Connection.Disconnect; // for NEXTGEN
    finally
      Connection._Release;
      Connection := nil;
    end;
  except
  end;

  if not Reserved then begin
    FLockTaken.Enter;
    try
      Dec(FTakenConnectionsCount);
      hBusy.SetEvent;
    finally
      FLockTaken.Leave;
    end;
  end;
end;

function TCRTcpConnectionPool.CreateNewConnector: ICRTcpConnection;
var
  Connector: TCRTcpConnection;
begin
  Connector := TCRTcpConnection.Create;
  try
    Connector.CreateVio(ConnectionParameters.Hostname, ConnectionParameters.Port, ConnectionParameters.IPVersion,
      ConnectionParameters.IsSecure, ConnectionParameters.Timeout);
  except
    Connector.Free;
    raise;
  end;

  Result := Connector;
end;

procedure TCRTcpConnectionPool.OpenConnector(Connector: ICRTcpConnection);
begin
  try
    Connector.Connect;
  except
    InternalFreeConnection(Connector);
    raise;
  end;
end;

function TCRTcpConnectionPool.GetConnection: ICRTcpConnection;
const
{$IFDEF UNIX}
  Timeout: Cardinal = $FFFFFFFF;
{$ELSE}
  Timeout: Cardinal = 30000;
{$ENDIF}
var
  Version: integer;
begin
  if hBusy.WaitFor(Timeout) = wrTimeout then
    raise Exception.Create(SMaxConnectionsReached);

  FLockTaken.Enter;
  try
    if FTakenConnectionsCount < ConnectionParameters.MaxPoolSize then
      ReserveConnection
    else
      raise Exception.Create(SMaxConnectionsReached);
  finally
    FLockTaken.Leave;
  end;

  if InternalGetConnection(Result, Version, False) then begin
    if (Result.PoolVersion < FClearVersion) or
      (ConnectionParameters.Validate or (Result.PoolVersion < FInvalidateVersion))
      and not CheckIsValid(Result)
    then begin
      InternalFreeConnection(Result, True);
      Result := nil;
    end;
  end
  else
    Result := nil;

  if Result = nil then begin
    Result := CreateNewConnector;
    OpenConnector(Result);
  end;
  Result.Pool := Self;
  Result.PoolVersion := FInvalidateVersion;
end;

procedure TCRTcpConnectionPool.InternalPutConnection(Connection: ICRTcpConnection);
var
  Version: integer;
begin
  Assert(Connection.Pool = Self);
  Connection.Pool := nil; // protection from PutConnection call on already pooled connection
  if not IsLive(Connection) or not Connection.IsValid or
    (Connection.PoolVersion < FClearVersion) or
    (Connection.PoolVersion < FInvalidateVersion) and not CheckIsValid(Connection)
  then
    InternalFreeConnection(Connection)
  else begin
    FLockVersion.Enter;
    try
      Inc(FVersion);
      Version := FVersion;
    finally
      FLockVersion.Leave;
    end;
    InternalReturnConnection(Connection, Version);
  end;
end;

procedure TCRTcpConnectionPool.InternalReturnConnection(Connection: ICRTcpConnection; Version: integer);
begin
  FLockPooled.Enter;
  try
    FPooledConnections[FTail] := Connection;
    FVersions[FTail] := Version;
    Inc(FTail);
    if FTail = ConnectionParameters.MaxPoolSize then
      FTail := 0;
    Inc(FPooledConnectionsCount);

    FLockTaken.Enter;
    try
      Dec(FTakenConnectionsCount);
      hBusy.SetEvent;
    finally
      FLockTaken.Leave;
    end;
  finally
    FLockPooled.Leave;
  end;
end;

{ TCRTcpConnectionPoolManager }

constructor TCRTcpConnectionPoolManager.Create;
begin
  inherited;

  FPools := TCRObjectList.Create;
  FLockGet := TCriticalSection.Create;
  FLockList := TCriticalSection.Create;
  FValidateThread := TCRValidateThread.Create(Self);

  SetPoolManagerIndex(PoolManagerList.Add(Self));
end;

destructor TCRTcpConnectionPoolManager.Destroy;
begin
  SetPoolManagerIndex(-1);
  PoolManagerList.Remove(Self);

  if FValidateThread <> nil then begin
    FValidateThread.Terminate;
  {$IFDEF MSWINDOWS}
    if IsLibrary then
      TerminateThread(FValidateThread.Handle, 0);
  {$ENDIF}
    FValidateThread.WaitFor;
    FValidateThread.Free;
  end;

  if (FPools <> nil) and (FLockGet <> nil) and (FLockList <> nil) then
    InternalClear;
  FPools.Free;
  FLockGet.Free;
  FLockList.Free;

  inherited;
end;

class function TCRTcpConnectionPoolManager.GetPoolManagerIndex: Integer;
begin
  Result := PoolManagerIndex;
end;

class procedure TCRTcpConnectionPoolManager.SetPoolManagerIndex(Value: Integer);
begin
  PoolManagerIndex := Value;
end;

// Conn parameters used for creating new pool with initial parameters
function TCRTcpConnectionPoolManager.GetConnectionPool(ConnectionParameters: TCRTcpConnectionParameters): TCRTcpConnectionPool;
var
  i: integer;
  Pool: TCRTcpConnectionPool;
begin
  Result := nil;

  // Search if pool with same connection string exist
  for i := 0 to FPools.Count - 1 do begin
    Pool := TCRTcpConnectionPool(FPools.Items[i]);
    if Pool.FConnectionParameters.Equals(ConnectionParameters) then begin
      Result := Pool;
      break;
    end;
  end;

  // Create new pool object if existing not found
  if Result = nil then begin
    Result := CreateConnectionPool(ConnectionParameters);
    FPools.Add(Result);
  end;
end;

procedure TCRTcpConnectionPoolManager.InternalClear;
begin
  FLockList.Enter;
  try
    FPools.Clear;
  finally
    FLockList.Leave;
  end;
end;

function TCRTcpConnectionPoolManager.InternalGetConnection(ConnectionParameters: TCRTcpConnectionParameters): ICRTcpConnection;
begin
  FLockGet.Enter;
  try
    Result := GetConnectionPool(ConnectionParameters).GetConnection;
  finally
    FLockGet.Leave;
  end;
end;

class function TCRTcpConnectionPoolManager.GetConnection(ConnectionParameters: TCRTcpConnectionParameters): ICRTcpConnection;
var
  Index: Integer;
  PoolManager: TCRTcpConnectionPoolManager;
begin
  CreateLock.Enter;
  try
    Index := GetPoolManagerIndex;
    if Index = -1 then
      PoolManager := Self.Create
    else
      PoolManager := TCRTcpConnectionPoolManager(PoolManagerList[Index]);
  finally
    CreateLock.Leave;
  end;

  Result := PoolManager.InternalGetConnection(ConnectionParameters);
end;

class procedure TCRTcpConnectionPoolManager.Clear;
var
  Index: Integer;
  PoolManager: TCRTcpConnectionPoolManager;
begin
  Index := GetPoolManagerIndex;
  if Index <> -1 then begin
    PoolManager := TCRTcpConnectionPoolManager(PoolManagerList[Index]);
    PoolManager.InternalClear;
  end;
end;

function TCRTcpConnectionPoolManager.CreateConnectionPool(ConnectionParameters: TCRTcpConnectionParameters): TCRTcpConnectionPool;
begin
  Result := TCRTcpConnectionPool.Create(Self, ConnectionParameters);
end;

procedure ClearPoolManager;
begin
  PoolManagerList.Free;
  PoolManagerList := nil;
end;

{ TCRValidateThread }

constructor TCRValidateThread.Create(Manager: TCRTcpConnectionPoolManager);
begin
  FManager := Manager;
  FEvent := TEvent.Create(nil, True, False, '');

  inherited Create(False);
end;

destructor TCRValidateThread.Destroy;
begin
  inherited;
  FEvent.Free;
end;

procedure TCRValidateThread.Terminate;
begin
  inherited;
  FEvent.SetEvent;
end;

procedure TCRValidateThread.Execute;
const
  Timeout = 30000;
var
  i, Count: integer;
  Pool: TCRTcpConnectionPool;
  Ticks, BeginTickCount: cardinal;
begin
  try
    Ticks := 0;
    while not Terminated do begin
      if (Ticks < Timeout) and (FEvent.WaitFor(Timeout - Ticks) = wrSignaled) then
        Exit;

      BeginTickCount := GetTickCount;

      FManager.FLockList.Enter;
      try
        for i := FManager.FPools.Count - 1 downto 0 do begin
          if Terminated then
            Exit;
          Pool := TCRTcpConnectionPool(FManager.FPools[i]);
          Pool.Validate;

          FManager.FLockGet.Enter;
          try
            Count := Pool.TotalConnectionsCount;
            if Count = 0 then
              FManager.FPools.Delete(i);
          finally
            FManager.FLockGet.Leave;
          end;
        end;
      finally
        FManager.FLockList.Leave;
      end;

      Ticks := GetTickInterval(BeginTickCount, GetTickCount);
    end;
  except
  end;
end;

{ TCRTcpConnection }

constructor TCRTcpConnection.Create;
begin
  inherited;

  FLock := TCriticalSection.Create;
{$IFDEF USE_SSL}
  FSSLIOHandler := TCRSSLIOHandler.Create(nil);
  FSSLOptions := TSSLOptions.Create;
  FSSLOptions.Enabled := True;
{$ENDIF}

  FIsValid := True;
end;

destructor TCRTcpConnection.Destroy;
begin
  try
    Disconnect;
  finally
    FVio.Free;
    FLock.Free;
  {$IFDEF USE_SSL}
    FSSLIOHandler.Free;
    FSSLOptions.Free;
  {$ENDIF}
  end;

  inherited;
end;

function TCRTcpConnection.GetLastError: string;
begin
  if FVio <> nil then
    Result := FVio.LastError
  else
    Result := FLastError;
end;

function TCRTcpConnection.Vio: TCRVio;
begin
  Result := FVio;
end;

procedure TCRTcpConnection.CreateVio(const Hostname: string; Port: integer; IPVersion: TIPVersion;
  IsSecure: boolean; Timeout: integer);
begin
  Assert(FVio = nil);

  FLock.Acquire;
  try
    FLastError := '';
    FIsSecure := IsSecure;

  {$IFDEF USE_SSL}
    if IsSecure then
      FVio := TCRVioHandler.Create(Hostname, Port, FSSLIOHandler, nil, FSSLOptions, nil, IPVersion)
    else
  {$ENDIF}
      FVio := TCRVioTcp.Create(Hostname, Port, IPVersion);

    FVio.ConnectionTimeout := Timeout;
    FVio.ReceiveTimeout := Timeout;
  finally
    FLock.Release;
  end;
end;

procedure TCRTcpConnection.Connect;
begin
  FConnectionTime := GetTickCount;
  FIsValid := True;

  FVio.Connect;

{$IFDEF USE_SSL}
  if FIsSecure then
    (FVio as TCRVioHandler).IsSecure := True;
{$ENDIF}
end;

procedure TCRTcpConnection.Abort;
begin
  FLock.Acquire;
  try
    if FVio <> nil then
      FVio.Close;
  finally
    FLock.Release;
  end;
end;

procedure TCRTcpConnection.Disconnect;
begin
  FLock.Acquire;
  try
    FIsValid := False;
    if (FPool <> nil) and (PoolManagerList <> nil) then begin
      FPool.Invalidate;
      FPool.PutConnection(Self);
    end
    else
    if FVio <> nil then begin
      FLastError := FVio.LastError;
      FVio.Close;
    end;

    FreeAndNil(FVio);
  finally
    FLock.Release;
  end;
end;

procedure TCRTcpConnection.TryReturnToPool;
begin
  if (FPool <> nil) and (PoolManagerList <> nil) then
    FPool.PutConnection(Self);
end;

function TCRTcpConnection.CheckIsValid: boolean;
begin
  FIsValid := (FVio <> nil) and FVio.Connected;
  Result := FIsValid;
end;

function TCRTcpConnection.Get_ConnectionTime: integer;
begin
  Result := FConnectionTime;
end;

procedure TCRTcpConnection.Set_ConnectionTime(Value: integer);
begin
  FConnectionTime := Value;
end;

function TCRTcpConnection.Get_PoolVersion: integer;
begin
  Result := FPoolVersion;
end;

procedure TCRTcpConnection.Set_PoolVersion(Value: integer);
begin
  FPoolVersion := Value;
end;

function TCRTcpConnection.Get_Pool: TCRTcpConnectionPool;
begin
  Result := FPool;
end;

procedure TCRTcpConnection.Set_Pool(Value: TCRTcpConnectionPool);
begin
  FPool := Value;
end;

function TCRTcpConnection.Get_IsValid: boolean;
begin
  Result := FIsValid;
end;

procedure TCRTcpConnection.Set_IsValid(Value: boolean);
begin
  FIsValid := Value;
end;

{ TCRHttpWebRequest }

constructor TCRHttpWebRequest.Create(const URL: string);
begin
  inherited Create;

  FCachePolicy := TCRRequestCachePolicy.Create;
  FCredentials := TCRNetworkCredential.Create;
  FHeaders := TCRWebRequestHeaderCollection.Create(Self);
  FProtocolVersion := TCRVersion.Create(1, 1);
  FProxy := TCRWebProxy.Create;

  FContentLength := -1;
  FKeepAlive := True;
  FReadWriteTimeout := 15;
  FIPVersion := ivIPv4;
  FMethod := rmGet;

  FURL := URL;
end;

destructor TCRHttpWebRequest.Destroy;
begin
  FCachePolicy.Free;
  FCredentials.Free;
  FHeaders.Free;
  FProtocolVersion.Free;
  FProxy.Free;

  FTcpConnection := nil;

  inherited;
end;

function TCRHttpWebRequest.GetStatusCode: TCRHttpStatusCode;
begin
  Result := ConvertToStatusCode(FStatusCode);
end;

procedure TCRHttpWebRequest.SetCachePolicy(Value: TCRRequestCachePolicy);
begin
  FCachePolicy.Assign(Value);
end;

procedure TCRHttpWebRequest.SetCredentials(Value: TCRNetworkCredential);
begin
  FCredentials.Assign(Value);
end;

procedure TCRHttpWebRequest.SetProtocolVersion(Value: TCRVersion);
begin
  FProtocolVersion.Assign(Value);
end;

procedure TCRHttpWebRequest.SetProxy(Value: TCRWebProxy);
begin
  FProxy.Assign(Value);
end;

procedure TCRHttpWebRequest.SetReadWriteTimeout(Value: Integer);
begin
  if FReadWriteTimeout <> Value then begin
    FReadWriteTimeout := Value;
    if (FTcpConnection <> nil) and (FTcpConnection.Vio <> nil) then begin
      FTcpConnection.Vio.ReceiveTimeout := Value;
      FTcpConnection.Vio.ConnectionTimeout := Value;
    end;
  end;
end;

procedure TCRHttpWebRequest.SendRequest;
var
  Selector: string;
  Header: string;
  i: Integer;
begin
  Assert((FTcpConnection <> nil) and (FTcpConnection.Vio <> nil));

  if (FMethod in [rmGET, rmHEAD]) and (FContentLength > -1) then
    raise HttpException.CreateFmt(SCannotSendContent, [SRequestMethod[Method]]);

  if (FContentLength > 0) and (Length(FBuffer) < FContentLength) then
    raise HttpException.Create(SInvalidContentBuffer);

  if FProxy.Address <> '' then
    Selector := FURL
  else
    Selector := FPath + FResource + FParameters + FQuery + FFragment;

  i := Pos(' ', Selector);
  while i > 0 do begin
    Selector[i] := '+';
    i := Pos(' ', Selector);
  end;

  Header := SRequestMethod[FMethod] + ' ' + Selector + ' HTTP/' + FProtocolVersion.ToString + CRLF;
  Header := Header + FHeaders.ToString;
  Header := Header + CRLF;

  FTcpConnection.Vio.Write(TValueArr(AnsiString(Header)), 0, Length(Header));
  if FTcpConnection.Vio.LastErrorCode <> 0 then
    raise SocketException.Create(FTcpConnection.Vio.LastError, FTcpConnection.Vio.LastErrorCode);

  case FMethod of
    rmOPTIONS, rmPOST, rmPUT, rmDELETE, rmTRACE: begin
      if FContentLength > 0 then begin
        FTcpConnection.Vio.Write(@FBuffer[0], 0, FContentLength);
        if FTcpConnection.Vio.LastErrorCode <> 0 then
          raise SocketException.Create(FTcpConnection.Vio.LastError, FTcpConnection.Vio.LastErrorCode);
      end;
    end;
  end;
end;

function TCRHttpWebRequest.GetResponse: TCRHttpWebResponse;
var
  ConnectionParameters: TCRTcpConnectionParameters;
  Hostname: string;
  Port: integer;
  UserName, Password: string;
  tmp: string;
  RetryCount: integer;
  IsSecure, UsePooling: boolean;
begin
  FStatusCode := 0;
  FStatusDescription := '';

  Result := TCRHttpWebResponse.Create;
  try
    try
      RetryCount := 0;

      repeat
        ParseURL(FURL, FScheme, UserName, Password, FNetworkLocation, FPort,
          FPath, FResource, FParameters, FQuery, FFragment);

        if (UserName <> '') or (Password <> '') then begin
          FCredentials.UserName := UserName;
          FCredentials.Password := Password;
        end;

        if FPort = '' then
          FPortNo := StrToInt(DefaultPort(FScheme))
        else
          FPortNo := StrToInt(Copy(FPort, 2, Length(FPort)));

        try
          if FProxy.Address = '' then begin
            Hostname := FNetworkLocation;
            Port := FPortNo;
          end
          else begin
            Hostname := FProxy.Address;
            Port := FProxy.Port;
          end;

          IsSecure := AnsiCompareText(FScheme, 'https:') = 0;

          Assert(FTcpConnection = nil);
          UsePooling := (FConnectionGroupName <> '') and FKeepAlive;
          if UsePooling then begin
            ConnectionParameters := TCRTcpConnectionParameters.Create;
            try
              ConnectionParameters.ConnectionGroupName := FConnectionGroupName;
              ConnectionParameters.Hostname := Hostname;
              ConnectionParameters.Port := Port;
              ConnectionParameters.IPVersion := FIPVersion;
              ConnectionParameters.IsSecure := IsSecure;
              ConnectionParameters.Timeout := FReadWriteTimeout;

              FTcpConnection := TCRTcpConnectionPoolManager.GetConnection(ConnectionParameters);
            finally
              ConnectionParameters.Free;
            end;
          end
          else begin
            FTcpConnection := TCRTcpConnection.Create;
            FTcpConnection.CreateVio(Hostname, Port, FIPVersion, IsSecure, FReadWriteTimeout);
            FTcpConnection.Connect;
          end;

          Assert(FTcpConnection <> nil);
          Result.FTcpConnection := FTcpConnection;

          try
            SendRequest;
            if Assigned(FOnConnected) then
              FOnConnected(Self);

            Result.FMethod := FMethod;
            Result.RetrieveHeaders;
          except
            on E: SocketException do
              if UsePooling then
                Result.FStatusCode := 503
              else
                raise;
          end;

          if (Result.FStatusCode = 502) or (Result.FStatusCode = 503) or (Result.FStatusCode = 504) then begin
            Inc(RetryCount);
            if RetryCount > 10 then
              raise HttpException.Create(Result.FStatusDescription);

            Sleep(RetryCount * 50);
          end
          else
          if (Result.FStatusCode >= 300) and (Result.FStatusCode <= 302) then
            FURL := Result.FLocation
          else
          if Result.FStatusCode > 399 then
            raise HttpException.Create(Result.FStatusDescription);

        finally
          if not FKeepAlive or ((Result.FStatusCode >= 299) and (Result.FStatusCode <= 399)) or
            (Result.FStatusCode = 502) or (Result.FStatusCode = 503) or (Result.FStatusCode = 504) then begin
            FTcpConnection.Disconnect;
            FTcpConnection := nil;
            Result.FTcpConnection := nil;
          end;
        end;

        if (Result.FStatusCode > 299) and (Result.FStatusCode < 399) then begin
          if Result.FCookies <> '' then
            FCookies := Result.FCookies;

          FMethod := rmGET;

          // FURL := 'http://' + Host + '/' + FURL;
          if Pos('//', FURL) = 0 then
            if Pos('/', FURL) <> 1 then begin
              tmp := FURL;
              FURL := FScheme + '//' + FNetworkLocation;

              if FPort <> '' then
                FURL := FURL + FPort;

              FURL := FURL + FPath + tmp;
            end;
        end
        else
        if Result.FStatusCode = 401 then
          if Assigned(FOnAuthenticationNeeded) then
            FOnAuthenticationNeeded(Self);

      until ((Result.FStatusCode < 299) or (Result.FStatusCode > 399)) and
            (Result.FStatusCode <> 502) and (Result.FStatusCode <> 503) and (Result.FStatusCode <> 504);
    finally
      if Assigned(FOnConnected) then
        FOnConnected(Self);
    end;
  except
    on E: Exception do begin
      FStatusCode := Result.FStatusCode;
      FStatusDescription := Result.FStatusDescription;
      if FStatusDescription = '' then
        FStatusDescription := E.Message;
      FTcpConnection := nil;

      Result.Free;

      raise;
    end;
  end;
end;

function TCRHttpWebRequest.GetLastError: string;
begin
  if FTcpConnection <> nil then
    Result := FTcpConnection.GetLastError
  else
    Result := '';
end;

procedure TCRHttpWebRequest.Abort;
begin
  if FTcpConnection <> nil then
    FTcpConnection.Abort;
end;

procedure TCRHttpWebRequest.Disconnect;
begin
  if FTcpConnection <> nil then
    FTcpConnection.Disconnect;
  SetLength(FBuffer, 0);
end;

function TCRHttpWebRequest.GetRequestStream: ISequentialStream;
begin
  if FMethod in [rmGET, rmHEAD] then
    raise HttpException.CreateFmt(SCannotSendContent, [SRequestMethod[Method]]);

  SetLength(FBuffer, 0);
  Result := Self;
end;

{$IFNDEF FPC}
{$IFDEF VER22P}
function TCRHttpWebRequest.Read(pv: IntPtr; cb: FixedUInt; pcbRead: PFixedUInt): HResult;
{$ELSE}
function TCRHttpWebRequest.Read(pv: IntPtr; cb: Longint; pcbRead: PLongint): HResult;
{$ENDIF}
{$ELSE}
function TCRHttpWebRequest.Read(pv: Pointer; cb: DWord; pcbRead: PDWord): HRESULT;
{$ENDIF}
begin
  if pcbRead <> nil then
    pcbRead^ := 0;
  Result := S_FALSE;
end;

{$IFNDEF FPC}
{$IFDEF VER22P}
function TCRHttpWebRequest.Write(pv: IntPtr; cb: FixedUInt; pcbWritten: PFixedUInt): HResult;
{$ELSE}
function TCRHttpWebRequest.Write(pv: IntPtr; cb: Longint; pcbWritten: PLongint): HResult;
{$ENDIF}
{$ELSE}
function TCRHttpWebRequest.Write(pv: Pointer; cb: DWord; pcbWritten: PDWord): HRESULT;
{$ENDIF}
var
  OldLen: integer;
begin
  if pcbWritten <> nil then
    pcbWritten^ := cb;

  if pv <> nil then begin
    OldLen := Length(FBuffer);
    SetLength(FBuffer, OldLen + integer(cb));
    Move(pv^, FBuffer[OldLen], cb);
  end;

  Result := S_OK;
end;

function TCRHttpWebRequest.Write(const Buffer: TValueArr; Offset, Count: integer): integer;
var
  OldLen: integer;
begin
  if Count > 0 then begin
    OldLen := Length(FBuffer);
    SetLength(FBuffer, OldLen + Count);
    Move(Buffer[Offset], FBuffer[OldLen], Count);
  end;

  Result := Count;
end;

procedure TCRHttpWebRequest.WriteBuf(const Data: TBytes);
var
  Offset: integer;
begin
  if Length(Data) > 0 then begin
    Offset := Length(FBuffer);
    SetLength(FBuffer, Offset + Length(Data));
    Move(Data[0], FBuffer[Offset], Length(Data));
  end;
end;

class function TCRHttpWebRequest.DateTimeToHttpStr(const Value: TDateTime): string;

  function Str2(Value: word): string;
  begin
    if Value < 10 then
      Result := '0' + Chr(Value + Ord('0'))
    else
      Result := Chr((Value div 10) + Ord('0')) + Chr((Value mod 10) + Ord('0'));
  end;

var
  Year, Month, Day, DOW, Hour, Min, Sec, MSec: word;
begin
  DecodeDateFully(Value, Year, Month, Day, DOW);
  DecodeTime(Value, Hour, Min, Sec, MSec);
  Assert(DOW in [1..7]);
  Assert(Month in [1..12]);

  /// 'Mon, 01 Jan 2001 01:01:01 GMT'
  Result := Format('%s, %s %s %s %s:%s:%s GMT', [WkDay[DOW], Str2(Day), MonthNames[Month], IntToStr(Year), Str2(Hour), Str2(Min), Str2(Sec)]);
end;

class function TCRHttpWebRequest.DefaultPort(const Scheme: string): string;
var
  i: Integer;
begin
  Result := PortDefault;

  if Scheme <> '' then
    for i := Low(PORTS) to High(PORTS) do
      if AnsiCompareText(Scheme, PORTS[i, 1]) = 0 then begin
        Result := PORTS[i, 2];
        break;
      end;
end;

class procedure TCRHttpWebRequest.ParseURL(const URL: string; var Scheme, User, Password,
  NetworkLocation, Port, Path, Resource, Parameters, Query, Fragment: string);
var
  ParseString: string;
begin
  ParseString := URL;

  Fragment := ParseFragment(ParseString);
  Scheme := ParseScheme(ParseString);
  NetworkLocation := ParseNetworkLocation(ParseString);
  Query := ParseQuery(ParseString);
  Parameters := ParseParameters(ParseString);
  Resource := ParseResource(ParseString);
  Path := ParsePath(ParseString);
  If Path = '' then
    Path := '/';

  if NetworkLocation <> '' then begin
    User := ParseUserPassword(NetworkLocation);
    Password := ParsePassword(User);
    Port := ParsePort(NetworkLocation);
  end
  else begin
    User := '';
    Password := '';
    Port := '';
  end;
end;

class function TCRHttpWebRequest.GetToEnd(const FindChar: Char; var ParseString: string; const KeepFirst: Boolean): string;
var
  i, len: Integer;
begin
  Result := '';

  if ParseString <> '' then begin
    i := Pos(FindChar, ParseString);
    if i > 0 then begin
      len := Length(ParseString) - i + 1;
      Result := Copy(ParseString, i, len);
      Delete(ParseString, i, len);
    end;

    if not KeepFirst then
      Delete(Result, 1, 1);
  end;
end;

class function TCRHttpWebRequest.ParseFragment(var ParseString: string): string;
begin
  Result := GetToEnd('#', ParseString, True);
end;

class function TCRHttpWebRequest.ParseScheme(var ParseString: string): string;
var
  i, len: Integer;
begin
  Result := SchemeDefault;

  len := Length(ParseString);
  if len > 2 then begin
    i := 1;
    while (i < len - 1) and CharInSet(ParseString[i], ['0'..'9', 'A'..'Z', 'a'..'z', '+', '.', '-']) do
      Inc(i);

    if (ParseString[i] = ':') and (ParseString[i + 1] = '/') then begin
      Result := Copy(ParseString, 1, i);
      Delete(ParseString, 1, i);
    end;
  end;
end;

class function TCRHttpWebRequest.ParseNetworkLocation(var ParseString: string): string;
var
  i, len: Integer;
begin
  Result := '';

  if ParseString <> '' then begin
    len := Length(ParseString);
    if (len >= 2) and (ParseString[1] = '/') and (ParseString[2] = '/') then begin
      i := 3;
      while (i <= len) and (ParseString[i] <> '/') do
        Inc(i);

      Result := Copy(ParseString, 3, i - 3);
      Delete(ParseString, 1, i - 1);
    end
    else begin
      i := Pos('/', ParseString);
      if i > 1 then begin
        Result := Copy(ParseString, 1, i - 1);
        Delete(ParseString, 1, i - 1);
      end
      else
        if i = 0 then begin
          Result := ParseString;
          ParseString := '';
        end
    end;
  end;
end;

class function TCRHttpWebRequest.ParseQuery(var ParseString: string): string;
begin
  Result := GetToEnd('?', ParseString, True);
end;

class function TCRHttpWebRequest.ParseParameters(var ParseString: string): string;
begin
  Result := GetToEnd(';', ParseString, True);
end;

class function TCRHttpWebRequest.ParseResource(var ParseString: string): string;
var
  i: Integer;
begin
  if ParseString <> '' then begin
    if Pos('.', ParseString) > 0 then begin
      i := Length(ParseString);
      while (i > 0) and (ParseString[i] <> '/') do
        Dec(i);

      if i > 0 then begin
        Result := Copy(ParseString, i + 1, Length(ParseString));
        ParseString := Copy(ParseString, 1, i);
      end
      else
        Result := '';
    end
    else
      Result := '';
  end;
end;

class function TCRHttpWebRequest.ParsePath(var ParseString: string): string;
begin
  Result := ParseString;
end;

class function TCRHttpWebRequest.ParsePassword(var ParseString: string): string;
begin
  Result := GetToEnd(':', ParseString, False);
end;

class function TCRHttpWebRequest.ParseUserPassword(var ParseString: string): string;
var
  i: Integer;
begin
  Result := '';

  if ParseString <> '' then begin
    i := Pos('@', ParseString);
    if i > 0 then begin
      Result := Copy(ParseString, 1, i - 1);
      Delete(ParseString, 1, i);
    end;
  end;
end;

class function TCRHttpWebRequest.ParsePort(var ParseString: string): string;
begin
  Result := GetToEnd(':', ParseString, True);
end;

{ TCRHttpWebResponse }

constructor TCRHttpWebResponse.Create;
begin
  inherited;

  FHeaders := TCRWebResponseHeaderCollection.Create(Self);
  FProtocolVersion := TCRVersion.Create;

  SetLength(FBuffer, BUF_SIZE);
  FContentLength := -1;
  FMethod := rmGet;
end;

destructor TCRHttpWebResponse.Destroy;
begin
  try
    if FTcpConnection <> nil then
      SkipAll;
  except
  end;

  FHeaders.Free;
  FProtocolVersion.Free;

  if FTcpConnection <> nil then
    FTcpConnection.TryReturnToPool;
  FTcpConnection := nil;

  inherited;
end;

procedure TCRHttpWebResponse.Abort;
begin
  if FTcpConnection <> nil then
    FTcpConnection.Abort;
end;

function TCRHttpWebResponse.GetResponseStream: ISequentialStream;
begin
  Result := Self;
end;

{$IFNDEF FPC}
{$IFDEF VER22P}
function TCRHttpWebResponse.Read(pv: IntPtr; cb: FixedUInt; pcbRead: PFixedUInt): HResult;
{$ELSE}
function TCRHttpWebResponse.Read(pv: IntPtr; cb: Longint; pcbRead: PLongint): HResult;
{$ENDIF}
{$ELSE}
function TCRHttpWebResponse.Read(pv: Pointer; cb: DWord; pcbRead: PDWord): HRESULT;
{$ENDIF}
var
  cbReadBytes: integer;
begin
  cbReadBytes := InternalRead(pv, 0, cb);
  if pcbRead <> nil then
    Marshal.WriteInt32(pcbRead, cbReadBytes);
  Result := S_OK;
end;

function TCRHttpWebResponse.Read(const Buffer: TValueArr; Offset, Count: integer): integer;
begin
  Result := InternalRead(Buffer, Offset, Count);
end;

{$IFNDEF FPC}
{$IFDEF VER22P}
function TCRHttpWebResponse.Write(pv: IntPtr; cb: FixedUInt; pcbWritten: PFixedUInt): HResult;
{$ELSE}
function TCRHttpWebResponse.Write(pv: IntPtr; cb: Longint; pcbWritten: PLongint): HResult;
{$ENDIF}
{$ELSE}
function TCRHttpWebResponse.Write(pv: Pointer; cb: DWord; pcbWritten: PDWord): HRESULT;
{$ENDIF}
begin
  if pcbWritten <> nil then
    pcbWritten^ := 0;

  Result := S_FALSE;
end;

function TCRHttpWebResponse.ReadAsString: string;
var
  Offset, Count: integer;
begin
  Offset := 0;

  repeat
    if Length(FTmpBuf) - Offset < 1024 then
      SetLength(FTmpBuf, Length(FTmpBuf) + BUF_SIZE);

    Count := InternalRead(TValueArr(FTmpBuf), Offset, Length(FTmpBuf) - Offset);
    Inc(Offset, Count);
  until Count <= 0;

  Result := Encoding.UTF8.GetString(FTmpBuf, 0, Offset);
end;

procedure TCRHttpWebResponse.RetrieveHeaders;
var
  ReplyMsg, Key, Value: string;
  Idx: integer;
begin
  ClearBuffer;
  FStatusCode := 0;
  FStatusDescription := '';
  FCookies := '';
  FContentLength := -1;
  FContentRead := 0;
  FChunked := False;
  FHeaders.Clear;

  ReplyMsg := ReadLine;
  if UpperCase(Copy(ReplyMsg, 1, 5)) <> 'HTTP/' then
    raise HttpException.CreateRes(@SUnknownProtocol);

  Idx := Pos(' ', ReplyMsg);
  FProtocolVersion.Parse(Trim(Copy(ReplyMsg, 6, Idx - 6)));
  Delete(ReplyMsg, 1, Idx);

  Idx := Pos(' ', ReplyMsg);
  FStatusCode := StrToIntDef(Copy(ReplyMsg, 1, Idx - 1), 0);
  Delete(ReplyMsg, 1, Idx);
  FStatusDescription := ReplyMsg;

  while True do begin
    ReplyMsg := Trim(ReadLine);
    if ReplyMsg = '' then
      Break;

    Key := NthWord(ReplyMsg, ':', 1);
    Value := Trim(Copy(ReplyMsg, Length(Key) + 2, Length(ReplyMsg)));
    FHeaders.Add(Key, Value);

    if AnsiCompareText(Key, Response_Header_SetCookie) = 0 then begin
      if Pos(';', Value) > 0 then
        FCookies := Copy(Value, 1, Pos(';', Value) - 1)
      else
        FCookies := Value;
    end
    else
    if AnsiCompareText(Key, Response_Header_Location) = 0 then begin
      FLocation := Value;
    end
    else
    if AnsiCompareText(Key, Entity_Header_ContentLength) = 0 then begin
      if not FChunked then
        FContentLength := StrToInt64Def(Value, 0);
    end
    else
    if AnsiCompareText(Key, General_Header_TransferEncoding) = 0 then begin
      FChunked := True;
      FContentLength := 0;
    end;
  end;
end;

function TCRHttpWebResponse.GetResponseHeader(const HeaderName: string): string;
var
  Idx: integer;
begin
  Idx := FHeaders.IndexOf(HeaderName);
  if Idx = -1 then
    raise Exception.Create(SHeaderNameNotFound)
  else
    Result := FHeaders.Values[Idx];
end;

procedure TCRHttpWebResponse.ClearBuffer;
begin
  SetLength(FBuffer, BUF_SIZE);
  FReadPos := 0;
  FWritePos := 0;
end;

procedure TCRHttpWebResponse.DefragBuffer;
begin
  if FWritePos = FReadPos then begin
    FReadPos := 0;
    FWritePos := 0;
  end
  else
  if FReadPos >= BUF_SIZE then begin
    Move(FBuffer[FReadPos], FBuffer[0], FWritePos - FReadPos);
    Dec(FWritePos, FReadPos);
    FReadPos := 0;
  end;
end;

function TCRHttpWebResponse.WaitForData(Timeout: integer): boolean;
begin
  Result := (FWritePos > FReadPos) or FChunked;

  if not Result then
    if FContentLength <> -1 then
      Result := FContentLength > FContentRead
    else
      Result := (FTcpConnection <> nil) and (FTcpConnection.Vio <> nil) and FTcpConnection.Vio.WaitForData(0);
end;

function TCRHttpWebResponse.ReadLine: string;
var
  FindPos, TmpPos: integer;
  Count: integer;
  Prev: byte;
  i: integer;
begin
  Result := '';
  if (FTcpConnection = nil) or (FTcpConnection.Vio = nil) then
    Exit;

  Prev := 0;
  TmpPos := FReadPos;
  FindPos := -1;

  repeat
    for i := TmpPos to FWritePos - 1 do begin
      if (Prev = 13) and (FBuffer[i] = 10) then begin
        FindPos := i;
        Break;
      end;
      Prev := FBuffer[i];
    end;

    if FindPos < 0 then begin
      if FWritePos >= Length(FBuffer) then
        SetLength(FBuffer, Length(FBuffer) + BUF_SIZE);

      Count := FTcpConnection.Vio.ReadNoWait(@FBuffer[0], FWritePos, Length(FBuffer) - FWritePos);
      if Count <= 0 then begin
        if FTcpConnection.Vio.LastError <> '' then
          raise SocketException.Create(FTcpConnection.Vio.LastError, FTcpConnection.Vio.LastErrorCode)
        else
          raise HttpException.CreateRes(@SInvalidMessage);
      end;

      TmpPos := FWritePos;
      Inc(FWritePos, Count);
    end;
  until FindPos >= 0;

  Count := FindPos - FReadPos + 1;
  Result := Encoding.Default.GetString(FBuffer, FReadPos, Count - 2{CRLF});
  Inc(FReadPos, Count);
  DefragBuffer;
end;

function TCRHttpWebResponse.ReadChunk(const Buffer: TValueArr; Offset, Count: integer): integer;

  procedure CopyData(var ReadCount: integer);
  begin
    if ReadCount > 0 then begin
      if ReadCount > Count then
        ReadCount := Count;

      if Buffer <> nil then
        Move(FBuffer[FReadPos], Buffer[Offset], ReadCount);
      Inc(FReadPos, ReadCount);
      Inc(Offset, ReadCount);
      Dec(Count, ReadCount);
      DefragBuffer;
    end;
  end;

var
  ReadCount: integer;
begin
  Result := 0;
  if (FTcpConnection = nil) or (FTcpConnection.Vio = nil) then
    Exit;

  if FContentLength <> -1 then begin
    if FContentRead >= FContentLength then
      Exit;
    if Count > FContentLength - FContentRead then
      Count := FContentLength - FContentRead;
  end;

  ReadCount := FWritePos - FReadPos;
  CopyData(ReadCount);
  Result := ReadCount;

  while (Count > 0) and ((Result = 0) or (FContentLength <> -1) or FTcpConnection.Vio.WaitForData(0)) do begin
    if (Buffer = nil) or (Count < (BUF_SIZE shr 1)) then begin
      Assert(FWritePos = 0);
      ReadCount := FTcpConnection.Vio.ReadNoWait(@FBuffer[0], 0, BUF_SIZE);
      if ReadCount <= 0 then
        Break;

      Inc(FWritePos, ReadCount);
      CopyData(ReadCount);
    end
    else begin
      ReadCount := FTcpConnection.Vio.ReadNoWait(Buffer, Offset, Count);
      if ReadCount <= 0 then
        Break;

      Inc(Offset, ReadCount);
      Dec(Count, ReadCount);
    end;
    Inc(Result, ReadCount);
  end;

  Inc(FContentRead, Result);
end;

function TCRHttpWebResponse.InternalRead(const Buffer: TValueArr; Offset, Count: integer): integer;

  procedure ReadHeaders;
  var
    ReplyMsg, Key, Value: string;
  begin
    ReplyMsg := ReadLine;
    while ReplyMsg <> '' do begin
      Key := NthWord(ReplyMsg, ':', 1);
      Value := Trim(Copy(ReplyMsg, Length(Key) + 2, Length(ReplyMsg)));
      FHeaders.Add(Key, Value);
      ReplyMsg := ReadLine;
    end;
  end;

  procedure ReadChunkSize;
  var
    ReplyMsg: string;
    ChunkSize: integer;
  begin
    ReplyMsg := ReadLine;
    ChunkSize := StrToInt('$' + NthWord(ReplyMsg, ';', 1));
    if ChunkSize = 0 then
      FChunked := False
    else
      Inc(FContentLength, ChunkSize);
  end;

var
  Read: integer;
begin
  if FChunked then begin
    Result := 0;

    if Count > 0 then begin
      if FContentRead = FContentLength then begin
        ReadChunkSize;
        if not FChunked then begin
          ReadHeaders;
          Exit;
        end;
      end;

      Read := ReadChunk(Buffer, Offset, Count);
      Inc(Result, Read);
      Dec(Count, Read);

      if (Count > 0) and (FContentRead < FContentLength) then
        raise HttpException.CreateRes(@SInvalidMessageLength);

      if FContentRead = FContentLength then begin /// read CRLF
        if (FWritePos - FReadPos) < 2 then begin
          if (FWritePos + 2) >= Length(FBuffer) then
            SetLength(FBuffer, Length(FBuffer) + BUF_SIZE);
          Read := FTcpConnection.Vio.ReadNoWait(@FBuffer[0], FWritePos, Length(FBuffer) - FWritePos);
          Inc(FWritePos, Read);
          if (FWritePos - FReadPos) < 2 then begin
            FChunked := False;
            raise HttpException.CreateRes(@SInvalidMessage);
          end;
        end;

        if (FBuffer[FReadPos] <> 13) or (FBuffer[FReadPos + 1] <> 10) then begin
          FChunked := False;
          raise HttpException.CreateRes(@SInvalidMessage);
        end;

        Inc(FReadPos, 2);
      end;
    end;
  end
  else
    Result := ReadChunk(Buffer, Offset, Count);
end;

procedure TCRHttpWebResponse.SkipAll;
begin
  InternalRead(nil, 0, $7FFFFFFF);
end;

function TCRHttpWebResponse.GetStatusCode: TCRHttpStatusCode;
begin
  Result := ConvertToStatusCode(FStatusCode);
end;

function TCRHttpWebResponse.GetContentEncoding: string;
begin
  FHeaders.TryGetValue(Entity_Header_ContentEncoding, Result);
end;

function TCRHttpWebResponse.GetContentType: string;
begin
  FHeaders.TryGetValue(Entity_Header_ContentType, Result);
end;

function TCRHttpWebResponse.GetLastModified: TDateTime;
var
  Value: string;
begin
  FHeaders.TryGetValue(Entity_Header_LastModified, Value);
  if Value = '' then
    Result := 0
  else
    Result := HttpStrToDateTime(Value);
end;

function TCRHttpWebResponse.GetServer: string;
begin
  FHeaders.TryGetValue(Response_Header_Server, Result);
end;

class function TCRHttpWebResponse.HttpStrToDateTime(const Value: string): TDateTime;

  function GetMonthByName(const Name: string): word;
  var
    i: integer;
  begin
    Result := 0;
    for i := Low(MonthNames) to High(MonthNames) do
      if AnsiCompareText(Name, MonthNames[i]) = 0 then begin
        Result := i;
        break;
      end;
  end;

var
  Year, Month, Day, Hour, Min, Sec: word;
  LTime: TDateTime;
  p: integer;
begin
  if Copy(Value, Length(Value) - 2, 3) = 'GMT' then begin
    if Value[4] = ',' then begin
      /// 'Mon, 01 Jan 2001 01:01:01 GMT'

      if Length(Value) <> 29 then
        raise EConvertError.CreateRes(@SDateEncodeError);

      Day := (Ord(Value[6]) - Ord('0')) * 10 + (Ord(Value[7]) - Ord('0'));
      Month := GetMonthByName(Copy(Value, 9, 3));

      Year := (Ord(Value[13]) - Ord('0')) * 1000 + (Ord(Value[14]) - Ord('0')) * 100 + (Ord(Value[15]) - Ord('0')) * 10 + (Ord(Value[16]) - Ord('0'));
      Hour := (Ord(Value[18]) - Ord('0')) * 10 + (Ord(Value[19]) - Ord('0'));
      Min := (Ord(Value[21]) - Ord('0')) * 10 + (Ord(Value[22]) - Ord('0'));
      Sec := (Ord(Value[24]) - Ord('0')) * 10 + (Ord(Value[25]) - Ord('0'));
    end
    else begin
      /// 'Monday, 01-Jan-01 01:01:01 GMT'

      p := Pos(',', Value);
      if Length(Value) <> p + 23 then
        raise EConvertError.CreateRes(@SDateEncodeError);

      Inc(p, 2);
      Day := (Ord(Value[p]) - Ord('0')) * 10 + (Ord(Value[p + 1]) - Ord('0'));
      Month := GetMonthByName(Copy(Value, p + 3, 3));

      Year := (Ord(Value[p + 7]) - Ord('0')) * 10 + (Ord(Value[p + 8]) - Ord('0'));
      if Year > 51 then
        Inc(Year, 1900)
      else
        Inc(Year, 2000);
      Hour := (Ord(Value[p + 10]) - Ord('0')) * 10 + (Ord(Value[p + 11]) - Ord('0'));
      Min := (Ord(Value[p + 13]) - Ord('0')) * 10 + (Ord(Value[p + 14]) - Ord('0'));
      Sec := (Ord(Value[p + 16]) - Ord('0')) * 10 + (Ord(Value[p + 17]) - Ord('0'));
    end;
  end
  else begin
    // 'Sun Nov  1 01:01:01 2001'
    if Length(Value) <> 24 then
      raise EConvertError.CreateRes(@SDateEncodeError);

    if Value[9] = ' ' then
      Day := (Ord(Value[10]) - Ord('0'))
    else
      Day := (Ord(Value[9]) - Ord('0')) * 10 + (Ord(Value[10]) - Ord('0'));
    Month := GetMonthByName(Copy(Value, 5, 3));

    Hour := (Ord(Value[12]) - Ord('0')) * 10 + (Ord(Value[13]) - Ord('0'));
    Min := (Ord(Value[15]) - Ord('0')) * 10 + (Ord(Value[16]) - Ord('0'));
    Sec := (Ord(Value[18]) - Ord('0')) * 10 + (Ord(Value[19]) - Ord('0'));
    Year := (Ord(Value[21]) - Ord('0')) * 1000 + (Ord(Value[22]) - Ord('0')) * 100 + (Ord(Value[23]) - Ord('0')) * 10 + (Ord(Value[24]) - Ord('0'));
  end;

  Result := EncodeDate(Year, Month, Day);
  LTime := EncodeTime(Hour, Min, Sec, 0);
  if Result >= 0 then
    Result := Result + LTime
  else
    Result := Result - LTime;
end;

{*******************************************************************************************
Get Nth Word in a string
  InputString: The string on which the Nth Word is to be found
  Delimiter: The seperator for words - normally the space charachter but can be anything else
             for example if you are parsing an URL it can be the '/' charachter
  Number: The Nth word to be found . ie if you want the third Number:=3
  Result: The Nth Word as a string
********************************************************************************************}

function NthWord(const InputString: string; const Delimiter: Char; Number: Integer): string;
var
  i, n: Integer;
  StartPos: Integer;
begin
  if InputString <> '' then begin
    n := 0;
    StartPos := 1;

    for i := 1 to Length(InputString) do begin
      if InputString[i] = Delimiter then begin
        Inc(n);
        if n = Number - 1 then
          StartPos := i + 1
        else
        if n = Number then
          Break;
      end;
    end;

    if (StartPos > 1) or (Number = 1) then
      Result := Copy(InputString, StartPos, i - StartPos)
    else
      Result := '';
  end
  else
    Result := '';
end;

function WordsCount(const InputString: string; const Delimiter: Char): Integer;
var
  i: Integer;
begin
  if Length(InputString) > 0 then
    Result := 1
  else
    Result := 0;

  for i := 1 to Length(InputString) do
    if InputString[i] = Delimiter then
      Inc(Result);
end;

{$IFDEF MSWINDOWS}
{$IFNDEF FPC}
var
  OldDLLProc: TDLLProc;

procedure LibraryProc(Reason: integer);
begin
  if Reason = DLL_PROCESS_DETACH then begin
    PoolManagerList.Free;
    PoolManagerList := nil;
  end;

  if Assigned(OldDLLProc) then
    OldDLLProc(Reason);
end;
{$ENDIF}
{$ENDIF}

initialization
{$IFDEF MSWINDOWS}
{$IFNDEF FPC}
  OldDLLProc := DLLProc;
  DLLProc := @LibraryProc;
{$ENDIF}
{$ENDIF}
  CreateLock := TCriticalSection.Create;
  PoolManagerList := TCRObjectList.Create;

finalization
  ClearPoolManager;
  CreateLock.Free;

end.
