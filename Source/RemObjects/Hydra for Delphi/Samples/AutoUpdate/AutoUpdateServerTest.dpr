program AutoUpdateServerTest;

{#ROGEN:AutoUpdateServerTestLib.RODL} // RemObjects: Careful, do not remove!

uses
  uROComInit,
  uROComboService,
  Forms,
  fServerDataModule in 'fServerDataModule.pas' {ServerDataModule: TDataModule},
  fServerForm in 'fServerForm.pas' {ServerForm},
  AutoUpdateTestService_Impl in 'AutoUpdateTestService_Impl.pas' {AutoUpdateTestService: THYAutoUpdateService},
  AutoUpdateServerTestLib_Intf in 'AutoUpdateServerTestLib_Intf.pas',
  AutoUpdateServerTestLib_Invk in 'AutoUpdateServerTestLib_Invk.pas';

{$R *.res}
{$R RODLFile.res}

begin
  if ROStartService('AutoUpdateServer', 'AutoUpdateServer') then begin
    ROService.CreateForm(TServerDataModule, ServerDataModule);
    ROService.Run;
    Exit;
  end;

  Application.Initialize;
  Application.Title := 'AutoUpdate Server';
  Application.CreateForm(TServerDataModule, ServerDataModule);
  Application.CreateForm(TServerForm, ServerForm);
  Application.Run;
end.

