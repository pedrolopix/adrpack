program GettingStarted;

uses
  madExcept,
  Forms,
  Spring.Persistence.Adapters.SQLite,
  ProductModel in 'Source\ProductModel.pas',
  ViewEditProduct in 'Views\ViewEditProduct.pas' {ProductEditForm},
  ViewMain in 'Views\ViewMain.pas' {MainForm},
  SQLite3 in '..\..\External\SQLite3\SQLite3.pas',
  SQLiteTable3 in '..\..\External\SQLite3\SQLiteTable3.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TMainForm, MainForm);
  Application.Run;
end.
