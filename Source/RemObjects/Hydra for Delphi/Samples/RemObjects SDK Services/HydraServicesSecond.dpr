library HydraServicesSecond;

uses
  SysUtils,
  Classes,
  mcModuleController2 in 'mcModuleController2.pas' {ModuleController2: THYModuleController},
  SecondHydraModule_Intf in 'SecondHydraModule_Intf.pas',
  SecondHydraModule_Invk in 'SecondHydraModule_Invk.pas',
  SecondModuleService_Impl in 'SecondModuleService_Impl.pas' {SecondModuleService: TRORemoteDataModule};

{#HYDRAMODULE}
{#ROGEN:HydraServicesSecond.rodl} // RemObjects: Careful, do not remove!
{$R RODLFile.res}
{$R *.res}

begin
end.

