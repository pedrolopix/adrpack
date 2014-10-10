unit RoEvents.Server;

interface

uses
  SysUtils, Classes, uROClient, uROBinMessage, uROServer, uROSuperTCPServer,
  uROEventRepository, uROSessions, uROIndyTCPServer, uROIndyHTTPServer,
  uROBaseSuperHttpChannel;

type
  TRoEventServer = class(TDataModule)
    ROSuperTcpServer: TROSuperTcpServer;
    ROBinMessage: TROBinMessage;
    ROInMemorySessionManager: TROInMemorySessionManager;
    ROInMemoryEventRepository: TROInMemoryEventRepository;
    ROIndyTCPServer: TROIndyTCPServer;
    ROIndyHTTPServer: TROIndyHTTPServer;
  private
    { Private declarations }
  public
    { Public declarations }
    Procedure StartSupertTCPServer(Port:Integer);
    procedure StartIndyTCPServer(Port: Integer);
    procedure StartIndyHTTPServer(Port: Integer);
  end;

var
  RoEventServer: TRoEventServer;

implementation

{$R *.dfm}

procedure TRoEventServer.StartSupertTCPServer(Port: Integer);
begin
  if ROSuperTcpServer.Active then exit;

  ROSuperTcpServer.Port:=Port;
  ROSuperTcpServer.Active:=True;
end;

procedure TRoEventServer.StartIndyHTTPServer(Port: Integer);
begin
  ROIndyHTTPServer.Port:=Port;
  ROIndyHTTPServer.Active:=True;
end;

procedure TRoEventServer.StartIndyTCPServer(Port: Integer);
begin
  ROIndyTCPServer.Port:=Port;
  ROIndyTCPServer.Active:=True;
end;


end.
