unit DataSnapServerMain;

interface

uses

  SysUtils, Variants, QGraphics, QControls, QForms, QDialogs, QStdCtrls,
  uROPoweredByRemObjectsButton, uROSOAPMessage, uROClient,
  uROBINMessage, uROServer, uROBPDXTCPServer,
  uROBPDXHTTPServer, uROIndyTCPServer, uROIndyHTTPServer, Classes;

type
  TDataSnapServerMainForm = class(TForm)
    HTTPServer: TROBPDXHTTPServer;
    msg_BIN: TROBINMessage;
    mgs_SOAP: TROSOAPMessage;
    ROIndyHTTPServer: TROIndyHTTPServer;
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DataSnapServerMainForm: TDataSnapServerMainForm;

implementation

uses uROHTTPDispatch;

{$R *.xfm}

procedure TDataSnapServerMainForm.FormCreate(Sender: TObject);
begin
  //HTTPServer.Active := true;
  ROIndyHTTPServer.Active := true;
  with ROIndyHTTPServer.Dispatchers.Add as TROHTTPDispatcher do begin
    Message := msg_BIN;
    PathInfo := '/bin';
  end;
end;

end.

