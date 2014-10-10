program DataSnapClient;

uses
  Forms,
  DataSnapClientMain in 'DataSnapClientMain.pas' {DataSnapClientMainForm};

{$R *.res}

begin
  Application.Initialize;
  Application.Title := 'DataSnap Client';
  Application.CreateForm(TDataSnapClientMainForm, DataSnapClientMainForm);
  Application.Run;
end.
