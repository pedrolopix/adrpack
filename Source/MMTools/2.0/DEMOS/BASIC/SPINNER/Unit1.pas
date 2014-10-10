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
{=  $Date: 06.09.98 - 14:40:28 $                                        =}
{========================================================================}
unit Unit1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms,
  StdCtrls, MMObj, MMSpin, MMLEDS, ComCtrls, Buttons, MMButton;
  
type
  TForm1 = class(TForm)
    MMLEDSpin1: TMMLEDSpin;
    MMSpinButton1: TMMSpinButton;
    Edit1: TEdit;
    MMSpinButton3: TMMSpinButton;
    MMSpinButton4: TMMSpinButton;
    MMSpinButton5: TMMSpinButton;
    MMSpinButton8: TMMSpinButton;
    MMSpinButton7: TMMSpinButton;
    MMSpinButton10: TMMSpinButton;
    MMSpinButton2: TMMSpinButton;
    MMSpinButton6: TMMSpinButton;
    procedure MMSpinButton1Change(Sender: TObject);
  private
    { Private-Deklarationen }
  public
    { Public-Deklarationen }
  end;

var
  Form1: TForm1;

implementation

{$R *.DFM}

procedure TForm1.MMSpinButton1Change(Sender: TObject);
begin
   Edit1.Text := IntToStr(MMSpinButton1.Value);
end;







end.
