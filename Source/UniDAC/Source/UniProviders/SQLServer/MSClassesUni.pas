
//////////////////////////////////////////////////
//  SQL Server Data Access Components
//  Copyright © 1998-2016 Devart. All right reserved.
//  SDAC Base level
//////////////////////////////////////////////////

{$I Sdac.inc}
unit MSClassesUni;

interface

{$IFNDEF LITE}
  {$DEFINE USE_CRTHREAD}
{$ELSE}
//{$IFNDEF POSIX}
  {$DEFINE USE_CRTHREAD}
//{$ENDIF}
{$ENDIF}

uses
{$IFDEF MSWINDOWS}
  Windows, ActiveX,
{$ENDIF}
  SysUtils, Classes, Variants, FMTBcd, SyncObjs,
{$IFNDEF FPC}
  DBConsts,
{$ENDIF}
{$IFDEF USE_DB_ERROR}
  DB, DBAccess,
{$ENDIF}
{$IFDEF MSWINDOWS}{$IFNDEF LITE}
  {$IFNDEF UNIDACPRO}MSUDT{$ELSE}MSUDTUni{$ENDIF},
{$ENDIF}{$ENDIF}
{$IFNDEF LITE}
  CRDataTypeMap,
  {$IFNDEF UNIDACPRO}MSDataTypeMap,{$ELSE}MSDataTypeMapUni,{$ENDIF}
{$ENDIF}
  DAConsts, CLRClasses, CRTypes, CRFunctions, CRParser, CRVio,
  MemUtils, MemData, CRAccess,
{$IFNDEF UNIDACPRO}
  {$IFDEF USE_CRTHREAD}CRThread, {$ENDIF}MSConsts, OLEDBC;
{$ELSE}
  CRThreadUni, MSConstsUni, OLEDBCUni;
{$ENDIF}

const
  MaxNonBlobFieldLen = 8000;  // Maximum length of "char", "varchar", "nchar", "nvarchar", fields
  LeftQuote = '[';
  RightQuote = ']';
  EmptyString = '';
  EmptyWString = WideString('');

{ internal sub data types }
  sdtWide = $8000;
  sdtMSUDT = 101;
  sdtNumeric = 102;

  BytesByRef = [dtBlob, dtBytes, dtVarBytes];
  CharsByRef = [dtMemo, dtWideMemo, dtXML, dtString, dtWideString];

  DefaultSDACDatabase = 'master';
  DefaultSDACSchema = 'dbo';
  DefaultSDACPort = 1433;
  DefaultSDACUdpPort = 1434;
  DefaultPacketSize = 4096;
  // Compact Edition specific
  DefaultMaxDatabaseSize = 128;
  DefaultMaxBufferSize = 640;
  DefaultTempFileMaxSize = 128;
  DefaultDefaultLockEscalation = 100;
  DefaultDefaultLockTimeout = 2000;
  DefaultAutoShrinkThreshold = 60;
  DefaultFlushInterval = 10;

type
  TMSProvider = (prAuto, prSQL, prNativeClient, prCompact, prDirect);

  TMSInitMode = (imReadOnly, imReadWrite, imExclusive, imShareRead);

  TMSAuthentication = (auWindows, auServer);

  TNativeClientVersion = (ncAuto, nc2005, nc2008, nc2012);

  TApplicationIntent = (aiReadWrite, aiReadOnly);

  TCompactVersion = (cvAuto, cv30, cv35, cv40);

  TCompactCommitMode = (cmAsynchCommit, cmSynchCommit);

  TMSOutputEncoding = (oeANSI, oeUTF8, oeUnicode);

  TMSLastIdentityValueFunction = (vfScopeIdentity, vfIdentCurrent, vfIdentity);

const
  DefaultInitMode = imReadWrite;
  DefValProvider = prAuto;
  DefValProviderCompact = prCompact;
  DefValAuthentication = auServer;
  DefaultTransactionCommitMode = cmAsynchCommit;
  DefValForceCreateDatabase = True;
  DefValApplicationIntent = aiReadWrite;

type
  TMSCursorType = (ctDefaultResultSet, ctStatic, ctKeyset, ctDynamic, ctBaseTable);
  TMSCursorTypes = set of TMSCursorType;
const
  ctTableType = 10;
  ServerCursorTypes: TMSCursorTypes = [ctStatic, ctKeyset, ctDynamic];

type
  TRunMethod = procedure of object;

{$IFDEF USE_CRTHREAD}
  TMSThreadWrapper = class(TCRThreadWrapper)
  protected
    FCommand: TCRCommand;
    FRunMethod: TRunMethod;
    procedure InternalExecute; override;
    function CloneException(E: Exception): Exception; override;
  public
    constructor Create(Command: TCRCommand; RunMethod: TRunMethod);
  end;
{$ENDIF}

  TMSInfoMessageProc = procedure (E: {$IFNDEF USE_DB_ERROR}Exception{$ELSE}EDAError{$ENDIF}) of object;
  // TMSErrorProc = procedure (E: {$IFNDEF USE_DB_ERROR}Exception{$ELSE}EDAError{$ENDIF}; var Fail: boolean) of object;

  TCursorTypeChangedProc = procedure of object;

  TMSFieldDesc = class(TCRFieldDesc)
  protected
  {$IFNDEF LITE}
  {$IFDEF MSWINDOWS}
    FUDTDispatcher: TUDTDispatcher;
  {$ENDIF}
  {$ENDIF}
    FAssemblyTypename: string;
    FBaseCatalogName: string;
    FBaseSchemaName: string;
    FBaseTableName: string;
    FIsTimestamp: boolean;
    FIsLong: boolean;
    FXMLSchemaCollectionCatalogName: string;
    FXMLSchemaCollectionSchemaName: string;
    FXMLSchemaCollectionName: string;
    FXMLTyped: boolean;
    FUDTSchemaname: string;
    FUDTName: string;
    FUDTCatalogname: string;

  public
    destructor Destroy; override;

    property BaseCatalogName: string read FBaseCatalogName write FBaseCatalogName;
    property BaseSchemaName: string read FBaseSchemaName write FBaseSchemaName;
    property BaseTableName: string read FBaseTableName write FBaseTableName;
    property IsTimestamp: boolean read FIsTimestamp write FIsTimestamp;
    property IsLong: boolean read FIsLong write FIsLong;

    property XMLSchemaCollectionCatalogName: string read FXMLSchemaCollectionCatalogName write FXMLSchemaCollectionCatalogName;
    property XMLSchemaCollectionSchemaName: string read FXMLSchemaCollectionSchemaName write FXMLSchemaCollectionSchemaName;
    property XMLSchemaCollectionName: string read FXMLSchemaCollectionName write FXMLSchemaCollectionName;
    property XMLTyped: boolean read FXMLTyped write FXMLTyped;

    property UDTSchemaname: string read FUDTSchemaname write FUDTSchemaname;
    property UDTName: string read FUDTName write FUDTName;
    property UDTCatalogname: string read FUDTCatalogname write FUDTCatalogname;

    property AssemblyTypename: string read FAssemblyTypename write FAssemblyTypename;
  {$IFNDEF LITE}
  {$IFDEF MSWINDOWS}
    property UDTDispatcher: TUDTDispatcher read FUDTDispatcher write FUDTDispatcher;
  {$ENDIF}
  {$ENDIF}
  end;

  TMSSQLConnectionOptions = record
    ApplicationIntent: TApplicationIntent;
    ApplicationName: string;
    Authentication: TMSAuthentication;
    AutoShrinkThreshold: integer;
    AutoTranslate: boolean;
    BCDPrecision: integer;
    BCDScale: integer;
    CompactVersion: TCompactVersion;
    ConnectionTimeout: integer;
    DefaultLockEscalation: integer;
    DefaultLockTimeout: integer;
    Encrypt: boolean;
    FailoverPartner: string;
    FlushInterval: integer;
    ForceCreateDatabase: boolean;
    InitialFileName: string;
    InitMode: TMSInitMode;
    Language: string;
    LocaleIdentifier: cardinal;
    LockEscalation: integer;
    LockTimeout: integer;
    MaxBufferSize: integer;
    MaxDatabaseSize: integer;
    MultipleActiveResultSets: boolean;
    MultipleConnections: boolean;
    NativeClientVersion: TNativeClientVersion;
    NetworkLibrary: string;
    OldPassword: string;
    PacketSize: integer;
    PersistSecurityInfo: boolean;
    QuotedIdentifier: boolean;
    SetLockTimeout: boolean; // UniDAC behavior
    TempFileDirectory: string;
    TempFileMaxSize: integer;
    TransactionCommitMode: TCompactCommitMode;
    TrustServerCertificate: boolean;
    WideMemos: boolean;
    WorkstationID: string;
  end;

  TMSSQLConnection = class;

  TMSSQLConnector = class
  protected
    {$IFDEF AUTOREFCOUNT}[weak]{$ENDIF}
    FOwner: TMSSQLConnection;

  public
    constructor Create(Owner: TMSSQLConnection); virtual;

    procedure Connect; virtual; abstract;
    procedure Disconnect; virtual; abstract;

    procedure AssignConnect(Source: TMSSQLConnector); virtual; abstract;
    class function CloneException(E: Exception): Exception; virtual;

    procedure SetBrowseMode; virtual;
    procedure SetLockTimeout(Timeout: Integer); virtual;
    procedure SetDatabase(const Value: string); virtual; abstract;

    function GetServerName: string; virtual; abstract;
    function GetServerVersion: string; virtual; abstract;
    function GetServerMajorVer: integer; virtual; abstract;

    function GetClientVersion: string; virtual; abstract;
    function GetClientVersionFull: string; virtual;
    function ClientMajorVer: integer; virtual; abstract;

  {$IFNDEF LITE}
  {$IFDEF MSWINDOWS}
    procedure Enlist(Transaction: TMTSTransaction); virtual; abstract;
    procedure UnEnlist(Transaction: TMTSTransaction); virtual; abstract;
  {$ENDIF}
  {$ENDIF}

    property Connection: TMSSQLConnection read FOwner;
  end;

  TMSSQLConnection = class(TCRConnection)
  private
    FInGetServerEdition: boolean;
  protected
    FConnector: TMSSQLConnector;

    FCommand: TCRCommand; // Used for ExecSQL. Created on first use

    FOnInfoMessage: TMSInfoMessageProc;
    FProvider: TMSProvider;
    FIPVersion: TIPVersion;
    FHost: string;
    FInstanceName: string;
    FDatabase: string;
    FPort: integer;
    FServerEdition: string;
    FIsSQLAzureEdition: boolean;

    procedure SetProvider(const Value: TMSProvider);
    procedure SetQuotedIdentifier(const Value: boolean);
    procedure SetBrowseMode;
    procedure SetLockTimeout(Timeout: Integer);
    procedure SetDatabase(const Value: string);

    procedure CreateConnector;
    function GetServerEdition: string;

  {$IFNDEF LITE}
  {$IFDEF MSWINDOWS}
    procedure Enlist(Transaction: TMTSTransaction); override;
    procedure UnEnlist(Transaction: TMTSTransaction); override;
  {$ENDIF}
  {$ENDIF}

    property EnableBCD;
    property EnableFMTBCD;

  public
    Options: TMSSQLConnectionOptions;

    constructor Create; override;
    destructor Destroy; override;

    function GetCommandClass: TCRCommandClass; override;
    function GetRecordSetClass: TCRRecordSetClass; override;
    function GetTransactionClass: TCRTransactionClass; override;
  {$IFNDEF LITE}
    function GetLoaderClass: TCRLoaderClass; override;
    function GetMetaDataClass: TCRMetaDataClass; override;
    class function GetMapRulesClass: TCRMapRulesClass; override;
  {$ENDIF}

    function GetCommand: TCRCommand;

    procedure Assign(Source: TCRConnection); override;
    procedure AssignConnect(Source: TCRConnection); override;

    procedure Connect(const ConnectString: string); override;
    procedure Disconnect; override;

    procedure SetServer(const Value: string); override;

    function GetProp(Prop: integer; out Value: variant): boolean; override;
    function SetProp(Prop: Integer; const Value: variant): boolean; override;

    procedure ExecSQL(const Text: string);
    function CheckIsValid: boolean; override;
    procedure Ping; override;
    function IsSQLAzureEdition: boolean;
    function CanChangeDatabase: boolean; override;
    procedure SetIsolationLevel(const Value: TCRIsolationLevel); override;

    function GetServerVersion: string; override;
    function GetServerVersionFull: string; override;
    function ServerMajorVer: integer;

    function GetClientVersion: string; override;
    function GetClientVersionFull: string;
    function ClientMajorVer: integer;

    property Provider: TMSProvider read FProvider;
    property IPVersion: TIPVersion read FIPVersion;
    property Database: string read FDatabase write FDatabase;
    property InstanceName: string read FInstanceName;
    property Host: string read FHost;
    property Port: integer read FPort write FPort;
    property OnInfoMessage: TMSInfoMessageProc read FOnInfoMessage write FOnInfoMessage;

    property Connector: TMSSQLConnector read FConnector;
  end;

  TMSSQLCommand = class(TCRCommand)
  protected
    {$IFDEF AUTOREFCOUNT}[weak]{$ENDIF}
    FConnection: TMSSQLConnection;
    FIsSProc: boolean;
    FCursorState: TCursorState;
    FSensibleBCDMapping: boolean;
    FNonBlocking: boolean;
    FCommandTimeout: integer;
    FUseDescribeParams: boolean;
    FBreakExecCS: TCriticalSection;
    FWaitForBreak: boolean;

    procedure CheckSQLParamType(ParsedSQL: StringBuilder; Parser: TSQLParser; Param: TParamDesc); override;

    function GetBatchSQL(Iters: integer): string; reintroduce;

  public
    constructor Create; override;
    destructor Destroy; override;

    class function GetTableInfoClass: TTableInfoClass; override;
    class function GetSQLInfoClass: TSQLInfoClass; override;
    class function GetParserClass: TSQLParserClass; override;
    class function GetParamDescClass: TParamDescClass; override;
  {$IFNDEF LITE}
    class function GetMapRulesClass: TCRMapRulesClass; override;
  {$ENDIF}

    procedure SetConnection(Value: TCRConnection); override;

    function CalcEnableBCD: boolean;
    function CalcEnableFMTBCD: boolean;

    function HasNextResult: boolean; virtual; abstract;
    function CheckNextResult: boolean; virtual; abstract;

    function GetCursorState: TCursorState; override;
    procedure SetCursorState(Value: TCursorState); override;

    function GetProp(Prop: integer; out Value: variant): boolean; override;
    function SetProp(Prop: integer; const Value: variant): boolean; override;
  end;

  TMSSQLRecordSet = class(TCRRecordSet)
  protected
    FCommand: TMSSQLCommand;

    FUniqueRecords: Boolean;
    FHideSystemUniqueFields: Boolean;
    FWideStrings: Boolean;
    FWideMemos: Boolean;
    FDisableMultipleResults: Boolean;
    FCursorType: TMSCursorType;
    FCursorUpdate: Boolean;
    FCursorTypeChanged: TCursorTypeChangedProc;
    FBaseTableName: string;
    FDisconnectedMode: boolean;

    FroAfterUpdate: boolean; // DataSet.RefreshOptions.roAfterUpdate
    FTimestampField: TCRFieldDesc;
  {$IFDEF USE_CRTHREAD}
    FFetchExecutor: TMSThreadWrapper;
  {$ENDIF}

    // Bookmarks
    FFetchFromBookmark: boolean;
    FBookmarkSize: integer; // If FBookmarkSize = 4 then bookmark is ordinal otherwise bookmark is special (DBBMK_LAST, DBBMK_FIRST)
    FBookmarkValue: NativeInt; // If FBookmarkValue = - 1 then last fetch is not OK for KeySet cursor

    FLastFetchBack: boolean; // True, if previous Fetch was called with True parameter

    function GetDisconnectedMode: boolean;
    function GetWideMemos: boolean;

  { Fetch }
    procedure DoFetchTerminate(Sender: TObject);
    procedure DoFetchException(Sender: TObject; E: Exception; var Fail: boolean);
    procedure DoFetchSendEvent(Sender: TObject; Event: Pointer);
    procedure DoFetchAll;
    procedure EndFetchAll;

    function CursorTypeForFetching: TMSCursorType; virtual;
    function ServerCursorUsed: Boolean; virtual;

    procedure SetCommand(Value: TCRCommand); override;
    function NeedInitFieldsOnFetch: Boolean; override;

  { Fields }
    function CanUseAllKeyFields: boolean; override;
    function IdentityFieldIsData: boolean; override;
    procedure FillKeyFieldDescs(out KeyFieldDescs: TFieldDescArray; ForceUseAllKeyFields: boolean); override;
    procedure FillTablesAliases;
    function FindTableInfoBySimpleName(const Name: string): integer; override;

    function CreateBlob(Field: TFieldDesc): TBlob;

    property DisconnectedMode: boolean read GetDisconnectedMode;

  public
    constructor Create; override;

    procedure Disconnect; override;

  { Fetch }
    procedure FetchAll; override;
    procedure DoAfterFetch; override;
    procedure BreakFetch; override;
    function CanFetchBack: boolean; override;

  { Fields }
    class function GetBufferSize(DataType: Word; LengthInChars: integer): integer; override;
    function GetFieldDescType: TFieldDescClass; override;
    procedure DetectIdentityField; override;
    procedure ExplicitInitFields; override;
    function FieldListDependsOnParams: boolean; override;

    procedure GetDataAsVariant(DataBuf: IntPtr; DataType: Word; SubDataType: Word; FieldLength: Integer; HasParent: boolean; IsFixed: boolean; var Value: variant; UseRollback: boolean); override;

    procedure CreateComplexField(RecBuf: IntPtr; Field: TFieldDesc); override;
    procedure FreeComplexField(RecBuf: IntPtr; Field: TFieldDesc); override;
    class function IsBlobDataType(DataType: word): boolean; override;

  { Records }
    procedure InsertRecord(RecBuf: IntPtr); override;
    procedure UpdateRecord(RecBuf: IntPtr); override;
    procedure DeleteRecord; override;

  { Sorting }
    procedure SetIndexFieldNames(const Value: string); override;
    procedure SortItems; override;

  { Filter/Find/Locate }
    function IsCaseSensitive: boolean; override;

  { Navigation }
    procedure SetToBegin; override;
    procedure SetToEnd; override;
    function FetchToBookmarkValue: boolean;
    procedure SetToBookmark(Bookmark: PRecBookmark); override;
    function CompareBookmarks(Bookmark1, Bookmark2: PRecBookmark): integer; override;
    function NeedGetRecordAfterGotoBookmark: boolean; override;

    procedure AssignToNextResult(Dest: TMSSQLRecordSet); virtual; abstract;
    function IsMetaInfo: boolean; virtual;

    function GetProp(Prop: integer; out Value: variant): boolean; override;
    function SetProp(Prop: integer; const Value: variant): boolean; override;

    property CursorTypeChanged: TCursorTypeChangedProc read FCursorTypeChanged write FCursorTypeChanged;
    property TimestampField: TCRFieldDesc read FTimestampField;
  {$IFDEF USE_CRTHREAD}
    property FetchExecutor: TMSThreadWrapper read FFetchExecutor;
  {$ENDIF}
  end;

