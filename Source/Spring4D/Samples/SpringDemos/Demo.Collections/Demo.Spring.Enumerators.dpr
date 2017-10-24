program Demo.Spring.Enumerators;

uses
   madExcept,
 Forms,
  frmEnumerableDemo in 'frmEnumerableDemo.pas' {EnumerationDemoForm};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TEnumerationDemoForm, EnumerationDemoForm);
  Application.Run;
end.
