program bassMixer;

uses
  Forms,
  Unit1 in 'Unit1.pas' {Form1},
  BASS in '..\..\Source\bass.pas',
  PLBass in '..\..\Source\PLBass.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
