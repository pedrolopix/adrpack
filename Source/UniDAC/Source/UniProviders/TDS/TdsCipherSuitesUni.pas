{$I Tds.inc}
unit TdsCipherSuitesUni;
interface
uses
SysUtils,
CRTypes,CRCryptoTransformIntf,CRSymmetricAlgorithm,CRHashAlgorithm,
CRCipher,CRHash,
{$IFNDEF UNIDACPRO}
TdsUtils,TdsHMAC,TdsSSLTypes;
{$ELSE}
TdsUtilsUni,TdsHMACUni,TdsSSLTypesUni;
{$ENDIF}
type
TCipherDefinition=record
Scheme:O00Q0Q0OQ0;
BulkCipherAlgorithm:TSymmetricAlgorithmClass;
BulkKeySize:Integer;
BulkIVSize:Integer;
BulkExpandedSize:Integer;
HashAlgorithm:THashAlgorithmClass;
HashAlgorithmType:O00OOQQOQ0;
HashSize:Integer;
Exportable:Boolean;
SupportedProtocols:TScSSLProtocols;
end;
OCO0OO0OQ0=class
public
O0Q0OO0OQ0:ICryptoTransform;
OOQ0OO0OQ0:ICryptoTransform;
OQQ0OO0OQ0:O0CQOO0OQ0;
OCQ0OO0OQ0:O0CQOO0OQ0;
destructor Destroy;override;
end;
OOC0OO0OQ0=class
public
class function OQC0OO0OQ0(const OCC0OO0OQ0:TBytes;O00OOO0OQ0:Integer):O00Q0Q0OQ0;
class procedure OQ0OOO0OQ0(OC0OOO0OQ0:O00Q0Q0OQ0;
const O0OOOO0OQ0:TBytes;OOOOOO0OQ0:Integer);
class function OQOOOO0OQ0(const OCOOOO0OQ0:TBytes;O0QOOO0OQ0:Integer):O00OOQQOQ0;
class function OQQOOO0OQ0(const OCQOOO0OQ0:TBytes;O0COOO0OQ0:Integer):OOQQ0Q0OQ0;
class function OQCOOO0OQ0(const OCCOOO0OQ0:TBytes;
O00Q0O0OQ0:O00Q0Q0OQ0):O00Q0Q0OQ0;
class function OQ0Q0O0OQ0(const OC0Q0O0OQ0:OQCQ0Q0OQ0;
const O0OQ0O0OQ0,OOOQ0O0OQ0,OQOQ0O0OQ0:TBytes;
const OCOQ0O0OQ0:O00Q0Q0OQ0;const O0QQ0O0OQ0:OOCC0Q0OQ0):OCO0OO0OQ0;
class function OOQQ0O0OQ0(const OQQQ0O0OQ0:O00Q0Q0OQ0):string;
class function OCQQ0O0OQ0(const O0CQ0O0OQ0:string):O00Q0Q0OQ0;
end;
const
OCCQ0O0OQ0:array[O00Q0Q0OQ0]of TCipherDefinition=(
(Scheme:OCC0OQ0OQ0;BulkCipherAlgorithm:TSymmetricAlgorithm;
BulkKeySize:0;BulkIVSize:0;BulkExpandedSize:0;
HashAlgorithm:THash_SHA1;HashAlgorithmType:O0Q0OQQOQ0;
HashSize:0;Exportable:True;
SupportedProtocols:[]),
(Scheme:O00OOQ0OQ0;BulkCipherAlgorithm:TCipher_RC4;
BulkKeySize:5;BulkIVSize:0;BulkExpandedSize:16;
HashAlgorithm:THash_MD5;HashAlgorithmType:OOC0OQQOQ0;
HashSize:16;Exportable:True;
SupportedProtocols:[OOCQ0Q0OQ0,OQQQ0Q0OQ0]),
(Scheme:OO0OOQ0OQ0;BulkCipherAlgorithm:TCipher_RC4;
BulkKeySize:16;BulkIVSize:0;BulkExpandedSize:16;
HashAlgorithm:THash_MD5;HashAlgorithmType:OOC0OQQOQ0;
HashSize:16;Exportable:False;
SupportedProtocols:[OOCQ0Q0OQ0,OQQQ0Q0OQ0,OCQQ0Q0OQ0,O0CQ0Q0OQ0]),
(Scheme:OQ0OOQ0OQ0;BulkCipherAlgorithm:TCipher_RC4;
BulkKeySize:16;BulkIVSize:0;BulkExpandedSize:16;
HashAlgorithm:THash_SHA1;HashAlgorithmType:O0Q0OQQOQ0;
HashSize:20;Exportable:False;
SupportedProtocols:[OOCQ0Q0OQ0,OQQQ0Q0OQ0,OCQQ0Q0OQ0,O0CQ0Q0OQ0]),
(Scheme:OC0OOQ0OQ0;BulkCipherAlgorithm:TCipher_1DES;
BulkKeySize:5;BulkIVSize:8;BulkExpandedSize:8;
HashAlgorithm:THash_SHA1;HashAlgorithmType:O0Q0OQQOQ0;
HashSize:20;Exportable:True;
SupportedProtocols:[OOCQ0Q0OQ0,OQQQ0Q0OQ0]),
(Scheme:O0OOOQ0OQ0;BulkCipherAlgorithm:TCipher_1DES;
BulkKeySize:8;BulkIVSize:8;BulkExpandedSize:8;
HashAlgorithm:THash_SHA1;HashAlgorithmType:O0Q0OQQOQ0;
HashSize:20;Exportable:False;
SupportedProtocols:[OOCQ0Q0OQ0,OQQQ0Q0OQ0,OCQQ0Q0OQ0]),
(Scheme:OOOOOQ0OQ0;BulkCipherAlgorithm:TCipher_3DES;
BulkKeySize:24;BulkIVSize:8;BulkExpandedSize:24;
HashAlgorithm:THash_SHA1;HashAlgorithmType:O0Q0OQQOQ0;
HashSize:20;Exportable:False;
SupportedProtocols:[OOCQ0Q0OQ0,OQQQ0Q0OQ0,OCQQ0Q0OQ0,O0CQ0Q0OQ0]),
(Scheme:OQOOOQ0OQ0;BulkCipherAlgorithm:TCipher_Rijndael;
BulkKeySize:16;BulkIVSize:16;BulkExpandedSize:16;
HashAlgorithm:THash_SHA1;HashAlgorithmType:O0Q0OQQOQ0;
HashSize:20;Exportable:False;
SupportedProtocols:[OOCQ0Q0OQ0,OQQQ0Q0OQ0,OCQQ0Q0OQ0,O0CQ0Q0OQ0]),
(Scheme:OCOOOQ0OQ0;BulkCipherAlgorithm:TCipher_Rijndael;
BulkKeySize:32;BulkIVSize:16;BulkExpandedSize:32;
HashAlgorithm:THash_SHA1;HashAlgorithmType:O0Q0OQQOQ0;
HashSize:20;Exportable:False;
SupportedProtocols:[OOCQ0Q0OQ0,OQQQ0Q0OQ0,OCQQ0Q0OQ0,O0CQ0Q0OQ0]),
(Scheme:O0QOOQ0OQ0;BulkCipherAlgorithm:TCipher_Rijndael;
BulkKeySize:16;BulkIVSize:16;BulkExpandedSize:16;
HashAlgorithm:THash_SHA2_256;HashAlgorithmType:OOQ0OQQOQ0;
HashSize:32;Exportable:False;
SupportedProtocols:[OOCQ0Q0OQ0,OQQQ0Q0OQ0,OCQQ0Q0OQ0,O0CQ0Q0OQ0]),
(Scheme:OOQOOQ0OQ0;BulkCipherAlgorithm:TCipher_Rijndael;
BulkKeySize:32;BulkIVSize:16;BulkExpandedSize:32;
HashAlgorithm:THash_SHA2_256;HashAlgorithmType:OOQ0OQQOQ0;
HashSize:32;Exportable:False;
SupportedProtocols:[OOCQ0Q0OQ0,OQQQ0Q0OQ0,OCQQ0Q0OQ0,O0CQ0Q0OQ0]),
(Scheme:OQQOOQ0OQ0;BulkCipherAlgorithm:TCipher_1DES;
BulkKeySize:8;BulkIVSize:8;BulkExpandedSize:8;
HashAlgorithm:THash_SHA1;HashAlgorithmType:O0Q0OQQOQ0;
HashSize:20;Exportable:False;
SupportedProtocols:[OOCQ0Q0OQ0,OQQQ0Q0OQ0,OCQQ0Q0OQ0,O0CQ0Q0OQ0]),
(Scheme:OCQOOQ0OQ0;BulkCipherAlgorithm:TCipher_3DES;
BulkKeySize:24;BulkIVSize:8;BulkExpandedSize:24;
HashAlgorithm:THash_SHA1;HashAlgorithmType:O0Q0OQQOQ0;
HashSize:20;Exportable:False;
SupportedProtocols:[OOCQ0Q0OQ0,OQQQ0Q0OQ0,OCQQ0Q0OQ0,O0CQ0Q0OQ0]),
(Scheme:O0COOQ0OQ0;BulkCipherAlgorithm:TCipher_Rijndael;
BulkKeySize:16;BulkIVSize:16;BulkExpandedSize:16;
HashAlgorithm:THash_SHA1;HashAlgorithmType:O0Q0OQQOQ0;
HashSize:20;Exportable:False;
SupportedProtocols:[OOCQ0Q0OQ0,OQQQ0Q0OQ0,OCQQ0Q0OQ0,O0CQ0Q0OQ0]),
(Scheme:OOCOOQ0OQ0;BulkCipherAlgorithm:TCipher_Rijndael;
BulkKeySize:32;BulkIVSize:16;BulkExpandedSize:32;
HashAlgorithm:THash_SHA1;HashAlgorithmType:O0Q0OQQOQ0;
HashSize:20;Exportable:False;
SupportedProtocols:[OOCQ0Q0OQ0,OQQQ0Q0OQ0,OCQQ0Q0OQ0,O0CQ0Q0OQ0]),
(Scheme:OQCOOQ0OQ0;BulkCipherAlgorithm:TCipher_Rijndael;
BulkKeySize:16;BulkIVSize:16;BulkExpandedSize:16;
HashAlgorithm:THash_SHA2_256;HashAlgorithmType:OOQ0OQQOQ0;
HashSize:32;Exportable:False;
SupportedProtocols:[OOCQ0Q0OQ0,OQQQ0Q0OQ0,OCQQ0Q0OQ0,O0CQ0Q0OQ0]),
(Scheme:OCCOOQ0OQ0;BulkCipherAlgorithm:TCipher_Rijndael;
BulkKeySize:32;BulkIVSize:16;BulkExpandedSize:32;
HashAlgorithm:THash_SHA2_256;HashAlgorithmType:OOQ0OQQOQ0;
HashSize:32;Exportable:False;
SupportedProtocols:[OOCQ0Q0OQ0,OQQQ0Q0OQ0,OCQQ0Q0OQ0,O0CQ0Q0OQ0])
);
implementation
uses
{$IFNDEF UNIDACPRO}
TdsSSLConsts,TdsTLS1ClientHandshakeLayer,TdsSSL3ClientHandshakeLayer;
{$ELSE}
TdsSSLConstsUni,TdsTLS1ClientHandshakeLayerUni,TdsSSL3ClientHandshakeLayerUni;
{$ENDIF}
destructor OCO0OO0OQ0.Destroy;
begin
O0Q0OO0OQ0:=nil;
OOQ0OO0OQ0:=nil;
OQQ0OO0OQ0.Free;
OCQ0OO0OQ0.Free;
inherited;
end;
const
O00C0O0OQ0:array[O00Q0Q0OQ0]of byte=(
$00,
$03,
$04,
$05,
$08,
$09,
$0A,
$2F,
$35,
$3C,
$3D,
$15,
$16,
$33,
$39,
$67,
$6B
);
OO0C0O0OQ0:array[O00Q0Q0OQ0]of string=(
OC0O0Q0OQ0,
O0OO0Q0OQ0,
OOOO0Q0OQ0,
OQOO0Q0OQ0,
OOQO0Q0OQ0,
OCOO0Q0OQ0,
O0QO0Q0OQ0,
OQQO0Q0OQ0,
OCQO0Q0OQ0,
O0CO0Q0OQ0,
OOCO0Q0OQ0,
OQCO0Q0OQ0,
OCCO0Q0OQ0,
O00QCQ0OQ0,
OO0QCQ0OQ0,
OQ0QCQ0OQ0,
OC0QCQ0OQ0
);
OQ0C0O0OQ0:array[O00OOQQOQ0]of byte=(
$0,
$2,
$4,
$6,
$3,
$5,
$1,
$0,
$0
);
OC0C0O0OQ0:array[OOQQ0Q0OQ0]of byte=(
$0,
$1,
$2,
$3
);
class function OOC0OO0OQ0.OQC0OO0OQ0(const OCC0OO0OQ0:TBytes;O00OOO0OQ0:Integer):O00Q0Q0OQ0;
var
OO0OOO0OQ0:O00Q0Q0OQ0;
begin
if Length(OCC0OO0OQ0)<(O00OOO0OQ0+2)then
raise EScError.Create(seInvalidInputArgs);
Result:=OCC0OQ0OQ0;
if OCC0OO0OQ0[O00OOO0OQ0]<>0 then
Exit;
for OO0OOO0OQ0:=Low(O00Q0Q0OQ0)to High(O00Q0Q0OQ0)do
if OCC0OO0OQ0[O00OOO0OQ0+1]=O00C0O0OQ0[OO0OOO0OQ0]then begin
Result:=OO0OOO0OQ0;
Exit;
end;
end;
class procedure OOC0OO0OQ0.OQ0OOO0OQ0(OC0OOO0OQ0:O00Q0Q0OQ0;
const O0OOOO0OQ0:TBytes;OOOOOO0OQ0:Integer);
begin
if Length(O0OOOO0OQ0)<(OOOOOO0OQ0+2)then
raise EScError.Create(seInvalidInputArgs);
O0OOOO0OQ0[OOOOOO0OQ0]:=0;
O0OOOO0OQ0[OOOOOO0OQ0+1]:=O00C0O0OQ0[OC0OOO0OQ0];
end;
class function OOC0OO0OQ0.OOQQ0O0OQ0(const OQQQ0O0OQ0:O00Q0Q0OQ0):string;
begin
Result:=OO0C0O0OQ0[OQQQ0O0OQ0];
end;
class function OOC0OO0OQ0.OCQQ0O0OQ0(const O0CQ0O0OQ0:string):O00Q0Q0OQ0;
var
OOCQ0O0OQ0:string;
OQCQ0O0OQ0:O00Q0Q0OQ0;
begin
OOCQ0O0OQ0:=UpperCase(StringReplace(O0CQ0O0OQ0,'-','_',[rfReplaceAll]));
for OQCQ0O0OQ0:=Low(O00Q0Q0OQ0)to High(O00Q0Q0OQ0)do
if OOCQ0O0OQ0=OO0C0O0OQ0[OQCQ0O0OQ0]then begin
Result:=OQCQ0O0OQ0;
Exit;
end;
raise EScError.Create(seInvalidCipherAlgorithm);
end;
class function OOC0OO0OQ0.OQOOOO0OQ0(const OCOOOO0OQ0:TBytes;O0QOOO0OQ0:Integer):O00OOQQOQ0;
var
OOQOOO0OQ0:O00OOQQOQ0;
begin
if Length(OCOOOO0OQ0)<=O0QOOO0OQ0 then
raise EScError.Create(seInvalidInputArgs);
Result:=OCO0OQQOQ0;
for OOQOOO0OQ0:=Low(O00OOQQOQ0)to High(O00OOQQOQ0)do
if OCOOOO0OQ0[O0QOOO0OQ0]=OQ0C0O0OQ0[OOQOOO0OQ0]then begin
Result:=OOQOOO0OQ0;
Exit;
end;
end;
class function OOC0OO0OQ0.OQQOOO0OQ0(const OCQOOO0OQ0:TBytes;O0COOO0OQ0:Integer):OOQQ0Q0OQ0;
var
OOCOOO0OQ0:OOQQ0Q0OQ0;
begin
if Length(OCQOOO0OQ0)<=O0COOO0OQ0 then
raise EScError.Create(seInvalidInputArgs);
Result:=OOOQ0Q0OQ0;
for OOCOOO0OQ0:=Low(OOQQ0Q0OQ0)to High(OOQQ0Q0OQ0)do
if OCQOOO0OQ0[O0COOO0OQ0]=OC0C0O0OQ0[OOCOOO0OQ0]then begin
Result:=OOCOOO0OQ0;
Exit;
end;
end;
class function OOC0OO0OQ0.OQCOOO0OQ0(const OCCOOO0OQ0:TBytes;
O00Q0O0OQ0:O00Q0Q0OQ0):O00Q0Q0OQ0;
var
OO0Q0O0OQ0:Integer;
begin
OO0Q0O0OQ0:=0;
while OO0Q0O0OQ0<Length(OCCOOO0OQ0)do begin
Result:=OQC0OO0OQ0(OCCOOO0OQ0,OO0Q0O0OQ0);
if Result=O00Q0O0OQ0 then
Exit;
Inc(OO0Q0O0OQ0,2);
end;
raise EScError.Create(seVerifyEncAlgFailed);
end;
class function OOC0OO0OQ0.OQ0Q0O0OQ0(const OC0Q0O0OQ0:OQCQ0Q0OQ0;
const O0OQ0O0OQ0,OOOQ0O0OQ0,OQOQ0O0OQ0:TBytes;
const OCOQ0O0OQ0:O00Q0Q0OQ0;const O0QQ0O0OQ0:OOCC0Q0OQ0):OCO0OO0OQ0;
begin
if OC0Q0O0OQ0=OOCQ0Q0OQ0 then
Result:=OCOQO0O0Q0.O0QQO0O0Q0(O0OQ0O0OQ0,OOOQ0O0OQ0,OQOQ0O0OQ0,OCCQ0O0OQ0[OCOQ0O0OQ0],O0QQ0O0OQ0)
else
if OC0Q0O0OQ0=O0CQ0Q0OQ0 then
Result:=OCOQQOO0Q0.OCOOCOO0Q0(O0OQ0O0OQ0,OOOQ0O0OQ0,OQOQ0O0OQ0,OCCQ0O0OQ0[OCOQ0O0OQ0],O0QQ0O0OQ0)
else
Result:=OOOOCOO0Q0.OCOOCOO0Q0(O0OQ0O0OQ0,OOOQ0O0OQ0,OQOQ0O0OQ0,OCCQ0O0OQ0[OCOQ0O0OQ0],O0QQ0O0OQ0);
end;
end.
