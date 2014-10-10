program DispatchNotifierClient;

uses
  Forms,
  DispatchNotifierClientMain in 'DispatchNotifierClientMain.pas' {DispatchNotifierClientMainForm};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TDispatchNotifierClientMainForm, DispatchNotifierClientMainForm);
  Application.Run;
end.
