{$I ASEDac.inc}
unit Tds5ClassesUni;
interface
uses
{$IFDEF MSWINDOWS}
Windows,
{$ENDIF}
Classes,SysUtils,StrUtils,SyncObjs,
Variants,FmtBcd,{$IFNDEF FPC}SqlTimSt,{$ENDIF}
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
ASEConsts,ASEDataTypeMap,ASEParser,ASEConnection,ASEProps,SqlClasses,
TdsTypes,TdsConsts,TdsPackets,Tds5Consts,TdsProtocol,Tds5Protocol,TdsClasses;
{$ELSE}
ASEConstsUni,ASEDataTypeMapUni,ASEParserUni,ASEConnectionUni,ASEPropsUni,SqlClassesUni,
TdsTypesUni,TdsConstsUni,TdsPacketsUni,Tds5ConstsUni,TdsProtocolUni,Tds5ProtocolUni,TdsClassesUni;
{$ENDIF}
const
O0CQ0000Q0=101;
OOCQ0000Q0=102;
OQCQ0000Q0=103;
OCCQ0000Q0=104;
type
TTDS5Connector=class(TTDSConnector)
protected
function OQCCOO00Q0:TCRConnectionClass;override;
function OCCCOO00Q0:OOCQCOQOQ0;override;
function O000OO00Q0:TIPVersion;override;
procedure OO00OO00Q0;override;
function OQ00OO00Q0:boolean;override;
public
procedure InitConnectionSettings;override;
function MultipleConnectionsSupported:boolean;override;
procedure SetDatabase(const O0OC0000Q0:string);override;
procedure SetTextSize(const OOOC0000Q0:string);
end;
TTDS5Transaction=class(TCRTransaction)
private
function OQOC0000Q0:TASEConnection;
public
procedure StartTransaction;override;
procedure Commit;override;
procedure Rollback;override;
procedure Savepoint(const OCQC0000Q0:string);override;
procedure RollbackToSavepoint(const OOCC0000Q0:string);override;
end;
TTDS5Command=class(TTDSCommand)
private
OCCC0000Q0:boolean;
O0000000Q0:boolean;
OO000000Q0:boolean;
procedure OQ000000Q0(const OC000000Q0:string;var O0O00000Q0:string;const OOO00000Q0:string;OQO00000Q0:integer;OCO00000Q0:boolean);
procedure OQOQC000Q0;
protected
OQ0CC000Q0:boolean;
OC0CC000Q0:string;
O0OCC000Q0:string;
OOOCC000Q0:integer;
procedure OOQC0O00Q0(OQOCC000Q0,OCOCC000Q0:integer;const O0QCC000Q0:variant);override;
procedure OQCO0O00Q0;override;
procedure O0QO0O00Q0;override;
function OOQO0O00Q0:integer;override;
function O0CO0O00Q0:integer;override;
function OOCO0O00Q0:integer;override;
class function InternalGetBatchSQL(const OOQ0C000Q0:string;OQQ0C000Q0:TParsedSQLType;
OCQ0C000Q0:TDAParamsInfo;O0C0C000Q0:integer):string;override;
function GetMaxBatchSize:Integer;override;
public
class function GetContextClass:O0CQCOQOQ0;override;
class function GetSQLInfoClass:TSQLInfoClass;override;
class function GetParserClass:TSQLParserClass;override;
{$IFNDEF LITE}
class function GetMapRulesClass:TCRMapRulesClass;override;
{$ENDIF}
function AddForBrowseToSQL:boolean;
function ParseSQL(const OQ0QQ000Q0:string;OC0QQ000Q0:TParamDescs;const O0OQQ000Q0:string=''):string;override;
function CreateProcCall(const OQQQQ000Q0:string;OCQQQ000Q0:Boolean;O0CQQ000Q0:Boolean):string;override;
end;
TTDS5RecordSet=class(TTDSRecordSet)
private
OCO0CO00Q0:TTDS5Command;
{$IFNDEF LITE}
class function O0O0Q000Q0(OOO0Q000Q0,OQO0Q000Q0:Word;OCO0Q000Q0,O0Q0Q000Q0,OOQ0Q000Q0:Boolean;OQQ0Q000Q0:Integer):Word;
{$ENDIF}
protected
function GetCommandClass:TSqlCommandClass;override;
procedure OC0OCO00Q0;override;
procedure SetCommand(OOC0Q000Q0:TCRCommand);override;
function IsWideField(OCC0Q000Q0:TFieldDesc):boolean;override;
procedure O0OCO000Q0(var O00OQ000Q0:TSqlFieldDesc;OO0OQ000Q0:integer);override;
function LoadKeyFieldsFromDB:boolean;override;
function O0OQQO00Q0(OOQOQ000Q0:TSqlFieldDesc;OQQOQ000Q0:Integer):Integer;override;
function OCOQQO00Q0(OCQOQ000Q0:TSqlFieldDesc;O0COQ000Q0:Integer):Integer;override;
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
OOCOQ000Q0:TTDS5MetaDataKind;
OQCOQ000Q0:TMetaDataArgs;
public
constructor Create;override;
destructor Destroy;override;
property MetaDataKind:TTDS5MetaDataKind read OOCOQ000Q0 write OOCOQ000Q0;
property MetaDataArgs:TMetaDataArgs read OQCOQ000Q0;
end;
TTDS5MetaDataRecordSet=class(TTDS5RecordSet)
protected
procedure CreateCommand;override;
end;
TTDS5MetaData=class(TCRMetaData)
private
function O00QOCCCQ0(const OO0QOCCCQ0:string):string;
procedure OQ0QOCCCQ0(OC0QOCCCQ0:TStrings);
function O00COCCCQ0(OO0COCCCQ0:TStrings):string;
function OC0COCCCQ0(O0OCOCCCQ0:TStrings):string;
protected
function CreateRecordSet:TCRRecordSet;override;
function GetTables(OCOCOCCCQ0:TStrings):TData;override;
function GetColumns(OO00OCCCQ0:TStrings):TData;override;
function GetIndexes(OCQOOCCCQ0:TStrings):TData;override;
function GetProcedures(OOOC0CCCQ0:TStrings):TData;override;
function GetProcedureParameters(O0O00CCCQ0:TStrings):TData;override;
function GetIndexColumns(OO0CCCCCQ0:TStrings):TData;override;
function GetConstraints(OOC0CCCCQ0:TStrings):TData;override;
function GetConstraintColumns(O00QQCCCQ0:TStrings):TData;override;
function GetDatabases(OC0CQCCCQ0:TStrings):TData;override;
end;
{$ENDIF}
TTDS5Loader=class(TTDSLoader)
protected
function OC00O000Q0(O0OCQCCCQ0:TSqlFieldDesc;OOOCQCCCQ0:TParamDesc):boolean;override;
public
function SetProp(OQOCQCCCQ0:integer;const OCOCQCCCQ0:variant):boolean;override;
function GetProp(O0QCQCCCQ0:integer;var OOQCQCCCQ0:variant):boolean;override;
end;
function OQQCQCCCQ0(OCQCQCCCQ0:Word):Boolean;{$IFDEF USE_INLINE}inline;{$ENDIF}
function O0CCQCCCQ0(OOCCQCCCQ0:Word):Boolean;{$IFDEF USE_INLINE}inline;{$ENDIF}
implementation
uses
DAConsts,CRProps,CRNumeric,
{$IFNDEF UNIDACPRO}
ASESQLGenerator;
{$ELSE}
ASESQLGeneratorUni;
{$ENDIF}
var
OQCCQCCCQ0:Integer;
OCCCQCCCQ0:TCriticalSection;
O000QCCCQ0:array[0..$FF]of Word;
OO00QCCCQ0,OQ00QCCCQ0:array[dtUnknown..dtXML]of Byte;
function OQQCQCCCQ0(OCQCQCCCQ0:Word):Boolean;
begin
Result:=OCQCQCCCQ0 in[dtWideString,dtExtWideString,dtFixedWideChar,dtWideMemo];
end;
function O0CCQCCCQ0(OOCCQCCCQ0:Word):Boolean;
begin
Result:=OOCCQCCCQ0 in[O0CQ0000Q0,OOCQ0000Q0];
end;
function TTDS5Connector.OQCCOO00Q0:TCRConnectionClass;
begin
Result:=TASEConnection;
end;
function TTDS5Connector.OCCCOO00Q0:OOCQCOQOQ0;
begin
Result:=OQQ0CQ00Q0;
end;
function TTDS5Connector.O000OO00Q0:TIPVersion;
begin
Result:=TASEConnection(Connection).IPVersion;
end;
procedure TTDS5Connector.OO00OO00Q0;
var
O00C0000Q0:Variant;
begin
inherited;
Connection.GetProp(prConnectionTimeout,O00C0000Q0);
O0CCOO00Q0.OQ0Q0QQOQ0:=O00C0000Q0;
end;
function TTDS5Connector.OQ00OO00Q0:boolean;
begin
Result:=TASEConnection(Connection).EncryptPassword<>epDisable;
end;
procedure TTDS5Connector.InitConnectionSettings;
var
OO0C0000Q0:string;
OQ0C0000Q0:integer;
begin
OQ0C0000Q0:=TASEConnection(Connection).Port;
if OQ0C0000Q0=0 then
OQ0C0000Q0:=DefaultASEPort;
OO0C0000Q0:=TASEConnection(Connection).Server;
if LowerCase(OO0C0000Q0)='(local)' then
OO0C0000Q0:='localhost';
OOCCOO00Q0.OCCO0OQOQ0:=Connection.GetUsername;
OOCCOO00Q0.O00QCOQOQ0:=Connection.GetPassword;
OOCCOO00Q0.OC0QCOQOQ0:=OO0C0000Q0;
OOCCOO00Q0.O0OQCOQOQ0:='';
OOCCOO00Q0.OOOQCOQOQ0:=Connection.Database;
OOCCOO00Q0.O0QQCOQOQ0:=OQ0C0000Q0;
end;
function TTDS5Connector.MultipleConnectionsSupported:boolean;
var
OC0C0000Q0:Variant;
begin
TASEConnection(Connection).GetProp(prMultipleConnections,OC0C0000Q0);
Result:=OC0C0000Q0;
end;
procedure TTDS5Connector.SetDatabase(const O0OC0000Q0:string);
begin
TASEConnection(Connection).ExecuteSQL(TCustomASESQLGenerator.GenerateDatabaseSQL(O0OC0000Q0));
end;
procedure TTDS5Connector.SetTextSize(const OOOC0000Q0:string);
begin
TASEConnection(Connection).ExecuteSQL(TCustomASESQLGenerator.GenerateTextSizeSQL(OOOC0000Q0));
end;
function TTDS5Transaction.OQOC0000Q0:TASEConnection;
var
OCOC0000Q0:integer;
begin
if FConnections.Count=0 then
raise Exception.Create(SNoConnectionsInTransaction);
if FConnections.Count>1 then
raise Exception.Create(SMultiConnectionsInTransaction);
for OCOC0000Q0:=0 to FConnections.Count-1 do
if not FConnections[OCOC0000Q0].GetConnected then
raise Exception.Create(SConnectionInTransactionNotActive);
Result:=TASEConnection(FConnections[0]);
end;
procedure TTDS5Transaction.StartTransaction;
var
O0QC0000Q0:TASEConnection;
begin
O0QC0000Q0:=OQOC0000Q0;
O0QC0000Q0.SetIsolationLevel(FIsolationLevel);
O0QC0000Q0.ExecuteSQL('BEGIN TRANSACTION');
FActive:=True;
FNativeTransaction:=True;
end;
procedure TTDS5Transaction.Commit;
var
OOQC0000Q0:TASEConnection;
begin
OOQC0000Q0:=OQOC0000Q0;
OOQC0000Q0.ExecuteSQL('COMMIT');
FActive:=False;
end;
procedure TTDS5Transaction.Rollback;
var
OQQC0000Q0:TASEConnection;
begin
OQQC0000Q0:=OQOC0000Q0;
OQQC0000Q0.ExecuteSQL('ROLLBACK');
FActive:=False;
end;
procedure TTDS5Transaction.RollbackToSavepoint(const OOCC0000Q0:string);
var
OQCC0000Q0:TASEConnection;
begin
OQCC0000Q0:=OQOC0000Q0;
OQCC0000Q0.ExecuteSQL('ROLLBACK TRANSACTION '+OOCC0000Q0);
end;
procedure TTDS5Transaction.Savepoint(const OCQC0000Q0:string);
var
O0CC0000Q0:TASEConnection;
begin
O0CC0000Q0:=OQOC0000Q0;
O0CC0000Q0.ExecuteSQL('SAVE TRANSACTION '+OCQC0000Q0);
end;
class function TTDS5Command.GetContextClass:O0CQCOQOQ0;
begin
Result:=OQCO0C00Q0;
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
class function TTDS5Command.InternalGetBatchSQL(const OOQ0C000Q0:string;OQQ0C000Q0:TParsedSQLType;
OCQ0C000Q0:TDAParamsInfo;O0C0C000Q0:integer):string;
procedure OOC0C000Q0(OQC0C000Q0:StringBuilder;const OCC0C000Q0:string;var O00OC000Q0:Integer;OO0OC000Q0,OQ0OC000Q0:Integer;OC0OC000Q0,O0OOC000Q0:integer);
var
OOOOC000Q0,OQOOC000Q0:integer;
begin
OQOOC000Q0:=O0OOC000Q0;
for OOOOC000Q0:=0 to OCQ0C000Q0.Count-1 do begin
if OOOOC000Q0=0 then
OQC0C000Q0.Append(OCC0C000Q0,OO0OC000Q0-1,O0OOC000Q0-OO0OC000Q0+1)
else
OQC0C000Q0.Append(OCC0C000Q0,OQOOC000Q0,OCQ0C000Q0[OOOOC000Q0].StartPosition-OQOOC000Q0-1);
OQC0C000Q0.Append('?');
OQOOC000Q0:=OCQ0C000Q0[OOOOC000Q0].EndPosition-1;
Inc(O00OC000Q0);
if OOOOC000Q0=(OCQ0C000Q0.Count-1)then
OQC0C000Q0.Append(OCC0C000Q0,OQOOC000Q0,OQ0OC000Q0-OQOOC000Q0);
end;
end;
var
OCOOC000Q0,O0QOC000Q0,OOQOC000Q0:Integer;
OQQOC000Q0,OCQOC000Q0,O0COC000Q0,OOCOC000Q0:Integer;
OQCOC000Q0:string;
OCCOC000Q0:StringBuilder;
O00QQ000Q0:boolean;
begin
OQCOC000Q0:=Trim(OOQ0C000Q0);
Result:=OQCOC000Q0;
OOCOC000Q0:=Length(OQCOC000Q0);
OCCOC000Q0:=StringBuilder.Create(OOCOC000Q0*O0C0C000Q0);
OQQOC000Q0:=1;
O00QQ000Q0:=OCQ0C000Q0.Count>0;
try
case OQQ0C000Q0 of
qtInsert:
for OCOOC000Q0:=0 to O0C0C000Q0-1 do begin
OOQOC000Q0:=0;
for O0QOC000Q0:=0 to OCQ0C000Q0.Count-1 do begin
OCCOC000Q0.Append(OQCOC000Q0,OOQOC000Q0,OCQ0C000Q0[O0QOC000Q0].StartPosition-OOQOC000Q0-1);
OCCOC000Q0.Append('?');
OOQOC000Q0:=OCQ0C000Q0[O0QOC000Q0].EndPosition-1;
end;
OCCOC000Q0.Append(OQCOC000Q0,OCQ0C000Q0[OCQ0C000Q0.Count-1].EndPosition-1,Length(OQCOC000Q0)-OCQ0C000Q0[OCQ0C000Q0.Count-1].EndPosition+1);
OCCOC000Q0.Append(sLineBreak);
end;
qtUpdate,
qtDelete:begin
OCQOC000Q0:=1;
O0COC000Q0:=OOCOC000Q0;
for OCOOC000Q0:=0 to O0C0C000Q0-1 do begin
if O00QQ000Q0 then
OOC0C000Q0(OCCOC000Q0,OQCOC000Q0,OQQOC000Q0,OCQOC000Q0,O0COC000Q0,OCOOC000Q0,OCQ0C000Q0[0].StartPosition-1)
else
OCCOC000Q0.Append(OQCOC000Q0);
OCCOC000Q0.Append(sLineBreak);
end;
end;
end;
Result:=OCCOC000Q0.ToString;
finally
OCCOC000Q0.Free;
end;
end;
function TTDS5Command.GetMaxBatchSize:Integer;
begin
Result:=10;
end;
procedure TTDS5Command.OOQC0O00Q0(OQOCC000Q0,OCOCC000Q0:integer;const O0QCC000Q0:variant);
var
OOQCC000Q0:TParamDesc;
begin
if(OQOCC000Q0>=0)and(OQOCC000Q0<Params.Count)then begin
OOQCC000Q0:=Params[OQOCC000Q0];
if OOQCC000Q0.GetParamType in[pdResult,pdInputOutput,pdOutput]then
case OOQCC000Q0.GetDataType of
dtString:
if OOQCC000Q0.GetSubDataType in[dtFixedChar,dtFixedWideChar,O0CQ0000Q0]then
if FTrimFixedChar then
OOQCC000Q0.ItemValue[OCOCC000Q0]:=TrimRight(O0QCC000Q0)
else
OOQCC000Q0.ItemValue[OCOCC000Q0]:=O0QCC000Q0
else
OOQCC000Q0.ItemValue[OCOCC000Q0]:=TrimRight(O0QCC000Q0);
dtFixedChar:
if FTrimFixedChar then
OOQCC000Q0.ItemValue[OCOCC000Q0]:=TrimRight(O0QCC000Q0)
else
OOQCC000Q0.ItemValue[OCOCC000Q0]:=O0QCC000Q0;
dtWideString:
if OOQCC000Q0.GetSubDataType in[dtFixedChar,dtFixedWideChar,O0CQ0000Q0]then
if FTrimFixedChar then
OOQCC000Q0.ItemValue[OCOCC000Q0]:=TrimRight(O0QCC000Q0)
else
OOQCC000Q0.ItemValue[OCOCC000Q0]:=O0QCC000Q0
else
OOQCC000Q0.ItemValue[OCOCC000Q0]:=TrimRight(O0QCC000Q0);
dtFixedWideChar:
if FTrimFixedChar then
OOQCC000Q0.ItemValue[OCOCC000Q0]:=TrimRight(O0QCC000Q0)
else
OOQCC000Q0.ItemValue[OCOCC000Q0]:=O0QCC000Q0;
else
OOQCC000Q0.ItemValue[OCOCC000Q0]:=O0QCC000Q0;
end
else
OOQCC000Q0.ItemValue[OCOCC000Q0]:=O0QCC000Q0;
end;
end;
procedure TTDS5Command.OQCO0O00Q0;
var
OQQCC000Q0:TTDS5Command;
OCQCC000Q0:TParamDesc;
O0CCC000Q0,OOCCC000Q0,OQCCC000Q0,
OCCCC000Q0,
O000C000Q0:Integer;
OO00C000Q0:Word;
OQ00C000Q0:OQOQQCQOQ0;
OC00C000Q0:Word;
begin
inherited;
OQCQ0O00Q0.OCQ00OQOQ0:=Component;
OQCQ0O00Q0.O0C00OQOQ0:=GetParserClass;
OQCQ0O00Q0.OCOO0OQOQ0:=FRequestResultSet;
OQCQ0O00Q0.OQQ00OQOQ0:=True;
OQCQ0O00Q0.OQC00OQOQ0:=SQL;
if(FParsedSQLType=qtSelect)and AddForBrowseToSQL then
OQCQ0O00Q0.OQC00OQOQ0:=OQCQ0O00Q0.OQC00OQOQ0+' FOR BROWSE';
if FParsedSQLType=qtUnparsed then
ParseSQLType;
OQQCC000Q0:=TTDS5Command(GetBatchOwner);
if OQQCC000Q0=nil then begin
OCCCC000Q0:=0;
O000C000Q0:=FParams.Count
end
else begin
OCCCC000Q0:=OQQCC000Q0.FParamsInfo.Count;
O000C000Q0:=OCCCC000Q0*FBatchIters;
end;
SetLength(OQCQ0O00Q0.OC00QQQOQ0,O000C000Q0);
for O0CCC000Q0:=0 to O000C000Q0-1 do begin
if OQQCC000Q0=nil then begin
OQCCC000Q0:=O0CCC000Q0;
OOCCC000Q0:=0;
OCQCC000Q0:=FParams[OQCCC000Q0];
end
else begin
OQCCC000Q0:=O0CCC000Q0 mod OCCCC000Q0;
OOCCC000Q0:=FBatchOffset+O0CCC000Q0 div OCCCC000Q0;
OCQCC000Q0:=OQQCC000Q0.FParamsInfo[OQCCC000Q0].ParamRef;
end;
OQ00C000Q0:=@OQCQ0O00Q0.OC00QQQOQ0[O0CCC000Q0];
OQ00C000Q0.OOQQQCQOQ0:=OQCCC000Q0;
OQ00C000Q0.OQQQQCQOQ0:=OOCCC000Q0;
OQ00C000Q0.O0QQQCQOQ0:=OCQCC000Q0.GetName;
OQ00C000Q0.OCQQQCQOQ0:=OCQCC000Q0.GetParamType;
OQ00C000Q0.OQCQQCQOQ0:=OCQCC000Q0.GetIsBound;
OQ00C000Q0.O0CQQCQOQ0:=OCQCC000Q0.GetSize;
OQ00C000Q0.OOCQQCQOQ0:=OCQCC000Q0.GetScale;
OC00C000Q0:=OCQCC000Q0.GetDataType;
OQ00C000Q0.O00CQCQOQ0:=OO00QCCCQ0[OC00C000Q0];
if(OC00C000Q0=dtSQLTimeStamp)or(OCQCC000Q0.GetSubDataType=OQCQ0000Q0)then
case OC00C000Q0 of
dtSQLTimeStamp,dtDateTime:
OQ00C000Q0.O00CQCQOQ0:=OOCQOQCOQ0;
dtTime:
OQ00C000Q0.O00CQCQOQ0:=OQCQOQCOQ0;
else
raise Exception.CreateFmt('Unknown DataType %d for bigdatetime types',[OC00C000Q0]);
end;
if(OQ00C000Q0.O00CQCQOQ0=O0QQOQCOQ0)then
if not(VarIsNull(OCQCC000Q0.Value)or VarIsEmpty(OCQCC000Q0.Value))and(VarType(OCQCC000Q0.Value)and(varArray or varByRef)=0)then
if VarIsSQLTimeStamp(OCQCC000Q0.Value)then
OQ00C000Q0.O00CQCQOQ0:=OOCQOQCOQ0
else if(TDateTime(OCQCC000Q0.Value)<OOCCO0COQ0)or(TDateTime(OCQCC000Q0.Value)>OQCCO0COQ0)then
OQ00C000Q0.O00CQCQOQ0:=OOCQOQCOQ0;
OO00C000Q0:=OCQCC000Q0.GetDataType;
OQ00C000Q0.OO0CQCQOQ0:=OQ00QCCCQ0[OO00C000Q0];
case OO00C000Q0 of
dtFixedChar,dtString,dtExtString,dtMemo,dtXML:begin
if OQ00C000Q0.O00CQCQOQ0=OOO0OOCOQ0 then
OQ00C000Q0.OO0CQCQOQ0:=O00COQCOQ0;
end;
dtFixedWideChar,dtWideString,dtExtWideString,dtWideMemo:begin
if OQ00C000Q0.O00CQCQOQ0 in[OO0OQCCOQ0,O00OOOCOQ0,OC0OOOCOQ0]then begin
case OO00C000Q0 of
dtFixedWideChar:
OQ00C000Q0.OO0CQCQOQ0:=OQQ0OQCOQ0;
dtWideString,dtExtWideString:
OQ00C000Q0.OO0CQCQOQ0:=OCQ0OQCOQ0;
else
raise Exception.CreateFmt('SetCmdContext: unknown DataType %d',[OO00C000Q0]);
end;
end
else
if(OQ00C000Q0.O00CQCQOQ0=OC0OOOCOQ0)and(OO00C000Q0 in[dtExtWideString,dtWideMemo])then
OQ00C000Q0.OO0CQCQOQ0:=OCQ0OQCOQ0
else
if OQ00C000Q0.O00CQCQOQ0=OOO0OOCOQ0 then
OQ00C000Q0.OO0CQCQOQ0:=OCQ0OQCOQ0;
end;
end;
end;
if OQQCC000Q0=nil then begin
OQCQ0O00Q0.OQQO0OQOQ0:=OOOC0O00Q0;
OQCQ0O00Q0.OCQO0OQOQ0:=OOQC0O00Q0;
OQCQ0O00Q0.O0CO0OQOQ0:=OOCC0O00Q0;
OQCQ0O00Q0.OOCO0OQOQ0:=O0000O00Q0;
end
else begin
OQCQ0O00Q0.OQQO0OQOQ0:=OQQCC000Q0.OOOC0O00Q0;
OQCQ0O00Q0.OCQO0OQOQ0:=OQQCC000Q0.OOQC0O00Q0;
OQCQ0O00Q0.O0CO0OQOQ0:=OQQCC000Q0.OOCC0O00Q0;
OQCQ0O00Q0.OOCO0OQOQ0:=OQQCC000Q0.O0000O00Q0;
end;
end;
procedure TTDS5Command.O0QO0O00Q0;
function O0O0C000Q0:boolean;
var
OOO0C000Q0:integer;
begin
if OQCQ0O00Q0.OC00QQQOQ0=nil then begin
Result:=False;
Exit;
end;
Result:=True;
for OOO0C000Q0:=0 to High(OQCQ0O00Q0.OC00QQQOQ0)do
if OQCQ0O00Q0.OC00QQQOQ0[OOO0C000Q0].O00CQCQOQ0=OOO0OOCOQ0 then begin
Result:=False;
Break;
end;
end;
var
OQO0C000Q0:boolean;
OCO0C000Q0:string;
begin
if OQ0C0O00Q0 then
OQCQ0O00Q0.OOQC0OQOQ0(OQCQ0O00Q0.OQC00OQOQ0)
else if FIsSProc and OO000000Q0 then
OQOQC000Q0
else if FIsSProc and(O00C0O00Q0<>'')then
OQCQ0O00Q0.OOQC0OQOQ0(O00C0O00Q0)
else if OO0C0O00Q0 and(Params.Count>0)then begin
OCO0C000Q0:=OQCQCO00Q0(FSQL,OQO0C000Q0);
if OQO0C000Q0 then begin
if OCO0C000Q0='' then
raise Exception.Create('spName is empty');
OQCQ0O00Q0.OOQC0OQOQ0(OCO0C000Q0);
end
else
OQCQ0O00Q0.OCOC0OQOQ0(OOCQ0O00Q0);
end
else if OCCQ0O00Q0 and O0O0C000Q0 then
OQCQ0O00Q0.OCQC0OQOQ0(OQCC0OCOQ0,O0CQ0O00Q0)
else
OQCQ0O00Q0.OCOC0OQOQ0(OOCQ0O00Q0);
end;
function TTDS5Command.OOQO0O00Q0:integer;
begin
OCCCQCCCQ0.Enter;
try
Inc(OQCCQCCCQ0);
Result:=OQCCQCCCQ0;
finally
OCCCQCCCQ0.Leave;
end;
end;
function TTDS5Command.O0CO0O00Q0:integer;
begin
Result:=OOCC0OCOQ0;
end;
function TTDS5Command.OOCO0O00Q0:integer;
begin
Result:=OCCC0OCOQ0;
end;
function OC00QCCCQ0(const O0O0QCCCQ0:string;OOO0QCCCQ0:TTDS5RecordSet):integer;
var
OQO0QCCCQ0:integer;
begin
for OQO0QCCCQ0:=0 to OOO0QCCCQ0.Fields.Count-1 do
if OOO0QCCCQ0.Fields[OQO0QCCCQ0].Name=O0O0QCCCQ0 then begin
Result:=OQO0QCCCQ0;
Exit;
end;
raise Exception.CreateFmt('GetFieldIndexByName: field %s not found',[O0O0QCCCQ0]);
end;
function OCO0QCCCQ0(const O0Q0QCCCQ0:string;OOQ0QCCCQ0:TTDS5RecordSet):Word;
var
OQQ0QCCCQ0:integer;
begin
for OQQ0QCCCQ0:=0 to OOQ0QCCCQ0.Fields.Count-1 do
if OOQ0QCCCQ0.Fields[OQQ0QCCCQ0].Name=O0Q0QCCCQ0 then begin
Result:=OOQ0QCCCQ0.Fields[OQQ0QCCCQ0].DataType;
Exit;
end;
raise Exception.CreateFmt('GetFieldDataTypeByName: field %s not found',[O0Q0QCCCQ0]);
end;
function OCQ0QCCCQ0(
const O0C0QCCCQ0:Integer;
const OOC0QCCCQ0,OQC0QCCCQ0:boolean;
const OCC0QCCCQ0,O00OQCCCQ0,OO0OQCCCQ0:boolean;
{$IFDEF LITE}
const OQ0QQQOCQ0,OC0QQQOCQ0:integer;
{$ENDIF}
const OQ0OQCCCQ0,OC0OQCCCQ0:integer;
const O0OOQCCCQ0,OOOOQCCCQ0:boolean;
const OQOOQCCCQ0:boolean;
var OCOOQCCCQ0:word):boolean;
begin
Result:=True;
case O0C0QCCCQ0 of
OO000QCOQ0:
OCOOQCCCQ0:=dtBoolean;
OQCO0QCOQ0:
OCOOQCCCQ0:=dtInt8;
OQ000QCOQ0:
OCOOQCCCQ0:=dtUInt8;
O0QO0QCOQ0:
OCOOQCCCQ0:=dtInt16;
OOQO0QCOQ0:
OCOOQCCCQ0:=dtInt32;
OOCC0QCOQ0:
OCOOQCCCQ0:=dtUInt32;
OCCO0QCOQ0:
OCOOQCCCQ0:=dtInt64;
O0O00QCOQ0:
OCOOQCCCQ0:=dtUInt64;
OCOO0QCOQ0:
if OO0OQCCCQ0 and OCC0QCCCQ0 and(OQ0OQCCCQ0<=MaxBCDPrecision-MaxBCDScale+1)and(OC0OQCCCQ0<=MaxBCDScale)then
OCOOQCCCQ0:=dtBCD
else
{$IFDEF VER6P}
if O00OQCCCQ0 then begin
{$IFDEF LITE}
if(OQ0QQQOCQ0>0)and(OQ0OQCCCQ0<=MaxBCDPrecision-MaxBCDScale)and
(OQ0OQCCCQ0<=OQ0QQQOCQ0)and(OC0OQCCCQ0<=OC0QQQOCQ0)then
OCOOQCCCQ0:=dtBCD
else
{$ENDIF}
OCOOQCCCQ0:=dtFmtBCD;
end
else
{$ENDIF}
if not OO0OQCCCQ0 and OCC0QCCCQ0 then
OCOOQCCCQ0:=dtBCD
else
OCOOQCCCQ0:=dtFloat;
OQQO0QCOQ0:
OCOOQCCCQ0:=dtSingle;
OCQO0QCOQ0,O0000QCOQ0:
OCOOQCCCQ0:=dtFloat;
OQOO0QCOQ0:
OCOOQCCCQ0:=dtCurrency;
O0Q00QCOQ0,OCQ00QCOQ0:
{$IFNDEF FPC}
OCOOQCCCQ0:=dtSQLTimeStamp;
{$ELSE}
OCOOQCCCQ0:=dtDateTime;
{$ENDIF}
OQ0O0QCOQ0,OQQC0QCOQ0,OO0O0QCOQ0:begin
if OOC0QCCCQ0 then
OCOOQCCCQ0:=dtMemo
else
OCOOQCCCQ0:=dtString;
end;
OC0O0QCOQ0,O0OO0QCOQ0,OOOO0QCOQ0:begin
if OOC0QCCCQ0 then begin
if O0OOQCCCQ0 and OOOOQCCCQ0 then
OCOOQCCCQ0:=dtWideMemo
else
OCOOQCCCQ0:=dtMemo;
end
else
if O0OOQCCCQ0 then
OCOOQCCCQ0:=dtWideString
else
OCOOQCCCQ0:=dtString;
end;
OOO00QCOQ0,OO0QCQCOQ0,OQ0QCQCOQ0:begin
if OOC0QCCCQ0 then
OCOOQCCCQ0:=dtBlob
else
if OQC0QCCCQ0 then
OCOOQCCCQ0:=dtBytes
else
OCOOQCCCQ0:=dtVarBytes;
end;
O0QQCQCOQ0:
OCOOQCCCQ0:=dtGuid;
OOQQCQCOQ0:
{$IFDEF LITE}
OCOOQCCCQ0:=dtString;
{$ELSE}
OCOOQCCCQ0:=dtVariant;
{$ENDIF}
OCQQCQCOQ0:
OCOOQCCCQ0:=dtMemo;
OQQQCQCOQ0:
OCOOQCCCQ0:=dtBlob;
OOQ00QCOQ0:
OCOOQCCCQ0:=dtDate;
OQQ00QCOQ0,OCO00QCOQ0:
OCOOQCCCQ0:=dtTime;
else
Result:=False;
end;
end;
function O0QOQCCCQ0(const OOQOQCCCQ0:Word):TParamDirection;
begin
case OOQOQCCCQ0 of
1:
Result:=pdInput;
4:
Result:=pdInputOutput;
5:
Result:=pdResult;
else begin
Assert(False,Format('Invalid value %d',[OOQOQCCCQ0]));
Result:=pdUnknown;
end;
end;
end;
function TTDS5Command.AddForBrowseToSQL:boolean;
begin
Result:=OCCC0000Q0 and O0000000Q0;
end;
function TTDS5Command.ParseSQL(const OQ0QQ000Q0:string;OC0QQ000Q0:TParamDescs;const O0OQQ000Q0:string=''):string;
var
OOOQQ000Q0:TSQLParser;
OQOQQ000Q0,OCOQQ000Q0:Integer;
O0QQQ000Q0:string;
OOQQQ000Q0:TParamDesc;
begin
if O0OQQ000Q0<>'' then
Result:=inherited ParseSQL(OQ0QQ000Q0,nil,O0OQQ000Q0)
else
Result:=OQ0QQ000Q0;
FParamsInfo.Clear;
if FScanParams and(OC0QQ000Q0<>nil)then
OC0QQ000Q0.Clear;
FParsedSQLType:=qtUnknown;
OOOQQ000Q0:=GetParserClass.Create(Result);
try
OOOQQ000Q0.OmitBlank:=False;
OOOQQ000Q0.OmitComment:=True;
OOOQQ000Q0.QuotedString:=True;
OOOQQ000Q0.DecSeparator:='.';
O0000000Q0:=True;
FParsedSQLType:=qtUnknown;
while True do begin
OQOQQ000Q0:=OOOQQ000Q0.GetNext(O0QQQ000Q0);
case OQOQQ000Q0 of
lcEnd:
break;
lxFOR,lxDESC,lxUNION:
O0000000Q0:=False;
lxColon:begin
OCOQQ000Q0:=OQOQQ000Q0;
OQOQQ000Q0:=OOOQQ000Q0.GetNext(O0QQQ000Q0);
if(OQOQQ000Q0=lcIdent)or(OQOQQ000Q0=lcNumber)or(OQOQQ000Q0>=lxSQLFirst)then begin
if OCOQQ000Q0=lxColon then
Result[OOOQQ000Q0.PrevPos]:='@';
if FScanParams then begin
OOQQQ000Q0:=AddParam;
OOQQQ000Q0.SetName(O0QQQ000Q0);
end
else if(OC0QQ000Q0<>nil)and(OC0QQ000Q0.Count>FParamsInfo.Count)then
OOQQQ000Q0:=OC0QQ000Q0[FParamsInfo.Count]
else
OOQQQ000Q0:=nil;
AddParamPosition(O0QQQ000Q0,OOOQQ000Q0.PrevPos,OOOQQ000Q0.CurrPos+1,OOQQQ000Q0);
end;
end;
else begin
if FParsedSQLType=qtUnknown then
case OQOQQ000Q0 of
lxDECLARE:
FParsedSQLType:=qtExecuteBlock;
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
end
else if(FParsedSQLType=qtSelect)and(OQOQQ000Q0=lxINTO)then
FParsedSQLType:=qtSelectInto;
end;
end;
end;
finally
OOOQQ000Q0.Free;
end;
end;
procedure TTDS5Command.OQ000000Q0(const OC000000Q0:string;var O0O00000Q0:string;const OOO00000Q0:string;OQO00000Q0:integer;OCO00000Q0:boolean);
var
O0Q00000Q0:TTDS5RecordSet;
function OOQ00000Q0(OQQ00000Q0:IntPtr;OCQ00000Q0:TTDS5RecordSet;const O0C00000Q0:string;OOC00000Q0:Integer):string;
var
OQC00000Q0:Word;
OCC00000Q0:Pointer;
begin
OQC00000Q0:=OCO0QCCCQ0(O0C00000Q0,OCQ00000Q0);
case OQC00000Q0 of
dtString:
Result:=string(Marshal.PtrToStringAnsi(PtrOffset(OQQ00000Q0,OOC00000Q0)));
dtExtString:begin
OCC00000Q0:=PtrOffset(OQQ00000Q0,OOC00000Q0);
OCC00000Q0:=Marshal.ReadIntPtr(OCC00000Q0);
Result:=string(Marshal.PtrToStringAnsi(OCC00000Q0));
end;
dtWideString:
Result:=string(Marshal.PtrToStringUni(PtrOffset(OQQ00000Q0,OOC00000Q0)));
dtExtWideString:begin
OCC00000Q0:=PtrOffset(OQQ00000Q0,OOC00000Q0);
OCC00000Q0:=Marshal.ReadIntPtr(OCC00000Q0);
Result:=string(Marshal.PtrToStringUni(OCC00000Q0));
end
else
raise Exception.CreateFmt('Unknown FDT type %d',[OQC00000Q0]);
end;
end;
function O00O0000Q0(OO0O0000Q0:IntPtr;OQ0O0000Q0:TTDS5RecordSet;OC0O0000Q0:integer):Boolean;
begin
Result:=(Cardinal(Marshal.ReadByte(OO0O0000Q0,OQ0O0000Q0.DataSize+OC0O0000Q0))and 1)<>0;
end;
procedure O0OO0000Q0;
var
OOOO0000Q0,OQOO0000Q0,OCOO0000Q0,O0QO0000Q0,OOQO0000Q0,OQQO0000Q0:integer;
OCQO0000Q0:TParamDesc;
O0CO0000Q0:TParamDirection;
OOCO0000Q0,OQCO0000Q0:string;
OCCO0000Q0:word;
O00QC000Q0:Boolean;
OO0QC000Q0:IntPtr;
OQ0QC000Q0:string;
OC0QC000Q0:Integer;
O0OQC000Q0:integer;
begin
FParams.Clear;
OOOO0000Q0:=O0Q00000Q0.GetFieldOffsetByName('COLUMN_NAME');
OQOO0000Q0:=O0Q00000Q0.GetFieldOffsetByName('TYPE_NAME');
OCOO0000Q0:=O0Q00000Q0.GetFieldOffsetByName('COLUMN_TYPE');
OOQO0000Q0:=O0Q00000Q0.GetFieldOffsetByName('DATA_TYPE');
if not OCO00000Q0 then begin
O0QO0000Q0:=O0Q00000Q0.GetFieldOffsetByName('COLUMN_DEF');
OQQO0000Q0:=O0Q00000Q0.GetFieldOffsetByName('BUFFER_LENGTH');
end
else begin
O0QO0000Q0:=0;
OQQO0000Q0:=O0Q00000Q0.GetFieldOffsetByName('LENGTH');
end;
OO0QC000Q0:=nil;
O0Q00000Q0.AllocRecBuf(OO0QC000Q0);
try
while True do begin
O0Q00000Q0.GetNextRecord(OO0QC000Q0);
if O0Q00000Q0.Eof then
Break;
O0OQC000Q0:=Marshal.ReadInt32(OO0QC000Q0,OQQO0000Q0);
O00QC000Q0:=O0OQC000Q0=0;
OOCO0000Q0:=OOQ00000Q0(OO0QC000Q0,O0Q00000Q0,'TYPE_NAME',OQOO0000Q0);
OC0QC000Q0:=Marshal.ReadInt16(OO0QC000Q0,OOQO0000Q0);
if OOCO0000Q0='decimal' then
OC0QC000Q0:=2;
if OCQ0QCCCQ0(OC0QC000Q0,O00QC000Q0,OOCO0000Q0<>'varbinary',
CalcEnableBCD,CalcEnableFMTBCD,False,{$IFDEF LITE}0,0,{$ENDIF} 0,0,
True,True,True,OCCO0000Q0)
then begin
O0CO0000Q0:=O0QOQCCCQ0(Marshal.ReadInt16(OO0QC000Q0,OCOO0000Q0));
OQCO0000Q0:=GetParamNameWODog(OOQ00000Q0(OO0QC000Q0,O0Q00000Q0,'COLUMN_NAME',OOOO0000Q0));
if OQCO0000Q0='RETURN_VALUE' then
O0CO0000Q0:=pdResult;
OCQO0000Q0:=TParamDesc.Create;
FParams.Add(OCQO0000Q0);
OCQO0000Q0.SetParamType(O0CO0000Q0);
OCQO0000Q0.SetDataType(OCCO0000Q0);
OCQO0000Q0.SetName(OQCO0000Q0);
if not OCO00000Q0 and not O00O0000Q0(OO0QC000Q0,O0Q00000Q0,OC00QCCCQ0('COLUMN_DEF',O0Q00000Q0))then begin
OQ0QC000Q0:=OOQ00000Q0(OO0QC000Q0,O0Q00000Q0,'COLUMN_DEF',O0QO0000Q0);
OCQO0000Q0.SetValue(OQ0QC000Q0);
end;
if OC0C0O00Q0(OCQO0000Q0)then
OCQO0000Q0.SetParamType(pdInput);
OCQO0000Q0.SetSize(Marshal.ReadInt32(OO0QC000Q0,OQQO0000Q0));
{$IFDEF LOG_PACKETS}
AddToLog(Format('DescribeParams: %s, TypeName %s, ParamType %d, sqldt %d, DataType %s, size %d',
[OCQO0000Q0.GetName,OOCO0000Q0,Integer(OCQO0000Q0.GetParamType),OC0QC000Q0,DataTypeToName[OCCO0000Q0],OCQO0000Q0.GetSize]));
{$ENDIF}
end
else
raise Exception.CreateFmt('Unknown field type "%s" (OLE DB code = %Xh)',[OOCO0000Q0,OC0QC000Q0]);
end;
finally
if OO0QC000Q0<>nil then
O0Q00000Q0.FreeRecBuf(OO0QC000Q0);
end;
end;
var
OOOQC000Q0:TTDS5Command;
begin
O0Q00000Q0:=TTDS5RecordSet.Create;
try
O0Q00000Q0.SetConnection(FConnection);
O0Q00000Q0.SetProp(prFetchAll,True);
if not OCO00000Q0 then begin
O0Q00000Q0.OCO0CO00Q0.SQL:='sp_odbc_getprocedurecolumns';
if OC000000Q0<>'' then
O0Q00000Q0.OCO0CO00Q0.SQL:=OC000000Q0+'..'+O0Q00000Q0.OCO0CO00Q0.SQL;
if O0O00000Q0='' then
O0O00000Q0:='dbo';
OOOQC000Q0:=TTDS5Command(O0Q00000Q0.GetCommand);
TTDS5Command(O0Q00000Q0.GetCommand).OQ0C0O00Q0:=True;
try
OOOQC000Q0.OC000O00Q0(0,'RETURN_VALUE',pdResult,dtInteger,Unassigned);
if OQO00000Q0>1 then
OOOQC000Q0.OC000O00Q0(1,'procedure_name',pdInput,dtString,AnsiString(OOO00000Q0+';'+IntToStr(OQO00000Q0)))
else
OOOQC000Q0.OC000O00Q0(1,'procedure_name',pdInput,dtString,AnsiString(OOO00000Q0));
OOOQC000Q0.OC000O00Q0(2,'procedure_owner',pdInput,dtString,AnsiString(O0O00000Q0));
OOOQC000Q0.OC000O00Q0(3,'procedure_qualifier',pdInput,dtString,AnsiString(OC000000Q0));
O0Q00000Q0.Open;
finally
OOOQC000Q0.OQQ00O00Q0(0,4);
end;
end
else begin
O0Q00000Q0.OCO0CO00Q0.SQL:='sp_jdbc_getfunctioncolumns';
if OC000000Q0<>'' then
O0Q00000Q0.OCO0CO00Q0.SQL:=OC000000Q0+'..'+O0Q00000Q0.OCO0CO00Q0.SQL;
if O0O00000Q0='' then
O0O00000Q0:='dbo';
OOOQC000Q0:=TTDS5Command(O0Q00000Q0.GetCommand);
TTDS5Command(O0Q00000Q0.GetCommand).OQ0C0O00Q0:=True;
try
OOOQC000Q0.OC000O00Q0(0,'RETURN_VALUE',pdResult,dtInteger,Unassigned);
OOOQC000Q0.OC000O00Q0(1,'fn_qualifier',pdInput,dtString,AnsiString(OC000000Q0));
OOOQC000Q0.OC000O00Q0(2,'fn_owner',pdInput,dtString,AnsiString(O0O00000Q0));
if OQO00000Q0>1 then
OOOQC000Q0.OC000O00Q0(3,'fn_name',pdInput,dtString,AnsiString(OOO00000Q0+';'+IntToStr(OQO00000Q0)))
else
OOOQC000Q0.OC000O00Q0(3,'fn_name',pdInput,dtString,AnsiString(OOO00000Q0));
O0Q00000Q0.Open;
finally
OOOQC000Q0.OQQ00O00Q0(0,4);
end;
end;
O0OO0000Q0;
finally
TTDS5Command(O0Q00000Q0.GetCommand).OQ0C0O00Q0:=False;
O0Q00000Q0.Close;
O0Q00000Q0.Free;
end;
end;
function TTDS5Command.CreateProcCall(const OQQQQ000Q0:string;OCQQQ000Q0,O0CQQ000Q0:Boolean):string;
procedure OOCQQ000Q0(const OQCQQ000Q0:string;var OCCQQ000Q0,O00CQ000Q0:string;var OO0CQ000Q0:integer);
var
OQ0CQ000Q0:string;
begin
OQ0CQ000Q0:='%s';
if OO0CQ000Q0<>0 then
OQ0CQ000Q0:=OQ0CQ000Q0+', ';
OQ0CQ000Q0:=OQ0CQ000Q0+'%s%s';
OCCQQ000Q0:=Format(OQ0CQ000Q0,[OCCQQ000Q0,'@',OQCQQ000Q0]);
O00CQ000Q0:=Format(OQ0CQ000Q0,[O00CQ000Q0,':',OQCQQ000Q0]);
Inc(OO0CQ000Q0);
end;
var
OC0CQ000Q0,O0OCQ000Q0,OOOCQ000Q0,OQOCQ000Q0:integer;
OCOCQ000Q0,O0QCQ000Q0,OOQCQ000Q0,OQQCQ000Q0:string;
OCQCQ000Q0:Integer;
O0CCQ000Q0,OOCCQ000Q0,OQCCQ000Q0,OCCCQ000Q0,O000Q000Q0,OO00Q000Q0:string;
OQ00Q000Q0,OC00Q000Q0:string;
begin
if FConnection=nil then
raise Exception.Create(SConnectionNotDefined);
O00C0O00Q0:=OQQQQ000Q0;
FConnection.Connect('');
OO000000Q0:=False;
if OCQQQ000Q0 then begin
O00QCO00Q0(False,OQQCQ000Q0,OCOCQ000Q0,O0QCQ000Q0,OOQCQ000Q0,OCQCQ000Q0);
OQ000000Q0(OCOCQ000Q0,O0QCQ000Q0,OOQCQ000Q0,OCQCQ000Q0,False);
if(FParams.Count=0)and(OCOCQ000Q0='')then begin
O0CCQ000Q0:=LowerCase(Copy(OQQQQ000Q0,1,3));
if(O0CCQ000Q0='sp_')or(O0CCQ000Q0='xp_')then
OQ000000Q0(OQQCQ000Q0,O0QCQ000Q0,OOQCQ000Q0,OCQCQ000Q0,False);
end;
if FParams.Count=0 then begin
OQ000000Q0(OCOCQ000Q0,O0QCQ000Q0,OOQCQ000Q0,OCQCQ000Q0,True);
if(FParams.Count=0)and(OCOCQ000Q0='')then begin
O0CCQ000Q0:=LowerCase(Copy(OQQQQ000Q0,1,3));
if(O0CCQ000Q0='sp_')or(O0CCQ000Q0='xp_')then
OQ000000Q0(OQQCQ000Q0,O0QCQ000Q0,OOQCQ000Q0,OCQCQ000Q0,True);
end;
OO000000Q0:=FParams.Count>0;
end;
end;
OOQCQ000Q0:=OQQQQ000Q0;
ParseProcName(OOQCQ000Q0,OC00Q000Q0);
OOCCQ000Q0:=SQLInfo.NormalizeName(OOQCQ000Q0,'[',']');
if OC00Q000Q0<>'' then
OOCCQ000Q0:=OOCCQ000Q0+';'+OC00Q000Q0;
OOOCQ000Q0:=0;
OQOCQ000Q0:=0;
OQCCQ000Q0:='';
OCCCQ000Q0:='';
O000Q000Q0:='';
OO00Q000Q0:='';
OQCQ0O00Q0.OO00QQQOQ0:=nil;
O0OCQ000Q0:=1;
for OC0CQ000Q0:=0 to FParams.Count-1 do begin
OQ00Q000Q0:=FParams[OC0CQ000Q0].GetName;
if OQ00Q000Q0='' then begin
OQ00Q000Q0:=Format('p%d',[O0OCQ000Q0]);
Inc(O0OCQ000Q0);
end;
if FParams[OC0CQ000Q0].GetParamType=pdResult then
OOCQQ000Q0(OQ00Q000Q0,OCCCQ000Q0,OO00Q000Q0,OQOCQ000Q0)
else
if not(OO000000Q0 and(OQ00Q000Q0='RETURN_VALUE'))then
OOCQQ000Q0(OQ00Q000Q0,OQCCQ000Q0,O000Q000Q0,OOOCQ000Q0);
end;
if OO000000Q0 then begin
FSQL:=Format('SELECT %s.%s(%s)',[O0QCQ000Q0,OOCCQ000Q0,OQCCQ000Q0]);
Result:=Format('SELECT %s.%s(%s)',[O0QCQ000Q0,OOCCQ000Q0,O000Q000Q0]);
end
else
if OCCCQ000Q0<>'' then begin
FSQL:=Format('EXEC %s = %s %s',[OCCCQ000Q0,OOCCQ000Q0,OQCCQ000Q0]);
Result:=Format('EXEC %s = %s %s',[OO00Q000Q0,OOCCQ000Q0,O000Q000Q0]);
end
else begin
FSQL:=Format('EXEC %s %s',[OOCCQ000Q0,OQCCQ000Q0]);
Result:=Format('EXEC %s %s',[OOCCQ000Q0,O000Q000Q0]);
end;
FUserSQL:=Result;
{$IFDEF LOG_PACKETS}
AddToLog('CreateProcCall FSQL "'+FSQL+'"');
AddToLog('CreateProcCall Result "'+Result+'"');
{$ENDIF}
end;
procedure TTDS5Command.OQOQC000Q0;
var
OCOQC000Q0:TTDS5RecordSet;
O0QQC000Q0,OOQQC000Q0:integer;
OQQQC000Q0,OCQQC000Q0:TParamDesc;
O0CQC000Q0:TFieldDesc;
OOCQC000Q0:IntPtr;
OQCQC000Q0:Variant;
OCCQC000Q0:TSharedObject;
O00CC000Q0:TBlob;
OO0CC000Q0:integer;
begin
OCOQC000Q0:=TTDS5RecordSet.Create;
OCOQC000Q0.SetTrimFixedChar(Self.FTrimFixedChar);
try
OCOQC000Q0.SetConnection(FConnection);
OCOQC000Q0.GetCommand.SetSQL(Self.SQL);
OCOQC000Q0.GetCommand.Params.Clear;
for O0QQC000Q0:=0 to Self.Params.Count-1 do begin
OCQQC000Q0:=Self.Params[O0QQC000Q0];
OQQQC000Q0:=TParamDesc.Create;
OQQQC000Q0.SetNull(OCQQC000Q0.GetNull);
OQQQC000Q0.SetName(OCQQC000Q0.GetName);
OQQQC000Q0.SetParamType(OCQQC000Q0.GetParamType);
OQQQC000Q0.SetIsBound(OCQQC000Q0.GetIsBound);
OQQQC000Q0.SetSize(OCQQC000Q0.GetSize);
OQQQC000Q0.SetScale(OCQQC000Q0.GetScale);
OQQQC000Q0.SetDataType(OCQQC000Q0.GetDataType);
OQQQC000Q0.SetSubDataType(OCQQC000Q0.GetSubDataType);
OQQQC000Q0.Value:=Self.Params[O0QQC000Q0].Value;
OCOQC000Q0.GetCommand.Params.Add(OQQQC000Q0);
end;
OCOQC000Q0.SetProp(prFetchRows,1);
OCOQC000Q0.SetProp(prFlatBuffers,False);
OCOQC000Q0.Open;
OCOQC000Q0.AllocRecBuf(IntPtr(OOCQC000Q0));
try
OO0CC000Q0:=0;
repeat
OCOQC000Q0.GetNextRecord(OOCQC000Q0);
if OCOQC000Q0.Eof then
Exit;
OOQQC000Q0:=0;
for O0QQC000Q0:=0 to Self.Params.Count-1 do begin
OQQQC000Q0:=TParamDesc(FParams[O0QQC000Q0]);
Assert(OQQQC000Q0<>nil);
if OQQQC000Q0.GetParamType in[pdOutput,pdInputOutput,pdResult]then begin
if OOQQC000Q0>=OCOQC000Q0.Fields.Count then
break;
repeat
O0CQC000Q0:=OCOQC000Q0.Fields[OOQQC000Q0];
Inc(OOQQC000Q0);
until O0CQC000Q0.ParentField=nil;
if OCOQC000Q0.GetNull(O0CQC000Q0,OOCQC000Q0)then
OQQQC000Q0.ItemNull[OO0CC000Q0]:=True
else begin
OQQQC000Q0.SetNull(False);
OQQQC000Q0.ItemNull[OO0CC000Q0]:=False;
if O0CQC000Q0.IsComplex and
not(O0CQC000Q0.DataType in[dtExtString,dtExtWideString])
then begin
OCCQC000Q0:=OCOQC000Q0.GetBlob(O0CQC000Q0,OOCQC000Q0);
case O0CQC000Q0.DataType of
dtBlob,dtMemo,dtWideMemo:begin
if OQQQC000Q0.GetDataType=dtString then
OQQQC000Q0.ItemValue[OO0CC000Q0]:=TBlob(OCCQC000Q0).AsString
else
if OQQQC000Q0.GetDataType=dtWideString then
OQQQC000Q0.ItemValue[OO0CC000Q0]:=TBlob(OCCQC000Q0).AsWideString
else begin
O00CC000Q0:=TBlob(TVarData(OQQQC000Q0.ItemValue[OO0CC000Q0]).VPointer);
O00CC000Q0.Assign(TBlob(OCCQC000Q0));
end;
end;
end
end
else begin
OCOQC000Q0.GetFieldAsVariant(O0CQC000Q0,OOCQC000Q0,OQCQC000Q0);
OQQQC000Q0.ItemValue[OO0CC000Q0]:=OQCQC000Q0;
end;
end;
end;
end;
Inc(OO0CC000Q0);
until False;
finally
Marshal.FreeHGlobal(OOCQC000Q0);
OCOQC000Q0.Close;
end;
finally
OCOQC000Q0.Free;
end;
end;
function TTDS5RecordSet.GetCommandClass:TSqlCommandClass;
begin
Result:=TTDS5Command;
end;
procedure TTDS5RecordSet.OC0OCO00Q0;
var
O0C0Q000Q0:Variant;
begin
inherited;
if GetProp(prExtendedFieldsInfo,O0C0Q000Q0)then
OCO0CO00Q0.OCCC0000Q0:=O0C0Q000Q0;
end;
procedure TTDS5RecordSet.SetCommand(OOC0Q000Q0:TCRCommand);
begin
inherited;
OCO0CO00Q0:=TTDS5Command(OOC0Q000Q0);
end;
function TTDS5RecordSet.LoadKeyFieldsFromDB:boolean;
begin
Result:=not OCO0CO00Q0.AddForBrowseToSQL;
end;
function TTDS5RecordSet.O0OQQO00Q0(OOQOQ000Q0:TSqlFieldDesc;OQQOQ000Q0:Integer):Integer;
begin
if OOQOQ000Q0.Fixed then
Result:=OOQOQ000Q0.Length
else
Result:=inherited O0OQQO00Q0(OOQOQ000Q0,OQQOQ000Q0);
end;
function TTDS5RecordSet.OCOQQO00Q0(OCQOQ000Q0:TSqlFieldDesc;O0COQ000Q0:Integer):Integer;
begin
if OCQOQ000Q0.Fixed then
Result:=OCQOQ000Q0.Length*2
else
Result:=inherited OCOQQO00Q0(OCQOQ000Q0,O0COQ000Q0);
end;
{$IFNDEF LITE}
class function TTDS5RecordSet.O0O0Q000Q0(OOO0Q000Q0,OQO0Q000Q0:Word;OCO0Q000Q0,O0Q0Q000Q0,OOQ0Q000Q0:Boolean;
OQQ0Q000Q0:Integer):Word;
begin
case OOO0Q000Q0 of
dtBoolean:
Result:=aseBit;
dtUInt8:
Result:=aseTinyint;
dtInt16:
Result:=aseSmallint;
dtUInt16:
Result:=aseUSmallint;
dtInt32:
Result:=aseInteger;
dtUInt32:
Result:=aseUInteger;
dtInt64:
Result:=aseBigint;
dtUInt64:
Result:=aseUBigint;
dtSingle:
Result:=aseReal;
dtFloat:
Result:=aseFloat;
dtCurrency:
if OQQ0Q000Q0<=10 then
Result:=aseSmallmoney
else
Result:=aseMoney;
dtBCD:
if OQO0Q000Q0=sdtNumeric then
Result:=aseDecimal
else if OQQ0Q000Q0<=10 then
Result:=aseSmallmoney
else
Result:=aseMoney;
dtFmtBCD:
Result:=aseDecimal;
dtDateTime:
Result:=aseDatetime;
dtDate:
Result:=aseDate;
dtTime:
Result:=aseTime;
dtSQLTimeStamp:
Result:=aseTimestamp;
dtString:
if O0Q0Q000Q0 then
Result:=aseChar
else
Result:=aseVarchar;
dtWideString:
if O0Q0Q000Q0 then
Result:=aseUniChar
else
Result:=aseUniVarchar;
dtExtString,dtMemo:
case OQO0Q000Q0 of
O0CQ0000Q0,
OOCQ0000Q0,
dtFixedWideChar,
dtWideString,
dtWideMemo:
if OCO0Q000Q0 then
Result:=aseUniText
else if O0Q0Q000Q0 then
Result:=aseUniChar
else
Result:=aseUniVarchar;
else
if OCO0Q000Q0 then
Result:=aseText
else if O0Q0Q000Q0 then
Result:=aseChar
else
Result:=aseVarchar;
end;
dtExtWideString,dtWideMemo:
if OCO0Q000Q0 then
Result:=aseUniText
else if O0Q0Q000Q0 then
Result:=aseUniChar
else
Result:=aseUniVarchar;
dtBytes:
if OOQ0Q000Q0 then
Result:=aseDatetime
else
Result:=aseBinary;
dtVarBytes,dtExtVarBytes:
if OOQ0Q000Q0 then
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
function TTDS5RecordSet.IsWideField(OCC0Q000Q0:TFieldDesc):boolean;
begin
Result:=OCC0Q000Q0.SubDataType in[dtWideString,dtExtWideString,dtFixedWideChar,dtWideMemo];
end;
procedure TTDS5RecordSet.O0OCO000Q0(var O00OQ000Q0:TSqlFieldDesc;OO0OQ000Q0:Integer);
var
OQ0OQ000Q0:Word;
OC0OQ000Q0:O0Q0QQCOQ0;
O0OOQ000Q0:TCRTableInfo;
OOOOQ000Q0:Boolean;
OQOOQ000Q0:Variant;
{$IFNDEF LITE}
OCOOQ000Q0:TFetchConverter;
{$ENDIF}
begin
Assert(Length(OCO0CO00Q0.OQCQ0O00Q0.OO00QQQOQ0)>OO0OQ000Q0);
OC0OQ000Q0:=OCO0CO00Q0.OQCQ0O00Q0.OO00QQQOQ0[OO0OQ000Q0];
{$IFDEF LITE}
if OC0OQ000Q0.OCOOQQCOQ0 then begin
O00OQ000Q0.Free;
O00OQ000Q0:=nil;
Exit;
end;
{$ENDIF}
if OC0OQ000Q0.OC0OQQCOQ0=OCQ0OOCOQ0 then begin
case OC0OQ000Q0.O0OOQQCOQ0 of
OC0COQCOQ0:
OQ0OQ000Q0:=dtByte;
O0OCOQCOQ0:
OQ0OQ000Q0:=dtInt16;
OC0OOQCOQ0:
OQ0OQ000Q0:=dtUInt16;
OOOCOQCOQ0:
OQ0OQ000Q0:=dtInt32;
OQQOOQCOQ0,O0OOOQCOQ0:
OQ0OQ000Q0:=dtUInt32;
OQ0OOQCOQ0:
OQ0OQ000Q0:=dtInt64;
OOOOOQCOQ0:
OQ0OQ000Q0:=dtUInt64;
else
OQ0OQ000Q0:=dtInt64;
end;
end
else
OQ0OQ000Q0:=O000QCCCQ0[OC0OQ000Q0.OC0OQQCOQ0];
if OQ0OQ000Q0=dtBytes then
case OC0OQ000Q0.O0OOQQCOQ0 of
OQ0COQCOQ0:
OQ0OQ000Q0:=dtVarBytes;
OQQ0OQCOQ0:
OQ0OQ000Q0:=dtWideString;
OCQ0OQCOQ0:
OQ0OQ000Q0:=dtExtWideString;
end;
O00OQ000Q0.FieldNo:=FFields.Count+1;
O00OQ000Q0.ActualFieldNo:=OC0OQ000Q0.O00OQQCOQ0;
O00OQ000Q0.Name:=OC0OQ000Q0.OOQ0QQCOQ0;
if OC0OQ000Q0.OQQ0QQCOQ0<>'' then
O00OQ000Q0.ActualName:=OC0OQ000Q0.OQQ0QQCOQ0
else
O00OQ000Q0.ActualName:=OC0OQ000Q0.OOQ0QQCOQ0;
if OC0OQ000Q0.OCC0QQCOQ0>0 then begin
OC0OQ000Q0.OO0OQQCOQ0:=OCO0CO00Q0.OQCQ0O00Q0.OQ00QQQOQ0[OC0OQ000Q0.OCC0QQCOQ0-1];
O0OOQ000Q0:=FTablesInfo.FindByName(OC0OQ000Q0.OO0OQQCOQ0);
if O0OOQ000Q0=nil then begin
O0OOQ000Q0:=FTablesInfo.Add;
O0OOQ000Q0.TableName:=OC0OQ000Q0.OO0OQQCOQ0;
O0OOQ000Q0.TableAlias:='';
O0OOQ000Q0.IsView:=True;
end;
O00OQ000Q0.TableInfo:=O0OOQ000Q0;
end;
if OC0OQ000Q0.O0C0QQCOQ0<>0 then
O00OQ000Q0.Length:=OC0OQ000Q0.O0C0QQCOQ0
else if not(OQ0OQ000Q0 in[dtBoolean,
dtInt8,dtInt16,dtInt32,dtInt64,dtUInt8,dtUInt16,dtUInt32,dtUInt64,
dtMemo,dtWideMemo,dtBlob])
then
O00OQ000Q0.Length:=Word(OC0OQ000Q0.OCQ0QQCOQ0);
O00OQ000Q0.Scale:=OC0OQ000Q0.OOC0QQCOQ0;
O00OQ000Q0.ReadOnly:=((OC0OQ000Q0.OQOOQQCOQ0 and O0C00OCOQ0)=0)or OC0OQ000Q0.OOQOQQCOQ0;
O00OQ000Q0.Required:=(OC0OQ000Q0.OQOOQQCOQ0 and OOC00OCOQ0)=0;
O00OQ000Q0.IsAutoIncrement:=(OC0OQ000Q0.OQOOQQCOQ0 and OQC00OCOQ0)<>0;
O00OQ000Q0.Hidden:=(OC0OQ000Q0.OQOOQQCOQ0 and O0Q00OCOQ0)<>0;
O00OQ000Q0.IsKey:=((OC0OQ000Q0.OQOOQQCOQ0 and OOQ00OCOQ0)<>0)and((OC0OQ000Q0.OQOOQQCOQ0 and OOC00OCOQ0)=0);
O00OQ000Q0.FieldDescKind:=OC0OQ000Q0.OQ0OQQCOQ0;
O00OQ000Q0.IsTimestamp:=OC0OQ000Q0.OQQOQQCOQ0;
O00OQ000Q0.Fixed:=OC0OQ000Q0.OOOOQQCOQ0.OQO0CQCOQ0;
O00OQ000Q0.DataType:=OQ0OQ000Q0;
O00OQ000Q0.SubDataType:=OQ0OQ000Q0;
if OC0OQ000Q0.OC0OQQCOQ0 in[OOCQOQCOQ0,OQCQOQCOQ0]then
O00OQ000Q0.SubDataType:=OQCQ0000Q0;
if OC0OQ000Q0.OC0OQQCOQ0 in[O00QOQCOQ0,OCOQOQCOQ0,OOQQOQCOQ0]then
O00OQ000Q0.SubDataType:=dtBCD;
if OC0OQ000Q0.OC0OQQCOQ0=OCOOQCCOQ0 then begin
O00OQ000Q0.SubDataType:=dtFixedChar;
O00OQ000Q0.Fixed:=True;
end;
case OC0OQ000Q0.O0OOQQCOQ0 of
OO0COQCOQ0:begin
O00OQ000Q0.SubDataType:=dtBytes;
O00OQ000Q0.Fixed:=True;
end;
OCCQOQCOQ0:begin
O00OQ000Q0.SubDataType:=dtFixedChar;
O00OQ000Q0.Fixed:=True;
end;
OOO0OQCOQ0:begin
O00OQ000Q0.SubDataType:=O0CQ0000Q0;
O00OQ000Q0.Fixed:=True;
end;
OQO0OQCOQ0:
O00OQ000Q0.SubDataType:=OOCQ0000Q0;
OQQ0OQCOQ0:begin
O00OQ000Q0.SubDataType:=dtFixedWideChar;
O00OQ000Q0.Fixed:=True;
end;
OCQ0OQCOQ0:
O00OQ000Q0.SubDataType:=dtWideString;
O0C0OQCOQ0:
O00OQ000Q0.SubDataType:=dtWideMemo;
end;
if OQQCQCCCQ0(OQ0OQ000Q0)then
O00OQ000Q0.Length:=O00OQ000Q0.Length div TASEConnection(OCO0CO00Q0.FConnection).UniCharSize
else if O0CCQCCCQ0(O00OQ000Q0.SubDataType)then
O00OQ000Q0.Length:=O00OQ000Q0.Length div TASEConnection(OCO0CO00Q0.FConnection).NCharSize;
OOOOQ000Q0:=(OC0OQ000Q0.OOOOQQCOQ0.OOOCCQCOQ0=OQOQ0QCOQ0)and((O00OQ000Q0.Length=0)or(O00OQ000Q0.Length>4000));
O00OQ000Q0.DBLength:=O00OQ000Q0.Length;
O00OQ000Q0.DBScale:=O00OQ000Q0.Scale;
O00OQ000Q0.DBType:=O0O0Q000Q0(OQ0OQ000Q0,O00OQ000Q0.SubDataType,OOOOQ000Q0,O00OQ000Q0.Fixed,O00OQ000Q0.IsTimestamp,O00OQ000Q0.DBLength);
TASEConnection(OCO0CO00Q0.FConnection).GetProp(prUseUnicode,OQOOQ000Q0);
if Boolean(OQOOQ000Q0)then
case O00OQ000Q0.DataType of
dtFixedChar:
O00OQ000Q0.DataType:=dtFixedWideChar;
dtString:
O00OQ000Q0.DataType:=dtWideString;
dtExtString:
O00OQ000Q0.DataType:=dtExtWideString;
dtMemo:
O00OQ000Q0.DataType:=dtWideMemo;
end;
{$IFNDEF LITE}
OCOOQ000Q0:=GetMapFetchConverter(O00OQ000Q0.Name,O00OQ000Q0.DBType,O00OQ000Q0.DBLength,O00OQ000Q0.DBScale);
if OCOOQ000Q0<>nil then
O00OQ000Q0.DataType:=OCOOQ000Q0.InternalDataType;
{$ENDIF}
if(OQQCQCCCQ0(OQ0OQ000Q0)or O0CCQCCCQ0(O00OQ000Q0.SubDataType))and
(O00OQ000Q0.DataType in[dtFixedChar,dtString,dtExtString])and
(OQQ0CQ00Q0(OCO0CO00Q0.GetProtocol).OC0QOO00Q0>1)
then
O00OQ000Q0.Length:=O00OQ000Q0.Length*OQQ0CQ00Q0(OCO0CO00Q0.GetProtocol).OC0QOO00Q0;
if O00OQ000Q0.DataType in[dtFMTBCD]then begin
if(O00OQ000Q0.Length>MaxFMTBcdDigits)or(O00OQ000Q0.Length<=0)then
O00OQ000Q0.Length:=MaxFMTBcdDigits;
if O00OQ000Q0.Scale>O00OQ000Q0.Length then
O00OQ000Q0.Scale:=O00OQ000Q0.Length;
{$IFDEF FPC}
if O00OQ000Q0.Scale>MaxBcdScale then
O00OQ000Q0.Scale:=MaxBcdScale;
{$ENDIF}
end
else if O00OQ000Q0.DataType=dtBCD then begin
if(O00OQ000Q0.Length>MaxBcdPrecision)or(O00OQ000Q0.Length<=0)then
O00OQ000Q0.Length:=19
else
O00OQ000Q0.Length:=O00OQ000Q0.Length;
if O00OQ000Q0.Scale>MaxBcdScale then
O00OQ000Q0.Scale:=MaxBcdScale;
end
else if O00OQ000Q0.DataType in[dtString,dtWideString,dtVarBytes]then begin
if not FFlatBuffers and(O00OQ000Q0.Length>=FlatBufferLimit)then
case O00OQ000Q0.DataType of
dtString:
O00OQ000Q0.DataType:=dtExtString;
dtWideString:
O00OQ000Q0.DataType:=dtExtWideString;
dtVarBytes:
O00OQ000Q0.DataType:=dtExtVarBytes;
end;
end;
if O00OQ000Q0.DataType in[dtBCD,dtFmtBCD]then begin
if not(O00OQ000Q0.SubDataType in[dtCurrency,dtBCD])then
O00OQ000Q0.SubDataType:=sdtNumeric;
if OCO0CO00Q0.FSensibleBCDMapping and
OCO0CO00Q0.CalcEnableBCD and
(OC0OQ000Q0.O0C0QQCOQ0<=MaxBCDPrecision-MaxBCDScale+1)and
(OC0OQ000Q0.OOC0QQCOQ0<=MaxBCDScale)
then
O00OQ000Q0.DataType:=dtBCD
else if not(O00OQ000Q0.SubDataType in[dtCurrency,dtBCD])and OCO0CO00Q0.CalcEnableFMTBCD then
O00OQ000Q0.DataType:=dtFmtBCD
else if not OCO0CO00Q0.FSensibleBCDMapping and OCO0CO00Q0.CalcEnableBCD then
O00OQ000Q0.DataType:=dtBCD
else if O00OQ000Q0.SubDataType in[dtCurrency,dtBCD]then
O00OQ000Q0.DataType:=dtCurrency
else
O00OQ000Q0.DataType:=dtFloat;
end;
O00OQ000Q0.Size:=GetBufferSize(O00OQ000Q0.DataType,O00OQ000Q0.Length);
{$IFDEF LOG_PACKETS}
AddToLog(Format('DescribeFieldDesc field[%d] %s, %s, dt %s, TableName %s, size %d, length %d, scale %d, readonly %d, required %d, IsAutoIncrement %d, hidden %d, IsKey %d, IsTimestamp %d, fixed %d, SubDataType %d',
[O00OQ000Q0.FieldNo,O00OQ000Q0.Name,O00OQ000Q0.ActualName,DataTypeToName[O00OQ000Q0.DataType],OC0OQ000Q0.OO0OQQCOQ0,O00OQ000Q0.Size,O00OQ000Q0.Length,O00OQ000Q0.Scale,
Integer(O00OQ000Q0.ReadOnly),Integer(O00OQ000Q0.Required),Integer(O00OQ000Q0.IsAutoIncrement),
Integer(O00OQ000Q0.Hidden),Integer(O00OQ000Q0.IsKey),Integer(O00OQ000Q0.IsTimestamp),Integer(O00OQ000Q0.Fixed),O00OQ000Q0.SubDataType]));
{$ENDIF}
end;
{$IFNDEF LITE}
constructor TTDS5MetaDataCommand.Create;
begin
inherited;
OQCOQ000Q0:=TMetaDataArgs.Create;
end;
destructor TTDS5MetaDataCommand.Destroy;
begin
OQCOQ000Q0.Free;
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
function TTDS5MetaData.O00QOCCCQ0(const OO0QOCCCQ0:string):string;
begin
Result:=Trim(OO0QOCCCQ0);
if Result='' then
Result:='NULL'
else
Result:=''''+Result+'''';
end;
function TTDS5MetaData.O00COCCCQ0(OO0COCCCQ0:TStrings):string;
var
OQ0COCCCQ0:Variant;
begin
Result:=Trim(OO0COCCCQ0.Values['TABLE_CATALOG']);
if Result='' then begin
if not FRecordSet.GetConnection.GetProp(prDatabase,OQ0COCCCQ0)then
raise Exception.Create('GetCatalog: unknown database');
Result:=string(OQ0COCCCQ0);
end;
end;
function TTDS5MetaData.OC0COCCCQ0(O0OCOCCCQ0:TStrings):string;
begin
Result:=Trim(O0OCOCCCQ0.Values['TABLE_SCHEMA']);
if Result='' then
Result:='dbo';
end;
function TTDS5MetaData.GetColumns(OO00OCCCQ0:TStrings):TData;
var
OQ00OCCCQ0,OC00OCCCQ0,O0O0OCCCQ0,OOO0OCCCQ0:string;
const
OQO0OCCCQ0='exec %s.%s.sp_odbc_columns %s, %s';
OCO0OCCCQ0=1;
O0Q0OCCCQ0=2;
OOQ0OCCCQ0=3;
OQQ0OCCCQ0=4;
OCQ0OCCCQ0=17;
O0C0OCCCQ0=5;
OOC0OCCCQ0=7;
OQC0OCCCQ0=8;
OCC0OCCCQ0=10;
O00OOCCCQ0=9;
OO0OOCCCQ0=1;
OQ0OOCCCQ0=2;
OC0OOCCCQ0=3;
O0OOOCCCQ0=4;
OOOOOCCCQ0=5;
OQOOOCCCQ0=6;
OCOOOCCCQ0=7;
O0QOOCCCQ0=8;
OOQOOCCCQ0=9;
begin
OQ00OCCCQ0:=O00COCCCQ0(OO00OCCCQ0);
OC00OCCCQ0:=OC0COCCCQ0(OO00OCCCQ0);
O0O0OCCCQ0:=O00QOCCCQ0(OO00OCCCQ0.Values['TABLE_NAME']);
OOO0OCCCQ0:=O00QOCCCQ0(OO00OCCCQ0.Values['COLUMN_NAME']);
if OOO0OCCCQ0='NULL' then
OOO0OCCCQ0:=O00QOCCCQ0('%');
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
FRecordSet.SetSQL(Format(OQO0OCCCQ0,[OQ00OCCCQ0,OC00OCCCQ0,O0O0OCCCQ0,OOO0OCCCQ0]));
FRecordSet.Open;
FMemDataHelper.AllocBuffer;
FRecordSetHelper.AllocBuffer;
while FRecordSetHelper.NextRecord do begin
FMemDataHelper.InitRecord;
CopyRecord([OCO0OCCCQ0,O0Q0OCCCQ0,OOQ0OCCCQ0,OQQ0OCCCQ0,OCQ0OCCCQ0,O0C0OCCCQ0,OOC0OCCCQ0,OCC0OCCCQ0,O00OOCCCQ0],
[OO0OOCCCQ0,OQ0OOCCCQ0,OC0OOCCCQ0,O0OOOCCCQ0,OOOOOCCCQ0,OQOOOCCCQ0,OCOOOCCCQ0,O0QOOCCCQ0,OOQOOCCCQ0]);
FMemDataHelper.AppendRecord;
end;
FRecordSet.Close;
FMemData.SetToBegin;
Result:=FMemData;
end;
function TTDS5MetaData.GetIndexes(OCQOOCCCQ0:TStrings):TData;
var
O0COOCCCQ0,OOCOOCCCQ0,OQCOOCCCQ0,OCCOOCCCQ0,O00Q0CCCQ0:string;
const
OO0Q0CCCQ0='exec %s.%s.sp_odbc_getindexinfo ''%s'', %s, %s, %s, %s';
OQ0Q0CCCQ0=1;
OC0Q0CCCQ0=2;
O0OQ0CCCQ0=3;
OOOQ0CCCQ0=4;
OQOQ0CCCQ0=5;
OCOQ0CCCQ0=6;
O0QQ0CCCQ0=7;
OOQQ0CCCQ0=8;
OQQQ0CCCQ0=9;
OCQQ0CCCQ0=10;
O0CQ0CCCQ0=1;
OOCQ0CCCQ0=2;
OQCQ0CCCQ0=3;
OCCQ0CCCQ0=4;
O00C0CCCQ0=5;
OO0C0CCCQ0=6;
OQ0C0CCCQ0=7;
OC0C0CCCQ0=0;
begin
O0COOCCCQ0:=O00COCCCQ0(OCQOOCCCQ0);
OOCOOCCCQ0:=OC0COCCCQ0(OCQOOCCCQ0);
OQCOOCCCQ0:=OCQOOCCCQ0.Values['TABLE_NAME'];
if OQCOOCCCQ0='' then
raise Exception.CreateFmt(SRestrictionMustBeSet,['TABLE_NAME']);
OCCOOCCCQ0:=O00QOCCCQ0(OCQOOCCCQ0.Values['COLUMN_NAME']);
if OCCOOCCCQ0='NULL' then
OCCOOCCCQ0:=O00QOCCCQ0('%');
O00Q0CCCQ0:=O00QOCCCQ0('N');
CreateIndexesFields;
FMemData.Open;
FRecordSet.SetSQL(Format(OO0Q0CCCQ0,[O0COOCCCQ0,OOCOOCCCQ0,OQCOOCCCQ0,OOCOOCCCQ0,O0COOCCCQ0,OCCOOCCCQ0,O00Q0CCCQ0]));
FRecordSet.Open;
FMemDataHelper.AllocBuffer;
FRecordSetHelper.AllocBuffer;
while FRecordSetHelper.NextRecord do
if not VarIsNull(FRecordSetHelper.FieldValues[OCOQ0CCCQ0])then begin
FMemDataHelper.InitRecord;
CopyRecord([OQ0Q0CCCQ0,OC0Q0CCCQ0,O0OQ0CCCQ0,OQ0Q0CCCQ0,OC0Q0CCCQ0,OCOQ0CCCQ0],
[O0CQ0CCCQ0,OOCQ0CCCQ0,OQCQ0CCCQ0,OCCQ0CCCQ0,O00C0CCCQ0,OO0C0CCCQ0]);
if FRecordSetHelper.FieldValues[OOOQ0CCCQ0]=OC0C0CCCQ0 then
FMemDataHelper.FieldValues[OQ0C0CCCQ0]:=1
else
FMemDataHelper.FieldValues[OQ0C0CCCQ0]:=0;
FMemDataHelper.AppendRecord;
end;
FRecordSet.Close;
FMemData.SetToBegin;
Result:=FMemData;
end;
function TTDS5MetaData.GetConstraints(OOC0CCCCQ0:TStrings):TData;
var
OQC0CCCCQ0,OCC0CCCCQ0,O00OCCCCQ0:string;
const
OO0OCCCCQ0='exec sp_odbc_primarykey %s, %s, %s';
OQ0OCCCCQ0=1;
OC0OCCCCQ0=2;
O0OOCCCCQ0=3;
OOOOCCCCQ0=4;
OQOOCCCCQ0=5;
OCOOCCCCQ0=6;
O0QOCCCCQ0=1;
OOQOCCCCQ0=2;
OQQOCCCCQ0=3;
OCQOCCCCQ0=4;
O0COCCCCQ0=5;
OOCOCCCCQ0=6;
OQCOCCCCQ0=7;
begin
OQC0CCCCQ0:=O00COCCCQ0(OOC0CCCCQ0);
OCC0CCCCQ0:=OC0COCCCQ0(OOC0CCCCQ0);
O00OCCCCQ0:=OOC0CCCCQ0.Values['TABLE_NAME'];
if O00OCCCCQ0='' then
raise Exception.CreateFmt(SRestrictionMustBeSet,['TABLE_NAME']);
O00OCCCCQ0:=O00QOCCCQ0(O00OCCCCQ0);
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
FRecordSet.SetSQL(Format(OO0OCCCCQ0,[O00OCCCCQ0,OCC0CCCCQ0,OQC0CCCCQ0]));
FRecordSet.Open;
FMemDataHelper.AllocBuffer;
FRecordSetHelper.AllocBuffer;
while FRecordSetHelper.NextRecord do begin
FMemDataHelper.InitRecord;
CopyRecord([OQ0OCCCCQ0,OC0OCCCCQ0,OCOOCCCCQ0,OQ0OCCCCQ0,OC0OCCCCQ0,O0OOCCCCQ0],
[O0QOCCCCQ0,OOQOCCCCQ0,OQQOCCCCQ0,OCQOCCCCQ0,O0COCCCCQ0,OOCOCCCCQ0]);
FMemDataHelper.FieldValues[OQCOCCCCQ0]:='PRIMARY KEY';
FMemDataHelper.AppendRecord;
end;
FRecordSet.Close;
FMemData.SetToBegin;
Result:=FMemData;
end;
function TTDS5MetaData.GetConstraintColumns(O00QQCCCQ0:TStrings):TData;
const
OO0QQCCCQ0='exec %s.%s.sp_odbc_getindexinfo ''%s'', NULL, NULL, ''%s'', ''Y''';
OQ0QQCCCQ0=1;
OC0QQCCCQ0=2;
O0OQQCCCQ0=3;
OOOQQCCCQ0=6;
OQOQQCCCQ0=8;
OCOQQCCCQ0=9;
O0QQQCCCQ0=1;
OOQQQCCCQ0=2;
OQQQQCCCQ0=3;
OCQQQCCCQ0=4;
O0CQQCCCQ0=5;
OOCQQCCCQ0=6;
var
OQCQQCCCQ0,OCCQQCCCQ0,O00CQCCCQ0,OO0CQCCCQ0:string;
begin
OQCQQCCCQ0:=O00COCCCQ0(O00QQCCCQ0);
OCCQQCCCQ0:=OC0COCCCQ0(O00QQCCCQ0);
O00CQCCCQ0:=Trim(O00QQCCCQ0.Values['TABLE_NAME']);
if O00CQCCCQ0='' then
raise Exception.CreateFmt(SRestrictionMustBeSet,['TABLE_NAME']);
OO0CQCCCQ0:=Trim(O00QQCCCQ0.Values['CONSTRAINT_NAME']);
if OO0CQCCCQ0='' then
OO0CQCCCQ0:='%';
CreateConstraintColumnsFields;
FMemData.Open;
FMemDataHelper.AllocBuffer;
FRecordSet.SetSQL(Format(OO0QQCCCQ0,[OQCQQCCCQ0,OCCQQCCCQ0,O00CQCCCQ0,OO0CQCCCQ0]));
FRecordSet.Open;
FMemDataHelper.AllocBuffer;
FRecordSetHelper.AllocBuffer;
while FRecordSetHelper.NextRecord do
if not VarIsNull(FRecordSetHelper.FieldValues[OCOQQCCCQ0])then begin
FMemDataHelper.InitRecord;
CopyRecord([OQ0QQCCCQ0,OC0QQCCCQ0,O0OQQCCCQ0,OOOQQCCCQ0,OCOQQCCCQ0,OQOQQCCCQ0],
[O0QQQCCCQ0,OOQQQCCCQ0,OQQQQCCCQ0,OCQQQCCCQ0,O0CQQCCCQ0,OOCQQCCCQ0]);
FMemDataHelper.AppendRecord;
end;
FRecordSet.Close;
FMemData.SetToBegin;
Result:=FMemData;
end;
function TTDS5MetaData.GetDatabases(OC0CQCCCQ0:TStrings):TData;
begin
FRecordSet.SetSQL('SELECT name AS DATABASE_NAME FROM master.dbo.sysdatabases');
FRecordSet.Open;
Result:=FRecordSet;
end;
function TTDS5MetaData.GetIndexColumns(OO0CCCCCQ0:TStrings):TData;
var
OQ0CCCCCQ0,OC0CCCCCQ0,O0OCCCCCQ0,OOOCCCCCQ0,OQOCCCCCQ0,OCOCCCCCQ0:string;
const
O0QCCCCCQ0='exec sp_odbc_getindexinfo ''%s'', %s, %s, ''%s'', %s';
OOQCCCCCQ0=1;
OQQCCCCCQ0=2;
OCQCCCCCQ0=3;
O0CCCCCCQ0=4;
OOCCCCCCQ0=5;
OQCCCCCCQ0=6;
OCCCCCCCQ0=7;
O000CCCCQ0=8;
OO00CCCCQ0=9;
OQ00CCCCQ0=10;
OC00CCCCQ0=1;
O0O0CCCCQ0=2;
OOO0CCCCQ0=3;
OQO0CCCCQ0=4;
OCO0CCCCQ0=5;
O0Q0CCCCQ0=6;
OOQ0CCCCQ0=7;
OQQ0CCCCQ0=8;
OCQ0CCCCQ0=9;
begin
OQ0CCCCCQ0:=O00COCCCQ0(OO0CCCCCQ0);
OC0CCCCCQ0:=OC0COCCCQ0(OO0CCCCCQ0);
O0OCCCCCQ0:=Trim(OO0CCCCCQ0.Values['TABLE_NAME']);
if O0OCCCCCQ0='' then
raise Exception.CreateFmt(SRestrictionMustBeSet,['TABLE_NAME']);
OOOCCCCCQ0:=Trim(OO0CCCCCQ0.Values['INDEX_NAME']);
if OOOCCCCCQ0='' then
OOOCCCCCQ0:='%';
OQOCCCCCQ0:=O00QOCCCQ0('Y');
CreateIndexColumnsFields;
FMemData.Open;
FRecordSet.SetSQL(Format(O0QCCCCCQ0,[O0OCCCCCQ0,OC0CCCCCQ0,OQ0CCCCCQ0,OOOCCCCCQ0,OQOCCCCCQ0]));
FRecordSet.Open;
FMemDataHelper.AllocBuffer;
FRecordSetHelper.AllocBuffer;
while FRecordSetHelper.NextRecord do
if not VarIsNull(FRecordSetHelper.FieldValues[OQCCCCCCQ0])then begin
FMemDataHelper.InitRecord;
CopyRecord(
[OOQCCCCCQ0,OQQCCCCCQ0,OCQCCCCCQ0,OOQCCCCCQ0,OQQCCCCCQ0,OQCCCCCCQ0,OO00CCCCQ0,O000CCCCQ0],
[OC00CCCCQ0,O0O0CCCCQ0,OOO0CCCCQ0,OQO0CCCCQ0,OCO0CCCCQ0,O0Q0CCCCQ0,OOQ0CCCCQ0,OQQ0CCCCQ0]);
OCOCCCCCQ0:=FRecordSetHelper.FieldValues[OQ00CCCCQ0];
if OCOCCCCCQ0='D' then
OCOCCCCCQ0:='DESC'
else
OCOCCCCCQ0:='ASC';
FMemDataHelper.FieldValues[OCQ0CCCCQ0]:=OCOCCCCCQ0;
FMemDataHelper.AppendRecord;
end;
FRecordSet.Close;
FMemData.SetToBegin;
Result:=FMemData;
end;
function TTDS5MetaData.GetProcedures(OOOC0CCCQ0:TStrings):TData;
const
OQOC0CCCQ0='exec sp_jdbc_stored_procedures ''%s'', ''%s'', NULL, NULL, %d';
OCOC0CCCQ0=1;
O0QC0CCCQ0=2;
OOQC0CCCQ0=3;
OQQC0CCCQ0=6;
OCQC0CCCQ0=1;
O0CC0CCCQ0=2;
OOCC0CCCQ0=3;
OQCC0CCCQ0=4;
OCCC0CCCQ0=2;
var
O0000CCCQ0,OO000CCCQ0:string;
OQ000CCCQ0:TStringArray;
begin
O0000CCCQ0:=O00COCCCQ0(OOOC0CCCQ0);
OO000CCCQ0:=OC0COCCCQ0(OOOC0CCCQ0);
SetLength(OQ000CCCQ0,0);
CreateProceduresFields;
FMemData.Open;
FRecordSet.SetSQL(Format(OQOC0CCCQ0,[O0000CCCQ0,OO000CCCQ0,0]));
FRecordSet.Open;
FMemDataHelper.AllocBuffer;
FRecordSetHelper.AllocBuffer;
while FRecordSetHelper.NextRecord do begin
FMemDataHelper.InitRecord;
FMemDataHelper.FieldValues[OCQC0CCCQ0]:=FRecordSetHelper.FieldValues[OCOC0CCCQ0];
FMemDataHelper.FieldValues[O0CC0CCCQ0]:=FRecordSetHelper.FieldValues[O0QC0CCCQ0];
OQ000CCCQ0:=SplitString(FRecordSetHelper.FieldValues[OOQC0CCCQ0],';');
FMemDataHelper.FieldValues[OOCC0CCCQ0]:=OQ000CCCQ0[0];
FMemDataHelper.FieldValues[OQCC0CCCQ0]:='PROCEDURE';
FMemDataHelper.AppendRecord;
end;
FRecordSet.Close;
FRecordSet.SetSQL(Format(OQOC0CCCQ0,[O0000CCCQ0,OO000CCCQ0,1]));
FRecordSet.Open;
FMemDataHelper.AllocBuffer;
FRecordSetHelper.AllocBuffer;
while FRecordSetHelper.NextRecord do begin
FMemDataHelper.InitRecord;
FMemDataHelper.FieldValues[OCQC0CCCQ0]:=FRecordSetHelper.FieldValues[OCOC0CCCQ0];
FMemDataHelper.FieldValues[O0CC0CCCQ0]:=FRecordSetHelper.FieldValues[O0QC0CCCQ0];
OQ000CCCQ0:=SplitString(FRecordSetHelper.FieldValues[OQQC0CCCQ0],';');
FMemDataHelper.FieldValues[OOCC0CCCQ0]:=OQ000CCCQ0[0];
FMemDataHelper.FieldValues[OQCC0CCCQ0]:='FUNCTION';
FMemDataHelper.AppendRecord;
end;
FRecordSet.Close;
FMemData.SetToBegin;
Result:=FMemData;
end;
function TTDS5MetaData.GetProcedureParameters(O0O00CCCQ0:TStrings):TData;
const
OOO00CCCQ0='exec sp_odbc_getprocedurecolumns %s, %s, %s, ''%s''';
OQO00CCCQ0='exec sp_jdbc_getfunctioncolumns %s, %s, %s, %s';
OCO00CCCQ0=1;
O0Q00CCCQ0=2;
OOQ00CCCQ0=3;
OQQ00CCCQ0=4;
OCQ00CCCQ0=18;
O0C00CCCQ0=5;
OOC00CCCQ0=7;
OQC00CCCQ0=8;
OCC00CCCQ0=10;
O00O0CCCQ0=1;
OO0O0CCCQ0=2;
OQ0O0CCCQ0=3;
OC0O0CCCQ0=4;
O0OO0CCCQ0=15;
OOOO0CCCQ0=5;
OQOO0CCCQ0=7;
OCOO0CCCQ0=8;
O0QO0CCCQ0=9;
OOQO0CCCQ0=10;
OQQO0CCCQ0=1;
OCQO0CCCQ0=2;
O0CO0CCCQ0=3;
OOCO0CCCQ0=4;
OQCO0CCCQ0=5;
OCCO0CCCQ0=6;
O00QCCCCQ0=7;
OO0QCCCCQ0=8;
OQ0QCCCCQ0=9;
OC0QCCCCQ0=10;
O0OQCCCCQ0=1;
OOOQCCCCQ0=2;
OQOQCCCCQ0=3;
OCOQCCCCQ0=4;
O0QQCCCCQ0=5;
var
OOQQCCCCQ0,OQQQCCCCQ0,OCQQCCCCQ0,O0CQCCCCQ0,OOCQCCCCQ0:string;
OQCQCCCCQ0:integer;
OCCQCCCCQ0:TStringArray;
begin
OOQQCCCCQ0:=O00COCCCQ0(O0O00CCCQ0);
OQQQCCCCQ0:=OC0COCCCQ0(O0O00CCCQ0);
OCQQCCCCQ0:=O00QOCCCQ0(O0O00CCCQ0.Values['PROCEDURE_NAME']);
O0CQCCCCQ0:=O0O00CCCQ0.Values['PARAMETER_NAME'];
SetLength(OCCQCCCCQ0,0);
CreateProcedureParametersFields;
FMemData.Open;
if O0CQCCCCQ0='' then
O0CQCCCCQ0:='%';
FRecordSet.SetSQL(Format(OOO00CCCQ0,[OCQQCCCCQ0,OQQQCCCCQ0,OOQQCCCCQ0,O0CQCCCCQ0]));
FRecordSet.Open;
FMemDataHelper.AllocBuffer;
FRecordSetHelper.AllocBuffer;
while FRecordSetHelper.NextRecord do begin
OQCQCCCCQ0:=FRecordSetHelper.FieldValues[O0C00CCCQ0];
if OQCQCCCCQ0=OQOQCCCCQ0 then
continue;
FMemDataHelper.InitRecord;
CopyRecord(
[OCO00CCCQ0,O0Q00CCCQ0,OOQ00CCCQ0,OQQ00CCCQ0,OOC00CCCQ0,OQC00CCCQ0,OQC00CCCQ0,OCC00CCCQ0],
[OQQO0CCCQ0,OCQO0CCCQ0,O0CO0CCCQ0,OOCO0CCCQ0,O00QCCCCQ0,OO0QCCCCQ0,OQ0QCCCCQ0,OC0QCCCCQ0]);
FMemDataHelper.FieldValues[OQCO0CCCQ0]:=FRecordSetHelper.FieldValues[OCQ00CCCQ0];
case OQCQCCCCQ0 of
O0OQCCCCQ0:
OOCQCCCCQ0:='IN';
OOOQCCCCQ0:
OOCQCCCCQ0:='IN/OUT';
OCOQCCCCQ0,O0QQCCCCQ0:
OOCQCCCCQ0:='OUT';
end;
FMemDataHelper.FieldValues[OCCO0CCCQ0]:=OOCQCCCCQ0;
FMemDataHelper.FieldValues[OQCO0CCCQ0]:=FRecordSetHelper.FieldValues[OCQ00CCCQ0];
FMemDataHelper.AppendRecord;
end;
FRecordSet.Close;
if FMemData.RecordCount=0 then begin
if O0CQCCCCQ0='%' then
O0CQCCCCQ0:='NULL';
FRecordSet.SetSQL(Format(OQO00CCCQ0,[OOQQCCCCQ0,OQQQCCCCQ0,OCQQCCCCQ0,O0CQCCCCQ0]));
FRecordSet.Open;
FMemDataHelper.AllocBuffer;
FRecordSetHelper.AllocBuffer;
while FRecordSetHelper.NextRecord do begin
OQCQCCCCQ0:=FRecordSetHelper.FieldValues[O0C00CCCQ0];
if OQCQCCCCQ0=OQOQCCCCQ0 then
continue;
FMemDataHelper.InitRecord;
CopyRecord(
[O00O0CCCQ0,OO0O0CCCQ0,OC0O0CCCQ0,OQOO0CCCQ0,O0QO0CCCQ0,OCOO0CCCQ0,OOQO0CCCQ0],
[OQQO0CCCQ0,OCQO0CCCQ0,OOCO0CCCQ0,O00QCCCCQ0,OO0QCCCCQ0,OQ0QCCCCQ0,OC0QCCCCQ0]);
OCCQCCCCQ0:=SplitString(FRecordSetHelper.FieldValues[OQ0O0CCCQ0],'.');
FMemDataHelper.FieldValues[O0CO0CCCQ0]:=OCCQCCCCQ0[1];
FMemDataHelper.FieldValues[OQCO0CCCQ0]:=FRecordSetHelper.FieldValues[O0OO0CCCQ0];
case OQCQCCCCQ0 of
O0OQCCCCQ0:
OOCQCCCCQ0:='IN';
OOOQCCCCQ0:
OOCQCCCCQ0:='IN/OUT';
OCOQCCCCQ0,O0QQCCCCQ0:
OOCQCCCCQ0:='OUT';
end;
FMemDataHelper.FieldValues[OCCO0CCCQ0]:=OOCQCCCCQ0;
FMemDataHelper.FieldValues[OQCO0CCCQ0]:=FRecordSet.RecordNo;
FMemDataHelper.AppendRecord;
end;
FRecordSet.Close;
end;
FMemData.SetToBegin;
Result:=FMemData;
end;
function TTDS5MetaData.GetTables(OCOCOCCCQ0:TStrings):TData;
var
O0QCOCCCQ0,OOQCOCCCQ0,OQQCOCCCQ0,OCQCOCCCQ0,O0CCOCCCQ0:string;
OOCCOCCCQ0:TStringList;
OQCCOCCCQ0:integer;
const
OCCCOCCCQ0='exec %s..sp_odbc_tables ''%s'', ''%s'', ''%s'', "%s"';
begin
O0QCOCCCQ0:=O00COCCCQ0(OCOCOCCCQ0);
OOQCOCCCQ0:=OC0COCCCQ0(OCOCOCCCQ0);
OQQCOCCCQ0:=trim(OCOCOCCCQ0.Values['TABLE_TYPE']);
if OQQCOCCCQ0='' then
OQQCOCCCQ0:='TABLE,SYSTEM TABLE,VIEW,SYNONYM,ALIAS';
OCQCOCCCQ0:=Trim(OCOCOCCCQ0.Values['TABLE_NAME']);
if OCQCOCCCQ0='' then
OCQCOCCCQ0:='%';
O0CCOCCCQ0:='';
OOCCOCCCQ0:=TStringList.Create;
try
ParseTypes(OQQCOCCCQ0,OOCCOCCCQ0);
for OQCCOCCCQ0:=0 to OOCCOCCCQ0.Count-1 do begin
if O0CCOCCCQ0<>'' then
O0CCOCCCQ0:=O0CCOCCCQ0+',';
O0CCOCCCQ0:=O0CCOCCCQ0+''''+OOCCOCCCQ0[OQCCOCCCQ0]+'''';
end;
finally
OOCCOCCCQ0.Free;
end;
CreateTablesFields;
FMemData.Open;
FRecordSet.SetSQL(Format(OCCCOCCCQ0,[O0QCOCCCQ0,OCQCOCCCQ0,OOQCOCCCQ0,O0QCOCCCQ0,O0CCOCCCQ0]));
FRecordSet.Open;
OQ0QOCCCQ0(OCOCOCCCQ0);
FRecordSet.Close;
FMemData.SetToBegin;
Result:=FMemData;
end;
procedure TTDS5MetaData.OQ0QOCCCQ0(OC0QOCCCQ0:TStrings);
const
O0OQOCCCQ0=1;
OOOQOCCCQ0=2;
OQOQOCCCQ0=3;
OCOQOCCCQ0=4;
O0QQOCCCQ0=8;
OOQQOCCCQ0=9;
OQQQOCCCQ0=1;
OCQQOCCCQ0=2;
O0CQOCCCQ0=3;
OOCQOCCCQ0=4;
OQCQOCCCQ0=5;
OCCQOCCCQ0=6;
begin
FMemDataHelper.AllocBuffer;
FRecordSetHelper.AllocBuffer;
while FRecordSetHelper.NextRecord do begin
FMemDataHelper.InitRecord;
CopyRecord([O0OQOCCCQ0,OOOQOCCCQ0,OQOQOCCCQ0,OCOQOCCCQ0],
[OQQQOCCCQ0,OCQQOCCCQ0,O0CQOCCCQ0,OOCQOCCCQ0]);
FMemDataHelper.AppendRecord;
end;
end;
{$ENDIF LITE}
function TTDS5Loader.OC00O000Q0(O0OCQCCCQ0:TSqlFieldDesc;OOOCQCCCQ0:TParamDesc):boolean;
begin
Result:=(FSkipReadOnlyFieldDescs and O0OCQCCCQ0.ReadOnly)or O0OCQCCCQ0.IsTimestamp;
end;
function TTDS5Loader.SetProp(OQOCQCCCQ0:integer;const OCOCQCCCQ0:variant):boolean;
begin
Result:=True;
case OQOCQCCCQ0 of
prRowsPerBatch:
OQCCO000Q0:=OCOCQCCCQ0;
else
Result:=inherited SetProp(OQOCQCCCQ0,OCOCQCCCQ0);
end;
end;
function TTDS5Loader.GetProp(O0QCQCCCQ0:integer;var OOQCQCCCQ0:variant):boolean;
begin
Result:=True;
case O0QCQCCCQ0 of
prRowsPerBatch:
OOQCQCCCQ0:=OQCCO000Q0;
else
Result:=inherited GetProp(O0QCQCCCQ0,OOQCQCCCQ0);
end;
end;
initialization
OCCCQCCCQ0:=TCriticalSection.Create;
FillChar(@O000QCCCQ0[0],SizeOf(O000QCCCQ0),0);
O000QCCCQ0[OCQ0QCCOQ0]:=dtUnknown;
O000QCCCQ0[O0C0QCCOQ0]:=dtBlob;
O000QCCCQ0[OOC0QCCOQ0]:=dtMemo;
O000QCCCQ0[OCC0QCCOQ0]:=dtVarBytes;
O000QCCCQ0[O00OQCCOQ0]:=dtInt64;
O000QCCCQ0[OO0OQCCOQ0]:=dtString;
O000QCCCQ0[OCQOQCCOQ0]:=dtBoolean;
O000QCCCQ0[O0OQOQCOQ0]:=dtFmtBCD;
O000QCCCQ0[OOOQOQCOQ0]:=dtFmtBCD;
O000QCCCQ0[OOQOQCCOQ0]:=dtDate;
O000QCCCQ0[OQQOQCCOQ0]:=dtTime;
O000QCCCQ0[OQQQOQCOQ0]:=dtDate;
O000QCCCQ0[O0CQOQCOQ0]:=dtTime;
O000QCCCQ0[OQCOQCCOQ0]:=dtDateTime;
O000QCCCQ0[OO0QOQCOQ0]:=dtDateTime;
O000QCCCQ0[O0QQOQCOQ0]:=dtDateTime;
O000QCCCQ0[OOCQOQCOQ0]:={$IFNDEF FPC}dtSQLTimeStamp{$ELSE}dtDateTime{$ENDIF};
O000QCCCQ0[OQCQOQCOQ0]:=dtTime;
O000QCCCQ0[OQOOQCCOQ0]:=dtBytes;
O000QCCCQ0[OCOOQCCOQ0]:=dtString;
O000QCCCQ0[O0QOQCCOQ0]:=dtUInt8;
O000QCCCQ0[O0COQCCOQ0]:=dtInt16;
O000QCCCQ0[OOCOQCCOQ0]:=dtInt32;
O000QCCCQ0[OCCOQCCOQ0]:=dtSingle;
O000QCCCQ0[OQ0QOQCOQ0]:=dtFloat;
O000QCCCQ0[OC0QOQCOQ0]:=dtBoolean;
O000QCCCQ0[OQOQOQCOQ0]:=dtFloat;
O000QCCCQ0[O00QOQCOQ0]:=dtBCD;
O000QCCCQ0[OCOQOQCOQ0]:=dtBCD;
O000QCCCQ0[OOQQOQCOQ0]:=dtBCD;
O000QCCCQ0[OOO0OOCOQ0]:=dtBlob;
O000QCCCQ0[OCO0OOCOQ0]:=dtByte;
O000QCCCQ0[O0Q0OOCOQ0]:=dtWord;
O000QCCCQ0[OOQ0OOCOQ0]:=dtUInt32;
O000QCCCQ0[OQQ0OOCOQ0]:=dtUInt64;
O000QCCCQ0[OCQ0OOCOQ0]:=dtUInt64;
O000QCCCQ0[OQQQOQCOQ0]:=dtDate;
O000QCCCQ0[O0CQOQCOQ0]:=dtTime;
O000QCCCQ0[OQC0OOCOQ0]:=dtXML;
O000QCCCQ0[OCC0OOCOQ0]:=dtWideMemo;
O000QCCCQ0[O00OOOCOQ0]:=dtExtString;
O000QCCCQ0[OO0OOOCOQ0]:=dtInt8;
O000QCCCQ0[OQ0OOOCOQ0]:=dtInt64;
O000QCCCQ0[OC0OOOCOQ0]:=dtBytes;
FillChar(@OO00QCCCQ0[dtUnknown],sizeof(OO00QCCCQ0),0);
OO00QCCCQ0[dtUnknown]:=OCQ0QCCOQ0;
OO00QCCCQ0[dtInt8]:=O00OQCCOQ0;
OO00QCCCQ0[dtUInt8]:=O00OQCCOQ0;
OO00QCCCQ0[dtInt16]:=O00OQCCOQ0;
OO00QCCCQ0[dtUInt16]:=O00OQCCOQ0;
OO00QCCCQ0[dtWord]:=O00OQCCOQ0;
OO00QCCCQ0[dtSmallint]:=O00OQCCOQ0;
OO00QCCCQ0[dtInt32]:=O00OQCCOQ0;
OO00QCCCQ0[dtInteger]:=O00OQCCOQ0;
OO00QCCCQ0[dtInt64]:=O00OQCCOQ0;
OO00QCCCQ0[dtLargeint]:=O00OQCCOQ0;
OO00QCCCQ0[dtUInt32]:=O00OQCCOQ0;
OO00QCCCQ0[dtLongWord]:=O00OQCCOQ0;
OO00QCCCQ0[dtUInt64]:=O00OQCCOQ0;
OO00QCCCQ0[dtBoolean]:=OCQOQCCOQ0;
OO00QCCCQ0[dtFloat]:=OQOQOQCOQ0;
OO00QCCCQ0[dtSingle]:=OQOQOQCOQ0;
OO00QCCCQ0[dtCurrency]:=OCOQOQCOQ0;
OO00QCCCQ0[dtDate]:=O0QQOQCOQ0;
OO00QCCCQ0[dtTime]:=O0QQOQCOQ0;
OO00QCCCQ0[dtDateTime]:=O0QQOQCOQ0;
OO00QCCCQ0[dtBlob]:=OOO0OOCOQ0;
OO00QCCCQ0[dtArray]:=OC0OOOCOQ0;
OO00QCCCQ0[dtBytes]:=OC0OOOCOQ0;
OO00QCCCQ0[dtVarBytes]:=OC0OOOCOQ0;
OO00QCCCQ0[dtExtVarBytes]:=OC0OOOCOQ0;
OO00QCCCQ0[dtMemo]:=OOO0OOCOQ0;
OO00QCCCQ0[dtString]:=O00OOOCOQ0;
OO00QCCCQ0[dtExtString]:=O00OOOCOQ0;
OO00QCCCQ0[dtWideString]:=OC0OOOCOQ0;
OO00QCCCQ0[dtExtWideString]:=OC0OOOCOQ0;
OO00QCCCQ0[dtFixedChar]:=O00OOOCOQ0;
OO00QCCCQ0[dtFixedWideChar]:=OC0OOOCOQ0;
OO00QCCCQ0[dtBCD]:=OQOQOQCOQ0;
OO00QCCCQ0[dtFMTBCD]:=OOOQOQCOQ0;
OO00QCCCQ0[dtGuid]:=OO0OQCCOQ0;
OO00QCCCQ0[dtWideMemo]:=OOO0OOCOQ0;
OO00QCCCQ0[dtSQLTimeStamp]:=O0QQOQCOQ0;
OO00QCCCQ0[dtExtended]:=OQOQOQCOQ0;
OO00QCCCQ0[dtXML]:=OQC0OOCOQ0;
FillChar(@OQ00QCCCQ0[dtUnknown],sizeof(OQ00QCCCQ0),0);
OQ00QCCCQ0[dtInt8]:=OC0COQCOQ0;
OQ00QCCCQ0[dtUInt8]:=OC0COQCOQ0;
OQ00QCCCQ0[dtBoolean]:=OOCCOQCOQ0;
OQ00QCCCQ0[dtInt16]:=O0OCOQCOQ0;
OQ00QCCCQ0[dtUInt16]:=O0OOOQCOQ0;
OQ00QCCCQ0[dtInt32]:=OOOCOQCOQ0;
OQ00QCCCQ0[dtUInt32]:=OOOOOQCOQ0;
OQ00QCCCQ0[dtInt64]:=OQ0OOQCOQ0;
OQ00QCCCQ0[dtUInt64]:=OOOOOQCOQ0;
OQ00QCCCQ0[dtSingle]:=O0O0OQCOQ0;
OQ00QCCCQ0[dtFloat]:=OQOCOQCOQ0;
OQ00QCCCQ0[dtExtended]:=OQOCOQCOQ0;
OQ00QCCCQ0[dtDate]:=OOC0OQCOQ0;
OQ00QCCCQ0[dtTime]:=OQC0OQCOQ0;
OQ00QCCCQ0[dtDateTime]:=OOQCOQCOQ0;
OQ00QCCCQ0[dtCurrency]:=O0QCOQCOQ0;
OQ00QCCCQ0[dtBCD]:=OCO0OQCOQ0;
OQ00QCCCQ0[dtFMTBCD]:=OCO0OQCOQ0;
finalization
OCCCQCCCQ0.Free;
end.
