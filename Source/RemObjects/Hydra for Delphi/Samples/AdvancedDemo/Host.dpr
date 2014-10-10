program Host;

uses
  Forms,
  fHostForm in 'fHostForm.pas' {HostForm};

{$R *.res}

begin
  Application.Initialize;
  Application.Title := 'Advanced Demo';
  Application.CreateForm(THostForm, HostForm);
  Application.Run;
end.
