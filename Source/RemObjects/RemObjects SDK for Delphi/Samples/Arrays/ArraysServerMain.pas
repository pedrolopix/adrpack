unit ArraysServerMain;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls,
  uROClient, uROPoweredByRemObjectsButton, uROClientIntf, uROServer,
  uROIndyTCPServer, uROIndyHTTPServer, uROBinMessage, DB, ADODB;

type
  TArraysServerMainForm = class(TForm)
    RoPoweredByRemObjectsButton1: TRoPoweredByRemObjectsButton;
    ROMessage: TROBinMessage;
    ROServer: TROIndyHTTPServer;
    ADOConnection1: TADOConnection;
    tblCustomers: TADOTable;
    tblOrders: TADOTable;
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  ArraysServerMainForm: TArraysServerMainForm;

implementation


{$R *.dfm}

procedure TArraysServerMainForm.FormCreate(Sender: TObject);
begin
  ROServer.Active := true;
end;

end.
