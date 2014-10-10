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
{=  $Date: 27.01.99 - 02:31:15 $                                        =}
{========================================================================}
unit Unit1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  MMObj, MMDIBCv, MMLevel, MMConect, StdCtrls, MMWave, MMHook, MMDesign,
  MMDSPObj, MMWavIn;

type
  TForm1 = class(TForm)
    WaveIn1: TMMWaveIn;
    WaveIn2: TMMWaveIn;
    MMDesigner1: TMMDesigner;
    WaveFile1: TMMWaveFile;
    WaveFile2: TMMWaveFile;
    btnStart1: TButton;
    btnStart2: TButton;
    btnStop1: TButton;
    btnStop2: TButton;
    MMConnector1: TMMConnector;
    MMConnector2: TMMConnector;
    MMLevel1: TMMLevel;
    MMLevel2: TMMLevel;
    procedure btnStart1Click(Sender: TObject);
    procedure btnStart2Click(Sender: TObject);
    procedure btnStop1Click(Sender: TObject);
    procedure btnStop2Click(Sender: TObject);
  private
    { Private-Deklarationen }
  public
    { Public-Deklarationen }
  end;

var
  Form1: TForm1;

implementation

{$R *.DFM}

procedure TForm1.btnStart1Click(Sender: TObject);
begin
   WaveIn1.Start;
end;

procedure TForm1.btnStop1Click(Sender: TObject);
begin
   WaveIn1.Close;
end;

procedure TForm1.btnStart2Click(Sender: TObject);
begin
   WaveIn2.Start;
end;

procedure TForm1.btnStop2Click(Sender: TObject);
begin
   WaveIn2.Close;
end;

end.
