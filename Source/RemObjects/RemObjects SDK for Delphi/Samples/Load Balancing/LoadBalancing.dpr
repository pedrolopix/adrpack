program LoadBalancing;

{#ROGEN:LoadBalancingLibrary.rodl} // RemObjects: Careful, do not remove!

uses
  uROComInit,
  uROComboService,
  Forms,
  fServerDataModule in 'fServerDataModule.pas' {ServerDataModule: TDataModule},
  fServerForm in 'fServerForm.pas' {ServerForm},
  LoadBalancingLibrary_Intf in 'LoadBalancingLibrary_Intf.pas',
  LoadBalancingLibrary_Invk in 'LoadBalancingLibrary_Invk.pas',
  LoadBalancingService_Impl in 'LoadBalancingService_Impl.pas' {LoadBalancingService: TRORemoteDataModule};

{$R *.res}
{$R RODLFile.res}

begin
  if ROStartService('LoadBalancing', 'LoadBalancing') then begin
    ROService.CreateForm(TServerDataModule, ServerDataModule);
    ROService.Run;
    Exit;
  end;

  Application.Initialize;
  Application.CreateForm(TServerDataModule, ServerDataModule);
  Application.CreateForm(TServerForm, ServerForm);
  Application.Run;
end.
