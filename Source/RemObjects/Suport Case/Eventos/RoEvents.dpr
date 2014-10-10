program RoEvents;

uses
  uROCOMInit,
  Forms,
  RoEventsForm in 'RoEventsForm.pas' {ROEventTestForm},
  ROEventTest_Intf in 'ROEventTest_Intf.pas',
  ROEventTest_Invk in 'ROEventTest_Invk.pas',
  Service_Impl in 'Service_Impl.pas',
  RoEvents.Server in 'RoEvents.Server.pas' {RoEventServer: TDataModule},
  RoEventObj in 'RoEventObj.pas',
  RoEventConnection in 'RoEventConnection.pas',
  RoEventConnectionSupertTcp in 'RoEventConnectionSupertTcp.pas',
  RoEventConnectionIndyTcp in 'RoEventConnectionIndyTcp.pas',
  RoEventConnectionSupertHTTP in 'RoEventConnectionSupertHTTP.pas';

{#ROGEN:RODLFILE.rodl} // RemObjects: Careful, do not remove!
{$R RODLFile.res}

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TRoEventServer, RoEventServer);
  Application.CreateForm(TROEventTestForm, ROEventTestForm);
  Application.Run;
end.

