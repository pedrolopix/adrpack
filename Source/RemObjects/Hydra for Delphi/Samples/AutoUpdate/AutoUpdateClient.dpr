program AutoUpdateClient;

uses
  Forms,
  fAutoUpdateMainForm in 'fAutoUpdateMainForm.pas' {AutoUpdateMainForm},
  fAboutForm in 'fAboutForm.pas' {AboutForm},
  dmAutoUpdateClientData in 'dmAutoUpdateClientData.pas' {AutoUpdateClientData: TDataModule};

{$R *.res}

begin
  Application.Initialize;
  Application.Title := 'AutoUpdate Client';
  Application.CreateForm(TAutoUpdateClientData, AutoUpdateClientData);
  Application.ShowMainForm := FALSE;
  Application.CreateForm(TAutoUpdateMainForm, AutoUpdateMainForm);

  with AutoUpdateClientData do begin
    if not Interactive then
      if not CheckForUpdates then begin
        Application.Terminate;
        Exit
      end;
    end;

  Application.ShowMainForm := TRUE;
  Application.Run;
end.

