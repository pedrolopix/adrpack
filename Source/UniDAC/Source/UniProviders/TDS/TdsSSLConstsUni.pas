
//////////////////////////////////////////////////
//  SecureBridge Components
//  Copyright © 2007-2020 Devart. All right reserved.
//////////////////////////////////////////////////

{$I Tds.inc}
unit TdsSSLConstsUni;

interface

const
{$IFDEF MSWINDOWS}
  SLLineSeparator = #$D#$A;
{$ELSE}
  SLLineSeparator = #$A;
{$ENDIF}
  DALineSeparator = #$D; // !!! for _TrialImpl
  CRLF = #13#10;
  CR = 13;
  LF = 10;

  LOCAL_HOST = 'localhost';
  DEFAULT_TIMEOUT = 15;
  FTP_DEFAULT_PORT = 21;
  SSH_DEFAULT_PORT = 22;
  DEFAULT_SOCKET_BUFFER_SIZE = 32 * 1024; // 32Kb

{$IFNDEF LITE}
resourcestring
{$ELSE}
const
{$ENDIF}

/// Common Algorithms
  SHASH_None     = 'NONE';
  SHASH_SHA1     = 'SHA1';
  SHASH_SHA2_256 = 'SHA256';
  SHASH_SHA2_512 = 'SHA512';
  SHASH_SHA2_224 = 'SHA224';
  SHASH_SHA2_384 = 'SHA384';
  SHASH_MD5      = 'MD5';
  SHASH_MD4      = 'MD4';
  SHASH_MD2      = 'MD2';

  Shmac_md2      = 'hmac-md2';
  Shmac_md4      = 'hmac-md4';
  Shmac_md5      = 'hmac-md5';
  Shmac_sha1     = 'hmac-sha1';
  Shmac_sha2_256 = 'hmac-sha2-256';
  Shmac_sha2_224 = 'hmac-sha2-224';
  Shmac_sha2_512 = 'hmac-sha2-512';
  Shmac_sha2_384 = 'hmac-sha2-384';
  SNone          = 'none';
  SZLib          = 'zlib';
  SZLibOpenSSH   = 'zlib@openssh.com';
  STripleDES_cbc = '3des-cbc';
  SBlowfish_cbc  = 'blowfish-cbc';
  SAES128_cbc    = 'aes128-cbc';
  SAES192_cbc    = 'aes192-cbc';
  SAES256_cbc    = 'aes256-cbc';
  SCast128_cbc   = 'cast128-cbc';
  STripleDES_ctr = '3des-ctr';
  SBlowfish_ctr  = 'blowfish-ctr';
  SAES128_ctr    = 'aes128-ctr';
  SAES192_ctr    = 'aes192-ctr';
  SAES256_ctr    = 'aes256-ctr';
  SCast128_ctr   = 'cast128-ctr';
  SAES128_gcm    = 'aes128-gcm';
  SAES192_gcm    = 'aes192-gcm';
  SAES256_gcm    = 'aes256-gcm';

/// Common Errors
  SUnknown                       = 'Unknown';
  SInternalError                 = 'Internal Error';
  SInvalidInputArgs              = 'Invalid input arguments';
  SInvalidInputArg               = 'Invalid input argument: %s';
  SNotOverriddenMethod           = 'Method must be overridden in the inherited class';
  SInvalidObjectClass            = 'Invalid object class: %s expected instead of %s';
  SListIndexError                = 'List index out of bounds (%d)';
  SAssignError                   = 'Cannot assign a %s to a %s';
  SNotInitialized                = '%s is not initialized. Set Key first';
  SInvalidIV                     = 'Invalid Initialization Vector';
  SInvalidKeySize                = 'Length from Encryption key is invalid.'#13#10'Keysize for %s must be %d-%d bytes';
  SGCMModeMustBeUsed             = 'GCM mode must be used';
  SGCMCannotBeUsed               = 'GCM supports only symmetric block ciphers whose block size is 128 bits';
  SInvalidEncData                = 'Encrypted data is corrupt';
  SCannotCreateEvent             = 'Cannot create event:'#13#10'%s.'#13#10'Error Code: %d';
  SNoTimers                      = 'Not enough timers available';
  SWaitError                     = 'Wait error';
  SGetLastError                  = {$IFDEF MSWINDOWS}'WSAGetLastError return %d($%X)'{$ELSE}'Error code = %d($%X)'{$ENDIF};
  SSocketErr                     = 'Socket error';
  SSocketErrWithErr              = 'Socket error. '#13#10+{$IFDEF MSWINDOWS}'WSAGetLastError return %d($%X)'{$ELSE}'Error code = %d($%X)'{$ENDIF};
  SInvalidCipherAlgorithm        = 'Invalid cipher algorithm';
  SInvalidHashAlgorithm          = 'Invalid hash algorithm';
  SInvalidCompressionAlgorithm   = 'Invalid compression algorithm';
  SInvalidPublicKeyAlgorithm     = 'Invalid public key algorithm';
  SInvalidKeyExchangeAlgorithm   = 'Invalid signature algorithm';
  SInvalidSignatureAlgorithm     = 'Invalid key exchange algorithm';
  SUnknownHashAlgorithm          = 'Unknown hash algorithm';
  SUnknownSignatureAlgorithm     = 'Unknown signature algorithm';
  SClientOpened                  = 'Changing an option is not allowed when the client is open';
  SServerOpened                  = 'Changing an option is not allowed when the server is open';
  SClientClosed                  = 'Changing an option is not allowed when the client is closed';
  SCompressionNotSupported       = 'Compression is not supported by server';
  SCompressorNotAssigned         = 'Compressor is not assigned';
  SAcceptTimedOut                = 'Error on accepting of incoming connection attempt: Accept timed out';
  SConnectionNotSecure           = 'Connection is not secure';
  SSourceConnectionNotSecure     = 'Source connection is not secure';
  SAsyncEventProcessorNotStarted = 'Async event processor must be started';

