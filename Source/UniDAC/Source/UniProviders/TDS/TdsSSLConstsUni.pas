
{$I Tds.inc}
unit TdsSSLConstsUni;

interface

const
{$IFDEF CLR}
  DALineSeparator = #$D#$A;
{$ELSE}
  DALineSeparator = #$D;
{$ENDIF}

const
  SGetLastError    = {$IFDEF MSWINDOWS}'WSAGetLastError return %d($%X)'{$ELSE}'Error code = %d($%X)'{$ENDIF};
  SSH_LOCAL_HOST   = 'localhost';
  SSH_DEFAULT_PORT = 22;

resourcestring
  S_Devart15              = 'SSH-1.5-Devart-1.0';
  S_Devart20              = 'SSH-2.0-Devart-6.0';

  SKeyExchange            = 'keyexchange';
  Stcpip_forward          = 'tcpip-forward';
  Sdirect_tcpip           = 'direct-tcpip';
  Sforwarded_tcpip        = 'forwarded-tcpip';
  Scancel_tcpip_forward   = 'cancel-tcpip-forward';
  Ssession                = 'session';
  Sdiffie_hellman_group1  = 'diffie-hellman-group1-sha1';
  Sdiffie_hellman_group14 = 'diffie-hellman-group14-sha1';
  Shmac_md2               = 'hmac-md2';
  Shmac_md4               = 'hmac-md4';
  Shmac_md5               = 'hmac-md5';
  Shmac_sha1              = 'hmac-sha1';
  Shmac_sha2_256          = 'hmac-sha2-256';
  Shmac_sha2_224          = 'hmac-sha2-224';
  Shmac_sha2_512          = 'hmac-sha2-512';
  Shmac_sha2_384          = 'hmac-sha2-384';
  SNone                   = 'none';
  SZLib                   = 'zlib';
  SZLibOpenSSH            = 'zlib@openssh.com';
  Smac                    = 'mac';
  Scompression            = 'compression';
  Spublickey              = 'publickey';
  Spassword               = 'password';
  Sssh_connection         = 'ssh-connection';
  Sssh_userauth           = 'ssh-userauth';
  Skeyboard_interactive   = 'keyboard-interactive';
  Sssh_authentication     = 'SSH authentication';
  STripleDES_cbc          = '3des-cbc';
  SBlowfish_cbc           = 'blowfish-cbc';
  SAES128_cbc             = 'aes128-cbc';
  SAES192_cbc             = 'aes192-cbc';
  SAES256_cbc             = 'aes256-cbc';
  SCast128_cbc            = 'cast128-cbc';
  STripleDES_ctr          = '3des-ctr';
  SBlowfish_ctr           = 'blowfish-ctr';
  SAES128_ctr             = 'aes128-ctr';
  SAES192_ctr             = 'aes192-ctr';
  SAES256_ctr             = 'aes256-ctr';
  SCast128_ctr            = 'cast128-ctr';

  SInternalError              = 'Internal Error';
  SProtectionCircular         = 'Circular Protection detected, Protection Object is invalid';
  SNotInitialized             = '%s is not initialized. Set Key first';
  SInvalidIV                  = 'Invalid Initialization Vector';
  SInvalidKeySize             = 'Length from Encryption key is invalid.'#13#10'Keysize for %s must be %d-%d bytes';

  SBitCountMultiple           = 'BitCount must be divisible 128';
  SConnectionNotDefined       = 'Connection is not defined';
  SChannelNotDefined          = 'SSH channel is not defined';
  SConnectionTimeout          = 'Connection timeout expired';
  SBindTimeout                = 'Binding timeout expired';
  SCannotSendData             = 'Cannot send data to server';
  SCannotSendClientData       = 'Cannot send data to client';
  SCannotListenPF             = 'Cannot listen forwarded port';
  SDisconnected               = 'SSH channel not connected';
  SKeyNotReady                = 'Key is not ready';
  SHostKeysNotFound           = 'Host keys not found';
  SFileNotExists              = 'File %s not exists';
  SBrokenKey                  = 'Key is broken';
  SStorageNoSet               = 'Storage is no set';
  SInvalidInputArgs           = 'Invalid input arguments';
  SHostKeyNotVerifed          = 'Host key not verified';
  SUnexpectedEOP              = 'Unexpected end of data packet';
  SIPCorruptData              = 'Invalid PKCS1 padding, data is corrupted';
  SMessageTooLong             = 'Message too long';
  SInvalidLength              = 'Invalid message length';
  SKeepalive                  = 'keepalive@';
  SKeepaliveCom               = 'keepalive@com';
  SSimplePuttyTartarus        = 'simple@putty.projects.tartarus.org';

  SChannelFailedAdministrativelyProhibited = 'Opening channel is administratively prohibited';
  SChannelFailedConnectionFailed           = 'Opening channel failed - connection failed';
  SChannelFailedUnknownChannelType         = 'Opening channel failed - unknown channel type';
  SChannelFailed              = 'Opening channel failed; packet type = %d';
  SChannelError               = 'Opening channel failed with error code %d';
  SUnexpectedPacketType       = 'Protocol error: unexpected packet type';
  SUnexpectedPacket           = 'Protocol error: unexpected packet';
  SInvalidMessage             = 'Protocol error: message is invalid';
  SInvalidMessageLength       = 'Protocol error: message length is invalid';
  SAuthenticationFailed       = 'Authentication failed ';
  SSocketClosed               = 'Socket closed. Cannot receive data';
  SNoPacketReceived           = 'Cannot authenticate - no packet received';
  STimeoutSession             = 'Timeout expired, session have not responded';
  SBadHostKeyAlg              = 'Bad host key algorithm %s';
  SBigKeyLength               = 'Authentication failed - necessary key length is too big';
  SVerifyHostKeyFailed        = 'The negotiation of host key algorithm is failed';
  SVerifyEncAlgFailed         = 'The negotiation of encryption algorithm is failed';
  SVerifyMacAlgFailed         = 'The negotiation of mac algorithm is failed';
  SVerifyCompressAlgFailed    = 'The negotiation of compression algorithm is failed';
  SInvalidServerVersion       = 'Format of server version is invalid (%s)';
  SNotCompatibleServerVersion = 'The protocol version of server is not compatible for SSH%d';
  SInvalidPacketSize          = 'Packet size %d is invalid';
  SInvalidPaddingSize         = 'Padding length %d is invalid';
  SHashChangedAfterWrite      = 'Hash key cannot be changed after the first write to the stream';
  SEmptyUsername              = 'User name is not set';
  SNotPassword                = 'Property password is not set';
  SWrongHostname              = 'Wrong host name';
  SWrongPort                  = 'Wrong port number';
  SPositiveOverflow           = 'Value positive overflow';
  SNegativeUnderflow          = 'Value negative underflow';
  SValueHasNoInverse          = 'The BigInteger value has no inverse';
  SInvalidBigIntegerRadix     = 'Radix must be in following range: [2..36]';
  SNotPositiveExponents       = 'Only positive exponent is allowed';
  SErrEventCreate             = 'Cannot create the %s event';
  SWaitError                  = 'Wait error';
  SSocketErr                  = 'Socket error';
  SSocketErrWithErr           = 'Socket error. '#13#10 + SGetLastError;
  SCannotWriteSocketData      = 'Cannot write data to socket';

  SClientNotDefined           = 'Client not defined';
  SOpenChannelError           = 'OpenChannel Error';
  SCSPError                   = 'CryptoServiceProvider Error';
  SNotCompatibleFormatWithPassphrase = 'KeyFormat doesn''t support Passphrase';
  SNotCompatibleFormatWithComment = 'KeyFormat doesn''t support Comments';
  SNotCompatibleFormatWithPublicKeyOnly = 'KeyFormat is not compatible with the PublicKeyOnly mode';
  SNullName                   = 'Name cannot be empty';
  SBadKeyAlgorithm            = 'Algorithm of key %s is not %s';
  SDirNotExists               = 'Directory %s not exists!';
  SCannotSignData             = 'The data can not be signed by a non private key';
  SCannotDecryptData          = 'The data can not be decoded by a non private key';
  SDSACannotEncrypt           = 'The data can not be encrypted by a DSA key';
  SCipherNotSupported         = 'This cipher algorithm is not supported';
  SKeyAuthNotSupported        = 'Public key authentication is not permitted for this user';
  SWrongDataFormat            = 'Wrong data format';
  SObjectNotUsers             = 'Object must be of TScUsers type';
  SObjectNotFound             = 'Object not found';
  SKeyPathNotFound            = 'KeyPath not found';
  SObjectAlreadyExists        = 'An object named %s already exists';
  SKeyNotPrivate              = 'Key not private';
  SNotDirectChannel           = 'Direct mode must be set';
  SKeyNameMissing             = 'Key name missing';
  SDuplicateKeyName           = 'Key name is duplicated';
  SKeyNotFound                = 'Key %s not found';
  SPrivateKeyNotFound         = 'Private key not found';
  SUserNameMissing            = 'User name missing';
  SDuplicateUserName          = 'User name is duplicated';
  SUserNotFound               = 'User %s not found';
  SCertificateNameMissing     = 'Certificate name missing';
  SDuplicateCertificateName   = 'Certificate name is duplicated';
  SCertificateNotFound        = 'Certificate %s not found';
  SCertificateNotExists       = 'Certificate not exists';
  SCertificateNotReady        = 'Certificate is not ready';
  SMsgAcceptServerKey         = 'Hostkey not found in storage. Do you want to accept a key received from server?';
  SNotValidIPAddress          = '%s is not a valid IP address';
  SSocketNotConnected         = 'Socket not connected';

  SLargeExpLength             = 'Exponent length is too large';
  SNotOverriddenMethod        = 'Method must be overridden in the inherited class';
  SNoDistinguishedName        = 'Certificate does not have a subject relative distinguished name';
  SNonCertificate             = 'Data does not contain a certificate';
  SCouldNotAcquireCSP         = 'Could not acquire crypto service provider context';
  SNullFilename               = 'The filename cannot be empty';
  SStorageOpenError           = 'An error occurred when opening the specified storage: %s';
  SEmptyStorageName           = 'The storage name cannot be empty';
  SErrorRetrievingHash        = 'An error occurred when retrieving the hash of the certificate: %s';
  SErrorRequestingIssuer      = 'An error occurred when requesting the issuer name';
  SErrorRequestingSubject     = 'An error occurred when requesting the subject name';
  SCannotFindCertificate      = 'The certificate could not be found in the storage';
  SIncorrectHashLength        = 'Wrong hash length';
  SErrorCertName              = 'Unable to decode certificate name';
  SBadKeyData                 = 'Could not import key from the data: %s';
  SCanNotAssociatePrivateKey  = 'Can not associate the private key with the certificate: %s';
  SErrorSigningData           = 'An error occurred when signing data: %s';
  SErrorVerifyingData         = 'An error occurred when verifying data: %s';
  SErrorEncryptingData        = 'An error occurred when encrypting data: %s';
  SUnableFindCertChain        = 'Unable to find the certificate chain';
  SUnableVerifyCert           = 'Unable to verify the certificate: %s';
  SInvalidCipherAlgorithm     = 'Invalid cipher algorithm';
  SInvalidHashAlgorithm       = 'Invalid hash algorithm';
  SInvalidCompressionAlgorithm = 'Invalid compression algorithm';
  SInvalidPublicKeyAlgorithm   = 'Invalid public key algorithm';
  SInvalidKeyExchangeAlgorithm = 'Invalid key exchange algorithm';
  SHashVerificationNotCorrespond = 'The computed hash verification does not correspond with the recieved';
  SNoEncryptionScheme         = 'No encryption scheme matching available schemes';
  SUnknownProtocolVersion     = 'Unknown protocol version';
  SBigSessionIDLength         = 'The length of SessionID cannot be more than 32 bytes';
  SErrorServerKeyExchangeNonExportable = 'The ServerKeyExchange message should not be sent for non-exportable ciphers';
  SErrorServerKeyExchangePublicKey     = 'The ServerKeyExchange message should not be sent because the server certificate public key is of exportable length';
  SNotEnoughData              = 'There is no enough data to read';
  SErrorDecryptionProcess     = 'An error occurred during the decryption and verification process';
  SErrorHandshakeProcedure    = 'The handshake procedure was not completed successfully before application data was received';
  SErrorPublicKeyLength       = 'The pulic key length should be at least 512 bits';
  SCertificateNotVerified     = 'The certificate could not be verified';
  SFailureAlert               = 'The other side has sent a failure alert';
  SNotAgreeOnProtocol         = 'The client and server could not agree on the protocol version to use';
  SNormalConnectionIsNotSupported = 'Only changing from a normal connection to a secure connection is supported';
  SServerCertificateEmpty     = 'The certificate cannot be set to a null reference when creating a server socket';
  SCertificateMustBePrivate   = 'If a certificate is specified, it must have a private key';
  SCertVerifyEventHandlerManual = 'CertVerifyEventHandler is required when using manual certificate verification';
  SNonBlockingForSSL          = 'Non-blocking sockets are not supported in SSL or TLS mode. Use the asynchronous methods instead.';
  SSsl3PsepdoRandomError      = 'The SSL3 pseudo random function can only output 416 bytes';
  SInvalidOperation           = 'Invalid operation';
  SCertSignatureNotValid      = 'The certificate signature is not valid';
  SCertNotValidityPeriod      = 'The certificate is not within its validity period';
  SCertCANotValid             = 'The basic constraints of the certificate are not valid, or they are missing';
  SCertKeyUsageNotValid       = 'The certificate key usage extension is not valid';

  SDistinguishedNameNotFound  = 'Distinguished name %s not found';
  SErrorWritingShell          = 'Error writing into shell';
  SCertStorageCannotBeChanged = 'Ceritificate''s storage cannot be changed';
  SWrongCertContext           = 'Wrong certificate context';
  SUnknownCertFormat          = 'Unknown certificate format';
  SCertKeyCannotBeChanged     = 'Certificate key cannot be changed';
  SCannotOpenRegistry         = 'Cannot access a registry key';
  SCannotFindProviderName     = 'Cannot find specified provider name';
  SChangingReadOnlyStorage    = 'Cannot change read-only storage';
  SUnsupportedSessionType     = 'Unsupported session type: %s';
  SCannotConvert              = 'Value cannot be converted to specified data type';

  SUnknownReplyExtensionType  = 'Unknown reply extension packet type';
  SUnknownFileType            = 'Unknown file type';
  SUnknownTextHintValue       = 'Unknown text-hint value';
  SUnsupportedAttribute       = 'Unsupported attribute';
  SUnsupportedBlockMode       = 'Unsupported block mode';
  SUnsupportedExtensionName   = 'Unsupported extension name';
  SUnsupportedFileAttrData    = 'Unsupported file attributes data';

  SServerNotSupportSFTP       = 'SSH server does not support SFTP protocol';
  SUnsupportedSFTPOperation   = 'Current SFTP version does not support this operation';
  SUnsupportedTextFlag        = 'Current SFTP version does not support foText flag';
  SUnknownSFTPClientVersion   = 'Unknown SFTP client version';
  SUnknownSFTPServerVersion   = 'Unknown SFTP server version';
  SSFTPClientActive           = 'Cannot perform initialization on an active SFTP client';
  SInvalidFileHandle          = 'Invalid file handle';
  SStreamReadError            = 'Stream read error';
  SSFTPServerError            = 'SFTP server error occurred: %s';

  SListIndexError             = 'List index out of bounds (%d)';
  SNoTimers                   = 'Not enough timers available';
  SContentDataNotFound        = 'Content data not found';
  SSignatureNotFound          = 'Signature not found';
  SUnknownMGFId               = 'Unknown mask generation function identifier';
  SUnknownHashAlgorithm       = 'Unknown hash algorithm';
  SUnknownSignatureAlgorithm  = 'Unknown signature algorithm';
  SImproperPaddingMode        = 'Padding mode is improper';
  SInvalidSaltLength          = 'Invalid salt length';
  SInvalidIdentifierType      = 'Invalid identifier type';
  SInvalidRecipientInfo       = 'Invalid recipient info type';

