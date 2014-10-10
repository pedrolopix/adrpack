program VisualizerHost;

uses
  Forms,
  fMain in 'fMain.pas' {MainForm},
  Visualizer_Import in 'Visualizer_Import.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.Title := 'Hydra 3.0 Dephi/WPF';
  Application.CreateForm(TMainForm, MainForm);
  Application.Run;
end.