/// SSH Protocol
  S_Devart15                  = 'SSH-1.5-Devart-1.0';
  S_Devart20                  = 'SSH-2.0-Devart-8.0';

  Stcpip_forward              = 'tcpip-forward';
  Sdirect_tcpip               = 'direct-tcpip';
  Sforwarded_tcpip            = 'forwarded-tcpip';
  Scancel_tcpip_forward       = 'cancel-tcpip-forward';
  Ssession                    = 'session';

  SDiffieHellmanGroup1        = 'diffie-hellman-group1-sha1';
  SDiffieHellmanGroup14       = 'diffie-hellman-group14-sha1';
  SDiffieHellmanExchSHA1      = 'diffie-hellman-group-exchange-sha1';
  SDiffieHellmanExchSHA256    = 'diffie-hellman-group-exchange-sha256';

  RSA_TYPE_HEADER             = 'ssh-rsa';
  RSA_SHA256_TYPE_HEADER      = 'rsa-sha2-256';
  RSA_SHA512_TYPE_HEADER      = 'rsa-sha2-512';
  DSA_TYPE_HEADER             = 'ssh-dss';
  ECDSA_TYPE_HEADER           = 'ecdsa';
  ECDSA_SHA2_TYPE_HEADER      = 'ecdsa-sha2-';
  ED25519_TYPE_HEADER         = 'ssh-ed25519';

  SSH_NIST_p192               = 'nistp192';
  SSH_NIST_p224               = 'nistp224';
  SSH_NIST_p256               = 'nistp256';
  SSH_NIST_p384               = 'nistp384';
  SSH_NIST_p521               = 'nistp521';
  SSH_NIST_k163               = 'nistk163';
  SSH_NIST_k233               = 'nistk233';
  SSH_NIST_b233               = 'nistb233';
  SSH_NIST_k283               = 'nistk283';
  SSH_NIST_k409               = 'nistk409';
  SSH_NIST_b409               = 'nistb409';
  SSH_NIST_t571               = 'nistt571';

  SECDSA_Sha2_Nistp256        = 'ecdsa-sha2-nistp256';
  SECDSA_Sha2_Nistp384        = 'ecdsa-sha2-nistp384';
  SECDSA_Sha2_Nistp521        = 'ecdsa-sha2-nistp521';

  SECDH_Sha2_Nistp256         = 'ecdh-sha2-nistp256';
  SECDH_Sha2_Nistp384         = 'ecdh-sha2-nistp384';
  SECDH_Sha2_Nistp521         = 'ecdh-sha2-nistp521';
  SECDH_Sha2_Nistk163         = 'ecdh-sha2-1.3.132.0.1';
  SECDH_Sha2_Nistp192         = 'ecdh-sha2-1.2.840.10045.3.1.1';
  SECDH_Sha2_Nistp224         = 'ecdh-sha2-1.3.132.0.33';
  SECDH_Sha2_Nistk233         = 'ecdh-sha2-1.3.132.0.26';
  SECDH_Sha2_Nistb233         = 'ecdh-sha2-1.3.132.0.27';
  SECDH_Sha2_Nistk283         = 'ecdh-sha2-1.3.132.0.16';
  SECDH_Sha2_Nistk409         = 'ecdh-sha2-1.3.132.0.36';
  SECDH_Sha2_Nistb409         = 'ecdh-sha2-1.3.132.0.37';
  SECDH_Sha2_Nistt571         = 'ecdh-sha2-1.3.132.0.38';

  SCurve25519_Sha256          = 'curve25519-sha256';

  Spublickey                  = 'publickey';
  Spassword                   = 'password';
  Sssh_connection             = 'ssh-connection';
  Sssh_userauth               = 'ssh-userauth';
  Skeyboard_interactive       = 'keyboard-interactive';
  Sssh_authentication         = 'SSH authentication';
  SPassword_authentication    = 'Password authentication';
  SPasswordPrompt             = 'Password: ';
  SKeepalive                  = 'keepalive@';
  SKeepaliveCom               = 'keepalive@com';
  SSimplePuttyTartarus        = 'simple@putty.projects.tartarus.org';

/// SSH
  SMsgAcceptServerKey         = 'Hostkey not found in storage. Do you want to accept a key received from server?';
  SConnectionNotDefined       = 'Connection is not defined';
  SChannelNotDefined          = 'SSH channel is not defined';
  SConnectionTimeout          = 'Connection timeout expired';
  SCannotSendData             = 'Cannot send data to server';
  SCannotSendClientData       = 'Cannot send data to client';
  SCannotListenPF             = 'Cannot listen forwarded port';
  SHostKeysNotFound           = 'Host keys not found';
  SHostKeyNotVerifed          = 'Host key not verified';
  SUnexpectedEOP              = 'Unexpected end of data packet';

  SChannelFailedAdministrativelyProhibited = 'Opening channel is administratively prohibited';
  SChannelFailedConnectionFailed           = 'Opening channel failed - connection failed';
  SChannelFailedUnknownChannelType         = 'Opening channel failed - unknown channel type';
  SChannelFailed              = 'Opening channel failed; packet type = %d';
  SChannelError               = 'Opening channel failed with error code %d';
  SAuthenticationFailed       = 'Authentication failed ';
  SNoPacketReceived           = 'Cannot authenticate - no packet received';
  STimeoutSession             = 'Timeout expired, session has not responded';
  SInvalidServerVersion       = 'Format of server version is invalid (%s)';
  SNotCompatibleServerVersion = 'The protocol version of server is not compatible for SSH%d';
  SInvalidPacketSize          = 'Packet size %d is invalid';
  SInvalidPaddingSize         = 'Padding length %d is invalid';
  SEmptyUsername              = 'User name is not set';
  SClientNotDefined           = 'Client not defined';
  SOpenChannelError           = 'Open Channel Error';
  SBadKeyAlgorithm            = 'Algorithm of key %s is not %s';
  SNotDirectChannel           = 'Direct mode must be set';
  SPrivateKeyNotFound         = 'Private key not found';
  SNotEnoughData              = 'There is no enough data to read';
  SUnsupportedSessionType     = 'Unsupported session type: %s';
  SUnsupportedRequestType     = 'Unsupported request type: %s';
  SServerNotSupportShell      = 'SSH server does not support shell';
  SChannelNotConnected        = 'SSH channel not connected';
  SClientE_OutOfRange         = 'Client kex "e" is out of range';
  SServerF_OutOfRange         = 'Server kex "f" is out of range';
  SRemoteAndDirectSet         = 'Remote must be False when Direct is set';
  SDynamicAndDirectSet        = 'Dynamic must be False when Direct is set';
  SRemoteAndDynamicSet        = 'Remote must be False when Dynamic is set';

