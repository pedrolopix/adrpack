program ArraysClient;

uses 
  uROComInit,
  Forms,
  ArraysClientMain in 'ArraysClientMain.pas' {ArraysClientMainForm};

{$R *.res}

begin
  Application.Initialize;
  Application.Title := 'Arrays Client';
  Application.CreateForm(TArraysClientMainForm, ArraysClientMainForm);
  Application.Run;
end.
