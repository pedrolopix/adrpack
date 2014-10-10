program Client;

uses
  uROComInit,
  Forms,
  fClientForm in 'fClientForm.pas' {ClientForm},
  TestLib_Async in 'TestLib_Async.pas',
  TestLib_Intf in 'TestLib_Intf.pas';


{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TClientForm, ClientForm);
  Application.Run;
end.

