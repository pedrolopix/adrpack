//////////////////////////////////////////////////
//  SQL Server Data Access Components
//  Copyright © 1998-2016 Devart. All right reserved.
//  Access in Direct mode
//////////////////////////////////////////////////
{$I Sdac.inc}
unit Tds7ClassesUni;
interface
uses
{$IFDEF MSWINDOWS}
Windows,
{$ENDIF}
Classes,SysUtils,StrUtils,Variants,FmtBcd,
{$IFDEF LOG_PACKETS}
LogHandler,
{$ENDIF}
{$IFDEF USE_DB_ERROR}
DB,
{$ENDIF}
{$IFDEF VER12P}
DateUtils,
{$ENDIF}
CRTypes,CRFunctions,CLRClasses,CRParser,CRVio,MemUtils,MemData,CRAccess,
{$IFNDEF UNIDACPRO}
MSClasses,TdsTypes,Tds7Consts,TdsProtocol,Tds7Protocol,TdsNet,Tds7Net,TdsClasses;
{$ELSE}
MSClassesUni,TdsTypesUni,Tds7ConstsUni,TdsProtocolUni,Tds7ProtocolUni,TdsNetUni,Tds7NetUni,TdsClassesUni;
{$ENDIF}
type
TTDS7Command=class;
TTDS7RecordSet=class;
TTDS7Connector=class(TMSSQLConnector)
private
OOQCOQO0Q0:OOOCOOQ0Q0;
OQQCOQO0Q0:string;
OCQCOQO0Q0:string;
O0CCOQO0Q0:integer;
OOCCOQO0Q0:integer;
function OQCCOQO0Q0:integer;
procedure OCQ0OQO0Q0;
protected
procedure O0C0OQO0Q0(OOC0OQO0Q0:Integer;const OQC0OQO0Q0:string;OCC0OQO0Q0:TObject);
procedure OQ0OOQO0Q0(const OC0OOQO0Q0:OQ00Q0COQ0;O0OOOQO0Q0:TObject);
procedure OCOOOQO0Q0(const O0QOOQO0Q0:array of const);
procedure OOQOOQO0Q0(const OQQOOQO0Q0:array of const);
public
constructor Create(O0COOQO0Q0:TMSSQLConnection);override;
destructor Destroy;override;
procedure Connect;override;
procedure Disconnect;override;
procedure AssignConnect(OOOQ0QO0Q0:TMSSQLConnector);override;
function GetServerName:string;override;
function GetServerVersion:string;override;
function GetServerMajorVer:integer;override;
function GetClientVersion:string;override;
function ClientMajorVer:integer;override;
procedure SetBrowseMode;override;
procedure SetLockTimeout(OCOQ0QO0Q0:Integer);override;
class function CloneException(O0QQ0QO0Q0:Exception):Exception;override;
procedure SetDatabase(const OOQQ0QO0Q0:string);override;
{$IFNDEF LITE}
{$IFDEF MSWINDOWS}
procedure Enlist(OQQQ0QO0Q0:TMTSTransaction);override;
procedure UnEnlist(OCQQ0QO0Q0:TMTSTransaction);override;
{$ENDIF}
{$ENDIF}
property Protocol:OOOCOOQ0Q0 read OOQCOQO0Q0;
property ServerName:string read OQQCOQO0Q0;
property ServerVer:string read OCQCOQO0Q0;
property ServerMajorVer:integer read O0CCOQO0Q0;
property ServerMinorVer:integer read OOCCOQO0Q0;
end;
TTDS7Transaction=class(TCRTransaction)
private
O0CQ0QO0Q0:OQ0COOQ0Q0;
function OOCQ0QO0Q0:TMSSQLConnection;
public
property TransactionContext:OQ0COOQ0Q0 read O0CQ0QO0Q0 write O0CQ0QO0Q0;
procedure StartTransaction;override;
procedure Commit;override;
procedure Rollback;override;
procedure Savepoint(const O0QC0QO0Q0:string);override;
procedure RollbackToSavepoint(const OOCC0QO0Q0:string);override;
end;
TTDS7Command=class(TMSSQLCommand)
private
O0O0Q0Q0Q0:O0QQOOQ0Q0;
OOO0Q0Q0Q0:Integer;
OQO0Q0Q0Q0:Boolean;
OCO0Q0Q0Q0:string;
procedure O0Q0Q0Q0Q0;
procedure OO0OQ0Q0Q0(OQ0OQ0Q0Q0:TObject);
procedure OC0OQ0Q0Q0(O0OOQ0Q0Q0:TObject;OOOOQ0Q0Q0:Exception;var OQOOQ0Q0Q0:boolean);
procedure OCOOQ0Q0Q0;
procedure OCQOQ0Q0Q0(O0COQ0Q0Q0:Exception);
procedure OOCOQ0Q0Q0(OQCOQ0Q0Q0:Integer;OCCOQ0Q0Q0:Integer;const O00QOCO0Q0:boolean);
procedure OO0QOCO0Q0(OQ0QOCO0Q0:Integer;OC0QOCO0Q0:integer;const O0OQOCO0Q0:Variant);
function OOOQOCO0Q0(OQOQOCO0Q0:Integer;OCOQOCO0Q0:Integer):PVariant;
function O0QQOCO0Q0(OOQQOCO0Q0:Integer;OQQQOCO0Q0:Integer):TSharedObject;
procedure OCQQOCO0Q0(O0CQOCO0Q0:Integer;OOCQOCO0Q0:Integer;OQCQOCO0Q0:O0QOQQQ0Q0);
procedure OCCCOCO0Q0;
procedure OC00OCO0Q0;
procedure O0O0OCO0Q0(OOO0OCO0Q0,OQO0OCO0Q0:Integer);
procedure OCO0OCO0Q0(O0Q0OCO0Q0:Integer;const OOQ0OCO0Q0:string;
OQQ0OCO0Q0:TParamDirection;OCQ0OCO0Q0:Word;O0C0OCO0Q0:Variant);
procedure OQC0OCO0Q0(OCC0OCO0Q0,O00OOCO0Q0:Integer);
protected
OQ0OOCO0Q0:boolean;
OC0OOCO0Q0:Boolean;
O0OOOCO0Q0:string;
OOOOOCO0Q0:Integer;
OQOOOCO0Q0:Boolean;
OCOOOCO0Q0:string;
O0QOOCO0Q0:string;
OOQOOCO0Q0:Integer;
OQQOOCO0Q0:TMSThreadWrapper;
OCQOOCO0Q0:Boolean;
O0COOCO0Q0:Boolean;
OOCOOCO0Q0:TMSCursorType;
OQCOOCO0Q0:Integer;
OCCOOCO0Q0:Boolean;
O00Q0CO0Q0:Boolean;
procedure OO0Q0CO0Q0;
function OQ0Q0CO0Q0:OOOCOOQ0Q0;{$IFDEF USE_INLINE}inline;{$ENDIF}
function OC0Q0CO0Q0:Boolean;
procedure InternalExecuteBatch(OOOQ0CO0Q0,OQOQ0CO0Q0:integer);override;
public
property CmdContext:O0QQOOQ0Q0 read O0O0Q0Q0Q0 write O0O0Q0Q0Q0;
property CanReadParams:Boolean read OCQOOCO0Q0 write OCQOOCO0Q0;
property IsQuery:Boolean read OC0Q0CO0Q0;
property PreparedStatementID:Integer read OOO0Q0Q0Q0 write OOO0Q0Q0Q0;
property FieldUpdateOnly:Boolean read OQO0Q0Q0Q0 write OQO0Q0Q0Q0;
property SpParams:Boolean read OC0OOCO0Q0 write OC0OOCO0Q0;
property SpParamsSetProcedureName:string read O0OOOCO0Q0 write O0OOOCO0Q0;
property SpParamsSetOveroladNum:Integer read OOOOOCO0Q0 write OOOOOCO0Q0;
property CursorIsOpen:Boolean read OCCOOCO0Q0 write OCCOOCO0Q0;
function FetchCursor(O0CQ0CO0Q0:Integer;var OOCQ0CO0Q0,OQCQ0CO0Q0:Integer):Integer;
procedure InsertCursor(const OCCQ0CO0Q0:string);
procedure UpdateCursor(const O00C0CO0Q0:string);
procedure DeleteCursor;
procedure RefreshCursor;
constructor Create;override;
destructor Destroy;override;
procedure Prepare;override;
procedure Unprepare;override;
function GetPrepared:Boolean;override;
procedure Execute;override;
procedure Close;override;
procedure BreakExec;override;
function HasNextResult:boolean;override;
function CheckNextResult:boolean;override;
function CreateProcCall(const OCCC0CO0Q0:string;O0000CO0Q0:Boolean;OO000CO0Q0:Boolean):string;override;
function GetProp(O0CCCCO0Q0:Integer;out OOCCCCO0Q0:variant):Boolean;override;
function SetProp(OQCCCCO0Q0:Integer;const OCCCCCO0Q0:variant):Boolean;override;
end;
TTDS7RecordSet=class(TMSSQLRecordSet)
private
O000CCO0Q0:Boolean;
OO00CCO0Q0:array of OOCCQQCOQ0;
OQ00CCO0Q0:Integer;
OC00CCO0Q0:Boolean;
procedure O0O0CCO0Q0(var OOO0CCO0Q0:TMSFieldDesc;OQO0CCO0Q0:Integer);
{$IFNDEF LITE}
class function OCQ0CCO0Q0(O0C0CCO0Q0:Word;OOC0CCO0Q0,OQC0CCO0Q0,OCC0CCO0Q0:Boolean;O00OCCO0Q0:Integer):Word;
{$ENDIF}
function OO0OCCO0Q0(OQ0OCCO0Q0:Integer;OC0OCCO0Q0:Boolean):NativeUInt;
procedure OQQOCCO0Q0(OCQOCCO0Q0:TMSFieldDesc;O0COCCO0Q0:IntPtr;OOCOCCO0Q0:integer);
procedure OQQCQCO0Q0(OCQCQCO0Q0:IntPtr;O0CCQCO0Q0:integer);
procedure OCCCQCO0Q0;
protected
O000QCO0Q0:boolean;
OO00QCO0Q0:TTDS7Command;
OQ00QCO0Q0:Boolean;
procedure CreateCommand;override;
procedure SetCommand(OQO0QCO0Q0:TCRCommand);override;
procedure InternalPrepare;override;
procedure InternalUnPrepare;override;
procedure InternalOpen(OCQ0QCO0Q0:Boolean=False);override;
procedure CreateFieldDescs;override;
procedure InternalClose;override;
procedure InitFetchedBlock(OQ0OQCO0Q0:PBlockHeader;OC0OQCO0Q0:Integer;O0OOQCO0Q0:boolean);override;
function FetchingAccessible(OQOOQCO0Q0:Boolean):Boolean;override;
procedure FetchBlock(OQQOQCO0Q0:PBlockHeader;OCQOQCO0Q0:Boolean;out O0COQCO0Q0:Integer);override;
procedure ProcessNoResult(OO0QOQO0Q0:Boolean);override;
function CursorTypeForFetching:TMSCursorType;override;
procedure InternalAppend(O0OQOQO0Q0:IntPtr);override;
procedure InternalDelete;override;
procedure InternalUpdate(OCQQOQO0Q0:IntPtr);override;
function OO0COQO0Q0(OQ0COQO0Q0:TFieldDesc;OC0COQO0Q0,O0OCOQO0Q0:IntPtr):boolean;
procedure OOOCOQO0Q0;
public
constructor Create;override;
destructor Destroy;override;
procedure Reopen;override;
procedure ExecCommand(OQOCOQO0Q0:Integer=1;OCOCOQO0Q0:Integer=0);override;
procedure Disconnect;override;
function RowsReturn:Boolean;override;
function CanDisconnect:Boolean;override;
procedure AssignToNextResult(O0QCOQO0Q0:TMSSQLRecordSet);override;
function GetProp(O0CCCCO0Q0:Integer;out OOCCCCO0Q0:variant):Boolean;override;
function SetProp(OQCCCCO0Q0:Integer;const OCCCCCO0Q0:variant):Boolean;override;
property NativeRowset:boolean read O000QCO0Q0;
end;
TTDSTableTypeRecordSet=class(TTDS7RecordSet)
protected
OO000QO0Q0:string;
function ServerCursorUsed:boolean;override;
procedure CreateFieldDescs;override;
procedure OO0QCQO0Q0;
function OQ0QCQO0Q0:TTDS7RecordSet;
procedure InternalOpen(OCQ0QCO0Q0:boolean=False);override;
procedure InternalPrepare;override;
function FetchingAccessible(OQOOQCO0Q0:boolean):boolean;override;
public
procedure ExplicitInitFields;override;
function SetProp(OQCCCCO0Q0:integer;const OCCCCCO0Q0:variant):boolean;override;
end;
{$IFNDEF LITE}
TTDS7MetaData=class(TMSSQLMetaData)
private
function O0OQCQO0Q0(const OOOQCQO0Q0:string):string;
procedure OQOQCQO0Q0(OCOQCQO0Q0:TStrings);
protected
function CreateRecordSet:TCRRecordSet;override;
function GetTables(OQOCCQO0Q0:TStrings):TData;override;
function GetColumns(O000CQO0Q0:TStrings):TData;override;
function GetProcedures(OOQOCQO0Q0:TStrings):TData;override;
function GetProcedureParameters(OO0CQQO0Q0:TStrings):TData;override;
function GetIndexColumns(O0C0QQO0Q0:TStrings):TData;override;
function GetConstraints(O0OQOOO0Q0:TStrings):TData;override;
function GetDatabases(O0CQOOO0Q0:TStrings):TData;override;
end;
{$ENDIF}
TTDS7Loader=class(TCRLoader)
private
{$IFDEF AUTOREFCOUNT}[weak]{$ENDIF}
OOCQOOO0Q0:TMSSQLConnection;
OQCQOOO0Q0:TParamDescs;
OCCQOOO0Q0:TCRObjectList;
O00COOO0Q0:string;
OO0COOO0Q0:TTDS7Command;
OQ0COOO0Q0:TTDS7Command;
OC0COOO0Q0:TTDS7Transaction;
O0OCOOO0Q0:TTDS7RecordSet;
OOOCOOO0Q0:string;
OQOCOOO0Q0:Boolean;
OCOCOOO0Q0:Boolean;
O0QCOOO0Q0:integer;
OOQCOOO0Q0:integer;
OQQCOOO0Q0:Boolean;
OCQCOOO0Q0:Boolean;
O0CCOOO0Q0:Boolean;
protected
procedure SetConnection(OQCCOOO0Q0:TCRConnection);override;
procedure FillColumn(O000OOO0Q0:TCRLoaderColumn;OO00OOO0Q0:TFieldDesc);override;
procedure OQ00OOO0Q0;
procedure OOO0OOO0Q0;
function IsPutColumnDataAllowed:boolean;override;
public
constructor Create;override;
destructor Destroy;override;
function SetProp(OQCCCCO0Q0:integer;const OCCCCCO0Q0:variant):boolean;override;
function GetProp(O0CCCCO0Q0:integer;var OOCCCCO0Q0:variant):boolean;override;
class function GetColumnClass:TCRLoaderColumnClass;override;
procedure Prepare;override;
procedure PutColumnData(O00OOOO0Q0:integer;OO0OOOO0Q0:integer;const OQ0OOOO0Q0:variant);override;
procedure DoLoad;override;
procedure Finish;override;
end;
implementation
uses
{$IFNDEF LITE}
CRDataTypeMap,
{$ENDIF}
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
OOOOOOO0Q0:variant;
OQOOOOO0Q0:array[0..$FF]of Word;
OCOOOOO0Q0,O0QOOOO0Q0,OOQOOOO0Q0:array[dtUnknown..dtXML]of Byte;
constructor TTDS7Connector.Create(O0COOQO0Q0:TMSSQLConnection);
begin
inherited;
OCQ0OQO0Q0;
end;
destructor TTDS7Connector.Destroy;
begin
FreeAndNil(OOQCOQO0Q0);
inherited;
end;
procedure TTDS7Connector.OCQ0OQO0Q0;
begin
OOQCOQO0Q0:=OOOCOOQ0Q0.Create;
OOQCOQO0Q0.OQOOO0Q0Q0:=True;
OOQCOQO0Q0.OCOOO0Q0Q0:=False;
if Connection.Options.PacketSize>16384 then
OOQCOQO0Q0.OQOQOQQOQ0:=16384
else
OOQCOQO0Q0.OQOQOQQOQ0:=Connection.Options.PacketSize;
OOQCOQO0Q0.O0OQOQQOQ0:=OCOOOQO0Q0;
OOQCOQO0Q0.OCCOQCQOQ0:=OOQOOQO0Q0;
end;
procedure TTDS7Connector.O0C0OQO0Q0(OOC0OQO0Q0:Integer;const OQC0OQO0Q0:string;OCC0OQO0Q0:TObject);
var
O00OOQO0Q0:ETDSError;
OO0OOQO0Q0:Boolean;
begin
O00OOQO0Q0:=ETDSError.Create(OQC0OQO0Q0);
{$IFDEF USE_DB_ERROR}
O00OOQO0Q0.Component:=OCC0OQO0Q0;
{$ENDIF}
O00OOQO0Q0.TdsErrorCode:=OOC0OQO0Q0;
if OOC0OQO0Q0=0 then begin
Assert(O00OOQO0Q0<>nil);
try
if Assigned(Connection.OnInfoMessage)then
Connection.OnInfoMessage(O00OOQO0Q0);
finally
O00OOQO0Q0.Free;
end;
end
else begin
OO0OOQO0Q0:=True;
try
if Assigned(Connection.OnError)then
Connection.DoError(O00OOQO0Q0,OO0OOQO0Q0);
if OO0OOQO0Q0 then
raise O00OOQO0Q0
else
Abort;
finally
if not OO0OOQO0Q0 then
O00OOQO0Q0.Free;
end;
end;
end;
procedure TTDS7Connector.OQ0OOQO0Q0(const OC0OOQO0Q0:OQ00Q0COQ0;O0OOOQO0Q0:TObject);
var
OOOOOQO0Q0:ETDSError;
OQOOOQO0Q0:Boolean;
begin
OOOOOQO0Q0:=ETDSError.Create(OC0OOQO0Q0);
{$IFDEF USE_DB_ERROR}
OOOOOQO0Q0.Component:=O0OOOQO0Q0;
OOOOOQO0Q0.SetErrorCode(OC0OOQO0Q0.OC00Q0COQ0);
{$ELSE}
OOOOOQO0Q0.ErrorCode:=OC0OOQO0Q0.OC00Q0COQ0;
{$ENDIF}
OOOOOQO0Q0.ServerName:=OC0OOQO0Q0.O0Q0Q0COQ0;
OOOOOQO0Q0.ProcName:=OC0OOQO0Q0.OOQ0Q0COQ0;
OOOOOQO0Q0.State:=OC0OOQO0Q0.OOO0Q0COQ0;
OOOOOQO0Q0.SeverityClass:=OC0OOQO0Q0.OQO0Q0COQ0;
OOOOOQO0Q0.LineNumber:=OC0OOQO0Q0.O0O0Q0COQ0;
OOOOOQO0Q0.Message:=OC0OOQO0Q0.OCO0Q0COQ0;
if OC0OOQO0Q0.OQO0Q0COQ0<=10 then begin
Assert(OOOOOQO0Q0<>nil);
try
if Assigned(Connection.OnInfoMessage)then
Connection.OnInfoMessage(OOOOOQO0Q0);
finally
OOOOOQO0Q0.Free;
end;
end
else begin
OQOOOQO0Q0:=True;
try
if Assigned(Connection.OnError)then
Connection.DoError(OOOOOQO0Q0,OQOOOQO0Q0);
if OQOOOQO0Q0 then
raise OOOOOQO0Q0
else
Abort;
finally
if not OQOOOQO0Q0 then
OOOOOQO0Q0.Free;
end;
end;
end;
procedure TTDS7Connector.OCOOOQO0Q0(const O0QOOQO0Q0:array of const);
begin
Assert(Length(O0QOOQO0Q0)>=4);
OQQCOQO0Q0:=string(O0QOOQO0Q0[0].VWideString);
OCQCOQO0Q0:=string(O0QOOQO0Q0[1].VWideString);
O0CCOQO0Q0:=O0QOOQO0Q0[2].VInteger;
OOCCOQO0Q0:=O0QOOQO0Q0[3].VInteger;
end;
procedure TTDS7Connector.OOQOOQO0Q0(const OQQOOQO0Q0:array of const);
var
OCQOOQO0Q0:Integer;
begin
Assert(Length(OQQOOQO0Q0)>=1);
{$IFNDEF FPC}
Assert(OQQOOQO0Q0[0].VType=vtPointer);
Move(OQQOOQO0Q0[0].VPointer^,OCQOOQO0Q0,3);
Protocol.OQC0O0Q0Q0:=OQOQQQCOQ0(OQQOOQO0Q0[0].VPointer^);
{$ELSE}
Assert(OQQOOQO0Q0[0].VType=vtInteger);
Move(OQQOOQO0Q0[0].VInteger,OCQOOQO0Q0,3);
Protocol.OQC0O0Q0Q0.OCOQQQCOQ0:=Word(OCQOOQO0Q0);
Protocol.OQC0O0Q0Q0.O0QQQQCOQ0:=(OQ0QOQQ0Q0 or O0OQOQQ0Q0 or OOOQOQQ0Q0)or((LongWord(OCQOOQO0Q0)and$F0000)shr 16);
Protocol.OQC0O0Q0Q0.OOQQQQCOQ0:=0;
{$ENDIF}
OCQOOQO0Q0:=OCQOOQO0Q0 and OQ00OQQ0Q0;
Connection.Options.LocaleIdentifier:=OCQOOQO0Q0;
Protocol.OQO0QCQOQ0(OCCOCQQ0Q0[OCQOOQO0Q0]);
end;
function TTDS7Connector.OQCCOQO0Q0:integer;
var
OCCCOQO0Q0:integer;
O000OQO0Q0:TCRVioUdp;
OO00OQO0Q0:TBytes;
OQ00OQO0Q0:Integer;
OC00OQO0Q0,O0O0OQO0Q0:string;
OOO0OQO0Q0,OQO0OQO0Q0:Integer;
OCO0OQO0Q0:TStringArray;
O0Q0OQO0Q0,OOQ0OQO0Q0:string;
OQQ0OQO0Q0:boolean;
begin
{$IFNDEF VER9P}
OCO0OQO0Q0:=nil;
{$ENDIF}
Result:=0;
SetLength(OO00OQO0Q0,8192);
OC00OQO0Q0:=FOwner.Host;
if LowerCase(OC00OQO0Q0)='(local)'then
OC00OQO0Q0:='localhost';
OOQ0OQO0Q0:=FOwner.InstanceName;
if OOQ0OQO0Q0=''then
OOQ0OQO0Q0:='MSSQLSERVER';
O000OQO0Q0:=TCRVioUdp.Create(OC00OQO0Q0,DefaultSDACUdpPort,FOwner.IPVersion);
try
O000OQO0Q0.CreateSocket;
O000OQO0Q0.ReceiveTimeout:=1;
	for OCCCOQO0Q0:=0 to 15 do begin
		
		OO00OQO0Q0[0]:=3;
{$IFDEF LOG_PACKETS}
AddToLog(Format('UDP querying: Host %s',[OC00OQO0Q0]));
{$ENDIF}
		if O000OQO0Q0.Write(@OO00OQO0Q0[0],0,1)=0 then
