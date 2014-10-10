unit uHYROModuleManager;

interface

uses
  SysUtils, Classes, uHYModuleManager, uHYIntf, uROClient, uHYROIntf;

type
  { THYROModuleManager }
  THYROModuleManager = class(THYModuleManager, IInterface, IHYHost, IHYRemObjectsHost)
  private
    fROMessage: TROMessage;
    fROChannel: TROTransportChannel;

    procedure SetROChannel(const Value: TROTransportChannel);
    procedure SetROMessage(const Value: TROMessage);
    function GetClientID: TGUID;

  protected
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;

    { IHYRemObjectsHost }
    function GetROChannel: TROTransportChannel;
    function GetROMessage: TROMessage;

  public
    property ClientID: TGUID read GetClientID;

  published
    property ROMessage: TROMessage read GetROMessage write SetROMessage;
    property ROChannel: TROTransportChannel read GetROChannel write SetROChannel;
  end;

implementation

{ THYROModuleManager }

function THYROModuleManager.GetClientID: TGUID;
begin
  if Assigned(fROMessage)
    then result := fROMessage.ClientID
    else result := EmptyGUID;
end;

function THYROModuleManager.GetROChannel: TROTransportChannel;
begin
  result := fROChannel
end;

function THYROModuleManager.GetROMessage: TROMessage;
begin
  result := fROMessage
end;

procedure THYROModuleManager.Notification(AComponent: TComponent;
  Operation: TOperation);
begin
  inherited;

  if (Operation<>opRemove) then Exit;

  if (AComponent=fROMessage) then fROMessage := NIL
  else if (AComponent=fROChannel) then fROChannel := NIL
end;

procedure THYROModuleManager.SetROChannel(
  const Value: TROTransportChannel);
begin
  fROChannel := Value;

  if (fROChannel<>NIL)
    then fROChannel.FreeNotification(Self);
end;

procedure THYROModuleManager.SetROMessage(const Value: TROMessage);
begin
  fROMessage := Value;

  if (fROMessage<>NIL)
    then fROMessage.FreeNotification(Self);
end;

end.
