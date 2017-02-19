
{$I Tds.inc}
unit TdsCertificateConstsUni;

interface

const
  // OID { 1.3.14.3.2.26 }
  SHA1_ASN_ID: array[0..14] of byte = (
    $30, $21, $30, $09, $06, $05, $2b, $0e, $03, $02, $1a, $05, $00, $04, $14);

  // OID { 2.16.840.1.101.3.4.2.1 }
  SHA256_ASN_ID: array[0..18] of byte = (
    $30, $31, $30, $0D, $06, $09, $60, $86, $48, $01, $65, $03, $04, $02, $01, $05, $00, $04, $20);

  // OID { 2.16.840.1.101.3.4.2.2 }
  SHA384_ASN_ID: array[0..18] of byte = (
    $30, $41, $30, $0D, $06, $09, $60, $86, $48, $01, $65, $03, $04, $02, $02, $05, $00, $04, $30);

  // OID { 2.16.840.1.101.3.4.2.3 }
  SHA512_ASN_ID: array[0..18] of byte = (
    $30, $51, $30, $0D, $06, $09, $60, $86, $48, $01, $65, $03, $04, $02, $03, $05, $00, $04, $40);

  // OID { 2.16.840.1.101.3.4.2.4 }
  SHA224_ASN_ID: array[0..18] of byte = (
    $30, $2D, $30, $0D, $06, $09, $60, $86, $48, $01, $65, $03, $04, $02, $04, $05, $00, $04, $1C);

  // OID { 1.2.840.113549.2.2 }
  MD2_ASN_ID: array[0..17] of byte = (
    $30, $20, $30, $0C, $06, $08, $2A, $86, $48, $86, $F7, $0D, $02, $02, $05, $00, $04, $10);

  // OID { 1.2.840.113549.2.4 }
  MD4_ASN_ID: array[0..17] of byte = (
    $30, $20, $30, $0C, $06, $08, $2A, $86, $48, $86, $F7, $0D, $02, $04, $05, $00, $04, $10);

  // OID { 1.2.840.113549.2.5 }
  MD5_ASN_ID: array[0..17] of byte = (
    $30, $20, $30, $0C, $06, $08, $2A, $86, $48, $86, $F7, $0D, $02, $05, $05, $00, $04, $10);

  OID_SHA1   = '1.3.14.3.2.26';
  OID_SHA256 = '2.16.840.1.101.3.4.2.1';
  OID_SHA384 = '2.16.840.1.101.3.4.2.2';
  OID_SHA512 = '2.16.840.1.101.3.4.2.3';
  OID_SHA224 = '2.16.840.1.101.3.4.2.4';
  OID_MD2    = '1.2.840.113549.2.2';
  OID_MD4    = '1.2.840.113549.2.4';
  OID_MD5    = '1.2.840.113549.2.5';

  OID_COMMON_NAME                = '2.5.4.3';
  OID_ORGANIZATIONAL_UNIT_NAME   = '2.5.4.11';
  OID_ORGANIZATION_NAME          = '2.5.4.10';
  OID_RSA_emailAddr              = '1.2.840.113549.1.9.1';

  OID_AES128_CBC                 = '2.16.840.1.101.3.4.1.2';
  OID_AES192_CBC                 = '2.16.840.1.101.3.4.1.22';
  OID_AES256_CBC                 = '2.16.840.1.101.3.4.1.42';
  OID_DES_EDE3_CBC               = '1.2.840.113549.3.7';

  OID_DSA_ENCRYPTION             = '1.2.840.10040.4.1';
  OID_DSA_WITH_SHA1              = '1.2.840.10040.4.3';
  OID_DSA_WITH_SHA224            = '2.16.840.1.101.3.4.3.1';
  OID_DSA_WITH_SHA256            = '2.16.840.1.101.3.4.3.2';

  OID_RSA_PKCS1                  = '1.2.840.113549.1.1';
  OID_RSA_ENCRYPTION             = '1.2.840.113549.1.1.1';
  OID_MD2_WITH_RSA_ENCRYPTION    = '1.2.840.113549.1.1.2';
  OID_MD4_WITH_RSA_ENCRYPTION    = '1.2.840.113549.1.1.3';
  OID_MD5_WITH_RSA_ENCRYPTION    = '1.2.840.113549.1.1.4';
  OID_SHA1_WITH_RSA_ENCRYPTION   = '1.2.840.113549.1.1.5';

  OID_RSA_PSS_ENCRYPTION         = '1.2.840.113549.1.1.10';
  OID_SHA256_WITH_RSA_ENCRYPTION = '1.2.840.113549.1.1.11';
  OID_SHA384_WITH_RSA_ENCRYPTION = '1.2.840.113549.1.1.12';
  OID_SHA512_WITH_RSA_ENCRYPTION = '1.2.840.113549.1.1.13';
  OID_SHA224_WITH_RSA_ENCRYPTION = '1.2.840.113549.1.1.14';

  OID_RSA_PKCS5                  = '1.2.840.113549.1.5';
  OID_pBKDF2                     = '1.2.840.113549.1.5.12';
  OID_PKCS5_PBES2                = '1.2.840.113549.1.5.13';

  OID_RSA_MGF1                   = '1.2.840.113549.1.1.8';

  OID_SUBJECT_DIRECTORY_ATTRIBUTES = '2.5.29.9';
  OID_BASIC_CONSTRAINTS          = '2.5.29.10';
  OID_SUBJECT_KEY_IDENTIFIER     = '2.5.29.14';
  OID_KEY_USAGE                  = '2.5.29.15';
  OID_SUBJECT_ALTERNATIVE_NAME   = '2.5.29.17';
  OID_ISSUER_ALTERNATIVE_NAME    = '2.5.29.18';
  OID_BASIC_CONSTRAINTS2         = '2.5.29.19';
  OID_CERTIFICATE_POLICIES       = '2.5.29.32';
  OID_CERTIFICATE_ANY_POLICY     = '2.5.29.32.0';
  OID_POLICY_MAPPINGS            = '2.5.29.33';
  OID_AUTHORITY_KEY_IDENTIFIER   = '2.5.29.35';
  OID_AUTHORITY_KEY_IDENTIFIER2  = '2.5.29.1';
  OID_ENHANCED_KEY_USAGE         = '2.5.29.37';

  RSA_TYPE_HEADER       = 'ssh-rsa';
  DSA_TYPE_HEADER       = 'ssh-dss';
  PKCS1_RSA_PRIV_HEADER = '-----BEGIN RSA PRIVATE KEY-----';
  PKCS1_RSA_PRIV_FOOTER = '-----END RSA PRIVATE KEY-----';
  PKCS1_DSA_PRIV_HEADER = '-----BEGIN DSA PRIVATE KEY-----';
  PKCS1_DSA_PRIV_FOOTER = '-----END DSA PRIVATE KEY-----';
  PKCS1_PUB_HEADER      = '-----BEGIN PUBLIC KEY-----';
  PKCS1_PUB_FOOTER      = '-----END PUBLIC KEY-----';
  PKCS1_RSA_PUB_HEADER  = '-----BEGIN RSA PUBLIC KEY-----';
  PKCS1_RSA_PUB_FOOTER  = '-----END RSA PUBLIC KEY-----';
  PKCS1_DSA_PUB_HEADER  = '-----BEGIN DSA PUBLIC KEY-----';
  PKCS1_DSA_PUB_FOOTER  = '-----END DSA PUBLIC KEY-----';
  PKCS8_HEADER          = '-----BEGIN PRIVATE KEY-----';
  PKCS8_FOOTER          = '-----END PRIVATE KEY-----';
  PKCS8_ENC_HEADER      = '-----BEGIN ENCRYPTED PRIVATE KEY-----';
  PKCS8_ENC_FOOTER      = '-----END ENCRYPTED PRIVATE KEY-----';
  IETF_PRIV_HEADER      = '---- BEGIN SSH2 ENCRYPTED PRIVATE KEY ----';
  IETF_PRIV_FOOTER      = '---- END SSH2 ENCRYPTED PRIVATE KEY ----';
  IETF_PUB_HEADER       = '---- BEGIN SSH2 PUBLIC KEY ----';
  IETF_PUB_FOOTER       = '---- END SSH2 PUBLIC KEY ----';
  CERT_HEADER           = '-----BEGIN CERTIFICATE-----';
  CERT_FOOTER           = '-----END CERTIFICATE-----';

  RSA_PRIVATE_KEY_PKCS1_DESC = 'SEQ {"Vers" INT, "PubMod" INT, "PubExp" INT, "D" INT, "P" INT, "Q" INT, "DP" INT, "DQ" INT, "U" INT}';
  RSA_PUBLIC_KEY_PKCS1_DESC = 'SEQ {"PubMod" INT, "PubExp" INT}';
  DSA_PRIVATE_KEY_PKCS1_DESC = 'SEQ {"Vers" INT, "P" INT, "Q" INT, "G" INT, "Y" INT, "X" INT}';
  DSA_PUBLIC_KEY_PKCS1_DESC = 'SEQ {"P" INT, "Q" INT, "G" INT, "Y" INT}';

  RSA_PRIVATE_KEY_OPENSSL_DESC =
    'SEQ{' +
      'SEQ {OID(' + OID_RSA_ENCRYPTION + '), NULL},' +
      'OCTSTR {' + RSA_PRIVATE_KEY_PKCS1_DESC + '}' +
    '}';

  DSA_PRIVATE_KEY_OPENSSL_DESC =
    'SEQ{' +
      'SEQ {OID(' + OID_DSA_ENCRYPTION + '), SEQ{"P" INT, "Q" INT, "G" INT}},' +
      'OCTSTR {"X" INT}'+
    '}';

  RSA_PUBLIC_KEY_OPENSSL_DESC =
    'SEQ{' +
      'SEQ {OID(' + OID_RSA_ENCRYPTION + '), NULL},' +
      'OCTSTR {SEQ{"Vers" INT, "PubMod" INT, "PubExp" INT}}' +
    '}';

  DSA_PUBLIC_KEY_OPENSSL_DESC =
    'SEQ{' +
      'SEQ {OID(' + OID_DSA_ENCRYPTION + '), SEQ{"P" INT, "Q" INT, "G" INT}}' +
    '}';

  RSA_PRIVATE_KEY_PKCS8_DESC =
    'SEQ{' +
      '"Vers1" INT,' +
      'SEQ {OID(' + OID_RSA_ENCRYPTION + '), NULL},' +
      'OCTSTR {' + RSA_PRIVATE_KEY_PKCS1_DESC + '}' +
    '}';

  DSA_PRIVATE_KEY_PKCS8_DESC =
    'SEQ{' +
      '"Vers" INT,' +
      'SEQ {OID(' + OID_DSA_ENCRYPTION + '), SEQ{"P" INT, "Q" INT, "G" INT}},' +
      'OCTSTR {"X" INT}'+
    '}';

  PRIVATE_KEY_PKCS8ENC_DESC =
    'SEQ{' +
      '"EncInfo" SEQ{' +
        'OID(' + OID_PKCS5_PBES2 + '),'+
        '"Pass" SEQ{' +
          'SEQ {OID(' + OID_pBKDF2 + '), SEQ{"Salt" OCTSTR, "Iters" INT}},' +
          'SEQ {"Algo" OID, "IV" OCTSTR}' +
        '}' +
      '},' +
      '"PKCS8Data" OCTSTR' +
    '}';

  ALGORITHM_IDENTIFIER_DESC = 'SEQ {"Algorithm" OID, "Parameters" OPTIONAL ANY}';

  ATTRIBUTE_DESC = 'SEQ {"Type" OID, "Values" SET[] {"Value" ANY}}';

  ATTRIBUTES_DESC = 'SET[] {' + ATTRIBUTE_DESC + '}';

  ATTR_AND_VALUE_DESC = '"AttrType" OID, "AttrValue" ANY';

  RDN_FORMAT = 'SET[] {"Attr" SEQ {' + ATTR_AND_VALUE_DESC + '}}';

  DISTINGUISHED_NAME_FORMAT = 'SEQ[] {"Attrs" ' + RDN_FORMAT + '}';

  CERTIFICATE_DESC =
    'SEQ{' +
      '"TBSCertificate" SEQ{' +
        '"Version" OPTIONAL [0] INT,' +
        '"SerialNumber" INT,' +
        '"Signature" ' + ALGORITHM_IDENTIFIER_DESC + ',' +  // OID_MD2_WITH_RSA_ENCRYPTION, OID_MD5_WITH_RSA_ENCRYPTION, OID_SHA1_WITH_RSA_ENCRYPTION, OID_DSA_WITH_SHA1
        '"Issuer" ' + DISTINGUISHED_NAME_FORMAT + ',' +
        '"Validity" SEQ {"NotBefore" CHOICE{UTCTIME, GENTIME}, "NotAfter" CHOICE{UTCTIME, GENTIME}},' +
        '"Subject" ' + DISTINGUISHED_NAME_FORMAT + ',' +
        '"SubjectPublicKeyInfo" SEQ {"Algorithm" ' + ALGORITHM_IDENTIFIER_DESC + ', "SubjectPublicKey" BIT},' +
        '"IssuerUniqueID" OPTIONAL [1] IMPLICIT BIT,' +
        '"SubjectUniqueID" OPTIONAL [2] IMPLICIT BIT,' +
        '"Extensions" OPTIONAL [3] SEQ[] {SEQ {"ExtnID" OID, "Critical" OPTIONAL BOOL, "ExtnValue" OCTSTR}}' +
      '},' +
      '"SignatureAlgorithm" ' + ALGORITHM_IDENTIFIER_DESC + ',' +
      '"SignatureValue" BIT' +
    '}';

  GENERAL_NAME_DESC =
    'CHOICE {' +
      '"OtherName" [0] IMPLICIT SEQ {"TypeId" OID, "Value" [0] ANY},' +
      '"Rfc822Name" [1] IMPLICIT IA5STR,' +
      '"DNSName" [2] IMPLICIT IA5STR,' +
      '"X400Address" [3] IMPLICIT SEQ {ANY},' +
      '"DirectoryName" [4] ' + DISTINGUISHED_NAME_FORMAT + ',' +
      '"EdiPartyName" [5] IMPLICIT SEQ {"NameAssigner" OPTIONAL [0] ANY, "PartyName" [1] ANY},' +
      '"UniformResourceIdentifier" [6] IMPLICIT IA5STR,' +
      '"IPAddress" [7] IMPLICIT OCTSTR,' +
      '"RegisteredID" [8] IMPLICIT OID' +
    '}';

  BASIC_CONSTRAINTS_EXTENSION_DESC = '"Info" SEQ {"SubjectType" OPTIONAL BIT, "Len" OPTIONAL INT}';

  BASIC_CONSTRAINTS2_EXTENSION_DESC = '"Info" SEQ {"CA" OPTIONAL BOOL, "Len" OPTIONAL INT}';

  KEY_USAGE_EXTENSION_DESC = '"Data" BIT';

  ENHANCED_KEY_USAGE_EXTENSION_DESC = '"Usage" SEQ[] {"ID" OID}';

  SUBJECT_KEY_ID_EXTENSION_DESC = '"Data" OCTSTR';

  AUTHORITY_KEY_ID_EXTENSION_DESC =
    'SEQ {' +
      '"KeyID" OPTIONAL [0] IMPLICIT OCTSTR,' +
      '"Issuer" OPTIONAL [1] IMPLICIT SEQ[] {"Name" ' + GENERAL_NAME_DESC + '},' +
      '"SerialNumber" OPTIONAL [2] IMPLICIT INT' +
    '}';

  AUTHORITY_KEY_ID_EXTENSION_DESC2 =
    'SEQ {' +
      '"KeyID" OPTIONAL [0] IMPLICIT OCTSTR,' +
      '"Issuer" OPTIONAL [1] IMPLICIT SEQ[] {"DirectoryName" ' + DISTINGUISHED_NAME_FORMAT + '},' +
      '"SerialNumber" OPTIONAL [2] IMPLICIT INT' +
    '}';

  CERTIFICATE_POLICIES_EXTENSION_DESC =
    '"Policies" SEQ[] { SEQ{' +
      '"Identifier" OID,' +
      '"Qualifiers" OPTIONAL SEQ[] {SEQ {"QualifierId" OID, "Qualifier" ANY}}' +
    '}}';

  POLICY_MAPPINGS_EXTENSION_DESC =
    '"PolicyMappings" SEQ[] { SEQ{' +
      '"IssuerDomainPolicy" OID,' +
      '"SubjectDomainPolicy" OID' +
    '}}';

  ALTERNATIVE_NAME_EXTENSION_DESC =
    '"GeneralNames" SEQ[] {"Name" ' + GENERAL_NAME_DESC + '}';

  SUBJECT_DIRECTORY_ATTRIBUTES_EXTENSION_DESC = '"Attributes" ' + ATTRIBUTES_DESC;

  PKCS1_MGF_ALGORITHM_DESC = 'SEQ {"Algorithm" OID, "Parameters" OPTIONAL ' + ALGORITHM_IDENTIFIER_DESC + '}';

  RSAES_OAEP_PARAMS_DESC =
    'SEQ {"HashAlgorithm" OPTIONAL [0] ' + ALGORITHM_IDENTIFIER_DESC + ',' +
      '"MaskGenAlgorithm" OPTIONAL [1] ' + PKCS1_MGF_ALGORITHM_DESC + ',' +
      '"PSourceAlgorithm" OPTIONAL [2] ANY' +
    '}';

  RSASSA_PSS_PARAMS_DESC =
    'SEQ {"HashAlgorithm" OPTIONAL [0] ' + ALGORITHM_IDENTIFIER_DESC + ',' +
      '"MaskGenAlgorithm" OPTIONAL [1] ' + PKCS1_MGF_ALGORITHM_DESC + ',' +
      '"SaltLength" OPTIONAL [2] INT,' +
      '"TrailerField" OPTIONAL [3] INT' +
    '}';

  /// PEM encryption info
  PEM_PROC_TYPE_LINE = 'Proc-Type: 4,ENCRYPTED';
  PEM_INFO_LINE      = 'DEK-Info: ';
  PEM_3DESCBC_ALG    = 'DES-EDE3-CBC';
  PEM_AES128CBC_ALG  = 'AES-128-CBC';
  PEM_AES192CBC_ALG  = 'AES-192-CBC';
  PEM_AES256CBC_ALG  = 'AES-256-CBC';
  PEM_AES128CTR_ALG  = 'AES-128-CTR';
  PEM_AES192CTR_ALG  = 'AES-192-CTR';
  PEM_AES256CTR_ALG  = 'AES-256-CTR';
  COMMENT_LINE       = 'Comment:';

  // IETF info
  IETF_RSA       = 'if-modn{sign{rsa-pkcs1-sha1},encrypt{rsa-pkcs1v2-oaep}}';
  IETF_DSA       = 'dl-modp{sign{dsa-nist-sha1},dh{plain}}';
  IETF_MAGIC_VAL = $3f6ff9eb;

implementation

end.

