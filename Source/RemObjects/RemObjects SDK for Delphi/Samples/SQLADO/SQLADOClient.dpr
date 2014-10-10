program SQLADOClient;

uses
  Forms,
  SQLADOClientMain in 'SQLADOClientMain.pas' {SQLADOClientMainForm},
  SQLADOLibrary_Intf in 'SQLADOLibrary_Intf.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.Title := 'SQL ADO Client';
  Application.CreateForm(TSQLADOClientMainForm, SQLADOClientMainForm);
  Application.Run;
end.