/// SFTP
  SUnknownReplyExtensionType  = 'Unknown reply extension packet type';
  SUnknownFileType            = 'Unknown file type';
  SUnknownTextHintValue       = 'Unknown text-hint value';
  SUnsupportedAttribute       = 'Unsupported attribute';
  SUnsupportedBlockMode       = 'Unsupported block mode';
  SUnsupportedExtensionName   = 'Unsupported extension name';
  SUnsupportedFileAttrData    = 'Unsupported file attributes data';
  SServerNotSupportSFTP       = 'SSH server does not support SFTP protocol';
  SUnsupportedSFTPOperation   = 'Current SFTP version does not support this operation';
  SUnknownSFTPClientVersion   = 'Unknown SFTP client version';
  SUnknownSFTPServerVersion   = 'Unknown SFTP server version';
  SSFTPClientActive           = 'Cannot perform initialization on an active SFTP client';
  SInvalidFileHandle          = 'Invalid file handle';
  SStreamReadError            = 'Stream read error';
  SSFTPServerError            = 'SFTP server error occurred: %s';
  SPathNotAllowed             = 'Path is not allowed';
  SImpersonationLogonUserFail = 'Impersonation logon user fail: %s';
  SImpersonateUserFail        = 'Impersonate user fail: %s';
  SSFTPInitializationFail     = 'SFTP Initialization fail: %s';
  SOperationNotAllowedWhenNonBlocking = 'The operation is not allowed when NonBlocking is True';

/// SSH & SSL
  SVerifyKeyExAlgFailed       = 'The negotiation of key exchange algorithm is failed';
  SVerifyHostKeyFailed        = 'The negotiation of host key algorithm is failed';
  SVerifyEncAlgFailed         = 'The negotiation of encryption algorithm is failed';
  SVerifyMacAlgFailed         = 'The negotiation of mac algorithm is failed';
  SVerifyCompressAlgFailed    = 'The negotiation of compression algorithm is failed';
  SUnexpectedPacketType       = 'Protocol error: unexpected packet type';
  SUnknownMessageType         = 'Protocol error: unknown message type';
  SUnexpectedPacket           = 'Protocol error: unexpected packet';
  SInvalidMessage             = 'Protocol error: message is invalid';
  SInvalidMessageLength       = 'Protocol error: message length is invalid';
  SCorruptMessage             = 'Protocol error: message is corrupt';
  SSocketClosed               = 'Socket closed. Cannot receive data';
  SConnectionClosed           = 'Connection was closed by the other side with message: '#13#10'%s';
  SWrongHostname              = 'Wrong host name';
  SWrongPort                  = 'Wrong port number';
  SHashVerificationNotCorrespond = 'The computed hash verification does not correspond to the recieved';

/// SSL
  SCannotWriteSocketData      = 'Cannot write data to socket';
  SSocketNotConnected         = 'Socket not connected';
  SInvalidEllipticCurveName   = 'Invalid Elliptic Curve name';
  SUnknownProtocolVersion     = 'Unknown protocol version';
  SIllegalRandomParameter     = 'Illegal random parameter was received in the ServerHello message';
  SIllegalSessionIDParameter  = 'Illegal session ID parameter was received in the ServerHello message';
  SIllegalKeyShareParameters  = 'Illegal Key Share parameters were received in the ServerHello message';
  SErrorServerKeyExchangeNonExportable = 'The ServerKeyExchange message should not be sent for non-exportable ciphers';
  SErrorServerKeyExchangePublicKey = 'The server public key from the ServerKeyExchange message is of non-exportable length';
  SPeerCertificateNotReceived = 'The peer certificate for authentication was not received from the other side';
  SServerCertificateNotReceived = 'The server certificate for authentication was not received from server';
  SECurveDomainTypeNotSupported = 'Elliptic Curve domain type is not supported';
  SErrorHandshakeProcedure    = 'The handshake procedure was not completed successfully before application data was received';
  SErrorPublicKeyLength       = 'The pulic key length should be at least 1024 bits';
  SErrorDiffieHelmanKeyLength = 'The Diffie-Helman key length should be at least 1024 bits';
  SFailureAlert               = 'The other side has sent a failure alert: [%d]';
  SNotAgreeOnProtocol         = 'The client and server could not agree on the protocol version to use';
  SNormalConnectionIsNotSupported = 'Only changing from a normal connection to a secure connection is supported';
  SServerCertificateEmpty     = 'The certificate cannot be set to a null reference when creating a server socket';
  SCertificateMustBePrivate   = 'If a certificate is specified, it must have a private key';
  SSsl3PsepdoRandomError      = 'The SSL3 pseudo random function can only output 416 bytes';
  SInvalidOperation           = 'Invalid operation';
  SWrongExtensionData         = 'Wrong extension data';
  SInvalidRenegotiationInfo   = 'Invalid renegotiation info';
  SRenegotiationDenied        = 'Renegotiation is denied';
  SUnknownExtensionClass      = 'Unknown extension class type: %s';
  SUnsupportedExtension       = 'Unsupported extension: %s';
  SReceivedExtensionDuplicated = 'Received extension is duplicated: %s';
  SDataSentAfterShutdown      = 'Invalid SSL server behaviour - data was sent after the shutdown alert';
  SSessionTicketDenied        = 'Session Ticket extension is denied';
  SSourceSessionTicketAbsent  = 'Source client does not have Session ticket';
  SExtensionClassDuplicated   = 'Extension class is duplicated: %s';
  SCertificateNotCorrespondToCertificateRequest = 'The certificate does not correspond to the received Certificate Request';
  SCertificateNotCorrespondToRequiredSignatureAlgorithms = 'The certificate does not correspond to the required signature algorithms';
  SInvalidSignatureSchemeAlgorithm = 'Invalid Signature Scheme algorithm';
  SCookiesInInitialClientHello = 'Client must not use cookies in its initial ClientHello';

