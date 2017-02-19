{$I Tds.inc}
unit TdsHMACUni;
interface
uses
SysUtils,
CLRClasses,CRTypes,CRHashAlgorithm,CRCryptoTransformIntf;
type
O0CQOO0OQ0=class(THashAlgorithm)
protected
OOCQOO0OQ0:TBytes;
function OQCQOO0OQ0:TBytes;
procedure OCCQOO0OQ0(const O00COO0OQ0:TBytes);
public
destructor Destroy;override;
property OQ0COO0OQ0:TBytes read OQCQOO0OQ0 write OCCQOO0OQ0;
end;
OC0COO0OQ0=class(O0CQOO0OQ0)
private
O0OCOO0OQ0:THashAlgorithm;
OOOCOO0OQ0:TBytes;
OQOCOO0OQ0:Boolean;
OCOCOO0OQ0:TBytes;
O0QCOO0OQ0:integer;
protected
function Get_HashSize:Integer;override;
procedure HashCore(const OCQCOO0OQ0:TValueArr;O0CCOO0OQ0,OOCCOO0OQ0:Integer);override;
function HashFinal:TBytes;override;
public
constructor Create(O0O0OO0OQ0:THashAlgorithm;const OOO0OO0OQ0:TBytes);reintroduce;
destructor Destroy;override;
procedure Initialize;override;
end;
implementation
uses
CRDECUtil,
{$IFNDEF UNIDACPRO}
TdsUtils,TdsSSLConsts;
{$ELSE}
TdsUtilsUni,TdsSSLConstsUni;
{$ENDIF}
destructor O0CQOO0OQ0.Destroy;
begin
if OOCQOO0OQ0<>nil then begin
FillChar(OOCQOO0OQ0[0],Length(OOCQOO0OQ0),0);
SetLength(OOCQOO0OQ0,0);
end;
inherited;
end;
function O0CQOO0OQ0.OQCQOO0OQ0:TBytes;
begin
Result:=nil;
if OOCQOO0OQ0=nil then
Exit;
SetLength(Result,Length(OOCQOO0OQ0));
Buffer.BlockCopy(OOCQOO0OQ0,0,Result,0,Length(OOCQOO0OQ0));
end;
procedure O0CQOO0OQ0.OCCQOO0OQ0(const O00COO0OQ0:TBytes);
begin
if FState<>0 then
raise EScError.Create(seHashChangedAfterWrite);
SetLength(OOCQOO0OQ0,Length(O00COO0OQ0));
if Length(O00COO0OQ0)>0 then
Buffer.BlockCopy(O00COO0OQ0,0,OOCQOO0OQ0,0,Length(O00COO0OQ0));
end;
constructor OC0COO0OQ0.Create(O0O0OO0OQ0:THashAlgorithm;const OOO0OO0OQ0:TBytes);
begin
inherited Create;
if O0O0OO0OQ0=nil then
raise EScError.Create(seInvalidInputArgs);
O0OCOO0OQ0:=O0O0OO0OQ0;
OQ0COO0OQ0:=OOO0OO0OQ0;
if O0OCOO0OQ0.HashSize<=32 then
O0QCOO0OQ0:=64
else
O0QCOO0OQ0:=128;
SetLength(OOOCOO0OQ0,O0QCOO0OQ0);
FillChar(OOOCOO0OQ0[0],Length(OOOCOO0OQ0),0);
SetLength(OCOCOO0OQ0,O0QCOO0OQ0);
FillChar(OCOCOO0OQ0[0],Length(OCOCOO0OQ0),0);
Initialize;
end;
destructor OC0COO0OQ0.Destroy;
begin
O0OCOO0OQ0.Free;
inherited;
end;
procedure OC0COO0OQ0.Initialize;
begin
O0OCOO0OQ0.Initialize;
OQOCOO0OQ0:=False;
FState:=0;
FillChar(OOOCOO0OQ0[0],Length(OOOCOO0OQ0),0);
end;
procedure OC0COO0OQ0.HashCore(const OCQCOO0OQ0:TValueArr;O0CCOO0OQ0,OOCCOO0OQ0:Integer);
var
OQCCOO0OQ0:TBytes;
OCCCOO0OQ0:Integer;
begin
if not OQOCOO0OQ0 then begin
SetLength(OQCCOO0OQ0,0);
if Length(OOCQOO0OQ0)>O0QCOO0OQ0 then
OQCCOO0OQ0:=O0OCOO0OQ0.ComputeHash(OOCQOO0OQ0)
else
OQCCOO0OQ0:=OOCQOO0OQ0;
Buffer.BlockCopy(OQCCOO0OQ0,0,OOOCOO0OQ0,0,Length(OQCCOO0OQ0));
for OCCCOO0OQ0:=0 to O0QCOO0OQ0-1 do
OCOCOO0OQ0[OCCCOO0OQ0]:=byte(OOOCOO0OQ0[OCCCOO0OQ0]xor$36);
O0OCOO0OQ0.TransformBlock(OCOCOO0OQ0,0,Length(OCOCOO0OQ0));
OQOCOO0OQ0:=True;
end;
O0OCOO0OQ0.TransformBlock(OCQCOO0OQ0,O0CCOO0OQ0,OOCCOO0OQ0,OCQCOO0OQ0,O0CCOO0OQ0);
end;
function OC0COO0OQ0.HashFinal:TBytes;
const
OO00OO0OQ0:array[0..0]of byte=(0);
var
OQ00OO0OQ0:Integer;
begin
O0OCOO0OQ0.TransformFinalBlock(TBytes(@OO00OO0OQ0),0,0);
SetLength(Result,Length(O0OCOO0OQ0.Hash));
Buffer.BlockCopy(O0OCOO0OQ0.Hash,0,Result,0,Length(Result));
for OQ00OO0OQ0:=0 to O0QCOO0OQ0-1 do
OCOCOO0OQ0[OQ00OO0OQ0]:=byte(OOOCOO0OQ0[OQ00OO0OQ0]xor$5C);
O0OCOO0OQ0.Initialize;
O0OCOO0OQ0.TransformBlock(OCOCOO0OQ0,0,Length(OCOCOO0OQ0));
O0OCOO0OQ0.TransformFinalBlock(Result,0,Length(Result));
Buffer.BlockCopy(O0OCOO0OQ0.Hash,0,Result,0,Length(Result));
OQOCOO0OQ0:=False;
end;
function OC0COO0OQ0.get_HashSize:Integer;
begin
Result:=O0OCOO0OQ0.HashSize;
end;
end.
