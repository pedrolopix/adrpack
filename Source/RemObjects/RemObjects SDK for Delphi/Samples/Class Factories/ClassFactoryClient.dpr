program ClassFactoryClient;

uses
  Forms,
  ClassFactoryClientMain in 'ClassFactoryClientMain.pas' {ClassFactoryClientMainForm},
  ClassFactoryLibrary_Intf in 'ClassFactoryLibrary_Intf.pas';

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TClassFactoryClientMainForm, ClassFactoryClientMainForm);
  Application.Run;
end.
