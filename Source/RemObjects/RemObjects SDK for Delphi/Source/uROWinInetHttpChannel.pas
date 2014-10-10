unit uROWinInetHttpChannel;

{----------------------------------------------------------------------------}
{ RemObjects SDK Library - Core Library                                      }
{                                                                            }
{ compiler: Delphi 5 and up                                                 }
{ platform: Win32                                                            }
{                                                                            }
{ (c)opyright RemObjects Software. all rights reserved.                      }
{                                                                            }
{ Using this code requires a valid license of the RemObjects SDK             }
{ which can be obtained at http://www.remobjects.com.                        }
{----------------------------------------------------------------------------}

{$I RemObjects.inc}

interface

uses
  Classes, WinInet,
  uRORes, uROClient, uROClientIntf, Windows;

const
  DEFAULT_TIMEOUT = 1000 * 60 * 10; // default value = 10 Minutes

type
  { TLogin }
  TROLogin = class(TPersistent)
  private
     fUsername,
     fPassword: string;
  public
    procedure Assign(Source: TPersistent); override;

  published
    property Username:string read fUsername write fUsername;
    property Password:string read fPassword write fPassword;
  end;

  TAfterAttemptConnectEvent = procedure (Sender: TObject; var aAttemptConnectResult: DWORD) of object;
  TWinInetAfterOpenRequestEvent = procedure (Sender: TObject; aHandle: HINTERNET) of object;
  { TROWinInetHTTPChannel }
  TROWinInetAccessType = (atPreconfig,atDirect,atProxy,atPreconfig_with_no_autoproxy);
  TROWinInetHTTPChannel = class(TROTransportChannel, IROTransport, IROTCPTransport, IROHTTPTransport)
  private
    fUserAgent:String;
    fTargetUrl:string;
    fStoreConnected:boolean;
    fKeepConnection:boolean;

    fHeaders: String;

    fInetConnect: HINTERNET;
    fInetRoot: HINTERNET;
    fUrlScheme: Integer;
    fUrlHost: string;
    fUrlSite: string;
    fUrlPort: Integer;
    fLogin: TROLogin;
    fAfterConnect: TNotifyEvent;
    fTrustInvalidCA: boolean;  // True means disable check for valid SSL/PCT-based certificates.
    fTimeOut: integer;         // Request TimeOut value.
    fAttemptToConnect: Boolean;
    fInitializeAutoProxy: Boolean;
    fOnAfterAttemptConnect: TAfterAttemptConnectEvent;
    fOnBeforeOpenRequest: TNotifyEvent;
    fOnAfterOpenRequest: TWinInetAfterOpenRequestEvent;
    fOnBeforeOpenConnection: TNotifyEvent;
    fProxyLogin: TROLogin;
    FAccessType: TROWinInetAccessType;
    fSuppressErrorDialogs: boolean;
    procedure SetConnected(iValue:boolean);
    function GetConnected:boolean;
    procedure SetLogin(const Value: TROLogin);

    function SendData(iData:TStream):hInternet;

    procedure Check(Error: Boolean);
    procedure ReceiveData(iRequest:hInternet; ioData:TStream);

    function AllowInvalidCA(InetConnect: HINTERNET; dwInetStatus: DWord): DWord;
    function CheckInetError(InetConnect: HINTERNET; dwInetStatus: DWord): DWord;
    procedure SetProxyLogin(const Value: TROLogin);
    procedure SetAccessType(const Value: TROWinInetAccessType);
  protected
    procedure IntDispatch(aRequest, aResponse : TStream); override;

    { IROTransport }
    function GetTransportObject : TObject; override;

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
    function GetTargetURL:string;

    function GetPathInfo : string;
    function GetLocation : string;
    function GetQueryString: String;
    procedure SetPathInfo(const aValue: String);
    function GetQueryParameter(const aName: String): String;

    procedure TriggerAfterConnect;

  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure CheckProperties; override;

    procedure Assign(aSource : TPersistent); override;

    property InetConnect: HINTERNET read fInetConnect;
    property InetRoot: HINTERNET read fInetRoot;
  published
    property UserAgent:string read GetUserAgent write SetUserAgent;

    property TargetURL : string read fTargetURL write SetTargetURL;
    property Login:TROLogin read fLogin write SetLogin;
    property StoreConnected:boolean read fStoreConnected write fStoreConnected default false;
    property Connected:boolean read GetConnected write SetConnected stored fStoreConnected default false;
    property KeepConnection:boolean read fKeepConnection write fKeepConnection default false;

    property ProxyLogin: TROLogin read fProxyLogin write SetProxyLogin;

    property Timeout: Integer read fTimeout write fTimeout default DEFAULT_TIMEOUT;
    property AfterConnect:TNotifyEvent read fAfterConnect Write fAfterConnect;
    property AttemptToConnect: Boolean read fAttemptToConnect write fAttemptToConnect default true;
    property OnAfterOpenRequest: TWinInetAfterOpenRequestEvent read fOnAfterOpenRequest write fOnAfterOpenRequest;
    property OnBeforeOpenRequest: TNotifyEvent read fOnBeforeOpenRequest write fOnBeforeOpenRequest;
    property OnBeforeOpenConnection: TNotifyEvent read fOnBeforeOpenConnection write fOnBeforeOpenConnection;
    property OnProgress;
    property OnAfterAttemptConnect: TAfterAttemptConnectEvent read FOnAfterAttemptConnect write FOnAfterAttemptConnect;
    property InitializeAutoProxy: Boolean read fInitializeAutoProxy write fInitializeAutoProxy default false;
    property AccessType: TROWinInetAccessType read FAccessType write SetAccessType default atPreconfig;
    property SuppressErrorDialogs: boolean read fSuppressErrorDialogs write fSuppressErrorDialogs default false;
    property TrustInvalidCA: Boolean read fTrustInvalidCA write fTrustInvalidCA;
  published
    property SynchronizedProbing;
    property OnSendStream;
    property OnReceiveStream;
    property ServerLocators;
    property DispatchOptions;
    property OnServerLocatorAssignment;
    property ProbeServers;
    property ProbeFrequency;
    property OnBeforeProbingServers;
    property OnAfterProbingServers;
    property OnBeforeProbingServer;
    property OnAfterProbingServer;
    property OnLoginNeeded;
  end;

resourcestring
  sxInvalidURLformat = 'Invalid URL format';
  
implementation

uses SysUtils, uROHTTPTools, uROClasses;

const
  INTERNET_ERROR_MASK_COMBINED_SEC_CERT                 = $2;
  const_WinInetErrorCode_MIN                            = INTERNET_ERROR_BASE + 1;
  const_WinInetErrorCode_MAX                            = ERROR_INTERNET_FAILED_DUETOSECURITYCHECK;

  ERROR_INTERNET_FORTEZZA_LOGIN_NEEDED                  = (INTERNET_ERROR_BASE + 54);
  ERROR_INTERNET_SEC_CERT_ERRORS                        = (INTERNET_ERROR_BASE + 55);
  ERROR_INTERNET_SEC_CERT_NO_REV                        = (INTERNET_ERROR_BASE + 56);
  ERROR_INTERNET_SEC_CERT_REV_FAILED                    = (INTERNET_ERROR_BASE + 57);
  ERROR_INTERNET_CONNECTION_ABORTED                     = (INTERNET_ERROR_BASE + 30);

{ TROWinInetHTTPChannel }

procedure TROWinInetHTTPChannel.Check(Error: Boolean);
var ErrCode:integer;
    S:string;
begin
  ErrCode := getlasterror;
  if Error and (ErrCode <> 0) then begin
    SetLength(S, 256);
    if FormatMessage(FORMAT_MESSAGE_FROM_HMODULE, Pointer(GetModuleHandle('wininet.dll')), ErrCode, 0, PChar(S), Length(S), nil) > 0 then begin;
      SetLength(S, StrLen(PChar(S)));
      while (Length(S) > 0) and CharInSet(S[Length(S)], [#10, #13]) do SetLength(S, Length(S) - 1);
      raise EROException.Create(S);
    end
    else begin
      raise EROException.CreateFmt(err_UnexpectedWinINetProblem,[ErrCode]);
    end;

  end;
end;

constructor TROWinInetHTTPChannel.Create(AOwner: TComponent);
begin
  inherited;
  fTimeOut := DEFAULT_TIMEOUT;
  UserAgent := str_ProductName;
  fLogin := TROLogin.Create();
  fProxyLogin := TROLogin.Create;
  fAttemptToConnect  := true;
  fAccessType := atPreconfig;
end;

destructor TROWinInetHTTPChannel.Destroy;
begin
  Connected := false;
  FreeAndNil(fLogin);
  fProxyLogin.Free;
  inherited;
end;

function TROWinInetHTTPChannel.GetConnected: boolean;
begin
  result := Assigned(fInetConnect);
end;

function TROWinInetHTTPChannel.GetContentType: string;
begin
  result := GetHeaders(id_ContentType);
end;

procedure TROWinInetHTTPChannel.SetContentType(const aValue: string);
begin
  SetHeaders(id_ContentType,aValue);
end;

function TROWinInetHTTPChannel.GetHeaders(const aName: string): string;
begin
end;

procedure TROWinInetHTTPChannel.SetHeaders(const aName, aValue: string);
begin
  if aValue = '' then exit;
  if fHeaders <> '' then fHeaders := fHeaders+#13#10;
  fHeaders := fHeaders+aName+': '+aValue;
end;

function TROWinInetHTTPChannel.GetClientAddress: string;
begin
  result := '';
end;

function TROWinInetHTTPChannel.GetLocation: string;
begin
  result := '';
end;

function TROWinInetHTTPChannel.GetPathInfo: string;
begin
  result := '';
end;

function TROWinInetHTTPChannel.GetTargetURL: string;
begin
  result := fTargetUrl;
end;

function TROWinInetHTTPChannel.GetUserAgent: string;
begin
  result := fUserAgent;
end;

procedure TROWinInetHTTPChannel.SetUserAgent(const aValue: string);
begin
  if UserAgent <> aValue then
    fUserAgent := aValue;
end;

procedure TROWinInetHTTPChannel.SetLogin(const Value: TROLogin);
begin
  fLogin.Assign(Value);
end;

procedure TROWinInetHTTPChannel.IntDispatch(aRequest, aResponse: TStream);
var lRequest:hInternet;
begin
  CheckProperties;
  Connected := true;
  try
    lRequest := SendData(aRequest);
    try
      ReceiveData(lRequest,aResponse);
    finally
      InternetCloseHandle(lRequest);
    end;
  finally
    if not KeepConnection then Connected := false;
  end;
end;

function TROWinInetHTTPChannel.SendData(iData: TStream):hInternet;
var
   RetVal: DWORD;
   bRes: Boolean;
 
   procedure _Check;
   begin
     if not bRes then begin
       RetVal := GetLastError;
       if (RetVal > const_WinInetErrorCode_MIN) and (RetVal < const_WinInetErrorCode_MAX) then begin
         if (RetVal = ERROR_INTERNET_SEC_CERT_ERRORS) or
            (RetVal = ERROR_INTERNET_INVALID_CA) or
            (RetVal = ERROR_INTERNET_SEC_CERT_CN_INVALID) or
            (RetVal = ERROR_INTERNET_SEC_CERT_DATE_INVALID) or
            (RetVal = ERROR_INTERNET_SEC_CERT_REV_FAILED) then begin
           RetVal := AllowInvalidCA(Result, RetVal);
           // MODIFIED BY TRINET
           RetVal := ERROR_RETRY;
           // MODIFIED BY TRINET END
           bRes := True;
         end else if (RetVal = ERROR_INTERNET_CLIENT_AUTH_CERT_NEEDED) then begin
           { you are accessing Secure Socket Layer (SSL)-protected resource
             on a Web server that requires a valid client certificate. }
           RetVal := CheckInetError(Result, RetVal);
           bRes := True;
           // MODIFIED BY TRINET
           RetVal := ERROR_RETRY;
           // MODIFIED BY TRINET END
         end else if (RetVal = HTTP_STATUS_DENIED)
                  or (RetVal = HTTP_STATUS_PAYMENT_REQ) then begin
           RetVal := CheckInetError(Result, RetVal);
           // MODIFIED BY TRINET
           RetVal := ERROR_RETRY;
           // MODIFIED BY TRINET END
           bRes := True;
         end else if (RetVal = ERROR_INTERNET_CONNECTION_ABORTED) then begin
//         slavad
//           RetVal := ERROR_RETRY;
           RetVal := ERROR_CANCELLED;
//           slavad
           bRes := True;
         end else if (RetVal = ERROR_INTERNET_FORCE_RETRY) then
         begin
          RetVal := ERROR_RETRY;
          bRes   := True;
         end
       end;
     end else begin
       RetVal := CheckInetError(Result, GetLastError);
     end;
     Check(not bRes);
   end;
 
const
   bufsize = 64*1024; //32kb
var
   lHeaders: string;
   Flags: DWord;
   AcceptTypes: array of PChar;
   Mask: DWORD;
   buf: Pointer;
   lTotalsize: cardinal;
   lCurSize: cardinal;
   lSendSize,lwrittensize: cardinal;
   intbuf: INTERNET_BUFFERS;
   lStreamSize: integer;
begin
   SetLength(AcceptTypes, 2);

   TriggerProgress(ptStart, pdSending, 0, iData.Size);

   AcceptTypes[0] := PChar('application/octet-stream');
   AcceptTypes[1] := nil;

   Flags := INTERNET_FLAG_NO_CACHE_WRITE;

   if (KeepConnection) or (ProxyLogin.Username<>'') then Flags := Flags or INTERNET_FLAG_KEEP_CONNECTION;
   if fURLScheme = INTERNET_SCHEME_HTTPS then begin
     Flags := Flags or INTERNET_FLAG_SECURE;
     if fTrustInvalidCA then begin
       Flags := Flags or INTERNET_FLAG_IGNORE_CERT_CN_INVALID
                      or INTERNET_FLAG_IGNORE_CERT_DATE_INVALID;
     end;
   end;

   if assigned(fOnBeforeOpenRequest) then
     fOnBeforeOpenRequest(Self);

   result := HttpOpenRequest(FInetConnect, 'POST', PChar(fURLSite), nil, nil, Pointer(AcceptTypes), Flags, Integer(Self));
   Check(not Assigned(result));

   if assigned(fOnAfterOpenRequest) then
     fOnAfterOpenRequest(Self, result);

   { Time Out }
   if fTimeOut > 0 then begin
     InternetSetOption(Result, INTERNET_OPTION_RECEIVE_TIMEOUT, @fTimeOut, SizeOf(fTimeOut));
     InternetSetOption(FInetConnect, INTERNET_OPTION_RECEIVE_TIMEOUT, @fTimeOut, SizeOf(fTimeOut));

     InternetSetOption(Result, INTERNET_OPTION_SEND_TIMEOUT, @fTimeOut, SizeOf(fTimeOut));
     InternetSetOption(FInetConnect, INTERNET_OPTION_SEND_TIMEOUT, @fTimeOut, SizeOf(fTimeOut));
   end;

   { Certificates Errors }
   Mask := INTERNET_ERROR_MASK_COMBINED_SEC_CERT;
   InternetSetOption(FInetConnect, INTERNET_OPTION_ERROR_MASK, @Mask, SizeOf(Mask));
   // MODIFIED BY TRINET

   lStreamSize:=iData.Size;
   GetMem(buf, bufsize);
   try
     if ProxyLogin.Username<>'' then
     begin
       bRes := HttpSendRequest(Result,nil,0,nil,0);
       repeat
         bRes := InternetReadFile (Result, buf, bufsize, lSendSize);
       until (lSendSize = 0);
     end;

     RetVal := ERROR_RETRY;
     while RetVal=ERROR_RETRY do
     begin
       iData.Position := 0;

       FillChar(intbuf, sizeof(INTERNET_BUFFERS),0);
       intbuf.dwStructSize := sizeof(INTERNET_BUFFERS);
       SetHeaders('Content-Length',IntToStr(lStreamSize));
       intbuf.lpcszHeader:= PChar(fHeaders);
       intbuf.dwHeadersLength:= Length(fHeaders);
       intbuf.dwBufferTotal:=lStreamSize;

       lSendSize := 0;
       lTotalsize:= iData.Size;
       repeat
         bRes:= HttpSendRequestEx(Result, @intbuf,nil, 0, 0);
         _Check;
       until RetVal <> ERROR_INTERNET_FORCE_RETRY;
       if RetVal=ERROR_RETRY then continue;
       while lTotalsize > 0 do begin
         if lTotalsize > bufsize then
           lCurSize := bufsize
         else
           lCurSize := lTotalsize;
         iData.Read(buf^,lCurSize);
         inc(lSendSize, lCurSize);
         dec(lTotalsize,lCurSize);
         while true do begin
           lHeaders := fHeaders;
           fHeaders := '';
           while lCurSize > 0 do begin
             bRes := InternetWriteFile(Result,buf,lcursize, lwrittensize);
             if not bRes and (lwrittensize <> lcursize) and (lwrittensize<>0) then begin
               Dec(lCurSize,lwrittensize);
               Move( (PAnsichar(buf)+lwrittensize)^ ,buf^, lCurSize);
             end
             else begin
               Break;
             end;
           end;

           _Check;
           case RetVal of
             ERROR_SUCCESS:  begin
               SetLastError(ERROR_SUCCESS);
               Break;
             end;
             ERROR_CANCELLED: SysUtils.Abort;
             ERROR_INTERNET_FORCE_RETRY: {Retry the operation};
           end;
         end;
         TriggerProgress(ptInProgress, pdSending, lSendSize, lStreamSize);
       end;
       bres:= HttpEndRequest(Result,nil,0,0);
       _Check;
       if RetVal =  ERROR_INTERNET_FORCE_RETRY then RetVal := ERROR_RETRY;
     end;
   finally
     Freemem(buf);
   end;
   // MODIFIED BY TRINET - END
   TriggerProgress(ptDone, pdSending, 0, lStreamSize);
end;

procedure TROWinInetHTTPChannel.ReceiveData(iRequest:hInternet; ioData:TStream);
const MaxStatusText     : Integer = 4096;
var
  Size, Status, Len, Index: DWord;
  S:string;

  lpszData: PAnsiChar;	// buffer for the data
  dwSize: DWORD;	// size of the data available
  dwDownloaded: DWORD;	// size of the downloaded data

  lTotalSize,lReceivedSize:dword;
begin
  Len := SizeOf(Status);
  Index := 0;

  { Get Status Code }
  if not HttpQueryInfo(iRequest, HTTP_QUERY_STATUS_CODE or HTTP_QUERY_FLAG_NUMBER,
                       @Status, Len, Index) then RaiseLastOSError();

  { Throw Exception is StatusCode >= 300 BUT not 500. SOAP faulty envelopes comes with that set }
  if (Status >= 300) and (Status <> 500) then begin
    Index := 0;
    Size := MaxStatusText;
    SetLength(S, Size);
    if HttpQueryInfo(iRequest, HTTP_QUERY_STATUS_TEXT, @S[1], Size, Index) then begin
      SetLength(S, Size);
      raise EROException.CreateFmt('%s (%d)', [S, Status]);
    end;
  end;

  Index := 0;
  { get total size }
  if not HttpQueryInfo(iRequest, HTTP_QUERY_CONTENT_LENGTH or HTTP_QUERY_FLAG_NUMBER, @lTotalSize, Len, Index) then begin
    { do not raise an exception when there is no "Content-Length" value in result header }
    if GetLastError <> ERROR_HTTP_HEADER_NOT_FOUND then begin
      RaiseLastOSError(); //TotalSize = 0;//
    end else begin
      SetLastError(0);
      lTotalSize := 0;
    end;
  end;

  TriggerProgress(ptStart, pdReceiving, 0, lTotalSize);

  lReceivedSize := 0;
  dwSize := 0;
  dwDownloaded := 0;
    while (true) do begin
      // The call to InternetQueryDataAvailable determines the amount of data available to download.
      while (not InternetQueryDataAvailable(iRequest, dwSize, 0, 0))
      and (GetLastError = ERROR_IO_PENDING) do begin
        Sleep(1);
      end;

      // Allocates a buffer of the size returned by InternetQueryDataAvailable
      GetMem(lpszData, dwSize + 1);
      try
        // Reads the data from the HINTERNET handle.
        while (not InternetReadFile(iRequest, lpszData, dwSize, dwDownloaded))
        and (GetLastError = ERROR_IO_PENDING) do begin
          Sleep(1);
        end;
        if (GetLastError >= const_WinInetErrorCode_MIN) and (GetLastError <= const_WinInetErrorCode_MAX) then begin
          Check(True);
        end;
        if GetLastError <> 0 then begin
          // Adds a null terminator to the end of the data buffer
          lpszData[dwDownloaded] := #0;
        end;

        ioData.Write(lpszData[0], dwDownloaded);
        Inc(lReceivedSize, dwDownloaded);
      finally
        FreeMem(lpszData);
      end;

      TriggerProgress(ptInProgress, pdReceiving, lReceivedSize, lTotalSize);

      // Check the size of the remaining data. If it is zero, break.
      if (dwDownloaded = 0) then begin
        break;
      end;
    end;

  ioData.seek(0, soFromBeginning);

  TriggerProgress(ptDone, pdReceiving, 0,0);
end;

function TROWinInetHTTPChannel.AllowInvalidCA(InetConnect: HINTERNET; dwInetStatus: DWord): DWord;
var
  dwError: integer;
  lppvData: pointer;
  SECURITY_FLAGS: integer;
  lpszDataSize: cardinal;
  CertRevocation: boolean;
  BRes: Boolean;
begin
  Result := ERROR_CANCELLED;
  if (dwInetStatus = ERROR_INTERNET_SEC_CERT_ERRORS) or
     (dwInetStatus = ERROR_INTERNET_INVALID_CA) or
     (dwInetStatus = ERROR_INTERNET_SEC_CERT_CN_INVALID) or
     (dwInetStatus = ERROR_INTERNET_SEC_CERT_DATE_INVALID) or
     (dwInetStatus = ERROR_INTERNET_SEC_CERT_REV_FAILED) then begin
    CertRevocation := (dwInetStatus = ERROR_INTERNET_SEC_CERT_REV_FAILED);
    if CertRevocation or not fTrustInvalidCA then begin
      dwError := InternetErrorDlg(GetDesktopWindow(), InetConnect, dwInetStatus,
        FLAGS_ERROR_UI_FILTER_FOR_ERRORS or FLAGS_ERROR_UI_FLAGS_CHANGE_OPTIONS or
        FLAGS_ERROR_UI_FLAGS_GENERATE_DATA, lppvData);
      bRes := (dwError = ERROR_INTERNET_FORCE_RETRY) or (dwError = ERROR_SUCCESS);
    end else begin
      bRes := True;
    end;
    if bRes then begin
      try
        InternetQueryOption(InetConnect, INTERNET_OPTION_SECURITY_FLAGS, @SECURITY_FLAGS, lpszDataSize);
        if CertRevocation then begin
          SECURITY_FLAGS := SECURITY_FLAGS or SECURITY_FLAG_IGNORE_REVOCATION;
        end else begin
          SECURITY_FLAGS := SECURITY_FLAGS or SECURITY_FLAG_IGNORE_CERT_CN_INVALID
                                           or SECURITY_FLAG_IGNORE_CERT_DATE_INVALID
                                           or SECURITY_FLAG_IGNORE_UNKNOWN_CA;
        end;
        InternetSetOption(InetConnect, INTERNET_OPTION_SECURITY_FLAGS, @SECURITY_FLAGS, lpszDataSize);
      except
        dwError := InternetErrorDlg(GetDesktopWindow(), InetConnect, dwInetStatus,
          FLAGS_ERROR_UI_FILTER_FOR_ERRORS or FLAGS_ERROR_UI_FLAGS_CHANGE_OPTIONS or
          FLAGS_ERROR_UI_FLAGS_GENERATE_DATA, lppvData);
        bRes := (dwError = ERROR_INTERNET_FORCE_RETRY) or (dwError = ERROR_SUCCESS);
      end;
    end;
    if not CertRevocation then begin
      FTrustInvalidCA := bRes;
    end;
    if bRes then begin
      Result := ERROR_INTERNET_FORCE_RETRY;
    end;
  end;
end;

function TROWinInetHTTPChannel.CheckInetError(InetConnect: HINTERNET; dwInetStatus: DWord): DWord;
var
  lppvData: pointer;
begin
  if SuppressErrorDialogs
  then
    if dwInetStatus = 0 then Result := ERROR_SUCCESS else Result := ERROR_CANCELLED
  else
    Result := InternetErrorDlg(GetDesktopWindow(), InetConnect, dwInetStatus,
     FLAGS_ERROR_UI_FILTER_FOR_ERRORS or FLAGS_ERROR_UI_FLAGS_CHANGE_OPTIONS or
      FLAGS_ERROR_UI_FLAGS_GENERATE_DATA, lppvData);
end;

procedure TROWinInetHTTPChannel.TriggerAfterConnect;
begin
  if Assigned(AfterConnect) then AfterConnect(self);
end;


function InternetInitializeAutoProxyDll(dwReserved: DWord): LongBool; stdcall; external 'WinInet.dll';
var
  AutoProxyCalled: Boolean = False;

procedure TROWinInetHTTPChannel.SetConnected(iValue: boolean);
var
  lAccessType:Integer;
  lAttemptConnect: DWORD;
begin
  if iValue and not GetConnected then begin

    {if Length(Proxy) > 0 then
      AccessType := INTERNET_OPEN_TYPE_PROXY
    else}
    case FAccessType of
      atDirect:                      lAccessType := INTERNET_OPEN_TYPE_DIRECT;
      atProxy:                       lAccessType := INTERNET_OPEN_TYPE_PROXY;
      atPreconfig_with_no_autoproxy: lAccessType := INTERNET_OPEN_TYPE_PRECONFIG_WITH_NO_AUTOPROXY;
    else
      //atPreconfig
      lAccessType := INTERNET_OPEN_TYPE_PRECONFIG;
    end;

    if fInitializeAutoProxy then begin
      if not AutoProxyCalled then begin
        InternetInitializeAutoProxyDll(0);
        AutoProxyCalled := true;
      end;
    end;


    fInetRoot := InternetOpen(PChar(UserAgent), lAccessType, nil, nil, 0);//PChar(Proxy)}, PChar(ProxyByPass), 0);


    if assigned(fOnBeforeOpenConnection) then
      fOnBeforeOpenConnection(self);

    if fAttemptToConnect then begin
      lAttemptConnect := InternetAttemptConnect(0);
      if assigned(FOnAfterAttemptConnect) then
        FOnAfterAttemptConnect(self, lAttemptConnect);
      if lAttemptConnect <> ERROR_SUCCESS then SysUtils.Abort;
    end;

    Check(not Assigned(FInetRoot));
    try
      FInetConnect := InternetConnect(FInetRoot, PChar(FURLHost), FURLPort, PChar(Login.UserName), PChar(Login.Password), INTERNET_SERVICE_HTTP, 0, Cardinal(Self));
      Check(not Assigned(FInetConnect));
      TriggerAfterConnect();
    except
      InternetCloseHandle(FInetRoot);
      FInetRoot := nil;
      raise;
    end;

    if fProxyLogin.Username <> '' then begin
      InternetSetOption(fInetConnect, INTERNET_OPTION_PROXY_USERNAME, @fProxyLogin.Username[1], Length(fProxyLogin.Username));
      InternetSetOption(fInetConnect, INTERNET_OPTION_PROXY_PASSWORD, @fProxyLogin.Password[1], Length(fProxyLogin.Password));
    end;
  end
  else if not iValue then begin
    if Assigned(FInetConnect) then InternetCloseHandle(FInetConnect);
    FInetConnect := nil;
    if Assigned(FInetRoot) then InternetCloseHandle(FInetRoot);
    FInetRoot := nil;
  end;
end;

procedure TROWinInetHTTPChannel.SetTargetURL(const Value: string);
var URLComp:TURLComponents;
    p:PChar;
begin
  if Targeturl <> Value then begin
    fTargetUrl := Value;

    if fTargetUrl <> '' then begin
      FillChar(URLComp, SizeOf(URLComp), 0);
      URLComp.dwStructSize := SizeOf(URLComp);
      URLComp.dwSchemeLength := 1;
      URLComp.dwHostNameLength := 1;
      URLComp.dwURLPathLength := 1;
      InternetCrackUrl(PChar(fTargetUrl), 0, 0, URLComp);
      if not (URLComp.nScheme in [INTERNET_SCHEME_HTTP, INTERNET_SCHEME_HTTPS]) then
        raise EROException.Create(sxInvalidURLformat);
      FURLScheme := URLComp.nScheme;
      FURLPort := URLComp.nPort;
      p := PChar(fTargetUrl);
      FURLHost := Copy(fTargetUrl, URLComp.lpszHostName - p + 1, URLComp.dwHostNameLength);
      FURLSite := Copy(fTargetUrl, URLComp.lpszUrlPath - p + 1, URLComp.dwURLPathLength);
    end
    else begin
      fURLPort := 0;
      fURLHost := '';
      fURLSite := '';
      fURLScheme := 0;
    end;

  end;
end;

function TROWinInetHTTPChannel.GetTransportObject: TObject;
begin
  result := self;
end;

function TROWinInetHTTPChannel.GetQueryString: String;
begin
  result := ''
end;

procedure TROWinInetHTTPChannel.SetPathInfo(const aValue: String);
begin
  // do nothing
end;

procedure TROWinInetHTTPChannel.CheckProperties;
begin
  inherited;
end;

procedure TROWinInetHTTPChannel.Assign(aSource: TPersistent);
var
  lSource: TROWinInetHTTPChannel;
begin
  inherited;

  if (aSource is TROWinInetHTTPChannel) then begin
    lSource := TROWinInetHTTPChannel(aSource);

    UserAgent := lSource.UserAgent;
    TargetURL := lSource.TargetURL;
    Login.Assign(lSource.Login);
    StoreConnected := lSource.StoreConnected;
    Connected := lSource.Connected;
    KeepConnection := lSource.KeepConnection;
    AfterConnect := lSource.AfterConnect;
    OnProgress := lSource.OnProgress;
  end;
end;


procedure TROWinInetHTTPChannel.SetProxyLogin(const Value: TROLogin);
begin
  fProxyLogin.Assign(Value);
end;

function TROWinInetHTTPChannel.GetQueryParameter(
  const aName: String): String;
begin
  result := '';
end;

procedure TROWinInetHTTPChannel.SetAccessType(const Value: TROWinInetAccessType);
begin
  if connected then raise EROException.Create(Self.Name+': you can''t change AccessType in connected state');
  FAccessType := Value;
end;

{ TROLogin }

procedure TROLogin.Assign(Source: TPersistent);
begin
  if (Source is TROLogin) then begin
    Username := TROLogin(Source).Username;
    Password := TROLogin(Source).Password;
  end
  else inherited;
end;

initialization
  RegisterTransportChannelClass(TROWinInetHTTPChannel);

finalization
  UnRegisterTransportChannelClass(TROWinInetHTTPChannel);
end.
