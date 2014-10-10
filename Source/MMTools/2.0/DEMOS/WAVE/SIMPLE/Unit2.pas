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
{=  $Date: 06.09.98 - 14:22:50 $                                        =}
{========================================================================}
unit Unit2;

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
  MMSpectr,
  MMDSPObj, MMACMCvt, MMHook, MMDesign;

type
  TForm1 = class(TForm)
    MMConnector1: TMMConnector;
    MMWaveIn1: TMMWaveIn;
    MMACM1: TMMACM;
    MMLevel1: TMMLevel;
    MMOscope1: TMMOscope;
    MMSpectrum1: TMMSpectrum;
    Button1: TButton;
    Button2: TButton;
    ACMConverter: TMMACMConverter;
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
   if MMACM1.ACMPresent then
   begin
      if MMACM1.ChooseFormat(ACMConverter.PWaveFormat,'Select Format') then
      begin
         ACMConverter.PWaveFormat := MMACM1.PWaveFormat;
      end;
      MMWaveIn1.Start;
   end
end;

procedure TForm1.Button2Click(Sender: TObject);
begin
   MMWaveIn1.Close;
end;

end.
