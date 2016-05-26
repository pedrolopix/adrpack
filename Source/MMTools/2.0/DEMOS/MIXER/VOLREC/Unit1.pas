{========================================================================}
{=                (c) 1995-98 SwiftSoft Ronald Dittrich                 =}
{========================================================================}
{=                          All Rights Reserved                         =}
{========================================================================}
{=  D 01099 Dresden             = Fax.: +49 (0)351-8037944              =}
{=  Loewenstr.7a                = info@swiftsoft.de                     =}
{========================================================================}
{=  Actual versions on http://www.swiftsoft.de/mmtools.html             =}
{========================================================================}
{=  This code is for reference purposes only and may not be copied or   =}
{=  distributed in any format electronic or otherwise except one copy   =}
{=  for backup purposes.                                                =}
{=                                                                      =}
{=  No Delphi Component Kit or Component individually or in a collection=}
{=  subclassed or otherwise from the code in this unit, or associated   =}
{=  .pas, .dfm, .dcu, .asm or .obj files may be sold or distributed     =}
{=  without express permission from SwiftSoft.                          =}
{=                                                                      =}
{=  For more licence informations please refer to the associated        =}
{=  HelpFile.                                                           =}
{========================================================================}
{=  $Date: 06.09.98 - 14:14:56 $                                        =}
{========================================================================}
unit Unit1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  MMDesign, MMMixer, MMObj, MMDevice, StdCtrls, MMMixCtl, MMWheel, MMMeter,
  MMConect, MMDSPObj, MMWavIn, MMHook, animation;

type
  TForm1 = class(TForm)
    MMMixerCheckBox1: TMMMixerCheckBox;
    MMMixerDevice1: TMMMixerDevice;
    MMAudioLine1: TMMAudioLine;
    MMAudioLine2: TMMAudioLine;
    MMMixerControl1: TMMMixerControl;
    MMDesigner1: TMMDesigner;
    MMMixerWheel1: TMMMixerWheel;
    MMVolumeControl1: TMMVolumeControl;
    MMMeter1: TMMMeter;
    Button1: TButton;
    MMWaveIn1: TMMWaveIn;
    MMConnector1: TMMConnector;
    procedure Button1Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
  private
    FAnimation: TAnimation;
    Fade: TAnimationFloat;
    FFadein: Boolean;
    procedure onFade(Sender: TObject; AValue: Single);
  public
  end;

var
  Form1: TForm1;

implementation

{$R *.DFM}

procedure TForm1.Button1Click(Sender: TObject);
begin
//    MMWaveIn1.Start;
  //Fade.Stop;
  FFadein := not FFadein;
  Fade.Value:= MMMixerWheel1.Value;
  Fade.Inverse := not Fade.Inverse;
//  if FFadein then
//  begin
//    Fade.StartValue:= MMMixerWheel1.Value;
//    Fade.StopValue:= 75000;
//    Fade.Inverse := false;
//  end else
//  begin
//    Fade.StartValue:= MMMixerWheel1.Value;
//    Fade.StopValue:=0;
//    Fade.Inverse := true;
//  end;
  Fade.Start;
end;

procedure TForm1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
    MMWaveIn1.Close;
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  FAnimation:= TAnimation.Create(self);
  Fade:= FAnimation.AnimateFloat(0, 6928, 3); //, 0, atIn, Exponential);
  Fade.OnFloat := OnFade;
end;

procedure TForm1.onFade(Sender: TObject; AValue: Single);
begin
  MMMixerWheel1.Value := Trunc(AValue);
end;

end.
