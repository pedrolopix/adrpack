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
{=  $Date: 05.09.98 - 21:47:31 $                                        =}
{========================================================================}
unit Unit1;

interface

uses
{$IFDEF WIN32}
  Windows,
{$ELSE}
  WinTypes,
  WinProcs,
{$ENDIF}
  Messages,
  SysUtils,
  Classes,
  Graphics,
  Controls,
  Forms,
  Dialogs,
  StdCtrls,
  MMObj,
  MMAVI,
  MMCstDlg;
  
type
  TTMainForm = class(TForm)
    btnPlay: TButton;
    AVIMemoryFile: TMMAVIMemoryFile;
    procedure btnPlayClick(Sender: TObject);
  public
  end;

var
  TMainForm: TTMainForm;

implementation

{$R *.DFM}

{$R AVI.RES}

uses unit2;

procedure TTMainForm.btnPlayClick(Sender: TObject);
begin
   { this can be any valid stream }
   AVIMemoryFile.CreateFromResource('AVIMOVIE');
   PlayFile(AVIMemoryFile);
   AVIMemoryFile.CloseFile;
end;

end.