{$IFNDEF LITE}

  TMSMetaDataType = (
    _otDatabases,
    _otTables, _otTableConstraints, _otColumns,
    _otIndexes, _otIndexColumns,
    _otStoredProcs, _otStoredProcParams, _otColumnPrivileges,
    _otForeignKeys, _otPrimaryKeys,
    _otLinkedServers, _otServerTypes, _otSchemata, _otStatistics,
    _otAliases, _otSynonyms, _otViews,
    _otSystemTables, _otGlobalTempTables, _otLocalTempTables, _otSystemViews,
    _otAliasesInfo, _otTablesInfo, _otSynonymsInfo, _otSystemTablesInfo, _otViewsInfo, _otGlobalTempTablesInfo,
    _otLocalTempTablesInfo, _otExternalTablesInfo, _otSystemViewsInfo, _otTablePrivileges,
    _otAssemblies, _otAssemblyDependencies, _otUserTypes, _otXMLCollections,
    _otCheckConstraints, _otCheckConstraintsByTable, _otConstraintColumnUsage,
    _otTableStatistics, _otTableTypes, _otTableTypePrimaryKeys, _otTableTypeColumns,
    _otUnknown
  );

  TMSSQLMetaData = class (TCRMetaData)
  private
    function GetSchemaNameFunc: string;
  protected
    FRecordSet: TMSSQLRecordSet;

    function ConvertToMetaDataType(const MetaDataKind: string): TMSMetaDataType;
    function RequestIRowset(const MetaDataType: TMSMetaDataType; Restrictions: TStrings): TData; virtual;

    function InternalGetMetaData(const MetaDataKind: string; Restrictions: TStrings): TData; override;
    procedure InternalGetMetaDataKindsList(List: TStringList); override;
    function GetProcedures(Restrictions: TStrings): TData; override;
    function GetIndexes(Restrictions: TStrings): TData; override;

  {$IFNDEF DBX_METADATA}
    procedure CreateTablesFields; override;
    procedure CreateColumnsFields; override;
    procedure CreateProceduresFields; override;
    procedure CreateProcedureParametersFields; override;
    procedure CreateIndexColumnsFields; override;
    procedure CreateConstraintsFields; override;
    procedure CreateDatabasesFields; override;
  {$ENDIF}
  end;

{$ENDIF}

  TMSParamDesc = class(TParamDesc)
  protected
    FTableTypeName: string;
  public
    function GetAsBlobRef: TBlob;
    function GetValue: variant; override;
    procedure SetValue(const Value: variant); override;

    property TableTypeName: string read FTableTypeName write FTableTypeName;
  end;

  TMSTableInfo = class(TCRTableInfo)
  protected
    FBaseTableName: string;
    FMaxTimestamp: Int64;
  public
    property BaseTableName: string read FBaseTableName write FBaseTableName;
    property MaxTimestamp: Int64 read FMaxTimestamp write FMaxTimestamp;
  end;

  TMSSQLInfo = class(TSQLInfo)
  public
    function LeftQuote: Char; override;
    function RightQuote: Char; override;
    function IsQuoted(const Value: string): boolean; override;
    function ProcedureOverloadSeparator: Char; override;

    procedure SplitObjectName(const Name: string; out DataBase: string; out Owner: string; out ObjName: string); reintroduce;
    function NamesFromList(List: TStrings): string; override;
    procedure NamesToList(Value: string; List: TStrings); override;
  end;

  TMSSQLTableObject = class(TSharedObject)
  protected
    FTableTypeName: string;
    FRecordSet: TMSSQLRecordSet;
  public
    function GetIsNull: boolean;
    procedure SetData(RecordSet: TMSSQLRecordSet);
    property TableTypeName: string read FTableTypeName write FTableTypeName;
    property RecordSet: TMSSQLRecordSet read FRecordSet;
  end;

  TMSLoaderColumn = class(TCRLoaderColumn)
  private
    FIsWide: boolean;
  public
    procedure UpdateDataType(Value: word); override;

    property IsWide: boolean read FIsWide write FIsWide;
  end;

  function GenerateTableName(const CatalogName: string;
    const SchemaName: string;
    const TableName: string;
    const DefaultCatalogName: string): string;
  function GetParamNameWODog(const ParamName: string): string;

  function GetProviderName(const Provider: TMSProvider; const CompactVersion: TCompactVersion = cvAuto;
    const NativeClientVersion: TNativeClientVersion = ncAuto): string;
  function GetProvider(const ProviderName: string): TMSProvider;
  function GetCompactVersion(const ProviderName: string): TCompactVersion;
  function GetNativeClientVersion(const ProviderName: string;
    const OldNativeClientVersion: TNativeClientVersion): TNativeClientVersion;
  function IsCompactEdition(ServerVersion: integer): boolean;

  function ConvertOLEDBTypeToInternalFormat(
    const OLEDBType: DBTYPE;
    const IsLong, IsFixed: Boolean;
    const EnableBCD, EnableFMTBCD, SensibleBCDMapping: boolean;
  {$IFDEF LITE}
    const BCDPrecision, BCDScale: integer;
  {$ENDIF}
    const Precision, Scale: integer;
    const WideStrings, WideMemos: boolean;
    const IsParam: boolean;
    var InternalType: word; Provider: TMSProvider): boolean;

  function ConvertOLEDBParamTypeToCR(const Value: word): TParamDirection;

{$IFNDEF USE_DB_ERROR}
  procedure DatabaseError(const Message: string; Component: TComponent = nil);
  procedure DatabaseErrorFmt(const Message: string; const Args: array of const; Component: TComponent = nil);
{$ENDIF}

var
  MSSQLInfo: TMSSQLInfo;
{$IFDEF AUTOTEST}
  __SetCommandPropCount: integer;
  __SetRecordSetCommandPropCount: integer;
{$ENDIF}

implementation


uses
{$IFDEF MSWINDOWS}
  Registry,
{$ENDIF}
  StrUtils, Types,
  CRProps, CRBigInteger, CRVioUdp,
{$IFNDEF UNIDACPRO}
  MSProps, MSParser
  {$IFDEF MSWINDOWS}, OleDBIntf, OLEDBAccess{$ENDIF} {$IFDEF TDS}, Tds7Classes{$ENDIF};
{$ELSE}
  MSPropsUni, MSParserUni
  {$IFDEF MSWINDOWS}, OleDBIntfUni, OLEDBAccessUni{$ENDIF} {$IFDEF TDS}, Tds7ClassesUni{$ENDIF};
{$ENDIF}

{ Functions }

{$IFNDEF USE_DB_ERROR}
procedure DatabaseError(const Message: string; Component: TComponent = nil);
begin
  if Assigned(Component) and (Component.Name <> '') then
    raise Exception.Create(Format('%s: %s', [Component.Name, Message])) else
    raise Exception.Create(Message);
end;

procedure DatabaseErrorFmt(const Message: string; const Args: array of const;
  Component: TComponent = nil);
begin
  DatabaseError(Format(Message, Args), Component);
end;
{$ENDIF}

function GenerateTableName(const CatalogName: string;
  const SchemaName: string;
  const TableName: string;
  const DefaultCatalogName: string): string;
begin
  if (CatalogName <> '') and not SameText(CatalogName, DefaultCatalogName) then
    Result := Format('%s.%s.%s',
      [MSSQLInfo.QuoteIfNeed(CatalogName),
       MSSQLInfo.QuoteIfNeed(SchemaName),
       MSSQLInfo.QuoteIfNeed(TableName)])
  else
  if SchemaName <> '' then
    Result := Format('%s.%s',
      [MSSQLInfo.QuoteIfNeed(SchemaName),
       MSSQLInfo.QuoteIfNeed(TableName)])
  else
    Result := Format('%s',
      [MSSQLInfo.QuoteIfNeed(TableName)]);
end;

function GetParamNameWODog(const ParamName: string): string;
begin
  if (ParamName <> '') and (ParamName[1] = '@') then
    Result := Copy(ParamName, 2, 1000)
  else
    Result := ParamName;
end;

function GetProviderName(const Provider: TMSProvider; const CompactVersion: TCompactVersion = cvAuto;
  const NativeClientVersion: TNativeClientVersion = ncAuto): string;
begin
  case Provider of
    prAuto, prSQL:
      Result := SProviderSQLOLEDB;
    prNativeClient:
      case NativeClientVersion of
        ncAuto, nc2005:
          Result := SProviderNativeClient;
        nc2008:
          Result := SProviderNativeClient10;
        nc2012:
          Result := SProviderNativeClient11;
      else
        Assert(False);
        Result := '';
      end;
    prCompact:
      case CompactVersion of
        cv30:
          Result := SProviderCompact;
        cv35:
          Result := SProviderCompact35;
        cvAuto, cv40:
          Result := SProviderCompact40;
      else
        Assert(False);
        Result := '';
      end;
    prDirect:
      Result := SProviderTDS;
  else
    Assert(False);
    Result := '';
  end;
end;

function GetProvider(const ProviderName: string): TMSProvider;
var
  Name: string;
begin
  Name := UpperCase(ProviderName);
  if Name = SProviderTDS then
    Result := prDirect
  else
  if Name = SProviderSQLOLEDB then
    Result := prSQL
  else
    if (Name = SProviderNativeClient) or (Name = SProviderNativeClient10) or (Name = SProviderNativeClient11) then
      Result := prNativeClient
    else
      if (Name = SProviderCompact) or (Name = SProviderCompact35) or (Name = SProviderCompact40) then
        Result := prCompact
      else
        Result := prAuto;
end;

function GetCompactVersion(const ProviderName: string): TCompactVersion;
var
  Name: string;
begin
  Name := UpperCase(ProviderName);
  if Name = SProviderCompact then
    Result := cv30
  else
    if Name = SProviderCompact35 then
      Result := cv35
    else
      if Name = SProviderCompact40 then
        Result := cv40
      else
        Result := cvAuto;
end;

