unit IWCGHttpApp;

interface

uses
  IWCGVMTUtils, IWCGJQControl;

implementation

uses
  SysUtils, HTTPApp, InHTTPWebBrokerBridge, IsapiHTTP;

type
  TCGHTTPApp = class
  public
    procedure AfterConstructionHandler(AInstance: TObject; var AData);
  end;

{ TCGHTTPApp }

procedure TCGHTTPApp.AfterConstructionHandler(AInstance: TObject; var AData);
begin
  if (AInstance is TInHTTPAppRequest) or (AInstance is TISAPIRequest) then
    SetCurrentThreadWebRequest(TWebRequest(AInstance))
  else if (AInstance is TInHTTPAppResponse) or (AInstance is TISAPIResponse) then
    SetCurrentThreadWebResponse(TWebResponse(AInstance));
end;

var
  CGHTTPApp: TCGHTTPApp;

initialization
  CGHTTPApp:= TCGHTTPApp.Create;
  AddAfterConstructionEvent(TInHTTPAppRequest,CGHTTPApp.AfterConstructionHandler);
  AddAfterConstructionEvent(TISAPIRequest,CGHTTPApp.AfterConstructionHandler);
  AddAfterConstructionEvent(TInHTTPAppResponse,CGHTTPApp.AfterConstructionHandler);
  AddAfterConstructionEvent(TISAPIResponse,CGHTTPApp.AfterConstructionHandler);
finalization
  DelAfterConstructionEvent(TISAPIResponse,CGHTTPApp.AfterConstructionHandler);
  DelAfterConstructionEvent(TInHTTPAppResponse,CGHTTPApp.AfterConstructionHandler);
  DelAfterConstructionEvent(TISAPIRequest,CGHTTPApp.AfterConstructionHandler);
  DelAfterConstructionEvent(TInHTTPAppRequest,CGHTTPApp.AfterConstructionHandler);
  FreeAndNil(CGHTTPApp);
end.
