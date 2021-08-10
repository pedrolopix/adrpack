{$I Sdac.inc}
unit Tds7WinAuthUni;
interface
{$IFDEF MSWINDOWS}
uses
Windows,SysUtils,DateUtils,
CRTypes,CRHash,CRCipher,CRFunctions,CRSspi,
{$IFNDEF UNIDACPRO}
TdsNet,Tds7Net;
{$ELSE}
TdsNetUni,Tds7NetUni;
{$ENDIF}
const
OCOC0OCCQ0=$00000010;
O0QC0OCCQ0=$00000000;
OOQC0OCCQ0=$00000001;
OQQC0OCCQ0=$00000002;
OCQC0OCCQ0=$00000003;
O0CC0OCCQ0=$00000004;
OOCC0OCCQ0=$F0000000;
OQCC0OCCQ0=Integer($00090312);
OCCC0OCCQ0=Integer($00090313);
O0000OCCQ0=Integer($00090314);
OO000OCCQ0=Integer($80090318);
OQ000OCCQ0=Integer($00090320);
type
OC000OCCQ0=^O0O00OCCQ0;
O0O00OCCQ0=record
OOO00OCCQ0:Cardinal;
OQO00OCCQ0:Cardinal;
OCO00OCCQ0:Cardinal;
O0Q00OCCQ0:Cardinal;
OOQ00OCCQ0:Cardinal;
end;
OQQ00OCCQ0=function(OCQ00OCCQ0:PSecHandle;O0C00OCCQ0:Cardinal;OOC00OCCQ0:Pointer):Integer;stdcall;
OQC00OCCQ0=function(OCC00OCCQ0:PSecHandle;O00O0OCCQ0:Cardinal;OO0O0OCCQ0:PSecBufferDesc;OQ0O0OCCQ0:Cardinal):Integer;stdcall;
OC0O0OCCQ0=function(O0OO0OCCQ0:PSecHandle;OOOO0OCCQ0:PSecBufferDesc;OQOO0OCCQ0:Cardinal;var OCOO0OCCQ0:Cardinal):Integer;stdcall;
O0QO0OCCQ0=function(OOQO0OCCQ0:PSecHandle;OQQO0OCCQ0:PSecBufferDesc):Integer;stdcall;
OCQO0OCCQ0=function(const O0CO0OCCQ0:TBytes;OOCO0OCCQ0,OQCO0OCCQ0:integer):integer of object;
OCCO0OCCQ0=class(TCRNTLMAuth)
private
O00QCOCCQ0:O0O00OCCQ0;
OO0QCOCCQ0:OQQCC0COQ0;
OQ0QCOCCQ0:TSecurityProviders;
OC0QCOCCQ0:TSecHandle;
O0OQCOCCQ0:TSecHandle;
OOOQCOCCQ0:OCQO0OCCQ0;
OQOQCOCCQ0:OQQ00OCCQ0;
OCOQCOCCQ0:OQC00OCCQ0;
O0QQCOCCQ0:OC0O0OCCQ0;
OOQQCOCCQ0:O0QO0OCCQ0;
protected
function RegisterSecureDllMethods:Integer;override;
private
property OCQQCOCCQ0:OQQ00OCCQ0 read OQOQCOCCQ0 write OQOQCOCCQ0;
property O0CQCOCCQ0:OQC00OCCQ0 read OCOQCOCCQ0 write OCOQCOCCQ0;
property OOCQCOCCQ0:OC0O0OCCQ0 read O0QQCOCCQ0 write O0QQCOCCQ0;
property OQCQCOCCQ0:O0QO0OCCQ0 read OOQQCOCCQ0 write OOQQCOCCQ0;
public
property OCCQCOCCQ0:OCQO0OCCQ0 read OOOQCOCCQ0 write OOOQCOCCQ0;
constructor Create(OO0CCOCCQ0:TSecurityProviders);
destructor Destroy;override;
function Initialize:Integer;override;
function OOQCCOCCQ0(out OQQCCOCCQ0:TBytes):Integer;
function O000COCCQ0(out OO00COCCQ0:TBytes):Integer;
function O0Q0COCCQ0(const OOQ0COCCQ0:Pointer;const OQQ0COCCQ0:NativeInt;out OCQ0COCCQ0:TBytes):Integer;
function OQ0OCOCCQ0(const OC0OCOCCQ0:TBytes;out O0OOCOCCQ0:TBytes):Integer;
function OCQOCOCCQ0(O0COCOCCQ0:Pointer;OOCOCOCCQ0,OQCOCOCCQ0:Integer):TBytes;
procedure O0OQQOCCQ0(OOOQQOCCQ0:Pointer;OQOQQOCCQ0,OCOQQOCCQ0:Integer);
function OOCQQOCCQ0(OQCQQOCCQ0:Pointer;OCCQQOCCQ0:NativeInt):NativeInt;
end;
{$ENDIF}
implementation
{$IFDEF MSWINDOWS}
const
O0OCQOCCQ0:string='Microsoft Unified Security Protocol Provider';
OOOCQOCCQ0=$00000001;
OQOCQOCCQ0=$00000002;
OCOCQOCCQ0=$00000004;
O0QCQOCCQ0=$00000008;
OOQCQOCCQ0=$00000010;
OQQCQOCCQ0=$00000020;
OCQCQOCCQ0=$00000040;
O0CCQOCCQ0=$00000080;
OOCCQOCCQ0=$00000100;
OQCCQOCCQ0=$00000200;
OCCCQOCCQ0=$00000400;
O000QOCCQ0=$00000800;
OO00QOCCQ0=$00001000;
OQ00QOCCQ0=$00002000;
OC00QOCCQ0=$00004000;
O0O0QOCCQ0=$00008000;
OOO0QOCCQ0=$00010000;
OQO0QOCCQ0=$00020000;
OCO0QOCCQ0=$00040000;
O0Q0QOCCQ0=$00080000;
OOQ0QOCCQ0=$00100000;
OQQ0QOCCQ0=$00200000;
OCQ0QOCCQ0=O0Q0QOCCQ0 or
O0O0QOCCQ0 or
OC00QOCCQ0 or
OQQCQOCCQ0 or
OOQCQOCCQ0 or
O0QCQOCCQ0 or
OCOCQOCCQ0;
O0C0QOCCQ0=OOOCQOCCQ0 or
OQOCQOCCQ0 or
OC00QOCCQ0 or
OOO0QOCCQ0;
constructor OCCO0OCCQ0.Create(OO0CCOCCQ0:TSecurityProviders);
begin
inherited Create;
OO0QCOCCQ0:=OQQCC0COQ0.Create;
OQ0QCOCCQ0:=OO0CCOCCQ0;
UsedPackage:=spNegotiate;
end;
destructor OCCO0OCCQ0.Destroy;
begin
if Assigned(DeleteSecurityContext)then
DeleteSecurityContext(@O0OQCOCCQ0);
if Assigned(FreeCredentialsHandle)then begin
FreeCredentialsHandle(@OC0QCOCCQ0);
end;
OO0QCOCCQ0.Free;
inherited;
end;
function OCCO0OCCQ0.RegisterSecureDllMethods:Integer;
begin
Result:=inherited RegisterSecureDllMethods;
if Result<>0 then
Exit;
OQOQCOCCQ0:=GetProcAddress(hSecure32Lib,{$IFDEF UNICODE}'QueryContextAttributesW'{$ELSE}'QueryContextAttributesA'{$ENDIF});
if not Assigned(OCQQCOCCQ0)then begin
Result:=GetLastError;
Exit;
end;
OCOQCOCCQ0:=GetProcAddress(hSecure32Lib,'EncryptMessage');
if not Assigned(O0CQCOCCQ0)then begin
Result:=GetLastError;
Exit;
end;
O0QQCOCCQ0:=GetProcAddress(hSecure32Lib,'DecryptMessage');
if not Assigned(O0QQCOCCQ0)then begin
Result:=GetLastError;
Exit;
end;
OOQQCOCCQ0:=GetProcAddress(hSecure32Lib,'CompleteAuthToken');
if not Assigned(OQCQCOCCQ0)then begin
Result:=GetLastError;
Exit;
end;
end;
function OCCO0OCCQ0.Initialize:Integer;
var
O0OCCOCCQ0:PSecPkgInfo;
OOOCCOCCQ0:PChar;
OQOCCOCCQ0:TTimeStamp;
OCOCCOCCQ0:TSecurityProvider;
O0QCCOCCQ0:string;
begin
Result:=RegisterSecureDllMethods;
if Result<>0 then
Exit;
UsedPackage:=spNTLM;
OQ0QCOCCQ0:=[spNTLM];
MaxMessageLen:=0;
if OQ0QCOCCQ0=[]then
OQ0QCOCCQ0:=[spNegotiate];
for OCOCCOCCQ0:=Low(TSecurityProvider)to High(TSecurityProvider)do begin
if not(OCOCCOCCQ0 in OQ0QCOCCQ0)then
Continue;
OOOCCOCCQ0:=PChar(SecurityProtocolName(OCOCCOCCQ0));
Result:=QuerySecurityPackageInfo(OOOCCOCCQ0,O0OCCOCCQ0);
if Result<>0 then begin
Result:=GetLastError;
Exit;
end;
if O0OCCOCCQ0.cbMaxToken>MaxMessageLen then
MaxMessageLen:=O0OCCOCCQ0.cbMaxToken;
FreeContextBuffer(O0OCCOCCQ0);
end;
O0QCCOCCQ0:=UsedProtocolName;
Result:=AcquireCredentialsHandle(nil,PChar(O0QCCOCCQ0),OCQC0OCCQ0,
nil,nil,nil,nil,@CredNegotiate,OQOCCOCCQ0);
end;
function OCCO0OCCQ0.OOQCCOCCQ0(out OQQCCOCCQ0:TBytes):Integer;
var
OCQCCOCCQ0:PSecPkgInfo;
O0CCCOCCQ0:TTimeStamp;
OOCCCOCCQ0:Cardinal;
OQCCCOCCQ0:TSecBufferDesc;
OCCCCOCCQ0:TSecBuffer;
begin
Result:=QuerySecurityPackageInfo(PChar(O0OCQOCCQ0),OCQCCOCCQ0);
if Result<>0 then
Exit;
Result:=AcquireCredentialsHandle(nil,PChar(O0OCQOCCQ0),OQQC0OCCQ0,
nil,nil,nil,nil,@OC0QCOCCQ0,O0CCCOCCQ0);
if Result<>0 then
Exit;
SetLength(OQQCCOCCQ0,MaxMessageLen);
OCCCCOCCQ0.BufferType:=2;
OCCCCOCCQ0.pvBuffer:=@OQQCCOCCQ0[0];
OCCCCOCCQ0.cbBuffer:=Length(OQQCCOCCQ0);
OQCCCOCCQ0.ulVersion:=0;
OQCCCOCCQ0.cBuffers:=1;
OQCCCOCCQ0.pBuffers:=@OCCCCOCCQ0;
Result:=InitializeSecurityContext(@OC0QCOCCQ0,nil,nil,
OCQ0QOCCQ0,0,OCOC0OCCQ0,
nil,0,@O0OQCOCCQ0,@OQCCCOCCQ0,OOCCCOCCQ0,@O0CCCOCCQ0);
if Result<>OQCC0OCCQ0 then
Exit;
SetLength(OQQCCOCCQ0,OCCCCOCCQ0.cbBuffer);
end;
function OCCO0OCCQ0.O000COCCQ0(out OO00COCCQ0:TBytes):Integer;
var
OQ00COCCQ0:TSecBufferArray;
OC00COCCQ0:TSecBuffer;
O0O0COCCQ0:TSecBufferDesc;
OOO0COCCQ0:TSecBufferDesc;
OQO0COCCQ0:Cardinal;
OCO0COCCQ0:TTimeStamp;
begin
SetLength(OQ00COCCQ0,2);
OQ00COCCQ0[0].BufferType:=2;
OQ00COCCQ0[0].pvBuffer:=nil;
OQ00COCCQ0[0].cbBuffer:=0;
OQ00COCCQ0[1].BufferType:=0;
OQ00COCCQ0[1].pvBuffer:=nil;
OQ00COCCQ0[1].cbBuffer:=0;
O0O0COCCQ0.ulVersion:=0;
O0O0COCCQ0.cBuffers:=2;
O0O0COCCQ0.pBuffers:=@OQ00COCCQ0[0];
SetLength(OO00COCCQ0,MaxMessageLen);
OC00COCCQ0.BufferType:=2;
OC00COCCQ0.pvBuffer:=@OO00COCCQ0[0];
OC00COCCQ0.cbBuffer:=MaxMessageLen;
OOO0COCCQ0.ulVersion:=0;
OOO0COCCQ0.cBuffers:=1;
OOO0COCCQ0.pBuffers:=@OC00COCCQ0;
Result:=InitializeSecurityContext(@CredNegotiate,nil,nil,O0C0QOCCQ0,
0,OCOC0OCCQ0,@O0O0COCCQ0,0,@SslCtxHandle,@OOO0COCCQ0,OQO0COCCQ0,@OCO0COCCQ0);
if Result<=0 then
Exit;
if(Result=OCCC0OCCQ0)or(Result=O0000OCCQ0)then begin
Result:=OQCQCOCCQ0(@SslCtxHandle,@OOO0COCCQ0);
if Result<>0 then begin
Exit
end;
end
else if(Result<>0)and(Result<>OQCC0OCCQ0)then begin
FreeCredentialsHandle(@CredNegotiate);
Exit;
end;
SetLength(OO00COCCQ0,OC00COCCQ0.cbBuffer);
end;
function OCCO0OCCQ0.O0Q0COCCQ0(const OOQ0COCCQ0:Pointer;const OQQ0COCCQ0:NativeInt;out OCQ0COCCQ0:TBytes):Integer;
var
O0C0COCCQ0:Cardinal;
OOC0COCCQ0:TTimeStamp;
OQC0COCCQ0:TSecBufferArray;
OCC0COCCQ0:TSecBufferDesc;
O00OCOCCQ0:TSecBuffer;
OO0OCOCCQ0:TSecBufferDesc;
begin
SetLength(OQC0COCCQ0,2);
OQC0COCCQ0[0].BufferType:=2;
OQC0COCCQ0[0].pvBuffer:=OOQ0COCCQ0;
OQC0COCCQ0[0].cbBuffer:=Cardinal(OQQ0COCCQ0);
OQC0COCCQ0[1].BufferType:=0;
OQC0COCCQ0[1].pvBuffer:=nil;
OQC0COCCQ0[1].cbBuffer:=0;
OCC0COCCQ0.ulVersion:=0;
OCC0COCCQ0.cBuffers:=2;
OCC0COCCQ0.pBuffers:=@OQC0COCCQ0[0];
SetLength(OCQ0COCCQ0,MaxMessageLen);
O00OCOCCQ0.BufferType:=2;
O00OCOCCQ0.pvBuffer:=@OCQ0COCCQ0[0];
O00OCOCCQ0.cbBuffer:=Length(OCQ0COCCQ0);
OO0OCOCCQ0.ulVersion:=0;
OO0OCOCCQ0.cBuffers:=1;
OO0OCOCCQ0.pBuffers:=@O00OCOCCQ0;
Result:=InitializeSecurityContext(@OC0QCOCCQ0,@O0OQCOCCQ0,nil,
OCQ0QOCCQ0,0,OCOC0OCCQ0,
@OCC0COCCQ0,0,nil,@OO0OCOCCQ0,O0C0COCCQ0,@OOC0COCCQ0);
if Result=0 then begin
Result:=OCQQCOCCQ0(@O0OQCOCCQ0,4,@O00QCOCCQ0);
if Result<>0 then
raise Exception.Create(SysErrorMessage(Result));
end
else
if Result=OQCC0OCCQ0 then begin
SetLength(OCQ0COCCQ0,O00OCOCCQ0.cbBuffer);
end
else begin
OCQ0COCCQ0:=nil;
raise Exception.Create(SysErrorMessage(Result));
end;
end;
function OCCO0OCCQ0.OQ0OCOCCQ0(const OC0OCOCCQ0:TBytes;out O0OOCOCCQ0:TBytes):Integer;
var
OOOOCOCCQ0:TSecBufferArray;
OQOOCOCCQ0:TSecBuffer;
OCOOCOCCQ0:TSecBufferDesc;
O0QOCOCCQ0:TSecBufferDesc;
OOQOCOCCQ0:Cardinal;
OQQOCOCCQ0:TTimeStamp;
begin
SetLength(OOOOCOCCQ0,2);
OOOOCOCCQ0[0].BufferType:=2;
OOOOCOCCQ0[0].pvBuffer:=@OC0OCOCCQ0[0];
OOOOCOCCQ0[0].cbBuffer:=Length(OC0OCOCCQ0);
OOOOCOCCQ0[1].BufferType:=0;
OOOOCOCCQ0[1].pvBuffer:=nil;
OOOOCOCCQ0[1].cbBuffer:=0;
OCOOCOCCQ0.ulVersion:=0;
OCOOCOCCQ0.cBuffers:=2;
OCOOCOCCQ0.pBuffers:=@OOOOCOCCQ0[0];
SetLength(O0OOCOCCQ0,MaxMessageLen);
OQOOCOCCQ0.BufferType:=2;
OQOOCOCCQ0.pvBuffer:=@O0OOCOCCQ0[0];
OQOOCOCCQ0.cbBuffer:=Length(O0OOCOCCQ0);
O0QOCOCCQ0.ulVersion:=0;
O0QOCOCCQ0.cBuffers:=1;
O0QOCOCCQ0.pBuffers:=@OQOOCOCCQ0;
Result:=InitializeSecurityContext(@CredNegotiate,@SslCtxHandle,nil,
O0C0QOCCQ0,0,OCOC0OCCQ0,
@OCOOCOCCQ0,0,nil,@O0QOCOCCQ0,OOQOCOCCQ0,@OQQOCOCCQ0);
if Result<>0 then
Exit;
SetLength(O0OOCOCCQ0,OQOOCOCCQ0.cbBuffer);
end;
function OCCO0OCCQ0.OCQOCOCCQ0(O0COCOCCQ0:Pointer;OOCOCOCCQ0,OQCOCOCCQ0:Integer):TBytes;
var
OCCOCOCCQ0:TSecBufferDesc;
O00QQOCCQ0:array[0..3]of TSecBuffer;
OO0QQOCCQ0:Cardinal;
OQ0QQOCCQ0:LongInt;
OC0QQOCCQ0:THandle;
begin
OO0QQOCCQ0:=O00QCOCCQ0.OOO00OCCQ0+O00QCOCCQ0.OCO00OCCQ0+O00QCOCCQ0.OQO00OCCQ0;
OC0QQOCCQ0:=LocalAlloc(LPTR,OO0QQOCCQ0);
if OC0QQOCCQ0=0 then
raise Exception.Create('Out of memory');
try
Move(PtrOffset(O0COCOCCQ0,OOCOCOCCQ0)^,PtrOffset(Pointer(OC0QQOCCQ0),O00QCOCCQ0.OOO00OCCQ0)^,OQCOCOCCQ0);
O00QQOCCQ0[0].pvBuffer:=Pointer(OC0QQOCCQ0);
O00QQOCCQ0[0].cbBuffer:=O00QCOCCQ0.OOO00OCCQ0;
O00QQOCCQ0[0].BufferType:=7;
O00QQOCCQ0[1].pvBuffer:=PtrOffset(Pointer(OC0QQOCCQ0),O00QCOCCQ0.OOO00OCCQ0);
O00QQOCCQ0[1].cbBuffer:=OQCOCOCCQ0;
O00QQOCCQ0[1].BufferType:=1;
O00QQOCCQ0[2].pvBuffer:=PtrOffset(Pointer(OC0QQOCCQ0),Integer(O00QCOCCQ0.OOO00OCCQ0)+OQCOCOCCQ0);
O00QQOCCQ0[2].cbBuffer:=O00QCOCCQ0.OQO00OCCQ0;
O00QQOCCQ0[2].BufferType:=6;
O00QQOCCQ0[3].BufferType:=0;
OCCOCOCCQ0.ulVersion:=0;
OCCOCOCCQ0.cBuffers:=4;
OCCOCOCCQ0.pBuffers:=@O00QQOCCQ0[0];
OQ0QQOCCQ0:=O0CQCOCCQ0(@O0OQCOCCQ0,0,@OCCOCOCCQ0,0);
if OQ0QQOCCQ0<>0 then
raise Exception.CreateFmt('Encrypt error %X',[OQ0QQOCCQ0]);
OO0QQOCCQ0:=O00QQOCCQ0[0].cbBuffer+O00QQOCCQ0[1].cbBuffer+O00QQOCCQ0[2].cbBuffer;
Assert(OO0QQOCCQ0>0);
SetLength(Result,OO0QQOCCQ0);
Move(Pointer(OC0QQOCCQ0)^,Result[0],OO0QQOCCQ0);
finally
LocalFree(OC0QQOCCQ0);
end;
end;
procedure OCCO0OCCQ0.O0OQQOCCQ0(OOOQQOCCQ0:Pointer;OQOQQOCCQ0,OCOQQOCCQ0:Integer);
var
O0QQQOCCQ0:TSecBufferDesc;
OOQQQOCCQ0:array[0..3]of TSecBuffer;
OQQQQOCCQ0:Cardinal;
OCQQQOCCQ0:LongInt;
O0CQQOCCQ0:Integer;
begin
OOQQQOCCQ0[0].pvBuffer:=PtrOffset(OOOQQOCCQ0,OQOQQOCCQ0);
OOQQQOCCQ0[0].cbBuffer:=Cardinal(OCOQQOCCQ0);
OOQQQOCCQ0[0].BufferType:=1;
OOQQQOCCQ0[1].BufferType:=0;
OOQQQOCCQ0[2].BufferType:=0;
OOQQQOCCQ0[3].BufferType:=0;
O0QQQOCCQ0.ulVersion:=0;
O0QQQOCCQ0.cBuffers:=4;
O0QQQOCCQ0.pBuffers:=@OOQQQOCCQ0[0];
OQQQQOCCQ0:=0;
OCQQQOCCQ0:=OOCQCOCCQ0(@O0OQCOCCQ0,@O0QQQOCCQ0,0,OQQQQOCCQ0);
if OCQQQOCCQ0<>0 then
raise Exception.CreateFmt('Decrypt error %X',[OCQQQOCCQ0]);
for O0CQQOCCQ0:=0 to High(OOQQQOCCQ0)do
if OOQQQOCCQ0[O0CQQOCCQ0].BufferType=1 then begin
OO0QCOCCQ0.OOOOC0COQ0(OOQQQOCCQ0[O0CQQOCCQ0].pvBuffer,OOQQQOCCQ0[O0CQQOCCQ0].cbBuffer);
Break;
end;
end;
function OCCO0OCCQ0.OOCQQOCCQ0(OQCQQOCCQ0:Pointer;OCCQQOCCQ0:NativeInt):NativeInt;
type
O00CQOCCQ0=^TTLSPlaintext;
TTLSPlaintext=packed record
ContentType:Byte;
ProtocolVersion:Word;
Length:Word;
end;
var
OO0CQOCCQ0:TBytes;
OQ0CQOCCQ0,OC0CQOCCQ0:Integer;
begin
while OO0QCOCCQ0.OOQOO0COQ0-OO0QCOCCQ0.O0QOO0COQ0<OCCQQOCCQ0 do begin
SetLength(OO0CQOCCQ0,SizeOf(TTLSPlaintext));
OQ0CQOCCQ0:=OCCQCOCCQ0(OO0CQOCCQ0,0,SizeOf(TTLSPlaintext));
if OQ0CQOCCQ0<SizeOf(TTLSPlaintext)then
raise Exception.CreateFmt('TTDS7Protocol.ReadVio requested %d received %d',[SizeOf(TTLSPlaintext),OQ0CQOCCQ0]);
Assert(O00CQOCCQ0(@OO0CQOCCQ0[0]).ContentType=$17);
OC0CQOCCQ0:=OCQCOCQOQ0(O00CQOCCQ0(@OO0CQOCCQ0[0]).Length);
SetLength(OO0CQOCCQ0,SizeOf(TTLSPlaintext)+OC0CQOCCQ0);
OQ0CQOCCQ0:=OCCQCOCCQ0(OO0CQOCCQ0,SizeOf(TTLSPlaintext),OC0CQOCCQ0);
if OQ0CQOCCQ0<OC0CQOCCQ0 then
raise Exception.CreateFmt('TTDS7Protocol.ReadVio requested %d received %d',[OC0CQOCCQ0,OQ0CQOCCQ0]);
O0OQQOCCQ0(@OO0CQOCCQ0[0],0,Length(OO0CQOCCQ0));
end;
Result:=OCCQQOCCQ0;
if OCCQQOCCQ0>0 then begin
Move(OO0QCOCCQ0.OCOOO0COQ0[OO0QCOCCQ0.O0QOO0COQ0],OQCQQOCCQ0^,OCCQQOCCQ0);
OO0QCOCCQ0.OCCCC0COQ0(OCCQQOCCQ0);
end;
end;
{$ENDIF}
end.
