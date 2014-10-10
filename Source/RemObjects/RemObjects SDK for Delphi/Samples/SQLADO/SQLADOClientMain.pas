unit SQLADOClientMain;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Spin, uROPoweredByRemObjectsButton,
  uROIndyTCPChannel, uROIndyHTTPChannel, uROClient, uROBINMessage, Grids,
  DBGrids, DB, ADODB, uROSOAPMessage, SQLADOLibrary_Intf,
  uROWinInetHttpChannel,  uRORemoteService;

type
  TSQLADOClientMainForm = class(TForm)
    Label2: TLabel;
    sePort: TSpinEdit;
    Memo: TMemo;
    Label1: TLabel;
    DataSource1: TDataSource;
    ADODataSet1: TADODataSet;
    DBGrid: TDBGrid;
    ExecuteButton: TButton;
    BINMessage: TROBINMessage;
    Label3: TLabel;
    eServer: TEdit;
    rbSOAP: TRadioButton;
    rbBinary: TRadioButton;
    SOAPMessage: TROSOAPMessage;
    CheckConnectionButton: TButton;
    RORemoteService: TRORemoteService;
    HTTPChannel: TROWinInetHTTPChannel;
    procedure ExecuteButtonClick(Sender: TObject);
    procedure CheckConnectionButtonClick(Sender: TObject);
  private
    { Private declarations }
    function GetSQLADOService: ISQLADOService;
  public
    { Public declarations }
  end;

var
  SQLADOClientMainForm: TSQLADOClientMainForm;

implementation

uses uVCLADOLib, uROClientIntf;

{$R *.dfm}

procedure TSQLADOClientMainForm.ExecuteButtonClick(Sender: TObject);
var
  ra: integer;
  xml: string;
begin
  xml := GetSQLADOService.ExecuteQuery(Memo.Lines.Text, ra);
  if (xml <> '') then
    XMLToVCLRecordset(xml, ADODataSet1)
  else
    ADODataSet1.Close;
end;

procedure TSQLADOClientMainForm.CheckConnectionButtonClick(
  Sender: TObject);
begin
  GetSQLADOService;
  if RORemoteService.GetServiceNames <> nil then begin
    ShowMessage('A connection with the server is established!');
  end;
end;

function TSQLADOClientMainForm.GetSQLADOService: ISQLADOService;
begin
  HTTPChannel.TargetURL := 'http://' + eServer.Text + ':' + IntToStr(sePort.Value);
  if rbBinary.Checked then begin
    HTTPChannel.TargetURL := HTTPChannel.TargetURL + '/BIN';
    RORemoteService.Message := BINMessage;
  end
  else begin
    HTTPChannel.TargetURL := HTTPChannel.TargetURL + '/SOAP';
    RORemoteService.Message := SOAPMessage;
  end;
  Result := RORemoteService as ISQLADOService;
end;

end.

