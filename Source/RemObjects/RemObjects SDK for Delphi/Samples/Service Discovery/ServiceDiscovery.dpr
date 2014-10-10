program ServiceDiscovery;

uses
  Forms,
  ServiceDiscoveryMain in 'ServiceDiscoveryMain.pas' {ServiceDiscoveryMainForm};

{$R *.res}

begin
  Application.Initialize;
  Application.Title := 'Service Discovery Sample';
  Application.CreateForm(TServiceDiscoveryMainForm, ServiceDiscoveryMainForm);
  Application.Run;
end.
