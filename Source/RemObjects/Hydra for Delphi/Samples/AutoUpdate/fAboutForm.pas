unit fAboutForm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, uROPoweredByRemObjectsButton, Buttons, fAutoUpdateMainForm;

const
  capt_NoClassName = 'None';

type
  TAboutForm = class(TForm)
    bbOK: TBitBtn;
    GroupBox1: TGroupBox;
    ROPoweredByRemObjectsButton1: TROPoweredByRemObjectsButton;
    Label1: TLabel;
    Label2: TLabel;
  private
    fMainForm: TAutoUpdateMainForm;
    procedure SetMainForm(const Value: TAutoUpdateMainForm);
  public
    property MainForm : TAutoUpdateMainForm read fMainForm write SetMainForm;
  end;

procedure ShowAboutDialog(aMainForm : TAutoUpdateMainForm);

implementation

{$R *.dfm}

procedure ShowAboutDialog(aMainForm : TAutoUpdateMainForm);
begin
  with TAboutForm.Create(NIL) do try
    MainForm := aMainForm;
    ShowModal;
  finally
    Free;
  end;
end;

{ TAboutForm }

procedure TAboutForm.SetMainForm(const Value: TAutoUpdateMainForm);
begin
  fMainForm := Value;
  if (fMainForm=NIL) then Exit;

  with fMainForm do begin
    {if (Channel<>NIL) then lbChannelClass.Caption := Channel.ClassName else lbChannelClass.Caption := capt_NoClassName;
    if (Message<>NIL) then lbMessageClass.Caption := Message.ClassName else lbMessageClass.Caption := capt_NoClassName;}
  end;
end;

end.