function GetNativeClientVersion(const ProviderName: string;
  const OldNativeClientVersion: TNativeClientVersion): TNativeClientVersion;
var
  Name: string;
begin
  Name := UpperCase(ProviderName);
  if Name = SProviderNativeClient11 then
    Result := nc2012
  else
  if Name = SProviderNativeClient10 then
    Result := nc2008
  else
    if OldNativeClientVersion = nc2005 then
      Result := nc2005
    else
      Result := ncAuto;
end;

function IsCompactEdition(ServerVersion: integer): boolean;
begin
  Result := (ServerVersion = 3) or (ServerVersion = 4);
end;

function ConvertOLEDBTypeToInternalFormat(
  const OLEDBType: DBTYPE;
  const IsLong, IsFixed: boolean;
  const EnableBCD, EnableFMTBCD, SensibleBCDMapping: boolean;
{$IFDEF LITE}
  const BCDPrecision, BCDScale: integer;
{$ENDIF}
  const Precision, Scale: integer;
  const WideStrings, WideMemos: boolean;
  const IsParam: boolean;
  var InternalType: word; Provider: TMSProvider): boolean;
begin
  Result := True;
  case OLEDBType of // List of types must be synchronized with InternalInitFields types list
    // Integer fields
    DBTYPE_BOOL:
      InternalType := dtBoolean;
    DBTYPE_UI1:
      InternalType := dtUInt8;
    DBTYPE_I2:
      InternalType := dtInt16;
    DBTYPE_I4:
      InternalType := dtInt32;
    DBTYPE_UI2: {WAR For OLE DB info only. Signed/unsigned conversion}
      if Provider = prCompact then
        InternalType := dtWord
      else
        InternalType := dtInt32;
    DBTYPE_UI4: {WAR For OLE DB info only. Signed/unsigned conversion}
      if Provider = prCompact then
        InternalType := dtUInt32
      else
        InternalType := dtInt32;
    DBTYPE_I8:
      InternalType := dtInt64;
    DBTYPE_UI8:
      InternalType := dtUInt64;

    // Float fields
    DBTYPE_NUMERIC:
      if SensibleBCDMapping and EnableBCD and (Precision <= MaxBCDPrecision - MaxBCDScale + 1) and (Scale <= MaxBCDScale) then //max currency value
        InternalType := dtBCD
      else
      if EnableFMTBCD then begin
      {$IFDEF LITE}
        if (BCDPrecision > 0) and (Precision <= MaxBCDPrecision - MaxBCDScale) and
           (Precision <= BCDPrecision) and (Scale <= BCDScale) then
          InternalType := dtBCD
        else
      {$ENDIF}
          InternalType := dtFmtBCD;
      end
      else
      if not SensibleBCDMapping and EnableBCD then
        InternalType := dtBCD
      else
        InternalType := dtFloat;
    DBTYPE_R4:
      InternalType := dtSingle;
    DBTYPE_R8:
      InternalType := dtFloat;
    DBTYPE_CY:
      InternalType := dtCurrency;

    // Multibyte fields
    DBTYPE_DBTIMESTAMP, DBTYPE_DATE:
      InternalType := dtDateTime;
    DBTYPE_STR: begin
      if IsLong then
        InternalType := dtMemo
      else
        InternalType := dtString;
    end;
    DBTYPE_WSTR: begin
      if IsLong then begin
        if WideStrings and WideMemos then
          InternalType := dtWideMemo
        else
          InternalType := dtMemo;
      end
      else
        if WideStrings then
          InternalType := dtWideString
        else
          InternalType := dtString;
    end;
    DBTYPE_BYTES: begin
      if IsLong then
        InternalType := dtBlob
      else
        if IsFixed then
          InternalType := dtBytes
        else
          InternalType := dtVarBytes;
    end;
    DBTYPE_GUID:
      InternalType := dtGuid;
    DBTYPE_VARIANT:
    {$IFDEF LITE}
      InternalType := dtString;
    {$ELSE}
      InternalType := dtVariant;
    {$ENDIF}
    DBTYPE_XML:
    {$IFDEF LITE}
      InternalType := dtMemo; // CR-DBXSDA 22872
    {$ELSE}
      InternalType := dtXML;
    {$ENDIF}
    DBTYPE_UDT:
      InternalType := dtBlob; //Subdata type sdtMSUDT
    DBTYPE_DBDATE:
      InternalType := dtDate;
    DBTYPE_DBTIME:
      InternalType := dtTime;
    DBTYPE_DBDATETIMEOFFSET:
      InternalType := dtDateTime;
    DBTYPE_TABLE:
      InternalType := dtTable;
    else
      Result := False;
  end;
end;

{$WARNINGS OFF}
function ConvertOLEDBParamTypeToCR(const Value: word): TParamDirection;
begin
  case Value of
    DBPARAMTYPE_INPUT:
      Result := pdInput;
    DBPARAMTYPE_INPUTOUTPUT:
      Result := pdInputOutput;
    DBPARAMTYPE_RETURNVALUE:
      Result := pdResult;
    else
      Assert(False, Format('Invalid value %d', [Value]));
  end;
end;
{$WARNINGS ON}

{ TMSSQLInfo }

function TMSSQLInfo.LeftQuote: Char;
begin
  Result := {$IFNDEF UNIDACPRO}MSClasses{$ELSE}MSClassesUni{$ENDIF}.LeftQuote;
end;

function TMSSQLInfo.RightQuote: Char;
begin
  Result := {$IFNDEF UNIDACPRO}MSClasses{$ELSE}MSClassesUni{$ENDIF}.RightQuote;
end;

function TMSSQLInfo.ProcedureOverloadSeparator: Char;
begin
  Result := Char(';');
end;

function TMSSQLInfo.IsQuoted(const Value: string): boolean;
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

procedure TMSSQLInfo.SplitObjectName(const Name: string; out DataBase: string; out Owner: string; out ObjName: string);
var
  Info: TSQLObjectInfo;
begin
  inherited SplitObjectName(Name, Info);

  DataBase := Info.Catalog;
  Owner := Info.Schema;
  ObjName := Info.Name;
end;

function TMSSQLInfo.NamesFromList(List: TStrings): string;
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

procedure TMSSQLInfo.NamesToList(Value: string; List: TStrings);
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

{ TMSSQLConnector }

constructor TMSSQLConnector.Create(Owner: TMSSQLConnection);
begin
  inherited Create;

  FOwner := Owner;
end;

class function TMSSQLConnector.CloneException(E: Exception): Exception;
begin
  Result := Exception.Create(E.Message);
end;

procedure TMSSQLConnector.SetBrowseMode;
begin
  // None
end;

procedure TMSSQLConnector.SetLockTimeout(Timeout: Integer);
begin
  FOwner.ExecSQL('SET LOCK_TIMEOUT ' + IntToStr(Timeout));
end;

function TMSSQLConnector.GetClientVersionFull: string;
begin
  Result := '';
end;

{ TMSSQLConnection }

constructor TMSSQLConnection.Create;
begin
  inherited;

  Options.ApplicationIntent := DefValApplicationIntent;
  Options.Authentication := DefValAuthentication;
  Options.AutoShrinkThreshold := DefaultAutoShrinkThreshold;
  Options.AutoTranslate := DefValAutoTranslate;
  Options.CompactVersion := cvAuto;
  Options.ConnectionTimeout := DefValConnectionTimeout;
  Options.DefaultLockEscalation := DefaultDefaultLockEscalation;
  Options.DefaultLockTimeout := DefaultDefaultLockTimeout;
  Options.FailoverPartner := '';
  Options.FlushInterval := DefaultFlushInterval;
  Options.ForceCreateDatabase := DefValForceCreateDatabase;
  Options.InitMode := DefaultInitMode;
  Options.LockEscalation := DefaultDefaultLockEscalation;
  Options.LockTimeout := DefaultDefaultLockTimeout;
  Options.MaxBufferSize := DefaultMaxBufferSize;
  Options.MaxDatabaseSize := DefaultMaxDatabaseSize;
  Options.MultipleConnections := DefValMultipleConnections;
  Options.NativeClientVersion := ncAuto;
  Options.OldPassword := '';
  Options.PacketSize := DefaultPacketSize;
  Options.QuotedIdentifier := True;
  Options.TempFileDirectory := '';
  Options.TempFileMaxSize := DefaultTempFileMaxSize;
  Options.TransactionCommitMode := DefaultTransactionCommitMode;
  Options.WideMemos := True;
{$IFDEF MSWINDOWS}
  Options.LocaleIdentifier := GetSystemDefaultLCID;
{$ELSE}
  Options.LocaleIdentifier := $409; // Cardinal(TLanguages.UserDefaultLocale); <- actually structure with unknown internals
{$ENDIF}

  FProvider := DefValProvider;
  FIPVersion := DefValIPVersion;
  FPort := DefaultSDACPort;
  FDatabase := '';
end;

destructor TMSSQLConnection.Destroy;
begin
  inherited;

  FCommand.Free;
  if FNativeConnection then
    FConnector.Free;
end;

function TMSSQLConnection.GetCommandClass: TCRCommandClass;
begin
{$IFDEF MSWINDOWS}
  if FProvider <> prDirect then
    Result := TOLEDBCommand
  else
{$ENDIF}
{$IFDEF TDS}
    Result := TTDS7Command;
{$ELSE}
    raise Exception.Create(SDirectModeNotSupported);
{$ENDIF}
end;

function TMSSQLConnection.GetRecordSetClass: TCRRecordSetClass;
begin
{$IFDEF MSWINDOWS}
  if FProvider <> prDirect then
    Result := TOLEDBRecordSet
  else
{$ENDIF}
{$IFDEF TDS}
    Result := TTDS7RecordSet;
{$ELSE}
    raise Exception.Create(SDirectModeNotSupported);
{$ENDIF}
end;

function TMSSQLConnection.GetTransactionClass: TCRTransactionClass;
begin
{$IFDEF MSWINDOWS}
  if FProvider <> prDirect then
    Result := TOLEDBTransaction
  else
{$ENDIF}
{$IFDEF TDS}
    Result := TTDS7Transaction;
{$ELSE}
    raise Exception.Create(SDirectModeNotSupported);
{$ENDIF}
end;

{$IFNDEF LITE}

function TMSSQLConnection.GetLoaderClass: TCRLoaderClass;
begin
{$IFDEF MSWINDOWS}
  if FProvider <> prDirect then
    Result := TOLEDBLoader
  else
{$ENDIF}
{$IFDEF TDS}
    Result := TTDS7Loader;
{$ELSE}
    Result := TCRLoader;
{$ENDIF}
end;

function TMSSQLConnection.GetMetaDataClass: TCRMetaDataClass;
begin
{$IFDEF MSWINDOWS}
  if FProvider <> prDirect then
    Result := TOLEDBMetaData
  else
{$ENDIF}
{$IFDEF TDS}
    Result := TTDS7MetaData;
{$ELSE}
    raise Exception.Create(SDirectModeNotSupported);
{$ENDIF}
end;

class function TMSSQLConnection.GetMapRulesClass: TCRMapRulesClass;
begin
  Result := TMSSQLCommand.GetMapRulesClass;
end;

{$ENDIF}

procedure TMSSQLConnection.CreateConnector;
begin
{$IFDEF MSWINDOWS}
  if FProvider <> prDirect then
    FConnector := TOLEDBConnector.Create(Self)
  else
{$ENDIF}
{$IFDEF TDS}
  begin
    FConnector := TTDS7Connector.Create(Self);
  end;
{$ELSE}
    raise Exception.Create(SDirectModeNotSupported);
{$ENDIF}
end;

procedure TMSSQLConnection.Connect(const ConnectString: string);
begin
  if not FConnected then begin
    try
      if FNativeConnection then begin
        FreeAndNil(FConnector);
        CreateConnector;
      end;

      FConnector.Connect;

      inherited;
      FServerEdition := '';
      FIsSQLAzureEdition := False;
      FConnected := True;

      SetBrowseMode;

      if not Options.QuotedIdentifier then
        SetQuotedIdentifier(Options.QuotedIdentifier);

      if (FProvider <> prCompact) and Options.SetLockTimeout then
        //ExecSQL('SET LOCK_TIMEOUT ' + IntToStr(Options.DefaultLockTimeout));
        SetLockTimeout(Options.DefaultLockTimeout);

      if FIsolationLevel <> ilReadCommitted then
        SetIsolationLevel(FIsolationLevel);

    except
      on EFailOver do;
      else begin
        FConnected := False;
        raise;
      end;
    end;
  end;
end;

procedure TMSSQLConnection.Disconnect;
begin
  if not FConnected then
    Exit;

  FConnected := False;

  if FNativeConnection then
    FConnector.Disconnect;
end;

function TMSSQLConnection.CheckIsValid: boolean;
begin
  FIsValid := FConnected;
  if FIsValid then
    try
      ExecSQL(SCheckConnection);
    except
      FIsValid := False;
    end;
  Result := FIsValid;
end;

function TMSSQLConnection.GetCommand: TCRCommand;
begin
  if not IsClass(FCommand, GetCommandClass) then
    FreeAndNil(FCommand);

  if FCommand = nil then begin
    FCommand := GetCommandClass.Create;
    FCommand.SetConnection(Self);
  end;
  Result := FCommand;
end;

procedure TMSSQLConnection.ExecSQL(const Text: string);
begin
  FCommand := GetCommand;

  FCommand.SetCursorState(csInactive); // To prevent blocking execute after previous exec
  FCommand.SetSQL(Text);
  FCommand.Execute;
end;

procedure TMSSQLConnection.SetServer(const Value: string);
var
  SlashPos: integer;
