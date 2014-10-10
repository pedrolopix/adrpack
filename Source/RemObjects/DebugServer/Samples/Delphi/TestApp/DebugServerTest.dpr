program DebugServerTest;

uses
  Forms,
  eDebugServer,
  Main in 'Main.pas' {Form1};

{$R *.res}

begin
  DebugServer.ProjectName := 'DebugServer Test for Windows';
  
  Application.Initialize;
  Application.Title := 'DebugServer Test';
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.                                              
