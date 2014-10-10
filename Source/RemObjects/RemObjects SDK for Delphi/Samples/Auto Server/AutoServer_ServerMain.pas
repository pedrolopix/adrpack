unit AutoServer_ServerMain;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls,
  uROClient, uROPoweredByRemObjectsButton, uROClientIntf, uROServer,
  uROBinMessage, uROIndyHTTPServer, uROIndyTCPServer;

type
  TAutoServer_ServerMainForm = class(TForm)
    RoPoweredByRemObjectsButton1: TRoPoweredByRemObjectsButton;
    ROMessage: TROBinMessage;
    ROServer: TROIndyHTTPServer;
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  AutoServer_ServerMainForm: TAutoServer_ServerMainForm;

implementation

{$R *.dfm}

procedure TAutoServer_ServerMainForm.FormCreate(Sender: TObject);
begin
  caption := 'AutoServer - Server';
  ROServer.Active := true;
end;

end.

