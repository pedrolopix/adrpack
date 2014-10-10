unit SessionTypes_ClientMain;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uRORemoteService, uROClient,
  uROBinMessage, StdCtrls, uROSuperTCPChannel, SessionTypesLibrary_Intf;

type
  TSessionTypes_ClientMainForm = class(TForm)
    Label3: TLabel;
    Label4: TLabel;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    SetValueButton: TButton;
    GetValueButton: TButton;
    eName: TEdit;
    eValue: TEdit;
    stSessionID: TStaticText;
    LoginButton: TButton;
    LogoutButton: TButton;
    cbUserID: TComboBox;
    ePassword: TEdit;
    ROBINMessage: TROBinMessage;
    rsSessionService: TRORemoteService;
    rsLoginService: TRORemoteService;
    SuperTcpChannel: TROSuperTcpChannel;
    stSessionManagerName: TStaticText;
    Label5: TLabel;
    GetSessionManagerNameButton: TButton;
    procedure LoginButtonClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure LogoutButtonClick(Sender: TObject);
    procedure cbUserIDChange(Sender: TObject);
    procedure GetValueButtonClick(Sender: TObject);
    procedure SetValueButtonClick(Sender: TObject);
    procedure GetSessionManagerNameButtonClick(Sender: TObject);
  private
    { Private declarations }
    FService: ISessionTypesService;
    FLoginService: ILoginService;
  public
    { Public declarations }
  end;

var
  SessionTypes_ClientMainForm: TSessionTypes_ClientMainForm;

implementation

{$R *.dfm}

const
  UserNames: array[0..2] of WideString = ('john', 'brian', 'marta');

procedure TSessionTypes_ClientMainForm.LoginButtonClick(Sender: TObject);
begin
  FLoginService.Login(cbUserID.Text, ePassword.Text);
end;

procedure TSessionTypes_ClientMainForm.FormCreate(Sender: TObject);
var
  i: integer;
begin
  for i := 0 to High(UserNames) do
    cbUserID.Items.Add(UserNames[i]);

  stSessionID.Caption := GUIDToString(ROBINMessage.ClientID);
  fService := (rsSessionService as ISessionTypesService);
  FLoginService := (rsLoginService as ILoginService);
  SuperTcpChannel.Active := True;
end;

procedure TSessionTypes_ClientMainForm.LogoutButtonClick(Sender: TObject);
begin
  FLoginService.Logout(stSessionID.Caption);
end;

procedure TSessionTypes_ClientMainForm.cbUserIDChange(Sender: TObject);
begin
  ePassword.Text := cbUserID.Text;
end;

procedure TSessionTypes_ClientMainForm.GetValueButtonClick(
  Sender: TObject);
begin
  eValue.Text := fService.GetSessionValue(eName.Text);
end;

procedure TSessionTypes_ClientMainForm.SetValueButtonClick(
  Sender: TObject);
begin
  fService.SetSessionValue(eName.Text, eValue.Text);
end;

procedure TSessionTypes_ClientMainForm.GetSessionManagerNameButtonClick(
  Sender: TObject);
begin
  stSessionManagerName.Caption := fService.GetSessionManagerName;
end;

end.

