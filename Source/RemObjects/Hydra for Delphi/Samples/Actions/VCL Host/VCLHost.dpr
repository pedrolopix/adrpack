program VCLHost;

uses
  Forms,
  fBaseMainForm in '..\Shared\fBaseMainForm.pas' {BaseMainForm},
  fVCLMainForm in 'fVCLMainForm.pas' {VCLMainForm};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TVCLMainForm, VCLMainForm);
  Application.Run;
end.
 
