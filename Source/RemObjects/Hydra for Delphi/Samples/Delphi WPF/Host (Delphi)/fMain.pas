unit fMain;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uHYModuleManager, uHYIntf, ExtCtrls, ComCtrls, StdCtrls;

type
  TMainForm = class(TForm)
    HYModuleManager1: THYModuleManager;
    StatusBar1: TStatusBar;
    Panel1: TPanel;
    Panel2: TPanel;
    pnl_Host: TPanel;
    cb_ShowBars: TCheckBox;
    btn_Randomize: TButton;
    Label1: TLabel;
    Label2: TLabel;
    rb_Sinus: TRadioButton;
    tb_Sinus: TTrackBar;
    lbl_Sinus: TLabel;
    rb_Random: TRadioButton;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cb_ShowBarsClick(Sender: TObject);
    procedure btn_RandomizeClick(Sender: TObject);
    procedure tb_SinusChange(Sender: TObject);
    procedure rb_RandomClick(Sender: TObject);
    procedure rb_SinusClick(Sender: TObject);
  private
    fVisualizer: IHYVisualPlugin;
    procedure FixControls;
  public
    { Public declarations }
  end;

var
  MainForm: TMainForm;

implementation

uses
  Visualizer_Import;

{$R *.dfm}

procedure TMainForm.btn_RandomizeClick(Sender: TObject);
begin
  if not assigned(fVisualizer) then exit;
  with (fVisualizer as IVisualizerControl) do begin
    if not cb_ShowBars.Checked then cb_ShowBars.Checked := true;

    Randomize();
  end;
end;

procedure TMainForm.cb_ShowBarsClick(Sender: TObject);
begin
  if not assigned(fVisualizer) then exit;
  with (fVisualizer as IVisualizerControl) do begin
    BarsVisible := cb_ShowBars.Checked;
  end;
end;

procedure TMainForm.FormCreate(Sender: TObject);
begin
  HYModuleManager1.LoadModule(ExtractFilePath(Application.ExeName)+'Visualizer.dll');
  HYModuleManager1.CreateVisualPlugin('Visualizer.Plugin', fVisualizer, pnl_Host);
  FixControls();
end;

procedure TMainForm.FormDestroy(Sender: TObject);
begin
  fVisualizer := nil;
end;

procedure TMainForm.FormShow(Sender: TObject);
begin
  if not assigned(fVisualizer) then exit;
  with (fVisualizer as IVisualizerControl) do begin
    cb_ShowBars.Checked := true;
    Randomize();
  end;
end;

procedure TMainForm.tb_SinusChange(Sender: TObject);
begin
  if not assigned(fVisualizer) then exit;
  if rb_Sinus.Checked then begin
    with (fVisualizer as IVisualizerControl) do begin
      cb_ShowBars.Checked := true;
      Sinus(tb_Sinus.Position);
    end;
  end;
end;

procedure TMainForm.FixControls;
begin
  btn_Randomize.Enabled := rb_Random.Checked;

  tb_Sinus.Enabled := rb_Sinus.Checked;
  lbl_Sinus.Enabled := rb_Sinus.Checked;
end;

procedure TMainForm.rb_RandomClick(Sender: TObject);
begin
  FixControls();
  if rb_Random.Checked then btn_RandomizeClick(nil);
end;

procedure TMainForm.rb_SinusClick(Sender: TObject);
begin
  FixControls();
  if rb_Sinus.Checked then tb_SinusChange(nil);
end;

end.
