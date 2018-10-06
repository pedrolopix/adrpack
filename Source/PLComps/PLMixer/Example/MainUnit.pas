unit MainUnit;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Unit1, Unit2, Unit3, Unit4;

type
  TFormMain = class(TForm)
    Button1: TButton;
    Button2: TButton;
    Button3: TButton;
    Button4: TButton;
    Label1: TLabel;
    Label2: TLabel;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FormMain: TFormMain;

implementation

{$R *.DFM}

procedure TFormMain.Button1Click(Sender: TObject);
var Form:TForm1;
begin
  Form := TForm1.Create (Self);
  Form.ShowModal;
  Form.Free;
end;

procedure TFormMain.Button2Click(Sender: TObject);
var Form:TForm2;
begin
  Form := TForm2.Create (Self);
  Form.ShowModal;
  Form.Free;
end;

procedure TFormMain.Button3Click(Sender: TObject);
var Form:TForm3;
begin
  Form := TForm3.Create (Self);
  Form.ShowModal;
  Form.Free;
end;

procedure TFormMain.Button4Click(Sender: TObject);
var Form:TForm4;
begin
  Application.CreateForm (TForm4, Form);
  Form.ShowModal;
  Form.Free;
end;

end.
