program DataSnapServer;

uses
  QForms,
  DataSnapServerMain in 'DataSnapServerMain.pas' {DataSnapServerMainForm},
  DatasnapServerData in 'DatasnapServerData.pas' {DataSnapServerDataModule: TRODataSnapModule};

{$R *.res}

begin
  Application.Initialize;
  Application.Title := 'DataSnap Server (Kylix)';
  Application.CreateForm(TDataSnapServerMainForm, DataSnapServerMainForm);
  Application.Run;
end.
