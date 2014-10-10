program MegaDemoClient;

uses
  Forms,
  MegaDemoClientMain in 'MegaDemoClientMain.pas' {MegaDemoClientMainForm},
  MegaDemoCustomClass in 'MegaDemoCustomClass.pas';

{$R *.RES}

begin
  Application.Initialize;
  Application.Title := 'RemObjects MegaDemo Client';
  Application.CreateForm(TMegaDemoClientMainForm, MegaDemoClientMainForm);
  Application.Run;
end.
