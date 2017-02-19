unit tdsprovider10; 

{$I Tds.inc}

interface

uses
{$IFDEF USE_SSL}
  TdsAlgorithmSupportUni, 
  TdsBridgeUni, 
  TdsASN1Uni, 
  TdsCipherSuitesUni,
  TdsClientHandshakeLayerUni, 
  TdsCertificateConstsUni, 
  TdsOidsUni, 
  TdsHMACUni,
  TdsLayersUni, 
  TdsMD5SHA1CSPUni,
  TdsReaderWriterUni,
  TdsReceiveBufferUni,
  TdsSSL3ClientHandshakeLayerUni,
  TdsSSLConstsUni,
  TdsSSLMessagesUni,
  TdsSSLTypesUni,
  TdsTLS1ClientHandshakeLayerUni,
  TdsUtilsUni,
{$ENDIF}
  TdsConstsUni, 
  TdsTypesUni, 
  TdsNetUni, 
  TdsPacketsUni, 
  TdsProtocolUni, 
  TdsClassesUni;

implementation

end.
