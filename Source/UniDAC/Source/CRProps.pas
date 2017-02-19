
//////////////////////////////////////////////////
//  DB Access Components
//  Copyright © 1998-2016 Devart. All right reserved.
//  Core Properties
//  Created:            27.05.15
//////////////////////////////////////////////////

{$I Dac.inc}

unit CRProps;

interface

const
// Props
  prUsername           = 1;  // char*
  prPassword           = 2;  // char*
  prServer             = 3;  // char*
  prConnectionTimeout  = 4;  // integer
  prAutoCommit         = 5;  // bool
  prSQL                = 6;  // char*
  prScanParams         = 7;  // bool
  prSQLType            = 8;  // integer
  prRowsProcessed      = 9;  // integer

  prUniDirectional     = 10; // bool
  prFetchRows          = 11; // integer
  prFetchAll           = 12; // bool
  prLongStrings        = 14; // bool
  prFlatBuffers        = 15; // bool
  prConvertEOL         = 16; // bool
  prIndexFieldNames    = 17; // char*
{$IFDEF HAVE_COMPRESS}
  prCompressBlobMode   = 18; // TCompressBlobMode
{$ENDIF}
  prDisconnectedMode   = 19; // bool
  prDisableParamScan   = 20; // bool
  prQuoteNames         = 21; // bool

  prIsolationLevel     = 22; // TCRIsolationLevel
  prTransactionReadOnly= 23; // bool
  prDatabase           = 24; // string
  prPort               = 25; // integer
  prMaxStringSize      = 26; // integer
  prEnableBCD          = 27; // bool
  prEnableFmtBCD       = 28; // bool
  prCanReadParams      = 29; // boolean
  prReadOnly           = 30; // boolean
  prIsStoredProc       = 31; // boolean
  prIsSelectParams     = 32; // boolean   // for MySQL stored proc
  prLockFetchAll       = 33; // boolean;
  prDefaultSortType    = 34; // TSortType
  prLastInsertId       = 35; // int64
  prFieldsAsString     = 36; // boolean
  prExtendedFieldsInfo = 37; // boolean
  prDefaultValues      = 38; // boolean
  prFieldsOrigin       = 39; // boolean
  prUseDescribeParams  = 40; // boolean
  prRoAfterUpdate      = 41; // boolean
  prEncryptedFields    = 42; // string

  // HTTP
  prUseHttp            = 50; // boolean
  prHttpUrl            = 51; // string
  prHttpUsername       = 52; // string
  prHttpPassword       = 53; // string
  prProxyHostname      = 54; // string
  prProxyPort          = 55; // integer
  prProxyUsername      = 56; // string
  prProxyPassword      = 57; // string

  // SSL
  prUseSSL             = 60; // boolean
  prSSLCA              = 61; // string
  prSSLCert            = 62; // string
  prSSLKey             = 63; // string
  prSSLCipher          = 64; // string

  // SSH
  prUseSSH             = 70; // boolean
  prSSHHostname        = 71; // string
  prSSHPort            = 72; // integer
  prSSHUsername        = 73; // string
  prSSHPassword        = 74; // string
  prSSHClientKey       = 75; // string
  prSSHServerKey       = 76; // string

  prIPVersion          = 80; // TCRIPVersion
  prFullRefresh        = 81; // boolean
  prSetFieldsReadOnly  = 82; // boolean
  prKeyFields          = 83; // string
  prUpdatingTable      = 84; // string
  prKeySequence        = 85; // string
  prPrefetchedFields   = 86; // string
  prLiveBlockOnSmartFetch = 87; // boolean
  prParamsProcessed    = 88; // integer
  prCommandTimeout     = 89; // integer
  prUseUnicode         = 90; // boolean
  prInsertAllSetFields = 91; // boolean
  prNonBlocking        = 92; // boolean;

implementation

end.
