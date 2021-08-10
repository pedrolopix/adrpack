//////////////////////////////////////////////////
//  SecureBridge Components
//  Copyright © 2007-2020 Devart. All right reserved.
//////////////////////////////////////////////////
{$I Tds.inc}
unit TdsAlgorithmSupportUni;
interface
uses
SysUtils,
CRTypes,CRSymmetricAlgorithm,CRHashAlgorithm,CRCryptoTransformIntf,
{$IFNDEF UNIDACPRO}
TdsUtils;
{$ELSE}
TdsUtilsUni;
{$ENDIF}
type
OOOQ0C0OQ0=class
public
class function OQOQ0C0OQ0(OCOQ0C0OQ0:OCCCCOQOQ0;
const O0QQ0C0OQ0,OOQQ0C0OQ0:TBytes):TSymmetricAlgorithm;
class function OQQQ0C0OQ0(OCQQ0C0OQ0:OOQ0COQOQ0;
O0CQ0C0OQ0:TCipherMode):TSymmetricAlgorithm;
class function OOCQ0C0OQ0(OQCQ0C0OQ0:OC0OCOQOQ0):THashAlgorithm;
class function OCCQ0C0OQ0(O00C0C0OQ0:OQQOCOQOQ0;const OO0C0C0OQ0:TBytes):IHashTransform;
class function OC0C0C0OQ0(O0OC0C0OQ0:OQQOCOQOQ0):Integer;
class function OOOC0C0OQ0(OQOC0C0OQ0:OCCCCOQOQ0):Integer;
class function OCOC0C0OQ0(O0QC0C0OQ0:OCCCCOQOQ0):Integer;
class function OOQC0C0OQ0(OQQC0C0OQ0:OC0OCOQOQ0):Integer;
class function OCQC0C0OQ0(O0CC0C0OQ0:OCCCCOQOQ0):string;
class function OOCC0C0OQ0(const OQCC0C0OQ0:string):OCCCCOQOQ0;
class function OCCC0C0OQ0(O0000C0OQ0:OCOQQOQOQ0):string;
class function OO000C0OQ0(OQ000C0OQ0:OCOQQOQOQ0;OC000C0OQ0:OCOOQOQOQ0):string;
class function OOO00C0OQ0(OQO00C0OQ0:OCOQQOQOQ0):string;
class function OCO00C0OQ0(O0Q00C0OQ0:OCOQQOQOQ0;OOQ00C0OQ0:OCOOQOQOQ0=OQOOQOQOQ0):OC0OCOQOQ0;
class function OCQ00C0OQ0(const O0C00C0OQ0:string):OCOQQOQOQ0;
class function OOC00C0OQ0(const OQC00C0OQ0:string):OC0OCOQOQ0;
class function OCC00C0OQ0(O00O0C0OQ0:OCOQQOQOQ0):string;
class function OO0O0C0OQ0(const OQ0O0C0OQ0:string):OCOQQOQOQ0;
class function OC0O0C0OQ0(O0OO0C0OQ0:OC0OCOQOQ0):string;
class function OOOO0C0OQ0(const OQOO0C0OQ0:string):OC0OCOQOQ0;
class function OCOO0C0OQ0(const O0QO0C0OQ0:string):OQQOCOQOQ0;
class function OOQO0C0OQ0(OQQO0C0OQ0:OQQOCOQOQ0):string;
class function OCQO0C0OQ0(O0CO0C0OQ0:OCQOQOQOQ0):string;
class function OOCO0C0OQ0(const OQCO0C0OQ0:string):OCQOQOQOQ0;
class function OCCO0C0OQ0(O00QCC0OQ0:OC0QQOQOQ0):string;
class function OO0QCC0OQ0(const OQ0QCC0OQ0:string):OC0QQOQOQ0;
class function OC0QCC0OQ0(const O0OQCC0OQ0:string):OC0OCOQOQ0;
class function OOOQCC0OQ0(const OQOQCC0OQ0:OC0OCOQOQ0):string;
class function OCOQCC0OQ0(const O0QQCC0OQ0:string):O0CCQOQOQ0;
class function OOQQCC0OQ0(const OQQQCC0OQ0:O0CCQOQOQ0):string;
class function OCQQCC0OQ0(const O0CQCC0OQ0:O0CCQOQOQ0):OC0OCOQOQ0;
class function OOCQCC0OQ0(const OQCQCC0OQ0:string):OCCCCOQOQ0;
class function OCCQCC0OQ0(const O00CCC0OQ0:OCCCCOQOQ0):string;
end;
implementation
uses
CRCipher,CRHash,CRHMAC,
{$IFNDEF UNIDACPRO}
TdsSSLConsts,TdsCertificateConsts,TdsCipherSuites;
{$ELSE}
TdsSSLConstsUni,TdsCertificateConstsUni,TdsCipherSuitesUni;
{$ENDIF}
class function OOOQ0C0OQ0.OQOQ0C0OQ0(OCOQ0C0OQ0:OCCCCOQOQ0;
const O0QQ0C0OQ0,OOQQ0C0OQ0:TBytes):TSymmetricAlgorithm;
begin
case OCOQ0C0OQ0 of
OC0CCOQOQ0:begin
Result:=TCipher_3DES.Create;
Result.Mode:=cmCBC;
Result.Key:=O0QQ0C0OQ0;
Result.IV:=OOQQ0C0OQ0;
end;
O0OCCOQOQ0:begin
Result:=TCipher_Blowfish.Create;
Result.Mode:=cmCBC;
Result.Key:=O0QQ0C0OQ0;
Result.IV:=OOQQ0C0OQ0;
end;
OOOCCOQOQ0,OQOCCOQOQ0,OCOCCOQOQ0:begin
Result:=TCipher_Rijndael.Create;
Result.Mode:=cmCBC;
Result.Key:=O0QQ0C0OQ0;
Result.IV:=OOQQ0C0OQ0;
end;
O0QCCOQOQ0:begin
Result:=TCipher_Cast128.Create;
Result.Mode:=cmCBC;
Result.Key:=O0QQ0C0OQ0;
Result.IV:=OOQQ0C0OQ0;
end;
OOQCCOQOQ0:begin
Result:=TCipher_3DES.Create;
Result.Mode:=cmCTR;
Result.Key:=O0QQ0C0OQ0;
Result.IV:=OOQQ0C0OQ0;
end;
OQQCCOQOQ0:begin
Result:=TCipher_Blowfish.Create;
Result.Mode:=cmCTR;
Result.Key:=O0QQ0C0OQ0;
Result.IV:=OOQQ0C0OQ0;
end;
OCQCCOQOQ0,O0CCCOQOQ0,OOCCCOQOQ0:begin
Result:=TCipher_Rijndael.Create;
Result.Mode:=cmCTR;
Result.Key:=O0QQ0C0OQ0;
Result.IV:=OOQQ0C0OQ0;
end;
OQCCCOQOQ0:begin
Result:=TCipher_Cast128.Create;
Result.Mode:=cmCTR;
Result.Key:=O0QQ0C0OQ0;
Result.IV:=OOQQ0C0OQ0;
end;
else
raise EScError.Create(seInvalidCipherAlgorithm);
end;
end;
class function OOOQ0C0OQ0.OQQQ0C0OQ0(OCQQ0C0OQ0:OOQ0COQOQ0;
O0CQ0C0OQ0:TCipherMode):TSymmetricAlgorithm;
begin
case OCQQ0C0OQ0 of
O000COQOQ0:
Result:=TCipher_1DES.Create;
OO00COQOQ0:
Result:=TCipher_3DES.Create;
OQ00COQOQ0:
Result:=TCipher_Blowfish.Create;
OC00COQOQ0,O0O0COQOQ0,OOO0COQOQ0:
Result:=TCipher_Rijndael.Create;
OQO0COQOQ0:
Result:=TCipher_Cast128.Create;
OCO0COQOQ0:
Result:=TCipher_RC2.Create;
O0Q0COQOQ0:
Result:=TCipher_RC4.Create;
else
raise EScError.Create(seInvalidCipherAlgorithm);
end;
Result.Mode:=O0CQ0C0OQ0;
end;
class function OOOQ0C0OQ0.OOCQ0C0OQ0(OQCQ0C0OQ0:OC0OCOQOQ0):THashAlgorithm;
begin
case OQCQ0C0OQ0 of
OCQ0COQOQ0:
Result:=THash_SHA1.Create;
O0C0COQOQ0:
Result:=THash_SHA2_256.Create;
OOC0COQOQ0:
Result:=THash_SHA2_512.Create;
OQC0COQOQ0:
Result:=THash_SHA2_224.Create;
OCC0COQOQ0:
Result:=THash_SHA2_384.Create;
OQ0OCOQOQ0:
Result:=THash_MD2.Create;
OO0OCOQOQ0:
Result:=THash_MD4.Create;
O00OCOQOQ0:
Result:=THash_MD5.Create;
else
raise EScError.Create(seInvalidHashAlgorithm);
end;
end;
class function OOOQ0C0OQ0.OCCQ0C0OQ0(O00C0C0OQ0:OQQOCOQOQ0;const OO0C0C0OQ0:TBytes):IHashTransform;
var
OQ0C0C0OQ0:THashAlgorithm;
begin
case O00C0C0OQ0 of
O0OOCOQOQ0:
OQ0C0C0OQ0:=THash_SHA1.Create;
OOOOCOQOQ0:
OQ0C0C0OQ0:=THash_SHA2_256.Create;
OQOOCOQOQ0:
OQ0C0C0OQ0:=THash_SHA2_512.Create;
OCOOCOQOQ0:
OQ0C0C0OQ0:=THash_SHA2_224.Create;
O0QOCOQOQ0:
OQ0C0C0OQ0:=THash_SHA2_384.Create;
OOQOCOQOQ0:
OQ0C0C0OQ0:=THash_MD5.Create;
else
raise EScError.Create(seInvalidHashAlgorithm);
end;
Result:=THMAC.Create(OQ0C0C0OQ0,OO0C0C0OQ0);
end;
class function OOOQ0C0OQ0.OC0C0C0OQ0(O0OC0C0OQ0:OQQOCOQOQ0):Integer;
begin
case O0OC0C0OQ0 of
O0OOCOQOQ0:
Result:=THash_SHA1.GetHashSize;
OOOOCOQOQ0:
Result:=THash_SHA2_256.GetHashSize;
OQOOCOQOQ0:
Result:=THash_SHA2_512.GetHashSize;
OCOOCOQOQ0:
Result:=THash_SHA2_224.GetHashSize;
O0QOCOQOQ0:
Result:=THash_SHA2_384.GetHashSize;
OOQOCOQOQ0:
Result:=THash_MD5.GetHashSize;
else
raise EScError.Create(seInvalidHashAlgorithm);
end;
end;
class function OOOQ0C0OQ0.OOOC0C0OQ0(OQOC0C0OQ0:OCCCCOQOQ0):Integer;
begin
case OQOC0C0OQ0 of
OC0CCOQOQ0,OOQCCOQOQ0:
Result:=24;
O0OCCOQOQ0:
Result:=16;
OQQCCOQOQ0:
Result:=32;
OOOCCOQOQ0,OCQCCOQOQ0:
Result:=16;
OQOCCOQOQ0,O0CCCOQOQ0:
Result:=24;
OCOCCOQOQ0,OOCCCOQOQ0:
Result:=32;
O0QCCOQOQ0,OQCCCOQOQ0:
Result:=16;
else
raise EScError.Create(seInvalidCipherAlgorithm);
end;
end;
class function OOOQ0C0OQ0.OCOC0C0OQ0(O0QC0C0OQ0:OCCCCOQOQ0):Integer;
begin
case O0QC0C0OQ0 of
OC0CCOQOQ0,OOQCCOQOQ0:
Result:=8;
O0OCCOQOQ0,OQQCCOQOQ0:
Result:=8;
OOOCCOQOQ0,OQOCCOQOQ0,OCOCCOQOQ0:
Result:=16;
OCQCCOQOQ0,O0CCCOQOQ0,OOCCCOQOQ0:
Result:=16;
O0QCCOQOQ0,OQCCCOQOQ0:
Result:=8;
else
raise EScError.Create(seInvalidCipherAlgorithm);
end;
end;
class function OOOQ0C0OQ0.OOQC0C0OQ0(OQQC0C0OQ0:OC0OCOQOQ0):Integer;
begin
case OQQC0C0OQ0 of
OQQ0COQOQ0:
Result:=0;
OCQ0COQOQ0:
Result:=THash_SHA1.GetHashSize;
O0C0COQOQ0:
Result:=THash_SHA2_256.GetHashSize;
OOC0COQOQ0:
Result:=THash_SHA2_512.GetHashSize;
OQC0COQOQ0:
Result:=THash_SHA2_224.GetHashSize;
OCC0COQOQ0:
Result:=THash_SHA2_384.GetHashSize;
O00OCOQOQ0:
Result:=THash_MD5.GetHashSize;
OO0OCOQOQ0:
Result:=THash_MD4.GetHashSize;
OQ0OCOQOQ0:
Result:=THash_MD2.GetHashSize;
else
raise EScError.Create(seInvalidHashAlgorithm);
end;
end;
class function OOOQ0C0OQ0.OCQC0C0OQ0(O0CC0C0OQ0:OCCCCOQOQ0):string;
begin
case O0CC0C0OQ0 of
OC0CCOQOQ0:
Result:=STripleDES_cbc;
O0OCCOQOQ0:
Result:=SBlowfish_cbc;
OOOCCOQOQ0:
Result:=SAES128_cbc;
OQOCCOQOQ0:
Result:=SAES192_cbc;
OCOCCOQOQ0:
Result:=SAES256_cbc;
O0QCCOQOQ0:
Result:=SCast128_cbc;
OOQCCOQOQ0:
Result:=STripleDES_ctr;
OQQCCOQOQ0:
Result:=SBlowfish_ctr;
OCQCCOQOQ0:
Result:=SAES128_ctr;
O0CCCOQOQ0:
Result:=SAES192_ctr;
OOCCCOQOQ0:
Result:=SAES256_ctr;
OQCCCOQOQ0:
Result:=SCast128_ctr;
else
raise EScError.Create(seInvalidCipherAlgorithm);
end;
end;
class function OOOQ0C0OQ0.OOCC0C0OQ0(const OQCC0C0OQ0:string):OCCCCOQOQ0;
begin
if OQCC0C0OQ0=STripleDES_cbc then
Result:=OC0CCOQOQ0
else if OQCC0C0OQ0=STripleDES_ctr then
Result:=OOQCCOQOQ0
else if OQCC0C0OQ0=SBlowfish_cbc then
Result:=O0OCCOQOQ0
else if OQCC0C0OQ0=SBlowfish_ctr then
Result:=OQQCCOQOQ0
else if OQCC0C0OQ0=SAES128_cbc then
Result:=OOOCCOQOQ0
else if OQCC0C0OQ0=SAES128_ctr then
Result:=OCQCCOQOQ0
else if OQCC0C0OQ0=SAES192_cbc then
Result:=OQOCCOQOQ0
else if OQCC0C0OQ0=SAES192_ctr then
Result:=O0CCCOQOQ0
else if OQCC0C0OQ0=SAES256_cbc then
Result:=OCOCCOQOQ0
else if OQCC0C0OQ0=SAES256_ctr then
Result:=OOCCCOQOQ0
else if OQCC0C0OQ0=SCast128_cbc then
Result:=O0QCCOQOQ0
else if OQCC0C0OQ0=SCast128_ctr then
Result:=OQCCCOQOQ0
else
raise EScError.Create(seInvalidCipherAlgorithm);
end;
class function OOOQ0C0OQ0.OCCC0C0OQ0(O0000C0OQ0:OCOQQOQOQ0):string;
begin
case O0000C0OQ0 of
O0OQQOQOQ0:
Result:=DSA_TYPE_HEADER;
OOOQQOQOQ0:
Result:=RSA_TYPE_HEADER;
OQOQQOQOQ0:
Result:=ECDSA_TYPE_HEADER;
else
raise EScError.Create(seInvalidPublicKeyAlgorithm);
end;
end;
class function OOOQ0C0OQ0.OO000C0OQ0(OQ000C0OQ0:OCOQQOQOQ0;OC000C0OQ0:OCOOQOQOQ0):string;
var
O0O00C0OQ0:string;
begin
case OQ000C0OQ0 of
O0OQQOQOQ0:
Result:=DSA_TYPE_HEADER;
OOOQQOQOQ0:
Result:=RSA_TYPE_HEADER;
OQOQQOQOQ0:begin
O0O00C0OQ0:=OCQOC0Q0Q0.OCCCQ0Q0Q0(OC000C0OQ0);
if O0O00C0OQ0='' then
raise EScError.Create(seUnknownEllipticCurveId);
if OC000C0OQ0=OQOOQOQOQ0 then
Result:=O0O00C0OQ0
else
Result:=ECDSA_SHA2_TYPE_HEADER+O0O00C0OQ0;
end;
else
raise EScError.Create(seInvalidPublicKeyAlgorithm);
end;
end;
class function OOOQ0C0OQ0.OOO00C0OQ0(OQO00C0OQ0:OCOQQOQOQ0):string;
begin
case OQO00C0OQ0 of
O0OQQOQOQ0:
Result:=DSA_TYPE_HEADER;
OOOQQOQOQ0:
Result:=RSA_SHA256_TYPE_HEADER+','+RSA_SHA512_TYPE_HEADER+','+RSA_TYPE_HEADER;
OQOQQOQOQ0:
Result:=SECDSA_Sha2_Nistp521+','+SECDSA_Sha2_Nistp384+','+SECDSA_Sha2_Nistp256;
else
raise EScError.Create(seInvalidPublicKeyAlgorithm);
end;
end;
class function OOOQ0C0OQ0.OCO00C0OQ0(O0Q00C0OQ0:OCOQQOQOQ0;OOQ00C0OQ0:OCOOQOQOQ0=OQOOQOQOQ0):OC0OCOQOQ0;
var
OQQ00C0OQ0:integer;
begin
case O0Q00C0OQ0 of
O0OQQOQOQ0:
Result:=OCQ0COQOQ0;
OOOQQOQOQ0:
Result:=OCQ0COQOQ0;
OQOQQOQOQ0:begin
if OOQ00C0OQ0=OQOOQOQOQ0 then
Result:=OQQ0COQOQ0
else begin
OQQ00C0OQ0:=OQ00Q0Q0Q0[OOQ00C0OQ0].Size shl 3;
if OQQ00C0OQ0>384 then
Result:=OOC0COQOQ0
else
if OQQ00C0OQ0>256 then
Result:=OCC0COQOQ0
else
Result:=O0C0COQOQ0;
end;
end;
else
raise EScError.Create(seInvalidPublicKeyAlgorithm);
end;
end;
class function OOOQ0C0OQ0.OCQ00C0OQ0(const O0C00C0OQ0:string):OCOQQOQOQ0;
begin
if O0C00C0OQ0=DSA_TYPE_HEADER then
Result:=O0OQQOQOQ0
else
if(O0C00C0OQ0=RSA_TYPE_HEADER)or(O0C00C0OQ0=RSA_SHA256_TYPE_HEADER)or(O0C00C0OQ0=RSA_SHA512_TYPE_HEADER)then
Result:=OOOQQOQOQ0
else
if(O0C00C0OQ0=SCurve25519_Sha256)or(O0C00C0OQ0=ED25519_TYPE_HEADER)then
Result:=OQOQQOQOQ0
else
if Copy(O0C00C0OQ0,1,Length(ECDSA_TYPE_HEADER))=ECDSA_TYPE_HEADER then
Result:=OQOQQOQOQ0
else
raise EScError.Create(seInvalidPublicKeyAlgorithm);
end;
class function OOOQ0C0OQ0.OOC00C0OQ0(const OQC00C0OQ0:string):OC0OCOQOQ0;
begin
if(OQC00C0OQ0=RSA_SHA256_TYPE_HEADER)or(OQC00C0OQ0=SECDSA_Sha2_Nistp256)then
Result:=O0C0COQOQ0
else
if OQC00C0OQ0=SECDSA_Sha2_Nistp384 then
Result:=OCC0COQOQ0
else
if(OQC00C0OQ0=RSA_SHA512_TYPE_HEADER)or(OQC00C0OQ0=SECDSA_Sha2_Nistp521)then
Result:=OOC0COQOQ0
else
Result:=OCQ0COQOQ0;
end;
class function OOOQ0C0OQ0.OCC00C0OQ0(O00O0C0OQ0:OCOQQOQOQ0):string;
begin
case O00O0C0OQ0 of
O0OQQOQOQ0:
Result:='DSA';
OOOQQOQOQ0:
Result:='RSA';
OQOQQOQOQ0:
Result:='EC';
else
raise EScError.Create(seInvalidPublicKeyAlgorithm);
end;
end;
class function OOOQ0C0OQ0.OO0O0C0OQ0(const OQ0O0C0OQ0:string):OCOQQOQOQ0;
begin
if OQ0O0C0OQ0='DSA' then
Result:=O0OQQOQOQ0
else if OQ0O0C0OQ0='RSA' then
Result:=OOOQQOQOQ0
else if OQ0O0C0OQ0='EC' then
Result:=OQOQQOQOQ0
else
raise EScError.Create(seInvalidPublicKeyAlgorithm);
end;
class function OOOQ0C0OQ0.OC0O0C0OQ0(O0OO0C0OQ0:OC0OCOQOQ0):string;
begin
case O0OO0C0OQ0 of
OQQ0COQOQ0:
Result:=SHASH_None;
OCQ0COQOQ0:
Result:=SHASH_SHA1;
O0C0COQOQ0:
Result:=SHASH_SHA2_256;
OOC0COQOQ0:
Result:=SHASH_SHA2_512;
OQC0COQOQ0:
Result:=SHASH_SHA2_224;
OCC0COQOQ0:
Result:=SHASH_SHA2_384;
O00OCOQOQ0:
Result:=SHASH_MD5;
OO0OCOQOQ0:
Result:=SHASH_MD4;
OQ0OCOQOQ0:
Result:=SHASH_MD2;
else
raise EScError.Create(seInvalidHashAlgorithm);
end;
end;
class function OOOQ0C0OQ0.OOOO0C0OQ0(const OQOO0C0OQ0:string):OC0OCOQOQ0;
begin
if OQOO0C0OQ0=SHASH_None then
Result:=OQQ0COQOQ0
else if OQOO0C0OQ0=SHASH_SHA1 then
Result:=OCQ0COQOQ0
else if OQOO0C0OQ0=SHASH_SHA2_256 then
Result:=O0C0COQOQ0
else if OQOO0C0OQ0=SHASH_SHA2_512 then
Result:=OOC0COQOQ0
else if OQOO0C0OQ0=SHASH_SHA2_224 then
Result:=OQC0COQOQ0
else if OQOO0C0OQ0=SHASH_SHA2_384 then
Result:=OCC0COQOQ0
else if OQOO0C0OQ0=SHASH_MD5 then
Result:=O00OCOQOQ0
else if OQOO0C0OQ0=SHASH_MD4 then
Result:=OO0OCOQOQ0
else if OQOO0C0OQ0=SHASH_MD2 then
Result:=OQ0OCOQOQ0
else
raise EScError.Create(seInvalidHashAlgorithm);
end;
class function OOOQ0C0OQ0.OCOO0C0OQ0(const O0QO0C0OQ0:string):OQQOCOQOQ0;
begin
if O0QO0C0OQ0=Shmac_sha1 then
Result:=O0OOCOQOQ0
else
if O0QO0C0OQ0=Shmac_sha2_256 then
Result:=OOOOCOQOQ0
else
if O0QO0C0OQ0=Shmac_sha2_224 then
Result:=OCOOCOQOQ0
else
if O0QO0C0OQ0=Shmac_sha2_512 then
Result:=OQOOCOQOQ0
else
if O0QO0C0OQ0=Shmac_sha2_384 then
Result:=O0QOCOQOQ0
else
if O0QO0C0OQ0=Shmac_md5 then
Result:=OOQOCOQOQ0
else
raise EScError.Create(seInvalidHashAlgorithm);
end;
class function OOOQ0C0OQ0.OOQO0C0OQ0(OQQO0C0OQ0:OQQOCOQOQ0):string;
begin
case OQQO0C0OQ0 of
O0OOCOQOQ0:
Result:=Shmac_sha1;
OOOOCOQOQ0:
Result:=Shmac_sha2_256;
OCOOCOQOQ0:
Result:=Shmac_sha2_224;
OQOOCOQOQ0:
Result:=Shmac_sha2_512;
O0QOCOQOQ0:
Result:=Shmac_sha2_384;
OOQOCOQOQ0:
Result:=Shmac_md5;
else
raise EScError.Create(seInvalidHashAlgorithm);
end;
end;
class function OOOQ0C0OQ0.OCQO0C0OQ0(O0CO0C0OQ0:OCQOQOQOQ0):string;
begin
case O0CO0C0OQ0 of
O0QOQOQOQ0:
Result:=SNone;
OOQOQOQOQ0:
Result:=SZLib;
OQQOQOQOQ0:
Result:=SZLibOpenSSH;
else
raise EScError.Create(seInvalidCompressionAlgorithm);
end;
end;
class function OOOQ0C0OQ0.OOCO0C0OQ0(const OQCO0C0OQ0:string):OCQOQOQOQ0;
begin
if OQCO0C0OQ0=SNone then
Result:=O0QOQOQOQ0
else if OQCO0C0OQ0=SZLib then
Result:=OOQOQOQOQ0
else if OQCO0C0OQ0=SZLibOpenSSH then
Result:=OQQOQOQOQ0
else
raise EScError.Create(seInvalidCompressionAlgorithm);
end;
class function OOOQ0C0OQ0.OCCO0C0OQ0(O00QCC0OQ0:OC0QQOQOQ0):string;
begin
case O00QCC0OQ0 of
OCQOCOQOQ0:
Result:=SDiffieHellmanGroup1;
O0COCOQOQ0:
Result:=SDiffieHellmanGroup14;
OOCOCOQOQ0:
Result:=SDiffieHellmanExchSHA1;
OQCOCOQOQ0:
Result:=SDiffieHellmanExchSHA256;
OCCOCOQOQ0:
Result:=SECDH_Sha2_Nistp256;
O00QQOQOQ0:
Result:=SECDH_Sha2_Nistp384;
OO0QQOQOQ0:
Result:=SECDH_Sha2_Nistp521;
OQ0QQOQOQ0:
Result:=SCurve25519_Sha256;
else
raise EScError.Create(seInvalidKeyExchangeAlgorithm);
end;
end;
class function OOOQ0C0OQ0.OO0QCC0OQ0(const OQ0QCC0OQ0:string):OC0QQOQOQ0;
begin
if OQ0QCC0OQ0=SDiffieHellmanGroup1 then
Result:=OCQOCOQOQ0
else if OQ0QCC0OQ0=SDiffieHellmanGroup14 then
Result:=O0COCOQOQ0
else if OQ0QCC0OQ0=SDiffieHellmanExchSHA1 then
Result:=OOCOCOQOQ0
else if OQ0QCC0OQ0=SDiffieHellmanExchSHA256 then
Result:=OQCOCOQOQ0
else if OQ0QCC0OQ0=SECDH_Sha2_Nistp256 then
Result:=OCCOCOQOQ0
else if OQ0QCC0OQ0=SECDH_Sha2_Nistp384 then
Result:=O00QQOQOQ0
else if OQ0QCC0OQ0=SECDH_Sha2_Nistp521 then
Result:=OO0QQOQOQ0
else if OQ0QCC0OQ0=SCurve25519_Sha256 then
Result:=OQ0QQOQOQ0
else
raise EScError.Create(seInvalidKeyExchangeAlgorithm);
end;
class function OOOQ0C0OQ0.OC0QCC0OQ0(const O0OQCC0OQ0:string):OC0OCOQOQ0;
begin
if O0OQCC0OQ0='' then
Result:=OQQ0COQOQ0
else
if O0OQCC0OQ0=OID_SHA1 then
Result:=OCQ0COQOQ0
else
if O0OQCC0OQ0=OID_SHA256 then
Result:=O0C0COQOQ0
else
if O0OQCC0OQ0=OID_SHA384 then
Result:=OCC0COQOQ0
else
if O0OQCC0OQ0=OID_SHA512 then
Result:=OOC0COQOQ0
else
if O0OQCC0OQ0=OID_SHA224 then
Result:=OQC0COQOQ0
else
if O0OQCC0OQ0=OID_MD5 then
Result:=O00OCOQOQ0
else
if O0OQCC0OQ0=OID_MD4 then
Result:=OO0OCOQOQ0
else
if O0OQCC0OQ0=OID_MD2 then
Result:=OQ0OCOQOQ0
else
raise EScError.Create(seUnknownHashAlgorithm);
end;
class function OOOQ0C0OQ0.OOOQCC0OQ0(const OQOQCC0OQ0:OC0OCOQOQ0):string;
begin
case OQOQCC0OQ0 of
OCQ0COQOQ0:
Result:=OID_SHA1;
O0C0COQOQ0:
Result:=OID_SHA256;
OOC0COQOQ0:
Result:=OID_SHA512;
OQC0COQOQ0:
Result:=OID_SHA224;
OCC0COQOQ0:
Result:=OID_SHA384;
OQ0OCOQOQ0:
Result:=OID_MD2;
OO0OCOQOQ0:
Result:=OID_MD4;
O00OCOQOQ0:
Result:=OID_MD5;
else
raise EScError.Create(seUnknownHashAlgorithm);
end;
end;
class function OOOQ0C0OQ0.OCOQCC0OQ0(const O0QQCC0OQ0:string):O0CCQOQOQ0;
begin
if O0QQCC0OQ0='' then
Result:=O0QQQOQOQ0
else
if O0QQCC0OQ0=OID_RSA_ENCRYPTION then
Result:=OOQQQOQOQ0
else
if O0QQCC0OQ0=OID_RSA_PSS_ENCRYPTION then
Result:=OQQQQOQOQ0
else
if O0QQCC0OQ0=OID_SHA1_WITH_RSA_ENC then
Result:=OCQQQOQOQ0
else
if O0QQCC0OQ0=OID_SHA256_WITH_RSA_ENC then
Result:=O0CQQOQOQ0
else
if O0QQCC0OQ0=OID_SHA224_WITH_RSA_ENC then
Result:=OOCQQOQOQ0
else
if O0QQCC0OQ0=OID_SHA512_WITH_RSA_ENC then
Result:=OQCQQOQOQ0
else
if O0QQCC0OQ0=OID_SHA384_WITH_RSA_ENC then
Result:=OCCQQOQOQ0
else
if O0QQCC0OQ0=OID_MD5_WITH_RSA_ENC then
Result:=O00CQOQOQ0
else
if O0QQCC0OQ0=OID_MD4_WITH_RSA_ENC then
Result:=OO0CQOQOQ0
else
if O0QQCC0OQ0=OID_MD2_WITH_RSA_ENC then
Result:=OQ0CQOQOQ0
else
if O0QQCC0OQ0=OID_DSA_ENCRYPTION then
Result:=OC0CQOQOQ0
else
if O0QQCC0OQ0=OID_DSA_WITH_SHA1 then
Result:=O0OCQOQOQ0
else
if O0QQCC0OQ0=OID_DSA_WITH_SHA256 then
Result:=OOOCQOQOQ0
else
if O0QQCC0OQ0=OID_DSA_WITH_SHA224 then
Result:=OQOCQOQOQ0
else
if O0QQCC0OQ0=OID_ECDSA_WITH_SHA1 then
Result:=OCOCQOQOQ0
else
if O0QQCC0OQ0=OID_ECDSA_WITH_SHA224 then
Result:=O0QCQOQOQ0
else
if O0QQCC0OQ0=OID_ECDSA_WITH_SHA256 then
Result:=OOQCQOQOQ0
else
if O0QQCC0OQ0=OID_ECDSA_WITH_SHA384 then
Result:=OQQCQOQOQ0
else
if O0QQCC0OQ0=OID_ECDSA_WITH_SHA512 then
Result:=OCQCQOQOQ0
else
raise EScError.Create(seUnknownSignatureAlgorithm);
end;
class function OOOQ0C0OQ0.OOQQCC0OQ0(const OQQQCC0OQ0:O0CCQOQOQ0):string;
begin
case OQQQCC0OQ0 of
OOQQQOQOQ0:
Result:=OID_RSA_ENCRYPTION;
OQQQQOQOQ0:
Result:=OID_RSA_PSS_ENCRYPTION;
OCQQQOQOQ0:
Result:=OID_SHA1_WITH_RSA_ENC;
O0CQQOQOQ0:
Result:=OID_SHA256_WITH_RSA_ENC;
OOCQQOQOQ0:
Result:=OID_SHA224_WITH_RSA_ENC;
OQCQQOQOQ0:
Result:=OID_SHA512_WITH_RSA_ENC;
OCCQQOQOQ0:
Result:=OID_SHA384_WITH_RSA_ENC;
O00CQOQOQ0:
Result:=OID_MD5_WITH_RSA_ENC;
OO0CQOQOQ0:
Result:=OID_MD4_WITH_RSA_ENC;
OQ0CQOQOQ0:
Result:=OID_MD2_WITH_RSA_ENC;
OC0CQOQOQ0:
Result:=OID_DSA_ENCRYPTION;
O0OCQOQOQ0:
Result:=OID_DSA_WITH_SHA1;
OOOCQOQOQ0:
Result:=OID_DSA_WITH_SHA256;
OQOCQOQOQ0:
Result:=OID_DSA_WITH_SHA224;
else
raise EScError.Create(seUnknownSignatureAlgorithm);
end;
end;
class function OOOQ0C0OQ0.OCQQCC0OQ0(const O0CQCC0OQ0:O0CCQOQOQ0):OC0OCOQOQ0;
begin
case O0CQCC0OQ0 of
OOQQQOQOQ0:
Result:=OQQ0COQOQ0;
OQQQQOQOQ0:
Result:=OQQ0COQOQ0;
OCQQQOQOQ0:
Result:=OCQ0COQOQ0;
O0CQQOQOQ0:
Result:=O0C0COQOQ0;
OOCQQOQOQ0:
Result:=OQC0COQOQ0;
OQCQQOQOQ0:
Result:=OOC0COQOQ0;
OCCQQOQOQ0:
Result:=OCC0COQOQ0;
O00CQOQOQ0:
Result:=O00OCOQOQ0;
OO0CQOQOQ0:
Result:=OO0OCOQOQ0;
OQ0CQOQOQ0:
Result:=OQ0OCOQOQ0;
OC0CQOQOQ0:
Result:=OQQ0COQOQ0;
O0OCQOQOQ0:
Result:=OCQ0COQOQ0;
OOOCQOQOQ0:
Result:=O0C0COQOQ0;
OQOCQOQOQ0:
Result:=OQC0COQOQ0;
else
Result:=OQQ0COQOQ0;
end;
end;
class function OOOQ0C0OQ0.OOCQCC0OQ0(const OQCQCC0OQ0:string):OCCCCOQOQ0;
begin
if OQCQCC0OQ0=OID_AES256_CBC then
Result:=OCOCCOQOQ0
else
if OQCQCC0OQ0=OID_AES192_CBC then
Result:=OQOCCOQOQ0
else
if OQCQCC0OQ0=OID_AES128_CBC then
Result:=OOOCCOQOQ0
else
if OQCQCC0OQ0=OID_DES_EDE3_CBC then
Result:=OC0CCOQOQ0
else
raise EScError.Create(seCipherNotSupported);
end;
class function OOOQ0C0OQ0.OCCQCC0OQ0(const O00CCC0OQ0:OCCCCOQOQ0):string;
begin
case O00CCC0OQ0 of
OC0CCOQOQ0:
Result:=OID_DES_EDE3_CBC;
OOOCCOQOQ0:
Result:=OID_AES128_CBC;
OQOCCOQOQ0:
Result:=OID_AES192_CBC;
OCOCCOQOQ0:
Result:=OID_AES256_CBC;
else
raise EScError.Create(seCipherNotSupported);
end;
end;
end.
