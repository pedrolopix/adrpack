program VariantsClient;

uses
  uROComInit,
  Forms,
  VariantsClientMain in 'VariantsClientMain.pas' {VariantsClientMainForm};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TVariantsClientMainForm, VariantsClientMainForm);
  Application.Run;
end.