type
  TScErrorCode = (seInternalError, seInvalidInputArgs, seWrongDataFormat,
    sePositiveOverflow, seNegativeUnderflow, seValueHasNoInverse, seInvalidBigIntegerRadix, seNotPositiveExponents,
    seSocketNotConnected, seSocketClosed, seCannotWriteSocketData,
    seInvalidPacketSize, seInvalidPaddingSize, seUnexpectedEOP, seIPCorruptData,
    seBitCountMultiple, seBrokenKey, seKeyNotReady, seStorageNoSet, seNonCertificate,
    seBadKeyAlgorithm, seInvalidServerVersion, seNotCompatibleServerVersion,
    seConnectionTimeout, seOpenChannelError, seClientNotDefined, seConnectionNotDefined,
    seCannotListenPF, seNotDirectChannel, seTimeoutSession, seUnsupportedSessionType, seCannotConvert,
    seAuthenticationFailed, seNoPacketReceived, seHostKeyNotVerifed,
    seVerifyHostKeyFailed, seVerifyEncAlgFailed, seVerifyCompressAlgFailed, seVerifyMacAlgFailed,
    seBigKeyLength, seEmptyUsername,
    seKeyNameMissing, seDuplicateKeyName, seUserNameMissing, seDuplicateUserName,
    seCertificateNameMissing, seDuplicateCertificateName, seCertificateNotExists,
    seChangingReadOnlyStorage, seEmptyStorageName, seCannotOpenRegistry,
    seNotCompatibleFormatWithPublicKeyOnly, seNotCompatibleFormatWithPassphrase, seNotCompatibleFormatWithComment,
    seKeyNotPrivate, seCipherNotSupported, seCannotSignData,
    seCSPError, seCertStorageCannotBeChanged, seCannotDecryptData, seDSACannotEncrypt, seNullName,
    seCannotFindCertificate, seNoDistinguishedName, seBadKeyData, seErrorPublicKeyLength,
    seErrorEncryptingData, seErrorSigningData, seErrorVerifyingData, seUnableVerifyCert,
    seObjectNotFound, seObjectAlreadyExists, seKeyPathNotFound, seKeyAuthNotSupported,
    seDistinguishedNameNotFound, seCertificateNotReady, sePrivateKeyNotFound, seWrongCertContext, seUnknownCertFormat,
    seCertKeyCannotBeChanged, seNormalConnectionIsNotSupported, seCannotFindProviderName,
    seIncorrectHashLength, seHashChangedAfterWrite,
    seBigSessionIDLength, seUnableFindCertChain, seCertSignatureNotValid,
    seCertNotValidityPeriod, seCertCANotValid, seCertKeyUsageNotValid,
    seErrorServerKeyExchangeNonExportable, seErrorServerKeyExchangePublicKey,
    seUnknownProtocolVersion, seErrorRequestingIssuer, seErrorRequestingSubject,
    seServerCertificateEmpty, seCertificateMustBePrivate, seHashVerificationNotCorrespond,
    seErrorDecryptionProcess, seErrorHandshakeProcedure,
    seCertificateNotVerified, seFailureAlert,
    seUnknownReplyExtensionType, seUnsupportedAttribute, seUnsupportedBlockMode,
    seUnsupportedExtensionName, seUnsupportedFileAttrData, seUnknownFileType, seUnknownTextHintValue,
    seUnknownSFTPClientVersion, seUnsupportedSFTPOperation, seServerNotSupportSFTP,
    seInvalidFileHandle, seUnknownSFTPServerVersion, seInvalidMessage, seSFTPClientActive,
    seSFTPServerError, seNotAgreeOnProtocol, seErrorWritingShell,
    seCannotSendData, seCannotSendClientData, seWrongHostname, seWrongPort,
    seHostKeysNotFound, seChannelNotDefined, seInvalidOperation, seStreamReadError,
    seNotEnoughData, seUnexpectedPacketType, seUnexpectedPacket, seInvalidMessageLength,
    seInvalidCipherAlgorithm, seInvalidHashAlgorithm, seInvalidPublicKeyAlgorithm,
    seInvalidCompressionAlgorithm, seInvalidKeyExchangeAlgorithm,
    seContentDataNotFound, seSignatureNotFound, seUnknownMGFId,
    seUnknownHashAlgorithm, seUnknownSignatureAlgorithm, seImproperPaddingMode,
    seInvalidIdentifierType, seInvalidRecipientInfo);

