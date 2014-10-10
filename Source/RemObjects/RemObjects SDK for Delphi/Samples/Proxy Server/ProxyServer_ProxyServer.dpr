program ProxyServer_ProxyServer;

uses
  Forms,
  ProxyServer_ProxyServer_Main in 'ProxyServer_ProxyServer_Main.pas' {ProxyServer_ProxyServer_MainForm},
  ProxyServer_ProxyServer_Impl in 'ProxyServer_ProxyServer_Impl.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.Title := 'ProxyServer - Proxy Server';
  Application.CreateForm(TProxyServer_ProxyServer_MainForm, ProxyServer_ProxyServer_MainForm);
  Application.Run;
end.
