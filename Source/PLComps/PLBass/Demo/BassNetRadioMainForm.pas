unit BassNetRadioMainForm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, bass, StdCtrls, PLBass, ExtCtrls, slider, ComCtrls;

type
  TForm1 = class(TForm)
    edUrl: TEdit;
    btPlay: TButton;
    btOpen: TButton;
    btStop: TButton;
    btValido: TButton;
    tmr1: TTimer;
    lblDownloadPosition: TLabel;
    btMute: TButton;
    lblIsMuted: TLabel;
    lblQuiet: TLabel;
    btPlayWakeOnSound: TButton;
    btPlayOnBuffer: TButton;
    sldrVolume1: TSlider;
    lblInfo: TLabel;
    sldrVolumeAmp: TSlider;
    plbass: TPLBass;
    plbstrm: TPLBassStream;
    pb1: TProgressBar;
    pb2: TProgressBar;
    Label1: TLabel;
    lblLevel: TLabel;
    lblretry: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure btValidoClick(Sender: TObject);
    procedure btOpenClick(Sender: TObject);
    procedure tmr1Timer(Sender: TObject);
    procedure btPlayClick(Sender: TObject);
    procedure btStopClick(Sender: TObject);
    procedure btMuteClick(Sender: TObject);
    procedure btPlayWakeOnSoundClick(Sender: TObject);
    procedure btPlayOnBufferClick(Sender: TObject);
    procedure sldrVolume1Change(Sender: TObject);
    procedure sldrVolumeAmpChange(Sender: TObject);
    procedure plbstrmLevel(sender: TObject; Left, Right: Word);
    procedure plbstrmTimer(Sender: TObject);
    procedure plbstrmStop(Sender: TObject);
  private
    { Private declarations }
  public
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

procedure TForm1.FormCreate(Sender: TObject);
begin
  if not PLBass.IsInitializated  then
  begin
    Application.MessageBox('Não inicializado', '', MB_OK + MB_ICONINFORMATION)
  end;

  sldrVolume1.MaxValue := MaxVolume;
  sldrVolume1.Value := plbstrm.Volume;
  sldrVolumeAmp.MaxValue:= MaxAmpVolume;
  sldrVolumeAmp.Value := plbstrm.VolumeAmp;
end;

procedure TForm1.btValidoClick(Sender: TObject);
begin
   if plbstrm.IsValidURL(edUrl.Text) then
    Application.MessageBox('Url válido', '', MB_OK + MB_ICONINFORMATION)
  else
    Application.MessageBox('Url inválido', '', MB_OK + MB_ICONINFORMATION);

end;

procedure TForm1.btOpenClick(Sender: TObject);
begin
  plbstrm.Url:= edUrl.Text;
  plbstrm.Load;
end;

procedure TForm1.tmr1Timer(Sender: TObject);
begin
  lblDownloadPosition.Caption:= Format('Buffer: %d',[plbstrm.GetBufferProgress]);
  lblIsMuted.Caption:= 'Is muted: '+BoolToStr(plbstrm.IsMute);
  lblQuiet.Caption:= 'Is Quited: '+BoolToStr(plbstrm.IsQuiet);
  lblInfo.Caption:= 'Title:'+plbstrm.AudioInfo.Title;
end;

procedure TForm1.btPlayClick(Sender: TObject);
begin
  plbstrm.Url:= edUrl.Text;
  plbstrm.Play;
end;

procedure TForm1.btStopClick(Sender: TObject);
begin
  plbstrm.Stop();
end;

procedure TForm1.btMuteClick(Sender: TObject);
begin
  plbstrm.MuteState(not plbstrm.IsMute);
end;

procedure TForm1.btPlayWakeOnSoundClick(Sender: TObject);
begin
  plbstrm.Url:= edUrl.Text;
  plbstrm.PlayOnSound;
end;

procedure TForm1.btPlayOnBufferClick(Sender: TObject);
begin
  plbstrm.Url:= edUrl.Text;
  plbstrm.PlayOnBuffer;
end;

procedure TForm1.sldrVolume1Change(Sender: TObject);
begin
  plbstrm.Volume := sldrVolume1.Value;
end;

procedure TForm1.sldrVolumeAmpChange(Sender: TObject);
begin
  plbstrm.VolumeAmp := sldrVolumeAmp.Value;
end;

procedure TForm1.plbstrmLevel(sender: TObject; Left, Right: Word);
begin
  pb1.Position:= Left;
  pb2.Position:= Right;
  lblLevel.Caption:= format('%d - %d',[Left, Right]);

end;

procedure TForm1.plbstrmTimer(Sender: TObject);
begin
  case plbstrm.State of
    sStartPlay : Label1.Caption := 'StartPlay';
    sPlaying: Label1.Caption := 'Playing';
    sStopping: Label1.Caption := 'Stopping';
    sStopped       : Label1.Caption := 'Stopped';
    sRetryPlay     : Label1.Caption := 'RetryPlay';
  else
     Label1.Caption := '????';
  end;

  lblretry.caption:= format('Miliseconds to retry: %d, to stop: %d',[plbstrm.MilisecondsToRetry, plbstrm.MilisecondsToStop]);

end;

procedure TForm1.plbstrmStop(Sender: TObject);
begin
  ShowMessage('stopped');
end;

end.

