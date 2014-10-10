{========================================================================}
{=                (c) 1995-98 SwiftSoft Ronald Dittrich                 =}
{========================================================================}
{=                          All Rights Reserved                         =}
{========================================================================}
{=  D 01099 Dresden             = Fax.: +49(0)351-8037944               =}
{=  Loewenstr.7a                = info@swiftsoft.de                     =}
{========================================================================}
{=  Actual versions on http://www.swiftsoft.de/index.html               =}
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
{=  $Date: 21.10.98 - 12:50:29 $                                        =}
{========================================================================}
unit Unit1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  MMObj, MMDSPObj, MMAudio, StdCtrls, MMConect, MMHook, MMDesign, MMDIBCv,
  MMLevel, MMDSWOut;

type
  TForm1 = class(TForm)
    AudioFile: TMMAudioFile;
    DSWaveOut: TMMDSWaveOut;
    MMLevel1: TMMLevel;
    MMDesigner1: TMMDesigner;
    MMConnector1: TMMConnector;
    Button1: TButton;
    Button2: TButton;
    OpenDialog: TOpenDialog;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure DSWaveOutStop(Sender: TObject);
  private
    { Private-Deklarationen }
  public
    { Public-Deklarationen }
  end;

var
  Form1: TForm1;

implementation

{$R *.DFM}

procedure TForm1.Button1Click(Sender: TObject);
begin
   if OpenDialog.Execute then
   begin
      AudioFile.FileName := OpenDialog.FileName;
      DSWaveOut.Start;
   end;
end;

procedure TForm1.Button2Click(Sender: TObject);
begin
   DSWaveOut.Stop;
end;

procedure TForm1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   DSWaveOut.Close;
end;

procedure TForm1.DSWaveOutStop(Sender: TObject);
begin
   DSWaveOut.Close;
end;

end.
