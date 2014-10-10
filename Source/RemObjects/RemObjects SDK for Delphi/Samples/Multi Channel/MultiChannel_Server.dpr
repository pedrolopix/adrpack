program MultiChannel_Server;

uses
  Forms,
  MultiChannel_ServerMain in 'MultiChannel_ServerMain.pas' {MultiChannel_ServerMainForm},
  MultiChannelLibrary_Intf in 'MultiChannelLibrary_Intf.pas',
  MultiChannelLibrary_Invk in 'MultiChannelLibrary_Invk.pas',
  MultiChannelService_Impl in 'MultiChannelService_Impl.pas';

{#ROGEN:MultiChannelLibrary.rodl} // RemObjects: Careful, do not remove!
{$R RODLFile.res}
{$R *.res}

begin
  Application.Initialize;
  Application.Title := 'MultiChannel - Server';
  Application.CreateForm(TMultiChannel_ServerMainForm, MultiChannel_ServerMainForm);
  Application.Run;
end.

