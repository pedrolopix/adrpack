unit RoFilesForm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uROClient, uROSuperTCPChannel, uROServer, uROSuperTCPServer,
  uROBinMessage, uROClientIntf, uRoTypes, StdCtrls, uROIndyTCPServer,
  uROIndyTCPChannel, uROBPDXTCPServer;

type
  TRoFileTestForm = class(TForm)
    BtStartTest: TButton;
    mmo1: TMemo;
    procedure BtStartTestClick(Sender: TObject);
  private
    { Private declarations }
    function FileNameTemp : string;
    Procedure TesteSuperTCP(FileName:String);
    Procedure TesteService1(const aMessage: IROMessage; aTransportChannel: IROTransportChannel;FileName:String);
    Procedure TesteService3(const aMessage: IROMessage; aTransportChannel: IROTransportChannel;FileName:String);
    Procedure TesteService2(const aMessage: IROMessage; aTransportChannel: IROTransportChannel;FileName:String);
    procedure TesteTCP(FileName:String);
    procedure ExecuteTestes(const aMessage: IROMessage;
  aTransportChannel: IROTransportChannel;FileName:String);
    Procedure Info(Msg:String);
  public
    { Public declarations }
  end;

var
  RoFileTestForm: TRoFileTestForm;

implementation

uses RoFiles_Intf, cgcrc32, ROFile1_Impl, uROEncryption, ServiceCgUpdate_Impl;

{$R *.dfm}

{ TRoFileTestForm }

procedure TRoFileTestForm.BtStartTestClick(Sender: TObject);
begin
  TesteTCP(ExtractFilePath(ParamStr(0))+'\Ficheiro1.dat');
  TesteTCP(ExtractFilePath(ParamStr(0))+'\Ficheiro.dat');
  //TesteSuperTCP;
  Info('Done.');
end;

procedure TRoFileTestForm.ExecuteTestes(const aMessage: IROMessage;
  aTransportChannel: IROTransportChannel;FileName:String);
var
  I: Integer;
begin
  for I := 1 to 3  do
  begin
    try
      Info('    Teste '+IntToStr(i)+' started');
      case i of
        1:TesteService1(aMessage,aTransportChannel,FileName);
        2:TesteService2(aMessage,aTransportChannel,FileName);
        3:TesteService3(aMessage,aTransportChannel,FileName);
      end;

      Info('    Teste '+IntToStr(i)+' ok.');
    Except
      on e:exception do Info('    Teste '+IntToStr(i)+' error:'+e.message);
    end;
  end;
end;

function TRoFileTestForm.FileNameTemp: string;
begin
  result:= ExtractFilePath(ParamStr(0))+'\Ficheiro.tmp';
end;

procedure TRoFileTestForm.Info(Msg: String);
begin
  mmo1.Lines.Add(msg);
end;

procedure TRoFileTestForm.TesteService1(const aMessage: IROMessage;
  aTransportChannel: IROTransportChannel;FileName:String);
var RoFile:IROFiles;
    TheFile:Binary;
    Crc32,Crc32Tmp:Int64;
begin
  RoFile:=CoROFiles.Create(aMessage,aTransportChannel);

  if RoFile.Ping<>'pong' then Raise Exception.Create('ping error');

  Crc32:=CalcCrc32File(FileName);
  RoFile.GetFile(FileName,TheFile);
  TheFile.SaveToFile(FileNameTemp);
  Crc32Tmp:=CalcCrc32File(FileNameTemp);
  if Crc32<>Crc32Tmp then Raise Exception.Create('GetFile CRC error');

  FreeAndNil(TheFile);
  TheFile:=Binary.Create;
  TheFile.LoadFromFile(FileName);
  RoFile.SendFile(FileNameTemp,TheFile);

  Crc32Tmp:=CalcCrc32File(FileNameTemp);
  if Crc32<>Crc32Tmp then Raise Exception.Create('SendFile CRC error');

end;

procedure TRoFileTestForm.TesteService3(const aMessage: IROMessage;
  aTransportChannel: IROTransportChannel;FileName:String);
