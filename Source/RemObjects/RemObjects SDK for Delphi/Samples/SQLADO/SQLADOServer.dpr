program SQLADOServer;

{#ROGEN:SQLADOLibrary.rodl} // RemObjects: Careful, do not remove!

uses
  Forms,
  SQLADOServerMain in 'SQLADOServerMain.pas' {SQLADOServerMainForm},
  SQLADOLibrary_Intf in 'SQLADOLibrary_Intf.pas',
  SQLADOLibrary_Invk in 'SQLADOLibrary_Invk.pas',
  SQLADOService_Impl in 'SQLADOService_Impl.pas';

{$R *.RES}
{$R RODLFile.res}

begin
  Application.Initialize;
  Application.Title := 'SQL ADO Server';
  Application.CreateForm(TSQLADOServerMainForm, SQLADOServerMainForm);
  Application.Run;
end.
