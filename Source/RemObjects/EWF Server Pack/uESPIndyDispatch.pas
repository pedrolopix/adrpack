unit uESPIndyDispatch;

{----------------------------------------------------------------------------}
{ RemObjects EWF Server Pack 2.0 - Indy Library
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

{ Contributors:
     parts of this unit have been adapted from Dave Nottage's original work who has
     authorized RemObjects Software for the use of its work.
     More information on Dave Nottage and a little bio can be found on the TeamRO
     page at http://www.remobjects.com }

uses
  { VCL }Classes, HTTPApp, SysUtils, SyncObjs, Forms,
  { Indy }{$IFDEF EWFServerPack_INDY8}IdHTTPServer, {$ELSE}IdCustomHTTPServer, IdIOHandlerSocket, {$ENDIF}
  IdTCPServer,
  { RO }uESPCore, uESPConsts;

type
  {$IFDEF EWFServerPack_INDY8}
  TIdCustomHttpServer = TIdHttpServer;
  {$ENDIF}

  {------------ TESPIndyHTTPRequest ------------}
  TESPIndyHTTPRequest = class(TWebRequest)
  protected
    fRequestInfo: TIdHTTPRequestInfo;
    fResponseInfo: TIdHTTPResponseInfo;
    fThread: TIdPeerThread;
    fClientCursor: integer;

    function GetDateVariable(anIndex: integer): TDateTime; override;
    function GetintegerVariable(anIndex: integer): integer; override;
    function GetStringVariable(anIndex: integer): string; override;

  public
    constructor Create(aThread: TIdPeerThread;
      aRequestInfo: TIdHTTPRequestInfo;
      aResponseInfo: TIdHTTPResponseInfo);

    function GetFieldByName(const Name: string): string; override;
    function ReadClient(var Buffer; Count: integer): integer; override;
    function ReadString(Count: integer): string; override;
    function TranslateURI(const URI: string): string; override;
    function WriteClient(var Buffer; Count: integer): integer; override;
    function WriteHeaders(StatusCode: integer; const ReasonString, Headers: string): boolean; override;
    function WriteString(const Value: string): boolean; override;
  end;

  {------------ TESPIndyHTTPResponse ------------}
  TESPIndyHTTPResponse = class(TWebResponse)
  protected
    fContent: string;
    fRequestInfo: TIdHTTPRequestInfo;
    fResponseInfo: TIdHTTPResponseInfo;
    fSent: boolean;
    fThread: TIdPeerThread;

    function GetContent: string; override;
    function GetDateVariable(anIndex: integer): TDateTime; override;
    function GetStatusCode: integer; override;
    function GetintegerVariable(anIndex: integer): integer; override;
    function GetLogMessage: string; override;
    function GetStringVariable(anIndex: integer): string; override;
    procedure SetContent(const Value: string); override;
    procedure SetContentStream(Value: TStream); override;
    procedure SetStatusCode(Value: integer); override;
    procedure SetStringVariable(anIndex: integer; const Value: string); override;
    procedure SetDateVariable(anIndex: integer; const Value: TDateTime); override;
    procedure SetintegerVariable(anIndex: integer; Value: integer); override;
    procedure SetLogMessage(const Value: string); override;

    procedure MoveCookiesAndCustomHeaders;

  public
    constructor Create(AHTTPRequest: TWebRequest;
      aThread: TIdPeerThread;
      aRequestInfo: TIdHTTPRequestInfo;
      aResponseInfo: TIdHTTPResponseInfo);

    procedure SendRedirect(const URI: string); override;
    procedure SendResponse; override;
    procedure SendStream(AStream: TStream); override;
    function Sent: boolean; override;
  end;

  {------------ TESPIdHTTPServer ------------}
  TESPIdHTTPServer = class(TIdCustomHTTPServer)
  protected

    function GetActive: boolean;
  public
    constructor Create(AOwner: TComponent); override;

    property OnCommandGet;

    procedure IndySetActive(Value: boolean);

  published
    property Active: boolean read GetActive; // Hides it
  end;

  {------------ TESPIndyHTTPServer ------------}
  TESPIndyHTTPServer = class(TESPEWFServer)
  private
    fHTTPServer: TESPIdHTTPServer;

    procedure DoCommandGet(aThread: TIdPeerThread;
      aRequestInfo: TIdHTTPRequestInfo;
      aResponseInfo: TIdHTTPResponseInfo);

  protected
    function CreateInternalServer: TComponent; override;

    function GetActive: boolean; override;
    procedure InternalStart; override;
    procedure InternalStop; override;

    function GetPort: integer; override;
    procedure SetPort(const Value: integer); override;

  end;

implementation

uses
  { Indy }IdException, {$IFDEF EWFServerPack_INDY8}{$ELSE}IdHTTPHeaderInfo, IdCookie, IdCookieManager, {$ENDIF}IdGlobal,
  { VCL }Math;

{ TESPIndyHTTPRequest }

constructor TESPIndyHTTPRequest.Create(aThread: TIdPeerThread; aRequestInfo: TIdHTTPRequestInfo; aResponseInfo: TIdHTTPResponseInfo);
var
  i: integer;
begin
  fThread := aThread;
  fRequestInfo := aRequestInfo;
  fResponseInfo := aResponseInfo;

  inherited Create;

  fClientCursor := 0;
  for i := 0 to (aRequestInfo.Cookies.Count - 1) do
    CookieFields.Add(aRequestInfo.Cookies[i].ClientCookie);
end;

function TESPIndyHTTPRequest.GetDateVariable(anIndex: integer): TDateTime;
var
  value: string;
begin
  value := GetStringVariable(anIndex);
  if (Length(value) > 0) then
    result := ParseDate(value)
  else
    result := -1;
end;

function TESPIndyHTTPRequest.GetintegerVariable(anIndex: integer): integer;
begin
  result := StrToIntDef(GetStringVariable(anIndex), -1)
end;

function TESPIndyHTTPRequest.GetStringVariable(anIndex: integer): string;
var
  s: string;
begin
  case anIndex of
    INDEX_Method: result := fRequestInfo.Command;
    INDEX_ProtocolVersion: result := fRequestInfo.Version;
    INDEX_URL: result := fRequestInfo.Document;
    INDEX_Query: result := fRequestInfo.UnparsedParams;
    INDEX_PathInfo: result := fRequestInfo.Document;
    INDEX_PathTranslated: result := fRequestInfo.Document;
    INDEX_CacheControl: result := GetFieldByName('CACHE_CONTESPL');
    INDEX_Date: result := GetFieldByName('DATE');
    INDEX_Accept: result := fRequestInfo.Accept;
    INDEX_From: result := fRequestInfo.From;
    INDEX_Host: begin
        s := fRequestInfo.Host;
        result := Fetch(s, ':');
      end;
    INDEX_IfModifiedSince: result := GetFieldByName('IF_MODIFIED_SINCE');
    INDEX_Referer: result := fRequestInfo.Referer;
    INDEX_UserAgent: result := fRequestInfo.UserAgent;
    INDEX_ContentEncoding: result := fRequestInfo.ContentEncoding;
    INDEX_ContentType: result := fRequestInfo.ContentType;
    INDEX_ContentLength: result := IntToStr(Length(fRequestInfo.UnparsedParams));
    INDEX_ContentVersion: result := GetFieldByName('CONTENT_VERSION');
    INDEX_DerivedFrom: result := GetFieldByName('DERIVED_FROM');
    INDEX_Expires: result := GetFieldByName('EXPIRES');
    INDEX_Title: result := GetFieldByName('TITLE');
    INDEX_RemoteAddr: result := fRequestInfo.RemoteIP;
    INDEX_RemoteHost: result := GetFieldByName('REMOTE_HOST');
    INDEX_ScriptName: result := '';
    INDEX_ServerPort: begin
        result := fRequestInfo.Host;
        Fetch(result, ':');
        if (Length(result) = 0) then result := IntToStr(TIdIOHandlerSocket(fThread.Connection.IOHandler).Binding.Port);
      end;
    INDEX_Content: result := fRequestInfo.UnparsedParams;
    INDEX_Connection: result := GetFieldByName('CONNECTION');
    INDEX_Cookie: result := fRequestInfo.RawHeaders.Values['Cookie'];
    INDEX_Authorization: result := GetFieldByName('AUTHORIZATION');

  else
    result := '';
  end;
end;

function TESPIndyHTTPRequest.GetFieldByName(const Name: string): string;
begin
  result := fRequestInfo.RawHeaders.Values[Name];
end;

function TESPIndyHTTPRequest.ReadClient(var Buffer; Count: integer): integer;
begin
  result := Min(Count, length(fRequestInfo.UnparsedParams)) - fClientCursor;

  if (result > 0) then begin
    Move(fRequestInfo.UnparsedParams[fClientCursor + 1], Buffer, result);
    Inc(fClientCursor, result);
  end
  else
    result := 0;
end;

function TESPIndyHTTPRequest.ReadString(Count: integer): string;
var
  ln: integer;
begin
  ln := Min(Count, length(fRequestInfo.UnparsedParams)) - fClientCursor;

  if (ln > 0) then begin
    result := copy(fRequestInfo.UnparsedParams, fClientCursor, ln);
    inc(fClientCursor, ln);
  end
  else
    result := '';
end;

function TESPIndyHTTPRequest.TranslateURI(const URI: string): string;
begin
  result := URI; // TODO: fix this
end;

function TESPIndyHTTPRequest.WriteHeaders(StatusCode: integer; const ReasonString, Headers: string): boolean;
begin
  fResponseInfo.ResponseNo := StatusCode;
  fResponseInfo.ResponseText := ReasonString;
  fResponseInfo.CustomHeaders.Add(Headers);
  fResponseInfo.WriteHeader;
  result := True;
end;

function TESPIndyHTTPRequest.WriteString(const Value: string): boolean;
begin
  WriteClient(PChar(Value)^, Length(Value));
  result := True;
end;

function TESPIndyHTTPRequest.WriteClient(var Buffer; Count: integer): integer;
begin
  fThread.Connection.WriteBuffer(Buffer, Count);
  result := Count;
end;

{ TESPIndyHTTPResponse }

constructor TESPIndyHTTPResponse.Create(AHTTPRequest: TWebRequest; aThread: TIdPeerThread; aRequestInfo: TIdHTTPRequestInfo; aResponseInfo: TIdHTTPResponseInfo);
begin
  fThread := aThread;
  fRequestInfo := aRequestInfo;
  fResponseInfo := aResponseInfo;

  inherited Create(AHTTPRequest);

  if (Length(FHTTPRequest.ProtocolVersion) = 0) then Version := '1.0';

  StatusCode := 200;
  LastModified := -1;
  Expires := -1;
  Date := -1;
  ContentType := 'text/html';
end;

function TESPIndyHTTPResponse.GetContent: string;
begin
  result := fResponseInfo.ContentText;
end;

function TESPIndyHTTPResponse.GetLogMessage: string;
begin
  result := '';
end;

function TESPIndyHTTPResponse.GetStatusCode: integer;
begin
  result := fResponseInfo.ResponseNo;
end;

function TESPIndyHTTPResponse.GetDateVariable(anIndex: integer): TDateTime;
begin
  Result := 0; // to keep the warnings away;
  case anIndex of
    INDEX_RESP_Date: result := fResponseInfo.Date;
    INDEX_RESP_Expires: result := fResponseInfo.Expires;
    INDEX_RESP_LastModified: result := fResponseInfo.LastModified;
  else
    InvalidIndexError(anIndex);
  end;
end;

procedure TESPIndyHTTPResponse.SetDateVariable(anIndex: integer; const Value: TDateTime);
begin
  case anIndex of
    INDEX_RESP_Date: fResponseInfo.Date := Value;
    INDEX_RESP_Expires: fResponseInfo.Expires := Value;
    INDEX_RESP_LastModified: fResponseInfo.LastModified := Value;

  else
    InvalidIndexError(anIndex);
  end;
end;

function TESPIndyHTTPResponse.GetintegerVariable(anIndex: integer): integer;
begin
  Result := 0; // to keep the warnings away;
  case anIndex of
    INDEX_RESP_ContentLength: result := fResponseInfo.ContentLength;
  else
    InvalidIndexError(anIndex);
  end;
end;

procedure TESPIndyHTTPResponse.SetintegerVariable(anIndex, Value: integer);
begin
  case anIndex of
    INDEX_RESP_ContentLength: fResponseInfo.ContentLength := Value;

  else
    InvalidIndexError(anIndex);
  end;
end;

function TESPIndyHTTPResponse.GetStringVariable(anIndex: integer): string;
begin
  case anIndex of
    INDEX_RESP_Version: result := fRequestInfo.Version;
    INDEX_RESP_ReasonString: result := fResponseInfo.ResponseText;
    INDEX_RESP_Server: result := fResponseInfo.Server;
    INDEX_RESP_WWWAuthenticate: result := fResponseInfo.WWWAuthenticate.Text;
    INDEX_RESP_Realm: result := fResponseInfo.AuthRealm;
    INDEX_RESP_Allow: result := fResponseInfo.CustomHeaders.Values['Allow'];
    INDEX_RESP_Location: result := fResponseInfo.Location;
    INDEX_RESP_ContentEncoding: result := fResponseInfo.ContentEncoding;
    INDEX_RESP_ContentType: result := fResponseInfo.ContentType;
    INDEX_RESP_ContentVersion: result := fResponseInfo.ContentVersion;
    INDEX_RESP_DerivedFrom: result := fResponseInfo.CustomHeaders.Values['Derived-From'];
    INDEX_RESP_Title: result := fResponseInfo.CustomHeaders.Values['Title'];

  else
    InvalidIndexError(anIndex);
  end;
end;

procedure TESPIndyHTTPResponse.SetStringVariable(anIndex: integer; const Value: string);
begin
  case anIndex of
    //INDEX_RESP_Version          :  InvalidIndexError(anIndex);
    INDEX_RESP_ReasonString: fResponseInfo.ResponseText := Value;
    INDEX_RESP_Server: fResponseInfo.Server := Value;
    INDEX_RESP_WWWAuthenticate: fResponseInfo.WWWAuthenticate.Text := Value;
    INDEX_RESP_Realm: fResponseInfo.AuthRealm := Value;
    INDEX_RESP_Allow: fResponseInfo.CustomHeaders.Values['Allow'] := Value;
    INDEX_RESP_Location: fResponseInfo.Location := Value;
    INDEX_RESP_ContentEncoding: fResponseInfo.ContentEncoding := Value;
    INDEX_RESP_ContentType: fResponseInfo.ContentType := Value;
    INDEX_RESP_ContentVersion: fResponseInfo.ContentVersion := Value;
    INDEX_RESP_DerivedFrom: fResponseInfo.CustomHeaders.Values['Derived-From'] := Value;
    INDEX_RESP_Title: fResponseInfo.CustomHeaders.Values['Title'] := Value;

  else
    InvalidIndexError(anIndex);
  end;
end;

procedure TESPIndyHTTPResponse.SendRedirect(const URI: string);
begin
  fSent := True;
  MoveCookiesAndCustomHeaders;
  fResponseInfo.Redirect(URI);
end;

procedure TESPIndyHTTPResponse.SendResponse;
begin
  fSent := True;
  // Reset to -1 so Indy will auto set it

  fResponseInfo.ContentLength := -1;
  MoveCookiesAndCustomHeaders;
  fResponseInfo.WriteContent;
end;

procedure TESPIndyHTTPResponse.SendStream(AStream: TStream);
begin
  fThread.Connection.WriteStream(AStream);
end;

function TESPIndyHTTPResponse.Sent: boolean;
begin
  result := fSent;
end;

procedure TESPIndyHTTPResponse.SetContent(const Value: string);
begin
  fResponseInfo.ContentText := Value;
  fResponseInfo.ContentLength := Length(Value);
end;

procedure TESPIndyHTTPResponse.SetLogMessage(const Value: string);
begin
end;

procedure TESPIndyHTTPResponse.SetStatusCode(Value: integer);
begin
  fResponseInfo.ResponseNo := Value;
end;

procedure TESPIndyHTTPResponse.SetContentStream(Value: TStream);
begin
  inherited;
  fResponseInfo.ContentStream := Value;
end;

procedure TESPIndyHTTPResponse.MoveCookiesAndCustomHeaders;
var
  i: integer;
begin
  for i := 0 to (Cookies.Count - 1) do
    with fResponseInfo.Cookies.Add do
      CookieText := Cookies[i].HeaderValue;

  fResponseInfo.CustomHeaders.Clear;
  for i := 0 to (CustomHeaders.Count - 1) do
    fResponseInfo.CustomHeaders.Values[CustomHeaders.Names[i]] := CustomHeaders.Values[CustomHeaders.Names[i]];
end;

{ TESPIdHTTPServer }

constructor TESPIdHTTPServer.Create(AOwner: TComponent);
begin
  inherited;

  fOkToProcessCommand := True;
end;

function TESPIdHTTPServer.GetActive: boolean;
begin
  result := inherited Active;
end;

procedure TESPIdHTTPServer.IndySetActive(Value: boolean);
begin
  inherited Active := Value;
end;

{ TESPIndyHTTPServer }

function TESPIndyHTTPServer.CreateInternalServer: TComponent;
begin
  result := TESPIdHTTPServer.Create(Self);

  fHTTPServer := TESPIdHTTPServer(result);
  fHTTPServer.DefaultPort := 8099;
  fHTTPServer.OnCommandGet := DoCommandGet;
end;

procedure TESPIndyHTTPServer.DoCommandGet(aThread: TIdPeerThread;
  aRequestInfo: TIdHTTPRequestInfo; aResponseInfo: TIdHTTPResponseInfo);
var
  request: TESPIndyHTTPRequest;
  response: TESPIndyHTTPResponse;
begin
  request := nil;
  response := nil;

  try
    aRequestInfo.ProcessHeaders;
    request := TESPIndyHTTPRequest.Create(aThread, aRequestInfo, aResponseInfo);
    response := TESPIndyHTTPResponse.Create(request, aThread, aRequestInfo, aResponseInfo);

    aResponseInfo.FreeContentStream := FALSE; // WebBroker frees it

    HandleRequest(request, response); // Invokes the main thing
  finally
    FreeAndNil(response);
    FreeAndNil(request);
  end;
end;

function TESPIndyHTTPServer.GetActive: boolean;
begin
  result := fHTTPServer.Active;
end;

function TESPIndyHTTPServer.GetPort: integer;
begin
  result := fHTTPServer.DefaultPort;
end;

procedure TESPIndyHTTPServer.InternalStart;
begin
  fHTTPServer.IndySetActive(TRUE);
end;

procedure TESPIndyHTTPServer.InternalStop;
begin
  fHTTPServer.IndySetActive(FALSE);
end;

procedure TESPIndyHTTPServer.SetPort(const Value: integer);
begin
  fHTTPServer.DefaultPort := Value;
end;

initialization
  RegisterESPServerClass(TESPIndyHTTPServer);

end.

