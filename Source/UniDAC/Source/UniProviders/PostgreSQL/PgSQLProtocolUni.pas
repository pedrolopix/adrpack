
//////////////////////////////////////////////////
//  PostgreSQL Data Access Components
//  Copyright © 2008-2020 Devart. All right reserved.
//////////////////////////////////////////////////

{$IFNDEF CLR}

{$I PgDac.inc}
unit PgSQLProtocolUni;

{$ENDIF}

interface

uses
{$IFDEF MSWINDOWS}
  Windows,
{$ENDIF}
  SysUtils, Classes, Types,
{$IFDEF VER12P}
{$IFNDEF NEXTGEN}
  AnsiStrings,
{$ENDIF}
{$ENDIF}
  CRFunctions, CLRClasses,
  CRTypes, CRVio, CRAccess,
{$IFDEF MSWINDOWS}
  CRSspi,
{$ENDIF}
{$IFNDEF UNIDACPRO}
  PgSQLNet, PgCall, PgError;
{$ELSE}
  PgSQLNetUni, PgCallUni, PgErrorUni;
{$ENDIF}

const
 { PostgreSQL protocol messages }

  PG_MSG_ASCIIROW = {$IFDEF NEXTGEN}AnsiChar{$ENDIF}('D');
  PG_MSG_AUTHENTICATION = {$IFDEF NEXTGEN}AnsiChar{$ENDIF}('R');
  PG_MSG_PASSWORD = {$IFDEF NEXTGEN}AnsiChar{$ENDIF}('p');

  //Authentication request types
  PG_MSG_AUTHENTICATION_OK = 0;
  PG_MSG_AUTHENTICATION_KERBEROSV4 = 1;
  PG_MSG_AUTHENTICATION_KERBEROSV5 = 2;
  PG_MSG_AUTHENTICATION_CLEARTEXTPASSWORD = 3;
  PG_MSG_AUTHENTICATION_CRYPTPASSWORD = 4;
  PG_MSG_AUTHENTICATION_MD5PASSWORD = 5;
  PG_MSG_AUTHENTICATION_SCMCREDENTIAL = 6;
  PG_MSG_AUTHENTICATION_SSPI = 9;
  PG_MSG_AUTHENTICATION_SCRAM = 10;

  PG_MSG_BACKENDKEYDATA = {$IFDEF NEXTGEN}AnsiChar{$ENDIF}('K');
  PG_MSG_BINARYROW = {$IFDEF NEXTGEN}AnsiChar{$ENDIF}('B');

  PG_MSG_COMPLETED_RESPONSE = {$IFDEF NEXTGEN}AnsiChar{$ENDIF}('C');
  PG_MSG_CURSOR_RESPONSE = {$IFDEF NEXTGEN}AnsiChar{$ENDIF}('P');
  PG_MSG_EMPTY_QUERY_RESPONSE = {$IFDEF NEXTGEN}AnsiChar{$ENDIF}('I');
  PG_MSG_ERROR_RESPONSE = {$IFDEF NEXTGEN}AnsiChar{$ENDIF}('E');
  PG_MSG_FUNCTION_CALL = {$IFDEF NEXTGEN}AnsiChar{$ENDIF}('F');
  PG_MSG_FUNCTION_RESULT_RESPONSE = {$IFDEF NEXTGEN}AnsiChar{$ENDIF}('V');

  PG_MSG_FUNCTION_RESULT_NONEMPTY_RESPONSE = {$IFDEF NEXTGEN}AnsiChar{$ENDIF}('G');
  PG_MSG_FUNCTION_RESULT_VOID_RESPONSE = {$IFDEF NEXTGEN}AnsiChar{$ENDIF}('0');
  PG_MSG_NOTICE_RESPONSE = {$IFDEF NEXTGEN}AnsiChar{$ENDIF}('N');
  PG_MSG_NOTIFICATION_RESPONSE = {$IFDEF NEXTGEN}AnsiChar{$ENDIF}('A');

  PG_MSG_QUERY = {$IFDEF NEXTGEN}AnsiChar{$ENDIF}('Q');
  PG_MSG_READY_FOR_QUERY = {$IFDEF NEXTGEN}AnsiChar{$ENDIF}('Z');
  PG_MSG_ROW_DESCRIPTION = {$IFDEF NEXTGEN}AnsiChar{$ENDIF}('T');
  PG_MSG_TERMINATE = {$IFDEF NEXTGEN}AnsiChar{$ENDIF}('X');

  PG_MSG_COPY_DATA = {$IFDEF NEXTGEN}AnsiChar{$ENDIF}('d');
  PG_MSG_COPY_DONE = {$IFDEF NEXTGEN}AnsiChar{$ENDIF}('c');
  PG_MSG_COPY_FAIL = {$IFDEF NEXTGEN}AnsiChar{$ENDIF}('f');
  PG_MSG_COPYIN_RESPONSE = {$IFDEF NEXTGEN}AnsiChar{$ENDIF}('G');
  PG_MSG_COPYOUT_RESPONSE = {$IFDEF NEXTGEN}AnsiChar{$ENDIF}('H');

  PG_MSG_FUNCTION_RESULT = {$IFDEF NEXTGEN}AnsiChar{$ENDIF}('V');

  // Protocol 3.0 only
  PG_MSG_PARAMETER_STATUS = {$IFDEF NEXTGEN}AnsiChar{$ENDIF}('S');
  PG_MSG_PARSE_COMPLETE = {$IFDEF NEXTGEN}AnsiChar{$ENDIF}('1');
  PG_MSG_BIND_COMPLETE = {$IFDEF NEXTGEN}AnsiChar{$ENDIF}('2');
  PG_MSG_CLOSE_COMPLETE = {$IFDEF NEXTGEN}AnsiChar{$ENDIF}('3');
  PG_MSG_PARAMETER_DESCRIPTION = {$IFDEF NEXTGEN}AnsiChar{$ENDIF}('t');
  PG_MSG_PORTAL_SUSPENDED = {$IFDEF NEXTGEN}AnsiChar{$ENDIF}('s');
  PG_MSG_NODATA = {$IFDEF NEXTGEN}AnsiChar{$ENDIF}('n');

  PG_SSL_REQUEST_CODE = 80877103;
  PG_MSG_SSL_RESPONSE_OK = {$IFDEF NEXTGEN}AnsiChar{$ENDIF}('S');

  PG_SSPI_REQUEST_CODE = $70;
  PG_MSG_SSPI_CONTINUE = {$IFDEF NEXTGEN}AnsiChar{$ENDIF}('R');

  PG_MSG_SCRAM_CONTINUE = {$IFDEF NEXTGEN}AnsiChar{$ENDIF}('R');

  PG_COMMAND_HOLD = {$IFDEF NEXTGEN}AnsiChar{$ENDIF}('H');
  PG_COMMAND_SYNC = {$IFDEF NEXTGEN}AnsiChar{$ENDIF}('S');
  PG_COMMAND_CLOSE = {$IFDEF NEXTGEN}AnsiChar{$ENDIF}('C');
  PG_COMMAND_PARSE = {$IFDEF NEXTGEN}AnsiChar{$ENDIF}('P');
  PG_COMMAND_DESCRIBE = {$IFDEF NEXTGEN}AnsiChar{$ENDIF}('D');
  PG_COMMAND_BIND = {$IFDEF NEXTGEN}AnsiChar{$ENDIF}('B');
  PG_COMMAND_EXECUTE = {$IFDEF NEXTGEN}AnsiChar{$ENDIF}('E');
  PG_COMMAND_PORTAL = {$IFDEF NEXTGEN}AnsiChar{$ENDIF}('P');
  PG_COMMAND_STATEMENT = {$IFDEF NEXTGEN}AnsiChar{$ENDIF}('S');

  PG_ERROR_FIELD_SEVERITY = {$IFDEF NEXTGEN}AnsiChar{$ENDIF}('S');
  PG_ERROR_FIELD_CODE = {$IFDEF NEXTGEN}AnsiChar{$ENDIF}('C');
  PG_ERROR_FIELD_MESSAGE = {$IFDEF NEXTGEN}AnsiChar{$ENDIF}('M');
  PG_ERROR_FIELD_DETAILS = {$IFDEF NEXTGEN}AnsiChar{$ENDIF}('D');
  PG_ERROR_FIELD_HINT = {$IFDEF NEXTGEN}AnsiChar{$ENDIF}('H');
  PG_ERROR_FIELD_POSITION = {$IFDEF NEXTGEN}AnsiChar{$ENDIF}('P');
  PG_ERROR_FIELD_LINE = {$IFDEF NEXTGEN}AnsiChar{$ENDIF}('L');
  PG_ERROR_FIELD_WHERE = {$IFDEF NEXTGEN}AnsiChar{$ENDIF}('W');
  PG_ERROR_FIELD_FILE = {$IFDEF NEXTGEN}AnsiChar{$ENDIF}('F');
  PG_ERROR_FIELD_ROUTINE = {$IFDEF NEXTGEN}AnsiChar{$ENDIF}('R');

type
  TPgSQLProtocol = class;
  TPgSQLProtocolClass = class of TPgSQLProtocol;

  TPgProtocolState = (psNone, psError, psAuthenticating, psAuthenticated, psBackendParemeters, psIsReadyForQuery,
    psStmtPreparing, psStmtBinding, psStmtExecuting, psStmtFetching, psFunctionExecuting, psFunctionExecuted,
    psCopyIn);

  TPgProtocolNoticeEvent = procedure(Errors: TPgErrors) of object;
  TPgProtocolNotificationEvent = procedure(const Name: string; const PID: integer; const PayLoad: string) of object;

  TBindParamProc = procedure(Dest: TPgSQLNet; ParamNo: integer; const ItemDesc: TPgSQLItemDesc) of object;
  TFetchFieldProc = procedure(Source: TPgSQLNet; Size: integer; FetchBlock: IntPtr; RowNo, FieldNo: integer) of object;


{ TPgSQLStatement }

  TPgSQLStatement = class
  private
    FSimpleQueryExecute: boolean;

    FStatementID: string;

    FStmtType: string;

    FLastInsertOID: Int64;
    FRowsAffected: integer;

    FFetchAll: boolean;
    FFetchSize: integer;
    FPrepared: boolean;
    FWithHold: boolean;
    FNoData: boolean;

    FParamsCount: Integer;
    FParams: TPgSQLItemDescs;

    FFieldsCount: Integer;
    FFields: TPgSQLItemDescs;
    FFieldNulls: TBytes;
  public
    constructor Create;
    destructor Destroy; override;

    property FetchAll: boolean read FFetchAll write FFetchAll;
    property FetchRows: Integer read FFetchSize write FFetchSize;
    property Prepared: boolean read FPrepared write FPrepared;
    property WithHold: boolean read FWithHold write FWithHold;
  end;

  PPgSQLStatement = IntPtr;

{ TPgSQLResultSet }   

  TPgSQLResultSet = class
  private
    FProtocol: TPgSQLProtocol;

    FValues: TStrings;
    FRecordsCount: integer;
    FFieldsCount: integer;

    procedure FetchFieldProc(Source: TPgSQLNet; Size: integer; FetchBlock: IntPtr;
      Row, FieldNo: integer);
    function GetValue(FieldNo, RecordNo: integer): string;
  public
    constructor Create(Protocol: TPgSQLProtocol);
    destructor Destroy; override;

    procedure Open(const SQL: string);

    property RecordsCount: integer read FRecordsCount;
    property Value[FieldNo, RecordNo: integer]: string read GetValue;
  end;

{ TPgSQLLargeObjectsAPI }  

  TPgSQLLargeObjectsAPI = class
    lo_creat: OID;
    lo_create: OID;
    lo_open: OID;
    lo_write: OID;
    lo_read: OID;
    lo_lseek: OID;
    lo_tell: OID;
    lo_close: OID;
    lo_unlink: OID;
  end;

  TPgSQLFuncDataType = (fdtInteger, fdtBuffer);

  TPgSQLFuncParam = record
    IsNull: boolean;
    Size: integer;
    case DataType: TPgSQLFuncDataType of
      fdtInteger: (VInteger: integer);
      fdtBuffer: (VPointer: IntPtr);
  end;

{$HPPEMIT 'struct TPgSQLFuncParam;'}

  TPgSQLFuncParams = array of TPgSQLFuncParam;

  _TSSLMode = (_smDisable, _smRequire, _smPrefer, _smAllow, _smVerifyCA, _smVerifyFull);

