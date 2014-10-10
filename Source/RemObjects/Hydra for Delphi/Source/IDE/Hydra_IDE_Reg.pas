unit Hydra_IDE_Reg;

{----------------------------------------------------------------------------}
{ RemObjects' Hydra - IDE Library
{
{ compiler: Delphi 6 and up, Kylix 3 and up
{ platform: Win32, Linux
{
{ (c)opyright RemObjects Software. all rights reserved.
{
{ Using this code requires a valid license of Hydra
{ which can be obtained at http://www.remobjects.com.
{----------------------------------------------------------------------------}

{$I Hydra.inc}

interface

{$DEFINE DESIGNTIME}

{$IFDEF MSWINDOWS}
{$R 'HydraIDEResources.res' 'HydraIDEResources.rc'}
{$ENDIF MSWINDOWS}

procedure Register;

implementation

uses
  Classes, ToolsAPI, ActnList, DMForm,

  {$IFDEF MSWINDOWS}
  uHYNewPluginExpert, uHYNewModuleControllerExpert, uHYUserProfile,
  uHYNewPluginLibraryExpert, uHYNewHostAppExpert, uHYActions,
  {$ENDIF MSWINDOWS}

  {$IFDEF DELPHI5}
  ColnEdit, DsgnIntf, DMDesigner,
  {$ELSE}
  ColnEdit, DesignIntf, DesignEditors,
  {$ENDIF}

  uHYModuleController, uHYNonVisualPlugin, uHYVisualPlugin,
  uHYPluginControlsRepository, uHYPluginControlsRepositoryComponentEditor,
  uHYIDEData;

procedure Register;
begin
//  RegisterCustomModule(THYModuleController, TCustomModule);
//  RegisterCustomModule(THYNonVisualPlugin, TCustomModule);
  RegisterCustomModule(THYVisualPlugin, TCustomModule);
  RegisterCustomModule(THYModuleController, TDataModuleCustomModule);  
  RegisterCustomModule(THYNonVisualPlugin, TDataModuleCustomModule);  

  RegisterComponentEditor(THYPluginControlsRepository, THYPluginControlsRepositoryComponentEditor);
  RegisterPropertyEditor(TypeInfo(TBasicAction), THYActionItemDef, 'Action', THYPluginControlsRepositoryActionsEditor);

  {$IFDEF MSWINDOWS}
  RegisterPackageWizard(THYNewPluginExpert.Create as IOTAFormWizard);
  //RegisterPackageWizard(THYNewModuleControllerExpert.Create as IOTAFormWizard);
  RegisterPackageWizard(THYNewPluginLibraryExpert.Create as IOTAProjectWizard);
  RegisterPackageWizard(THYNewHostAppExpert.Create as IOTAProjectWizard);
  //RegisterPackageWizard(THYNewLibraryManagerExpert.Create as IOTAFormWizard);

  {$IFDEF BDS3UP}
  if THYIDEData.HasDotNetSupport then begin
    RegisterPackageWizard(THYNewPluginExpert.Create(sDelphiDotNetPersonality) as IOTAFormWizard);
    RegisterPackageWizard(THYNewPluginExpert.Create(sCSharpPersonality) as IOTAFormWizard);
    //RegisterPackageWizard(THYNewPluginExpert.Create(sVBPersonality) as IOTAFormWizard);

    RegisterPackageWizard(THYNewPluginLibraryExpert.Create(sDelphiDotNetPersonality) as IOTAProjectWizard);
    RegisterPackageWizard(THYNewPluginLibraryExpert.Create(sCSharpPersonality) as IOTAProjectWizard);
    //RegisterPackageWizard(THYNewPluginLibraryExpert.Create(sVBPersonality) as IOTAProjectWizard);

    //RegisterPackageWizard(THYNewModuleControllerExpert.Create(sDelphiDotNetPersonality) as IOTAFormWizard);
    //RegisterPackageWizard(THYNewModuleControllerExpert.Create(sCSharpPersonality) as IOTAFormWizard);
    //RegisterPackageWizard(THYNewModuleControllerExpert.Create(sVBPersonality) as IOTAFormWizard);
  end;
  {$ENDIF BDS3UP}

  RegisterActions('Hydra', [THYHydraAction], NIL);
  {$ENDIF MSWINDOWS}
end;

end.
