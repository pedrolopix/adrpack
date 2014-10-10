unit DatasnapClientMain;

interface

uses
  SysUtils, Variants, QGraphics, QControls, QForms, QDialogs, QStdCtrls,
  QButtons, QGrids, QDBGrids, uROClient, uROIndyTCPChannel,
  uROIndyHTTPChannel, uROSOAPMessage, DB, DBClient, uROBinMessage,
  uRODataSnapConnection, Classes, uROWinInetHttpChannel, QExtCtrls;

type
  TDatasnapClientMainForm = class(TForm)
    RODataSnapConnection: TRODataSnapConnection;
    ROBinMessage: TROBinMessage;
    cdsCustomers: TClientDataSet;
    dsCustomers: TDataSource;
    cdsProducts: TClientDataSet;
    dsProducts: TDataSource;
    btn_Connect: TBitBtn;
    btn_Disconnect: TBitBtn;
    ROSOAPMessage: TROSOAPMessage;
    HTTPChannel: TROWinInetHTTPChannel;
    Panel1: TPanel;
    gProducts: TDBGrid;
    gCustomers: TDBGrid;
    Splitter1: TSplitter;
    procedure btn_ConnectClick(Sender: TObject);
    procedure btn_DisconnectClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DatasnapClientMainForm: TDatasnapClientMainForm;

implementation

{$R *.xfm}

procedure TDatasnapClientMainForm.btn_ConnectClick(Sender: TObject);
begin
  HTTPChannel.TargetURL := 'http://localhost:81/bin';
  //HTTPChannel.TargetURL := 'http://localhost/isapi/DataSNapIsapiServer.dll/bin';

  cdsCustomers.Active := True;
  cdsProducts.Active := True;

  btn_Disconnect.Visible := true;
  btn_Connect.Visible := false;
end;

procedure TDatasnapClientMainForm.btn_DisconnectClick(Sender: TObject);
begin
  cdsCustomers.Active := false;
  cdsProducts.Active := false;

  btn_Disconnect.Visible := false;
  btn_Connect.Visible := true;
end;

end.

