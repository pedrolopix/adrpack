{========================================================================}
{=                (c) 1995-98 SwiftSoft Ronald Dittrich                 =}
{========================================================================}
{=                          All Rights Reserved                         =}
{========================================================================}
{=  D 01099 Dresden             = Fax.: +49(0)351-8037944               =}
{=  Loewenstr.7a                = info@swiftsoft.de                     =}
{========================================================================}
{=  Actual versions on http://www.swiftsoft.de/index.html               =}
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
{=  $Date: 28.10.98 - 16:25:24 $                                        =}
{========================================================================}
unit Unit1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, MMObj, MMDIBCv, MMSpectr, MMConect, MMHook, MMDesign, MMMPEG,
  MMDSPObj, MMWavOut, MMFFile, ExtCtrls, MMSlider, MMUtils, MMLevel;

type
  TForm1 = class(TForm)
    MMFastFile1: TMMFastFile;
    WaveOut: TMMWaveOut;
    MpegFile: TMMMPEGFile;
    MMDesigner1: TMMDesigner;
    MMConnector1: TMMConnector;
    Button1: TButton;
    Button2: TButton;
    Label1: TLabel;
    Slider: TMMSlider;
    Timer1: TTimer;
    Label2: TLabel;
    MMLevel1: TMMLevel;
    MMLevel2: TMMLevel;
    procedure Button2Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure WaveOutStop(Sender: TObject);
    procedure SliderTrack(Sender: TObject);
    procedure SliderTrackEnd(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    Seeking: Boolean;
  public
  end;

var
  Form1: TForm1;

implementation

{$R *.DFM}

procedure TForm1.Button2Click(Sender: TObject);
begin
   MpegFile.SetFileOffset($472,$352472-$472);
   MpegFile.SetFileOffset($352472,$6BD472-$352472);
   MpegFile.SetFileOffset($6BD472,$B25472-$6BD472);

   MpegFile.FileName := 'E:\Test.ff';

   Slider.MaxValue := MpegFile.Frames;

   Label1.Caption := 'Playing';
   WaveOut.Start;

   Timer1.Enabled := True;
   Slider.Enabled  := True;
end;

procedure TForm1.Button1Click(Sender: TObject);
begin
   WaveOut.Stop;
end;

procedure TForm1.WaveOutStop(Sender: TObject);
begin
   Label1.Caption := 'Done';
   WaveOut.Close;

   Timer1.Enabled := False;
   Slider.Position := 0;
   Slider.Enabled  := False;
end;

procedure TForm1.SliderTrack(Sender: TObject);
begin
   Seeking := True;
   Label2.Caption := TimeToString(Slider.Position*MpegFile.TimePerFrame);
end;

procedure TForm1.SliderTrackEnd(Sender: TObject);
begin
   WaveOut.Pause;
   MpegFile.Position := Slider.Position;
   WaveOut.Reset;
   WaveOut.Restart;
   Seeking := False;
end;

procedure TForm1.Timer1Timer(Sender: TObject);
begin
   if not Seeking then
   begin
      Slider.Position := MpegFile.Position;
      Label2.Caption := TimeToString(Slider.Position*MpegFile.TimePerFrame);
   end;
end;

procedure TForm1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   WaveOut.Close;
end;

end.
