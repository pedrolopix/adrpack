program DXHost;

uses
  Forms,
  fBaseMainForm in '..\Shared\fBaseMainForm.pas' {BaseMainForm},
  fDXMainForm in 'fDXMainForm.pas' {DXMainForm};
  
{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TDXMainForm, DXMainForm);
  Application.Run;
end.
 
