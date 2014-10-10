program $PRJNAME;

{#ROGEN:$SVCLIBNAME.rodl} // RemObjects: Careful, do not remove!

uses
  uROComInit,
  SvcMgr,
  Unit1 in 'Unit1.pas' {Service1: TService};

{$R *.RES}
{$R RODLFile.res}

begin
  Application.Initialize;
  Application.CreateForm(TService1, Service1);
  Application.Run;
end.
