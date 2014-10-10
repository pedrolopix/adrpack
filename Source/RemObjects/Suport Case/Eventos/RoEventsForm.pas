unit RoEventsForm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uROClient, uROSuperTCPChannel, uROServer, uROSuperTCPServer,
  uROBinMessage, uROClientIntf, uRoTypes, StdCtrls, uROIndyTCPServer,
  uROIndyTCPChannel, uROBPDXTCPServer, RoEventObj, RoEventConnection;

type
  TROEventTestForm = class(TForm)
    mmo1: TMemo;
    btnTest: TButton;
    CbSleep: TCheckBox;
    procedure FormCreate(Sender: TObject);
    procedure btnTestClick(Sender: TObject);
  private
    Procedure Info(Msg:String);
    procedure OnReceiveMessage(Command, Argument: String);
    procedure Teste(AConnectionClass: TConnectionClass;Port:Integer);
    procedure ROExceptionEvent(Sender: TROTransportChannel;
      anException: Exception; var aRetry: Boolean);

  public
  end;

var
  ROEventTestForm: TROEventTestForm;

implementation

uses RoEvents.Server, RoEventConnectionIndyTcp, RoEventConnectionSupertTcp,
  RoEventConnectionSupertHTTP;


{$R *.dfm}


{ TRoFileTestForm }

procedure TROEventTestForm.OnReceiveMessage(Command,Argument:String);
begin
  Info('Receive: ('+Command+','+Argument+')');
end;


procedure TROEventTestForm.ROExceptionEvent(Sender: TROTransportChannel; anException: Exception; var aRetry: Boolean);
begin
  Info('ROExceptionEvent: '+anException.Message);
end;


procedure TROEventTestForm.Teste(AConnectionClass:TConnectionClass;Port:Integer);
Var MyRemote:TRemote;
  I: Integer;
begin
  Info('');
  Info('test: '+AConnectionClass.ClassName);
  MyRemote:=TRemote.Create(AConnectionClass);
  MyRemote.Connection.ROChannel.OnException:=ROExceptionEvent;
  try
    try
      MyRemote.Connect('127.0.0.1',Port);
      MyRemote.OnReceiveMessage.Add(OnReceiveMessage);
      for I := 0 to 10 do
      begin
        MyRemote.SendMessage('cmd',IntToStr(I));
      end;
      if CbSleep.Checked then
      begin
        Sleep(1100);
        application.ProcessMessages;
      end;
      MyRemote.Disconnect;
    finally
      MyRemote.OnReceiveMessage.Remove(OnReceiveMessage);
      MyRemote.free;
    end;
    Info('test end');
  except
    on e:Exception do Info('test end with error:'+e.message);
  end;
end;


procedure TROEventTestForm.btnTestClick(Sender: TObject);
begin
  Teste(TSuperTcp,8095);
  Teste(TIndyTcp,8096);
  //Teste(TSuperHTTP,8097);
end;

procedure TROEventTestForm.FormCreate(Sender: TObject);
begin
  Info('Start SuperTcpServer');
  RoEventServer.StartSupertTCPServer(8095);
  Info('SuperTcpServer Started');
  Info('');  
  Info('Start IndyTcpServer');
  RoEventServer.StartIndyTCPServer(8096);
  Info('IndyTcpServer Started');
  Info('');  
  Info('Start IndyHTTPServer');
  RoEventServer.StartIndyTCPServer(8097);
  Info('IndyHTTPServer Started');
  Info('Done.');
  Info('');
end;

procedure TROEventTestForm.Info(Msg: String);
begin
  mmo1.Lines.Add(msg);
end;


end.
