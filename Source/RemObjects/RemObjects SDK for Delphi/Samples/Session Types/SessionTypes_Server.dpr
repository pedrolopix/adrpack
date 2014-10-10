program SessionTypes_Server;


{#ROGEN:SessionTypesLibrary.rodl} // RemObjects: Careful, do not remove!

uses
  uROComInit,
  Forms,
  SessionTypes_ServerMain in 'SessionTypes_ServerMain.pas' {SessionTypes_ServerMainForm},
  SessionTypesLibrary_Intf in 'SessionTypesLibrary_Intf.pas',
  SessionTypesLibrary_Invk in 'SessionTypesLibrary_Invk.pas',
  SessionTypesService_Impl in 'SessionTypesService_Impl.pas' {SessionTypesService: TRORemoteDataModule},
  LoginService_Impl in 'LoginService_Impl.pas' {LoginService: TRORemoteDataModule},
  SessionTypes_Server_DBSessionManager in 'SessionTypes_Server_DBSessionManager.pas' {SessionTypes_Server_DBSessionManagerForm: TDataModule};

{$R *.res}

begin
  Application.Initialize;
  Application.Title := 'SessionTypes - Server';
  Application.CreateForm(TSessionTypes_Server_DBSessionManagerForm, SessionTypes_Server_DBSessionManagerForm);
  Application.CreateForm(TSessionTypes_ServerMainForm, SessionTypes_ServerMainForm);
  Application.Run;
end.
