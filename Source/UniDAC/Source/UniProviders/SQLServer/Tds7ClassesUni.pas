//////////////////////////////////////////////////
//  SQL Server Data Access Components
//  Copyright © 1998-2020 Devart. All right reserved.
//  Access in Direct mode
//////////////////////////////////////////////////
{$I Sdac.inc}
unit Tds7ClassesUni;
interface
uses
{$IFDEF MSWINDOWS}
Windows,Registry,
{$ENDIF}
Classes,SysUtils,StrUtils,Variants,FmtBcd,
{$IFDEF LOG_PACKETS}
LogHandler,
{$ENDIF}
{$IFNDEF NODBACCESS}
DB,
{$ENDIF}
{$IFDEF VER12P}
DateUtils,
{$ENDIF}
CRTypes,CRFunctions,CLRClasses,CRParser,CRVio,MemUtils,MemData,CRAccess,
{$IFNDEF LITE}
CRDataTypeMap,
{$ENDIF}
{$IFNDEF UNIDACPRO}
SqlClasses,MSClasses,MSParser,
TdsTypes,TdsClasses,Tds7Consts,TdsProtocol,Tds7Protocol,
TdsNet,Tds7Net;
{$ELSE}
SqlClassesUni,MSClassesUni,MSParserUni,
TdsTypesUni,TdsClassesUni,Tds7ConstsUni,TdsProtocolUni,Tds7ProtocolUni,
TdsNetUni,Tds7NetUni;
{$ENDIF}
type
TTDS7Connector=class(TTDSConnector)
private
function OQQ0QCQCQ0:TMSSQLConnection;
procedure OCQ0QCQCQ0(var O0C0QCQCQ0:string;var OOC0QCQCQ0:integer);
function O00OQCQCQ0(const OO0OQCQCQ0:string):integer;
procedure OQCOQCQCQ0(const OCCOQCQCQ0:array of const);
function OO0QOQQCQ0:boolean;
protected
function OQCCOO00Q0:TCRConnectionClass;override;
function OCCCOO00Q0:OOCQCOQOQ0;override;
function O000OO00Q0:TIPVersion;override;
procedure OO00OO00Q0;override;
function OQ00OO00Q0:boolean;override;
public
procedure InitConnectionSettings;override;
function MultipleConnectionsSupported:boolean;override;
procedure SetDatabase(const OCQQOQQCQ0:string);override;
end;
TTDS7Transaction=class(TCRTransaction)
private
O0CQOQQCQ0:O0Q0O0CCQ0;
OOCQOQQCQ0:O0QC0CQCQ0;
function OQCQOQQCQ0:TMSSQLConnection;
public
constructor Create;override;
destructor Destroy;override;
procedure StartTransaction;override;
procedure Commit;override;
procedure Rollback;override;
procedure Savepoint(const OQOCOQQCQ0:string);override;
procedure RollbackToSavepoint(const OQQCOQQCQ0:string);override;
procedure Reset;override;
property TransactionContext:O0QC0CQCQ0 read OOCQOQQCQ0 write OOCQOQQCQ0;
end;
TTDS7Command=class(TTDSCommand)
private
procedure OOCCOQQCQ0(OQCCOQQCQ0:Integer;OCCCOQQCQ0:OQQCC0COQ0);
procedure O00OOQQCQ0(OO0OOQQCQ0:boolean;out OQ0OOQQCQ0:string);
protected
O0CQ0QQCQ0:string;
OOCQ0QQCQ0:string;
OQCQ0QQCQ0:integer;
OCCQ0QQCQ0:boolean;
O00C0QQCQ0:boolean;
OO0C0QQCQ0:string;
OQ0C0QQCQ0:string;
OC0C0QQCQ0:integer;
O0OC0QQCQ0:TMSCursorType;
OOOC0QQCQ0:integer;
OQOC0QQCQ0:boolean;
procedure OCOC0QQCQ0;
procedure OCQC0QQCQ0;
procedure O0CC0QQCQ0(OOCC0QQCQ0,OQCC0QQCQ0:Integer);
function OCCC0QQCQ0(O0000QQCQ0:Integer;var OO000QQCQ0,OQ000QQCQ0:Integer):Integer;
procedure OC000QQCQ0(const O0O00QQCQ0:string);
procedure OOO00QQCQ0(const OQO00QQCQ0:string);
procedure OCO00QQCQ0;
procedure OOQ00QQCQ0;
procedure OCOO0O00Q0;override;
procedure OQCO0O00Q0;override;
procedure O0QO0O00Q0;override;
procedure OQQO0O00Q0(OQOO0QQCQ0:boolean);override;
function O0CO0O00Q0:integer;override;
function OOCO0O00Q0:integer;override;
class function InternalGetBatchSQL(const OCCQCQQCQ0:string;O00CCQQCQ0:TParsedSQLType;
OO0CCQQCQ0:TDAParamsInfo;OQ0CCQQCQ0:integer):string;override;
public
constructor Create;override;
class function GetContextClass:O0CQCOQOQ0;override;
class function GetSQLInfoClass:TSQLInfoClass;override;
class function GetParserClass:TSQLParserClass;override;
class function GetParamDescClass:TParamDescClass;override;
{$IFNDEF LITE}
class function GetMapRulesClass:TCRMapRulesClass;override;
{$ENDIF}
procedure Close;override;
function CreateProcCall(const OC0CCQQCQ0:string;O0OCCQQCQ0:Boolean;OOOCCQQCQ0:Boolean):string;override;
function GetProp(OQQ0CQQCQ0:Integer;out OCQ0CQQCQ0:variant):Boolean;override;
function SetProp(O0C0CQQCQ0:Integer;const OOC0CQQCQ0:variant):Boolean;override;
end;
TTDS7RecordSet=class(TTDSRecordSet)
private
OCO0CO00Q0:TTDS7Command;
OQC0CQQCQ0:boolean;
OCC0CQQCQ0:boolean;
O00OCQQCQ0:TMSCursorType;
OO0OCQQCQ0:integer;
function OQ0OCQQCQ0:boolean;
{$IFNDEF LITE}
class function OC0OCQQCQ0(O0OOCQQCQ0:Word;OOOOCQQCQ0,OQOOCQQCQ0,OCOOCQQCQ0:Boolean;O0QOCQQCQ0:Integer):Word;
{$ENDIF}
protected
function OOQOCQQCQ0:TMSCursorType;
function IsServerCursor:boolean;override;
function IsStaticCursor:boolean;override;
function IsDynamicCursor:boolean;override;
function IsWideField(OQCOCQQCQ0:TFieldDesc):boolean;override;
function GetCommandClass:TSqlCommandClass;override;
procedure SetCommand(O00QQQQCQ0:TCRCommand);override;
procedure InternalOpen(OO0QQQQCQ0:Boolean=False);override;
function OQQQO000Q0:boolean;override;
function OCCQO000Q0(OQ0QQQQCQ0:integer;OC0QQQQCQ0:boolean):NativeUInt;override;
procedure InitFetchedBlock(OCQQQQQCQ0:PBlockHeader;O0CQQQQCQ0:Integer;OOCQQQQCQ0:boolean);override;
procedure ProcessNoResult(OQCQQQQCQ0:Boolean);override;
procedure O0OCO000Q0(var OCCQQQQCQ0:TSqlFieldDesc;O00CQQQCQ0:integer);override;
procedure InternalAppend(O0QCQQQCQ0:IntPtr);override;
procedure InternalDelete;override;
procedure InternalUpdate(OCCCQQQCQ0:IntPtr);override;
procedure OC0OCO00Q0;override;
public
constructor Create;override;
function GetFieldDescType:TFieldDescClass;override;
function NeedGetRecordAfterGotoBookmark:boolean;override;
function GetProp(OQQ0CQQCQ0:integer;out OCQ0CQQCQ0:variant):boolean;override;
function SetProp(O0C0CQQCQ0:integer;const OOC0CQQCQ0:variant):boolean;override;
end;
TTDSTableTypeRecordSet=class(TTDS7RecordSet)
protected
OOO0QQQCQ0:string;
procedure CreateFieldDescs;override;
procedure O0OQOOQCQ0;
function OOOQOOQCQ0:TTDS7RecordSet;
procedure InternalOpen(OO0QQQQCQ0:boolean=False);override;
procedure InternalPrepare;override;
function FetchingAccessible(OQOQOOQCQ0:boolean):boolean;override;
public
function IsFullReopen:boolean;override;
procedure ExplicitInitFields;override;
function SetProp(O0C0CQQCQ0:integer;const OOC0CQQCQ0:variant):boolean;override;
end;
{$IFNDEF LITE}
TTDS7MetaData=class(TMSSQLMetaData)
private
O0QQOOQCQ0:string;
function OOQQOOQCQ0(const OQQQOOQCQ0:string):string;
procedure OCQQOOQCQ0;
function O0CQOOQCQ0(OOCQOOQCQ0:TStrings;const OQCQOOQCQ0,OCCQOOQCQ0:string):TData;
function OCOCOOQCQ0(O0QCOOQCQ0:array of Integer):TData;
function O0C0OOQCQ0(OOC0OOQCQ0:TStrings;const OQC0OOQCQ0:string;
OCC0OOQCQ0:array of Integer):TData;
protected
procedure OQ0Q0OQCQ0;virtual;
function CreateRecordSet:TCRRecordSet;override;
function GetTables(OO0C0OQCQ0:TStrings):TData;override;
function GetColumns(OOOC0OQCQ0:TStrings):TData;override;
function GetProcedures(OC0O0OQCQ0:TStrings):TData;override;
function GetProcedureParameters(OQCO0OQCQ0:TStrings):TData;override;
function GetIndexColumns(OCCQCOQCQ0:TStrings):TData;override;
function GetConstraints(OCO0COQCQ0:TStrings):TData;override;
function GetDatabases(OCC0COQCQ0:TStrings):TData;override;
property O00OCOQCQ0:string read O0QQOOQCQ0;
public
constructor Create;override;
end;
TTDS7MetaData2000=class(TTDS7MetaData)
protected
procedure OQ0Q0OQCQ0;override;
function GetTables(OO0C0OQCQ0:TStrings):TData;override;
function GetProcedures(OC0O0OQCQ0:TStrings):TData;override;
function GetProcedureParameters(OQCO0OQCQ0:TStrings):TData;override;
public
constructor Create;override;
end;
{$ENDIF}
TTDS7Loader=class(TTDSLoader)
private
OO0OCOQCQ0:boolean;
OQ0OCOQCQ0:boolean;
OC0OCOQCQ0:integer;
O0OOCOQCQ0:boolean;
OOOOCOQCQ0:boolean;
OQOOCOQCQ0:boolean;
OCOOCOQCQ0:TTDSCommand;
protected
function OC00O000Q0(O0QOCOQCQ0:TSqlFieldDesc;OOQOCOQCQ0:TParamDesc):boolean;override;
procedure OQO0O000Q0;override;
procedure OCO0O000Q0;override;
procedure FillColumn(O0COCOQCQ0:TCRLoaderColumn;OOCOCOQCQ0:TFieldDesc);override;
function OO0OO000Q0(const OQCOCOQCQ0:TParamDesc):string;override;
function OC0OO000Q0(const OCCOCOQCQ0:TParamDesc):Boolean;override;
public
function SetProp(O0C0CQQCQ0:integer;const OOC0CQQCQ0:variant):boolean;override;
function GetProp(OQQ0CQQCQ0:integer;var OCQ0CQQCQ0:variant):boolean;override;
class function GetColumnClass:TCRLoaderColumnClass;override;
procedure Prepare;override;
end;
OO0QQOQCQ0=class(TMSParamDesc)
protected
OQ0QQOQCQ0:boolean;
OC0QQOQCQ0:Cardinal;
public
property O0OQQOQCQ0:boolean read OQ0QQOQCQ0;
end;
{$IFDEF MSWINDOWS}
OOOQQOQCQ0=class
private
OQOQQOQCQ0:TStringList;
OCOQQOQCQ0:String;
O0QQQOQCQ0:Integer;
procedure OOQQQOQCQ0;
procedure OQQQQOQCQ0;
procedure O00CQOQCQ0(const OO0CQOQCQ0:string);
public
constructor Create;
destructor Destroy;override;
function OQOCQOQCQ0(const OCOCQOQCQ0:string):Boolean;
property OQQCQOQCQ0:string read OCOQQOQCQ0;
property OCQCQOQCQ0:Integer read O0QQQOQCQ0;
end;
{$ENDIF}
implementation
uses
DAConsts,CRProps,CRNumeric,CRVioTcp,CRVioUdp,
{$IFNDEF UNIDACPRO}
{$IFNDEF LITE}
{$IFDEF MSWINDOWS}MSUDT,{$ENDIF} MSDataTypeMap,
{$ENDIF}
OLEDBC,MSConsts,TdsConsts,MSProps;
{$ELSE}
{$IFDEF MSWINDOWS}MSUDTUni,{$ENDIF} MSDataTypeMapUni,
OLEDBCUni,MSConstsUni,TdsConstsUni,MSPropsUni;
{$ENDIF}
var
O0CCQOQCQ0:array[0..$FF]of Word;
OOCCQOQCQ0,OQCCQOQCQ0,OCCCQOQCQ0,
O000QOQCQ0:array[dtUnknown..dtXML]of Byte;
{$IFDEF MSWINDOWS}
OO00QOQCQ0:OOOQQOQCQ0;
{$ENDIF}
function TTDS7Connector.OQCCOO00Q0:TCRConnectionClass;
begin
Result:=TMSSQLConnection;
end;
function TTDS7Connector.OCCCOO00Q0:OOCQCOQOQ0;
begin
Result:=OCQC0CQCQ0;
end;
function TTDS7Connector.OQQ0QCQCQ0:TMSSQLConnection;
begin
Result:=TMSSQLConnection(Connection);
end;
function TTDS7Connector.O000OO00Q0:TIPVersion;
begin
Result:=OQQ0QCQCQ0.IPVersion;
end;
procedure TTDS7Connector.OQCOQCQCQ0(const OCCOQCQCQ0:array of const);
var
O00QOQQCQ0:Integer;
begin
Assert(Length(OCCOQCQCQ0)>=1);
O00QOQQCQ0:=0;
{$IFNDEF FPC}
Assert(OCCOQCQCQ0[0].VType=vtPointer);
Move(OCCOQCQCQ0[0].VPointer^,O00QOQQCQ0,3);
{$ELSE}
Move(OCCOQCQCQ0[0].VInteger,O00QOQQCQ0,3);
{$ENDIF}
OQQ0QCQCQ0.Options.LocaleIdentifier:=O00QOQQCQ0;
end;
procedure TTDS7Connector.OCQ0QCQCQ0(var O0C0QCQCQ0:string;var OOC0QCQCQ0:integer);
var
OQC0QCQCQ0:Integer;
OCC0QCQCQ0:string;
begin
OQC0QCQCQ0:=Pos(',',O0C0QCQCQ0);
if OQC0QCQCQ0=0 then
Exit;
OCC0QCQCQ0:=Copy(O0C0QCQCQ0,OQC0QCQCQ0+1,Length(O0C0QCQCQ0)-OQC0QCQCQ0);
O0C0QCQCQ0:=Copy(O0C0QCQCQ0,1,OQC0QCQCQ0-1);
if not TryStrToInt(OCC0QCQCQ0,OOC0QCQCQ0)then
OOC0QCQCQ0:=0;
end;
function TTDS7Connector.O00OQCQCQ0(const OO0OQCQCQ0:string):integer;
var
OQ0OQCQCQ0:integer;
OC0OQCQCQ0:TCRVioUdp;
O0OOQCQCQ0:TBytes;
OOOOQCQCQ0:Integer;
OQOOQCQCQ0,OCOOQCQCQ0:string;
O0QOQCQCQ0,OOQOQCQCQ0:Integer;
OQQOQCQCQ0:TStringArray;
OCQOQCQCQ0,O0COQCQCQ0:string;
OOCOQCQCQ0:boolean;
begin
{$IFNDEF VER9P}
OQQOQCQCQ0:=nil;
{$ENDIF}
Result:=0;
SetLength(O0OOQCQCQ0,8192);
if(LowerCase(OO0OQCQCQ0)='(local)')or(OO0OQCQCQ0='.')then
OQOOQCQCQ0:='localhost'
else
OQOOQCQCQ0:=OO0OQCQCQ0;
O0COQCQCQ0:=OQQ0QCQCQ0.InstanceName;
if O0COQCQCQ0='' then
O0COQCQCQ0:='MSSQLSERVER';
OC0OQCQCQ0:=TCRVioUdp.Create(OQOOQCQCQ0,DefaultSDACUdpPort,OQQ0QCQCQ0.IPVersion);
try
OC0OQCQCQ0.CreateSocket;
OC0OQCQCQ0.ReceiveTimeout:=1;
for OQ0OQCQCQ0:=0 to 15 do begin
O0OOQCQCQ0[0]:=3;
{$IFDEF LOG_PACKETS}
AddToLog(Format('UDP querying: Host %s',[OQOOQCQCQ0]));
{$ENDIF}
if OC0OQCQCQ0.Write(@O0OOQCQCQ0[0],0,1)=0 then
Break;
OOOOQCQCQ0:=OC0OQCQCQ0.ReadFromHost(@O0OOQCQCQ0[0],0,Length(O0OOQCQCQ0),OOCOQCQCQ0);
if OOOOQCQCQ0<=0 then
Exit;
if OOCOQCQCQ0 then begin
OCOOQCQCQ0:=Encoding.ASCII.GetString(Copy(O0OOQCQCQ0,3,OOOOQCQCQ0-3));
{$IFDEF LOG_PACKETS}
AddToLog(Format('UDP reply: Host %s instance %s',[OQOOQCQCQ0,OCOOQCQCQ0]));
{$ENDIF}
O0QOQCQCQ0:=Pos('ServerName',OCOOQCQCQ0);
OOQOQCQCQ0:=0;
if O0QOQCQCQ0=0 then
Continue;
while True do
try
OOQOQCQCQ0:=PosEx('ServerName',OCOOQCQCQ0,O0QOQCQCQ0+1);
if OOQOQCQCQ0=0 then
if O0QOQCQCQ0<Length(OCOOQCQCQ0)then
OOQOQCQCQ0:=Length(OCOOQCQCQ0)
else
Break;
OCQOQCQCQ0:=Copy(OCOOQCQCQ0,O0QOQCQCQ0,OOQOQCQCQ0-O0QOQCQCQ0);
OQQOQCQCQ0:=SplitString(OCQOQCQCQ0,';');
if(Length(OQQOQCQCQ0)>=10)and(UpperCase(OQQOQCQCQ0[8])='TCP')and(UpperCase(O0COQCQCQ0)=UpperCase(OQQOQCQCQ0[3]))then begin
Result:=StrToInt(OQQOQCQCQ0[9]);
Exit;
end;
finally
O0QOQCQCQ0:=OOQOQCQCQ0;
end;
Exit;
end;
end;
finally
OC0OQCQCQ0.Free;
end;
end;
procedure TTDS7Connector.InitConnectionSettings;
{$IFDEF MSWINDOWS}
function OQ0QOQQCQ0:string;
var
OC0QOQQCQ0:DWord;
begin
OC0QOQQCQ0:=1024;
SetLength(Result,OC0QOQQCQ0);
if GetUserName(PChar(Result),OC0QOQQCQ0)then
SetLength(Result,OC0QOQQCQ0-1)
else
RaiseLastOSError;
end;
{$ENDIF}
var
O0OQOQQCQ0,OOOQOQQCQ0:string;
OQOQOQQCQ0:integer;
OCOQOQQCQ0,O0QQOQQCQ0,OOQQOQQCQ0:string;
OQQQOQQCQ0:integer;
begin
O0QQOQQCQ0:=Connection.GetUsername;
OOQQOQQCQ0:=Connection.GetPassword;
OCOQOQQCQ0:=GetEnvironmentVariable('USERDOMAIN');
if OQQ0QCQCQ0.Options.Authentication=auWindows then begin
{$IFDEF MSWINDOWS}
O0QQOQQCQ0:=OQ0QOQQCQ0;
OOQQOQQCQ0:='';
{$ELSE}
raise Exception.Create(SWindowsAuthenticationNotSupported);
{$ENDIF}
OQQQOQQCQ0:=Pos('\',O0QQOQQCQ0);
if OQQQOQQCQ0>0 then begin
OCOQOQQCQ0:=Copy(O0QQOQQCQ0,1,OQQQOQQCQ0-1);
O0QQOQQCQ0:=Copy(O0QQOQQCQ0,OQQQOQQCQ0+1,Length(O0QQOQQCQ0)-OQQQOQQCQ0);
end;
end;
{$IFDEF MSWINDOWS}
if OO00QOQCQ0.OQOCQOQCQ0(OQQ0QCQCQ0.GetServer)then begin
OQQ0QCQCQ0.SetServer(OO00QOQCQ0.OQQCQOQCQ0);
OQQ0QCQCQ0.Port:=OO00QOQCQ0.OCQCQOQCQ0;
end;
{$ENDIF}
O0OQOQQCQ0:=OQQ0QCQCQ0.Host;
OQOQOQQCQ0:=OQQ0QCQCQ0.Port;
OOOQOQQCQ0:=OQQ0QCQCQ0.InstanceName;
O0QOOO00Q0(O0OQOQQCQ0,OQOQOQQCQ0);
OCQ0QCQCQ0(OOOQOQQCQ0,OQOQOQQCQ0);
if((OQOQOQQCQ0=0)or(OQOQOQQCQ0=DefaultSDACPort))and(OOOQOQQCQ0<>'')then
OQOQOQQCQ0:=O00OQCQCQ0(O0OQOQQCQ0);
if OQOQOQQCQ0=0 then
OQOQOQQCQ0:=DefaultSDACPort;
if(LowerCase(O0OQOQQCQ0)='(local)')or(O0OQOQQCQ0='.')then
O0OQOQQCQ0:='localhost';
OOCCOO00Q0.OCCO0OQOQ0:=O0QQOQQCQ0;
OOCCOO00Q0.O00QCOQOQ0:=OOQQOQQCQ0;
OOCCOO00Q0.OO0QCOQOQ0:=OQQ0QCQCQ0.Options.ApplicationName;
OOCCOO00Q0.OQ0QCOQOQ0:=OOOQOQQCQ0;
OOCCOO00Q0.OC0QCOQOQ0:=O0OQOQQCQ0;
OOCCOO00Q0.O0OQCOQOQ0:='';
OOCCOO00Q0.OOOQCOQOQ0:=Connection.Database;
OOCCOO00Q0.OQOQCOQOQ0:=OQQ0QCQCQ0.Options.Authentication=auWindows;
OOCCOO00Q0.OCOQCOQOQ0:=OCOQOQQCQ0;
OOCCOO00Q0.O0QQCOQOQ0:=OQOQOQQCQ0;
OOCCOO00Q0.OOQQCOQOQ0:=OQQ0QCQCQ0.Options.TrustServerCertificate;
OOCCOO00Q0.OQQQCOQOQ0:=OQQ0QCQCQ0.Options.MultipleActiveResultSets;
OOCCOO00Q0.OCQQCOQOQ0:=OQQ0QCQCQ0.Options.ApplicationIntent=aiReadOnly;
end;
procedure TTDS7Connector.OO00OO00Q0;
begin
inherited;
if OQQ0QCQCQ0.Options.PacketSize>16384 then
O0CCOO00Q0.OCOQ0QQOQ0:=16384
else
O0CCOO00Q0.OCOQ0QQOQ0:=OQQ0QCQCQ0.Options.PacketSize;
O0CCOO00Q0.O0QOOQQOQ0:=OQCOQCQCQ0;
O0CCOO00Q0.OQ0Q0QQOQ0:=OQQ0QCQCQ0.Options.ConnectionTimeout;
OCQC0CQCQ0(O0CCOO00Q0).OCQCQCQCQ0:='ODBC';
OCQC0CQCQ0(O0CCOO00Q0).OOCCQCQCQ0:=OQQ0QCQCQ0.UuidWithBraces;
end;
function TTDS7Connector.OQ00OO00Q0:boolean;
begin
Result:=OQQ0QCQCQ0.Options.Encrypt;
end;
function TTDS7Connector.MultipleConnectionsSupported:boolean;
begin
Result:=OQQ0QCQCQ0.Options.MultipleConnections;
end;
procedure TTDS7Connector.SetDatabase(const OCQQOQQCQ0:string);
begin
OOCCOO00Q0.OOOQCOQOQ0:=OCQQOQQCQ0;
if O0CCOO00Q0.OO0Q0QQOQ0=nil then
Exit;
if OQQ0QCQCQ0.IsSQLAzureEdition then begin
Disconnect;
Connect;
OQQ0QCQCQ0.InitConnection;
end
else
OQQ0QCQCQ0.ExecuteSQL('USE '+OCQQOQQCQ0);
end;
function TTDS7Connector.OO0QOQQCQ0:boolean;
begin
Result:=FServerMajorVersion>=9;
end;
constructor TTDS7Transaction.Create;
begin
inherited;
O0CQOQQCQ0:=O0Q0O0CCQ0.Create(nil);
OOCQOQQCQ0:=O0QC0CQCQ0.Create;
end;
destructor TTDS7Transaction.Destroy;
begin
O0CQOQQCQ0.Free;
OOCQOQQCQ0.Free;
inherited;
end;
function TTDS7Transaction.OQCQOQQCQ0:TMSSQLConnection;
var
OCCQOQQCQ0:integer;
begin
if FConnections.Count=0 then
raise Exception.Create(SNoConnectionsInTransaction);
if FConnections.Count>1 then
raise Exception.Create(SMultiConnectionsInTransaction);
for OCCQOQQCQ0:=0 to FConnections.Count-1 do
if not FConnections[OCCQOQQCQ0].GetConnected then
raise Exception.Create(SConnectionInTransactionNotActive);
Result:=TMSSQLConnection(FConnections[0]);
end;
procedure TTDS7Transaction.StartTransaction;
var
O00COQQCQ0:TMSSQLConnection;
OO0COQQCQ0:OCQC0CQCQ0;
begin
O00COQQCQ0:=OQCQOQQCQ0;
OO0COQQCQ0:=OCQC0CQCQ0((O00COQQCQ0.GetConnector as TTDS7Connector).Protocol);
OO0COQQCQ0.O0CCQCQCQ0:=OOCQOQQCQ0;
if OO0COQQCQ0.O0QQ0QQOQ0<O0Q0CCCOQ0 then begin
O00COQQCQ0.SetIsolationLevel(FIsolationLevel);
O00COQQCQ0.ExecuteSQL('BEGIN TRANSACTION');
end
else
O0CQOQQCQ0.OOCQ0CQCQ0(OO0COQQCQ0,OQQ0OQCCQ0,FIsolationLevel,'',nil);
FActive:=True;
FNativeTransaction:=True;
end;
procedure TTDS7Transaction.Commit;
var
OQ0COQQCQ0:TMSSQLConnection;
OC0COQQCQ0:OCQC0CQCQ0;
begin
if OOCQOQQCQ0.OOQC0CQCQ0=0 then begin
FActive:=False;
Exit;
end;
OQ0COQQCQ0:=OQCQOQQCQ0;
OC0COQQCQ0:=OCQC0CQCQ0(TTDS7Connector(OQ0COQQCQ0.GetConnector).Protocol);
if OC0COQQCQ0.O0QQ0QQOQ0<O0Q0CCCOQ0 then
OQ0COQQCQ0.ExecuteSQL('COMMIT')
else
O0CQOQQCQ0.OOCQ0CQCQ0(OC0COQQCQ0,O0C0OQCCQ0,ilCustom,'',nil);
FActive:=False;
end;
procedure TTDS7Transaction.Rollback;
var
O0OCOQQCQ0:TMSSQLConnection;
OOOCOQQCQ0:OCQC0CQCQ0;
begin
if OOCQOQQCQ0.OOQC0CQCQ0=0 then begin
FActive:=False;
Exit;
end;
O0OCOQQCQ0:=OQCQOQQCQ0;
OOOCOQQCQ0:=OCQC0CQCQ0(TTDS7Connector(O0OCOQQCQ0.GetConnector).Protocol);
if OOOCOQQCQ0.O0QQ0QQOQ0<O0Q0CCCOQ0 then
O0OCOQQCQ0.ExecuteSQL('ROLLBACK')
else
O0CQOQQCQ0.OOCQ0CQCQ0(OOOCOQQCQ0,OOC0OQCCQ0,FIsolationLevel,'',nil);
FActive:=False;
end;
procedure TTDS7Transaction.RollbackToSavepoint(const OQQCOQQCQ0:string);
var
OCQCOQQCQ0:TMSSQLConnection;
O0CCOQQCQ0:OCQC0CQCQ0;
begin
OCQCOQQCQ0:=OQCQOQQCQ0;
O0CCOQQCQ0:=OCQC0CQCQ0(TTDS7Connector(OCQCOQQCQ0.GetConnector).Protocol);
if O0CCOQQCQ0.O0QQ0QQOQ0<O0Q0CCCOQ0 then
OCQCOQQCQ0.ExecuteSQL('ROLLBACK TRANSACTION '+OQQCOQQCQ0)
else
O0CQOQQCQ0.OOCQ0CQCQ0(O0CCOQQCQ0,OOC0OQCCQ0,ilCustom,OQQCOQQCQ0,nil);
end;
procedure TTDS7Transaction.Reset;
begin
inherited;
OOCQOQQCQ0.OOQC0CQCQ0:=0;
OOCQOQQCQ0.OQQC0CQCQ0:=0;
end;
procedure TTDS7Transaction.Savepoint(const OQOCOQQCQ0:string);
var
OCOCOQQCQ0:TMSSQLConnection;
O0QCOQQCQ0:OCQC0CQCQ0;
OOQCOQQCQ0:string;
begin
OCOCOQQCQ0:=OQCQOQQCQ0;
O0QCOQQCQ0:=OCQC0CQCQ0(TTDS7Connector(OCOCOQQCQ0.GetConnector).Protocol);
if O0QCOQQCQ0.O0QQ0QQOQ0<O0Q0CCCOQ0 then begin
if OCOCOQQCQ0.ServerMajorVer<=8 then
OOQCOQQCQ0:='IF (@@TRANCOUNT = 0) SELECT 1 FROM SYSOBJECTS WHERE 0=1; '
else
OOQCOQQCQ0:='';
OOQCOQQCQ0:=OOQCOQQCQ0+'SAVE TRANSACTION '+OQOCOQQCQ0;
OCOCOQQCQ0.ExecuteSQL(OOQCOQQCQ0);
end
else
O0CQOQQCQ0.OOCQ0CQCQ0(O0QCOQQCQ0,OQC0OQCCQ0,ilCustom,OQOCOQQCQ0,nil);
end;
constructor TTDS7Command.Create;
begin
inherited;
OCCQ0QQCQ0:=False;
end;
class function TTDS7Command.GetContextClass:O0CQCOQOQ0;
begin
Result:=O0Q0O0CCQ0;
end;
class function TTDS7Command.GetSQLInfoClass:TSQLInfoClass;
begin
Result:=TMSSQLInfo;
end;
class function TTDS7Command.GetParamDescClass:TParamDescClass;
begin
Result:=OO0QQOQCQ0;
end;
class function TTDS7Command.GetParserClass:TSQLParserClass;
begin
Result:=TMSParser;
end;
{$IFNDEF LITE}
class function TTDS7Command.GetMapRulesClass:TCRMapRulesClass;
begin
Result:=TMSMapRules;
end;
{$ENDIF}
procedure TTDS7Command.OOCCOQQCQ0(OQCCOQQCQ0:Integer;OCCCOQQCQ0:OQQCC0COQ0);
var
O000OQQCQ0:OO0QQOQCQ0;
OO00OQQCQ0:TTDS7RecordSet;
OQ00OQQCQ0:OCQC0CQCQ0;
OC00OQQCQ0:IntPtr;
O0O0OQQCQ0,OOO0OQQCQ0,OQO0OQQCQ0:string;
OCO0OQQCQ0:Integer;
O0Q0OQQCQ0:OOOCQCQOQ0;
OOQ0OQQCQ0:OQOQQCQOQ0;
OQQ0OQQCQ0:O00CCQCOQ0;
OCQ0OQQCQ0:TMSFieldDesc;
O0C0OQQCQ0:Word;
OOC0OQQCQ0:Variant;
OQC0OQQCQ0:PItemHeader;
OCC0OQQCQ0:O00CQQCOQ0;
begin
O000OQQCQ0:=OO0QQOQCQ0(Params[OQCCOQQCQ0]);
Assert(IsClass(O000OQQCQ0.GetObject,TMSSQLTableObject));
OO00OQQCQ0:=TTDSTableTypeRecordSet(TMSSQLTableObject(O000OQQCQ0.GetObject).RecordSet).OOOQOOQCQ0;
OQ00OQQCQ0:=OCQC0CQCQ0(GetProtocol);
MSSQLInfo.SplitObjectName(TMSSQLTableObject(O000OQQCQ0.GetObject).TableTypeName,O0O0OQQCQ0,OOO0OQQCQ0,OQO0OQQCQ0);
OCCCOQQCQ0.OC00C0COQ0(0);
OCCCOQQCQ0.OC00C0COQ0(Length(OOO0OQQCQ0));
OCCCOQQCQ0.OOQOC0COQ0(WideString(OOO0OQQCQ0));
OCCCOQQCQ0.OC00C0COQ0(Length(OQO0OQQCQ0));
OCCCOQQCQ0.OOQOC0COQ0(WideString(OQO0OQQCQ0));
SetLength(O0Q0OQQCQ0,OO00OQQCQ0.FFields.Count);
OCC0OQQCQ0.OO0CQQCOQ0:=$0409;
OCC0OQQCQ0.OQ0CQQCOQ0:=$0100;
OCC0OQQCQ0.OC0CQQCOQ0:=$68;
OCCCOQQCQ0.OCO0C0COQ0(OO00OQQCQ0.FFields.Count);
for OCO0OQQCQ0:=0 to OO00OQQCQ0.FFields.Count-1 do begin
OCQ0OQQCQ0:=TMSFieldDesc(OO00OQQCQ0.FFields[OCO0OQQCQ0]);
OOQ0OQQCQ0:=@O0Q0OQQCQ0[OCO0OQQCQ0];
OOQ0OQQCQ0.O0QQQCQOQ0:=OCQ0OQQCQ0.Name;
if(OQ00OQQCQ0.O0QQ0QQOQ0>=OOQ0CCCOQ0)and not(OCQ0OQQCQ0.DataType in[dtMemo,dtWideMemo,dtBlob])then
OOQ0OQQCQ0.O00CQCQOQ0:=OCCCQOQCQ0[OCQ0OQQCQ0.DataType]
else if(OQ00OQQCQ0.O0QQ0QQOQ0>=O0Q0CCCOQ0)and not(OCQ0OQQCQ0.DataType in[dtMemo,dtWideMemo,dtBlob])then
OOQ0OQQCQ0.O00CQCQOQ0:=OQCCQOQCQ0[OCQ0OQQCQ0.DataType]
else
OOQ0OQQCQ0.O00CQCQOQ0:=OOCCQOQCQ0[OCQ0OQQCQ0.DataType];
if OOQ0OQQCQ0.O00CQCQOQ0=0 then
raise Exception.CreateFmt('Unknown DataType %d',[OCQ0OQQCQ0.DataType]);
OOQ0OQQCQ0.OO0CQCQOQ0:=O000QOQCQ0[OCQ0OQQCQ0.DataType];
OQQ0OQQCQ0:=@OO0Q0OCCQ0[OOQ0OQQCQ0.O00CQCQOQ0];
Assert(OQQ0OQQCQ0.OQ0CCQCOQ0<>'');
if OCQ0OQQCQ0.Required then
O0C0OQQCQ0:=4
else
O0C0OQQCQ0:=$8005;
O0Q0O0CCQ0(OQCQ0O00Q0).OO0Q0CQCQ0(OCQ0OQQCQ0.IsTimestamp,O0C0OQQCQ0,OCQ0OQQCQ0.DataType,OOQ0OQQCQ0.O00CQCQOQ0,OQQ0OQQCQ0,OCC0OQQCQ0,'',OCQ0OQQCQ0.Length,OCQ0OQQCQ0.Scale,OCQ0OQQCQ0.Size);
end;
OCCCOQQCQ0.OC00C0COQ0(O0OOCQCCQ0);
OC00OQQCQ0:=nil;
OO00OQQCQ0.AllocRecBuf(OC00OQQCQ0);
OQC0OQQCQ0:=OO00OQQCQ0.CurrentItem;
try
OO00OQQCQ0.SetToBegin;
while True do begin
OO00OQQCQ0.GetNextRecord(OC00OQQCQ0);
if OO00OQQCQ0.Eof then
Break;
OCCCOQQCQ0.OC00C0COQ0(OC0OCQCCQ0);
for OCO0OQQCQ0:=0 to OO00OQQCQ0.FFields.Count-1 do begin
OCQ0OQQCQ0:=TMSFieldDesc(OO00OQQCQ0.FFields[OCO0OQQCQ0]);
OO00OQQCQ0.GetFieldAsVariant(OCQ0OQQCQ0,OC00OQQCQ0,OOC0OQQCQ0);
OQQ0OQQCQ0:=@OO0Q0OCCQ0[O0Q0OQQCQ0[OCO0OQQCQ0].O00CQCQOQ0];
Assert(OQQ0OQQCQ0.OQ0CCQCOQ0<>'');
case OQQ0OQQCQ0.OOOCCQCOQ0 of
O0OQ0QCOQ0:
O0Q0O0CCQ0(OQCQ0O00Q0).OQCCOCQCQ0(O0Q0OQQCQ0[OCO0OQQCQ0].O00CQCQOQ0,O0Q0OQQCQ0[OCO0OQQCQ0].OO0CQCQOQ0,O0Q0OQQCQ0[OCO0OQQCQ0].OOCQQCQOQ0,OOC0OQQCQ0);
OOOQ0QCOQ0:
O0Q0O0CCQ0(OQCQ0O00Q0).OOOOOCQCQ0(O0Q0OQQCQ0[OCO0OQQCQ0].O00CQCQOQ0,False,OOC0OQQCQ0);
OQOQ0QCOQ0:
O0Q0O0CCQ0(OQCQ0O00Q0).O0COOCQCQ0(O0Q0OQQCQ0[OCO0OQQCQ0].O00CQCQOQ0,False,OOC0OQQCQ0);
end;
end;
end;
finally
OO00OQQCQ0.FreeRecBuf(OC00OQQCQ0);
OO00OQQCQ0.CurrentItem:=OQC0OQQCQ0;
end;
OCCCOQQCQ0.OC00C0COQ0(O0OOCQCCQ0);
end;
procedure TTDS7Command.OQCO0O00Q0;
var
OQQ00QQCQ0:TTDS7Command;
OCQ00QQCQ0:OO0QQOQCQ0;
O0C00QQCQ0,OOC00QQCQ0,OQC00QQCQ0,
OCC00QQCQ0,
O00O0QQCQ0:Integer;
OO0O0QQCQ0:Word;
begin
inherited;
OQCQ0O00Q0.OCQ00OQOQ0:=Component;
OQCQ0O00Q0.O0C00OQOQ0:=GetParserClass;
OQCQ0O00Q0.OQC00OQOQ0:=SQL;
OQCQ0O00Q0.OQOO0OQOQ0:=FNonBlocking;
OQCQ0O00Q0.OCOO0OQOQ0:=FRequestResultSet;
OQCQ0O00Q0.OQQ00OQOQ0:=TMSSQLConnection(FConnection).Options.AutoTranslate;
OQCQ0O00Q0.OOC00OQOQ0.OC0Q0QQOQ0:=FCommandTimeout;
O0Q0O0CCQ0(OQCQ0O00Q0).O0OC0CQCQ0:=O00C0QQCQ0 and not OCCQ0QQCQ0;
if O0Q0O0CCQ0(OQCQ0O00Q0).O0OC0CQCQ0 then begin
O0Q0O0CCQ0(OQCQ0O00Q0).OOOC0CQCQ0:=OO0C0QQCQ0;
O0Q0O0CCQ0(OQCQ0O00Q0).OQOC0CQCQ0:=Format('service=%s',[OQ0C0QQCQ0]);
O0Q0O0CCQ0(OQCQ0O00Q0).OCOC0CQCQ0:=OC0C0QQCQ0;
end;
OQQ00QQCQ0:=TTDS7Command(GetBatchOwner);
if OQQ00QQCQ0=nil then begin
OCC00QQCQ0:=0;
O00O0QQCQ0:=FParams.Count
end
else begin
OCC00QQCQ0:=OQQ00QQCQ0.FParamsInfo.Count;
O00O0QQCQ0:=OCC00QQCQ0*FBatchIters;
end;
SetLength(OQCQ0O00Q0.OC00QQQOQ0,O00O0QQCQ0);
for O0C00QQCQ0:=0 to O00O0QQCQ0-1 do begin
if OQQ00QQCQ0=nil then begin
OOC00QQCQ0:=0;
if(ParamsInfo.Count>0)and(ParamsInfo.Items[O0C00QQCQ0].ParamRef<>nil)then begin
OCQ00QQCQ0:=OO0QQOQCQ0(ParamsInfo.Items[O0C00QQCQ0].ParamRef);
OQC00QQCQ0:=FParams.IndexOf(OCQ00QQCQ0);
end
else begin
OQC00QQCQ0:=O0C00QQCQ0;
OCQ00QQCQ0:=OO0QQOQCQ0(FParams[OQC00QQCQ0]);
end;
end
else begin
OQC00QQCQ0:=O0C00QQCQ0 mod OCC00QQCQ0;
OOC00QQCQ0:=FBatchOffset+O0C00QQCQ0 div OCC00QQCQ0;
OCQ00QQCQ0:=OO0QQOQCQ0(OQQ00QQCQ0.FParamsInfo[OQC00QQCQ0].ParamRef);
end;
OQCQ0O00Q0.OC00QQQOQ0[O0C00QQCQ0].OOQQQCQOQ0:=OQC00QQCQ0;
OQCQ0O00Q0.OC00QQQOQ0[O0C00QQCQ0].OQQQQCQOQ0:=OOC00QQCQ0;
OQCQ0O00Q0.OC00QQQOQ0[O0C00QQCQ0].O0QQQCQOQ0:=OCQ00QQCQ0.GetName;
OQCQ0O00Q0.OC00QQQOQ0[O0C00QQCQ0].OCQQQCQOQ0:=OCQ00QQCQ0.GetParamType;
OQCQ0O00Q0.OC00QQQOQ0[O0C00QQCQ0].OQCQQCQOQ0:=OCQ00QQCQ0.GetIsBound;
OQCQ0O00Q0.OC00QQQOQ0[O0C00QQCQ0].O0CQQCQOQ0:=OCQ00QQCQ0.GetSize;
if not FUseDescribeParams and(OCQ00QQCQ0.GetDataType in[dtSQLTimeStamp,dtSQLTimeStampOffset])then
OQCQ0O00Q0.OC00QQQOQ0[O0C00QQCQ0].OOCQQCQOQ0:=3
else
OQCQ0O00Q0.OC00QQQOQ0[O0C00QQCQ0].OOCQQCQOQ0:=OCQ00QQCQ0.GetScale;
OQCQ0O00Q0.OC00QQQOQ0[O0C00QQCQ0].OCCQQCQOQ0:=OCQ00QQCQ0.O0OQQOQCQ0;
if GetProtocol.O0QQ0QQOQ0>=OOQ0CCCOQ0 then begin
if OCQ00QQCQ0.GetDataType=dtDateTime then begin
OQCQ0O00Q0.OC00QQQOQ0[O0C00QQCQ0].O00CQCQOQ0:=OCCCQOQCQ0[dtSQLTimeStamp];
OQCQ0O00Q0.OC00QQQOQ0[O0C00QQCQ0].OOCQQCQOQ0:=7;
end
else
OQCQ0O00Q0.OC00QQQOQ0[O0C00QQCQ0].O00CQCQOQ0:=OCCCQOQCQ0[OCQ00QQCQ0.GetDataType];
end
else if GetProtocol.O0QQ0QQOQ0>=O0Q0CCCOQ0 then
OQCQ0O00Q0.OC00QQQOQ0[O0C00QQCQ0].O00CQCQOQ0:=OQCCQOQCQ0[OCQ00QQCQ0.GetDataType]
else
OQCQ0O00Q0.OC00QQQOQ0[O0C00QQCQ0].O00CQCQOQ0:=OOCCQOQCQ0[OCQ00QQCQ0.GetDataType];
OO0O0QQCQ0:=OCQ00QQCQ0.GetDataType;
OQCQ0O00Q0.OC00QQQOQ0[O0C00QQCQ0].OO0CQCQOQ0:=O000QOQCQ0[OO0O0QQCQ0];
if(OQCQ0O00Q0.OC00QQQOQ0[O0C00QQCQ0].O00CQCQOQ0=O0QQOQCOQ0)then
OQCQ0O00Q0.OC00QQQOQ0[O0C00QQCQ0].OO0CQCQOQ0:=OCQ00QQCQ0.OC0QQOQCQ0;
if OCQ00QQCQ0.GetDataType=dtTable then
if OQQ00QQCQ0=nil then
OQCQ0O00Q0.OC00QQQOQ0[O0C00QQCQ0].O0OCQCQOQ0:=OOCCOQQCQ0
else
OQCQ0O00Q0.OC00QQQOQ0[O0C00QQCQ0].O0OCQCQOQ0:=OQQ00QQCQ0.OOCCOQQCQ0;
end;
if OQQ00QQCQ0=nil then begin
OQCQ0O00Q0.OQQO0OQOQ0:=OOOC0O00Q0;
OQCQ0O00Q0.OCQO0OQOQ0:=OOQC0O00Q0;
OQCQ0O00Q0.O0CO0OQOQ0:=OOCC0O00Q0;
OQCQ0O00Q0.OOCO0OQOQ0:=O0000O00Q0;
end
else begin
OQCQ0O00Q0.OQQO0OQOQ0:=OQQ00QQCQ0.OOOC0O00Q0;
OQCQ0O00Q0.OCQO0OQOQ0:=OQQ00QQCQ0.OOQC0O00Q0;
OQCQ0O00Q0.O0CO0OQOQ0:=OQQ00QQCQ0.OOCC0O00Q0;
OQCQ0O00Q0.OOCO0OQOQ0:=OQQ00QQCQ0.O0000O00Q0;
end;
end;
procedure TTDS7Command.OCOC0QQCQ0;
const
O0QC0QQCQ0:array[ctDefaultResultSet..ctBaseTable]of integer=(
OQ0C0QCCQ0,
OQOC0QCCQ0 or OCQC0QCCQ0 or OCCC0QCCQ0,
OC0C0QCCQ0 or OCQC0QCCQ0 or O0CC0QCCQ0,
O0OC0QCCQ0 or OCQC0QCCQ0 or O0CC0QCCQ0 or OOCC0QCCQ0,
O0OC0QCCQ0 or OCQC0QCCQ0 or O0CC0QCCQ0 or OOCC0QCCQ0
);
OOQC0QQCQ0:array[ctDefaultResultSet..ctBaseTable]of integer=(
0,
OC0C0QCCQ0 or OCO00QCCQ0 or O0Q00QCCQ0,
OC000QCCQ0 or OQO00QCCQ0 or OCO00QCCQ0 or OQQ00QCCQ0,
OC000QCCQ0 or OCO00QCCQ0 or OQQ00QCCQ0,
OC000QCCQ0 or OCO00QCCQ0 or OQQ00QCCQ0
);
var
OQQC0QQCQ0:integer;
begin
try
OC000O00Q0(0,'RETURN_VALUE',pdResult,dtInteger,Unassigned);
OC000O00Q0(1,'CursorHandle',pdOutput,dtInteger,Unassigned);
OC000O00Q0(2,'Statement',pdInput,dtWideString,FSQL);
OC000O00Q0(3,'scrollopt',pdOutput,dtInteger,O0QC0QQCQ0[O0OC0QQCQ0]);
OC000O00Q0(4,'ccopt',pdOutput,dtInteger,OOQC0QQCQ0[O0OC0QQCQ0]);
OC000O00Q0(5,'rowcount',pdOutput,dtInteger,Unassigned);
OQCO0O00Q0;
{$IFDEF LOG_PACKETS}
AddToLog(Format('TDS7Command.InternalOpenCursor: TDS7Command %p, Protocol %p, CmdContext %p',[Pointer(Self),Pointer(GetProtocol),Pointer(OQCQ0O00Q0)]));
{$ENDIF}
if O0Q0O0CCQ0(OQCQ0O00Q0).OQQCOCQCQ0(OCCOOQCCQ0,OQCQ0QCCQ0)=0 then begin
OQOC0QQCQ0:=True;
OOOC0QQCQ0:=Params.FindParam('CursorHandle').Value;
OQQC0QQCQ0:=Params.FindParam('scrollopt').Value;
if(OQQC0QQCQ0 and OC0C0QCCQ0)<>0 then
O0OC0QQCQ0:=ctKeyset
else
if(OQQC0QQCQ0 and O0OC0QCCQ0)<>0 then
O0OC0QQCQ0:=ctDynamic
else
if(OQQC0QQCQ0 and OQOC0QCCQ0)<>0 then
O0OC0QQCQ0:=ctStatic
else
raise Exception.CreateFmt('Unknown cursor type %.2X',[OQQC0QQCQ0]);
OQCQ0O00Q0.OO0O0OQOQ0:={$IFDEF FPC}Integer{$ENDIF}(Params.FindParam('rowcount').Value);
end;
finally
OQQ00O00Q0(0,6);
end;
end;
procedure TTDS7Command.OCQC0QQCQ0;
begin
try
OC000O00Q0(0,'RETURN_VALUE',pdResult,dtInteger,Unassigned);
OC000O00Q0(1,'CursorHandle',pdInput,dtInteger,OOOC0QQCQ0);
OQCO0O00Q0;
{$IFDEF LOG_PACKETS}
AddToLog(Format('TDS7Command.InternalCloseCursor: TDS7Command %p, Protocol %p, CmdContext %p',[Pointer(Self),Pointer(GetProtocol),Pointer(OQCQ0O00Q0)]));
{$ENDIF}
O0Q0O0CCQ0(OQCQ0O00Q0).OQQCOCQCQ0(OQOQ0QCCQ0,OQCQ0QCCQ0);
OQOC0QQCQ0:=False;
finally
OQQ00O00Q0(0,2);
end;
end;
procedure TTDS7Command.O0CC0QQCQ0(OOCC0QQCQ0,OQCC0QQCQ0:Integer);
begin
try
OC000O00Q0(0,'RETURN_VALUE',pdResult,dtInteger,Unassigned);
OC000O00Q0(1,'CursorHandle',pdInput,dtInteger,OOOC0QQCQ0);
OC000O00Q0(2,'Code',pdInput,dtInteger,OOCC0QQCQ0);
OC000O00Q0(3,'Value',pdInput,dtInteger,OQCC0QQCQ0);
OQCO0O00Q0;
{$IFDEF LOG_PACKETS}
AddToLog(Format('TDS7Command.InternalCursorSetOption: TDS7Command %p, Protocol %p, CmdContext %p',[Pointer(Self),Pointer(GetProtocol),Pointer(OQCQ0O00Q0)]));
{$ENDIF}
O0Q0O0CCQ0(OQCQ0O00Q0).OQQCOCQCQ0(OOOQ0QCCQ0,OQCQ0QCCQ0);
finally
OQQ00O00Q0(0,4);
end;
end;
function TTDS7Command.OCCC0QQCQ0(O0000QQCQ0:Integer;var OO000QQCQ0,OQ000QQCQ0:Integer):Integer;
begin
try
OC000O00Q0(0,'RETURN_VALUE',pdResult,dtInteger,Unassigned);
OC000O00Q0(1,'CursorHandle',pdInput,dtInteger,OOOC0QQCQ0);
OC000O00Q0(2,'FetchType',pdInput,dtInteger,O0000QQCQ0);
if(O0000QQCQ0 and OC0O0QCCQ0)<>0 then
OC000O00Q0(3,'RowNum',pdInputOutput,dtInteger,OO000QQCQ0)
else
OC000O00Q0(3,'RowNum',pdInput,dtInteger,OO000QQCQ0);
if(O0000QQCQ0 and OC0O0QCCQ0)<>0 then
OC000O00Q0(4,'NRows',pdInputOutput,dtInteger,OQ000QQCQ0)
else
OC000O00Q0(4,'NRows',pdInput,dtInteger,OQ000QQCQ0);
OQCO0O00Q0;
{$IFDEF LOG_PACKETS}
AddToLog(Format('TDS7Command.FetchCursor: TDS7Command %p, Protocol %p, CmdContext %p',[Pointer(Self),Pointer(GetProtocol),Pointer(OQCQ0O00Q0)]));
{$ENDIF}
Result:=O0Q0O0CCQ0(OQCQ0O00Q0).OQQCOCQCQ0(O0OQ0QCCQ0,O00C0QCCQ0);
if(Result=0)and((O0000QQCQ0 and OC0O0QCCQ0)<>0)then begin
OO000QQCQ0:=Params.FindParam('RowNum').Value;
OQ000QQCQ0:=Params.FindParam('NRows').Value;
end;
if Result=OQQOOQCCQ0 then
raise Exception.Create(OOCQ0QCCQ0[O0OQ0QCCQ0]+' exception '+OOCOOQCCQ0[Result]);
finally
OQQ00O00Q0(0,5);
end;
end;
procedure TTDS7Command.OCO00QQCQ0;
var
O0Q00QQCQ0:Integer;
begin
try
OC000O00Q0(0,'RETURN_VALUE',pdResult,dtInteger,Unassigned);
OC000O00Q0(1,'CursorHandle',pdInput,dtInteger,OOOC0QQCQ0);
OC000O00Q0(2,'optype',pdInput,dtInteger,OOCO0QCCQ0 or OOQO0QCCQ0);
OC000O00Q0(3,'RowNum',pdInput,dtInteger,1);
OQCO0O00Q0;
{$IFDEF LOG_PACKETS}
AddToLog(Format('TDS7Command.DeleteCursor: TDS7Command %p, Protocol %p, CmdContext %p',[Pointer(Self),Pointer(GetProtocol),Pointer(OQCQ0O00Q0)]));
{$ENDIF}
O0Q00QQCQ0:=O0Q0O0CCQ0(OQCQ0O00Q0).OQQCOCQCQ0(OQCOOQCCQ0,O00C0QCCQ0);
if O0Q00QQCQ0=OQQOOQCCQ0 then
raise Exception.Create(OOCQ0QCCQ0[OQCOOQCCQ0]+' exception '+OOCOOQCCQ0[O0Q00QQCQ0]);
finally
OQQ00O00Q0(0,4);
end;
end;
procedure TTDS7Command.OC000QQCQ0(const O0O00QQCQ0:string);
begin
try
OC000O00Q0(0,'RETURN_VALUE',pdResult,dtInteger,Unassigned);
OC000O00Q0(1,'CursorHandle',pdInput,dtInteger,OOOC0QQCQ0);
OC000O00Q0(2,'optype',pdInput,dtInteger,OQQO0QCCQ0);
OC000O00Q0(3,'rownum',pdInput,dtInteger,0);
OC000O00Q0(4,'tablename',pdInput,dtWideString,WideString(O0O00QQCQ0));
OQCO0O00Q0;
{$IFDEF LOG_PACKETS}
AddToLog(Format('TDS7Command.InsertCursor: TDS7Command %p, Protocol %p, CmdContext %p',[Pointer(Self),Pointer(GetProtocol),Pointer(OQCQ0O00Q0)]));
{$ENDIF}
O0Q0O0CCQ0(OQCQ0O00Q0).OQQCOCQCQ0(OQCOOQCCQ0,O00C0QCCQ0,5);
finally
OQQ00O00Q0(0,5);
end;
end;
procedure TTDS7Command.OOO00QQCQ0(const OQO00QQCQ0:string);
begin
try
OC000O00Q0(0,'RETURN_VALUE',pdResult,dtInteger,Unassigned);
OC000O00Q0(1,'CursorHandle',pdInput,dtInteger,OOOC0QQCQ0);
OC000O00Q0(2,'optype',pdInput,dtInteger,OOCO0QCCQ0 or O0QO0QCCQ0);
OC000O00Q0(3,'rownum',pdInput,dtInteger,1);
OC000O00Q0(4,'tablename',pdInput,dtWideString,WideString(OQO00QQCQ0));
OQCO0O00Q0;
{$IFDEF LOG_PACKETS}
AddToLog(Format('TDS7Command.UpdateCursor: TDS7Command %p, Protocol %p, CmdContext %p',[Pointer(Self),Pointer(GetProtocol),Pointer(OQCQ0O00Q0)]));
{$ENDIF}
O0Q0O0CCQ0(OQCQ0O00Q0).OQQCOCQCQ0(OQCOOQCCQ0,O00C0QCCQ0,5);
finally
OQQ00O00Q0(0,5);
end;
end;
procedure TTDS7Command.OOQ00QQCQ0;
begin
try
OC000O00Q0(0,'RETURN_VALUE',pdResult,dtInteger,Unassigned);
OC000O00Q0(1,'CursorHandle',pdInput,dtInteger,OOOC0QQCQ0);
OC000O00Q0(2,'optype',pdInput,dtInteger,OOCO0QCCQ0 or OCQO0QCCQ0);
OC000O00Q0(3,'rownum',pdInput,dtInteger,1);
OQCO0O00Q0;
{$IFDEF LOG_PACKETS}
AddToLog(Format('TDS7Command.RefreshCursor: TDS7Command %p, Protocol %p, CmdContext %p',[Pointer(Self),Pointer(GetProtocol),Pointer(OQCQ0O00Q0)]));
{$ENDIF}
O0Q0O0CCQ0(OQCQ0O00Q0).OQQCOCQCQ0(OQCOOQCCQ0,O00C0QCCQ0,4);
finally
OQQ00O00Q0(0,4);
end;
end;
procedure TTDS7Command.O0QO0O00Q0;
var
OQ0O0QQCQ0,OC0O0QQCQ0:boolean;
O0OO0QQCQ0:string;
OOOO0QQCQ0:integer;
begin
if OQ0C0O00Q0 then
O0Q0O0CCQ0(OQCQ0O00Q0).O0OCOCQCQ0(O0CQ0QQCQ0,OOCQ0QQCQ0,OQCQ0QQCQ0)
else
if FIsSProc and(O00C0O00Q0<>'')then
OQCQ0O00Q0.OOQC0OQOQ0(O00C0O00Q0)
else
if(Params.Count>0)and OO0C0O00Q0 then begin
O0OO0QQCQ0:=OQCQCO00Q0(FSQL,OQ0O0QQCQ0);
if OQ0O0QQCQ0 then begin
if O0OO0QQCQ0='' then
raise Exception.Create('spName is empty');
OQCQ0O00Q0.O0QO0OQOQ0:=False;
OQCQ0O00Q0.OOQC0OQOQ0(O0OO0QQCQ0);
end
else begin
O0OO0QQCQ0:=FSQL;
OQCQ0O00Q0.O0QO0OQOQ0:=True;
OQCQ0O00Q0.OCOC0OQOQ0(OOCQ0O00Q0);
end;
end
else
if OCCQ0O00Q0 and not OO0C0O00Q0 then
OQCQ0O00Q0.OCQC0OQOQ0(OOQQ0QCCQ0,O0CQ0O00Q0)
else begin
if OQOC0QQCQ0 then
OCQC0QQCQ0;
OQCQ0O00Q0.OQC00OQOQ0:=FSQL;
if O0OC0QQCQ0=ctDefaultResultSet then begin
OC0O0QQCQ0:=False;
for OOOO0QQCQ0:=0 to Params.Count-1 do
if Params[OOOO0QQCQ0].GetDataType=dtUnknown then begin
OC0O0QQCQ0:=True;
Break;
end;
if OC0O0QQCQ0 then begin
OQQO0O00Q0(False);
OQCO0O00Q0;
end;
OQCQ0O00Q0.OCOC0OQOQ0(OOCQ0O00Q0);
end
else begin
OCOC0QQCQ0;
O0CC0QQCQ0(3,0);
end;
end;
end;
procedure TTDS7Command.Close;
begin
if OQOC0QQCQ0 then
OCQC0QQCQ0;
inherited;
end;
procedure TTDS7Command.OCOO0O00Q0;
begin
{$IFDEF AUTOTEST}
if not OQ0C0O00Q0 then
Inc(__SetCommandPropCount);
{$ENDIF}
end;
class function TTDS7Command.InternalGetBatchSQL(const OCCQCQQCQ0:string;O00CCQQCQ0:TParsedSQLType;
OO0CCQQCQ0:TDAParamsInfo;OQ0CCQQCQ0:integer):string;
begin
Result:=TMSSQLCommandHelper.GetBatchSQL(OCCQCQQCQ0,O00CCQQCQ0,OO0CCQQCQ0,OQ0CCQQCQ0);
end;
procedure TTDS7Command.O00OOQQCQ0(OO0OOQQCQ0:boolean;out OQ0OOQQCQ0:string);
var
OC0OOQQCQ0:TTDS7RecordSet;
function O0OOOQQCQ0(const OOOOOQQCQ0:TFieldDesc;OQOOOQQCQ0:IntPtr):string;
begin
if OC0OOQQCQ0.GetNull(OOOOOQQCQ0,OQOOOQQCQ0)then
Result:=''
else begin
if OOOOOQQCQ0.DataType in[dtWideString,dtWideMemo]then
Result:=string(Marshal.PtrToStringUni(PtrOffset(OQOOOQQCQ0,OOOOOQQCQ0.Offset)))
else
Result:=string(Marshal.PtrToStringAnsi(PtrOffset(OQOOOQQCQ0,OOOOOQQCQ0.Offset)));
end;
end;
procedure OCOOOQQCQ0;
var
O0QOOQQCQ0,OOQOOQQCQ0,OQQOOQQCQ0,OCQOOQQCQ0,O0COOQQCQ0:integer;
OOCOOQQCQ0:OO0QQOQCQ0;
OQCOOQQCQ0:TParamDirection;
OCCOOQQCQ0,O00Q0QQCQ0,OO0Q0QQCQ0:string;
OQ0Q0QQCQ0:word;
OC0Q0QQCQ0:Boolean;
O0OQ0QQCQ0:IntPtr;
OOOQ0QQCQ0:word;
OQOQ0QQCQ0:integer;
begin
FParams.Clear;
O0QOOQQCQ0:=OC0OOQQCQ0.GetFieldOffsetByName('PARAMETER_TYPE');
OOQOOQQCQ0:=OC0OOQQCQ0.GetFieldOffsetByName('PARAMETER_HASDEFAULT');
OQQOOQQCQ0:=OC0OOQQCQ0.GetFieldOffsetByName('DATA_TYPE');
OCQOOQQCQ0:=OC0OOQQCQ0.GetFieldOffsetByName('CHARACTER_OCTET_LENGTH');
O0COOQQCQ0:=OC0OOQQCQ0.GetFieldOffsetByName('CHARACTER_MAXIMUM_LENGTH');
OC0OOQQCQ0.AllocRecBuf(O0OQ0QQCQ0);
try
while True do begin
OC0OOQQCQ0.GetNextRecord(O0OQ0QQCQ0);
if OC0OOQQCQ0.Eof then
Break;
OQOQ0QQCQ0:=Marshal.ReadInt32(O0OQ0QQCQ0,OCQOOQQCQ0);
OC0Q0QQCQ0:=(OQOQ0QQCQ0>=OOO0CQCCQ0-1)or(OQOQ0QQCQ0=0);
OOOQ0QQCQ0:=word(Marshal.ReadInt16(O0OQ0QQCQ0,OQQOOQQCQ0));
OCCOOQQCQ0:=O0OOOQQCQ0(OC0OOQQCQ0.FieldByName('TYPE_NAME'),O0OQ0QQCQ0);
if ConvertOLEDBTypeToInternalFormat(OOOQ0QQCQ0,OC0Q0QQCQ0,OCCOOQQCQ0<>'varbinary',
CalcEnableBCD,CalcEnableFMTBCD,False,{$IFDEF LITE}0,0,{$ENDIF} 0,0,
True,TMSSQLConnection(FConnection).Options.WideMemos,True,OQ0Q0QQCQ0,prDirect)
then begin
OQCOOQQCQ0:=ConvertOLEDBParamTypeToCR(Marshal.ReadInt16(O0OQ0QQCQ0,O0QOOQQCQ0));
OOCOOQQCQ0:=OO0QQOQCQ0.Create;
FParams.Add(OOCOOQQCQ0);
OOCOOQQCQ0.SetParamType(OQCOOQQCQ0);
OOCOOQQCQ0.SetDataType(OQ0Q0QQCQ0);
if OQ0Q0QQCQ0=dtTable then
OOCOOQQCQ0.TableTypeName:=OCCOOQQCQ0;
O00Q0QQCQ0:=GetParamNameWODog(O0OOOQQCQ0(OC0OOQQCQ0.FieldByName('PARAMETER_NAME'),O0OQ0QQCQ0));
OOCOOQQCQ0.SetName(O00Q0QQCQ0);
if Marshal.ReadByte(O0OQ0QQCQ0,OOQOOQQCQ0)<>0 then begin
OO0Q0QQCQ0:=O0OOOQQCQ0(OC0OOQQCQ0.FieldByName('PARAMETER_HASDEFAULT'),O0OQ0QQCQ0);
OOCOOQQCQ0.SetValue(OO0Q0QQCQ0);
end;
if OC0C0O00Q0(OOCOOQQCQ0)and not TTDS7Connector(FConnection.GetConnector).OO0QOQQCQ0 then
OOCOOQQCQ0.SetParamType(pdInput);
OOCOOQQCQ0.SetSize(Marshal.ReadInt32(O0OQ0QQCQ0,O0COOQQCQ0));
end
else
DatabaseErrorFmt(SBadFieldType,[OCCOOQQCQ0,OOOQ0QQCQ0]);
end;
finally
if O0OQ0QQCQ0<>nil then
OC0OOQQCQ0.FreeRecBuf(O0OQ0QQCQ0);
end;
end;
var
OCOQ0QQCQ0,O0QQ0QQCQ0,OOQQ0QQCQ0,OQQQ0QQCQ0:string;
OCQQ0QQCQ0:Integer;
begin
O00QCO00Q0(OO0OOQQCQ0,OQ0OOQQCQ0,OCOQ0QQCQ0,O0QQ0QQCQ0,OOQQ0QQCQ0,OCQQ0QQCQ0);
OC0OOQQCQ0:=TTDS7RecordSet.Create;
try
OC0OOQQCQ0.SetConnection(FConnection);
OC0OOQQCQ0.SetProp(prFetchAll,True);
if(Length(OOQQ0QQCQ0)>1)and(OOQQ0QQCQ0[1]='#')then
OQQQ0QQCQ0:='tempdb'
else
OQQQ0QQCQ0:=OCOQ0QQCQ0;
if TMSSQLConnection(FConnection).IsSQLAzureEdition then
OC0OOQQCQ0.OCO0CO00Q0.SQL:='sys.sp_procedure_params_managed'
else if GetProtocol.O0QQ0QQOQ0>=O0Q0CCCOQ0 then
OC0OOQQCQ0.OCO0CO00Q0.SQL:=Format('[%s].[%s].[%s]',[OQQQ0QQCQ0,'sys','sp_procedure_params_rowset'])
else
OC0OOQQCQ0.OCO0CO00Q0.SQL:=Format('[%s]..%s',[OQQQ0QQCQ0,'sp_procedure_params_rowset']);
TTDS7Command(OC0OOQQCQ0.GetCommand).O0CQ0QQCQ0:=O0QQ0QQCQ0;
TTDS7Command(OC0OOQQCQ0.GetCommand).OOCQ0QQCQ0:=OOQQ0QQCQ0;
TTDS7Command(OC0OOQQCQ0.GetCommand).OQCQ0QQCQ0:=OCQQ0QQCQ0;
TTDS7Command(OC0OOQQCQ0.GetCommand).OQ0C0O00Q0:=True;
OC0OOQQCQ0.Open;
OCOOOQQCQ0;
finally
TTDS7Command(OC0OOQQCQ0.GetCommand).OQ0C0O00Q0:=False;
OC0OOQQCQ0.Close;
OC0OOQQCQ0.Free;
end;
end;
function TTDS7Command.CreateProcCall(const OC0CCQQCQ0:string;O0OCCQQCQ0,OOOCCQQCQ0:Boolean):string;
procedure OQOCCQQCQ0(const OCOCCQQCQ0:string;var O0QCCQQCQ0,OOQCCQQCQ0:string;var OQQCCQQCQ0:integer);
var
OCQCCQQCQ0:string;
begin
OCQCCQQCQ0:='%s';
if OQQCCQQCQ0<>0 then
OCQCCQQCQ0:=OCQCCQQCQ0+', ';
OCQCCQQCQ0:=OCQCCQQCQ0+'%s%s';
O0QCCQQCQ0:=Format(OCQCCQQCQ0,[O0QCCQQCQ0,'@',OCOCCQQCQ0]);
OOQCCQQCQ0:=Format(OCQCCQQCQ0,[OOQCCQQCQ0,':',OCOCCQQCQ0]);
Inc(OQQCCQQCQ0);
end;
var
O0CCCQQCQ0,OOCCCQQCQ0,OQCCCQQCQ0,OCCCCQQCQ0:integer;
O000CQQCQ0,OO00CQQCQ0,OQ00CQQCQ0,OC00CQQCQ0,O0O0CQQCQ0,
OOO0CQQCQ0,OQO0CQQCQ0,OCO0CQQCQ0,O0Q0CQQCQ0:string;
OOQ0CQQCQ0:string;
begin
if FConnection=nil then
DatabaseError(SConnectionNotDefined);
O00C0O00Q0:=OC0CCQQCQ0;
FConnection.Connect('');
if O0OCCQQCQ0 then begin
O00OOQQCQ0(False,O000CQQCQ0);
if(FParams.Count=0)and(O000CQQCQ0='')then begin
OC00CQQCQ0:=LowerCase(Copy(OC0CCQQCQ0,1,3));
if(OC00CQQCQ0='sp_')or(OC00CQQCQ0='xp_')then
O00OOQQCQ0(True,O000CQQCQ0);
end;
end;
OO00CQQCQ0:=OC0CCQQCQ0;
ParseProcName(OO00CQQCQ0,OQ00CQQCQ0);
O0O0CQQCQ0:=SQLInfo.NormalizeName(OO00CQQCQ0,'[',']');
if OQ00CQQCQ0<>'' then
O0O0CQQCQ0:=O0O0CQQCQ0+';'+OQ00CQQCQ0;
OQCCCQQCQ0:=0;
OCCCCQQCQ0:=0;
OOO0CQQCQ0:='';
OQO0CQQCQ0:='';
OCO0CQQCQ0:='';
O0Q0CQQCQ0:='';
OQCQ0O00Q0.OO00QQQOQ0:=nil;
OOCCCQQCQ0:=1;
for O0CCCQQCQ0:=0 to FParams.Count-1 do begin
OOQ0CQQCQ0:=FParams[O0CCCQQCQ0].GetName;
if OOQ0CQQCQ0='' then begin
OOQ0CQQCQ0:=Format('p%d',[OOCCCQQCQ0]);
Inc(OOCCCQQCQ0);
end;
if FParams[O0CCCQQCQ0].GetParamType=pdResult then
OQOCCQQCQ0(OOQ0CQQCQ0,OQO0CQQCQ0,O0Q0CQQCQ0,OCCCCQQCQ0)
else
OQOCCQQCQ0(OOQ0CQQCQ0,OOO0CQQCQ0,OCO0CQQCQ0,OQCCCQQCQ0);
end;
if OQO0CQQCQ0<>'' then begin
FSQL:=Format('EXEC %s = %s %s',[OQO0CQQCQ0,O0O0CQQCQ0,OOO0CQQCQ0]);
Result:=Format('EXEC %s = %s %s',[O0Q0CQQCQ0,O0O0CQQCQ0,OCO0CQQCQ0]);
end
else begin
FSQL:=Format('EXEC %s %s',[O0O0CQQCQ0,OOO0CQQCQ0]);
Result:=Format('EXEC %s %s',[O0O0CQQCQ0,OCO0CQQCQ0]);
end;
FUserSQL:=Result;
{$IFDEF LOG_PACKETS}
AddToLog('CreateProcCall FSQL "'+FSQL+'"');
AddToLog('CreateProcCall Result "'+Result+'"');
{$ENDIF}
end;
procedure TTDS7Command.OQQO0O00Q0(OQOO0QQCQ0:boolean);
var
OCOO0QQCQ0:TTDS7RecordSet;
procedure O0QO0QQCQ0;
var
OOQO0QQCQ0,OQQO0QQCQ0,OQQOOQQCQ0,OCQO0QQCQ0,O0CO0QQCQ0,O0COOQQCQ0,
OOCO0QQCQ0,OQCO0QQCQ0:integer;
OOCOOQQCQ0:OO0QQOQCQ0;
OQCOOQQCQ0:TParamDirection;
O00Q0QQCQ0:string;
OQ0Q0QQCQ0,OCCO0QQCQ0:Word;
O00QCQQCQ0:Byte;
OO0QCQQCQ0:integer;
O0OQ0QQCQ0:IntPtr;
OQ0QCQQCQ0:integer;
begin
if OQOO0QQCQ0 then
FParams.Clear;
OOQO0QQCQ0:=OCOO0QQCQ0.GetFieldOffsetByName('name');
OQQO0QQCQ0:=OCOO0QQCQ0.GetFieldOffsetByName('suggested_system_type_name');
OQQOOQQCQ0:=OCOO0QQCQ0.GetFieldOffsetByName('suggested_tds_type_id');
OCQO0QQCQ0:=OCOO0QQCQ0.GetFieldOffsetByName('suggested_is_input');
O0CO0QQCQ0:=OCOO0QQCQ0.GetFieldOffsetByName('suggested_is_output');
O0COOQQCQ0:=OCOO0QQCQ0.GetFieldOffsetByName('suggested_tds_length');
OOCO0QQCQ0:=OCOO0QQCQ0.GetFieldOffsetByName('suggested_scale');
OQCO0QQCQ0:=OCOO0QQCQ0.GetFieldOffsetByName('suggested_tds_length');
OQ0QCQQCQ0:=0;
O0OQ0QQCQ0:=nil;
OCOO0QQCQ0.AllocRecBuf(O0OQ0QQCQ0);
try
while True do begin
OCOO0QQCQ0.GetNextRecord(O0OQ0QQCQ0);
if OCOO0QQCQ0.Eof then
Break;
OCCO0QQCQ0:=Word(Marshal.ReadInt16(O0OQ0QQCQ0,OQQOOQQCQ0));
OQ0Q0QQCQ0:=O0CCQOQCQ0[OCCO0QQCQ0];
O00QCQQCQ0:=Marshal.ReadByte(O0OQ0QQCQ0,OOCO0QQCQ0);
OO0QCQQCQ0:=Marshal.ReadInt32(O0OQ0QQCQ0,OQCO0QQCQ0);
if Marshal.ReadInt16(O0OQ0QQCQ0,O0CO0QQCQ0)<>0 then
OQCOOQQCQ0:=pdInputOutput
else
if Marshal.ReadInt16(O0OQ0QQCQ0,OCQO0QQCQ0)<>0 then
OQCOOQQCQ0:=pdInput
else
OQCOOQQCQ0:=pdUnknown;
if OQOO0QQCQ0 then begin
OOCOOQQCQ0:=OO0QQOQCQ0.Create;
FParams.Add(OOCOOQQCQ0);
end
else begin
if OQ0QCQQCQ0>=FParams.Count then
raise Exception.CreateFmt('Params.Count %d <> Fields.Count %d',[FParams.Count,OQ0QCQQCQ0]);
OOCOOQQCQ0:=OO0QQOQCQ0(FParams[OQ0QCQQCQ0]);
Inc(OQ0QCQQCQ0);
if OOCOOQQCQ0.GetDataType<>dtUnknown then
Continue;
end;
OOCOOQQCQ0.SetParamType(OQCOOQQCQ0);
OOCOOQQCQ0.SetDataType(OQ0Q0QQCQ0);
OOCOOQQCQ0.SetScale(O00QCQQCQ0);
if(OCCO0QQCQ0=O0QQOQCOQ0)and(OO0QCQQCQ0=4)then
OOCOOQQCQ0.OC0QQOQCQ0:=OC00OQCOQ0;
if OQ0Q0QQCQ0=dtTable then
OOCOOQQCQ0.TableTypeName:=string(Marshal.PtrToStringUni(PtrOffset(O0OQ0QQCQ0,OQQO0QQCQ0)));
if OC0C0O00Q0(OOCOOQQCQ0)then begin
if not TTDS7Connector(FConnection.GetConnector).OO0QOQQCQ0 then
OOCOOQQCQ0.SetParamType(pdInput);
end
else
OOCOOQQCQ0.SetSize(Marshal.ReadInt32(O0OQ0QQCQ0,O0COOQQCQ0));
if OQOO0QQCQ0 then begin
O00Q0QQCQ0:=GetParamNameWODog(string(Marshal.PtrToStringUni(PtrOffset(O0OQ0QQCQ0,OOQO0QQCQ0))));
OOCOOQQCQ0.SetName(O00Q0QQCQ0);
end;
end;
finally
if O0OQ0QQCQ0<>nil then
OCOO0QQCQ0.FreeRecBuf(O0OQ0QQCQ0);
end;
end;
function OC0QCQQCQ0(const O0OQCQQCQ0:string):string;
var
OOOQCQQCQ0:TSQLParser;
OQOQCQQCQ0:Integer;
OCOQCQQCQ0:string;
O0QQCQQCQ0,OOQQCQQCQ0:Boolean;
begin
Assert(O0OQCQQCQ0<>'');
Result:='';
OOOQCQQCQ0:=GetParserClass.Create(O0OQCQQCQ0);
try
O0QQCQQCQ0:=False;
OOQQCQQCQ0:=False;
OOOQCQQCQ0.OmitBlank:=True;
OOOQCQQCQ0.OmitComment:=True;
OOOQCQQCQ0.QuotedString:=True;
OOOQCQQCQ0.DecSeparator:='.';
OOOQCQQCQ0.ToBegin;
repeat
OQOQCQQCQ0:=OOOQCQQCQ0.GetNext(OCOQCQQCQ0);
case OQOQCQQCQ0 of
lxINSERT:
OOQQCQQCQ0:=True;
lxINTO:
if OOQQCQQCQ0 then
O0QQCQQCQ0:=True;
lxFROM,lxUPDATE:
O0QQCQQCQ0:=True;
lcIdent:
if O0QQCQQCQ0 then begin
Result:=OCOQCQQCQ0;
Break;
end;
else
if O0QQCQQCQ0 then
Break;
end;
until(OQOQCQQCQ0=lcEnd);
finally
OOOQCQQCQ0.Free;
end;
end;
var
OQQQCQQCQ0:integer;
OCQQCQQCQ0:string;
O0CQCQQCQ0:OO0QQOQCQ0;
OOCQCQQCQ0:O0Q0QQCOQ0;
begin
if FParams.Count=0 then
Exit;
OCOO0QQCQ0:=TTDS7RecordSet.Create;
try
OCOO0QQCQ0.SetConnection(FConnection);
if TMSSQLConnection(FConnection).IsSQLAzureEdition or(GetProtocol.O0QQ0QQOQ0>=OCQ0CCCOQ0)then begin
OCOO0QQCQ0.SetProp(prFetchAll,True);
OCOO0QQCQ0.OCO0CO00Q0.SQL:='EXEC sys.sp_describe_undeclared_parameters';
TTDS7Command(OCOO0QQCQ0.GetCommand).FIsSProc:=True;
OQCO0O00Q0;
{$IFDEF LOG_PACKETS}
{$ENDIF}
TTDS7Command(OCOO0QQCQ0.GetCommand).OC000O00Q0(0,'tsql',pdInput,dtWideString,OQCQ0O00Q0.OQCC0OQOQ0(FSQL));
OCOO0QQCQ0.Open;
O0QO0QQCQ0;
end
else begin
OCQQCQQCQ0:='SELECT ';
for OQQQCQQCQ0:=0 to FParams.Count-1 do begin
O0CQCQQCQ0:=OO0QQOQCQ0(FParams[OQQQCQQCQ0]);
OCQQCQQCQ0:=OCQQCQQCQ0+O0CQCQQCQ0.GetName;
if OQQQCQQCQ0<(FParams.Count-1)then
OCQQCQQCQ0:=OCQQCQQCQ0+',';
end;
OCQQCQQCQ0:=OCQQCQQCQ0+' FROM '+OC0QCQQCQ0(FSQL)+' WHERE 1=2';
OCOO0QQCQ0.OCO0CO00Q0.SQL:='SET FMTONLY ON '+OCQQCQQCQ0+' SET FMTONLY OFF';
OCOO0QQCQ0.OCO0CO00Q0.Execute;
if FParams.Count>Length(OCOO0QQCQ0.OCO0CO00Q0.OQCQ0O00Q0.OO00QQQOQ0)then
raise Exception.CreateFmt('Params.Count %d <> Fields.Count %d',[FParams.Count,Length(OCOO0QQCQ0.OCO0CO00Q0.OQCQ0O00Q0.OO00QQQOQ0)]);
for OQQQCQQCQ0:=0 to FParams.Count-1 do begin
O0CQCQQCQ0:=OO0QQOQCQ0(FParams[OQQQCQQCQ0]);
OOCQCQQCQ0:=OCOO0QQCQ0.OCO0CO00Q0.OQCQ0O00Q0.OO00QQQOQ0[OQQQCQQCQ0];
O0CQCQQCQ0.FDataType:=O0CCQOQCQ0[OOCQCQQCQ0.OC0OQQCOQ0];
if OOCQCQQCQ0.O0C0QQCOQ0<>0 then
O0CQCQQCQ0.FSize:=OOCQCQQCQ0.O0C0QQCOQ0
else
if not(O0CQCQQCQ0.FDataType in[dtBoolean,
dtInt8,dtInt16,dtInt32,dtInt64,dtUInt8,dtUInt16,dtUInt32,dtUInt64,
dtMemo,dtWideMemo,dtXML,dtBlob])then
O0CQCQQCQ0.FSize:=Word(OOCQCQQCQ0.OCQ0QQCOQ0);
O0CQCQQCQ0.FScale:=OOCQCQQCQ0.OOC0QQCOQ0;
if OOCQCQQCQ0.OC0OQQCOQ0 in[OO0QOQCOQ0,O0QQOQCOQ0]then
O0CQCQQCQ0.FScale:=3;
if O0CQCQQCQ0.FDataType in[dtWideString,dtExtWideString]then
O0CQCQQCQ0.FSize:=O0CQCQQCQ0.FSize div 2;
end;
end;
finally
OCOO0QQCQ0.Free;
end;
end;
function TTDS7Command.O0CO0O00Q0:integer;
begin
Result:=O0QQ0QCCQ0;
end;
function TTDS7Command.OOCO0O00Q0:integer;
begin
Result:=O0CQ0QCCQ0;
end;
function TTDS7Command.GetProp(OQQ0CQQCQ0:Integer;out OCQ0CQQCQ0:variant):Boolean;
begin
Result:=True;
case OQQ0CQQCQ0 of
prDelayedSubsciption:
OCQ0CQQCQ0:=OCCQ0QQCQ0;
else
Result:=inherited GetProp(OQQ0CQQCQ0,OCQ0CQQCQ0);
end;
end;
function TTDS7Command.SetProp(O0C0CQQCQ0:Integer;const OOC0CQQCQ0:variant):Boolean;
begin
Result:=True;
case O0C0CQQCQ0 of
prNotification:
O00C0QQCQ0:=OOC0CQQCQ0;
prNotificationMessage:
OO0C0QQCQ0:=OOC0CQQCQ0;
prNotificationService:
OQ0C0QQCQ0:=OOC0CQQCQ0;
prNotificationTimeout:
OC0C0QQCQ0:=OOC0CQQCQ0;
prOutputStream:
raise Exception.CreateFmt(SPropertyNotImplemented,['OutputStream']);
else
Result:=inherited SetProp(O0C0CQQCQ0,OOC0CQQCQ0);
end;
end;
constructor TTDS7RecordSet.Create;
begin
inherited;
OQC0CQQCQ0:=True;
OCC0CQQCQ0:=True;
O00OCQQCQ0:=ctDefaultResultSet;
end;
function TTDS7RecordSet.GetFieldDescType:TFieldDescClass;
begin
Result:=TMSFieldDesc;
end;
function TTDS7RecordSet.IsWideField(OQCOCQQCQ0:TFieldDesc):boolean;
begin
Result:=(OQCOCQQCQ0.SubDataType and sdtWide)<>0;
end;
function TTDS7RecordSet.OQ0OCQQCQ0:boolean;
begin
if(OCO0CO00Q0<>nil)and(OCO0CO00Q0.GetConnection<>nil)then
Result:=TMSSQLConnection(OCO0CO00Q0.GetConnection).Options.WideMemos
else
Result:=OCC0CQQCQ0;
end;
function TTDS7RecordSet.OOQOCQQCQ0:TMSCursorType;
begin
if(O00OCQQCQ0=ctBaseTable)and not FReadOnly and FCursorUpdate then
Result:=ctDynamic
else
Result:=OCO0CO00Q0.O0OC0QQCQ0;
end;
function TTDS7RecordSet.NeedGetRecordAfterGotoBookmark:boolean;
begin
Result:=IsServerCursor;
end;
function TTDS7RecordSet.IsServerCursor:boolean;
begin
Result:=OOQOCQQCQ0 in ServerCursorTypes;
end;
function TTDS7RecordSet.IsStaticCursor:boolean;
begin
Result:=OOQOCQQCQ0 in[ctStatic,ctKeyset];
end;
function TTDS7RecordSet.IsDynamicCursor:boolean;
begin
Result:=OOQOCQQCQ0=ctDynamic;
end;
function TTDS7RecordSet.GetCommandClass:TSqlCommandClass;
begin
Result:=TTDS7Command;
end;
procedure TTDS7RecordSet.SetCommand(O00QQQQCQ0:TCRCommand);
begin
inherited;
OCO0CO00Q0:=TTDS7Command(O00QQQQCQ0);
end;
procedure TTDS7RecordSet.OC0OCO00Q0;
begin
{$IFDEF AUTOTEST}
if not OCO0CO00Q0.OQ0C0O00Q0 then
Inc(__SetRecordSetCommandPropCount);
{$ENDIF}
OCO0CO00Q0.O0OC0QQCQ0:=O00OCQQCQ0;
OCO0CO00Q0.OCCQ0QQCQ0:=not(O00OCQQCQ0 in ServerCursorTypes);
if O00OCQQCQ0 in ServerCursorTypes then begin
if DisconnectedMode then
DatabaseError(SDMandServerCursors);
FFetchRows:=1;
FFetchAll:=False;
end;
end;
procedure TTDS7RecordSet.InitFetchedBlock(OCQQQQQCQ0:PBlockHeader;O0CQQQQCQ0:Integer;OOCQQQQCQ0:boolean);
begin
case OCO0CO00Q0.O0OC0QQCQ0 of
ctDefaultResultSet:
inherited;
ctStatic,ctKeySet:begin
FBookmarkSize:=SizeOf(Integer);
FBookmarkValue:=OO0OCQQCQ0;
LastItem.Order:=FBookmarkValue;
end;
ctDynamic:
if O00OCQQCQ0=ctBaseTable then
inherited
else
LastItem.Order:=0;
end;
end;
procedure TTDS7RecordSet.ProcessNoResult(OQCQQQQCQ0:Boolean);
begin
case OCO0CO00Q0.O0OC0QQCQ0 of
ctDefaultResultSet:
inherited;
end;
end;
function TTDS7RecordSet.OQQQO000Q0:boolean;
begin
Result:=((OOQOCQQCQ0 in ServerCursorTypes)and not OCO0CO00Q0.OQOC0QQCQ0)or
((O00OCQQCQ0=ctKeySet)and not FCursorUpdate and(FBookmarkValue=-1));
end;
function TTDS7RecordSet.OCCQO000Q0(OQ0QQQQCQ0:integer;OC0QQQQCQ0:boolean):NativeUInt;
var
O0OQQQQCQ0,OOOQQQQCQ0,OQOQQQQCQ0:integer;
OCOQQQQCQ0:boolean;
O0QQQQQCQ0:TMSFieldDesc;
OOQQQQQCQ0:integer;
begin
if not(OOQOCQQCQ0 in ServerCursorTypes)then begin
Result:=inherited OCCQO000Q0(OQ0QQQQCQ0,OC0QQQQCQ0);
Exit;
end;
try
case OOQOCQQCQ0 of
ctKeyset,ctStatic:begin
OOOQQQQCQ0:=O00O0QCCQ0;
if not FFetchFromBookmark then begin
if OC0QQQQCQ0 then
Dec(OO0OCQQCQ0)
else
Inc(OO0OCQQCQ0);
end
else begin
if FBookmarkSize=SizeOf(Byte)then begin
case FBookmarkValue of
DBBMK_FIRST:
OO0OCQQCQ0:=1;
DBBMK_LAST:
OCO0CO00Q0.OCCC0QQCQ0(OC0O0QCCQ0,O0OQQQQCQ0,OO0OCQQCQ0);
end;
end
else
OO0OCQQCQ0:=FBookmarkValue;
end;
OCOQQQQCQ0:=(OO0OCQQCQ0<1);
if not OCOQQQQCQ0 then begin
OQOQQQQCQ0:=OCO0CO00Q0.OCCC0QQCQ0(OOOQQQQCQ0,OO0OCQQCQ0,OQ0QQQQCQ0);
OCOQQQQCQ0:=not OCO0CO00Q0.OQCQ0O00Q0.OC0O0OQOQ0;
end
else
OQOQQQQCQ0:=OQQOOQCCQ0;
end;
ctDynamic:begin
if not OO0OCO00Q0 then begin
OO0OCO00Q0:=True;
OOOQQQQCQ0:=OO0O0QCCQ0;
O0OQQQQCQ0:=1;
end
else
if FFetchFromBookmark then begin
OOOQQQQCQ0:=OQ0O0QCCQ0;
O0OQQQQCQ0:=0;
end
else begin
if OC0QQQQCQ0 then
OOOQQQQCQ0:=O0OO0QCCQ0
else
OOOQQQQCQ0:=OOC00QCCQ0 or OOOO0QCCQ0;
O0OQQQQCQ0:=0;
end;
OQOQQQQCQ0:=OCO0CO00Q0.OCCC0QQCQ0(OOOQQQQCQ0,O0OQQQQCQ0,OQ0QQQQCQ0);
OCOQQQQCQ0:=not OCO0CO00Q0.OQCQ0O00Q0.OC0O0OQOQ0;
end;
else
raise Exception.CreateFmt('Not allowed cursor type %d',[Integer(OCO0CO00Q0.O0OC0QQCQ0)]);
end;
FFetchFromBookmark:=False;
FLastFetchBack:=OC0QQQQCQ0;
if(OQOQQQQCQ0<>OOQOOQCCQ0)or OCOQQQQCQ0 then
Result:=0
else
if(OCO0CO00Q0.GetProtocol<>nil)and OCO0CO00Q0.OQCQ0O00Q0.O0OC0OQOQ0(OQ0OCO00Q0[0])then begin
Result:=OQ0QQQQCQ0;
O0QQQQQCQ0:=TMSFieldDesc(FFields[FFields.Count-1]);
if UpperCase(O0QQQQQCQ0.Name)='ROWSTAT' then begin
if not OQ0OCO00Q0[0][O0QQQQQCQ0.ActualFieldNo].OC00QQCOQ0 then begin
Assert(Length(OQ0OCO00Q0[0][O0QQQQQCQ0.ActualFieldNo].OOO0QQCOQ0)>=SizeOf(Integer));
OOQQQQQCQ0:=PInteger(@OQ0OCO00Q0[0][O0QQQQQCQ0.ActualFieldNo].OOO0QQCOQ0[0])^;
if OOQQQQQCQ0=OCOO0QCCQ0 then
Result:=OCCQO000Q0(1,OC0QQQQCQ0);
end;
end;
end
else
Result:=0;
if Result=0 then
case OOQOCQQCQ0 of
ctDynamic:begin
if OC0QQQQCQ0 then begin
FBof:=True;
OOOQQQQCQ0:=OOC00QCCQ0 or OOOO0QCCQ0;
end
else begin
FEof:=True;
OOOQQQQCQ0:=O0OO0QCCQ0;
end;
O0OQQQQCQ0:=0;
OCO0CO00Q0.OCCC0QQCQ0(OOOQQQQCQ0,O0OQQQQCQ0,OQ0QQQQCQ0);
if O0OQQQQCQ0>0 then begin
if FirstItem=nil then
Result:=O0OQQQQCQ0;
end
else begin
CurrentItem:=nil;
FBof:=True;
FEof:=True;
FLastFetchBack:=False;
end;
end;
else
ProcessNoResult(OC0QQQQCQ0);
end;
except
on E:Exception do begin
ProcessFetchedException(E);
raise;
end;
end;
end;
{$IFNDEF LITE}
class function TTDS7RecordSet.OC0OCQQCQ0(O0OOCQQCQ0:Word;OOOOCQQCQ0,OQOOCQQCQ0,OCOOCQQCQ0:Boolean;
O0QOCQQCQ0:Integer):Word;
begin
case O0OOCQQCQ0 of
dtBoolean:
Result:=msBit;
dtUInt8:
Result:=msTinyint;
dtInt16,dtUInt16:
Result:=msSmallint;
dtInt32,dtUInt32:
Result:=msInt;
dtInt64,dtUInt64:
Result:=msBigint;
dtBCD,dtFmtBCD:
Result:=msDecimal;
dtSingle:
Result:=msReal;
dtFloat:
Result:=msFloat;
dtCurrency:
if O0QOCQQCQ0<=10 then
Result:=msSmallmoney
else
Result:=msMoney;
dtDateTime:
if O0QOCQQCQ0<8 then
Result:=msSmalldatetime
else
if O0QOCQQCQ0<24 then
Result:=msDatetime
else
Result:=msDatetime2;
dtDate:
Result:=msDate;
dtTime:
Result:=msTime;
dtSQLTimeStamp:
Result:=msDatetime2;
dtSQLTimeStampOffset:
Result:=msDatetimeoffset;
dtString:
if OQOOCQQCQ0 then
Result:=msChar
else
Result:=msVarchar;
dtWideString:
if OQOOCQQCQ0 then
Result:=msNChar
else
Result:=msNVarchar;
dtExtString,dtMemo:
if OOOOCQQCQ0 then
Result:=msText
else if OQOOCQQCQ0 then
Result:=msChar
else
Result:=msVarchar;
dtExtWideString,dtWideMemo:
if OOOOCQQCQ0 then
Result:=msNText
else if OQOOCQQCQ0 then
Result:=msNChar
else
Result:=msNVarchar;
dtBytes,dtVarBytes,dtExtVarBytes:
if OCOOCQQCQ0 then
Result:=msTimestamp
else
Result:=msVarBinary;
dtBlob:
Result:=msImage;
dtGuid:
Result:=msUniqueIdentifier;
dtVariant:
Result:=msSqlVariant;
dtXml:
Result:=msXml;
else
Result:=0;
end;
end;
{$ENDIF}
procedure TTDS7RecordSet.O0OCO000Q0(var OCCQQQQCQ0:TSqlFieldDesc;O00CQQQCQ0:integer);
const
OO0CQQQCQ0='.';
var
OQ0CQQQCQ0:Word;
OC0CQQQCQ0:O0Q0QQCOQ0;
O0OCQQQCQ0:TSqlTableInfo;
OOOCQQQCQ0:TStringArray;
{$IFNDEF LITE}
OQOCQQQCQ0:TFetchConverter;
{$IFDEF IS_UTF8}
OCQQCOOCQ0:Word;
{$ENDIF}
{$ENDIF}
begin
Assert(Length(OCO0CO00Q0.OQCQ0O00Q0.OO00QQQOQ0)>O00CQQQCQ0);
OC0CQQQCQ0:=OCO0CO00Q0.OQCQ0O00Q0.OO00QQQOQ0[O00CQQQCQ0];
{$IFDEF LITE}
if OC0CQQQCQ0.OCOOQQCOQ0 then begin
OCCQQQQCQ0.Free;
OCCQQQQCQ0:=nil;
Exit;
end;
{$ENDIF}
OQ0CQQQCQ0:=O0CCQOQCQ0[OC0CQQQCQ0.OC0OQQCOQ0];
OCCQQQQCQ0.SubDataType:=0;
OCCQQQQCQ0.FieldNo:=FFields.Count+1;
OCCQQQQCQ0.ActualFieldNo:=OC0CQQQCQ0.O00OQQCOQ0;
OCCQQQQCQ0.Name:=OC0CQQQCQ0.OOQ0QQCOQ0;
if OC0CQQQCQ0.OQQ0QQCOQ0<>'' then
OCCQQQQCQ0.ActualName:=OC0CQQQCQ0.OQQ0QQCOQ0
else
OCCQQQQCQ0.ActualName:=OC0CQQQCQ0.OOQ0QQCOQ0;
if OC0CQQQCQ0.OCC0QQCOQ0>0 then begin
OC0CQQQCQ0.OO0OQQCOQ0:=OCO0CO00Q0.OQCQ0O00Q0.OQ00QQQOQ0[OC0CQQQCQ0.OCC0QQCOQ0-1];
if Pos(OO0CQQQCQ0,OC0CQQQCQ0.OO0OQQCOQ0)>0 then begin
SetLength(OOOCQQQCQ0,0);
OOOCQQQCQ0:=SplitString(OC0CQQQCQ0.OO0OQQCOQ0,OO0CQQQCQ0);
case Length(OOOCQQQCQ0)of
2:begin
OCCQQQQCQ0.BaseSchemaName:=OOOCQQQCQ0[0];
OCCQQQQCQ0.BaseTableName:=OOOCQQQCQ0[1];
end;
3:begin
OCCQQQQCQ0.BaseCatalogName:=OOOCQQQCQ0[0];
OCCQQQQCQ0.BaseSchemaName:=OOOCQQQCQ0[1];
OCCQQQQCQ0.BaseTableName:=OOOCQQQCQ0[2];
end;
else
raise Exception.CreateFmt('Wronf amount of parameters %d in TableName %s',[Length(OOOCQQQCQ0),OC0CQQQCQ0.OO0OQQCOQ0]);
end;
end
else
OCCQQQQCQ0.BaseTableName:=OC0CQQQCQ0.OO0OQQCOQ0;
O0OCQQQCQ0:=TSqlTableInfo(FTablesInfo.FindByName(OC0CQQQCQ0.OO0OQQCOQ0));
if O0OCQQQCQ0=nil then begin
O0OCQQQCQ0:=TSqlTableInfo(FTablesInfo.Add);
O0OCQQQCQ0.TableName:=OC0CQQQCQ0.OO0OQQCOQ0;
O0OCQQQCQ0.BaseTableName:=OCCQQQQCQ0.BaseTableName;
O0OCQQQCQ0.TableAlias:='';
O0OCQQQCQ0.IsView:=True;
end;
OCCQQQQCQ0.TableInfo:=O0OCQQQCQ0;
end;
if OC0CQQQCQ0.O0C0QQCOQ0<>0 then
OCCQQQQCQ0.Length:=OC0CQQQCQ0.O0C0QQCOQ0
else
if OQ0CQQQCQ0=dtCurrency then
OCCQQQQCQ0.Length:=19
else
if not(OQ0CQQQCQ0 in[dtBoolean,
dtInt8,dtInt16,dtInt32,dtInt64,dtUInt8,dtUInt16,dtUInt32,dtUInt64,
dtMemo,dtWideMemo,dtXML,dtBlob])then
OCCQQQQCQ0.Length:=Word(OC0CQQQCQ0.OCQ0QQCOQ0);
OCCQQQQCQ0.Scale:=OC0CQQQCQ0.OOC0QQCOQ0;
if OQ0CQQQCQ0 in[dtWideString,dtExtWideString]then
OCCQQQQCQ0.Length:=OCCQQQQCQ0.Length div 2;
{$IFDEF IS_UTF8}
{$IFNDEF LITE}
OCQQCOOCQ0:=OCCQQQQCQ0.Length;
{$ENDIF}
case OQ0CQQQCQ0 of
dtString,dtExtString:
OCCQQQQCQ0.Length:=OCCQQQQCQ0.Length*MaxSizeClientCharset;
end;
{$ENDIF}
OCCQQQQCQ0.ReadOnly:=(((OC0CQQQCQ0.OQOOQQCOQ0 and OQ0CQQCCQ0)shr 2)=0)or OC0CQQQCQ0.OOQOQQCOQ0;
OCCQQQQCQ0.Required:=(OC0CQQQCQ0.OQOOQQCOQ0 and OCCQQQCCQ0)=0;
OCCQQQQCQ0.IsAutoIncrement:=(OC0CQQQCQ0.OQOOQQCOQ0 and OC0CQQCCQ0)<>0;
OCCQQQQCQ0.Hidden:=OC0CQQQCQ0.OCOOQQCOQ0;
OCCQQQQCQ0.IsKey:=OC0CQQQCQ0.O0QOQQCOQ0;
if OCO0CO00Q0.GetProtocol.O0QQ0QQOQ0>=O0Q0CCCOQ0 then begin
OCCQQQQCQ0.Hidden:=OCCQQQQCQ0.Hidden or((OC0CQQQCQ0.OQOOQQCOQ0 and OQQCQQCCQ0)<>0);
OCCQQQQCQ0.IsKey:=OCCQQQQCQ0.IsKey or((OC0CQQQCQ0.OQOOQQCOQ0 and OCQCQQCCQ0)<>0);
end;
OCCQQQQCQ0.FieldDescKind:=OC0CQQQCQ0.OQ0OQQCOQ0;
OCCQQQQCQ0.IsTimestamp:=OC0CQQQCQ0.OQQOQQCOQ0;
OCCQQQQCQ0.Fixed:=OC0CQQQCQ0.OOOOQQCOQ0.OQO0CQCOQ0;
OCCQQQQCQ0.DataType:=OQ0CQQQCQ0;
if O0Q0O0CCQ0(OCO0CO00Q0.CmdContext).OQC0Q0CCQ0 and OC0CQQQCQ0.OOOOQQCOQ0.OCCCCQCOQ0 and(OC0CQQQCQ0.OCQ0QQCOQ0=OO0OCQCCQ0)then begin
OCCQQQQCQ0.Length:=0;
case OC0CQQQCQ0.OC0OQQCOQ0 of
OCOQOQCCQ0:
OCCQQQQCQ0.DataType:=dtBlob;
O0QQOQCCQ0:
OCCQQQQCQ0.DataType:=dtMemo;
OCQQOQCCQ0:
OCCQQQQCQ0.DataType:=dtWideMemo;
end;
end;
if(OCCQQQQCQ0.DataType=dtWideString)and not OQC0CQQCQ0 then
OCCQQQQCQ0.DataType:=dtString
else
if(OCCQQQQCQ0.DataType=dtWideMemo)and not(OQC0CQQCQ0 and OQ0OCQQCQ0)then
OCCQQQQCQ0.DataType:=dtMemo;
{$IFNDEF LITE}
{$IFDEF IS_UTF8}
if OQ0CQQQCQ0 in[dtString,dtExtString]then
OCCQQQQCQ0.DBLength:=OCQQCOOCQ0
else
{$ENDIF}
OCCQQQQCQ0.DBLength:=OCCQQQQCQ0.Length;
OCCQQQQCQ0.DBScale:=OCCQQQQCQ0.Scale;
OCCQQQQCQ0.DBType:=OC0OCQQCQ0(OQ0CQQQCQ0,OC0CQQQCQ0.OOOOQQCOQ0.OOOCCQCOQ0=OQOQ0QCOQ0,OC0CQQQCQ0.OOOOQQCOQ0.OQO0CQCOQ0,OCCQQQQCQ0.IsTimestamp,OCCQQQQCQ0.DBLength);
OQOCQQQCQ0:=GetMapFetchConverter(OCCQQQQCQ0.Name,OCCQQQQCQ0.DBType,OCCQQQQCQ0.DBLength,OCCQQQQCQ0.DBScale);
if OQOCQQQCQ0<>nil then
OCCQQQQCQ0.DataType:=OQOCQQQCQ0.InternalDataType;
{$ENDIF}
if OCCQQQQCQ0.DataType in[dtFMTBCD]then begin
if(OCCQQQQCQ0.Length>38)or(OCCQQQQCQ0.Length<=0)then
OCCQQQQCQ0.Length:=38;
if OCCQQQQCQ0.Scale>OCCQQQQCQ0.Length then
OCCQQQQCQ0.Scale:=OCCQQQQCQ0.Length;
end
else
if OCCQQQQCQ0.DataType=dtBCD then begin
if(OCCQQQQCQ0.Length>MaxBcdPrecision)or(OCCQQQQCQ0.Length<=0)then
OCCQQQQCQ0.Length:=MaxBcdPrecision
else
OCCQQQQCQ0.Length:=OCCQQQQCQ0.Length;
if OCCQQQQCQ0.Scale>MaxBcdScale then
OCCQQQQCQ0.Scale:=MaxBcdScale
else
OCCQQQQCQ0.Scale:=OCCQQQQCQ0.Scale;
end
else
if OCCQQQQCQ0.DataType in[dtString,dtWideString,dtVarBytes]then begin
if not FFlatBuffers and(OCCQQQQCQ0.Length>=FlatBufferLimit)then
case OCCQQQQCQ0.DataType of
dtString:
OCCQQQQCQ0.DataType:=dtExtString;
dtWideString:
OCCQQQQCQ0.DataType:=dtExtWideString;
dtVarBytes:
OCCQQQQCQ0.DataType:=dtExtVarBytes;
end;
end;
case OCCQQQQCQ0.DataType of
dtBCD,dtFmtBCD:begin
OCCQQQQCQ0.SubDataType:=sdtNumeric;
if OCO0CO00Q0.FSensibleBCDMapping and OCO0CO00Q0.CalcEnableBCD and(OC0CQQQCQ0.O0C0QQCOQ0<=MaxBCDPrecision-MaxBCDScale+1)and(OC0CQQQCQ0.OOC0QQCOQ0<=MaxBCDScale)then
OCCQQQQCQ0.DataType:=dtBCD
else
if OCO0CO00Q0.CalcEnableFMTBCD then
OCCQQQQCQ0.DataType:=dtFmtBCD
else
if not OCO0CO00Q0.FSensibleBCDMapping and OCO0CO00Q0.CalcEnableBCD then
OCCQQQQCQ0.DataType:=dtBCD
else
OCCQQQQCQ0.DataType:=dtFloat;
end;
dtString,dtWideString,dtExtString,dtExtWideString,dtMemo,dtWideMemo:begin
if OC0CQQQCQ0.OOOOQQCOQ0.OCQCCQCOQ0 then
OCCQQQQCQ0.SubDataType:=sdtWide;
if OC0CQQQCQ0.OOOOQQCOQ0.OQO0CQCOQ0 then
OCCQQQQCQ0.SubDataType:=OCCQQQQCQ0.SubDataType or dtFixedChar;
end;
dtSQLTimeStamp:begin
OCCQQQQCQ0.Length:=OO0Q0OCCQ0[OC0CQQQCQ0.OC0OQQCOQ0].OCOCCQCOQ0;
if not(OC0CQQQCQ0.OC0OQQCOQ0 in[OC0OQCCOQ0,O0OOQCCOQ0,OOOOQCCOQ0])then
OCCQQQQCQ0.Scale:=OO0Q0OCCQ0[OC0CQQQCQ0.OC0OQQCOQ0].O0QCCQCOQ0;
end;
dtBlob:
if OC0CQQQCQ0.OOOOQQCOQ0.OOCCCQCOQ0 then begin
OCCQQQQCQ0.SubDataType:=sdtMSUDT;
TMSFieldDesc(OCCQQQQCQ0).UDTCatalogname:=OC0CQQQCQ0.O0COQQCOQ0.OQQCQQCOQ0;
TMSFieldDesc(OCCQQQQCQ0).UDTSchemaname:=OC0CQQQCQ0.O0COQQCOQ0.OCQCQQCOQ0;
TMSFieldDesc(OCCQQQQCQ0).UDTName:=OC0CQQQCQ0.O0COQQCOQ0.O0CCQQCOQ0;
TMSFieldDesc(OCCQQQQCQ0).AssemblyTypename:=OC0CQQQCQ0.O0COQQCOQ0.OOCCQQCOQ0;
OCCQQQQCQ0.Length:=Word(OC0CQQQCQ0.OCQ0QQCOQ0);
{$IFNDEF LITE}
{$IFDEF MSWINDOWS}
if(TMSFieldDesc(OCCQQQQCQ0).UDTName<>'')and(TMSFieldDesc(OCCQQQQCQ0).AssemblyTypename<>'')then
TMSFieldDesc(OCCQQQQCQ0).UDTDispatcher:=TUDTDispatcher.Create;
{$ENDIF}
{$ENDIF}
end;
dtXml:begin
OCCQQQQCQ0.XMLSchemaCollectionCatalogName:=OC0CQQQCQ0.OOCOQQCOQ0.OCCCQQCOQ0;
OCCQQQQCQ0.XMLSchemaCollectionSchemaName:=OC0CQQQCQ0.OOCOQQCOQ0.O000QQCOQ0;
OCCQQQQCQ0.XMLSchemaCollectionName:=OC0CQQQCQ0.OOCOQQCOQ0.OO00QQCOQ0;
OCCQQQQCQ0.SubDataType:=sdtWide;
end;
dtGuid:
OCCQQQQCQ0.Length:=38;
end;
OCCQQQQCQ0.Size:=GetBufferSize(OCCQQQQCQ0.DataType,OCCQQQQCQ0.Length);
end;
procedure TTDS7RecordSet.InternalOpen(OO0QQQQCQ0:Boolean=False);
begin
{$IFNDEF LITE}
if IsServerCursor and(FSmartFetchState<>sfNone)then
DatabaseError(SSFAndServerCursors);
{$ENDIF}
if O00OCQQCQ0=ctBaseTable then
if not FReadOnly and FCursorUpdate then begin
FFlatBuffers:=True;
FFetchAll:=False;
FFetchRows:=1;
end;
inherited;
end;
procedure TTDS7RecordSet.InternalAppend(O0QCQQQCQ0:IntPtr);
var
OOQCQQQCQ0,OQQCQQQCQ0:Integer;
OCQCQQQCQ0:TFieldDesc;
O0CCQQQCQ0:Variant;
begin
if(OCO0CO00Q0.O0OC0QQCQ0 in ServerCursorTypes)and FCursorUpdate then begin
OQQCQQQCQ0:=0;
try
for OOQCQQQCQ0:=0 to FFields.Count-1 do begin
OCQCQQQCQ0:=FFields[OOQCQQQCQ0];
GetFieldAsVariant(OCQCQQQCQ0,O0QCQQQCQ0,O0CCQQQCQ0);
if(not VarIsEmpty(O0CCQQQCQ0)and not VarIsNull(O0CCQQQCQ0))or OCQCQQQCQ0.IsBlob then begin
OCO0CO00Q0.OC000O00Q0(OQQCQQQCQ0,OCQCQQQCQ0.Name,pdInput,OCQCQQQCQ0.DataType,O0CCQQQCQ0);
Inc(OQQCQQQCQ0);
end;
end;
Assert(FFields.Count>0);
OCO0CO00Q0.OC000QQCQ0(TMSFieldDesc(FFields[0]).TableInfo.TableName);
finally
for OOQCQQQCQ0:=0 to OQQCQQQCQ0-1 do
OCO0CO00Q0.Params.Delete(0);
end;
end
else
inherited;
if OCO0CO00Q0.O0OC0QQCQ0=ctKeySet then
Inc(FRecordCount);
end;
procedure TTDS7RecordSet.InternalUpdate(OCCCQQQCQ0:IntPtr);
var
O000QQQCQ0,OO00QQQCQ0:Integer;
OQ00QQQCQ0:TFieldDesc;
OC00QQQCQ0:Variant;
O0O0QQQCQ0:IntPtr;
begin
if(OCO0CO00Q0.O0OC0QQCQ0 in ServerCursorTypes)and FCursorUpdate then begin
OO00QQQCQ0:=0;
AllocRecBuf(O0O0QQQCQ0);
GetRecord(O0O0QQQCQ0);
if(OCO0CO00Q0.GetProtocol.O0QQ0QQOQ0<O0Q0CCCOQ0)and(OCO0CO00Q0.O0OC0QQCQ0 in[ctDynamic,ctBaseTable])then
OCO0CO00Q0.OOQ00QQCQ0;
try
for O000QQQCQ0:=0 to FFields.Count-1 do begin
OQ00QQQCQ0:=FFields[O000QQQCQ0];
if OQOOCO00Q0(OQ00QQQCQ0,O0O0QQQCQ0,OCCCQQQCQ0)or OQ00QQQCQ0.IsBlob then begin
GetFieldAsVariant(OQ00QQQCQ0,OCCCQQQCQ0,OC00QQQCQ0);
OCO0CO00Q0.OC000O00Q0(OO00QQQCQ0,OQ00QQQCQ0.Name,pdInput,OQ00QQQCQ0.DataType,OC00QQQCQ0);
Inc(OO00QQQCQ0);
end;
end;
Assert(FFields.Count>0);
OCO0CO00Q0.OOO00QQCQ0(TMSFieldDesc(FFields[0]).TableInfo.TableName);
finally
for O000QQQCQ0:=0 to OO00QQQCQ0-1 do
OCO0CO00Q0.Params.Delete(0);
FreeRecBuf(O0O0QQQCQ0);
end;
end
else
inherited;
end;
procedure TTDS7RecordSet.InternalDelete;
begin
if(OCO0CO00Q0.O0OC0QQCQ0 in ServerCursorTypes)and FCursorUpdate then begin
if(OCO0CO00Q0.GetProtocol.O0QQ0QQOQ0<O0Q0CCCOQ0)and(OCO0CO00Q0.O0OC0QQCQ0 in[ctDynamic,ctBaseTable])then
OCO0CO00Q0.OOQ00QQCQ0;
OCO0CO00Q0.OCO00QQCQ0;
end
else
inherited;
end;
function TTDS7RecordSet.GetProp(OQQ0CQQCQ0:integer;out OCQ0CQQCQ0:variant):boolean;
begin
Result:=True;
case OQQ0CQQCQ0 of
prCursorType:
OCQ0CQQCQ0:=Variant(O00OCQQCQ0);
prDisableMultipleResults:
OCQ0CQQCQ0:=False;
prUniqueRecords:
OCQ0CQQCQ0:={$IFNDEF LITE}True{$ELSE}False{$ENDIF};
prWideMemos:
OCQ0CQQCQ0:=OCC0CQQCQ0;
prWideStrings:
OCQ0CQQCQ0:=OQC0CQQCQ0;
prBulkExecuting:;
else
Result:=inherited GetProp(OQQ0CQQCQ0,OCQ0CQQCQ0);
end;
end;
function TTDS7RecordSet.SetProp(O0C0CQQCQ0:integer;const OOC0CQQCQ0:variant):boolean;
begin
Result:=True;
case O0C0CQQCQ0 of
prBaseTableName:;
prCursorType:begin
O00OCQQCQ0:=TMSCursorType(OOC0CQQCQ0);
if O00OCQQCQ0 in ServerCursorTypes then begin
FFetchAll:=False;
if(FIndexFieldNames<>'')and not CachedUpdates then
DatabaseError(SLocalSortingServerCursor);
end;
end;
prDisableMultipleResults:;
prHideSystemUniqueFields:;
prNotificationMessage:
OCO0CO00Q0.SetProp(prNotificationMessage,OOC0CQQCQ0);
prNotificationService:
OCO0CO00Q0.SetProp(prNotificationService,OOC0CQQCQ0);
prNotificationTimeout:
OCO0CO00Q0.SetProp(prNotificationTimeout,OOC0CQQCQ0);
prUniqueRecords:;
prWideMemos:
OCC0CQQCQ0:=OOC0CQQCQ0;
prWideStrings:
OQC0CQQCQ0:=OOC0CQQCQ0;
prRequestSQLObjects:;
prBulkExecuting:;
else
Result:=inherited SetProp(O0C0CQQCQ0,OOC0CQQCQ0);
end;
end;
function OQ00QOQCQ0(OC00QOQCQ0:IntPtr;O0O0QOQCQ0:TTDS7RecordSet;OOO0QOQCQ0:integer):Boolean;
begin
Result:=(Cardinal(Marshal.ReadByte(OC00QOQCQ0,O0O0QOQCQ0.DataSize+OOO0QOQCQ0))and 1)<>0;
end;
function TTDSTableTypeRecordSet.IsFullReopen:boolean;
begin
Result:=False;
end;
procedure TTDSTableTypeRecordSet.CreateFieldDescs;
function OQO0QQQCQ0(OCO0QQQCQ0:Word):Integer;
begin
case OCO0QQQCQ0 of
dtUnknown:
Result:=SizeOf_OleVariant;
dtInt8,dtUInt8:
Result:=sizeof(Byte);
dtInt16,dtWord:
Result:=sizeof(Word);
dtInt32,dtUInt32:
Result:=sizeof(Integer);
dtSingle:
Result:=sizeof(Single);
dtFloat:
Result:=sizeof(Double);
dtCurrency:
Result:=sizeof(Double);
dtDate:
Result:=sizeof(TDateTime);
dtTime:
Result:=sizeof(TDateTime);
dtDateTime:
Result:=16;
dtSQLTimeStamp:
Result:=27;
dtSQLTimeStampOffset:
Result:=34;
dtBoolean:
Result:=sizeof(WordBool);
dtInt64,dtUInt64:
Result:=sizeof(Int64);
dtXML:
Result:=SizeOf_OleVariant;
dtGuid:
Result:=38;
dtVariant:
Result:=SizeOf_OleVariant;
dtBCD:
Result:=SizeOf_TDBNumeric;
dtFmtBCD,dtExtended:
Result:=SizeOfTBcd*2;
dtTable:
Result:=sizeof(TObject);
else
raise Exception.Create('Size should be provided by CHARACTER_OCTET_LENGTH');
end;
end;
function O0Q0QQQCQ0(OOQ0QQQCQ0:Integer):Integer;
const
OQQ0QQQCQ0:array[O0QQCQCOQ0..OO0O0QCOQ0]of Integer=(
DBTYPE_GUID,DBTYPE_WSTR,DBTYPE_WSTR,DBTYPE_WSTR,DBTYPE_BOOL,DBTYPE_UI1,DBTYPE_I8,DBTYPE_BYTES,DBTYPE_BYTES,DBTYPE_BYTES,DBTYPE_STR,
DBTYPE_EMPTY,
DBTYPE_STR,DBTYPE_NUMERIC,DBTYPE_CY,DBTYPE_I4,DBTYPE_I2,DBTYPE_R8,DBTYPE_R4,DBTYPE_R8,DBTYPE_DATE,DBTYPE_DBTIME,DBTYPE_DBTIMESTAMP,DBTYPE_STR
);
begin
if(OOQ0QQQCQ0>=Low(OQQ0QQQCQ0))and(OOQ0QQQCQ0<=High(OQQ0QQQCQ0))then
Result:=OQQ0QQQCQ0[OOQ0QQQCQ0]
else
Result:=0;
end;
var
OCQ0QQQCQ0:TTDS7RecordSet;
O0C0QQQCQ0:IntPtr;
OOC0QQQCQ0,OQC0QQQCQ0,OCC0QQQCQ0,O00OQQQCQ0,OO0OQQQCQ0,OQ0OQQQCQ0,
OC0OQQQCQ0,O0OOQQQCQ0,OOOOQQQCQ0,OQOOQQQCQ0:integer;
OCOOQQQCQ0:integer;
O0QOQQQCQ0:TSqlFieldDesc;
OOQOQQQCQ0:SmallInt;
OQQOQQQCQ0:Word;
OCQOQQQCQ0:OCO0QQCOQ0;
O0COQQQCQ0,OOCOQQQCQ0,OQCOQQQCQ0:boolean;
OCCOQQQCQ0,O00QOOQCQ0,OO0QOOQCQ0:string;
OQ0QOOQCQ0:integer;
const
OC0QOOQCQ0:array[-11..12]of Boolean=(
False,False,False,False,True,True,True,False,False,False,False,
False,
False,True,True,True,True,True,True,False,False,False,False,False
);
begin
MSSQLInfo.SplitObjectName(OOO0QQQCQ0,OCCOQQQCQ0,O00QOOQCQ0,OO0QOOQCQ0);
if O00QOOQCQ0='' then
O00QOOQCQ0:=DefaultSDACSchema;
if OCCOQQQCQ0='' then
OCCOQQQCQ0:=OCO0CO00Q0.FConnection.Database;
OCQ0QQQCQ0:=TTDS7RecordSet.Create;
try
OCQ0QQQCQ0.SetConnection(OCO0CO00Q0.FConnection);
OCQ0QQQCQ0.SetProp(prFetchAll,True);
OCQ0QQQCQ0.OCO0CO00Q0.O00C0O00Q0:=Format('[%s].[sys].sp_table_type_columns_100',[OCCOQQQCQ0]);
OCQ0QQQCQ0.OCO0CO00Q0.FIsSProc:=True;
OCQ0QQQCQ0.OCO0CO00Q0.OC000O00Q0(0,'table_name',pdInput,dtWideString,OO0QOOQCQ0);
OCQ0QQQCQ0.OCO0CO00Q0.OC000O00Q0(1,'table_owner',pdInput,dtWideString,O00QOOQCQ0);
OCQ0QQQCQ0.Open;
OOC0QQQCQ0:=OCQ0QQQCQ0.GetFieldOffsetByName('ORDINAL_POSITION');
OQC0QQQCQ0:=OCQ0QQQCQ0.GetFieldOffsetByName('COLUMN_NAME');
OCC0QQQCQ0:=OCQ0QQQCQ0.GetFieldOffsetByName('DATA_TYPE');
O00OQQQCQ0:=OCQ0QQQCQ0.GetFieldOffsetByName('CHAR_OCTET_LENGTH');
OO0OQQQCQ0:=OCQ0QQQCQ0.GetFieldOffsetByName('LENGTH');
OQ0OQQQCQ0:=OCQ0QQQCQ0.GetFieldOffsetByName('PRECISION');
OC0OQQQCQ0:=OCQ0QQQCQ0.GetFieldOffsetByName('SCALE');
O0OOQQQCQ0:=OCQ0QQQCQ0.GetFieldOffsetByName('TABLE_NAME');
OOOOQQQCQ0:=OCQ0QQQCQ0.GetFieldOffsetByName('NULLABLE');
OQOOQQQCQ0:=OCQ0QQQCQ0.GetFieldOffsetByName('SS_DATA_TYPE');
OCO0CO00Q0.OQCQ0O00Q0.OO00QQQOQ0:=nil;
O0C0QQQCQ0:=nil;
OCQ0QQQCQ0.AllocRecBuf(O0C0QQQCQ0);
OCOOQQQCQ0:=0;
try
while True do begin
OCQ0QQQCQ0.GetNextRecord(O0C0QQQCQ0);
if OCQ0QQQCQ0.Eof then
Break;
SetLength(OCO0CO00Q0.OQCQ0O00Q0.OO00QQQOQ0,OCOOQQQCQ0+1);
OCQOQQQCQ0:=@OCO0CO00Q0.OQCQ0O00Q0.OO00QQQOQ0[OCOOQQQCQ0];
OCQOQQQCQ0.OQ0OQQCOQ0:=fdkData;
OCQOQQQCQ0.OQC0QQCOQ0:=Marshal.ReadInt32(O0C0QQQCQ0,OOC0QQQCQ0);
OCQOQQQCQ0.O00OQQCOQ0:=OCQOQQQCQ0.OQC0QQCOQ0;
OCQOQQQCQ0.OOQ0QQCOQ0:=string(Marshal.PtrToStringUni(PtrOffset(O0C0QQQCQ0,OQC0QQQCQ0)));
OCQOQQQCQ0.OQQ0QQCOQ0:=OCQOQQQCQ0.OOQ0QQCOQ0;
OQCOQQQCQ0:=Marshal.ReadByte(O0C0QQQCQ0,OOOOQQQCQ0)<>0;
OCQOQQQCQ0.O0C0QQCOQ0:=0;
OCQOQQQCQ0.OOC0QQCOQ0:=0;
OCQOQQQCQ0.OC0OQQCOQ0:=Marshal.ReadByte(O0C0QQQCQ0,OQOOQQQCQ0);
OOQOQQQCQ0:=Marshal.ReadInt16(O0C0QQQCQ0,OCC0QQQCQ0);
O0COQQQCQ0:=OCQOQQQCQ0.OC0OQQCOQ0 in[O0C0QCCOQ0,OOC0QCCOQ0,OQOQOQCCQ0];
OOCOQQQCQ0:=(OOQOQQQCQ0=OQQC0QCOQ0)or(OOQOQQQCQ0=OCQC0QCOQ0);
if OCQOQQQCQ0.OC0OQQCOQ0=O0OQOQCOQ0 then
OOQOQQQCQ0:=O0C00QCOQ0;
if(OOQOQQQCQ0>=Low(OC0QOOQCQ0))and(OOQOQQQCQ0<=High(OC0QOOQCQ0))and OC0QOOQCQ0[OOQOQQQCQ0]then begin
if not OQ00QOQCQ0(O0C0QQQCQ0,OCQ0QQQCQ0,6)then
OCQOQQQCQ0.O0C0QQCOQ0:=Word(Marshal.ReadInt32(O0C0QQQCQ0,OQ0OQQQCQ0));
if not OQ00QOQCQ0(O0C0QQQCQ0,OCQ0QQQCQ0,8)then
OCQOQQQCQ0.OOC0QQCOQ0:=Marshal.ReadInt16(O0C0QQQCQ0,OC0OQQQCQ0);
end;
if not ConvertOLEDBTypeToInternalFormat(O0Q0QQQCQ0(OOQOQQQCQ0),O0COQQQCQ0,OOCOQQQCQ0,
OCO0CO00Q0.CalcEnableBCD,OCO0CO00Q0.CalcEnableFMTBCD,False,
{$IFDEF LITE}0,0,{$ENDIF} OCQOQQQCQ0.O0C0QQCOQ0,OCQOQQQCQ0.OOC0QQCOQ0,
True,TMSSQLConnection(OCO0CO00Q0.FConnection).Options.WideMemos,True,OQQOQQQCQ0,prDirect)then
raise Exception.CreateFmt('Cannot convert OLEDB type %d to internal format',[OCQ0QQQCQ0.FieldByName('DATA_TYPE')]);
case OCQOQQQCQ0.OC0OQQCOQ0 of
O00OQCCOQ0:
case OOQOQQQCQ0 of
OQCO0QCOQ0:
OCQOQQQCQ0.OC0OQQCOQ0:=O0QOQCCOQ0;
O0QO0QCOQ0:
OCQOQQQCQ0.OC0OQQCOQ0:=O0COQCCOQ0;
OOQO0QCOQ0:
OCQOQQQCQ0.OC0OQQCOQ0:=OOCOQCCOQ0;
OCCO0QCOQ0:
OCQOQQQCQ0.OC0OQQCOQ0:=OCQQOQCOQ0;
end;
OQOQOQCOQ0:
if OOQOQQQCQ0=OCCC0QCOQ0 then
OCQOQQQCQ0.OC0OQQCOQ0:=OCCOQCCOQ0
else
OCQOQQQCQ0.OC0OQQCOQ0:=OQ0QOQCOQ0;
OOOQOQCOQ0:
if OOQOQQQCQ0=OCCO0QCOQ0 then
OCQOQQQCQ0.OC0OQQCOQ0:=OCQQOQCOQ0
else
OCQOQQQCQ0.OC0OQQCOQ0:=O0OQOQCOQ0;
OCQOQCCOQ0:
OCQOQQQCQ0.OC0OQQCOQ0:=OC0QOQCOQ0;
OO0OQCCOQ0:
case OOQOQQQCQ0 of
OQQC0QCOQ0:
OCQOQQQCQ0.OC0OQQCOQ0:=OQQQOQCCQ0;
OO0O0QCOQ0:
OCQOQQQCQ0.OC0OQQCOQ0:=O0QQOQCCQ0;
OCQC0QCOQ0:
OCQOQQQCQ0.OC0OQQCOQ0:=O0CQOQCCQ0;
O0OO0QCOQ0:
OCQOQQQCQ0.OC0OQQCOQ0:=OCQQOQCCQ0;
end;
OOC0QCCOQ0:
if OOQOQQQCQ0=OOOO0QCOQ0 then
OCQOQQQCQ0.OC0OQQCOQ0:=OQOQOQCCQ0;
OCC0QCCOQ0:
case OOQOQQQCQ0 of
OOO00QCOQ0:
OCQOQQQCQ0.OC0OQQCOQ0:=OOQQOQCCQ0;
OO0QCQCOQ0:
OCQOQQQCQ0.OC0OQQCOQ0:=OCOQOQCCQ0;
OOC00QCOQ0:
OCQOQQQCQ0.OC0OQQCOQ0:=OQC0QCCOQ0;
end;
end;
if OQ00QOQCQ0(O0C0QQQCQ0,OCQ0QQQCQ0,15)then begin
if not OQ00QOQCQ0(O0C0QQQCQ0,OCQ0QQQCQ0,7)and(OCQOQQQCQ0.OC0OQQCOQ0 in[O00OQCCOQ0,OC0QOQCOQ0])then begin
OQ0QOOQCQ0:=Marshal.ReadInt32(O0C0QQQCQ0,OO0OQQQCQ0);
if OQ0QOOQCQ0<0 then
raise Exception.Create('pFieldInfo.Size < 0')
else
if OQ0QOOQCQ0=0 then
OQ0QOOQCQ0:=OQO0QQQCQ0(OQQOQQQCQ0);
OCQOQQQCQ0.OCQ0QQCOQ0:=Word(OQ0QOOQCQ0);
end
else
OCQOQQQCQ0.OCQ0QQCOQ0:=OQO0QQQCQ0(OQQOQQQCQ0)
end
else begin
OQ0QOOQCQ0:=Marshal.ReadInt32(O0C0QQQCQ0,O00OQQQCQ0);
if OQ0QOOQCQ0<0 then
raise Exception.Create('pFieldInfo.Size < 0')
else
if OQ0QOOQCQ0=0 then
OQ0QOOQCQ0:=OQO0QQQCQ0(OQQOQQQCQ0);
OCQOQQQCQ0.OCQ0QQCOQ0:=Cardinal(OQ0QOOQCQ0);
end;
if not OQ00QOQCQ0(O0C0QQQCQ0,OCQ0QQQCQ0,2)then begin
SetLength(OCO0CO00Q0.OQCQ0O00Q0.OQ00QQQOQ0,Length(OCO0CO00Q0.OQCQ0O00Q0.OQ00QQQOQ0)+1);
OCO0CO00Q0.OQCQ0O00Q0.OQ00QQQOQ0[High(OCO0CO00Q0.OQCQ0O00Q0.OQ00QQQOQ0)]:=string(Marshal.PtrToStringUni(PtrOffset(O0C0QQQCQ0,O0OOQQQCQ0)));
end;
OCQOQQQCQ0.OQOOQQCOQ0:=0;
OCQOQQQCQ0.OQOOQQCOQ0:=OCQOQQQCQ0.OQOOQQCOQ0 or OQ0CQQCCQ0;
if OQCOQQQCQ0 then
OCQOQQQCQ0.OQOOQQCOQ0:=OCQOQQQCQ0.OQOOQQCOQ0 or OCCQQQCCQ0;
OCQOQQQCQ0.OOOOQQCOQ0:=@OO0Q0OCCQ0[OCQOQQQCQ0.OC0OQQCOQ0];
Assert(OCQOQQQCQ0.OOOOQQCOQ0.OQ0CCQCOQ0<>'');
O0QOQQQCQ0:=TSqlFieldDesc(CreateFieldDesc);
O0QOQQQCQ0.IsLong:=O0COQQQCQ0;
O0OCO000Q0(O0QOQQQCQ0,OCOOQQQCQ0);
if O0QOQQQCQ0<>nil then
FFields.Add(O0QOQQQCQ0);
Inc(OCOOQQQCQ0);
end;
finally
OCQ0QQQCQ0.FreeRecBuf(O0C0QQQCQ0);
end;
finally
OCQ0QQQCQ0.Free;
end;
if FFields.Count=0 then
raise Exception.Create(STableTypeNotSupported);
end;
procedure TTDSTableTypeRecordSet.O0OQOOQCQ0;
begin
OCC0CO00Q0:=False;
FFlatBuffers:=True;
FFetchAll:=False;
FFetchRows:=1;
OCO0CO00Q0.FCursorState:=csExecuted;
OCO0CO00Q0.CmdContext.OOC00OQOQ0:=OCO0CO00Q0.GetProtocol;
end;
procedure TTDSTableTypeRecordSet.InternalOpen(OO0QQQQCQ0:boolean=False);
begin
O0OQOOQCQ0;
OCO0CO00Q0.CommandType:=ctUnknown;
O00OCQQCQ0:=ctDefaultResultSet;
CachedUpdates:=True;
LocalUpdate:=True;
inherited;
end;
procedure TTDSTableTypeRecordSet.ExplicitInitFields;
var
OCOQOOQCQ0:boolean;
begin
if OCO0CO00Q0.CommandType=ctUnknown then begin
O0OQOOQCQ0;
O00OCQQCQ0:=ctDefaultResultSet;
OCOQOOQCQ0:=True;
end
else
OCOQOOQCQ0:=False;
try
inherited;
finally
if OCOQOOQCQ0 then begin
OCO0CO00Q0.FCursorState:=csInactive;
OCO0CO00Q0.CommandType:=ctUnknown;
end;
end;
end;
procedure TTDSTableTypeRecordSet.InternalPrepare;
begin
end;
function TTDSTableTypeRecordSet.FetchingAccessible(OQOQOOQCQ0:boolean):boolean;
begin
Result:=False;
end;
function TTDSTableTypeRecordSet.OOOQOOQCQ0:TTDS7RecordSet;
begin
O0OQOOQCQ0;
O00OCQQCQ0:=TMSCursorType(ctTableType);
Result:=Self as TTDS7RecordSet;
end;
function TTDSTableTypeRecordSet.SetProp(O0C0CQQCQ0:integer;const OOC0CQQCQ0:variant):boolean;
begin
Result:=True;
case O0C0CQQCQ0 of
prTableTypeName:
OOO0QQQCQ0:=OOC0CQQCQ0;
else
Result:=inherited SetProp(O0C0CQQCQ0,OOC0CQQCQ0);
end;
end;
{$IFNDEF LITE}
constructor TTDS7MetaData.Create;
begin
inherited;
O0QQOOQCQ0:='sys';
end;
function TTDS7MetaData.OOQQOOQCQ0(const OQQQOOQCQ0:string):string;
begin
Result:=Trim(OQQQOOQCQ0);
if Result='' then
Result:='NULL'
else
Result:=''''+Result+'''';
end;
procedure TTDS7MetaData.OCQQOOQCQ0;
begin
FMemDataHelper.AllocBuffer;
FRecordSetHelper.AllocBuffer;
while FRecordSetHelper.NextRecord do begin
FMemDataHelper.InitRecord;
OQ0Q0OQCQ0;
FMemDataHelper.AppendRecord;
end;
end;
function TTDS7MetaData.CreateRecordSet:TCRRecordSet;
begin
FRecordSet:=TTDS7RecordSet.Create;
Result:=FRecordSet;
end;
function TTDS7MetaData.O0CQOOQCQ0(OOCQOOQCQ0:TStrings;const OQCQOOQCQ0,OCCQOOQCQ0:string):TData;
var
O00COOQCQ0,OO0COOQCQ0,OQ0COOQCQ0,OC0COOQCQ0,O0OCOOQCQ0:string;
OOOCOOQCQ0:TStringList;
OQOCOOQCQ0:integer;
begin
O00COOQCQ0:=OOQQOOQCQ0(OOCQOOQCQ0.Values['TABLE_SCHEMA']);
OQ0COOQCQ0:=UpperCase(Trim(OOCQOOQCQ0.Values['SCOPE']));
OO0COOQCQ0:=Trim(OOCQOOQCQ0.Values['TABLE_TYPE']);
if(OO0COOQCQ0='')and(OQ0COOQCQ0='LOCAL')then
OO0COOQCQ0:='TABLE,VIEW';
OOOCOOQCQ0:=TStringList.Create;
try
ParseTypes(OO0COOQCQ0,OOOCOOQCQ0);
CreateTablesFields;
FMemData.Open;
for OQOCOOQCQ0:=0 to OOOCOOQCQ0.Count-1 do begin
O0OCOOQCQ0:=OOOCOOQCQ0[OQOCOOQCQ0];
OC0COOQCQ0:=Format(OQCQOOQCQ0,[O00COOQCQ0]);
if O0OCOOQCQ0<>'' then
OC0COOQCQ0:=Format(OCCQOOQCQ0,[OC0COOQCQ0,O0OCOOQCQ0]);
FRecordSet.SetSQL(OC0COOQCQ0);
FRecordSet.Open;
OCQQOOQCQ0;
FRecordSet.Close;
end;
finally
OOOCOOQCQ0.Free;
end;
FMemData.SetToBegin;
Result:=FMemData;
end;
function TTDS7MetaData.OCOCOOQCQ0(O0QCOOQCQ0:array of Integer):TData;
const
OOQCOOQCQ0=1;
OQQCOOQCQ0=2;
OCQCOOQCQ0=3;
O0CCOOQCQ0=4;
OOCCOOQCQ0=5;
OQCCOOQCQ0=6;
OCCCOOQCQ0=7;
O000OOQCQ0=8;
OO00OOQCQ0=9;
OQ00OOQCQ0=10;
var
OC00OOQCQ0,
O0O0OOQCQ0,
OOO0OOQCQ0,
OQO0OOQCQ0,
OCO0OOQCQ0,
O0Q0OOQCQ0,
OOQ0OOQCQ0,
OQQ0OOQCQ0,
OCQ0OOQCQ0:Integer;
begin
OC00OOQCQ0:=O0QCOOQCQ0[0];
O0O0OOQCQ0:=O0QCOOQCQ0[1];
OOO0OOQCQ0:=O0QCOOQCQ0[2];
OQO0OOQCQ0:=O0QCOOQCQ0[3];
OCO0OOQCQ0:=O0QCOOQCQ0[4];
O0Q0OOQCQ0:=O0QCOOQCQ0[5];
OOQ0OOQCQ0:=O0QCOOQCQ0[6];
OQQ0OOQCQ0:=O0QCOOQCQ0[7];
OCQ0OOQCQ0:=O0QCOOQCQ0[8];
CreateProcedureParametersFields;
FMemData.Open;
FMemDataHelper.AllocBuffer;
FRecordSetHelper.AllocBuffer;
while FRecordSetHelper.NextRecord do
if not VarIsNull(FRecordSetHelper.FieldValues[OQO0OOQCQ0])then begin
FMemDataHelper.InitRecord;
CopyRecord(
[OC00OOQCQ0,O0O0OOQCQ0,OOO0OOQCQ0,OQO0OOQCQ0,OCO0OOQCQ0,O0Q0OOQCQ0,OOQ0OOQCQ0,OQQ0OOQCQ0,OCQ0OOQCQ0],
[OOQCOOQCQ0,OQQCOOQCQ0,OCQCOOQCQ0,O0CCOOQCQ0,OOCCOOQCQ0,OCCCOOQCQ0,O000OOQCQ0,OO00OOQCQ0,OQ00OOQCQ0]);
FMemDataHelper.FieldValues[OQCCOOQCQ0]:='';
FMemDataHelper.AppendRecord;
end;
FRecordSet.Close;
FMemData.SetToBegin;
Result:=FMemData;
end;
function TTDS7MetaData.O0C0OOQCQ0(OOC0OOQCQ0:TStrings;
const OQC0OOQCQ0:string;OCC0OOQCQ0:array of Integer):TData;
const
O00OOOQCQ0=1;
OO0OOOQCQ0=2;
OQ0OOOQCQ0=3;
OC0OOOQCQ0=4;
O0OOOOQCQ0=5;
OOOOOOQCQ0=6;
OQOOOOQCQ0=7;
var
OCOOOOQCQ0,O0QOOOQCQ0,OOQOOOQCQ0,OQQOOOQCQ0:string;
OCQOOOQCQ0:boolean;
O0COOOQCQ0:TStringArray;
OOCOOOQCQ0,
OQCOOOQCQ0,
OCCOOOQCQ0,
O00Q0OQCQ0,
OO0Q0OQCQ0:Integer;
begin
OOCOOOQCQ0:=OCC0OOQCQ0[0];
OQCOOOQCQ0:=OCC0OOQCQ0[1];
OCCOOOQCQ0:=OCC0OOQCQ0[2];
O00Q0OQCQ0:=OCC0OOQCQ0[6];
OO0Q0OQCQ0:=OCC0OOQCQ0[7];
OCOOOOQCQ0:=OOC0OOQCQ0.Values['TABLE_SCHEMA'];
O0QOOOQCQ0:=UpperCase(Trim(OOC0OOQCQ0.Values['SCOPE']));
OCQOOOQCQ0:=O0QOOOQCQ0='LOCAL';
SetLength(O0COOOQCQ0,0);
if Trim(OCOOOOQCQ0)='' then
OCOOOOQCQ0:='null';
FRecordSet.SetSQL(Format(OQC0OOQCQ0,[OCOOOOQCQ0]));
FRecordSet.Open;
CreateProceduresFields;
FMemData.Open;
FMemDataHelper.AllocBuffer;
FRecordSetHelper.AllocBuffer;
while FRecordSetHelper.NextRecord do begin
OOQOOOQCQ0:=VarToStr(FRecordSetHelper.FieldValues[OQCOOOQCQ0]);
if not OCQOOOQCQ0 or(OOQOOOQCQ0<>'sys')then begin
FMemDataHelper.InitRecord;
FMemDataHelper.FieldValues[O00OOOQCQ0]:=FRecordSetHelper.FieldValues[OOCOOOQCQ0];
FMemDataHelper.FieldValues[OO0OOOQCQ0]:=OOQOOOQCQ0;
OQQOOOQCQ0:=VarToStr(FRecordSetHelper.FieldValues[OCCOOOQCQ0]);
O0COOOQCQ0:=SplitString(OQQOOOQCQ0,';');
if Length(O0COOOQCQ0)>0 then
FMemDataHelper.FieldValues[OQ0OOOQCQ0]:=O0COOOQCQ0[0]
else
FMemDataHelper.FieldValues[OQ0OOOQCQ0]:=OQQOOOQCQ0;
FMemDataHelper.FieldValues[OC0OOOQCQ0]:='PROCEDURE';
if O00Q0OQCQ0>=0 then
FMemDataHelper.FieldValues[O0OOOOQCQ0]:=FRecordSetHelper.FieldValues[O00Q0OQCQ0];
if OO0Q0OQCQ0>=0 then
FMemDataHelper.FieldValues[OOOOOOQCQ0]:=FRecordSetHelper.FieldValues[OO0Q0OQCQ0];
if Length(O0COOOQCQ0)>1 then
FMemDataHelper.FieldValues[OQOOOOQCQ0]:=StrToInt(O0COOOQCQ0[1])
else
FMemDataHelper.FieldValues[OQOOOOQCQ0]:=1;
FMemDataHelper.AppendRecord;
end;
end;
FRecordSet.Close;
FMemData.SetToBegin;
Result:=FMemData;
end;
function TTDS7MetaData.GetColumns(OOOC0OQCQ0:TStrings):TData;
var
OQOC0OQCQ0,OCOC0OQCQ0,O0QC0OQCQ0:string;
OOQC0OQCQ0:Variant;
const
OQQC0OQCQ0='exec %s.sp_columns_rowset %s, %s, %s';
OCQC0OQCQ0=1;
O0CC0OQCQ0=2;
OOCC0OQCQ0=3;
OQCC0OQCQ0=4;
OCCC0OQCQ0=7;
O0000OQCQ0=12;
OO000OQCQ0=14;
OQ000OQCQ0=15;
OC000OQCQ0=16;
O0O00OQCQ0=17;
OOO00OQCQ0=11;
OQO00OQCQ0=9;
OCO00OQCQ0=1;
O0Q00OQCQ0=2;
OOQ00OQCQ0=3;
OQQ00OQCQ0=4;
OCQ00OQCQ0=5;
O0C00OQCQ0=6;
OOC00OQCQ0=7;
OQC00OQCQ0=8;
OCC00OQCQ0=9;
O00O0OQCQ0=10;
OO0O0OQCQ0=11;
begin
OQOC0OQCQ0:=OOQQOOQCQ0(OOOC0OQCQ0.Values['TABLE_SCHEMA']);
OCOC0OQCQ0:=OOQQOOQCQ0(OOOC0OQCQ0.Values['TABLE_NAME']);
O0QC0OQCQ0:=OOQQOOQCQ0(OOOC0OQCQ0.Values['COLUMN_NAME']);
FRecordSet.SetSQL(Format(OQQC0OQCQ0,[O00OCOQCQ0,OCOC0OQCQ0,OQOC0OQCQ0,O0QC0OQCQ0]));
FRecordSet.Open;
CreateColumnsFields;
FMemData.Open;
FMemDataHelper.AllocBuffer;
FRecordSetHelper.AllocBuffer;
while FRecordSetHelper.NextRecord do begin
FMemDataHelper.InitRecord;
CopyRecord([OCQC0OQCQ0,O0CC0OQCQ0,OOCC0OQCQ0,OQCC0OQCQ0,OCCC0OQCQ0,O0000OQCQ0,OO000OQCQ0,OC000OQCQ0,O0O00OQCQ0],
[OCO00OQCQ0,O0Q00OQCQ0,OOQ00OQCQ0,OQQ00OQCQ0,OCQ00OQCQ0,O0C00OQCQ0,OOC00OQCQ0,OQC00OQCQ0,OCC00OQCQ0]);
OOQC0OQCQ0:=FRecordSetHelper.FieldValues[OOO00OQCQ0];
if Boolean(OOQC0OQCQ0)then
FMemDataHelper.FieldValues[O00O0OQCQ0]:=1
else
FMemDataHelper.FieldValues[O00O0OQCQ0]:=0;
FMemDataHelper.FieldValues[OO0O0OQCQ0]:=FRecordSetHelper.FieldValues[OQO00OQCQ0];
FMemDataHelper.AppendRecord;
end;
FRecordSet.Close;
FMemData.SetToBegin;
Result:=FMemData;
end;
function TTDS7MetaData.GetConstraints(OCO0COQCQ0:TStrings):TData;
var
O0Q0COQCQ0,OOQ0COQCQ0,OQQ0COQCQ0,OCQ0COQCQ0,O0C0COQCQ0:string;
const
OOC0COQCQ0='exec %s.sp_table_constraints_rowset %s, %s, %s, %s, %s, %s, %s';
begin
O0Q0COQCQ0:=OOQQOOQCQ0(OCO0COQCQ0.Values['TABLE_CATALOG']);
OOQ0COQCQ0:=OOQQOOQCQ0(OCO0COQCQ0.Values['TABLE_SCHEMA']);
OQQ0COQCQ0:=OOQQOOQCQ0(OCO0COQCQ0.Values['TABLE_NAME']);
OCQ0COQCQ0:=OOQQOOQCQ0(OCO0COQCQ0.Values['CONSTRAINT_NAME']);
O0C0COQCQ0:=trim(OCO0COQCQ0.Values['CONSTRAINT_TYPE']);
if O0C0COQCQ0='' then
O0C0COQCQ0:='NULL'
else
O0C0COQCQ0:=''''+UpperCase(StringReplace(O0C0COQCQ0,',',' ',[rfReplaceAll]))+'''';
FRecordSet.SetSQL(Format(OOC0COQCQ0,[O00OCOQCQ0,OQQ0COQCQ0,OOQ0COQCQ0,O0Q0COQCQ0,OCQ0COQCQ0,'NULL','NULL',O0C0COQCQ0]));
FRecordSet.Open;
Result:=FRecordSet;
end;
function TTDS7MetaData.GetDatabases(OCC0COQCQ0:TStrings):TData;
begin
FRecordSet.SetSQL(Format('EXEC %s.sp_databases',[O00OCOQCQ0]));
FRecordSet.Open;
Result:=FRecordSet;
end;
function TTDS7MetaData.GetIndexColumns(OCCQCOQCQ0:TStrings):TData;
const
O00CCOQCQ0='exec %s.sp_indexes_rowset %s, %s, %s';
OO0CCOQCQ0=1;
OQ0CCOQCQ0=2;
OC0CCOQCQ0=3;
O0OCCOQCQ0=8;
OOOCCOQCQ0=6;
OQOCCOQCQ0=17;
OCOCCOQCQ0=18;
O0QCCOQCQ0=14;
OOQCCOQCQ0=1;
OQQCCOQCQ0=2;
OCQCCOQCQ0=3;
O0CCCOQCQ0=4;
OOCCCOQCQ0=5;
OQCCCOQCQ0=6;
OCCCCOQCQ0=7;
O000COQCQ0=8;
OO00COQCQ0=9;
var
OQ00COQCQ0,OC00COQCQ0,O0O0COQCQ0,OOO0COQCQ0:string;
begin
OQ00COQCQ0:=OOQQOOQCQ0(OCCQCOQCQ0.Values['TABLE_SCHEMA']);
OC00COQCQ0:=Trim(OCCQCOQCQ0.Values['TABLE_NAME']);
if OC00COQCQ0='' then
raise Exception.CreateFmt(SRestrictionMustBeSet,['TABLE_NAME']);
O0O0COQCQ0:=OOQQOOQCQ0(OCCQCOQCQ0.Values['INDEX_NAME']);
FRecordSet.SetSQL(Format(O00CCOQCQ0,[O00OCOQCQ0,OC00COQCQ0,O0O0COQCQ0,OQ00COQCQ0]));
FRecordSet.Open;
CreateIndexColumnsFields;
FMemData.Open;
FMemDataHelper.AllocBuffer;
FRecordSetHelper.AllocBuffer;
while FRecordSetHelper.NextRecord do
if not VarIsNull(FRecordSetHelper.FieldValues[OOOCCOQCQ0])then begin
FMemDataHelper.InitRecord;
CopyRecord(
[OO0CCOQCQ0,OQ0CCOQCQ0,OC0CCOQCQ0,OO0CCOQCQ0,OQ0CCOQCQ0,OOOCCOQCQ0,OCOCCOQCQ0,OQOCCOQCQ0],
[OOQCCOQCQ0,OQQCCOQCQ0,OCQCCOQCQ0,O0CCCOQCQ0,OOCCCOQCQ0,OQCCCOQCQ0,OCCCCOQCQ0,O000COQCQ0]);
OOO0COQCQ0:=FRecordSetHelper.FieldValues[O0QCCOQCQ0];
if OOO0COQCQ0='0' then
OOO0COQCQ0:='ASC'
else
OOO0COQCQ0:='DESC';
FMemDataHelper.FieldValues[OO00COQCQ0]:=OOO0COQCQ0;
FMemDataHelper.AppendRecord;
end;
FRecordSet.Close;
FMemData.SetToBegin;
Result:=FMemData;
end;
function TTDS7MetaData.GetTables(OO0C0OQCQ0:TStrings):TData;
const
OQ0C0OQCQ0='exec sys.sp_tables_rowset2 %s';
OC0C0OQCQ0='%s, ''%s''';
begin
Result:=O0CQOOQCQ0(OO0C0OQCQ0,OQ0C0OQCQ0,OC0C0OQCQ0);
end;
function TTDS7MetaData.GetProcedures(OC0O0OQCQ0:TStrings):TData;
const
O0OO0OQCQ0='exec sys.sp_procedures_rowset2 %s';
OOOO0OQCQ0=1;
OQOO0OQCQ0=2;
OCOO0OQCQ0=3;
O0QO0OQCQ0=4;
OOQO0OQCQ0=5;
OQQO0OQCQ0=6;
OCQO0OQCQ0=7;
O0CO0OQCQ0=8;
begin
Result:=O0C0OOQCQ0(OC0O0OQCQ0,O0OO0OQCQ0,
[OOOO0OQCQ0,OQOO0OQCQ0,OCOO0OQCQ0,O0QO0OQCQ0,OOQO0OQCQ0,OQQO0OQCQ0,OCQO0OQCQ0,O0CO0OQCQ0]);
end;
function TTDS7MetaData.GetProcedureParameters(OQCO0OQCQ0:TStrings):TData;
const
OCCO0OQCQ0='exec sys.sp_procedure_params_managed %s, NULL, %s, %s';
O00QCOQCQ0='exec sys.sp_procedure_params_100_rowset2 %s, %s';
OO0QCOQCQ0=1;
OQ0QCOQCQ0=2;
OC0QCOQCQ0=3;
O0OQCOQCQ0=4;
OOOQCOQCQ0=5;
OQOQCOQCQ0=10;
OCOQCOQCQ0=12;
O0QQCOQCQ0=13;
OOQQCOQCQ0=14;
var
OQQQCOQCQ0,OCQQCOQCQ0,O0CQCOQCQ0:string;
OOCQCOQCQ0:TStringArray;
begin
OQQQCOQCQ0:=OOQQOOQCQ0(OQCO0OQCQ0.Values['PROCEDURE_SCHEMA']);
OCQQCOQCQ0:=OQCO0OQCQ0.Values['PROCEDURE_NAME'];
O0CQCOQCQ0:=OOQQOOQCQ0(OQCO0OQCQ0.Values['PARAMETER_NAME']);
OOCQCOQCQ0:=SplitString(OCQQCOQCQ0,';');
if Length(OOCQCOQCQ0)>0 then
OCQQCOQCQ0:=OOQQOOQCQ0(OOCQCOQCQ0[0]);
if OCQQCOQCQ0='' then
FRecordSet.SetSQL(Format(O00QCOQCQ0,[OQQQCOQCQ0,O0CQCOQCQ0]))
else
FRecordSet.SetSQL(Format(OCCO0OQCQ0,[OCQQCOQCQ0,OQQQCOQCQ0,O0CQCOQCQ0]));
FRecordSet.Open;
Result:=OCOCOOQCQ0([OO0QCOQCQ0,OQ0QCOQCQ0,OC0QCOQCQ0,O0OQCOQCQ0,OOOQCOQCQ0,
OQOQCOQCQ0,OCOQCOQCQ0,O0QQCOQCQ0,OOQQCOQCQ0]);
end;
procedure TTDS7MetaData.OQ0Q0OQCQ0;
const
OC0Q0OQCQ0=1;
O0OQ0OQCQ0=2;
OOOQ0OQCQ0=3;
OQOQ0OQCQ0=4;
OCOQ0OQCQ0=8;
O0QQ0OQCQ0=9;
OOQQ0OQCQ0=1;
OQQQ0OQCQ0=2;
OCQQ0OQCQ0=3;
O0CQ0OQCQ0=4;
OOCQ0OQCQ0=5;
OQCQ0OQCQ0=6;
begin
CopyRecord([OC0Q0OQCQ0,O0OQ0OQCQ0,OOOQ0OQCQ0,OQOQ0OQCQ0,OCOQ0OQCQ0,O0QQ0OQCQ0],
[OOQQ0OQCQ0,OQQQ0OQCQ0,OCQQ0OQCQ0,O0CQ0OQCQ0,OOCQ0OQCQ0,OQCQ0OQCQ0]);
end;
constructor TTDS7MetaData2000.Create;
begin
inherited;
O0QQOOQCQ0:='dbo';
end;
procedure TTDS7MetaData2000.OQ0Q0OQCQ0;
const
OC0Q0OQCQ0=1;
O0OQ0OQCQ0=2;
OOOQ0OQCQ0=3;
OQOQ0OQCQ0=4;
OOQQ0OQCQ0=1;
OQQQ0OQCQ0=2;
OCQQ0OQCQ0=3;
O0CQ0OQCQ0=4;
OOCQ0OQCQ0=5;
OQCQ0OQCQ0=6;
begin
CopyRecord([OC0Q0OQCQ0,O0OQ0OQCQ0,OOOQ0OQCQ0,OQOQ0OQCQ0],
[OOQQ0OQCQ0,OQQQ0OQCQ0,OCQQ0OQCQ0,O0CQ0OQCQ0]);
FMemDataHelper.FieldValues[OOCQ0OQCQ0]:=Null;
FMemDataHelper.FieldValues[OQCQ0OQCQ0]:=Null;
end;
function TTDS7MetaData2000.GetTables(OO0C0OQCQ0:TStrings):TData;
const
OQ0C0OQCQ0='exec dbo.sp_tables null, %s';
OC0C0OQCQ0='%s, null, "''%s''"';
begin
Result:=O0CQOOQCQ0(OO0C0OQCQ0,OQ0C0OQCQ0,OC0C0OQCQ0);
end;
function TTDS7MetaData2000.GetProcedures(OC0O0OQCQ0:TStrings):TData;
const
O0OO0OQCQ0='exec dbo.sp_stored_procedures null, %s';
OOOO0OQCQ0=1;
OQOO0OQCQ0=2;
OCOO0OQCQ0=3;
O0QO0OQCQ0=4;
OOQO0OQCQ0=5;
OQQO0OQCQ0=6;
OCQO0OQCQ0=-1;
O0CO0OQCQ0=-1;
begin
Result:=O0C0OOQCQ0(OC0O0OQCQ0,O0OO0OQCQ0,
[OOOO0OQCQ0,OQOO0OQCQ0,OCOO0OQCQ0,O0QO0OQCQ0,OOQO0OQCQ0,OQQO0OQCQ0,OCQO0OQCQ0,O0CO0OQCQ0]);
end;
function TTDS7MetaData2000.GetProcedureParameters(OQCO0OQCQ0:TStrings):TData;
const
OCCO0OQCQ0='exec dbo.sp_sproc_columns %s, %s, NULL, %s';
OO0QCOQCQ0=1;
OQ0QCOQCQ0=2;
OC0QCOQCQ0=3;
O0OQCOQCQ0=4;
OOOQCOQCQ0=5;
OQOQCOQCQ0=18;
OCOQCOQCQ0=9;
O0QQCOQCQ0=8;
OOQQCOQCQ0=10;
var
OQQQCOQCQ0,OCQQCOQCQ0,O0CQCOQCQ0:string;
OOCQCOQCQ0:TStringArray;
begin
OQQQCOQCQ0:=OOQQOOQCQ0(OQCO0OQCQ0.Values['PROCEDURE_SCHEMA']);
OCQQCOQCQ0:=OQCO0OQCQ0.Values['PROCEDURE_NAME'];
O0CQCOQCQ0:=OOQQOOQCQ0(OQCO0OQCQ0.Values['PARAMETER_NAME']);
OOCQCOQCQ0:=SplitString(OCQQCOQCQ0,';');
if Length(OOCQCOQCQ0)>0 then
OCQQCOQCQ0:=OOQQOOQCQ0(OOCQCOQCQ0[0]);
if Trim(OQQQCOQCQ0)='' then
OCQQCOQCQ0:='NULL';
if Trim(OCQQCOQCQ0)='' then
OCQQCOQCQ0:='NULL';
FRecordSet.SetSQL(Format(OCCO0OQCQ0,[OCQQCOQCQ0,OQQQCOQCQ0,O0CQCOQCQ0]));
FRecordSet.Open;
Result:=OCOCOOQCQ0([OO0QCOQCQ0,OQ0QCOQCQ0,OC0QCOQCQ0,O0OQCOQCQ0,OOOQCOQCQ0,
OQOQCOQCQ0,OCOQCOQCQ0,O0QQCOQCQ0,OOQQCOQCQ0]);
end;
{$ENDIF LITE}
function TTDS7Loader.SetProp(O0C0CQQCQ0:integer;const OOC0CQQCQ0:variant):boolean;
begin
Result:=True;
case O0C0CQQCQ0 of
prKeepIdentity:
OO0OCOQCQ0:=OOC0CQQCQ0;
prKeepNulls:
OQ0OCOQCQ0:=OOC0CQQCQ0;
prRowsPerBatch:
OQCCO000Q0:=OOC0CQQCQ0;
prKilobytesPerBatch:
OC0OCOQCQ0:=OOC0CQQCQ0;
prLockTable:
O0OOCOQCQ0:=OOC0CQQCQ0;
prCheckConstraints:
OOOOCOQCQ0:=OOC0CQQCQ0;
prFireTrigger:
OQOOCOQCQ0:=OOC0CQQCQ0;
else
Result:=inherited SetProp(O0C0CQQCQ0,OOC0CQQCQ0);
end;
end;
function TTDS7Loader.GetProp(OQQ0CQQCQ0:integer;var OCQ0CQQCQ0:variant):boolean;
begin
Result:=True;
case OQQ0CQQCQ0 of
prKeepIdentity:
OCQ0CQQCQ0:=OO0OCOQCQ0;
prKeepNulls:
OCQ0CQQCQ0:=OQ0OCOQCQ0;
prRowsPerBatch:
OCQ0CQQCQ0:=OQCCO000Q0;
prKilobytesPerBatch:
OCQ0CQQCQ0:=OC0OCOQCQ0;
prLockTable:
OCQ0CQQCQ0:=O0OOCOQCQ0;
prCheckConstraints:
OCQ0CQQCQ0:=OOOOCOQCQ0;
prFireTrigger:
OCQ0CQQCQ0:=OQOOCOQCQ0;
else
Result:=inherited GetProp(OQQ0CQQCQ0,OCQ0CQQCQ0);
end;
end;
class function TTDS7Loader.GetColumnClass:TCRLoaderColumnClass;
begin
Result:=TMSLoaderColumn;
end;
function TTDS7Loader.OC00O000Q0(O0QOCOQCQ0:TSqlFieldDesc;OOQOCOQCQ0:TParamDesc):boolean;
begin
OO0QQOQCQ0(OOQOCOQCQ0).OQ0QQOQCQ0:=(O0QOCOQCQ0.IsAutoIncrement and not OO0OCOQCQ0)or(FSkipReadOnlyFieldDescs and O0QOCOQCQ0.ReadOnly)or O0QOCOQCQ0.IsTimestamp;
Result:=OO0QQOQCQ0(OOQOCOQCQ0).OQ0QQOQCQ0;
end;
procedure TTDS7Loader.Prepare;
var
O00QQOQCQ0:variant;
begin
FConnection.GetProp(prProvider,O00QQOQCQ0);
if TMSProvider(O00QQOQCQ0)<>prDirect then
raise Exception.Create('Only Direct supported');
inherited;
end;
procedure TTDS7Loader.OQO0O000Q0;
var
OQQOCOQCQ0:string;
begin
OQ00O000Q0.DetectIdentityField;
if OQ00O000Q0.IdentityField<>nil then begin
Assert(OCOOCOQCQ0=nil);
OCOOCOQCQ0:=TTDS7Command.Create;
try
OQQOCOQCQ0:='SET IDENTITY_INSERT '+OOCCO000Q0;
if OO0OCOQCQ0 then
OQQOCOQCQ0:=OQQOCOQCQ0+' ON'
else
OQQOCOQCQ0:=OQQOCOQCQ0+' OFF';
OCOOCOQCQ0.SQL:=OQQOCOQCQ0;
OCOOCOQCQ0.SetConnection(FConnection);
OCOOCOQCQ0.CmdContext.OOC00OQOQ0:=OCOOCOQCQ0.GetProtocol;
TTDS7Command(OCOOCOQCQ0).OQCO0O00Q0;
if not OCOOCOQCQ0.GetProtocol.OQOQ0QQOQ0 then
raise Exception.Create(SConnectionIsBusy);
OCOOCOQCQ0.CmdContext.OCOC0OQOQ0(False);
except
FreeAndNil(OCOOCOQCQ0);
end;
end;
end;
procedure TTDS7Loader.OCO0O000Q0;
begin
if not OO0OCOQCQ0 and(OCOOCOQCQ0<>nil)then begin
try
try
OCOOCOQCQ0.SQL:='SET IDENTITY_INSERT '+OOCCO000Q0+' OFF';
TTDS7Command(OCOOCOQCQ0).OQCO0O00Q0;
if not OCOOCOQCQ0.GetProtocol.OQOQ0QQOQ0 then
raise Exception.Create(SConnectionIsBusy);
OCOOCOQCQ0.CmdContext.OCOC0OQOQ0(False);
finally
FreeAndNil(OCOOCOQCQ0);
end;
except
end;
end;
end;
procedure TTDS7Loader.FillColumn(O0COCOQCQ0:TCRLoaderColumn;OOCOCOQCQ0:TFieldDesc);
begin
inherited;
TMSLoaderColumn(O0COCOQCQ0).IsWide:=(OOCOCOQCQ0.SubDataType and sdtWide)<>0;
end;
function TTDS7Loader.OO0OO000Q0(const OQCOCOQCQ0:TParamDesc):string;
begin
Result:='?';
end;
function TTDS7Loader.OC0OO000Q0(const OCCOCOQCQ0:TParamDesc):Boolean;
begin
Result:=(OCCOCOQCQ0 is OO0QQOQCQ0)and OO0QQOQCQ0(OCCOCOQCQ0).O0OQQOQCQ0;
end;
{$IFDEF MSWINDOWS}
constructor OOOQQOQCQ0.Create;
begin
OQOQQOQCQ0:=nil;
OOQQQOQCQ0;
end;
destructor OOOQQOQCQ0.Destroy;
begin
if OQOQQOQCQ0<>nil then
OQOQQOQCQ0.Free;
inherited;
end;
procedure OOOQQOQCQ0.OOQQQOQCQ0;
begin
OCOQQOQCQ0:='';
O0QQQOQCQ0:=0;
end;
procedure OOOQQOQCQ0.OQQQQOQCQ0;
const
OCQQQOQCQ0='SOFTWARE\Microsoft\MSSQLServer\Client\ConnectTo';
O0CQQOQCQ0='DBMSSOCN';
var
OOCQQOQCQ0:TRegistry;
OQCQQOQCQ0:Integer;
OCCQQOQCQ0:string;
begin
if Assigned(OQOQQOQCQ0)then
Exit;
OQOQQOQCQ0:=TStringList.Create;
OOCQQOQCQ0:=TRegistry.Create;
try
OOCQQOQCQ0.RootKey:=HKEY_LOCAL_MACHINE;
if not OOCQQOQCQ0.OpenKeyReadOnly(OCQQQOQCQ0)then
Exit;
try
OOCQQOQCQ0.GetValueNames(OQOQQOQCQ0);
for OQCQQOQCQ0:=OQOQQOQCQ0.Count-1 downto 0 do begin
OCCQQOQCQ0:=OOCQQOQCQ0.ReadString(OQOQQOQCQ0[OQCQQOQCQ0]);
if not(Copy(OCCQQOQCQ0,1,Length(O0CQQOQCQ0))=O0CQQOQCQ0)then begin
OQOQQOQCQ0.Delete(OQCQQOQCQ0);
Continue;
end;
Delete(OCCQQOQCQ0,1,Length(O0CQQOQCQ0)+1);
OQOQQOQCQ0[OQCQQOQCQ0]:=UpperCase(Trim(OQOQQOQCQ0[OQCQQOQCQ0]))+'='+Trim(OCCQQOQCQ0);
end;
finally
OOCQQOQCQ0.CloseKey;
end;
finally
OOCQQOQCQ0.Free;
end;
end;
procedure OOOQQOQCQ0.O00CQOQCQ0(const OO0CQOQCQ0:string);
var
OQ0CQOQCQ0:Integer;
OC0CQOQCQ0:string;
begin
O0QQQOQCQ0:=0;
OQ0CQOQCQ0:=Pos(',',OO0CQOQCQ0);
if OQ0CQOQCQ0=0 then
OCOQQOQCQ0:=OO0CQOQCQ0
else begin
OCOQQOQCQ0:=Copy(OO0CQOQCQ0,1,OQ0CQOQCQ0-1);
OC0CQOQCQ0:=Copy(OO0CQOQCQ0,OQ0CQOQCQ0+1,Length(OO0CQOQCQ0)-OQ0CQOQCQ0);
if OC0CQOQCQ0<>'' then
TryStrToInt(OC0CQOQCQ0,O0QQQOQCQ0);
end;
end;
function OOOQQOQCQ0.OQOCQOQCQ0(const OCOCQOQCQ0:string):Boolean;
var
O0QCQOQCQ0:Integer;
OOQCQOQCQ0:string;
begin
Result:=False;
OOQQQOQCQ0;
OQQQQOQCQ0;
for O0QCQOQCQ0:=0 to OQOQQOQCQ0.Count-1 do begin
OOQCQOQCQ0:=OQOQQOQCQ0.Names[O0QCQOQCQ0];
if OOQCQOQCQ0=UpperCase(OCOCQOQCQ0)then begin
O00CQOQCQ0(OQOQQOQCQ0.Values[OOQCQOQCQ0]);
Result:=True;
Break;
end;
end;
end;
{$ENDIF}
initialization
FillChar(@O0CCQOQCQ0[0],SizeOf(O0CCQOQCQ0),0);
O0CCQOQCQ0[OCQ0QCCOQ0]:=dtUnknown;
O0CCQOQCQ0[O0C0QCCOQ0]:=dtBlob;
O0CCQOQCQ0[OOC0QCCOQ0]:=dtMemo;
O0CCQOQCQ0[OCC0QCCOQ0]:=dtVarBytes;
O0CCQOQCQ0[O00OQCCOQ0]:=dtInt64;
O0CCQOQCQ0[OO0OQCCOQ0]:=dtString;
O0CCQOQCQ0[OQ0OQCCOQ0]:=dtDate;
O0CCQOQCQ0[OC0OQCCOQ0]:=dtTime;
O0CCQOQCQ0[OQCOQCCOQ0]:=dtDateTime;
O0CCQOQCQ0[OO0QOQCOQ0]:=dtDateTime;
O0CCQOQCQ0[O0QQOQCOQ0]:=dtDateTime;
O0CCQOQCQ0[OCQOQCCOQ0]:=dtBoolean;
O0CCQOQCQ0[O0OQOQCOQ0]:=dtFmtBCD;
O0CCQOQCQ0[OOOQOQCOQ0]:=dtFmtBCD;
O0CCQOQCQ0[OQOOQCCOQ0]:=dtBytes;
O0CCQOQCQ0[OCOOQCCOQ0]:=dtString;
O0CCQOQCQ0[O0QOQCCOQ0]:=dtUInt8;
O0CCQOQCQ0[O0COQCCOQ0]:=dtInt16;
O0CCQOQCQ0[OOCOQCCOQ0]:=dtInt32;
O0CCQOQCQ0[OCCOQCCOQ0]:=dtSingle;
O0CCQOQCQ0[OQ0QOQCOQ0]:=dtFloat;
O0CCQOQCQ0[OC0QOQCOQ0]:=dtBoolean;
O0CCQOQCQ0[OQOQOQCOQ0]:=dtFloat;
O0CCQOQCQ0[O00QOQCOQ0]:=dtCurrency;
O0CCQOQCQ0[OCOQOQCOQ0]:=dtCurrency;
O0CCQOQCQ0[OOQQOQCOQ0]:=dtCurrency;
O0CCQOQCQ0[OQC0QCCOQ0]:=dtGuid;
O0CCQOQCQ0[O0OOQCCOQ0]:={$IFNDEF FPC}dtSQLTimeStamp{$ELSE}dtDateTime{$ENDIF};
O0CCQOQCQ0[OOOOQCCOQ0]:={$IFNDEF FPC}dtSQLTimeStampOffset{$ELSE}dtDateTime{$ENDIF};
O0CCQOQCQ0[OQCQOQCCQ0]:=dtVariant;
O0CCQOQCQ0[OQOQOQCCQ0]:=dtWideMemo;
O0CCQOQCQ0[OCQQOQCOQ0]:=dtInt64;
O0CCQOQCQ0[OCOQOQCCQ0]:=dtVarBytes;
O0CCQOQCQ0[O0QQOQCCQ0]:=dtString;
O0CCQOQCQ0[OOQQOQCCQ0]:=dtBytes;
O0CCQOQCQ0[OQQQOQCCQ0]:=dtString;
O0CCQOQCQ0[OCQQOQCCQ0]:=dtWideString;
O0CCQOQCQ0[O0CQOQCCQ0]:=dtWideString;
O0CCQOQCQ0[OOCQOQCCQ0]:=dtBlob;
O0CCQOQCQ0[OCCQOQCCQ0]:=dtXML;
O0CCQOQCQ0[O00COQCCQ0]:=dtTable;
FillChar(@OOCCQOQCQ0[dtUnknown],sizeof(OOCCQOQCQ0),0);
OOCCQOQCQ0[dtUnknown]:=OCQ0QCCOQ0;
OOCCQOQCQ0[dtInt8]:=O00OQCCOQ0;
OOCCQOQCQ0[dtUInt8]:=O00OQCCOQ0;
OOCCQOQCQ0[dtInt16]:=O00OQCCOQ0;
OOCCQOQCQ0[dtUInt16]:=O00OQCCOQ0;
OOCCQOQCQ0[dtWord]:=O00OQCCOQ0;
OOCCQOQCQ0[dtSmallint]:=O00OQCCOQ0;
OOCCQOQCQ0[dtInt32]:=O00OQCCOQ0;
OOCCQOQCQ0[dtInteger]:=O00OQCCOQ0;
OOCCQOQCQ0[dtInt64]:=O00OQCCOQ0;
OOCCQOQCQ0[dtLargeint]:=O00OQCCOQ0;
OOCCQOQCQ0[dtUInt32]:=O00OQCCOQ0;
OOCCQOQCQ0[dtLongWord]:=O00OQCCOQ0;
OOCCQOQCQ0[dtUInt64]:=O00OQCCOQ0;
OOCCQOQCQ0[dtBoolean]:=OC0QOQCOQ0;
OOCCQOQCQ0[dtFloat]:=OQOQOQCOQ0;
OOCCQOQCQ0[dtSingle]:=OQOQOQCOQ0;
OOCCQOQCQ0[dtCurrency]:=OCOQOQCOQ0;
OOCCQOQCQ0[dtDate]:=O0QQOQCOQ0;
OOCCQOQCQ0[dtTime]:=O0QQOQCOQ0;
OOCCQOQCQ0[dtDateTime]:=O0QQOQCOQ0;
OOCCQOQCQ0[dtVariant]:=OCQQOQCCQ0;
OOCCQOQCQ0[dtBlob]:=O0C0QCCOQ0;
OOCCQOQCQ0[dtArray]:=OCOQOQCCQ0;
OOCCQOQCQ0[dtBytes]:=OCOQOQCCQ0;
OOCCQOQCQ0[dtVarBytes]:=OCOQOQCCQ0;
OOCCQOQCQ0[dtExtVarBytes]:=OCOQOQCCQ0;
OOCCQOQCQ0[dtTable]:=O00COQCCQ0;
OOCCQOQCQ0[dtMemo]:=OOC0QCCOQ0;
OOCCQOQCQ0[dtString]:=O0QQOQCCQ0;
OOCCQOQCQ0[dtExtString]:=O0QQOQCCQ0;
OOCCQOQCQ0[dtWideString]:=OCQQOQCCQ0;
OOCCQOQCQ0[dtExtWideString]:=OCQQOQCCQ0;
OOCCQOQCQ0[dtBCD]:=OQOQOQCOQ0;
OOCCQOQCQ0[dtFMTBCD]:=OOOQOQCOQ0;
OOCCQOQCQ0[dtGuid]:=OQC0QCCOQ0;
OOCCQOQCQ0[dtWideMemo]:=OQOQOQCCQ0;
OOCCQOQCQ0[dtSQLTimeStamp]:=O0QQOQCOQ0;
OOCCQOQCQ0[dtExtended]:=OQOQOQCOQ0;
OOCCQOQCQ0[dtXML]:=OCQQOQCCQ0;
Move(OOCCQOQCQ0[0],OQCCQOQCQ0[0],SizeOf(OOCCQOQCQ0));
OQCCQOQCQ0[dtBlob]:=OCOQOQCCQ0;
OQCCQOQCQ0[dtString]:=O0QQOQCCQ0;
OQCCQOQCQ0[dtVariant]:=OQCQOQCCQ0;
OQCCQOQCQ0[dtMemo]:=O0QQOQCCQ0;
OQCCQOQCQ0[dtExtString]:=O0QQOQCCQ0;
OQCCQOQCQ0[dtWideString]:=OCQQOQCCQ0;
OQCCQOQCQ0[dtExtWideString]:=OCQQOQCCQ0;
OQCCQOQCQ0[dtWideMemo]:=OCQQOQCCQ0;
OQCCQOQCQ0[dtSQLTimeStamp]:=O0OOQCCOQ0;
OQCCQOQCQ0[dtSQLTimeStampOffset]:=OOOOQCCOQ0;
Move(OQCCQOQCQ0[0],OCCCQOQCQ0[0],SizeOf(OQCCQOQCQ0));
OCCCQOQCQ0[dtDate]:=OQ0OQCCOQ0;
OCCCQOQCQ0[dtTime]:=OC0OQCCOQ0;
FillChar(@O000QOQCQ0[dtUnknown],sizeof(O000QOQCQ0),0);
O000QOQCQ0[dtInt8]:=OC0COQCOQ0;
O000QOQCQ0[dtUInt8]:=OC0COQCOQ0;
O000QOQCQ0[dtBoolean]:=OOCCOQCOQ0;
O000QOQCQ0[dtInt16]:=O0OCOQCOQ0;
O000QOQCQ0[dtUInt16]:=OC0OOQCOQ0;
O000QOQCQ0[dtInt32]:=OOOCOQCOQ0;
O000QOQCQ0[dtUInt32]:=OQ0OOQCOQ0;
O000QOQCQ0[dtInt64]:=OQ0OOQCOQ0;
O000QOQCQ0[dtUInt64]:=OOOOOQCOQ0;
O000QOQCQ0[dtSingle]:=O0O0OQCOQ0;
O000QOQCQ0[dtFloat]:=OQOCOQCOQ0;
O000QOQCQ0[dtExtended]:=OQOCOQCOQ0;
O000QOQCQ0[dtDate]:=OOC0OQCOQ0;
O000QOQCQ0[dtTime]:=OQC0OQCOQ0;
O000QOQCQ0[dtDateTime]:=OOQCOQCOQ0;
O000QOQCQ0[dtCurrency]:=O0QCOQCOQ0;
O000QOQCQ0[dtBCD]:=OCO0OQCOQ0;
O000QOQCQ0[dtFMTBCD]:=OCO0OQCOQ0;
{$IFDEF MSWINDOWS}
OO00QOQCQ0:=OOOQQOQCQ0.Create;
finalization
OO00QOQCQ0.Free;
{$ENDIF}
end.
