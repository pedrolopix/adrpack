//---------------------------------------------------------------------------

#pragma hdrstop
#include "IWCGHttpApp.h"
#include "IWCGVMTUtils.hpp"
#include "IWCGJQControl.hpp"
#include "HTTPApp.hpp"
#include "IsapiHTTP.hpp"
#include "InHTTPWebBrokerBridge.hpp"
#pragma link "IsapiAPP"

//---------------------------------------------------------------------------
void __fastcall TCGHTTPApp::AfterConstructionHandler(System::TObject* AInstance, void *AData) {
	 if (dynamic_cast<TInHTTPAppRequest *>(AInstance)!=NULL || dynamic_cast<TISAPIRequest *>(AInstance)!=NULL) {
		   SetCurrentThreadWebRequest((TWebRequest*)AInstance);
	 }
	 else if (dynamic_cast<TInHTTPAppResponse *>(AInstance)!=NULL || dynamic_cast<TISAPIResponse *>(AInstance)!=NULL) {
		   SetCurrentThreadWebResponse((TWebResponse*)AInstance);
	 }
}

  TCGHTTPApp* CGHTTPApp;

void start(void) {
  CGHTTPApp= new  TCGHTTPApp();
  AddAfterConstructionEvent(__classid(TInHTTPAppRequest),&(CGHTTPApp->AfterConstructionHandler));
  AddAfterConstructionEvent(__classid(TISAPIRequest),&(CGHTTPApp->AfterConstructionHandler));
  AddAfterConstructionEvent(__classid(TInHTTPAppResponse),&(CGHTTPApp->AfterConstructionHandler));
  AddAfterConstructionEvent(__classid(TISAPIResponse),&(CGHTTPApp->AfterConstructionHandler));
}

void end(void) {
  DelAfterConstructionEvent(__classid(TISAPIResponse),&(CGHTTPApp->AfterConstructionHandler));
  DelAfterConstructionEvent(__classid(TInHTTPAppResponse),&(CGHTTPApp->AfterConstructionHandler));
  DelAfterConstructionEvent(__classid(TISAPIRequest),&(CGHTTPApp->AfterConstructionHandler));
  DelAfterConstructionEvent(__classid(TInHTTPAppRequest),&(CGHTTPApp->AfterConstructionHandler));
  delete CGHTTPApp;
}

#pragma startup start
#pragma exit end


#pragma package(smart_init)


