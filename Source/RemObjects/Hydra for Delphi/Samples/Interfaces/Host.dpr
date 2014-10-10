program Host;

uses
  Forms,
  fHostForm in 'fHostForm.pas' {Form1},
  uCustomInterfaces in 'uCustomInterfaces.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
