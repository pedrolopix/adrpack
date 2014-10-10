library NonVisualModule;

uses
  SysUtils,
  Classes,
  mcModuleController in 'mcModuleController.pas' {NonVisualModuleController: THYModuleController},
  dmNonVisualPlugin in 'dmNonVisualPlugin.pas' {NonVisualPlugin: THYVisualPlugin};

{#HYDRAMODULE}
{$R *.res}

begin
end.
