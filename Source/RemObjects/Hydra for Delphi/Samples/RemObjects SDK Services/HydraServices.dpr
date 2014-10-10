library HydraServices;

uses
  SysUtils,
  Classes,
  mcModuleController in 'mcModuleController.pas' {ModuleController: THYModuleController},
  dmNonVisualPlugin in 'dmNonVisualPlugin.pas' {HYNonVisualPlugin2: THYNonVisualPlugin},
  HydraLibrary_Intf in 'HydraLibrary_Intf.pas',
  HydraLibrary_Invk in 'HydraLibrary_Invk.pas',
  HydraService_Impl in 'HydraService_Impl.pas' {HydraService: TRORemoteDataModule},
  HydraServiceTwo_Impl in 'HydraServiceTwo_Impl.pas' {HydraServiceTwo: TRORemoteDataModule};

{#HYDRAMODULE}
{#ROGEN:HydraServices.rodl} // RemObjects: Careful, do not remove!
{$R RODLFile.res}
{$R *.res}

begin
end.
