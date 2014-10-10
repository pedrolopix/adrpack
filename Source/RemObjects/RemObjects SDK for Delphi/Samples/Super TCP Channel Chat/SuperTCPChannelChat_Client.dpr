program SuperTCPChannelChat_Client;

uses
  uROComInit,
  Forms,
  SuperTCPChannelChat_ClientMain in 'SuperTCPChannelChat_ClientMain.pas' {SuperTCPChannelChat_ClientMainForm};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TSuperTCPChannelChat_ClientMainForm, SuperTCPChannelChat_ClientMainForm);
  Application.Run;
end.
