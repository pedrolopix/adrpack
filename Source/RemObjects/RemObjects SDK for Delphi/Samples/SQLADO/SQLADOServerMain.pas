unit SQLADOServerMain;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, uROClient, uROBINMessage, uROClientIntf, uROServer, uROIndyHTTPServer,
  uROIndyTCPServer, DB,
  ADODB, { <--- Only needed to build the ADO Connection string since it includes a wrapper for the dialog }
  uROPoweredByRemObjectsButton, Spin,
  uROSOAPMessage;

type
  TSQLADOServerMainForm = class(TForm)
    BINMessage: TROBINMessage;
    ROServer: TROIndyHTTPServer;
    Label1: TLabel;
    bBuild: TButton;
    bActivate: TButton;
    sePort: TSpinEdit;
    Label2: TLabel;
    SOAPMessage: TROSOAPMessage;
    eBinStr: TEdit;
    eSOAPStr: TEdit;
    RoPoweredByRemObjectsButton1: TROPoweredByRemObjectsButton;
    ConnectionMemo: TMemo;
    procedure bBuildClick(Sender: TObject);
    procedure bActivateClick(Sender: TObject);
  private
    function GetConnectionString: string;

  protected

  public
    property ConnectionString: string read GetConnectionString;
  end;

var
  SQLADOServerMainForm: TSQLADOServerMainForm;

implementation

{$R *.DFM}

procedure TSQLADOServerMainForm.bBuildClick(Sender: TObject);
begin
  ConnectionMemo.Text := PromptDataSource(Handle, GetConnectionString);
end;

function TSQLADOServerMainForm.GetConnectionString: string;
begin
  result := StringReplace(ConnectionMemo.Lines.Text, sLineBreak, '', [rfReplaceAll]);
end;

procedure TSQLADOServerMainForm.bActivateClick(Sender: TObject);
begin
  ConnectionMemo.Enabled := FALSE;

  eBinStr.Text := 'http://localhost:' + IntToSTr(sePort.Value) + '/BIN';
  eSOAPStr.Text := 'http://localhost:' + IntToSTr(sePort.Value) + '/SOAP';

  if not ROServer.Active then ROServer.IndyServer.DefaultPort := sePort.Value;

  ROServer.Active := ROServer.Active xor TRUE;
  if ROServer.Active then
    bActivate.Caption := 'Deactivate'
  else
    bActivate.Caption := 'Activate';

  bBuild.Enabled := not ROServer.Active;
  sePort.Enabled := not ROServer.Active;
end;

end.

