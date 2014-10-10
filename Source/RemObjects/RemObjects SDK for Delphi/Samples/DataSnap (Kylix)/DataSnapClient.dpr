program DataSnapClient;

uses
  QForms,
  DatasnapClientMain in 'DatasnapClientMain.pas' {DatasnapClientMainForm};

{$R *.res}

begin
  Application.Initialize;
  Application.Title := 'DataSnap Client (Kylix)';
  Application.CreateForm(TDatasnapClientMainForm, DatasnapClientMainForm);
  Application.Run;
end.
