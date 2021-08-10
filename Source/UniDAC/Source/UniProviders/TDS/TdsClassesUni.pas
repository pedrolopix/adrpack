//////////////////////////////////////////////////
//  SQL Server Data Access Components
//  Copyright © 1998-2020 Devart. All right reserved.
//  Access in Direct mode
//////////////////////////////////////////////////
{$I Tds.inc}
unit TdsClassesUni;
interface
uses
SysUtils,Classes,Variants,FmtBcd,{$IFNDEF FPC}SqlTimSt,{$ENDIF}
{$IFNDEF NODBACCESS}
DB,DBAccess,
{$ENDIF}
CLRClasses,CRTypes,CRFunctions,CRProps,CRParser,CRVio,
MemUtils,MemData,CRAccess,SyncObjs,
{$IFNDEF UNIDACPRO}
SqlClasses,TdsConsts,TdsTypes,TdsProtocol,TdsPackets;
{$ELSE}
SqlClassesUni,TdsConstsUni,TdsTypesUni,TdsProtocolUni,TdsPacketsUni;
{$ENDIF}
type
{$IFDEF NODBACCESS}
ETDSError=class(ECRError)
{$ELSE}
ETDSError=class(EDAError)
{$ENDIF}
protected
OQ0COO00Q0:Integer;
OC0COO00Q0:Integer;
O0OCOO00Q0:string;
OOOCOO00Q0:string;
OQOCOO00Q0:Byte;
OCOCOO00Q0:Byte;
O0QCOO00Q0:Word;
public
constructor Create(OOQCOO00Q0:integer;const OQQCOO00Q0:string);
procedure Assign(OCQCOO00Q0:ETDSError);virtual;
property TdsErrorCode:Integer read OQ0COO00Q0 write OQ0COO00Q0;
property ErrorSource:Integer read OC0COO00Q0 write OC0COO00Q0;
property ServerName:string read O0OCOO00Q0 write O0OCOO00Q0;
property ProcName:string read OOOCOO00Q0 write OOOCOO00Q0;
property State:Byte read OQOCOO00Q0 write OQOCOO00Q0;
property SeverityClass:Byte read OCOCOO00Q0 write OCOCOO00Q0;
property LineNumber:Word read O0QCOO00Q0 write O0QCOO00Q0;
{$IFNDEF NODBACCESS}
function IsFatalError:Boolean;override;
function IsKeyViolation:Boolean;override;
{$ENDIF}
end;
TTDSConnector=class(TCRConnector)
protected
O0CCOO00Q0:OQOCQCQOQ0;
OOCCOO00Q0:OQCO0OQOQ0;
function OQCCOO00Q0:TCRConnectionClass;virtual;abstract;
function OCCCOO00Q0:OOCQCOQOQ0;virtual;abstract;
function O000OO00Q0:TIPVersion;virtual;abstract;
procedure OO00OO00Q0;virtual;
function OQ00OO00Q0:boolean;virtual;
procedure OC00OO00Q0(O0O0OO00Q0:Integer;const OOO0OO00Q0:string;OQO0OO00Q0:TObject);
procedure OOQ0OO00Q0(const OQQ0OO00Q0:OQO0CCQOQ0;OCQ0OO00Q0:TObject);
procedure OQ0OOO00Q0(const OC0OOO00Q0:OQCCCCQOQ0;O0OOOO00Q0:TObject);
procedure OQOOOO00Q0(const OCOOOO00Q0:array of const);
procedure O0QOOO00Q0(var OOQOOO00Q0:string;var OQQOOO00Q0:integer);
public
constructor Create(O0OQ0O00Q0:TCRConnection);override;
destructor Destroy;override;
procedure Connect;override;
procedure Disconnect;override;
class function CloneException(OOOQ0O00Q0:Exception):Exception;override;
procedure InitConnectionSettings;virtual;abstract;
function MultipleConnectionsSupported:boolean;virtual;
function GetClientVersion:string;override;
function GetClientMajorVersion:integer;override;
property Protocol:OQOCQCQOQ0 read O0CCOO00Q0;
end;
TTDSCommand=class(TSqlCommand)
private
OCOQ0O00Q0:TCRConnection;
O0QQ0O00Q0:TCriticalSection;
procedure OOQQ0O00Q0;
procedure OQQQ0O00Q0(OCQQ0O00Q0:boolean=False);
protected
O0CQ0O00Q0:integer;
OOCQ0O00Q0:boolean;
OQCQ0O00Q0:OOQQ0QQOQ0;
OCCQ0O00Q0:boolean;
O00C0O00Q0:string;
OO0C0O00Q0:boolean;
OQ0C0O00Q0:boolean;
function OC0C0O00Q0(O0OC0O00Q0:TParamDesc):boolean;{$IFDEF USE_INLINE}inline;{$ENDIF}
procedure OOOC0O00Q0(OQOC0O00Q0,OCOC0O00Q0:integer;const O0QC0O00Q0:boolean);
procedure OOQC0O00Q0(OQQC0O00Q0,OCQC0O00Q0:integer;const O0CC0O00Q0:variant);virtual;
function OOCC0O00Q0(OQCC0O00Q0,OCCC0O00Q0:integer):PVariant;
function O0000O00Q0(OO000O00Q0,OQ000O00Q0:integer):TSharedObject;
procedure OC000O00Q0(O0O00O00Q0:integer;const OOO00O00Q0:string;
OQO00O00Q0:TParamDirection;OCO00O00Q0:Word;const O0Q00O00Q0:variant);
procedure OQQ00O00Q0(OCQ00O00Q0,O0C00O00Q0:integer);
procedure DoExecuteException(OCC00O00Q0:TObject;O00O0O00Q0:Exception;var OO0O0O00Q0:boolean);override;
procedure WaitAsynchCompletion;override;
procedure CancelCommand;override;
procedure EndExecute(OOOO0O00Q0:Exception);override;
procedure OCOO0O00Q0;virtual;
procedure O0QO0O00Q0;virtual;abstract;
function OOQO0O00Q0:integer;virtual;
procedure OQQO0O00Q0(OCQO0O00Q0:boolean);virtual;
function O0CO0O00Q0:integer;virtual;abstract;
function OOCO0O00Q0:integer;virtual;abstract;
procedure OQCO0O00Q0;virtual;
function OCCO0O00Q0:Boolean;
procedure O00QCO00Q0(OO0QCO00Q0:boolean;out OQ0QCO00Q0,OC0QCO00Q0,O0OQCO00Q0,OOOQCO00Q0:string;out OQOQCO00Q0:integer);
function OOQQCO00Q0(const OQQQCO00Q0:string):boolean;
function OQCQCO00Q0(const OCCQCO00Q0:string;out O00CCO00Q0:boolean):string;
function GetRowsAffected:NativeInt;override;
procedure SetRowsAffected(O000CO00Q0:NativeInt);override;
public
constructor Create;override;
destructor Destroy;override;
class function GetContextClass:O0CQCOQOQ0;virtual;
function GetProtocol:OQOCQCQOQ0;
procedure SetConnection(OO00CO00Q0:TCRConnection);override;
procedure Execute;override;
procedure Close;override;
function GetPrepared:boolean;override;
procedure Prepare;override;
procedure Unprepare;override;
property CmdContext:OOQQ0QQOQ0 read OQCQ0O00Q0;
property IsQuery:Boolean read OCCO0O00Q0;
end;
TTDSRecordSet=class(TSqlRecordSet)
private
OCO0CO00Q0:TTDSCommand;
procedure O0Q0CO00Q0;
procedure OOQ0CO00Q0(OQQ0CO00Q0:boolean);
function OOC0CO00Q0(OQC0CO00Q0:Boolean):Boolean;
protected
OCC0CO00Q0:boolean;
O00OCO00Q0:boolean;
OO0OCO00Q0:boolean;
OQ0OCO00Q0:array of OQO0QQCOQ0;
procedure OC0OCO00Q0;virtual;
procedure SetCommand(OOOOCO00Q0:TCRCommand);override;
function OQOOCO00Q0(OCOOCO00Q0:TFieldDesc;O0QOCO00Q0,OOQOCO00Q0:IntPtr):boolean;
procedure OQQOCO00Q0;
procedure CreateFieldDescs;override;
procedure InternalOpen(OCCOCO00Q0:Boolean=False);override;
procedure InternalClose;override;
procedure InternalPrepare;override;
procedure InternalUnPrepare;override;
function O0OQQO00Q0(OOOQQO00Q0:TSqlFieldDesc;OQOQQO00Q0:Integer):Integer;virtual;
function OCOQQO00Q0(O0QQQO00Q0:TSqlFieldDesc;OOQQQO00Q0:Integer):Integer;virtual;
procedure OQQQQO00Q0(OCQQQO00Q0:TSqlFieldDesc;O0CQQO00Q0:OCO0QQCOQ0;
OOCQQO00Q0,OQCQQO00Q0:Pointer;OCCQQO00Q0:Integer);virtual;
procedure OQ0CQO00Q0(OC0CQO00Q0:TSqlFieldDesc;O0OCQO00Q0:OCO0QQCOQ0;
OOOCQO00Q0,OQOCQO00Q0:Pointer;OCOCQO00Q0:Integer);virtual;
procedure OQQCQO00Q0(OCQCQO00Q0:TSqlFieldDesc;O0CCQO00Q0:OCO0QQCOQ0;
OOCCQO00Q0,OQCCQO00Q0:Pointer;OCCCQO00Q0:Integer);virtual;
procedure OQ00QO00Q0(OC00QO00Q0:TSqlFieldDesc;O0O0QO00Q0:OCO0QQCOQ0;
OOO0QO00Q0,OQO0QO00Q0:Pointer;OCO0QO00Q0:Integer);virtual;
procedure OQQ0QO00Q0(OCQ0QO00Q0:TSqlFieldDesc;O0C0QO00Q0:IntPtr;OOC0QO00Q0:integer);
procedure OQCOQO00Q0(OCCOQO00Q0:IntPtr;O00QO000Q0:integer);
procedure FetchBlock(O0OQO000Q0:PBlockHeader;OOOQO000Q0:boolean;out OQOQO000Q0:integer);override;
function OQQQO000Q0:boolean;virtual;
function FetchingAccessible(O0CQO000Q0:Boolean):Boolean;override;
function OCCQO000Q0(O00CO000Q0:integer;OO0CO000Q0:boolean):NativeUInt;virtual;
procedure ProcessNoResult(OC0CO000Q0:Boolean);override;
procedure O0OCO000Q0(var OOOCO000Q0:TSqlFieldDesc;OQOCO000Q0:integer);virtual;abstract;
public
constructor Create;override;
destructor Destroy;override;
procedure ExecCommand(OCOCO000Q0:Integer=1;O0QCO000Q0:Integer=0);override;
procedure Reopen;override;
procedure Disconnect;override;
procedure AssignToNextResult(OOQCO000Q0:TSqlRecordSet);override;
function HasNextResult:boolean;override;
function CheckNextResult:boolean;override;
function CanDisconnect:boolean;override;
function RowsReturn:boolean;override;
property NativeRowset:boolean read OCC0CO00Q0;
end;
OQQCO000Q0=class of TTDSRecordSet;
TTDSLoader=class(TCRLoader)
protected
OCQCO000Q0:array of Variant;
O0CCO000Q0:TCRObjectList;
OOCCO000Q0:string;
OQCCO000Q0:Integer;
OCCCO000Q0:Integer;
O000O000Q0:TTDSCommand;
OO00O000Q0:TCRTransaction;
OQ00O000Q0:TTDSRecordSet;
function OC00O000Q0(O0O0O000Q0:TSqlFieldDesc;OOO0O000Q0:TParamDesc):boolean;virtual;abstract;
procedure OQO0O000Q0;virtual;
procedure OCO0O000Q0;virtual;
function IsPutColumnDataAllowed:boolean;override;
procedure OOQ0O000Q0;
procedure OCQ0O000Q0(const O0C0O000Q0:Integer);
function OO0OO000Q0(const OQ0OO000Q0:TParamDesc):string;virtual;
function OC0OO000Q0(const O0OOO000Q0:TParamDesc):Boolean;virtual;
procedure OOOOO000Q0;
public
constructor Create;override;
class function GetColumnClass:TCRLoaderColumnClass;override;
procedure Prepare;override;
procedure Prepare(OCQOO000Q0:integer);overload;override;
procedure DoLoad;override;
procedure PutColumnData(OCOQ0000Q0:integer;O0QQ0000Q0:integer;const OOQQ0000Q0:variant);override;
procedure Finish;override;
end;
implementation
uses
CRNumeric,DAConsts;
var
OQQQ0000Q0:Variant;
constructor ETDSError.Create(OOQCOO00Q0:integer;const OQQCOO00Q0:string);
begin
inherited Create(OOQCOO00Q0,OQQCOO00Q0);
OC0COO00Q0:=1;
OQ0COO00Q0:=0;
end;
procedure ETDSError.Assign(OCQCOO00Q0:ETDSError);
begin
OC0COO00Q0:=OCQCOO00Q0.OC0COO00Q0;
FErrorCode:=OCQCOO00Q0.FErrorCode;
OQ0COO00Q0:=OCQCOO00Q0.OQ0COO00Q0;
Message:=OCQCOO00Q0.Message;
{$IFNDEF NODBACCESS}
Component:=OCQCOO00Q0.Component;
{$ENDIF}
end;
{$IFNDEF NODBACCESS}
function ETDSError.IsFatalError:Boolean;
begin
if FErrorCode<>0 then
Result:=SeverityClass>=OCQQ0QCOQ0
else
Result:=OC0COO00Q0<>0;
end;
function ETDSError.IsKeyViolation:boolean;
begin
Result:=(ErrorCode=2627)
end;
{$ENDIF}
constructor TTDSConnector.Create(O0OQ0O00Q0:TCRConnection);
begin
inherited;
InitConnectionSettings;
O0CCOO00Q0:=OCCCOO00Q0.Create;
end;
destructor TTDSConnector.Destroy;
begin
FreeAndNil(O0CCOO00Q0);
inherited;
end;
procedure TTDSConnector.OC00OO00Q0(O0O0OO00Q0:Integer;const OOO0OO00Q0:string;OQO0OO00Q0:TObject);
var
OCO0OO00Q0:ETDSError;
O0Q0OO00Q0:boolean;
begin
OCO0OO00Q0:=ETDSError.Create(0,OOO0OO00Q0);
{$IFNDEF NODBACCESS}
OCO0OO00Q0.Component:=OQO0OO00Q0;
{$ENDIF}
OCO0OO00Q0.TdsErrorCode:=O0O0OO00Q0;
if O0O0OO00Q0=0 then begin
Assert(OCO0OO00Q0<>nil);
try
if Assigned(Connection.OnInfoMessage)then
Connection.OnInfoMessage(OCO0OO00Q0);
finally
OCO0OO00Q0.Free;
end;
end
else begin
O0Q0OO00Q0:=True;
try
if Assigned(Connection.OnError)then
Connection.DoError(OCO0OO00Q0,O0Q0OO00Q0);
if O0Q0OO00Q0 then
raise OCO0OO00Q0
else
Abort;
finally
if not O0Q0OO00Q0 then
OCO0OO00Q0.Free;
end;
end;
end;
procedure TTDSConnector.OOQ0OO00Q0(const OQQ0OO00Q0:OQO0CCQOQ0;OCQ0OO00Q0:TObject);
var
O0C0OO00Q0:ETDSError;
OOC0OO00Q0:boolean;
OQC0OO00Q0:Byte;
OCC0OO00Q0,O00OOO00Q0:integer;
OO0OOO00Q0:string;
begin
Assert(Length(OQQ0OO00Q0)>0);
O00OOO00Q0:=Length(OQQ0OO00Q0);
O0C0OO00Q0:=ETDSError.Create(OQQ0OO00Q0[0].OCCCCCQOQ0,OQQ0OO00Q0[0].OC00CCQOQ0);
{$IFNDEF NODBACCESS}
O0C0OO00Q0.Component:=OCQ0OO00Q0;
{$ENDIF}
O0C0OO00Q0.ServerName:=OQQ0OO00Q0[0].O0O0CCQOQ0;
O0C0OO00Q0.ProcName:=OQQ0OO00Q0[0].OOO0CCQOQ0;
O0C0OO00Q0.State:=OQQ0OO00Q0[0].OO00CCQOQ0;
O0C0OO00Q0.SeverityClass:=OQQ0OO00Q0[0].OQ00CCQOQ0;
O0C0OO00Q0.LineNumber:=OQQ0OO00Q0[0].O000CCQOQ0;
OQC0OO00Q0:=0;
OO0OOO00Q0:='';
for OCC0OO00Q0:=0 to O00OOO00Q0-1 do begin
if OO0OOO00Q0='' then
OO0OOO00Q0:=OQQ0OO00Q0[OCC0OO00Q0].OC00CCQOQ0
else
OO0OOO00Q0:=OQQ0OO00Q0[OCC0OO00Q0].OC00CCQOQ0+#$D#$A+OO0OOO00Q0;
if OQQ0OO00Q0[OCC0OO00Q0].OQ00CCQOQ0>OQC0OO00Q0 then
OQC0OO00Q0:=OQQ0OO00Q0[OCC0OO00Q0].OQ00CCQOQ0;
end;
O0C0OO00Q0.Message:=OO0OOO00Q0;
if OQC0OO00Q0<=10 then begin
Assert(O0C0OO00Q0<>nil);
try
if Assigned(Connection.OnInfoMessage)then
Connection.OnInfoMessage(O0C0OO00Q0);
finally
O0C0OO00Q0.Free;
end;
end
else begin
OOC0OO00Q0:=True;
try
if Assigned(Connection.OnError)then
Connection.DoError(O0C0OO00Q0,OOC0OO00Q0);
if OOC0OO00Q0 then
raise O0C0OO00Q0
else
Abort;
finally
if not OOC0OO00Q0 then
O0C0OO00Q0.Free;
end;
end;
end;
procedure TTDSConnector.OQ0OOO00Q0(const OC0OOO00Q0:OQCCCCQOQ0;O0OOOO00Q0:TObject);
var
OOOOOO00Q0:ETDSError;
begin
OOOOOO00Q0:=ETDSError.Create(OC0OOO00Q0.OCCCCCQOQ0,OC0OOO00Q0.OC00CCQOQ0);
{$IFNDEF NODBACCESS}
OOOOOO00Q0.Component:=O0OOOO00Q0;
{$ENDIF}
OOOOOO00Q0.ServerName:=OC0OOO00Q0.O0O0CCQOQ0;
OOOOOO00Q0.ProcName:=OC0OOO00Q0.OOO0CCQOQ0;
OOOOOO00Q0.State:=OC0OOO00Q0.OO00CCQOQ0;
OOOOOO00Q0.SeverityClass:=OC0OOO00Q0.OQ00CCQOQ0;
OOOOOO00Q0.LineNumber:=OC0OOO00Q0.O000CCQOQ0;
try
if Assigned(Connection.OnInfoMessage)then
Connection.OnInfoMessage(OOOOOO00Q0);
finally
OOOOOO00Q0.Free;
end;
end;
procedure TTDSConnector.OQOOOO00Q0(const OCOOOO00Q0:array of const);
begin
Assert(Length(OCOOOO00Q0)>=4);
FServerName:=string(OCOOOO00Q0[0].VWideString);
FServerVersion:=string(OCOOOO00Q0[1].VWideString);
FServerMajorVersion:=OCOOOO00Q0[2].VInteger;
FServerMinorVersion:=OCOOOO00Q0[3].VInteger;
end;
procedure TTDSConnector.Connect;
begin
{$IFDEF LOG_PACKETS}
AddToLog(Format('Connecting to %s Instance "%s" on port %d',[Connection.Host,Connection.InstanceName,Connection.Port]));
{$ENDIF}
try
if O0CCOO00Q0.OO0Q0QQOQ0=nil then
OO00OO00Q0;
O0CCOO00Q0.OCO0OQQOQ0(OOCCOO00Q0,OQ00OO00Q0,OC00OO00Q0,OOQ0OO00Q0,OQ0OOO00Q0);
except
on E:ETDSError do
begin
O0CCOO00Q0.O0O0OQQOQ0;
raise;
end;
on E:Exception do
begin
O0CCOO00Q0.O0O0OQQOQ0;
OC00OO00Q0(-1,E.Message,Self);
end;
end;
end;
procedure TTDSConnector.Disconnect;
begin
if FOwner.NativeConnection then
O0CCOO00Q0.O0O0OQQOQ0
else
O0CCOO00Q0.OO0Q0QQOQ0:=nil;
end;
function TTDSConnector.OQ00OO00Q0:boolean;
begin
Result:=False;
end;
function TTDSConnector.MultipleConnectionsSupported:boolean;
begin
Result:=False;
end;
procedure TTDSConnector.OO00OO00Q0;
begin
O0CCOO00Q0.OCCCOQQOQ0(nil,OOCCOO00Q0.OC0QCOQOQ0,OOCCOO00Q0.O0QQCOQOQ0,O000OO00Q0);
O0CCOO00Q0.O00Q0QQOQ0:=OQOOOO00Q0;
end;
class function TTDSConnector.CloneException(OOOQ0O00Q0:Exception):Exception;
begin
if OOOQ0O00Q0 is ETDSError then begin
Result:=ETDSError.Create(ETDSError(OOOQ0O00Q0).ErrorSource,ETDSError(OOOQ0O00Q0).Message);
ETDSError(Result).Assign(ETDSError(OOOQ0O00Q0));
end
else
Result:=Exception.Create(OOOQ0O00Q0.Message);
end;
procedure TTDSConnector.O0QOOO00Q0(var OOQOOO00Q0:string;var OQQOOO00Q0:integer);
type
OCCOOO00Q0=(OCQOOO00Q0,O0COOO00Q0,OOCOOO00Q0,OQCOOO00Q0);
var
O00Q0O00Q0:TParser;
OO0Q0O00Q0:integer;
OQ0Q0O00Q0:string;
OC0Q0O00Q0:OCCOOO00Q0;
begin
O00Q0O00Q0:=TParser.Create(OOQOOO00Q0);
try
O00Q0O00Q0.OmitBlank:=True;
O00Q0O00Q0.OmitComment:=True;
O00Q0O00Q0.QuotedString:=True;
OC0Q0O00Q0:=OCQOOO00Q0;
repeat
OO0Q0O00Q0:=O00Q0O00Q0.GetNext(OQ0Q0O00Q0);
case OC0Q0O00Q0 of
OCQOOO00Q0:begin
if UpperCase(OQ0Q0O00Q0)='TCP' then
OC0Q0O00Q0:=O0COOO00Q0
else
if OO0Q0O00Q0=lcIdent then begin
OC0Q0O00Q0:=OOCOOO00Q0;
OOQOOO00Q0:=OQ0Q0O00Q0;
end
else
Break;
end;
O0COOO00Q0:begin
if OO0Q0O00Q0=lxColon then begin
OC0Q0O00Q0:=OOCOOO00Q0;
OOQOOO00Q0:='';
end
else
Break;
end;
OOCOOO00Q0:begin
if OO0Q0O00Q0=lxComma then
OC0Q0O00Q0:=OQCOOO00Q0
else
OOQOOO00Q0:=OOQOOO00Q0+OQ0Q0O00Q0;
end;
OQCOOO00Q0:begin
if OO0Q0O00Q0=lcNumber then
OQQOOO00Q0:=StrToInt(OQ0Q0O00Q0);
end;
end;
until OO0Q0O00Q0=lcEnd;
finally
O00Q0O00Q0.Free;
end;
end;
function TTDSConnector.GetClientVersion:string;
var
OQOQ0O00Q0:word;
begin
OQOQ0O00Q0:=O0CCOO00Q0.OOOOOQQOQ0;
Result:=IntToStr(OQOQ0O00Q0 shr 8)+'.'+IntToStr(OQOQ0O00Q0 and$0F);
end;
function TTDSConnector.GetClientMajorVersion:integer;
begin
Result:=O0CCOO00Q0.OOOOOQQOQ0 shr 8;
end;
constructor TTDSCommand.Create;
begin
inherited Create;
O0QQ0O00Q0:=TCriticalSection.Create;
OQCQ0O00Q0:=GetContextClass.Create(nil);
end;
destructor TTDSCommand.Destroy;
begin
FreeAndNil(FExecutor);
Unprepare;
inherited;
FreeAndNil(OQCQ0O00Q0);
FreeAndNil(O0QQ0O00Q0);
end;
function TTDSCommand.OC0C0O00Q0(O0OC0O00Q0:TParamDesc):boolean;
begin
Result:=(O0OC0O00Q0.GetDataType in[dtBlob,dtMemo,dtWideMemo])and
(O0OC0O00Q0.GetParamType in[pdResult,pdOutput,pdInputOutput]);
end;
procedure TTDSCommand.OOOC0O00Q0(OQOC0O00Q0,OCOC0O00Q0:integer;const O0QC0O00Q0:boolean);
begin
Params[OQOC0O00Q0].SetNull(O0QC0O00Q0);
Params[OQOC0O00Q0].ItemNull[OCOC0O00Q0]:=O0QC0O00Q0;
end;
procedure TTDSCommand.OOQC0O00Q0(OQQC0O00Q0,OCQC0O00Q0:integer;const O0CC0O00Q0:variant);
begin
if(OQQC0O00Q0>=0)and(OQQC0O00Q0<Params.Count)then
Params[OQQC0O00Q0].ItemValue[OCQC0O00Q0]:=O0CC0O00Q0;
end;
function TTDSCommand.OOCC0O00Q0(OQCC0O00Q0,OCCC0O00Q0:integer):PVariant;
begin
if Params[OQCC0O00Q0].ItemNull[OCCC0O00Q0]then
Result:=@OQQQ0000Q0
else
Result:=Params[OQCC0O00Q0].GetItemPtr(OCCC0O00Q0);
end;
function TTDSCommand.O0000O00Q0(OO000O00Q0,OQ000O00Q0:integer):TSharedObject;
begin
Result:=Params[OO000O00Q0].GetObject;
end;
procedure TTDSCommand.OC000O00Q0(O0O00O00Q0:integer;const OOO00O00Q0:string;
OQO00O00Q0:TParamDirection;OCO00O00Q0:Word;const O0Q00O00Q0:variant);
var
OOQ00O00Q0:TParamDesc;
begin
OOQ00O00Q0:=GetParamDescClass.Create;
OOQ00O00Q0.SetName(OOO00O00Q0);
OOQ00O00Q0.SetParamType(OQO00O00Q0);
OOQ00O00Q0.SetDataType(OCO00O00Q0);
OOQ00O00Q0.SetValue(O0Q00O00Q0);
Params.Insert(O0O00O00Q0,OOQ00O00Q0);
end;
procedure TTDSCommand.OQQ00O00Q0(OCQ00O00Q0,O0C00O00Q0:integer);
var
OOC00O00Q0:integer;
begin
for OOC00O00Q0:=0 to O0C00O00Q0-1 do
Params.Delete(OCQ00O00Q0);
end;
procedure TTDSCommand.DoExecuteException(OCC00O00Q0:TObject;O00O0O00Q0:Exception;var OO0O0O00Q0:boolean);
begin
if(O00O0O00Q0 is ETDSError)then
FConnection.DoError(ETDSError(O00O0O00Q0),OO0O0O00Q0);
end;
procedure TTDSCommand.WaitAsynchCompletion;
begin
OQCQ0O00Q0.OOQ00OQOQ0.O0O000COQ0;
while not FExecutor.Terminated and not OQCQ0O00Q0.O00O0OQOQ0 do
OQCQ0O00Q0.OOQ00OQOQ0.OQO000COQ0;
if not FExecutor.Terminated then
OQCQ0O00Q0.OCO00OQOQ0;
end;
procedure TTDSCommand.OOQQ0O00Q0;
begin
O0QQ0O00Q0.Enter;
try
if FCursorState=csExecuted then
Exit;
if OCOQ0O00Q0<>nil then
Exit;
if GetProtocol.OQOQ0QQOQ0 then
Exit;
if not TTDSConnector(FConnection.GetConnector).MultipleConnectionsSupported then begin
GetProtocol.O0OQ0QQOQ0.O0QCOCQOQ0;
if GetProtocol.OQOQ0QQOQ0 then
Exit
else
raise Exception.Create(SObjectWasOpen);
end;
if FConnection.GetInternalTransaction.GetInTransaction then
raise Exception.Create(SCannotCreateNewConnectionInTransaction);
OCOQ0O00Q0:=FConnection;
FConnection:=nil;
if Assigned(OCOQ0O00Q0.GetPooledConnection)then
FConnection:=OCOQ0O00Q0.GetPooledConnection
else begin
FConnection:=TTDSConnector(OCOQ0O00Q0.GetConnector).OQCCOO00Q0.Create;
FConnection.Assign(OCOQ0O00Q0);
end;
FConnection.Connect('');
FConnection.Additional:=True;
inherited SetConnection(FConnection);
finally
O0QQ0O00Q0.Leave;
end;
end;
procedure TTDSCommand.OQQQ0O00Q0(OCQQ0O00Q0:boolean=False);
begin
O0QQ0O00Q0.Enter;
try
if OCOQ0O00Q0=nil then
Exit;
if FConnection<>nil then begin
FConnection.Additional:=True;
{$IFNDEF NODBACCESS}
if Assigned(OCOQ0O00Q0.GetPooledConnection)then begin
FConnection.IsValid:=not OCQQ0O00Q0;
if FConnection.Pool<>nil then
FConnection.ReturnToPool
else
FConnection.Free;
end
else
{$ENDIF}
begin
FConnection.Disconnect;
FConnection.Free;
end;
end;
FConnection:=OCOQ0O00Q0;
inherited SetConnection(OCOQ0O00Q0);
OCOQ0O00Q0:=nil;
finally
O0QQ0O00Q0.Leave;
end;
end;
procedure TTDSCommand.SetConnection(OO00CO00Q0:TCRConnection);
begin
if FConnection<>OO00CO00Q0 then
OQQQ0O00Q0;
inherited;
end;
class function TTDSCommand.GetContextClass:O0CQCOQOQ0;
begin
Result:=OOQQ0QQOQ0;
end;
function TTDSCommand.GetProtocol:OQOCQCQOQ0;
begin
if(FConnection<>nil)and(FConnection.GetConnector<>nil)then
Result:=TTDSConnector(FConnection.GetConnector).Protocol
else
Result:=nil;
end;
procedure TTDSCommand.Execute;
var
OQ00CO00Q0:OQOCQCQOQ0;
OC00CO00Q0:OQOCQCQOQ0;
begin
if(FCursorState<>csInactive)and(FCursorState<>csPrepared)then
Exit;
OQ00CO00Q0:=GetProtocol;
OQ00CO00Q0.OOO0OQQOQ0;
try
OOQQ0O00Q0;
OC00CO00Q0:=GetProtocol;
if(OC00CO00Q0=nil)or not OC00CO00Q0.OQOQ0QQOQ0 then
raise Exception.Create(SConnectionIsBusy);
OC00CO00Q0.OOO0OQQOQ0;
try
OQ00CO00Q0.OQO0OQQOQ0;
OQ00CO00Q0:=nil;
OQCQ0O00Q0.OOC00OQOQ0:=OC00CO00Q0;
FCanReadParams:=False;
FExecuting:=True;
FWaitForBreak:=False;
SetCursorState(csExecuting);
try
if not OCCQ0O00Q0 then
OCOO0O00Q0;
OO0C0O00Q0:=OOQQCO00Q0(FSQL);
OQCO0O00Q0;
O0QO0O00Q0;
{$IFDEF AUTOTEST}
if not OQ0C0O00Q0 then
Inc(__ServerExecuteCount);
{$ENDIF}
except
on E:Exception do begin
EndExecute(E);
raise;
end;
end;
finally
OC00CO00Q0.OQO0OQQOQ0;
end;
finally
if OQ00CO00Q0<>nil then
OQ00CO00Q0.OQO0OQQOQ0;
end;
if FNonBlocking and not FRequestResultSet then
CreateExecutor
else
EndExecute(nil);
end;
procedure TTDSCommand.Close;
begin
OQCQ0O00Q0.OCQ0QQQOQ0;
end;
procedure TTDSCommand.CancelCommand;
begin
if(OQCQ0O00Q0.OOC00OQOQ0<>nil)and OQCQ0O00Q0.OOC00OQOQ0.OQOOOQQOQ0 then
OQCQ0O00Q0.OOC0QQQOQ0;
end;
procedure TTDSCommand.OQCO0O00Q0;
begin
OQCQ0O00Q0.OOQO0OQOQ0:=TTDSConnector(FConnection.GetConnector).MultipleConnectionsSupported;
end;
function TTDSCommand.OCCO0O00Q0:Boolean;
begin
Result:=(OQCQ0O00Q0.OQ0O0OQOQ0 or OQCQ0O00Q0.OC0O0OQOQ0)
and(OQCQ0O00Q0.OO00QQQOQ0<>nil);
end;
function TTDSCommand.OOQO0O00Q0:integer;
begin
Result:=-1;
end;
procedure TTDSCommand.OQQO0O00Q0(OCQO0O00Q0:boolean);
begin
end;
procedure TTDSCommand.Prepare;
var
O0O0CO00Q0:OQOCQCQOQ0;
OOO0CO00Q0:OQOCQCQOQ0;
begin
if OCCQ0O00Q0 then
Exit;
O0O0CO00Q0:=GetProtocol;
O0O0CO00Q0.OOO0OQQOQ0;
try
OOQQ0O00Q0;
OOO0CO00Q0:=GetProtocol;
if(OOO0CO00Q0=nil)or not OOO0CO00Q0.OQOQ0QQOQ0 then
raise Exception.Create(SConnectionIsBusy);
OOO0CO00Q0.OOO0OQQOQ0;
try
O0O0CO00Q0.OQO0OQQOQ0;
O0O0CO00Q0:=nil;
OQCQ0O00Q0.OOC00OQOQ0:=OOO0CO00Q0;
OCOO0O00Q0;
{$IFDEF AUTOTEST}
Inc(__ServerPrepareCount);
{$ENDIF}
if FUseDescribeParams then
OQQO0O00Q0(True);
inherited;
OO0C0O00Q0:=OOQQCO00Q0(FSQL);
if not OO0C0O00Q0 then begin
O0CQ0O00Q0:=OOQO0O00Q0;
OQCO0O00Q0;
OQCQ0O00Q0.OCQC0OQOQ0(O0CO0O00Q0,O0CQ0O00Q0);
end;
finally
OOO0CO00Q0.OQO0OQQOQ0;
end;
finally
if O0O0CO00Q0<>nil then
O0O0CO00Q0.OQO0OQQOQ0;
end;
OCCQ0O00Q0:=True;
end;
procedure TTDSCommand.Unprepare;
var
OQO0CO00Q0:OQOCQCQOQ0;
begin
inherited;
if not OCCQ0O00Q0 then
Exit;
try
OQO0CO00Q0:=GetProtocol;
OQO0CO00Q0.OOO0OQQOQ0;
try
OQCQ0O00Q0.O0Q00OQOQ0;
OQCQ0O00Q0.OCQ0QQQOQ0;
OCCQ0O00Q0:=False;
if OQCQ0O00Q0.OOC00OQOQ0.OQOQ0QQOQ0 and not OO0C0O00Q0 then begin
OQCO0O00Q0;
OQCQ0O00Q0.OCQC0OQOQ0(OOCO0O00Q0,O0CQ0O00Q0);
end;
finally
OQO0CO00Q0.OQO0OQQOQ0;
end;
finally
OQQQ0O00Q0;
end;
end;
procedure TTDSCommand.EndExecute(OOOO0O00Q0:Exception);
var
OQOO0O00Q0:OQOCQCQOQ0;
begin
FCanReadParams:=True;
if IsQuery and FRequestResultSet then
FCursorState:=csExecuted
else
if OCCQ0O00Q0 then
FCursorState:=csPrepared
else
FCursorState:=csInactive;
OQOO0O00Q0:=GetProtocol;
if not IsQuery or not FRequestResultSet then begin
OQOO0O00Q0.OOO0OQQOQ0;
try
OQCQ0O00Q0.O0Q00OQOQ0;
finally
OQOO0O00Q0.OQO0OQQOQ0;
end;
if not OCCQ0O00Q0 then
OQQQ0O00Q0;
end
else if OOOO0O00Q0<>nil then begin
OQOO0O00Q0.OOO0OQQOQ0;
try
OQCQ0O00Q0.O0C0QQQOQ0;
finally
OQOO0O00Q0.OQO0OQQOQ0;
end;
if not OCCQ0O00Q0 then
OQQQ0O00Q0;
end;
inherited;
end;
procedure TTDSCommand.O00QCO00Q0(OO0QCO00Q0:boolean;out OQ0QCO00Q0,OC0QCO00Q0,O0OQCO00Q0,OOOQCO00Q0:string;out OQOQCO00Q0:integer);
var
OCOQCO00Q0:integer;
O0QQCO00Q0:TSQLObjectInfo;
begin
SQLInfo.SplitObjectName(O00C0O00Q0,O0QQCO00Q0);
OQ0QCO00Q0:=O0QQCO00Q0.Catalog;
O0OQCO00Q0:=O0QQCO00Q0.Schema;
OOOQCO00Q0:=O0QQCO00Q0.Name;
O0OQCO00Q0:=SQLInfo.NormalizeName(O0OQCO00Q0,False,True);
OOOQCO00Q0:=SQLInfo.NormalizeName(OOOQCO00Q0,False,True);
OCOQCO00Q0:=Pos(';',OOOQCO00Q0);
if OCOQCO00Q0>0 then begin
OQOQCO00Q0:=StrToInt(Copy(OOOQCO00Q0,OCOQCO00Q0+1,Length(OOOQCO00Q0)));
OOOQCO00Q0:=Copy(OOOQCO00Q0,1,OCOQCO00Q0-1);
end
else
OQOQCO00Q0:=1;
if OQ0QCO00Q0<>'' then
OC0QCO00Q0:=SQLInfo.NormalizeName(OQ0QCO00Q0,False,True)
else
if not OO0QCO00Q0 then
OC0QCO00Q0:=FConnection.Database
else
OC0QCO00Q0:='master';
end;
function TTDSCommand.OOQQCO00Q0(const OQQQCO00Q0:string):boolean;
var
OCQQCO00Q0:TSQLParser;
O0CQCO00Q0:integer;
OOCQCO00Q0:boolean;
begin
Result:=False;
OCQQCO00Q0:=GetParserClass.Create(OQQQCO00Q0);
try
OCQQCO00Q0.OmitBlank:=True;
OCQQCO00Q0.OmitComment:=True;
OCQQCO00Q0.QuotedString:=True;
OOCQCO00Q0:=True;
repeat
O0CQCO00Q0:=OCQQCO00Q0.GetNextToken;
case O0CQCO00Q0 of
lxCALL,lxEXEC,lxEXECUTE:begin
Result:=True;
Break;
end;
lxINSERT,lxUPDATE,lxSELECT,lxDELETE,lxCREATE,lxDECLARE:begin
Result:=False;
Break;
end;
lcIdent,lxQuestion:
if OOCQCO00Q0 then begin
O0CQCO00Q0:=OCQQCO00Q0.GetNextToken;
if O0CQCO00Q0 in[lxQuestion,lxEqual]then
Result:=True;
Break;
end;
end;
OOCQCO00Q0:=False;
until O0CQCO00Q0=lcEnd;
finally
OCQQCO00Q0.Free;
end;
end;
function TTDSCommand.OQCQCO00Q0(const OCCQCO00Q0:string;out O00CCO00Q0:boolean):string;
type
OQOCCO00Q0=(OO0CCO00Q0,OQ0CCO00Q0,OC0CCO00Q0,O0OCCO00Q0,OOOCCO00Q0);
var
OCOCCO00Q0:StringBuilder;
O0QCCO00Q0:TSQLParser;
OOQCCO00Q0:integer;
OQQCCO00Q0,OCQCCO00Q0:string;
O0CCCO00Q0:OQOCCO00Q0;
OOCCCO00Q0:boolean;
begin
Result:='';
O00CCO00Q0:=True;
OOCCCO00Q0:=False;
OCOCCO00Q0:=StringBuilder.Create(Length(OCCQCO00Q0)+Length(OCCQCO00Q0)div 2);
try
if(Length(OCCQCO00Q0)>1)and(OCCQCO00Q0[1]='{')and(OCCQCO00Q0[Length(OCCQCO00Q0)]='}')then begin
OQQCCO00Q0:=Copy(OCCQCO00Q0,2,Length(OCCQCO00Q0)-2);
O0QCCO00Q0:=GetParserClass.Create(OQQCCO00Q0);
try
O0QCCO00Q0.OmitBlank:=False;
O0QCCO00Q0.OmitComment:=True;
O0QCCO00Q0.QuotedString:=True;
O0CCCO00Q0:=OO0CCO00Q0;
while True do begin
OOQCCO00Q0:=O0QCCO00Q0.GetNext(OCQCCO00Q0);
if OOQCCO00Q0=lcEnd then
Break;
case O0CCCO00Q0 of
OO0CCO00Q0:
if OOQCCO00Q0=lxCALL then
O0CCCO00Q0:=OQ0CCO00Q0
else if OOQCCO00Q0=lxEqual then begin
Assert(Length(OQCQ0O00Q0.OC00QQQOQ0)>0,'FCmdContext.ParamRefs are empty');
OQCQ0O00Q0.OC00QQQOQ0[0].OCQQQCQOQ0:=pdResult;
end;
OQ0CCO00Q0:
case OOQCCO00Q0 of
lcIdent,lxLeftSqBracket,lxRightSqBracket,lxPoint:
Result:=Result+OCQCCO00Q0;
lxSemicolon:begin
Result:=Result+OCQCCO00Q0;
O0CCCO00Q0:=OC0CCO00Q0;
end;
lcBlank:
if Result='' then
Continue
else
O0CCCO00Q0:=OOOCCO00Q0;
else
if Result<>'' then begin
case OOQCCO00Q0 of
lxQuestion,lxLeftBracket:
O0CCCO00Q0:=OOOCCO00Q0;
else
O00CCO00Q0:=False;
Break;
end;
end
else
raise Exception.CreateFmt('Expected ProcName, "%s" instead',[OCQCCO00Q0]);
end;
OC0CCO00Q0:
if OOQCCO00Q0=lcNumber then begin
Result:=Result+OCQCCO00Q0;
O0CCCO00Q0:=OOOCCO00Q0;
end
else
raise Exception.CreateFmt('Expected OverloadNo, "%s" instead',[OCQCCO00Q0]);
OOOCCO00Q0:begin
case OOQCCO00Q0 of
lxQuestion,lxComma,lxLeftBracket,lxRightBracket,lxSemicolon,lcBlank:
Continue;
lxAt:begin
OOQCCO00Q0:=O0QCCO00Q0.GetNext(OCQCCO00Q0);
if(OOQCCO00Q0=lcIdent)or(OOQCCO00Q0=lcNumber)or(OOQCCO00Q0>=lxSQLFirst)then
Continue
else begin
O00CCO00Q0:=False;
Break;
end;
end;
else
O00CCO00Q0:=False;
Break;
end;
end;
end;
end;
finally
O0QCCO00Q0.Free;
end;
end
else begin
O0QCCO00Q0:=GetParserClass.Create(OCCQCO00Q0);
try
O0QCCO00Q0.OmitBlank:=False;
O0QCCO00Q0.OmitComment:=True;
O0QCCO00Q0.QuotedString:=True;
O0CCCO00Q0:=OO0CCO00Q0;
while True do begin
OOQCCO00Q0:=O0QCCO00Q0.GetNext(OCQCCO00Q0);
if OOQCCO00Q0=lcEnd then
Break;
case O0CCCO00Q0 of
OO0CCO00Q0:
case OOQCCO00Q0 of
lcBlank:
Continue;
lxEXEC,lxEXECUTE:
O0CCCO00Q0:=OQ0CCO00Q0;
lxQuestion:
if Result='' then
O0CCCO00Q0:=O0OCCO00Q0
else
Break;
lcIdent,lxLeftSqBracket,lxRightSqBracket,lxPoint:
Result:=Result+OCQCCO00Q0;
lxSemicolon:begin
Result:=Result+OCQCCO00Q0;
O0CCCO00Q0:=OC0CCO00Q0;
end;
else
if Result<>'' then begin
case OOQCCO00Q0 of
lxQuestion,lxLeftBracket:
O0CCCO00Q0:=OOOCCO00Q0;
else
O00CCO00Q0:=False;
Break;
end;
end
else
raise Exception.CreateFmt('Expected ProcName, "%s" instead',[OCQCCO00Q0]);
end;
OQ0CCO00Q0:
case OOQCCO00Q0 of
lxQuestion,lxAt:begin
if Result='' then
O0CCCO00Q0:=O0OCCO00Q0
else
O0CCCO00Q0:=OOOCCO00Q0;
OOCCCO00Q0:=OOQCCO00Q0=lxAt;
end;
lcIdent,lxLeftSqBracket,lxRightSqBracket,lxPoint:
Result:=Result+OCQCCO00Q0;
lxSemicolon:begin
Result:=Result+OCQCCO00Q0;
O0CCCO00Q0:=OC0CCO00Q0;
end;
lcBlank:
if Result='' then
Continue
else
O0CCCO00Q0:=OOOCCO00Q0;
else
if Result<>'' then begin
O00CCO00Q0:=False;
Break;
end
else
raise Exception.CreateFmt('Expected ProcName, "%s" instead',[OCQCCO00Q0]);
end;
OC0CCO00Q0:
if OOQCCO00Q0=lcNumber then begin
Result:=Result+OCQCCO00Q0;
O0CCCO00Q0:=OOOCCO00Q0;
end
else
raise Exception.CreateFmt('Expected OverloadNo, "%s" instead',[OCQCCO00Q0]);
O0OCCO00Q0:
if OOQCCO00Q0=lxEqual then begin
O0CCCO00Q0:=OQ0CCO00Q0;
Assert(Length(OQCQ0O00Q0.OC00QQQOQ0)>0,'FCmdContext.ParamRefs are empty');
OQCQ0O00Q0.OC00QQQOQ0[0].OCQQQCQOQ0:=pdResult;
end
else if OOCCCO00Q0 then begin
OOCCCO00Q0:=False;
Continue;
end;
OOOCCO00Q0:begin
case OOQCCO00Q0 of
lxQuestion,lxComma,lxLeftBracket,lxRightBracket,lxSemicolon,lcBlank:
Continue;
lxOUT,lxOUTPUT:
Continue;
lxAt:
OOCCCO00Q0:=True;
else
if OOCCCO00Q0 then begin
OOCCCO00Q0:=False;
Continue;
end;
O00CCO00Q0:=False;
Break;
end;
end;
end;
end;
finally
O0QCCO00Q0.Free;
end;
end;
finally
OCOCCO00Q0.Free;
end;
end;
function TTDSCommand.GetPrepared:boolean;
begin
Result:=OCCQ0O00Q0;
end;
procedure TTDSCommand.OCOO0O00Q0;
begin
end;
function TTDSCommand.GetRowsAffected:NativeInt;
begin
Result:=OQCQ0O00Q0.OO0O0OQOQ0;
end;
procedure TTDSCommand.SetRowsAffected(O000CO00Q0:NativeInt);
begin
OQCQ0O00Q0.OO0O0OQOQ0:=O000CO00Q0;
end;
constructor TTDSRecordSet.Create;
begin
inherited;
OCC0CO00Q0:=True;
FFetchAll:=True;
end;
destructor TTDSRecordSet.Destroy;
begin
inherited;
end;
procedure TTDSRecordSet.AssignToNextResult(OOQCO000Q0:TSqlRecordSet);
begin
raise Exception.Create('Not implemented yet');
end;
procedure TTDSRecordSet.OC0OCO00Q0;
begin
end;
procedure TTDSRecordSet.SetCommand(OOOOCO00Q0:TCRCommand);
begin
inherited;
OCO0CO00Q0:=TTDSCommand(OOOOCO00Q0);
end;
function TTDSRecordSet.CanDisconnect:boolean;
begin
Result:=inherited CanDisconnect
and not OCO0CO00Q0.OQCQ0O00Q0.OOOO0OQOQ0;
end;
function TTDSRecordSet.RowsReturn:Boolean;
begin
if OCO0CO00Q0.CommandType<>ctUnknown then
Result:=inherited RowsReturn
else
Result:=OCO0CO00Q0.IsQuery;
end;
function TTDSRecordSet.OQOOCO00Q0(OCOOCO00Q0:TFieldDesc;O0QOCO00Q0,OOQOCO00Q0:IntPtr):boolean;
begin
if OCOOCO00Q0.IsBlob then
Result:=GetBlob(OCOOCO00Q0,OOQOCO00Q0).CanRollback
else
Result:=CompareFields(O0QOCO00Q0,OOQOCO00Q0,OCOOCO00Q0,[coOrdinalCompare],False)<>0;
end;
function TTDSRecordSet.HasNextResult:boolean;
begin
Result:=OCO0CO00Q0.OQCQ0O00Q0.OOOO0OQOQ0;
end;
function TTDSRecordSet.CheckNextResult:boolean;
begin
OCO0CO00Q0.OQCQ0O00Q0.OCQ0QQQOQ0;
OCO0CO00Q0.OQCQ0O00Q0.OCO00OQOQ0;
Result:=OCO0CO00Q0.IsQuery and(OCO0CO00Q0.OQCQ0O00Q0.OO00QQQOQ0<>nil);
if Result then
OCO0CO00Q0.SetCursorState(csExecuted);
end;
procedure TTDSRecordSet.Disconnect;
begin
O0Q0CO00Q0;
inherited;
if OCO0CO00Q0.GetCursorState in[csFetching,csFetchingAll]then
OCO0CO00Q0.SetCursorState(csFetched);
end;
procedure TTDSRecordSet.Reopen;
begin
O0Q0CO00Q0;
O00OCO00Q0:=False;
inherited;
end;
procedure TTDSRecordSet.ExecCommand(OCOCO000Q0:Integer=1;O0QCO000Q0:Integer=0);
begin
if not OCC0CO00Q0 then
Exit;
try
if not Prepared and not OCO0CO00Q0.IsQuery then
OC0OCO00Q0;
inherited;
if OCO0CO00Q0.IsQuery then
OCO0CO00Q0.CommandType:=ctCursor
else
OCO0CO00Q0.CommandType:=ctStatement;
finally
if OCO0CO00Q0.CommandType<>ctCursor then
OCO0CO00Q0.SetCursorState(csInactive);
end;
end;
procedure TTDSRecordSet.ProcessNoResult(OC0CO000Q0:Boolean);
begin
if not OCO0CO00Q0.OQCQ0O00Q0.O0OO0OQOQ0 or OCO0CO00Q0.OQCQ0O00Q0.OOOO0OQOQ0 then begin
OCO0CO00Q0.FCanReadParams:=True;
if Assigned(OCO0CO00Q0.ReadParams)then
OCO0CO00Q0.ReadParams;
OCO0CO00Q0.OQCQ0O00Q0.OCQ0QQQOQ0;
OCO0CO00Q0.SetCursorState(csFetched);
end;
end;
function TTDSRecordSet.OQQQO000Q0:boolean;
begin
Result:=False;
end;
function TTDSRecordSet.FetchingAccessible(O0CQO000Q0:Boolean):Boolean;
var
OOCQO000Q0:TSqlFieldDesc;
OQCQO000Q0:integer;
begin
if not O00OCO00Q0 then begin
O00OCO00Q0:=True;
OO0OCO00Q0:=False;
AllocFetchBuffer;
BlockMan.DefaultItemCount:=FFetchRows;
FLastFetchBack:=False;
if IsServerCursor then
FNoCountData:=True;
if IsDynamicCursor then begin
FRecordCount:=-1;
FRowsFetched:=-1;
end
else
if IsStaticCursor then begin
FRecordCount:=OCO0CO00Q0.OQCQ0O00Q0.OO0O0OQOQ0;
FFetchFromBookmark:=True;
end;
FBookmarkValue:=Integer(DBBMK_FIRST);
FBookmarkSize:=sizeof(FBookmarkValue);
for OQCQO000Q0:=0 to FFields.Count-1 do begin
OOCQO000Q0:=TSqlFieldDesc(FFields[OQCQO000Q0]);
if OOCQO000Q0.IsTimestamp and(OOCQO000Q0.TableInfo<>nil)then
TSqlTableInfo(OOCQO000Q0.TableInfo).MaxTimestamp:=0;
end;
end;
begin
SetLength(OQ0OCO00Q0,1);
SetLength(OQ0OCO00Q0[0],Length(OCO0CO00Q0.OQCQ0O00Q0.OO00QQQOQ0));
end;
if OQQQO000Q0 then
Result:=False
else
Result:=OCCQO000Q0(FFetchRows,O0CQO000Q0)>0;
end;
function TTDSRecordSet.OCCQO000Q0(O00CO000Q0:integer;OO0CO000Q0:boolean):NativeUInt;
begin
try
if(OCO0CO00Q0.GetProtocol<>nil)and OCO0CO00Q0.OQCQ0O00Q0.O0OC0OQOQ0(OQ0OCO00Q0[0])then
Result:=O00CO000Q0
else
Result:=0;
if Result=0 then
ProcessNoResult(OO0CO000Q0);
except
on E:Exception do begin
ProcessFetchedException(E);
raise;
end;
end;
end;
procedure TTDSRecordSet.OQCOQO00Q0(OCCOQO00Q0:IntPtr;O00QO000Q0:integer);
var
OO0QO000Q0:TSqlFieldDesc;
OQ0QO000Q0:integer;
begin
for OQ0QO000Q0:=0 to FFields.Count-1 do begin
OO0QO000Q0:=TSqlFieldDesc(FFields[OQ0QO000Q0]);
if(OO0QO000Q0.FieldDescKind<>fdkData)or(OO0QO000Q0.ActualFieldNo=-1)then
Continue;
OQQ0QO00Q0(OO0QO000Q0,OCCOQO00Q0,O00QO000Q0);
end;
end;
procedure TTDSRecordSet.FetchBlock(O0OQO000Q0:PBlockHeader;OOOQO000Q0:boolean;out OQOQO000Q0:integer);
var
OCOQO000Q0:IntPtr;
O0QQO000Q0:integer;
OOQQO000Q0:integer;
begin
OQOQO000Q0:=0;
try
OCOQO000Q0:=PtrOffset(O0OQO000Q0,SizeOf(TBlockHeader)+SizeOf(TItemHeader));
O0QQO000Q0:=0;
for OOQQO000Q0:=0 to FFetchRows-1 do begin
if OOQQO000Q0>0 then
OCO0CO00Q0.OQCQ0O00Q0.O0OC0OQOQ0(OQ0OCO00Q0[O0QQO000Q0]);
OQCOQO00Q0(OCOQO000Q0,O0QQO000Q0);
Inc(OQOQO000Q0);
if not OCO0CO00Q0.OQCQ0O00Q0.O0OO0OQOQ0 or OCO0CO00Q0.OQCQ0O00Q0.OOOO0OQOQ0 then begin
if not IsServerCursor then begin
begin
ProcessNoResult(OOOQO000Q0);
OOQ0CO00Q0(True);
end;
OCO0CO00Q0.SetCursorState(csFetched);
end;
Exit;
end;
OCOQO000Q0:=PtrOffset(OCOQO000Q0,SizeOf(TItemHeader)+RecordSize);
end;
{$IFNDEF LITE}
if FSmartFetchState=sfDataByKey then begin
OOQ0CO00Q0(False);
OCO0CO00Q0.SetCursorState(csFetched);
end;
{$ENDIF}
except
OOQ0CO00Q0(False);
raise;
end;
end;
procedure TTDSRecordSet.OQQ0QO00Q0(OCQ0QO00Q0:TSqlFieldDesc;O0C0QO00Q0:IntPtr;OOC0QO00Q0:integer);
var
OQC0QO00Q0:OCO0QQCOQ0;
OCC0QO00Q0,O00OQO00Q0:Pointer;
OO0OQO00Q0:integer;
procedure OQ0OQO00Q0;
begin
Assert(OO0OQO00Q0<=OCQ0QO00Q0.Length,Format('ConvertToBytes Size %d > Field.Length %d',[OO0OQO00Q0,OCQ0QO00Q0.Length]));
if OCQ0QO00Q0.Fixed then begin
CopyBuffer(OCC0QO00Q0,O00OQO00Q0,OO0OQO00Q0);
if OO0OQO00Q0<OCQ0QO00Q0.Length then
FillChar(PtrOffset(O00OQO00Q0,OO0OQO00Q0),OCQ0QO00Q0.Length-OO0OQO00Q0,0);
end
else begin
CopyBuffer(OCC0QO00Q0,O00OQO00Q0,OO0OQO00Q0);
end;
end;
procedure OC0OQO00Q0;
begin
Assert(OO0OQO00Q0<=OCQ0QO00Q0.Length,Format('ConvertToVarBytes Size %d > Field.Length %d',[OO0OQO00Q0,OCQ0QO00Q0.Length]));
CopyBuffer(OCC0QO00Q0,PtrOffset(O00OQO00Q0,SizeOf(Word)),OO0OQO00Q0);
Marshal.WriteInt16(O00OQO00Q0,OO0OQO00Q0);
end;
procedure O0OOQO00Q0;
var
OOOOQO00Q0:IntPtr;
OQOOQO00Q0:integer;
begin
if OCQ0QO00Q0.Fixed then
OQOOQO00Q0:=OCQ0QO00Q0.Length
else
OQOOQO00Q0:=OO0OQO00Q0;
OOOOQO00Q0:=FStringHeap.NewBuf(OQOOQO00Q0+SizeOf(Word));
CopyBuffer(OCC0QO00Q0,PtrOffset(OOOOQO00Q0,SizeOf(Word)),OO0OQO00Q0);
if OCQ0QO00Q0.Fixed and(OO0OQO00Q0<OQOOQO00Q0)then
FillChar(PtrOffset(OOOOQO00Q0,SizeOf(Word)+OO0OQO00Q0),OQOOQO00Q0-OO0OQO00Q0,0);
Marshal.WriteInt16(OOOOQO00Q0,OO0OQO00Q0);
Marshal.WriteIntPtr(O00OQO00Q0,OOOOQO00Q0);
end;
var
OCOOQO00Q0:integer;
O0QOQO00Q0:TBlob;
OOQOQO00Q0:TVariantObject;
OQQOQO00Q0:Int64;
OCQOQO00Q0:double;
O0COQO00Q0:variant;
OOCOQO00Q0:OOCCCCQOQ0;
begin
OCOOQO00Q0:=OCQ0QO00Q0.ActualFieldNo;
if OCOOQO00Q0>=Length(OCO0CO00Q0.OQCQ0O00Q0.OO00QQQOQ0)then
raise Exception.Create(SFieldIndexError);
OO0OQO00Q0:=Length(OQ0OCO00Q0[OOC0QO00Q0][OCOOQO00Q0].OOO0QQCOQ0);
if OO0OQO00Q0>0 then
OCC0QO00Q0:=@OQ0OCO00Q0[OOC0QO00Q0][OCOOQO00Q0].OOO0QQCOQ0[0]
else
OCC0QO00Q0:=nil;
SetNull(OCQ0QO00Q0,O0C0QO00Q0,OQ0OCO00Q0[OOC0QO00Q0][OCOOQO00Q0].OC00QQCOQ0);
OQC0QO00Q0:=@OCO0CO00Q0.OQCQ0O00Q0.OO00QQQOQ0[OCOOQO00Q0];
O00OQO00Q0:=PtrOffset(O0C0QO00Q0,OCQ0QO00Q0.Offset);
if not OQ0OCO00Q0[OOC0QO00Q0][OCOOQO00Q0].OC00QQCOQ0 then begin
if OCQ0QO00Q0.IsTimestamp and(OCQ0QO00Q0.TableInfo<>nil)then begin
Assert((OCC0QO00Q0<>nil)and(OO0OQO00Q0=8));
OQQOQO00Q0:=Int64(OCC0QO00Q0^);
Reverse8(@OQQOQO00Q0);
if {$IFDEF VER7P}UInt64{$ENDIF}(TSqlTableInfo(OCQ0QO00Q0.TableInfo).MaxTimestamp)<{$IFDEF VER7P}UInt64{$ENDIF}(OQQOQO00Q0)then
TSqlTableInfo(OCQ0QO00Q0.TableInfo).MaxTimestamp:=OQQOQO00Q0;
end;
case OCQ0QO00Q0.DataType of
dtInt8,dtUInt8:begin
{$IFDEF FPC}
Marshal.WriteByte(O00OQO00Q0,1,0);
{$ENDIF}
Marshal.WriteByte(O00OQO00Q0,PByte(OCC0QO00Q0)^);
end;
dtInt16,dtUInt16:
Marshal.WriteInt16(O00OQO00Q0,PSmallInt(OCC0QO00Q0)^);
dtInt32,dtUInt32:
Marshal.WriteInt32(O00OQO00Q0,PInteger(OCC0QO00Q0)^);
dtInt64,dtUInt64:
Marshal.WriteInt64(O00OQO00Q0,Int64(OCC0QO00Q0^));
dtSingle:
Marshal.WriteInt32(O00OQO00Q0,PInteger(OCC0QO00Q0)^);
dtFloat:begin
if(OCQ0QO00Q0.SubDataType and sdtNumeric)<>0 then begin
OCQOQO00Q0:=OCO0CO00Q0.OQCQ0O00Q0.OOOQOOQOQ0(OQC0QO00Q0.O0C0QQCOQ0,OQC0QO00Q0.OOC0QQCOQ0,OCC0QO00Q0,OO0OQO00Q0);
Marshal.WriteInt64(O00OQO00Q0,PInt64(@OCQOQO00Q0)^);
end
else begin
if OO0OQO00Q0>=SizeOf(Double)then
Marshal.WriteInt64(O00OQO00Q0,Int64(OCC0QO00Q0^))
else
Marshal.WriteInt64(O00OQO00Q0,Int64(PInteger(OCC0QO00Q0)^));
end;
end;
dtCurrency:
Marshal.WriteInt64(O00OQO00Q0,OCO0CO00Q0.OQCQ0O00Q0.OO0OQQQOQ0(OCC0QO00Q0,OO0OQO00Q0));
dtDate,dtTime,dtDateTime:
Marshal.WriteInt64(O00OQO00Q0,BitConverter.DoubleToInt64Bits(Double(OCO0CO00Q0.OQCQ0O00Q0.O0QOQQQOQ0(OQC0QO00Q0.OC0OQQCOQ0,OQC0QO00Q0.OOC0QQCOQ0,OCC0QO00Q0,OO0OQO00Q0))));
dtSQLTimeStamp:
OCO0CO00Q0.OQCQ0O00Q0.OCOCOOQOQ0(OQC0QO00Q0.OC0OQQCOQ0,OQC0QO00Q0.OOC0QQCOQ0,OO0OQO00Q0,OCC0QO00Q0,O00OQO00Q0);
dtSQLTimeStampOffset:
OCO0CO00Q0.OQCQ0O00Q0.OCCCOOQOQ0(OQC0QO00Q0.OOC0QQCOQ0,OO0OQO00Q0,OCC0QO00Q0,O00OQO00Q0);
dtBoolean:
Marshal.WriteInt16(O00OQO00Q0,smallint(WordBool(Boolean(PByte(OCC0QO00Q0)^))));
dtGuid:
StrCopy(PAChar(O00OQO00Q0),PAChar(AnsiString(ConvertGuidToString(PGUID(OCC0QO00Q0)^,UidWithBraces))));
dtString:
OQQQQO00Q0(OCQ0QO00Q0,OQC0QO00Q0,OCC0QO00Q0,O00OQO00Q0,OO0OQO00Q0);
dtExtString:begin
OQQCQO00Q0(OCQ0QO00Q0,OQC0QO00Q0,OCC0QO00Q0,O00OQO00Q0,OO0OQO00Q0);
end;
dtWideString:
OQ0CQO00Q0(OCQ0QO00Q0,OQC0QO00Q0,OCC0QO00Q0,O00OQO00Q0,OO0OQO00Q0);
dtExtWideString:begin
OQ00QO00Q0(OCQ0QO00Q0,OQC0QO00Q0,OCC0QO00Q0,O00OQO00Q0,OO0OQO00Q0);
end;
dtBytes:
OQ0OQO00Q0;
dtVarBytes:begin
OC0OQO00Q0;
end;
dtExtVarBytes:begin
O0OOQO00Q0;
end;
dtMemo,dtWideMemo,dtBlob,dtXML:begin
O0QOQO00Q0:=CreateBlob(OCQ0QO00Q0);
Marshal.WriteIntPtr(O00OQO00Q0,O0QOQO00Q0.GCHandle);
if OCQ0QO00Q0.DataType in[dtMemo,dtWideMemo]then
if IsWideField(OCQ0QO00Q0)then
OOCOQO00Q0:=OCQCCCQOQ0
else
OOCOQO00Q0:=OQQCCCQOQ0
else
OOCOQO00Q0:=O0CCCCQOQ0;
O0QOQO00Q0.RollbackEnabled:=False;
OCO0CO00Q0.OQCQ0O00Q0.OOQ0OOQOQ0(OQ0OCO00Q0[OOC0QO00Q0][OCOOQO00Q0],O0QOQO00Q0,OQC0QO00Q0.OQCOQQCOQ0,OOCOQO00Q0);
O0QOQO00Q0.RollbackEnabled:=True;
end;
dtVariant:begin
OOQOQO00Q0:=TVariantObject.Create;
Marshal.WriteIntPtr(O00OQO00Q0,OOQOQO00Q0.GCHandle);
O0COQO00Q0:=OCO0CO00Q0.OQCQ0O00Q0.OCO0OOQOQ0(OQ0OCO00Q0[OOC0QO00Q0][OCOOQO00Q0]);
if VarIsEmpty(O0COQO00Q0)or VarIsNull(O0COQO00Q0)then
SetNull(OCQ0QO00Q0,O0C0QO00Q0,True)
else
OOQOQO00Q0.Value:=O0COQO00Q0;
end;
dtBCD:
if OCQ0QO00Q0.SubDataType=sdtNumeric then
Marshal.WriteInt64(O00OQO00Q0,OCO0CO00Q0.OQCQ0O00Q0.OQCOQQQOQ0(OQC0QO00Q0.O0C0QQCOQ0,OQC0QO00Q0.OOC0QQCOQ0,OCC0QO00Q0,OO0OQO00Q0))
else
Marshal.WriteInt64(O00OQO00Q0,OCO0CO00Q0.OQCQ0O00Q0.OQC0QQQOQ0(OCC0QO00Q0,OO0OQO00Q0));
dtFMTBCD:
PBcd(O00OQO00Q0)^:=OCO0CO00Q0.OQCQ0O00Q0.OCQQOOQOQ0(OQC0QO00Q0.O0C0QQCOQ0,OQC0QO00Q0.OOC0QQCOQ0,OCC0QO00Q0,OO0OQO00Q0);
else
Assert(False);
end;
end
else begin
case OCQ0QO00Q0.DataType of
dtExtString,dtExtWideString,dtExtVarBytes:
Marshal.WriteIntPtr(O00OQO00Q0,nil);
dtMemo,dtWideMemo,dtBlob,dtXML:begin
O0QOQO00Q0:=CreateBlob(OCQ0QO00Q0);
Marshal.WriteIntPtr(O00OQO00Q0,O0QOQO00Q0.GCHandle);
end;
dtVariant:begin
OOQOQO00Q0:=TVariantObject.Create;
Marshal.WriteIntPtr(O00OQO00Q0,OOQOQO00Q0.GCHandle);
end;
end;
end;
end;
procedure TTDSRecordSet.InternalOpen(OCCOCO00Q0:Boolean=False);
begin
try
inherited;
except
O0Q0CO00Q0;
raise;
end;
end;
procedure TTDSRecordSet.InternalClose;
begin
if(OCO0CO00Q0<>nil)and OCO0CO00Q0.FNonBlocking and not OCO0CO00Q0.FRequestResultSet then
BreakFetch;
try
if(OCO0CO00Q0<>nil)and OCO0CO00Q0.FOpenNext then
OOQ0CO00Q0(True)
else
O0Q0CO00Q0;
finally
if OCO0CO00Q0<>nil then begin
OCO0CO00Q0.FCursorState:=csInactive;
if not Prepared then
OCO0CO00Q0.CommandType:=ctUnknown;
OCO0CO00Q0.Close;
end;
end;
O00OCO00Q0:=False;
inherited;
end;
procedure TTDSRecordSet.O0Q0CO00Q0;
begin
if(OCO0CO00Q0=nil)or(OCO0CO00Q0.GetProtocol=nil)then
Exit;
repeat
OOQ0CO00Q0(False);
until OCO0CO00Q0.OQCQ0O00Q0.O00O0OQOQ0;
OCO0CO00Q0.OQCQ0O00Q0.O0C0QQQOQ0;
end;
procedure TTDSRecordSet.OOQ0CO00Q0(OQQ0CO00Q0:boolean);
var
OCQ0CO00Q0:OQOCQCQOQ0;
O0C0CO00Q0:boolean;
begin
if(OCO0CO00Q0=nil)or(OCO0CO00Q0.GetProtocol=nil)then
Exit;
OCQ0CO00Q0:=OCO0CO00Q0.GetProtocol;
OCQ0CO00Q0.OOO0OQQOQ0;
try
O0C0CO00Q0:=False;
if OCO0CO00Q0.OQCQ0O00Q0.O0OO0OQOQ0 then begin
O0C0CO00Q0:=not OCO0CO00Q0.OQCQ0O00Q0.O00O0OQOQ0 and not OQQ0CO00Q0 and OCQ0CO00Q0.OQOOOQQOQ0;
if O0C0CO00Q0 then
OCO0CO00Q0.OQCQ0O00Q0.OOC0QQQOQ0;
SetLength(OQ0OCO00Q0,1);
SetLength(OQ0OCO00Q0[0],Length(OCO0CO00Q0.OQCQ0O00Q0.OO00QQQOQ0));
while OCO0CO00Q0.OQCQ0O00Q0.O0OC0OQOQ0(OQ0OCO00Q0[0],True)do;
end
else
if not OQQ0CO00Q0 and not OCO0CO00Q0.OQCQ0O00Q0.O00O0OQOQ0 then
OCO0CO00Q0.OQCQ0O00Q0.O0Q00OQOQ0;
finally
OCQ0CO00Q0.OQO0OQQOQ0;
end;
if not OCO0CO00Q0.OCCQ0O00Q0 and OCQ0CO00Q0.OQOQ0QQOQ0 then
OCO0CO00Q0.OQQQ0O00Q0(O0C0CO00Q0);
end;
function TTDSRecordSet.OOC0CO00Q0(OQC0CO00Q0:Boolean):Boolean;
begin
if OQC0CO00Q0 then
Result:=TrimFixedChar
else
Result:=TrimVarChar;
end;
procedure TTDSRecordSet.OQQOCO00Q0;
var
OCQOCO00Q0:TSqlFieldDesc;
O0COCO00Q0:Integer;
begin
FTablesInfo.BeginUpdate;
try
for O0COCO00Q0:=0 to High(OCO0CO00Q0.OQCQ0O00Q0.OO00QQQOQ0)do begin
OCQOCO00Q0:=TSqlFieldDesc(CreateFieldDesc);
O0OCO000Q0(OCQOCO00Q0,O0COCO00Q0);
if OCQOCO00Q0<>nil then
FFields.Add(OCQOCO00Q0);
end;
if FFields.Count=0 then begin
O0Q0CO00Q0;
DatabaseError(SNotRows,nil);
end;
finally
FTablesInfo.EndUpdate;
end;
FillTablesAliases;
end;
procedure TTDSRecordSet.CreateFieldDescs;
begin
if not OCC0CO00Q0 then
OCO0CO00Q0.CommandType:=ctCursor;
if(OCO0CO00Q0.CommandType=ctUnknown)or(OCO0CO00Q0.FIsSProc and(OCO0CO00Q0.FCursorState<csExecuted))then begin
try
OCO0CO00Q0.OOCQ0O00Q0:=True;
ExecCommand;
finally
OCO0CO00Q0.OOCQ0O00Q0:=False;
end;
OQQOCO00Q0;
O0Q0CO00Q0;
if not Prepared then
OCO0CO00Q0.SetCursorState(csInactive);
Exit;
end;
if OCC0CO00Q0 then
OQQOCO00Q0;
end;
procedure TTDSRecordSet.InternalPrepare;
var
OQ0QQO00Q0:cardinal;
begin
try
OC0OCO00Q0;
inherited;
if OCC0CO00Q0 then begin
OQ0QQO00Q0:=Length(OCO0CO00Q0.OQCQ0O00Q0.OO00QQQOQ0);
if OQ0QQO00Q0>0 then
OCO0CO00Q0.CommandType:=ctCursor
else
OCO0CO00Q0.CommandType:=ctStatement;
end;
except
InternalUnPrepare;
raise;
end;
end;
procedure TTDSRecordSet.InternalUnPrepare;
begin
try
inherited;
finally
OCO0CO00Q0.SetCursorState(csInactive);
OCO0CO00Q0.CommandType:=ctUnknown;
end;
end;
function TTDSRecordSet.O0OQQO00Q0(OOOQQO00Q0:TSqlFieldDesc;OQOQQO00Q0:Integer):Integer;
begin
Result:=OQOQQO00Q0;
if IsWideField(OOOQQO00Q0)then
Result:=Result div 2;
end;
function TTDSRecordSet.OCOQQO00Q0(O0QQQO00Q0:TSqlFieldDesc;OOQQQO00Q0:Integer):Integer;
begin
Result:=OOQQQO00Q0;
if not IsWideField(O0QQQO00Q0)then
Result:=Result*2;
end;
procedure TTDSRecordSet.OQQQQO00Q0(OCQQQO00Q0:TSqlFieldDesc;O0CQQO00Q0:OCO0QQCOQ0;
OOCQQO00Q0,OQCQQO00Q0:Pointer;OCCQQO00Q0:Integer);
var
O00CQO00Q0:Pointer;
OO0CQO00Q0:Integer;
begin
OO0CQO00Q0:=O0OQQO00Q0(OCQQQO00Q0,OCCQQO00Q0);
O00CQO00Q0:=OOQQ0QQOQ0(OCO0CO00Q0.OQCQ0O00Q0).OC0OOOQOQ0(O0CQQO00Q0^,
OOCQQO00Q0,OCCQQO00Q0,OO0CQO00Q0{$IFDEF IS_UTF8}*MaxSizeClientCharset {$ENDIF},
OOC0CO00Q0(OCQQQO00Q0.Fixed),OCQQQO00Q0.Fixed,FStringHeap);
Move(O00CQO00Q0^,OQCQQO00Q0^,OCCQQO00Q0+1);
FStringHeap.DisposeBuf(O00CQO00Q0);
end;
procedure TTDSRecordSet.OQ0CQO00Q0(OC0CQO00Q0:TSqlFieldDesc;O0OCQO00Q0:OCO0QQCOQ0;
OOOCQO00Q0,OQOCQO00Q0:Pointer;OCOCQO00Q0:Integer);
var
O0QCQO00Q0:Pointer;
OOQCQO00Q0:Integer;
begin
OOQCQO00Q0:=OCOQQO00Q0(OC0CQO00Q0,OCOCQO00Q0);
O0QCQO00Q0:=OOQQ0QQOQ0(OCO0CO00Q0.OQCQ0O00Q0).OO0Q0OQOQ0(O0OCQO00Q0^,
OOOCQO00Q0,OCOCQO00Q0,OOQCQO00Q0,OOC0CO00Q0(OC0CQO00Q0.Fixed),OC0CQO00Q0.Fixed,FStringHeap);
Move(O0QCQO00Q0^,OQOCQO00Q0^,OCOCQO00Q0+2);
FStringHeap.DisposeBuf(O0QCQO00Q0);
end;
procedure TTDSRecordSet.OQQCQO00Q0(OCQCQO00Q0:TSqlFieldDesc;O0CCQO00Q0:OCO0QQCOQ0;
OOCCQO00Q0,OQCCQO00Q0:Pointer;OCCCQO00Q0:Integer);
var
O000QO00Q0:IntPtr;
OO00QO00Q0:Integer;
begin
OO00QO00Q0:=O0OQQO00Q0(OCQCQO00Q0,OCCCQO00Q0);
O000QO00Q0:=OOQQ0QQOQ0(OCO0CO00Q0.OQCQ0O00Q0).OC0OOOQOQ0(O0CCQO00Q0^,
OOCCQO00Q0,OCCCQO00Q0,OO00QO00Q0{$IFDEF IS_UTF8}*MaxSizeClientCharset {$ENDIF},
OOC0CO00Q0(OCQCQO00Q0.Fixed),OCQCQO00Q0.Fixed,FStringHeap);
Marshal.WriteIntPtr(OQCCQO00Q0,O000QO00Q0);
end;
procedure TTDSRecordSet.OQ00QO00Q0(OC00QO00Q0:TSqlFieldDesc;O0O0QO00Q0:OCO0QQCOQ0;
OOO0QO00Q0,OQO0QO00Q0:Pointer;OCO0QO00Q0:Integer);
var
O0Q0QO00Q0:IntPtr;
OOQ0QO00Q0:Integer;
begin
OOQ0QO00Q0:=OCOQQO00Q0(OC00QO00Q0,OCO0QO00Q0);
O0Q0QO00Q0:=OOQQ0QQOQ0(OCO0CO00Q0.OQCQ0O00Q0).OO0Q0OQOQ0(O0O0QO00Q0^,
OOO0QO00Q0,OCO0QO00Q0,OOQ0QO00Q0,OOC0CO00Q0(OC00QO00Q0.Fixed),OC00QO00Q0.Fixed,FStringHeap);
Marshal.WriteIntPtr(OQO0QO00Q0,O0Q0QO00Q0);
end;
constructor TTDSLoader.Create;
begin
inherited;
FSkipReadOnlyFieldDescs:=False;
OCCCO000Q0:=0;
end;
procedure TTDSLoader.OQO0O000Q0;
begin
end;
procedure TTDSLoader.OCO0O000Q0;
begin
end;
class function TTDSLoader.GetColumnClass:TCRLoaderColumnClass;
begin
Result:=TSqlLoaderColumn;
end;
procedure TTDSLoader.Prepare;
begin
Prepare(OQCCO000Q0);
end;
procedure TTDSLoader.Prepare(OCQOO000Q0:integer);
const
O0COO000Q0=1000;
var
OOCOO000Q0:Integer;
OQCOO000Q0:TSqlLoaderColumn;
OCCOO000Q0:TSqlFieldDesc;
O00Q0000Q0:TParamDesc;
OO0Q0000Q0,OQ0Q0000Q0:string;
OC0Q0000Q0,O0OQ0000Q0,OOOQ0000Q0:string;
OQOQ0000Q0:TSQLObjectInfo;
begin
inherited Prepare;
if OQCCO000Q0=0 then
OQCCO000Q0:=O0COO000Q0;
OCCCO000Q0:=OQCCO000Q0;
Assert(OQ00O000Q0=nil);
OQ00O000Q0:=TTDSRecordSet(FConnection.GetRecordSetClass.Create);
OQ00O000Q0.SetConnection(FConnection);
OQ00O000Q0.SetProp(prFetchAll,True);
OQ00O000Q0.OCO0CO00Q0.SQLInfo.SplitObjectName(TableName,OQOQ0000Q0);
OC0Q0000Q0:=OQOQ0000Q0.Catalog;
O0OQ0000Q0:=OQOQ0000Q0.Schema;
OOOQ0000Q0:=OQOQ0000Q0.Name;
OOCCO000Q0:=OQ00O000Q0.GenerateTableName(OC0Q0000Q0,O0OQ0000Q0,OOOQ0000Q0,FConnection.Database);
OQ00O000Q0.OCO0CO00Q0.SQL:='select top 0 * from '+OOCCO000Q0;
OQ00O000Q0.Open;
if OQ00O000Q0.Fields.Count<Columns.Count then
raise Exception.Create('Table fields count < Columns.Count');
Assert(O000O000Q0=nil);
O000O000Q0:=TTDSCommand(FConnection.GetCommandClass.Create);
O000O000Q0.SetConnection(FConnection);
O000O000Q0.OQCQ0O00Q0.OOC00OQOQ0:=O000O000Q0.GetProtocol;
O0CCO000Q0:=TCRObjectList.Create;
OO0Q0000Q0:='';
OQ0Q0000Q0:='';
SetLength(OCQCO000Q0,Columns.Count);
for OOCOO000Q0:=0 to Columns.Count-1 do begin
OQCOO000Q0:=TSqlLoaderColumn(Columns[OOCOO000Q0]);
OCCOO000Q0:=TSqlFieldDesc(OQ00O000Q0.FieldByName(OQCOO000Q0.Name));
O00Q0000Q0:=FConnection.GetCommandClass.GetParamDescClass.Create;
O00Q0000Q0.SetName(Format('p%d',[OOCOO000Q0+1]));
O00Q0000Q0.SetDataType(OQCOO000Q0.DataType);
O00Q0000Q0.SetParamType(pdInput);
OQCOO000Q0.ActualFieldNo:=OCCOO000Q0.ActualFieldNo;
O00Q0000Q0.SetSize(OCCOO000Q0.Size);
OQCOO000Q0.Skiped:=OC00O000Q0(OCCOO000Q0,O00Q0000Q0);
if OQCOO000Q0.Skiped then begin
FreeAndNil(O00Q0000Q0);
Continue;
end;
O000O000Q0.Params.Add(O00Q0000Q0);
OQCOO000Q0.ParamDesc:=O00Q0000Q0;
OQCOO000Q0.Init(OCCCO000Q0);
O00Q0000Q0.SetArraySize(OCCCO000Q0);
O00Q0000Q0.SetValueArr(OQCOO000Q0.DataArrPtr);
if OO0Q0000Q0='' then
OO0Q0000Q0:='INSERT INTO '+TableName+' ('
else
OO0Q0000Q0:=OO0Q0000Q0+', ';
OO0Q0000Q0:=OO0Q0000Q0+O000O000Q0.SQLInfo.NormalizeName(OQCOO000Q0.Name,QuoteNames);
if OQ0Q0000Q0<>'' then
OQ0Q0000Q0:=OQ0Q0000Q0+', ';
OQ0Q0000Q0:=OQ0Q0000Q0+OO0OO000Q0(O00Q0000Q0);
O000O000Q0.AddParamPosition('',0,0,O00Q0000Q0);
end;
O000O000Q0.SetProp(prDisableParamScan,True);
O000O000Q0.SQL:=OO0Q0000Q0+') VALUES ('+OQ0Q0000Q0+')';
OOOOO000Q0;
OQO0O000Q0;
Assert(OO00O000Q0=nil);
OO00O000Q0:=FConnection.GetTransactionClass.Create;
OO00O000Q0.AddConnection(FConnection);
OO00O000Q0.StartTransaction;
end;
procedure TTDSLoader.OOQ0O000Q0;
var
OQQ0O000Q0:Integer;
begin
if FLoadedRows=0 then
O000O000Q0.OQCO0O00Q0;
if not O000O000Q0.GetProtocol.OQOQ0QQOQ0 then
raise Exception.Create(SConnectionIsBusy);
if(O000O000Q0.Params.Count>0)and(O000O000Q0.Params[0].GetArraySize>1)then begin
if FLastRow+1-FLoadedRows<>OCCCO000Q0 then
OQQ0O000Q0:=FLastRow+1-FLoadedRows
else
OQQ0O000Q0:=O000O000Q0.Params[0].GetArraySize;
O000O000Q0.ExecuteBatch(OQQ0O000Q0,0);
end
else
O000O000Q0.Execute;
FLoadedRows:=FLastRow+1;
end;
procedure TTDSLoader.OCQ0O000Q0(const O0C0O000Q0:Integer);
var
OOC0O000Q0:Integer;
OQC0O000Q0:TSqlLoaderColumn;
OCC0O000Q0:TParamDesc;
O00OO000Q0:MemData.TBlob;
begin
for OOC0O000Q0:=0 to Length(OCQCO000Q0)-1 do begin
OQC0O000Q0:=TSqlLoaderColumn(Columns[OOC0O000Q0]);
OCC0O000Q0:=OQC0O000Q0.ParamDesc;
try
if OQC0O000Q0.Skiped then
Continue;
if(OQC0O000Q0.DataType=dtBlob)and VarIsStr(OCQCO000Q0[OOC0O000Q0])then begin
{$IFDEF HAVE_COMPRESS}
O00OO000Q0:=TCompressedBlob.Create;
{$ELSE}
O00OO000Q0:=MemData.TBlob.Create;
{$ENDIF}
O0CCO000Q0.Add(O00OO000Q0);
O00OO000Q0.AsString:=OCQCO000Q0[OOC0O000Q0];
OCC0O000Q0.ItemObject[O0C0O000Q0]:=O00OO000Q0;
OCC0O000Q0.ItemNull[O0C0O000Q0]:=IntPtr(O00OO000Q0.FirstPiece)=nil;
end
else begin
OCC0O000Q0.ItemValue[O0C0O000Q0]:=Unassigned;
OCC0O000Q0.ItemValue[O0C0O000Q0]:=OCQCO000Q0[OOC0O000Q0];
end;
finally
DoReleaseObjectRef(OCQCO000Q0[OOC0O000Q0]);
if FUseBlankValues then
OCQCO000Q0[OOC0O000Q0]:=Null;
end;
end;
end;
function TTDSLoader.OO0OO000Q0(const OQ0OO000Q0:TParamDesc):string;
begin
Result:='@'+OQ0OO000Q0.GetName;
end;
function TTDSLoader.OC0OO000Q0(const O0OOO000Q0:TParamDesc):Boolean;
begin
Result:=False;
end;
procedure TTDSLoader.OOOOO000Q0;
var
OQOOO000Q0:TSQLParser;
OCOOO000Q0,O0QOO000Q0,OOQOO000Q0:integer;
OQQOO000Q0:string;
begin
OQOOO000Q0:=TSQLParser.Create(O000O000Q0.SQL);
try
OQOOO000Q0.OmitBlank:=True;
OQOOO000Q0.OmitComment:=True;
OQOOO000Q0.QuotedString:=True;
OQOOO000Q0.ToLexem(lxVALUES);
OOQOO000Q0:=0;
repeat
OCOOO000Q0:=OQOOO000Q0.GetNext(OQQOO000Q0);
case OCOOO000Q0 of
lxQuestion:begin
O000O000Q0.ParamsInfo[OOQOO000Q0].StartPosition:=OQOOO000Q0.CurrPos;
O000O000Q0.ParamsInfo[OOQOO000Q0].EndPosition:=OQOOO000Q0.CurrPos+1;
Inc(OOQOO000Q0);
end;
lxAt:begin
O0QOO000Q0:=OQOOO000Q0.CurrPos;
OQOOO000Q0.ToLexem([lxComma,lxRightBracket]);
O000O000Q0.ParamsInfo[OOQOO000Q0].StartPosition:=O0QOO000Q0;
O000O000Q0.ParamsInfo[OOQOO000Q0].EndPosition:=OQOOO000Q0.CurrPos;
Inc(OOQOO000Q0);
end;
end;
until OCOOO000Q0=lcEnd;
finally
OQOOO000Q0.Free;
end;
end;
procedure TTDSLoader.DoLoad;
begin
if FLastRow>=FLoadedRows then begin
OCQ0O000Q0(FLastRow-FLoadedRows);
OOQ0O000Q0;
end;
end;
function TTDSLoader.IsPutColumnDataAllowed:boolean;
begin
Result:=O000O000Q0<>nil;
end;
procedure TTDSLoader.PutColumnData(OCOQ0000Q0:integer;O0QQ0000Q0:integer;const OOQQ0000Q0:variant);
begin
if(FLastRow<>-1)and(O0QQ0000Q0=FLastRow+2)then begin
OCQ0O000Q0(O0QQ0000Q0-FLoadedRows-2);
if(FLastRow+1-FLoadedRows>=OCCCO000Q0)then
OOQ0O000Q0;
end;
inherited;
OCQCO000Q0[OCOQ0000Q0]:=OOQQ0000Q0;
DoAddObjectRef(OCQCO000Q0[OCOQ0000Q0]);
end;
procedure TTDSLoader.Finish;
begin
inherited;
OO00O000Q0.Commit;
FreeAndNil(OO00O000Q0);
OCO0O000Q0;
FreeAndNil(OQ00O000Q0);
FreeAndNil(O000O000Q0);
O0CCO000Q0.Free;
Reset;
end;
initialization
OQQQ0000Q0:=Unassigned;
end.
