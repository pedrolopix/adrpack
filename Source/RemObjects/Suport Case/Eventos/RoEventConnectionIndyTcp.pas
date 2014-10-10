unit RoEventConnectionIndyTcp;

interface
uses RoEventConnection, uROClient;

type
  TIndyTcp=Class(TConnection)
  protected
    function GetROChannelClass:TROTransportChannelClass; override;
    function GetROMessageClass:TROMessageClass; override;
  public
    Procedure Connect(AServer:String;APort:Integer); override;
  End;

implementation

uses
  uROBinMessage, uROIndyTCPChannel;

{ TTcpIp }

procedure TIndyTcp.Connect(AServer: String; APort: Integer);
begin
  Inherited Connect(AServer,APort);
  (ROChannel as TROIndyTcpChannel).Host   := AServer;
  (ROChannel as TROIndyTcpChannel).Port   := APort;
end;

function TIndyTcp.GetROChannelClass: TROTransportChannelClass;
begin
  Result:=TROIndyTcpChannel;
end;

function TIndyTcp.GetROMessageClass: TROMessageClass;
begin
  Result:=TRoBinMessage;
end;

end.
