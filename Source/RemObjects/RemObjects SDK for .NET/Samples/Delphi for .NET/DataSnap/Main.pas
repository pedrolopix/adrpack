unit Main;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, System.ComponentModel, Borland.Vcl.Db, Borland.Vcl.DBClient,
  Borland.Vcl.MConnect, uRODataSnapConnection, Borland.Vcl.StdCtrls,
  Borland.Vcl.Grids, Borland.Vcl.DBGrids, Borland.Vcl.Buttons,
  RemObjects.SDK.Core, RemObjects.SDK.TransportChannels, uROVCLNETWrappers,
  RemObjects.SDK;

type
  TForm1 = class(TForm)
    cds_Authors: TClientDataSet;
    DataSource1: TDataSource;
    DBGrid1: TDBGrid;
    btn_GetProviderNames: TButton;
    btn_Connect: TBitBtn;
    BitBtn2: TBitBtn;
    btn_Disconnect: TBitBtn;
    RODataSnapConnection1: TRODataSnapConnection;
    ROIpHttpChannel1: TROIpHttpChannel;
    ROBinMessage1: TROBinMessage;
    procedure btn_ConnectClick(Sender: TObject);
    procedure btn_GetProviderNamesClick(Sender: TObject);
    procedure btn_DisconnectClick(Sender: TObject);
  private
    procedure InitConnection;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.nfm}

uses
  RemObjects.SDK.Messages,
  uRODataSnap_Intf;


procedure TForm1.InitConnection;
begin
  ro_Connection.Message := ROBinMessage1;
  ro_Connection.Channel := ROWinInetHttpChannel1;
end;

procedure TForm1.btn_ConnectClick(Sender: TObject);
begin
  InitConnection();
  cds_Authors.Open();
  btn_Disconnect.Visible := true;
  btn_Connect.Visible := false;
end;

procedure TForm1.btn_GetProviderNamesClick(Sender: TObject);
var
  lProviderNames: array of string;
  s: string;
  i: integer;
begin
  InitConnection();
  with CoAppServer.Create_('IAppServer',ro_Connection.Message,ro_Connection.Channel) do begin
    lProviderNames := AS_GetProviderNames();
    for i := Low(lProviderNames) to High(lProviderNames) do
      s := s+i.ToString()+' '+lProviderNames[i]+#13#10;
    ShowMessage(s);
  end;
end;

procedure TForm1.btn_DisconnectClick(Sender: TObject);
begin
  cds_Authors.Close();
  btn_Disconnect.Visible := false;
  btn_Connect.Visible := true;
end;

end.
