program TimeServer_Client;

uses
  Forms,
  TimeServer_ClientMain in 'TimeServer_ClientMain.pas' {TimeServer_ClientMainForm},
  TimeServer_Intf in 'TimeServer_Intf.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.Title := 'Time Client';
  Application.CreateForm(TTimeServer_ClientMainForm, TimeServer_ClientMainForm);
  Application.Run;
end.
