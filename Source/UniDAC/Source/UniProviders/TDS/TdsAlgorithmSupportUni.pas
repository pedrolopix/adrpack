{$I Tds.inc}
unit TdsAlgorithmSupportUni;
interface
uses
{$IFDEF HAVE_COMPRESS_INTERNAL}
ZLib,ZLibConst,
{$ENDIF}
SysUtils,
CRTypes,CRSymmetricAlgorithm,CRHashAlgorithm,CRCryptoTransformIntf,
{$IFNDEF UNIDACPRO}
TdsUtils;
{$ELSE}
TdsUtilsUni;
{$ENDIF}
type
OOO0O0O0Q0=class
public
class function OQO0O0O0Q0(
OCO0O0O0Q0:OQO0OQQOQ0;const O0Q0O0O0Q0,OOQ0O0O0Q0:TBytes):TSymmetricAlgorithm;
class function OQQ0O0O0Q0(OCQ0O0O0Q0:O00OOQQOQ0):THashAlgorithm;
class function O0C0O0O0Q0(OOC0O0O0Q0:OCOOOQQOQ0;const OQC0O0O0Q0:TBytes):IHashTransform;
class function O00OO0O0Q0(OO0OO0O0Q0:OCOOOQQOQ0):Integer;
class function OQ0OO0O0Q0(OC0OO0O0Q0:OQO0OQQOQ0):Integer;
class function O0OOO0O0Q0(OOOOO0O0Q0:OQO0OQQOQ0):Integer;
class function OQOOO0O0Q0(OCOOO0O0Q0:OQO0OQQOQ0):string;
class function O0QOO0O0Q0(const OOQOO0O0Q0:string):OQO0OQQOQ0;
class function OQQOO0O0Q0(OCQOO0O0Q0:OOCOOQQOQ0):string;
class function O0COO0O0Q0(const OOCOO0O0Q0:string):OOCOOQQOQ0;
class function OQCOO0O0Q0(OCCOO0O0Q0:OOCOOQQOQ0):string;
class function O00Q00O0Q0(const OO0Q00O0Q0:string):OOCOOQQOQ0;
class function OQ0Q00O0Q0(const OC0Q00O0Q0:string):OCOOOQQOQ0;
class function O0OQ00O0Q0(OOOQ00O0Q0:OCOOOQQOQ0):string;
class function OQOQ00O0Q0(OCOQ00O0Q0:OO0C0QQOQ0):string;
class function O0QQ00O0Q0(const OOQQ00O0Q0:string):OO0C0QQOQ0;
class function OQQQ00O0Q0(OCQQ00O0Q0:OQQOOQQOQ0):string;
class function O0CQ00O0Q0(const OOCQ00O0Q0:string):OQQOOQQOQ0;
class function OQCQ00O0Q0(const OCCQ00O0Q0:string):O00OOQQOQ0;
class function O00C00O0Q0(const OO0C00O0Q0:O00OOQQOQ0):string;
class function OQ0C00O0Q0(const OC0C00O0Q0:string):OOCQ0QQOQ0;
class function O0OC00O0Q0(const OOOC00O0Q0:OOCQ0QQOQ0):string;
class function OQOC00O0Q0(const OCOC00O0Q0:string):OQO0OQQOQ0;
class function O0QC00O0Q0(const OOQC00O0Q0:OQO0OQQOQ0):string;
end;
OQQC00O0Q0=interface
['{94EC0E52-388C-49DA-A1C6-3DEF7B27C117}']
procedure OCQC00O0Q0(const O0CC00O0Q0:TBytes;OOCC00O0Q0,OQCC00O0Q0:Cardinal;
const OCCC00O0Q0:TBytes;O00000O0Q0:Cardinal;var OO0000O0Q0:Cardinal);
function OQ0000O0Q0(const OC0000O0Q0:TBytes;var O0O000O0Q0,OOO000O0Q0:Cardinal;
const OQO000O0Q0:TBytes;OCO000O0Q0:Cardinal;var O0Q000O0Q0:Cardinal):boolean;
end;
OOQ000O0Q0=class(TInterfacedObject,OQQC00O0Q0)
private
{$IFDEF HAVE_COMPRESS_INTERNAL}
OCC000O0Q0:TZStreamRec;
O00O00O0Q0:TZStreamRec;
OO0O00O0Q0:Boolean;
OQ0O00O0Q0:Boolean;
procedure OC0O00O0Q0;
procedure O0OO00O0Q0;
function OOOO00O0Q0(OQOO00O0Q0:Integer):Integer;
function OCOO00O0Q0(O0QO00O0Q0:Integer):Integer;
{$ENDIF}
public
destructor Destroy;override;
procedure OCQC00O0Q0(const O0CC00O0Q0:TBytes;OOCC00O0Q0,OQCC00O0Q0:Cardinal;
const OCCC00O0Q0:TBytes;O00000O0Q0:Cardinal;var OO0000O0Q0:Cardinal);virtual;
function OQ0000O0Q0(const OC0000O0Q0:TBytes;var O0O000O0Q0,OOO000O0Q0:Cardinal;
const OQO000O0Q0:TBytes;OCO000O0Q0:Cardinal;var O0Q000O0Q0:Cardinal):boolean;virtual;
end;
implementation
uses
CRCipher,CRHash,
{$IFNDEF UNIDACPRO}
TdsSSLConsts,TdsHMAC,TdsCertificateConsts;
{$ELSE}
TdsSSLConstsUni,TdsHMACUni,TdsCertificateConstsUni;
{$ENDIF}
class function OOO0O0O0Q0.OQO0O0O0Q0(
OCO0O0O0Q0:OQO0OQQOQ0;const O0Q0O0O0Q0,OOQ0O0O0Q0:TBytes):TSymmetricAlgorithm;
begin
case OCO0O0O0Q0 of
OQQCOQQOQ0:begin
Result:=TCipher_3DES.Create;
Result.Key:=O0Q0O0O0Q0;
Result.IV:=OOQ0O0O0Q0;
Result.Mode:=cmCBC;
end;
OCQCOQQOQ0:begin
Result:=TCipher_Blowfish.Create;
Result.Key:=O0Q0O0O0Q0;
Result.IV:=OOQ0O0O0Q0;
Result.Mode:=cmCBC;
end;
O0CCOQQOQ0,OOCCOQQOQ0,OQCCOQQOQ0:begin
Result:=TCipher_Rijndael.Create;
Result.Key:=O0Q0O0O0Q0;
Result.IV:=OOQ0O0O0Q0;
Result.Mode:=cmCBC;
end;
OCCCOQQOQ0:begin
Result:=TCipher_Cast128.Create;
Result.Key:=O0Q0O0O0Q0;
Result.IV:=OOQ0O0O0Q0;
Result.Mode:=cmCBC;
end;
O000OQQOQ0:begin
Result:=TCipher_3DES.Create;
Result.Key:=O0Q0O0O0Q0;
Result.IV:=OOQ0O0O0Q0;
Result.Mode:=cmCTR;
end;
OO00OQQOQ0:begin
Result:=TCipher_Blowfish.Create;
Result.Key:=O0Q0O0O0Q0;
Result.IV:=OOQ0O0O0Q0;
Result.Mode:=cmCTR;
end;
OQ00OQQOQ0,OC00OQQOQ0,O0O0OQQOQ0:begin
Result:=TCipher_Rijndael.Create;
Result.Key:=O0Q0O0O0Q0;
Result.IV:=OOQ0O0O0Q0;
Result.Mode:=cmCTR;
end;
OOO0OQQOQ0:begin
Result:=TCipher_Cast128.Create;
Result.Key:=O0Q0O0O0Q0;
Result.IV:=OOQ0O0O0Q0;
Result.Mode:=cmCTR;
end;
else
raise EScError.Create(seInvalidCipherAlgorithm);
end;
end;
class function OOO0O0O0Q0.OQQ0O0O0Q0(OCQ0O0O0Q0:O00OOQQOQ0):THashAlgorithm;
begin
case OCQ0O0O0Q0 of
O0Q0OQQOQ0:
Result:=THash_SHA1.Create;
OOQ0OQQOQ0:
Result:=THash_SHA2_256.Create;
OQQ0OQQOQ0:
Result:=THash_SHA2_512.Create;
OCQ0OQQOQ0:
Result:=THash_SHA2_224.Create;
O0C0OQQOQ0:
Result:=THash_SHA2_384.Create;
OCC0OQQOQ0:
Result:=THash_MD2.Create;
OQC0OQQOQ0:
Result:=THash_MD4.Create;
OOC0OQQOQ0:
Result:=THash_MD5.Create;
else
raise EScError.Create(seInvalidHashAlgorithm);
end;
end;
class function OOO0O0O0Q0.O0C0O0O0Q0(OOC0O0O0Q0:OCOOOQQOQ0;const OQC0O0O0Q0:TBytes):IHashTransform;
var
OCC0O0O0Q0:THashAlgorithm;
begin
case OOC0O0O0Q0 of
OO0OOQQOQ0:
OCC0O0O0Q0:=THash_SHA1.Create;
OQ0OOQQOQ0:
OCC0O0O0Q0:=THash_SHA2_256.Create;
OC0OOQQOQ0:
OCC0O0O0Q0:=THash_SHA2_512.Create;
O0OOOQQOQ0:
OCC0O0O0Q0:=THash_SHA2_224.Create;
OOOOOQQOQ0:
OCC0O0O0Q0:=THash_SHA2_384.Create;
OQOOOQQOQ0:
OCC0O0O0Q0:=THash_MD5.Create;
else
raise EScError.Create(seInvalidHashAlgorithm);
end;
Result:=OC0COO0OQ0.Create(OCC0O0O0Q0,OQC0O0O0Q0);
end;
class function OOO0O0O0Q0.O00OO0O0Q0(OO0OO0O0Q0:OCOOOQQOQ0):Integer;
begin
case OO0OO0O0Q0 of
OO0OOQQOQ0:
Result:=THash_SHA1.GetHashSize;
OQ0OOQQOQ0:
Result:=THash_SHA2_256.GetHashSize;
OC0OOQQOQ0:
Result:=THash_SHA2_512.GetHashSize;
O0OOOQQOQ0:
Result:=THash_SHA2_224.GetHashSize;
OOOOOQQOQ0:
Result:=THash_SHA2_384.GetHashSize;
OQOOOQQOQ0:
Result:=THash_MD5.GetHashSize;
else
raise EScError.Create(seInvalidHashAlgorithm);
end;
end;
class function OOO0O0O0Q0.OQ0OO0O0Q0(OC0OO0O0Q0:OQO0OQQOQ0):Integer;
begin
case OC0OO0O0Q0 of
OQQCOQQOQ0,O000OQQOQ0:
Result:=24;
OCQCOQQOQ0:
Result:=16;
OO00OQQOQ0:
Result:=32;
O0CCOQQOQ0,OQ00OQQOQ0:
Result:=16;
OOCCOQQOQ0,OC00OQQOQ0:
Result:=24;
OQCCOQQOQ0,O0O0OQQOQ0:
Result:=32;
OCCCOQQOQ0,OOO0OQQOQ0:
Result:=16;
else
raise EScError.Create(seInvalidCipherAlgorithm);
end;
end;
class function OOO0O0O0Q0.O0OOO0O0Q0(OOOOO0O0Q0:OQO0OQQOQ0):Integer;
begin
case OOOOO0O0Q0 of
OQQCOQQOQ0,O000OQQOQ0:
Result:=8;
OCQCOQQOQ0,OO00OQQOQ0:
Result:=8;
O0CCOQQOQ0,OOCCOQQOQ0,OQCCOQQOQ0,OQ00OQQOQ0,OC00OQQOQ0,O0O0OQQOQ0:
Result:=16;
OCCCOQQOQ0,OOO0OQQOQ0:
Result:=8;
else
raise EScError.Create(seInvalidCipherAlgorithm);
end;
end;
class function OOO0O0O0Q0.OQOOO0O0Q0(OCOOO0O0Q0:OQO0OQQOQ0):string;
begin
case OCOOO0O0Q0 of
OQQCOQQOQ0:
Result:=STripleDES_cbc;
OCQCOQQOQ0:
Result:=SBlowfish_cbc;
O0CCOQQOQ0:
Result:=SAES128_cbc;
OOCCOQQOQ0:
Result:=SAES192_cbc;
OQCCOQQOQ0:
Result:=SAES256_cbc;
OCCCOQQOQ0:
Result:=SCast128_cbc;
O000OQQOQ0:
Result:=STripleDES_ctr;
OO00OQQOQ0:
Result:=SBlowfish_ctr;
OQ00OQQOQ0:
Result:=SAES128_ctr;
OC00OQQOQ0:
Result:=SAES192_ctr;
O0O0OQQOQ0:
Result:=SAES256_ctr;
OOO0OQQOQ0:
Result:=SCast128_ctr;
else
raise EScError.Create(seInvalidCipherAlgorithm);
end;
end;
class function OOO0O0O0Q0.O0QOO0O0Q0(const OOQOO0O0Q0:string):OQO0OQQOQ0;
begin
if OOQOO0O0Q0=STripleDES_cbc then
Result:=OQQCOQQOQ0
else if OOQOO0O0Q0=STripleDES_ctr then
Result:=O000OQQOQ0
else if OOQOO0O0Q0=SBlowfish_cbc then
Result:=OCQCOQQOQ0
else if OOQOO0O0Q0=SBlowfish_ctr then
Result:=OO00OQQOQ0
else if OOQOO0O0Q0=SAES128_cbc then
Result:=O0CCOQQOQ0
else if OOQOO0O0Q0=SAES128_ctr then
Result:=OQ00OQQOQ0
else if OOQOO0O0Q0=SAES192_cbc then
Result:=OOCCOQQOQ0
else if OOQOO0O0Q0=SAES192_ctr then
Result:=OC00OQQOQ0
else if OOQOO0O0Q0=SAES256_cbc then
Result:=OQCCOQQOQ0
else if OOQOO0O0Q0=SAES256_ctr then
Result:=O0O0OQQOQ0
else if OOQOO0O0Q0=SCast128_cbc then
Result:=OCCCOQQOQ0
else if OOQOO0O0Q0=SCast128_ctr then
Result:=OOO0OQQOQ0
else
raise EScError.Create(seInvalidCipherAlgorithm);
end;
class function OOO0O0O0Q0.OQQOO0O0Q0(OCQOO0O0Q0:OOCOOQQOQ0):string;
begin
case OCQOO0O0Q0 of
OCQOOQQOQ0:
Result:=DSA_TYPE_HEADER;
O0COOQQOQ0:
Result:=RSA_TYPE_HEADER;
else
raise EScError.Create(seInvalidPublicKeyAlgorithm);
end;
end;
class function OOO0O0O0Q0.O0COO0O0Q0(const OOCOO0O0Q0:string):OOCOOQQOQ0;
begin
if OOCOO0O0Q0=DSA_TYPE_HEADER then
Result:=OCQOOQQOQ0
else if OOCOO0O0Q0=RSA_TYPE_HEADER then
Result:=O0COOQQOQ0
else
raise EScError.Create(seInvalidPublicKeyAlgorithm);
end;
class function OOO0O0O0Q0.OQCOO0O0Q0(OCCOO0O0Q0:OOCOOQQOQ0):string;
begin
case OCCOO0O0Q0 of
OCQOOQQOQ0:
Result:='DSA';
O0COOQQOQ0:
Result:='RSA';
else
raise EScError.Create(seInvalidPublicKeyAlgorithm);
end;
end;
class function OOO0O0O0Q0.O00Q00O0Q0(const OO0Q00O0Q0:string):OOCOOQQOQ0;
begin
if OO0Q00O0Q0='DSA'then
Result:=OCQOOQQOQ0
else if OO0Q00O0Q0='RSA'then
Result:=O0COOQQOQ0
else
raise EScError.Create(seInvalidPublicKeyAlgorithm);
end;
class function OOO0O0O0Q0.OQ0Q00O0Q0(const OC0Q00O0Q0:string):OCOOOQQOQ0;
begin
if OC0Q00O0Q0=Shmac_sha1 then
Result:=OO0OOQQOQ0
else
if OC0Q00O0Q0=Shmac_sha2_256 then
Result:=OQ0OOQQOQ0
else
if OC0Q00O0Q0=Shmac_sha2_224 then
Result:=O0OOOQQOQ0
else
if OC0Q00O0Q0=Shmac_sha2_512 then
Result:=OC0OOQQOQ0
else
if OC0Q00O0Q0=Shmac_sha2_384 then
Result:=OOOOOQQOQ0
else
if OC0Q00O0Q0=Shmac_md5 then
Result:=OQOOOQQOQ0
else
raise EScError.Create(seInvalidHashAlgorithm);
end;
class function OOO0O0O0Q0.O0OQ00O0Q0(OOOQ00O0Q0:OCOOOQQOQ0):string;
begin
case OOOQ00O0Q0 of
OO0OOQQOQ0:
Result:=Shmac_sha1;
OQ0OOQQOQ0:
Result:=Shmac_sha2_256;
O0OOOQQOQ0:
Result:=Shmac_sha2_224;
OC0OOQQOQ0:
Result:=Shmac_sha2_512;
OOOOOQQOQ0:
Result:=Shmac_sha2_384;
OQOOOQQOQ0:
Result:=Shmac_md5;
else
raise EScError.Create(seInvalidHashAlgorithm);
end;
end;
class function OOO0O0O0Q0.OQOQ00O0Q0(OCOQ00O0Q0:OO0C0QQOQ0):string;
begin
case OCOQ00O0Q0 of
OQCQ0QQOQ0:
Result:=SNone;
OCCQ0QQOQ0:
Result:=SZLib;
O00C0QQOQ0:
Result:=SZLibOpenSSH;
else
raise EScError.Create(seInvalidCompressionAlgorithm);
end;
end;
class function OOO0O0O0Q0.O0QQ00O0Q0(const OOQQ00O0Q0:string):OO0C0QQOQ0;
begin
if OOQQ00O0Q0=SNone then
Result:=OQCQ0QQOQ0
else if OOQQ00O0Q0=SZLib then
Result:=OCCQ0QQOQ0
else if OOQQ00O0Q0=SZLibOpenSSH then
Result:=O00C0QQOQ0
else
raise EScError.Create(seInvalidCompressionAlgorithm);
end;
class function OOO0O0O0Q0.OQQQ00O0Q0(OCQQ00O0Q0:OQQOOQQOQ0):string;
begin
case OCQQ00O0Q0 of
O0QOOQQOQ0:
Result:=Sdiffie_hellman_group1;
OOQOOQQOQ0:
Result:=Sdiffie_hellman_group14;
else
raise EScError.Create(seInvalidKeyExchangeAlgorithm);
end;
end;
class function OOO0O0O0Q0.O0CQ00O0Q0(const OOCQ00O0Q0:string):OQQOOQQOQ0;
begin
if OOCQ00O0Q0=Sdiffie_hellman_group1 then
Result:=O0QOOQQOQ0
else if OOCQ00O0Q0=Sdiffie_hellman_group14 then
Result:=OOQOOQQOQ0
else
raise EScError.Create(seInvalidKeyExchangeAlgorithm);
end;
class function OOO0O0O0Q0.OQCQ00O0Q0(const OCCQ00O0Q0:string):O00OOQQOQ0;
begin
if OCCQ00O0Q0=OID_SHA1 then
Result:=O0Q0OQQOQ0
else
if OCCQ00O0Q0=OID_SHA256 then
Result:=OOQ0OQQOQ0
else
if OCCQ00O0Q0=OID_SHA384 then
Result:=O0C0OQQOQ0
else
if OCCQ00O0Q0=OID_SHA512 then
Result:=OQQ0OQQOQ0
else
if OCCQ00O0Q0=OID_SHA224 then
Result:=OCQ0OQQOQ0
else
if OCCQ00O0Q0=OID_MD5 then
Result:=OOC0OQQOQ0
else
if OCCQ00O0Q0=OID_MD4 then
Result:=OQC0OQQOQ0
else
if OCCQ00O0Q0=OID_MD2 then
Result:=OCC0OQQOQ0
else
raise EScError.Create(seUnknownHashAlgorithm);
end;
class function OOO0O0O0Q0.O00C00O0Q0(const OO0C00O0Q0:O00OOQQOQ0):string;
begin
case OO0C00O0Q0 of
O0Q0OQQOQ0:
Result:=OID_SHA1;
OOQ0OQQOQ0:
Result:=OID_SHA256;
OQQ0OQQOQ0:
Result:=OID_SHA384;
OCQ0OQQOQ0:
Result:=OID_SHA512;
O0C0OQQOQ0:
Result:=OID_SHA224;
OCC0OQQOQ0:
Result:=OID_MD2;
OQC0OQQOQ0:
Result:=OID_MD4;
OOC0OQQOQ0:
Result:=OID_MD5;
else
raise EScError.Create(seUnknownHashAlgorithm);
end;
end;
class function OOO0O0O0Q0.OQ0C00O0Q0(const OC0C00O0Q0:string):OOCQ0QQOQ0;
begin
if OC0C00O0Q0=OID_RSA_ENCRYPTION then
Result:=OCCOOQQOQ0
else
if OC0C00O0Q0=OID_RSA_PSS_ENCRYPTION then
Result:=O00Q0QQOQ0
else
if OC0C00O0Q0=OID_SHA1_WITH_RSA_ENCRYPTION then
Result:=OO0Q0QQOQ0
else
if OC0C00O0Q0=OID_SHA256_WITH_RSA_ENCRYPTION then
Result:=OQ0Q0QQOQ0
else
if OC0C00O0Q0=OID_SHA224_WITH_RSA_ENCRYPTION then
Result:=OC0Q0QQOQ0
else
if OC0C00O0Q0=OID_SHA512_WITH_RSA_ENCRYPTION then
Result:=O0OQ0QQOQ0
else
if OC0C00O0Q0=OID_SHA384_WITH_RSA_ENCRYPTION then
Result:=OOOQ0QQOQ0
else
if OC0C00O0Q0=OID_MD5_WITH_RSA_ENCRYPTION then
Result:=OQOQ0QQOQ0
else
if OC0C00O0Q0=OID_MD4_WITH_RSA_ENCRYPTION then
Result:=OCOQ0QQOQ0
else
if OC0C00O0Q0=OID_MD2_WITH_RSA_ENCRYPTION then
Result:=O0QQ0QQOQ0
else
if OC0C00O0Q0=OID_DSA_ENCRYPTION then
Result:=OOQQ0QQOQ0
else
if OC0C00O0Q0=OID_DSA_WITH_SHA1 then
Result:=OQQQ0QQOQ0
else
if OC0C00O0Q0=OID_DSA_WITH_SHA256 then
Result:=OCQQ0QQOQ0
else
if OC0C00O0Q0=OID_DSA_WITH_SHA224 then
Result:=O0CQ0QQOQ0
else
raise EScError.Create(seUnknownSignatureAlgorithm);
end;
class function OOO0O0O0Q0.O0OC00O0Q0(const OOOC00O0Q0:OOCQ0QQOQ0):string;
begin
case OOOC00O0Q0 of
OCCOOQQOQ0:
Result:=OID_RSA_ENCRYPTION;
O00Q0QQOQ0:
Result:=OID_RSA_PSS_ENCRYPTION;
OO0Q0QQOQ0:
Result:=OID_SHA1_WITH_RSA_ENCRYPTION;
OQ0Q0QQOQ0:
Result:=OID_SHA256_WITH_RSA_ENCRYPTION;
OC0Q0QQOQ0:
Result:=OID_SHA224_WITH_RSA_ENCRYPTION;
O0OQ0QQOQ0:
Result:=OID_SHA512_WITH_RSA_ENCRYPTION;
OOOQ0QQOQ0:
Result:=OID_SHA384_WITH_RSA_ENCRYPTION;
OQOQ0QQOQ0:
Result:=OID_MD5_WITH_RSA_ENCRYPTION;
OCOQ0QQOQ0:
Result:=OID_MD4_WITH_RSA_ENCRYPTION;
O0QQ0QQOQ0:
Result:=OID_MD2_WITH_RSA_ENCRYPTION;
OOQQ0QQOQ0:
Result:=OID_DSA_ENCRYPTION;
OQQQ0QQOQ0:
Result:=OID_DSA_WITH_SHA1;
OCQQ0QQOQ0:
Result:=OID_DSA_WITH_SHA256;
O0CQ0QQOQ0:
Result:=OID_DSA_WITH_SHA224;
else
raise EScError.Create(seUnknownSignatureAlgorithm);
end;
end;
class function OOO0O0O0Q0.OQOC00O0Q0(const OCOC00O0Q0:string):OQO0OQQOQ0;
begin
if OCOC00O0Q0=OID_AES256_CBC then
Result:=OQCCOQQOQ0
else
if OCOC00O0Q0=OID_AES192_CBC then
Result:=OOCCOQQOQ0
else
if OCOC00O0Q0=OID_AES128_CBC then
Result:=O0CCOQQOQ0
else
if OCOC00O0Q0=OID_DES_EDE3_CBC then
Result:=OQQCOQQOQ0
else
raise EScError.Create(seCipherNotSupported);
end;
class function OOO0O0O0Q0.O0QC00O0Q0(const OOQC00O0Q0:OQO0OQQOQ0):string;
begin
case OOQC00O0Q0 of
OQQCOQQOQ0:
Result:=OID_DES_EDE3_CBC;
O0CCOQQOQ0:
Result:=OID_AES128_CBC;
OOCCOQQOQ0:
Result:=OID_AES192_CBC;
OQCCOQQOQ0:
Result:=OID_AES256_CBC;
else
raise EScError.Create(seCipherNotSupported);
end;
end;
destructor OOQ000O0Q0.Destroy;
begin
{$IFDEF HAVE_COMPRESS_INTERNAL}
if OO0O00O0Q0 then
deflateEnd(OCC000O0Q0);
if OQ0O00O0Q0 then
inflateEnd(O00O00O0Q0);
{$ENDIF}
inherited;
end;
{$IFDEF HAVE_COMPRESS_INTERNAL}
procedure OOQ000O0Q0.OC0O00O0Q0;
begin
FillChar(OCC000O0Q0,sizeof(OCC000O0Q0),0);
OCC000O0Q0.zalloc:=zlibAllocMem;
OCC000O0Q0.zfree:=zlibFreeMem;
OOOO00O0Q0(deflateInit_(OCC000O0Q0,Z_DEFAULT_COMPRESSION,zlib_version,sizeof(OCC000O0Q0)));
OO0O00O0Q0:=True;
end;
procedure OOQ000O0Q0.O0OO00O0Q0;
begin
FillChar(O00O00O0Q0,sizeof(O00O00O0Q0),0);
O00O00O0Q0.zalloc:=zlibAllocMem;
O00O00O0Q0.zfree:=zlibFreeMem;
OCOO00O0Q0(inflateInit_(O00O00O0Q0,zlib_version,sizeof(O00O00O0Q0)));
OQ0O00O0Q0:=True;
end;
function OOQ000O0Q0.OOOO00O0Q0(OQOO00O0Q0:Integer):Integer;
begin
Result:=OQOO00O0Q0;
if OQOO00O0Q0<0 then
raise {$IFDEF VER12P}EZCompressionError{$ELSE}ECompressionError{$ENDIF}.Create(sError);
end;
function OOQ000O0Q0.OCOO00O0Q0(O0QO00O0Q0:Integer):Integer;
begin
Result:=O0QO00O0Q0;
if O0QO00O0Q0<0 then
raise {$IFDEF VER12P}EZDecompressionError{$ELSE}EDecompressionError{$ENDIF}.Create(sError);
end;
{$ENDIF}
procedure OOQ000O0Q0.OCQC00O0Q0(const O0CC00O0Q0:TBytes;OOCC00O0Q0,OQCC00O0Q0:Cardinal;
const OCCC00O0Q0:TBytes;O00000O0Q0:Cardinal;var OO0000O0Q0:Cardinal);
{$IFDEF HAVE_COMPRESS_INTERNAL}
var
OOQO00O0Q0:Integer;
{$ENDIF}
begin
{$IFDEF HAVE_COMPRESS_INTERNAL}
if not OO0O00O0Q0 then
OC0O00O0Q0;
OCC000O0Q0.next_in:=@O0CC00O0Q0[OOCC00O0Q0];
OCC000O0Q0.avail_in:=OQCC00O0Q0;
OCC000O0Q0.next_out:=@OCCC00O0Q0[O00000O0Q0];
OCC000O0Q0.avail_out:=OO0000O0Q0;
OCC000O0Q0.total_out:=0;
try
OOQO00O0Q0:=OOOO00O0Q0(deflate(OCC000O0Q0,Z_PARTIAL_FLUSH));
if((OOQO00O0Q0<>Z_STREAM_END)and(OOQO00O0Q0<>Z_OK))or(OCC000O0Q0.avail_in>0)then
raise EZlibError.CreateRes(@sTargetBufferTooSmall);
OO0000O0Q0:=OCC000O0Q0.total_out;
except
OOOO00O0Q0(deflateEnd(OCC000O0Q0));
OC0O00O0Q0;
raise;
end;
{$ELSE}
OO0000O0Q0:=0;
{$ENDIF}
end;
function OOQ000O0Q0.OQ0000O0Q0(const OC0000O0Q0:TBytes;var O0O000O0Q0,OOO000O0Q0:Cardinal;
const OQO000O0Q0:TBytes;OCO000O0Q0:Cardinal;var O0Q000O0Q0:Cardinal):boolean;
{$IFDEF HAVE_COMPRESS_INTERNAL}
var
OQQO00O0Q0:Integer;
{$ENDIF}
begin
{$IFDEF HAVE_COMPRESS_INTERNAL}
if not OQ0O00O0Q0 then
O0OO00O0Q0;
O00O00O0Q0.next_in:=@OC0000O0Q0[O0O000O0Q0];
O00O00O0Q0.avail_in:=OOO000O0Q0;
O00O00O0Q0.next_out:=@OQO000O0Q0[OCO000O0Q0];
O00O00O0Q0.avail_out:=O0Q000O0Q0;
O00O00O0Q0.total_out:=0;
try
OQQO00O0Q0:=OCOO00O0Q0(inflate(O00O00O0Q0,Z_PARTIAL_FLUSH));
if((OQQO00O0Q0<>Z_STREAM_END)and(OQQO00O0Q0<>Z_OK))then
raise EZlibError.CreateRes(@sTargetBufferTooSmall);
O0O000O0Q0:=O0O000O0Q0+OOO000O0Q0-cardinal(O00O00O0Q0.avail_in);
OOO000O0Q0:=O00O00O0Q0.avail_in;
O0Q000O0Q0:=O00O00O0Q0.total_out;
Result:=O00O00O0Q0.avail_in=0;
except
OCOO00O0Q0(inflateEnd(O00O00O0Q0));
O0OO00O0Q0;
raise;
end;
{$ELSE}
Result:=True;
O0Q000O0Q0:=0;
{$ENDIF}
end;
end.
