unit Main;

interface

uses
  SysUtils, Classes,
  QForms, QDialogs, QStdCtrls, QControls, QButtons;

type
  TMainForm = class(TForm)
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
    btn_SendGraphic: TBitBtn;
    procedure btn_SendStringClick(Sender: TObject);
    procedure btn_SendStringsClick(Sender: TObject);
    procedure btn_SendHexDumpClick(Sender: TObject);
    procedure btn_ExceptionClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure ed_Value1Change(Sender: TObject);
    procedure ed_Value2Change(Sender: TObject);
    procedure btn_SendGraphicClick(Sender: TObject);
  end;

var
  MainForm: TMainForm;

implementation

{$R *.xfm}  

uses eDebugServer;

procedure TMainForm.btn_SendStringClick(Sender: TObject);
begin
  DebugServer.Write([ed_Categories.Text],ed_String.Text);
end;

procedure TMainForm.btn_SendStringsClick(Sender: TObject);
begin
  Debugserver.Write([ed_Categories.Text],'Data from Memo Component as TStrings',ed_Memo.Lines);
end;

procedure TMainForm.btn_SendHexDumpClick(Sender: TObject);
begin
  Debugserver.WriteHexDump([ed_Categories.Text],'Data from Memo Component as binary',ed_Memo.Lines.Text);
end;

type ESomeCustomException = class(Exception);

procedure TMainForm.btn_ExceptionClick(Sender: TObject);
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

procedure TMainForm.FormCreate(Sender: TObject);
begin
  if not DebugServer.Debugging then begin
    ShowMessage('DebugServer Testapplication was started without "/debug" command line parameter'#13#10+
                'No debug messages will be generated.');
  end;
end;

procedure TMainForm.ed_Value1Change(Sender: TObject);
begin
  DebugServer.SetValue('Value 1',ed_Value1.Text);
end;

procedure TMainForm.ed_Value2Change(Sender: TObject);
begin
  DebugServer.SetValue('Value 2',ed_Value2.Text);
end;

procedure TMainForm.btn_SendGraphicClick(Sender: TObject);
begin
  DebugServer.Write('This is a graphic',btn_SendGraphic.Glyph);
end;


end.
