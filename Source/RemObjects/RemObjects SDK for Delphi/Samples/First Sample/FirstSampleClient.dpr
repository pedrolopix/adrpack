program FirstSampleClient;

uses
  Forms,
  FirstSample_Intf in 'FirstSample_Intf.pas',
  FirstSampleClientMain in 'FirstSampleClientMain.pas' {FirstSampleClientMainForm};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TFirstSampleClientMainForm, FirstSampleClientMainForm);
  Application.Run;
end.
