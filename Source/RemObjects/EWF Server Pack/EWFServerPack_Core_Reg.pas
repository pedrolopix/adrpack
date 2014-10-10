unit EWFServerPack_Core_Reg;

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

uses
  Classes;

procedure Register;

implementation

uses
  DesignIntf, DesignEditors,
  uESPCore, uESPLog, uESPConsts,
  uESPSingleBinInterceptor, uESPExternalResInterceptor,
  uESPService, uESPSessions, uESPDirMapper, uESPVirtualDirMapper,
  uESPTableDirBrowser, uESPMemorySession, uESPADOExpressSession,
  cxWebDsgnUtils, uESPWebScrollingText, uESPWebFileUpload, uESPPluginControls;

procedure Register;
begin
  RegisterComponents(ProductNameStr,
    [TESPLog,
     TESPSingleBinInterceptor,
     TESPExternalResInterceptor,
     TESPDirMapper,
     TESPVirtualDirMapper,
     TESPTableDirBrowser,
     TESPMemorySessionManager,
     TESPADOExpressSessionManager]);

  RegisterCustomModule(TESPService, TCustomModule);

  {Register Visual Components}
  cxRegisterWebComponents('EWF Server Pack', [TESPWebScrollingText]);
  cxRegisterWebComponents('EWF Server Pack', [TESPWebFileUpload]);
  cxRegisterWebComponents('EWF Server Pack', [TESPActiveXControl]);
  cxRegisterWebComponents('EWF Server Pack', [TESPFlashControl]);
  cxRegisterWebComponents('EWF Server Pack', [TESPJavaApplet]);
end;

end.

