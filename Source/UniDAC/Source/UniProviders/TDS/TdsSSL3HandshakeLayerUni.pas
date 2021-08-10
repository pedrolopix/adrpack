//////////////////////////////////////////////////
//  SecureBridge Components
//  Copyright © 2007-2020 Devart. All right reserved.
//////////////////////////////////////////////////
{$I Tds.inc}
unit TdsSSL3HandshakeLayerUni;
interface
uses
SysUtils,
CLRClasses,CRTypes,CRHash,CRHashAlgorithm,CRHMAC,
{$IFNDEF UNIDACPRO}
TdsUtils,TdsSSLTypes,TdsCipherSuites,
TdsLayers,TdsSSLMessages,TdsAlgorithmSupport;
{$ELSE}
TdsUtilsUni,TdsSSLTypesUni,TdsCipherSuitesUni,
TdsLayersUni,TdsSSLMessagesUni,TdsAlgorithmSupportUni;
{$ENDIF}
type
OCQQQ0QCQ0=class
private
O0CQQ0QCQ0:TBytes;
OOCQQ0QCQ0:TBytes;
OQCQQ0QCQ0:Integer;
OCCQQ0QCQ0:TBytes;
O00CQ0QCQ0:THash_MD5;
OO0CQ0QCQ0:THash_SHA1;
OQ0CQ0QCQ0:Integer;
protected
function OC0CQ0QCQ0:TBytes;
public
constructor Create(const OCOCQ0QCQ0,O0QCQ0QCQ0:TBytes;OOQCQ0QCQ0:Boolean);
destructor Destroy;override;
function OCQCQ0QCQ0(O0CCQ0QCQ0:Integer):TBytes;
procedure OQCCQ0QCQ0;
end;
OCCCQ0QCQ0=class(TKeyedHashAlgorithm)
private
O000Q0QCQ0:THashAlgorithm;
OO00Q0QCQ0:Boolean;
OQ00Q0QCQ0,OC00Q0QCQ0:TBytes;
protected
function Get_HashSize:Integer;override;
procedure HashCore(const OQO0Q0QCQ0:TValueArr;OCO0Q0QCQ0,O0Q0Q0QCQ0:Integer);override;
function HashFinal:TBytes;override;
public
constructor Create(O0C0Q0QCQ0:OC0OCOQOQ0;const OOC0Q0QCQ0:TBytes);reintroduce;
destructor Destroy;override;
procedure Initialize;override;
end;
OO0OQ0QCQ0=class(TKeyedHashAlgorithm)
private
OQ0OQ0QCQ0:THashAlgorithm;
OC0OQ0QCQ0,O0OOQ0QCQ0:TBytes;
protected
function Get_HashSize:Integer;override;
procedure HashCore(const OQO0Q0QCQ0:TValueArr;OCO0Q0QCQ0,O0Q0Q0QCQ0:Integer);override;
function HashFinal:TBytes;override;
public
constructor Create(O0C0Q0QCQ0:OC0OCOQOQ0;OOQOQ0QCQ0:THashAlgorithm;const OOC0Q0QCQ0:TBytes);reintroduce;
procedure Initialize;override;
end;
OCQOQ0QCQ0=class(O00QC0O0Q0)
public
function O0QCC0O0Q0(const O0COQ0QCQ0:TCipherDefinition;OOCOQ0QCQ0:OO0OCQQ0Q0):OC0OC0Q0Q0;override;
function O00CQ0O0Q0:THashAlgorithm;override;
procedure OO00C0O0Q0(const OCQQOCOCQ0,O0CQOCOCQ0:TBytes;const OOCQOCOCQ0:string);override;
function OOOQQ0O0Q0:TBytes;override;
procedure OQOQQ0O0Q0(const OO0COCOCQ0:TBytes;OQ0COCOCQ0,OC0COCOCQ0:integer);override;
function OO0CQ0O0Q0:OQ0Q0QQ0Q0;override;
function OQ0CQ0O0Q0:OCO0OOQ0Q0;override;
end;
implementation
uses
CRDECUtil,CRSymmetricAlgorithm,
{$IFNDEF UNIDACPRO}
TdsMD5SHA1CSP,TdsSSLConsts;
{$ELSE}
TdsMD5SHA1CSPUni,TdsSSLConstsUni;
{$ENDIF}
constructor OCQQQ0QCQ0.Create(const OCOCQ0QCQ0,O0QCQ0QCQ0:TBytes;OOQCQ0QCQ0:Boolean);
begin
inherited Create;
if Length(O0QCQ0QCQ0)<>64 then
raise EScError.Create(seInvalidInputArgs);
SetLength(O0CQQ0QCQ0,Length(OCOCQ0QCQ0));
if Length(OCOCQ0QCQ0)>0 then
Buffer.BlockCopy(OCOCQ0QCQ0,0,O0CQQ0QCQ0,0,Length(OCOCQ0QCQ0));
SetLength(OCCQQ0QCQ0,64);
if OOQCQ0QCQ0 then
Buffer.BlockCopy(O0QCQ0QCQ0,0,OCCQQ0QCQ0,0,64)
else begin
Buffer.BlockCopy(O0QCQ0QCQ0,0,OCCQQ0QCQ0,32,32);
Buffer.BlockCopy(O0QCQ0QCQ0,32,OCCQQ0QCQ0,0,32);
end;
O00CQ0QCQ0:=THash_MD5.Create;
OO0CQ0QCQ0:=THash_SHA1.Create;
OQCCQ0QCQ0;
end;
destructor OCQQQ0QCQ0.Destroy;
begin
O00CQ0QCQ0.Free;
OO0CQ0QCQ0.Free;
FillChar(O0CQQ0QCQ0[0],Length(O0CQQ0QCQ0),0);
FillChar(OOCQQ0QCQ0[0],Length(OOCQQ0QCQ0),0);
FillChar(OCCQQ0QCQ0[0],Length(OCCQQ0QCQ0),0);
inherited;
end;
function OCQQQ0QCQ0.OC0CQ0QCQ0:TBytes;
var
O0OCQ0QCQ0:TBytes;
OOOCQ0QCQ0:Integer;
begin
if OQ0CQ0QCQ0>26 then
raise EScError.Create(seSsl3PsepdoRandomError);
SetLength(O0OCQ0QCQ0,OQ0CQ0QCQ0);
for OOOCQ0QCQ0:=0 to OQ0CQ0QCQ0-1 do
O0OCQ0QCQ0[OOOCQ0QCQ0]:=Byte(64+OQ0CQ0QCQ0);
OO0CQ0QCQ0.TransformBlock(O0OCQ0QCQ0,0,Length(O0OCQ0QCQ0));
OO0CQ0QCQ0.TransformBlock(O0CQQ0QCQ0,0,Length(O0CQQ0QCQ0));
OO0CQ0QCQ0.TransformFinalBlock(OCCQQ0QCQ0,0,Length(OCCQQ0QCQ0));
O00CQ0QCQ0.TransformBlock(O0CQQ0QCQ0,0,Length(O0CQQ0QCQ0));
O00CQ0QCQ0.TransformFinalBlock(OO0CQ0QCQ0.Hash,0,20);
Result:=O00CQ0QCQ0.Hash;
OO0CQ0QCQ0.Initialize;
O00CQ0QCQ0.Initialize;
Inc(OQ0CQ0QCQ0);
end;
function OCQQQ0QCQ0.OCQCQ0QCQ0(O0CCQ0QCQ0:Integer):TBytes;
var
OOCCQ0QCQ0:Integer;
begin
if O0CCQ0QCQ0<0 then
raise EScError.Create(seInvalidInputArgs);
SetLength(Result,O0CCQ0QCQ0);
OOCCQ0QCQ0:=0;
while OOCCQ0QCQ0<Length(Result)do begin
if(OOCCQ0QCQ0+Length(OOCQQ0QCQ0)-OQCQQ0QCQ0)>=O0CCQ0QCQ0 then begin
Buffer.BlockCopy(OOCQQ0QCQ0,OQCQQ0QCQ0,Result,OOCCQ0QCQ0,O0CCQ0QCQ0-OOCCQ0QCQ0);
OQCQQ0QCQ0:=OQCQQ0QCQ0+O0CCQ0QCQ0-OOCCQ0QCQ0;
OOCCQ0QCQ0:=Length(Result);
end
else begin
Buffer.BlockCopy(OOCQQ0QCQ0,OQCQQ0QCQ0,Result,OOCCQ0QCQ0,Length(OOCQQ0QCQ0)-OQCQQ0QCQ0);
OOCCQ0QCQ0:=OOCCQ0QCQ0+Length(OOCQQ0QCQ0)-OQCQQ0QCQ0;
OOCQQ0QCQ0:=OC0CQ0QCQ0;
OQCQQ0QCQ0:=0;
end;
end;
end;
procedure OCQQQ0QCQ0.OQCCQ0QCQ0;
begin
OQ0CQ0QCQ0:=1;
OOCQQ0QCQ0:=OC0CQ0QCQ0;
OQCQQ0QCQ0:=0;
end;
constructor OCCCQ0QCQ0.Create(O0C0Q0QCQ0:OC0OCOQOQ0;const OOC0Q0QCQ0:TBytes);
var
OQC0Q0QCQ0:Integer;
begin
inherited Create;
if Length(OOC0Q0QCQ0)=0 then
raise EScError.Create(seInvalidInputArgs);
if O0C0Q0QCQ0=O00OCOQOQ0 then begin
O000Q0QCQ0:=THash_MD5.Create;
OQC0Q0QCQ0:=48;
end
else if O0C0Q0QCQ0=OCQ0COQOQ0 then begin
O000Q0QCQ0:=THash_SHA1.Create;
OQC0Q0QCQ0:=40;
end
else begin
OQC0Q0QCQ0:=0;
Assert(False);
end;
SetLength(OQ00Q0QCQ0,OQC0Q0QCQ0);
SetLength(OC00Q0QCQ0,OQC0Q0QCQ0);
FillChar(OQ00Q0QCQ0[0],OQC0Q0QCQ0,$36);
FillChar(OC00Q0QCQ0[0],OQC0Q0QCQ0,$5C);
SetLength(FKeyValue,Length(OOC0Q0QCQ0));
Buffer.BlockCopy(OOC0Q0QCQ0,0,FKeyValue,0,Length(OOC0Q0QCQ0));
Initialize;
end;
destructor OCCCQ0QCQ0.Destroy;
begin
O000Q0QCQ0.Free;
inherited;
end;
procedure OCCCQ0QCQ0.Initialize;
begin
O000Q0QCQ0.Initialize;
OO00Q0QCQ0:=False;
FState:=0;
end;
procedure OCCCQ0QCQ0.HashCore(const OQO0Q0QCQ0:TValueArr;OCO0Q0QCQ0,O0Q0Q0QCQ0:Integer);
begin
if not OO00Q0QCQ0 then begin
O000Q0QCQ0.TransformBlock(FKeyValue,0,Length(FKeyValue));
O000Q0QCQ0.TransformBlock(OQ00Q0QCQ0,0,Length(OQ00Q0QCQ0));
OO00Q0QCQ0:=True;
end;
O000Q0QCQ0.TransformBlock(OQO0Q0QCQ0,OCO0Q0QCQ0,O0Q0Q0QCQ0,OQO0Q0QCQ0,OCO0Q0QCQ0);
end;
function OCCCQ0QCQ0.HashFinal:TBytes;
var
OQQ0Q0QCQ0:TBytes;
begin
O000Q0QCQ0.TransformFinalBlock(nil,0,0);
OQQ0Q0QCQ0:=O000Q0QCQ0.Hash;
O000Q0QCQ0.Initialize;
O000Q0QCQ0.TransformBlock(FKeyValue,0,Length(FKeyValue));
O000Q0QCQ0.TransformBlock(OC00Q0QCQ0,0,Length(OC00Q0QCQ0));
O000Q0QCQ0.TransformFinalBlock(OQQ0Q0QCQ0,0,Length(OQQ0Q0QCQ0));
OO00Q0QCQ0:=False;
Result:=O000Q0QCQ0.Hash;
end;
function OCCCQ0QCQ0.get_HashSize:Integer;
begin
Result:=O000Q0QCQ0.HashSize;
end;
constructor OO0OQ0QCQ0.Create(O0C0Q0QCQ0:OC0OCOQOQ0;OOQOQ0QCQ0:THashAlgorithm;const OOC0Q0QCQ0:TBytes);
var
OQC0Q0QCQ0:Integer;
begin
inherited Create;
if Length(OOC0Q0QCQ0)=0 then
raise EScError.Create(seInvalidInputArgs);
if O0C0Q0QCQ0=O00OCOQOQ0 then
OQC0Q0QCQ0:=48
else if O0C0Q0QCQ0=OCQ0COQOQ0 then
OQC0Q0QCQ0:=40
else begin
OQC0Q0QCQ0:=0;
Assert(False);
end;
SetLength(OC0OQ0QCQ0,OQC0Q0QCQ0);
SetLength(O0OOQ0QCQ0,OQC0Q0QCQ0);
FillChar(OC0OQ0QCQ0[0],OQC0Q0QCQ0,$36);
FillChar(O0OOQ0QCQ0[0],OQC0Q0QCQ0,$5C);
OQ0OQ0QCQ0:=OOQOQ0QCQ0;
SetLength(FKeyValue,Length(OOC0Q0QCQ0));
Buffer.BlockCopy(OOC0Q0QCQ0,0,FKeyValue,0,Length(OOC0Q0QCQ0));
end;
procedure OO0OQ0QCQ0.Initialize;
begin
OQ0OQ0QCQ0.Initialize;
FState:=0;
end;
procedure OO0OQ0QCQ0.HashCore(const OQO0Q0QCQ0:TValueArr;OCO0Q0QCQ0,O0Q0Q0QCQ0:Integer);
begin
OQ0OQ0QCQ0.TransformBlock(OQO0Q0QCQ0,OCO0Q0QCQ0,O0Q0Q0QCQ0,OQO0Q0QCQ0,OCO0Q0QCQ0);
end;
function OO0OQ0QCQ0.HashFinal:TBytes;
var
OQQ0Q0QCQ0:TBytes;
begin
OQ0OQ0QCQ0.TransformBlock(FKeyValue,0,Length(FKeyValue));
OQ0OQ0QCQ0.TransformFinalBlock(OC0OQ0QCQ0,0,Length(OC0OQ0QCQ0));
OQQ0Q0QCQ0:=OQ0OQ0QCQ0.Hash;
OQ0OQ0QCQ0.Initialize;
OQ0OQ0QCQ0.TransformBlock(FKeyValue,0,Length(FKeyValue));
OQ0OQ0QCQ0.TransformBlock(O0OOQ0QCQ0,0,Length(O0OOQ0QCQ0));
OQ0OQ0QCQ0.TransformFinalBlock(OQQ0Q0QCQ0,0,Length(OQQ0Q0QCQ0));
Result:=OQ0OQ0QCQ0.Hash;
end;
function OO0OQ0QCQ0.get_HashSize:Integer;
begin
Result:=OQ0OQ0QCQ0.HashSize;
end;
function OCQOQ0QCQ0.O0QCC0O0Q0(
const O0COQ0QCQ0:TCipherDefinition;OOCOQ0QCQ0:OO0OCQQ0Q0):OC0OC0Q0Q0;
var
OQCOQ0QCQ0,OCCOQ0QCQ0:TSymmetricAlgorithm;
O00QOCOCQ0,OO0QOCOCQ0,OQ0QOCOCQ0,OC0QOCOCQ0,O0OQOCOCQ0,OOOQOCOCQ0:TBytes;
OQOQOCOCQ0:TBytes;
OCOQOCOCQ0:OCQQQ0QCQ0;
O0QQOCOCQ0:THash_MD5;
OOQQOCOCQ0,OQQQOCOCQ0:integer;
begin
OQOQOCOCQ0:=OQQQC0O0Q0;
Result:=OC0OC0Q0Q0.Create;
try
OQCOQ0QCQ0:=nil;
OCCOQ0QCQ0:=nil;
try
OQCOQ0QCQ0:=TSymmetricAlgorithm(O0COQ0QCQ0.CipherAlgorithmClass.Create);
OCCOQ0QCQ0:=TSymmetricAlgorithm(O0COQ0QCQ0.CipherAlgorithmClass.Create);
if O0COQ0QCQ0.CipherMode=cmECB then
OQQQOCOCQ0:=0
else
OQQQOCOCQ0:=OQCOQ0QCQ0.BlockSize;
OCOQOCOCQ0:=OCQQQ0QCQ0.Create(OCOQC0O0Q0,OQOQOCOCQ0,False);
try
O00QOCOCQ0:=OCOQOCOCQ0.OCQCQ0QCQ0(OOOQ0C0OQ0.OOQC0C0OQ0(O0COQ0QCQ0.HashAlgorithm));
OO0QOCOCQ0:=OCOQOCOCQ0.OCQCQ0QCQ0(OOOQ0C0OQ0.OOQC0C0OQ0(O0COQ0QCQ0.HashAlgorithm));
OQ0QOCOCQ0:=OCOQOCOCQ0.OCQCQ0QCQ0(O0COQ0QCQ0.KeyMaterialLength);
OC0QOCOCQ0:=OCOQOCOCQ0.OCQCQ0QCQ0(O0COQ0QCQ0.KeyMaterialLength);
O0OQOCOCQ0:=OCOQOCOCQ0.OCQCQ0QCQ0(OQQQOCOCQ0);
OOOQOCOCQ0:=OCOQOCOCQ0.OCQCQ0QCQ0(OQQQOCOCQ0);
finally
OCOQOCOCQ0.Free;
end;
if O0COQ0QCQ0.Exportable then begin
O0QQOCOCQ0:=THash_MD5.Create;
try
OOQQOCOCQ0:=Length(OQOQOCOCQ0)div 2;
O0QQOCOCQ0.TransformBlock(OQ0QOCOCQ0,0,Length(OQ0QOCOCQ0));
O0QQOCOCQ0.TransformFinalBlock(OQOQOCOCQ0,0,Length(OQOQOCOCQ0));
SetLength(OQ0QOCOCQ0,O0COQ0QCQ0.ExpandedKeyLength);
Buffer.BlockCopy(O0QQOCOCQ0.Hash,0,OQ0QOCOCQ0,0,Length(OQ0QOCOCQ0));
O0QQOCOCQ0.Initialize();
O0QQOCOCQ0.TransformBlock(OC0QOCOCQ0,0,Length(OC0QOCOCQ0));
O0QQOCOCQ0.TransformBlock(OQOQOCOCQ0,OOQQOCOCQ0,OOQQOCOCQ0);
O0QQOCOCQ0.TransformFinalBlock(OQOQOCOCQ0,0,OOQQOCOCQ0);
SetLength(OC0QOCOCQ0,O0COQ0QCQ0.ExpandedKeyLength);
Buffer.BlockCopy(O0QQOCOCQ0.Hash,0,OC0QOCOCQ0,0,Length(OC0QOCOCQ0));
O0QQOCOCQ0.Initialize();
O0QQOCOCQ0.TransformFinalBlock(OQOQOCOCQ0,0,Length(OQOQOCOCQ0));
SetLength(O0OQOCOCQ0,OQQQOCOCQ0);
Buffer.BlockCopy(O0QQOCOCQ0.Hash,0,O0OQOCOCQ0,0,Length(O0OQOCOCQ0));
O0QQOCOCQ0.Initialize();
O0QQOCOCQ0.TransformBlock(OQOQOCOCQ0,OOQQOCOCQ0,OOQQOCOCQ0);
O0QQOCOCQ0.TransformFinalBlock(OQOQOCOCQ0,0,OOQQOCOCQ0);
SetLength(OOOQOCOCQ0,OQQQOCOCQ0);
Buffer.BlockCopy(O0QQOCOCQ0.Hash,0,OOOQOCOCQ0,0,Length(OOOQOCOCQ0));
finally
O0QQOCOCQ0.Free;
end;
end;
OQCOQ0QCQ0.Mode:=O0COQ0QCQ0.CipherMode;
OQCOQ0QCQ0.Key:=OQ0QOCOCQ0;
OQCOQ0QCQ0.IV:=O0OQOCOCQ0;
OCCOQ0QCQ0.Mode:=O0COQ0QCQ0.CipherMode;
OCCOQ0QCQ0.Key:=OC0QOCOCQ0;
OCCOQ0QCQ0.IV:=OOOQOCOCQ0;
Result.O0OOC0Q0Q0:=OQCOQ0QCQ0;
Result.OOOOC0Q0Q0:=OCCOQ0QCQ0;
except
OQCOQ0QCQ0.Free;
OCCOQ0QCQ0.Free;
raise;
end;
Result.OQOOC0Q0Q0:=OCCCQ0QCQ0.Create(O0COQ0QCQ0.HashAlgorithm,O00QOCOCQ0);
Result.OCOOC0Q0Q0:=OCCCQ0QCQ0.Create(O0COQ0QCQ0.HashAlgorithm,OO0QOCOCQ0);
except
Result.Free;
raise
end;
FillChar(O00QOCOCQ0[0],Length(O00QOCOCQ0),0);
FillChar(OO0QOCOCQ0[0],Length(OO0QOCOCQ0),0);
FillChar(OQ0QOCOCQ0[0],Length(OQ0QOCOCQ0),0);
FillChar(OC0QOCOCQ0[0],Length(OC0QOCOCQ0),0);
if Length(O0OQOCOCQ0)>0 then
FillChar(O0OQOCOCQ0[0],Length(O0OQOCOCQ0),0);
if Length(OOOQOCOCQ0)>0 then
FillChar(OOOQOCOCQ0[0],Length(OOOQOCOCQ0),0);
FillChar(OQOQOCOCQ0[0],Length(OQOQOCOCQ0),0);
end;
function OCQOQ0QCQ0.O00CQ0O0Q0:THashAlgorithm;
begin
Result:=OO0COCO0Q0.Create;
OO0COCO0Q0(Result).OC00OCO0Q0:=OO0Q0QQ0Q0;
end;
procedure OCQOQ0QCQ0.OO00C0O0Q0(const OCQQOCOCQ0,O0CQOCOCQ0:TBytes;const OOCQOCOCQ0:string);
var
OQCQOCOCQ0:OCQQQ0QCQ0;
begin
OQCQOCOCQ0:=OCQQQ0QCQ0.Create(OCQQOCOCQ0,O0CQOCOCQ0,True);
try
OCOQC0O0Q0:=OQCQOCOCQ0.OCQCQ0QCQ0(48);
finally
OQCQOCOCQ0.Free;
end;
end;
function OCQOQ0QCQ0.OOOQQ0O0Q0:TBytes;
const
OCCQOCOCQ0:array[0..3]of byte=($43,$4C,$4E,$54);
var
O00COCOCQ0:OO0COCO0Q0;
begin
O00COCOCQ0:=OO0COCO0Q0.Create;
try
O00COCOCQ0.OC00OCO0Q0:=OO0Q0QQ0Q0;
O00COCOCQ0.O0O0OCO0Q0:=OCOQC0O0Q0;
O00COCOCQ0.TransformBlock(OOOQC0O0Q0,0,OQOQC0O0Q0);
O00COCOCQ0.TransformBlock(@OCCQOCOCQ0[0],0,Length(OCCQOCOCQ0),@OCCQOCOCQ0[0],0);
O00COCOCQ0.TransformFinalBlock(nil,0,0);
Result:=O00COCOCQ0.Hash;
finally
O00COCOCQ0.Free;
end;
end;
procedure OCQOQ0QCQ0.OQOQQ0O0Q0(const OO0COCOCQ0:TBytes;OQ0COCOCQ0,OC0COCOCQ0:integer);
const
O0OCOCOCQ0:array[0..3]of byte=($53,$52,$56,$52);
var
OOOCOCOCQ0:OO0COCO0Q0;
OQOCOCOCQ0:integer;
begin
if OC0COCOCQ0<>36 then
raise EScError.Create(seInvalidMessage);
OOOCOCOCQ0:=OO0COCO0Q0.Create;
try
OOOCOCOCQ0.OC00OCO0Q0:=OO0Q0QQ0Q0;
OOOCOCOCQ0.O0O0OCO0Q0:=OCOQC0O0Q0;
OOOCOCOCQ0.TransformBlock(OOOQC0O0Q0,0,OQOQC0O0Q0);
OOOCOCOCQ0.TransformBlock(@O0OCOCOCQ0[0],0,Length(O0OCOCOCQ0),@O0OCOCOCQ0[0],0);
OOOCOCOCQ0.TransformFinalBlock(nil,0,0);
for OQOCOCOCQ0:=0 to Length(OOOCOCOCQ0.Hash)-1 do
if OOOCOCOCQ0.Hash[OQOCOCOCQ0]<>OO0COCOCQ0[OQ0COCOCQ0+OQOCOCOCQ0]then
raise EScError.Create(seHashVerificationNotCorrespond);
finally
OOOCOCOCQ0.Free;
end;
end;
function OCQOQ0QCQ0.OO0CQ0O0Q0:OQ0Q0QQ0Q0;
begin
Result:=OO0Q0QQ0Q0;
end;
function OCQOQ0QCQ0.OQ0CQ0O0Q0:OCO0OOQ0Q0;
begin
Result.O0Q0OOQ0Q0:=3;
Result.OOQ0OOQ0Q0:=0;
end;
end.
