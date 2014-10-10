unit RoEventConnectionSupertHTTP;

interface
uses RoEventConnection, uROClient;

type
  TSuperHTTP=Class(TConnection)
  protected
    function GetROChannelClass:TROTransportChannelClass; override;
    function GetROMessageClass:TROMessageClass; override;
  public
    Procedure Connect(AServer:String;APort:Integer); override;
  End;

implementation

uses
  uROBinMessage, uROIndySuperHttpChannel, SysUtils;

{ TSuperHTTPIp }

procedure TSuperHTTP.Connect(AServer: String; APort: Integer);
begin
  Inherited Connect(AServer,APort);
  (ROChannel as TROIndySuperHttpChannel).TargetUrl:='http://'+AServer+':'+IntToStr(APort)+'/bin';
  (ROChannel as TROIndySuperHttpChannel).Active := True;
end;

function TSuperHTTP.GetROChannelClass: TROTransportChannelClass;
begin
  Result:=TROIndySuperHttpChannel;
end;

function TSuperHTTP.GetROMessageClass: TROMessageClass;
begin
  Result:=TRoBinMessage;
end;

end.
