program Host;

uses
  Forms,
  fHostForm in 'fHostForm.pas' {HostForm},
  fLoginForm in 'fLoginForm.pas' {LoginForm},
  dmMainData in 'dmMainData.pas' {MainData: TDataModule},
  uApplicationPrivileges in 'uApplicationPrivileges.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TMainData, MainData);
  Application.CreateForm(THostForm, HostForm);
  Application.Run;
end.
