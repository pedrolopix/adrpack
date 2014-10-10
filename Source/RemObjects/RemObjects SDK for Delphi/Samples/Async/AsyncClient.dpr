program AsyncClient;

uses
  Forms,
  AsyncClientMain in 'AsyncClientMain.pas' {AsyncClientMainForm},
  async_EmailSettings in 'async_EmailSettings.pas' {async_EmailSettingsForm};

{$R *.res}

begin
  Application.Initialize;
  Application.Title := 'Async Client';
  Application.CreateForm(TAsyncClientMainForm, AsyncClientMainForm);
  Application.Run;
end.
