unit RoEventConnectionSupertTcp;

interface
uses RoEventConnection, uROClient;

type
  TSuperTcp=Class(TConnection)
  protected
    function GetROChannelClass:TROTransportChannelClass; override;
    function GetROMessageClass:TROMessageClass; override;
  public
    Procedure Connect(AServer:String;APort:Integer); override;
  End;

implementation

uses
  uROBinMessage, uROSuperTCPChannel;

{ TSuperTcpIp }

procedure TSuperTcp.Connect(AServer: String; APort: Integer);
begin
  Inherited Connect(AServer,APort);
  (ROChannel as TROSuperTcpChannel).Host   := AServer;
  (ROChannel as TROSuperTcpChannel).Port   := APort;
  (ROChannel as TROSuperTcpChannel).Active := True;
end;

function TSuperTcp.GetROChannelClass: TROTransportChannelClass;
begin
  Result:=TROSuperTcpChannel;
end;

function TSuperTcp.GetROMessageClass: TROMessageClass;
begin
  Result:=TRoBinMessage;
end;

end.
