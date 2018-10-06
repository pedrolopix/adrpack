program PLMixerDemo;

uses
  Forms,
  Unit5 in 'Unit5.pas' {Form5},
  PLMixer in '..\source\PLMixer.pas',
  MixerTemplateForm in 'MixerTemplateForm.pas' {FormMixerTemplate},
  plAnimationMath in '..\..\PLAnimation\source\plAnimationMath.pas';

{ .$R *.res }

begin
  Application.Initialize;
  // Application.MainFormOnTaskbar := True;
  Application.CreateForm(TForm5, Form5);
  Application.Run;

end.
