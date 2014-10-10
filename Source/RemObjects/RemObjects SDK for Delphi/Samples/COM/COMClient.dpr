program COMClient;

uses
  Forms,
  COM_Main in 'COM_Main.pas' {COM_MainForm},
  ROCOM_TLB in 'ROCOM_TLB.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.Title := 'COM Test Client';
  Application.CreateForm(TCOM_MainForm, COM_MainForm);
  Application.Run;
end.
