program HYModuleExplorer;

uses
  Forms,
  fMainForm in 'fMainForm.pas' {MainForm},
  fVisualPluginTester in 'fVisualPluginTester.pas' {VisualPluginTester},
  fNonVisualPluginTester in 'fNonVisualPluginTester.pas' {NonVisualPluginTester},
  fPluginTester in 'fPluginTester.pas' {PluginTester};

{$R *.res}

begin
  Application.Initialize;
  Application.Title := 'Hydra Module Explorer';
  Application.CreateForm(TMainForm, MainForm);
  Application.Run;
end.
