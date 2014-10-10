unit RoEventConnection;

interface
uses classes, uROClient;

type
  TCustomConnection=Class(TInterfacedPersistent)
  private
    FROChannel: TROTransportChannel;
    FROMessage: TROMessage;
    function GetROChannel: TROTransportChannel;
    function GetROMessage: TROMessage;
  protected
    function GetROChannelClass:TROTransportChannelClass; virtual;
    function GetROMessageClass:TROMessageClass; virtual;
  public
    constructor Create;
    destructor Destroy; override;
    Procedure Connect(AServer:String;APort:Integer); virtual;
    procedure Disconnect;
    Property ROChannel:TROTransportChannel read GetROChannel;
    Property ROMessage:TROMessage read GetROMessage;
    Property ROChannelClass:TROTransportChannelClass read GetROChannelClass;
    Property ROMessageClass:TROMessageClass read GetROMessageClass;
  end;

  TConnectionClass= Class of TConnection;
  TConnection=Class(TCustomConnection);

  TCutomRemote=Class(TInterfacedPersistent)
  private
    FConnected:Boolean;
    FServerName:String;
    FServerPort:Integer;
    FConnection:TConnection;
    FConnectionClass:TConnectionClass;
  protected
    function GetConnectionClass:TConnectionClass; Virtual;
    function GetConnection: TConnection;
    procedure SetConnectionClass(const Value: TConnectionClass);
  public
    constructor Create;
    Procedure Connect(AServer:String;APort:Integer); virtual;
    procedure Disconnect; virtual;
    destructor Destroy; override;
    property Connection:TConnection read GetConnection;
    property ConnectionClass:TConnectionClass read GetConnectionClass write SetConnectionClass;
    property ServerName:String read FServerName;
    property ServerPort:Integer read FServerPort;
  End;
  

implementation

uses
  SysUtils;

{ TCustomConnection }

procedure TCustomConnection.Connect(AServer: String; APort: Integer);
begin

end;

constructor TCustomConnection.Create;
begin
end;

destructor TCustomConnection.Destroy;
begin
  Disconnect;
  inherited;
end;

procedure TCustomConnection.Disconnect;
begin
  FreeAndNil(FROChannel);
  FreeAndNil(FROMessage);
end;

function TCustomConnection.GetROChannel: TROTransportChannel;
begin
  if Not Assigned(FROChannel) then
  begin
    FROChannel:=GetROChannelClass.Create(nil);
  end;
  result:=FROChannel;
end;

function TCustomConnection.GetROMessage: TROMessage;
begin
  if Not Assigned(FROMessage) then
  begin
    FROMessage:=GetROMessageClass.Create;
  end;
  result:=FROMessage;
end;

function TCustomConnection.GetROChannelClass: TROTransportChannelClass;
begin
  Result:=nil;
end;

function TCustomConnection.GetROMessageClass: TROMessageClass;
begin
  Result:=nil;
end;

{ TCutomRemote }

procedure TCutomRemote.Connect(AServer: String; APort: Integer);
begin
  if FConnected and (not SameText(AServer,ServerName)) and (APort<>ServerPort) then
  begin
    Disconnect;
  end;
  
  if FConnected then exit;
  Disconnect;
  FServerName:=AServer;
  FServerPort:=APort;
  Connection.Connect(AServer,APort);
  FConnected:=true;
end;

constructor TCutomRemote.Create;
begin
  FConnected:=False;
  FConnection:=nil;
  FConnectionClass:=nil;
end;

destructor TCutomRemote.Destroy;
begin
  Disconnect;
  inherited;
end;

procedure TCutomRemote.Disconnect;
begin
  FConnected:=false;
end;

function TCutomRemote.GetConnection: TConnection;
begin
  if not Assigned(FConnection) then
  begin
    FConnection:=GetConnectionClass.Create;
  end;
  result:=FConnection;
end;

function TCutomRemote.GetConnectionClass: TConnectionClass;
begin
  Result:=FConnectionClass;
end;

procedure TCutomRemote.SetConnectionClass(const Value: TConnectionClass);
begin
  FConnectionClass:=Value;
end;

end.
