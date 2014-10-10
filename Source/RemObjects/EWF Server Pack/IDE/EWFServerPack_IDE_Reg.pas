unit EWFServerPack_IDE_Reg;

{----------------------------------------------------------------------------}
{ RemObjects EWF Server Pack 2.0 - IDE Integration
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

procedure Register;

implementation

uses 
  Classes, DesignIntf, uESPWebHomeDataModule, dmform, cxWebDsgnBaseModules, 
  uESPEditors, cxWebClasses, uESPExternalResInterceptor;

procedure Register;
begin
  RegisterCustomModule(TESPWebHomeDataModule, TDataModuleCustomModule);

  RegisterPropertyEditor(TypeInfo(string), TESPExternalResInterceptor, 'HTMLPath', TESPDirectoryOrFileNameProperty);
  RegisterPropertyEditor(TypeInfo(string), TESPExternalResInterceptor, 'ImagePath', TESPDirectoryOrFileNameProperty);
  RegisterPropertyEditor(TypeInfo(string), TESPExternalResInterceptor, 'JSPath', TESPDirectoryOrFileNameProperty);
  RegisterPropertyEditor(TypeInfo(string), TESPExternalResInterceptor, 'HTMLPath', TESPDirectoryOrFileNameProperty);
end;

end.
