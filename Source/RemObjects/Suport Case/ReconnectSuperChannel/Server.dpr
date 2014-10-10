program Server;

{#ROGEN:TestLib.rodl} // RemObjects: Careful, do not remove!

uses
  uROComInit,
  Forms,
  fServerForm in 'fServerForm.pas' {ServerForm},
  TestLib_Intf in 'TestLib_Intf.pas',
  TestLib_Invk in 'TestLib_Invk.pas',
  Test_Impl in 'Test_Impl.pas' {Test: TRORemoteDataModule},
  ProtectedService_Impl in 'ProtectedService_Impl.pas' {ProtectedService: TRORemoteDataModule},
  TestLib_Async in 'TestLib_Async.pas';

{$R *.res}
{$R RODLFile.res}

begin
  Application.Initialize;
  Application.CreateForm(TServerForm, ServerForm);
  Application.Run;
end.
