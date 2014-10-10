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
{=  $Date: 06.09.98 - 14:14:42 $                                        =}
{========================================================================}
unit fmMain;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, MMMixer, MMObj, MMDesign, MPlayer, StdCtrls, MMSpin, ExtCtrls,
  MMPanel, MMMeter, MMSlider, MMMixCtl, MMDIBCv, MMLevel, Buttons, MMDevice,
  MMHook, MMCCon;

type
  TForm1 = class(TForm)
    MMMixerDevice1: TMMMixerDevice;
    WaveLine: TMMAudioLine;
    CDLine: TMMAudioLine;
    MasterLine: TMMAudioLine;
    MasterVolCtl: TMMMixerControl;
    MixPanel: TMMPanel;
    WaveVolCtl: TMMMixerControl;
    CDVolCtl: TMMMixerControl;
    WaveMuteCtl: TMMMixerControl;
    CDMuteCtl: TMMMixerControl;
    MasterMuteCtl: TMMMixerControl;
    WavePeakCtl: TMMMixerControl;
    CDPeakCtl: TMMMixerControl;
    MasterPeakCtl: TMMMixerControl;
    MMMixerSlider1: TMMMixerSlider;
    MMMixerCheckBox1: TMMMixerCheckBox;
    MMMixerCheckBox2: TMMMixerCheckBox;
    MMMixerCheckBox3: TMMMixerCheckBox;
    MMMixerSlider2: TMMMixerSlider;
    MMMixerSlider3: TMMMixerSlider;
    WaveLevel: TMMLevel;
    CDLevel: TMMLevel;
    MasterLevel: TMMLevel;
    MMMixerConnector1: TMMMixerConnector;
    MMMixerConnector2: TMMMixerConnector;
    MMMixerConnector3: TMMMixerConnector;
    MMDeviceSpin1: TMMDeviceSpin;
    MMDesigner1: TMMDesigner;
    Bevel1: TBevel;
    Bevel2: TBevel;
    Bevel3: TBevel;
    WaveLabel: TLabel;
    CDLabel: TLabel;
    MMMixerLabelConnector1: TMMMixerLabelConnector;
    MasterLabel: TLabel;
    MMMixerLabelConnector2: TMMMixerLabelConnector;
    MMMixerLabelConnector3: TMMMixerLabelConnector;
    MMMixerLabelConnector4: TMMMixerLabelConnector;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.DFM}

end.
