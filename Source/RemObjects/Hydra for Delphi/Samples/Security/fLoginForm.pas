unit fLoginForm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, ExtCtrls, uHYUserProfile;

type
  TLoginForm = class(TForm, IHYLoginForm)
    Label1: TLabel;
    Label2: TLabel;
    eUserID: TEdit;
    ePassword: TEdit;
    bOK: TBitBtn;
    bCancel: TBitBtn;
    Bevel1: TBevel;
    pnl_NexusDB: TPanel;
    Label7: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    procedure Label3Click(Sender: TObject);
    procedure Label5MouseEnter(Sender: TObject);
    procedure Label5MouseLeave(Sender: TObject);
  private
  protected
    { IHYLoginForm }
    function GetUserID : string;
    procedure SetUserID(Value : string);
    function GetPassword : string;
    procedure SetPassword(Value : string);

  public
  end;

var
  LoginForm: TLoginForm;

implementation

{$R *.dfm}

{ TLoginForm }

function TLoginForm.GetPassword: string;
begin
  result := ePassword.Text
end;

function TLoginForm.GetUserID: string;
begin
  result := eUserID.Text
end;

procedure TLoginForm.SetPassword(Value: string);
begin
  ePassword.Text := Value
end;

procedure TLoginForm.SetUserID(Value: string);
begin
  eUserID.Text := Value
end;

procedure TLoginForm.Label3Click(Sender: TObject);
begin
  eUserID.Text := Trim(Copy(TLabel(Sender).Caption,1,Pos('/', TLabel(Sender).Caption)-1));
  ePassword.Text := Trim(Copy(TLabel(Sender).Caption,Pos('/', TLabel(Sender).Caption)+1, MaxInt));
  bOK.SetFocus;
end;

procedure TLoginForm.Label5MouseEnter(Sender: TObject);
begin
  TLabel(Sender).Font.Style := TLabel(Sender).Font.Style+[fsBold]
end;

procedure TLoginForm.Label5MouseLeave(Sender: TObject);
begin
  TLabel(Sender).Font.Style := TLabel(Sender).Font.Style-[fsBold]
end;

end.
