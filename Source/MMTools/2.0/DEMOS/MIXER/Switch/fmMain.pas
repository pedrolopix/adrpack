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
{=  $Date: 06.09.98 - 14:14:29 $                                        =}
{========================================================================}
unit fmMain;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, MMMixer, MMObj, MMDesign, MPlayer, StdCtrls, MMSpin, ExtCtrls,
  MMPanel, MMMeter, MMSlider, MMMixCtl, MMDIBCv, MMLevel, Buttons, MMDevice,
  MMCCon, MMHook;

type

  TForm1 = class(TForm)
    MMMixerDevice1: TMMMixerDevice;
    MicLine: TMMAudioLine;
    CDLine: TMMAudioLine;
    MicVolCtl: TMMMixerControl;
    CDVolCtl: TMMMixerControl;
    MicPeakCtl: TMMMixerControl;
    CDPeakCtl: TMMMixerControl;
    MicSlider: TMMMixerSlider;
    MMMixerCheckBox1: TMMMixerCheckBox;
    MMMixerCheckBox2: TMMMixerCheckBox;
    MMMixerSlider2: TMMMixerSlider;
    MicLevelL: TMMLevel;
    CDLevel1: TMMLevel;
    MicConnector: TMMMixerConnector;
    CDConnector: TMMMixerConnector;
    CDLevel2: TMMLevel;
    MicLevel2: TMMLevel;
    MMDesigner1: TMMDesigner;
    MicLabel: TLabel;
    CDLabel: TLabel;
    CDlableConnector: TMMMixerLabelConnector;
    MicLabelConnector: TMMMixerLabelConnector;
    DestinationLine: TMMAudioLine;
    MixerControl: TMMMixerControl;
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
