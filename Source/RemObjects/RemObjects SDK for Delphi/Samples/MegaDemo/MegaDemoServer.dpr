program MegaDemoServer;

{#ROGEN:MegaDemoLibrary.rodl} // RemObjects: Careful, do not remove!

uses
  uROComInit,
  Forms,
  MegaDemoServerMain in 'MegaDemoServerMain.pas' {MegaDemoServerMainForm},
  MegaDemoCustomClass in 'MegaDemoCustomClass.pas',
  MegaDemoLibrary_Intf in 'MegaDemoLibrary_Intf.pas',
  MegaDemoLibrary_Invk in 'MegaDemoLibrary_Invk.pas',
  MegaDemoService_Impl in 'MegaDemoService_Impl.pas' {MegaService: TDARemoteService};

{$R *.RES}
{$R RODLFile.res}

begin
  Application.Initialize;
  Application.Title := 'RemObjects MegaDemo Server';
  Application.CreateForm(TMegaDemoServerMainForm, MegaDemoServerMainForm);
  Application.Run;
end.