{ TPgSQLProtocol }   

  TPgSQLProtocol = class
  private
    FServer: string;
    FPort: integer;
    FConnectionTimeout: integer;
    FKey: Integer;
    FProcessID: Integer;
    FServerDefaults: TStrings;

    FServerVersionFull: string;
    FServerVersion: string;
    FMajorServerVersion: integer;
    FMinorServerVersion: integer;
    FIsRedshiftServer: boolean;

    FStmtCounter: Int64;
    FOnNotice: TPgProtocolNoticeEvent;
    FOnNotification: TPgProtocolNotificationEvent;
    FLargeObjectsAPI: TPgSQLLargeObjectsAPI;
    FTerminated: boolean;
    FIPVersion: TIPVersion;
    FMessagesCharset: string;

    procedure CheckLargeObjectsAPI;
  protected
    FNet: TPgSQLNet;
    FProtocolState: TPgProtocolState;
    FActiveStmt: TPgSQLStatement;
    FHasMoreResultSets: boolean;
    FActiveError: EPgError;
    FActiveNotices: TPgErrors;
    FImmediateNotices: boolean;

    {$IFDEF AUTOREFCOUNT}[weak]{$ENDIF}
    FIOHandler: TCRIOHandler;
    {$IFDEF AUTOREFCOUNT}[weak]{$ENDIF}
    FHttpOptions: THttpOptions;
    {$IFDEF AUTOREFCOUNT}[weak]{$ENDIF}
    FProxyOptions: TProxyOptions;
    {$IFDEF AUTOREFCOUNT}[weak]{$ENDIF}
    FSSLOptions: TSSLOptions;
    {$IFDEF AUTOREFCOUNT}[weak]{$ENDIF}
    FSSHOptions: TSSHOptions;
    FSSLMode: _TSSLMode;

    function CreateVio(): TCRVio;
    procedure TryToInitiateSSL(Net: TPgSQLNet);
    procedure SetProtocolState(Value: TPgProtocolState; ActiveStmt: TPgSQLStatement = nil);

    function GenerateStmtID: string;
    function GenerateFetchCall(const Cursor: string; FetchAll: boolean; FetchSize: Integer): string;

    // server requesting functions
    procedure PutMsgStart(MsgType: AnsiChar); virtual;
    procedure PutMsgEnd; virtual;
    procedure Flush; virtual;

    // server response processing functions
    function ProcessMessage(Response: AnsiChar): Boolean; virtual;
    function GetSize: integer; virtual; abstract;

    // error control
    procedure RaiseError(E: EPgError); overload;
    procedure RaiseError(const Msg: string); overload;
    function ReadError(IsError: Boolean; DisableUnicode: Boolean = False): EPgError; virtual; abstract;

    // connection control functions
    procedure StartConnection(const NeedSSL: boolean; const Database, UserName, ApplicationName: string);
    procedure SendStartUpMsg(const Database, UserName, ApplicationName: string); virtual; abstract;
    procedure Authenticate(const UserName, Password: string);
    procedure AuthenticateClearText(const Password: string); virtual; abstract;
    procedure AuthenticateCrypt(const Password: string); virtual; abstract;
    function CalMD5PasswordHash(const UserName, Password: string; const Salt: TBytes): TBytes;
    procedure AuthenticateMD5(const UserName, Password: string); virtual; abstract;
    procedure AuthenticateScram(const Mechanizm, UserName, Password: string); virtual; abstract;
  {$IFDEF MSWINDOWS}
    procedure AuthenticateSSPI; virtual; abstract;
  {$ENDIF}

    // server parameters
    procedure RequestServerVersion;

    // command execution functions
    procedure InternalExecuteStmt(Stmt: TPgSQLStatement; const SQL: string; ProcessResponse: boolean = True);
    procedure ReadColDescs; virtual; abstract;
    procedure ReadNotifications; virtual; abstract;
    procedure FetchRow(Stmt: TPgSQLStatement; RowNo: integer; FetchBlock: IntPtr;
      FetchFieldProc: TFetchFieldProc); virtual; abstract;
    procedure ReadCompleteStatus; virtual;

  public
    constructor Create; virtual;
    destructor Destroy; override;

    // connection constrol functions
    procedure SetSSLOptions(const SSLMode: _TSSLMode; IOHandler: TCRIOHandler;
      HttpOptions: THttpOptions; ProxyOptions: TProxyOptions;
      SSLOptions: TSSLOptions);
    procedure Connect(const Server: string; Port, ConnectionTimeout: integer;
      const Database, UserName, Password, ApplicationName: string; IPVersion: TIPVersion = ivIPv4);
    procedure Disconnect;
    function GetBackendPID: integer;
    procedure SetImmediateNotices(const Value: boolean);
    procedure ProcessMessageQueue(RequiredResponse: AnsiChar = {$IFNDEF NEXTGEN}#0{$ELSE}0{$ENDIF}; WhileEqual: Boolean = False; Wait: boolean = False);
    procedure TerminateMessageLoop;

    // command execution functions
    procedure CloseStmt(Stmt: TPgSQLStatement); virtual;
    // simple query execution protocol
    procedure ExecuteStmt(Stmt: TPgSQLStatement; const SQL: string; ParsedSQLType: TParsedSQLType); virtual;
    // binary query execution protocol
    procedure PrepareStmt(Stmt: TPgSQLStatement; const SQL: string;
      ParsedSQLType: TParsedSQLType; const ParamTypes: TIntegerDynArray); virtual;
    procedure UnPrepareStmt(Stmt: TPgSQLStatement); virtual;
    procedure DescribeParams(Stmt: TPgSQLStatement; var Params: TPgSQLItemDescs);
    procedure BindPreparedStmt(Stmt: TPgSQLStatement; BindParamProc: TBindParamProc); virtual;
    procedure ExecutePreparedStmt(Stmt: TPgSQLStatement); virtual;
    procedure BindExecutePreparedStmt(Stmt: TPgSQLStatement; BindParamProc: TBindParamProc); virtual;

    procedure RequestCancel;
    procedure Ping(ProcessResponse: boolean = True); virtual; abstract;

    procedure DescribeFields(Stmt: TPgSQLStatement; var Fields: TPgSQLItemDescs);
    function FetchStmt(Stmt: TPgSQLStatement; Rows: integer; FetchBlock: IntPtr;
      FetchFieldProc: TFetchFieldProc): integer; virtual;

    function LastInsertOID(Stmt: TPgSQLStatement): Int64;
    function GetRowsAffected(Stmt: TPgSQLStatement): integer;
    procedure SetRowsAffected(Stmt: TPgSQLStatement; Value: integer);
    function StatementType(Stmt: TPgSQLStatement): string;
    function RowsReturn(Stmt: TPgSQLStatement): boolean;
    function NoData(Stmt: TPgSQLStatement): boolean;
    function HasMoreResultSets: boolean;
    function IsVoidFunc(Stmt: TPgSQLStatement): boolean;
    function GetServerParameter(const Name: string): string;

    // server function call
    procedure CallServerFunc(FuncOID: OID; InParams: TPgSQLFuncParams;
      var OutParam: TPgSQLFuncParam); virtual; abstract;
    procedure CallServerFuncInt(FuncOID: OID; InParams: array of integer;
      var OutParam: integer);

    // large objects protocol
    function lo_create(Mode: integer): OID;
    function lo_open(ObjOID: OID; Mode: integer): integer;
    function lo_write(ObjHandle: integer; Buffer: IntPtr; Count: integer): integer;
    function lo_read(ObjHandle: integer; Buffer: IntPtr; Count: integer): integer;
    function lo_lseek(ObjHandle: integer; Offset: integer; Origin: integer): integer;
    function lo_tell(ObjHandle: integer): integer;
    function lo_close(ObjHandle: integer): integer;
    function lo_unlink(ObjOID: OID): integer;

    // COPY command support
    procedure BeginCopyDataBlock(out Net: TPgSQLNet); virtual;
    procedure EndCopyDataBlock; virtual;
    procedure PutCopyEnd; virtual;

    procedure SetTimeout(Value: integer);
    procedure SetUseUnicode(Value: boolean);

    property Net: TPgSQLNet read FNet;
    property ProtocolState: TPgProtocolState read FProtocolState;
    property ServerVersionFull: string read FServerVersionFull;
    property ServerVersion: string read FServerVersion;
    property MajorServerVersion: integer read FMajorServerVersion;
    property MinorServerVersion: integer read FMinorServerVersion;
    property MessagesCharset: string read FMessagesCharset write FMessagesCharset;
    property IsRedshiftServer: boolean read FIsRedshiftServer;
    property OnNotice: TPgProtocolNoticeEvent read FOnNotice write FOnNotice;
    property OnNotification: TPgProtocolNotificationEvent read FOnNotification write FOnNotification;
  end;

  TPgSQLProtocol20 = class(TPgSQLProtocol)
  protected
    function ProcessMessage(Response: AnsiChar): Boolean; override;
    function GetSize: integer; override;

    procedure SendStartUpMsg(const Database, UserName, ApplicationName: string); override;
    procedure AuthenticateClearText(const Password: string); override;
    procedure AuthenticateCrypt(const Password: string); override;
    procedure AuthenticateMD5(const UserName, Password: string); override;
    procedure AuthenticateScram(const Mechanizm, UserName, Password: string); override;
  {$IFDEF MSWINDOWS}
    procedure AuthenticateSSPI; override;
  {$ENDIF}

    function ReadError(IsError: Boolean; DisableUnicode: Boolean = False): EPgError; override;

    procedure ReadColDescs; override;
    procedure ReadNotifications; override;
    procedure FetchRow(Stmt: TPgSQLStatement; RowNo: integer; FetchBlock: IntPtr;
      FetchFieldProc: TFetchFieldProc); override;
  public
    procedure CallServerFunc(FuncOID: OID; InParams: TPgSQLFuncParams;
      var OutParam: TPgSQLFuncParam); override;

    procedure Ping(ProcessResponse: boolean = True); override;

    // COPY command support
    procedure EndCopyDataBlock; override;
    procedure PutCopyEnd; override;
  end;

  TPgSQLProtocol30 = class(TPgSQLProtocol)
  private
    FtxnStatus: AnsiChar;
  {$IFDEF MSWINDOWS}
    FNTLMAuth: TCRNTLMAuth;
  {$ENDIF}

    function GetPortalName(const StmtID: string): string;
    function GetStatementName(const StmtID: string): string;

    procedure ParseCommand(const StatementID: string; const SQL: string; const ParamTypes: TIntegerDynArray);
    procedure DescribeCommand(const StatementID: string);
    procedure BindCommand(const StatementID: string; Fields: TPgSQLItemDescs; Params: TPgSQLItemDescs; ParamsCount: Integer; BindParamProc: TBindParamProc);
    procedure ExecuteCommand(const StatementID: string; FetchSize: integer);

    procedure ClosePortalCommand(const StatementID: string);
    procedure CloseStatementCommand(const StatementID: string);

    procedure HoldCommand;
    procedure SyncCommand;
  protected
    procedure PutMsgStart(MsgType: AnsiChar); override;
    procedure PutMsgEnd; override;
    function ProcessMessage(Response: AnsiChar): Boolean; override;
    function GetSize: integer; override;

    function ReadError(IsError: Boolean; DisableUnicode: Boolean = False): EPgError; override;

    procedure SendStartUpMsg(const Database, Username, ApplicationName: string); override;
    procedure AuthenticateClearText(const Password: string); override;
    procedure AuthenticateCrypt(const Password: string); override;
    procedure AuthenticateMD5(const UserName, Password: string); override;
    function CalcSHA256Hash(const Data: TBytes): TBytes;
    function CalcHMAC(const Key, Msg: TBytes): TBytes;
    function CalcPBKDF2(const Password, Salt: TBytes; Iterations, KeyLength: Cardinal): TBytes;
    procedure AuthenticateScram(const Mechanizm, UserName, Password: string); override;
  {$IFDEF MSWINDOWS}
    procedure AuthenticateSSPI; override;
  {$ENDIF}

    procedure ReadParamDescs;
    procedure ReadColDescs; override;
    procedure ReadNotifications; override;
    procedure FetchRow(Stmt: TPgSQLStatement; RowNo: integer; FetchBlock: IntPtr;
      FetchFieldProc: TFetchFieldProc); override;
    procedure ReadCopyInResponse;

    procedure Hold;
    procedure Sync;

  public
    constructor Create; override;
    destructor Destroy; override;

    procedure CloseStmt(Stmt: TPgSQLStatement); override;

    procedure PrepareStmt(Stmt: TPgSQLStatement; const SQL: string;
      ParsedSQLType: TParsedSQLType; const ParamTypes: TIntegerDynArray); override;
    procedure UnPrepareStmt(Stmt: TPgSQLStatement); override;
    procedure BindPreparedStmt(Stmt: TPgSQLStatement; BindParamProc: TBindParamProc); override;
    procedure ExecutePreparedStmt(Stmt: TPgSQLStatement); override;
    procedure BindExecutePreparedStmt(Stmt: TPgSQLStatement; BindParamProc: TBindParamProc); override;

    procedure Ping(ProcessResponse: boolean = True); override;

    procedure CallServerFunc(FuncOID: OID; InParams: TPgSQLFuncParams;
      var OutParam: TPgSQLFuncParam); override;

    // COPY command support
    procedure BeginCopyDataBlock(out Net: TPgSQLNet); override;
    procedure EndCopyDataBlock; override;
    procedure PutCopyEnd; override;
  end;

  BytesBuilder = class
  protected
    FBuffer: TBytes;
    FActualLength: Integer;

    procedure SetActualLength(Value: Integer);
  public
    constructor Create(Capacity: Integer);
    procedure Append(Value: TBytes); overload;
    procedure Append(Value: byte); overload;
    function ToBytes: TBytes;

    property Length: Integer read FActualLength write SetActualLength;
  end;

const
  _PgSSLModeNames: array[_TSSLMode] of string = ('smDisable', 'smRequire', 'smPrefer', 'smAllow',
    'smVerifyCA', 'smVerifyFull');

{$IFDEF MSWINDOWS}
function DetectEncoding: string;
{$ENDIF}

implementation

uses
  Variants,
{$IFDEF HAVE_OPENSSL}
  CRVioTcpSSL,
{$ENDIF}
{$IFNDEF LITE}
  CRVioHttp, CRHttp,
{$ENDIF}
  CRVioSocket, CRVioTcp, DAConsts,
  CRHash, CRBase64,
{$IFNDEF UNIDACPRO}
  PgConsts, PgCrypt;
{$ELSE}
  PgConstsUni, PgCryptUni;
{$ENDIF}

{$IFDEF MSWINDOWS}
function DetectEncoding: string;
var
  cp: word;
begin
  cp := GetACP;
  case cp of
    PG_WIN866: Result := 'WIN866';
    PG_WIN874: Result := 'WIN874';
    PG_GBK: Result := 'GBK';
    PG_UHC: Result := 'UHC';
    PG_BIG5: Result := 'BIG5';
    PG_JOHAB: Result := 'JOHAB';
    PG_WIN1250: Result := 'WIN1250';
    PG_WIN1251: Result := 'WIN1251';
    PG_WIN1252: Result := 'WIN1252';
    PG_WIN1253: Result := 'WIN1253';
    PG_WIN1254: Result := 'WIN1254';
    PG_WIN1255: Result := 'WIN1255';
    PG_WIN1256: Result := 'WIN1256';
    PG_WIN1257: Result := 'WIN1257';
    PG_WIN1258: Result := 'WIN1258';
    PG_KOI8R: Result := 'KOI8R';
    PG_KOI8U: Result := 'KOI8U';
    PG_ISO_8859_5: Result := 'ISO_8859_5';
    PG_ISO_8859_6: Result := 'ISO_8859_6';
    PG_ISO_8859_7: Result := 'ISO_8859_7';
    PG_ISO_8859_8: Result := 'ISO_8859_8';
    PG_LATIN1: Result := 'LATIN1';
    PG_LATIN2: Result := 'LATIN2';
    PG_LATIN3: Result := 'LATIN3';
    PG_LATIN4: Result := 'LATIN4';
    PG_LATIN5: Result := 'LATIN5';
    PG_LATIN6: Result := 'LATIN6';
    PG_LATIN7: Result := 'LATIN7';
    PG_LATIN8: Result := 'LATIN8';
    PG_LATIN9: Result := 'LATIN9';
    PG_GB18030: Result := 'GB18030';
    PG_SJIS: Result := 'SJIS';
    PG_EUC_JIS_2004, 50220, 50221, 50222: Result := 'EUC_JIS_2004';
    PG_EUC_JP: Result := 'EUC_JP';
    PG_EUC_CN: Result := 'EUC_CN';
    PG_EUC_KR: Result := 'EUC_KR';
    PG_EUC_TW: Result := 'EUC_TW';
    PG_UTF8: Result := 'UTF8';
  else
    Result := '';
  end;
end;
{$ENDIF}

function StringToSeverity(const Str: string): TPgSeverity;
begin
  if Str = 'ERROR' then
    Result := {$IFDEF UNIDACPRO}PgErrorUni{$ELSE}PgError{$ENDIF}.sError
  else
  if Str = 'FATAL' then
    Result := sFatal
  else
  if Str = 'PANIC' then
    Result := sPanic
  else
  if Str = 'WARNING' then
    Result := sWarning
  else
  if Str = 'NOTICE' then
    Result := sNotice
  else
  if Str = 'DEBUG' then
    Result := sDebug
  else
  if Str = 'INFO' then
    Result := sInfo
  else
  if Str = 'LOG' then
    Result := sLog
  else
    Result := {$IFDEF UNIDACPRO}PgErrorUni{$ELSE}PgError{$ENDIF}.sUnknown;
end;

function ErrorCodeToSeverity(const Str: string): TPgSeverity;
begin
  if Str = '28000' then
    Result := sFatal
  else
    Result := {$IFDEF UNIDACPRO}PgErrorUni{$ELSE}PgError{$ENDIF}.sUnknown;
end;

procedure SplitErrorMsg(var Msg: string; var Severity: TPgSeverity);
var
  Idx: integer;
  StrSev: string;
begin
  Idx := Pos(':', Msg);
  if Idx > 0 then begin
    StrSev := Trim(Copy(Msg, 1, Idx - 1));
    Msg := Trim(Copy(Msg, Idx + 1, Length(Msg) - Idx));
    Severity := StringToSeverity(StrSev);
  end
  else begin
    Msg := Trim(Msg);
    Severity := {$IFDEF UNIDACPRO}PgErrorUni{$ELSE}PgError{$ENDIF}.sError;
  end;
end;

{ TPgSQLStatement }

constructor TPgSQLStatement.Create;
begin
  inherited;

  FNoData := True;
  FFetchAll := True;
  FPrepared := False; 
end;

destructor TPgSQLStatement.Destroy;
begin
  inherited;
end;

{ TPgSQLResultSet }

constructor TPgSQLResultSet.Create(Protocol: TPgSQLProtocol);
begin
  inherited Create;

  FProtocol := Protocol;
  FValues := TStringList.Create;
end;

destructor TPgSQLResultSet.Destroy;
begin
  FValues.Free;

  inherited;
end;

procedure TPgSQLResultSet.FetchFieldProc(Source: TPgSQLNet; Size: integer;
  FetchBlock: IntPtr; Row, FieldNo: integer);
begin
  if Size = 0 then
    FValues.Add('')
  else
    FValues.Add(Source.ReadString(Size));
end;

function TPgSQLResultSet.GetValue(FieldNo, RecordNo: integer): string;
begin
  Result := FValues[RecordNo * FFieldsCount + FieldNo];
end;

procedure TPgSQLResultSet.Open(const SQL: string);
var
  Stmt: TPgSQLStatement;
begin
  FValues.Clear;
  FRecordsCount := 0;

  Stmt := TPgSQLStatement.Create;
  try
    FProtocol.InternalExecuteStmt(Stmt, SQL);

    FFieldsCount := Stmt.FFieldsCount;

    while not FProtocol.NoData(Stmt) do begin
      FValues.Capacity := FValues.Capacity + 25;
      Inc(FRecordsCount, FProtocol.FetchStmt(Stmt, 25, nil, FetchFieldProc));
    end;
  finally
    FProtocol.CloseStmt(Stmt);
    Stmt.Free;
  end;
end;
  
{ TPgSQLProtocol }

constructor TPgSQLProtocol.Create;
begin
  inherited Create;

  FNet := TPgSQLNet.Create;
  FServerDefaults := TStringList.Create;
end;

destructor TPgSQLProtocol.Destroy;
begin
  FNet.Free;
  FServerDefaults.Free;
  FLargeObjectsAPI.Free;

  inherited;
end;

procedure TPgSQLProtocol.SetSSLOptions(const SSLMode: _TSSLMode; IOHandler: TCRIOHandler;
  HttpOptions: THttpOptions; ProxyOptions: TProxyOptions;
  SSLOptions: TSSLOptions);
begin
  FSSLMode := SSLMode;
  FIOHandler := IOHandler;

  FHttpOptions := HttpOptions;
  FProxyOptions := ProxyOptions;
  FSSLOptions := SSLOptions;
end;

procedure TPgSQLProtocol.Connect(const Server: string; Port, ConnectionTimeout: integer;
  const Database, UserName, Password, ApplicationName: string; IPVersion: TIPVersion);
var
  useSSL: boolean;
  appName, Msg: string;
begin
  FServer := Server;
  FPort := Port;
  FConnectionTimeout := ConnectionTimeout;
  FIPVersion := IPVersion;

  useSSL := False;
  appName := ApplicationName;

  while True do begin
    StartConnection(useSSL, Database, UserName, appName);

    try
      Authenticate(UserName, Password);
    except
      on E: Exception do begin
        if (not useSSL) and
          (FSSLMode = _smAllow) and 
          (not(E is EPgError) or ((E is EPgError) and (EPgError(E).Severity = sFatal)))
        then begin
          // repeat connection with SSL
          useSSL := True;
          continue;
        end
        else if E.Message <> '' then
          raise
        else begin
          Msg := SServerClosedTheConnection;
          if Database = '' then
            Msg := Msg + '. ' + STryToSpecifyDatabase;
          if (E is EPgError) then
            raise EPgError.Create(sFatal, StrToInt(EPgError(E).ErrorCode), Msg)
          else
            raise Exception.Create(Msg);
        end;
      end;
    end;

    if FProtocolState <> psAuthenticated then
      Exit;

    // Get backend cancel key data and server parameters
    try
      ProcessMessageQueue(PG_MSG_BACKENDKEYDATA, False);
    except
      on E: EPgError do begin
        if (EPgError(E).Severity = sFatal) and
           (EPgError(E).ErrorCode = '42704')
        then begin
          // repeat connection without ApplicationName
          // PostgreSQL before ver 9.0 doesn't support ApplicationName
          appName := '';
          continue;
        end
        else begin
          if FActiveError <> nil then
            raise EPgError.Create(FActiveError.Severity, FActiveError.Message)
          else
            raise;
        end;
      end
    end;

    // Check whether server is ready for query
    // if not this method throws exception
    ProcessMessageQueue(PG_MSG_NOTICE_RESPONSE, True);

    break;
  end;

  RequestServerVersion;
end;

procedure TPgSQLProtocol.Disconnect;
begin
  FNet.WriteAnsiChar(PG_MSG_TERMINATE);
  FNet.WriteInt32(4);
  try
    Flush;
  except
    on EPgError do ;
  end;
  FNet.Vio := nil;

end;

function TPgSQLProtocol.GetBackendPID: integer;
begin
  Result := FProcessID;
end;

procedure TPgSQLProtocol.SetImmediateNotices(const Value: boolean);
begin
  FImmediateNotices := Value;
end;

procedure TPgSQLProtocol.CloseStmt(Stmt: TPgSQLStatement);
var
  ClStmt: TPgSQLStatement;
begin
  try
    if Stmt.FStatementID <> '' then begin
      ClStmt := TPgSQLStatement.Create;
      try
        InternalExecuteStmt(ClStmt, 'CLOSE ' + Stmt.FStatementID);
      finally
        ClStmt.Free;
      end;
    end;
  except
  end;
end;

procedure TPgSQLProtocol.ExecuteStmt(Stmt: TPgSQLStatement; const SQL: string;
  ParsedSQLType: TParsedSQLType);
var
  FinalSQL: string;
begin
  FinalSQL := '';

  Stmt.FStatementID := '';
  
  if (ParsedSQLType = qtCursor) then
    Stmt.FStatementID := SQL
  else if (ParsedSQLType = qtSelect) and (not Stmt.FFetchAll) then begin
    Stmt.FStatementID := GenerateStmtID;
    FinalSQL := 'DECLARE ' + Stmt.FStatementID + ' CURSOR ';
    if Stmt.FWithHold then
      FinalSQL := FinalSQL + 'WITH HOLD ';
    FinalSQL := FinalSQL + 'FOR ' + SQL + #13#10';';
  end;

  if Stmt.FStatementID <> '' then
    FinalSQL := FinalSQL + GenerateFetchCall(Stmt.FStatementID, Stmt.FFetchAll, Stmt.FFetchSize)
  else
    FinalSQL := SQL;

  InternalExecuteStmt(Stmt, FinalSQL);
end;

procedure TPgSQLProtocol.PrepareStmt(Stmt: TPgSQLStatement; const SQL: string;
  ParsedSQLType: TParsedSQLType; const ParamTypes: TIntegerDynArray);
begin
  Assert(False, 'Supported in 3.0 protocol only');
end;

procedure TPgSQLProtocol.UnPrepareStmt(Stmt: TPgSQLStatement);
begin
  Assert(False, 'Supported in 3.0 protocol only');
end;

procedure TPgSQLProtocol.DescribeParams(Stmt: TPgSQLStatement; var Params: TPgSQLItemDescs);
begin
  Assert(Stmt <> nil);
  Params := Stmt.FParams;
end;

procedure TPgSQLProtocol.BindPreparedStmt(Stmt: TPgSQLStatement; BindParamProc: TBindParamProc);
begin
  Assert(False, 'Supported in 3.0 protocol only');
end;

procedure TPgSQLProtocol.ExecutePreparedStmt(Stmt: TPgSQLStatement);
begin
  Assert(False, 'Supported in 3.0 protocol only');
end;

procedure TPgSQLProtocol.BindExecutePreparedStmt(Stmt: TPgSQLStatement; BindParamProc: TBindParamProc);
begin
  Assert(False, 'Supported in 3.0 protocol only');
end;

procedure TPgSQLProtocol.RequestCancel;
const
  CANCEL_REQUEST_CODE = 1234 shl 16 or 5678;
var
  Net: TPgSQLNet;
begin
  Net := TPgSQLNet.Create;
  try
    Net.Vio := CreateVio;
    if (FSSLMode in [_smRequire, _smPrefer, _smVerifyCA, _smVerifyFull]) then
      TryToInitiateSSL(Net);

    // packet size
    Net.WriteInt32(16);
    // protocol version
    Net.WriteInt32(CANCEL_REQUEST_CODE);
    Net.WriteInt32(FProcessID);
    Net.WriteInt32(FKey);
    Net.FlushSend;
  finally
    Net.Free;
  end;
end;

procedure TPgSQLProtocol.DescribeFields(Stmt: TPgSQLStatement; var Fields: TPgSQLItemDescs);
begin
  Fields := Stmt.FFields;
end;

function TPgSQLProtocol.FetchStmt(Stmt: TPgSQLStatement; Rows: integer; FetchBlock: IntPtr;
  FetchFieldProc: TFetchFieldProc): integer;
begin
  Result := 0;
  FHasMoreResultSets := False;

  if FProtocolState <> psStmtFetching then begin
    if Stmt.FFetchAll then
      Exit;

    if Stmt.FSimpleQueryExecute then
      InternalExecuteStmt(Stmt, GenerateFetchCall(Stmt.FStatementID, Stmt.FFetchAll, Stmt.FFetchSize))
    else
      ExecutePreparedStmt(Stmt);
  end;

  while (Result < Rows) and (FProtocolState = psStmtFetching) do begin
    Assert(FActiveStmt = Stmt);

    FetchRow(Stmt, Result, FetchBlock, FetchFieldProc);

    Inc(Result);
    ProcessMessageQueue;
    if FHasMoreResultSets then
      break;
  end;

  if Stmt.FFetchAll then
    Stmt.FNoData := (FProtocolState <> psStmtFetching) or FHasMoreResultSets
  else
    Stmt.FNoData := Result <> Rows;
end;

function TPgSQLProtocol.LastInsertOID(Stmt: TPgSQLStatement): Int64;
begin
  Result := Stmt.FLastInsertOID;
end;

function TPgSQLProtocol.GetRowsAffected(Stmt: TPgSQLStatement): integer;
begin
  Result := Stmt.FRowsAffected;
end;

procedure TPgSQLProtocol.SetRowsAffected(Stmt: TPgSQLStatement; Value: integer);
begin
  Stmt.FRowsAffected := Value;
end;

function TPgSQLProtocol.StatementType(Stmt: TPgSQLStatement): string;
begin
  Result := Stmt.FStmtType;
end;

function TPgSQLProtocol.RowsReturn(Stmt: TPgSQLStatement): boolean;
begin
  Result := Stmt.FFieldsCount > 0;
end;

function TPgSQLProtocol.NoData(Stmt: TPgSQLStatement): boolean;
begin
  Result := Stmt.FNoData;
end;

function TPgSQLProtocol.HasMoreResultSets: boolean;
begin
  Result := FHasMoreResultSets;
end;

function TPgSQLProtocol.IsVoidFunc(Stmt: TPgSQLStatement): boolean;
begin
  Result := (Stmt.FFieldsCount = 1) and (Stmt.FFields[0].TypeOID = SQL_PG_VOID);
end;

function TPgSQLProtocol.GetServerParameter(const Name: string): string;
begin
  Result := FServerDefaults.Values[Name];
end;

procedure TPgSQLProtocol.CallServerFuncInt(FuncOID: OID; InParams: array of integer;
  var OutParam: integer);
var
  i: integer;
  InParamRecs: TPgSQLFuncParams;
  OutParamRec: TPgSQLFuncParam;
begin
  SetLength(InParamRecs, Length(InParams));
  for i := 0 to Length(InParams) - 1 do
    if VarIsNull(InParams[i]) then
      InParamRecs[i].IsNull := True
    else begin
      InParamRecs[i].IsNull := False;    
      case VarType(InParams[i]) of
        varInteger: begin
          InParamRecs[i].Size := 4;
          InParamRecs[i].DataType := fdtInteger;
          InParamRecs[i].VInteger := InParams[i]; 
        end;  
      else
        raise Exception.Create('');
      end;
    end;

  OutParamRec.DataType := fdtInteger;    

  CallServerFunc(FuncOID, InParamRecs, OutParamRec);
  
  OutParam := OutParamRec.VInteger;
end;

function TPgSQLProtocol.lo_create(Mode: integer): OID;
begin
  CheckLargeObjectsApi;

  CallServerFuncInt(FLargeObjectsAPI.lo_creat, [Mode], Result);
end;

function TPgSQLProtocol.lo_open(ObjOID: OID; Mode: integer): integer;
begin
  CheckLargeObjectsApi;
  
  CallServerFuncInt(FLargeObjectsAPI.lo_open, [ObjOID, Mode], Result);
end;

function TPgSQLProtocol.lo_write(ObjHandle: integer; Buffer: IntPtr; Count: integer): integer;
var
  WriteParams: TPgSQLFuncParams;
  ResultParam: TPgSQLFuncParam;
begin
  CheckLargeObjectsAPI;

  SetLength(WriteParams, 2);
  WriteParams[0].IsNull := False;
  WriteParams[0].DataType := fdtInteger;
  WriteParams[0].VInteger := ObjHandle;

  WriteParams[1].IsNull := False;
  WriteParams[1].DataType := fdtBuffer;
  WriteParams[1].Size := Count;
  WriteParams[1].VPointer := Buffer;

  ResultParam.DataType := fdtInteger;

  CallServerFunc(FLargeObjectsAPI.lo_write, WriteParams, ResultParam);
  Result := ResultParam.VInteger;
end;

function TPgSQLProtocol.lo_read(ObjHandle: integer; Buffer: IntPtr; Count: integer): integer;
var
  ReadParams: TPgSQLFuncParams; 
  ResultParam: TPgSQLFuncParam;
begin
  CheckLargeObjectsAPI;

  SetLength(ReadParams, 2);

  ReadParams[0].IsNull := False;
  ReadParams[0].DataType := fdtInteger;
  ReadParams[0].VInteger := ObjHandle;

  ReadParams[1].IsNull := False;
  ReadParams[1].DataType := fdtInteger;
  ReadParams[1].VInteger := Count;

  ResultParam.DataType := fdtBuffer;
  ResultParam.VPointer := Buffer;

  CallServerFunc(FLargeObjectsAPI.lo_read, ReadParams, ResultParam);

  Result := ResultParam.Size;
end;

function TPgSQLProtocol.lo_lseek(ObjHandle: integer; Offset: integer; Origin: integer): integer;
begin
  CheckLargeObjectsAPI;

  CallServerFuncInt(FLargeObjectsAPI.lo_lseek, [ObjHandle, Offset, Origin], Result);
end;

function TPgSQLProtocol.lo_tell(ObjHandle: integer): integer;
begin
  CheckLargeObjectsAPI;

  CallServerFuncInt(FLargeObjectsAPI.lo_tell, ObjHandle, Result);
end;

function TPgSQLProtocol.lo_close(ObjHandle: integer): integer;
begin
  CheckLargeObjectsAPI;

  CallServerFuncInt(FLargeObjectsAPI.lo_close, [ObjHandle], Result);
end;

function TPgSQLProtocol.lo_unlink(ObjOID: OID): integer;
begin
  CheckLargeObjectsAPI;

  CallServerFuncInt(FLargeObjectsAPI.lo_unlink, [ObjOID], Result);
end;

procedure TPgSQLProtocol.BeginCopyDataBlock(out Net: TPgSQLNet);
begin
  Assert(FProtocolState = psCopyIn);
  Net := FNet;
end;

procedure TPgSQLProtocol.EndCopyDataBlock;
begin
  Assert(FProtocolState = psCopyIn);
end;

procedure TPgSQLProtocol.PutCopyEnd;
begin
  Assert(FProtocolState = psCopyIn);
end;

procedure TPgSQLProtocol.SetTimeout(Value: integer);
begin
  Assert(FNet <> nil);
  Assert(FNet.Vio <> nil);

  FNet.Vio.Timeout := Value;
end;

procedure TPgSQLProtocol.SetUseUnicode(Value: boolean);
begin
  FNet.UseUnicode := Value;
end;

function TPgSQLProtocol.CreateVio(): TCRVio;
var
  Err: string;
  ErrCode: integer;
{$IFDEF HAVE_OPENSSL}
  SSLCACert, SSLCert, SSLKey: string;
{$ENDIF}
begin
  if (FIOHandler <> nil) and (FIOHandler.HandlerType <> 'ssl') then
    Result := TCRVioHandler.Create(FServer, FPort, FIOHandler, FHttpOptions, FProxyOptions,
      FSSLOptions, FSSHOptions, FIPVersion)
  else
  if FSSLMode = _smDisable then begin
{$IFNDEF LITE}
  if (FHttpOptions <> nil) and FHttpOptions.Enabled then begin
    Result := TCRVioHttp.Create(FIOHandler,
      FHttpOptions, FProxyOptions, FServer, FPort, FIPVersion)
  end
  else
{$ENDIF}
    Result := TCRVioTCP.Create(FProxyOptions, '', FServer, FPort, FIPVersion);
  end
  else
  if FIOHandler <> nil then
    Result := TCRVioHandler.Create(FServer, FPort, FIOHandler, FHttpOptions, FProxyOptions,
      FSSLOptions, FSSHOptions, FIPVersion)
  else begin
  {$IFNDEF LITE}
    if (FHttpOptions <> nil) and FHttpOptions.Enabled then
      raise EPgError.Create({$IFDEF FPC}TPgSeverity.{$ENDIF}sError, 'Can''t create SSL connection via HTTP')
    else
  {$ENDIF}
  {$IFDEF HAVE_OPENSSL}
    if FSSLMode in [_smVerifyCA, _smVerifyFull]  then
      raise EPgError.Create({$IFDEF FPC}TPgSeverity.{$ENDIF}sError, Format(SSSLModeNotSuppoted, [_PgSSLModeNames[FSSLMode]]));

    SSLCACert := StringReplace(FSSLOptions.CA, '\', '/', [rfReplaceAll]);
    SSLCert := StringReplace(FSSLOptions.Cert, '\', '/', [rfReplaceAll]);
    SSLKey := StringReplace(FSSLOptions.Key, '\', '/', [rfReplaceAll]);
    Result := TCRVioTcpSSL.Create(FServer, FPort,
      SSLKey, SSLCert, SSLCACert, '', FSSLOptions.Cipher, FIPVersion);
  {$ELSE}
    raise EPgError.Create({$IFDEF FPC}TPgSeverity.{$ENDIF}sError, 'Can''t create SSL connection');
  {$ENDIF}
  end;
  try
    Result.Timeout := FConnectionTimeout;
    Result.Connect;
  except
    on E: Exception do begin
      Err := Result.LastError;
      ErrCode := Result.LastErrorCode;
      Result.Free;
      if E is SocketException then
        raise EPgError.Create(sFatal, ErrCode, Err)
      else
        raise;
    end;
  end;
end;

procedure TPgSQLProtocol.TryToInitiateSSL(Net: TPgSQLNet);
var
  SSLAllowed: boolean;
begin
  // InitiateSSL
  Net.WriteInt32(8);
  Net.WriteInt32(PG_SSL_REQUEST_CODE);
  Net.FlushSend;

  SSLAllowed := Net.ReadAnsiChar = PG_MSG_SSL_RESPONSE_OK;

  if not SSLAllowed and (FSSLMode in [_smRequire, _smVerifyCA, _smVerifyFull]) then
    raise EPgError.Create(sFatal, 'SSL connection is not allowed');

  if SSLAllowed then begin
    if Net.Vio is TCRVioHandler then
      TCRVioHandler(Net.Vio).IsSecure := True
    else
  {$IFDEF HAVE_OPENSSL}
    if Net.Vio is TCRVioTcpSSL then
      TCRVioTcpSSL(Net.Vio).IsSecure := True
    else
  {$ENDIF}
      Assert(False);
  end;
end;

procedure TPgSQLProtocol.SetProtocolState(Value: TPgProtocolState; ActiveStmt: TPgSQLStatement = nil);
begin
  FProtocolState := Value;

  if FProtocolState in [psStmtPreparing, psStmtExecuting, psIsReadyForQuery]
  then
    FActiveStmt := ActiveStmt;

  if FProtocolState = psStmtFetching then
    FActiveStmt.FNoData := False;
end;

function TPgSQLProtocol.GenerateStmtID: string;
begin
  Result := 'ST' + IntToStr(Cardinal(Self{$IFDEF CLR}.GetHashCode{$ENDIF})) + IntToStr(FStmtCounter);
  if FStmtCounter = High(Int64) then
    FStmtCounter := 0
  else
    Inc(FStmtCounter);
end;

function TPgSQLProtocol.GenerateFetchCall(const Cursor: string; FetchAll: boolean; FetchSize: Integer): string;
begin
  if FetchAll then
    Result := 'FETCH ALL FROM ' + Cursor
  else
    Result := 'FETCH FORWARD ' + IntToStr(FetchSize) + ' FROM ' + Cursor;
end;

procedure TPgSQLProtocol.PutMsgStart(MsgType: AnsiChar);
begin
  FNet.WriteAnsiChar(MsgType);
end;

procedure TPgSQLProtocol.PutMsgEnd;
begin
end;

procedure TPgSQLProtocol.Flush;
begin
  FNet.FlushSend;
end;

function TPgSQLProtocol.ProcessMessage(Response: AnsiChar): Boolean;
var
  ParamName: string;
  ParamValue: string;
begin
  Result := True;
  case Response of
    PG_MSG_BACKENDKEYDATA: begin
      FProcessID := FNet.ReadInt32;
      FKey := FNet.ReadInt32;
    end;
    PG_MSG_ERROR_RESPONSE: begin
      FActiveError := ReadError(True);
      Result := not FActiveError.IsFatalError;
    end;
    PG_MSG_NOTICE_RESPONSE: begin
      if FActiveNotices = nil then
        FActiveNotices := TPgErrors.Create;
      FActiveNotices.Add(ReadError(False));

      if FImmediateNotices and Assigned(FOnNotice) then begin
        FOnNotice(FActiveNotices);
        FActiveNotices.Clear;
      end;
    end;
    PG_MSG_NOTIFICATION_RESPONSE:
      ReadNotifications;
    PG_MSG_PARAMETER_STATUS: begin
      ParamName := FNet.ReadString(-1);
      ParamValue := FNet.ReadString(-1);
      FServerDefaults.Values[ParamName] := ParamValue;
    end;
    PG_MSG_READY_FOR_QUERY: begin
      SetProtocolState(psIsReadyForQuery);
      Result := False;
    end;
    PG_MSG_ROW_DESCRIPTION: begin
      FHasMoreResultSets := FProtocolState = psStmtFetching;
      ReadColDescs;
      Result := FActiveStmt.FSimpleQueryExecute;
    end;
    PG_MSG_ASCIIROW: begin
      SetProtocolState(psStmtFetching);
      Result := False;
    end;
    PG_MSG_COMPLETED_RESPONSE: begin
      ReadCompleteStatus;
    end;
    PG_MSG_NODATA: begin
      FNet.ReadInt32;
      Result := False;
    end;
    PG_MSG_EMPTY_QUERY_RESPONSE: begin
      FActiveError := EPgError.Create({$IFDEF UNIDACPRO}PgErrorUni{$ELSE}PgError{$ENDIF}.sError, SEmptySQLStatement);
//      Result := False;
    end;
    PG_MSG_PORTAL_SUSPENDED: begin
      FNet.ReadInt32;
      SetProtocolState(psIsReadyForQuery);
      Result := False;
    end;
    PG_MSG_COPYIN_RESPONSE: begin
      SetProtocolState(psCopyIn);
      Result := False;
    end;
    PG_MSG_FUNCTION_RESULT: begin
      SetProtocolState(psFunctionExecuted);
      Result := False;
    end;
  else
    RaiseError(sUnexpectedServerResponse + ' : ' + Char(Response));
  end;
end;

procedure TPgSQLProtocol.ProcessMessageQueue(RequiredResponse: AnsiChar; WhileEqual: Boolean; Wait: boolean);
var
  Response: AnsiChar;
begin
  Assert(FActiveError = nil);
  Assert(FActiveNotices = nil);

  // if connection is lost
  if FNet.Vio = nil then
    exit;

  Response := {$IFNDEF NEXTGEN}#255{$ELSE}255{$ENDIF};
  if WhileEqual then
    Response := RequiredResponse;

  while Wait or ((Response = RequiredResponse) = WhileEqual) do begin
    if Wait then begin
      if FNet.GetReadBufferAvailable < 1 then
        FNet.Vio.WaitForData;
      if FTerminated then begin
        Wait := False;
        FTerminated := False;
      end;
    end;
    Response := FNet.ReadAnsiChar;
    if not ProcessMessage(Response) and not Wait then
      Break;
  end;

  if FActiveNotices <> nil then
    try
      if not FImmediateNotices and Assigned(FOnNotice) then
        FOnNotice(FActiveNotices);
    finally
      FActiveNotices.Free;
      FActiveNotices := nil;
    end;

  if FActiveError <> nil then
    try
      RaiseError(FActiveError);
    finally
      FActiveError := nil;
    end;
end;

procedure TPgSQLProtocol.TerminateMessageLoop;
begin
  FTerminated := True;
  try
    Ping(False); // to unlock thread waiting for data in socket
  except
    // if Connection is lost then Ping raise exception
  end;
end;

procedure TPgSQLProtocol.RaiseError(E: EPgError);
begin
  raise E;
end;

procedure TPgSQLProtocol.RaiseError(const Msg: string);
begin
  RaiseError(EPgError.Create(sFatal, Msg));
end;

procedure TPgSQLProtocol.StartConnection(const NeedSSL: boolean;
  const Database, UserName, ApplicationName: string);
begin
  FNet.Vio := CreateVio();
  if ((FSSLMode in [_smRequire, _smPrefer, _smVerifyCA, _smVerifyFull]) or NeedSSL) then
    TryToInitiateSSL(FNet);

  SendStartUpMsg(Database, UserName, ApplicationName);
end;

procedure TPgSQLProtocol.Authenticate(const UserName, Password: string);
var
  Response: AnsiChar;
  AuthMethod: Integer;
  AuthMechanizm: string;
begin
  AuthMethod := -1;

  SetProtocolState(psAuthenticating);

  while AuthMethod <> 0 do begin
    Response := FNet.ReadAnsiChar;

    if Response = PG_MSG_ERROR_RESPONSE then
      RaiseError(ReadError(True{$IFDEF LITE}, True{$ENDIF}));

    if Response <> PG_MSG_AUTHENTICATION then
      RaiseError(SUnexpectedServerResponse);

    GetSize;

    AuthMethod := FNet.ReadInt32;
    case AuthMethod of
      PG_MSG_AUTHENTICATION_OK:
        SetProtocolState(psAuthenticated);
      PG_MSG_AUTHENTICATION_CLEARTEXTPASSWORD:
        AuthenticateClearText(Password);
      PG_MSG_AUTHENTICATION_CRYPTPASSWORD:
        // !!!This authentication method is allowed only for users, that was created with UNENCRYPTED password
        AuthenticateCrypt(Password);
      PG_MSG_AUTHENTICATION_MD5PASSWORD:
        AuthenticateMD5(UserName, Password);
      PG_MSG_AUTHENTICATION_KERBEROSV4, PG_MSG_AUTHENTICATION_KERBEROSV5,
      PG_MSG_AUTHENTICATION_SCMCREDENTIAL:
        RaiseError(SUnknownAuthMethod);
      PG_MSG_AUTHENTICATION_SSPI: begin
      {$IFDEF MSWINDOWS}
        AuthenticateSSPI;
      {$ELSE}
        RaiseError(SUnknownAuthMethod);
      {$ENDIF}
      end;
      PG_MSG_AUTHENTICATION_SCRAM: begin
        AuthMechanizm := FNet.ReadString(-1);
        AuthenticateScram(AuthMechanizm, UserName, Password);
      end
    else
      RaiseError(SUnknownAuthMethod);
    end;
  end;
end;

function TPgSQLProtocol.CalMD5PasswordHash(const UserName, Password: string; const Salt: TBytes): TBytes;
var
  i: Integer;
  Hash: TBytes;
  UserNameBuf, PasswordBuf: TBytes;
  UserWithPwd, UserWithSalt: TBytes;
  MD5: TMD5;
  MD5Buf: TBytes;
  MD5str: StringBuilder;
begin
  MD5 := TMD5.Create;
  try
    UserNameBuf := Encoding.UTF8.GetBytes(UserName);
    PasswordBuf := Encoding.UTF8.GetBytes(Password);
    SetLength(UserWithPwd, Length(UserNameBuf) + Length(PasswordBuf));
    Buffer.BlockCopy(PasswordBuf, 0, UserWithPwd, 0, Length(PasswordBuf));
    Buffer.BlockCopy(UserNameBuf, 0, UserWithPwd, Length(PasswordBuf), Length(UserNameBuf));
    Hash := MD5.ComputeHash(UserWithPwd);

    MD5str := StringBuilder.Create(Length(Hash) * 2);
    try
      for i := 0 to Length(Hash) - 1 do
        MD5str.Append(LowerCase(IntToHex(Hash[i], 2)));

      MD5Buf := Encoding.Default.GetBytes(MD5str.ToString);
      SetLength(UserWithSalt, Length(MD5Buf) + Length(Salt));
      if Length(MD5Buf) > 0 then
        Move(MD5Buf[0], UserWithSalt[0], Length(MD5Buf));
      if Length(Salt) > 0 then
        Move(Salt[0], UserWithSalt[Length(MD5Buf)], Length(Salt));
      Hash := MD5.ComputeHash(UserWithSalt);

      MD5str.Length := 0;
      MD5str.Append('md5');
      for i := 0 to Length(Hash) - 1 do
        MD5str.Append(LowerCase(IntToHex(Hash[i], 2)));

      Result := Encoding.Default.GetBytes(MD5str.ToString);
    finally
      MD5str.Free;
    end;
  finally
    MD5.Free;
  end;
end;

procedure TPgSQLProtocol.RequestServerVersion;
const
  Digits = ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9'];
var
  RecordSet: TPgSQLResultSet;
  Pos: integer;
  i: integer;
begin
  RecordSet := TPgSQLResultSet.Create(Self);
  try
    RecordSet.Open('SELECT VERSION()');
    Assert(RecordSet.RecordsCount = 1, 'Unable to get server version');

    FServerVersionFull := RecordSet.Value[0, 0];

    Pos := 0;
    for i := 1 to Length(FServerVersionFull) do begin
      if (FServerVersionFull[i] = ' ') or (FServerVersionFull[i] = ',') then
        if Pos = 0 then
          Pos := i
        else begin
          FServerVersion := Copy(FServerVersionFull, Pos + 1, i - Pos - 1);
          Break;
        end;
    end;

    Pos := 1;
    for i := 1 to Length(FServerVersion) do
      if not CharInSet(FServerVersion[i], Digits) then
        if Pos = 1 then begin
          FMajorServerVersion := StrToIntDef(string(Copy(FServerVersion, Pos, i - Pos)), 0);
          Pos := i + 1;
          while (Pos <= Length(FServerVersion)) and not CharInSet(FServerVersion[Pos], Digits) do
            Inc(Pos);
        end
        else begin
          FMinorServerVersion := StrToIntDef(string(Copy(FServerVersion, Pos, i - Pos)), 0);
          Break;
        end;

    FIsRedshiftServer := System.Pos('Redshift', FServerVersionFull) > 0;
  finally
    RecordSet.Free;
  end;
end;

procedure TPgSQLProtocol.InternalExecuteStmt(Stmt: TPgSQLStatement; const SQL: string; ProcessResponse: boolean = True);
begin
  SetProtocolState(psStmtExecuting, Stmt);

  Stmt.FSimpleQueryExecute := True;

  // Send query to the server
  PutMsgStart(PG_MSG_QUERY);
  FNet.WriteString(SQL);
  PutMsgEnd;

  Flush;

  if ProcessResponse then
    ProcessMessageQueue;
end;

procedure TPgSQLProtocol.ReadCompleteStatus;
var
  StatusStr: string;

  FirstSep: integer;
  SecondSep: integer;

  TypeStr: string;
  i: integer;
  ValCode,
  RowsAffected: Integer;
begin
  GetSize;

  if FProtocolState = psFunctionExecuting then
    Exit;

  StatusStr := FNet.ReadString(-1);

  FirstSep := 0;
  SecondSep := 0;
  for i := 1 to Length(StatusStr) do
    if (StatusStr[i] = ' ') then
      if FirstSep = 0 then
        FirstSep := i
      else
      if SecondSep = 0 then begin
        SecondSep := i;
        Break;
      end;

  if FirstSep = 0 then
    FirstSep := Length(StatusStr) + 1;

  TypeStr := Copy(StatusStr, 1, FirstSep - 1);

  FActiveStmt.FStmtType := TypeStr;

  if CompareText(TypeStr, 'INSERT') = 0 then begin
    Val(Copy(StatusStr, FirstSep + 1, i - FirstSep - 1), FActiveStmt.FLastInsertOID, ValCode);
    FirstSep := SecondSep;
  end
  else
    FActiveStmt.FLastInsertOID := 0;

  if (CompareText(TypeStr, 'INSERT') = 0) or
    (CompareText(TypeStr, 'UPDATE') = 0) or
    (CompareText(TypeStr, 'DELETE') = 0) or
    (CompareText(TypeStr, 'SELECT') = 0)
  then begin
    Val(Copy(StatusStr, FirstSep + 1, Length(StatusStr) - 1), RowsAffected, ValCode);
    Inc(FActiveStmt.FRowsAffected, RowsAffected);
  end
  else
    FActiveStmt.FRowsAffected := 0;
{$IFDEF FPC}
  if ValCode > 0 then ; // Lazarus warning
{$ENDIF}
end;

procedure TPgSQLProtocol.CheckLargeObjectsApi;
var
  SQL: string;
  ResultSet: TPgSQLResultSet;
  i: integer;
  FuncName: string;
  FuncOID: integer;  
begin
  if FLargeObjectsAPI = nil then
    FLargeObjectsAPI := TPgSQLLargeObjectsAPI.Create
  else  
    Exit;

  Assert((MajorServerVersion > 7) or ((MajorServerVersion = 7) and (MinorServerVersion >= 3)));

  SQL := 'select proname, oid from pg_catalog.pg_proc where proname in (' +
    '''lo_open'',''lo_close'', ''lo_creat'',''lo_create'', ''lo_unlink'', ''lo_lseek'',' +
    '''lo_tell'',''loread'',''lowrite'') and pronamespace = (select oid from pg_catalog.' +
    'pg_namespace where nspname = ''pg_catalog'')';

  ResultSet := TPgSQLResultSet.Create(Self);
  try
    ResultSet.Open(SQL);

      for i := 0 to ResultSet.RecordsCount - 1 do begin
        FuncName := ResultSet.Value[0, i];
        FuncOID := StrToInt(string(ResultSet.Value[1, i]));

        with FLargeObjectsAPI do
          if FuncName = 'lo_open' then
            lo_open := FuncOID
          else
          if FuncName = 'lo_close' then
            lo_close := FuncOID
          else
          if FuncName = 'lo_creat' then
            lo_creat := FuncOID
          else
          if FuncName = 'lo_create' then
            lo_create := FuncOID
          else
          if FuncName = 'lo_unlink' then
            lo_unlink := FuncOID
          else
          if FuncName = 'lo_lseek' then
            lo_lseek := FuncOID
          else
          if FuncName = 'lo_tell' then
            lo_tell := FuncOID
          else
          if FuncName = 'loread' then
            lo_read := FuncOID
          else
          if FuncName = 'lowrite' then
            lo_write := FuncOID;
      end;    
  finally
    ResultSet.Free;
  end;
end;

{ TPgSQLProtocol20 }

procedure TPgSQLProtocol20.CallServerFunc(FuncOID: OID; InParams: TPgSQLFuncParams;
  var OutParam: TPgSQLFuncParam);
var
  i: integer;
  FuncExecResult: AnsiChar;
  ParamsCount: integer;
begin
  SetProtocolState(psFunctionExecuting);
  ParamsCount := Length(InParams);

  PutMsgStart(PG_MSG_FUNCTION_CALL);
  FNet.WriteAnsiString(' ');        // dummy string
  FNet.WriteInt32(FuncOID);     // function ID
  FNet.WriteInt32(ParamsCount); // # of format codes

  for i := 0 to ParamsCount - 1 do
    if InParams[i].IsNull then
      FNet.WriteInt32(-1)
    else
      case InParams[i].DataType of
        fdtInteger: begin
          FNet.WriteInt32(4);
          FNet.WriteInt32(InParams[i].VInteger);
        end;
        fdtBuffer: begin
          FNet.WriteInt32(InParams[i].Size);
          FNet.WriteBytes(InParams[i].VPointer, 0, InParams[i].Size);
        end;
      end;  

  PutMsgEnd;

  Flush;

  ProcessMessageQueue();

  Assert(FProtocolState = psFunctionExecuted);

  while True do begin
    FuncExecResult := FNet.ReadAnsiChar;
    case FuncExecResult of
      PG_MSG_FUNCTION_RESULT_NONEMPTY_RESPONSE: begin
        OutParam.Size :=  FNet.ReadInt32;
        case OutParam.DataType of
          fdtInteger:
            OutParam.VInteger := FNet.ReadInt32;
          fdtBuffer:
            FNet.ReadBytes(OutParam.VPointer, 0, OutParam.Size);
        end;
      end;
      PG_MSG_FUNCTION_RESULT_VOID_RESPONSE: begin
        FProtocolState := psIsReadyForQuery;
        Break;
      end;
    else
      RaiseError(SUnexpectedServerResponse);
    end;
  end;
  ProcessMessageQueue;
end;

procedure TPgSQLProtocol20.Ping(ProcessResponse: boolean = True);
var
  Stmt: TPgSQLStatement;
begin
  Stmt := TPgSQLStatement.Create;
  try
    InternalExecuteStmt(Stmt, '', ProcessResponse);
  finally
    Stmt.Free;
  end;
end;

procedure TPgSQLProtocol20.EndCopyDataBlock;
begin
  inherited;

  Flush;
end;

procedure TPgSQLProtocol20.PutCopyEnd;
begin
  inherited;

  Flush;
  ProcessMessageQueue;
end;

function TPgSQLProtocol20.ProcessMessage(Response: AnsiChar): Boolean;
begin
  Result := True;
  case Response of
    PG_MSG_EMPTY_QUERY_RESPONSE: begin
      FNet.ReadWord;
      Result := False;
    end;
    PG_MSG_CURSOR_RESPONSE:
      FNet.ReadAnsiString;
  else
    Result := inherited ProcessMessage(Response);
  end;
end;

function TPgSQLProtocol20.GetSize: integer;
begin
  Result := 0;
end;

procedure TPgSQLProtocol20.SendStartUpMsg(const Database, UserName, ApplicationName: string);

  procedure WriteString(const Value: string; Len: integer);
  var
    TmpBuf: TBytes;
    TmpBufLen: integer;
  begin
    TmpBuf := Encoding.UTF8.GetBytes(Value);
    TmpBufLen := Length(TmpBuf);
    SetLength(TmpBuf, Len);
    while TmpBufLen < Length(TmpBuf) do begin
      TmpBuf[TmpBufLen] := 0;
      Inc(TmpBufLen);
    end;
    FNet.WriteBytes(TmpBuf);
  end;

const
  ProtocolVersion20 = $20000;
begin
  // Startup packet size
  FNet.EnterSizeBlock;
  // Protocol version
  FNet.WriteInt32(ProtocolVersion20);
  WriteString(Database, 64);
  WriteString(UserName, 32);
  // Arguments
  WriteString('', 64);
  // Unused
  WriteString('', 64);
  // Optional tty
  WriteString('', 64);
  FNet.LeaveSizeBlock(True);

  Flush;
end;

procedure TPgSQLProtocol20.AuthenticateClearText(const Password: string);
begin
  FNet.EnterSizeBlock;
  FNet.WriteStringAsBytes(Encoding.UTF8.GetBytes(Password));
  FNet.LeaveSizeBlock(True);
  Flush;
end;

procedure TPgSQLProtocol20.AuthenticateCrypt(const Password: string);
var
  Salt,
  Crypted: TBytes;
begin
  SetLength(Salt, 2);
  FNet.ReadBytes(TValueArr(Salt), 0, 2);
  Crypted := TUnixCrypt.Crypt(Salt, Encoding.UTF8.GetBytes(Password));

  FNet.EnterSizeBlock;
  if Length(Crypted) > 0 then
    FNet.WriteBytes(Crypted);
  FNet.WriteByte(0);
  FNet.LeaveSizeBlock(True);
  Flush;
end;

procedure TPgSQLProtocol20.AuthenticateMD5(const UserName, Password: string);
var
  Salt: TBytes;
  PasswordHash: TBytes;
begin
  SetLength(Salt, 4);
  FNet.ReadBytes(TValueArr(Salt), 0, 4);
  PasswordHash := CalMD5PasswordHash(UserName, Password, Salt);

  FNet.EnterSizeBlock;
  FNet.WriteStringAsBytes(PasswordHash);
  FNet.LeaveSizeBlock(True);
  Flush;
end;

procedure TPgSQLProtocol20.AuthenticateScram(const Mechanizm, UserName, Password: string);
begin
  RaiseError(SUnknownAuthMethod);
end;

{$IFDEF MSWINDOWS}
procedure TPgSQLProtocol20.AuthenticateSSPI;
begin
  RaiseError(SUnknownAuthMethod);
end;
{$ENDIF}

function TPgSQLProtocol20.ReadError(IsError: Boolean; DisableUnicode: Boolean): EPgError;
var
  Msg: string;
  Severity: TPgSeverity;
  OldUseUnicode: boolean;
begin
  OldUseUnicode := FNet.UseUnicode;

  try
  {$IFDEF MSWINDOWS}
    if not OldUseUnicode and (FMessagesCharset <> '') and (UpperCase(FMessagesCharset) <> 'UTF8') then
      FNet.UseUnicode := pos(FMessagesCharset, DetectEncoding) <= 0;
  {$ENDIF}

    if DisableUnicode then
      FNet.UseUnicode := False;

    Msg := FNet.ReadString(-1);

    SplitErrorMsg(Msg, Severity);

    Result := EPgError.Create(Severity, Msg);
    if IsError then
      SetProtocolState(psError);
  finally
    FNet.UseUnicode := OldUseUnicode;
  end;
end;

procedure TPgSQLProtocol20.ReadColDescs;
var
  i: Integer;
begin
  Assert(FActiveStmt <> nil);

  FActiveStmt.FFieldsCount := FNet.ReadWord;
  SetLength(FActiveStmt.FFieldNulls, (FActiveStmt.FFieldsCount + 7) div 8);

  SetLength(FActiveStmt.FFIelds, FActiveStmt.FFieldsCount);
  for i := 0 to FActiveStmt.FFieldsCount - 1 do
    with FActiveStmt.FFields[i] do begin
      FieldName := FNet.ReadString(-1);
      TypeOid := FNet.ReadInt32;
      TypeSize := FNet.ReadInt16;
      TypeModifier := FNet.ReadInt32;
    end;
end;

procedure TPgSQLProtocol20.FetchRow(Stmt: TPgSQLStatement; RowNo: integer;
  FetchBlock: IntPtr; FetchFieldProc: TFetchFieldProc);
var
  i: integer;
  Size: integer;
  IsNull: boolean;
  BytePos: integer;
  BitPos: integer;
begin
  FNet.ReadBytes(TValueArr(Stmt.FFieldNulls), 0, Length(Stmt.FFieldNulls));

  BytePos := 0;
  BitPos := 7;
  for i := 0 to Stmt.FFieldsCount - 1 do begin
    IsNull := Stmt.FFieldNulls[BytePos] shr BitPos and 1 = 0;
    Dec(BitPos);
    if BitPos = -1 then begin
      Inc(BytePos);
      BitPos := 7;
    end;

    if IsNull then
      Size := -1
    else
      Size := FNet.ReadInt32 - 4;

    if @FetchFieldProc <> nil then
      FetchFieldProc(FNet, Size, FetchBlock, RowNo, i)
    else
      FNet.ReadStringAsBytes(Size);
  end;  
end;

procedure TPgSQLProtocol20.ReadNotifications;
var
  PID: integer;
  Name: string;
begin
  PID := FNet.ReadInt32;
  Name := FNet.ReadString(-1);
  if Assigned(FOnNotification) then
    FOnNotification(Name, PID, '');
end;

{ TPgSQLProtocol30 }

constructor TPgSQLProtocol30.Create;
begin
  inherited;

{$IFDEF MSWINDOWS}
  FNTLMAuth := TCRNTLMAuth.Create;
{$ENDIF}
end;

destructor TPgSQLProtocol30.Destroy;
begin
{$IFDEF MSWINDOWS}
  FNTLMAuth.Free;
{$ENDIF}

  inherited;
end;

function TPgSQLProtocol30.GetPortalName(const StmtID: string): string;
begin
  Result := 'PORTAL' + StmtID;
end;

function TPgSQLProtocol30.GetStatementName(const StmtID: string): string;
begin
  Result := 'PRSTMT' + StmtID;
end;

procedure TPgSQLProtocol30.HoldCommand;
begin
  FNet.WriteAnsiChar(PG_COMMAND_HOLD);
  FNet.WriteInt32(4);
end;

procedure TPgSQLProtocol30.SyncCommand;
begin
  FNet.WriteAnsiChar(PG_COMMAND_SYNC);
  FNet.WriteInt32(4);
end;

procedure TPgSQLProtocol30.ClosePortalCommand(const StatementID: string);
begin
  PutMsgStart(PG_COMMAND_CLOSE);
  FNet.WriteAnsiChar(PG_COMMAND_PORTAL);
  FNet.WriteString(GetPortalName(StatementID));
  PutMsgEnd;
end;

procedure TPgSQLProtocol30.CloseStatementCommand(const StatementID: string);
begin
  PutMsgStart(PG_COMMAND_CLOSE);
  FNet.WriteAnsiChar(PG_COMMAND_STATEMENT);
  FNet.WriteString(GetStatementName(StatementID));
  PutMsgEnd;
end;

procedure TPgSQLProtocol30.ParseCommand(const StatementID: string; const SQL: string; const ParamTypes: TIntegerDynArray);
var
  i: integer;
begin
  // Parse statemenet
  PutMsgStart(PG_COMMAND_PARSE);
  FNet.WriteString(GetStatementName(StatementID));
  FNet.WriteString(SQL);
  FNet.WriteInt16(Length(ParamTypes)); // number of datatypes for paremeters
  for i := 0 to Length(ParamTypes) - 1 do
    FNet.WriteInt32(ParamTypes[i]);
  PutMsgEnd;
end;

procedure TPgSQLProtocol30.DescribeCommand(const StatementID: string);
begin
  // Describe statement
  PutMsgStart(PG_COMMAND_DESCRIBE);
  FNet.WriteAnsiChar(PG_COMMAND_STATEMENT);
  FNet.WriteString(GetStatementName(StatementID));
  PutMsgEnd;
end;

procedure TPgSQLProtocol30.BindCommand(const StatementID: string; Fields: TPgSQLItemDescs; Params: TPgSQLItemDescs; ParamsCount: Integer; BindParamProc: TBindParamProc);
var
  i: integer;

  procedure SendFormatCodes(ItemDescs: TPgSQLItemDescs);
  var
    i: integer;
    IsItemsValid: boolean;
  begin
    IsItemsValid := True;
    for i := 0 to Length(ItemDescs) - 1 do
      if ItemDescs[i].FormatCode = 0 then
        IsItemsValid := False;

    if IsItemsValid then begin
      FNet.WriteInt16(1);
      FNet.WriteInt16(1);
    end
    else begin
      FNet.WriteWord(Length(ItemDescs));
      for i := 0 to Length(ItemDescs) - 1 do
        FNet.WriteInt16(ItemDescs[i].FormatCode);
    end;
  end;

begin
  PutMsgStart(PG_COMMAND_BIND);

  FNet.WriteString(GetPortalName(StatementID));
  FNet.WriteString(GetStatementName(StatementID));

  // params
  SendFormatCodes(Params);
  FNet.WriteWord(ParamsCount);
  try
    for i := 0 to ParamsCount - 1 do
      BindParamProc(FNet, i, Params[i]);
  except
    PutMsgEnd;
    FNet.ClearWriteBuffer;
    raise;
  end;

  // fields
  SendFormatCodes(Fields);

  PutMsgEnd;
end;

procedure TPgSQLProtocol30.ExecuteCommand(const StatementID: string; FetchSize: integer);
begin
  PutMsgStart(PG_COMMAND_EXECUTE);
  FNet.WriteString(GetPortalName(StatementID));
  FNet.WriteInt32(FetchSize);
  PutMsgEnd;
end;

procedure TPgSQLProtocol30.CloseStmt(Stmt: TPgSQLStatement);
begin
  if not Stmt.FSimpleQueryExecute then begin
    // Portal is required when Bind and Execute is sent to the server in defferent Net packects
//    if (Stmt.FStatementID <> '') and (FProtocolState <> psCopyIn) then
//      try
//        ClosePortal(Stmt);
//      except
//      end;
  end
  else
    inherited;
end;

procedure TPgSQLProtocol30.PrepareStmt(Stmt: TPgSQLStatement; const SQL: string;
  ParsedSQLType: TParsedSQLType; const ParamTypes: TIntegerDynArray);
var
  FinalSQL: string;
begin
  Assert(Stmt.FStatementID = '');
  SetProtocolState(psStmtPreparing, Stmt);

  if ParsedSQLType = qtCursor then
    FinalSQL := 'FETCH ALL FROM ' + SQL
  else
    FinalSQL := SQL;

  Stmt.FStatementID := GenerateStmtID;
  try
    ParseCommand(Stmt.FStatementID, FinalSQL, ParamTypes);
    DescribeCommand(Stmt.FStatementID);

    Sync;

    ProcessMessageQueue;
    ProcessMessageQueue;
  except
    CloseStmt(Stmt);
    raise;
  end;

  SetProtocolState(psIsReadyForQuery);
end;

procedure TPgSQLProtocol30.UnPrepareStmt(Stmt: TPgSQLStatement);
begin
  try
    if not Stmt.FSimpleQueryExecute and (Stmt.FStatementID <> '') then begin
      ClosePortalCommand(Stmt.FStatementID);
      CloseStatementCommand(Stmt.FStatementID);

      Sync;
    end;
  except
  end;
end;

procedure TPgSQLProtocol30.BindPreparedStmt(Stmt: TPgSQLStatement; BindParamProc: TBindParamProc);
begin
  // we should close portal before new bind
  // portal can be not close if statement was open in transaction
  // if we close not exist portal - we don't get any errors
  ClosePortalCommand(Stmt.FStatementID);

  BindCommand(Stmt.FStatementID, Stmt.FFields, Stmt.FParams, Stmt.FParamsCount, BindParamProc);
  Sync;
  ProcessMessageQueue;
end;

procedure TPgSQLProtocol30.ExecutePreparedStmt(Stmt: TPgSQLStatement);
begin
  SetProtocolState(psStmtExecuting, Stmt);

  ExecuteCommand(Stmt.FStatementID, Stmt.FFetchSize);
  Sync;
end;

procedure TPgSQLProtocol30.BindExecutePreparedStmt(Stmt: TPgSQLStatement; BindParamProc: TBindParamProc);
begin
  // we should close portal before new bind
  // portal can be not close if statement was open in transaction
  // if we close not exist portal - we don't get any errors
  ClosePortalCommand(Stmt.FStatementID);

  // Send Bind and Execute in the same Net packet increase performance highly !!!
  SetProtocolState(psStmtExecuting, Stmt);

  BindCommand(Stmt.FStatementID, Stmt.FFields, Stmt.FParams, Stmt.FParamsCount, BindParamProc);
  ExecuteCommand(Stmt.FStatementID, Stmt.FFetchSize);

  Sync;
  ProcessMessageQueue;
end;

procedure TPgSQLProtocol30.CallServerFunc(FuncOID: OID; InParams: TPgSQLFuncParams;
  var OutParam: TPgSQLFuncParam);
var
  i: integer;
  ParamsCount: integer;
begin
  SetProtocolState(psFunctionExecuting);
  ParamsCount := Length(InParams);

  PutMsgStart(PG_MSG_FUNCTION_CALL);

  FNet.WriteInt32(FuncOID);
  FNet.WriteInt16(1); //# of format codes
  FNet.WriteInt16(1); //format code: BINARY
  FNet.WriteInt16(ParamsCount);

  for i := 0 to ParamsCount - 1 do
    if InParams[i].IsNull then
      FNet.WriteInt32(-1)
    else
      case InParams[i].DataType of
        fdtInteger: begin
          FNet.WriteInt32(4);
          FNet.WriteInt32(InParams[i].VInteger);
        end;
        fdtBuffer: begin
          FNet.WriteInt32(InParams[i].Size);
          FNet.WriteBytes(InParams[i].VPointer, 0, InParams[i].Size);
        end;
      end;  

  FNet.WriteInt16(1); // result format code: BINARY
  PutMsgEnd;

  Hold;

  Assert(FProtocolState = psFunctionExecuted);

  FNet.ReadInt32; // packet length
  OutParam.Size :=  FNet.ReadInt32;
  case OutParam.DataType of
    fdtInteger: begin
      case OutParam.Size of
        2:
          OutParam.VInteger := Integer(FNet.ReadWord);
        4:
          OutParam.VInteger := FNet.ReadInt32;
      end;
    end;
    fdtBuffer:
      FNet.ReadBytes(OutParam.VPointer, 0, OutParam.Size);
  end;

  ProcessMessageQueue;
end;

procedure TPgSQLProtocol30.BeginCopyDataBlock(out Net: TPgSQLNet);
begin
  inherited BeginCopyDataBlock(Net);

  PutMsgStart(PG_MSG_COPY_DATA);
end;

procedure TPgSQLProtocol30.EndCopyDataBlock;
begin
  inherited;

  PutMsgEnd;
  Flush;
end;

procedure TPgSQLProtocol30.PutCopyEnd;
begin
  inherited;

  FNet.WriteAnsiChar(PG_MSG_COPY_DONE);
  FNet.WriteInt32(4);
  Flush;

  Sync;
end;

procedure TPgSQLProtocol30.PutMsgStart(MsgType: AnsiChar);
begin
  inherited;

  FNet.EnterSizeBlock;
end;

procedure TPgSQLProtocol30.PutMsgEnd;
begin
  FNet.LeaveSizeBlock(True);
end;

function TPgSQLProtocol30.ProcessMessage(Response: AnsiChar): Boolean;
begin
  Result := True;
  case Response of
    PG_MSG_BACKENDKEYDATA, PG_MSG_PARAMETER_STATUS, PG_MSG_EMPTY_QUERY_RESPONSE: begin
      FNet.ReadInt32;
      Result := inherited ProcessMessage(Response);
    end;
    PG_MSG_PARAMETER_DESCRIPTION:
      ReadParamDescs;
    PG_MSG_PARSE_COMPLETE: begin
      FNet.ReadInt32;
      Result := False;
    end;
    PG_MSG_BIND_COMPLETE: begin
      FNet.ReadInt32;
      Result := False;
    end;
    PG_MSG_CLOSE_COMPLETE:
      FNet.ReadInt32;
    PG_MSG_READY_FOR_QUERY: begin
      FNet.ReadInt32; // skip size
      FTxnStatus := FNet.ReadAnsiChar;
      Result := inherited ProcessMessage(Response);
    end;
    PG_MSG_COPYIN_RESPONSE: begin
      ReadCopyInResponse;
      Result := inherited ProcessMessage(Response);
    end;
    PG_MSG_PORTAL_SUSPENDED: begin
      if FActiveStmt.FSimpleQueryExecute then
        Result := inherited ProcessMessage(Response)
      else begin
        inherited ProcessMessage(Response);
        Result := True;
      end;
    end;
    PG_MSG_SSPI_CONTINUE:
      Result := True;
  else
    Result := inherited ProcessMessage(Response);
  end;
end;

function TPgSQLProtocol30.GetSize: integer;
begin
  Result := FNet.ReadInt32;
end;

function TPgSQLProtocol30.ReadError(IsError: Boolean; DisableUnicode: Boolean): EPgError;
var
  Size: Integer;
  ParamChar: AnsiChar;
  ParamValue: string;

  Severity: TPgSeverity;
  Msg: string;

  ErrorCode: string;
  DetailMsg: string;
  Hint: string;
  Position: Integer;
  LineNumber: Integer;
  CallStack: string;
  FileName: string;
  Proc: string;
  OldUseUnicode: boolean;
begin
  Size := GetSize;
  OldUseUnicode := FNet.UseUnicode;

  try
  {$IFDEF MSWINDOWS}
    if not OldUseUnicode and (FMessagesCharset <> '') and (UpperCase(FMessagesCharset) <> 'UTF8') then
      FNet.UseUnicode := pos(FMessagesCharset, DetectEncoding) <= 0;
  {$ENDIF}

    if DisableUnicode then
      FNet.UseUnicode := False;

    // Check the messageLength value. If it is 1178686529, this would be the
    // "FATA" string
    if Size = 1178686529 then begin
      Msg := 'FATA' + FNet.ReadString(-1);

      SplitErrorMsg(Msg, Severity);

      Result := EPgError.Create(Severity, Msg);
    end
    else begin
      Position := 0;
      LineNumber := 0;

      while True do begin
        ParamChar := FNet.ReadAnsiChar;
        if ParamChar = {$IFNDEF NEXTGEN}#0{$ELSE}0{$ENDIF} then
          Break;

        ParamValue := FNet.ReadString(-1);
        case ParamChar of
          PG_ERROR_FIELD_SEVERITY:
            Severity := StringToSeverity(ParamValue);
          PG_ERROR_FIELD_CODE: begin
            ErrorCode := ParamValue;
            if Severity = {$IFDEF UNIDACPRO}PgErrorUni{$ELSE}PgError{$ENDIF}.sUnknown then
              Severity := ErrorCodeToSeverity(ErrorCode);
          end;
          PG_ERROR_FIELD_MESSAGE:
            Msg := ParamValue;
          PG_ERROR_FIELD_DETAILS:
            DetailMsg := ParamValue;
          PG_ERROR_FIELD_HINT:
            Hint := ParamValue;
          PG_ERROR_FIELD_POSITION:
            Position := StrToInt(ParamValue);
          PG_ERROR_FIELD_LINE:
            LineNumber := StrToInt(ParamValue);
          PG_ERROR_FIELD_WHERE:
            CallStack := ParamValue;
          PG_ERROR_FIELD_FILE:
            FileName := ParamValue;
          PG_ERROR_FIELD_ROUTINE:
            Proc := ParamValue;
        end;
      end;

      if Severity = {$IFDEF UNIDACPRO}PgErrorUni{$ELSE}PgError{$ENDIF}.sUnknown then
        Severity := {$IFDEF UNIDACPRO}PgErrorUni{$ELSE}PgError{$ENDIF}.sError;

      Result := EPgError.Create(Severity, ErrorCode, Msg, DetailMsg,
        Hint, CallStack, FileName, Proc, Position, LineNumber);
    end;

    if IsError then
      SetProtocolState(psError);
  finally
    FNet.UseUnicode := OldUseUnicode;
  end;
end;

procedure TPgSQLProtocol30.SendStartUpMsg(const Database, Username, ApplicationName: string);
const
  ProtocolVersion30 = $30000;
var
  User: string;
{$IFDEF MSWINDOWS}
  GetUserNameExProc: TGetUserNameEx;
  Buf: array[0..255]of Char;
  n: Cardinal;
  Domain: string;
{$ENDIF}
begin
  User := UserName;
{$IFDEF MSWINDOWS}
  if (User = '') and (hSecure32Lib <> 0) then begin
    GetUserNameExProc := GetProcAddress(hSecure32Lib, {$IFDEF UNICODE}'GetUserNameExW'{$ELSE}'GetUserNameExA'{$ENDIF});
    if Assigned(GetUserNameExProc) then begin
      n := SizeOf(Buf);
      if GetUserNameExProc(2{NameSamCompatible}, Buf, n) then begin
        User := string(Buf);
        n := pos('\', User);
        if n > 0 then begin
          Domain := Copy(User, 1, n - 1);
          Delete(User, 1, n);
          User := User + '@' + Domain;
        end;
      end;
    end;
  end;
{$ENDIF}

  FNet.EnterSizeBlock;
  FNet.WriteInt32(protocolVersion30);
  FNet.WriteStringAsBytes(Encoding.UTF8.GetBytes('user'));
  FNet.WriteStringAsBytes(Encoding.UTF8.GetBytes(User));
  FNet.WriteStringAsBytes(Encoding.UTF8.GetBytes('database'));
  FNet.WriteStringAsBytes(Encoding.UTF8.GetBytes(Database));
  // ApplicationName was supported in PostgreSQL 9.0
  if ApplicationName <> '' then begin
    FNet.WriteStringAsBytes(Encoding.UTF8.GetBytes('application_name'));
    FNet.WriteStringAsBytes(Encoding.UTF8.GetBytes(ApplicationName));
  end;
  FNet.WriteByte(0);
  FNet.LeaveSizeBlock(True);
  Flush;
end;

procedure TPgSQLProtocol30.AuthenticateClearText(const Password: string);
begin
  PutMsgStart(PG_MSG_PASSWORD);
  FNet.WriteStringAsBytes(Encoding.UTF8.GetBytes(Password));
  PutMsgEnd;

  Flush;
end;

procedure TPgSQLProtocol30.AuthenticateCrypt(const Password: string);
var
  Salt,
  Crypted: TBytes;
begin
  SetLength(Salt, 2);
  FNet.ReadBytes(TValueArr(Salt), 0, 2);
  Crypted := TUnixCrypt.Crypt(Salt, Encoding.UTF8.GetBytes(Password));

  PutMsgStart(PG_MSG_PASSWORD);
  if Length(Crypted) > 0 then
    FNet.WriteBytes(Crypted);
  FNet.WriteByte(0);
  PutMsgEnd;
  Flush;
end;

procedure TPgSQLProtocol30.AuthenticateMD5(const UserName, Password: string);
var
  Salt: TBytes;
  PasswordHash: TBytes;
begin
  SetLength(Salt, 4);
  FNet.ReadBytes(TValueArr(Salt), 0, 4);
  PasswordHash := CalMD5PasswordHash(UserName, Password, Salt);

  PutMsgStart(PG_MSG_PASSWORD);
  FNet.WriteBytes(PasswordHash);
  FNet.WriteByte(0);
  PutMsgEnd;
  Flush;
end;

function TPgSQLProtocol30.CalcSHA256Hash(const Data: TBytes): TBytes;
var
  Hash: THash_SHA2_256;
begin
  Hash := THash_SHA2_256.Create;
  try
    Result := Hash.ComputeHash(Data);
  finally
    Hash.Free;
  end;
end;

function TPgSQLProtocol30.CalcHMAC(const Key, Msg: TBytes): TBytes;
const
  BlockSize = 64;
  HashLen = 32;
var
  KeyHash, IKeyPad, OKeyPad: TBytes;
  KeyLen, MsgLen, i: integer;
begin
  KeyLen := Length(Key);

  if KeyLen > BlockSize then begin
    KeyHash := CalcSHA256Hash(Key);
    KeyLen := HashLen;
  end
  else
    KeyHash := Key;

  MsgLen := Length(Msg);
  SetLength(IKeyPad, BlockSize + MsgLen);
  SetLength(OKeyPad, BlockSize + HashLen);
  for i := 0 to KeyLen - 1 do begin
    IKeyPad[i] := byte(KeyHash[i] xor $36);
    OKeyPad[i] := byte(KeyHash[i] xor $5C);
  end;
  for i := KeyLen to BlockSize - 1 do begin
    IKeyPad[i] := $36;
    OKeyPad[i] := $5C;
  end;

  Buffer.BlockCopy(Msg, 0, IKeyPad, BlockSize, MsgLen);
  IKeyPad := CalcSHA256Hash(IKeyPad);
  Buffer.BlockCopy(IKeyPad, 0, OKeyPad, BlockSize, HashLen);
  Result := CalcSHA256Hash(OKeyPad);
end;

function TPgSQLProtocol30.CalcPBKDF2(const Password, Salt: TBytes; Iterations, KeyLength: Cardinal): TBytes;
const
  HashLen = 32;
var
  BlockCount,
  BlockNumber,
  SaltLen, i, j, k: Cardinal;
  SaltBlock, Block: TBytes;
begin
  BlockCount := KeyLength div HashLen;
  if (KeyLength mod HashLen) <> 0 then Inc(BlockCount);
  SetLength(Result, BlockCount * HashLen);

  SaltLen := Length(Salt);
  SetLength(SaltBlock, SaltLen + 4);
  Buffer.BlockCopy(Salt, 0, SaltBlock, 0, SaltLen);

  i := 0;
  BlockNumber := 0;
  SetLength(Block, 0);
  while (i < KeyLength) do begin
    inc(BlockNumber);

    SaltBlock[SaltLen] := byte(BlockNumber shr 24);
    SaltBlock[SaltLen + 1] := byte(BlockNumber shr 16);
    SaltBlock[SaltLen + 2] := byte(BlockNumber shr 8);
    SaltBlock[SaltLen + 3] := byte(BlockNumber);
    Block := CalcHMAC(Password, SaltBlock);

    Buffer.BlockCopy(Block, 0, Result, 0, HashLen);
    for j := 0 to Iterations - 2 do begin
      Block := CalcHMAC(Password, Block);
      for k := 0 to HashLen - 1 do
        Byte(Result[i + k]) := Byte(Result[i + k]) xor Byte(Block[k]);
    end;

    i := i + HashLen;
  end;

  SetLength(Result, KeyLength);
end;

procedure TPgSQLProtocol30.AuthenticateScram(const Mechanizm, UserName, Password: string);
var
  g: TGUID;
  n, i, j, Iterations: integer;
  ClientFirstMessage,
  ClientAuthData,
  ServerFirstMessage,
  ServerNonce,
  Salt,
  SaltedPassword,
  ClientKey,
  StoredKey,
  AuthMessage,
  ClientSignature,
  ClientFinalMessage,
  ServerFinalMessage,
  ServerKey,
  ServerSignature: TBytes;
  ClientNonce: string;
  Response: AnsiChar;
  Builder: BytesBuilder;
begin
  CreateGUID(g);
  ClientNonce := GUIDToString(g);
  ClientNonce := Copy(StringReplace(ClientNonce, '-', '', [rfReplaceAll]), 2, 24);

  ClientFirstMessage := Encoding.ANSI.GetBytes('n=,r=' + ClientNonce);
  Builder := BytesBuilder.Create(1024);
  try
    Builder.Append(Encoding.ANSI.GetBytes(Mechanizm));
    Builder.Append(0);
    Builder.Append(0);
    Builder.Append(0);
    Builder.Append(0);
    Builder.Append(Encoding.ANSI.GetBytes(' n,,'));
    Builder.Append(ClientFirstMessage);
    ClientAuthData := Builder.ToBytes;
  finally
    Builder.Free;
  end;

  FNet.WriteAnsiChar(PG_MSG_PASSWORD);
  FNet.WriteInt32(Length(ClientAuthData) + SizeOf(integer));
  FNet.WriteBytes(ClientAuthData);
  Flush;

  Response := {$IFDEF NEXTGEN}AnsiChar{$ENDIF}(#0);
  if FNet.GetReadBufferAvailable > 0 then
    Response := FNet.ReadAnsiChar;
  if Response = PG_MSG_SCRAM_CONTINUE then
    ProcessMessage(Response)
  else
    ProcessMessageQueue(PG_MSG_SCRAM_CONTINUE);

  n := GetSize - 2 * SizeOf(integer);
  FNet.ReadInt32; // ???  integer = 11
  SetLength(ServerFirstMessage, n);
  FNet.ReadBytes(@ServerFirstMessage[0], 0, n);

  i := 0;
  while i < n do begin
    case ServerFirstMessage[i] of
      Ord('r'): begin
        Inc(i, 2);
        j := i;
        while (i < n) and (ServerFirstMessage[i] <> Ord(',')) do
          Inc(i);
        SetLength(ServerNonce, i - j);
        Buffer.BlockCopy(ServerFirstMessage, j, ServerNonce, 0, i - j);
        Inc(i);
      end;
      Ord('s'): begin
        Inc(i, 2);
        j := i;
        while (i < n) and (ServerFirstMessage[i] <> Ord(',')) do
          Inc(i);
        SetLength(Salt, i - j);
        Buffer.BlockCopy(ServerFirstMessage, j, Salt, 0, i - j);
        Inc(i);
      end;
      Ord('i'): begin
        Inc(i, 2);
        TryStrToInt(Encoding.ANSI.GetString(ServerFirstMessage, i, n - i), Iterations);
        Break;
      end;
    else
      raise Exception.Create(sUnexpectedServerResponse);
    end;
  end;

  if (Length(ServerNonce) = 0) or (Length(Salt) = 0) or (Iterations = 0) then
    raise Exception.Create(SAuthenticationFailed);

  SaltedPassword := CalcPBKDF2(Encoding.UTF8.GetBytes(Password), TBase64.Decode(Salt), Iterations, 32);
  ClientKey := CalcHMAC(SaltedPassword, Encoding.ANSI.GetBytes('Client Key'));
  StoredKey := CalcSHA256Hash(ClientKey);

  Builder := BytesBuilder.Create(1024);
  try
    Builder.Append(ClientFirstMessage);
    Builder.Append(Encoding.ANSI.GetBytes(','));
    Builder.Append(ServerFirstMessage);
    Builder.Append(Encoding.ANSI.GetBytes(',c=biws,r='));
    Builder.Append(ServerNonce);
    AuthMessage := Builder.ToBytes;
  finally
    Builder.Free;
  end;

  ClientSignature := CalcHMAC(StoredKey, AuthMessage);
  for i := 0 to 31 do
    ClientKey[i] := byte(ClientKey[i] xor ClientSignature[i]);

  Builder := BytesBuilder.Create(1024);
  try
    Builder.Append(Encoding.ANSI.GetBytes('c=biws,r='));
    Builder.Append(ServerNonce);
    Builder.Append(Encoding.ANSI.GetBytes(',p='));
    Builder.Append(TBase64.Encode(ClientKey));
    ClientFinalMessage := Builder.ToBytes;
  finally
    Builder.Free;
  end;

  FNet.WriteAnsiChar(PG_MSG_PASSWORD);
  FNet.WriteInt32(Length(ClientFinalMessage) + SizeOf(integer));
  FNet.WriteBytes(ClientFinalMessage);
  Flush;

  Response := {$IFDEF NEXTGEN}AnsiChar{$ENDIF}(#0);
  if FNet.GetReadBufferAvailable > 0 then
    Response := FNet.ReadAnsiChar;
  if Response = PG_MSG_SCRAM_CONTINUE then
    ProcessMessage(Response)
  else
    ProcessMessageQueue(PG_MSG_SCRAM_CONTINUE);

  n := GetSize - 2 * SizeOf(integer);
  FNet.ReadInt32; // ???  integer = 12
  SetLength(ServerFinalMessage, n);
  FNet.ReadBytes(@ServerFinalMessage[0], 0, n);

  ServerKey := CalcHMAC(SaltedPassword, Encoding.ANSI.GetBytes('Server Key'));
  ServerSignature := CalcHMAC(ServerKey, AuthMessage);

  if Encoding.ANSI.GetString(ServerFinalMessage) <> ('v=' + Encoding.ANSI.GetString(TBase64.Encode(ServerSignature))) then
    raise Exception.Create(SAuthenticationFailed);
end;

{$IFDEF MSWINDOWS}
procedure TPgSQLProtocol30.AuthenticateSSPI;
var
  ClientAuthData,
  ServerAuthData: TBytes;
  n,
  LastError: integer;
begin
{$IFNDEF VER9P}
  SetLength(ServerAuthData, 0); // anti-warning Delphi 6
{$ENDIF}
  LastError := FNTLMAuth.Initialize;
  if LastError <> 0 then
    raise Exception.Create(SysErrorMessage(LastError));

  LastError := FNTLMAuth.StartAuthentication(ClientAuthData);
  if LastError <> 0 then
    raise Exception.Create(SysErrorMessage(LastError));

  FNet.WriteByte(PG_SSPI_REQUEST_CODE);
  FNet.WriteInt32(Length(ClientAuthData) + SizeOf(integer));
  FNet.WriteBytes(ClientAuthData);
  Flush;
  ProcessMessageQueue(PG_MSG_SSPI_CONTINUE);

  n := GetSize - 2 * SizeOf(integer);
  FNet.ReadInt32; // ???  integer = 8
  SetLength(ServerAuthData, n);
  FNet.ReadBytes(@ServerAuthData[0], 0, n);

  LastError := FNTLMAuth.FinishAuthentication(ServerAuthData, ClientAuthData);
  if LastError <> 0 then
    raise Exception.Create(SysErrorMessage(LastError));

  FNet.WriteByte(PG_SSPI_REQUEST_CODE);
  FNet.WriteInt32(Length(ClientAuthData) + SizeOf(integer));
  FNet.WriteBytes(ClientAuthData);
  Flush;
end;
{$ENDIF}

procedure TPgSQLProtocol30.ReadParamDescs;
var
  i: Integer;
begin
  Assert(FActiveStmt <> nil);
  FNet.ReadInt32; // skip size

  FActiveStmt.FParamsCount := FNet.ReadWord;
  SetLength(FActiveStmt.FParams, FActiveStmt.FParamsCount);

  for i := 0 to FActiveStmt.FParamsCount - 1 do
    FActiveStmt.FParams[i].TypeOid := FNet.ReadInt32;
end;

procedure TPgSQLProtocol30.ReadColDescs;
var
  i: Integer;
begin
  Assert(FActiveStmt <> nil);
  FNet.ReadInt32; // skip size

  FActiveStmt.FFieldsCount := FNet.ReadWord;
  SetLength(FActiveStmt.FFields, FActiveStmt.FFieldsCount);
  for i := 0 to FActiveStmt.FFieldsCount - 1 do
    with FActiveStmt.FFields[i] do begin
      FieldName := FNet.ReadString(-1);
      TableOid := FNet.ReadInt32;
      TableCol := FNet.ReadInt16;
      TypeOid := FNet.ReadInt32;
      TypeSize := FNet.ReadInt16;
      TypeModifier := FNet.ReadInt32;
      FormatCode := FNet.ReadInt16;
    end;
end;

procedure TPgSQLProtocol30.FetchRow(Stmt: TPgSQLStatement; RowNo: integer; FetchBlock: IntPtr;
  FetchFieldProc: TFetchFieldProc);
var
  i: integer;
  Size: integer;
begin
  Size := GetSize;

  if @FetchFieldProc = nil then begin
    FNet.FlushReceive(Size - 4);
    Exit;
  end;

  FNet.ReadWord; // fields count

  for i := 0 to Stmt.FFieldsCount - 1 do begin
    Size := FNet.ReadInt32;

    FetchFieldProc(FNet, Size, FetchBlock, RowNo, i);
  end;
end;

procedure TPgSQLProtocol30.ReadNotifications;
var
  PID: integer;
  Name,
  PayLoad: string;
begin
  FNet.ReadInt32;
  PID := FNet.ReadInt32;
  Name := FNet.ReadString(-1);
  PayLoad := FNet.ReadString(-1); // supported since PostgreSQL 9.0 (before is empty always)
  if Assigned(FOnNotification) then
    FOnNotification(Name, PID, PayLoad);
end;

procedure TPgSQLProtocol30.ReadCopyInResponse;
var
  ColCount, i: integer;
begin
  FNet.ReadInt32;
  FNet.ReadByte; // binaryTuples
  ColCount := FNet.ReadInt16;
  for i := 0 to ColCount - 1 do
    FNet.ReadInt16; // fformat
end;

procedure TPgSQLProtocol30.Hold;
begin
  HoldCommand;

  Flush;

  ProcessMessageQueue;
end;

procedure TPgSQLProtocol30.Sync;
begin
  SyncCommand;
  Flush;

  ProcessMessageQueue;
end;

procedure TPgSQLProtocol30.Ping(ProcessResponse: boolean = True);
begin
  SyncCommand;
  Flush;

  if ProcessResponse then
    ProcessMessageQueue;
end;

{ BytesBuilder }

constructor BytesBuilder.Create(Capacity: Integer);
begin
  inherited Create;

  FActualLength := 0;
  SetLength(FBuffer, Capacity);
end;

procedure BytesBuilder.SetActualLength(Value: Integer);
var
  l: Integer;
begin
  l := System.Length(FBuffer);
  if l - FActualLength < Value then
    SetLength(FBuffer, FActualLength + Value + l);
  FActualLength := Value;
end;

procedure BytesBuilder.Append(Value: TBytes);
var
  l, ls: Integer;
begin
  ls := System.Length(value);
  if ls = 0 then
    Exit;

  l := System.Length(FBuffer);
  if l - FActualLength < ls then
    SetLength(FBuffer, FActualLength + ls + l);
  Move(Value[0], FBuffer[FActualLength], ls);
  Inc(FActualLength, ls);
end;

procedure BytesBuilder.Append(Value: byte);
var
  l: Integer;
begin
  l := System.Length(FBuffer);
  if l - FActualLength < 1 then
    SetLength(FBuffer, FActualLength + l + 1);
  Move((@Value)^, FBuffer[FActualLength], 1);
  Inc(FActualLength);
end;

function BytesBuilder.ToBytes: TBytes;
begin
  SetLength(Result, FActualLength);
  if FActualLength > 0 then
    Move(FBuffer[0], Result[0], FActualLength);
end;

end.

