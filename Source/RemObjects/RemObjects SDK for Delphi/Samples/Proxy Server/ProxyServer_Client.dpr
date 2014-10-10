program ProxyServer_Client;

uses
  Forms,
  ProxyServer_Client_Main in 'ProxyServer_Client_Main.pas' {ProxyServer_Client_MainForm};

{$R *.res}

begin
  Application.Initialize;
  Application.Title := 'ProxyServer - Client';
  Application.CreateForm(TProxyServer_Client_MainForm, ProxyServer_Client_MainForm);
  Application.Run;
end.
