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
{=  $Date: 05.09.98 - 21:49:15 $                                        =}
{========================================================================}
program MMdemo32;

uses
  Forms,
  CDMain in 'CDMain.pas' {CDMainForm},
  CDCopy in 'CDCopy.pas' {CopyDlg},
  CDConfig in 'CDConfig.pas' {ConfigDlg},
  CDISRC in 'CDISRC.pas' {CDISRCDlg},
  CDDB in 'CDDB.pas' {CDDBDlg},
  CDDBSel in 'CDDBSel.pas' {CDDBSelectDlg},
  CDDBPro in 'CDDBPro.pas' {CDDBProgress};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TCDMainForm, CDMainForm);
  Application.Title := 'Digital Audio Copy';
  Application.Run;
end.