Break;
OQ00OQO0Q0:=O000OQO0Q0.ReadFromHost(@OO00OQO0Q0[0],0,Length(OO00OQO0Q0),OQQ0OQO0Q0);
if OQ00OQO0Q0<=0 then
Exit;
if OQQ0OQO0Q0 then begin
O0O0OQO0Q0:=Encoding.ASCII.GetString(Copy(OO00OQO0Q0,3,OQ00OQO0Q0-3));
{$IFDEF LOG_PACKETS}
AddToLog(Format('UDP reply: Host %s instance %s',[OC00OQO0Q0,O0O0OQO0Q0]));
{$ENDIF}
OOO0OQO0Q0:=Pos('ServerName',O0O0OQO0Q0);
OQO0OQO0Q0:=0;
if OOO0OQO0Q0=0 then
Continue;
while True do
try
OQO0OQO0Q0:=PosEx('ServerName',O0O0OQO0Q0,OOO0OQO0Q0+1);
if OQO0OQO0Q0=0 then
if OOO0OQO0Q0<Length(O0O0OQO0Q0)then
OQO0OQO0Q0:=Length(O0O0OQO0Q0)
else
Break;
O0Q0OQO0Q0:=Copy(O0O0OQO0Q0,OOO0OQO0Q0,OQO0OQO0Q0-OOO0OQO0Q0);
OCO0OQO0Q0:=SplitString(O0Q0OQO0Q0,';');
if(Length(OCO0OQO0Q0)>=10)and(UpperCase(OCO0OQO0Q0[8])='TCP')and(UpperCase(OOQ0OQO0Q0)=UpperCase(OCO0OQO0Q0[3]))then begin
Result:=StrToInt(OCO0OQO0Q0[9]);
Exit;
end;
finally
OOO0OQO0Q0:=OQO0OQO0Q0;
end;
Exit;
end;
end;
finally
O000OQO0Q0.Free;
end;
end;
procedure TTDS7Connector.Connect;
{$IFDEF MSWINDOWS}
function OOCOOQO0Q0:String;
var
OQCOOQO0Q0:DWord;
begin
OQCOOQO0Q0:=1024;
SetLength(Result,OQCOOQO0Q0);
if GetUserName(PChar(Result),OQCOOQO0Q0)then
SetLength(Result,OQCOOQO0Q0-1)
else
RaiseLastOSError;
end;
{$ENDIF}
var
OCCOOQO0Q0,O00Q0QO0Q0,OO0Q0QO0Q0,OQ0Q0QO0Q0:string;
OC0Q0QO0Q0,O0OQ0QO0Q0:Integer;
begin
OO0Q0QO0Q0:=Connection.GetUsername;
OQ0Q0QO0Q0:=Connection.GetPassword;
OCCOOQO0Q0:=Connection.Host;
O00Q0QO0Q0:=GetEnvironmentVariable('USERDOMAIN');
if Connection.Options.Authentication=auWindows then begin
{$IFDEF MSWINDOWS}
OO0Q0QO0Q0:=OOCOOQO0Q0;
OQ0Q0QO0Q0:='';
{$ELSE}
raise Exception.Create('Windows Authentication is not supported under non Windows enviroinment');
{$ENDIF}
O0OQ0QO0Q0:=Pos('\',OO0Q0QO0Q0);
if O0OQ0QO0Q0>0 then begin
O00Q0QO0Q0:=Copy(OO0Q0QO0Q0,1,O0OQ0QO0Q0-1);
OO0Q0QO0Q0:=Copy(OO0Q0QO0Q0,O0OQ0QO0Q0+1,Length(OO0Q0QO0Q0)-O0OQ0QO0Q0);
end;
end;
OC0Q0QO0Q0:=Connection.Port;
if((OC0Q0QO0Q0=0)or(OC0Q0QO0Q0=DefaultSDACPort))and(Connection.InstanceName<>'')then
OC0Q0QO0Q0:=OQCCOQO0Q0;
if OC0Q0QO0Q0=0 then
OC0Q0QO0Q0:=DefaultSDACPort;
{$IFDEF LOG_PACKETS}
AddToLog(Format('Host %s Instance "%s" port %d',[Connection.Host,Connection.InstanceName,OC0Q0QO0Q0]));
{$ENDIF}
if LowerCase(OCCOOQO0Q0)='(local)'then
OCCOOQO0Q0:='localhost';
OOQCOQO0Q0.O0CO0CQOQ0(OCCOOQO0Q0,OC0Q0QO0Q0,Connection.IPVersion);
try
OOQCOQO0Q0.OCOQOQQOQ0:=OO0Q0QO0Q0;
OOQCOQO0Q0.O0QQOQQOQ0:=OQ0Q0QO0Q0;
OOQCOQO0Q0.OOQQOQQOQ0:=Connection.Options.ApplicationName;
OOQCOQO0Q0.OQQQOQQOQ0:=Connection.InstanceName;
OOQCOQO0Q0.OCQQOQQOQ0:=OCCOOQO0Q0;
OOQCOQO0Q0.OC0OO0Q0Q0:='ODBC';
OOQCOQO0Q0.O0CQOQQOQ0:='';
OOQCOQO0Q0.OOCQOQQOQ0:=Connection.Database;
OOQCOQO0Q0.OQCQOQQOQ0:=Connection.Options.Authentication=auWindows;
OOQCOQO0Q0.OCCQOQQOQ0:=O00Q0QO0Q0;
OOQCOQO0Q0.O00COQQOQ0:=OC0Q0QO0Q0;
OOQCOQO0Q0.OO0COQQOQ0:=Connection.Options.TrustServerCertificate;
OOQCOQO0Q0.OO0QCCQOQ0:=Connection.Options.ConnectionTimeout;
OOQCOQO0Q0.OQ0QCCQOQ0(Connection.Options.Encrypt,O0C0OQO0Q0,OQ0OOQO0Q0);
except
OOQCOQO0Q0.O00QCCQOQ0;
raise;
end;
end;
procedure TTDS7Connector.Disconnect;
begin
if FOwner.NativeConnection then
OOQCOQO0Q0.O00QCCQOQ0
else
OOQCOQO0Q0.OOOQOQQOQ0:=nil;
end;
procedure TTDS7Connector.SetBrowseMode;
begin
FOwner.ExecSQL(O000OQQ0Q0);
end;
procedure TTDS7Connector.SetLockTimeout(OCOQ0QO0Q0:Integer);
begin
FOwner.ExecSQL('SET LOCK_TIMEOUT '+IntToStr(OCOQ0QO0Q0));
end;
procedure TTDS7Connector.SetDatabase(const OOQQ0QO0Q0:string);
begin
if FOwner.IsSQLAzureEdition then begin
Disconnect;
OOQCOQO0Q0.Free;
OCQ0OQO0Q0;
Connect;
end
else
FOwner.ExecSql('USE '+OOQQ0QO0Q0);
end;
procedure TTDS7Connector.AssignConnect(OOOQ0QO0Q0:TMSSQLConnector);
begin
OOQCOQO0Q0:=TTDS7Connector(OOOQ0QO0Q0).Protocol;
end;
class function TTDS7Connector.CloneException(O0QQ0QO0Q0:Exception):Exception;
begin
if O0QQ0QO0Q0 is ETDSError then begin
Result:=ETDSError.Create({$IFDEF USE_DB_ERROR}ETDSError(O0QQ0QO0Q0).ErrorSource,{$ENDIF}ETDSError(O0QQ0QO0Q0).Message);
ETDSError(Result).Assign(ETDSError(O0QQ0QO0Q0));
end
else
Result:=Exception.Create(O0QQ0QO0Q0.Message);
end;
function TTDS7Connector.GetServerName:string;
begin
Result:=OQQCOQO0Q0;
end;
function TTDS7Connector.GetServerVersion:string;
begin
Result:=OCQCOQO0Q0;
end;
function TTDS7Connector.GetServerMajorVer:integer;
begin
Result:=O0CCOQO0Q0;
end;
function TTDS7Connector.GetClientVersion:string;
var
OQOQ0QO0Q0:Word;
begin
OQOQ0QO0Q0:=OOQCOQO0Q0.OOC0QCQOQ0;
Result:=IntToStr(OQOQ0QO0Q0 shr 8)+'.'+IntToStr(OQOQ0QO0Q0 and$0F);
end;
function TTDS7Connector.ClientMajorVer:integer;
begin
Result:=OOQCOQO0Q0.OOC0QCQOQ0 shr 8;
end;
{$IFNDEF LITE}
{$IFDEF MSWINDOWS}
procedure TTDS7Connector.Enlist(OQQQ0QO0Q0:TMTSTransaction);
begin
raise Exception.Create('Not implemented yet');
end;
procedure TTDS7Connector.UnEnlist(OCQQ0QO0Q0:TMTSTransaction);
begin
raise Exception.Create('Not implemented yet');
end;
{$ENDIF}
{$ENDIF}
function TTDS7Transaction.OOCQ0QO0Q0:TMSSQLConnection;
var
OQCQ0QO0Q0:integer;
begin
if FConnections.Count=0 then
raise Exception.Create(SNoConnectionsInTransaction);
if FConnections.Count>1 then
raise Exception.Create(SMultiConnectionsInTransaction);
for OQCQ0QO0Q0:=0 to FConnections.Count-1 do
if not FConnections[OQCQ0QO0Q0].GetConnected then
raise Exception.Create(SConnectionInTransactionNotActive);
Result:=TMSSQLConnection(FConnections[0]);
end;
procedure TTDS7Transaction.StartTransaction;
var
OCCQ0QO0Q0:TMSSQLConnection;
O00C0QO0Q0:TTDS7Connector;
OO0C0QO0Q0:O0QQOOQ0Q0;
begin
OCCQ0QO0Q0:=OOCQ0QO0Q0;
O00C0QO0Q0:=OCCQ0QO0Q0.Connector as TTDS7Connector;
O00C0QO0Q0.Protocol.OOOOO0Q0Q0:=@O0CQ0QO0Q0;
if(O00C0QO0Q0.Protocol.OQ0COQQOQ0<O0Q0CCCOQ0)or not O00C0QO0Q0.Protocol.OQOOO0Q0Q0 then begin
OCCQ0QO0Q0.SetIsolationLevel(FIsolationLevel);
OCCQ0QO0Q0.ExecSQL('BEGIN TRANSACTION');
end
else begin
OO0C0QO0Q0:=O0QQOOQ0Q0.Create;
try
O00C0QO0Q0.Protocol.O00OC0Q0Q0(OO0C0QO0Q0,OOQ0CCQ0Q0,FIsolationLevel,'',nil);
finally
OO0C0QO0Q0.Free;
end;
end;
FActive:=True;
FNativeTransaction:=True;
end;
procedure TTDS7Transaction.Commit;
var
OQ0C0QO0Q0:TMSSQLConnection;
OC0C0QO0Q0:TTDS7Connector;
O0OC0QO0Q0:O0QQOOQ0Q0;
begin
OQ0C0QO0Q0:=OOCQ0QO0Q0;
OC0C0QO0Q0:=OQ0C0QO0Q0.Connector as TTDS7Connector;
if(OC0C0QO0Q0.Protocol.OQ0COQQOQ0<O0Q0CCCOQ0)or not OC0C0QO0Q0.Protocol.OQOOO0Q0Q0 then
OQ0C0QO0Q0.ExecSQL('COMMIT')
else begin
O0OC0QO0Q0:=O0QQOOQ0Q0.Create;
try
OC0C0QO0Q0.Protocol.O00OC0Q0Q0(O0OC0QO0Q0,OCQ0CCQ0Q0,ilCustom,'',nil);
finally
O0OC0QO0Q0.Free;
end;
end;
FActive:=False;
end;
procedure TTDS7Transaction.Rollback;
var
OOOC0QO0Q0:TMSSQLConnection;
OQOC0QO0Q0:TTDS7Connector;
OCOC0QO0Q0:O0QQOOQ0Q0;
begin
OOOC0QO0Q0:=OOCQ0QO0Q0;
OQOC0QO0Q0:=OOOC0QO0Q0.Connector as TTDS7Connector;
if(OQOC0QO0Q0.Protocol.OQ0COQQOQ0<O0Q0CCCOQ0)or not OQOC0QO0Q0.Protocol.OQOOO0Q0Q0 then
OOOC0QO0Q0.ExecSQL('ROLLBACK')
else begin
OCOC0QO0Q0:=O0QQOOQ0Q0.Create;
try
OQOC0QO0Q0.Protocol.O00OC0Q0Q0(OCOC0QO0Q0,O0C0CCQ0Q0,FIsolationLevel,'',nil);
finally
OCOC0QO0Q0.Free;
end;
end;
FActive:=False;
end;
procedure TTDS7Transaction.RollbackToSavepoint(const OOCC0QO0Q0:string);
var
OQCC0QO0Q0:TMSSQLConnection;
OCCC0QO0Q0:TTDS7Connector;
O0000QO0Q0:O0QQOOQ0Q0;
begin
OQCC0QO0Q0:=OOCQ0QO0Q0;
OCCC0QO0Q0:=OQCC0QO0Q0.Connector as TTDS7Connector;
if(OCCC0QO0Q0.Protocol.OQ0COQQOQ0<O0Q0CCCOQ0)or not OCCC0QO0Q0.Protocol.OQOOO0Q0Q0 then
OQCC0QO0Q0.ExecSQL('ROLLBACK TRANSACTION '+OOCC0QO0Q0)
else begin
O0000QO0Q0:=O0QQOOQ0Q0.Create;
try
OCCC0QO0Q0.Protocol.O00OC0Q0Q0(O0000QO0Q0,O0C0CCQ0Q0,ilCustom,OOCC0QO0Q0,nil);
finally
O0000QO0Q0.Free;
end;
end;
end;
procedure TTDS7Transaction.Savepoint(const O0QC0QO0Q0:string);
var
OOQC0QO0Q0:TMSSQLConnection;
OQQC0QO0Q0:TTDS7Connector;
OCQC0QO0Q0:string;
O0CC0QO0Q0:O0QQOOQ0Q0;
begin
OOQC0QO0Q0:=OOCQ0QO0Q0;
OQQC0QO0Q0:=OOQC0QO0Q0.Connector as TTDS7Connector;
if(OQQC0QO0Q0.Protocol.OQ0COQQOQ0<O0Q0CCCOQ0)or not OQQC0QO0Q0.Protocol.OQOOO0Q0Q0 then begin
if OOQC0QO0Q0.ServerMajorVer<=8 then
OCQC0QO0Q0:='IF (@@TRANCOUNT = 0) SELECT 1 FROM SYSOBJECTS WHERE 0=1; '
else
OCQC0QO0Q0:='';
OCQC0QO0Q0:=OCQC0QO0Q0+'SAVE TRANSACTION '+O0QC0QO0Q0;
OOQC0QO0Q0.ExecSQL(OCQC0QO0Q0);
end
else begin
O0CC0QO0Q0:=O0QQOOQ0Q0.Create;
try
OQQC0QO0Q0.Protocol.O00OC0Q0Q0(O0CC0QO0Q0,OOC0CCQ0Q0,ilCustom,O0QC0QO0Q0,nil);
finally
O0CC0QO0Q0.Free;
end;
end;
end;
constructor TTDS7Command.Create;
begin
inherited;
FCursorState:=csInactive;
O0COOCO0Q0:=False;
O0O0Q0Q0Q0:=O0QQOOQ0Q0.Create;
end;
destructor TTDS7Command.Destroy;
begin
OQQOOCO0Q0.Free;
Unprepare;
inherited;
O0O0Q0Q0Q0.Free;
end;
procedure TTDS7Command.OOCOQ0Q0Q0(OQCOQ0Q0Q0:Integer;OCCOQ0Q0Q0:integer;const O00QOCO0Q0:boolean);
begin
Params[OQCOQ0Q0Q0].SetNull(O00QOCO0Q0);
Params[OQCOQ0Q0Q0].ItemNull[OCCOQ0Q0Q0]:=O00QOCO0Q0;
end;
procedure TTDS7Command.OO0QOCO0Q0(OQ0QOCO0Q0:Integer;OC0QOCO0Q0:integer;const O0OQOCO0Q0:Variant);
begin
Params[OQ0QOCO0Q0].ItemValue[OC0QOCO0Q0]:=O0OQOCO0Q0;
end;
function TTDS7Command.OOOQOCO0Q0(OQOQOCO0Q0:Integer;OCOQOCO0Q0:integer):PVariant;
begin
if Params[OQOQOCO0Q0].ItemNull[OCOQOCO0Q0]then
Result:=@OOOOOOO0Q0
else
Result:=Params[OQOQOCO0Q0].GetItemPtr(OCOQOCO0Q0);
end;
function TTDS7Command.O0QQOCO0Q0(OOQQOCO0Q0:Integer;OQQQOCO0Q0:integer):TSharedObject;
begin
Result:=Params[OOQQOCO0Q0].GetObject;
end;
procedure TTDS7Command.OCQQOCO0Q0(O0CQOCO0Q0:Integer;OOCQOCO0Q0:integer;OQCQOCO0Q0:O0QOQQQ0Q0);
var
OCCQOCO0Q0:TParamDesc;
O00COCO0Q0:TTDS7RecordSet;
OO0COCO0Q0:OOOCOOQ0Q0;
OQ0COCO0Q0:IntPtr;
OC0COCO0Q0,O0OCOCO0Q0,OOOCOCO0Q0:string;
OQOCOCO0Q0:Integer;
OCOCOCO0Q0:OCCQOCQOQ0;
O0QCOCO0Q0:OC0QOCQOQ0;
OOQCOCO0Q0:OQOQCQCOQ0;
OQQCOCO0Q0:TMSFieldDesc;
OCQCOCO0Q0:Word;
O0CCOCO0Q0:Variant;
OOCCOCO0Q0:PItemHeader;
OQCCOCO0Q0:OQOQQQCOQ0;
begin
Assert(Params<>nil);
OCCQOCO0Q0:=Params[O0CQOCO0Q0];
Assert(IsClass(OCCQOCO0Q0.GetObject,TMSSQLTableObject));
O00COCO0Q0:=TTDSTableTypeRecordSet(TMSSQLTableObject(OCCQOCO0Q0.GetObject).RecordSet).OQ0QCQO0Q0;
OO0COCO0Q0:=OQ0Q0CO0Q0;
MSSQLInfo.SplitObjectName(TMSSQLTableObject(OCCQOCO0Q0.GetObject).TableTypeName,OC0COCO0Q0,O0OCOCO0Q0,OOOCOCO0Q0);
OQCQOCO0Q0.OC0Q00COQ0(0);
OQCQOCO0Q0.OC0Q00COQ0(Length(O0OCOCO0Q0));
OQCQOCO0Q0.OOQC00COQ0(WideString(O0OCOCO0Q0));
OQCQOCO0Q0.OC0Q00COQ0(Length(OOOCOCO0Q0));
OQCQOCO0Q0.OOQC00COQ0(WideString(OOOCOCO0Q0));
SetLength(OCOCOCO0Q0,O00COCO0Q0.FFields.Count);
OQCCOCO0Q0.OCOQQQCOQ0:=$0409;
OQCCOCO0Q0.O0QQQQCOQ0:=$0100;
OQCCOCO0Q0.OOQQQQCOQ0:=$68;
OQCQOCO0Q0.OCOQ00COQ0(O00COCO0Q0.FFields.Count);
for OQOCOCO0Q0:=0 to O00COCO0Q0.FFields.Count-1 do begin
OQQCOCO0Q0:=TMSFieldDesc(O00COCO0Q0.FFields[OQOCOCO0Q0]);
O0QCOCO0Q0:=@OCOCOCO0Q0[OQOCOCO0Q0];
O0QCOCO0Q0.OQOQOCQOQ0:=OQOCOCO0Q0;
O0QCOCO0Q0.OOOQOCQOQ0:=OQQCOCO0Q0.Name;
if(OO0COCO0Q0.OQ0COQQOQ0>=O0Q0CCCOQ0)and not(OQQCOCO0Q0.DataType in[dtMemo,dtWideMemo,dtBlob])then
O0QCOCO0Q0.OOCQOCQOQ0:=O0QOOOO0Q0[OQQCOCO0Q0.DataType]
else
O0QCOCO0Q0.OOCQOCQOQ0:=OCOOOOO0Q0[OQQCOCO0Q0.DataType];
if O0QCOCO0Q0.OOCQOCQOQ0=0 then
raise Exception.CreateFmt('Unknown DataType %d',[OQQCOCO0Q0.DataType]);
O0QCOCO0Q0.OQCQOCQOQ0:=OOQOOOO0Q0[OQQCOCO0Q0.DataType];
OOQCOCO0Q0:=@OQCOCQQ0Q0[O0QCOCO0Q0.OOCQOCQOQ0];
Assert(OOQCOCO0Q0.O0QQCQCOQ0<>'');
if OQQCOCO0Q0.Required then
OCQCOCO0Q0:=4
else
OCQCOCO0Q0:=$8005;
OO0COCO0Q0.OQQCC0Q0Q0(OQCQOCO0Q0,OQQCOCO0Q0.IsTimestamp,OCQCOCO0Q0,OQQCOCO0Q0.DataType,O0QCOCO0Q0.OOCQOCQOQ0,OOQCOCO0Q0,OQCCOCO0Q0,'',OQQCOCO0Q0.Length,OQQCOCO0Q0.Scale,OQQCOCO0Q0.Size);
end;
OQCQOCO0Q0.OC0Q00COQ0(OOOOOQQ0Q0);
OQ0COCO0Q0:=nil;
O00COCO0Q0.AllocRecBuf(OQ0COCO0Q0);
OOCCOCO0Q0:=O00COCO0Q0.CurrentItem;
try
O00COCO0Q0.SetToBegin;
while True do begin
O00COCO0Q0.GetNextRecord(OQ0COCO0Q0);
if O00COCO0Q0.Eof then
Break;
OQCQOCO0Q0.OC0Q00COQ0(O0OOOQQ0Q0);
for OQOCOCO0Q0:=0 to O00COCO0Q0.FFields.Count-1 do begin
OQQCOCO0Q0:=TMSFieldDesc(O00COCO0Q0.FFields[OQOCOCO0Q0]);
O00COCO0Q0.GetFieldAsVariant(OQQCOCO0Q0,OQ0COCO0Q0,O0CCOCO0Q0);
OOQCOCO0Q0:=@OQCOCQQ0Q0[OCOCOCO0Q0[OQOCOCO0Q0].OOCQOCQOQ0];
Assert(OOQCOCO0Q0.O0QQCQCOQ0<>'');
case OOQCOCO0Q0.OCQQCQCOQ0 of
OQQOOQCOQ0:
OO0COCO0Q0.OO0O00Q0Q0(OQCQOCO0Q0,OCOCOCO0Q0[OQOCOCO0Q0].OOCQOCQOQ0,OCOCOCO0Q0[OQOCOCO0Q0].OQCQOCQOQ0,O0CCOCO0Q0);
OCQOOQCOQ0:
OO0COCO0Q0.O0QQC0Q0Q0(OQCQOCO0Q0,OCOCOCO0Q0[OQOCOCO0Q0].OOCQOCQOQ0,OCOCOCO0Q0[OQOCOCO0Q0].OQCQOCQOQ0,OOQCOCO0Q0.OO0CCQCOQ0,False,O0CCOCO0Q0);
O0COOQCOQ0:
OO0COCO0Q0.O00CC0Q0Q0(CmdContext,OQCQOCO0Q0,OCOCOCO0Q0[OQOCOCO0Q0].OOCQOCQOQ0,OCOCOCO0Q0[OQOCOCO0Q0].OQCQOCQOQ0,OOQCOCO0Q0.OO0CCQCOQ0,False,OQOCOCO0Q0,O0CCOCO0Q0);
end;
end;
end;
finally
O00COCO0Q0.FreeRecBuf(OQ0COCO0Q0);
O00COCO0Q0.CurrentItem:=OOCCOCO0Q0;
end;
OQCQOCO0Q0.OC0Q00COQ0(OOOOOQQ0Q0);
end;
procedure TTDS7Command.O0Q0Q0Q0Q0;
var
OOQ0Q0Q0Q0:TTDS7Command;
OQQ0Q0Q0Q0:TMSParamDesc;
OCQ0Q0Q0Q0,O0C0Q0Q0Q0,OOC0Q0Q0Q0,
OQC0Q0Q0Q0,
OCC0Q0Q0Q0:Integer;
O00OQ0Q0Q0:Word;
begin
O0O0Q0Q0Q0.OO0CQ0COQ0:=Component;
O0O0Q0Q0Q0.OQ0CQ0COQ0:=GetParserClass;
O0O0Q0Q0Q0.O0OCQ0COQ0:=SQL;
O0O0Q0Q0Q0.OOCCQ0COQ0:=FNonBlocking and not O0COOCO0Q0;
O0O0Q0Q0Q0.OC0CQ0COQ0:=FConnection.Options.AutoTranslate;
OOQ0Q0Q0Q0:=TTDS7Command(GetBatchOwner);
if OOQ0Q0Q0Q0=nil then begin
OQC0Q0Q0Q0:=0;
OCC0Q0Q0Q0:=FParams.Count
end
else begin
OQC0Q0Q0Q0:=OOQ0Q0Q0Q0.FParamsInfo.Count;
OCC0Q0Q0Q0:=OQC0Q0Q0Q0*FBatchIters;
end;
SetLength(O0O0Q0Q0Q0.OCOQQ0COQ0,OCC0Q0Q0Q0);
for OCQ0Q0Q0Q0:=0 to OCC0Q0Q0Q0-1 do begin
if OOQ0Q0Q0Q0=nil then begin
OOC0Q0Q0Q0:=OCQ0Q0Q0Q0;
O0C0Q0Q0Q0:=0;
OQQ0Q0Q0Q0:=TMSParamDesc(FParams[OOC0Q0Q0Q0]);
end
else begin
OOC0Q0Q0Q0:=OCQ0Q0Q0Q0 mod OQC0Q0Q0Q0;
O0C0Q0Q0Q0:=FBatchOffset+OCQ0Q0Q0Q0 div OQC0Q0Q0Q0;
OQQ0Q0Q0Q0:=TMSParamDesc(OOQ0Q0Q0Q0.FParamsInfo[OOC0Q0Q0Q0].ParamRef);
end;
O0O0Q0Q0Q0.OCOQQ0COQ0[OCQ0Q0Q0Q0].OQOQOCQOQ0:=OCQ0Q0Q0Q0;
O0O0Q0Q0Q0.OCOQQ0COQ0[OCQ0Q0Q0Q0].OCOQOCQOQ0:=OOC0Q0Q0Q0;
O0O0Q0Q0Q0.OCOQQ0COQ0[OCQ0Q0Q0Q0].O0QQOCQOQ0:=O0C0Q0Q0Q0;
O0O0Q0Q0Q0.OCOQQ0COQ0[OCQ0Q0Q0Q0].OOOQOCQOQ0:=OQQ0Q0Q0Q0.GetName;
O0O0Q0Q0Q0.OCOQQ0COQ0[OCQ0Q0Q0Q0].OOQQOCQOQ0:=OQQ0Q0Q0Q0.GetParamType;
O0O0Q0Q0Q0.OCOQQ0COQ0[OCQ0Q0Q0Q0].O0CQOCQOQ0:=OQQ0Q0Q0Q0.GetIsBound;
O0O0Q0Q0Q0.OCOQQ0COQ0[OCQ0Q0Q0Q0].OQQQOCQOQ0:=OQQ0Q0Q0Q0.GetSize;
O0O0Q0Q0Q0.OCOQQ0COQ0[OCQ0Q0Q0Q0].OCQQOCQOQ0:=OQQ0Q0Q0Q0.GetScale;
if OQ0Q0CO0Q0.OQ0COQQOQ0>=O0Q0CCCOQ0 then
O0O0Q0Q0Q0.OCOQQ0COQ0[OCQ0Q0Q0Q0].OOCQOCQOQ0:=O0QOOOO0Q0[OQQ0Q0Q0Q0.GetDataType]
else
O0O0Q0Q0Q0.OCOQQ0COQ0[OCQ0Q0Q0Q0].OOCQOCQOQ0:=OCOOOOO0Q0[OQQ0Q0Q0Q0.GetDataType];
O00OQ0Q0Q0:=OQQ0Q0Q0Q0.GetDataType;
O0O0Q0Q0Q0.OCOQQ0COQ0[OCQ0Q0Q0Q0].OQCQOCQOQ0:=OOQOOOO0Q0[O00OQ0Q0Q0];
end;
if OOQ0Q0Q0Q0=nil then begin
O0O0Q0Q0Q0.OQCCQ0COQ0:=OOCOQ0Q0Q0;
O0O0Q0Q0Q0.OCCCQ0COQ0:=OO0QOCO0Q0;
O0O0Q0Q0Q0.O000Q0COQ0:=OOOQOCO0Q0;
O0O0Q0Q0Q0.OO00Q0COQ0:=O0QQOCO0Q0;
O0O0Q0Q0Q0.OOCQOOQ0Q0:=OCQQOCO0Q0;
end
else begin
O0O0Q0Q0Q0.OQCCQ0COQ0:=OOQ0Q0Q0Q0.OOCOQ0Q0Q0;
O0O0Q0Q0Q0.OCCCQ0COQ0:=OOQ0Q0Q0Q0.OO0QOCO0Q0;
O0O0Q0Q0Q0.O000Q0COQ0:=OOQ0Q0Q0Q0.OOOQOCO0Q0;
O0O0Q0Q0Q0.OO00Q0COQ0:=OOQ0Q0Q0Q0.O0QQOCO0Q0;
O0O0Q0Q0Q0.OOCQOOQ0Q0:=OOQ0Q0Q0Q0.OCQQOCO0Q0;
end;
end;
function TTDS7Command.OQ0Q0CO0Q0:OOOCOOQ0Q0;
begin
Result:=TTDS7Connector(FConnection.Connector).Protocol;
end;
procedure TTDS7Command.BreakExec;
begin
if FNonBlocking and not O0COOCO0Q0 then
FreeAndNil(OQQOOCO0Q0)
else
FWaitForBreak:=True;
end;
procedure TTDS7Command.OO0OQ0Q0Q0(OQ0OQ0Q0Q0:TObject);
begin
OCQOQ0Q0Q0(OQQOOCO0Q0.LastException);
end;
procedure TTDS7Command.OC0OQ0Q0Q0(O0OOQ0Q0Q0:TObject;OOOOQ0Q0Q0:Exception;var OQOOQ0Q0Q0:boolean);
begin
if(OOOOQ0Q0Q0 is ETDSError)then
FConnection.DoError(ETDSError(OOOOQ0Q0Q0),OQOOQ0Q0Q0);
end;
procedure TTDS7Command.OCOOQ0Q0Q0;
var
O0QOQ0Q0Q0:boolean;
OOQOQ0Q0Q0:OOOCOOQ0Q0;
OQQOQ0Q0Q0:Byte;
begin
OOQOQ0Q0Q0:=OQ0Q0CO0Q0;
O0O0Q0Q0Q0.O00CQ0COQ0.O0QOO0COQ0;
while not OQQOOCO0Q0.Terminated do begin
O0QOQ0Q0Q0:=OOQOQ0Q0Q0.OC0OQCQOQ0(O0O0Q0Q0Q0,OQQOQ0Q0Q0);
if O0QOQ0Q0Q0 then begin
OOQOQ0Q0Q0.O00OQCQOQ0(CmdContext,OQQOQ0Q0Q0);
Break;
end;
end;
end;
procedure TTDS7Command.OCQOQ0Q0Q0(O0COQ0Q0Q0:Exception);
begin
OCQOOCO0Q0:=True;
if IsQuery and O0COOCO0Q0 then
FCursorState:=csExecuted
else
FCursorState:=csInactive;
try
if Assigned(FAfterExecute)then
FAfterExecute(O0COQ0Q0Q0=nil);
finally
FExecuting:=False;
FWaitForBreak:=False;
end;
end;
procedure TTDS7Command.OCO0OCO0Q0(O0Q0OCO0Q0:Integer;const OOQ0OCO0Q0:string;OQQ0OCO0Q0:TParamDirection;OCQ0OCO0Q0:Word;O0C0OCO0Q0:Variant);
var
OOC0OCO0Q0:TParamDesc;
begin
OOC0OCO0Q0:=TParamDesc.Create;
OOC0OCO0Q0.SetName(OOQ0OCO0Q0);
OOC0OCO0Q0.SetParamType(OQQ0OCO0Q0);
OOC0OCO0Q0.SetDataType(OCQ0OCO0Q0);
OOC0OCO0Q0.SetValue(O0C0OCO0Q0);
Params.Insert(O0Q0OCO0Q0,OOC0OCO0Q0);
end;
procedure TTDS7Command.OQC0OCO0Q0(OCC0OCO0Q0,O00OOCO0Q0:Integer);
var
OO0OOCO0Q0:Integer;
begin
for OO0OOCO0Q0:=0 to O00OOCO0Q0-1 do
Params.Delete(OCC0OCO0Q0);
end;
procedure TTDS7Command.OCCCOCO0Q0;
const
O000OCO0Q0:array[ctDefaultResultSet..ctBaseTable]of Integer=(
OO0CQCQ0Q0,
OOOCQCQ0Q0 or OQQCQCQ0Q0 or OQCCQCQ0Q0,
OQ0CQCQ0Q0 or OQQCQCQ0Q0 or OCQCQCQ0Q0,
OC0CQCQ0Q0 or OQQCQCQ0Q0 or OCQCQCQ0Q0 or O0CCQCQ0Q0,
OC0CQCQ0Q0 or OQQCQCQ0Q0 or OCQCQCQ0Q0 or O0CCQCQ0Q0
);
OO00OCO0Q0:array[ctDefaultResultSet..ctBaseTable]of Integer=(
0,
OQ0CQCQ0Q0 or OQO0QCQ0Q0 or OCO0QCQ0Q0,
OQ00QCQ0Q0 or OOO0QCQ0Q0 or OQO0QCQ0Q0 or OOQ0QCQ0Q0,
OQ00QCQ0Q0 or OQO0QCQ0Q0 or OOQ0QCQ0Q0,
OQ00QCQ0Q0 or OQO0QCQ0Q0 or OOQ0QCQ0Q0
);
var
OQ00OCO0Q0:Integer;
begin
try
OCO0OCO0Q0(0,'RETURN_VALUE',pdResult,dtInteger,Unassigned);
OCO0OCO0Q0(1,'CursorHandle',pdOutput,dtInteger,Unassigned);
OCO0OCO0Q0(2,'Statement',pdInput,dtWideString,FSQL);
OCO0OCO0Q0(3,'scrollopt',pdOutput,dtInteger,O000OCO0Q0[OOCOOCO0Q0]);
OCO0OCO0Q0(4,'ccopt',pdOutput,dtInteger,OO00OCO0Q0[OOCOOCO0Q0]);
OCO0OCO0Q0(5,'rowcount',pdOutput,dtInteger,Unassigned);
O0Q0Q0Q0Q0;
if OQ0Q0CO0Q0.O0QOC0Q0Q0(O0O0Q0Q0Q0,OQCOCCQ0Q0,OOCQQCQ0Q0)=0 then begin
OCCOOCO0Q0:=True;
OQCOOCO0Q0:=Params.FindParam('CursorHandle').Value;
OQ00OCO0Q0:=Params.FindParam('scrollopt').Value;
if(OQ00OCO0Q0 and OQ0CQCQ0Q0)<>0 then
OOCOOCO0Q0:=ctKeyset
else
if(OQ00OCO0Q0 and OC0CQCQ0Q0)<>0 then
OOCOOCO0Q0:=ctDynamic
else
if(OQ00OCO0Q0 and OOOCQCQ0Q0)<>0 then
OOCOOCO0Q0:=ctStatic
else
raise Exception.Create(Format('Unknown cursor type %.2X',[OQ00OCO0Q0]));
O0O0Q0Q0Q0.OQOCQ0COQ0:=Params.FindParam('rowcount').Value;
end;
finally
OQC0OCO0Q0(0,6);
end;
end;
procedure TTDS7Command.OC00OCO0Q0;
begin
try
OCO0OCO0Q0(0,'RETURN_VALUE',pdResult,dtInteger,Unassigned);
OCO0OCO0Q0(1,'CursorHandle',pdInput,dtInteger,OQCOOCO0Q0);
O0Q0Q0Q0Q0;
OQ0Q0CO0Q0.O0QOC0Q0Q0(O0O0Q0Q0Q0,OOOQQCQ0Q0,OOCQQCQ0Q0);
OCCOOCO0Q0:=False;
finally
OQC0OCO0Q0(0,2);
end;
end;
procedure TTDS7Command.O0O0OCO0Q0(OOO0OCO0Q0,OQO0OCO0Q0:Integer);
begin
try
OCO0OCO0Q0(0,'RETURN_VALUE',pdResult,dtInteger,Unassigned);
OCO0OCO0Q0(1,'CursorHandle',pdInput,dtInteger,OQCOOCO0Q0);
OCO0OCO0Q0(2,'Code',pdInput,dtInteger,OOO0OCO0Q0);
OCO0OCO0Q0(3,'Value',pdInput,dtInteger,OQO0OCO0Q0);
O0Q0Q0Q0Q0;
OQ0Q0CO0Q0.O0QOC0Q0Q0(O0O0Q0Q0Q0,O0OQQCQ0Q0,OOCQQCQ0Q0);
finally
OQC0OCO0Q0(0,4);
end;
end;
function TTDS7Command.FetchCursor(O0CQ0CO0Q0:Integer;var OOCQ0CO0Q0,OQCQ0CO0Q0:Integer):Integer;
begin
try
OCO0OCO0Q0(0,'RETURN_VALUE',pdResult,dtInteger,Unassigned);
OCO0OCO0Q0(1,'CursorHandle',pdInput,dtInteger,OQCOOCO0Q0);
OCO0OCO0Q0(2,'FetchType',pdInput,dtInteger,O0CQ0CO0Q0);
if(O0CQ0CO0Q0 and OQ0OQCQ0Q0)<>0 then
OCO0OCO0Q0(3,'RowNum',pdInputOutput,dtInteger,OOCQ0CO0Q0)
else
OCO0OCO0Q0(3,'RowNum',pdInput,dtInteger,OOCQ0CO0Q0);
if(O0CQ0CO0Q0 and OQ0OQCQ0Q0)<>0 then
OCO0OCO0Q0(4,'NRows',pdInputOutput,dtInteger,OQCQ0CO0Q0)
else
OCO0OCO0Q0(4,'NRows',pdInput,dtInteger,OQCQ0CO0Q0);
O0Q0Q0Q0Q0;
Result:=OQ0Q0CO0Q0.O0QOC0Q0Q0(O0O0Q0Q0Q0,OC0QQCQ0Q0,OCCQQCQ0Q0);
if(Result=0)and((O0CQ0CO0Q0 and OQ0OQCQ0Q0)<>0)then begin
OOCQ0CO0Q0:=Params.FindParam('RowNum').Value;
OQCQ0CO0Q0:=Params.FindParam('NRows').Value;
end;
if Result=OOQOCCQ0Q0 then begin
raise Exception.Create(O0CQQCQ0Q0[OC0QQCQ0Q0]+' exception '+O0COCCQ0Q0[Result]);
end;
finally
OQC0OCO0Q0(0,5);
end;
end;
procedure TTDS7Command.DeleteCursor;
var
OO0C0CO0Q0:Integer;
begin
try
OCO0OCO0Q0(0,'RETURN_VALUE',pdResult,dtInteger,Unassigned);
OCO0OCO0Q0(1,'CursorHandle',pdInput,dtInteger,OQCOOCO0Q0);
OCO0OCO0Q0(2,'optype',pdInput,dtInteger,O0COQCQ0Q0 or O0QOQCQ0Q0);
OCO0OCO0Q0(3,'RowNum',pdInput,dtInteger,1);
O0Q0Q0Q0Q0;
OO0C0CO0Q0:=OQ0Q0CO0Q0.O0QOC0Q0Q0(O0O0Q0Q0Q0,OOCOCCQ0Q0,OCCQQCQ0Q0);
if OO0C0CO0Q0=OOQOCCQ0Q0 then begin
raise Exception.Create(O0CQQCQ0Q0[OOCOCCQ0Q0]+' exception '+O0COCCQ0Q0[OO0C0CO0Q0]);
end;
finally
OQC0OCO0Q0(0,4);
end;
end;
procedure TTDS7Command.InsertCursor(const OCCQ0CO0Q0:string);
begin
try
OCO0OCO0Q0(0,'RETURN_VALUE',pdResult,dtInteger,Unassigned);
OCO0OCO0Q0(1,'CursorHandle',pdInput,dtInteger,OQCOOCO0Q0);
OCO0OCO0Q0(2,'optype',pdInput,dtInteger,OOQOQCQ0Q0);
OCO0OCO0Q0(3,'rownum',pdInput,dtInteger,0);
OCO0OCO0Q0(4,'tablename',pdInput,dtWideString,WideString(OCCQ0CO0Q0));
O0Q0Q0Q0Q0;
OQ0Q0CO0Q0.O0QOC0Q0Q0(O0O0Q0Q0Q0,OOCOCCQ0Q0,OCCQQCQ0Q0,5);
finally
OQC0OCO0Q0(0,5);
end;
end;
procedure TTDS7Command.UpdateCursor(const O00C0CO0Q0:string);
begin
try
OCO0OCO0Q0(0,'RETURN_VALUE',pdResult,dtInteger,Unassigned);
OCO0OCO0Q0(1,'CursorHandle',pdInput,dtInteger,OQCOOCO0Q0);
OCO0OCO0Q0(2,'optype',pdInput,dtInteger,O0COQCQ0Q0 or OCOOQCQ0Q0);
OCO0OCO0Q0(3,'rownum',pdInput,dtInteger,1);
OCO0OCO0Q0(4,'tablename',pdInput,dtWideString,WideString(O00C0CO0Q0));
O0Q0Q0Q0Q0;
OQ0Q0CO0Q0.O0QOC0Q0Q0(O0O0Q0Q0Q0,OOCOCCQ0Q0,OCCQQCQ0Q0,5);
finally
OQC0OCO0Q0(0,5);
end;
end;
procedure TTDS7Command.RefreshCursor;
begin
try
OCO0OCO0Q0(0,'RETURN_VALUE',pdResult,dtInteger,Unassigned);
OCO0OCO0Q0(1,'CursorHandle',pdInput,dtInteger,OQCOOCO0Q0);
OCO0OCO0Q0(2,'optype',pdInput,dtInteger,O0COQCQ0Q0 or OQQOQCQ0Q0);
OCO0OCO0Q0(3,'rownum',pdInput,dtInteger,1);
O0Q0Q0Q0Q0;
OQ0Q0CO0Q0.O0QOC0Q0Q0(O0O0Q0Q0Q0,OOCOCCQ0Q0,OCCQQCQ0Q0,4);
finally
OQC0OCO0Q0(0,4);
end;
end;
procedure TTDS7Command.Execute;
function OQ0C0CO0Q0(const OC0C0CO0Q0:string):Boolean;
var
O0OC0CO0Q0:string;
begin
O0OC0CO0Q0:=UpperCase(OC0C0CO0Q0);
Result:=(Pos('{',O0OC0CO0Q0)=1)or
(((Pos('EXECUTE',O0OC0CO0Q0)=1)or(Pos('EXEC',O0OC0CO0Q0)=1))and(Params.Count>0));
end;
function OOOC0CO0Q0(const OQOC0CO0Q0:string):string;
var
OCOC0CO0Q0:StringBuilder;
O0QC0CO0Q0:TSQLParser;
OOQC0CO0Q0:Integer;
OQQC0CO0Q0,OCQC0CO0Q0:string;
O0CC0CO0Q0,OOCC0CO0Q0:Boolean;
begin
if(Length(OQOC0CO0Q0)>1)and(OQOC0CO0Q0[1]='{')and(OQOC0CO0Q0[Length(OQOC0CO0Q0)]='}')then
OQQC0CO0Q0:=Copy(OQOC0CO0Q0,2,Length(OQOC0CO0Q0)-2)
else
OQQC0CO0Q0:=OQOC0CO0Q0;
Result:='';
OOCC0CO0Q0:=False;
Result:='';
O0CC0CO0Q0:=False;
OCOC0CO0Q0:=StringBuilder.Create(Length(OQQC0CO0Q0)+Length(OQQC0CO0Q0)div 2);
try
O0QC0CO0Q0:=GetParserClass.Create(OQQC0CO0Q0);
try
O0QC0CO0Q0.OmitBlank:=False;
O0QC0CO0Q0.OmitComment:=True;
O0QC0CO0Q0.QuotedString:=True;
O0QC0CO0Q0.DecSeparator:='.';
O0QC0CO0Q0.ToBegin;
repeat
OOQC0CO0Q0:=O0QC0CO0Q0.GetNext(OCQC0CO0Q0);
if(OOQC0CO0Q0=lcIdent)and(OCQC0CO0Q0='CALL')or(OCQC0CO0Q0='EXEC')or(OCQC0CO0Q0='EXECUTE')then
O0CC0CO0Q0:=True
else if OOQC0CO0Q0=lxLeftBracket then
O0CC0CO0Q0:=False
else if OOQC0CO0Q0=lxQuestion then
if Result<>''then
O0CC0CO0Q0:=False
else
OOCC0CO0Q0:=True
else if(OOQC0CO0Q0=lxEqual)then
OOCC0CO0Q0:=False
else if O0CC0CO0Q0 and not OOCC0CO0Q0 then
Result:=Result+Trim(OCQC0CO0Q0);
until OOQC0CO0Q0=lcEnd;
finally
O0QC0CO0Q0.Free;
end;
finally
OCOC0CO0Q0.Free;
end;
end;
var
OQCC0CO0Q0:string;
begin
if(FCursorState<>csInactive)and(FCursorState<>csPrepared)then
Exit;
O0O0Q0Q0Q0.OCQCQ0COQ0:=False;
OCQOOCO0Q0:=False;
FExecuting:=True;
FWaitForBreak:=False;
SetCursorState(csExecuting);
try
if not OQ0OOCO0Q0 then
OO0Q0CO0Q0;
O0Q0Q0Q0Q0;
if OC0OOCO0Q0 then
OQ0Q0CO0Q0.OQCQQ0Q0Q0(O0O0Q0Q0Q0,SpParamsSetProcedureName,SpParamsSetOveroladNum)
else
if FIsSProc and(OCO0Q0Q0Q0<>'')then
OQ0Q0CO0Q0.OQQQQ0Q0Q0(O0O0Q0Q0Q0,OCO0Q0Q0Q0)
else
if OQ0OOCO0Q0 then
OQ0Q0CO0Q0.OC0QQ0Q0Q0(O0O0Q0Q0Q0,O0QQQCQ0Q0,OOO0Q0Q0Q0)
else
if OQ0C0CO0Q0(FSQL)then begin
OQCC0CO0Q0:=OOOC0CO0Q0(FSQL);
OQ0Q0CO0Q0.OQQQQ0Q0Q0(O0O0Q0Q0Q0,OQCC0CO0Q0);
end
else begin
if OCCOOCO0Q0 then
OC00OCO0Q0;
O0O0Q0Q0Q0.O0OCQ0COQ0:=FSQL;
if not(OOCOOCO0Q0 in ServerCursorTypes)and(OOCOOCO0Q0<>ctBaseTable)then
OQ0Q0CO0Q0.O0COQCQOQ0(O0O0Q0Q0Q0,FieldUpdateOnly)
else begin
OCCCOCO0Q0;
O0O0OCO0Q0(3,0);
end;
end;
{$IFDEF AUTOTEST}
if not OC0OOCO0Q0 then
Inc(__ServerExecuteCount);
{$ENDIF}
except
on E:Exception do begin
OCQOQ0Q0Q0(E);
O0O0Q0Q0Q0.OCQQQ0COQ0;
O0O0Q0Q0Q0.OCQCQ0COQ0:=False;
raise;
end;
end;
if FNonBlocking and not O0COOCO0Q0 then begin
FreeAndNil(OQQOOCO0Q0);
OQQOOCO0Q0:=TMSThreadWrapper.Create(Self,OCOOQ0Q0Q0);
OQQOOCO0Q0.OnException:=OC0OQ0Q0Q0;
OQQOOCO0Q0.OnTerminate:=OO0OQ0Q0Q0;
OQQOOCO0Q0.Resume;
end
else
OCQOQ0Q0Q0(nil);
end;
procedure TTDS7Command.Close;
begin
if OCCOOCO0Q0 then
OC00OCO0Q0;
O0O0Q0Q0Q0.OCQQQ0COQ0;
end;
function TTDS7Command.GetPrepared:Boolean;
begin
Result:=OQ0OOCO0Q0;
end;
procedure TTDS7Command.Prepare;
begin
if OQ0OOCO0Q0 then
Exit;
OO0Q0CO0Q0;
{$IFDEF AUTOTEST}
Inc(__ServerPrepareCount);
{$ENDIF}
inherited;
if FIsSProc then
OOO0Q0Q0Q0:=0
else
OOO0Q0Q0Q0:=-1;
O0Q0Q0Q0Q0;
OQ0Q0CO0Q0.OC0QQ0Q0Q0(O0O0Q0Q0Q0,OCOQQCQ0Q0,OOO0Q0Q0Q0);
OQ0OOCO0Q0:=True;
end;
procedure TTDS7Command.Unprepare;
begin
if not OQ0OOCO0Q0 then
Exit;
O0O0Q0Q0Q0.OCQQQ0COQ0;
inherited;
OQ0OOCO0Q0:=False;
OQ0Q0CO0Q0.OC0QQ0Q0Q0(O0O0Q0Q0Q0,OCQQQCQ0Q0,OOO0Q0Q0Q0);
end;
function TTDS7Command.HasNextResult:boolean;
begin
Result:=O0O0Q0Q0Q0.OCQCQ0COQ0;
end;
function TTDS7Command.CheckNextResult:boolean;
begin
O0O0Q0Q0Q0.OCQQQ0COQ0;
O0O0Q0Q0Q0.OCQCQ0COQ0:=False;
O0O0Q0Q0Q0.O0QCQ0COQ0:=False;
OQ0Q0CO0Q0.OQC0QCQOQ0(O0O0Q0Q0Q0);
Result:=IsQuery and(O0O0Q0Q0Q0.OOOQQ0COQ0<>nil);
if Result then
SetCursorState(csExecuted);
end;
procedure TTDS7Command.OO0Q0CO0Q0;
begin
{$IFDEF AUTOTEST}
if not OC0OOCO0Q0 then
Inc(__SetCommandPropCount);
{$ENDIF}
end;
function TTDS7Command.GetProp(O0CCCCO0Q0:Integer;out OOCCCCO0Q0:variant):Boolean;
begin
Result:=True;
case O0CCCCO0Q0 of
prRowsProcessed:
if CmdContext.OQOCQ0COQ0=-1 then
OOCCCCO0Q0:=0
else
OOCCCCO0Q0:=CmdContext.OQOCQ0COQ0;
prCanReadParams:
OOCCCCO0Q0:=OCQOOCO0Q0;
else
Result:=inherited GetProp(O0CCCCO0Q0,OOCCCCO0Q0);
end;
end;
function TTDS7Command.SetProp(OQCCCCO0Q0:Integer;const OCCCCCO0Q0:variant):Boolean;
begin
Result:=True;
case OQCCCCO0Q0 of
prCanReadParams:
OCQOOCO0Q0:=OCCCCCO0Q0;
prNotification:
OQOOOCO0Q0:=OCCCCCO0Q0;
prNotificationMessage:
OCOOOCO0Q0:=OCCCCCO0Q0;
prNotificationService:
O0QOOCO0Q0:=OCCCCCO0Q0;
prNotificationTimeout:
OOQOOCO0Q0:=OCCCCCO0Q0;
prOutputStream:
raise Exception.Create(Format(SPropertyNotImplemented,['OutputStream']));
else
Result:=inherited SetProp(OQCCCCO0Q0,OCCCCCO0Q0);
end;
end;
function TTDS7Command.OC0Q0CO0Q0:Boolean;
begin
Result:=(O0O0Q0Q0Q0.OCOCQ0COQ0 or O0O0Q0Q0Q0.O0QCQ0COQ0)
and(O0O0Q0Q0Q0.OOOQQ0COQ0<>nil);
end;
procedure TTDS7Command.InternalExecuteBatch(OOOQ0CO0Q0,OQOQ0CO0Q0:integer);
var
OCOQ0CO0Q0,
O0QQ0CO0Q0:integer;
OOQQ0CO0Q0,OQQQ0CO0Q0:integer;
OCQQ0CO0Q0:TTDS7Command;
begin
OCQQ0CO0Q0:=TTDS7Command(GetBatchCommand);
Assert(OCQQ0CO0Q0<>nil);
if FParamsInfo.Count>0 then
OCOQ0CO0Q0:=2000 div FParamsInfo.Count
else
OCOQ0CO0Q0:=2000;
if OCOQ0CO0Q0>OOOQ0CO0Q0 then
OCOQ0CO0Q0:=OOOQ0CO0Q0;
O0O0Q0Q0Q0.OQOCQ0COQ0:=0;
if OCOQ0CO0Q0<=1 then begin
for OOQQ0CO0Q0:=0 to OOOQ0CO0Q0-1 do begin
inherited InternalExecuteBatch(1,OQOQ0CO0Q0+OOQQ0CO0Q0);
O0O0Q0Q0Q0.OQOCQ0COQ0:=O0O0Q0Q0Q0.OQOCQ0COQ0+1;
end;
end
else begin
OQQQ0CO0Q0:=0;
O0QQ0CO0Q0:=0;
FParamsProcessed:=0;
while OQQQ0CO0Q0<OOOQ0CO0Q0 do begin
if OQQQ0CO0Q0+OCOQ0CO0Q0>OOOQ0CO0Q0 then
OCOQ0CO0Q0:=OOOQ0CO0Q0-OQQQ0CO0Q0;
if O0QQ0CO0Q0<>OCOQ0CO0Q0 then
OCQQ0CO0Q0.SetSQL(GetBatchSQL(OCOQ0CO0Q0));
OCQQ0CO0Q0.FBatchIters:=OCOQ0CO0Q0;
OCQQ0CO0Q0.FBatchOffset:=OQOQ0CO0Q0+OQQQ0CO0Q0;
OCQQ0CO0Q0.Execute;
O0O0Q0Q0Q0.OQOCQ0COQ0:=O0O0Q0Q0Q0.OQOCQ0COQ0+OCQQ0CO0Q0.O0O0Q0Q0Q0.OQOCQ0COQ0;
inc(FParamsProcessed,OCOQ0CO0Q0);
Inc(OQQQ0CO0Q0,OCOQ0CO0Q0);
O0QQ0CO0Q0:=OCOQ0CO0Q0;
end;
end;
end;
function OQQOOOO0Q0(OCQOOOO0Q0:TParamDesc):boolean;{$IFDEF USE_INLINE}inline;{$ENDIF}
begin
Result:=(OCQOOOO0Q0.GetDataType in[dtBlob,dtMemo,dtWideMemo])and
(OCQOOOO0Q0.GetParamType in[pdResult,pdOutput,pdInputOutput]);
end;
function O0COOOO0Q0(OOCOOOO0Q0:integer):boolean;{$IFDEF USE_INLINE}inline;{$ENDIF}
begin
Result:=OOCOOOO0Q0>=9;
end;
function OQCOOOO0Q0(const OCCOOOO0Q0:string;O00Q0OO0Q0:TTDS7RecordSet):integer;
var
OO0Q0OO0Q0:integer;
begin
for OO0Q0OO0Q0:=0 to O00Q0OO0Q0.Fields.Count-1 do
if O00Q0OO0Q0.Fields[OO0Q0OO0Q0].Name=OCCOOOO0Q0 then begin
Result:=O00Q0OO0Q0.Fields[OO0Q0OO0Q0].Offset;
Exit;
end;
Result:=-MaxInt;
Assert(False,'Unknown field name '+OCCOOOO0Q0);
end;
function TTDS7Command.CreateProcCall(const OCCC0CO0Q0:string;O0000CO0Q0,OO000CO0Q0:Boolean):string;
procedure OQ000CO0Q0(var OC000CO0Q0:string;out O0O00CO0Q0:string);
var
OOO00CO0Q0:integer;
begin
O0O00CO0Q0:='';
OOO00CO0Q0:=Pos(';',OC000CO0Q0);
if OOO00CO0Q0>0 then begin
OOO00CO0Q0:=Length(OC000CO0Q0);
while CharInSet(OC000CO0Q0[OOO00CO0Q0],['0'..'9'])do
Dec(OOO00CO0Q0);
if OC000CO0Q0[OOO00CO0Q0]=';'then begin
O0O00CO0Q0:=Copy(OC000CO0Q0,OOO00CO0Q0+1,Length(OC000CO0Q0)-OOO00CO0Q0);
OC000CO0Q0:=Copy(OC000CO0Q0,1,OOO00CO0Q0-1);
end;
end;
end;
procedure OQO00CO0Q0(const OCO00CO0Q0:Boolean;out O0Q00CO0Q0:string);
var
OOQ00CO0Q0:TTDS7RecordSet;
procedure OQQ00CO0Q0;
var
OCQ00CO0Q0,O0C00CO0Q0,OOC00CO0Q0,OQC00CO0Q0,OCC00CO0Q0,O00O0CO0Q0,OO0O0CO0Q0,OQ0O0CO0Q0:integer;
OC0O0CO0Q0:TMSParamDesc;
O0OO0CO0Q0:TParamDirection;
OOOO0CO0Q0,OQOO0CO0Q0:string;
OCOO0CO0Q0:word;
O0QO0CO0Q0:Boolean;
OOQO0CO0Q0:IntPtr;
OQQO0CO0Q0:WideString;
OCQO0CO0Q0:word;
O0CO0CO0Q0:integer;
begin
FParams.Clear;
OCQ00CO0Q0:=OQCOOOO0Q0('PARAMETER_NAME',OOQ00CO0Q0);
O0C00CO0Q0:=OQCOOOO0Q0('TYPE_NAME',OOQ00CO0Q0);
OOC00CO0Q0:=OQCOOOO0Q0('PARAMETER_TYPE',OOQ00CO0Q0);
OQC00CO0Q0:=OQCOOOO0Q0('PARAMETER_HASDEFAULT',OOQ00CO0Q0);
OCC00CO0Q0:=OQCOOOO0Q0('PARAMETER_DEFAULT',OOQ00CO0Q0);
O00O0CO0Q0:=OQCOOOO0Q0('DATA_TYPE',OOQ00CO0Q0);
OO0O0CO0Q0:=OQCOOOO0Q0('CHARACTER_OCTET_LENGTH',OOQ00CO0Q0);
OQ0O0CO0Q0:=OQCOOOO0Q0('CHARACTER_MAXIMUM_LENGTH',OOQ00CO0Q0);
OOQO0CO0Q0:=nil;
OOQ00CO0Q0.AllocRecBuf(OOQO0CO0Q0);
try
while True do begin
OOQ00CO0Q0.GetNextRecord(OOQO0CO0Q0);
if OOQ00CO0Q0.Eof then
Break;
O0CO0CO0Q0:=Marshal.ReadInt32(OOQO0CO0Q0,OO0O0CO0Q0);
O0QO0CO0Q0:=(O0CO0CO0Q0>=OQO0OQQ0Q0-1)or(O0CO0CO0Q0=0);
OCQO0CO0Q0:=word(Marshal.ReadInt16(OOQO0CO0Q0,O00O0CO0Q0));
OOOO0CO0Q0:=string(Marshal.PtrToStringUni(PtrOffset(OOQO0CO0Q0,O0C00CO0Q0)));
if ConvertOLEDBTypeToInternalFormat(OCQO0CO0Q0,O0QO0CO0Q0,OOOO0CO0Q0<>'varbinary',
CalcEnableBCD,CalcEnableFMTBCD,False,{$IFDEF LITE}0,0,{$ENDIF} 0,0,
True,FConnection.Options.WideMemos,True,OCOO0CO0Q0,prDirect)
then begin
O0OO0CO0Q0:=ConvertOLEDBParamTypeToCR(Marshal.ReadInt16(OOQO0CO0Q0,OOC00CO0Q0));
OC0O0CO0Q0:=TMSParamDesc.Create;
FParams.Add(OC0O0CO0Q0);
OC0O0CO0Q0.SetParamType(O0OO0CO0Q0);
OC0O0CO0Q0.SetDataType(OCOO0CO0Q0);
if OCOO0CO0Q0=dtTable then
OC0O0CO0Q0.TableTypeName:=OOOO0CO0Q0;
OQOO0CO0Q0:=GetParamNameWODog(string(Marshal.PtrToStringUni(PtrOffset(OOQO0CO0Q0,OCQ00CO0Q0))));
OC0O0CO0Q0.SetName(OQOO0CO0Q0);
if Marshal.ReadByte(OOQO0CO0Q0,OQC00CO0Q0)<>0 then begin
OQQO0CO0Q0:=Marshal.PtrToStringUni(PtrOffset(OOQO0CO0Q0,OCC00CO0Q0));
OC0O0CO0Q0.SetValue(OQQO0CO0Q0);
end;
if OQQOOOO0Q0(OC0O0CO0Q0)and not O0COOOO0Q0(FConnection.ServerMajorVer)then
OC0O0CO0Q0.SetParamType(pdInput);
OC0O0CO0Q0.SetSize(Marshal.ReadInt32(OOQO0CO0Q0,OQ0O0CO0Q0));
end
else
DatabaseErrorFmt(SBadFieldType,[OOOO0CO0Q0,OCQO0CO0Q0]);
end;
finally
if OOQO0CO0Q0<>nil then
OOQ00CO0Q0.FreeRecBuf(OOQO0CO0Q0);
end;
end;
procedure OOCO0CO0Q0(out OQCO0CO0Q0:string;out OCCO0CO0Q0:string;out O00QCCO0Q0:string;out OO0QCCO0Q0:Integer);
var
OQ0QCCO0Q0:Integer;
begin
MSSQLInfo.SplitObjectName(OCCC0CO0Q0,O0Q00CO0Q0,OCCO0CO0Q0,O00QCCO0Q0);
OCCO0CO0Q0:=SQLInfo.NormalizeName(OCCO0CO0Q0,False,True);
O00QCCO0Q0:=SQLInfo.NormalizeName(O00QCCO0Q0,False,True);
OQ0QCCO0Q0:=Pos(';',O00QCCO0Q0);
if OQ0QCCO0Q0>0 then begin
OO0QCCO0Q0:=StrToInt(Copy(O00QCCO0Q0,OQ0QCCO0Q0+1,Length(O00QCCO0Q0)));
O00QCCO0Q0:=Copy(O00QCCO0Q0,1,OQ0QCCO0Q0-1);
end
else
OO0QCCO0Q0:=1;
if O0Q00CO0Q0<>''then
OQCO0CO0Q0:=SQLInfo.NormalizeName(O0Q00CO0Q0,False,True)
else
if not OCO00CO0Q0 then
OQCO0CO0Q0:=FConnection.Database
else
OQCO0CO0Q0:=DefaultSDACDatabase;
end;
var
OC0QCCO0Q0,O0OQCCO0Q0,OOOQCCO0Q0,OQOQCCO0Q0:string;
OCOQCCO0Q0:Integer;
begin
OOCO0CO0Q0(OC0QCCO0Q0,O0OQCCO0Q0,OOOQCCO0Q0,OCOQCCO0Q0);
OOQ00CO0Q0:=TTDS7RecordSet.Create;
try
OOQ00CO0Q0.SetConnection(FConnection);
OOQ00CO0Q0.SetProp(prFetchAll,True);
if(Length(OOOQCCO0Q0)>1)and(OOOQCCO0Q0[1]='#')then
OQOQCCO0Q0:='tempdb'
else
OQOQCCO0Q0:=OC0QCCO0Q0;
if FConnection.IsSQLAzureEdition then
OOQ00CO0Q0.OO00QCO0Q0.SQL:='sys.sp_procedure_params_managed'
else if OQ0Q0CO0Q0.OQ0COQQOQ0>=O0Q0CCCOQ0 then
OOQ00CO0Q0.OO00QCO0Q0.SQL:=Format('[%s].[%s].[%s]',[OQOQCCO0Q0,'sys','sp_procedure_params_rowset'])
else
OOQ00CO0Q0.OO00QCO0Q0.SQL:=Format('[%s]..%s',[OQOQCCO0Q0,'sp_procedure_params_rowset']);
TTDS7Command(OOQ00CO0Q0.GetCommand).SpParamsSetProcedureName:=OOOQCCO0Q0;
TTDS7Command(OOQ00CO0Q0.GetCommand).SpParamsSetOveroladNum:=OCOQCCO0Q0;
TTDS7Command(OOQ00CO0Q0.GetCommand).SpParams:=True;
OOQ00CO0Q0.Open;
OQQ00CO0Q0;
finally
TTDS7Command(OOQ00CO0Q0.GetCommand).SpParams:=False;
OOQ00CO0Q0.Close;
OOQ00CO0Q0.Free;
end;
end;
procedure O0QQCCO0Q0(const OOQQCCO0Q0:string;var OQQQCCO0Q0,OCQQCCO0Q0:string;var O0CQCCO0Q0:integer);
var
OOCQCCO0Q0:string;
begin
OOCQCCO0Q0:='%s';
if O0CQCCO0Q0<>0 then
OOCQCCO0Q0:=OOCQCCO0Q0+', ';
OOCQCCO0Q0:=OOCQCCO0Q0+'%s%s';
OQQQCCO0Q0:=Format(OOCQCCO0Q0,[OQQQCCO0Q0,'@',OOQQCCO0Q0]);
OCQQCCO0Q0:=Format(OOCQCCO0Q0,[OCQQCCO0Q0,':',OOQQCCO0Q0]);
Inc(O0CQCCO0Q0);
end;
var
OQCQCCO0Q0,OCCQCCO0Q0,O00CCCO0Q0,OO0CCCO0Q0:integer;
OQ0CCCO0Q0,OC0CCCO0Q0,O0OCCCO0Q0,OOOCCCO0Q0,OQOCCCO0Q0,
OCOCCCO0Q0,O0QCCCO0Q0,OOQCCCO0Q0,OQQCCCO0Q0:string;
OCQCCCO0Q0:string;
begin
OCO0Q0Q0Q0:=OCCC0CO0Q0;
if FConnection=nil then
DatabaseError(SConnectionNotDefined);
FConnection.Connect('');
if O0000CO0Q0 then begin
OQO00CO0Q0(False,OQ0CCCO0Q0);
if(FParams.Count=0)and(OQ0CCCO0Q0='')then begin
OOOCCCO0Q0:=LowerCase(Copy(OCCC0CO0Q0,1,3));
if(OOOCCCO0Q0='sp_')or(OOOCCCO0Q0='xp_')then
OQO00CO0Q0(True,OQ0CCCO0Q0);
end;
end;
OC0CCCO0Q0:=OCCC0CO0Q0;
OQ000CO0Q0(OC0CCCO0Q0,O0OCCCO0Q0);
OQOCCCO0Q0:=SQLInfo.NormalizeName(OC0CCCO0Q0,'[',']');
if O0OCCCO0Q0<>''then
OQOCCCO0Q0:=OQOCCCO0Q0+';'+O0OCCCO0Q0;
O00CCCO0Q0:=0;
OO0CCCO0Q0:=0;
OCOCCCO0Q0:='';
O0QCCCO0Q0:='';
OOQCCCO0Q0:='';
OQQCCCO0Q0:='';
O0O0Q0Q0Q0.OOOQQ0COQ0:=nil;
OCCQCCO0Q0:=1;
for OQCQCCO0Q0:=0 to FParams.Count-1 do begin
OCQCCCO0Q0:=FParams[OQCQCCO0Q0].GetName;
if OCQCCCO0Q0=''then begin
OCQCCCO0Q0:=Format('p%d',[OCCQCCO0Q0]);
Inc(OCCQCCO0Q0);
end;
if FParams[OQCQCCO0Q0].GetParamType=pdResult then
O0QQCCO0Q0(OCQCCCO0Q0,O0QCCCO0Q0,OQQCCCO0Q0,OO0CCCO0Q0)
else
O0QQCCO0Q0(OCQCCCO0Q0,OCOCCCO0Q0,OOQCCCO0Q0,O00CCCO0Q0);
end;
if O0QCCCO0Q0<>''then begin
FSQL:=Format('EXEC %s = %s %s',[O0QCCCO0Q0,OQOCCCO0Q0,OCOCCCO0Q0]);
Result:=Format('EXEC %s = %s %s',[OQQCCCO0Q0,OQOCCCO0Q0,OOQCCCO0Q0]);
end
else begin
FSQL:=Format('EXEC %s %s',[OQOCCCO0Q0,OCOCCCO0Q0]);
Result:=Format('EXEC %s %s',[OQOCCCO0Q0,OOQCCCO0Q0]);
end;
FUserSQL:=Result;
{$IFDEF LOG_PACKETS}
AddToLog('CreateProcCall FSQL "'+FSQL+'"');
AddToLog('CreateProcCall Result "'+Result+'"');
{$ENDIF}
end;
constructor TTDS7RecordSet.Create;
begin
inherited;
O000QCO0Q0:=True;
end;
destructor TTDS7RecordSet.Destroy;
begin
if OO00QCO0Q0.FNonBlocking and not OO00QCO0Q0.O0COOCO0Q0 then
BreakFetch;
inherited;
end;
function TTDS7RecordSet.CanDisconnect:Boolean;
begin
Result:=inherited CanDisconnect
and not OO00QCO0Q0.CmdContext.OCQCQ0COQ0
and not OO00QCO0Q0.IsQuery;
end;
function TTDS7RecordSet.RowsReturn:Boolean;
begin
if OO00QCO0Q0.CommandType<>ctUnknown then
Result:=inherited RowsReturn
else
Result:=OO00QCO0Q0.IsQuery;
end;
procedure TTDS7RecordSet.CreateCommand;
var
O0O0QCO0Q0:TTDS7Command;
begin
O0O0QCO0Q0:=TTDS7Command.Create;
O0O0QCO0Q0.O0COOCO0Q0:=True;
SetCommand(O0O0QCO0Q0);
end;
procedure TTDS7RecordSet.SetCommand(OQO0QCO0Q0:TCRCommand);
begin
inherited;
OO00QCO0Q0:=TTDS7Command(OQO0QCO0Q0);
end;
function TTDS7RecordSet.OO0COQO0Q0(OQ0COQO0Q0:TFieldDesc;OC0COQO0Q0,O0OCOQO0Q0:IntPtr):boolean;
begin
if OQ0COQO0Q0.IsBlob then
Result:=TBlob(GetObject(OQ0COQO0Q0,O0OCOQO0Q0)).CanRollback
else
Result:=CompareFields(OC0COQO0Q0,O0OCOQO0Q0,OQ0COQO0Q0,[coOrdinalCompare],False)<>0;
end;
procedure TTDS7RecordSet.OOOCOQO0Q0;
begin
{$IFDEF AUTOTEST}
if not OO00QCO0Q0.OC0OOCO0Q0 then
Inc(__SetRecordSetCommandPropCount);
{$ENDIF}
OO00QCO0Q0.OOCOOCO0Q0:=FCursorType;
if FCursorType in ServerCursorTypes then begin
if DisconnectedMode then
DatabaseError(SDMandServerCursors);
FFetchRows:=1;
FFetchAll:=False;
OO00QCO0Q0.O00Q0CO0Q0:=False;
end
else
OO00QCO0Q0.O00Q0CO0Q0:=not FDisableMultipleResults;
end;
procedure TTDS7RecordSet.AssignToNextResult(O0QCOQO0Q0:TMSSQLRecordSet);
begin
raise Exception.Create('Not implemented yet');
end;
procedure TTDS7RecordSet.Disconnect;
begin
Assert(OO00QCO0Q0<>nil);
OO00QCO0Q0.CmdContext.OCQQQ0COQ0;
OO00QCO0Q0.CmdContext.OCQCQ0COQ0:=False;
OO00QCO0Q0.CmdContext.O0QCQ0COQ0:=False;
inherited;
if((OO00QCO0Q0.GetCursorState=csFetching)or(OO00QCO0Q0.GetCursorState=csFetchingAll))then
OO00QCO0Q0.SetCursorState(csFetched);
end;
procedure TTDS7RecordSet.Reopen;
begin
O000CCO0Q0:=False;
inherited;
end;
procedure TTDS7RecordSet.ExecCommand(OQOCOQO0Q0:Integer=1;OCOCOQO0Q0:Integer=0);
begin
if not O000QCO0Q0 then
Exit;
if not Prepared and not OO00QCO0Q0.IsQuery then
OOOCOQO0Q0;
inherited;
if OO00QCO0Q0.IsQuery then
OO00QCO0Q0.CommandType:=ctCursor
else
OO00QCO0Q0.CommandType:=ctStatement;
if OO00QCO0Q0.CommandType<>ctCursor then
OO00QCO0Q0.SetCursorState(csInactive);
end;
procedure TTDS7RecordSet.InitFetchedBlock(OQ0OQCO0Q0:PBlockHeader;OC0OQCO0Q0:Integer;O0OOQCO0Q0:boolean);
begin
case OO00QCO0Q0.OOCOOCO0Q0 of
ctDefaultResultSet:
inherited;
ctStatic,ctKeySet:begin
FBookmarkSize:=SizeOf(Integer);
FBookmarkValue:=OQ00CCO0Q0;
LastItem.Order:=FBookmarkValue;
end;
ctDynamic:
if FCursorType=ctBaseTable then
inherited
else
LastItem.Order:=0;
end;
end;
procedure TTDS7RecordSet.ProcessNoResult(OO0QOQO0Q0:Boolean);
begin
case OO00QCO0Q0.OOCOOCO0Q0 of
ctDefaultResultSet:begin
if not OO00QCO0Q0.CmdContext.OOQCQ0COQ0 or OO00QCO0Q0.CmdContext.OCQCQ0COQ0 then begin
OO00QCO0Q0.CanReadParams:=True;
if Assigned(OO00QCO0Q0.ReadParams)then
OO00QCO0Q0.ReadParams;
OO00QCO0Q0.CmdContext.OCQQQ0COQ0;
OO00QCO0Q0.SetCursorState(csFetched);
end;
end;
end;
end;
function TTDS7RecordSet.FetchingAccessible(OQOOQCO0Q0:Boolean):Boolean;
var
OCOOQCO0Q0:TMSFieldDesc;
O0QOQCO0Q0:integer;
begin
if not O000CCO0Q0 then begin
O000CCO0Q0:=True;
OC00CCO0Q0:=False;
AllocFetchBuffer;
BlockMan.DefaultItemCount:=FFetchRows;
FLastFetchBack:=False;
if OO00QCO0Q0.OOCOOCO0Q0 in ServerCursorTypes then
FNoCountData:=True;
if OO00QCO0Q0.OOCOOCO0Q0=ctDynamic then begin
FRecordCount:=-1;
FRowsFetched:=-1;
end
else
if OO00QCO0Q0.OOCOOCO0Q0 in[ctStatic,ctKeySet]then begin
FRecordCount:=OO00QCO0Q0.CmdContext.OQOCQ0COQ0;
FFetchFromBookmark:=True;
end;
FBookmarkValue:=Integer(DBBMK_FIRST);
FBookmarkSize:=sizeof(FBookmarkValue);
for O0QOQCO0Q0:=0 to FFields.Count-1 do begin
OCOOQCO0Q0:=TMSFieldDesc(FFields[O0QOQCO0Q0]);
if OCOOQCO0Q0.IsTimestamp and(OCOOQCO0Q0.TableInfo<>nil)then
TMSTableInfo(OCOOQCO0Q0.TableInfo).MaxTimestamp:=0;
end;
end;
begin
SetLength(OO00CCO0Q0,1);
SetLength(OO00CCO0Q0[0],Length(OO00QCO0Q0.CmdContext.OOOQQ0COQ0));
end;
if((OO00QCO0Q0.OOCOOCO0Q0 in ServerCursorTypes)and not OO00QCO0Q0.CursorIsOpen)or
((FCursorType=ctKeySet)and not FCursorUpdate and(FBookmarkValue=-1))then
Result:=False
else
Result:=OO0OCCO0Q0(FFetchRows,OQOOQCO0Q0)>0;
end;
function TTDS7RecordSet.OO0OCCO0Q0(OQ0OCCO0Q0:Integer;OC0OCCO0Q0:Boolean):NativeUInt;
var
O0OOCCO0Q0,OOOOCCO0Q0,OQOOCCO0Q0:Integer;
OCOOCCO0Q0:Boolean;
O0QOCCO0Q0:TMSFieldDesc;
OOQOCCO0Q0:integer;
begin
try
if OO00QCO0Q0.OOCOOCO0Q0 in ServerCursorTypes then begin
case OO00QCO0Q0.OOCOOCO0Q0 of
ctKeyset,ctStatic:begin
OOOOCCO0Q0:=OCC0QCQ0Q0;
if not FFetchFromBookmark then begin
if OC0OCCO0Q0 then
Dec(OQ00CCO0Q0)
else
Inc(OQ00CCO0Q0);
end
else begin
if FBookmarkSize=SizeOf(Byte)then begin
case FBookmarkValue of
DBBMK_FIRST:
OQ00CCO0Q0:=1;
DBBMK_LAST:
OO00QCO0Q0.FetchCursor(OQ0OQCQ0Q0,O0OOCCO0Q0,OQ00CCO0Q0);
end;
end
else
OQ00CCO0Q0:=FBookmarkValue;
end;
OCOOCCO0Q0:=(OQ00CCO0Q0<1);
if not OCOOCCO0Q0 then begin
OQOOCCO0Q0:=OO00QCO0Q0.FetchCursor(OOOOCCO0Q0,OQ00CCO0Q0,OQ0OCCO0Q0);
OCOOCCO0Q0:=not OO00QCO0Q0.CmdContext.O0QCQ0COQ0;
end
else
OQOOCCO0Q0:=OOQOCCQ0Q0;
end;
ctDynamic:begin
if not OC00CCO0Q0 then begin
OC00CCO0Q0:=True;
OOOOCCO0Q0:=O00OQCQ0Q0;
O0OOCCO0Q0:=1;
end
else
if FFetchFromBookmark then begin
OOOOCCO0Q0:=OO0OQCQ0Q0;
O0OOCCO0Q0:=0;
end
else begin
if OC0OCCO0Q0 then
OOOOCCO0Q0:=OC0OQCQ0Q0
else
OOOOCCO0Q0:=O0C0QCQ0Q0 or O0OOQCQ0Q0;
O0OOCCO0Q0:=0;
end;
OQOOCCO0Q0:=OO00QCO0Q0.FetchCursor(OOOOCCO0Q0,O0OOCCO0Q0,OQ0OCCO0Q0);
OCOOCCO0Q0:=not OO00QCO0Q0.CmdContext.O0QCQ0COQ0;
end;
else
raise Exception.Create(Format('Not allowed cursor type %d',[Integer(OO00QCO0Q0.OOCOOCO0Q0)]));
end;
FFetchFromBookmark:=False;
FLastFetchBack:=OC0OCCO0Q0;
if(OQOOCCO0Q0<>O0QOCCQ0Q0)or OCOOCCO0Q0 then
Result:=0
else
if OO00QCO0Q0.OQ0Q0CO0Q0.OQCC00Q0Q0(OO00QCO0Q0.CmdContext,OO00CCO0Q0[0])then begin
Result:=OQ0OCCO0Q0;
O0QOCCO0Q0:=TMSFieldDesc(FFields[FFields.Count-1]);
if UpperCase(O0QOCCO0Q0.Name)='ROWSTAT'then begin
if not OO00CCO0Q0[0][O0QOCCO0Q0.ActualFieldNo].OOQCQQCOQ0 then begin
Assert(OO00CCO0Q0[0][O0QOCCO0Q0.ActualFieldNo].OCQCQQCOQ0>=SizeOf(Integer));
OOQOCCO0Q0:=PInteger(OO00CCO0Q0[0][O0QOCCO0Q0.ActualFieldNo].OQQCQQCOQ0)^;
if OOQOCCO0Q0=OQOOQCQ0Q0 then
Result:=OO0OCCO0Q0(1,OC0OCCO0Q0);
end;
end;
end
else
Result:=0;
end
else
if OO00QCO0Q0.OQ0Q0CO0Q0.OQCC00Q0Q0(OO00QCO0Q0.CmdContext,OO00CCO0Q0[0])then
Result:=OQ0OCCO0Q0
else
Result:=0;
if Result=0 then
case CursorTypeForFetching of
ctDynamic:begin
if OC0OCCO0Q0 then begin
FBof:=True;
OOOOCCO0Q0:=O0C0QCQ0Q0 or O0OOQCQ0Q0;
end
else begin
FEof:=True;
OOOOCCO0Q0:=OC0OQCQ0Q0;
end;
O0OOCCO0Q0:=0;
OO00QCO0Q0.FetchCursor(OOOOCCO0Q0,O0OOCCO0Q0,OQ0OCCO0Q0);
if O0OOCCO0Q0>0 then begin
if FirstItem=nil then
Result:=O0OOCCO0Q0;
end
else begin
CurrentItem:=nil;
FBof:=True;
FEof:=True;
FLastFetchBack:=False;
end;
end;
else
ProcessNoResult(OC0OCCO0Q0);
end;
except
on E:Exception do begin
ProcessFetchedException(E);
raise;
end;
end;
end;
procedure TTDS7RecordSet.OQQOCCO0Q0(OCQOCCO0Q0:TMSFieldDesc;O0COCCO0Q0:IntPtr;OOCOCCO0Q0:integer);
var
OQCOCCO0Q0:OQCCQQCOQ0;
OCCOCCO0Q0:Integer;
O00QQCO0Q0,OO0QQCO0Q0:Pointer;
OQ0QQCO0Q0:Integer;
procedure OC0QQCO0Q0;
var
O0OQQCO0Q0:AnsiString;
OOOQQCO0Q0:WideString;
begin
if(OCQOCCO0Q0.SubDataType and sdtWide)=0 then begin
OO00QCO0Q0.OQ0Q0CO0Q0.O0QQ00Q0Q0(OQCOCCO0Q0^,O00QQCO0Q0,OO0QQCO0Q0,OQ0QQCO0Q0,OCQOCCO0Q0.Length,OO00QCO0Q0.CmdContext.OC0CQ0COQ0);
end
else begin
OQ0QQCO0Q0:=OQ0QQCO0Q0 div 2;
if OQ0QQCO0Q0>0 then begin
SetLength(OOOQQCO0Q0,OQ0QQCO0Q0);
Move(O00QQCO0Q0^,PWideChar(OOOQQCO0Q0)^,OQ0QQCO0Q0*2);
O0OQQCO0Q0:=AnsiString(OOOQQCO0Q0);
Move(PAnsiChar(O0OQQCO0Q0)^,OO0QQCO0Q0^,OQ0QQCO0Q0);
end;
Marshal.WriteByte(OO0QQCO0Q0,OQ0QQCO0Q0,0);
end;
end;
procedure OQOQQCO0Q0;
var
OCOQQCO0Q0:AnsiString;
O0QQQCO0Q0:WideString;
begin
if(OCQOCCO0Q0.SubDataType and sdtWide)<>0 then begin
if OQ0QQCO0Q0>0 then
Move(O00QQCO0Q0^,OO0QQCO0Q0^,OQ0QQCO0Q0);
Marshal.WriteInt16(OO0QQCO0Q0,OQ0QQCO0Q0,0);
end
else begin
if OQ0QQCO0Q0>0 then begin
SetLengthA(OCOQQCO0Q0,OQ0QQCO0Q0);
Move(O00QQCO0Q0^,PAnsiChar(OCOQQCO0Q0)^,OQ0QQCO0Q0);
O0QQQCO0Q0:=WideString(OCOQQCO0Q0);
OQ0QQCO0Q0:=OQ0QQCO0Q0*2;
Move(PWideChar(O0QQQCO0Q0)^,OO0QQCO0Q0^,OQ0QQCO0Q0);
end;
Marshal.WriteInt16(OO0QQCO0Q0,OQ0QQCO0Q0,0);
end;
end;
procedure OOQQQCO0Q0;
var
OQQQQCO0Q0:AnsiString;
OCQQQCO0Q0:WideString;
O0CQQCO0Q0:IntPtr;
begin
if(OCQOCCO0Q0.SubDataType and sdtWide)=0 then begin
O0CQQCO0Q0:=FStringHeap.NewBuf(OQ0QQCO0Q0+1);
Marshal.WriteIntPtr(OO0QQCO0Q0,O0CQQCO0Q0);
OO00QCO0Q0.OQ0Q0CO0Q0.O0QQ00Q0Q0(OQCOCCO0Q0^,O00QQCO0Q0,O0CQQCO0Q0,OQ0QQCO0Q0,OQ0QQCO0Q0,OO00QCO0Q0.CmdContext.OC0CQ0COQ0);
end
else begin
OQ0QQCO0Q0:=OQ0QQCO0Q0 div 2;
O0CQQCO0Q0:=FStringHeap.NewBuf(OQ0QQCO0Q0+1);
if OQ0QQCO0Q0>0 then begin
SetLength(OCQQQCO0Q0,OQ0QQCO0Q0);
Move(O00QQCO0Q0^,PWideChar(OCQQQCO0Q0)^,OQ0QQCO0Q0*2);
OQQQQCO0Q0:=AnsiString(OCQQQCO0Q0);
Move(PAnsiChar(OQQQQCO0Q0)^,O0CQQCO0Q0^,OQ0QQCO0Q0);
end;
Marshal.WriteByte(O0CQQCO0Q0,OQ0QQCO0Q0,0);
Marshal.WriteIntPtr(OO0QQCO0Q0,O0CQQCO0Q0);
end;
end;
procedure OOCQQCO0Q0;
var
OQCQQCO0Q0:AnsiString;
OCCQQCO0Q0:WideString;
O00CQCO0Q0:IntPtr;
begin
if(OCQOCCO0Q0.SubDataType and sdtWide)<>0 then begin
O00CQCO0Q0:=FStringHeap.NewBuf(OQ0QQCO0Q0+SizeOf(WideChar));
if OQ0QQCO0Q0>0 then
Move(O00QQCO0Q0^,O00CQCO0Q0^,OQ0QQCO0Q0);
Marshal.WriteInt16(O00CQCO0Q0,OQ0QQCO0Q0,0);
Marshal.WriteIntPtr(OO0QQCO0Q0,O00CQCO0Q0);
end
else begin
O00CQCO0Q0:=FStringHeap.NewBuf((OQ0QQCO0Q0*2)+SizeOf(WideChar));
if OQ0QQCO0Q0>0 then begin
SetLengthA(OQCQQCO0Q0,OQ0QQCO0Q0);
Move(O00QQCO0Q0^,PAnsiChar(OQCQQCO0Q0)^,OQ0QQCO0Q0);
OCCQQCO0Q0:=WideString(OQCQQCO0Q0);
OQ0QQCO0Q0:=OQ0QQCO0Q0*2;
Move(PWideChar(OCCQQCO0Q0)^,O00CQCO0Q0^,OQ0QQCO0Q0);
end;
Marshal.WriteInt16(O00CQCO0Q0,OQ0QQCO0Q0,0);
Marshal.WriteIntPtr(OO0QQCO0Q0,O00CQCO0Q0);
end;
end;
procedure OO0CQCO0Q0;
begin
CopyBuffer(O00QQCO0Q0,OO0QQCO0Q0,OQ0QQCO0Q0);
end;
procedure OQ0CQCO0Q0;
begin
CopyBuffer(O00QQCO0Q0,PtrOffset(OO0QQCO0Q0,SizeOf(Word)),OQ0QQCO0Q0);
Marshal.WriteInt16(OO0QQCO0Q0,OQ0QQCO0Q0);
end;
procedure OC0CQCO0Q0;
var
O0OCQCO0Q0:IntPtr;
begin
O0OCQCO0Q0:=FStringHeap.NewBuf(OQ0QQCO0Q0+SizeOf(Word));
CopyBuffer(O00QQCO0Q0,PtrOffset(O0OCQCO0Q0,SizeOf(Word)),OQ0QQCO0Q0);
Marshal.WriteInt16(O0OCQCO0Q0,OQ0QQCO0Q0);
Marshal.WriteIntPtr(OO0QQCO0Q0,O0OCQCO0Q0);
end;
var
OOOCQCO0Q0:TBlob;
OQOCQCO0Q0:TVariantObject;
OCOCQCO0Q0:Int64;
O0QCQCO0Q0:double;
OOQCQCO0Q0:variant;
begin
OCCOCCO0Q0:=OCQOCCO0Q0.ActualFieldNo;
Assert(OCCOCCO0Q0<Length(OO00QCO0Q0.CmdContext.OOOQQ0COQ0));
O00QQCO0Q0:=OO00CCO0Q0[OOCOCCO0Q0][OCCOCCO0Q0].OQQCQQCOQ0;
OQ0QQCO0Q0:=OO00CCO0Q0[OOCOCCO0Q0][OCCOCCO0Q0].OCQCQQCOQ0;
SetNull(OCQOCCO0Q0,O0COCCO0Q0,OO00CCO0Q0[OOCOCCO0Q0][OCCOCCO0Q0].OOQCQQCOQ0);
OQCOCCO0Q0:=@OO00QCO0Q0.CmdContext.OOOQQ0COQ0[OCCOCCO0Q0];
OO0QQCO0Q0:=PtrOffset(O0COCCO0Q0,OCQOCCO0Q0.Offset);
if not OO00CCO0Q0[OOCOCCO0Q0][OCCOCCO0Q0].OOQCQQCOQ0 then begin
if OCQOCCO0Q0.IsTimestamp and(OCQOCCO0Q0.TableInfo<>nil)then begin
Assert((O00QQCO0Q0<>nil)and(OQ0QQCO0Q0=8));
OCOCQCO0Q0:=Int64(O00QQCO0Q0^);
Reverse8(@OCOCQCO0Q0);
if {$IFDEF VER7P}UInt64{$ENDIF}(TMSTableInfo(OCQOCCO0Q0.TableInfo).MaxTimestamp)<{$IFDEF VER7P}UInt64{$ENDIF}(OCOCQCO0Q0)then
TMSTableInfo(OCQOCCO0Q0.TableInfo).MaxTimestamp:=OCOCQCO0Q0;
end;
case OCQOCCO0Q0.DataType of
dtInt8,dtUInt8:
Marshal.WriteByte(OO0QQCO0Q0,PByte(O00QQCO0Q0)^);
dtInt16:
Marshal.WriteInt16(OO0QQCO0Q0,PSmallInt(O00QQCO0Q0)^);
dtInt32:
Marshal.WriteInt32(OO0QQCO0Q0,PInteger(O00QQCO0Q0)^);
dtInt64:
Marshal.WriteInt64(OO0QQCO0Q0,Int64(O00QQCO0Q0^));
dtSingle:
Marshal.WriteInt32(OO0QQCO0Q0,PInteger(O00QQCO0Q0)^);
dtFloat:begin
if(OCQOCCO0Q0.SubDataType and sdtNumeric)<>0 then begin
O0QCQCO0Q0:=OOOCOOQ0Q0.OOQ0CCQOQ0(OQCOCCO0Q0.OC00QQCOQ0,OQCOCCO0Q0.O0O0QQCOQ0,O00QQCO0Q0,OQ0QQCO0Q0);
Marshal.WriteInt64(OO0QQCO0Q0,PInt64(@O0QCQCO0Q0)^);
end
else begin
if OQ0QQCO0Q0>=SizeOf(Double)then
Marshal.WriteInt64(OO0QQCO0Q0,Int64(O00QQCO0Q0^))
else
Marshal.WriteInt64(OO0QQCO0Q0,Int64(PInteger(O00QQCO0Q0)^));
end;
end;
dtCurrency:
Marshal.WriteInt64(OO0QQCO0Q0,OOOCOOQ0Q0.OCQQCCQOQ0(O00QQCO0Q0,OQ0QQCO0Q0));
dtDate,dtTime,dtDateTime:
Marshal.WriteInt64(OO0QQCO0Q0,BitConverter.DoubleToInt64Bits(Double(OOOCOOQ0Q0.OOOCCCQOQ0(OQCOCCO0Q0.OQQ0QQCOQ0,OQCOCCO0Q0.O0O0QQCOQ0,O00QQCO0Q0,OQ0QQCO0Q0))));
dtSQLTimeStamp:
OOOCOOQ0Q0.OCQOCCQOQ0(OQCOCCO0Q0.OQQ0QQCOQ0,OQCOCCO0Q0.O0O0QQCOQ0,OQ0QQCO0Q0,O00QQCO0Q0,OO0QQCO0Q0);
dtSQLTimeStampOffset:
OOOCOOQ0Q0.O0CQQCQOQ0(OQCOCCO0Q0.O0O0QQCOQ0,OQ0QQCO0Q0,O00QQCO0Q0,OO0QQCO0Q0);
dtBoolean:
Marshal.WriteInt16(OO0QQCO0Q0,smallint(WordBool(Boolean(PByte(O00QQCO0Q0)^))));
dtGuid:
StrCopy(PAChar(OO0QQCO0Q0),PAChar(AnsiString(GUIDToString(PGUID(O00QQCO0Q0)^))));
dtString:
OC0QQCO0Q0;
dtExtString:begin
OOQQQCO0Q0;
end;
dtWideString:
OQOQQCO0Q0;
dtExtWideString:begin
OOCQQCO0Q0;
end;
dtBytes:
OO0CQCO0Q0;
dtVarBytes:begin
OQ0CQCO0Q0;
end;
dtExtVarBytes:begin
OC0CQCO0Q0;
end;
dtMemo,dtWideMemo,dtBlob,dtXML:begin
OOOCQCO0Q0:=CreateBlob(OCQOCCO0Q0);
Marshal.WriteIntPtr(OO0QQCO0Q0,OOOCQCO0Q0.GCHandle);
OOOCQCO0Q0.RollbackEnabled:=False;
OO00QCO0Q0.OQ0Q0CO0Q0.O0O00CQOQ0(OO00CCO0Q0[OOCOCCO0Q0][OCCOCCO0Q0],OOOCQCO0Q0,OO00QCO0Q0.CmdContext.OC0CQ0COQ0,OQCOCCO0Q0.OOOOQQCOQ0.OCOQQQCOQ0,OCQOCCO0Q0.DataType=dtMemo);
OOOCQCO0Q0.RollbackEnabled:=True;
end;
dtVariant:begin
OQOCQCO0Q0:=TVariantObject.Create;
Marshal.WriteIntPtr(OO0QQCO0Q0,OQOCQCO0Q0.GCHandle);
OOQCQCO0Q0:=OO00QCO0Q0.OQ0Q0CO0Q0.OCQCQCQOQ0(OO00CCO0Q0[OOCOCCO0Q0][OCCOCCO0Q0],OO00QCO0Q0.CmdContext.OC0CQ0COQ0);
if VarIsEmpty(OOQCQCO0Q0)or VarIsNull(OOQCQCO0Q0)then
SetNull(OCQOCCO0Q0,O0COCCO0Q0,True)
else
OQOCQCO0Q0.Value:=OOQCQCO0Q0;
end;
dtBCD:
Marshal.WriteInt64(OO0QQCO0Q0,OOOCOOQ0Q0.OQ00CCQOQ0(OQCOCCO0Q0.OC00QQCOQ0,OQCOCCO0Q0.O0O0QQCOQ0,O00QQCO0Q0,OQ0QQCO0Q0));
dtFMTBCD:
PBcd(OO0QQCO0Q0)^:=OOOCOOQ0Q0.OCC0CCQOQ0(OQCOCCO0Q0.OC00QQCOQ0,OQCOCCO0Q0.O0O0QQCOQ0,O00QQCO0Q0,OQ0QQCO0Q0);
else
Assert(False);
end;
end
else begin
case OCQOCCO0Q0.DataType of
dtExtString,dtExtWideString,dtExtVarBytes:
Marshal.WriteIntPtr(OO0QQCO0Q0,nil);
dtMemo,dtWideMemo,dtBlob:begin
OOOCQCO0Q0:=CreateBlob(OCQOCCO0Q0);
Marshal.WriteIntPtr(OO0QQCO0Q0,OOOCQCO0Q0.GCHandle);
end;
dtVariant:begin
OQOCQCO0Q0:=TVariantObject.Create;
Marshal.WriteIntPtr(OO0QQCO0Q0,OQOCQCO0Q0.GCHandle);
end;
end;
end;
end;
procedure TTDS7RecordSet.OQQCQCO0Q0(OCQCQCO0Q0:IntPtr;O0CCQCO0Q0:integer);
var
OOCCQCO0Q0:TMSFieldDesc;
OQCCQCO0Q0:Integer;
begin
for OQCCQCO0Q0:=0 to FFields.Count-1 do begin
OOCCQCO0Q0:=TMSFieldDesc(FFields[OQCCQCO0Q0]);
if(OOCCQCO0Q0.FieldDescKind<>fdkData)or(OOCCQCO0Q0.ActualFieldNo=-1)then
Continue;
OQQOCCO0Q0(OOCCQCO0Q0,OCQCQCO0Q0,O0CCQCO0Q0);
end;
end;
procedure TTDS7RecordSet.FetchBlock(OQQOQCO0Q0:PBlockHeader;OCQOQCO0Q0:Boolean;out O0COQCO0Q0:Integer);
var
OOCOQCO0Q0:IntPtr;
OQCOQCO0Q0:integer;
OCCOQCO0Q0:integer;
begin
O0COQCO0Q0:=0;
OOCOQCO0Q0:=PtrOffset(OQQOQCO0Q0,SizeOf(TBlockHeader)+SizeOf(TItemHeader));
for OCCOQCO0Q0:=0 to FFetchRows-1 do begin
OQCOQCO0Q0:=0;
if OCCOQCO0Q0>0 then
OO00QCO0Q0.OQ0Q0CO0Q0.OQCC00Q0Q0(OO00QCO0Q0.CmdContext,OO00CCO0Q0[OQCOQCO0Q0]);
OQQCQCO0Q0(OOCOQCO0Q0,OQCOQCO0Q0);
Inc(O0COQCO0Q0);
if not OO00QCO0Q0.CmdContext.OOQCQ0COQ0 or OO00QCO0Q0.CmdContext.OCQCQ0COQ0 then
Break;
OOCOQCO0Q0:=PtrOffset(OOCOQCO0Q0,SizeOf(TItemHeader)+RecordSize);
end;
end;
{$IFNDEF LITE}
class function TTDS7RecordSet.OCQ0CCO0Q0(O0C0CCO0Q0:Word;OOC0CCO0Q0,OQC0CCO0Q0,OCC0CCO0Q0:Boolean;
O00OCCO0Q0:Integer):Word;
begin
case O0C0CCO0Q0 of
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
if O00OCCO0Q0<=10 then
Result:=msSmallmoney
else
Result:=msMoney;
dtDateTime:
if O00OCCO0Q0<8 then
Result:=msSmalldatetime
else
if O00OCCO0Q0<24 then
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
if OQC0CCO0Q0 then
Result:=msChar
else
Result:=msVarchar;
dtWideString:
if OQC0CCO0Q0 then
Result:=msNChar
else
Result:=msNVarchar;
dtExtString,dtMemo:
if OOC0CCO0Q0 then
Result:=msText
else if OQC0CCO0Q0 then
Result:=msChar
else
Result:=msVarchar;
dtExtWideString,dtWideMemo:
if OOC0CCO0Q0 then
Result:=msNText
else if OQC0CCO0Q0 then
Result:=msNChar
else
Result:=msNVarchar;
dtBytes,dtVarBytes,dtExtVarBytes:
if OCC0CCO0Q0 then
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
procedure TTDS7RecordSet.O0O0CCO0Q0(var OOO0CCO0Q0:TMSFieldDesc;OQO0CCO0Q0:Integer);
var
OCO0CCO0Q0:Word;
O0Q0CCO0Q0:OCCCQQCOQ0;
OOQ0CCO0Q0:TCRTableInfo;
{$IFNDEF LITE}
OQQ0CCO0Q0:TFetchConverter;
{$ENDIF}
begin
Assert(Length(OO00QCO0Q0.CmdContext.OOOQQ0COQ0)>OQO0CCO0Q0);
O0Q0CCO0Q0:=OO00QCO0Q0.CmdContext.OOOQQ0COQ0[OQO0CCO0Q0];
{$IFDEF LITE}
if O0Q0CCO0Q0.OQC0QQCOQ0 then begin
OOO0CCO0Q0.Free;
OOO0CCO0Q0:=nil;
Exit;
end;
{$ENDIF}
OCO0CCO0Q0:=OQOOOOO0Q0[O0Q0CCO0Q0.OQQ0QQCOQ0];
OOO0CCO0Q0.SubDataType:=0;
OOO0CCO0Q0.FieldNo:=FFields.Count+1;
OOO0CCO0Q0.ActualFieldNo:=O0Q0CCO0Q0.OCO0QQCOQ0;
OOO0CCO0Q0.Name:=O0Q0CCO0Q0.O000QQCOQ0;
if O0Q0CCO0Q0.OO00QQCOQ0<>''then
OOO0CCO0Q0.ActualName:=O0Q0CCO0Q0.OO00QQCOQ0
else
OOO0CCO0Q0.ActualName:=O0Q0CCO0Q0.O000QQCOQ0;
if O0Q0CCO0Q0.OQO0QQCOQ0>0 then begin
O0Q0CCO0Q0.O0Q0QQCOQ0:=OO00QCO0Q0.CmdContext.OQOQQ0COQ0[O0Q0CCO0Q0.OQO0QQCOQ0-1];
OOQ0CCO0Q0:=FTablesInfo.FindByName(O0Q0CCO0Q0.O0Q0QQCOQ0);
if OOQ0CCO0Q0=nil then begin
OOQ0CCO0Q0:=FTablesInfo.Add;
OOQ0CCO0Q0.TableName:=O0Q0CCO0Q0.O0Q0QQCOQ0;
OOQ0CCO0Q0.TableAlias:='';
OOQ0CCO0Q0.IsView:=True;
end;
OOO0CCO0Q0.TableInfo:=OOQ0CCO0Q0;
end;
if O0Q0CCO0Q0.OC00QQCOQ0<>0 then
OOO0CCO0Q0.Length:=O0Q0CCO0Q0.OC00QQCOQ0
else
if not(OCO0CCO0Q0 in[dtBoolean,
dtInt8,dtInt16,dtInt32,dtInt64,dtUInt8,dtUInt16,dtUInt32,dtUInt64,
dtMemo,dtWideMemo,dtXML,dtBlob])then
OOO0CCO0Q0.Length:=Word(O0Q0CCO0Q0.OQ00QQCOQ0);
OOO0CCO0Q0.Scale:=O0Q0CCO0Q0.O0O0QQCOQ0;
if OCO0CCO0Q0 in[dtWideString,dtExtWideString]then
OOO0CCO0Q0.Length:=OOO0CCO0Q0.Length div 2;
OOO0CCO0Q0.ReadOnly:=(((O0Q0CCO0Q0.OOC0QQCOQ0 and OC0C0QQ0Q0)shr 2)=0)or O0Q0CCO0Q0.O00OQQCOQ0;
OOO0CCO0Q0.Required:=(O0Q0CCO0Q0.OOC0QQCOQ0 and O00C0QQ0Q0)=0;
OOO0CCO0Q0.IsAutoIncrement:=(O0Q0CCO0Q0.OOC0QQCOQ0 and O0OC0QQ0Q0)<>0;
OOO0CCO0Q0.Hidden:=O0Q0CCO0Q0.OQC0QQCOQ0;
OOO0CCO0Q0.IsKey:=O0Q0CCO0Q0.OCC0QQCOQ0;
if OO00QCO0Q0.OQ0Q0CO0Q0.OQ0COQQOQ0>=O0Q0CCCOQ0 then begin
OOO0CCO0Q0.Hidden:=OOO0CCO0Q0.Hidden or((O0Q0CCO0Q0.OOC0QQCOQ0 and OCQC0QQ0Q0)<>0);
OOO0CCO0Q0.IsKey:=OOO0CCO0Q0.IsKey or((O0Q0CCO0Q0.OOC0QQCOQ0 and O0CC0QQ0Q0)<>0);
end;
OOO0CCO0Q0.FieldDescKind:=O0Q0CCO0Q0.OOQ0QQCOQ0;
OOO0CCO0Q0.IsTimestamp:=O0Q0CCO0Q0.OO0OQQCOQ0;
OOO0CCO0Q0.Fixed:=O0Q0CCO0Q0.O0C0QQCOQ0.O0CCCQCOQ0;
OOO0CCO0Q0.DataType:=OCO0CCO0Q0;
if OO00QCO0Q0.OQ0Q0CO0Q0.O0OOO0Q0Q0 and O0Q0CCO0Q0.O0C0QQCOQ0.OOOCCQCOQ0 and(O0Q0CCO0Q0.OQ00QQCOQ0=OQ0OOQQ0Q0)then begin
OOO0CCO0Q0.Length:=0;
case O0Q0CCO0Q0.OQQ0QQCOQ0 of
OOOQCCQ0Q0:
OOO0CCO0Q0.DataType:=dtBlob;
OQOQCCQ0Q0:
OOO0CCO0Q0.DataType:=dtMemo;
OOQQCCQ0Q0:
OOO0CCO0Q0.DataType:=dtWideMemo;
end;
end;
if(OOO0CCO0Q0.DataType=dtWideString)and not FWideStrings then
OOO0CCO0Q0.DataType:=dtString
else
if(OOO0CCO0Q0.DataType=dtWideMemo)and not(FWideStrings and GetWideMemos)then
OOO0CCO0Q0.DataType:=dtMemo;
{$IFNDEF LITE}
OOO0CCO0Q0.DBLength:=OOO0CCO0Q0.Length;
OOO0CCO0Q0.DBScale:=OOO0CCO0Q0.Scale;
OOO0CCO0Q0.DBType:=OCQ0CCO0Q0(OCO0CCO0Q0,O0Q0CCO0Q0.O0C0QQCOQ0.OCQQCQCOQ0=O0COOQCOQ0,O0Q0CCO0Q0.O0C0QQCOQ0.O0CCCQCOQ0,OOO0CCO0Q0.IsTimestamp,OOO0CCO0Q0.DBLength);
OQQ0CCO0Q0:=GetMapFetchConverter(OOO0CCO0Q0.Name,OOO0CCO0Q0.DBType,OOO0CCO0Q0.DBLength,OOO0CCO0Q0.DBScale);
if OQQ0CCO0Q0<>nil then
OOO0CCO0Q0.DataType:=OQQ0CCO0Q0.InternalDataType;
{$ENDIF}
if OOO0CCO0Q0.DataType in[dtFMTBCD]then begin
if(OOO0CCO0Q0.Length>38)or(OOO0CCO0Q0.Length<=0)then
OOO0CCO0Q0.Length:=38;
if OOO0CCO0Q0.Scale>OOO0CCO0Q0.Length then
OOO0CCO0Q0.Scale:=OOO0CCO0Q0.Length;
end
else
if OOO0CCO0Q0.DataType=dtBCD then begin
if(OOO0CCO0Q0.Length>MaxBcdPrecision)or(OOO0CCO0Q0.Length<=0)then
OOO0CCO0Q0.Length:=MaxBcdPrecision
else
OOO0CCO0Q0.Length:=OOO0CCO0Q0.Length;
if OOO0CCO0Q0.Scale>MaxBcdScale then
OOO0CCO0Q0.Scale:=MaxBcdScale
else
OOO0CCO0Q0.Scale:=OOO0CCO0Q0.Scale;
end
else
if OOO0CCO0Q0.DataType in[dtString,dtWideString,dtVarBytes]then begin
if not FFlatBuffers and(OOO0CCO0Q0.Length>=FlatBufferLimit)then
case OOO0CCO0Q0.DataType of
dtString:
OOO0CCO0Q0.DataType:=dtExtString;
dtWideString:
OOO0CCO0Q0.DataType:=dtExtWideString;
dtVarBytes:
OOO0CCO0Q0.DataType:=dtExtVarBytes;
end;
end;
case OOO0CCO0Q0.DataType of
dtBCD,dtFmtBCD:begin
OOO0CCO0Q0.SubDataType:=sdtNumeric;
if OO00QCO0Q0.FSensibleBCDMapping and OO00QCO0Q0.CalcEnableBCD and(O0Q0CCO0Q0.OC00QQCOQ0<=MaxBCDPrecision-MaxBCDScale+1)and(O0Q0CCO0Q0.O0O0QQCOQ0<=MaxBCDScale)then
OOO0CCO0Q0.DataType:=dtBCD
else
if OO00QCO0Q0.CalcEnableFMTBCD then
OOO0CCO0Q0.DataType:=dtFmtBCD
else
if not OO00QCO0Q0.FSensibleBCDMapping and OO00QCO0Q0.CalcEnableBCD then
OOO0CCO0Q0.DataType:=dtBCD
else
OOO0CCO0Q0.DataType:=dtFloat;
end;
dtString,dtWideString,dtExtString,dtExtWideString,dtMemo,dtWideMemo:begin
if O0Q0CCO0Q0.O0C0QQCOQ0.OO0CCQCOQ0 then
OOO0CCO0Q0.SubDataType:=sdtWide;
if O0Q0CCO0Q0.O0C0QQCOQ0.O0CCCQCOQ0 then
OOO0CCO0Q0.SubDataType:=OOO0CCO0Q0.SubDataType or dtFixedChar;
end;
dtSQLTimeStamp:begin
OOO0CCO0Q0.Length:=OQCOCQQ0Q0[O0Q0CCO0Q0.OQQ0QQCOQ0].OOCQCQCOQ0;
OOO0CCO0Q0.Scale:=OQCOCQQ0Q0[O0Q0CCO0Q0.OQQ0QQCOQ0].OQCQCQCOQ0;
end;
dtBlob:
if O0Q0CCO0Q0.O0C0QQCOQ0.OC0CCQCOQ0 then begin
OOO0CCO0Q0.SubDataType:=sdtMSUDT;
OOO0CCO0Q0.UDTCatalogname:=O0Q0CCO0Q0.OC0OQQCOQ0.O00CQQCOQ0;
OOO0CCO0Q0.UDTSchemaname:=O0Q0CCO0Q0.OC0OQQCOQ0.OO0CQQCOQ0;
OOO0CCO0Q0.UDTName:=O0Q0CCO0Q0.OC0OQQCOQ0.OQ0CQQCOQ0;
OOO0CCO0Q0.AssemblyTypename:=O0Q0CCO0Q0.OC0OQQCOQ0.OC0CQQCOQ0;
OOO0CCO0Q0.Length:=Word(O0Q0CCO0Q0.OQ00QQCOQ0);
{$IFNDEF LITE}
{$IFDEF MSWINDOWS}
if(OOO0CCO0Q0.UDTName<>'')and(OOO0CCO0Q0.AssemblyTypename<>'')then
OOO0CCO0Q0.UDTDispatcher:=TUDTDispatcher.Create;
{$ENDIF}
{$ENDIF}
end;
dtXml:begin
OOO0CCO0Q0.XMLSchemaCollectionCatalogName:=O0Q0CCO0Q0.O0OOQQCOQ0.OOOCQQCOQ0;
OOO0CCO0Q0.XMLSchemaCollectionSchemaName:=O0Q0CCO0Q0.O0OOQQCOQ0.OQOCQQCOQ0;
OOO0CCO0Q0.XMLSchemaCollectionName:=O0Q0CCO0Q0.O0OOQQCOQ0.OCOCQQCOQ0;
OOO0CCO0Q0.SubDataType:=sdtWide;
end;
dtGuid:
OOO0CCO0Q0.Length:=38;
end;
OOO0CCO0Q0.Size:=GetBufferSize(OOO0CCO0Q0.DataType,OOO0CCO0Q0.Length);
end;
procedure TTDS7RecordSet.CreateFieldDescs;
procedure OOC0QCO0Q0;
var
OQC0QCO0Q0:TMSFieldDesc;
OCC0QCO0Q0:Integer;
begin
FTablesInfo.BeginUpdate;
try
for OCC0QCO0Q0:=0 to High(OO00QCO0Q0.CmdContext.OOOQQ0COQ0)do begin
OQC0QCO0Q0:=TMSFieldDesc(CreateFieldDesc);
O0O0CCO0Q0(OQC0QCO0Q0,OCC0QCO0Q0);
if OQC0QCO0Q0<>nil then
FFields.Add(OQC0QCO0Q0);
end;
if FFields.Count=0 then
DatabaseError(SNotRows,nil);
finally
FTablesInfo.EndUpdate;
end;
FillTablesAliases;
end;
begin
if not O000QCO0Q0 then
OO00QCO0Q0.CommandType:=ctCursor;
if(OO00QCO0Q0.CommandType=ctUnknown)or(OO00QCO0Q0.FIsSProc and(OO00QCO0Q0.FCursorState<csExecuted))then begin
try
OO00QCO0Q0.FieldUpdateOnly:=True;
ExecCommand;
finally
OO00QCO0Q0.FieldUpdateOnly:=False;
OO00QCO0Q0.SetCursorState(csInactive);
end;
OOC0QCO0Q0;
OO00QCO0Q0.CmdContext.OCQQQ0COQ0;
Exit;
end;
if O000QCO0Q0 then
OOC0QCO0Q0;
end;
procedure TTDS7RecordSet.InternalOpen(OCQ0QCO0Q0:Boolean);
begin
{$IFNDEF LITE}
if(FCursorType in ServerCursorTypes)and(FSmartFetchState<>sfNone)then
DatabaseError(SSFAndServerCursors);
{$ENDIF}
if FCursorType=ctBaseTable then
if not FReadOnly and FCursorUpdate then begin
FFlatBuffers:=True;
FFetchAll:=False;
FFetchRows:=1;
end;
if TMSSQLConnection(OO00QCO0Q0.GetConnection).IsSQLAzureEdition then begin
TMSSQLConnection(OO00QCO0Q0.GetConnection).Connector.SetBrowseMode;
{$IFDEF AUTOTEST}
Dec(__ServerExecuteCount);
Dec(__SetCommandPropCount);
{$ENDIF}
end;
inherited;
end;
procedure TTDS7RecordSet.InternalClose;
begin
if(OO00QCO0Q0<>nil)and OO00QCO0Q0.FNonBlocking and not OO00QCO0Q0.O0COOCO0Q0 then
BreakFetch;
FreeFetchBuffer;
FreeData;
if OO00QCO0Q0<>nil then begin
OO00QCO0Q0.FCursorState:=csInactive;
if not Prepared then
OO00QCO0Q0.CommandType:=ctUnknown;
OCCCQCO0Q0;
OO00QCO0Q0.CmdContext.OCQQQ0COQ0;
OO00QCO0Q0.Close;
end;
O000CCO0Q0:=False;
inherited;
end;
procedure TTDS7RecordSet.OCCCQCO0Q0;
begin
if(OO00QCO0Q0.FConnection<>nil)then begin
if OO00QCO0Q0.CmdContext.OOQCQ0COQ0 then begin
SetLength(OO00CCO0Q0,1);
SetLength(OO00CCO0Q0[0],Length(OO00QCO0Q0.CmdContext.OOOQQ0COQ0));
while OO00QCO0Q0.OQ0Q0CO0Q0.OQCC00Q0Q0(OO00QCO0Q0.CmdContext,OO00CCO0Q0[0])do;
end;
end;
end;
procedure TTDS7RecordSet.InternalAppend(O0OQOQO0Q0:IntPtr);
var
OOOQOQO0Q0,OQOQOQO0Q0:Integer;
OCOQOQO0Q0:TFieldDesc;
O0QQOQO0Q0:Variant;
begin
if(OO00QCO0Q0.OOCOOCO0Q0 in ServerCursorTypes)and FCursorUpdate then begin
OQOQOQO0Q0:=0;
try
for OOOQOQO0Q0:=0 to FFields.Count-1 do begin
OCOQOQO0Q0:=FFields[OOOQOQO0Q0];
GetFieldAsVariant(OCOQOQO0Q0,O0OQOQO0Q0,O0QQOQO0Q0);
if(not VarIsEmpty(O0QQOQO0Q0)and not VarIsNull(O0QQOQO0Q0))or OCOQOQO0Q0.IsBlob then begin
OO00QCO0Q0.OCO0OCO0Q0(OQOQOQO0Q0,OCOQOQO0Q0.Name,pdInput,OCOQOQO0Q0.DataType,O0QQOQO0Q0);
Inc(OQOQOQO0Q0);
end;
end;
Assert(FFields.Count>0);
OO00QCO0Q0.InsertCursor(TMSFieldDesc(FFields[0]).TableInfo.TableName);
finally
for OOOQOQO0Q0:=0 to OQOQOQO0Q0-1 do
OO00QCO0Q0.Params.Delete(0);
end;
end
else
inherited;
if OO00QCO0Q0.OOCOOCO0Q0=ctKeySet then
Inc(FRecordCount);
end;
procedure TTDS7RecordSet.InternalUpdate(OCQQOQO0Q0:IntPtr);
var
O0CQOQO0Q0,OOCQOQO0Q0:Integer;
OQCQOQO0Q0:TFieldDesc;
OCCQOQO0Q0:Variant;
O00COQO0Q0:IntPtr;
begin
if(OO00QCO0Q0.OOCOOCO0Q0 in ServerCursorTypes)and FCursorUpdate then begin
OOCQOQO0Q0:=0;
AllocRecBuf(O00COQO0Q0);
GetRecord(O00COQO0Q0);
if(OO00QCO0Q0.OQ0Q0CO0Q0.OQ0COQQOQ0<O0Q0CCCOQ0)and(OO00QCO0Q0.OOCOOCO0Q0 in[ctDynamic,ctBaseTable])then
OO00QCO0Q0.RefreshCursor;
try
for O0CQOQO0Q0:=0 to FFields.Count-1 do begin
OQCQOQO0Q0:=FFields[O0CQOQO0Q0];
if OO0COQO0Q0(OQCQOQO0Q0,O00COQO0Q0,OCQQOQO0Q0)or OQCQOQO0Q0.IsBlob then begin
GetFieldAsVariant(OQCQOQO0Q0,OCQQOQO0Q0,OCCQOQO0Q0);
OO00QCO0Q0.OCO0OCO0Q0(OOCQOQO0Q0,OQCQOQO0Q0.Name,pdInput,OQCQOQO0Q0.DataType,OCCQOQO0Q0);
Inc(OOCQOQO0Q0);
end;
end;
Assert(FFields.Count>0);
OO00QCO0Q0.UpdateCursor(TMSFieldDesc(FFields[0]).TableInfo.TableName);
finally
for O0CQOQO0Q0:=0 to OOCQOQO0Q0-1 do
OO00QCO0Q0.Params.Delete(0);
FreeRecBuf(O00COQO0Q0);
end;
end
else
inherited;
end;
procedure TTDS7RecordSet.InternalDelete;
begin
if(OO00QCO0Q0.OOCOOCO0Q0 in ServerCursorTypes)and FCursorUpdate then begin
if(OO00QCO0Q0.OQ0Q0CO0Q0.OQ0COQQOQ0<O0Q0CCCOQ0)and(OO00QCO0Q0.OOCOOCO0Q0 in[ctDynamic,ctBaseTable])then
OO00QCO0Q0.RefreshCursor;
OO00QCO0Q0.DeleteCursor;
end
else
inherited;
end;
procedure TTDS7RecordSet.InternalPrepare;
var
O0Q0QCO0Q0:Cardinal;
begin
try
OOOCOQO0Q0;
inherited;
if O000QCO0Q0 then begin
O0Q0QCO0Q0:=Length(OO00QCO0Q0.CmdContext.OOOQQ0COQ0);
if O0Q0QCO0Q0>0 then
OO00QCO0Q0.CommandType:=ctCursor
else
OO00QCO0Q0.CommandType:=ctStatement;
end;
except
InternalUnPrepare;
raise;
end;
end;
procedure TTDS7RecordSet.InternalUnPrepare;
begin
try
inherited;
finally
OO00QCO0Q0.SetCursorState(csInactive);
OO00QCO0Q0.CommandType:=ctUnknown;
OO00QCO0Q0.CmdContext.OCQQQ0COQ0;
OO00QCO0Q0.CmdContext.OCQCQ0COQ0:=False;
end;
end;
function TTDS7RecordSet.GetProp(O0CCCCO0Q0:Integer;out OOCCCCO0Q0:variant):Boolean;
begin
Result:=True;
case O0CCCCO0Q0 of
prLockClearMultipleResults:;
else
Result:=inherited GetProp(O0CCCCO0Q0,OOCCCCO0Q0);
end;
end;
function TTDS7RecordSet.SetProp(OQCCCCO0Q0:Integer;const OCCCCCO0Q0:variant):Boolean;
begin
Result:=True;
case OQCCCCO0Q0 of
prRequestSQLObjects:;
prLockClearMultipleResults:;
else
Result:=inherited SetProp(OQCCCCO0Q0,OCCCCCO0Q0);
end;
end;
function TTDS7RecordSet.CursorTypeForFetching:TMSCursorType;
begin
if(FCursorType=ctBaseTable)and not FReadOnly and FCursorUpdate then
Result:=ctDynamic
else
Result:=OO00QCO0Q0.OOCOOCO0Q0;
end;
function TTDSTableTypeRecordSet.ServerCursorUsed:boolean;
begin
Result:=True;
end;
function OQ0Q0OO0Q0(OC0Q0OO0Q0:IntPtr;O0OQ0OO0Q0:TTDS7RecordSet;OOOQ0OO0Q0:integer):Boolean;
begin
Result:=(Cardinal(Marshal.ReadByte(OC0Q0OO0Q0,O0OQ0OO0Q0.DataSize+OOOQ0OO0Q0))and 1)<>0;
end;
procedure TTDSTableTypeRecordSet.CreateFieldDescs;
function OC000QO0Q0(O0O00QO0Q0:Word):Integer;
begin
case O0O00QO0Q0 of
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
function OOO00QO0Q0(OQO00QO0Q0:Integer):Integer;
const
OCO00QO0Q0:array[OQCO0QCOQ0..OCO00QCOQ0]of Integer=(
DBTYPE_GUID,DBTYPE_WSTR,DBTYPE_WSTR,DBTYPE_WSTR,DBTYPE_BOOL,DBTYPE_UI1,DBTYPE_I8,DBTYPE_BYTES,DBTYPE_BYTES,DBTYPE_BYTES,DBTYPE_STR,
DBTYPE_EMPTY,
DBTYPE_STR,DBTYPE_NUMERIC,DBTYPE_CY,DBTYPE_I4,DBTYPE_I2,DBTYPE_R8,DBTYPE_R4,DBTYPE_R8,DBTYPE_DATE,DBTYPE_DBTIME,DBTYPE_DBTIMESTAMP,DBTYPE_STR
);
begin
if(OQO00QO0Q0>=Low(OCO00QO0Q0))and(OQO00QO0Q0<=High(OCO00QO0Q0))then
Result:=OCO00QO0Q0[OQO00QO0Q0]
else
Result:=0;
end;
var
O0Q00QO0Q0:TTDS7RecordSet;
OOQ00QO0Q0:IntPtr;
OQQ00QO0Q0,OCQ00QO0Q0,O0C00QO0Q0,OOC00QO0Q0,OQC00QO0Q0,OCC00QO0Q0,
O00O0QO0Q0,OO0O0QO0Q0,OQ0O0QO0Q0,OC0O0QO0Q0:integer;
O0OO0QO0Q0:integer;
OOOO0QO0Q0:TMSFieldDesc;
OQOO0QO0Q0:SmallInt;
OCOO0QO0Q0:Word;
O0QO0QO0Q0:OQCCQQCOQ0;
OOQO0QO0Q0,OQQO0QO0Q0,OCQO0QO0Q0:boolean;
O0CO0QO0Q0,OOCO0QO0Q0,OQCO0QO0Q0:string;
OCCO0QO0Q0:integer;
const
O00QCQO0Q0:array[-11..12]of Boolean=(
False,False,False,False,True,True,True,False,False,False,False,
False,
False,True,True,True,True,True,True,False,False,False,False,False
);
begin
MSSQLInfo.SplitObjectName(OO000QO0Q0,O0CO0QO0Q0,OOCO0QO0Q0,OQCO0QO0Q0);
if OOCO0QO0Q0=''then
OOCO0QO0Q0:=DefaultSDACSchema;
if O0CO0QO0Q0=''then
O0CO0QO0Q0:=OO00QCO0Q0.FConnection.Database;
O0Q00QO0Q0:=TTDS7RecordSet.Create;
try
O0Q00QO0Q0.SetConnection(OO00QCO0Q0.FConnection);
O0Q00QO0Q0.SetProp(prFetchAll,True);
O0Q00QO0Q0.OO00QCO0Q0.OCO0Q0Q0Q0:=Format('[%s].[sys].sp_table_type_columns_100',[O0CO0QO0Q0]);
O0Q00QO0Q0.OO00QCO0Q0.FIsSProc:=True;
O0Q00QO0Q0.OO00QCO0Q0.OCO0OCO0Q0(0,'table_name',pdInput,dtWideString,OQCO0QO0Q0);
O0Q00QO0Q0.OO00QCO0Q0.OCO0OCO0Q0(1,'table_owner',pdInput,dtWideString,OOCO0QO0Q0);
O0Q00QO0Q0.Open;
OQQ00QO0Q0:=OQCOOOO0Q0('ORDINAL_POSITION',O0Q00QO0Q0);
OCQ00QO0Q0:=OQCOOOO0Q0('COLUMN_NAME',O0Q00QO0Q0);
O0C00QO0Q0:=OQCOOOO0Q0('DATA_TYPE',O0Q00QO0Q0);
OOC00QO0Q0:=OQCOOOO0Q0('CHAR_OCTET_LENGTH',O0Q00QO0Q0);
OQC00QO0Q0:=OQCOOOO0Q0('LENGTH',O0Q00QO0Q0);
OCC00QO0Q0:=OQCOOOO0Q0('PRECISION',O0Q00QO0Q0);
O00O0QO0Q0:=OQCOOOO0Q0('SCALE',O0Q00QO0Q0);
OO0O0QO0Q0:=OQCOOOO0Q0('TABLE_NAME',O0Q00QO0Q0);
OQ0O0QO0Q0:=OQCOOOO0Q0('NULLABLE',O0Q00QO0Q0);
OC0O0QO0Q0:=OQCOOOO0Q0('SS_DATA_TYPE',O0Q00QO0Q0);
OO00QCO0Q0.CmdContext.OOOQQ0COQ0:=nil;
OOQ00QO0Q0:=nil;
O0Q00QO0Q0.AllocRecBuf(OOQ00QO0Q0);
O0OO0QO0Q0:=0;
try
while True do begin
O0Q00QO0Q0.GetNextRecord(OOQ00QO0Q0);
if O0Q00QO0Q0.Eof then
Break;
SetLength(OO00QCO0Q0.CmdContext.OOOQQ0COQ0,O0OO0QO0Q0+1);
O0QO0QO0Q0:=@OO00QCO0Q0.CmdContext.OOOQQ0COQ0[O0OO0QO0Q0];
O0QO0QO0Q0.OOQ0QQCOQ0:=fdkData;
O0QO0QO0Q0.OOO0QQCOQ0:=Marshal.ReadInt32(OOQ00QO0Q0,OQQ00QO0Q0);
O0QO0QO0Q0.OCO0QQCOQ0:=O0QO0QO0Q0.OOO0QQCOQ0;
O0QO0QO0Q0.O000QQCOQ0:=string(Marshal.PtrToStringUni(PtrOffset(OOQ00QO0Q0,OCQ00QO0Q0)));
O0QO0QO0Q0.OO00QQCOQ0:=O0QO0QO0Q0.O000QQCOQ0;
OCQO0QO0Q0:=Marshal.ReadByte(OOQ00QO0Q0,OQ0O0QO0Q0)<>0;
O0QO0QO0Q0.OC00QQCOQ0:=0;
O0QO0QO0Q0.O0O0QQCOQ0:=0;
O0QO0QO0Q0.OQQ0QQCOQ0:=Marshal.ReadByte(OOQ00QO0Q0,OC0O0QO0Q0);
OQOO0QO0Q0:=Marshal.ReadInt16(OOQ00QO0Q0,O0C00QO0Q0);
OOQO0QO0Q0:=O0QO0QO0Q0.OQQ0QQCOQ0 in[O0C0QCCOQ0,OOC0QCCOQ0,O0OQCCQ0Q0];
OQQO0QO0Q0:=(OQOO0QO0Q0=O00C0QCOQ0)or(OQOO0QO0Q0=OO0C0QCOQ0);
if O0QO0QO0Q0.OQQ0QQCOQ0=OCCOQCCOQ0 then
OQOO0QO0Q0:=OQ000QCOQ0;
if(OQOO0QO0Q0>=Low(O00QCQO0Q0))and(OQOO0QO0Q0<=High(O00QCQO0Q0))and O00QCQO0Q0[OQOO0QO0Q0]then begin
if not OQ0Q0OO0Q0(OOQ00QO0Q0,O0Q00QO0Q0,6)then
O0QO0QO0Q0.OC00QQCOQ0:=Word(Marshal.ReadInt32(OOQ00QO0Q0,OCC00QO0Q0));
if not OQ0Q0OO0Q0(OOQ00QO0Q0,O0Q00QO0Q0,8)then
O0QO0QO0Q0.O0O0QQCOQ0:=Marshal.ReadInt16(OOQ00QO0Q0,O00O0QO0Q0);
end;
if not ConvertOLEDBTypeToInternalFormat(OOO00QO0Q0(OQOO0QO0Q0),OOQO0QO0Q0,OQQO0QO0Q0,
OO00QCO0Q0.CalcEnableBCD,OO00QCO0Q0.CalcEnableFMTBCD,False,
{$IFDEF LITE}0,0,{$ENDIF} O0QO0QO0Q0.OC00QQCOQ0,O0QO0QO0Q0.O0O0QQCOQ0,
True,OO00QCO0Q0.FConnection.Options.WideMemos,True,OCOO0QO0Q0,prDirect)then
raise Exception.Create(Format('Cannot convert OLEDB type %d to internal format',[O0Q00QO0Q0.FieldByName('DATA_TYPE')]));
case O0QO0QO0Q0.OQQ0QQCOQ0 of
OCC0QCCOQ0:
case OQOO0QO0Q0 of
O0OO0QCOQ0:
O0QO0QO0Q0.OQQ0QQCOQ0:=OOOOQCCOQ0;
OQC00QCOQ0:
O0QO0QO0Q0.OQQ0QQCOQ0:=OCOOQCCOQ0;
OCC00QCOQ0:
O0QO0QO0Q0.OQQ0QQCOQ0:=O0QOQCCOQ0;
OOOO0QCOQ0:
O0QO0QO0Q0.OQQ0QQCOQ0:=OOCQCCQ0Q0;
end;
OO0QOQCOQ0:
if OQOO0QO0Q0=OOOC0QCOQ0 then
O0QO0QO0Q0.OQQ0QQCOQ0:=OQQOQCCOQ0
else
O0QO0QO0Q0.OQQ0QQCOQ0:=OOCOQCCOQ0;
O00QOQCOQ0:
if OQOO0QO0Q0=OOOO0QCOQ0 then
O0QO0QO0Q0.OQQ0QQCOQ0:=OOCQCCQ0Q0
else
O0QO0QO0Q0.OQQ0QQCOQ0:=OCCOQCCOQ0;
OQOOQCCOQ0:
O0QO0QO0Q0.OQQ0QQCOQ0:=OQCOQCCOQ0;
O00OQCCOQ0:
case OQOO0QO0Q0 of
O00C0QCOQ0:
O0QO0QO0Q0.OQQ0QQCOQ0:=O0QQCCQ0Q0;
OCO00QCOQ0:
O0QO0QO0Q0.OQQ0QQCOQ0:=OQOQCCQ0Q0;
OO0C0QCOQ0:
O0QO0QO0Q0.OQQ0QQCOQ0:=OQQQCCQ0Q0;
OQQ00QCOQ0:
O0QO0QO0Q0.OQQ0QQCOQ0:=OOQQCCQ0Q0;
end;
OOC0QCCOQ0:
if OQOO0QO0Q0=OCQ00QCOQ0 then
O0QO0QO0Q0.OQQ0QQCOQ0:=O0OQCCQ0Q0;
OQC0QCCOQ0:
case OQOO0QO0Q0 of
OCQC0QCOQ0:
O0QO0QO0Q0.OQQ0QQCOQ0:=OCOQCCQ0Q0;
OCOO0QCOQ0:
O0QO0QO0Q0.OQQ0QQCOQ0:=OOOQCCQ0Q0;
OC000QCOQ0:
O0QO0QO0Q0.OQQ0QQCOQ0:=OC0QCCQ0Q0;
end;
end;
if OQ0Q0OO0Q0(OOQ00QO0Q0,O0Q00QO0Q0,15)then begin
if not OQ0Q0OO0Q0(OOQ00QO0Q0,O0Q00QO0Q0,7)and(O0QO0QO0Q0.OQQ0QQCOQ0 in[OCC0QCCOQ0,OQCOQCCOQ0])then begin
OCCO0QO0Q0:=Marshal.ReadInt32(OOQ00QO0Q0,OQC00QO0Q0);
if OCCO0QO0Q0<0 then
raise Exception.Create('pFieldInfo.Size < 0')
else
if OCCO0QO0Q0=0 then
OCCO0QO0Q0:=OC000QO0Q0(OCOO0QO0Q0);
O0QO0QO0Q0.OQ00QQCOQ0:=Word(OCCO0QO0Q0);
end
else
O0QO0QO0Q0.OQ00QQCOQ0:=OC000QO0Q0(OCOO0QO0Q0)
end
else begin
OCCO0QO0Q0:=Marshal.ReadInt32(OOQ00QO0Q0,OOC00QO0Q0);
if OCCO0QO0Q0<0 then
raise Exception.Create('pFieldInfo.Size < 0')
else
if OCCO0QO0Q0=0 then
OCCO0QO0Q0:=OC000QO0Q0(OCOO0QO0Q0);
O0QO0QO0Q0.OQ00QQCOQ0:=Cardinal(OCCO0QO0Q0);
end;
if not OQ0Q0OO0Q0(OOQ00QO0Q0,O0Q00QO0Q0,2)then begin
SetLength(OO00QCO0Q0.CmdContext.OQOQQ0COQ0,Length(OO00QCO0Q0.CmdContext.OQOQQ0COQ0)+1);
OO00QCO0Q0.CmdContext.OQOQQ0COQ0[High(OO00QCO0Q0.CmdContext.OQOQQ0COQ0)]:=string(Marshal.PtrToStringUni(PtrOffset(OOQ00QO0Q0,OO0O0QO0Q0)));
end;
O0QO0QO0Q0.OOC0QQCOQ0:=0;
O0QO0QO0Q0.OOC0QQCOQ0:=O0QO0QO0Q0.OOC0QQCOQ0 or OC0C0QQ0Q0;
if OCQO0QO0Q0 then
O0QO0QO0Q0.OOC0QQCOQ0:=O0QO0QO0Q0.OOC0QQCOQ0 or O00C0QQ0Q0;
O0QO0QO0Q0.O0C0QQCOQ0:=@OQCOCQQ0Q0[O0QO0QO0Q0.OQQ0QQCOQ0];
Assert(O0QO0QO0Q0.O0C0QQCOQ0.O0QQCQCOQ0<>'');
OOOO0QO0Q0:=TMSFieldDesc(CreateFieldDesc);
OOOO0QO0Q0.IsLong:=OOQO0QO0Q0;
O0O0CCO0Q0(OOOO0QO0Q0,O0OO0QO0Q0);
if OOOO0QO0Q0<>nil then
FFields.Add(OOOO0QO0Q0);
Inc(O0OO0QO0Q0);
end;
finally
O0Q00QO0Q0.FreeRecBuf(OOQ00QO0Q0);
end;
finally
O0Q00QO0Q0.Free;
end;
if FFields.Count=0 then
raise Exception.Create(STableTypeNotSupported);
end;
procedure TTDSTableTypeRecordSet.OO0QCQO0Q0;
begin
O000QCO0Q0:=False;
FFlatBuffers:=True;
FFetchAll:=False;
FFetchRows:=1;
OO00QCO0Q0.FCursorState:=csExecuted;
end;
procedure TTDSTableTypeRecordSet.InternalOpen(OCQ0QCO0Q0:boolean=False);
begin
OO0QCQO0Q0;
OO00QCO0Q0.CommandType:=ctUnknown;
FCursorType:=ctDefaultResultSet;
CachedUpdates:=True;
LocalUpdate:=True;
inherited;
end;
procedure TTDSTableTypeRecordSet.ExplicitInitFields;
var
OC0QCQO0Q0:boolean;
begin
if OO00QCO0Q0.CommandType=ctUnknown then begin
OO0QCQO0Q0;
FCursorType:=ctDefaultResultSet;
OC0QCQO0Q0:=True;
end
else
OC0QCQO0Q0:=False;
try
inherited;
finally
if OC0QCQO0Q0 then begin
OO00QCO0Q0.FCursorState:=csInactive;
OO00QCO0Q0.CommandType:=ctUnknown;
end;
end;
end;
procedure TTDSTableTypeRecordSet.InternalPrepare;
begin
end;
function TTDSTableTypeRecordSet.FetchingAccessible(OQOOQCO0Q0:boolean):boolean;
begin
Result:=False;
end;
function TTDSTableTypeRecordSet.OQ0QCQO0Q0:TTDS7RecordSet;
begin
OO0QCQO0Q0;
FCursorType:=TMSCursorType(ctTableType);
Result:=Self as TTDS7RecordSet;
end;
function TTDSTableTypeRecordSet.SetProp(OQCCCCO0Q0:integer;const OCCCCCO0Q0:variant):boolean;
begin
Result:=True;
case OQCCCCO0Q0 of
prTableTypeName:
OO000QO0Q0:=OCCCCCO0Q0;
else
Result:=inherited SetProp(OQCCCCO0Q0,OCCCCCO0Q0);
end;
end;
{$IFNDEF LITE}
function TTDS7MetaData.CreateRecordSet:TCRRecordSet;
begin
FRecordSet:=TTDS7RecordSet.Create;
Result:=FRecordSet;
end;
function TTDS7MetaData.O0OQCQO0Q0(const OOOQCQO0Q0:string):string;
begin
Result:=Trim(OOOQCQO0Q0);
if Result=''then
Result:='NULL'
else
Result:=''''+Result+'''';
end;
function TTDS7MetaData.GetColumns(O000CQO0Q0:TStrings):TData;
var
OO00CQO0Q0,OQ00CQO0Q0,OC00CQO0Q0:string;
const
O0O0CQO0Q0='exec sys.sp_columns_rowset %s, %s, %s';
OOO0CQO0Q0=1;
OQO0CQO0Q0=2;
OCO0CQO0Q0=3;
O0Q0CQO0Q0=4;
OOQ0CQO0Q0=7;
OQQ0CQO0Q0=12;
OCQ0CQO0Q0=14;
O0C0CQO0Q0=15;
OOC0CQO0Q0=16;
OQC0CQO0Q0=17;
OCC0CQO0Q0=1;
O00OCQO0Q0=2;
OO0OCQO0Q0=3;
OQ0OCQO0Q0=4;
OC0OCQO0Q0=5;
O0OOCQO0Q0=6;
OOOOCQO0Q0=7;
OQOOCQO0Q0=8;
OCOOCQO0Q0=9;
begin
OO00CQO0Q0:=O0OQCQO0Q0(O000CQO0Q0.Values['TABLE_SCHEMA']);
OQ00CQO0Q0:=O0OQCQO0Q0(O000CQO0Q0.Values['TABLE_NAME']);
OC00CQO0Q0:=O0OQCQO0Q0(O000CQO0Q0.Values['COLUMN_NAME']);
FRecordSet.SetSQL(Format(O0O0CQO0Q0,[OQ00CQO0Q0,OO00CQO0Q0,OC00CQO0Q0]));
FRecordSet.Open;
CreateColumnsFields;
FMemData.Open;
FMemDataHelper.AllocBuffer;
FRecordSetHelper.AllocBuffer;
while FRecordSetHelper.NextRecord do begin
FMemDataHelper.InitRecord;
CopyRecord([OOO0CQO0Q0,OQO0CQO0Q0,OCO0CQO0Q0,O0Q0CQO0Q0,OOQ0CQO0Q0,OQQ0CQO0Q0,OCQ0CQO0Q0,OOC0CQO0Q0,OQC0CQO0Q0],
[OCC0CQO0Q0,O00OCQO0Q0,OO0OCQO0Q0,OQ0OCQO0Q0,OC0OCQO0Q0,O0OOCQO0Q0,OOOOCQO0Q0,OQOOCQO0Q0,OCOOCQO0Q0]);
FMemDataHelper.AppendRecord;
end;
FRecordSet.Close;
FMemData.SetToBegin;
Result:=FMemData;
end;
function TTDS7MetaData.GetConstraints(O0OQOOO0Q0:TStrings):TData;
var
OOOQOOO0Q0,OQOQOOO0Q0,OCOQOOO0Q0,O0QQOOO0Q0,OOQQOOO0Q0:string;
const
OQQQOOO0Q0='exec sys.sp_table_constraints_rowset %s, %s, %s, %s, %s, %s, %s';
begin
OOOQOOO0Q0:=O0OQCQO0Q0(O0OQOOO0Q0.Values['TABLE_CATALOG']);
OQOQOOO0Q0:=O0OQCQO0Q0(O0OQOOO0Q0.Values['TABLE_SCHEMA']);
OCOQOOO0Q0:=O0OQCQO0Q0(O0OQOOO0Q0.Values['TABLE_NAME']);
O0QQOOO0Q0:=O0OQCQO0Q0(O0OQOOO0Q0.Values['CONSTRAINT_NAME']);
OOQQOOO0Q0:=trim(O0OQOOO0Q0.Values['CONSTRAINT_TYPE']);
if OOQQOOO0Q0=''then
OOQQOOO0Q0:='NULL'
else
OOQQOOO0Q0:=''''+UpperCase(StringReplace(OOQQOOO0Q0,',',' ',[rfReplaceAll]))+'''';
FRecordSet.SetSQL(Format(OQQQOOO0Q0,[OCOQOOO0Q0,OQOQOOO0Q0,OOOQOOO0Q0,O0QQOOO0Q0,'NULL','NULL',OOQQOOO0Q0]));
FRecordSet.Open;
Result:=FRecordSet;
end;
function TTDS7MetaData.GetDatabases(O0CQOOO0Q0:TStrings):TData;
begin
FRecordSet.SetSQL('EXEC sys.sp_databases');
FRecordSet.Open;
Result:=FRecordSet;
end;
function TTDS7MetaData.GetIndexColumns(O0C0QQO0Q0:TStrings):TData;
const
OOC0QQO0Q0='exec sys.sp_indexes_rowset %s, %s, %s';
OQC0QQO0Q0=1;
OCC0QQO0Q0=2;
O00OQQO0Q0=3;
OO0OQQO0Q0=8;
OQ0OQQO0Q0=6;
OC0OQQO0Q0=17;
O0OOQQO0Q0=18;
OOOOQQO0Q0=14;
OQOOQQO0Q0=1;
OCOOQQO0Q0=2;
O0QOQQO0Q0=3;
OOQOQQO0Q0=4;
OQQOQQO0Q0=5;
OCQOQQO0Q0=6;
O0COQQO0Q0=7;
OOCOQQO0Q0=8;
OQCOQQO0Q0=9;
var
OCCOQQO0Q0,O00QOOO0Q0,OO0QOOO0Q0,OQ0QOOO0Q0:string;
begin
OCCOQQO0Q0:=O0OQCQO0Q0(O0C0QQO0Q0.Values['TABLE_SCHEMA']);
O00QOOO0Q0:=Trim(O0C0QQO0Q0.Values['TABLE_NAME']);
if O00QOOO0Q0=''then
raise Exception.CreateFmt(SRestrictionMustBeSet,['TABLE_NAME']);
OO0QOOO0Q0:=O0OQCQO0Q0(O0C0QQO0Q0.Values['INDEX_NAME']);
FRecordSet.SetSQL(Format(OOC0QQO0Q0,[O00QOOO0Q0,OO0QOOO0Q0,OCCOQQO0Q0]));
FRecordSet.Open;
CreateIndexColumnsFields;
FMemData.Open;
FMemDataHelper.AllocBuffer;
FRecordSetHelper.AllocBuffer;
while FRecordSetHelper.NextRecord do
if not VarIsNull(FRecordSetHelper.FieldValues[OQ0OQQO0Q0])then begin
FMemDataHelper.InitRecord;
CopyRecord(
[OQC0QQO0Q0,OCC0QQO0Q0,O00OQQO0Q0,OQC0QQO0Q0,OCC0QQO0Q0,OQ0OQQO0Q0,O0OOQQO0Q0,OC0OQQO0Q0],
[OQOOQQO0Q0,OCOOQQO0Q0,O0QOQQO0Q0,OOQOQQO0Q0,OQQOQQO0Q0,OCQOQQO0Q0,O0COQQO0Q0,OOCOQQO0Q0]);
OQ0QOOO0Q0:=FRecordSetHelper.FieldValues[OOOOQQO0Q0];
if OQ0QOOO0Q0='0'then
OQ0QOOO0Q0:='ASC'
else
OQ0QOOO0Q0:='DESC';
FMemDataHelper.FieldValues[OQCOQQO0Q0]:=OQ0QOOO0Q0;
FMemDataHelper.AppendRecord;
end;
FRecordSet.Close;
FMemData.SetToBegin;
Result:=FMemData;
end;
function TTDS7MetaData.GetTables(OQOCCQO0Q0:TStrings):TData;
var
OCOCCQO0Q0,O0QCCQO0Q0,OOQCCQO0Q0,OQQCCQO0Q0,OCQCCQO0Q0:string;
O0CCCQO0Q0:TStringList;
OOCCCQO0Q0:integer;
const
OQCCCQO0Q0='exec sys.sp_tables_rowset2 %s';
begin
OCOCCQO0Q0:=O0OQCQO0Q0(OQOCCQO0Q0.Values['TABLE_SCHEMA']);
OOQCCQO0Q0:=UpperCase(Trim(OQOCCQO0Q0.Values['SCOPE']));
O0QCCQO0Q0:=Trim(OQOCCQO0Q0.Values['TABLE_TYPE']);
if(O0QCCQO0Q0='')and(OOQCCQO0Q0='LOCAL')then
O0QCCQO0Q0:='TABLE,VIEW';
O0CCCQO0Q0:=TStringList.Create;
try
ParseTypes(O0QCCQO0Q0,O0CCCQO0Q0);
CreateTablesFields;
FMemData.Open;
for OOCCCQO0Q0:=0 to O0CCCQO0Q0.Count-1 do begin
OQQCCQO0Q0:=Format(OQCCCQO0Q0,[OCOCCQO0Q0]);
OCQCCQO0Q0:=O0CCCQO0Q0[OOCCCQO0Q0];
if OCQCCQO0Q0<>''then
OQQCCQO0Q0:=Format('%s, ''%s''',[OQQCCQO0Q0,OCQCCQO0Q0]);
FRecordSet.SetSQL(OQQCCQO0Q0);
FRecordSet.Open;
OQOQCQO0Q0(OQOCCQO0Q0);
FRecordSet.Close;
end;
finally
O0CCCQO0Q0.Free;
end;
FMemData.SetToBegin;
Result:=FMemData;
end;
function TTDS7MetaData.GetProcedures(OOQOCQO0Q0:TStrings):TData;
const
OQQOCQO0Q0='exec sys.sp_procedures_rowset2 %s';
OCQOCQO0Q0=1;
O0COCQO0Q0=2;
OOCOCQO0Q0=3;
OQCOCQO0Q0=4;
OCCOCQO0Q0=5;
O00QQQO0Q0=6;
OO0QQQO0Q0=7;
OQ0QQQO0Q0=8;
OC0QQQO0Q0=1;
O0OQQQO0Q0=2;
OOOQQQO0Q0=3;
OQOQQQO0Q0=4;
OCOQQQO0Q0=5;
O0QQQQO0Q0=6;
OOQQQQO0Q0=7;
var
OQQQQQO0Q0,OCQQQQO0Q0,O0CQQQO0Q0,OOCQQQO0Q0:string;
OQCQQQO0Q0:boolean;
OCCQQQO0Q0:TStringArray;
begin
OQQQQQO0Q0:=OOQOCQO0Q0.Values['TABLE_SCHEMA'];
OCQQQQO0Q0:=UpperCase(Trim(OOQOCQO0Q0.Values['SCOPE']));
OQCQQQO0Q0:=OCQQQQO0Q0='LOCAL';
SetLength(OCCQQQO0Q0,0);
FRecordSet.SetSQL(Format(OQQOCQO0Q0,[OQQQQQO0Q0]));
FRecordSet.Open;
CreateProceduresFields;
FMemData.Open;
FMemDataHelper.AllocBuffer;
FRecordSetHelper.AllocBuffer;
while FRecordSetHelper.NextRecord do begin
O0CQQQO0Q0:=VarToStr(FRecordSetHelper.FieldValues[O0COCQO0Q0]);
if not OQCQQQO0Q0 or(O0CQQQO0Q0<>'sys')then begin
FMemDataHelper.InitRecord;
FMemDataHelper.FieldValues[OC0QQQO0Q0]:=FRecordSetHelper.FieldValues[OCQOCQO0Q0];
FMemDataHelper.FieldValues[O0OQQQO0Q0]:=O0CQQQO0Q0;
OOCQQQO0Q0:=VarToStr(FRecordSetHelper.FieldValues[OOCOCQO0Q0]);
OCCQQQO0Q0:=SplitString(OOCQQQO0Q0,';');
if Length(OCCQQQO0Q0)>0 then
FMemDataHelper.FieldValues[OOOQQQO0Q0]:=OCCQQQO0Q0[0]
else
FMemDataHelper.FieldValues[OOOQQQO0Q0]:=OOCQQQO0Q0;
FMemDataHelper.FieldValues[OQOQQQO0Q0]:='PROCEDURE';
FMemDataHelper.FieldValues[OCOQQQO0Q0]:=FRecordSetHelper.FieldValues[OO0QQQO0Q0];
FMemDataHelper.FieldValues[O0QQQQO0Q0]:=FRecordSetHelper.FieldValues[OQ0QQQO0Q0];
if Length(OCCQQQO0Q0)>1 then
FMemDataHelper.FieldValues[OOQQQQO0Q0]:=StrToInt(OCCQQQO0Q0[1])
else
FMemDataHelper.FieldValues[OOQQQQO0Q0]:=1;
FMemDataHelper.AppendRecord;
end;
end;
FRecordSet.Close;
FMemData.SetToBegin;
Result:=FMemData;
end;
function TTDS7MetaData.GetProcedureParameters(OO0CQQO0Q0:TStrings):TData;
const
OQ0CQQO0Q0='exec sys.sp_procedure_params_managed %s, NULL, %s, %s';
OC0CQQO0Q0='exec sys.sp_procedure_params_100_rowset2 %s, %s';
O0OCQQO0Q0=1;
OOOCQQO0Q0=2;
OQOCQQO0Q0=3;
OCOCQQO0Q0=4;
O0QCQQO0Q0=5;
OOQCQQO0Q0=10;
OQQCQQO0Q0=12;
OCQCQQO0Q0=13;
O0CCQQO0Q0=14;
OOCCQQO0Q0=1;
OQCCQQO0Q0=2;
OCCCQQO0Q0=3;
O000QQO0Q0=4;
OO00QQO0Q0=5;
OQ00QQO0Q0=6;
OC00QQO0Q0=7;
O0O0QQO0Q0=8;
OOO0QQO0Q0=9;
OQO0QQO0Q0=10;
var
OCO0QQO0Q0,O0Q0QQO0Q0,OOQ0QQO0Q0:string;
OQQ0QQO0Q0:TStringArray;
begin
OCO0QQO0Q0:=O0OQCQO0Q0(OO0CQQO0Q0.Values['PROCEDURE_SCHEMA']);
O0Q0QQO0Q0:=OO0CQQO0Q0.Values['PROCEDURE_NAME'];
OOQ0QQO0Q0:=O0OQCQO0Q0(OO0CQQO0Q0.Values['PARAMETER_NAME']);
OQQ0QQO0Q0:=SplitString(O0Q0QQO0Q0,';');
if Length(OQQ0QQO0Q0)>0 then
O0Q0QQO0Q0:=O0OQCQO0Q0(OQQ0QQO0Q0[0]);
if O0Q0QQO0Q0=''then
FRecordSet.SetSQL(Format(OC0CQQO0Q0,[OCO0QQO0Q0,OOQ0QQO0Q0]))
else
FRecordSet.SetSQL(Format(OQ0CQQO0Q0,[O0Q0QQO0Q0,OCO0QQO0Q0,OOQ0QQO0Q0]));
FRecordSet.Open;
CreateProcedureParametersFields;
FMemData.Open;
FMemDataHelper.AllocBuffer;
FRecordSetHelper.AllocBuffer;
while FRecordSetHelper.NextRecord do
if not VarIsNull(FRecordSetHelper.FieldValues[OCOCQQO0Q0])then begin
FMemDataHelper.InitRecord;
CopyRecord(
[O0OCQQO0Q0,OOOCQQO0Q0,OQOCQQO0Q0,OCOCQQO0Q0,O0QCQQO0Q0,OOQCQQO0Q0,OQQCQQO0Q0,OCQCQQO0Q0,O0CCQQO0Q0],
[OOCCQQO0Q0,OQCCQQO0Q0,OCCCQQO0Q0,O000QQO0Q0,OO00QQO0Q0,OC00QQO0Q0,O0O0QQO0Q0,OOO0QQO0Q0,OQO0QQO0Q0]);
FMemDataHelper.FieldValues[OQ00QQO0Q0]:='';
FMemDataHelper.AppendRecord;
end;
FRecordSet.Close;
FMemData.SetToBegin;
Result:=FMemData;
end;
procedure TTDS7MetaData.OQOQCQO0Q0(OCOQCQO0Q0:TStrings);
const
O0QQCQO0Q0=1;
OOQQCQO0Q0=2;
OQQQCQO0Q0=3;
OCQQCQO0Q0=4;
O0CQCQO0Q0=8;
OOCQCQO0Q0=9;
OQCQCQO0Q0=1;
OCCQCQO0Q0=2;
O00CCQO0Q0=3;
OO0CCQO0Q0=4;
OQ0CCQO0Q0=5;
OC0CCQO0Q0=6;
begin
FMemDataHelper.AllocBuffer;
FRecordSetHelper.AllocBuffer;
while FRecordSetHelper.NextRecord do begin
FMemDataHelper.InitRecord;
CopyRecord([O0QQCQO0Q0,OOQQCQO0Q0,OQQQCQO0Q0,OCQQCQO0Q0,O0CQCQO0Q0,OOCQCQO0Q0],
[OQCQCQO0Q0,OCCQCQO0Q0,O00CCQO0Q0,OO0CCQO0Q0,OQ0CCQO0Q0,OC0CCQO0Q0]);
FMemDataHelper.AppendRecord;
end;
end;
{$ENDIF LITE}
constructor TTDS7Loader.Create;
begin
inherited;
FSkipReadOnlyFieldDescs:=False;
end;
destructor TTDS7Loader.Destroy;
begin
inherited;
end;
function TTDS7Loader.SetProp(OQCCCCO0Q0:integer;const OCCCCCO0Q0:variant):boolean;
begin
Result:=True;
case OQCCCCO0Q0 of
prKeepIdentity:
OQOCOOO0Q0:=OCCCCCO0Q0;
prKeepNulls:
OCOCOOO0Q0:=OCCCCCO0Q0;
prRowsPerBatch:
O0QCOOO0Q0:=OCCCCCO0Q0;
prKilobytesPerBatch:
OOQCOOO0Q0:=OCCCCCO0Q0;
prLockTable:
OQQCOOO0Q0:=OCCCCCO0Q0;
prCheckConstraints:
OCQCOOO0Q0:=OCCCCCO0Q0;
prFireTrigger:
O0CCOOO0Q0:=OCCCCCO0Q0;
else
Result:=inherited SetProp(OQCCCCO0Q0,OCCCCCO0Q0);
end;
end;
function TTDS7Loader.GetProp(O0CCCCO0Q0:integer;var OOCCCCO0Q0:variant):boolean;
begin
Result:=True;
case O0CCCCO0Q0 of
prKeepIdentity:
OOCCCCO0Q0:=OQOCOOO0Q0;
prKeepNulls:
OOCCCCO0Q0:=OCOCOOO0Q0;
prRowsPerBatch:
OOCCCCO0Q0:=O0QCOOO0Q0;
prKilobytesPerBatch:
OOCCCCO0Q0:=OOQCOOO0Q0;
prLockTable:
OOCCCCO0Q0:=OQQCOOO0Q0;
prCheckConstraints:
OOCCCCO0Q0:=OCQCOOO0Q0;
prFireTrigger:
OOCCCCO0Q0:=O0CCOOO0Q0;
else
Result:=inherited GetProp(O0CCCCO0Q0,OOCCCCO0Q0);
end;
end;
class function TTDS7Loader.GetColumnClass:TCRLoaderColumnClass;
begin
Result:=TMSLoaderColumn;
end;
procedure TTDS7Loader.Prepare;
var
O0Q0OOO0Q0:variant;
OOQ0OOO0Q0:integer;
OQQ0OOO0Q0:TMSFieldDesc;
OCQ0OOO0Q0:TMSParamDesc;
O0C0OOO0Q0:string;
OOC0OOO0Q0,OQC0OOO0Q0,OCC0OOO0Q0:string;
begin
inherited;
OOCQOOO0Q0.GetProp(prProvider,O0Q0OOO0Q0);
if TMSProvider(O0Q0OOO0Q0)<>prDirect then
raise Exception.Create('Only Direct supported');
Assert(O0OCOOO0Q0=nil);
O0OCOOO0Q0:=TTDS7RecordSet.Create;
O0OCOOO0Q0.SetConnection(OOCQOOO0Q0);
O0OCOOO0Q0.SetProp(prFetchAll,True);
MSSQLInfo.SplitObjectName(TableName,OOC0OOO0Q0,OQC0OOO0Q0,OCC0OOO0Q0);
OOOCOOO0Q0:=GenerateTableName(OOC0OOO0Q0,OQC0OOO0Q0,OCC0OOO0Q0,OOCQOOO0Q0.Database);
O0OCOOO0Q0.OO00QCO0Q0.SQL:='select top 0 * from '+OOOCOOO0Q0;
O0OCOOO0Q0.Open;
if O0OCOOO0Q0.Fields.Count<Columns.Count then
raise Exception.Create('Table fields count < Columns.Count');
Assert(OQ0COOO0Q0=nil);
OQ0COOO0Q0:=TTDS7Command.Create;
OQ0COOO0Q0.SetConnection(OOCQOOO0Q0);
OQCQOOO0Q0:=TParamDescs.Create;
OCCQOOO0Q0:=TCRObjectList.Create;
O00COOO0Q0:='';
O0C0OOO0Q0:='';
for OOQ0OOO0Q0:=0 to Columns.Count-1 do begin
OQQ0OOO0Q0:=TMSFieldDesc(O0OCOOO0Q0.FieldByName(Columns[OOQ0OOO0Q0].Name));
OCQ0OOO0Q0:=TMSParamDesc.Create;
OCQ0OOO0Q0.SetName(Columns[OOQ0OOO0Q0].Name);
OCQ0OOO0Q0.SetDataType(Columns[OOQ0OOO0Q0].DataType);
OCQ0OOO0Q0.SetParamType(pdInput);
Columns[OOQ0OOO0Q0].ActualFieldNo:=OQQ0OOO0Q0.ActualFieldNo;
OCQ0OOO0Q0.SetSize(OQQ0OOO0Q0.Size);
OQCQOOO0Q0.Add(OCQ0OOO0Q0);
if(FSkipReadOnlyFieldDescs and OQQ0OOO0Q0.ReadOnly)or OQQ0OOO0Q0.IsTimestamp then
Continue;
if O00COOO0Q0=''then
O00COOO0Q0:='INSERT INTO '+TableName+' ('
else
O00COOO0Q0:=O00COOO0Q0+', ';
O00COOO0Q0:=O00COOO0Q0+Columns[OOQ0OOO0Q0].Name;
if O0C0OOO0Q0=''then
O0C0OOO0Q0:=' VALUES ('
else
O0C0OOO0Q0:=O0C0OOO0Q0+', ';
O0C0OOO0Q0:=O0C0OOO0Q0+'@'+Columns[OOQ0OOO0Q0].Name;
end;
OQ0COOO0Q0.SQL:=O00COOO0Q0+')'+O0C0OOO0Q0+')';
{$IFNDEF AUTOREFCOUNT}
OQ0COOO0Q0.Params.Free;
{$ENDIF}
OQ0COOO0Q0.Params:=OQCQOOO0Q0;
if not OQOCOOO0Q0 then begin
try
Assert(OO0COOO0Q0=nil);
OO0COOO0Q0:=TTDS7Command.Create;
OO0COOO0Q0.SetConnection(OOCQOOO0Q0);
OO0COOO0Q0.SQL:='SET IDENTITY_INSERT '+OOOCOOO0Q0+' ON';
OO0COOO0Q0.O0Q0Q0Q0Q0;
TTDS7Connector(OOCQOOO0Q0.Connector).Protocol.O0COQCQOQ0(OO0COOO0Q0.O0O0Q0Q0Q0,False);
except
FreeAndNil(OO0COOO0Q0);
end;
end;
Assert(OC0COOO0Q0=nil);
OC0COOO0Q0:=TTDS7Transaction.Create;
OC0COOO0Q0.AddConnection(OOCQOOO0Q0);
OC0COOO0Q0.StartTransaction;
end;
procedure TTDS7Loader.OQ00OOO0Q0;
var
OC00OOO0Q0:TTDS7Connector;
O0O0OOO0Q0:OOOCOOQ0Q0;
begin
OC00OOO0Q0:=TTDS7Connector(OOCQOOO0Q0.Connector);
O0O0OOO0Q0:=OC00OOO0Q0.Protocol;
OQ0COOO0Q0.O0Q0Q0Q0Q0;
O0O0OOO0Q0.O0COQCQOQ0(OQ0COOO0Q0.O0O0Q0Q0Q0,False);
Inc(FLoadedRows);
OOO0OOO0Q0;
end;
procedure TTDS7Loader.OOO0OOO0Q0;
var
OQO0OOO0Q0:Integer;
begin
if FObjectReleaseNeeded then
for OQO0OOO0Q0:=0 to OQCQOOO0Q0.Count-1 do
DoReleaseObjectRef(OQCQOOO0Q0[OQO0OOO0Q0].Value);
end;
procedure TTDS7Loader.DoLoad;
begin
if FLastRow>=FLoadedRows then
OQ00OOO0Q0;
end;
function TTDS7Loader.IsPutColumnDataAllowed:boolean;
begin
Result:=OQCQOOO0Q0<>nil;
end;
procedure TTDS7Loader.PutColumnData(O00OOOO0Q0:integer;OO0OOOO0Q0:integer;const OQ0OOOO0Q0:variant);
var
OC0OOOO0Q0:TParamDesc;
O0OOOOO0Q0:MemData.TBlob;
begin
if(FLastRow<>-1)and(OO0OOOO0Q0>FLastRow+1)then
OQ00OOO0Q0;
inherited;
OC0OOOO0Q0:=OQCQOOO0Q0.Items[O00OOOO0Q0];
if(Columns[O00OOOO0Q0].DataType=dtBlob)and VarIsStr(OQ0OOOO0Q0)then begin
{$IFDEF HAVE_COMPRESS}
O0OOOOO0Q0:=TCompressedBlob.Create;
{$ELSE}
O0OOOOO0Q0:=MemData.TBlob.Create;
{$ENDIF}
OCCQOOO0Q0.Add(O0OOOOO0Q0);
O0OOOOO0Q0.AsString:=OQ0OOOO0Q0;
OC0OOOO0Q0.SetObject(O0OOOOO0Q0);
OC0OOOO0Q0.SetNull(IntPtr(O0OOOOO0Q0.FirstPiece)=nil);
end
else begin
OC0OOOO0Q0.SetValue(Unassigned);
DoAddObjectRef(OQ0OOOO0Q0);
OC0OOOO0Q0.SetValue(OQ0OOOO0Q0);
end;
end;
procedure TTDS7Loader.Finish;
begin
inherited;
OC0COOO0Q0.Commit;
FreeAndNil(OC0COOO0Q0);
if not OQOCOOO0Q0 and(OO0COOO0Q0<>nil)then begin
try
OO0COOO0Q0.SQL:='SET IDENTITY_INSERT '+OOOCOOO0Q0+' OFF';
OO0COOO0Q0.O0Q0Q0Q0Q0;
TTDS7Connector(OOCQOOO0Q0.Connector).Protocol.O0COQCQOQ0(OO0COOO0Q0.O0O0Q0Q0Q0,False);
except
end;
end;
FreeAndNil(O0OCOOO0Q0);
FreeAndNil(OQ0COOO0Q0);
FreeAndNil(OO0COOO0Q0);
OCCQOOO0Q0.Free;
Reset;
end;
procedure TTDS7Loader.SetConnection(OQCCOOO0Q0:TCRConnection);
begin
inherited;
OOCQOOO0Q0:=TMSSQLConnection(OQCCOOO0Q0);
end;
procedure TTDS7Loader.FillColumn(O000OOO0Q0:TCRLoaderColumn;OO00OOO0Q0:TFieldDesc);
begin
inherited;
TMSLoaderColumn(O000OOO0Q0).IsWide:=(OO00OOO0Q0.SubDataType and sdtWide)<>0;
end;
initialization
OOOOOOO0Q0:=Unassigned;
FillChar(@OQOOOOO0Q0[0],SizeOf(OQOOOOO0Q0),0);
OQOOOOO0Q0[OCQ0QCCOQ0]:=dtUnknown;
OQOOOOO0Q0[O0C0QCCOQ0]:=dtBlob;
OQOOOOO0Q0[OOC0QCCOQ0]:=dtMemo;
OQOOOOO0Q0[OQC0QCCOQ0]:=dtVarBytes;
OQOOOOO0Q0[OCC0QCCOQ0]:=dtInt64;
OQOOOOO0Q0[O00OQCCOQ0]:=dtString;
OQOOOOO0Q0[OO0OQCCOQ0]:=dtDate;
OQOOOOO0Q0[OQ0OQCCOQ0]:=dtTime;
OQOOOOO0Q0[OOQOQCCOQ0]:=dtDateTime;
OQOOOOO0Q0[O0COQCCOQ0]:=dtDateTime;
OQOOOOO0Q0[OC0QOQCOQ0]:=dtDateTime;
OQOOOOO0Q0[OQOOQCCOQ0]:=dtBoolean;
OQOOOOO0Q0[OCCOQCCOQ0]:=dtFmtBCD;
OQOOOOO0Q0[O00QOQCOQ0]:=dtFmtBCD;
OQOOOOO0Q0[OC0OQCCOQ0]:=dtBytes;
OQOOOOO0Q0[O0OOQCCOQ0]:=dtString;
OQOOOOO0Q0[OOOOQCCOQ0]:=dtUInt8;
OQOOOOO0Q0[OCOOQCCOQ0]:=dtInt16;
OQOOOOO0Q0[O0QOQCCOQ0]:=dtInt32;
OQOOOOO0Q0[OQQOQCCOQ0]:=dtSingle;
OQOOOOO0Q0[OOCOQCCOQ0]:=dtFloat;
OQOOOOO0Q0[OQCOQCCOQ0]:=dtBoolean;
OQOOOOO0Q0[OO0QOQCOQ0]:=dtFloat;
OQOOOOO0Q0[OCQOQCCOQ0]:=dtCurrency;
OQOOOOO0Q0[OQ0QOQCOQ0]:=dtCurrency;
OQOOOOO0Q0[O0OQOQCOQ0]:=dtCurrency;
OQOOOOO0Q0[OC0QCCQ0Q0]:=dtGuid;
OQOOOOO0Q0[O00CCCQ0Q0]:={$IFNDEF FPC}dtSQLTimeStamp{$ELSE}dtDateTime{$ENDIF};
OQOOOOO0Q0[OO0CCCQ0Q0]:={$IFNDEF FPC}dtSQLTimeStampOffset{$ELSE}dtDateTime{$ENDIF};
OQOOOOO0Q0[O0CQCCQ0Q0]:=dtVariant;
OQOOOOO0Q0[O0OQCCQ0Q0]:=dtWideMemo;
OQOOOOO0Q0[OOCQCCQ0Q0]:=dtInt64;
OQOOOOO0Q0[OOOQCCQ0Q0]:=dtVarBytes;
OQOOOOO0Q0[OQOQCCQ0Q0]:=dtString;
OQOOOOO0Q0[OCOQCCQ0Q0]:=dtBytes;
OQOOOOO0Q0[O0QQCCQ0Q0]:=dtString;
OQOOOOO0Q0[OOQQCCQ0Q0]:=dtWideString;
OQOOOOO0Q0[OQQQCCQ0Q0]:=dtWideString;
OQOOOOO0Q0[OCQQCCQ0Q0]:=dtBlob;
OQOOOOO0Q0[OQCQCCQ0Q0]:=dtXML;
OQOOOOO0Q0[OCCQCCQ0Q0]:=dtTable;
FillChar(@OCOOOOO0Q0[dtUnknown],sizeof(OCOOOOO0Q0),0);
OCOOOOO0Q0[dtUnknown]:=OCQ0QCCOQ0;
OCOOOOO0Q0[dtInt8]:=OCC0QCCOQ0;
OCOOOOO0Q0[dtUInt8]:=OCC0QCCOQ0;
OCOOOOO0Q0[dtInt16]:=OCC0QCCOQ0;
OCOOOOO0Q0[dtUInt16]:=OCC0QCCOQ0;
OCOOOOO0Q0[dtWord]:=OCC0QCCOQ0;
OCOOOOO0Q0[dtSmallint]:=OCC0QCCOQ0;
OCOOOOO0Q0[dtInt32]:=OCC0QCCOQ0;
OCOOOOO0Q0[dtInteger]:=OCC0QCCOQ0;
OCOOOOO0Q0[dtInt64]:=OCC0QCCOQ0;
OCOOOOO0Q0[dtLargeint]:=OCC0QCCOQ0;
OCOOOOO0Q0[dtUInt32]:=OCC0QCCOQ0;
OCOOOOO0Q0[dtLongWord]:=OCC0QCCOQ0;
OCOOOOO0Q0[dtUInt64]:=OCC0QCCOQ0;
OCOOOOO0Q0[dtBoolean]:=OQCOQCCOQ0;
OCOOOOO0Q0[dtFloat]:=OO0QOQCOQ0;
OCOOOOO0Q0[dtSingle]:=OO0QOQCOQ0;
OCOOOOO0Q0[dtCurrency]:=OQ0QOQCOQ0;
OCOOOOO0Q0[dtDate]:=OC0QOQCOQ0;
OCOOOOO0Q0[dtTime]:=OC0QOQCOQ0;
OCOOOOO0Q0[dtDateTime]:=OC0QOQCOQ0;
OCOOOOO0Q0[dtVariant]:=OOQQCCQ0Q0;
OCOOOOO0Q0[dtBlob]:=O0C0QCCOQ0;
OCOOOOO0Q0[dtArray]:=OOOQCCQ0Q0;
OCOOOOO0Q0[dtBytes]:=OOOQCCQ0Q0;
OCOOOOO0Q0[dtVarBytes]:=OOOQCCQ0Q0;
OCOOOOO0Q0[dtExtVarBytes]:=OOOQCCQ0Q0;
OCOOOOO0Q0[dtTable]:=OCCQCCQ0Q0;
OCOOOOO0Q0[dtMemo]:=OOC0QCCOQ0;
OCOOOOO0Q0[dtString]:=OQOQCCQ0Q0;
OCOOOOO0Q0[dtExtString]:=OQOQCCQ0Q0;
OCOOOOO0Q0[dtWideString]:=OOQQCCQ0Q0;
OCOOOOO0Q0[dtExtWideString]:=OOQQCCQ0Q0;
OCOOOOO0Q0[dtBCD]:=OO0QOQCOQ0;
OCOOOOO0Q0[dtFMTBCD]:=O00QOQCOQ0;
OCOOOOO0Q0[dtGuid]:=OC0QCCQ0Q0;
OCOOOOO0Q0[dtWideMemo]:=O0OQCCQ0Q0;
OCOOOOO0Q0[dtSQLTimeStamp]:=OC0QOQCOQ0;
OCOOOOO0Q0[dtExtended]:=OO0QOQCOQ0;
OCOOOOO0Q0[dtXML]:=OOQQCCQ0Q0;
Move(OCOOOOO0Q0[0],O0QOOOO0Q0[0],SizeOf(OCOOOOO0Q0));
O0QOOOO0Q0[dtBlob]:=OOOQCCQ0Q0;
O0QOOOO0Q0[dtString]:=OQOQCCQ0Q0;
O0QOOOO0Q0[dtVariant]:=O0CQCCQ0Q0;
O0QOOOO0Q0[dtMemo]:=OQOQCCQ0Q0;
O0QOOOO0Q0[dtExtString]:=OQOQCCQ0Q0;
O0QOOOO0Q0[dtWideString]:=OOQQCCQ0Q0;
O0QOOOO0Q0[dtExtWideString]:=OOQQCCQ0Q0;
O0QOOOO0Q0[dtWideMemo]:=OOQQCCQ0Q0;
O0QOOOO0Q0[dtSQLTimeStamp]:=O00CCCQ0Q0;
O0QOOOO0Q0[dtSQLTimeStampOffset]:=OO0CCCQ0Q0;
FillChar(@OOQOOOO0Q0[dtUnknown],sizeof(OOQOOOO0Q0),0);
OOQOOOO0Q0[dtInt8]:=OOQQOQCOQ0;
OOQOOOO0Q0[dtUInt8]:=OOQQOQCOQ0;
OOQOOOO0Q0[dtBoolean]:=OC0COQCOQ0;
OOQOOOO0Q0[dtInt16]:=OQQQOQCOQ0;
OOQOOOO0Q0[dtUInt16]:=OOQ0OQCOQ0;
OOQOOOO0Q0[dtInt32]:=OCQQOQCOQ0;
OOQOOOO0Q0[dtUInt32]:=O00OOQCOQ0;
OOQOOOO0Q0[dtInt64]:=O0Q0OQCOQ0;
OOQOOOO0Q0[dtUInt64]:=OCQ0OQCOQ0;
OOQOOOO0Q0[dtSingle]:=OQQCOQCOQ0;
OOQOOOO0Q0[dtFloat]:=O0CQOQCOQ0;
OOQOOOO0Q0[dtExtended]:=O0CQOQCOQ0;
OOQOOOO0Q0[dtDate]:=OC00OQCOQ0;
OOQOOOO0Q0[dtTime]:=O0O0OQCOQ0;
OOQOOOO0Q0[dtDateTime]:=OCCQOQCOQ0;
OOQOOOO0Q0[dtCurrency]:=OQCQOQCOQ0;
OOQOOOO0Q0[dtBCD]:=OOCCOQCOQ0;
OOQOOOO0Q0[dtFMTBCD]:=OOCCOQCOQ0;
end.
