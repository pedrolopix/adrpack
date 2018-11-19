unit MixerTemplateForm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, Dialogs, ExtCtrls, ComCtrls, StdCtrls, plmixer;

type
  TFormMixerTemplate = class(TForm)
    pnl: TPanel;
    TrackBar: TTrackBar;
    CheckBox1: TCheckBox;
    lbl: TLabel;
    Button1: TButton;
    Button2: TButton;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure CheckBox1Click(Sender: TObject);
    procedure TrackBarChange(Sender: TObject);
  private
    FLink     : TMixerLineLink;
    FUpdateCnt: Integer;
  protected
    function IsUpdating: Boolean;
    procedure SetUpdating(Updating: Boolean);
  public
    procedure BeginUpdate;
    procedure EndUpdate;
    procedure Init(ALink: TMixerLineLink);
    procedure UpdateForm;
  end;

implementation

{$R *.dfm}

procedure TFormMixerTemplate.BeginUpdate;
begin
  Inc(FUpdateCnt);
  if FUpdateCnt = 1 then SetUpdating(True);
end;

procedure TFormMixerTemplate.Button1Click(Sender: TObject);
begin
  FLink.SetVolume(0,0, false);
  FLink.FadeIn(3,65535);
end;

procedure TFormMixerTemplate.Button2Click(Sender: TObject);
begin
  FLink.FadeOut(3,0);
end;

{ TFormMixerTemplate }

procedure TFormMixerTemplate.CheckBox1Click(Sender: TObject);
begin
  FLink.SetVolume(TrackBar.Position, TrackBar.Position, CheckBox1.Checked);
end;

procedure TFormMixerTemplate.EndUpdate;
begin
  Dec(FUpdateCnt);
  if FUpdateCnt = 0 then SetUpdating(False);
end;

procedure TFormMixerTemplate.Init(ALink: TMixerLineLink);
begin
  FLink := ALink;
  UpdateForm;
end;

function TFormMixerTemplate.IsUpdating: Boolean;
begin
  Result := FUpdateCnt > 0;
end;

procedure TFormMixerTemplate.SetUpdating(Updating: Boolean);
begin
end;

procedure TFormMixerTemplate.UpdateForm;
begin
  if IsUpdating then exit;

  BeginUpdate;
  try
    lbl.Caption := FLink.Product + ' ' + FLink.DestinationName;
    lbl.Hint    := FLink.Product;
    FLink.GetVolume;

    TrackBar.Enabled := not FLink.VolDisabled;

    if TrackBar.Enabled then TrackBar.Position := FLink.LeftVol;

    CheckBox1.Enabled := not FLink.MuteDisabled;

    if CheckBox1.Enabled then CheckBox1.Checked := FLink.Mute;
  finally
    EndUpdate;
  end;

end;

procedure TFormMixerTemplate.TrackBarChange(Sender: TObject);
begin
  if IsUpdating then exit;
  BeginUpdate;
  try
    FLink.SetVolume(TrackBar.Position, TrackBar.Position, CheckBox1.Checked);
  finally
    EndUpdate;
  end;
end;

end.
