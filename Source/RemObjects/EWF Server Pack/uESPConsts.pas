unit uESPConsts;

{----------------------------------------------------------------------------}
{ RemObjects EWF Server Pack 2.0 - Core Library
{
{ compiler: Delphi 6 and up
{ platform: Win32
{
{ (c)opyright RemObjects Software. All rights reserved.
{
{ Using this code requires a valid license of RemObjects EWF Server Pack 2.0
{ which can be obtained at http://www.remobjects.com.
{----------------------------------------------------------------------------}

{$INCLUDE EWFServerPack.inc}

interface

uses SysUtils;

type
  ESPInvalidIndex = class(Exception);
  ESPInvalidOp = class(Exception);
  ESPInterceptorAlreadyPresent = class(Exception);
  ESPTableDirBrowserAlreadyPresent = class(Exception);

resourcestring
  ProductNameStr = 'EWF Server Pack';

  str_ServerSource = 'SERVER';
  str_Started = 'Started';
  str_Stopped = 'Stopped';
  str_Port = 'Port';

  err_InvalidIndex = 'Invalid index %d';

  //DirBrowsing
  rsDirectory = '[Directory]';

const
  StatusInfoStr: array[boolean] of string = (str_Stopped, str_Started);

  EWFCookieName = 'EWOSessionID';

  ESPRCFileName = 'ESPScript.rc';
  ESPRESFileName = 'ESPScript.res';

  ESP_ResourceName = 'ESP_Resources';
  ESP_DefaultSite = 'Default';

  INDEX_RESP_Version = 0;
  INDEX_RESP_ReasonString = 1;
  INDEX_RESP_Server = 2;
  INDEX_RESP_WWWAuthenticate = 3;
  INDEX_RESP_Realm = 4;
  INDEX_RESP_Allow = 5;
  INDEX_RESP_Location = 6;
  INDEX_RESP_ContentEncoding = 7;
  INDEX_RESP_ContentType = 8;
  INDEX_RESP_ContentVersion = 9;
  INDEX_RESP_DerivedFrom = 10;
  INDEX_RESP_Title = 11;

  INDEX_RESP_ContentLength = 0;

  INDEX_RESP_Date = 0;
  INDEX_RESP_Expires = 1;
  INDEX_RESP_LastModified = 2;

  INDEX_Method = 0;
  INDEX_ProtocolVersion = 1;
  INDEX_URL = 2;
  INDEX_Query = 3;
  INDEX_PathInfo = 4;
  INDEX_PathTranslated = 5;
  INDEX_CacheControl = 6;
  INDEX_Date = 7;
  INDEX_Accept = 8;
  INDEX_From = 9;
  INDEX_Host = 10;
  INDEX_IfModifiedSince = 11;
  INDEX_Referer = 12;
  INDEX_UserAgent = 13;
  INDEX_ContentEncoding = 14;
  INDEX_ContentType = 15;
  INDEX_ContentLength = 16;
  INDEX_ContentVersion = 17;
  INDEX_DerivedFrom = 18;
  INDEX_Expires = 19;
  INDEX_Title = 20;
  INDEX_RemoteAddr = 21;
  INDEX_RemoteHost = 22;
  INDEX_ScriptName = 23;
  INDEX_ServerPort = 24;
  INDEX_Content = 25;
  INDEX_Connection = 26;
  INDEX_Cookie = 27;
  INDEX_Authorization = 28;

  //ESPDirBrowser
  cESPImageVirtualDir = '/ESPImages';

procedure InvalidIndexError(anIndex: integer);

implementation

procedure InvalidIndexError(anIndex: integer);
begin
  raise ESPInvalidIndex.CreateFmt(err_InvalidIndex, [anIndex]);
end;

end.

