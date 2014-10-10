program $PRJNAME;

{#ROGEN:$SVCLIBNAME.rodl} // RemObjects: Careful, do not remove!

uses
  Forms,
  fMainForm in 'fMainForm.pas' {Form1},
  fServerDataModule in 'fServerDataModule.pas' {ServerDataModule: TDataModule},
  fClientDataModule in 'fClientDataModule.pas' {ClientDataModule: TDataModule};

{$R *.res}
{$R RODLFile.res}

begin
  Application.Initialize;
  Application.CreateForm(TForm1, Form1);
  Application.CreateForm(TServerDataModule, ServerDataModule);
  Application.CreateForm(TClientDataModule, ClientDataModule);
  Application.Run;
end.
