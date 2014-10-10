unit uROIndyHTTPChannel;

{----------------------------------------------------------------------------}
{ RemObjects SDK Library - Indy Components                                   }
{                                                                            }
{ compiler: Delphi 5 and up, Kylix 2 and up                                  }
{ platform: Win32, Linux                                                     }
{                                                                            }
{ (c)opyright RemObjects Software. all rights reserved.                      }
{                                                                            }
{ Using this code requires a valid license of the RemObjects SDK             }
{ which can be obtained at http://www.remobjects.com.                        }
{----------------------------------------------------------------------------}

{$I RemObjects.inc}

interface

uses
  Classes, uROClientIntf, uROIndyTCPChannel, {IdTCPCLient,} IdHTTP;

type
  { TROIndyHTTPChannel }
  TROIndyHTTPChannel = class(TROCustomIndyTCPChannel, IROTransport, IROTCPTransport, IROHTTPTransport)
  private
    fTargetURL: string;

    function GetIndyClient: TIdHTTP;
    procedure SocketConnected(Sender: TObject);

  protected
    procedure IntDispatch(aRequest, aResponse : TStream); override;
    function CreateIndyClient : TIdTCPClientBaseClass; override;

    { IROTCPTransport }
    function GetClientAddress : string;

    { IROHTTPTransport }
    procedure SetHeaders(const aName, aValue : string);
    function GetHeaders(const aName : string) : string;
    function GetContentType : string;
    procedure SetContentType(const aValue : string);
    function GetUserAgent : string;
    procedure SetUserAgent(const aValue : string);

    procedure SetTargetURL(const Value: string);
    function GetTargetURL: string;

    function GetPathInfo : string;
    function GetLocation : string;
    function GetQueryString: String;
    function GetQueryParameter(const aName: String): String;

  public
    procedure SetPathInfo(const aValue: String);
    procedure CheckProperties; override;
  published
    property IndyClient : TIdHTTP read GetIndyClient;

    property TargetURL : string read GetTargetURL write SetTargetURL;
    property KeepAlive;
    property DisableNagle;
  end;

implementation

uses
  SysUtils, {IdException,} uROClient,
  uRORes, uROHTTPTools, uROClasses, idstackconsts;

{ TROIndyHTTPChannel }
function TROIndyHTTPChannel.CreateIndyClient: TIdTCPClientBaseClass;
begin
  result := TIdHTTP.Create(Self);
  TIdHTTP(result).Request.UserAgent := str_ProductName;
  TIdIndy10HackClient(result).Port := 80;
  TIdIndy10HackClient(result).Host := '127.0.0.1';
  TIdIndy10HackClient(result).OnConnected := SocketConnected;
  TargetURL := '';
end;

function TROIndyHTTPChannel.GetTargetURL: string;
begin
  result := fTargetURL;
end;

procedure TROIndyHTTPChannel.SetTargetURL(const Value: string);
begin
  fTargetURL := Trim(Value)
end;

function TROIndyHTTPChannel.GetIndyClient: TIdHTTP;
begin
  result := TIdHTTP(inherited IndyClient);
end;

procedure TROIndyHTTPChannel.IntDispatch(aRequest, aResponse : TStream);
{$IFNDEF RemObjects_INDY8}
var
  lErrorResponse:Ansistring;
{$ENDIF}
begin
  CheckProperties;
  {$IFDEF DESIGNTIME}
  {$IFDEF MSWINDOWS}
  NoIndyAtDesigntime();
  {$ENDIF MSWINDOWS}
  {$ENDIF DESIGNTIME}

  if GetHeaders('SOAPAction') <> '' then begin
    SetHeaders('SOAPAction','');
  end;

  try
    {$IFNDEF RemObjects_INDY8}
    if KeepAlive then
      IndyClient.HTTPOptions := IndyClient.HTTPOptions + [hoKeepOrigProtocol]
    else
      IndyClient.HTTPOptions := IndyClient.HTTPOptions - [];
    {$ENDIF}
    IndyClient.Post(TargetURL, aRequest, aResponse);
  except
    {$IFDEF RemObjects_INDY8}
    raise
    {$ELSE}
    on E:EIdHTTPProtocolException do begin
      {$IFDEF RemObjects_INDY9}
      if E.ReplyErrorCode <> 500 then raise
      {$ELSE}
      if E.ErrorCode <> 500 then raise
      {$ENDIF}

      else begin
        // Indy raises exceptions when HTTP headers contain HTTP/1.0 500 Internal Server Error
        // We want to continue processing instead
        aResponse.Size := 0; // Just in case
        lErrorResponse := {$IFDEF UNICODE}WideStringToAnsiString{$ENDIF} (E.ErrorMessage);
        aResponse.Write(lErrorResponse[1],Length(lErrorResponse));
        aResponse.Seek(0,soFromBeginning);
      end;
    end
    {$ENDIF}
  end;
end;

function TROIndyHTTPChannel.GetHeaders(const aName: string): string;
begin
  {$IFDEF RemObjects_INDY8}
  result := GetHeaderValue(IndyClient.Request.ExtraHeaders, aName);
  {$ELSE}
  result := GetHeaderValue(IndyClient.Request.RawHeaders, aName);
  {$ENDIF}
end;

procedure TROIndyHTTPChannel.SetHeaders(const aName, aValue: string);
begin
  {$IFDEF RemObjects_INDY8}
  SetHeaderValue(IndyClient.Request.ExtraHeaders, aName, aValue);
  {$ELSE}
  SetHeaderValue(IndyClient.Request.CustomHeaders, aName, aValue);
  {$ENDIF}
end;

function TROIndyHTTPChannel.GetContentType: string;
begin
  result := IndyClient.Request.ContentType;
end;

procedure TROIndyHTTPChannel.SetContentType(const aValue: string);
begin
  IndyClient.Request.ContentType := aValue;
end;

function TROIndyHTTPChannel.GetUserAgent: string;
begin
  result := IndyClient.Request.UserAgent;
end;

procedure TROIndyHTTPChannel.SetUserAgent(const aValue: string);
begin
  IndyClient.Request.UserAgent := aValue;
end;

function TROIndyHTTPChannel.GetClientAddress: string;
begin
  result := '';
end;

function TROIndyHTTPChannel.GetPathInfo: string;
begin
  result := '';
end;

function TROIndyHTTPChannel.GetLocation: string;
begin
  result := ''
end;

function TROIndyHTTPChannel.GetQueryString: String;
begin
  result := '';
end;

procedure TROIndyHTTPChannel.SetPathInfo(const aValue: String);
begin
  // do nothing; server side only
end;

procedure TROIndyHTTPChannel.CheckProperties;
begin
  inherited;
end;

function TROIndyHTTPChannel.GetQueryParameter(const aName: String): String;
begin
  result := '';
end;

procedure TROIndyHTTPChannel.SocketConnected(Sender: TObject);
begin
  if DisableNagle then begin
    {$IFDEF RemObjects_INDY8}
    IndyClient.Binding.SetSockOpt(Id_IPPROTO_TCP, Id_TCP_NODELAY, PChar(@Id_SO_True), SizeOf(Id_SO_True));
    {$ELSE}
      {$IFDEF RemObjects_INDY9}
      IndyClient.Socket.Binding.SetSockOpt(Id_IPPROTO_TCP, Id_TCP_NODELAY, PChar(@Id_SO_True), SizeOf(Id_SO_True));
      {$ELSE}
      IndyClient.Socket.Binding.SetSockOpt(Id_IPPROTO_TCP, Id_TCP_NODELAY, Id_SO_True);
      {$ENDIF}
    {$ENDIF}
  end;
end;

initialization
  RegisterTransportChannelClass(TROIndyHTTPChannel);

finalization
  UnRegisterTransportChannelClass(TROIndyHTTPChannel);

end.
