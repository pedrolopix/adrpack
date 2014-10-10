unit uESPCore;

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

uses Classes, HTTPApp, Forms, cxWebModule, SyncObjs, SysUtils,
  uESPLog;

const
  HTTP_FAILED = 500;
  HTTP_OK = 200;
  HTTP_NOTFOUND = 404;

  ImageExtensions: array[0..2] of string = ('.bmp', '.gif', '.jpg');
  ScriptExtensions: array[0..0] of string = ('.js');

type
  TWebHomeDataModuleClass = class of TcxWebHomeDataModule;
  TDocumentType = (dtPage, dtImage, dtScript, dtFile);

  {------------ IESPCustomWebDispatcher ------------}
  IESPCustomWebDispatcher = interface
    ['{EA853ABC-7FB9-47A2-81D4-24E03A8083E6}']
    function HandleRequest(aRequest: TWebRequest; aResponse: TWebResponse): boolean;
  end;

  {------------ Events ----------}
  TRequestEvent = procedure(aRequest: TWebRequest) of object;
  TResponseEvent = procedure(aResponse: TWebRequest) of object;
  TEnableLogEvent = procedure(Sender: TObject; Enabled: boolean) of object;

  {------------ TESPEWFServer ------------}
  TESPEWFServer = class(TComponent)
  private
    fInternalServer: TComponent;
    fCritical: TCriticalSection;

    fOnReceiveRequest: TRequestEvent;
    fOnSendResponse: TResponseEvent;

    fOnException: TExceptionEvent;

    fOnServerStarted: TNotifyEvent;
    fOnServerStopped: TNotifyEvent;

    fLog: TESPLog;
    fEnableLogging: boolean;

    procedure InternalOnException(Sender: TObject; E: Exception);

  protected
    // To be overrideen by descendants
    function GetActive: boolean; virtual; abstract;
    procedure InternalStart; virtual; abstract;
    procedure InternalStop; virtual; abstract;

    function GetPort: integer; virtual; abstract;
    procedure SetPort(const Value: integer); virtual; abstract;

    function CreateInternalServer: TComponent; virtual; abstract;

    // Internal
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;

    property InternalServer: TComponent read fInternalServer;

  public
    constructor Create(aOwner: TComponent); override;
    destructor Destroy; override;

    procedure HandleRequest(aRequest: TWebRequest; aResponse: TWebResponse);

    procedure Start;
    procedure Stop;

    procedure LaunchSelectedBrowser(aBrowser: string);
    function RunExecutable(Path, Parameters, WorkingDir: string; Wait, Show: Boolean): Boolean;

    property Active: boolean read GetActive;

  published
    property HTTPServer: TComponent read fInternalServer;

    property Port: integer read GetPort write SetPort;

    property Log: TESPLog read fLog;
    property EnableLogging: boolean read fEnableLogging write fEnableLogging;

    property OnServerStarted: TNotifyEvent read fOnServerStarted write fOnServerStarted;
    property OnServerStopped: TNotifyEvent read fOnServerStopped write fOnServerStopped;
    property OnException: TExceptionEvent read fOnException write fOnException;
    property OnReceiveRequest: TRequestEvent read fOnReceiveRequest write fOnReceiveRequest;
    property OnSendResponse: TResponseEvent read fOnSendResponse write fOnSendResponse;
  end;

  TESPEWFServerClass = class of TESPEWFServer;

function AdjustPathDelimiters(const aPath: string): string;

function GetESPWebDispatcher: IESPCustomWebDispatcher;
procedure SetESPWebDispatcher(const Value: IESPCustomWebDispatcher);

{ Internal IDE }
procedure RegisterESPServerClass(aClass: TESPEWFServerClass);
function GetESPServerClassCount: integer;
function GetESPServerClass(Index: integer): TESPEWFServerClass;

implementation

uses cxWebPathConst, uESPConsts, ShellAPI, Windows;

var
  _ESPCustomWebDispatcher: IESPCustomWebDispatcher;
  ESPServerClasses: TList;

procedure RegisterESPServerClass(aClass: TESPEWFServerClass);
begin
  ESPServerClasses.Add(aClass)
end;

function GetESPServerClassCount: integer;
begin
  result := ESPServerClasses.Count
end;

function GetESPServerClass(Index: integer): TESPEWFServerClass;
begin
  result := TESPEWFServerClass(ESPServerClasses[Index])
end;

