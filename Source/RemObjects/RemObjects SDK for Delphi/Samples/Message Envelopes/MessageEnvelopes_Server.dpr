program MessageEnvelopes_Server;

{#ROGEN:MessageEnvelopesLibrary.RODL} // RemObjects: Careful, do not remove!

uses
  uROComInit,
  Forms,
  MessageEnvelopes_ServerMain in 'MessageEnvelopes_ServerMain.pas' {MessageEnvelopes_ServerMainForm},
  MessageEnvelopesLibrary_Intf in 'MessageEnvelopesLibrary_Intf.pas',
  MessageEnvelopesLibrary_Invk in 'MessageEnvelopesLibrary_Invk.pas',
  MessageEnvelopesService_Impl in 'MessageEnvelopesService_Impl.pas' {MessageEnvelopesService: TRORemoteDataModule},
  MessageEnvelopes_AddEnvelope in 'MessageEnvelopes_AddEnvelope.pas' {MessageEnvelopes_AddEnvelopeForm};

{$R *.res}
{$R RODLFile.res}

begin
  Application.Initialize;
  Application.Title := 'Message Envelopes Server';
  Application.CreateForm(TMessageEnvelopes_ServerMainForm, MessageEnvelopes_ServerMainForm);
  Application.CreateForm(TMessageEnvelopes_AddEnvelopeForm, MessageEnvelopes_AddEnvelopeForm);
  Application.Run;
end.
