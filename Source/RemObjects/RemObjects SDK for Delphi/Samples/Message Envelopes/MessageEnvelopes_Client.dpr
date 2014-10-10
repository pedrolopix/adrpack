program MessageEnvelopes_Client;

uses
  uROComInit,
  Forms,
  MessageEnvelopes_ClientMain in 'MessageEnvelopes_ClientMain.pas' {MessageEnvelopes_ClientMainForm},
  MessageEnvelopes_AddEnvelope in 'MessageEnvelopes_AddEnvelope.pas' {MessageEnvelopes_AddEnvelopeForm};

{$R *.res}

begin
  Application.Initialize;
  Application.Title := 'Message Envelopes Client';
  Application.CreateForm(TMessageEnvelopes_ClientMainForm, MessageEnvelopes_ClientMainForm);
  Application.CreateForm(TMessageEnvelopes_AddEnvelopeForm, MessageEnvelopes_AddEnvelopeForm);
  Application.Run;
end.