/// ScBridge
  SCryptoAPIStorageNotSupportUsers = 'TScCryptoAPIStorage does not support the Users list';
  SCryptoAPIStorageNotSupportCRLs = 'TScCryptoAPIStorage does not support the CRLs list';
  SObjNotReady                = '%s is not ready';
  SKeyNotReady                = 'Key is not ready';
  SBrokenKey                  = 'Key is broken';
  SStorageNoSet               = 'Storage is no set';
  SIPCorruptData              = 'Invalid PKCS1 padding, data is corrupt';
  SMessageTooLong             = 'Message too long';
  SInvalidLength              = 'Invalid message length';
  SHashChangedAfterWrite      = 'Hash key cannot be changed after the first write to the stream';
  SPositiveOverflow           = 'Value positive overflow';
  SNegativeUnderflow          = 'Value negative underflow';
  SValueHasNoInverse          = 'The BigInteger value has no inverse';
  SInvalidBigIntegerRadix     = 'Radix must be in following range: [2..36]';
  SBitCountMultiple           = 'BitCount must be divisible 128';
  SUseGenerateECMethod        = 'Use the GenerateEC method to generate ECC key';
  SNotPositiveExponents       = 'Only positive exponent is allowed';
  SCSPError                   = 'CryptoServiceProvider Error';
  SNotCompatibleFormatWithPassphrase = 'KeyFormat does not support Passphrase';
  SNotCompatibleFormatWithComment = 'KeyFormat does not support Comments';
  SNotCompatibleFormatWithPublicKeyOnly = 'KeyFormat is not compatible with the PublicKeyOnly mode';
  SNotCompatibleFormatWithECKey = 'Key format is not compatible with the Elliptic Curve key';
  SNullName                   = 'Name cannot be empty';
  SCannotSignData             = 'The data can not be signed by a non private key';
  SCannotDecryptData          = 'The data can not be decrypted by a non private key';
  SDSACannotEncrypt           = 'The data can not be encrypted by a DSA key';
  SECCannotEncrypt            = 'The data can not be encrypted by a EC key';
  SCipherNotSupported         = 'This cipher algorithm is not supported';
  SKeyAuthNotSupported        = 'Public key authentication is not permitted for this user';
  SWrongDataFormat            = 'Wrong data format';
  SObjectNotFound             = 'Object not found';
  SObjNameNotFound            = 'Object "%s" not found';
  SKeyPathNotFound            = 'KeyPath not found';
  SObjectAlreadyExists        = 'An object named %s already exists';
  SKeyNotPrivate              = 'Key not private';
  SObjNameMissing             = 'Object name missing';
  SDuplicateObjName           = 'Object name is duplicated';
  SKeyNotFound                = 'Key %s not found';
  SUserNameMissing            = 'User name missing';
  SDuplicateUserName          = 'User name is duplicated';
  SUserNotFound               = 'User %s not found';
  SCertificateNameMissing     = 'Certificate name missing';
  SDuplicateCertificateName   = 'Certificate name is duplicated';
  SCertificateNotFound        = 'Certificate %s not found';
  SCertificateNotExists       = 'Certificate not exists';
  SCertificateNotReady        = 'Certificate is not ready';
  SCRLNotReady                = 'CRL is not ready';
  SLargeExpLength             = 'Exponent length is too large';
  SCertificateNotValid        = 'The certificate is not valid';
  SNonCertificate             = 'Data does not contain a certificate';
  SCouldNotAcquireCSP         = 'Could not acquire crypto service provider context';
  SEmptyStorageName           = 'The storage name cannot be empty';
  SErrorRetrievingHash        = 'An error occurred when retrieving the hash of the certificate: %s';
  SErrorRequestingIssuer      = 'An error occurred when requesting the issuer name';
  SErrorRequestingSubject     = 'An error occurred when requesting the subject name';
  SCannotFindCertificate      = 'The certificate could not be found in the storage';
  SBadKeyData                 = 'Could not import key from the data: %s';
  SCanNotAssociatePrivateKey  = 'Can not associate the private key with the certificate: %s';
  SErrorSigningData           = 'An error occurred when signing data: %s';
  SErrorVerifyingData         = 'An error occurred when verifying data: %s';
  SErrorEncryptingData        = 'An error occurred when encrypting data: %s';
  SUnableFindCertChain        = 'Unable to find the certificate chain';
  SUnableVerifyCert           = 'Unable to verify the certificate: %s';
  SCertSignatureNotValid      = 'The certificate signature is not valid';
  SInsecureSignature          = 'The certificate has insecure signature';
  SInvalidPolicies            = 'The certificate policies extension is not valid';
  SUnknownCriticalExtension   = 'The certificate contains unknown critical extension';
  SCRLNotFound                = 'The CRL is not found';
  SCRLIsNotValid              = 'The CRL is not valid';
  SCertificateIsRevoked       = 'The certificate is revoked';
  SCertNotValidityPeriod      = 'The certificate is not within its validity period';
  SCertCANotValid             = 'The basic constraints of the certificate are not valid, or they are missing';
  SCertKeyUsageNotValid       = 'The certificate key usage extension is not valid';
  SCertNotTrusted             = 'The certificate is not trusted by the trust provider';
  SInvalidSubjectName         = 'The certificate subject name is not complies the server DNS name';
  SIssuerNotEqualSubject      = 'The certificate issuer is not equal to the parent certificate subject';
  SDistinguishedNameNotFound  = 'Distinguished name %s not found';
  SCertStorageCannotBeChanged = 'Ceritificate''s storage cannot be changed';
  SWrongCertContext           = 'Wrong certificate context';
  SWrongCRLContext            = 'Wrong CRL context';
  SCertKeyCannotBeChanged     = 'Certificate key cannot be changed';
  SCannotOpenRegistry         = 'Cannot access a registry key';
  SCannotFindProviderName     = 'Cannot find specified provider name';
  SChangingReadOnlyStorage    = 'Cannot change read-only storage';
  SUnknownAlgorithmI          = 'Unknown algorithm %d';
  SUnknownAlgorithmS          = 'Unknown algorithm %s';
  SUnknownMGFId               = 'Unknown mask generation function identifier';
  SImproperPaddingMode        = 'Padding mode is improper';
  SInvalidSaltLength          = 'Invalid salt length';
  SChangingReadOnlyObject     = 'Object is read-only and cannot be changed';
  SwNAFError                  = 'Error on Non-Adjacent Form comptuting';
  SPointInfinitive            = 'Point is Infinitive';
  SUnknownECParametersFormat  = 'Unknown EC parameters format';
  SUnsupportedECParameters    = 'Unsupported EC parameters';
  SUnknownEllipticCurveId     = 'Unknown Elliptic Curve identifier';
  SECCryptographyNotInitialized = 'ECCryptography is not initialized';
  SWrongECPointFormat         = 'Wrong Elliptic Curve point format';
  SWrongEllipticCurvesParameters = 'Wrong Elliptic Curves parameters';
  SPreHashTypeNotSupported    = 'This PreHash type is not supported';
  SWrongPKCS12Context         = 'Wrong PKCS #12 format';
  SPKCS12DataBroken           = 'PKCS #12 data is broken';
  SCertificateSignNotSet      = 'CertificateSign is not set';
  SCertificateEncNotSet       = 'CertificateEnc is not set';

