unit Main;

{$INCLUDE eDefines.inc}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons;

type
  TForm1 = class(TForm)
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    GroupBox3: TGroupBox;
    GroupBox4: TGroupBox;
    GroupBox5: TGroupBox;
    Label1: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label2: TLabel;
    Label6: TLabel;

    ed_Categories: TEdit;
    ed_String: TEdit;
    ed_Memo: TMemo;
    ed_Value1: TEdit;
    ed_Value2: TEdit;

    btn_SendString: TButton;
    btn_SendStringList: TButton;
    btn_SendHexDump: TButton;
    btn_Exception: TButton;
    Label7: TLabel;
    ed_Value3: TMemo;
    cb_SHowAsHexDump: TCheckBox;
    BitBtn1: TBitBtn;
    procedure btn_SendStringClick(Sender: TObject);
    procedure btn_SendStringsClick(Sender: TObject);
    procedure btn_SendHexDumpClick(Sender: TObject);
    procedure btn_ExceptionClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure ed_Value1Change(Sender: TObject);
    procedure ed_Value2Change(Sender: TObject);
    procedure ed_Value3Change(Sender: TObject);
    procedure cb_SHowAsHexDumpClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

uses uDSDebugServer;

procedure TForm1.btn_SendStringClick(Sender: TObject);
begin
  DebugServer.Write([ed_Categories.Text],ed_String.Text);
end;

procedure TForm1.btn_SendStringsClick(Sender: TObject);
begin
  Debugserver.Write([ed_Categories.Text],'Data from Memo Component as TStrings',ed_Memo.Lines);
end;

procedure TForm1.btn_SendHexDumpClick(Sender: TObject);
begin
  Debugserver.WriteHexDump([ed_Categories.Text],'Data from Memo Component as binary',ed_Memo.Lines.Text);
end;

type ESomeCustomException = class(Exception);

procedure TForm1.btn_ExceptionClick(Sender: TObject);
begin
  try
    raise ESomeCustomException.Create('This exception was raised');
  except
    on E:Exception do begin
      Debugserver.Write([ed_Categories.Text],E);
      raise;
    end;
  end;
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  if not DebugServer.Debugging then begin
    ShowMessage('DebugServer Testapplication was started without "/debug" command line parameter'#13#10+
                'No debug messages will be generated.');
  end;
end;

procedure TForm1.ed_Value1Change(Sender: TObject);
begin
  DebugServer.SetValue('Value 1',ed_Value1.Text);
end;

procedure TForm1.ed_Value2Change(Sender: TObject);
begin
  DebugServer.SetValue('Value 2',ed_Value2.Text);
end;

procedure TForm1.ed_Value3Change(Sender: TObject);
begin
  if cb_ShowAsHexDump.Checked then
    DebugServer.SetValueHexDump('Value 3',ed_Value3.Lines)
  else
    DebugServer.SetValue('Value 3',ed_Value3.Lines)
end;

procedure TForm1.cb_ShowAsHexDumpClick(Sender: TObject);
begin
  ed_Value3Change(Sender);
end;

procedure TForm1.BitBtn1Click(Sender: TObject);
begin
  DebugServer.Write('This is a picture',BitBtn1.Glyph);
end;

end.
