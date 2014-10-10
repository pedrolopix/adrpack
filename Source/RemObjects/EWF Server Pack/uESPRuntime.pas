unit uESPRuntime;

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

uses uESPCore, HTTPApp, cxWebModule;

implementation

uses SysUtils, WebReq;

type
  TWebRequestHandlerAccess = class(TWebRequestHandler);

  {----------- TcxESPWebHomeDataModuleWebDispatcher -----------}
  TcxESPWebHomeDataModuleWebDispatcher = class(TInterfacedObject, IInterface, IESPCustomWebDispatcher)
  protected
    // IUnknown
    function QueryInterface(const IID: TGUID; out Obj): HResult; stdcall;
    function _AddRef: Integer; stdcall;
    function _Release: Integer; stdcall;

    // IESPCustomWebDispatcher
    function HandleRequest(aRequest: TWebRequest; aResponse: TWebResponse): boolean;

  public
    destructor Destroy; override;

  end;

var
  RequestHandler: TWebRequestHandlerAccess;
  ESPWebModuleDispatcher: TcxESPWebHomeDataModuleWebDispatcher;

function MyWebRequestHandlerProc: TWebRequestHandler;
begin
  result := RequestHandler;
end;

{ TcxESPWebHomeDataModuleWebDispatcher }

function TcxESPWebHomeDataModuleWebDispatcher.HandleRequest(
  aRequest: TWebRequest; aResponse: TWebResponse): boolean;
begin
  result := RequestHandler.HandleRequest(aRequest, aResponse);
end;

function TcxESPWebHomeDataModuleWebDispatcher._AddRef: Integer;
begin
  result := -1
end;

function TcxESPWebHomeDataModuleWebDispatcher._Release: Integer;
begin
  result := -1
end;

function TcxESPWebHomeDataModuleWebDispatcher.QueryInterface(const IID: TGUID;
  out Obj): HResult;
begin
  result := inherited QueryInterface(IID, Obj)
end;

destructor TcxESPWebHomeDataModuleWebDispatcher.Destroy;
begin
  inherited;
end;

initialization
  RequestHandler := TWebRequestHandlerAccess.Create(nil);
  ESPWebModuleDispatcher := TcxESPWebHomeDataModuleWebDispatcher.Create;

  SetESPWebDispatcher(ESPWebModuleDispatcher);

  WebRequestHandlerProc := MyWebRequestHandlerProc;

finalization
  FreeAndNIL(RequestHandler);
  FreeAndNIL(ESPWebModuleDispatcher);

end.

