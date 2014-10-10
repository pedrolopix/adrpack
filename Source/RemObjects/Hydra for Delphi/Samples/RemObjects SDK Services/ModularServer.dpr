program ModularServer;

{#ROGEN:BaseLibrary.rodl} // RemObjects: Careful, do not remove!

uses
  uROComInit,
  Forms,
  fServerForm in 'fServerForm.pas' {ServerForm},
  BaseLibrary_Intf in 'BaseLibrary_Intf.pas',
  BaseLibrary_Invk in 'BaseLibrary_Invk.pas',
  MainService_Impl in 'MainService_Impl.pas' {MainService: TRORemoteDataModule},
  DummyService_Impl in 'DummyService_Impl.pas' {DummyService: TRORemoteDataModule};

{$R *.res}
{$R RODLFile.res}

begin
  Application.Initialize;
  Application.CreateForm(TServerForm, ServerForm);
  Application.Run;
end.
