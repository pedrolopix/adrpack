unit Unit1;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ComCtrls, plAnimationMath, ExtCtrls;

type
  TForm1 = class(TForm)
    ProgressBar: TProgressBar;
    btIn: TButton;
    btOut: TButton;
    lblProgress: TLabel;
    Panel1: TPanel;
    Panel2: TPanel;
    lblProgress1: TLabel;
    ProgressBar1: TProgressBar;
    btCrossFadeOut: TButton;
    btCrossFadeIn: TButton;
    ProgressBar2: TProgressBar;
    lblProgress2: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure btOutClick(Sender: TObject);
    procedure btInClick(Sender: TObject);
    procedure btCrossFadeOutClick(Sender: TObject);
    procedure btCrossFadeInClick(Sender: TObject);
  private
    FAnimation: TAnimation;
    FAniProgress: TAnimationFloat;
    FCrossfade1: TAnimationFloat;
    FCrossfade2: TAnimationFloat;
    procedure OnAniProgress(Sender: TObject; value: single);
    procedure OnAniCrossfade1(Sender: TObject; value: single);
    procedure OnAniCrossfade2(Sender: TObject; value: single);
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

procedure TForm1.OnAniProgress(Sender: TObject; value: single);
begin
  ProgressBar.Position := trunc(value);
  lblProgress.caption:= Format('%n', [value])
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  FAnimation:= TAnimation.Create(self);

  FAniProgress:= FAnimation.AnimateFloat();
  FAniProgress.Duration := 3;
  FAniProgress.Interpolation := Exponential;
  FAniProgress.OnProcess := OnAniProgress;
  OnAniProgress(self, 50);

  FCrossfade1:= FAnimation.AnimateFloat();
  FCrossfade1.Duration := 3;
  FCrossfade1.Interpolation := Exponential;
  FCrossfade1.OnProcess := OnAniCrossfade1;
  OnAniCrossfade1(self, 50);

  FCrossfade2:= FAnimation.AnimateFloat();
  FCrossfade2.Duration := 3;
  FCrossfade2.Interpolation := Exponential;
  FCrossfade2.OnProcess := OnAniCrossfade2;
  OnAniCrossfade2(self, 50);


end;

procedure TForm1.btOutClick(Sender: TObject);
begin
  FAniProgress.Value := ProgressBar.Position;
  FAniProgress.StopValue := ProgressBar.Max;
  FAniProgress.Start;
end;

procedure TForm1.btInClick(Sender: TObject);
begin
  FAniProgress.Value := ProgressBar.Position;
  FAniProgress.StopValue := ProgressBar.Min;
  FAniProgress.Start;
end;

procedure TForm1.btCrossFadeOutClick(Sender: TObject);
begin
  FCrossfade1.Value := ProgressBar1.Position;
  FCrossfade1.StopValue := ProgressBar2.Max;
  FCrossfade1.Start;

  FCrossfade2.Value := ProgressBar2.Position;
  FCrossfade2.StopValue := ProgressBar2.Min;
  FCrossfade2.Start;
end;

procedure TForm1.btCrossFadeInClick(Sender: TObject);
begin
  FCrossfade1.Value := ProgressBar1.Position;
  FCrossfade1.StopValue := ProgressBar2.Min;
  FCrossfade1.Start;

  FCrossfade2.Value := ProgressBar2.Position;
  FCrossfade2.StopValue := ProgressBar2.Max;
  FCrossfade2.Start;
end;

procedure TForm1.OnAniCrossfade2(Sender: TObject; value: single);
begin
  ProgressBar2.Position := trunc(value);
  lblProgress2.caption:= Format('%n', [value])
end;

procedure TForm1.OnAniCrossfade1(Sender: TObject; value: single);
begin
  ProgressBar1.Position := trunc(value);
  lblProgress1.caption:= Format('%n', [value])
end;

end.
