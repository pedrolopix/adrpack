unit Unit1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, MMObj, MMDIBCv, MMLevel, MMConect, MMCstDlg, MMDSPObj,
  MMWavOut, MMADCvt, MMWave, MMHook, MMDesign;

type
  TForm1 = class(TForm)
    MMDesigner1: TMMDesigner;
    WaveFile: TMMWaveFile;
    ADPCMConverter: TMMADPCMConverter;
    WaveOut: TMMWaveOut;
    OpenDialog: TMMWaveOpenDialog;
    Connector: TMMConnector;
    MMLevel1: TMMLevel;
    MMLevel2: TMMLevel;
    Button1: TButton;
    Button2: TButton;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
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
      WaveFile.Wave.FileName := OpenDialog.FileName;
      WaveOut.Start;
   end;
end;

procedure TForm1.Button2Click(Sender: TObject);
begin
   WaveOut.Close;
end;

procedure TForm1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   WaveOut.Close;
end;

end.
