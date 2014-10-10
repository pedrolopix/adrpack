program AutoServer_Client;

uses
  uROComInit,
  Forms,
  AutoServer_ClientMain in 'AutoServer_ClientMain.pas' {AutoServer_ClientMainForm};

{$R *.res}

begin
  Application.Initialize;
  Application.Title := 'AutoServer Client';
  Application.CreateForm(TAutoServer_ClientMainForm, AutoServer_ClientMainForm);
  Application.Run;
end.
