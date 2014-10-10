{========================================================================}
{=                (c) 1995-98 SwiftSoft Ronald Dittrich                 =}
{========================================================================}
{=                          All Rights Reserved                         =}
{========================================================================}
{=  D 01099 Dresden             = Tel.: +0351-8012255                   =}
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
{=  $Date: 20.01.1998 - 18:00:00 $                                      =}
{========================================================================}
program MMDemo32;

uses
  Forms,
  Unit1 in 'UNIT1.PAS' {MainForm},
  Unit2 in 'UNIT2.PAS' {FmtDialog},
  Unit3 in 'UNIT3.PAS' {CvtProgress},
  Unit4 in 'Unit4.pas' {SaveProgress};

{$R *.RES}

begin
  Application.Initialize;
  Application.Title := 'Wave Converter';
  Application.CreateForm(TMainForm, MainForm);
  Application.CreateForm(TFmtDialog, FmtDialog);
  Application.CreateForm(TCvtProgress, CvtProgress);
  Application.CreateForm(TSaveProgress, SaveProgress);
  Application.Run;
end.
 
