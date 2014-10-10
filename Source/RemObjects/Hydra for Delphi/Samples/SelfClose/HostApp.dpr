program HostApp;

uses
  Forms,
  fHostForm in 'fHostForm.pas' {Form1},
  uSelfCloseInterfaces in 'uSelfCloseInterfaces.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.Title := 'SelfClose Host';
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
