program TB2KHost;

uses
  Forms,
  fBaseMainForm in '..\Shared\fBaseMainForm.pas' {BaseMainForm},
  fTB2KMainForm in 'fTB2KMainForm.pas' {TB2KMainForm};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TTB2KMainForm, TB2KMainForm);
  Application.Run;
end.
