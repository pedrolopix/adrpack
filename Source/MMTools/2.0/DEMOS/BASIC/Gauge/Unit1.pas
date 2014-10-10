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
{=  $Date: 06.09.98 - 14:39:10 $                                        =}
{========================================================================}
unit Unit1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  MMObj, MMSlider, MMGauge, MMEGauge, MMDIBCv;

type
  TForm1 = class(TForm)
    Gauge: TMMGauge;
    Slider: TMMSlider;
    LEDGauge1: TMMLEDGauge;
    LEDGauge4: TMMLEDGauge;
    LEDGauge3: TMMLEDGauge;
    LEDGauge2: TMMLEDGauge;
    procedure SliderChange(Sender: TObject);
  private
  public
  end;

var
  Form1: TForm1;

implementation

{$R *.DFM}

procedure TForm1.SliderChange(Sender: TObject);
begin
   Gauge.Progress     := Slider.Position;
   LEdGauge1.Progress := Slider.Position;
   LEDGauge2.Progress := Slider.Position;
   LEDGauge3.Progress := Slider.Position;
   LEDGauge4.Progress := Slider.Position;
end;

end.
