{$I ASEDac.inc}
unit Tds5ClassesUni;
interface
uses
{$IFDEF MSWINDOWS}
Windows,
{$ENDIF}
Classes,SysUtils,StrUtils,Variants,FmtBcd,{$IFNDEF FPC}SqlTimSt,{$ENDIF}
{$IFDEF LOG_PACKETS}
LogHandler,
{$ENDIF}
{$IFDEF VER12P}
DateUtils,
{$ENDIF}
{$IFNDEF LITE}
CRDataTypeMap,
{$ENDIF}
CRTypes,CRFunctions,CRTimeStamp,CLRClasses,CRParser,CRVio,CRAccess,MemUtils,MemData,
{$IFNDEF UNIDACPRO}
ASEDataTypeMap,ASEParser,ASEConnection,
TdsTypes,TdsConsts,Tds5Consts,TdsProtocol,Tds5Protocol,TdsClasses;
{$ELSE}
ASEDataTypeMapUni,ASEParserUni,ASEConnectionUni,
TdsTypesUni,TdsConstsUni,Tds5ConstsUni,TdsProtocolUni,Tds5ProtocolUni,TdsClassesUni;
{$ENDIF}
const
OCOQQQC0Q0=100;
O0QQQQC0Q0=101;
OOQQQQC0Q0=102;
OQQQQQC0Q0=103;
OCQQQQC0Q0=104;
type
O0CQQQC0Q0=class(TCRTableInfo)
protected
OOCQQQC0Q0:Int64;
public
property OQCQQQC0Q0:Int64 read OOCQQQC0Q0 write OOCQQQC0Q0;
end;
TTDS5Connector=class(TASEDirectConnector)
private
OCCQQQC0Q0:O000OCC0Q0;
protected
procedure O00CQQC0Q0(OO0CQQC0Q0:Integer;const OQ0CQQC0Q0:string;OC0CQQC0Q0:TObject);
procedure OQOCQQC0Q0(const OCOCQQC0Q0:OQ00Q0COQ0;O0QCQQC0Q0:TObject);
procedure OCQCQQC0Q0(const O0CCQQC0Q0:array of const);
public
constructor Create(OOCCQQC0Q0:TASEConnection);override;
destructor Destroy;override;
procedure Connect;override;
procedure Disconnect;override;
procedure AssignConnect(OO00QQC0Q0:TASEDirectConnector);override;
function GetServerName:string;
function GetServerVersion:string;
function GetServerMajorVer:integer;
function GetClientVersion:string;
function ClientMajorVer:integer;
class function CloneException(OC00QQC0Q0:Exception):Exception;override;
procedure SetDatabase(const O0O0QQC0Q0:string);override;
procedure SetLockTimeout(OOO0QQC0Q0:Integer);
procedure SetQuotedIdentifier(const OQO0QQC0Q0:boolean);
property Protocol:O000OCC0Q0 read OCCQQQC0Q0;
end;
TTDS5Transaction=class(TCRTransaction)
private
function OCO0QQC0Q0:TASEConnection;
public
procedure StartTransaction;override;
procedure Commit;override;
procedure Rollback;override;
procedure Savepoint(const O0C0QQC0Q0:string);override;
procedure RollbackToSavepoint(const OQC0QQC0Q0:string);override;
end;
TTDS5Command=class(TCRCommand)
private
{$IFDEF AUTOREFCOUNT}[weak]{$ENDIF}
O00OQQC0Q0:TASEConnection;
OO0OQQC0Q0:boolean;
OQ0OQQC0Q0:TCursorState;
OC0OQQC0Q0:boolean;
O0OOQQC0Q0:boolean;
OOOOQQC0Q0:O0COQ00OQ0;
OQOOQQC0Q0:Integer;
OCOOQQC0Q0:boolean;
O0QOQQC0Q0:boolean;
OOQOQQC0Q0:string;
OQQOQQC0Q0:boolean;
procedure OCQOQQC0Q0;
procedure OQOQOOC0Q0(OCOQOOC0Q0:Exception);
procedure O0QQOOC0Q0(OOQQOOC0Q0:Integer;OQQQOOC0Q0:Integer;const OCQQOOC0Q0:boolean);
procedure O0CQOOC0Q0(OOCQOOC0Q0:Integer;OQCQOOC0Q0:integer;const OCCQOOC0Q0:Variant);
function O00COOC0Q0(OO0COOC0Q0:Integer;OQ0COOC0Q0:Integer):PVariant;
function OC0COOC0Q0(O0OCOOC0Q0:Integer;OOOCOOC0Q0:Integer):TSharedObject;
function OQOCOOC0Q0(const OCOCOOC0Q0:string):Boolean;
procedure OOQCOOC0Q0(OQQCOOC0Q0:Integer;const OCQCOOC0Q0:string;
O0CCOOC0Q0:TParamDirection;OOCCOOC0Q0:Word;OQCCOOC0Q0:Variant);
procedure O000OOC0Q0(OO00OOC0Q0,OQ00OOC0Q0:Integer);
procedure O0O0OOC0Q0;
protected
O00OOOC0Q0:boolean;
OO0OOOC0Q0:Boolean;
OQ0OOOC0Q0:Boolean;
OC0OOOC0Q0:string;
O0OOOOC0Q0:string;
OOOOOOC0Q0:Integer;
OQOOOOC0Q0:Boolean;
OCOOOOC0Q0:Boolean;
O0QOOOC0Q0:Boolean;
function OOQOOOC0Q0:O000OCC0Q0;{$IFDEF USE_INLINE}inline;{$ENDIF}
function OQQOOOC0Q0:Boolean;
procedure InternalExecuteBatch(O0COOOC0Q0,OOCOOOC0Q0:integer);override;
procedure CheckSQLParamType(O0OQ0OC0Q0:StringBuilder;OOOQ0OC0Q0:TSQLParser;OQOQ0OC0Q0:TParamDesc);override;
function O0QQ0OC0Q0(OOQQ0OC0Q0:integer):string;reintroduce;
function OCCQ0OC0Q0:boolean;
function O00C0OC0Q0:boolean;
public
property CmdContext:O0COQ00OQ0 read OOOOQQC0Q0 write OOOOQQC0Q0;
property CanReadParams:Boolean read OQOOOOC0Q0 write OQOOOOC0Q0;
property IsQuery:Boolean read OQQOOOC0Q0;
property PreparedStatementID:Integer read OQOOQQC0Q0 write OQOOQQC0Q0;
property FieldUpdateOnly:Boolean read OCOOQQC0Q0 write OCOOQQC0Q0;
property SpParams:Boolean read OO0OOOC0Q0 write OO0OOOC0Q0;
constructor Create;override;
destructor Destroy;override;
class function GetTableInfoClass:TTableInfoClass;override;
class function GetSQLInfoClass:TSQLInfoClass;override;
class function GetParserClass:TSQLParserClass;override;
{$IFNDEF LITE}
class function GetMapRulesClass:TCRMapRulesClass;override;
{$ENDIF}
procedure SetConnection(OO0C0OC0Q0:TCRConnection);override;
function GetCursorState:TCursorState;override;
procedure SetCursorState(OQ0C0OC0Q0:TCursorState);override;
procedure Prepare;override;
procedure Unprepare;override;
function GetPrepared:Boolean;override;
procedure Execute;override;
procedure Close;override;
function HasNextResult:boolean;
function CheckNextResult:boolean;
function ParseSQL(const OCCC0OC0Q0:string;O0000OC0Q0:TParamDescs;const OO000OC0Q0:string=''):string;override;
function CreateProcCall(const OCO00OC0Q0:string;O0Q00OC0Q0:Boolean;OOQ00OC0Q0:Boolean):string;override;
function GetProp(O0OOCOC0Q0:Integer;out OOOOCOC0Q0:variant):Boolean;override;
function SetProp(OQOOCOC0Q0:Integer;const OCOOCOC0Q0:variant):Boolean;override;
end;
O0QOCOC0Q0=class(TCRFieldDesc)
protected
OOQOCOC0Q0:string;
OQQOCOC0Q0:string;
OCQOCOC0Q0:string;
O0COCOC0Q0:boolean;
OOCOCOC0Q0:boolean;
OQCOCOC0Q0:string;
OCCOCOC0Q0:string;
O00QQOC0Q0:string;
OO0QQOC0Q0:boolean;
public
property OQ0QQOC0Q0:string read OOQOCOC0Q0 write OOQOCOC0Q0;
property OC0QQOC0Q0:string read OQQOCOC0Q0 write OQQOCOC0Q0;
property O0OQQOC0Q0:string read OCQOCOC0Q0 write OCQOCOC0Q0;
property OOOQQOC0Q0:boolean read O0COCOC0Q0 write O0COCOC0Q0;
property OQOQQOC0Q0:boolean read OOCOCOC0Q0 write OOCOCOC0Q0;
property OCOQQOC0Q0:string read OQCOCOC0Q0 write OQCOCOC0Q0;
property O0QQQOC0Q0:string read OCCOCOC0Q0 write OCCOCOC0Q0;
property OOQQQOC0Q0:string read O00QQOC0Q0 write O00QQOC0Q0;
property OQQQQOC0Q0:boolean read OO0QQOC0Q0 write OO0QQOC0Q0;
end;
TTDS5RecordSetCustom=class(TCRRecordSet)
protected
OCQQQOC0Q0:TTDS5Command;
O0CQQOC0Q0:boolean;
OOCQQOC0Q0:TCRFieldDesc;
OQCQQOC0Q0:boolean;
function OCCQQOC0Q0:boolean;
procedure O00CQOC0Q0;
procedure OO0CQOC0Q0;
procedure SetCommand(OC0CQOC0Q0:TCRCommand);override;
function NeedInitFieldsOnFetch:Boolean;override;
function CanUseAllKeyFields:boolean;override;
function IdentityFieldIsData:boolean;override;
procedure FillKeyFieldDescs(out O0QCQOC0Q0:TFieldDescArray;OOQCQOC0Q0:boolean);override;
function O0CCQOC0Q0(const OOCCQOC0Q0,OQCCQOC0Q0,OCCCQOC0Q0,O000QOC0Q0:string):string;
procedure OO00QOC0Q0;
function O0C0QOC0Q0(OOC0QOC0Q0:TFieldDesc):TBlob;
property OQC0QOC0Q0:boolean read OCCQQOC0Q0;
public
constructor Create;override;
procedure Disconnect;override;
procedure FetchAll;override;
procedure DoAfterFetch;override;
function CanFetchBack:boolean;override;
class function GetBufferSize(OCC0QOC0Q0:Word;O00OQOC0Q0:integer):integer;override;
function GetFieldDescType:TFieldDescClass;override;
procedure DetectIdentityField;override;
procedure ExplicitInitFields;override;
function FieldListDependsOnParams:boolean;override;
procedure CreateComplexField(O0OOQOC0Q0:IntPtr;OOOOQOC0Q0:TFieldDesc);override;
class function IsBlobDataType(OCOOQOC0Q0:word):boolean;override;
function IsCaseSensitive:boolean;override;
procedure SetToEnd;override;
procedure AssignToNextResult(O0QOQOC0Q0:TTDS5RecordSetCustom);virtual;abstract;
function IsMetaInfo:boolean;virtual;
function GetProp(O0OOCOC0Q0:integer;out OOOOCOC0Q0:variant):boolean;override;
function SetProp(OQOOCOC0Q0:integer;const OCOOCOC0Q0:variant):boolean;override;
property TimestampField:TCRFieldDesc read OOCQQOC0Q0;
end;
TTDS5RecordSet=class(TTDS5RecordSetCustom)
private
OOQOQOC0Q0:Boolean;
OQQOQOC0Q0:Boolean;
OCQOQOC0Q0:array of OOCCQQCOQ0;
procedure O0COQOC0Q0(var OOCOQOC0Q0:O0QOCOC0Q0;OQCOQOC0Q0:Integer);
{$IFNDEF LITE}
class function OOOQO0C0Q0(OQOQO0C0Q0,OCOQO0C0Q0:Word;O0QQO0C0Q0,OOQQO0C0Q0,OQQQO0C0Q0:Boolean;OCQQO0C0Q0:Integer):Word;
{$ENDIF}
function O0CQO0C0Q0(OOCQO0C0Q0:Integer;OQCQO0C0Q0:Boolean):NativeUInt;
procedure OCCQO0C0Q0(O00CO0C0Q0:O0QOCOC0Q0;OO0CO0C0Q0:IntPtr;OQ0CO0C0Q0:integer);
procedure OCCOO0C0Q0(O00Q00C0Q0:IntPtr;OO0Q00C0Q0:integer);
procedure O0OQ00C0Q0;
protected
OOOQ00C0Q0:boolean;
OCQQQOC0Q0:TTDS5Command;
OQOQ00C0Q0:Boolean;
procedure CreateCommand;override;
procedure SetCommand(OC0CQOC0Q0:TCRCommand);override;
procedure InternalPrepare;override;
procedure InternalUnPrepare;override;
procedure CreateFieldDescs;override;
procedure InternalClose;override;
function FetchingAccessible(OQ0C00C0Q0:Boolean):Boolean;override;
procedure FetchBlock(OQOC00C0Q0:PBlockHeader;OCOC00C0Q0:Boolean;out O0QC00C0Q0:Integer);override;
procedure ProcessNoResult(OOCC00C0Q0:Boolean);override;
function OQCC00C0Q0(OCCC00C0Q0:TFieldDesc;O00000C0Q0,OO0000C0Q0:IntPtr):boolean;
public
constructor Create;override;
destructor Destroy;override;
procedure Reopen;override;
procedure ExecCommand(OQ0000C0Q0:Integer=1;OC0000C0Q0:Integer=0);override;
procedure Disconnect;override;
function RowsReturn:Boolean;override;
function CanDisconnect:Boolean;override;
procedure AssignToNextResult(O0QOQOC0Q0:TTDS5RecordSetCustom);override;
function GetProp(O0OOCOC0Q0:Integer;out OOOOCOC0Q0:variant):Boolean;override;
function SetProp(OQOOCOC0Q0:Integer;const OCOOCOC0Q0:variant):Boolean;override;
property NativeRowset:boolean read OOOQ00C0Q0;
end;
{$IFNDEF LITE}
TTDS5MetaDataKind=(mkTables,mkColumns,mkProcedures,mkProcedureColumns,
mkStatistics,mkSpecialColumns,mkTypeInfo,mkPrimaryKey,mkForeignKeys);
TMetaDataArgs=class
public
CatalogName:string;
SchemaName:string;
ObjectName:string;
ObjectType:string;
ColumnName:string;
Param1,Param2,Param3:smallint;
end;
TTDS5MetaDataCommand=class(TTDS5Command)
private
O0O000C0Q0:TTDS5MetaDataKind;
OOO000C0Q0:TMetaDataArgs;
public
constructor Create;override;
destructor Destroy;override;
property MetaDataKind:TTDS5MetaDataKind read O0O000C0Q0 write O0O000C0Q0;
property MetaDataArgs:TMetaDataArgs read OOO000C0Q0;
end;
TTDS5MetaDataRecordSet=class(TTDS5RecordSet)
protected
procedure CreateCommand;override;
end;
TTDS5MetaData=class(TCRMetaData)
private
function OQO000C0Q0(const OCO000C0Q0:string):string;
procedure O0Q000C0Q0(OOQ000C0Q0:TStrings);
function OQOO00C0Q0(OCOO00C0Q0:TStrings):string;
function OOQO00C0Q0(OQQO00C0Q0:TStrings):string;
protected
function CreateRecordSet:TCRRecordSet;override;
function GetTables(OOCO00C0Q0:TStrings):TData;override;
function GetColumns(OCOQC0C0Q0:TStrings):TData;override;
function GetIndexes(OO00C0C0Q0:TStrings):TData;override;
function GetProcedures(OCQOC0C0Q0:TStrings):TData;override;
function GetProcedureParameters(OQQQQ0C0Q0:TStrings):TData;override;
function GetIndexColumns(OCOOQ0C0Q0:TStrings):TData;override;
function GetConstraints(OC0COCQ0Q0:TStrings):TData;override;
function GetConstraintColumns(OQO0OCQ0Q0:TStrings):TData;override;
function GetDatabases(OOQOOCQ0Q0:TStrings):TData;override;
end;
{$ENDIF}
TTDS5Loader=class(TCRLoader)
private
{$IFDEF AUTOREFCOUNT}[weak]{$ENDIF}
OQQOOCQ0Q0:TASEConnection;
OCQOOCQ0Q0:TParamDescs;
O0COOCQ0Q0:TCRObjectList;
OOCOOCQ0Q0:string;
OQCOOCQ0Q0:TTDS5Command;
OCCOOCQ0Q0:TTDS5Transaction;
O00Q0CQ0Q0:TTDS5RecordSet;
protected
procedure SetConnection(OO0C0OC0Q0:TCRConnection);override;
procedure OQ0Q0CQ0Q0;
procedure OOOQ0CQ0Q0;
function IsPutColumnDataAllowed:boolean;override;
public
constructor Create;override;
destructor Destroy;override;
procedure Prepare;override;
procedure PutColumnData(O0CQ0CQ0Q0:integer;OOCQ0CQ0Q0:integer;const OQCQ0CQ0Q0:variant);override;
procedure DoLoad;override;
procedure Finish;override;
end;
implementation
uses
DAConsts,CRProps,CRNumeric;
var
OO0C0CQ0Q0:variant;
OQ0C0CQ0Q0:Integer;
OC0C0CQ0Q0:array[0..$FF]of Word;
O0OC0CQ0Q0,OOOC0CQ0Q0:array[dtUnknown..dtXML]of Byte;
function OQOC0CQ0Q0:Integer;
begin
{$IFDEF MSWINDOWS}
InterlockedIncrement(OQ0C0CQ0Q0);
{$ELSE}
Inc(OQ0C0CQ0Q0);
{$ENDIF}
Result:=OQ0C0CQ0Q0;
end;
function OCOC0CQ0Q0(O0QC0CQ0Q0:Word):Boolean;{$IFDEF USE_INLINE}inline;{$ENDIF}
begin
Result:=O0QC0CQ0Q0 in[dtWideString,dtExtWideString,dtFixedWideChar,dtWideMemo];
end;
constructor TTDS5Connector.Create(OOCCQQC0Q0:TASEConnection);
begin
inherited;
OCCQQQC0Q0:=O000OCC0Q0.Create;
OCCQQQC0Q0.O0OQOQQOQ0:=OCQCQQC0Q0;
end;
destructor TTDS5Connector.Destroy;
begin
FreeAndNil(OCCQQQC0Q0);
inherited;
end;
procedure TTDS5Connector.O00CQQC0Q0(OO0CQQC0Q0:Integer;const OQ0CQQC0Q0:string;OC0CQQC0Q0:TObject);
var
O0OCQQC0Q0:ETDSError;
OOOCQQC0Q0:Boolean;
begin
O0OCQQC0Q0:=ETDSError.Create(OQ0CQQC0Q0);
{$IFDEF USE_DB_ERROR}
O0OCQQC0Q0.Component:=OC0CQQC0Q0;
{$ENDIF}
O0OCQQC0Q0.TdsErrorCode:=OO0CQQC0Q0;
if OO0CQQC0Q0=0 then begin
Assert(O0OCQQC0Q0<>nil);
try
if Assigned(Connection.OnInfoMessage)then
Connection.OnInfoMessage(O0OCQQC0Q0);
finally
O0OCQQC0Q0.Free;
end;
end
else begin
OOOCQQC0Q0:=True;
try
if Assigned(Connection.OnError)then
Connection.DoError(O0OCQQC0Q0,OOOCQQC0Q0);
if OOOCQQC0Q0 then
raise O0OCQQC0Q0
else
Abort;
finally
if not OOOCQQC0Q0 then
O0OCQQC0Q0.Free;
end;
end;
end;
procedure TTDS5Connector.OQOCQQC0Q0(const OCOCQQC0Q0:OQ00Q0COQ0;O0QCQQC0Q0:TObject);
var
OOQCQQC0Q0:ETDSError;
OQQCQQC0Q0:Boolean;
begin
OOQCQQC0Q0:=ETDSError.Create(OCOCQQC0Q0);
{$IFDEF USE_DB_ERROR}
OOQCQQC0Q0.Component:=O0QCQQC0Q0;
OOQCQQC0Q0.SetErrorCode(OCOCQQC0Q0.OC00Q0COQ0);
{$ELSE}
OOQCQQC0Q0.ErrorCode:=OCOCQQC0Q0.OC00Q0COQ0;
{$ENDIF}
OOQCQQC0Q0.ServerName:=OCOCQQC0Q0.O0Q0Q0COQ0;
OOQCQQC0Q0.ProcName:=OCOCQQC0Q0.OOQ0Q0COQ0;
OOQCQQC0Q0.State:=OCOCQQC0Q0.OOO0Q0COQ0;
OOQCQQC0Q0.SeverityClass:=OCOCQQC0Q0.OQO0Q0COQ0;
OOQCQQC0Q0.LineNumber:=OCOCQQC0Q0.O0O0Q0COQ0;
OOQCQQC0Q0.Message:=OCOCQQC0Q0.OCO0Q0COQ0;
if OCOCQQC0Q0.OQO0Q0COQ0<=10 then begin
Assert(OOQCQQC0Q0<>nil);
try
if Assigned(Connection.OnInfoMessage)then
Connection.OnInfoMessage(OOQCQQC0Q0);
finally
OOQCQQC0Q0.Free;
end;
end
else begin
OQQCQQC0Q0:=True;
try
if Assigned(Connection.OnError)then
Connection.DoError(OOQCQQC0Q0,OQQCQQC0Q0);
if OQQCQQC0Q0 then
raise OOQCQQC0Q0
else
Abort;
finally
if not OQQCQQC0Q0 then
OOQCQQC0Q0.Free;
end;
end;
end;
procedure TTDS5Connector.OCQCQQC0Q0(const O0CCQQC0Q0:array of const);
begin
Assert(Length(O0CCQQC0Q0)>=4);
FServerName:=string(O0CCQQC0Q0[0].VWideString);
FServerVer:=string(O0CCQQC0Q0[1].VWideString);
FServerMajorVer:=O0CCQQC0Q0[2].VInteger;
FServerMinorVer:=O0CCQQC0Q0[3].VInteger;
end;
procedure TTDS5Connector.Connect;
var
OQCCQQC0Q0:string;
OCCCQQC0Q0:Integer;
O000QQC0Q0:Variant;
begin
OCCCQQC0Q0:=Connection.Port;
if OCCCQQC0Q0=0 then
OCCCQQC0Q0:=DefaultASEPort;
OQCCQQC0Q0:=Connection.Server;
if LowerCase(OQCCQQC0Q0)='(local)'then
OQCCQQC0Q0:='localhost';
{$IFDEF LOG_PACKETS}
AddToLog(Format('Host %s port %d',[OQCCQQC0Q0,OCCCQQC0Q0]));
{$ENDIF}
OCCQQQC0Q0.O0CO0CQOQ0(OQCCQQC0Q0,OCCCQQC0Q0,Connection.IPVersion);
try
OCCQQQC0Q0.OCOQOQQOQ0:=Connection.GetUsername;
OCCQQQC0Q0.O0QQOQQOQ0:=Connection.GetPassword;
OCCQQQC0Q0.OOQQOQQOQ0:=Connection.ApplicationName;
OCCQQQC0Q0.O0CQOQQOQ0:='';
OCCQQQC0Q0.OOCQOQQOQ0:=Connection.Database;
Connection.GetProp(prConnectionTimeout,O000QQC0Q0);
OCCQQQC0Q0.OO0QCCQOQ0:=O000QQC0Q0;
OCCQQQC0Q0.OQ0QCCQOQ0(Connection.EncryptPassword<>epDisable,O00CQQC0Q0,OQOCQQC0Q0);
except
OCCQQQC0Q0.O00QCCQOQ0;
raise;
end;
end;
procedure TTDS5Connector.Disconnect;
begin
if FOwner.NativeConnection then begin
if FOwner.GetConnected then
OCCQQQC0Q0.OQ0C0QC0Q0;
OCCQQQC0Q0.O00QCCQOQ0;
end
else
OCCQQQC0Q0.OOOQOQQOQ0:=nil;
end;
procedure TTDS5Connector.AssignConnect(OO00QQC0Q0:TASEDirectConnector);
begin
OCCQQQC0Q0:=TTDS5Connector(OO00QQC0Q0).Protocol;
end;
procedure TTDS5Connector.SetDatabase(const O0O0QQC0Q0:string);
begin
if O0O0QQC0Q0=''then
FOwner.ExecSql('USE master')
else
FOwner.ExecSql('USE '+O0O0QQC0Q0);
end;
procedure TTDS5Connector.SetLockTimeout(OOO0QQC0Q0:Integer);
begin
FOwner.ExecSQL('SET LOCK WAIT '+IntToStr(OOO0QQC0Q0));
end;
procedure TTDS5Connector.SetQuotedIdentifier(const OQO0QQC0Q0:boolean);
begin
if OQO0QQC0Q0 then
FOwner.ExecSQL('SET QUOTED_IDENTIFIER ON')
else
FOwner.ExecSQL('SET QUOTED_IDENTIFIER OFF');
end;
class function TTDS5Connector.CloneException(OC00QQC0Q0:Exception):Exception;
begin
if OC00QQC0Q0 is ETDSError then begin
Result:=ETDSError.Create({$IFDEF USE_DB_ERROR}ETDSError(OC00QQC0Q0).ErrorSource,{$ENDIF}ETDSError(OC00QQC0Q0).Message);
ETDSError(Result).Assign(ETDSError(OC00QQC0Q0));
end
else
Result:=Exception.Create(OC00QQC0Q0.Message);
end;
function TTDS5Connector.GetServerName:string;
begin
Result:=FServerName;
end;
function TTDS5Connector.GetServerVersion:string;
begin
Result:=FServerVer;
end;
function TTDS5Connector.GetServerMajorVer:integer;
begin
Result:=FServerMajorVer;
end;
function TTDS5Connector.GetClientVersion:string;
var
OQ00QQC0Q0:Word;
begin
OQ00QQC0Q0:=OCCQQQC0Q0.OOC0QCQOQ0;
Result:=IntToStr(OQ00QQC0Q0 shr 8)+'.'+IntToStr(OQ00QQC0Q0 and$0F);
end;
function TTDS5Connector.ClientMajorVer:integer;
begin
Result:=OCCQQQC0Q0.OOC0QCQOQ0 shr 8;
end;
function TTDS5Transaction.OCO0QQC0Q0:TASEConnection;
var
O0Q0QQC0Q0:integer;
begin
if FConnections.Count=0 then
raise Exception.Create(SNoConnectionsInTransaction);
if FConnections.Count>1 then
raise Exception.Create(SMultiConnectionsInTransaction);
for O0Q0QQC0Q0:=0 to FConnections.Count-1 do
if not FConnections[O0Q0QQC0Q0].GetConnected then
raise Exception.Create(SConnectionInTransactionNotActive);
Result:=TASEConnection(FConnections[0]);
end;
procedure TTDS5Transaction.StartTransaction;
var
OOQ0QQC0Q0:TASEConnection;
begin
OOQ0QQC0Q0:=OCO0QQC0Q0;
OOQ0QQC0Q0.SetIsolationLevel(FIsolationLevel);
OOQ0QQC0Q0.ExecSQL('BEGIN TRANSACTION');
FActive:=True;
FNativeTransaction:=True;
end;
procedure TTDS5Transaction.Commit;
var
OQQ0QQC0Q0:TASEConnection;
begin
OQQ0QQC0Q0:=OCO0QQC0Q0;
OQQ0QQC0Q0.ExecSQL('COMMIT');
FActive:=False;
end;
procedure TTDS5Transaction.Rollback;
var
OCQ0QQC0Q0:TASEConnection;
begin
OCQ0QQC0Q0:=OCO0QQC0Q0;
OCQ0QQC0Q0.ExecSQL('ROLLBACK');
FActive:=False;
end;
procedure TTDS5Transaction.RollbackToSavepoint(const OQC0QQC0Q0:string);
var
OCC0QQC0Q0:TASEConnection;
begin
OCC0QQC0Q0:=OCO0QQC0Q0;
OCC0QQC0Q0.ExecSQL('ROLLBACK TRANSACTION '+OQC0QQC0Q0);
end;
procedure TTDS5Transaction.Savepoint(const O0C0QQC0Q0:string);
var
OOC0QQC0Q0:TASEConnection;
begin
OOC0QQC0Q0:=OCO0QQC0Q0;
OOC0QQC0Q0.ExecSQL('SAVE TRANSACTION '+O0C0QQC0Q0);
end;
constructor TTDS5Command.Create;
begin
inherited;
OCOOOOC0Q0:=False;
OOOOQQC0Q0:=O0COQ00OQ0.Create;
end;
destructor TTDS5Command.Destroy;
begin
Unprepare;
inherited;
OOOOQQC0Q0.Free;
end;
class function TTDS5Command.GetTableInfoClass:TTableInfoClass;
begin
Result:=O0CQQQC0Q0;
end;
class function TTDS5Command.GetSQLInfoClass:TSQLInfoClass;
begin
Result:=TASESQLInfo;
end;
class function TTDS5Command.GetParserClass:TSQLParserClass;
begin
Result:=TASEParser;
end;
{$IFNDEF LITE}
class function TTDS5Command.GetMapRulesClass:TCRMapRulesClass;
begin
Result:=TASEMapRules;
end;
{$ENDIF}
procedure TTDS5Command.SetConnection(OO0C0OC0Q0:TCRConnection);
begin
if OO0C0OC0Q0<>O00OQQC0Q0 then begin
inherited;
O00OQQC0Q0:=TASEConnection(OO0C0OC0Q0);
end;
end;
function TTDS5Command.OCCQ0OC0Q0:boolean;
begin
Result:=EnableBCD or((O00OQQC0Q0<>nil)and TASEConnection(O00OQQC0Q0).EnableBCD);
end;
function TTDS5Command.O00C0OC0Q0:boolean;
begin
Result:=EnableFMTBCD or((O00OQQC0Q0<>nil)and TASEConnection(O00OQQC0Q0).EnableFMTBCD);
if not OC0OQQC0Q0 then
Result:=Result and not EnableBCD;
end;
procedure TTDS5Command.CheckSQLParamType(O0OQ0OC0Q0:StringBuilder;OOOQ0OC0Q0:TSQLParser;OQOQ0OC0Q0:TParamDesc);
var
OCOQ0OC0Q0:string;
begin
if OQOQ0OC0Q0<>nil then begin
while OOOQ0OC0Q0.GetNext(OCOQ0OC0Q0)=lcBlank do
O0OQ0OC0Q0.Append(OCOQ0OC0Q0);
if LowerCase(OCOQ0OC0Q0)='out'then
OQOQ0OC0Q0.SetParamType(pdInputOutput);
OOOQ0OC0Q0.Back;
end;
end;
function TTDS5Command.O0QQ0OC0Q0(OOQQ0OC0Q0:integer):string;
var
OQQQ0OC0Q0,OCQQ0OC0Q0,O0CQ0OC0Q0:Integer;
OOCQ0OC0Q0:string;
OQCQ0OC0Q0:StringBuilder;
begin
OOCQ0OC0Q0:=Trim(FSQL);
Result:=OOCQ0OC0Q0;
if FParamsInfo.Count=0 then
Exit;
OQCQ0OC0Q0:=StringBuilder.Create(Length(OOCQ0OC0Q0)*OOQQ0OC0Q0);
try
for OQQQ0OC0Q0:=0 to OOQQ0OC0Q0-1 do begin
O0CQ0OC0Q0:=0;
for OCQQ0OC0Q0:=0 to FParamsInfo.Count-1 do begin
OQCQ0OC0Q0.Append(OOCQ0OC0Q0,O0CQ0OC0Q0,FParamsInfo[OCQQ0OC0Q0].StartPosition-O0CQ0OC0Q0-1);
OQCQ0OC0Q0.Append('?');
O0CQ0OC0Q0:=FParamsInfo[OCQQ0OC0Q0].EndPosition-1;
end;
OQCQ0OC0Q0.Append(OOCQ0OC0Q0,FParamsInfo[FParamsInfo.Count-1].EndPosition-1,Length(OOCQ0OC0Q0)-FParamsInfo[FParamsInfo.Count-1].EndPosition+1);
OQCQ0OC0Q0.Append(sLineBreak);
end;
Result:=OQCQ0OC0Q0.ToString;
finally
OQCQ0OC0Q0.Free;
end;
end;
function TTDS5Command.GetCursorState:TCursorState;
begin
Result:=OQ0OQQC0Q0;
end;
procedure TTDS5Command.SetCursorState(OQ0C0OC0Q0:TCursorState);
begin
OQ0OQQC0Q0:=OQ0C0OC0Q0;
end;
procedure TTDS5Command.O0QQOOC0Q0(OOQQOOC0Q0:Integer;OQQQOOC0Q0:integer;const OCQQOOC0Q0:boolean);
begin
Params[OOQQOOC0Q0].SetNull(OCQQOOC0Q0);
Params[OOQQOOC0Q0].ItemNull[OQQQOOC0Q0]:=OCQQOOC0Q0;
end;
procedure TTDS5Command.O0CQOOC0Q0(OOCQOOC0Q0:Integer;OQCQOOC0Q0:integer;const OCCQOOC0Q0:Variant);
begin
Params[OOCQOOC0Q0].ItemValue[OQCQOOC0Q0]:=OCCQOOC0Q0;
end;
function TTDS5Command.O00COOC0Q0(OO0COOC0Q0:Integer;OQ0COOC0Q0:integer):PVariant;
begin
if Params[OO0COOC0Q0].ItemNull[OQ0COOC0Q0]then
Result:=@OO0C0CQ0Q0
else
Result:=Params[OO0COOC0Q0].GetItemPtr(OQ0COOC0Q0);
end;
function TTDS5Command.OC0COOC0Q0(O0OCOOC0Q0:Integer;OOOCOOC0Q0:integer):TSharedObject;
begin
Result:=Params[O0OCOOC0Q0].GetObject;
end;
procedure TTDS5Command.OCQOQQC0Q0;
var
O0COQQC0Q0:TTDS5Command;
OOCOQQC0Q0:TParamDesc;
OQCOQQC0Q0,OCCOQQC0Q0,O00QOOC0Q0,
OO0QOOC0Q0,
OQ0QOOC0Q0:Integer;
OC0QOOC0Q0:Word;
O0OQOOC0Q0:OC0QOCQOQ0;
OOOQOOC0Q0:Word;
begin
OOOOQQC0Q0.OO0CQ0COQ0:=Component;
OOOOQQC0Q0.OQ0CQ0COQ0:=GetParserClass;
OOOOQQC0Q0.OC0CQ0COQ0:=True;
OOOOQQC0Q0.O0OCQ0COQ0:=SQL;
if(FParsedSQLType=qtSelect)and O0QOQQC0Q0 then
OOOOQQC0Q0.O0OCQ0COQ0:=OOOOQQC0Q0.O0OCQ0COQ0+' FOR BROWSE';
if FParsedSQLType=qtUnparsed then
ParseSQLType;
OOOOQQC0Q0.OQCCOCC0Q0:=FParsedSqlType;
O0COQQC0Q0:=TTDS5Command(GetBatchOwner);
if O0COQQC0Q0=nil then begin
OO0QOOC0Q0:=0;
OQ0QOOC0Q0:=FParams.Count
end
else begin
OO0QOOC0Q0:=O0COQQC0Q0.FParamsInfo.Count;
OQ0QOOC0Q0:=OO0QOOC0Q0*FBatchIters;
end;
SetLength(OOOOQQC0Q0.OCOQQ0COQ0,OQ0QOOC0Q0);
for OQCOQQC0Q0:=0 to OQ0QOOC0Q0-1 do begin
if O0COQQC0Q0=nil then begin
O00QOOC0Q0:=OQCOQQC0Q0;
OCCOQQC0Q0:=0;
OOCOQQC0Q0:=FParams[O00QOOC0Q0];
end
else begin
O00QOOC0Q0:=OQCOQQC0Q0 mod OO0QOOC0Q0;
OCCOQQC0Q0:=FBatchOffset+OQCOQQC0Q0 div OO0QOOC0Q0;
OOCOQQC0Q0:=O0COQQC0Q0.FParamsInfo[O00QOOC0Q0].ParamRef;
end;
O0OQOOC0Q0:=@OOOOQQC0Q0.OCOQQ0COQ0[OQCOQQC0Q0];
O0OQOOC0Q0.OQOQOCQOQ0:=OQCOQQC0Q0;
O0OQOOC0Q0.OCOQOCQOQ0:=O00QOOC0Q0;
O0OQOOC0Q0.O0QQOCQOQ0:=OCCOQQC0Q0;
O0OQOOC0Q0.OOOQOCQOQ0:=OOCOQQC0Q0.GetName;
O0OQOOC0Q0.OOQQOCQOQ0:=OOCOQQC0Q0.GetParamType;
O0OQOOC0Q0.O0CQOCQOQ0:=OOCOQQC0Q0.GetIsBound;
O0OQOOC0Q0.OQQQOCQOQ0:=OOCOQQC0Q0.GetSize;
O0OQOOC0Q0.OCQQOCQOQ0:=OOCOQQC0Q0.GetScale;
OOOQOOC0Q0:=OOCOQQC0Q0.GetDataType;
O0OQOOC0Q0.OOCQOCQOQ0:=O0OC0CQ0Q0[OOOQOOC0Q0];
if(OOOQOOC0Q0=dtSQLTimeStamp)or(OOCOQQC0Q0.GetSubDataType=OQQQQQC0Q0)then
case OOOQOOC0Q0 of
dtSQLTimeStamp,dtDateTime:
O0OQOOC0Q0.OOCQOCQOQ0:=OQQQOOCOQ0;
dtTime:
O0OQOOC0Q0.OOCQOCQOQ0:=OCQQOOCOQ0;
else
raise Exception.CreateFmt('Unknown DataType %d for bigdatetime types',[OOOQOOC0Q0]);
end;
if(O0OQOOC0Q0.OOCQOCQOQ0=OC0QOQCOQ0)then
if not(VarIsNull(OOCOQQC0Q0.Value)or VarIsEmpty(OOCOQQC0Q0.Value))and(VarType(OOCOQQC0Q0.Value)and(varArray or varByRef)=0)then
if VarIsSQLTimeStamp(OOCOQQC0Q0.Value)then
O0OQOOC0Q0.OOCQOCQOQ0:=OQQQOOCOQ0
else if(TDateTime(OOCOQQC0Q0.Value)<OOOOQOCOQ0)or(TDateTime(OOCOQQC0Q0.Value)>OQOOQOCOQ0)then
O0OQOOC0Q0.OOCQOCQOQ0:=OQQQOOCOQ0;
OC0QOOC0Q0:=OOCOQQC0Q0.GetDataType;
O0OQOOC0Q0.OQCQOCQOQ0:=OOOC0CQ0Q0[OC0QOOC0Q0];
case OC0QOOC0Q0 of
dtFixedChar,dtString,dtExtString,dtMemo,dtXML:begin
if O0OQOOC0Q0.OOCQOCQOQ0=OOQOQQCOQ0 then
O0OQOOC0Q0.OQCQOCQOQ0:=OQOQOQCOQ0;
end;
dtFixedWideChar,dtWideString,dtExtWideString,dtWideMemo:begin
if O0OQOOC0Q0.OOCQOCQOQ0 in[O00OQCCOQ0,O0QQOOCOQ0,OOCQOOCOQ0]then begin
case OC0QOOC0Q0 of
dtFixedWideChar:
O0OQOOC0Q0.OQCQOCQOQ0:=O000OQCOQ0;
dtWideString,dtExtWideString:
O0OQOOC0Q0.OQCQOCQOQ0:=OO00OQCOQ0;
else
raise Exception.CreateFmt('SetCmdContext: unknown DataType %d',[OC0QOOC0Q0]);
end;
end
else
if(O0OQOOC0Q0.OOCQOCQOQ0=OOCQOOCOQ0)and(OC0QOOC0Q0 in[dtExtWideString,dtWideMemo])then
O0OQOOC0Q0.OQCQOCQOQ0:=OO00OQCOQ0
else
if O0OQOOC0Q0.OOCQOCQOQ0=OOQOQQCOQ0 then
O0OQOOC0Q0.OQCQOCQOQ0:=OO00OQCOQ0;
end;
end;
end;
if O0COQQC0Q0=nil then begin
OOOOQQC0Q0.OQCCQ0COQ0:=O0QQOOC0Q0;
OOOOQQC0Q0.OCCCQ0COQ0:=O0CQOOC0Q0;
OOOOQQC0Q0.O000Q0COQ0:=O00COOC0Q0;
OOOOQQC0Q0.OO00Q0COQ0:=OC0COOC0Q0;
end
else begin
OOOOQQC0Q0.OQCCQ0COQ0:=O0COQQC0Q0.O0QQOOC0Q0;
OOOOQQC0Q0.OCCCQ0COQ0:=O0COQQC0Q0.O0CQOOC0Q0;
OOOOQQC0Q0.O000Q0COQ0:=O0COQQC0Q0.O00COOC0Q0;
OOOOQQC0Q0.OO00Q0COQ0:=O0COQQC0Q0.OC0COOC0Q0;
end;
end;
function TTDS5Command.OOQOOOC0Q0:O000OCC0Q0;
begin
Result:=TTDS5Connector(O00OQQC0Q0.Connector).Protocol;
end;
procedure TTDS5Command.OQOQOOC0Q0(OCOQOOC0Q0:Exception);
begin
OQOOOOC0Q0:=True;
if IsQuery and OCOOOOC0Q0 then
OQ0OQQC0Q0:=csExecuted
else
OQ0OQQC0Q0:=csInactive;
try
if Assigned(FAfterExecute)then
FAfterExecute(OCOQOOC0Q0=nil);
finally
FExecuting:=False;
end;
end;
procedure TTDS5Command.OOQCOOC0Q0(OQQCOOC0Q0:Integer;const OCQCOOC0Q0:string;O0CCOOC0Q0:TParamDirection;OOCCOOC0Q0:Word;OQCCOOC0Q0:Variant);
var
OCCCOOC0Q0:TParamDesc;
begin
OCCCOOC0Q0:=TParamDesc.Create;
OCCCOOC0Q0.SetName(OCQCOOC0Q0);
OCCCOOC0Q0.SetParamType(O0CCOOC0Q0);
OCCCOOC0Q0.SetDataType(OOCCOOC0Q0);
OCCCOOC0Q0.SetValue(OQCCOOC0Q0);
Params.Insert(OQQCOOC0Q0,OCCCOOC0Q0);
end;
procedure TTDS5Command.O000OOC0Q0(OO00OOC0Q0,OQ00OOC0Q0:Integer);
var
OC00OOC0Q0:Integer;
begin
for OC00OOC0Q0:=0 to OQ00OOC0Q0-1 do
Params.Delete(OO00OOC0Q0);
end;
function TTDS5Command.OQOCOOC0Q0(const OCOCOOC0Q0:string):Boolean;
var
O0QCOOC0Q0:string;
begin
O0QCOOC0Q0:=UpperCase(OCOCOOC0Q0);
Result:=(Pos('{',O0QCOOC0Q0)=1)or
(((Pos('EXECUTE',O0QCOOC0Q0)=1)or(Pos('EXEC',O0QCOOC0Q0)=1))and(Params.Count>0));
end;
procedure TTDS5Command.Execute;
function OC0C0OC0Q0(const O0OC0OC0Q0:string):string;
var
OOOC0OC0Q0:StringBuilder;
OQOC0OC0Q0:TSQLParser;
OCOC0OC0Q0:Integer;
O0QC0OC0Q0,OOQC0OC0Q0:string;
OQQC0OC0Q0,OCQC0OC0Q0:Boolean;
begin
if(Length(O0OC0OC0Q0)>1)and(O0OC0OC0Q0[1]='{')and(O0OC0OC0Q0[Length(O0OC0OC0Q0)]='}')then
O0QC0OC0Q0:=Copy(O0OC0OC0Q0,2,Length(O0OC0OC0Q0)-2)
else
O0QC0OC0Q0:=O0OC0OC0Q0;
Result:='';
Result:='';
OQQC0OC0Q0:=False;
OCQC0OC0Q0:=False;
OOOC0OC0Q0:=StringBuilder.Create(Length(O0QC0OC0Q0)+Length(O0QC0OC0Q0)div 2);
try
OQOC0OC0Q0:=GetParserClass.Create(O0QC0OC0Q0);
try
OQOC0OC0Q0.OmitBlank:=False;
OQOC0OC0Q0.OmitComment:=True;
OQOC0OC0Q0.QuotedString:=True;
repeat
OCOC0OC0Q0:=OQOC0OC0Q0.GetNext(OOQC0OC0Q0);
if(OCOC0OC0Q0=lcIdent)and((OOQC0OC0Q0='CALL')or(OOQC0OC0Q0='EXEC')or(OOQC0OC0Q0='EXECUTE'))then
OQQC0OC0Q0:=True
else if OCOC0OC0Q0=lxEqual then
OCQC0OC0Q0:=True
else if OQQC0OC0Q0 and OCQC0OC0Q0 and(OCOC0OC0Q0=lcIdent)then begin
Result:=Result+Trim(OOQC0OC0Q0);
break;
end;
until OCOC0OC0Q0=lcEnd;
finally
OQOC0OC0Q0.Free;
end;
finally
OOOC0OC0Q0.Free;
end;
end;
function O0CC0OC0Q0:Boolean;
var
OOCC0OC0Q0:integer;
begin
if OOOOQQC0Q0.OCOQQ0COQ0=nil then begin
Result:=False;
Exit;
end;
Result:=True;
for OOCC0OC0Q0:=0 to High(OOOOQQC0Q0.OCOQQ0COQ0)do
if OOOOQQC0Q0.OCOQQ0COQ0[OOCC0OC0Q0].OOCQOCQOQ0=OOQOQQCOQ0 then begin
Result:=False;
Break;
end;
end;
var
OQCC0OC0Q0:string;
begin
if(OQ0OQQC0Q0<>csInactive)and(OQ0OQQC0Q0<>csPrepared)then
Exit;
OOOOQQC0Q0.OCQCQ0COQ0:=False;
OQOOOOC0Q0:=False;
FExecuting:=True;
OQ0OQQC0Q0:=csExecuting;
try
OCQOQQC0Q0;
if OO0OOOC0Q0 then
OOQOOOC0Q0.OOO0CQC0Q0(OOOOQQC0Q0,OOOOQQC0Q0.O0OCQ0COQ0)
else
if OO0OQQC0Q0 and(OOQOQQC0Q0<>'')then
if OQQOQQC0Q0 then begin
O0O0OOC0Q0;
end
else
OOQOOOC0Q0.OOO0CQC0Q0(OOOOQQC0Q0,OOQOQQC0Q0)
else
if O00OOOC0Q0 and O0CC0OC0Q0 then
OOQOOOC0Q0.OQQCCQC0Q0(OOOOQQC0Q0,O0QOOOCOQ0,OQOOQQC0Q0)
else
if OQOCOOC0Q0(FSQL)then begin
OQCC0OC0Q0:=OC0C0OC0Q0(FSQL);
OOQOOOC0Q0.OOO0CQC0Q0(OOOOQQC0Q0,OQCC0OC0Q0);
end
else
OOQOOOC0Q0.O0COQCQOQ0(OOOOQQC0Q0,FieldUpdateOnly);
{$IFDEF AUTOTEST}
if not OO0OOOC0Q0 then
Inc(__ServerExecuteCount);
{$ENDIF}
except
on E:Exception do begin
OQOQOOC0Q0(E);
OOOOQQC0Q0.OCQQQ0COQ0;
OOOOQQC0Q0.OCQCQ0COQ0:=False;
raise;
end;
end;
OQOQOOC0Q0(nil);
end;
procedure TTDS5Command.Close;
begin
OOOOQQC0Q0.OCQQQ0COQ0;
end;
function TTDS5Command.GetPrepared:Boolean;
begin
Result:=O00OOOC0Q0;
end;
procedure TTDS5Command.Prepare;
begin
if O00OOOC0Q0 then
Exit;
{$IFDEF AUTOTEST}
Inc(__ServerPrepareCount);
{$ENDIF}
inherited;
if not OQOCOOC0Q0(FSQL)then begin
OQOOQQC0Q0:=OQOC0CQ0Q0;
OCQOQQC0Q0;
OOQOOOC0Q0.OQQCCQC0Q0(OOOOQQC0Q0,OCOOOOCOQ0,OQOOQQC0Q0);
O00OOOC0Q0:=True;
end;
end;
procedure TTDS5Command.Unprepare;
begin
if not O00OOOC0Q0 then
Exit;
OOOOQQC0Q0.OCQQQ0COQ0;
inherited;
O00OOOC0Q0:=False;
OOQOOOC0Q0.OQQCCQC0Q0(OOOOQQC0Q0,OOQOOOCOQ0,OQOOQQC0Q0);
end;
function TTDS5Command.HasNextResult:boolean;
begin
Result:=OOOOQQC0Q0.OCQCQ0COQ0;
end;
function TTDS5Command.CheckNextResult:boolean;
begin
OOOOQQC0Q0.OCQQQ0COQ0;
OOOOQQC0Q0.OCQCQ0COQ0:=False;
OOOOQQC0Q0.O0QCQ0COQ0:=False;
OOQOOOC0Q0.OQC0QCQOQ0(OOOOQQC0Q0);
Result:=IsQuery and(OOOOQQC0Q0.OOOQQ0COQ0<>nil);
if Result then
SetCursorState(csExecuted);
end;
function TTDS5Command.GetProp(O0OOCOC0Q0:Integer;out OOOOCOC0Q0:variant):Boolean;
begin
Result:=True;
case O0OOCOC0Q0 of
prIsStoredProc:
OOOOCOC0Q0:=OO0OQQC0Q0;
prUseDescribeParams:
OOOOCOC0Q0:=O0OOQQC0Q0;
prRowsProcessed:
if CmdContext.OQOCQ0COQ0=-1 then
OOOOCOC0Q0:=0
else
OOOOCOC0Q0:=CmdContext.OQOCQ0COQ0;
prCanReadParams:
OOOOCOC0Q0:=OQOOOOC0Q0;
else
Result:=inherited GetProp(O0OOCOC0Q0,OOOOCOC0Q0);
end;
end;
function TTDS5Command.SetProp(OQOOCOC0Q0:Integer;const OCOOCOC0Q0:variant):Boolean;
begin
Result:=True;
case OQOOCOC0Q0 of
prIsStoredProc:
OO0OQQC0Q0:=Boolean(OCOOCOC0Q0);
prUseDescribeParams:
O0OOQQC0Q0:=OCOOCOC0Q0;
prCanReadParams:
OQOOOOC0Q0:=OCOOCOC0Q0;
else
Result:=inherited SetProp(OQOOCOC0Q0,OCOOCOC0Q0);
end;
end;
function TTDS5Command.OQQOOOC0Q0:Boolean;
begin
Result:=(OOOOQQC0Q0.OCOCQ0COQ0 or OOOOQQC0Q0.O0QCQ0COQ0)
and(OOOOQQC0Q0.OOOQQ0COQ0<>nil);
end;
procedure TTDS5Command.InternalExecuteBatch(O0COOOC0Q0,OOCOOOC0Q0:integer);
var
OQCOOOC0Q0,
OCCOOOC0Q0:integer;
O00Q0OC0Q0,OO0Q0OC0Q0:integer;
OQ0Q0OC0Q0:TTDS5Command;
begin
OQ0Q0OC0Q0:=TTDS5Command(GetBatchCommand);
Assert(OQ0Q0OC0Q0<>nil);
if FParamsInfo.Count>0 then
OQCOOOC0Q0:=2000 div FParamsInfo.Count
else
OQCOOOC0Q0:=2000;
if OQCOOOC0Q0>O0COOOC0Q0 then
OQCOOOC0Q0:=O0COOOC0Q0;
OOOOQQC0Q0.OQOCQ0COQ0:=0;
if OQCOOOC0Q0<=1 then begin
for O00Q0OC0Q0:=0 to O0COOOC0Q0-1 do begin
inherited InternalExecuteBatch(1,OOCOOOC0Q0+O00Q0OC0Q0);
OOOOQQC0Q0.OQOCQ0COQ0:=OOOOQQC0Q0.OQOCQ0COQ0+1;
end;
end
else begin
OO0Q0OC0Q0:=0;
OCCOOOC0Q0:=0;
FParamsProcessed:=0;
while OO0Q0OC0Q0<O0COOOC0Q0 do begin
if OO0Q0OC0Q0+OQCOOOC0Q0>O0COOOC0Q0 then
OQCOOOC0Q0:=O0COOOC0Q0-OO0Q0OC0Q0;
if OCCOOOC0Q0<>OQCOOOC0Q0 then
OQ0Q0OC0Q0.SetSQL(O0QQ0OC0Q0(OQCOOOC0Q0));
OQ0Q0OC0Q0.FBatchIters:=OQCOOOC0Q0;
OQ0Q0OC0Q0.FBatchOffset:=OOCOOOC0Q0+OO0Q0OC0Q0;
OQ0Q0OC0Q0.Execute;
OOOOQQC0Q0.OQOCQ0COQ0:=OOOOQQC0Q0.OQOCQ0COQ0+OQ0Q0OC0Q0.OOOOQQC0Q0.OQOCQ0COQ0;
Inc(FParamsProcessed,OQCOOOC0Q0);
Inc(OO0Q0OC0Q0,OQCOOOC0Q0);
OCCOOOC0Q0:=OQCOOOC0Q0;
end;
end;
end;
function OOQC0CQ0Q0(OQQC0CQ0Q0:TParamDesc):boolean;{$IFDEF USE_INLINE}inline;{$ENDIF}
begin
Result:=(OQQC0CQ0Q0.GetDataType in[dtBlob,dtMemo,dtWideMemo])and
(OQQC0CQ0Q0.GetParamType in[pdResult,pdOutput,pdInputOutput]);
end;
function OCQC0CQ0Q0(O0CC0CQ0Q0:integer):boolean;{$IFDEF USE_INLINE}inline;{$ENDIF}
begin
Result:=O0CC0CQ0Q0>=9;
end;
function OOCC0CQ0Q0(const OQCC0CQ0Q0:string;OCCC0CQ0Q0:TTDS5RecordSet):integer;
var
O0000CQ0Q0:integer;
begin
for O0000CQ0Q0:=0 to OCCC0CQ0Q0.Fields.Count-1 do
if OCCC0CQ0Q0.Fields[O0000CQ0Q0].Name=OQCC0CQ0Q0 then begin
Result:=OCCC0CQ0Q0.Fields[O0000CQ0Q0].Offset;
Exit;
end;
raise Exception.CreateFmt('GetFieldOffsetByName: field %s not found',[OQCC0CQ0Q0]);
end;
function OO000CQ0Q0(const OQ000CQ0Q0:string;OC000CQ0Q0:TTDS5RecordSet):integer;
var
O0O00CQ0Q0:integer;
begin
for O0O00CQ0Q0:=0 to OC000CQ0Q0.Fields.Count-1 do
if OC000CQ0Q0.Fields[O0O00CQ0Q0].Name=OQ000CQ0Q0 then begin
Result:=O0O00CQ0Q0;
Exit;
end;
raise Exception.CreateFmt('GetFieldIndexByName: field %s not found',[OQ000CQ0Q0]);
end;
function OOO00CQ0Q0(const OQO00CQ0Q0:string;OCO00CQ0Q0:TTDS5RecordSet):Word;
var
O0Q00CQ0Q0:integer;
begin
for O0Q00CQ0Q0:=0 to OCO00CQ0Q0.Fields.Count-1 do
if OCO00CQ0Q0.Fields[O0Q00CQ0Q0].Name=OQO00CQ0Q0 then begin
Result:=OCO00CQ0Q0.Fields[O0Q00CQ0Q0].DataType;
Exit;
end;
raise Exception.CreateFmt('GetFieldDataTypeByName: field %s not found',[OQO00CQ0Q0]);
end;
function OOQ00CQ0Q0(
const OQQ00CQ0Q0:Integer;
const OCQ00CQ0Q0,O0C00CQ0Q0:boolean;
const OOC00CQ0Q0,OQC00CQ0Q0,OCC00CQ0Q0:boolean;
{$IFDEF LITE}
const OOC000O0Q0,OQC000O0Q0:integer;
{$ENDIF}
const O00O0CQ0Q0,OO0O0CQ0Q0:integer;
const OQ0O0CQ0Q0,OC0O0CQ0Q0:boolean;
const O0OO0CQ0Q0:boolean;
var OOOO0CQ0Q0:word):boolean;
begin
Result:=True;
case OQQ00CQ0Q0 of
OCOC0QCOQ0:
OOOO0CQ0Q0:=dtBoolean;
O0OO0QCOQ0:
OOOO0CQ0Q0:=dtInt8;
O0QC0QCOQ0:
OOOO0CQ0Q0:=dtUInt8;
OQC00QCOQ0:
OOOO0CQ0Q0:=dtInt16;
OCC00QCOQ0:
OOOO0CQ0Q0:=dtInt32;
OC0C0QCOQ0:
OOOO0CQ0Q0:=dtUInt32;
OOOO0QCOQ0:
OOOO0CQ0Q0:=dtInt64;
OQQC0QCOQ0:
OOOO0CQ0Q0:=dtUInt64;
OOC00QCOQ0:
if OCC00CQ0Q0 and OOC00CQ0Q0 and(O00O0CQ0Q0<=MaxBCDPrecision-MaxBCDScale+1)and(OO0O0CQ0Q0<=MaxBCDScale)then
OOOO0CQ0Q0:=dtBCD
else
{$IFDEF VER6P}
if OQC00CQ0Q0 then begin
{$IFDEF LITE}
if(OOC000O0Q0>0)and(O00O0CQ0Q0<=MaxBCDPrecision-MaxBCDScale)and
(O00O0CQ0Q0<=OOC000O0Q0)and(OO0O0CQ0Q0<=OQC000O0Q0)then
OOOO0CQ0Q0:=dtBCD
else
{$ENDIF}
OOOO0CQ0Q0:=dtFmtBCD;
end
else
{$ENDIF}
if not OCC00CQ0Q0 and OOC00CQ0Q0 then
OOOO0CQ0Q0:=dtBCD
else
OOOO0CQ0Q0:=dtFloat;
O00O0QCOQ0:
OOOO0CQ0Q0:=dtSingle;
OO0O0QCOQ0,OQOC0QCOQ0:
OOOO0CQ0Q0:=dtFloat;
O0C00QCOQ0:
OOOO0CQ0Q0:=dtCurrency;
OQCC0QCOQ0,OO000QCOQ0:
{$IFNDEF FPC}
OOOO0CQ0Q0:=dtSQLTimeStamp;
{$ELSE}
OOOO0CQ0Q0:=dtDateTime;
{$ENDIF}
O0Q00QCOQ0,O00C0QCOQ0,OCO00QCOQ0:begin
if OCQ00CQ0Q0 then
OOOO0CQ0Q0:=dtMemo
else
OOOO0CQ0Q0:=dtString;
end;
OOQ00QCOQ0,OQQ00QCOQ0,OCQ00QCOQ0:begin
if OCQ00CQ0Q0 then begin
if OQ0O0CQ0Q0 and OC0O0CQ0Q0 then
OOOO0CQ0Q0:=dtWideMemo
else
OOOO0CQ0Q0:=dtMemo;
end
else
if OQ0O0CQ0Q0 then
OOOO0CQ0Q0:=dtWideString
else
OOOO0CQ0Q0:=dtString;
end;
OCQC0QCOQ0,OCOO0QCOQ0,O0QO0QCOQ0:begin
if OCQ00CQ0Q0 then
OOOO0CQ0Q0:=dtBlob
else
if O0C00CQ0Q0 then
OOOO0CQ0Q0:=dtBytes
else
OOOO0CQ0Q0:=dtVarBytes;
end;
OQCO0QCOQ0:
OOOO0CQ0Q0:=dtGuid;
OCCO0QCOQ0:
{$IFDEF LITE}
OOOO0CQ0Q0:=dtString;
{$ELSE}
OOOO0CQ0Q0:=dtVariant;
{$ENDIF}
OO0QCQCOQ0:
OOOO0CQ0Q0:=dtMemo;
O00QCQCOQ0:
OOOO0CQ0Q0:=dtBlob;
OCCC0QCOQ0:
OOOO0CQ0Q0:=dtDate;
O0000QCOQ0,OOCC0QCOQ0:
OOOO0CQ0Q0:=dtTime;
else
Result:=False;
end;
end;
function OQOO0CQ0Q0(const OCOO0CQ0Q0:Word):TParamDirection;
begin
case OCOO0CQ0Q0 of
1:
Result:=pdInput;
4:
Result:=pdInputOutput;
5:
Result:=pdResult;
else begin
Assert(False,Format('Invalid value %d',[OCOO0CQ0Q0]));
Result:=pdUnknown;
end;
end;
end;
function TTDS5Command.ParseSQL(const OCCC0OC0Q0:string;O0000OC0Q0:TParamDescs;const OO000OC0Q0:string=''):string;
var
OQ000OC0Q0:TSQLParser;
OC000OC0Q0,O0O00OC0Q0:integer;
OOO00OC0Q0:string;
OQO00OC0Q0:TParamDesc;
begin
if OO000OC0Q0<>''then
Result:=inherited ParseSQL(OCCC0OC0Q0,nil,OO000OC0Q0)
else
Result:=OCCC0OC0Q0;
FParamsInfo.Clear;
if FScanParams and(O0000OC0Q0<>nil)then
O0000OC0Q0.Clear;
FParsedSQLType:=qtUnknown;
OQ000OC0Q0:=GetParserClass.Create(Result);
try
OQ000OC0Q0.OmitBlank:=False;
OQ000OC0Q0.OmitComment:=True;
OQ000OC0Q0.QuotedString:=True;
OQ000OC0Q0.DecSeparator:='.';
O0QOQQC0Q0:=True;
FParsedSQLType:=qtUnknown;
while True do begin
OC000OC0Q0:=OQ000OC0Q0.GetNext(OOO00OC0Q0);
case OC000OC0Q0 of
lcEnd:
break;
lxFOR,lxDESC,lxUNION:
O0QOQQC0Q0:=False;
lxColon:begin
O0O00OC0Q0:=OQ000OC0Q0.CurrPos;
OC000OC0Q0:=OQ000OC0Q0.GetNext(OOO00OC0Q0);
if(OC000OC0Q0=lcIdent)or(OC000OC0Q0=lcNumber)or(OC000OC0Q0>=lxSQLFirst)then begin
Result[OQ000OC0Q0.PrevPos]:='@';
OQO00OC0Q0:=AddParam;
OQO00OC0Q0.SetName(OOO00OC0Q0);
AddParamPosition(O0O00OC0Q0,OQ000OC0Q0.CurrPos+1,OQO00OC0Q0);
end;
end;
else begin
if FParsedSQLType=qtUnknown then
case OC000OC0Q0 of
lxSELECT:
FParsedSQLType:=qtSelect;
lxINSERT:
FParsedSQLType:=qtInsert;
lxUPDATE:
FParsedSQLType:=qtUpdate;
lxDELETE:
FParsedSQLType:=qtDelete;
lxBegin:
FParsedSQLType:=qtExecuteBlock;
lxGO:
FParsedSQLType:=qtUnparsed;
end;
end;
end;
end;
finally
OQ000OC0Q0.Free;
end;
end;
function TTDS5Command.CreateProcCall(const OCO00OC0Q0:string;O0Q00OC0Q0,OOQ00OC0Q0:Boolean):string;
procedure OQQ00OC0Q0(var OCQ00OC0Q0:string;out O0C00OC0Q0:string);
var
OOC00OC0Q0:integer;
begin
O0C00OC0Q0:='';
OOC00OC0Q0:=Pos(';',OCQ00OC0Q0);
if OOC00OC0Q0>0 then begin
OOC00OC0Q0:=Length(OCQ00OC0Q0);
while CharInSet(OCQ00OC0Q0[OOC00OC0Q0],['0'..'9'])do
Dec(OOC00OC0Q0);
if OCQ00OC0Q0[OOC00OC0Q0]=';'then begin
O0C00OC0Q0:=Copy(OCQ00OC0Q0,OOC00OC0Q0+1,Length(OCQ00OC0Q0)-OOC00OC0Q0);
OCQ00OC0Q0:=Copy(OCQ00OC0Q0,1,OOC00OC0Q0-1);
end;
end;
end;
function OQC00OC0Q0(OCC00OC0Q0:IntPtr;O00O0OC0Q0:TTDS5RecordSet;OO0O0OC0Q0:integer):Boolean;
begin
Result:=(Cardinal(Marshal.ReadByte(OCC00OC0Q0,O00O0OC0Q0.DataSize+OO0O0OC0Q0))and 1)<>0;
end;
function OQ0O0OC0Q0(const OC0O0OC0Q0:string):string;
begin
if Pos('@',OC0O0OC0Q0)=1 then
Result:=Copy(OC0O0OC0Q0,2,Length(OC0O0OC0Q0)-1)
else
Result:=OC0O0OC0Q0;
end;
function O0OO0OC0Q0(OOOO0OC0Q0:IntPtr;OQOO0OC0Q0:TTDS5RecordSet;const OCOO0OC0Q0:string;O0QO0OC0Q0:Integer):string;
var
OOQO0OC0Q0:Word;
OQQO0OC0Q0:Pointer;
begin
OOQO0OC0Q0:=OOO00CQ0Q0(OCOO0OC0Q0,OQOO0OC0Q0);
case OOQO0OC0Q0 of
dtString:
Result:=String(Marshal.PtrToStringAnsi(PtrOffset(OOOO0OC0Q0,O0QO0OC0Q0)));
dtExtString:begin
OQQO0OC0Q0:=PtrOffset(OOOO0OC0Q0,O0QO0OC0Q0);
OQQO0OC0Q0:=Marshal.ReadIntPtr(OQQO0OC0Q0);
Result:=String(Marshal.PtrToStringAnsi(OQQO0OC0Q0));
end;
else
raise Exception.CreateFmt('Unknown FDT type %d',[OOQO0OC0Q0]);
end;
end;
procedure OCQO0OC0Q0(const O0CO0OC0Q0:Boolean;out OOCO0OC0Q0,OQCO0OC0Q0,OCCO0OC0Q0,O00QCOC0Q0:string;out OO0QCOC0Q0:Integer);
var
OQ0QCOC0Q0:Integer;
OC0QCOC0Q0:TSQLObjectInfo;
begin
SQLInfo.SplitObjectName(OCO00OC0Q0,OC0QCOC0Q0);
O00QCOC0Q0:=OC0QCOC0Q0.Catalog;
OQCO0OC0Q0:=OC0QCOC0Q0.Schema;
OCCO0OC0Q0:=OC0QCOC0Q0.Name;
OQCO0OC0Q0:=SQLInfo.NormalizeName(OQCO0OC0Q0,False,True);
OCCO0OC0Q0:=SQLInfo.NormalizeName(OCCO0OC0Q0,False,True);
OQ0QCOC0Q0:=Pos(';',OCCO0OC0Q0);
if OQ0QCOC0Q0>0 then begin
OO0QCOC0Q0:=StrToInt(Copy(OCCO0OC0Q0,OQ0QCOC0Q0+1,Length(OCCO0OC0Q0)));
OCCO0OC0Q0:=Copy(OCCO0OC0Q0,1,OQ0QCOC0Q0-1);
end
else
OO0QCOC0Q0:=1;
if O00QCOC0Q0<>''then
OOCO0OC0Q0:=SQLInfo.NormalizeName(O00QCOC0Q0,False,True)
else
if not O0CO0OC0Q0 then
OOCO0OC0Q0:=O00OQQC0Q0.Database
else
OOCO0OC0Q0:='master';
end;
procedure O0OQCOC0Q0(const OOOQCOC0Q0:string;var OQOQCOC0Q0:string;const OCOQCOC0Q0:string;O0QQCOC0Q0:integer;OOQQCOC0Q0:boolean);
var
OQQQCOC0Q0:TTDS5RecordSet;
procedure OCQQCOC0Q0;
var
O0CQCOC0Q0,OOCQCOC0Q0,OQCQCOC0Q0,OCCQCOC0Q0,O00CCOC0Q0,OO0CCOC0Q0:integer;
OQ0CCOC0Q0:TParamDesc;
OC0CCOC0Q0:TParamDirection;
O0OCCOC0Q0,OOOCCOC0Q0:string;
OQOCCOC0Q0:word;
OCOCCOC0Q0:Boolean;
O0QCCOC0Q0:IntPtr;
OOQCCOC0Q0:string;
OQQCCOC0Q0:Integer;
OCQCCOC0Q0:integer;
begin
FParams.Clear;
O0CQCOC0Q0:=OOCC0CQ0Q0('COLUMN_NAME',OQQQCOC0Q0);
OOCQCOC0Q0:=OOCC0CQ0Q0('TYPE_NAME',OQQQCOC0Q0);
OQCQCOC0Q0:=OOCC0CQ0Q0('COLUMN_TYPE',OQQQCOC0Q0);
O00CCOC0Q0:=OOCC0CQ0Q0('DATA_TYPE',OQQQCOC0Q0);
if not OOQQCOC0Q0 then begin
OCCQCOC0Q0:=OOCC0CQ0Q0('COLUMN_DEF',OQQQCOC0Q0);
OO0CCOC0Q0:=OOCC0CQ0Q0('BUFFER_LENGTH',OQQQCOC0Q0);
end
else begin
OCCQCOC0Q0:=0;
OO0CCOC0Q0:=OOCC0CQ0Q0('LENGTH',OQQQCOC0Q0);
end;
O0QCCOC0Q0:=nil;
OQQQCOC0Q0.AllocRecBuf(O0QCCOC0Q0);
try
while True do begin
OQQQCOC0Q0.GetNextRecord(O0QCCOC0Q0);
if OQQQCOC0Q0.Eof then
Break;
OCQCCOC0Q0:=Marshal.ReadInt32(O0QCCOC0Q0,OO0CCOC0Q0);
OCOCCOC0Q0:=OCQCCOC0Q0=0;
O0OCCOC0Q0:=O0OO0OC0Q0(O0QCCOC0Q0,OQQQCOC0Q0,'TYPE_NAME',OOCQCOC0Q0);
OQQCCOC0Q0:=Marshal.ReadInt16(O0QCCOC0Q0,O00CCOC0Q0);
if O0OCCOC0Q0='decimal'then
OQQCCOC0Q0:=2;
if OOQ00CQ0Q0(OQQCCOC0Q0,OCOCCOC0Q0,O0OCCOC0Q0<>'varbinary',
OCCQ0OC0Q0,O00C0OC0Q0,False,{$IFDEF LITE}0,0,{$ENDIF} 0,0,
True,True,True,OQOCCOC0Q0)
then begin
OC0CCOC0Q0:=OQOO0CQ0Q0(Marshal.ReadInt16(O0QCCOC0Q0,OQCQCOC0Q0));
OOOCCOC0Q0:=OQ0O0OC0Q0(O0OO0OC0Q0(O0QCCOC0Q0,OQQQCOC0Q0,'COLUMN_NAME',O0CQCOC0Q0));
OQ0CCOC0Q0:=TParamDesc.Create;
FParams.Add(OQ0CCOC0Q0);
OQ0CCOC0Q0.SetParamType(OC0CCOC0Q0);
OQ0CCOC0Q0.SetDataType(OQOCCOC0Q0);
OQ0CCOC0Q0.SetName(OOOCCOC0Q0);
if not OOQQCOC0Q0 and not OQC00OC0Q0(O0QCCOC0Q0,OQQQCOC0Q0,OO000CQ0Q0('COLUMN_DEF',OQQQCOC0Q0))then begin
OOQCCOC0Q0:=O0OO0OC0Q0(O0QCCOC0Q0,OQQQCOC0Q0,'COLUMN_DEF',OCCQCOC0Q0);
OQ0CCOC0Q0.SetValue(OOQCCOC0Q0);
end;
if OOQC0CQ0Q0(OQ0CCOC0Q0)then
OQ0CCOC0Q0.SetParamType(pdInput);
OQ0CCOC0Q0.SetSize(Marshal.ReadInt32(O0QCCOC0Q0,OO0CCOC0Q0));
{$IFDEF LOG_PACKETS}
AddToLog(Format('DescribeParams: %s, TypeName %s, ParamType %d, sqldt %d, DataType %s, size %d',
[OQ0CCOC0Q0.GetName,O0OCCOC0Q0,Integer(OQ0CCOC0Q0.GetParamType),OQQCCOC0Q0,DataTypeToName[OQOCCOC0Q0],OQ0CCOC0Q0.GetSize]));
{$ENDIF}
end
else
raise Exception.CreateFmt('Unknown field type "%s" (OLE DB code = %Xh)',[O0OCCOC0Q0,OQQCCOC0Q0]);
end;
finally
if O0QCCOC0Q0<>nil then
OQQQCOC0Q0.FreeRecBuf(O0QCCOC0Q0);
end;
end;
var
O0CCCOC0Q0:TTDS5Command;
begin
OQQQCOC0Q0:=TTDS5RecordSet.Create;
try
OQQQCOC0Q0.SetConnection(O00OQQC0Q0);
OQQQCOC0Q0.SetProp(prFetchAll,True);
if not OOQQCOC0Q0 then begin
OQQQCOC0Q0.OCQQQOC0Q0.SQL:='sp_odbc_getprocedurecolumns';
if OOOQCOC0Q0<>''then
OQQQCOC0Q0.OCQQQOC0Q0.SQL:=OOOQCOC0Q0+'..'+OQQQCOC0Q0.OCQQQOC0Q0.SQL;
if OQOQCOC0Q0=''then
OQOQCOC0Q0:='dbo';
O0CCCOC0Q0:=TTDS5Command(OQQQCOC0Q0.GetCommand);
TTDS5Command(OQQQCOC0Q0.GetCommand).SpParams:=True;
try
O0CCCOC0Q0.OOQCOOC0Q0(0,'RETURN_VALUE',pdResult,dtInteger,Unassigned);
if O0QQCOC0Q0>1 then
O0CCCOC0Q0.OOQCOOC0Q0(1,'procedure_name',pdInput,dtString,AnsiString(OCOQCOC0Q0+';'+IntToStr(O0QQCOC0Q0)))
else
O0CCCOC0Q0.OOQCOOC0Q0(1,'procedure_name',pdInput,dtString,AnsiString(OCOQCOC0Q0));
O0CCCOC0Q0.OOQCOOC0Q0(2,'procedure_owner',pdInput,dtString,AnsiString(OQOQCOC0Q0));
O0CCCOC0Q0.OOQCOOC0Q0(3,'procedure_qualifier',pdInput,dtString,AnsiString(OOOQCOC0Q0));
OQQQCOC0Q0.Open;
finally
O0CCCOC0Q0.O000OOC0Q0(0,4);
end;
end
else begin
OQQQCOC0Q0.OCQQQOC0Q0.SQL:='sp_jdbc_getfunctioncolumns';
if OOOQCOC0Q0<>''then
OQQQCOC0Q0.OCQQQOC0Q0.SQL:=OOOQCOC0Q0+'..'+OQQQCOC0Q0.OCQQQOC0Q0.SQL;
if OQOQCOC0Q0=''then
OQOQCOC0Q0:='dbo';
O0CCCOC0Q0:=TTDS5Command(OQQQCOC0Q0.GetCommand);
TTDS5Command(OQQQCOC0Q0.GetCommand).SpParams:=True;
try
O0CCCOC0Q0.OOQCOOC0Q0(0,'RETURN_VALUE',pdResult,dtInteger,Unassigned);
O0CCCOC0Q0.OOQCOOC0Q0(1,'fn_qualifier',pdInput,dtString,AnsiString(OOOQCOC0Q0));
O0CCCOC0Q0.OOQCOOC0Q0(2,'fn_owner',pdInput,dtString,AnsiString(OQOQCOC0Q0));
if O0QQCOC0Q0>1 then
O0CCCOC0Q0.OOQCOOC0Q0(3,'fn_name',pdInput,dtString,AnsiString(OCOQCOC0Q0+';'+IntToStr(O0QQCOC0Q0)))
else
O0CCCOC0Q0.OOQCOOC0Q0(3,'fn_name',pdInput,dtString,AnsiString(OCOQCOC0Q0));
OQQQCOC0Q0.Open;
finally
O0CCCOC0Q0.O000OOC0Q0(0,4);
end;
end;
OCQQCOC0Q0;
finally
TTDS5Command(OQQQCOC0Q0.GetCommand).SpParams:=False;
OQQQCOC0Q0.Close;
OQQQCOC0Q0.Free;
end;
end;
procedure OOCCCOC0Q0(const OQCCCOC0Q0:string;var OCCCCOC0Q0,O000COC0Q0:string;var OO00COC0Q0:integer);
var
OQ00COC0Q0:string;
begin
OQ00COC0Q0:='%s';
if OO00COC0Q0<>0 then
OQ00COC0Q0:=OQ00COC0Q0+', ';
OQ00COC0Q0:=OQ00COC0Q0+'%s%s';
OCCCCOC0Q0:=Format(OQ00COC0Q0,[OCCCCOC0Q0,'@',OQCCCOC0Q0]);
O000COC0Q0:=Format(OQ00COC0Q0,[O000COC0Q0,':',OQCCCOC0Q0]);
Inc(OO00COC0Q0);
end;
var
OC00COC0Q0,O0O0COC0Q0,OOO0COC0Q0,OQO0COC0Q0:integer;
OCO0COC0Q0,O0Q0COC0Q0,OOQ0COC0Q0,OQQ0COC0Q0:string;
OCQ0COC0Q0:Integer;
O0C0COC0Q0,OOC0COC0Q0,OQC0COC0Q0,OCC0COC0Q0,O00OCOC0Q0,OO0OCOC0Q0:string;
OQ0OCOC0Q0,OC0OCOC0Q0:string;
begin
OOQOQQC0Q0:=OCO00OC0Q0;
if O00OQQC0Q0=nil then
raise Exception.Create(SConnectionNotDefined);
O00OQQC0Q0.Connect('');
OQQOQQC0Q0:=False;
if O0Q00OC0Q0 then begin
OCQO0OC0Q0(False,OCO0COC0Q0,O0Q0COC0Q0,OOQ0COC0Q0,OQQ0COC0Q0,OCQ0COC0Q0);
O0OQCOC0Q0(OCO0COC0Q0,O0Q0COC0Q0,OOQ0COC0Q0,OCQ0COC0Q0,False);
if(FParams.Count=0)and(OCO0COC0Q0='')then begin
O0C0COC0Q0:=LowerCase(Copy(OCO00OC0Q0,1,3));
if(O0C0COC0Q0='sp_')or(O0C0COC0Q0='xp_')then
O0OQCOC0Q0(OQQ0COC0Q0,O0Q0COC0Q0,OOQ0COC0Q0,OCQ0COC0Q0,False);
end;
if FParams.Count=0 then begin
O0OQCOC0Q0(OCO0COC0Q0,O0Q0COC0Q0,OOQ0COC0Q0,OCQ0COC0Q0,True);
if(FParams.Count=0)and(OCO0COC0Q0='')then begin
O0C0COC0Q0:=LowerCase(Copy(OCO00OC0Q0,1,3));
if(O0C0COC0Q0='sp_')or(O0C0COC0Q0='xp_')then
O0OQCOC0Q0(OQQ0COC0Q0,O0Q0COC0Q0,OOQ0COC0Q0,OCQ0COC0Q0,True);
end;
OQQOQQC0Q0:=FParams.Count>0;
end;
end;
OOQ0COC0Q0:=OCO00OC0Q0;
OQQ00OC0Q0(OOQ0COC0Q0,OC0OCOC0Q0);
OOC0COC0Q0:=SQLInfo.NormalizeName(OOQ0COC0Q0,'[',']');
if OC0OCOC0Q0<>''then
OOC0COC0Q0:=OOC0COC0Q0+';'+OC0OCOC0Q0;
OOO0COC0Q0:=0;
OQO0COC0Q0:=0;
OQC0COC0Q0:='';
OCC0COC0Q0:='';
O00OCOC0Q0:='';
OO0OCOC0Q0:='';
OOOOQQC0Q0.OOOQQ0COQ0:=nil;
O0O0COC0Q0:=1;
for OC00COC0Q0:=0 to FParams.Count-1 do begin
OQ0OCOC0Q0:=FParams[OC00COC0Q0].GetName;
if OQ0OCOC0Q0=''then begin
OQ0OCOC0Q0:=Format('p%d',[O0O0COC0Q0]);
Inc(O0O0COC0Q0);
end;
if FParams[OC00COC0Q0].GetParamType=pdResult then
OOCCCOC0Q0(OQ0OCOC0Q0,OCC0COC0Q0,OO0OCOC0Q0,OQO0COC0Q0)
else
if not(OQQOQQC0Q0 and(OQ0OCOC0Q0='RETURN_VALUE'))then
OOCCCOC0Q0(OQ0OCOC0Q0,OQC0COC0Q0,O00OCOC0Q0,OOO0COC0Q0);
end;
if OQQOQQC0Q0 then begin
FSQL:=Format('SELECT %s.%s(%s)',[O0Q0COC0Q0,OOC0COC0Q0,OQC0COC0Q0]);
Result:=Format('SELECT %s.%s(%s)',[O0Q0COC0Q0,OOC0COC0Q0,O00OCOC0Q0]);
end
else
if OCC0COC0Q0<>''then begin
FSQL:=Format('EXEC %s = %s %s',[OCC0COC0Q0,OOC0COC0Q0,OQC0COC0Q0]);
Result:=Format('EXEC %s = %s %s',[OO0OCOC0Q0,OOC0COC0Q0,O00OCOC0Q0]);
end
else begin
FSQL:=Format('EXEC %s %s',[OOC0COC0Q0,OQC0COC0Q0]);
Result:=Format('EXEC %s %s',[OOC0COC0Q0,O00OCOC0Q0]);
end;
FUserSQL:=Result;
{$IFDEF LOG_PACKETS}
AddToLog('CreateProcCall FSQL "'+FSQL+'"');
AddToLog('CreateProcCall Result "'+Result+'"');
{$ENDIF}
end;
procedure TTDS5Command.O0O0OOC0Q0;
var
OOO0OOC0Q0:TTDS5RecordSet;
OQO0OOC0Q0,OCO0OOC0Q0:integer;
O0Q0OOC0Q0,OOQ0OOC0Q0:TParamDesc;
OQQ0OOC0Q0:TFieldDesc;
OCQ0OOC0Q0:IntPtr;
O0C0OOC0Q0:Variant;
OOC0OOC0Q0:TSharedObject;
OQC0OOC0Q0:TBlob;
OCC0OOC0Q0:integer;
begin
OOO0OOC0Q0:=TTDS5RecordSet.Create;
OOO0OOC0Q0.SetTrimFixedChar(Self.FTrimFixedChar);
try
OOO0OOC0Q0.SetConnection(O00OQQC0Q0);
OOO0OOC0Q0.GetCommand.SetSQL(Self.SQL);
for OQO0OOC0Q0:=0 to Self.Params.Count-1 do begin
OOQ0OOC0Q0:=Self.Params[OQO0OOC0Q0];
if OOQ0OOC0Q0.GetName<>'RETURN_VALUE'then begin
O0Q0OOC0Q0:=TParamDesc.Create;
O0Q0OOC0Q0.SetNull(OOQ0OOC0Q0.GetNull);
O0Q0OOC0Q0.SetName(OOQ0OOC0Q0.GetName);
O0Q0OOC0Q0.SetParamType(OOQ0OOC0Q0.GetParamType);
O0Q0OOC0Q0.SetIsBound(OOQ0OOC0Q0.GetIsBound);
O0Q0OOC0Q0.SetSize(OOQ0OOC0Q0.GetSize);
O0Q0OOC0Q0.SetScale(OOQ0OOC0Q0.GetScale);
O0Q0OOC0Q0.SetDataType(OOQ0OOC0Q0.GetDataType);
O0Q0OOC0Q0.SetSubDataType(OOQ0OOC0Q0.GetSubDataType);
O0Q0OOC0Q0.Value:=Self.Params[OQO0OOC0Q0].Value;
OOO0OOC0Q0.GetCommand.Params.Add(O0Q0OOC0Q0);
end;
end;
OOO0OOC0Q0.SetProp(prFetchRows,1);
OOO0OOC0Q0.SetProp(prFlatBuffers,False);
OOO0OOC0Q0.Open;
OOO0OOC0Q0.AllocRecBuf(IntPtr(OCQ0OOC0Q0));
try
OCC0OOC0Q0:=0;
repeat
OOO0OOC0Q0.GetNextRecord(OCQ0OOC0Q0);
if OOO0OOC0Q0.Eof then
Exit;
OCO0OOC0Q0:=0;
for OQO0OOC0Q0:=0 to Self.Params.Count-1 do begin
O0Q0OOC0Q0:=TParamDesc(FParams[OQO0OOC0Q0]);
Assert(O0Q0OOC0Q0<>nil);
if O0Q0OOC0Q0.GetParamType in[pdOutput,pdInputOutput,pdResult]then begin
if OCO0OOC0Q0>=OOO0OOC0Q0.Fields.Count then
break;
repeat
OQQ0OOC0Q0:=OOO0OOC0Q0.Fields[OCO0OOC0Q0];
Inc(OCO0OOC0Q0);
until OQQ0OOC0Q0.ParentField=nil;
if OOO0OOC0Q0.GetNull(OQQ0OOC0Q0,OCQ0OOC0Q0)then
O0Q0OOC0Q0.ItemNull[OCC0OOC0Q0]:=True
else begin
O0Q0OOC0Q0.SetNull(False);
O0Q0OOC0Q0.ItemNull[OCC0OOC0Q0]:=False;
if OQQ0OOC0Q0.IsComplex and
not(OQQ0OOC0Q0.DataType in[dtExtString,dtExtWideString])
then begin
OOC0OOC0Q0:=OOO0OOC0Q0.GetObject(OQQ0OOC0Q0,OCQ0OOC0Q0);
case OQQ0OOC0Q0.DataType of
dtBlob,dtMemo,dtWideMemo:begin
if O0Q0OOC0Q0.GetDataType=dtString then
O0Q0OOC0Q0.ItemValue[OCC0OOC0Q0]:=TBlob(OOC0OOC0Q0).AsAnsiString
else
if O0Q0OOC0Q0.GetDataType=dtWideString then
O0Q0OOC0Q0.ItemValue[OCC0OOC0Q0]:=TBlob(OOC0OOC0Q0).AsWideString
else begin
OQC0OOC0Q0:=TBlob(TVarData(O0Q0OOC0Q0.ItemValue[OCC0OOC0Q0]).VPointer);
OQC0OOC0Q0.Assign(TBlob(OOC0OOC0Q0));
end;
end;
end
end
else begin
OOO0OOC0Q0.GetFieldAsVariant(OQQ0OOC0Q0,OCQ0OOC0Q0,O0C0OOC0Q0);
O0Q0OOC0Q0.ItemValue[OCC0OOC0Q0]:=O0C0OOC0Q0;
end;
end;
end;
end;
Inc(OCC0OOC0Q0);
until False;
finally
Marshal.FreeHGlobal(OCQ0OOC0Q0);
OOO0OOC0Q0.Close;
end;
finally
OOO0OOC0Q0.Free;
end;
end;
constructor TTDS5RecordSetCustom.Create;
begin
inherited;
FFetchAll:=True;
FFetchRows:=25;
end;
procedure TTDS5RecordSetCustom.SetCommand(OC0CQOC0Q0:TCRCommand);
begin
inherited;
OCQQQOC0Q0:=TTDS5Command(OC0CQOC0Q0);
end;
procedure TTDS5RecordSetCustom.Disconnect;
begin
OCCQQOC0Q0;
inherited;
end;
function TTDS5RecordSetCustom.O0C0QOC0Q0(OOC0QOC0Q0:TFieldDesc):MemData.TBlob;
begin
{$IFDEF HAVE_COMPRESS}
if OCQQQOC0Q0.FCompressBlob<>cbNone then
Result:=TCompressedBlob.Create(OCOC0CQ0Q0(OOC0QOC0Q0.SubDataType))
else
{$ENDIF}
Result:=MemData.TBlob.Create(OCOC0CQ0Q0(OOC0QOC0Q0.SubDataType));
Result.EnableRollback;
end;
class function TTDS5RecordSetCustom.IsBlobDataType(OCOOQOC0Q0:word):boolean;
begin
Result:=inherited IsBlobDataType(OCOOQOC0Q0);
end;
procedure TTDS5RecordSetCustom.CreateComplexField(O0OOQOC0Q0:IntPtr;OOOOQOC0Q0:TFieldDesc);
var
OQOOQOC0Q0:MemData.TBlob;
begin
case OOOOQOC0Q0.DataType of
dtBlob,dtMemo,dtWideMemo:begin
OQOOQOC0Q0:=O0C0QOC0Q0(OOOOQOC0Q0);
SetObject(OOOOQOC0Q0,O0OOQOC0Q0,OQOOQOC0Q0);
end
else
inherited;
end;
end;
class function TTDS5RecordSetCustom.GetBufferSize(OCC0QOC0Q0:Word;O00OQOC0Q0:integer):integer;
begin
case OCC0QOC0Q0 of
dtInt8,dtUInt8:
Result:=sizeof(byte);
else
Result:=inherited GetBufferSize(OCC0QOC0Q0,O00OQOC0Q0);
end;
end;
function TTDS5RecordSetCustom.GetFieldDescType:TFieldDescClass;
begin
Result:=O0QOCOC0Q0;
end;
function TTDS5RecordSetCustom.OCCQQOC0Q0:boolean;
begin
if(OCQQQOC0Q0<>nil)and(OCQQQOC0Q0.O00OQQC0Q0<>nil)then
O0CQQOC0Q0:=OCQQQOC0Q0.O00OQQC0Q0.DisconnectedMode;
Result:=O0CQQOC0Q0;
end;
function TTDS5RecordSetCustom.CanUseAllKeyFields:boolean;
begin
Result:=True;
end;
function TTDS5RecordSetCustom.IdentityFieldIsData:boolean;
begin
Result:=True;
end;
function TTDS5RecordSetCustom.NeedInitFieldsOnFetch:boolean;
begin
Result:=OCQQQOC0Q0.OO0OQQC0Q0;
end;
procedure TTDS5RecordSetCustom.DetectIdentityField;
var
OO0OQOC0Q0:O0QOCOC0Q0;
OQ0OQOC0Q0:integer;
begin
FIdentityField:=nil;
OOCQQOC0Q0:=nil;
for OQ0OQOC0Q0:=FFields.Count-1 downto 0 do begin
OO0OQOC0Q0:=O0QOCOC0Q0(FFields[OQ0OQOC0Q0]);
if OO0OQOC0Q0.FieldDescKind<>fdkData then
continue;
if OO0OQOC0Q0.IsAutoIncrement then begin
if FSetFieldsReadOnly then
OO0OQOC0Q0.ReadOnly:=True;
if(OO0OQOC0Q0.TableInfo<>nil)and(OO0OQOC0Q0.TableInfo=UpdatingTableInfo)then
FIdentityField:=OO0OQOC0Q0;
end;
if OO0OQOC0Q0.OOOQQOC0Q0 and not OO0OQOC0Q0.Hidden then
if(OO0OQOC0Q0.TableInfo<>nil)and(OO0OQOC0Q0.TableInfo=UpdatingTableInfo)then
OOCQQOC0Q0:=OO0OQOC0Q0;
end;
end;
procedure TTDS5RecordSetCustom.FillKeyFieldDescs(out O0QCQOC0Q0:TFieldDescArray;
OOQCQOC0Q0:boolean);
var
OQQCQOC0Q0:O0QOCOC0Q0;
OCQCQOC0Q0:integer;
begin
if(FKeyFields<>'')or(FIdentityField<>nil)then
inherited FillKeyFieldDescs(O0QCQOC0Q0,OOQCQOC0Q0)
else begin
SetLength(O0QCQOC0Q0,0);
for OCQCQOC0Q0:=0 to FFields.Count-1 do begin
OQQCQOC0Q0:=O0QOCOC0Q0(FFields[OCQCQOC0Q0]);
if OQQCQOC0Q0.FieldDescKind<>fdkData then
Continue;
if OOQCQOC0Q0 or(OQQCQOC0Q0.TableInfo=UpdatingTableInfo)then
if OQQCQOC0Q0.IsKey or OQQCQOC0Q0.IsAutoIncrement then begin
if Length(O0QCQOC0Q0)>0 then
if(O0QCQOC0Q0[High(O0QCQOC0Q0)].ActualName=OQQCQOC0Q0.ActualName)and
(O0QOCOC0Q0(O0QCQOC0Q0[High(O0QCQOC0Q0)]).O0OQQOC0Q0=OQQCQOC0Q0.O0OQQOC0Q0)then
Continue;
SetLength(O0QCQOC0Q0,Length(O0QCQOC0Q0)+1);
O0QCQOC0Q0[High(O0QCQOC0Q0)]:=OQQCQOC0Q0;
end;
end;
end;
end;
procedure TTDS5RecordSetCustom.ExplicitInitFields;
var
OC0OQOC0Q0:boolean;
begin
OC0OQOC0Q0:=GetCommand.GetCursorState<=csPrepared;
try
inherited;
finally
if OC0OQOC0Q0 then begin
GetCommand.SetCursorState(csInactive);
GetCommand.CommandType:=ctUnknown;
end;
end;
end;
function TTDS5RecordSetCustom.FieldListDependsOnParams:boolean;
begin
Result:=(OCQQQOC0Q0<>nil)and OCQQQOC0Q0.OO0OQQC0Q0;
end;
function TTDS5RecordSetCustom.O0CCQOC0Q0(const OOCCQOC0Q0,OQCCQOC0Q0,OCCCQOC0Q0,O000QOC0Q0:string):string;
begin
if(OOCCQOC0Q0<>'')and not SameText(OOCCQOC0Q0,O000QOC0Q0)then
Result:=Format('%s.%s.%s',
[OCQQQOC0Q0.SQLInfo.QuoteIfNeed(OOCCQOC0Q0),
OCQQQOC0Q0.SQLInfo.QuoteIfNeed(OQCCQOC0Q0),
OCQQQOC0Q0.SQLInfo.QuoteIfNeed(OCCCQOC0Q0)])
else
if OQCCQOC0Q0<>''then
Result:=Format('%s.%s',
[OCQQQOC0Q0.SQLInfo.QuoteIfNeed(OQCCQOC0Q0),
OCQQQOC0Q0.SQLInfo.QuoteIfNeed(OCCCQOC0Q0)])
else
Result:=Format('%s',
[OCQQQOC0Q0.SQLInfo.QuoteIfNeed(OCCCQOC0Q0)]);
end;
procedure TTDS5RecordSetCustom.OO00QOC0Q0;
var
OQ00QOC0Q0:TASEParser;
OC00QOC0Q0:string;
O0O0QOC0Q0,OOO0QOC0Q0:string;
OQO0QOC0Q0:TSQLObjectInfo;
OCO0QOC0Q0:integer;
O0Q0QOC0Q0:TCRTableInfo;
OOQ0QOC0Q0:integer;
OQQ0QOC0Q0:integer;
OCQ0QOC0Q0:boolean;
begin
OOQ0QOC0Q0:=0;
OQ00QOC0Q0:=TASEParser.Create(OCQQQOC0Q0.SQL);
OQ00QOC0Q0.OmitBlank:=False;
OQ00QOC0Q0.OmitComment:=True;
try
OCO0QOC0Q0:=OQ00QOC0Q0.ToLexem([lxWITH,lxSELECT]);
if OCO0QOC0Q0=lxWITH then
OCO0QOC0Q0:=OQ00QOC0Q0.ToLexem(lxSELECT,True);
if OCO0QOC0Q0<>lcEnd then
if OQ00QOC0Q0.ToLexem(lxFROM,True)<>lcEnd then
repeat
repeat
OCO0QOC0Q0:=OQ00QOC0Q0.GetNext(O0O0QOC0Q0);
until OCO0QOC0Q0<>lcBlank;
OCQ0QOC0Q0:=False;
if OCO0QOC0Q0=lxLeftBracket then begin
OQQ0QOC0Q0:=0;
repeat
OCO0QOC0Q0:=OQ00QOC0Q0.GetNextToken;
if OCO0QOC0Q0=lxLeftBracket then
Inc(OQQ0QOC0Q0)
else
if OCO0QOC0Q0=lxRightBracket then begin
if OQQ0QOC0Q0>0 then
Dec(OQQ0QOC0Q0)
else
break;
end
else
if OQQ0QOC0Q0=0 then
if OCO0QOC0Q0=lxFROM then begin
OCQ0QOC0Q0:=True;
break;
end;
until OCO0QOC0Q0=lcEnd;
if OCQ0QOC0Q0 then begin
repeat
OCO0QOC0Q0:=OQ00QOC0Q0.GetNext(O0O0QOC0Q0);
until OCO0QOC0Q0<>lcBlank;
OC00QOC0Q0:=O0O0QOC0Q0;
end
else
OC00QOC0Q0:='';
end
else
OC00QOC0Q0:=O0O0QOC0Q0;
Inc(OOQ0QOC0Q0);
OQQ0QOC0Q0:=0;
while True do begin
OCO0QOC0Q0:=OQ00QOC0Q0.GetNext(O0O0QOC0Q0);
if(OCO0QOC0Q0 in[lxComma,lxSemicolon])and(OQQ0QOC0Q0=0)then
Break;
if
((OCO0QOC0Q0<>lcEnd)and(OCO0QOC0Q0<>lcBlank))or(OQQ0QOC0Q0>0)then begin
if OCO0QOC0Q0=lxLeftBracket then
Inc(OQQ0QOC0Q0)
else
if OCO0QOC0Q0=lxRightBracket then
Dec(OQQ0QOC0Q0);
OC00QOC0Q0:=OC00QOC0Q0+O0O0QOC0Q0;
end
else
Break;
end;
if OCQ0QOC0Q0 then begin
OQQ0QOC0Q0:=0;
repeat
OCO0QOC0Q0:=OQ00QOC0Q0.GetNextToken;
if OCO0QOC0Q0=lxLeftBracket then
Inc(OQQ0QOC0Q0)
else
if OCO0QOC0Q0=lxRightBracket then begin
if OQQ0QOC0Q0>0 then
Dec(OQQ0QOC0Q0)
else
break;
end;
until OCO0QOC0Q0=lcEnd;
if OCO0QOC0Q0=lxRightBracket then
OCO0QOC0Q0:=OQ00QOC0Q0.GetNext(O0O0QOC0Q0);
end;
while OCO0QOC0Q0=lcBlank do
OCO0QOC0Q0:=OQ00QOC0Q0.GetNext(O0O0QOC0Q0);
if not(OCO0QOC0Q0 in[lcEnd,lxComma,lxSemicolon])then begin
if OCO0QOC0Q0=lxAS then begin
OQ00QOC0Q0.GetNextToken;
OQ00QOC0Q0.GetNext(OOO0QOC0Q0);
OCO0QOC0Q0:=OQ00QOC0Q0.GetNextToken;
end
else
if OCO0QOC0Q0=lcIdent then begin
OOO0QOC0Q0:=O0O0QOC0Q0;
OCO0QOC0Q0:=OQ00QOC0Q0.GetNextToken;
end
else begin
OOO0QOC0Q0:='';
OQ00QOC0Q0.Back;
end;
if OCO0QOC0Q0<>lxComma then begin
OCO0QOC0Q0:=OQ00QOC0Q0.ToLexem([lxComma,lxJOIN,lxWHERE,lxHAVING,lxGROUP,lxORDER,lxUNION]);
if OCO0QOC0Q0 in[lxWHERE,lxHAVING,lxGROUP,lxORDER]then
OCO0QOC0Q0:=OQ00QOC0Q0.ToLexem(lxUNION,True);
if OCO0QOC0Q0=lxUNION then
OCO0QOC0Q0:=OQ00QOC0Q0.ToLexem(lxFROM,True);
if OCO0QOC0Q0<>lcEnd then
OCO0QOC0Q0:=lxComma;
end;
end
else
OOO0QOC0Q0:='';
if OC00QOC0Q0<>''then begin
OC00QOC0Q0:=OCQQQOC0Q0.SQLInfo.NormalizeName(OC00QOC0Q0,True,True);
if OC00QOC0Q0=''then
raise Exception.Create('TableName cannot be empty');
OCQQQOC0Q0.SQLInfo.SplitObjectName(OC00QOC0Q0,OQO0QOC0Q0);
OC00QOC0Q0:=O0CCQOC0Q0(OQO0QOC0Q0.Catalog,OQO0QOC0Q0.Schema,OQO0QOC0Q0.Name,
OCQQQOC0Q0.SQLInfo.NormalizeName(TASEConnection(OCQQQOC0Q0.O00OQQC0Q0).Database,False,True));
if OOO0QOC0Q0<>''then
OOO0QOC0Q0:=OCQQQOC0Q0.SQLInfo.NormalizeName(OOO0QOC0Q0,True,True);
if(OOQ0QOC0Q0=1)and(OCO0QOC0Q0<>lxComma)and(FTablesInfo.Count=1)then begin
O0Q0QOC0Q0:=FTablesInfo[0];
if not SameText(O0Q0QOC0Q0.TableName,OC00QOC0Q0)then begin
OOO0QOC0Q0:=OC00QOC0Q0;
O0Q0QOC0Q0.IsView:=True;
end;
end
else begin
O0Q0QOC0Q0:=FTablesInfo.FindByNameAndAlias(OC00QOC0Q0,OOO0QOC0Q0);
if O0Q0QOC0Q0=nil then begin
O0Q0QOC0Q0:=FTablesInfo.FindByName(OC00QOC0Q0);
if(O0Q0QOC0Q0=nil)or(O0Q0QOC0Q0.TableAlias<>'')then begin
O0Q0QOC0Q0:=FTablesInfo.Add;
O0Q0QOC0Q0.TableName:=OC00QOC0Q0;
O0Q0QOC0Q0.TableAlias:='';
O0Q0QOC0Q0.IsView:=True;
end
end;
end;
if OOO0QOC0Q0<>''then
O0Q0QOC0Q0.TableAlias:=OOO0QOC0Q0;
end;
until OCO0QOC0Q0<>lxComma;
finally
OQ00QOC0Q0.Free;
end;
end;
function TTDS5RecordSetCustom.IsCaseSensitive:boolean;
begin
Result:=False;
end;
function TTDS5RecordSetCustom.CanFetchBack:boolean;
begin
Result:=False;
end;
procedure TTDS5RecordSetCustom.SetToEnd;
begin
FetchAll;
inherited;
end;
function TTDS5RecordSetCustom.IsMetaInfo:boolean;
begin
Result:=False;
end;
procedure TTDS5RecordSetCustom.FetchAll;
begin
if OCQQQOC0Q0.GetCursorState<csFetchingAll then begin
OCQQQOC0Q0.SetCursorState(csFetchingAll);
O00CQOC0Q0;
end;
end;
procedure TTDS5RecordSetCustom.O00CQOC0Q0;
begin
while Fetch do;
end;
procedure TTDS5RecordSetCustom.OO0CQOC0Q0;
begin
FStringHeap.ThreadSafety:=False;
end;
procedure TTDS5RecordSetCustom.DoAfterFetch;
begin
if Assigned(FOnAfterFetch)then
FOnAfterFetch();
end;
function TTDS5RecordSetCustom.GetProp(O0OOCOC0Q0:integer;out OOOOCOC0Q0:variant):boolean;
begin
Result:=True;
case O0OOCOC0Q0 of
prIsStoredProc:
OCQQQOC0Q0.GetProp(prIsStoredProc,OOOOCOC0Q0);
prCommandTimeout:
OOOOCOC0Q0:=0;
else
Result:=inherited GetProp(O0OOCOC0Q0,OOOOCOC0Q0);
end;
end;
function TTDS5RecordSetCustom.SetProp(OQOOCOC0Q0:integer;const OCOOCOC0Q0:variant):boolean;
begin
Result:=True;
case OQOOCOC0Q0 of
prIsStoredProc:
OCQQQOC0Q0.SetProp(prIsStoredProc,OCOOCOC0Q0);
else
Result:=inherited SetProp(OQOOCOC0Q0,OCOOCOC0Q0);
end;
end;
constructor TTDS5RecordSet.Create;
begin
inherited;
OOOQ00C0Q0:=True;
end;
destructor TTDS5RecordSet.Destroy;
begin
inherited;
end;
function TTDS5RecordSet.CanDisconnect:Boolean;
begin
Result:=inherited CanDisconnect
and not OCQQQOC0Q0.CmdContext.OCQCQ0COQ0
and not OCQQQOC0Q0.IsQuery;
end;
function TTDS5RecordSet.RowsReturn:Boolean;
begin
Result:=OCQQQOC0Q0.IsQuery;
end;
procedure TTDS5RecordSet.CreateCommand;
var
O0QQ00C0Q0:TTDS5Command;
begin
O0QQ00C0Q0:=TTDS5Command.Create;
O0QQ00C0Q0.OCOOOOC0Q0:=True;
SetCommand(O0QQ00C0Q0);
end;
procedure TTDS5RecordSet.SetCommand(OC0CQOC0Q0:TCRCommand);
begin
inherited;
OCQQQOC0Q0:=TTDS5Command(OC0CQOC0Q0);
end;
function TTDS5RecordSet.OQCC00C0Q0(OCCC00C0Q0:TFieldDesc;O00000C0Q0,OO0000C0Q0:IntPtr):boolean;
begin
if OCCC00C0Q0.IsBlob then
Result:=TBlob(GetObject(OCCC00C0Q0,OO0000C0Q0)).CanRollback
else
Result:=CompareFields(O00000C0Q0,OO0000C0Q0,OCCC00C0Q0,[coOrdinalCompare],False)<>0;
end;
procedure TTDS5RecordSet.AssignToNextResult(O0QOQOC0Q0:TTDS5RecordSetCustom);
begin
raise Exception.Create('Not implemented yet');
end;
procedure TTDS5RecordSet.Disconnect;
begin
Assert(OCQQQOC0Q0<>nil);
OCQQQOC0Q0.CmdContext.OCQQQ0COQ0;
OCQQQOC0Q0.CmdContext.OCQCQ0COQ0:=False;
OCQQQOC0Q0.CmdContext.O0QCQ0COQ0:=False;
inherited;
if((OCQQQOC0Q0.GetCursorState=csFetching)or(OCQQQOC0Q0.GetCursorState=csFetchingAll))then
OCQQQOC0Q0.SetCursorState(csFetched);
end;
procedure TTDS5RecordSet.Reopen;
begin
OQQOQOC0Q0:=False;
inherited;
end;
procedure TTDS5RecordSet.ExecCommand(OQ0000C0Q0:Integer=1;OC0000C0Q0:Integer=0);
begin
if not OOOQ00C0Q0 then
Exit;
inherited;
if OCQQQOC0Q0.IsQuery then
OCQQQOC0Q0.CommandType:=ctCursor
else
OCQQQOC0Q0.CommandType:=ctStatement;
if OCQQQOC0Q0.CommandType<>ctCursor then
OCQQQOC0Q0.SetCursorState(csInactive);
end;
procedure TTDS5RecordSet.ProcessNoResult(OOCC00C0Q0:Boolean);
begin
if not OCQQQOC0Q0.CmdContext.OOQCQ0COQ0 or OCQQQOC0Q0.CmdContext.OCQCQ0COQ0 then begin
OCQQQOC0Q0.CanReadParams:=True;
if Assigned(OCQQQOC0Q0.ReadParams)then
OCQQQOC0Q0.ReadParams;
OCQQQOC0Q0.CmdContext.OCQQQ0COQ0;
OCQQQOC0Q0.SetCursorState(csFetched);
end;
end;
function TTDS5RecordSet.FetchingAccessible(OQ0C00C0Q0:Boolean):Boolean;
var
OC0C00C0Q0:O0QOCOC0Q0;
O0OC00C0Q0:integer;
begin
if not OQQOQOC0Q0 then begin
OQQOQOC0Q0:=True;
AllocFetchBuffer;
BlockMan.DefaultItemCount:=FFetchRows;
OQCQQOC0Q0:=False;
for O0OC00C0Q0:=0 to FFields.Count-1 do begin
OC0C00C0Q0:=O0QOCOC0Q0(FFields[O0OC00C0Q0]);
if OC0C00C0Q0.OOOQQOC0Q0 and(OC0C00C0Q0.TableInfo<>nil)then
O0CQQQC0Q0(OC0C00C0Q0.TableInfo).OQCQQQC0Q0:=0;
end;
end;
begin
SetLength(OCQOQOC0Q0,1);
SetLength(OCQOQOC0Q0[0],Length(OCQQQOC0Q0.CmdContext.OOOQQ0COQ0));
end;
Result:=O0CQO0C0Q0(FFetchRows,OQ0C00C0Q0)>0;
end;
function TTDS5RecordSet.O0CQO0C0Q0(OOCQO0C0Q0:Integer;OQCQO0C0Q0:Boolean):NativeUInt;
begin
try
if OCQQQOC0Q0.OOQOOOC0Q0.O0OC0QC0Q0(OCQQQOC0Q0.CmdContext,OCQOQOC0Q0[0])then
Result:=OOCQO0C0Q0
else
Result:=0;
if Result=0 then
ProcessNoResult(OQCQO0C0Q0);
except
on E:Exception do begin
ProcessFetchedException(E);
raise;
end;
end;
end;
procedure TTDS5RecordSet.OCCQO0C0Q0(O00CO0C0Q0:O0QOCOC0Q0;OO0CO0C0Q0:IntPtr;OQ0CO0C0Q0:integer);
var
OC0CO0C0Q0:OQCCQQCOQ0;
O0OCO0C0Q0,OOOCO0C0Q0:Pointer;
OQOCO0C0Q0:Integer;
function OCOCO0C0Q0(var O0QCO0C0Q0;OOQCO0C0Q0:Cardinal;const OQQCO0C0Q0:WideChar):Cardinal;
var
OCQCO0C0Q0:PWideChar;
begin
Result:=OOQCO0C0Q0;
OCQCO0C0Q0:=@O0QCO0C0Q0;
for OOQCO0C0Q0:=OOQCO0C0Q0 downto 1 do
begin
OCQCO0C0Q0^:=OQQCO0C0Q0;
Inc(OCQCO0C0Q0);
end;
end;
function O0CCO0C0Q0:Integer;
begin
if O00CO0C0Q0.Fixed then
Result:=O00CO0C0Q0.Length
else begin
Result:=OQOCO0C0Q0;
if OCOC0CQ0Q0(O00CO0C0Q0.SubDataType)then
Result:=Result div 2;
end;
end;
function OOCCO0C0Q0:Integer;
begin
if O00CO0C0Q0.Fixed then
Result:=O00CO0C0Q0.Length*2
else begin
Result:=OQOCO0C0Q0;
if not OCOC0CQ0Q0(O00CO0C0Q0.SubDataType)then
Result:=Result*2;
end;
end;
procedure OQCCO0C0Q0(OCCCO0C0Q0:Pointer;O000O0C0Q0:Integer);
var
OO00O0C0Q0:Integer;
OQ00O0C0Q0:AnsiString;
OC00O0C0Q0:WideString;
begin
if not OCOC0CQ0Q0(O00CO0C0Q0.SubDataType)then begin
OO00O0C0Q0:=OQOCO0C0Q0;
Assert(OO00O0C0Q0<=O00CO0C0Q0.Length,Format('StoreStrAsAnsi Size %d > Field.Length %d',[OO00O0C0Q0,O00CO0C0Q0.Length]));
if OO00O0C0Q0>0 then begin
SetLengthA(OQ00O0C0Q0,OO00O0C0Q0);
Move(O0OCO0C0Q0^,PAnsiChar(OQ00O0C0Q0)^,OO00O0C0Q0);
OQ00O0C0Q0:=OCQQQOC0Q0.OOQOOOC0Q0.OQO00QC0Q0(OQ00O0C0Q0);
if LengthA(OQ00O0C0Q0)>0 then
Move(PAnsiChar(OQ00O0C0Q0)^,OCCCO0C0Q0^,OO00O0C0Q0);
end;
end
else begin
OO00O0C0Q0:=OQOCO0C0Q0 div 2;
Assert(OO00O0C0Q0<=O00CO0C0Q0.Length,Format('StoreStrAsAnsi Size %d > Field.Length %d',[OO00O0C0Q0,O00CO0C0Q0.Length]));
if OO00O0C0Q0>0 then begin
SetLength(OC00O0C0Q0,OO00O0C0Q0);
Move(O0OCO0C0Q0^,PWideChar(OC00O0C0Q0)^,OQOCO0C0Q0);
OQ00O0C0Q0:=AnsiString(OC00O0C0Q0);
Move(PAnsiChar(OQ00O0C0Q0)^,OCCCO0C0Q0^,OO00O0C0Q0);
end;
end;
if O00CO0C0Q0.Fixed and(OO00O0C0Q0<O000O0C0Q0)then
FillChar(PtrOffset(OCCCO0C0Q0,OQOCO0C0Q0),O000O0C0Q0-OO00O0C0Q0,$20);
Marshal.WriteByte(OCCCO0C0Q0,O000O0C0Q0,0);
end;
procedure O0O0O0C0Q0(OOO0O0C0Q0:Pointer;OQO0O0C0Q0:Integer);
var
OCO0O0C0Q0,O0Q0O0C0Q0:Integer;
OOQ0O0C0Q0:AnsiString;
OQQ0O0C0Q0:WideString;
begin
if OCOC0CQ0Q0(O00CO0C0Q0.SubDataType)then begin
O0Q0O0C0Q0:=OQOCO0C0Q0;
OCO0O0C0Q0:=OQOCO0C0Q0 div 2;
Assert(OCO0O0C0Q0<=O00CO0C0Q0.Length,Format('StoreStrAsWide Size %d > Field.Length %d',[OCO0O0C0Q0,O00CO0C0Q0.Length]));
if O0Q0O0C0Q0>0 then
Move(O0OCO0C0Q0^,OOO0O0C0Q0^,O0Q0O0C0Q0);
end
else begin
O0Q0O0C0Q0:=OQOCO0C0Q0*2;
OCO0O0C0Q0:=OQOCO0C0Q0;
Assert(OCO0O0C0Q0<=O00CO0C0Q0.Length,Format('StoreStrAsWide Size %d > Field.Length %d',[OCO0O0C0Q0,O00CO0C0Q0.Length]));
if OCO0O0C0Q0>0 then begin
SetLengthA(OOQ0O0C0Q0,OCO0O0C0Q0);
Move(O0OCO0C0Q0^,PAnsiChar(OOQ0O0C0Q0)^,OCO0O0C0Q0);
OQQ0O0C0Q0:=WideString(OOQ0O0C0Q0);
Move(PWideChar(OQQ0O0C0Q0)^,OOO0O0C0Q0^,O0Q0O0C0Q0);
end;
end;
if O00CO0C0Q0.Fixed and(O0Q0O0C0Q0<OQO0O0C0Q0)then
OCOCO0C0Q0(PtrOffset(OOO0O0C0Q0,O0Q0O0C0Q0)^,(OQO0O0C0Q0-O0Q0O0C0Q0)div 2,' ');
Marshal.WriteInt16(OOO0O0C0Q0,OQO0O0C0Q0,0);
end;
procedure OCQ0O0C0Q0;
var
O0C0O0C0Q0:Integer;
begin
O0C0O0C0Q0:=O0CCO0C0Q0;
OQCCO0C0Q0(OOOCO0C0Q0,O0C0O0C0Q0);
end;
procedure OOC0O0C0Q0;
var
OQC0O0C0Q0:Integer;
begin
OQC0O0C0Q0:=OOCCO0C0Q0;
O0O0O0C0Q0(OOOCO0C0Q0,OQC0O0C0Q0);
end;
procedure OCC0O0C0Q0;
var
O00OO0C0Q0:IntPtr;
OO0OO0C0Q0:Integer;
begin
OO0OO0C0Q0:=O0CCO0C0Q0;
Assert(OO0OO0C0Q0<=O00CO0C0Q0.Length,Format('ConvertToExtString Size %d > Field.Length %d',[OO0OO0C0Q0,O00CO0C0Q0.Length]));
O00OO0C0Q0:=FStringHeap.NewBuf(OO0OO0C0Q0+1);
OQCCO0C0Q0(O00OO0C0Q0,OO0OO0C0Q0);
Marshal.WriteIntPtr(OOOCO0C0Q0,O00OO0C0Q0);
end;
procedure OQ0OO0C0Q0;
var
OC0OO0C0Q0:IntPtr;
O0OOO0C0Q0:Integer;
begin
O0OOO0C0Q0:=OOCCO0C0Q0;
Assert((O0OOO0C0Q0 div 2)<=O00CO0C0Q0.Length,Format('ConvertToExtWideString len %d > Field.Length %d',[O0OOO0C0Q0 div 2,O00CO0C0Q0.Length]));
OC0OO0C0Q0:=FStringHeap.NewBuf(O0OOO0C0Q0+SizeOf(WideChar));
O0O0O0C0Q0(OC0OO0C0Q0,O0OOO0C0Q0);
Marshal.WriteIntPtr(OOOCO0C0Q0,OC0OO0C0Q0);
end;
procedure OOOOO0C0Q0;
begin
Assert(OQOCO0C0Q0<=O00CO0C0Q0.Length,Format('ConvertToBytes Size %d > Field.Length %d',[OQOCO0C0Q0,O00CO0C0Q0.Length]));
if O00CO0C0Q0.Fixed then begin
Assert(O00CO0C0Q0.Length>0);
CopyBuffer(O0OCO0C0Q0,OOOCO0C0Q0,OQOCO0C0Q0);
if OQOCO0C0Q0<O00CO0C0Q0.Length then
FillChar(PtrOffset(OOOCO0C0Q0,OQOCO0C0Q0),O00CO0C0Q0.Length-OQOCO0C0Q0,0);
end
else begin
CopyBuffer(O0OCO0C0Q0,OOOCO0C0Q0,OQOCO0C0Q0);
end;
end;
procedure OQOOO0C0Q0;
begin
Assert(OQOCO0C0Q0<=O00CO0C0Q0.Length,Format('ConvertToVarBytes Size %d > Field.Length %d',[OQOCO0C0Q0,O00CO0C0Q0.Length]));
CopyBuffer(O0OCO0C0Q0,PtrOffset(OOOCO0C0Q0,SizeOf(Word)),OQOCO0C0Q0);
Marshal.WriteInt16(OOOCO0C0Q0,OQOCO0C0Q0);
end;
procedure OCOOO0C0Q0;
var
O0QOO0C0Q0:IntPtr;
OOQOO0C0Q0:Integer;
begin
if O00CO0C0Q0.Fixed then
OOQOO0C0Q0:=O00CO0C0Q0.Length
else
OOQOO0C0Q0:=OQOCO0C0Q0;
O0QOO0C0Q0:=FStringHeap.NewBuf(OOQOO0C0Q0+SizeOf(Word));
CopyBuffer(O0OCO0C0Q0,PtrOffset(O0QOO0C0Q0,SizeOf(Word)),OQOCO0C0Q0);
if O00CO0C0Q0.Fixed and(OQOCO0C0Q0<OOQOO0C0Q0)then
FillChar(PtrOffset(O0QOO0C0Q0,SizeOf(Word)+OQOCO0C0Q0),OOQOO0C0Q0-OQOCO0C0Q0,0);
Marshal.WriteInt16(O0QOO0C0Q0,OQOCO0C0Q0);
Marshal.WriteIntPtr(OOOCO0C0Q0,O0QOO0C0Q0);
end;
var
OQQOO0C0Q0:Integer;
OCQOO0C0Q0:TBlob;
O0COO0C0Q0:TVariantObject;
OOCOO0C0Q0:Int64;
OQCOO0C0Q0:double;
begin
OQQOO0C0Q0:=O00CO0C0Q0.ActualFieldNo;
Assert(OQQOO0C0Q0<Length(OCQQQOC0Q0.CmdContext.OOOQQ0COQ0));
O0OCO0C0Q0:=OCQOQOC0Q0[OQ0CO0C0Q0][OQQOO0C0Q0].OQQCQQCOQ0;
OQOCO0C0Q0:=OCQOQOC0Q0[OQ0CO0C0Q0][OQQOO0C0Q0].OCQCQQCOQ0;
SetNull(O00CO0C0Q0,OO0CO0C0Q0,OCQOQOC0Q0[OQ0CO0C0Q0][OQQOO0C0Q0].OOQCQQCOQ0);
OC0CO0C0Q0:=@OCQQQOC0Q0.CmdContext.OOOQQ0COQ0[OQQOO0C0Q0];
OOOCO0C0Q0:=PtrOffset(OO0CO0C0Q0,O00CO0C0Q0.Offset);
if not OCQOQOC0Q0[OQ0CO0C0Q0][OQQOO0C0Q0].OOQCQQCOQ0 then begin
if O00CO0C0Q0.OOOQQOC0Q0 and(O00CO0C0Q0.TableInfo<>nil)then begin
Assert((O0OCO0C0Q0<>nil)and(OQOCO0C0Q0=8));
OOCOO0C0Q0:=PInt64(O0OCO0C0Q0)^;
Reverse8(@OOCOO0C0Q0);
if {$IFDEF VER7P}UInt64{$ENDIF}(O0CQQQC0Q0(O00CO0C0Q0.TableInfo).OQCQQQC0Q0)<{$IFDEF VER7P}UInt64{$ENDIF}(OOCOO0C0Q0)then
O0CQQQC0Q0(O00CO0C0Q0.TableInfo).OQCQQQC0Q0:=OOCOO0C0Q0;
end;
case O00CO0C0Q0.DataType of
dtInt8,dtUInt8:
Marshal.WriteByte(OOOCO0C0Q0,PByte(O0OCO0C0Q0)^);
dtInt16,dtUInt16:
Marshal.WriteInt16(OOOCO0C0Q0,PSmallInt(O0OCO0C0Q0)^);
dtInt32,dtUInt32:
Marshal.WriteInt32(OOOCO0C0Q0,PInteger(O0OCO0C0Q0)^);
dtInt64,dtUInt64:
Marshal.WriteInt64(OOOCO0C0Q0,PInt64(O0OCO0C0Q0)^);
dtSingle:
Marshal.WriteInt32(OOOCO0C0Q0,PInteger(O0OCO0C0Q0)^);
dtFloat:begin
if O00CO0C0Q0.SubDataType=OCOQQQC0Q0 then begin
OQCOO0C0Q0:=O000OCC0Q0.OOQ0CCQOQ0(OC0CO0C0Q0.OC00QQCOQ0,OC0CO0C0Q0.O0O0QQCOQ0,O0OCO0C0Q0,OQOCO0C0Q0);
Marshal.WriteInt64(OOOCO0C0Q0,PInt64(@OQCOO0C0Q0)^);
end
else begin
if OQOCO0C0Q0>=SizeOf(Double)then
Marshal.WriteInt64(OOOCO0C0Q0,PInt64(O0OCO0C0Q0)^)
else
Marshal.WriteInt64(OOOCO0C0Q0,Int64(PInteger(O0OCO0C0Q0)^));
end;
end;
dtCurrency:
Marshal.WriteInt64(OOOCO0C0Q0,O000OCC0Q0.OCQQCCQOQ0(O0OCO0C0Q0,OQOCO0C0Q0));
dtDate,dtTime,dtDateTime:
Marshal.WriteInt64(OOOCO0C0Q0,BitConverter.DoubleToInt64Bits(Double(O000OCC0Q0.OOOCCCQOQ0(OC0CO0C0Q0.OQQ0QQCOQ0,OC0CO0C0Q0.O0O0QQCOQ0,O0OCO0C0Q0,OQOCO0C0Q0))));
dtSQLTimeStamp:
O000OCC0Q0.OCQOCCQOQ0(OC0CO0C0Q0.OQQ0QQCOQ0,OC0CO0C0Q0.O0O0QQCOQ0,OQOCO0C0Q0,O0OCO0C0Q0,OOOCO0C0Q0);
dtBoolean:
Marshal.WriteInt16(OOOCO0C0Q0,smallint(WordBool(Boolean(PByte(O0OCO0C0Q0)^))));
dtString:
OCQ0O0C0Q0;
dtExtString:begin
OCC0O0C0Q0;
end;
dtWideString:
OOC0O0C0Q0;
dtExtWideString:begin
OQ0OO0C0Q0;
end;
dtBytes:
OOOOO0C0Q0;
dtVarBytes:begin
OQOOO0C0Q0;
end;
dtExtVarBytes:begin
OCOOO0C0Q0;
end;
dtMemo,dtWideMemo,dtBlob:begin
OCQOO0C0Q0:=O0C0QOC0Q0(O00CO0C0Q0);
Marshal.WriteIntPtr(OOOCO0C0Q0,OCQOO0C0Q0.GCHandle);
OCQOO0C0Q0.RollbackEnabled:=False;
OCQQQOC0Q0.OOQOOOC0Q0.O0O00CQOQ0(OCQOQOC0Q0[OQ0CO0C0Q0][OQQOO0C0Q0],OCQOO0C0Q0,OCQQQOC0Q0.CmdContext.OC0CQ0COQ0,OC0CO0C0Q0.OOOOQQCOQ0.OCOQQQCOQ0,O00CO0C0Q0.DataType=dtMemo);
OCQOO0C0Q0.RollbackEnabled:=True;
end;
dtBCD:
Marshal.WriteInt64(OOOCO0C0Q0,O000OCC0Q0.OQ00CCQOQ0(OC0CO0C0Q0.OC00QQCOQ0,OC0CO0C0Q0.O0O0QQCOQ0,O0OCO0C0Q0,OQOCO0C0Q0));
dtFMTBCD:
PBcd(OOOCO0C0Q0)^:=O000OCC0Q0.OCC0CCQOQ0(OC0CO0C0Q0.OC00QQCOQ0,OC0CO0C0Q0.O0O0QQCOQ0,O0OCO0C0Q0,OQOCO0C0Q0);
else
Assert(False);
end;
end
else begin
case O00CO0C0Q0.DataType of
dtExtString,dtExtWideString,dtExtVarBytes:
Marshal.WriteIntPtr(OOOCO0C0Q0,nil);
dtMemo,dtWideMemo,dtBlob:begin
OCQOO0C0Q0:=O0C0QOC0Q0(O00CO0C0Q0);
Marshal.WriteIntPtr(OOOCO0C0Q0,OCQOO0C0Q0.GCHandle);
end;
dtVariant:begin
O0COO0C0Q0:=TVariantObject.Create;
Marshal.WriteIntPtr(OOOCO0C0Q0,O0COO0C0Q0.GCHandle);
end;
end;
end;
end;
procedure TTDS5RecordSet.OCCOO0C0Q0(O00Q00C0Q0:IntPtr;OO0Q00C0Q0:integer);
var
OQ0Q00C0Q0:O0QOCOC0Q0;
OC0Q00C0Q0:Integer;
begin
for OC0Q00C0Q0:=0 to FFields.Count-1 do begin
OQ0Q00C0Q0:=O0QOCOC0Q0(FFields[OC0Q00C0Q0]);
if(OQ0Q00C0Q0.FieldDescKind<>fdkData)or(OQ0Q00C0Q0.ActualFieldNo=-1)then
Continue;
OCCQO0C0Q0(OQ0Q00C0Q0,O00Q00C0Q0,OO0Q00C0Q0);
end;
end;
procedure TTDS5RecordSet.FetchBlock(OQOC00C0Q0:PBlockHeader;OCOC00C0Q0:Boolean;out O0QC00C0Q0:Integer);
var
OOQC00C0Q0:IntPtr;
OQQC00C0Q0:integer;
OCQC00C0Q0:integer;
begin
OOQOQOC0Q0:=True;
try
O0QC00C0Q0:=0;
OOQC00C0Q0:=PtrOffset(OQOC00C0Q0,SizeOf(TBlockHeader)+SizeOf(TItemHeader));
for OCQC00C0Q0:=0 to FFetchRows-1 do begin
OQQC00C0Q0:=0;
if OCQC00C0Q0>0 then
OCQQQOC0Q0.OOQOOOC0Q0.O0OC0QC0Q0(OCQQQOC0Q0.CmdContext,OCQOQOC0Q0[OQQC00C0Q0]);
OCCOO0C0Q0(OOQC00C0Q0,OQQC00C0Q0);
Inc(O0QC00C0Q0);
if not OCQQQOC0Q0.CmdContext.OOQCQ0COQ0 or OCQQQOC0Q0.CmdContext.OCQCQ0COQ0 then
Break;
OOQC00C0Q0:=PtrOffset(OOQC00C0Q0,SizeOf(TItemHeader)+RecordSize);
end;
finally
OOQOQOC0Q0:=False;
end;
end;
{$IFNDEF LITE}
class function TTDS5RecordSet.OOOQO0C0Q0(OQOQO0C0Q0,OCOQO0C0Q0:Word;O0QQO0C0Q0,OOQQO0C0Q0,OQQQO0C0Q0:Boolean;
OCQQO0C0Q0:Integer):Word;
begin
case OQOQO0C0Q0 of
dtBoolean:
Result:=aseBit;
dtUInt8:
Result:=aseTinyint;
dtInt16,dtUInt16:
Result:=aseSmallint;
dtInt32,dtUInt32:
Result:=aseInteger;
dtInt64,dtUInt64:
Result:=aseBigint;
dtBCD,dtFmtBCD:
Result:=aseDecimal;
dtSingle:
Result:=aseReal;
dtFloat:
Result:=aseFloat;
dtCurrency:
if OCQQO0C0Q0<=10 then
Result:=aseDouble
else
Result:=aseDouble;
dtDateTime:
Result:=aseDatetime;
dtDate:
Result:=aseDate;
dtTime:
Result:=aseTime;
dtSQLTimeStamp:
Result:=aseTimestamp;
dtString:
if OOQQO0C0Q0 then
Result:=aseChar
else
Result:=aseVarchar;
dtWideString:
if OOQQO0C0Q0 then
Result:=aseUniChar
else
Result:=aseUniVarchar;
dtExtString,dtMemo:
case OCOQO0C0Q0 of
O0QQQQC0Q0,
OOQQQQC0Q0,
dtFixedWideChar,
dtWideString,
dtWideMemo:
if O0QQO0C0Q0 then
Result:=aseUniText
else if OOQQO0C0Q0 then
Result:=aseUniChar
else
Result:=aseUniVarchar;
else
if O0QQO0C0Q0 then
Result:=aseText
else if OOQQO0C0Q0 then
Result:=aseChar
else
Result:=aseVarchar;
end;
dtExtWideString,dtWideMemo:
if O0QQO0C0Q0 then
Result:=aseUniText
else if OOQQO0C0Q0 then
Result:=aseUniChar
else
Result:=aseUniVarchar;
dtBytes,dtVarBytes,dtExtVarBytes:
if OQQQO0C0Q0 then
Result:=aseDatetime
else
Result:=aseVarBinary;
dtBlob:
Result:=aseImage;
dtXml:
Result:=aseXml;
else
Result:=0;
end;
end;
{$ENDIF}
procedure TTDS5RecordSet.O0COQOC0Q0(var OOCOQOC0Q0:O0QOCOC0Q0;OQCOQOC0Q0:Integer);
var
OCCOQOC0Q0:Word;
O00QO0C0Q0:OCCCQQCOQ0;
OO0QO0C0Q0:TCRTableInfo;
OQ0QO0C0Q0:Boolean;
OC0QO0C0Q0:Variant;
{$IFNDEF LITE}
O0OQO0C0Q0:TFetchConverter;
{$ENDIF}
begin
Assert(Length(OCQQQOC0Q0.CmdContext.OOOQQ0COQ0)>OQCOQOC0Q0);
O00QO0C0Q0:=OCQQQOC0Q0.CmdContext.OOOQQ0COQ0[OQCOQOC0Q0];
{$IFDEF LITE}
if O00QO0C0Q0.OQC0QQCOQ0 then begin
OOCOQOC0Q0.Free;
OOCOQOC0Q0:=nil;
Exit;
end;
{$ENDIF}
if O00QO0C0Q0.OQQ0QQCOQ0=OO0QOOCOQ0 then begin
case O00QO0C0Q0.OCQ0QQCOQ0 of
OOQQOQCOQ0:
OCCOQOC0Q0:=dtByte;
OQQQOQCOQ0:
OCCOQOC0Q0:=dtInt16;
OOQ0OQCOQ0:
OCCOQOC0Q0:=dtUInt16;
OCQQOQCOQ0:
OCCOQOC0Q0:=dtInt32;
O00OOQCOQ0,OQQ0OQCOQ0:
OCCOQOC0Q0:=dtUInt32;
O0Q0OQCOQ0:
OCCOQOC0Q0:=dtInt64;
OCQ0OQCOQ0:
OCCOQOC0Q0:=dtUInt64;
else
OCCOQOC0Q0:=dtInt64;
end;
end
else
OCCOQOC0Q0:=OC0C0CQ0Q0[O00QO0C0Q0.OQQ0QQCOQ0];
if(OCCOQOC0Q0=dtBytes)and(O00QO0C0Q0.OCQ0QQCOQ0=O0QQOQCOQ0)then
OCCOQOC0Q0:=dtVarBytes;
if OCCOQOC0Q0=dtBytes then
case O00QO0C0Q0.OCQ0QQCOQ0 of
O000OQCOQ0:
OCCOQOC0Q0:=dtWideString;
OO00OQCOQ0:
OCCOQOC0Q0:=dtExtWideString;
end;
OOCOQOC0Q0.FieldNo:=FFields.Count+1;
OOCOQOC0Q0.ActualFieldNo:=O00QO0C0Q0.OCO0QQCOQ0;
OOCOQOC0Q0.Name:=O00QO0C0Q0.O000QQCOQ0;
if O00QO0C0Q0.OO00QQCOQ0<>''then
OOCOQOC0Q0.ActualName:=O00QO0C0Q0.OO00QQCOQ0
else
OOCOQOC0Q0.ActualName:=O00QO0C0Q0.O000QQCOQ0;
if O00QO0C0Q0.OQO0QQCOQ0>0 then begin
O00QO0C0Q0.O0Q0QQCOQ0:=OCQQQOC0Q0.CmdContext.OQOQQ0COQ0[O00QO0C0Q0.OQO0QQCOQ0-1];
OO0QO0C0Q0:=FTablesInfo.FindByName(O00QO0C0Q0.O0Q0QQCOQ0);
if OO0QO0C0Q0=nil then begin
OO0QO0C0Q0:=FTablesInfo.Add;
OO0QO0C0Q0.TableName:=O00QO0C0Q0.O0Q0QQCOQ0;
OO0QO0C0Q0.TableAlias:='';
OO0QO0C0Q0.IsView:=True;
end;
OOCOQOC0Q0.TableInfo:=OO0QO0C0Q0;
end;
if O00QO0C0Q0.OC00QQCOQ0<>0 then
OOCOQOC0Q0.Length:=O00QO0C0Q0.OC00QQCOQ0
else if not(OCCOQOC0Q0 in[dtBoolean,
dtInt8,dtInt16,dtInt32,dtInt64,dtUInt8,dtUInt16,dtUInt32,dtUInt64,
dtMemo,dtWideMemo,dtBlob])
then
OOCOQOC0Q0.Length:=Word(O00QO0C0Q0.OQ00QQCOQ0);
OOCOQOC0Q0.Scale:=O00QO0C0Q0.O0O0QQCOQ0;
if OCOC0CQ0Q0(OCCOQOC0Q0)then
OOCOQOC0Q0.Length:=OOCOQOC0Q0.Length div 2;
OOCOQOC0Q0.ReadOnly:=((O00QO0C0Q0.OOC0QQCOQ0 and OQOQ0OCOQ0)=0)or O00QO0C0Q0.O00OQQCOQ0;
OOCOQOC0Q0.Required:=(O00QO0C0Q0.OOC0QQCOQ0 and OCOQ0OCOQ0)=0;
OOCOQOC0Q0.IsAutoIncrement:=(O00QO0C0Q0.OOC0QQCOQ0 and O0QQ0OCOQ0)<>0;
OOCOQOC0Q0.Hidden:=(O00QO0C0Q0.OOC0QQCOQ0 and OQ0Q0OCOQ0)<>0;
OOCOQOC0Q0.IsKey:=((O00QO0C0Q0.OOC0QQCOQ0 and OC0Q0OCOQ0)<>0)and((O00QO0C0Q0.OOC0QQCOQ0 and OCOQ0OCOQ0)=0);
OOCOQOC0Q0.FieldDescKind:=O00QO0C0Q0.OOQ0QQCOQ0;
OOCOQOC0Q0.OOOQQOC0Q0:=O00QO0C0Q0.OO0OQQCOQ0;
OOCOQOC0Q0.Fixed:=O00QO0C0Q0.O0C0QQCOQ0.O0CCCQCOQ0;
OOCOQOC0Q0.DataType:=OCCOQOC0Q0;
OOCOQOC0Q0.SubDataType:=OCCOQOC0Q0;
if O00QO0C0Q0.OQQ0QQCOQ0 in[OQQQOOCOQ0,OCQQOOCOQ0]then
OOCOQOC0Q0.SubDataType:=OQQQQQC0Q0;
if O00QO0C0Q0.OQQ0QQCOQ0=O0OOQCCOQ0 then begin
OOCOQOC0Q0.SubDataType:=dtFixedChar;
OOCOQOC0Q0.Fixed:=True;
end;
case O00QO0C0Q0.OCQ0QQCOQ0 of
OCOQOQCOQ0:begin
OOCOQOC0Q0.SubDataType:=dtBytes;
OOCOQOC0Q0.Fixed:=True;
end;
OOOQOQCOQ0:begin
OOCOQOC0Q0.SubDataType:=dtFixedChar;
OOCOQOC0Q0.Fixed:=True;
end;
OCQCOQCOQ0:begin
OOCOQOC0Q0.SubDataType:=O0QQQQC0Q0;
OOCOQOC0Q0.Fixed:=True;
end;
O0CCOQCOQ0:
OOCOQOC0Q0.SubDataType:=OOQQQQC0Q0;
O000OQCOQ0:begin
OOCOQOC0Q0.SubDataType:=dtFixedWideChar;
OOCOQOC0Q0.Fixed:=True;
end;
OO00OQCOQ0:
OOCOQOC0Q0.SubDataType:=dtWideString;
OQ00OQCOQ0:
OOCOQOC0Q0.SubDataType:=dtWideMemo;
end;
{$IFNDEF LITE}
OQ0QO0C0Q0:=(O00QO0C0Q0.O0C0QQCOQ0.OCQQCQCOQ0=O0COOQCOQ0)and((OOCOQOC0Q0.Length=0)or(OOCOQOC0Q0.Length>4000));
OOCOQOC0Q0.DBLength:=OOCOQOC0Q0.Length;
OOCOQOC0Q0.DBScale:=OOCOQOC0Q0.Scale;
OOCOQOC0Q0.DBType:=OOOQO0C0Q0(OCCOQOC0Q0,OOCOQOC0Q0.SubDataType,OQ0QO0C0Q0,OOCOQOC0Q0.Fixed,OOCOQOC0Q0.OOOQQOC0Q0,OOCOQOC0Q0.DBLength);
O0OQO0C0Q0:=GetMapFetchConverter(OOCOQOC0Q0.Name,OOCOQOC0Q0.DBType,OOCOQOC0Q0.DBLength,OOCOQOC0Q0.DBScale);
if O0OQO0C0Q0<>nil then
OOCOQOC0Q0.DataType:=O0OQO0C0Q0.InternalDataType;
{$ENDIF}
TASEConnection(OCQQQOC0Q0.GetConnection).GetProp(prUseUnicode,OC0QO0C0Q0);
if Boolean(OC0QO0C0Q0)then
case OOCOQOC0Q0.DataType of
dtFixedChar:
OOCOQOC0Q0.DataType:=dtFixedWideChar;
dtString:
OOCOQOC0Q0.DataType:=dtWideString;
dtExtString:
OOCOQOC0Q0.DataType:=dtExtWideString;
dtMemo:
OOCOQOC0Q0.DataType:=dtWideMemo;
end;
if OOCOQOC0Q0.DataType in[dtFMTBCD]then begin
if(OOCOQOC0Q0.Length>MaxFMTBcdDigits)or(OOCOQOC0Q0.Length<=0)then
OOCOQOC0Q0.Length:=MaxFMTBcdDigits;
if OOCOQOC0Q0.Scale>OOCOQOC0Q0.Length then
OOCOQOC0Q0.Scale:=OOCOQOC0Q0.Length;
end
else if OOCOQOC0Q0.DataType=dtBCD then begin
if(OOCOQOC0Q0.Length>MaxBcdPrecision)or(OOCOQOC0Q0.Length<=0)then
OOCOQOC0Q0.Length:=MaxBcdPrecision
else
OOCOQOC0Q0.Length:=OOCOQOC0Q0.Length;
if OOCOQOC0Q0.Scale>MaxBcdScale then
OOCOQOC0Q0.Scale:=MaxBcdScale
else
OOCOQOC0Q0.Scale:=OOCOQOC0Q0.Scale;
end
else if OOCOQOC0Q0.DataType in[dtString,dtWideString,dtVarBytes]then begin
if not FFlatBuffers and(OOCOQOC0Q0.Length>=FlatBufferLimit)then
case OOCOQOC0Q0.DataType of
dtString:
OOCOQOC0Q0.DataType:=dtExtString;
dtWideString:
OOCOQOC0Q0.DataType:=dtExtWideString;
dtVarBytes:
OOCOQOC0Q0.DataType:=dtExtVarBytes;
end;
end;
if OOCOQOC0Q0.DataType in[dtBCD,dtFmtBCD]then begin
OOCOQOC0Q0.SubDataType:=OCOQQQC0Q0;
if OCQQQOC0Q0.OC0OQQC0Q0 and OCQQQOC0Q0.OCCQ0OC0Q0 and(O00QO0C0Q0.OC00QQCOQ0<=MaxBCDPrecision-MaxBCDScale+1)and(O00QO0C0Q0.O0O0QQCOQ0<=MaxBCDScale)then
OOCOQOC0Q0.DataType:=dtBCD
else
if OCQQQOC0Q0.O00C0OC0Q0 then
OOCOQOC0Q0.DataType:=dtFmtBCD
else
if not OCQQQOC0Q0.OC0OQQC0Q0 and OCQQQOC0Q0.OCCQ0OC0Q0 then
OOCOQOC0Q0.DataType:=dtBCD
else
OOCOQOC0Q0.DataType:=dtFloat;
end;
OOCOQOC0Q0.Size:=GetBufferSize(OOCOQOC0Q0.DataType,OOCOQOC0Q0.Length);
{$IFDEF LOG_PACKETS}
AddToLog(Format('DescribeFieldDesc field[%d] %s, %s, dt %s, TableName %s, size %d, length %d, scale %d, readonly %d, required %d, IsAutoIncrement %d, hidden %d, IsKey %d, IsTimestamp %d, fixed %d, SubDataType %d',
[OOCOQOC0Q0.FieldNo,OOCOQOC0Q0.Name,OOCOQOC0Q0.ActualName,DataTypeToName[OOCOQOC0Q0.DataType],O00QO0C0Q0.O0Q0QQCOQ0,OOCOQOC0Q0.Size,OOCOQOC0Q0.Length,OOCOQOC0Q0.Scale,
Integer(OOCOQOC0Q0.ReadOnly),Integer(OOCOQOC0Q0.Required),Integer(OOCOQOC0Q0.IsAutoIncrement),
Integer(OOCOQOC0Q0.Hidden),Integer(OOCOQOC0Q0.IsKey),Integer(OOCOQOC0Q0.OOOQQOC0Q0),Integer(OOCOQOC0Q0.Fixed),OOCOQOC0Q0.SubDataType]));
{$ENDIF}
end;
procedure TTDS5RecordSet.CreateFieldDescs;
procedure OOCQ00C0Q0;
var
OQCQ00C0Q0:O0QOCOC0Q0;
OCCQ00C0Q0:Integer;
begin
FTablesInfo.BeginUpdate;
try
for OCCQ00C0Q0:=0 to High(OCQQQOC0Q0.CmdContext.OOOQQ0COQ0)do begin
OQCQ00C0Q0:=O0QOCOC0Q0(CreateFieldDesc);
O0COQOC0Q0(OQCQ00C0Q0,OCCQ00C0Q0);
if OQCQ00C0Q0<>nil then
FFields.Add(OQCQ00C0Q0);
end;
if FFields.Count=0 then
raise Exception.Create(SNotRows);
finally
FTablesInfo.EndUpdate;
end;
OO00QOC0Q0;
end;
begin
if not OOOQ00C0Q0 then
OCQQQOC0Q0.CommandType:=ctCursor;
if(OCQQQOC0Q0.CommandType=ctUnknown)or(OCQQQOC0Q0.OO0OQQC0Q0 and(OCQQQOC0Q0.OQ0OQQC0Q0<csExecuted))then begin
try
OCQQQOC0Q0.FieldUpdateOnly:=True;
ExecCommand;
finally
OCQQQOC0Q0.FieldUpdateOnly:=False;
OCQQQOC0Q0.SetCursorState(csInactive);
end;
OOCQ00C0Q0;
OCQQQOC0Q0.CmdContext.OCQQQ0COQ0;
Exit;
end;
if OOOQ00C0Q0 then
OOCQ00C0Q0;
end;
procedure TTDS5RecordSet.InternalClose;
begin
FreeFetchBuffer;
FreeData;
if OCQQQOC0Q0<>nil then begin
OCQQQOC0Q0.OQ0OQQC0Q0:=csInactive;
if not Prepared then
OCQQQOC0Q0.CommandType:=ctUnknown;
O0OQ00C0Q0;
OCQQQOC0Q0.CmdContext.OCQQQ0COQ0;
OCQQQOC0Q0.Close;
end;
OQQOQOC0Q0:=False;
inherited;
end;
procedure TTDS5RecordSet.O0OQ00C0Q0;
begin
if(OCQQQOC0Q0.O00OQQC0Q0<>nil)then begin
if OCQQQOC0Q0.CmdContext.OOQCQ0COQ0 then begin
SetLength(OCQOQOC0Q0,1);
SetLength(OCQOQOC0Q0[0],Length(OCQQQOC0Q0.CmdContext.OOOQQ0COQ0));
while OCQQQOC0Q0.OOQOOOC0Q0.O0OC0QC0Q0(OCQQQOC0Q0.CmdContext,OCQOQOC0Q0[0])do;
end;
end;
end;
procedure TTDS5RecordSet.InternalPrepare;
var
OQQQ00C0Q0:Cardinal;
begin
try
inherited;
if OOOQ00C0Q0 then begin
OQQQ00C0Q0:=Length(OCQQQOC0Q0.CmdContext.OOOQQ0COQ0);
if OQQQ00C0Q0>0 then
OCQQQOC0Q0.CommandType:=ctCursor
else
OCQQQOC0Q0.CommandType:=ctStatement;
end;
except
InternalUnPrepare;
raise;
end;
end;
procedure TTDS5RecordSet.InternalUnPrepare;
begin
try
inherited;
finally
OCQQQOC0Q0.SetCursorState(csInactive);
OCQQQOC0Q0.CommandType:=ctUnknown;
OCQQQOC0Q0.CmdContext.OCQQQ0COQ0;
OCQQQOC0Q0.CmdContext.OCQCQ0COQ0:=False;
end;
end;
function TTDS5RecordSet.GetProp(O0OOCOC0Q0:Integer;out OOOOCOC0Q0:variant):Boolean;
begin
Result:=inherited GetProp(O0OOCOC0Q0,OOOOCOC0Q0);
end;
function TTDS5RecordSet.SetProp(OQOOCOC0Q0:Integer;const OCOOCOC0Q0:variant):Boolean;
begin
Result:=True;
case OQOOCOC0Q0 of
prCommandTimeout:;
else
Result:=inherited SetProp(OQOOCOC0Q0,OCOOCOC0Q0);
end;
end;
{$IFNDEF LITE}
constructor TTDS5MetaDataCommand.Create;
begin
inherited;
OOO000C0Q0:=TMetaDataArgs.Create;
end;
destructor TTDS5MetaDataCommand.Destroy;
begin
OOO000C0Q0.Free;
inherited;
end;
procedure TTDS5MetaDataRecordSet.CreateCommand;
begin
SetCommand(TTDS5MetaDataCommand.Create);
end;
function TTDS5MetaData.CreateRecordSet:TCRRecordSet;
begin
FRecordSet:=TTDS5RecordSet.Create;
Result:=FRecordSet;
end;
function TTDS5MetaData.OQO000C0Q0(const OCO000C0Q0:string):string;
begin
Result:=Trim(OCO000C0Q0);
if Result=''then
Result:='NULL'
else
Result:=''''+Result+'''';
end;
function TTDS5MetaData.OQOO00C0Q0(OCOO00C0Q0:TStrings):string;
var
O0QO00C0Q0:Variant;
begin
Result:=Trim(OCOO00C0Q0.Values['TABLE_CATALOG']);
if Result=''then begin
if not FRecordSet.GetConnection.GetProp(prDatabase,O0QO00C0Q0)then
raise Exception.Create('GetCatalog: unknown database');
Result:=string(O0QO00C0Q0);
end;
end;
function TTDS5MetaData.OOQO00C0Q0(OQQO00C0Q0:TStrings):string;
begin
Result:=Trim(OQQO00C0Q0.Values['TABLE_SCHEMA']);
if Result=''then
Result:='dbo';
end;
function TTDS5MetaData.GetColumns(OCOQC0C0Q0:TStrings):TData;
var
O0QQC0C0Q0,OOQQC0C0Q0,OQQQC0C0Q0,OCQQC0C0Q0:string;
const
O0CQC0C0Q0='exec %s.%s.sp_odbc_columns %s, %s';
OOCQC0C0Q0=1;
OQCQC0C0Q0=2;
OCCQC0C0Q0=3;
O00CC0C0Q0=4;
OO0CC0C0Q0=17;
OQ0CC0C0Q0=5;
OC0CC0C0Q0=7;
O0OCC0C0Q0=8;
OOOCC0C0Q0=10;
OQOCC0C0Q0=9;
OCOCC0C0Q0=1;
O0QCC0C0Q0=2;
OOQCC0C0Q0=3;
OQQCC0C0Q0=4;
OCQCC0C0Q0=5;
O0CCC0C0Q0=6;
OOCCC0C0Q0=7;
OQCCC0C0Q0=8;
OCCCC0C0Q0=9;
begin
O0QQC0C0Q0:=OQOO00C0Q0(OCOQC0C0Q0);
OOQQC0C0Q0:=OOQO00C0Q0(OCOQC0C0Q0);
OQQQC0C0Q0:=OQO000C0Q0(OCOQC0C0Q0.Values['TABLE_NAME']);
OCQQC0C0Q0:=OQO000C0Q0(OCOQC0C0Q0.Values['COLUMN_NAME']);
if OCQQC0C0Q0='NULL'then
OCQQC0C0Q0:=OQO000C0Q0('%');
FMemData.Fields.Clear;
AddField('TABLE_CATALOG',dtString,100);
AddField('TABLE_SCHEMA',dtString,100);
AddField('TABLE_NAME',dtString,100);
AddField('COLUMN_NAME',dtString,100);
AddField('POSITION',dtInt32);
AddField('DATA_TYPE',dtString,50);
AddField('DATA_LENGTH',dtInt32);
AddField('DATA_PRECISION',dtInt32);
AddField('DATA_SCALE',dtInt32);
FMemData.InitFields;
FMemData.Open;
FRecordSet.SetSQL(Format(O0CQC0C0Q0,[O0QQC0C0Q0,OOQQC0C0Q0,OQQQC0C0Q0,OCQQC0C0Q0]));
FRecordSet.Open;
FMemDataHelper.AllocBuffer;
FRecordSetHelper.AllocBuffer;
while FRecordSetHelper.NextRecord do begin
FMemDataHelper.InitRecord;
CopyRecord([OOCQC0C0Q0,OQCQC0C0Q0,OCCQC0C0Q0,O00CC0C0Q0,OO0CC0C0Q0,OQ0CC0C0Q0,OC0CC0C0Q0,OOOCC0C0Q0,OQOCC0C0Q0],
[OCOCC0C0Q0,O0QCC0C0Q0,OOQCC0C0Q0,OQQCC0C0Q0,OCQCC0C0Q0,O0CCC0C0Q0,OOCCC0C0Q0,OQCCC0C0Q0,OCCCC0C0Q0]);
FMemDataHelper.AppendRecord;
end;
FRecordSet.Close;
FMemData.SetToBegin;
Result:=FMemData;
end;
function TTDS5MetaData.GetIndexes(OO00C0C0Q0:TStrings):TData;
var
OQ00C0C0Q0,OC00C0C0Q0,O0O0C0C0Q0,OOO0C0C0Q0,OQO0C0C0Q0:string;
const
OCO0C0C0Q0='exec %s.%s.sp_odbc_getindexinfo ''%s'', %s, %s, %s, %s';
O0Q0C0C0Q0=1;
OOQ0C0C0Q0=2;
OQQ0C0C0Q0=3;
OCQ0C0C0Q0=4;
O0C0C0C0Q0=5;
OOC0C0C0Q0=6;
OQC0C0C0Q0=7;
OCC0C0C0Q0=8;
O00OC0C0Q0=9;
OO0OC0C0Q0=10;
OQ0OC0C0Q0=1;
OC0OC0C0Q0=2;
O0OOC0C0Q0=3;
OOOOC0C0Q0=4;
OQOOC0C0Q0=5;
OCOOC0C0Q0=6;
O0QOC0C0Q0=7;
OOQOC0C0Q0=0;
begin
OQ00C0C0Q0:=OQOO00C0Q0(OO00C0C0Q0);
OC00C0C0Q0:=OOQO00C0Q0(OO00C0C0Q0);
O0O0C0C0Q0:=OO00C0C0Q0.Values['TABLE_NAME'];
if O0O0C0C0Q0=''then
raise Exception.CreateFmt(SRestrictionMustBeSet,['TABLE_NAME']);
OOO0C0C0Q0:=OQO000C0Q0(OO00C0C0Q0.Values['COLUMN_NAME']);
if OOO0C0C0Q0='NULL'then
OOO0C0C0Q0:=OQO000C0Q0('%');
OQO0C0C0Q0:=OQO000C0Q0('N');
CreateIndexesFields;
FMemData.Open;
FRecordSet.SetSQL(Format(OCO0C0C0Q0,[OQ00C0C0Q0,OC00C0C0Q0,O0O0C0C0Q0,OC00C0C0Q0,OQ00C0C0Q0,OOO0C0C0Q0,OQO0C0C0Q0]));
FRecordSet.Open;
FMemDataHelper.AllocBuffer;
FRecordSetHelper.AllocBuffer;
while FRecordSetHelper.NextRecord do
if not VarIsNull(FRecordSetHelper.FieldValues[OOC0C0C0Q0])then begin
FMemDataHelper.InitRecord;
CopyRecord([O0Q0C0C0Q0,OOQ0C0C0Q0,OQQ0C0C0Q0,O0Q0C0C0Q0,OOQ0C0C0Q0,OOC0C0C0Q0],
[OQ0OC0C0Q0,OC0OC0C0Q0,O0OOC0C0Q0,OOOOC0C0Q0,OQOOC0C0Q0,OCOOC0C0Q0]);
if FRecordSetHelper.FieldValues[OCQ0C0C0Q0]=OOQOC0C0Q0 then
FMemDataHelper.FieldValues[O0QOC0C0Q0]:=1
else
FMemDataHelper.FieldValues[O0QOC0C0Q0]:=0;
FMemDataHelper.AppendRecord;
end;
FRecordSet.Close;
FMemData.SetToBegin;
Result:=FMemData;
end;
function TTDS5MetaData.GetConstraints(OC0COCQ0Q0:TStrings):TData;
var
O0OCOCQ0Q0,OOOCOCQ0Q0,OQOCOCQ0Q0:string;
const
OCOCOCQ0Q0='exec sp_odbc_primarykey %s, %s, %s';
O0QCOCQ0Q0=1;
OOQCOCQ0Q0=2;
OQQCOCQ0Q0=3;
OCQCOCQ0Q0=4;
O0CCOCQ0Q0=5;
OOCCOCQ0Q0=6;
OQCCOCQ0Q0=1;
OCCCOCQ0Q0=2;
O000OCQ0Q0=3;
OO00OCQ0Q0=4;
OQ00OCQ0Q0=5;
OC00OCQ0Q0=6;
O0O0OCQ0Q0=7;
begin
O0OCOCQ0Q0:=OQOO00C0Q0(OC0COCQ0Q0);
OOOCOCQ0Q0:=OOQO00C0Q0(OC0COCQ0Q0);
OQOCOCQ0Q0:=OC0COCQ0Q0.Values['TABLE_NAME'];
if OQOCOCQ0Q0=''then
raise Exception.CreateFmt(SRestrictionMustBeSet,['TABLE_NAME']);
OQOCOCQ0Q0:=OQO000C0Q0(OQOCOCQ0Q0);
FMemData.Fields.Clear;
AddField('CONSTRAINT_CATALOG',dtString,100);
AddField('CONSTRAINT_SCHEMA',dtString,100);
AddField('CONSTRAINT_NAME',dtString,100);
AddField('TABLE_CATALOG',dtString,100);
AddField('TABLE_SCHEMA',dtString,100);
AddField('TABLE_NAME',dtString,100);
AddField('CONSTRAINT_TYPE',dtString,100);
FMemData.InitFields;
FMemData.Open;
FRecordSet.SetSQL(Format(OCOCOCQ0Q0,[OQOCOCQ0Q0,OOOCOCQ0Q0,O0OCOCQ0Q0]));
FRecordSet.Open;
FMemDataHelper.AllocBuffer;
FRecordSetHelper.AllocBuffer;
while FRecordSetHelper.NextRecord do begin
FMemDataHelper.InitRecord;
CopyRecord([O0QCOCQ0Q0,OOQCOCQ0Q0,OOCCOCQ0Q0,O0QCOCQ0Q0,OOQCOCQ0Q0,OQQCOCQ0Q0],
[OQCCOCQ0Q0,OCCCOCQ0Q0,O000OCQ0Q0,OO00OCQ0Q0,OQ00OCQ0Q0,OC00OCQ0Q0]);
FMemDataHelper.FieldValues[O0O0OCQ0Q0]:='PRIMARY KEY';
FMemDataHelper.AppendRecord;
end;
FRecordSet.Close;
FMemData.SetToBegin;
Result:=FMemData;
end;
function TTDS5MetaData.GetConstraintColumns(OQO0OCQ0Q0:TStrings):TData;
const
OCO0OCQ0Q0='exec %s.%s.sp_odbc_getindexinfo ''%s'', NULL, NULL, ''%s'', ''Y''';
O0Q0OCQ0Q0=1;
OOQ0OCQ0Q0=2;
OQQ0OCQ0Q0=3;
OCQ0OCQ0Q0=6;
O0C0OCQ0Q0=8;
OOC0OCQ0Q0=9;
OQC0OCQ0Q0=1;
OCC0OCQ0Q0=2;
O00OOCQ0Q0=3;
OO0OOCQ0Q0=4;
OQ0OOCQ0Q0=5;
OC0OOCQ0Q0=6;
var
O0OOOCQ0Q0,OOOOOCQ0Q0,OQOOOCQ0Q0,OCOOOCQ0Q0:string;
begin
O0OOOCQ0Q0:=OQOO00C0Q0(OQO0OCQ0Q0);
OOOOOCQ0Q0:=OOQO00C0Q0(OQO0OCQ0Q0);
OQOOOCQ0Q0:=Trim(OQO0OCQ0Q0.Values['TABLE_NAME']);
if OQOOOCQ0Q0=''then
raise Exception.CreateFmt(SRestrictionMustBeSet,['TABLE_NAME']);
OCOOOCQ0Q0:=Trim(OQO0OCQ0Q0.Values['CONSTRAINT_NAME']);
if OCOOOCQ0Q0=''then
OCOOOCQ0Q0:='%';
CreateConstraintColumnsFields;
FMemData.Open;
FMemDataHelper.AllocBuffer;
FRecordSet.SetSQL(Format(OCO0OCQ0Q0,[O0OOOCQ0Q0,OOOOOCQ0Q0,OQOOOCQ0Q0,OCOOOCQ0Q0]));
FRecordSet.Open;
FMemDataHelper.AllocBuffer;
FRecordSetHelper.AllocBuffer;
while FRecordSetHelper.NextRecord do
if not VarIsNull(FRecordSetHelper.FieldValues[OOC0OCQ0Q0])then begin
FMemDataHelper.InitRecord;
CopyRecord([O0Q0OCQ0Q0,OOQ0OCQ0Q0,OQQ0OCQ0Q0,OCQ0OCQ0Q0,OOC0OCQ0Q0,O0C0OCQ0Q0],
[OQC0OCQ0Q0,OCC0OCQ0Q0,O00OOCQ0Q0,OO0OOCQ0Q0,OQ0OOCQ0Q0,OC0OOCQ0Q0]);
FMemDataHelper.AppendRecord;
end;
FRecordSet.Close;
FMemData.SetToBegin;
Result:=FMemData;
end;
function TTDS5MetaData.GetDatabases(OOQOOCQ0Q0:TStrings):TData;
begin
FRecordSet.SetSQL('SELECT name AS DATABASE_NAME FROM master.dbo.sysdatabases');
FRecordSet.Open;
Result:=FRecordSet;
end;
function TTDS5MetaData.GetIndexColumns(OCOOQ0C0Q0:TStrings):TData;
var
O0QOQ0C0Q0,OOQOQ0C0Q0,OQQOQ0C0Q0,OCQOQ0C0Q0,O0COQ0C0Q0,OOCOQ0C0Q0:string;
const
OQCOQ0C0Q0='exec sp_odbc_getindexinfo ''%s'', %s, %s, ''%s'', %s';
OCCOQ0C0Q0=1;
O00QOCQ0Q0=2;
OO0QOCQ0Q0=3;
OQ0QOCQ0Q0=4;
OC0QOCQ0Q0=5;
O0OQOCQ0Q0=6;
OOOQOCQ0Q0=7;
OQOQOCQ0Q0=8;
OCOQOCQ0Q0=9;
O0QQOCQ0Q0=10;
OOQQOCQ0Q0=1;
OQQQOCQ0Q0=2;
OCQQOCQ0Q0=3;
O0CQOCQ0Q0=4;
OOCQOCQ0Q0=5;
OQCQOCQ0Q0=6;
OCCQOCQ0Q0=7;
O00COCQ0Q0=8;
OO0COCQ0Q0=9;
begin
O0QOQ0C0Q0:=OQOO00C0Q0(OCOOQ0C0Q0);
OOQOQ0C0Q0:=OOQO00C0Q0(OCOOQ0C0Q0);
OQQOQ0C0Q0:=Trim(OCOOQ0C0Q0.Values['TABLE_NAME']);
if OQQOQ0C0Q0=''then
raise Exception.CreateFmt(SRestrictionMustBeSet,['TABLE_NAME']);
OCQOQ0C0Q0:=Trim(OCOOQ0C0Q0.Values['INDEX_NAME']);
if OCQOQ0C0Q0=''then
OCQOQ0C0Q0:='%';
O0COQ0C0Q0:=OQO000C0Q0('Y');
CreateIndexColumnsFields;
FMemData.Open;
FRecordSet.SetSQL(Format(OQCOQ0C0Q0,[OQQOQ0C0Q0,OOQOQ0C0Q0,O0QOQ0C0Q0,OCQOQ0C0Q0,O0COQ0C0Q0]));
FRecordSet.Open;
FMemDataHelper.AllocBuffer;
FRecordSetHelper.AllocBuffer;
while FRecordSetHelper.NextRecord do
if not VarIsNull(FRecordSetHelper.FieldValues[O0OQOCQ0Q0])then begin
FMemDataHelper.InitRecord;
CopyRecord(
[OCCOQ0C0Q0,O00QOCQ0Q0,OO0QOCQ0Q0,OCCOQ0C0Q0,O00QOCQ0Q0,O0OQOCQ0Q0,OCOQOCQ0Q0,OQOQOCQ0Q0],
[OOQQOCQ0Q0,OQQQOCQ0Q0,OCQQOCQ0Q0,O0CQOCQ0Q0,OOCQOCQ0Q0,OQCQOCQ0Q0,OCCQOCQ0Q0,O00COCQ0Q0]);
OOCOQ0C0Q0:=FRecordSetHelper.FieldValues[O0QQOCQ0Q0];
if OOCOQ0C0Q0='D'then
OOCOQ0C0Q0:='DESC'
else
OOCOQ0C0Q0:='ASC';
FMemDataHelper.FieldValues[OO0COCQ0Q0]:=OOCOQ0C0Q0;
FMemDataHelper.AppendRecord;
end;
FRecordSet.Close;
FMemData.SetToBegin;
Result:=FMemData;
end;
function TTDS5MetaData.GetProcedures(OCQOC0C0Q0:TStrings):TData;
const
O0COC0C0Q0='exec sp_jdbc_stored_procedures ''%s'', ''%s'', NULL, NULL, %d';
OOCOC0C0Q0=1;
OQCOC0C0Q0=2;
OCCOC0C0Q0=3;
O00QQ0C0Q0=6;
OO0QQ0C0Q0=1;
OQ0QQ0C0Q0=2;
OC0QQ0C0Q0=3;
O0OQQ0C0Q0=4;
OOOQQ0C0Q0=2;
var
OQOQQ0C0Q0,OCOQQ0C0Q0:string;
O0QQQ0C0Q0:TStringArray;
begin
OQOQQ0C0Q0:=OQOO00C0Q0(OCQOC0C0Q0);
OCOQQ0C0Q0:=OOQO00C0Q0(OCQOC0C0Q0);
SetLength(O0QQQ0C0Q0,0);
CreateProceduresFields;
FMemData.Open;
FRecordSet.SetSQL(Format(O0COC0C0Q0,[OQOQQ0C0Q0,OCOQQ0C0Q0,0]));
FRecordSet.Open;
FMemDataHelper.AllocBuffer;
FRecordSetHelper.AllocBuffer;
while FRecordSetHelper.NextRecord do begin
FMemDataHelper.InitRecord;
FMemDataHelper.FieldValues[OO0QQ0C0Q0]:=FRecordSetHelper.FieldValues[OOCOC0C0Q0];
FMemDataHelper.FieldValues[OQ0QQ0C0Q0]:=FRecordSetHelper.FieldValues[OQCOC0C0Q0];
O0QQQ0C0Q0:=SplitString(FRecordSetHelper.FieldValues[OCCOC0C0Q0],';');
FMemDataHelper.FieldValues[OC0QQ0C0Q0]:=O0QQQ0C0Q0[0];
FMemDataHelper.FieldValues[O0OQQ0C0Q0]:='PROCEDURE';
FMemDataHelper.AppendRecord;
end;
FRecordSet.Close;
FRecordSet.SetSQL(Format(O0COC0C0Q0,[OQOQQ0C0Q0,OCOQQ0C0Q0,1]));
FRecordSet.Open;
FMemDataHelper.AllocBuffer;
FRecordSetHelper.AllocBuffer;
while FRecordSetHelper.NextRecord do begin
FMemDataHelper.InitRecord;
FMemDataHelper.FieldValues[OO0QQ0C0Q0]:=FRecordSetHelper.FieldValues[OOCOC0C0Q0];
FMemDataHelper.FieldValues[OQ0QQ0C0Q0]:=FRecordSetHelper.FieldValues[OQCOC0C0Q0];
O0QQQ0C0Q0:=SplitString(FRecordSetHelper.FieldValues[O00QQ0C0Q0],';');
FMemDataHelper.FieldValues[OC0QQ0C0Q0]:=O0QQQ0C0Q0[0];
FMemDataHelper.FieldValues[O0OQQ0C0Q0]:='FUNCTION';
FMemDataHelper.AppendRecord;
end;
FRecordSet.Close;
FMemData.SetToBegin;
Result:=FMemData;
end;
function TTDS5MetaData.GetProcedureParameters(OQQQQ0C0Q0:TStrings):TData;
const
OCQQQ0C0Q0='exec sp_odbc_getprocedurecolumns %s, %s, %s, ''%s''';
O0CQQ0C0Q0='exec sp_jdbc_getfunctioncolumns %s, %s, %s, %s';
OOCQQ0C0Q0=1;
OQCQQ0C0Q0=2;
OCCQQ0C0Q0=3;
O00CQ0C0Q0=4;
OO0CQ0C0Q0=18;
OQ0CQ0C0Q0=5;
OC0CQ0C0Q0=7;
O0OCQ0C0Q0=8;
OOOCQ0C0Q0=10;
OQOCQ0C0Q0=1;
OCOCQ0C0Q0=2;
O0QCQ0C0Q0=3;
OOQCQ0C0Q0=4;
OQQCQ0C0Q0=15;
OCQCQ0C0Q0=5;
O0CCQ0C0Q0=7;
OOCCQ0C0Q0=8;
OQCCQ0C0Q0=9;
OCCCQ0C0Q0=10;
O000Q0C0Q0=1;
OO00Q0C0Q0=2;
OQ00Q0C0Q0=3;
OC00Q0C0Q0=4;
O0O0Q0C0Q0=5;
OOO0Q0C0Q0=6;
OQO0Q0C0Q0=7;
OCO0Q0C0Q0=8;
O0Q0Q0C0Q0=9;
OOQ0Q0C0Q0=10;
OQQ0Q0C0Q0=1;
OCQ0Q0C0Q0=2;
O0C0Q0C0Q0=3;
OOC0Q0C0Q0=4;
OQC0Q0C0Q0=5;
var
OCC0Q0C0Q0,O00OQ0C0Q0,OO0OQ0C0Q0,OQ0OQ0C0Q0,OC0OQ0C0Q0:string;
O0OOQ0C0Q0:integer;
OOOOQ0C0Q0:TStringArray;
begin
OCC0Q0C0Q0:=OQOO00C0Q0(OQQQQ0C0Q0);
O00OQ0C0Q0:=OOQO00C0Q0(OQQQQ0C0Q0);
OO0OQ0C0Q0:=OQO000C0Q0(OQQQQ0C0Q0.Values['PROCEDURE_NAME']);
OQ0OQ0C0Q0:=OQQQQ0C0Q0.Values['PARAMETER_NAME'];
SetLength(OOOOQ0C0Q0,0);
CreateProcedureParametersFields;
FMemData.Open;
if OQ0OQ0C0Q0=''then
OQ0OQ0C0Q0:='%';
FRecordSet.SetSQL(Format(OCQQQ0C0Q0,[OO0OQ0C0Q0,O00OQ0C0Q0,OCC0Q0C0Q0,OQ0OQ0C0Q0]));
FRecordSet.Open;
FMemDataHelper.AllocBuffer;
FRecordSetHelper.AllocBuffer;
while FRecordSetHelper.NextRecord do begin
O0OOQ0C0Q0:=FRecordSetHelper.FieldValues[OQ0CQ0C0Q0];
if O0OOQ0C0Q0=O0C0Q0C0Q0 then
continue;
FMemDataHelper.InitRecord;
CopyRecord(
[OOCQQ0C0Q0,OQCQQ0C0Q0,OCCQQ0C0Q0,O00CQ0C0Q0,OC0CQ0C0Q0,O0OCQ0C0Q0,O0OCQ0C0Q0,OOOCQ0C0Q0],
[O000Q0C0Q0,OO00Q0C0Q0,OQ00Q0C0Q0,OC00Q0C0Q0,OQO0Q0C0Q0,OCO0Q0C0Q0,O0Q0Q0C0Q0,OOQ0Q0C0Q0]);
FMemDataHelper.FieldValues[O0O0Q0C0Q0]:=FRecordSetHelper.FieldValues[OO0CQ0C0Q0];
case O0OOQ0C0Q0 of
OQQ0Q0C0Q0:
OC0OQ0C0Q0:='IN';
OCQ0Q0C0Q0:
OC0OQ0C0Q0:='IN/OUT';
OOC0Q0C0Q0,OQC0Q0C0Q0:
OC0OQ0C0Q0:='OUT';
end;
FMemDataHelper.FieldValues[OOO0Q0C0Q0]:=OC0OQ0C0Q0;
FMemDataHelper.FieldValues[O0O0Q0C0Q0]:=FRecordSetHelper.FieldValues[OO0CQ0C0Q0];
FMemDataHelper.AppendRecord;
end;
FRecordSet.Close;
if FMemData.RecordCount=0 then begin
if OQ0OQ0C0Q0='%'then
OQ0OQ0C0Q0:='NULL';
FRecordSet.SetSQL(Format(O0CQQ0C0Q0,[OCC0Q0C0Q0,O00OQ0C0Q0,OO0OQ0C0Q0,OQ0OQ0C0Q0]));
FRecordSet.Open;
FMemDataHelper.AllocBuffer;
FRecordSetHelper.AllocBuffer;
while FRecordSetHelper.NextRecord do begin
O0OOQ0C0Q0:=FRecordSetHelper.FieldValues[OQ0CQ0C0Q0];
if O0OOQ0C0Q0=O0C0Q0C0Q0 then
continue;
FMemDataHelper.InitRecord;
CopyRecord(
[OQOCQ0C0Q0,OCOCQ0C0Q0,OOQCQ0C0Q0,O0CCQ0C0Q0,OQCCQ0C0Q0,OOCCQ0C0Q0,OCCCQ0C0Q0],
[O000Q0C0Q0,OO00Q0C0Q0,OC00Q0C0Q0,OQO0Q0C0Q0,OCO0Q0C0Q0,O0Q0Q0C0Q0,OOQ0Q0C0Q0]);
OOOOQ0C0Q0:=SplitString(FRecordSetHelper.FieldValues[O0QCQ0C0Q0],'.');
FMemDataHelper.FieldValues[OQ00Q0C0Q0]:=OOOOQ0C0Q0[1];
FMemDataHelper.FieldValues[O0O0Q0C0Q0]:=FRecordSetHelper.FieldValues[OQQCQ0C0Q0];
case O0OOQ0C0Q0 of
OQQ0Q0C0Q0:
OC0OQ0C0Q0:='IN';
OCQ0Q0C0Q0:
OC0OQ0C0Q0:='IN/OUT';
OOC0Q0C0Q0,OQC0Q0C0Q0:
OC0OQ0C0Q0:='OUT';
end;
FMemDataHelper.FieldValues[OOO0Q0C0Q0]:=OC0OQ0C0Q0;
FMemDataHelper.FieldValues[O0O0Q0C0Q0]:=FRecordSet.RecordNo;
FMemDataHelper.AppendRecord;
end;
FRecordSet.Close;
end;
FMemData.SetToBegin;
Result:=FMemData;
end;
function TTDS5MetaData.GetTables(OOCO00C0Q0:TStrings):TData;
var
OQCO00C0Q0,OCCO00C0Q0,O00QC0C0Q0,OO0QC0C0Q0,OQ0QC0C0Q0:string;
OC0QC0C0Q0:TStringList;
O0OQC0C0Q0:integer;
const
OOOQC0C0Q0='exec %s..sp_odbc_tables ''%s'', ''%s'', ''%s'', "%s"';
begin
OQCO00C0Q0:=OQOO00C0Q0(OOCO00C0Q0);
OCCO00C0Q0:=OOQO00C0Q0(OOCO00C0Q0);
O00QC0C0Q0:=trim(OOCO00C0Q0.Values['TABLE_TYPE']);
if O00QC0C0Q0=''then
O00QC0C0Q0:='TABLE,SYSTEM TABLE,VIEW,SYNONYM,ALIAS';
OO0QC0C0Q0:=Trim(OOCO00C0Q0.Values['TABLE_NAME']);
if OO0QC0C0Q0=''then
OO0QC0C0Q0:='%';
OQ0QC0C0Q0:='';
OC0QC0C0Q0:=TStringList.Create;
try
ParseTypes(O00QC0C0Q0,OC0QC0C0Q0);
for O0OQC0C0Q0:=0 to OC0QC0C0Q0.Count-1 do begin
if OQ0QC0C0Q0<>''then
OQ0QC0C0Q0:=OQ0QC0C0Q0+',';
OQ0QC0C0Q0:=OQ0QC0C0Q0+''''+OC0QC0C0Q0[O0OQC0C0Q0]+'''';
end;
finally
OC0QC0C0Q0.Free;
end;
CreateTablesFields;
FMemData.Open;
FRecordSet.SetSQL(Format(OOOQC0C0Q0,[OQCO00C0Q0,OO0QC0C0Q0,OCCO00C0Q0,OQCO00C0Q0,OQ0QC0C0Q0]));
FRecordSet.Open;
O0Q000C0Q0(OOCO00C0Q0);
FRecordSet.Close;
FMemData.SetToBegin;
Result:=FMemData;
end;
procedure TTDS5MetaData.O0Q000C0Q0(OOQ000C0Q0:TStrings);
const
OQQ000C0Q0=1;
OCQ000C0Q0=2;
O0C000C0Q0=3;
OOC000C0Q0=4;
OQC000C0Q0=8;
OCC000C0Q0=9;
O00O00C0Q0=1;
OO0O00C0Q0=2;
OQ0O00C0Q0=3;
OC0O00C0Q0=4;
O0OO00C0Q0=5;
OOOO00C0Q0=6;
begin
FMemDataHelper.AllocBuffer;
FRecordSetHelper.AllocBuffer;
while FRecordSetHelper.NextRecord do begin
FMemDataHelper.InitRecord;
CopyRecord([OQQ000C0Q0,OCQ000C0Q0,O0C000C0Q0,OOC000C0Q0],
[O00O00C0Q0,OO0O00C0Q0,OQ0O00C0Q0,OC0O00C0Q0]);
FMemDataHelper.AppendRecord;
end;
end;
{$ENDIF LITE}
constructor TTDS5Loader.Create;
begin
inherited;
FSkipReadOnlyFieldDescs:=False;
end;
destructor TTDS5Loader.Destroy;
begin
inherited;
end;
procedure TTDS5Loader.Prepare;
var
O0QQ0CQ0Q0:integer;
OOQQ0CQ0Q0:O0QOCOC0Q0;
OQQQ0CQ0Q0:TParamDesc;
OCQQ0CQ0Q0:string;
begin
inherited;
O00Q0CQ0Q0:=TTDS5RecordSet.Create;
O00Q0CQ0Q0.SetConnection(OQQOOCQ0Q0);
O00Q0CQ0Q0.SetProp(prFetchAll,True);
O00Q0CQ0Q0.OCQQQOC0Q0.SQL:=Format('select top 0 * from [%s]..[%s]',[OQQOOCQ0Q0.Database,TableName]);
O00Q0CQ0Q0.Open;
Assert((O00Q0CQ0Q0.Fields.Count=Columns.Count)and(Columns.Count>0),'Columns.Count 0 or Columns.Count <> FColmetadataRowset.Fields.Count');
OQCOOCQ0Q0:=TTDS5Command.Create;
OQCOOCQ0Q0.SetConnection(OQQOOCQ0Q0);
OCQOOCQ0Q0:=TParamDescs.Create;
O0COOCQ0Q0:=TCRObjectList.Create;
OOCOOCQ0Q0:='';
OCQQ0CQ0Q0:='';
for O0QQ0CQ0Q0:=0 to Columns.Count-1 do begin
OOQQ0CQ0Q0:=O0QOCOC0Q0(O00Q0CQ0Q0.FieldByName(Columns[O0QQ0CQ0Q0].Name));
OQQQ0CQ0Q0:=TParamDesc.Create;
OQQQ0CQ0Q0.SetName(Columns[O0QQ0CQ0Q0].Name);
OQQQ0CQ0Q0.SetDataType(Columns[O0QQ0CQ0Q0].DataType);
OQQQ0CQ0Q0.SetParamType(pdInput);
Columns[O0QQ0CQ0Q0].ActualFieldNo:=OOQQ0CQ0Q0.ActualFieldNo;
OQQQ0CQ0Q0.SetSize(OOQQ0CQ0Q0.Size);
OCQOOCQ0Q0.Add(OQQQ0CQ0Q0);
if(FSkipReadOnlyFieldDescs and OOQQ0CQ0Q0.ReadOnly)or OOQQ0CQ0Q0.OOOQQOC0Q0 then
Continue;
if OOCOOCQ0Q0=''then
OOCOOCQ0Q0:='INSERT INTO '+TableName+' ('
else
OOCOOCQ0Q0:=OOCOOCQ0Q0+', ';
OOCOOCQ0Q0:=OOCOOCQ0Q0+Columns[O0QQ0CQ0Q0].Name;
if OCQQ0CQ0Q0=''then
OCQQ0CQ0Q0:=' VALUES ('
else
OCQQ0CQ0Q0:=OCQQ0CQ0Q0+', ';
OCQQ0CQ0Q0:=OCQQ0CQ0Q0+'@'+Columns[O0QQ0CQ0Q0].Name;
end;
OQCOOCQ0Q0.SQL:=OOCOOCQ0Q0+')'+OCQQ0CQ0Q0+')';
{$IFNDEF AUTOREFCOUNT}
OQCOOCQ0Q0.Params.Free;
{$ENDIF}
OQCOOCQ0Q0.Params:=OCQOOCQ0Q0;
OCCOOCQ0Q0:=TTDS5Transaction.Create;
OCCOOCQ0Q0.AddConnection(OQQOOCQ0Q0);
OCCOOCQ0Q0.StartTransaction;
end;
procedure TTDS5Loader.OQ0Q0CQ0Q0;
var
OC0Q0CQ0Q0:TTDS5Connector;
O0OQ0CQ0Q0:O000OCC0Q0;
begin
OC0Q0CQ0Q0:=TTDS5Connector(OQQOOCQ0Q0.Connector);
O0OQ0CQ0Q0:=OC0Q0CQ0Q0.Protocol;
OQCOOCQ0Q0.OCQOQQC0Q0;
O0OQ0CQ0Q0.O0COQCQOQ0(OQCOOCQ0Q0.OOOOQQC0Q0,False);
Inc(FLoadedRows);
OOOQ0CQ0Q0;
end;
procedure TTDS5Loader.OOOQ0CQ0Q0;
var
OQOQ0CQ0Q0:Integer;
begin
if FObjectReleaseNeeded then
for OQOQ0CQ0Q0:=0 to OCQOOCQ0Q0.Count-1 do
DoReleaseObjectRef(OCQOOCQ0Q0[OQOQ0CQ0Q0].Value);
end;
procedure TTDS5Loader.DoLoad;
begin
if FLastRow>=FLoadedRows then
OQ0Q0CQ0Q0;
end;
function TTDS5Loader.IsPutColumnDataAllowed:boolean;
begin
Result:=OCQOOCQ0Q0<>nil;
end;
procedure TTDS5Loader.PutColumnData(O0CQ0CQ0Q0:integer;OOCQ0CQ0Q0:integer;const OQCQ0CQ0Q0:variant);
var
OCCQ0CQ0Q0:TParamDesc;
O00C0CQ0Q0:MemData.TBlob;
begin
if(FLastRow<>-1)and(OOCQ0CQ0Q0>FLastRow+1)then
OQ0Q0CQ0Q0;
inherited;
OCCQ0CQ0Q0:=OCQOOCQ0Q0.Items[O0CQ0CQ0Q0];
if(Columns[O0CQ0CQ0Q0].DataType=dtBlob)and VarIsStr(OQCQ0CQ0Q0)then begin
{$IFDEF HAVE_COMPRESS}
O00C0CQ0Q0:=TCompressedBlob.Create;
{$ELSE}
O00C0CQ0Q0:=MemData.TBlob.Create;
{$ENDIF}
O0COOCQ0Q0.Add(O00C0CQ0Q0);
O00C0CQ0Q0.AsString:=OQCQ0CQ0Q0;
OCCQ0CQ0Q0.SetObject(O00C0CQ0Q0);
OCCQ0CQ0Q0.SetNull(IntPtr(O00C0CQ0Q0.FirstPiece)=nil);
end
else begin
OCCQ0CQ0Q0.SetValue(Unassigned);
DoAddObjectRef(OQCQ0CQ0Q0);
OCCQ0CQ0Q0.SetValue(OQCQ0CQ0Q0);
end;
end;
procedure TTDS5Loader.Finish;
begin
inherited;
OCCOOCQ0Q0.Commit;
OCCOOCQ0Q0.Free;
O00Q0CQ0Q0.Free;
O0COOCQ0Q0.Free;
OQCOOCQ0Q0.Free;
Reset;
end;
procedure TTDS5Loader.SetConnection(OO0C0OC0Q0:TCRConnection);
begin
inherited;
OQQOOCQ0Q0:=TASEConnection(OO0C0OC0Q0);
end;
initialization
OO0C0CQ0Q0:=Unassigned;
FillChar(@OC0C0CQ0Q0[0],SizeOf(OC0C0CQ0Q0),0);
OC0C0CQ0Q0[OCQ0QCCOQ0]:=dtUnknown;
OC0C0CQ0Q0[O0C0QCCOQ0]:=dtBlob;
OC0C0CQ0Q0[OOC0QCCOQ0]:=dtMemo;
OC0C0CQ0Q0[OQC0QCCOQ0]:=dtVarBytes;
OC0C0CQ0Q0[OCC0QCCOQ0]:=dtInt64;
OC0C0CQ0Q0[O00OQCCOQ0]:=dtString;
OC0C0CQ0Q0[OO0OQCCOQ0]:=dtDate;
OC0C0CQ0Q0[OQ0OQCCOQ0]:=dtTime;
OC0C0CQ0Q0[OOQOQCCOQ0]:=dtDateTime;
OC0C0CQ0Q0[O0COQCCOQ0]:=dtDateTime;
OC0C0CQ0Q0[OC0QOQCOQ0]:=dtDateTime;
OC0C0CQ0Q0[OQOOQCCOQ0]:=dtBoolean;
OC0C0CQ0Q0[OCCOQCCOQ0]:=dtFmtBCD;
OC0C0CQ0Q0[O00QOQCOQ0]:=dtFmtBCD;
OC0C0CQ0Q0[OQQQOOCOQ0]:={$IFNDEF FPC}dtSQLTimeStamp{$ELSE}dtDateTime{$ENDIF};
OC0C0CQ0Q0[OCQQOOCOQ0]:=dtTime;
OC0C0CQ0Q0[OC0OQCCOQ0]:=dtBytes;
OC0C0CQ0Q0[O0OOQCCOQ0]:=dtString;
OC0C0CQ0Q0[OOOOQCCOQ0]:=dtUInt8;
OC0C0CQ0Q0[OCOOQCCOQ0]:=dtInt16;
OC0C0CQ0Q0[O0QOQCCOQ0]:=dtInt32;
OC0C0CQ0Q0[OQQOQCCOQ0]:=dtSingle;
OC0C0CQ0Q0[OCQOQCCOQ0]:=dtCurrency;
OC0C0CQ0Q0[OOCOQCCOQ0]:=dtFloat;
OC0C0CQ0Q0[OQCOQCCOQ0]:=dtBoolean;
OC0C0CQ0Q0[OO0QOQCOQ0]:=dtFloat;
OC0C0CQ0Q0[OQ0QOQCOQ0]:=dtCurrency;
OC0C0CQ0Q0[O0OQOQCOQ0]:=dtCurrency;
OC0C0CQ0Q0[OOQOQQCOQ0]:=dtBlob;
OC0C0CQ0Q0[OOCOQQCOQ0]:=dtByte;
OC0C0CQ0Q0[OQCOQQCOQ0]:=dtWord;
OC0C0CQ0Q0[OCCOQQCOQ0]:=dtUInt32;
OC0C0CQ0Q0[O00QOOCOQ0]:=dtUInt64;
OC0C0CQ0Q0[OO0QOOCOQ0]:=dtUInt64;
OC0C0CQ0Q0[O0OQOOCOQ0]:=dtDate;
OC0C0CQ0Q0[OOOQOOCOQ0]:=dtTime;
OC0C0CQ0Q0[OQOQOOCOQ0]:=dtXML;
OC0C0CQ0Q0[OCOQOOCOQ0]:=dtWideMemo;
OC0C0CQ0Q0[O0QQOOCOQ0]:=dtExtString;
OC0C0CQ0Q0[OOQQOOCOQ0]:=dtInt8;
OC0C0CQ0Q0[O0CQOOCOQ0]:=dtInt64;
OC0C0CQ0Q0[OOCQOOCOQ0]:=dtBytes;
FillChar(@O0OC0CQ0Q0[dtUnknown],sizeof(O0OC0CQ0Q0),0);
O0OC0CQ0Q0[dtUnknown]:=OCQ0QCCOQ0;
O0OC0CQ0Q0[dtInt8]:=OCC0QCCOQ0;
O0OC0CQ0Q0[dtUInt8]:=OCC0QCCOQ0;
O0OC0CQ0Q0[dtInt16]:=OCC0QCCOQ0;
O0OC0CQ0Q0[dtUInt16]:=OCC0QCCOQ0;
O0OC0CQ0Q0[dtWord]:=OCC0QCCOQ0;
O0OC0CQ0Q0[dtSmallint]:=OCC0QCCOQ0;
O0OC0CQ0Q0[dtInt32]:=OCC0QCCOQ0;
O0OC0CQ0Q0[dtInteger]:=OCC0QCCOQ0;
O0OC0CQ0Q0[dtInt64]:=OCC0QCCOQ0;
O0OC0CQ0Q0[dtLargeint]:=OCC0QCCOQ0;
O0OC0CQ0Q0[dtUInt32]:=OCC0QCCOQ0;
O0OC0CQ0Q0[dtLongWord]:=OCC0QCCOQ0;
O0OC0CQ0Q0[dtUInt64]:=OCC0QCCOQ0;
O0OC0CQ0Q0[dtBoolean]:=OQOOQCCOQ0;
O0OC0CQ0Q0[dtFloat]:=OO0QOQCOQ0;
O0OC0CQ0Q0[dtSingle]:=OO0QOQCOQ0;
O0OC0CQ0Q0[dtCurrency]:=OQ0QOQCOQ0;
O0OC0CQ0Q0[dtDate]:=OC0QOQCOQ0;
O0OC0CQ0Q0[dtTime]:=OC0QOQCOQ0;
O0OC0CQ0Q0[dtDateTime]:=OC0QOQCOQ0;
O0OC0CQ0Q0[dtBlob]:=OOQOQQCOQ0;
O0OC0CQ0Q0[dtArray]:=OOCQOOCOQ0;
O0OC0CQ0Q0[dtBytes]:=OOCQOOCOQ0;
O0OC0CQ0Q0[dtVarBytes]:=OOCQOOCOQ0;
O0OC0CQ0Q0[dtExtVarBytes]:=OOCQOOCOQ0;
O0OC0CQ0Q0[dtMemo]:=OOQOQQCOQ0;
O0OC0CQ0Q0[dtString]:=O0QQOOCOQ0;
O0OC0CQ0Q0[dtExtString]:=O0QQOOCOQ0;
O0OC0CQ0Q0[dtWideString]:=OOCQOOCOQ0;
O0OC0CQ0Q0[dtExtWideString]:=OOCQOOCOQ0;
O0OC0CQ0Q0[dtFixedChar]:=O0QQOOCOQ0;
O0OC0CQ0Q0[dtFixedWideChar]:=OOCQOOCOQ0;
O0OC0CQ0Q0[dtBCD]:=OO0QOQCOQ0;
O0OC0CQ0Q0[dtFMTBCD]:=O00QOQCOQ0;
O0OC0CQ0Q0[dtGuid]:=O00OQCCOQ0;
O0OC0CQ0Q0[dtWideMemo]:=OOQOQQCOQ0;
O0OC0CQ0Q0[dtSQLTimeStamp]:=OC0QOQCOQ0;
O0OC0CQ0Q0[dtExtended]:=OO0QOQCOQ0;
O0OC0CQ0Q0[dtXML]:=OQOQOOCOQ0;
FillChar(@OOOC0CQ0Q0[dtUnknown],sizeof(OOOC0CQ0Q0),0);
OOOC0CQ0Q0[dtInt8]:=OOQQOQCOQ0;
OOOC0CQ0Q0[dtUInt8]:=OOQQOQCOQ0;
OOOC0CQ0Q0[dtBoolean]:=OC0COQCOQ0;
OOOC0CQ0Q0[dtInt16]:=OQQQOQCOQ0;
OOOC0CQ0Q0[dtUInt16]:=OQQ0OQCOQ0;
OOOC0CQ0Q0[dtInt32]:=OCQQOQCOQ0;
OOOC0CQ0Q0[dtUInt32]:=OCQ0OQCOQ0;
OOOC0CQ0Q0[dtInt64]:=O0Q0OQCOQ0;
OOOC0CQ0Q0[dtUInt64]:=OCQ0OQCOQ0;
OOOC0CQ0Q0[dtSingle]:=OQQCOQCOQ0;
OOOC0CQ0Q0[dtFloat]:=O0CQOQCOQ0;
OOOC0CQ0Q0[dtExtended]:=O0CQOQCOQ0;
OOOC0CQ0Q0[dtDate]:=OC00OQCOQ0;
OOOC0CQ0Q0[dtTime]:=O0O0OQCOQ0;
OOOC0CQ0Q0[dtDateTime]:=OCCQOQCOQ0;
OOOC0CQ0Q0[dtCurrency]:=OQCQOQCOQ0;
OOOC0CQ0Q0[dtBCD]:=OOCCOQCOQ0;
OOOC0CQ0Q0[dtFMTBCD]:=OOCCOQCOQ0;
end.
