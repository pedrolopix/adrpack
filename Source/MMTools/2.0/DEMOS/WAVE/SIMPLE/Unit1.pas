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
{=  $Date: 06.09.98 - 14:22:58 $                                        =}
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
  MMDIBCv,
  MMLevel,
  MMConect,
  MMWavIn,
  MMACMDlg,
  MMOscope,
  MMWavOut,
  MMSpectr,
  MMDSPObj,
  MMCstDlg, MMWave, MMHook, MMDesign;

type
  TForm1 = class(TForm)
    Connector: TMMConnector;
    MMLevel1: TMMLevel;
    Button1: TButton;
    Button2: TButton;
    MMOscope1: TMMOscope;
    WaveOut: TMMWaveOut;
    MMWaveOpenDialog1: TMMWaveOpenDialog;
    MMSpectrum1: TMMSpectrum;
    WaveFile: TMMWaveFile;
    MMDesigner1: TMMDesigner;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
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
   if MMWaveOpenDialog1.Execute then
   begin
      WaveFile.Wave.FileName := MMWaveOpenDialog1.FileName;
      WaveOut.Start;
   end
end;

procedure TForm1.Button2Click(Sender: TObject);
begin
   WaveOut.Close;
end;

end.
