program BroadcastChat;

uses
  Forms,
  BroadcastChatMain in 'BroadcastChatMain.pas' {BroadcastChatMainForm},
  BroadcastChatLibrary_Intf in 'BroadcastChatLibrary_Intf.pas',
  BroadcastChatLibrary_Invk in 'BroadcastChatLibrary_Invk.pas',
  BroadcastChatService_Impl in 'BroadcastChatService_Impl.pas';

{#ROGEN:BroadcastChatLibrary.rodl} // RemObjects: Careful, do not remove!
{$R RODLFile.res}
{$R *.res}

begin
  Application.Initialize;
  Application.Title := 'Broadcast Chat';
  Application.CreateForm(TBroadcastChatMainForm, BroadcastChatMainForm);
  Application.Run;
end.

