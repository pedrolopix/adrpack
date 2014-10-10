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
{=  $Date: 06.09.98 - 14:39:59 $                                        =}
{========================================================================}
unit Unit1;

interface

uses
  Windows, Graphics, Messages, SysUtils, Classes, Controls, Forms, Dialogs,
  MMObj, MMSlider, ExtCtrls, StdCtrls;

type
  TForm1 = class(TForm)
    MMSlider3: TMMSlider;
    MMSlider1: TMMSlider;
    MMSlider2: TMMSlider;
    MMSlider4: TMMSlider;
    MMSlider5: TMMSlider;
    MMSlider6: TMMSlider;
    Panel1: TPanel;
    GrooveColor: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label1: TLabel;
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
