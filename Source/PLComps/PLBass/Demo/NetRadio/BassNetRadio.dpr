program BassNetRadio;

uses
  Forms,
  BassNetRadioMainForm in 'BassNetRadioMainForm.pas' {Form1},
  PLBass in '..\Source\PLBass.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
