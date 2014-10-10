unit Hydra_RO_IDE_Reg;

{$INCLUDE Hydra.inc}

{$IFDEF MSWINDOWS}
{$R 'HydraIDEResources.res' 'HydraIDEResources.rc'}
{$ENDIF MSWINDOWS}

interface

procedure Register;

implementation

uses
  {$IFDEF DELPHI5}
  DsgnIntf, DMDesigner,
  {$ELSE}
  DesignIntf, DesignEditors,
  {$ENDIF}
  ToolsAPI, HYAutoUpdateService_Impl, uRODLGenTools, uHYNewROPluginExpert;

procedure Register;
begin
  {$IFDEF KYLIX}
  RegisterCustomModule(THYAutoUpdateService,TCustomModule);
  {$ELSE}
  {$IFDEF DELPHI6UP}
  RegisterCustomModule(THYAutoUpdateService,TCustomModule);
  {$ELSE}
  RegisterCustomModule(THYAutoUpdateService,TDataModuleDesignerCustomModule);
  {$ENDIF}
  {$ENDIF}

  RegisterPackageWizard(THYROPluginExpert.Create as IOTAFormWizard);

  RegisterRODataModuleClass(THYAutoUpdateService,
    '&Hydra Autoupdate Service',
    'Hydra Autoupdate Service. '+
    'This is the preferred service type for creating servers offering auto update capabilities to their clients.',
    'uRORemoteDataModule, HYAutoUpdateService_Impl, '
  );
end;

end.