const
  ScErrorMessages: array [TScErrorCode] of string = (
    SInternalError, SInvalidInputArgs, SWrongDataFormat,
    SPositiveOverflow, SNegativeUnderflow, SValueHasNoInverse, SInvalidBigIntegerRadix, SNotPositiveExponents,
    SSocketNotConnected, SSocketClosed, SCannotWriteSocketData,
    SInvalidPacketSize, SInvalidPaddingSize, SUnexpectedEOP, SIPCorruptData,
    SBitCountMultiple, SBrokenKey, SKeyNotReady, SStorageNoSet, SNonCertificate,
    SBadKeyAlgorithm, SInvalidServerVersion, SNotCompatibleServerVersion,
    SConnectionTimeout, SOpenChannelError, SClientNotDefined, SConnectionNotDefined,
    SCannotListenPF, SNotDirectChannel, STimeoutSession, SUnsupportedSessionType, SCannotConvert,
    SAuthenticationFailed, SNoPacketReceived, SHostKeyNotVerifed,
    SVerifyHostKeyFailed, SVerifyEncAlgFailed, SVerifyCompressAlgFailed, SVerifyMacAlgFailed,
    SBigKeyLength, SEmptyUsername,
    SKeyNameMissing, SDuplicateKeyName, SUserNameMissing, SDuplicateUserName,
    SCertificateNameMissing, SDuplicateCertificateName, SCertificateNotExists,
    SChangingReadOnlyStorage, SEmptyStorageName, SCannotOpenRegistry,
    SNotCompatibleFormatWithPublicKeyOnly, SNotCompatibleFormatWithPassphrase, SNotCompatibleFormatWithComment,
    SKeyNotPrivate, SCipherNotSupported, SCannotSignData,
    SCSPError, SCertStorageCannotBeChanged, SCannotDecryptData, SDSACannotEncrypt, SNullName,
    SCannotFindCertificate, SNoDistinguishedName, SBadKeyData, SErrorPublicKeyLength,
    SErrorEncryptingData, SErrorSigningData, SErrorVerifyingData, SUnableVerifyCert,
    SObjectNotFound, SObjectAlreadyExists, SKeyPathNotFound, SKeyAuthNotSupported,
    SDistinguishedNameNotFound, SCertificateNotReady, SPrivateKeyNotFound, SWrongCertContext, SUnknownCertFormat,
    SCertKeyCannotBeChanged, SNormalConnectionIsNotSupported, SCannotFindProviderName,
    SIncorrectHashLength, SHashChangedAfterWrite,
    SBigSessionIDLength, SUnableFindCertChain, SCertSignatureNotValid,
    SCertNotValidityPeriod, SCertCANotValid, SCertKeyUsageNotValid,
    SErrorServerKeyExchangeNonExportable, SErrorServerKeyExchangePublicKey,
    SUnknownProtocolVersion, SErrorRequestingIssuer, SErrorRequestingSubject,
    SServerCertificateEmpty, SCertificateMustBePrivate, SHashVerificationNotCorrespond,
    SErrorDecryptionProcess, SErrorHandshakeProcedure,
    SCertificateNotVerified, SFailureAlert,
    SUnknownReplyExtensionType, SUnsupportedAttribute, SUnsupportedBlockMode,
    SUnsupportedExtensionName, SUnsupportedFileAttrData, SUnknownFileType, SUnknownTextHintValue,
    SUnknownSFTPClientVersion, SUnsupportedSFTPOperation, SServerNotSupportSFTP,
    SInvalidFileHandle, SUnknownSFTPServerVersion, SInvalidMessage, SSFTPClientActive,
    SSFTPServerError, SNotAgreeOnProtocol, SErrorWritingShell,
    SCannotSendData, SCannotSendClientData, SWrongHostname, SWrongPort,
    SHostKeysNotFound, SChannelNotDefined, SInvalidOperation, SStreamReadError,
    SNotEnoughData, SUnexpectedPacketType, SUnexpectedPacket, SInvalidMessageLength,
    SInvalidCipherAlgorithm, SInvalidHashAlgorithm, SInvalidPublicKeyAlgorithm,
    SInvalidCompressionAlgorithm, SInvalidKeyExchangeAlgorithm,
    SContentDataNotFound, SSignatureNotFound, SUnknownMGFId,
    SUnknownHashAlgorithm, SUnknownSignatureAlgorithm, SImproperPaddingMode,
    SInvalidIdentifierType, SInvalidRecipientInfo);

implementation

end.

