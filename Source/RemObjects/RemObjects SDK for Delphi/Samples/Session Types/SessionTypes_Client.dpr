program SessionTypes_Client;

uses
  Forms,
  SessionTypes_ClientMain in 'SessionTypes_ClientMain.pas' {SessionTypes_ClientMainForm};


{$R *.res}

begin
  Application.Initialize;
  Application.Title := 'SessionTypes - Client';
  Application.CreateForm(TSessionTypes_ClientMainForm, SessionTypes_ClientMainForm);
  Application.Run;
end.