/// ASN1
  SCannotConvert              = 'Value cannot be converted to specified data type';
  SChoiceLexemNotDefined      = 'Choice lexem is not defined';
  SDataTypeIsSet              = 'Data type is already set';
  SLexemNotFound              = 'Lexem ''%s'' not found';

/// CMS
  SCertificateNotCorrespondToRecipient = 'The certificate does not correspond to the recipient identifier';
  SNullSubjectKeyIdentifier   = 'The subject key identifier cannot be empty';
  SStorageAndCertNoSet        = 'Neither storage nor certificate is specified';
  SCertificateNotDefined      = 'The certificate is not defined';
  SUnknownCertFormat          = 'Unknown certificate format';
  SContentDataNotFound        = 'Content data not found';
  SSignatureNotFound          = 'Signature not found';
  SInvalidIdentifierType      = 'Invalid identifier type';
  SInvalidRecipientInfo       = 'Invalid recipient info type';
  SRecipientInfoNotSupported  = 'The recipient info type is not supported';
  SEncryptionAlgorithmReadOnly= 'Encryption algorithm can be changed only by the Init method';
  SDataNotEncrypted           = 'Data must be encrypted before encoding';
  SDataNotSigned              = 'Data must be signed before encoding';
  SSmallCertificateKeyLength  = 'The message should not be encrypted because the certificate key length should be at least 1024 bits';
  SRecipientInfoNotFound      = 'Recipient Info matching the specified certificate not found in the Recipient Infos list';
  SInvalidSignature           = 'The signature is corrupt or invalid';
  SMessageDigestNotExists     = 'The signer information does not contain the stored message digest';
  SInvalidMessageDigest       = 'Data integrity of the message signer information is not verified';
  SAttributeCannotBeIncluded  = 'The %s attribute cannot be included manually';
  SNotSignedData              = 'Data type is not signed data type';
  SNotEnvelopedData           = 'Data type is not enveloped data type';

/// FTP
  SFTPClientActive            = 'FTP client is already connected';
  SFTPClientNotConnected      = 'FTP client not connected';
  SFTPServerError             = 'FTP server error occurred: %s';
  SFTPInvalidReplyCode        = 'Reply code is invalid: %s';
  SFTPInvalidPortFormat       = 'Invalid Port format: %s';
  SFTPOperationCancelled      = 'Operation is cancelled';
  SFTPSSLNegotiationCommandFailed = 'SSL negotiation command is failed';
  SFTPSetNoPassiveModeWithUseNATFastConnection = 'Can not set non passive mode when UseNATFastConnection is set';
  SFTPSetUseExtendedDataAddressWithIPv6 = 'UseExtendedDataAddress must be True when IPVersion is IPv6';
  SFTPSetUseExtendedDataAddressWithUseNATFastConnection = 'UseExtendedDataAddress must be True when UseNATFastConnection is set';
  SFTPSetUseClearingControlChannelWithNoTLS = 'Can not set UseClearingControlChannel when TLS is no used';
  SFTPSetEncryptDataChannelWithNoTLS = 'Can not set EncryptDataChannel when TLS is no used';
  SFTPSetEncryptDataChannelAfterCCC = 'Can not set EncryptDataChannel after CCC command was sent';
  SFTPEncryptionNoCompatibility = 'EncryptDataChannel and UseClearingControlChannel must be False when TLS protocol is no used';

/// SignalR
  SStartPositionMoreSize        = 'Start position can not be more than Size';
  SStartPositionMoreEnd         = 'Start position can not be more than End position';
  SStartPositionMorePosition    = 'Start position can not be less than Position';
  SPositionMoreSize             = 'Position can not be more than Size';
  SConsumedPositionLessPosition = 'Consumed position can not be less than Position';
  SExaminedPositionLessConsumed = 'Examined position can not be less than Consumed';
  SPositionChanged              = 'Position was be changed in another thread';
  SSizeCanNotBeChanged          = 'Size can not be changed';
  SReadingTimedOut              = 'The reading timed out after %d milliseconds';
  SWritingTimedOut              = 'The writing timed out after %d milliseconds';
  SFlushCanceled                = 'Flush is canceled';

