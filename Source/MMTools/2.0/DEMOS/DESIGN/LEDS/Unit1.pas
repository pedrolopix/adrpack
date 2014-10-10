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
{=  $Date: 05.09.98 - 21:56:15 $                                        =}
{========================================================================}
unit Unit1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  MMBmpLED, MMObj, MMBmpLst, ExtCtrls, MMPanel;

type
  TForm1 = class(TForm)
    MMBitmapList1: TMMBitmapList;
    MMPanel1: TMMPanel;
    digit12: TMMBitmapLEDDigit;
    digit13: TMMBitmapLEDDigit;
    digit14: TMMBitmapLEDDigit;
    digit11: TMMBitmapLEDDigit;
    MMBitmapLabel1: TMMBitmapLabel;
    digit22: TMMBitmapLEDDigit;
    digit23: TMMBitmapLEDDigit;
    digit24: TMMBitmapLEDDigit;
    digit21: TMMBitmapLEDDigit;
    MMBitmapLabel2: TMMBitmapLabel;
    digit32: TMMBitmapLEDDigit;
    digit33: TMMBitmapLEDDigit;
    digit34: TMMBitmapLEDDigit;
    digit31: TMMBitmapLEDDigit;
    MMBitmapLabel3: TMMBitmapLabel;
    digit42: TMMBitmapLEDDigit;
    digit43: TMMBitmapLEDDigit;
    digit44: TMMBitmapLEDDigit;
    digit41: TMMBitmapLEDDigit;
    MMBitmapLabel4: TMMBitmapLabel;
    digit52: TMMBitmapLEDDigit;
    digit53: TMMBitmapLEDDigit;
    digit54: TMMBitmapLEDDigit;
    digit51: TMMBitmapLEDDigit;
    MMBitmapLabel5: TMMBitmapLabel;
    digit62: TMMBitmapLEDDigit;
    digit63: TMMBitmapLEDDigit;
    digit64: TMMBitmapLEDDigit;
    digit61: TMMBitmapLEDDigit;
    MMBitmapLabel6: TMMBitmapLabel;
    Timer1: TTimer;
    procedure FormCreate(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
  private
  public
  end;

var
  Form1: TForm1;

implementation

{$R *.DFM}

procedure TForm1.FormCreate(Sender: TObject);
var
   i: integer;
begin
   for i := 0 to ComponentCount-1 do
   begin
      if (Components[i] is TMMBitmapLEDDigit) then
      TMMBitmapLEDDigit(Components[i]).Value := 0;
   end;
   Timer1.Enabled := True;
end;

procedure TForm1.Timer1Timer(Sender: TObject);
begin
   digit11.Increase;
   digit21.Increase;
   digit31.Increase;
   digit41.Increase;
   digit51.Increase;
   digit61.Increase;
end;

end.