function AdjustPathDelimiters(const aPath: string): string;
begin
  result := StringReplace(aPath, '/', '\', [rfReplaceAll]);
end;

procedure SetESPWebDispatcher(const Value: IESPCustomWebDispatcher);
begin
  _ESPCustomWebDispatcher := Value;
end;

function GetESPWebDispatcher: IESPCustomWebDispatcher;
begin
  if (_ESPCustomWebDispatcher = nil) then raise Exception.Create('Unassigned ESPCustomWebDispatcher. Make sure to include uESPRuntime.pas in your project source file.');

  result := _ESPCustomWebDispatcher;
end;

{ TESPEWFServer }

constructor TESPEWFServer.Create(aOwner: TComponent);
begin
  inherited;

  EnableLogging := FALSE;

  fLog := TESPLog.Create(Self);
  fLog.Name := 'InternalLog';
  fLog.SetSubComponent(TRUE);

  fCritical := TCriticalSection.Create;

  if not (csDesigning in ComponentState) then Application.OnException := InternalOnException; // Hooks the event

  fInternalServer := CreateInternalServer;
  fInternalServer.Name := 'InternalHTTPServer';
  fInternalServer.SetSubComponent(TRUE);
end;

destructor TESPEWFServer.Destroy;
begin
  //if Active then Stop;

  if (fInternalServer.Owner = nil) then fInternalServer.Free;

  fCritical.Free;

  inherited;
end;

procedure TESPEWFServer.HandleRequest(aRequest: TWebRequest; aResponse: TWebResponse);
begin
  try
    if EnableLogging then fLog.Add(ltClientAction, aRequest.RemoteAddr, aRequest.URL);

    if GetESPWebDispatcher.HandleRequest(aRequest, aResponse) then begin
      aResponse.StatusCode := HTTP_OK;
      Exit;
    end
    else
      aResponse.StatusCode := HTTP_NOTFOUND;

    if not aResponse.Sent then aResponse.SendResponse;

  except
    on E: Exception do begin
      aResponse.StatusCode := HTTP_FAILED;

      if EnableLogging then fLog.Add(ltError, str_ServerSource, E.Message);

      if Assigned(OnException) then OnException(Self, E);

      aResponse.Content := E.Message;
      aResponse.SendResponse;
    end;
  end;
end;

procedure TESPEWFServer.InternalOnException(Sender: TObject; E: Exception);
begin
  fCritical.Acquire; // Thread safe so users don't have to worry about it
  try
    if EnableLogging then fLog.Add(ltError, str_ServerSource, E.Message);

    if Assigned(fOnException) then fOnException(Sender, E);
  except
    // If the user makes troubles we don't want to stop execution
  end;
  fCritical.Release;
end;

procedure TESPEWFServer.LaunchSelectedBrowser(aBrowser: string);
var
  url: string;
begin
  url := 'http://localhost';
  if Port <> 80 then url := url + ':' + IntToStr(Port);

  RunExecutable(aBrowser, url, ExtractFilePath(aBrowser), False, True);
end;

function TESPEWFServer.RunExecutable(Path, Parameters, WorkingDir: string;
  Wait, Show: Boolean): Boolean;
var
  process: TProcessInformation;
  info: TStartupInfo;
  version: OSVERSIONINFO;
  PPath, PParam: PChar;
  TheDir: PChar;
begin
  version.dwOSVersionInfoSize := sizeof(version);
  GetVersionEx(version);

  RunExecutable := True;
  FillChar(process, sizeof(TProcessInformation), 0);
  FillChar(info, sizeof(TStartupInfo), 0);
  info.cb := sizeof(TStartupInfo);

  info.dwFlags := STARTF_USESHOWWINDOW;
  if not Show then
    info.wShowWindow := SW_HIDE
  else
    info.wShowWindow := SW_SHOW;

  PPath := Pchar(Path);
  PPAram := Pchar(Parameters);
  TheDir := Pchar(WorkingDir);

  if version.dwPlatformID = VER_PLATFORM_WIN32_NT then begin
    PParam := PChar(Path + ' ' + Parameters);
    PPath := nil;
  end;

  if CreateProcess(PPath, PParam, nil,
    nil, false, NORMAL_PRIORITY_CLASS, nil, TheDir,
    info, process) <> False then begin

    if Wait then
      while WaitForSingleObject(Process.hProcess, 100) =
        WAIT_TIMEOUT do {Application.ProcessMessages}
        ;
    CloseHandle(process.hProcess);

  end {create process}
  else
    RunExecutable := false;
end;

procedure TESPEWFServer.Notification(AComponent: TComponent;
  Operation: TOperation);
begin
  inherited;
  if (Operation = opRemove) then begin
  end;
end;

procedure TESPEWFServer.Start;
begin
  InternalStart;
  if Active then begin
    if Assigned(fOnServerStarted) then fOnServerStarted(Self);

    if EnableLogging then fLog.Add(ltServerAction, str_ServerSource + ':' + IntToStr(Port), StatusInfoStr[Active]);
  end;
end;

procedure TESPEWFServer.Stop;
begin
  InternalStop;
  if not Active then begin
    if Assigned(fOnServerStopped) then fOnServerStopped(Self);

    if EnableLogging then fLog.Add(ltServerAction, str_ServerSource + ':' + IntToStr(Port), StatusInfoStr[Active]);
  end;
end;

initialization
  ESPServerClasses := TList.Create;

finalization
  ESPServerClasses.Free;

end.