begin
  inherited SetServer(Value);

  SlashPos := Pos('\', Value);
  if SlashPos = 0 then begin
    FHost := Value;
    FInstanceName := '';
  end
  else begin
    FHost := Copy(Value, 1, SlashPos - 1);
    FInstanceName := Copy(Value, SlashPos + 1, Length(Value));
  end;
end;

procedure TMSSQLConnection.SetDatabase(const Value: string);
begin
  if FConnected and (Value = '') then
    DatabaseError(SWrongDatabaseName);

  FDatabase := Value;

  if FConnected then
    FConnector.SetDatabase(Value);
end;

function TMSSQLConnection.CanChangeDatabase: boolean;
begin
  Result := FProvider <> prCompact;
end;

procedure TMSSQLConnection.Ping;
begin
  ExecSQL('SELECT 1');
end;

procedure TMSSQLConnection.SetQuotedIdentifier(const Value: boolean);
begin
  if FConnected then
    if Value then
      ExecSQL('SET QUOTED_IDENTIFIER ON')
    else
      ExecSQL('SET QUOTED_IDENTIFIER OFF');
end;

procedure TMSSQLConnection.SetBrowseMode;
begin
  FConnector.SetBrowseMode;
end;

procedure TMSSQLConnection.SetLockTimeout(Timeout: Integer);
begin
  FConnector.SetLockTimeout(Timeout);
end;

function TMSSQLConnection.GetServerVersion: string;
begin
  Result := FConnector.GetServerVersion;
end;

function TMSSQLConnection.GetServerVersionFull: string;
begin
  Result := FConnector.GetServerName + ' ' + FConnector.GetServerVersion;
end;

function TMSSQLConnection.ServerMajorVer: integer;
begin
  Result := FConnector.GetServerMajorVer;
end;

function TMSSQLConnection.GetClientVersion: string;
begin
  Result := FConnector.GetClientVersion;
end;

function TMSSQLConnection.GetClientVersionFull: string;
begin
  Result := FConnector.GetClientVersionFull;
end;

function TMSSQLConnection.ClientMajorVer: integer;
begin
  Result := FConnector.ClientMajorVer;
end;

function TMSSQLConnection.GetServerEdition: string;
var
  RecordSet: TCRRecordSet;
  RecBuf: IntPtr;
begin
  if FProvider = prCompact then
    FServerEdition := 'compact edition';

  if (FServerEdition = '') and not FInGetServerEdition then begin
    FInGetServerEdition := True;
    RecordSet := GetRecordSetClass.Create;
    try
      RecordSet.SetConnection(Self);
      RecordSet.SetProp(prFetchAll, True);
      RecordSet.SetSQL('SELECT CAST(SERVERPROPERTY(''EDITION'') AS VARCHAR(128))');
      RecordSet.Open;
      RecordSet.AllocRecBuf(RecBuf);
      try
        RecordSet.GetNextRecord(RecBuf);
        if not RecordSet.Eof and not RecordSet.GetNull(RecordSet.Fields[0], RecBuf) then
          FServerEdition := string(Marshal.PtrToStringAnsi(PtrOffset(RecBuf, 0)));
      finally
        if RecBuf <> nil then
          RecordSet.FreeRecBuf(RecBuf);
      end;
    finally
      RecordSet.Close;
      RecordSet.Free;
      FInGetServerEdition := False;
    end;
  end;

  Result := FServerEdition;
end;

procedure TMSSQLConnection.SetIsolationLevel(const Value: TCRIsolationLevel);
begin
  if FConnected and (FProvider <> prCompact) then
    case Value of
      ilReadCommitted:
        ExecSQL('SET TRANSACTION ISOLATION LEVEL READ COMMITTED');
      ilReadUnCommitted:
        ExecSQL('SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED');
      ilRepeatableRead:
        ExecSQL('SET TRANSACTION ISOLATION LEVEL REPEATABLE READ');
      ilIsolated:
        ExecSQL('SET TRANSACTION ISOLATION LEVEL SERIALIZABLE');
      ilSnapshot:
        ExecSQL('SET TRANSACTION ISOLATION LEVEL SNAPSHOT');
      else
        raise Exception.Create(SUnsupportedIsolationLevel);
    end;

  FIsolationLevel := Value;
end;

function TMSSQLConnection.IsSQLAzureEdition: boolean;
begin
  if not FIsSQLAzureEdition then begin
    if FServerEdition = '' then
      FIsSQLAzureEdition := LowerCase(GetServerEdition) = 'sql azure';
  end;

  Result := FIsSQLAzureEdition;
end;

procedure TMSSQLConnection.SetProvider(const Value: TMSProvider);
begin
{$IFNDEF MSWINDOWS}
  if not (Value in [prDirect, prAuto]) then
    raise Exception.Create(SOnlyDirectModeSupported);
{$ENDIF}
{$IFNDEF TDS}
  if Value = prDirect then
    raise Exception.Create(SDirectModeNotSupported);
{$ENDIF}

  if Value <> FProvider then begin
    FProvider := Value;

    if not (FInternalTransaction is GetTransactionClass) then begin
      FInternalTransaction.Free;
      FInternalTransaction := GetTransactionClass.Create;
      FInternalTransaction.AddConnection(Self);
    end;
  end;
end;

{$IFNDEF LITE}
{$IFDEF MSWINDOWS}
procedure TMSSQLConnection.Enlist(Transaction: TMTSTransaction);
begin
  FConnector.Enlist(Transaction);
end;

procedure TMSSQLConnection.UnEnlist(Transaction: TMTSTransaction);
begin
  FConnector.UnEnlist(Transaction);
end;
{$ENDIF}
{$ENDIF}

procedure TMSSQLConnection.AssignConnect(Source: TCRConnection);
begin
  if Source <> Self then begin
    Disconnect;
    if Source <> nil then begin
      Assign(Source);
      FInternalTransaction.AssignConnect(TMSSQLConnection(Source).FInternalTransaction);
      (*if (FConnector = nil) and (TMSSQLConnection(Source).FConnector <> nil) then
        CreateConnector;
      *)
      FConnector := TMSSQLConnection(Source).FConnector;
      if FConnector <> nil then
        FConnector.AssignConnect(TMSSQLConnection(Source).FConnector);

      FConnected := TMSSQLConnection(Source).FConnected;
      FNativeConnection := False;
    end;
  end;
end;

procedure TMSSQLConnection.Assign(Source: TCRConnection);
var
  Src: TMSSQLConnection;
begin
  inherited;

  Src := TMSSQLConnection(Source);
  FDatabase := Src.FDatabase;
  FPort := Src.FPort;
  FIPVersion := Src.FIPVersion;
  SetProvider(Src.FProvider);

  Options.ApplicationIntent := Src.Options.ApplicationIntent;
  Options.ApplicationName := Src.Options.ApplicationName;
  Options.Authentication := Src.Options.Authentication;
  Options.AutoTranslate := Src.Options.AutoTranslate;
  Options.ConnectionTimeout := Src.Options.ConnectionTimeout;
  Options.Encrypt := Src.Options.Encrypt;
  Options.ForceCreateDatabase := Src.Options.ForceCreateDatabase;
  Options.Language := Src.Options.Language;
  Options.MaxDatabaseSize := Src.Options.MaxDatabaseSize;
  Options.MultipleConnections := Src.Options.MultipleConnections;
  Options.NetworkLibrary := Src.Options.NetworkLibrary;
  Options.PacketSize := Src.Options.PacketSize;
  Options.PersistSecurityInfo := Src.Options.PersistSecurityInfo;
  Options.QuotedIdentifier := Src.Options.QuotedIdentifier;
  Options.TrustServerCertificate := Src.Options.TrustServerCertificate;
  Options.WideMemos := Src.Options.WideMemos;
  Options.WorkstationID := Src.Options.WorkstationID;
end;

function TMSSQLConnection.GetProp(Prop: integer; out Value: variant): boolean;
begin
  Result := True;
  case Prop of
    prApplicationIntent:
      Value := integer(Options.ApplicationIntent);
    prApplicationName:
      Value := Options.ApplicationName;
    prAuthentication:
      Value := integer(Options.Authentication);
    prAutoTranslate:
      Value := Options.AutoTranslate;
    prConnectionTimeout:
      Value := Options.ConnectionTimeout;
    prDatabase:
      Value := FDatabase;
    prEncrypt:
      Value := Options.Encrypt;
    prFailoverPartner:
      Value := Options.FailoverPartner;
    prForceCreateDatabase:
      Value := Options.ForceCreateDatabase;
    prInitialFileName:
      Value := Options.InitialFileName;
    prLanguage:
      Value := Options.Language;
    prMARS:
      Value := Options.MultipleActiveResultSets;
    prMaxDatabaseSize:
      Value := Options.MaxDatabaseSize;
    prMultipleConnections:
      Value := Options.MultipleConnections;
    prNetworkLibrary:
      Value := Options.NetworkLibrary;
    prPacketSize:
      Value := Options.PacketSize;
    prPersistSecurityInfo:
      Value := Options.PersistSecurityInfo;
    prIPVersion:
      Value := integer(FIPVersion);
    prProvider:
      Value := integer(FProvider);
    prPort:
      Value := FPort;
    prTrustServerCertificate:
      Value := Options.TrustServerCertificate;
    prWorkstationID:
      Value := Options.WorkstationID;
  else
    Result := inherited GetProp(Prop, Value);
  end;
end;

function TMSSQLConnection.SetProp(Prop: Integer; const Value: variant): Boolean;
begin
  Result := True;
  case Prop of
    prApplicationIntent:
      Options.ApplicationIntent := TApplicationIntent(integer(Value));
    prApplicationName:
      Options.ApplicationName := Value;
    prAuthentication:
      Options.Authentication := TMSAuthentication(integer(Value));
    prAutoShrinkThreshold:
      Options.AutoShrinkThreshold := Value;
    prAutoTranslate:
      Options.AutoTranslate := Value;
    prBCDPrecision:
      Options.BCDPrecision := Value;
    prBCDScale:
      Options.BCDScale := Value;
    prCompactVersion:
      Options.CompactVersion := TCompactVersion(integer(Value));
    prConnectionTimeout:
      Options.ConnectionTimeout := Value;
    prDefaultLockEscalation:
      Options.DefaultLockEscalation := Value;
    prDefaultLockTimeout:
      Options.DefaultLockTimeout := Value;
    prEncrypt:
      Options.Encrypt := Value;
    prFailoverPartner:
      Options.FailoverPartner := Value;
    prFlushInterval:
      Options.FlushInterval := Value;
    prForceCreateDatabase:
      Options.ForceCreateDatabase := Value;
    prInitialFileName:
      Options.InitialFileName := Value;
    prInitMode:
      Options.InitMode := TMSInitMode(integer(Value));
    prLanguage:
      Options.Language := Value;
    prLocaleIdentifier:
      Options.LocaleIdentifier := Value;
    prLockEscalation:
      Options.LockEscalation := Value;
    prLockTimeout:
      Options.LockTimeout := Value;
    prMARS:
      Options.MultipleActiveResultSets := Value;
    prMaxBufferSize:
      Options.MaxBufferSize := Value;
    prMaxDatabaseSize:
      Options.MaxDatabaseSize := Value;
    prMultipleConnections:
      Options.MultipleConnections := Value;
    prNativeClientVersion:
      Options.NativeClientVersion := TNativeClientVersion(integer(Value));
    prNetworkLibrary:
      Options.NetworkLibrary := Value;
    prOldPassword:
      Options.OldPassword := Value;
    prPacketSize:
      Options.PacketSize := Value;
    prPersistSecurityInfo:
      Options.PersistSecurityInfo := Value;
    prPort:
      FPort := Value;
    prIPVersion:
      FIPVersion := TIPVersion(integer(Value));
    prProvider:
      SetProvider(TMSProvider(integer(Value)));
    prQuotedIdentifier: begin
      if Options.QuotedIdentifier <> boolean(Value) then
        SetQuotedIdentifier(Value);
      Options.QuotedIdentifier := Value;
    end;
    prSetLockTimeout:
      Options.SetLockTimeout := Value;
    prTempFileDirectory:
      Options.TempFileDirectory := Value;
    prTempFileMaxSize:
      Options.TempFileMaxSize := Value;
    prTransactionCommitMode:
      Options.TransactionCommitMode := TCompactCommitMode(integer(Value));
    prTrustServerCertificate:
      Options.TrustServerCertificate := Value;
    prWideMemos:
      Options.WideMemos := Value;
    prWorkstationID:
      Options.WorkstationID := Value;

    prDatabase:
      SetDatabase(Value);
  else
    Result := inherited SetProp(Prop, Value);
  end;
end;

{ TMSParamDesc }

function TMSParamDesc.GetAsBlobRef: MemData.TBlob;
begin
  Result := MemData.TBlob(TVarData(FData).VPointer);
end;

function TMSParamDesc.GetValue: variant;
begin
  if not GetNull and not VarIsEmpty(FData) and not VarIsNull(FData)
    and (TVarData(FData).VType = varSharedObject)
  then begin
    if GetAsBlobRef.IsUnicode then
      Result := GetAsBlobRef.AsWideString
    else
      Result := GetAsBlobRef.AsString;
  end
  else
    Result := inherited GetValue;
end;

procedure TMSParamDesc.SetValue(const Value: variant);
var
  ValueType: TVarType;
  ConvertedValue: Variant;
  Value1: Variant;
  i, l: integer;
begin
  ValueType := TVarData(Value).VType;

  if ValueType = varArray or varVariant then
    inherited SetValue(Value)
  else
  if not (VarIsEmpty(Value) or VarIsNull(Value)) then begin
    if FDataType = dtDate then
      inherited SetValue(Int(Value)) // drop time info
    else
    if (FDataType in [dtBytes, dtVarBytes{, dtBlob}]) and (ValueType <> varArray + varByte) then begin
      case ValueType of
        varShortInt, varByte: {1 byte}
          l := 1;
        varSmallint, varWord: {2 bytes}
          l := 2;
        varInteger, varLongWord: {4 bytes}
          l := 4;
        varInt64{$IFDEF VER12P}, varUInt64{$ENDIF}: {8 bytes}
          l := 8;
        else
          l := - 1;
      end;

      if l <> -1 then begin
        // reverse bytes order
        Value1 := VarArrayCreate([0, l - 1], varByte);
        for i := 0 to l - 1 do
          PAnsiChar(TVarData(Value1).VArray.Data)[i] := PAnsiChar(@TVarData(Value).VInteger)[l - 1 - i];
        ConvertedValue := Value1;
      end
      else begin
        if VarIsStr(Value) then
          ConvertedValue := Encoding.Default.GetBytes(AnsiString(Value))
        else
          ConvertedValue := Value;
      end;

      inherited SetValue(ConvertedValue);
    end
    else
    if (((FParamType = pdInput) and (FDataType in CharsByRef + BytesByRef)) or (FDataType in [dtBlob, dtMemo, dtWideMemo])) and
      (ValueType <> varArray + varByte) and (ValueType <> varSharedObject)
    then begin
      if FDataType in [dtWideString, dtWideMemo, dtXML] then
        inherited SetValue(WideString(VarToWideStr(Value)))
      else
        inherited SetValue(AnsiString(VarToStr(Value)));
    end
    else
      inherited;
  end
  else
    inherited;
end;

{ TMSFieldDesc }

destructor TMSFieldDesc.Destroy;
begin
{$IFNDEF LITE}
{$IFDEF MSWINDOWS}
  if FUDTDispatcher <> nil then begin
    FUDTDispatcher.ReleaseUDTProxy;
    IDispatch(FUDTDispatcher)._Release;
  end;
{$ENDIF}
{$ENDIF}
  inherited;
end;

{$IFDEF USE_CRTHREAD}
{ TMSThreadWrapper }

constructor TMSThreadWrapper.Create(Command: TCRCommand; RunMethod: TRunMethod);
begin
  inherited Create;
  FCommand := Command;
  FRunMethod := RunMethod;
end;

procedure TMSThreadWrapper.InternalExecute;
begin
  if Assigned(FRunMethod) then
    FRunMethod;
end;

function TMSThreadWrapper.CloneException(E: Exception): Exception;
begin
  Result := TMSSQLConnection(FCommand.GetConnection).FConnector.CloneException(E);
end;
{$ENDIF}

{ TMSSQLCommand }

constructor TMSSQLCommand.Create;
begin
  inherited;
  FBreakExecCS := TCriticalSection.Create;
end;

destructor TMSSQLCommand.Destroy;
begin
  FBreakExecCS.Free;
  inherited;
end;

procedure TMSSQLCommand.CheckSQLParamType(ParsedSQL: StringBuilder; Parser: TSQLParser; Param: TParamDesc);
var
  St: string;
begin
  if Param <> nil then begin
    while Parser.GetNext(St) = lcBlank do
      ParsedSQL.Append(St);

    if LowerCase(St) = 'out' then
      Param.SetParamType(pdInputOutput);
    Parser.Back;
  end;
end;

function TMSSQLCommand.GetBatchSQL(Iters: integer): string;
var
  OriginalSQL: string;
  BatchSQL: StringBuilder;
  i, ParamIndex, OpenBracket, CloseBracket, SQLLength: integer;
  HasParams: boolean;

  procedure AppendParams(Iteration, StartIndex: integer);
  var
    i, n: integer;
  begin
    n := StartIndex;
    for i := 0 to FParamsInfo.Count - 1 do begin
      if i = 0 then
        BatchSQL.Append(OriginalSQL, OpenBracket - 1, StartIndex - OpenBracket + 1)
      else
        BatchSQL.Append(OriginalSQL, n, FParamsInfo[i].StartPosition - n - 1);

      BatchSQL.Append('?');

      n := FParamsInfo[i].EndPosition - 1;
      Inc(ParamIndex);
      if i = (FParamsInfo.Count - 1) then
        BatchSQL.Append(OriginalSQL, n, CloseBracket - n);
    end;
  end;

begin
  OriginalSQL := Trim(FSQL);
  Result := OriginalSQL;

  SQLLength := Length(OriginalSQL);
  BatchSQL := StringBuilder.Create(SQLLength * Iters);
  ParamIndex := 1;
  HasParams := FParamsInfo.Count > 0;
  try
    case FParsedSQLType of
      qtInsert:
        if HasParams then begin
          OpenBracket := FParamsInfo[0].StartPosition;
          while OpenBracket >= 1 do begin
            if OriginalSQL[OpenBracket] = '(' then
              Break;
            Dec(OpenBracket);
          end;

          CloseBracket := FParamsInfo[FParamsInfo.Count - 1].EndPosition;
          while CloseBracket <= SQLLength do begin
            if OriginalSQL[CloseBracket] = ')' then
              Break;
            Inc(CloseBracket);
          end;

          BatchSQL.Append(OriginalSQL, 0, OpenBracket - 1);

          for i := 0 to Iters - 1 do begin
            if i > 0 then
              BatchSQL.Append(',');

            AppendParams(i, FParamsInfo[0].StartPosition - 1);
          end;

          if CloseBracket < SQLLength then
            BatchSQL.Append(OriginalSQL, CloseBracket, SQLLength - CloseBracket);
        end
        else
          for i := 0 to Iters - 1 do begin
            BatchSQL.Append(OriginalSQL);
            if OriginalSQL[SQLLength] <> ';' then
              BatchSQL.Append(';');
          end;
      qtUpdate,
      qtDelete: begin
        OpenBracket := 1;
        CloseBracket := SQLLength;
        for i := 0 to Iters - 1 do begin
          if HasParams then
            AppendParams(i, FParamsInfo[0].StartPosition - 1)
          else
            BatchSQL.Append(OriginalSQL);

          if OriginalSQL[SQLLength] <> ';' then
            BatchSQL.Append(';');
        end;
      end;
    end;

    Result := BatchSQL.ToString;
  finally
    BatchSQL.Free;
  end;
end;

class function TMSSQLCommand.GetTableInfoClass: TTableInfoClass;
begin
  Result := TMSTableInfo;
end;

class function TMSSQLCommand.GetSQLInfoClass: TSQLInfoClass;
begin
  Result := TMSSQLInfo;
end;

function TMSSQLCommand.GetCursorState: TCursorState;
begin
  Result := FCursorState;
end;

class function TMSSQLCommand.GetParserClass: TSQLParserClass;
begin
  Result := TMSParser;
end;

class function TMSSQLCommand.GetParamDescClass: TParamDescClass;
begin
  Result := TMSParamDesc;
end;

{$IFNDEF LITE}
class function TMSSQLCommand.GetMapRulesClass: TCRMapRulesClass;
begin
  Result := TMSMapRules;
end;
{$ENDIF}

procedure TMSSQLCommand.SetConnection(Value: TCRConnection);
begin
  if Value <> FConnection then begin
    inherited;
    FConnection := TMSSQLConnection(Value);
  end;
end;

function TMSSQLCommand.CalcEnableBCD: boolean;
begin
  Result := EnableBCD or ((FConnection <> nil) and TMSSQLConnection(FConnection).EnableBCD);
end;

function TMSSQLCommand.CalcEnableFMTBCD: boolean;
begin
  Result := EnableFMTBCD or ((FConnection <> nil) and TMSSQLConnection(FConnection).EnableFMTBCD);
  if not FSensibleBCDMapping then
    Result := Result and not EnableBCD;
end;

procedure TMSSQLCommand.SetCursorState(Value: TCursorState);
begin
  FCursorState := Value;
end;

function TMSSQLCommand.GetProp(Prop: integer; out Value: variant): boolean;
begin
  Result := True;
  case Prop of
    prIsStoredProc:
      Value := FIsSProc;
    prNonBlocking:
      Value := FNonBlocking;
    prUseDescribeParams:
      Value := FUseDescribeParams;
  else
    Result := inherited GetProp(Prop, Value);
  end;
end;

function TMSSQLCommand.SetProp(Prop: integer; const Value: variant): boolean;
begin
  Result := True;
  case Prop of
    prCommandTimeout:
      FCommandTimeout := Value;
    prIsStoredProc:
      FIsSProc := Boolean(Value);
    prNonBlocking:
      FNonBlocking := Value;
    prSensibleBCDMapping:
      FSensibleBCDMapping := Value;
    prUseDescribeParams:
      FUseDescribeParams := Value;
  else
    Result := inherited SetProp(Prop, Value);
  end;
end;

{ TMSSQLRecordSet }

constructor TMSSQLRecordSet.Create;
begin
  inherited;

  FWideStrings := True; // Native fields mapping
  FWideMemos := True;
  FUniqueRecords := {$IFNDEF LITE}True{$ELSE}False{$ENDIF};
  FHideSystemUniqueFields := True;
  FCursorUpdate := True;
  FCursorTypeChanged := nil;
  FCursorType := ctDefaultResultSet;
  FFetchRows := 25;
end;

procedure TMSSQLRecordSet.SetCommand(Value: TCRCommand);
begin
  inherited;

  FCommand := TMSSQLCommand(Value);
end;

procedure TMSSQLRecordSet.Disconnect;
begin
  GetDisconnectedMode;

  inherited;
end;

function TMSSQLRecordSet.CreateBlob(Field: TFieldDesc): MemData.TBlob;
begin
{$IFDEF HAVE_COMPRESS}
  if FCommand.FCompressBlob <> cbNone then
    Result := TCompressedBlob.Create((Field.SubDataType and sdtWide) <> 0) //d TODO: process Compressed
  else
{$ENDIF}
    Result := MemData.TBlob.Create((Field.SubDataType and sdtWide) <> 0);

  Result.EnableRollback;
end;

class function TMSSQLRecordSet.IsBlobDataType(DataType: word): boolean;
begin
  Result := (DataType = dtXML) or inherited IsBlobDataType(DataType);
end;

procedure TMSSQLRecordSet.CreateComplexField(RecBuf: IntPtr; Field: TFieldDesc);
var
  Blob: MemData.TBlob;
begin
  case Field.DataType of
    dtBlob, dtMemo, dtWideMemo, dtXML: begin
      Blob := CreateBlob(Field);
      SetObject(Field, RecBuf, Blob);
  end
  else
    inherited;
  end;
end;

procedure TMSSQLRecordSet.FreeComplexField(RecBuf: IntPtr; Field: TFieldDesc);
var
  Handle: IntPtr;
  so: TSharedObject;
  b: boolean;
begin
  inherited;

  if Field.DataType = dtXML then begin
    Handle := Marshal.ReadIntPtr(RecBuf, Field.Offset);
    if Handle <> nil then begin
      so := TSharedObject(GetGCHandleTarget(Handle));
      b := (so <> nil) and (so.RefCount = 1);
      so.Free;
      if b then
        Marshal.WriteIntPtr(RecBuf, Field.Offset, nil);
    end;
  end;
end;

procedure TMSSQLRecordSet.GetDataAsVariant(DataBuf: IntPtr; DataType: Word; SubDataType: Word; FieldLength: Integer; HasParent: boolean; IsFixed: boolean; var Value: variant; UseRollback: boolean);
var
  Blob: TBlob;
begin
  if DataType = dtXML then begin
      Blob := MemData.TBlob(GetGCHandleTarget(Marshal.ReadIntPtr(DataBuf)));
      if UseRollback and not Blob.UseRollback and Blob.CanRollback then begin
        Blob.UseRollback := True;
        try
          Value := Blob.AsString;
        finally
          Blob.UseRollback := False;
        end;
      end
      else
        Value := Blob.AsString;
  end
  else
    inherited;
end;

class function TMSSQLRecordSet.GetBufferSize(DataType: Word; LengthInChars: integer): integer;
begin
  case DataType of
    dtInt8, dtUInt8:
      Result := sizeof(byte);
  else
    Result := inherited GetBufferSize(DataType, LengthInChars);
  end;
end;

function TMSSQLRecordSet.GetFieldDescType: TFieldDescClass;
begin
  Result := TMSFieldDesc;
end;

function TMSSQLRecordSet.GetDisconnectedMode: boolean;
begin
  if (FCommand <> nil) and (FCommand.FConnection <> nil) then
    FDisconnectedMode := FCommand.FConnection.DisconnectedMode;
  Result := FDisconnectedMode;
end;

function TMSSQLRecordSet.GetWideMemos: boolean;
begin
  if (FCommand <> nil) and (FCommand.FConnection <> nil) then
    Result := TMSSQLConnection(FCommand.FConnection).Options.WideMemos
  else
    Result := FWideMemos;
end;

function TMSSQLRecordSet.CanUseAllKeyFields: boolean;
begin
  Result := True;
end;

function TMSSQLRecordSet.IdentityFieldIsData: boolean;
begin
  Result := True;
end;

function TMSSQLRecordSet.NeedInitFieldsOnFetch: boolean;
begin
  Result := FCommand.FIsSProc;
end;

procedure TMSSQLRecordSet.DetectIdentityField;
var
  FieldDesc: TMSFieldDesc;
  i: integer;
begin
  FIdentityField := nil;
  FTimeStampField := nil;

  for i := FFields.Count - 1 downto 0 do begin
    FieldDesc := TMSFieldDesc(FFields[i]);
    if FieldDesc.FieldDescKind <> fdkData then
      continue;

    if FieldDesc.IsAutoIncrement then begin
      if FSetFieldsReadOnly then
        FieldDesc.ReadOnly := True;

      if (FieldDesc.TableInfo <> nil) and (FieldDesc.TableInfo = UpdatingTableInfo) then
        FIdentityField := FieldDesc;
    end;

    if FieldDesc.IsTimestamp and not FieldDesc.Hidden then
      if (FieldDesc.TableInfo <> nil) and (FieldDesc.TableInfo = UpdatingTableInfo) then
        FTimestampField := FieldDesc;
  end;
end;

procedure TMSSQLRecordSet.FillKeyFieldDescs(out KeyFieldDescs: TFieldDescArray;
  ForceUseAllKeyFields: boolean);
var
  FieldDesc: TMSFieldDesc;
  i: integer;
begin
  if (FKeyFields <> '') or (FIdentityField <> nil) then
    inherited FillKeyFieldDescs(KeyFieldDescs, ForceUseAllKeyFields)
  else begin
    SetLength(KeyFieldDescs, 0);

    for i := 0 to FFields.Count - 1 do begin
      FieldDesc := TMSFieldDesc(FFields[i]);
      if FieldDesc.FieldDescKind <> fdkData then
        Continue;

      if ForceUseAllKeyFields or (FieldDesc.TableInfo = UpdatingTableInfo) then
        if FieldDesc.IsKey or FieldDesc.IsAutoIncrement then begin
          if Length(KeyFieldDescs) > 0 then
            if (KeyFieldDescs[High(KeyFieldDescs)].ActualName = FieldDesc.ActualName) and
              (TMSFieldDesc(KeyFieldDescs[High(KeyFieldDescs)]).BaseTableName = FieldDesc.BaseTableName) then
              Continue;

          SetLength(KeyFieldDescs, Length(KeyFieldDescs) + 1);
          KeyFieldDescs[High(KeyFieldDescs)] := FieldDesc;
        end;
    end;
  end;
end;

procedure TMSSQLRecordSet.ExplicitInitFields;
var
  NeedReset: boolean;
begin
  NeedReset := GetCommand.GetCursorState <= csPrepared;
  try
    inherited;
  finally
    if NeedReset then begin
      GetCommand.SetCursorState(csInactive);
      GetCommand.CommandType := ctUnknown;
    end;
  end;
end;

function TMSSQLRecordSet.FieldListDependsOnParams: boolean;
begin
  Result := (FCommand <> nil) and FCommand.FIsSProc;
end;

procedure TMSSQLRecordSet.FillTablesAliases;
// For
//   SELECT FieldName FieldAlias FROM TableName TableAlias
// must be
//   Field.Name = 'FieldAlias'
//   Field.ActualName = 'FieldAlias'
//   Field.TableName = '' ???
//   Field.BaseColumnName = 'c_int'
//   Field.BaseTableName = 'ALL_TYPES'
var
  Parser: TMSParser;
  TableName: string; // Table or view name
  StLex, Alias: string;
  Info: TSQLObjectInfo;
  Code: integer;
  TableInfo: TCRTableInfo;
  TableCount: integer;
  BracketCount: integer;
  InNestedQuery: boolean;
begin
  TableCount := 0;
  Parser := TMSParser.Create(FCommand.SQL);
  Parser.OmitBlank := False;
  Parser.OmitComment := True;
  try
    Code := Parser.ToLexem([lxWITH, lxSELECT]);
    if Code = lxWITH then
      Code := Parser.ToLexem(lxSELECT, True);

    if Code <> lcEnd then
      if Parser.ToLexem(lxFROM, True) <> lcEnd then
        repeat
          repeat
            Code := Parser.GetNext(StLex); // Omit blank
          until Code <> lcBlank;

          InNestedQuery := False;
          if Code = lxLeftBracket then begin
            BracketCount := 0;
            repeat
              Code := Parser.GetNextToken;
              if Code = lxLeftBracket then
                Inc(BracketCount)
              else
              if Code = lxRightBracket then begin
                if BracketCount > 0 then
                  Dec(BracketCount)
                else
                  break;
              end
              else
              if BracketCount = 0 then
                if Code = lxFROM then begin
                  InNestedQuery := True;
                  break;
                end;
            until Code = lcEnd;

            if InNestedQuery then begin
              repeat
                Code := Parser.GetNext(StLex); // Omit blank
              until Code <> lcBlank;
              TableName := StLex;
            end
            else
              TableName := '';
          end
          else
            TableName := StLex;

          Inc(TableCount);
          BracketCount := 0;

          // TableName
          while True do begin
            Code := Parser.GetNext(StLex);

            if (Code in [lxComma, lxSemicolon]) and (BracketCount = 0) then
              Break;

            if {(Length(StLex) > 0) and (StLex[1] in ['[, ' + '], ' + '", ' + '.']) and}
              ((Code <> lcEnd) and (Code <> lcBlank)) or (BracketCount > 0) then begin
              if Code = lxLeftBracket then
                Inc(BracketCount)
              else
              if Code = lxRightBracket then
                Dec(BracketCount);
              TableName := TableName + StLex;
            end
            else
              Break;
          end;

          if InNestedQuery then begin
            BracketCount := 0;
            repeat
              Code := Parser.GetNextToken;
              if Code = lxLeftBracket then
                Inc(BracketCount)
              else
              if Code = lxRightBracket then begin
                if BracketCount > 0 then
                  Dec(BracketCount)
                else
                  break;
              end;
            until Code = lcEnd;

            if Code = lxRightBracket then
              Code := Parser.GetNext(StLex);
          end;

          while Code = lcBlank do
            Code := Parser.GetNext(StLex); // Omit blank

          if not (Code in [lcEnd, lxComma, lxSemicolon]) then begin
            if Code = lxAS then begin
              Parser.GetNextToken; // blank
              Parser.GetNext(Alias);
              Code := Parser.GetNextToken;
            end
            else
            if Code = lcIdent then begin
              Alias := StLex;
              Code := Parser.GetNextToken;
            end
            else begin
              Alias := '';
              Parser.Back;
            end;

            if Code <> lxComma then begin
              Code := Parser.ToLexem([lxComma, lxJOIN, lxWHERE, lxHAVING, lxGROUP, lxORDER, lxUNION]);

              if Code in [lxWHERE, lxHAVING, lxGROUP, lxORDER] then
                Code := Parser.ToLexem(lxUNION, True);

              if Code = lxUNION then
                Code := Parser.ToLexem(lxFROM, True);

              if Code <> lcEnd then
                Code := lxComma;
            end;
          end
          else
            Alias := '';

          if TableName <> '' then begin
            TableName := FCommand.SQLInfo.NormalizeName(TableName, True, True);
            if TableName = '' then
              DatabaseError('TableName cannot be empty');

            FCommand.SQLInfo.SplitObjectName(TableName, Info);
            TableName := GenerateTableName(MSSQLInfo.UnQuote(Info.Catalog), Info.Schema, Info.Name,
              FCommand.SQLInfo.NormalizeName(TMSSQLConnection(FCommand.FConnection).Database, False, True));

            if Alias <> '' then
              Alias := FCommand.SQLInfo.NormalizeName(Alias, True, True);

            if (TableCount = 1) and (Code <> lxComma) and (FTablesInfo.Count = 1) then begin
              TableInfo := FTablesInfo[0];
              if not SameText(TableInfo.TableName, TableName) then begin
                Alias := TableName;
                TableInfo.IsView := True;
              end;
            end
            else begin
              TableInfo := FTablesInfo.FindByNameAndAlias(TableName, Alias);
              if TableInfo = nil then begin
                TableInfo := FTablesInfo.FindByName(TableName);
                if (TableInfo = nil) or (TableInfo.TableAlias <> '') then begin
                  TableInfo := FTablesInfo.Add;
                  TableInfo.TableName := TableName;
                  TableInfo.TableAlias := '';
                  TableInfo.IsView := True;
                end
              end;
            end;

            if Alias <> '' then
              TableInfo.TableAlias := Alias;
          end;

        until Code <> lxComma;
  finally
    Parser.Free;
  end;
end;

function TMSSQLRecordSet.FindTableInfoBySimpleName(const Name: string): integer;
var
  i: integer;
begin
  Result := -1;
  for i := 0 to FTablesInfo.Count - 1 do
    if FTablesInfo.CaseSensitive and (TMSTableInfo(FTablesInfo[i]).BaseTableName = Name) or
      not FTablesInfo.CaseSensitive and SameText(TMSTableInfo(FTablesInfo[i]).BaseTableName, Name)
    then begin
      Result := i;
      Break;
    end;
end;

procedure TMSSQLRecordSet.SetIndexFieldNames(const Value: string);
begin
  if ServerCursorUsed and not CachedUpdates then // for TableTypeRecordSet
    DatabaseError(SLocalSortingServerCursor);

  inherited SetIndexFieldNames(Value);
end;

procedure TMSSQLRecordSet.SortItems;
begin
{$IFDEF USE_CRTHREAD}
  if (FFetchExecutor <> nil) and (FCommand.GetCursorState = csFetchingAll) then begin
    FFetchExecutor.Resume;
    FFetchExecutor.WaitFor;
  end;
{$ENDIF}

  inherited SortItems;

{$IFDEF USE_CRTHREAD}
  if FFetchExecutor <> nil then
    FFetchExecutor.Resume;
{$ENDIF}
end;

function TMSSQLRecordSet.IsCaseSensitive: boolean;
begin
  Result := False;
end;

function TMSSQLRecordSet.CursorTypeForFetching: TMSCursorType;
begin
  if (FCursorType = ctBaseTable) and not FReadOnly and FCursorUpdate then
    Result := ctDynamic
  else
    Result := FCursorType;
end;

function TMSSQLRecordSet.ServerCursorUsed: boolean;
begin
  Result := CursorTypeForFetching in ServerCursorTypes;
end;

function TMSSQLRecordSet.NeedGetRecordAfterGotoBookmark: boolean;
begin
  Result := ServerCursorUsed;
end;

function TMSSQLRecordSet.CanFetchBack: boolean;
begin
  Result := ServerCursorUsed;
end;

procedure TMSSQLRecordSet.InsertRecord(RecBuf: IntPtr);
var
  Field: TFieldDesc;
  i: integer;
begin
  if (CursorTypeForFetching in ServerCursorTypes) and FCursorUpdate then begin
    InternalAppend(RecBuf);

    if IntPtr(CurrentItem) = nil then begin
      if IntPtr(FirstItem) <> nil then
        CurrentItem := FirstItem
      else
      if IntPtr(LastItem) <> nil then
        CurrentItem := LastItem;
    end;
    if IntPtr(CurrentItem) = nil then
      CurrentItem := AppendItem
    else
      FreeComplexFields(PtrOffset(CurrentItem, sizeof(TItemHeader)), True);

    PutRecord(RecBuf);
    ReorderItems(CurrentItem, roInsert);

    if CursorTypeForFetching = ctKeySet then begin
      FirstItem := nil;
      CurrentItem := nil;
      LastItem := nil;

      SetToEnd;
    end
    else begin
      Assert(CursorTypeForFetching in [ctDynamic, ctBaseTable]);
      if HasBlobFields then
        for i := 0 to FFields.Count - 1 do begin
          Field := FFields[i];
          if Field.IsBlob then
            MemData.TBlob(GetObject(Field, RecBuf)).Commit;
        end;

      FirstItem := nil;
      CurrentItem := nil;

      FLastFetchBack := False;
      SetToEnd;
    end;
  end
  else
  if (CursorTypeForFetching in ServerCursorTypes) and not FCursorUpdate then  begin
    if FRecordCount = 0 then begin
      InternalAppend(RecBuf);

      CurrentItem := AppendItem;
      PutRecord(RecBuf);
      ReorderItems(CurrentItem, roInsert);

      CurrentItem := nil;
      FBof := False;
    end
    else begin
      InternalAppend(RecBuf);
      FreeComplexFields(RecBuf, True);
      SetToEnd;
      CurrentItem := LastItem;

      FBof := IntPtr(FirstItem) = nil;
      FEof := IntPtr(LastItem) = nil;
    end;
  end
  else
    inherited;
end;

procedure TMSSQLRecordSet.UpdateRecord(RecBuf: IntPtr);
begin
  inherited;
end;

procedure TMSSQLRecordSet.DeleteRecord;
begin
  if CursorTypeForFetching in ServerCursorTypes then begin
    InternalDelete;
    RemoveRecord;
    if CursorTypeForFetching in [ctDynamic, ctBaseTable] then begin
      FRecordCount := - 1;
      FLastFetchBack := False;
    end;

    Fetch;
    CurrentItem := FirstItem;

    if IntPtr(CurrentItem) = nil then begin
      Fetch(True);
      CurrentItem := FirstItem;
    end;
  end
  else
    inherited;
end;

procedure TMSSQLRecordSet.SetToBegin;
begin
  case CursorTypeForFetching of
    ctStatic, ctKeyset:
      try
        FFetchFromBookmark := True;
        FBookmarkSize := sizeof(byte);
        FBookmarkValue := DBBMK_FIRST;
        Fetch;
      finally
        FFetchFromBookmark := False;
        FBookmarkSize := sizeof(FBookmarkValue);
      end;
    ctDynamic:
      while Fetch(True) do;
  end;
  inherited;
end;

procedure TMSSQLRecordSet.SetToEnd;
begin
  if CursorTypeForFetching in [ctStatic, ctKeyset] then
    try
      FFetchFromBookmark := True;
      FBookmarkSize := sizeof(byte);
      FBookmarkValue := DBBMK_LAST;
      Fetch;
    finally
      FFetchFromBookmark := False;
      FBookmarkSize := sizeof(FBookmarkValue);
    end
  else
    FetchAll;

  inherited;
end;

function TMSSQLRecordSet.FetchToBookmarkValue: boolean; // Fetch to Bookmark. Bookmark value is stored in FBookmarkValue. Bookmark value used only for ctStatic and ctKeyset. For ctDynamic method refetched current record in specified direction
begin
  Assert(ServerCursorUsed);
  try
    FFetchFromBookmark := True;
    Result := Fetch;
  finally
    FFetchFromBookmark := False;
  end;
end;

procedure TMSSQLRecordSet.SetToBookmark(Bookmark: PRecBookmark);
begin
  if CursorTypeForFetching in [ctStatic, ctKeyset] then begin
    // Cannot optimize - used to RefreshRecord
    // if (FBookmarkValue <> Bookmark.Order) or (CurrentItem = nil) then begin
    if IntPtr(Bookmark) <> nil then begin
      FBookmarkValue := Bookmark.Order;
      FetchToBookmarkValue;
    end;
  end;

  inherited;
end;

function TMSSQLRecordSet.CompareBookmarks(Bookmark1, Bookmark2: PRecBookmark): integer;
const
  RetCodes: array[Boolean, Boolean] of ShortInt = ((2,-1), (1,0));
begin
  if CursorTypeForFetching in [ctKeyset, ctStatic] then begin
    // Copied from TData.CompareBookmarks
    Result := RetCodes[IntPtr(Bookmark1) = nil, IntPtr(Bookmark2) = nil];
    if Result = 2 then begin
      if Bookmark1.Order >= Bookmark2.Order then
        if Bookmark1.Order = Bookmark2.Order then
          Result := 0
        else
          Result := 1
      else
        Result := -1
    end;
  end
  else
    Result := inherited CompareBookmarks(Bookmark1, Bookmark2);
end;

function TMSSQLRecordSet.IsMetaInfo: boolean;
begin
  Result := False;
end;

procedure TMSSQLRecordSet.FetchAll;
begin
  if (FCommand.GetCursorState < csFetchingAll) or (CursorTypeForFetching = ctDynamic) then begin
    FCommand.SetCursorState(csFetchingAll);
  {$IFDEF USE_CRTHREAD}
    if FCommand.FNonBlocking then begin
      if FFetchExecutor <> nil then
        FFetchExecutor.Free;

      FFetchExecutor := TMSThreadWrapper.Create(FCommand, DoFetchAll);
      FFetchExecutor.OnException := DoFetchException;
      FFetchExecutor.OnTerminate := DoFetchTerminate;
      FFetchExecutor.OnSendEvent := DoFetchSendEvent;
      FStringHeap.ThreadSafety := True;
      // FFetchExecutor.Resume; // in TCustomMSDataSet.SetActive
    end
    else
  {$ENDIF}
      DoFetchAll;
  end;
end;

procedure TMSSQLRecordSet.DoFetchAll; // FFetchExecutor.FThread context
begin
  while Fetch do
  {$IFDEF USE_CRTHREAD}
    if (FFetchExecutor <> nil) and FWaitForFetchBreak then
      Break;
  {$ELSE}
    ;
  {$ENDIF}
end;

procedure TMSSQLRecordSet.BreakFetch;
begin
  inherited;

{$IFDEF USE_CRTHREAD}
  if FFetchExecutor <> nil then begin
    FFetchExecutor.Free;
    FFetchExecutor := nil;
  end;
{$ENDIF}
end;

const
  FE_AFTERFETCH = 1;

procedure TMSSQLRecordSet.DoFetchTerminate(Sender: TObject); // MainThread context
begin
  EndFetchAll;
end;

procedure TMSSQLRecordSet.DoFetchException(Sender: TObject; E: Exception; var Fail: boolean); // MainThread context
begin
{$IFDEF MSWINDOWS}
  if (E is EOLEDBError) and (EOLEDBError(E).ErrorCode = DB_E_CANCELED) then
    Fail := False
  else
{$ENDIF}
  if E.Message = SOpeningWasCanceled then
    Fail := False
  else
    if (FCommand <> nil) and (FCommand.FConnection <> nil) {$IFNDEF NODBACCESS}and (E is EDAError){$ENDIF} then
      FCommand.FConnection.DoError(E, Fail);
end;

procedure TMSSQLRecordSet.DoFetchSendEvent(Sender: TObject; Event: Pointer);
begin
  if NativeUInt(Event) = FE_AFTERFETCH then
    if Assigned(FOnAfterFetch) then
      FOnAfterFetch();
end;

procedure TMSSQLRecordSet.EndFetchAll; // MainThread context
begin
  FStringHeap.ThreadSafety := False;
end;

procedure TMSSQLRecordSet.DoAfterFetch;
begin
  if Assigned(FOnAfterFetch) then begin
  {$IFDEF USE_CRTHREAD}
    if FCommand.FNonBlocking and (FFetchExecutor <> nil) and FFetchExecutor.InThread then
      FFetchExecutor.SendEvent(Pointer(FE_AFTERFETCH))
    else
  {$ENDIF}
      FOnAfterFetch();
  end;
end;

function TMSSQLRecordSet.GetProp(Prop: integer; out Value: variant): boolean;
begin
  Result := True;
  case Prop of
    prCommandTimeout:
      Value := FCommand.FCommandTimeout;
    prCursorType:
      Value := Variant(FCursorType);
    prCursorUpdate:
      Value := FCursorUpdate;
    prDisableMultipleResults:
      Value := FDisableMultipleResults;
    prIsStoredProc:
      FCommand.GetProp(prIsStoredProc, Value);
    prNonBlocking:
      FCommand.GetProp(prNonBlocking, Value);
    prUniqueRecords:
      Value := FUniqueRecords;
    prWideMemos:
      Value := FWideMemos;
    prWideStrings:
      Value := FWideStrings;
  else
    Result := inherited GetProp(Prop, Value);
  end;
end;

function TMSSQLRecordSet.SetProp(Prop: integer; const Value: variant): boolean;
begin
  Result := True;
  case Prop of
    prBaseTableName:
      FBaseTableName := Value;
    prCommandTimeout: begin
      Assert(FCommand <> nil);
      FCommand.FCommandTimeout := Value;
    end;
    prCursorType: begin
      FCursorType := TMSCursorType(Value);
      if FCursorType in ServerCursorTypes then begin
        FFetchAll := False;
        if (FIndexFieldNames <> '') and not CachedUpdates then // for TableTypeRecordSet
          DatabaseError(SLocalSortingServerCursor);
      end;
    end;
    prCursorUpdate:
      FCursorUpdate := Value;
    prDisableMultipleResults:
      FDisableMultipleResults := Value;
    prHideSystemUniqueFields:
      FHideSystemUniqueFields := Value;
    prIsStoredProc:
      FCommand.SetProp(prIsStoredProc, Value);
    prNonBlocking:
      FCommand.SetProp(prNonBlocking, Value);
    prNotificationMessage:
      FCommand.SetProp(prNotificationMessage, Value);
    prNotificationService:
      FCommand.SetProp(prNotificationService, Value);
    prNotificationTimeout:
      FCommand.SetProp(prNotificationTimeout, Value);
    prRoAfterUpdate:
      FroAfterUpdate := Value;
    prUniqueRecords:
      FUniqueRecords := Value;
    prWideMemos:
      FWideMemos := Value;
    prWideStrings:
      FWideStrings := Value;
  else
    Result := inherited SetProp(Prop, Value);
  end;
end;

{$IFNDEF LITE}
{ TMSSQLMetaData }

function TMSSQLMetaData.ConvertToMetaDataType(const MetaDataKind: string): TMSMetaDataType;
begin
  if CompareText(MetaDataKind, 'databases') = 0 then
    Result := _otDatabases
  else if CompareText(MetaDataKind, 'tables') = 0 then
    Result := _otTables
  else if CompareText(MetaDataKind, 'constraints') = 0 then
    Result := _otTableConstraints
  else if CompareText(MetaDataKind, 'columns') = 0 then
    Result := _otColumns
  else if CompareText(MetaDataKind, 'indexes') = 0 then
    Result := _otIndexes
  else if CompareText(MetaDataKind, 'indexcolumns') = 0 then
    Result := _otIndexColumns
  else if CompareText(MetaDataKind, 'procedures') = 0 then
    Result := _otStoredProcs
  else if CompareText(MetaDataKind, 'procedureparameters') = 0 then
    Result := _otStoredProcParams
  else if CompareText(MetaDataKind, 'columnprivileges') = 0 then
    Result := _otColumnPrivileges
  else if CompareText(MetaDataKind, 'foreignkeys') = 0 then
    Result := _otForeignKeys
  else if CompareText(MetaDataKind, 'primarykeys') = 0 then
    Result := _otPrimaryKeys
  else if CompareText(MetaDataKind, 'linkedservers') = 0 then
    Result := _otLinkedServers
  else if CompareText(MetaDataKind, 'servertypes') = 0 then
    Result := _otServerTypes
  else if CompareText(MetaDataKind, 'schemata') = 0 then
    Result := _otSchemata
  else if CompareText(MetaDataKind, 'statistics') = 0 then
    Result := _otStatistics
  else if CompareText(MetaDataKind, 'aliases') = 0 then
    Result := _otAliases
  else if CompareText(MetaDataKind, 'synonyms') = 0 then
    Result := _otSynonyms
  else if CompareText(MetaDataKind, 'views') = 0 then
    Result := _otViews
  else if CompareText(MetaDataKind, 'systemtables') = 0 then
    Result := _otSystemTables
  else if CompareText(MetaDataKind, 'globaltemptables') = 0 then
    Result := _otGlobalTempTables
  else if CompareText(MetaDataKind, 'localtemptables') = 0 then
    Result := _otLocalTempTables
  else if CompareText(MetaDataKind, 'systemviews') = 0 then
    Result := _otSystemViews
  else if CompareText(MetaDataKind, 'aliasesinfo') = 0 then
    Result := _otAliasesInfo
  else if CompareText(MetaDataKind, 'tablesinfo') = 0 then
    Result := _otTablesInfo
  else if CompareText(MetaDataKind, 'synonymsinfo') = 0 then
    Result := _otSynonymsInfo
  else if CompareText(MetaDataKind, 'systemtablesinfo') = 0 then
    Result := _otSystemTablesInfo
  else if CompareText(MetaDataKind, 'viewsinfo') = 0 then
    Result := _otViewsInfo
  else if CompareText(MetaDataKind, 'globaltemptablesinfo') = 0 then
    Result := _otGlobalTempTablesInfo
  else if CompareText(MetaDataKind, 'localtemptablesinfo') = 0 then
    Result := _otLocalTempTablesInfo
  else if CompareText(MetaDataKind, 'externaltablesinfo') = 0 then
    Result := _otExternalTablesInfo
  else if CompareText(MetaDataKind, 'systemviewsinfo') = 0 then
    Result := _otSystemViewsInfo
  else if CompareText(MetaDataKind, 'tableprivileges') = 0 then
    Result := _otTablePrivileges
  else if CompareText(MetaDataKind, 'assemblies') = 0 then
    Result := _otAssemblies
  else if CompareText(MetaDataKind, 'assemblydependencies') = 0 then
    Result := _otAssemblyDependencies
  else if CompareText(MetaDataKind, 'usertypes') = 0 then
    Result := _otUserTypes
  else if CompareText(MetaDataKind, 'xmlcollections') = 0 then
    Result := _otXMLCollections
  else if CompareText(MetaDataKind, 'checkconstraints') = 0 then
    Result := _otCheckConstraints
  else if CompareText(MetaDataKind, 'checkconstraintsbytable') = 0 then
    Result := _otCheckConstraintsByTable
  else if CompareText(MetaDataKind, 'constraintcolumnusage') = 0 then
    Result := _otConstraintColumnUsage
  else if CompareText(MetaDataKind, 'tablestatistics') = 0 then
    Result := _otTableStatistics
  else if CompareText(MetaDataKind, 'tabletypes') = 0 then
    Result := _otTableTypes
  else if CompareText(MetaDataKind, 'tabletypeprimarykeys') = 0 then
    Result := _otTableTypePrimaryKeys
  else if CompareText(MetaDataKind, 'tabletypecolumns') = 0 then
    Result := _otTableTypeColumns
  else
    Result := _otUnknown;
end;

function TMSSQLMetaData.RequestIRowset(const MetaDataType: TMSMetaDataType; Restrictions: TStrings): TData;
begin
{$IFDEF FPC}
  Result := nil;
{$ENDIF}
  raise Exception.Create(SUnsupportedMetaDataKind);
end;

function TMSSQLMetaData.InternalGetMetaData(const MetaDataKind: string; Restrictions: TStrings): TData;
const
  DBSchemaRowsetsSupportedBySQLAzure = [
    _otDatabases, _otTables
  {$IFDEF MSWINDOWS}
    , _otAliases, _otGlobalTempTables, _otLocalTempTables,
    _otSynonyms, _otSystemTables, _otSystemViews, _otViews
  {$ENDIF}
  ];
  MetaDataSupportedBySQLAzure = [
    _otColumns, _otStoredProcs, _otStoredProcParams,
    _otIndexes, _otIndexColumns, _otTableConstraints

  ];
  MetaDataSupportedInDirect = [
    _otColumns, _otStoredProcs, _otStoredProcParams, _otIndexes,
    _otIndexColumns, _otTableConstraints, _otTables, _otDatabases
  ];

var
  MetaDataType: TMSMetaDataType;
begin
  MetaDataType := ConvertToMetaDataType(MetaDataKind);

  if MetaDataType = _otUnknown then
    Result := inherited InternalGetMetaData(MetaDataKind, Restrictions)
  else
  if FRecordSet.FCommand.FConnection.IsSQLAzureEdition and
    not (MetaDataType in DBSchemaRowsetsSupportedBySQLAzure) then begin
    if MetaDataType in MetaDataSupportedBySQLAzure then
      Result := inherited InternalGetMetaData(MetaDataKind, Restrictions)
    else
      raise Exception.Create(SAzureNotSupportMetaDataKind);
  end
  else
    if MetaDataType in MetaDataSupportedInDirect then
      Result := inherited InternalGetMetaData(MetaDataKind, Restrictions)
    else
      Result := RequestIRowset(MetaDataType, Restrictions);
end;

function TMSSQLMetaData.GetSchemaNameFunc: string;
begin
  Assert(FRecordSet <> nil);
  Assert(FRecordSet.FCommand.FConnection <> nil);
  if FRecordSet.FCommand.FConnection.ServerMajorVer >= 9 then
    Result := 'schema_name'
  else
    Result := 'user_name';
end;

procedure TMSSQLMetaData.InternalGetMetaDataKindsList(List: TStringList);
begin
  inherited;

  List.Add('Databases');
  List.Sort;
end;

function TMSSQLMetaData.GetProcedures(Restrictions: TStrings): TData;
const
  fmtGetNonSystemProceduresSQL =
    'SELECT '#$D#$A +
    '  CAST(db_name() AS VARCHAR(128)) AS PROCEDURE_CATALOG,'#$D#$A +
    '  CAST(%0:s(uid) AS VARCHAR(128)) AS PROCEDURE_SCHEMA,'#$D#$A +
    '  CAST(name AS VARCHAR(128)) AS PROCEDURE_NAME,'#$D#$A +
    '  CAST(xtype AS VARCHAR(2)) AS PROCEDURE_TYPE,'#$D#$A +
    '  crdate AS DATE_CREATED,'#$D#$A +
    '  CAST(null AS DATETIME) AS DATE_MODIFIED,'#$D#$A +
    '  CASE '#$D#$A +
    '    WHEN xtype IN (''P'',''X'') THEN 1 '#$D#$A +
    '    ELSE 0 '#$D#$A +
    '  END AS OVERLOAD '#$D#$A +
    'FROM sysobjects o'#$D#$A +
    'WHERE %1:s (xtype in (''P'',''FN'',''TF'',''X''))'#$D#$A;
  fmtGetNonSystemProceduresSQL2005 =
    'UNION '#$D#$A +
    'SELECT '#$D#$A +
    '  CAST(db_name() AS VARCHAR(128)) AS PROCEDURE_CATALOG,'#$D#$A +
    '  CAST(%0:s(uid) AS VARCHAR(128)) AS PROCEDURE_SCHEMA,'#$D#$A +
    '  CAST(name AS VARCHAR(128)) AS PROCEDURE_NAME,'#$D#$A +
    '  CAST(xtype AS VARCHAR(2)) AS PROCEDURE_TYPE,'#$D#$A +
    '  crdate AS DATE_CREATED,'#$D#$A +
    '  CAST(null AS DATETIME) AS DATE_MODIFIED,'#$D#$A +
    '  procedure_number AS OVERLOAD '#$D#$A +
    'FROM sysobjects o JOIN sys.numbered_procedures p on (p.object_id = o.id)'#$D#$A +
    'WHERE %1:s (xtype in (''P'',''X''))';

  fmtGetSystemProceduresSQL2000 =
    'SELECT '#$D#$A +
    '  CAST(db_name() AS VARCHAR(128)) AS PROCEDURE_CATALOG,'#$D#$A +
    '  CAST(%0:s(uid) AS VARCHAR(128)) AS PROCEDURE_SCHEMA,'#$D#$A +
    '  CAST(name AS VARCHAR(128)) AS PROCEDURE_NAME,'#$D#$A +
    '  CAST(xtype AS VARCHAR(2)) AS PROCEDURE_TYPE,'#$D#$A +
    '  crdate AS DATE_CREATED,'#$D#$A +
    '  CAST(null AS DATETIME) AS DATE_MODIFIED,'#$D#$A +
    '  CASE '#$D#$A +
    '    WHEN xtype IN (''P'',''X'') THEN 1 '#$D#$A +
    '    ELSE 0 '#$D#$A +
    '  END AS OVERLOAD '#$D#$A +
    'FROM sysobjects o'#$D#$A +
    'WHERE %1:s (xtype in (''P'',''FN'',''TF'',''X'',''IF''))'#$D#$A;

  fmtGetSystemProceduresSQL2005 =
    'SELECT '#$D#$A +
    '  CAST(db_name() AS VARCHAR(128)) AS PROCEDURE_CATALOG,'#$D#$A +
    '  CAST(%0:s(schema_id) AS VARCHAR(128)) AS PROCEDURE_SCHEMA,'#$D#$A +
    '  CAST(name AS VARCHAR(128)) AS PROCEDURE_NAME,'#$D#$A +
    '  CAST(type AS VARCHAR(2)) AS PROCEDURE_TYPE,'#$D#$A +
    '  create_date AS DATE_CREATED,'#$D#$A +
    '  modify_date AS DATE_MODIFIED,'#$D#$A +
    '  CASE '#$D#$A +
    '    WHEN type IN (''P'',''X'') THEN 1 '#$D#$A +
    '    ELSE 0 '#$D#$A +
    '  END AS OVERLOAD '#$D#$A +
    'FROM sys.all_objects o'#$D#$A +
    'WHERE %1:s (type in (''P'',''FN'',''TF'',''X'',''IF''))'#$D#$A +
    'UNION '#$D#$A +
    'SELECT '#$D#$A +
    '  CAST(db_name() AS VARCHAR(128)) AS PROCEDURE_CATALOG,'#$D#$A +
    '  CAST(%0:s(schema_id) AS VARCHAR(128)) AS PROCEDURE_SCHEMA,'#$D#$A +
    '  CAST(name AS VARCHAR(128)) AS PROCEDURE_NAME,'#$D#$A +
    '  CAST(type AS VARCHAR(2)) AS PROCEDURE_TYPE,'#$D#$A +
    '  create_date AS DATE_CREATED,'#$D#$A +
    '  modify_date AS DATE_MODIFIED,'#$D#$A +
    '  procedure_number AS OVERLOAD '#$D#$A +
    'FROM sys.all_objects o JOIN sys.numbered_procedures p on (p.object_id = o.object_id)'#$D#$A +
    'WHERE %1:s (type in (''P'',''X''))';

  fmtOrderBySQL = ' ORDER BY 2, 3';

var
  {Catalog, }ProcSchema, ProcName, Scope, WhereClause, SQL: string;
begin
  if FRecordSet.FCommand.FConnection.Provider = prCompact then begin
    CreateProceduresFields;
    FMemData.Open;
    Result := FMemData;
    Exit;
  end;

//  Catalog := Trim(Restrictions.Values['PROCEDURE_CATALOG']);
  ProcSchema := Trim(Restrictions.Values['PROCEDURE_SCHEMA']);
  ProcName := Trim(Restrictions.Values['PROCEDURE_NAME']);
  Scope := AnsiUpperCase(Trim(Restrictions.Values['SCOPE']));

  WhereClause := '';
  if (Scope = 'LOCAL') or (FRecordSet.FCommand.FConnection.ServerMajorVer < 9) then
    AddWhere(WhereClause, GetSchemaNameFunc + '(uid)', ProcSchema)
  else
    AddWhere(WhereClause, GetSchemaNameFunc + '(schema_id)', ProcSchema);
  AddWhere(WhereClause, 'name', ProcName);
  if WhereClause <> '' then
    WhereClause := WhereClause + ' AND';

  if Scope = 'LOCAL' then begin
    if FRecordSet.FCommand.FConnection.ServerMajorVer >= 9 then // SQL Server 2005
      SQL := Format(fmtGetNonSystemProceduresSQL + fmtGetNonSystemProceduresSQL2005, [GetSchemaNameFunc, WhereClause])
    else
      SQL := Format(fmtGetNonSystemProceduresSQL, [GetSchemaNameFunc, WhereClause]);
  end
  else begin
    if FRecordSet.FCommand.FConnection.ServerMajorVer >= 9 then // SQL Server 2005
      SQL := Format(fmtGetSystemProceduresSQL2005, [GetSchemaNameFunc, WhereClause])
    else
      SQL := Format(fmtGetSystemProceduresSQL2000, [GetSchemaNameFunc, WhereClause]);
  end;

  FRecordSet.SetSQL(SQL + fmtOrderBySQL);
  FRecordSet.Open;
  Result := FRecordSet;
end;

function TMSSQLMetaData.GetIndexes(Restrictions: TStrings): TData;
const
  fmtGetIndexesSQL =
    'SELECT '#$D#$A +
    '  %0:s AS TABLE_CATALOG,'#$D#$A +
    '  CAST(%3:s(o.uid) AS VARCHAR(128)) AS TABLE_SCHEMA,'#$D#$A +
    '  CAST(o.name AS VARCHAR(128)) AS TABLE_NAME,'#$D#$A +
    '  %0:s AS INDEX_CATALOG,'#$D#$A +
    '  CAST(%3:s(o.uid) AS VARCHAR(128)) AS INDEX_SCHEMA,'#$D#$A +
    '  CAST(x.name AS VARCHAR(128)) AS INDEX_NAME,'#$D#$A +
    '  (CASE WHEN x.status & 0x2 <> 0 THEN 1 ELSE 0 END) AS [UNIQUE] '#$D#$A +
    'FROM %1:s..sysobjects o, %1:s..sysindexes x '#$D#$A +
    'WHERE '#$D#$A +
    '  o.id = x.id '#$D#$A +
    '  AND o.xtype <> ''S'' '#$D#$A +
    '  AND LEFT(x.name, 8/*_WA_Sys_*/) <> ''_WA_Sys_'''#$D#$A +
    '  %2:s '#$D#$A +
    'ORDER BY o.uid, o.name, x.name';

  fmtGetIndexesSQLAzure =
    'SELECT '#$D#$A +
    '  CAST(db_name() AS VARCHAR(128)) AS TABLE_CATALOG,'#$D#$A +
    '  CAST(schema_name(o.uid) AS VARCHAR(128)) AS TABLE_SCHEMA,'#$D#$A +
    '  CAST(o.name AS VARCHAR(128)) AS TABLE_NAME,'#$D#$A +
    '  CAST(db_name() AS VARCHAR(128)) AS INDEX_CATALOG,'#$D#$A +
    '  CAST(schema_name(o.uid) AS VARCHAR(128)) AS INDEX_SCHEMA,'#$D#$A +
    '  CAST(x.name AS VARCHAR(128)) AS INDEX_NAME,'#$D#$A +
    '  CASE x.is_unique '#$D#$A +
    '    WHEN 0 THEN 0 ELSE 1 '#$D#$A +
    '  END AS [UNIQUE] '#$D#$A +
    'FROM sysobjects o, sys.indexes x '#$D#$A +
    'WHERE '#$D#$A +
    '  o.id = x.object_id '#$D#$A +
    '  AND o.xtype <> ''S'' '#$D#$A +
    '  AND LEFT(x.name, 8/*_WA_Sys_*/) <> ''_WA_Sys_'''#$D#$A +
    '  %s '#$D#$A +
    'ORDER BY o.uid, o.name, x.name';

  fmtCompactGetIndexesSQL =
    'SELECT TABLE_CATALOG, TABLE_SCHEMA, TABLE_NAME, '#$D#$A +
    '  INDEX_CATALOG, INDEX_SCHEMA, INDEX_NAME, '#$D#$A +
    '  CASE [UNIQUE] WHEN 0 THEN 0 ELSE 1 END AS [UNIQUE] '#$D#$A + // UNIQUE is boolean
    'FROM INFORMATION_SCHEMA.INDEXES '#$D#$A +
    '  %s '#$D#$A +
    'GROUP BY TABLE_CATALOG, TABLE_SCHEMA, TABLE_NAME, '#$D#$A +
    '  INDEX_CATALOG, INDEX_SCHEMA, INDEX_NAME, [UNIQUE] '#$D#$A +
    'ORDER BY TABLE_NAME, INDEX_NAME';

var
  Catalog, TableSchema, TableName, IndexName,
  WhereClause, CatalogVal, CatalogPrefix: string;
begin
  Catalog := Trim(Restrictions.Values['TABLE_CATALOG']);
  TableSchema := Trim(Restrictions.Values['TABLE_SCHEMA']);
  TableName := Trim(Restrictions.Values['TABLE_NAME']);
  IndexName := Trim(Restrictions.Values['INDEX_NAME']);

  if FRecordSet.FCommand.FConnection.IsSQLAzureEdition then begin
    WhereClause := '';
    AddWhere(WhereClause, 'schema_name(o.uid)', TableSchema);
    AddWhere(WhereClause, 'o.name', TableName);
    AddWhere(WhereClause, 'x.name', IndexName);
    if WhereClause <> '' then
      WhereClause := ' AND ' + WhereClause;

    FRecordSet.SetSQL(Format(fmtGetIndexesSQLAzure, [WhereClause]));
  end
  else
  if FRecordSet.FCommand.FConnection.Provider <> prCompact then begin
    if Catalog <> '' then begin
      CatalogPrefix := MSSQLInfo.NormalizeName(Catalog);

      CatalogVal := MSSQLInfo.UnQuote(CatalogPrefix); // remove [] ; add ' '
      CatalogVal := AnsiQuotedStr(CatalogVal, '''');
    end
    else begin
      CatalogPrefix := '';
      CatalogVal := 'CAST(db_name() AS VARCHAR(128))';
    end;

    WhereClause := '';
    AddWhere(WhereClause, GetSchemaNameFunc + '(o.uid)', TableSchema);
    AddWhere(WhereClause, 'o.name', TableName);
    AddWhere(WhereClause, 'x.name', IndexName);
    if WhereClause <> '' then
      WhereClause := ' AND ' + WhereClause;

    FRecordSet.SetSQL(Format(fmtGetIndexesSQL, [CatalogVal, CatalogPrefix, WhereClause, GetSchemaNameFunc]));
  end
  else begin
    WhereClause := '';
    AddWhere(WhereClause, 'TABLE_NAME', TableName);
    AddWhere(WhereClause, 'INDEX_NAME', IndexName);
    if WhereClause <> '' then
      WhereClause := 'WHERE ' + WhereClause;

    FRecordSet.SetSQL(Format(fmtCompactGetIndexesSQL, [WhereClause]));
  end;
  FRecordSet.Open;
  Result := FRecordSet;
end;

{$IFNDEF DBX_METADATA}
procedure TMSSQLMetaData.CreateTablesFields;
begin
  FMemData.Fields.Clear;
  AddField('TABLE_CATALOG', dtString, 128);
  AddField('TABLE_SCHEMA', dtString, 128);
  AddField('TABLE_NAME', dtString, 128);
  AddField('TABLE_TYPE', dtString, 20);
  AddField('DATE_CREATED', dtDateTime);
  AddField('DATE_MODIFIED', dtDateTime);
  FMemData.InitFields;
end;

procedure TMSSQLMetaData.CreateColumnsFields;
begin
  FMemData.Fields.Clear;
  AddField('TABLE_CATALOG', dtString, 128);
  AddField('TABLE_SCHEMA', dtString, 128);
  AddField('TABLE_NAME', dtString, 128);
  AddField('COLUMN_NAME', dtString, 128);
  AddField('POSITION', dtInt32);
  AddField('DATA_TYPE', dtInt32);
  AddField('DATA_LENGTH', dtInt32);
  AddField('DATA_PRECISION', dtInt32);
  AddField('DATA_SCALE', dtInt32);
  AddField('NULLABLE', dtInt32);
  AddField('DEFAULT_VALUE', dtMemo);
  FMemData.InitFields;
end;

procedure TMSSQLMetaData.CreateProceduresFields;
begin
  FMemData.Fields.Clear;
  AddField('PROCEDURE_CATALOG', dtString, 128);
  AddField('PROCEDURE_SCHEMA', dtString, 128);
  AddField('PROCEDURE_NAME', dtString, 128);
  AddField('PROCEDURE_TYPE', dtString, 0);
  AddField('DATE_CREATED', dtDateTime);
  AddField('DATE_MODIFIED', dtDateTime);
  AddField('OVERLOAD', dtInt32);
  FMemData.InitFields;
end;

procedure TMSSQLMetaData.CreateProcedureParametersFields;
begin
  FMemData.Fields.Clear;
  AddField('PROCEDURE_CATALOG', dtString, 128);
  AddField('PROCEDURE_SCHEMA', dtString, 128);
  AddField('PROCEDURE_NAME', dtString, 128);
  AddField('PARAMETER_NAME', dtString, 128);
  AddField('POSITION', dtInt32);
  AddField('DIRECTION', dtString, 10);
  AddField('DATA_TYPE', dtInt32);
  AddField('DATA_LENGTH', dtInt32);
  AddField('DATA_PRECISION', dtInt32);
  AddField('DATA_SCALE', dtInt32);
  FMemData.InitFields;
end;

procedure TMSSQLMetaData.CreateIndexColumnsFields;
begin
  FMemData.Fields.Clear;
  AddField('TABLE_CATALOG', dtString, 128);
  AddField('TABLE_SCHEMA', dtString, 128);
  AddField('TABLE_NAME', dtString, 128);
  AddField('INDEX_CATALOG', dtString, 128);
  AddField('INDEX_SCHEMA', dtString, 128);
  AddField('INDEX_NAME', dtString, 128);
  AddField('COLUMN_NAME', dtString, 128);
  AddField('COLUMN_POSITION', dtInt32);
  AddField('SORT_ORDER', dtString, 4);
  FMemData.InitFields;
end;

procedure TMSSQLMetaData.CreateConstraintsFields;
begin
  FMemData.Fields.Clear;
  AddField('TABLE_CATALOG', dtString, 128);
  AddField('TABLE_SCHEMA', dtString, 128);
  AddField('TABLE_NAME', dtString, 128);
  AddField('CONSTRAINT_NAME', dtString, 128);
  AddField('CONSTRAINT_TYPE', dtString, 11);
  AddField('INDEX_CATALOG', dtString, 0);
  AddField('INDEX_SCHEMA', dtString, 0);
  AddField('INDEX_NAME', dtString, 0);
  FMemData.InitFields;
end;

procedure TMSSQLMetaData.CreateDatabasesFields;
begin
  FMemData.Fields.Clear;
  AddField('DATABASE_NAME', dtString, 128);
  FMemData.InitFields;
end;
{$ENDIF DBX_METADATA}

{$ENDIF}

{ TMSSQLTableObject }

function TMSSQLTableObject.GetIsNull: boolean;
begin
  Result := (FRecordSet = nil) or not FRecordSet.Active;
end;

procedure TMSSQLTableObject.SetData(RecordSet: TMSSQLRecordSet);
begin
  FRecordSet := RecordSet;
end;

{ TMSLoaderColumn }

procedure TMSLoaderColumn.UpdateDataType(Value: word);
begin
  if (Value = dtString) and FIsWide then
    Value := dtWideString;

  if (Value = dtMemo) and FIsWide then
    Value := dtWideMemo;

  inherited UpdateDataType(Value);
end;

initialization

  MSSQLInfo := TMSSQLInfo.Create(nil);

finalization
  MSSQLInfo.Free;

end.
