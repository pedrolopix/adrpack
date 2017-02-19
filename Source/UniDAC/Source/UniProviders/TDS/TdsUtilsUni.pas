{$I Tds.inc}
unit TdsUtilsUni;
interface
uses
{$IFDEF MSWINDOWS}
Windows,Messages,
{$ENDIF}
{$IFDEF POSIX}
Posix.SysSocket,FMX.Types,
{$ENDIF}
{$IFDEF NEXTGEN}
Generics.Collections,
{$ENDIF}
SysUtils,Classes,SyncObjs,
CLRClasses,CRTypes,CRFunctions,CRVioSocket,
{$IFNDEF UNIDACPRO}
TdsSSLConsts;
{$ELSE}
TdsSSLConstsUni;
{$ENDIF}
{$UNDEF TRIAL}
{$UNDEF TRIAL_BPLCALL}
type
OQO0OQQOQ0=(
OQQCOQQOQ0,
OCQCOQQOQ0,
O0CCOQQOQ0,
OOCCOQQOQ0,
OQCCOQQOQ0,
OCCCOQQOQ0,
O000OQQOQ0,
OO00OQQOQ0,
OQ00OQQOQ0,
OC00OQQOQ0,
O0O0OQQOQ0,
OOO0OQQOQ0
);
TScSymmetricAlgorithms=set of OQO0OQQOQ0;
O00OOQQOQ0=(OCO0OQQOQ0,O0Q0OQQOQ0,OOQ0OQQOQ0,OQQ0OQQOQ0,OCQ0OQQOQ0,O0C0OQQOQ0,OOC0OQQOQ0,OQC0OQQOQ0,OCC0OQQOQ0);
TScHashAlgorithms=set of O00OOQQOQ0;
OCOOOQQOQ0=(OO0OOQQOQ0,OQ0OOQQOQ0,OC0OOQQOQ0,O0OOOQQOQ0,OOOOOQQOQ0,OQOOOQQOQ0);
TScHMACAlgorithms=set of OCOOOQQOQ0;
OQQOOQQOQ0=(O0QOOQQOQ0,OOQOOQQOQ0);
TScKeyExchangeAlgorithms=set of OQQOOQQOQ0;
OOCOOQQOQ0=(OCQOOQQOQ0,O0COOQQOQ0);
TScAsymmetricAlgorithms=set of OOCOOQQOQ0;
OOCQ0QQOQ0=(OQCOOQQOQ0,OCCOOQQOQ0,O00Q0QQOQ0,
OO0Q0QQOQ0,OQ0Q0QQOQ0,OC0Q0QQOQ0,
O0OQ0QQOQ0,OOOQ0QQOQ0,
OQOQ0QQOQ0,OCOQ0QQOQ0,O0QQ0QQOQ0,
OOQQ0QQOQ0,OQQQ0QQOQ0,OCQQ0QQOQ0,O0CQ0QQOQ0);
OO0C0QQOQ0=(OQCQ0QQOQ0,OCCQ0QQOQ0,O00C0QQOQ0);
TScCompressionAlgorithms=set of OO0C0QQOQ0;
type
EScError=class(Exception)
protected
FErrorCode:TScErrorCode;
public
constructor Create(const OQ0C0QQOQ0:string);overload;
constructor Create(OC0C0QQOQ0:TScErrorCode);overload;
{$EXTERNALSYM EScError.Create}
constructor CreateFmt(const O0OC0QQOQ0:string;const OOOC0QQOQ0:array of const;OQOC0QQOQ0:TScErrorCode);
{$EXTERNALSYM EScError.CreateFmt}
function Clone:EScError;
property ErrorCode:TScErrorCode read FErrorCode;
end;
OCOC0QQOQ0=class(TCollectionItem)
protected
function O0QC0QQOQ0:string;virtual;
procedure OOQC0QQOQ0(const OQQC0QQOQ0:string);virtual;
public
property OCQC0QQOQ0:string read O0QC0QQOQ0 write OOQC0QQOQ0;
end;
O0CC0QQOQ0=class of OCOC0QQOQ0;
OOCC0QQOQ0=class(TOwnedCollection)
private
OQCC0QQOQ0:TNotifyEvent;
function OCCC0QQOQ0:string;
procedure OQ000QQOQ0(const OQQC0QQOQ0:string);
protected
procedure Update(OCO00QQOQ0:TCollectionItem);override;
public
procedure Assign(OOQ00QQOQ0:TPersistent);override;
public
constructor Create(OCQ00QQOQ0:TPersistent;O0C00QQOQ0:O0CC0QQOQ0);
property OOC00QQOQ0:TNotifyEvent read OQCC0QQOQ0 write OQCC0QQOQ0;
property OQC00QQOQ0:string read OCCC0QQOQ0 write OQ000QQOQ0;
end;
OCC00QQOQ0=class
public
class function O00O0QQOQ0(OO0O0QQOQ0:TStream):string;
class procedure O0OO0QQOQ0(OOOO0QQOQ0:TStream;const OQOO0QQOQ0:string);
end;
O0QO0QQOQ0=class
public
class function OOQO0QQOQ0(const OQQO0QQOQ0:TBytes;OCQO0QQOQ0:Integer):cardinal;
class procedure O0CO0QQOQ0(const OOCO0QQOQ0:cardinal;var OQCO0QQOQ0:TBytes;OCCO0QQOQ0:Integer);
class function O00QCQQOQ0(const OO0QCQQOQ0:TBytes;OQ0QCQQOQ0:Integer):cardinal;
class procedure OC0QCQQOQ0(const O0OQCQQOQ0:cardinal;var OOOQCQQOQ0:TBytes;OQOQCQQOQ0:Integer);
class procedure OCOQCQQOQ0(var O0QQCQQOQ0:array of byte;OOQQCQQOQ0,OQQQCQQOQ0:Integer);
class function OCQQCQQOQ0(const O0CQCQQOQ0:array of byte;OOCQCQQOQ0:Integer):Integer;
class procedure OQCQCQQOQ0(OCCQCQQOQ0:TStream;O00CCQQOQ0:Integer);
end;
OQ0CCQQOQ0=procedure(OC0CCQQOQ0:TObject)of object;
O0OCCQQOQ0=procedure(OOOCCQQOQ0:TObject;OQOCCQQOQ0:Exception)of object;
OCOCCQQOQ0=procedure(O0QCCQQOQ0:TObject;OOQCCQQOQ0:Boolean)of object;
function OQQCCQQOQ0(const OCQCCQQOQ0:Char;const O0CCCQQOQ0:string):TStringList;
function OCCCCQQOQ0(const O000CQQOQ0:string):string;
function OQ00CQQOQ0(const OC00CQQOQ0:TBytes;const O0O0CQQOQ0:string=''):string;
procedure OQO0CQQOQ0(OCO0CQQOQ0:TCriticalSection);
procedure O0Q0CQQOQ0(OOQ0CQQOQ0:TCriticalSection);
{$IFDEF POSIX}
type
TSockAddr=sockaddr;
{$EXTERNALSYM TSockAddr}
{$ENDIF}
function OQQ0CQQOQ0:integer;
{$IFNDEF VER7P}
const
HoursPerDay=24;
MinsPerHour=60;
SecsPerMin=60;
UnixDateDelta=25569;
{$ENDIF}
{$IFDEF VER16P}
{$IFNDEF MSWINDOWS}
function GetCurrentThreadID:TThreadID;
{$ENDIF}
{$ENDIF}
const
OCQ0CQQOQ0='SecureBridge';
implementation
uses
StrUtils,
{$IFDEF POSIX}
Posix.Errno;
{$ENDIF}
{$IFDEF MSWINDOWS}
{$IFDEF WIN32_64}SysConst,Registry,{$ENDIF}
WinSock;
{$ENDIF}
{$IFDEF UNIX}
baseunix,unix,netdb;
{$ENDIF}
function OQQ0CQQOQ0:integer;
begin
{$IFDEF MSWINDOWS}
Result:=WSAGetLastError;
{$ELSE}
Result:=errno;
{$ENDIF}
end;
constructor EScError.Create(const OQ0C0QQOQ0:string);
begin
inherited Create(OQ0C0QQOQ0);
FErrorCode:=seInternalError;
end;
constructor EScError.Create(OC0C0QQOQ0:TScErrorCode);
begin
inherited Create(ScErrorMessages[OC0C0QQOQ0]);
FErrorCode:=OC0C0QQOQ0;
end;
constructor EScError.CreateFmt(const O0OC0QQOQ0:string;const OOOC0QQOQ0:array of const;OQOC0QQOQ0:TScErrorCode);
begin
inherited CreateFmt(O0OC0QQOQ0,OOOC0QQOQ0);
FErrorCode:=OQOC0QQOQ0;
end;
function EScError.Clone:EScError;
begin
Result:=EScError.Create(Self.Message);
Result.FErrorCode:=Self.FErrorCode;
end;
function OCOC0QQOQ0.O0QC0QQOQ0:string;
begin
Result:='';
end;
procedure OCOC0QQOQ0.OOQC0QQOQ0(const OQQC0QQOQ0:string);
begin
end;
constructor OOCC0QQOQ0.Create(OCQ00QQOQ0:TPersistent;O0C00QQOQ0:O0CC0QQOQ0);
begin
inherited Create(OCQ00QQOQ0,O0C00QQOQ0);
end;
procedure OOCC0QQOQ0.Update(OCO00QQOQ0:TCollectionItem);
begin
if Assigned(OOC00QQOQ0)then OOC00QQOQ0(Self);
end;
procedure OOCC0QQOQ0.Assign(OOQ00QQOQ0:TPersistent);
begin
inherited Assign(OOQ00QQOQ0);
end;
function OOCC0QQOQ0.OCCC0QQOQ0:string;
var
O0000QQOQ0:StringBuilder;
OO000QQOQ0:Integer;
begin
O0000QQOQ0:=StringBuilder.Create;
try
for OO000QQOQ0:=0 to Count-1 do begin
if OO000QQOQ0>0 then
O0000QQOQ0.Append(',');
O0000QQOQ0.Append(OCOC0QQOQ0(Items[OO000QQOQ0]).OCQC0QQOQ0);
end;
Result:=O0000QQOQ0.ToString;
finally
O0000QQOQ0.Free;
end;
end;
procedure OOCC0QQOQ0.OQ000QQOQ0(const OQQC0QQOQ0:string);
var
OC000QQOQ0,O0O00QQOQ0:Integer;
OOO00QQOQ0:Integer;
begin
if OQC00QQOQ0<>OQQC0QQOQ0 then begin
Clear;
OOO00QQOQ0:=Length(TrimRight(OQQC0QQOQ0));
if OOO00QQOQ0=0 then
Exit;
O0O00QQOQ0:=0;
while O0O00QQOQ0<OOO00QQOQ0 do begin
OC000QQOQ0:=O0O00QQOQ0+1;
O0O00QQOQ0:=PosEx(',',OQQC0QQOQ0,OC000QQOQ0);
if O0O00QQOQ0=0 then
O0O00QQOQ0:=OOO00QQOQ0+1;
OCOC0QQOQ0(Add).OCQC0QQOQ0:=Trim(Copy(OQQC0QQOQ0,OC000QQOQ0,O0O00QQOQ0-OC000QQOQ0));
end;
end;
end;
class function OCC00QQOQ0.O00O0QQOQ0(OO0O0QQOQ0:TStream):string;
var
OQ0O0QQOQ0:TBytes;
OC0O0QQOQ0:integer;
begin
SetLength(OQ0O0QQOQ0,1024);
OC0O0QQOQ0:=0;
while OO0O0QQOQ0.Read(OQ0O0QQOQ0[OC0O0QQOQ0],1)>0 do begin
if OQ0O0QQOQ0[OC0O0QQOQ0]=$0A then
Break;
Inc(OC0O0QQOQ0);
if OC0O0QQOQ0=Length(OQ0O0QQOQ0)then
SetLength(OQ0O0QQOQ0,OC0O0QQOQ0*2);
end;
Result:=Encoding.ASCII.GetString(OQ0O0QQOQ0,0,OC0O0QQOQ0);
end;
class procedure OCC00QQOQ0.O0OO0QQOQ0(OOOO0QQOQ0:TStream;const OQOO0QQOQ0:string);
var
OCOO0QQOQ0:Byte;
begin
if OQOO0QQOQ0<>''then
OOOO0QQOQ0.WriteBuffer(Encoding.ASCII.GetBytes(OQOO0QQOQ0)[0],Length(OQOO0QQOQ0));
OCOO0QQOQ0:=$0A;
OOOO0QQOQ0.WriteBuffer(OCOO0QQOQ0,1);
end;
class function O0QO0QQOQ0.OOQO0QQOQ0(const OQQO0QQOQ0:TBytes;OCQO0QQOQ0:Integer):cardinal;
begin
Result:=((cardinal(OQQO0QQOQ0[OCQO0QQOQ0]))or
(cardinal(OQQO0QQOQ0[OCQO0QQOQ0+1])shl 8)or
(cardinal(OQQO0QQOQ0[OCQO0QQOQ0+2])shl 16)or
(cardinal(OQQO0QQOQ0[OCQO0QQOQ0+3])shl 24));
end;
class procedure O0QO0QQOQ0.O0CO0QQOQ0(const OOCO0QQOQ0:cardinal;var OQCO0QQOQ0:TBytes;OCCO0QQOQ0:Integer);
begin
OQCO0QQOQ0[OCCO0QQOQ0]:=byte(OOCO0QQOQ0);
OQCO0QQOQ0[OCCO0QQOQ0+1]:=byte(OOCO0QQOQ0 shr 8);
OQCO0QQOQ0[OCCO0QQOQ0+2]:=byte(OOCO0QQOQ0 shr 16);
OQCO0QQOQ0[OCCO0QQOQ0+3]:=byte(OOCO0QQOQ0 shr 24);
end;
class function O0QO0QQOQ0.O00QCQQOQ0(const OO0QCQQOQ0:TBytes;OQ0QCQQOQ0:Integer):cardinal;
begin
Result:=((cardinal(OO0QCQQOQ0[OQ0QCQQOQ0])shl 24)or
(cardinal(OO0QCQQOQ0[OQ0QCQQOQ0+1])shl 16)or
(cardinal(OO0QCQQOQ0[OQ0QCQQOQ0+2])shl 8)or
(cardinal(OO0QCQQOQ0[OQ0QCQQOQ0+3])));
end;
class procedure O0QO0QQOQ0.OC0QCQQOQ0(const O0OQCQQOQ0:cardinal;var OOOQCQQOQ0:TBytes;OQOQCQQOQ0:Integer);
begin
OOOQCQQOQ0[OQOQCQQOQ0]:=byte(O0OQCQQOQ0 shr 24);
OOOQCQQOQ0[OQOQCQQOQ0+1]:=byte(O0OQCQQOQ0 shr 16);
OOOQCQQOQ0[OQOQCQQOQ0+2]:=byte(O0OQCQQOQ0 shr 8);
OOOQCQQOQ0[OQOQCQQOQ0+3]:=byte(O0OQCQQOQ0);
end;
class procedure O0QO0QQOQ0.OCOQCQQOQ0(var O0QQCQQOQ0:array of byte;OOQQCQQOQ0,OQQQCQQOQ0:Integer);
begin
O0QQCQQOQ0[OOQQCQQOQ0]:=byte(cardinal(OQQQCQQOQ0)shr 24);
O0QQCQQOQ0[OOQQCQQOQ0+1]:=byte(cardinal(OQQQCQQOQ0)shr 16);
O0QQCQQOQ0[OOQQCQQOQ0+2]:=byte(cardinal(OQQQCQQOQ0)shr 8);
O0QQCQQOQ0[OOQQCQQOQ0+3]:=byte(cardinal(OQQQCQQOQ0));
end;
class function O0QO0QQOQ0.OCQQCQQOQ0(const O0CQCQQOQ0:array of byte;OOCQCQQOQ0:Integer):Integer;
begin
Result:=(integer(O0CQCQQOQ0[OOCQCQQOQ0])shl 24)or
(integer(O0CQCQQOQ0[OOCQCQQOQ0+1])shl 16)or
(integer(O0CQCQQOQ0[OOCQCQQOQ0+2])shl 8)or
integer(O0CQCQQOQ0[OOCQCQQOQ0+3]);
end;
class procedure O0QO0QQOQ0.OQCQCQQOQ0(OCCQCQQOQ0:TStream;O00CCQQOQ0:Integer);
var
OO0CCQQOQ0:array[0..3]of byte;
begin
OCOQCQQOQ0(OO0CCQQOQ0,0,O00CCQQOQ0);
OCCQCQQOQ0.WriteBuffer(OO0CCQQOQ0,4);
end;
procedure OQO0CQQOQ0(OCO0CQQOQ0:TCriticalSection);
begin
OCO0CQQOQ0.Enter;
end;
procedure O0Q0CQQOQ0(OOQ0CQQOQ0:TCriticalSection);
begin
OOQ0CQQOQ0.Leave;
end;
function OQQCCQQOQ0(const OCQCCQQOQ0:Char;const O0CCCQQOQ0:string):TStringList;
var
OOCCCQQOQ0,OQCCCQQOQ0:Integer;
begin
Result:=TStringList.Create;
OOCCCQQOQ0:=1;
for OQCCCQQOQ0:=1 to Length(O0CCCQQOQ0)do begin
if O0CCCQQOQ0[OQCCCQQOQ0]=OCQCCQQOQ0 then begin
Result.Add(Copy(O0CCCQQOQ0,OOCCCQQOQ0,OQCCCQQOQ0-OOCCCQQOQ0));
OOCCCQQOQ0:=OQCCCQQOQ0+1;
end;
end;
Result.Add(Copy(O0CCCQQOQ0,OOCCCQQOQ0,Length(O0CCCQQOQ0)));
end;
function OCCCCQQOQ0(const O000CQQOQ0:string):string;
var
OO00CQQOQ0:Integer;
begin
Result:=O000CQQOQ0;
OO00CQQOQ0:=Pos(' ',Result);
while OO00CQQOQ0>0 do begin
Result:=Copy(Result,1,OO00CQQOQ0-1)+Copy(Result,OO00CQQOQ0+1,Length(Result));
OO00CQQOQ0:=Pos(' ',Result);
end;
end;
function OQ00CQQOQ0(const OC00CQQOQ0:TBytes;const O0O0CQQOQ0:string=''):string;
var
OOO0CQQOQ0:Integer;
begin
Result:='';
for OOO0CQQOQ0:=0 to Length(OC00CQQOQ0)-1 do begin
if OOO0CQQOQ0>0 then
Result:=Result+O0O0CQQOQ0;
Result:=Result+LowerCase(IntToHex(OC00CQQOQ0[OOO0CQQOQ0],2));
end;
end;
{$IFDEF VER16P}
{$IFNDEF MSWINDOWS}
function GetCurrentThreadID:TThreadID;
begin
Result:=TThread.CurrentThread.ThreadID;
end;
{$ENDIF}
{$ENDIF}
initialization
finalization
end.
