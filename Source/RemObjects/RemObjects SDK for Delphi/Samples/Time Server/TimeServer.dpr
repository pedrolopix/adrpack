program TimeServer;

{#ROGEN:TimeServer.rodl} // RemObjects: Careful, do not remove!

uses
  Forms,
  TimeServer_ServerMain in 'TimeServer_ServerMain.pas' {TimeServer_ServerMainForm},
  TimeServer_Intf in 'TimeServer_Intf.pas',
  TimeServer_Invk in 'TimeServer_Invk.pas',
  TimeServer_Impl in 'TimeServer_Impl.pas';

{$R *.RES}
{$R RODLFile.res}

begin
  Application.Initialize;
  Application.Title := 'Time Server';
  Application.CreateForm(TTimeServer_ServerMainForm, TimeServer_ServerMainForm);
  Application.Run;
end.
