program UnmanagedHost;

uses
  Forms,
  fMain in 'fMain.pas' {MainForm},
  ManagedSharedCode_Import in 'ManagedSharedCode_Import.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.Title := 'Hydra 3.0 Unmanagd Host';
  Application.CreateForm(TMainForm, MainForm);
  Application.Run;
end.
