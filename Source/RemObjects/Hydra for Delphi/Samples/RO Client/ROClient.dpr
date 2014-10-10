program ROClient;

uses
  Forms,
  fHostForm in 'fHostForm.pas' {HostForm};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(THostForm, HostForm);
  Application.Run;
end.
