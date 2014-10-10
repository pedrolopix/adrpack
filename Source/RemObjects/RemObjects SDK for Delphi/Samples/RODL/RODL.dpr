program RODL;

uses
  Forms,
  RODLMain in 'RODLMain.pas' {RODLMainForm};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TRODLMainForm, RODLMainForm);
  Application.Run;
end.
