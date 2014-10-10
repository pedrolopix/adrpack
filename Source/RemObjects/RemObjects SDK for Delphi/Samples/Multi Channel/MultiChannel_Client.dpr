program MultiChannel_Client;

uses
  Forms,
  MultiChannel_ClientMain in 'MultiChannel_ClientMain.pas' {MultiChannel_ClientMainForm},
  MultiChannel_ClientData in 'MultiChannel_ClientData.pas' {MultiChannel_ClientDataMain: TDataModule};

{$R *.res}

begin
  Application.Initialize;
  Application.Title := 'MultiChannel - Client';
  Application.CreateForm(TMultiChannel_ClientDataMain, MultiChannel_ClientDataMain);
  Application.CreateForm(TMultiChannel_ClientMainForm, MultiChannel_ClientMainForm);
  Application.Run;
end.