type
  TScErrorCode = (
    seSuccess,
  /// Common Errors
    seInternalError, seInvalidInputArgs, seInvalidInputArg,
    seInvalidObjectClass, seAssignError, seClientOpened, seServerOpened, seClientClosed,
    seInvalidCipherAlgorithm, seInvalidHashAlgorithm, seInvalidCompressionAlgorithm,
    seInvalidPublicKeyAlgorithm, seInvalidKeyExchangeAlgorithm, seInvalidSignatureAlgorithm,
    seUnknownHashAlgorithm, seUnknownSignatureAlgorithm,
    seCompressionNotSupported, seCompressorNotAssigned,
    seAcceptTimedOut, seConnectionNotSecure, seSourceConnectionNotSecure,
  /// SSH
    seConnectionNotDefined, seChannelNotDefined, seConnectionTimeout,
    seCannotSendData, seCannotSendClientData, seCannotListenPF,
    seHostKeysNotFound, seHostKeyNotVerifed, seUnexpectedEOP,
    seNoPacketReceived, seAuthenticationFailed, seTimeoutSession,
    seVerifyKeyExAlgFailed, seVerifyHostKeyFailed, seVerifyEncAlgFailed,
    seVerifyCompressAlgFailed, seVerifyMacAlgFailed,
    seInvalidServerVersion, seNotCompatibleServerVersion,
    seInvalidPacketSize, seInvalidPaddingSize, seEmptyUsername,
    seClientNotDefined, seOpenChannelError, seBadKeyAlgorithm,
    seNotDirectChannel, sePrivateKeyNotFound, seNotEnoughData,
    seUnsupportedSessionType, seUnsupportedRequestType, seServerNotSupportShell,
    seClientE_OutOfRange, seServerF_OutOfRange,
    seRemoteAndDirectSet, seDynamicAndDirectSet, seRemoteAndDynamicSet,
  /// SFTP
    seUnknownReplyExtensionType, seUnknownFileType, seUnknownTextHintValue,
    seUnsupportedAttribute, seUnsupportedBlockMode, seUnsupportedExtensionName,
    seUnsupportedFileAttrData, seServerNotSupportSFTP, seUnsupportedSFTPOperation,
    seUnknownSFTPClientVersion, seUnknownSFTPServerVersion, seSFTPClientActive,
    seInvalidFileHandle, seStreamReadError, seSFTPServerError, sePathNotAllowed,
    seImpersonationLogonUserFail, seImpersonateUserFail, seSFTPInitializationFail,
    seOperationNotAllowedWhenNonBlocking,

  /// SSH & SSL
    seUnexpectedPacketType, seUnknownMessageType, seUnexpectedPacket,
    seInvalidMessage, seInvalidMessageLength, seCorruptMessage,
    seSocketClosed, seConnectionClosed, seWrongHostname, seWrongPort,
    seHashVerificationNotCorrespond,
  /// SSL
    seCannotWriteSocketData, seSocketNotConnected, seInvalidEllipticCurveName,
    seUnknownProtocolVersion, seIllegalRandomParameter,
    seIllegalSessionIDParameter, seIllegalKeyShareParameters,
    seErrorServerKeyExchangeNonExportable, seErrorServerKeyExchangePublicKey,
    sePeerCertificateNotReceived, seServerCertificateNotReceived,
    seECurveDomainTypeNotSupported,
    seErrorHandshakeProcedure, seErrorPublicKeyLength, seErrorDiffieHelmanKeyLength,
    seFailureAlert, seNotAgreeOnProtocol, seNormalConnectionIsNotSupported,
    seServerCertificateEmpty, seCertificateMustBePrivate, seSsl3PsepdoRandomError,
    seInvalidOperation, seWrongExtensionData,
    seInvalidRenegotiationInfo, seRenegotiationDenied,
    seUnknownExtensionClass, seUnsupportedExtension,
    seReceivedExtensionDuplicated, seDataSentAfterShutdown,
    seSessionTicketDenied, seSourceSessionTicketAbsent, seExtensionClassDuplicated,
    seCertificateNotCorrespondToCertificateRequest, seCertificateNotCorrespondToRequiredSignatureAlgorithms,
    seInvalidSignatureSchemeAlgorithm, seCookiesInInitialClientHello,
  /// ScBridge
    seCryptoAPIStorageNotSupportUsers, seCryptoAPIStorageNotSupportCRLs,
    seObjNotReady, seKeyNotReady, seBrokenKey, seStorageNoSet, seIPCorruptData,
    seHashChangedAfterWrite, sePositiveOverflow, seNegativeUnderflow,
    seValueHasNoInverse, seInvalidBigIntegerRadix, seBitCountMultiple,
    seUseGenerateECMethod, seNotPositiveExponents, seCSPError,
    seNotCompatibleFormatWithPublicKeyOnly, seNotCompatibleFormatWithECKey,
    seNotCompatibleFormatWithPassphrase, seNotCompatibleFormatWithComment,
    seNullName, seCannotSignData, seCannotDecryptData, seDSACannotEncrypt, seECCannotEncrypt,
    seCipherNotSupported, seKeyAuthNotSupported, seWrongDataFormat,
    seObjectNotFound, seKeyPathNotFound, seObjectAlreadyExists,
    seKeyNotPrivate, seObjNameMissing, seDuplicateObjName,
    seUserNameMissing, seDuplicateUserName,
    seCertificateNameMissing, seDuplicateCertificateName, seCertificateNotExists,
    seCertificateNotReady, seCRLNotReady, seLargeExpLength,
    seCertificateNotValid, seCertNotValidityPeriod,
    seCertCANotValid, seCertKeyUsageNotValid, seIssuerNotEqualSubject,
    seInvalidSubjectName, seCertNotTrusted, seCertSignatureNotValid,
    seInsecureSignature, seInvalidPolicies, seUnknownCriticalExtension,
    seCRLNotFound, seCRLIsNotValid, seCertificateIsRevoked,
    seNonCertificate, seEmptyStorageName, seErrorRequestingIssuer, seErrorRequestingSubject,
    seCannotFindCertificate, seBadKeyData, seErrorSigningData,
    seErrorVerifyingData, seErrorEncryptingData, seUnableFindCertChain,
    seUnableVerifyCert, seDistinguishedNameNotFound,
    seCertStorageCannotBeChanged, seWrongCertContext, seWrongCRLContext,
    seCertKeyCannotBeChanged, seCannotOpenRegistry, seCannotFindProviderName,
    seChangingReadOnlyStorage, seUnknownAlgorithm, seUnknownMGFId,
    seImproperPaddingMode, seChangingReadOnlyObject, sewNAFError,
    sePointInfinitive, seUnknownECParametersFormat, seUnsupportedECParameters,
    seUnknownEllipticCurveId, seECCryptographyNotInitialized,
    seWrongECPointFormat, seWrongEllipticCurvesParameters, sePreHashTypeNotSupported,
    seWrongPKCS12Context, sePKCS12DataBroken, seCertificateSignNotSet, seCertificateEncNotSet,
  /// ASN1
    seCannotConvert, seChoiceLexemNotDefined, seDataTypeIsSet, seLexemNotFound,
  /// CMS
    seCertificateNotCorrespondToRecipient, seNullSubjectKeyIdentifier,
    seStorageAndCertNoSet, seCertificateNotDefined, seUnknownCertFormat,
    seContentDataNotFound, seSignatureNotFound, seInvalidIdentifierType,
    seInvalidRecipientInfo, seRecipientInfoNotSupported, seEncryptionAlgorithmReadOnly,
    seDataNotEncrypted, seDataNotSigned,
    seSmallCertificateKeyLength, seRecipientInfoNotFound,
    seInvalidSignature, seMessageDigestNotExists, seInvalidMessageDigest,
    seAttributeCannotBeIncluded, seNotSignedData, seNotEnvelopedData,
  /// FTP
    seFTPClientActive, seFTPClientNotConnected, seFTPServerError, seFTPInvalidReplyCode,
    seFTPInvalidPortFormat, seFTPOperationCancelled,
    seFTPSSLNegotiationCommandFailed, seFTPSetNoPassiveModeWithUseNATFastConnection,
    seFTPSetUseExtendedDataAddressWithIPv6, seFTPSetUseExtendedDataAddressWithUseNATFastConnection,
    seFTPSetUseClearingControlChannelWithNoTLS, seFTPSetEncryptDataChannelWithNoTLS,
    seFTPSetEncryptDataChannelAfterCCC, seFTPEncryptionNoCompatibility,
  /// SignalR
    seStartPositionMoreSize, seStartPositionMoreEnd, seStartPositionMorePosition,
    sePositionMoreSize, seConsumedPositionLessPosition, seExaminedPositionLessConsumed,
    sePositionChanged, seSizeCanNotBeChanged
  );

