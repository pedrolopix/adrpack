program NamedPipeClient;

uses
  uROComInit,
  Forms,
  NamedPipeClientMain in 'NamedPipeClientMain.pas' {NamedPipeClientMainForm};

{$R *.res}

begin
  Application.Initialize;
  Application.Title := 'Named Pipes Client';
  Application.CreateForm(TNamedPipeClientMainForm, NamedPipeClientMainForm);
  Application.Run;
end.
