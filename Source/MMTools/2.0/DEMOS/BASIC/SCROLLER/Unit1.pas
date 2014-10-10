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
{=  $Date: 06.09.98 - 14:39:34 $                                        =}
{========================================================================}
unit Unit1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  MMObj, MMDIBCv, ExtCtrls, StdCtrls, Buttons, MMScrlr;

type
  TForm1 = class(TForm)
    Scroller1: TMMScroller;
    AlignGroup: TRadioGroup;
    SpeedButton1: TSpeedButton;
    SpeedButton2: TSpeedButton;
    SpeedButton3: TSpeedButton;
    SpeedButton4: TSpeedButton;
    SpeedButton5: TSpeedButton;
    procedure CheckBox1Click(Sender: TObject);
    procedure AlignGroupClick(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure SpeedButton4Click(Sender: TObject);
    procedure SpeedButton2Click(Sender: TObject);
    procedure SpeedButton3Click(Sender: TObject);
    procedure SpeedButton5Click(Sender: TObject);
  private
  public
  end;

var
  Form1: TForm1;

implementation

{$R *.DFM}

procedure TForm1.CheckBox1Click(Sender: TObject);
begin
    Scroller1.ScrollStepX := -Scroller1.ScrollStepX;
end;

procedure TForm1.AlignGroupClick(Sender: TObject);
begin
    Scroller1.Alignment := TAlignment(AlignGroup.ItemIndex);
end;

procedure TForm1.SpeedButton1Click(Sender: TObject);
begin
    Scroller1.ScrollStepY := -1;
end;

procedure TForm1.SpeedButton4Click(Sender: TObject);
begin
    Scroller1.ScrollStepY := 1;
end;

procedure TForm1.SpeedButton2Click(Sender: TObject);
begin
    Scroller1.ScrollStepX := -1;
end;

procedure TForm1.SpeedButton3Click(Sender: TObject);
begin
    Scroller1.ScrollStepX := 1;
end;

procedure TForm1.SpeedButton5Click(Sender: TObject);
begin
    Scroller1.ScrollStepX := 0;
    Scroller1.ScrollStepY := 0;
end;

end.