const
  ScErrorMessages: array [TScErrorCode] of string = (
    '',
  /// Common Errors
    SInternalError, SInvalidInputArgs, SInvalidInputArg,
    SInvalidObjectClass, SAssignError, SClientOpened, SServerOpened, SClientClosed,
    SInvalidCipherAlgorithm, SInvalidHashAlgorithm, SInvalidCompressionAlgorithm,
    SInvalidPublicKeyAlgorithm, SInvalidKeyExchangeAlgorithm, SInvalidSignatureAlgorithm,
    SUnknownHashAlgorithm, SUnknownSignatureAlgorithm,
    SCompressionNotSupported, SCompressorNotAssigned,
    SAcceptTimedOut, SConnectionNotSecure, SSourceConnectionNotSecure,
  /// SSH
    SConnectionNotDefined, SChannelNotDefined, SConnectionTimeout,
    SCannotSendData, SCannotSendClientData, SCannotListenPF,
    SHostKeysNotFound, SHostKeyNotVerifed, SUnexpectedEOP,
    SNoPacketReceived, SAuthenticationFailed, STimeoutSession,
    SVerifyKeyExAlgFailed, SVerifyHostKeyFailed, SVerifyEncAlgFailed,
    SVerifyCompressAlgFailed, SVerifyMacAlgFailed,
    SInvalidServerVersion, SNotCompatibleServerVersion,
    SInvalidPacketSize, SInvalidPaddingSize, SEmptyUsername,
    SClientNotDefined, SOpenChannelError, SBadKeyAlgorithm,
    SNotDirectChannel, SPrivateKeyNotFound, SNotEnoughData,
    SUnsupportedSessionType, SUnsupportedRequestType, SServerNotSupportShell,
    SClientE_OutOfRange, SServerF_OutOfRange,
    SRemoteAndDirectSet, SDynamicAndDirectSet, SRemoteAndDynamicSet,
  /// SFTP
    SUnknownReplyExtensionType, SUnknownFileType, SUnknownTextHintValue,
    SUnsupportedAttribute, SUnsupportedBlockMode, SUnsupportedExtensionName,
    SUnsupportedFileAttrData, SServerNotSupportSFTP, SUnsupportedSFTPOperation,
    SUnknownSFTPClientVersion, SUnknownSFTPServerVersion, SSFTPClientActive,
    SInvalidFileHandle, SStreamReadError, SSFTPServerError, SPathNotAllowed,
    SImpersonationLogonUserFail, SImpersonateUserFail, SSFTPInitializationFail,
    SOperationNotAllowedWhenNonBlocking,

  /// SSH & SSL
    SUnexpectedPacketType, SUnknownMessageType, SUnexpectedPacket,
    SInvalidMessage, SInvalidMessageLength, SCorruptMessage,
    SSocketClosed, SConnectionClosed, SWrongHostname, SWrongPort,
    SHashVerificationNotCorrespond,
  /// SSL
    SCannotWriteSocketData, SSocketNotConnected, SInvalidEllipticCurveName,
    SUnknownProtocolVersion, SIllegalRandomParameter,
    SIllegalSessionIDParameter, SIllegalKeyShareParameters,
    SErrorServerKeyExchangeNonExportable, SErrorServerKeyExchangePublicKey,
    SPeerCertificateNotReceived, SServerCertificateNotReceived,
    SECurveDomainTypeNotSupported,
    SErrorHandshakeProcedure, SErrorPublicKeyLength, SErrorDiffieHelmanKeyLength,
    SFailureAlert, SNotAgreeOnProtocol, SNormalConnectionIsNotSupported,
    SServerCertificateEmpty, SCertificateMustBePrivate, SSsl3PsepdoRandomError,
    SInvalidOperation, SWrongExtensionData,
    SInvalidRenegotiationInfo, SRenegotiationDenied,
    SUnknownExtensionClass, SUnsupportedExtension,
    SReceivedExtensionDuplicated, SDataSentAfterShutdown,
    SSessionTicketDenied, SSourceSessionTicketAbsent, SExtensionClassDuplicated,
    SCertificateNotCorrespondToCertificateRequest, SCertificateNotCorrespondToRequiredSignatureAlgorithms,
    SInvalidSignatureSchemeAlgorithm, SCookiesInInitialClientHello,
  /// ScBridge
    SCryptoAPIStorageNotSupportUsers, SCryptoAPIStorageNotSupportCRLs,
    SObjNotReady, SKeyNotReady, SBrokenKey, SStorageNoSet, SIPCorruptData,
    SHashChangedAfterWrite, SPositiveOverflow, SNegativeUnderflow,
    SValueHasNoInverse, SInvalidBigIntegerRadix, SBitCountMultiple,
    SUseGenerateECMethod, SNotPositiveExponents, SCSPError,
    SNotCompatibleFormatWithPublicKeyOnly, SNotCompatibleFormatWithECKey,
    SNotCompatibleFormatWithPassphrase, SNotCompatibleFormatWithComment,
    SNullName, SCannotSignData, SCannotDecryptData, SDSACannotEncrypt, SECCannotEncrypt,
    SCipherNotSupported, SKeyAuthNotSupported, SWrongDataFormat,
    SObjectNotFound, SKeyPathNotFound, SObjectAlreadyExists,
    SKeyNotPrivate, SObjNameMissing, SDuplicateObjName,
    SUserNameMissing, SDuplicateUserName,
    SCertificateNameMissing, SDuplicateCertificateName, SCertificateNotExists,
    SCertificateNotReady, SCRLNotReady, SLargeExpLength,
    SCertificateNotValid, SCertNotValidityPeriod,
    SCertCANotValid, SCertKeyUsageNotValid, SIssuerNotEqualSubject,
    SInvalidSubjectName, SCertNotTrusted, SCertSignatureNotValid,
    SInsecureSignature, SInvalidPolicies, SUnknownCriticalExtension,
    SCRLNotFound, SCRLIsNotValid, SCertificateIsRevoked,
    SNonCertificate, SEmptyStorageName, SErrorRequestingIssuer, SErrorRequestingSubject,
    SCannotFindCertificate, SBadKeyData, SErrorSigningData,
    SErrorVerifyingData, SErrorEncryptingData, SUnableFindCertChain,
    SUnableVerifyCert, SDistinguishedNameNotFound,
    SCertStorageCannotBeChanged, SWrongCertContext, SWrongCRLContext,
    SCertKeyCannotBeChanged, SCannotOpenRegistry, SCannotFindProviderName,
    SChangingReadOnlyStorage, SUnknownAlgorithmS, SUnknownMGFId,
    SImproperPaddingMode, SChangingReadOnlyObject, SwNAFError,
    SPointInfinitive, SUnknownECParametersFormat, SUnsupportedECParameters,
    SUnknownEllipticCurveId, SECCryptographyNotInitialized,
    SWrongECPointFormat, SWrongEllipticCurvesParameters, SPreHashTypeNotSupported,
    SWrongPKCS12Context, SPKCS12DataBroken, SCertificateSignNotSet, SCertificateEncNotSet,
  /// ASN1
    SCannotConvert, SChoiceLexemNotDefined, SDataTypeIsSet, SLexemNotFound,
  /// CMS
    SCertificateNotCorrespondToRecipient, SNullSubjectKeyIdentifier,
    SStorageAndCertNoSet, SCertificateNotDefined, SUnknownCertFormat,
    SContentDataNotFound, SSignatureNotFound, SInvalidIdentifierType,
    SInvalidRecipientInfo, SRecipientInfoNotSupported, SEncryptionAlgorithmReadOnly,
    SDataNotEncrypted, SDataNotSigned,
    SSmallCertificateKeyLength, SRecipientInfoNotFound,
    SInvalidSignature, SMessageDigestNotExists, SInvalidMessageDigest,
    SAttributeCannotBeIncluded, SNotSignedData, SNotEnvelopedData,
  /// FTP
    SFTPClientActive, SFTPClientNotConnected, SFTPServerError, SFTPInvalidReplyCode,
    SFTPInvalidPortFormat, SFTPOperationCancelled,
    SFTPSSLNegotiationCommandFailed, SFTPSetNoPassiveModeWithUseNATFastConnection,
    SFTPSetUseExtendedDataAddressWithIPv6, SFTPSetUseExtendedDataAddressWithUseNATFastConnection,
    SFTPSetUseClearingControlChannelWithNoTLS, SFTPSetEncryptDataChannelWithNoTLS,
    SFTPSetEncryptDataChannelAfterCCC, SFTPEncryptionNoCompatibility,
  /// SignalR
    SStartPositionMoreSize, SStartPositionMoreEnd, SStartPositionMorePosition,
    SPositionMoreSize, SConsumedPositionLessPosition, SExaminedPositionLessConsumed,
    SPositionChanged, SSizeCanNotBeChanged
  );

implementation

end.