var RoFile:IServiceCgUpdate;
    TheFile:Binary;
    Crc32,Crc32Tmp:Int64;
begin
  RoFile:=CoServiceCgUpdate.Create(aMessage,aTransportChannel);

  Crc32:=CalcCrc32File(FileName);
  RoFile.GetFicheiro('',FileName,0,0,TheFile);
  TheFile.SaveToFile(FileNameTemp);
  Crc32Tmp:=CalcCrc32File(FileNameTemp);
  if Crc32<>Crc32Tmp then Raise Exception.Create('GetFicheiro CRC error');

  FreeAndNil(TheFile);
end;

procedure TRoFileTestForm.TesteService2(const aMessage: IROMessage;
  aTransportChannel: IROTransportChannel;FileName:String);
var RoFile:IROFile1;
    TheFile:Binary;
    Crc32,Crc32Tmp:Int64;
begin
  RoFile:=CoROFile1.Create(aMessage,aTransportChannel);

  Crc32:=CalcCrc32File(FileName);
  RoFile.GetFicheiro('',FileName,0,0,TheFile);
  TheFile.SaveToFile(FileNameTemp);
  Crc32Tmp:=CalcCrc32File(FileNameTemp);
  if Crc32<>Crc32Tmp then Raise Exception.Create('GetFicheiro CRC error');

  FreeAndNil(TheFile);
end;

procedure TRoFileTestForm.TesteSuperTCP(FileName:String);
Var Server : TROSuperTcpServer;
    Channel: TROSuperTcpChannel;
    BinMessageSrv: TROBinMessage;
    BinMessageCli: TROBinMessage;
    Dispatcher:TROMessageDispatcher;
begin
  Server        := TROSuperTcpServer.Create(nil);
  BinMessageSrv := TROBinMessage.Create(nil);
  Channel       := TROSuperTcpChannel.Create(nil);
  BinMessageCli := TROBinMessage.Create(nil);
  try
    //Config server
    Dispatcher:=Server.Dispatchers.Add as TROMessageDispatcher;
    Dispatcher.Message:= BinMessageSrv;
    Dispatcher.Enabled:=true;
    Server.Port:=8095;
    Server.MaxPackageSize:=MaxInt;
    Server.Active:=true;

    //Config Client
    Channel.Host:='127.0.0.1';
    Channel.Port:=8095;

    ExecuteTestes(BinMessageCli,Channel,FileName);

  finally
    Server.free;
    BinMessageSrv.Free;
    BinMessageCli.Free;
    Channel.free;
  end;
end;

procedure TRoFileTestForm.TesteTCP(FileName:String);
Var Server : TROIndyTCPServer;
    //Server : TROBPDXTCPServer;
    Channel: TROIndyTCPChannel;
    BinMessageSrv: TROBinMessage;
    BinMessageCli: TROBinMessage;
    Dispatcher:TROMessageDispatcher;
begin
  Info('');
  Info('TROIndyTCPServer & TROBinMessage - Start');
  Server        := TROIndyTCPServer.Create(nil);
  BinMessageSrv := TROBinMessage.Create(nil);
  Channel       := TROIndyTCPChannel.Create(nil);
  BinMessageCli := TROBinMessage.Create(nil);
  try
    //Config server
    BinMessageSrv.UseCompression:=true;
    Dispatcher:=Server.Dispatchers.Add as TROMessageDispatcher;
    Dispatcher.Message:= BinMessageSrv;
    Dispatcher.Enabled:=true;
    Server.Port:=8095;
    Server.Active:=true;

    //Config Client
    Channel.Host:='127.0.0.1';
    Channel.Port:=8095;
    BinMessageCli.UseCompression:=true;

    ExecuteTestes(BinMessageCli,Channel,FileName);

  finally
    Server.free;
    BinMessageSrv.Free;
    Channel.free;
    BinMessageCli.Free;
    Info('TROIndyTCPServer & TROBinMessage - End.');
  end;
end;


end.
