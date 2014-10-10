unit RoEventObj;

interface

uses
  Classes, ROEventTest_Intf, uROClient, uROEventRepository, RoEventConnection;

type
  TRemote=Class;
  TReceiveMessageClass=Class of TOnReceiveMessage;
  TOnReceiveMessageEvent=Procedure(Command,Argument:String) of Object;
  PMethod = ^TMethod;

  TOnReceiveMessage=Class(TCutomRemote,IEvent)
  private
    FList:TList;
    FEventReceiver:TROEventReceiver;
    FRemote:TRemote;
  protected
    procedure ReceiveMessage(const Command: String; const Arg: String);
  public
    constructor Create(ARemote:TRemote);
    Procedure Connect(AServer:String;APort:Integer); override;
    procedure Disconnect; override;
    Procedure Add(Event:TOnReceiveMessageEvent);
    Procedure Remove(Event:TOnReceiveMessageEvent);
    destructor Destroy; override;
  End;

  TRemote=Class(TCutomRemote)
  private
    FOnReceiveMessage: TOnReceiveMessage;
    FService:IService;
    function GetService: IService;
  public
    constructor Create(AConnectionClass:TConnectionClass);
    Procedure Connect(AServer:String;APort:Integer); Override;
    procedure Disconnect; Override;
    procedure SendMessage(Command,Arg:String);
    destructor Destroy; override;
    Property OnReceiveMessage:TOnReceiveMessage read FOnReceiveMessage;
    property Service:IService read GetService;
  End;

implementation

uses
  SysUtils, RoEventConnectionSupertTcp;

{ TRemote }

procedure TRemote.Connect(AServer: String; APort: Integer);
begin
  inherited;
end;

constructor TRemote.Create(AConnectionClass:TConnectionClass);
begin
  Inherited Create;
  FService:=nil;
  ConnectionClass:=AConnectionClass;
  FOnReceiveMessage:=TOnReceiveMessage.Create(self);
end;

destructor TRemote.Destroy;
begin
  FOnReceiveMessage.Free;
  FService:=nil;
  inherited;
end;

procedure TRemote.Disconnect;
begin
  OnReceiveMessage.Disconnect;
  inherited;
end;

function TRemote.GetService: IService;
begin
  if not Assigned(FService) then
  begin
    FService:=CoService.Create(Connection.ROMessage,Connection.ROChannel);
  end;
  Result:=FService;
end;


procedure TRemote.SendMessage(Command, Arg: String);
begin
  Service.SendMessage(Command,Arg);
end;

{ TOnReceiveMessage }

procedure TOnReceiveMessage.Add(Event: TOnReceiveMessageEvent);
var
  h: PMethod;
begin
  h := New(PMethod);
  h^.Code := TMethod(Event).Code;
  h^.Data := TMethod(Event).Data;
  FList.Add(h);
  Connect(FRemote.ServerName,FRemote.ServerPort);
end;

procedure TOnReceiveMessage.Connect(AServer: String; APort: Integer);
begin
  inherited;

  if Not Assigned(FEventReceiver) then
  begin
    FEventReceiver:=TROEventReceiver.Create(nil);
    FEventReceiver.Channel:=Connection.ROChannel;
    FEventReceiver.Message:=Connection.ROMessage;
    FEventReceiver.ServiceName:= 'Service';
    FEventReceiver.Interval   := 1000;
    FEventReceiver.SynchronizeInvoke:=true;
  end;
  if not FEventReceiver.Active then
  begin
    FEventReceiver.RegisterEventHandlers([EID_Event],[Self]);
    FEventReceiver.Active := True;
  end;

end;

constructor TOnReceiveMessage.Create(ARemote: TRemote);
begin
  inherited Create;
  FRemote:=ARemote;
  FList:=TList.Create;
  ConnectionClass:=ARemote.ConnectionClass;
end;

destructor TOnReceiveMessage.Destroy;
begin
  FreeAndNil(FList);
  inherited;
end;


procedure TOnReceiveMessage.Disconnect;
begin
  inherited;
  if Assigned(FEventReceiver) then
  begin
    FEventReceiver.Active := False;
    FEventReceiver.UnregisterEventHandlers([EID_Event]);
  end;
  FreeAndNil(FEventReceiver);
end;

procedure TOnReceiveMessage.ReceiveMessage(const Command, Arg: String);
var
  cnt: Integer;
begin
  for cnt := 0 to FList.Count-1 do
  begin
    TOnReceiveMessageEvent(FList[cnt]^)(Command,Arg);
  end;
end;

procedure TOnReceiveMessage.Remove(Event: TOnReceiveMessageEvent);
var
  i: Integer;
begin
  for i := 0 to FList.Count-1  do
  begin
    if (TMethod(Event).Code = TMethod(FList[i]^).Code) and
       (TMethod(Event).Data = TMethod(FList[i]^).Data) then
    begin
      Dispose(FList[i]);
      FList.Delete(i);
      Break;
    end;
  end;
  if (FList.Count=0) then Disconnect;
end;


end.
