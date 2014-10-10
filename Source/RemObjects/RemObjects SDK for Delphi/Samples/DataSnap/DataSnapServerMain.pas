unit DataSnapServerMain;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uROPoweredByRemObjectsButton, uROSOAPMessage, uROClient,
  uROBinMessage, uROServer, uROIndyTCPServer, uROIndyHTTPServer;

type
  TDataSnapServerMainForm = class(TForm)
    HTTPServer: TROIndyHTTPServer;
    msg_BIN: TROBINMessage;
    mgs_SOAP: TROSOAPMessage;
    btn_RemObjects: TRoPoweredByRemObjectsButton;
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DataSnapServerMainForm: TDataSnapServerMainForm;

implementation

{$R *.dfm}

procedure TDataSnapServerMainForm.FormCreate(Sender: TObject);
begin
  HTTPServer.Active := true;
end;

end.
