unit Unit1;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, PLBass, StdCtrls,
  ComCtrls;

type
  TForm1 = class(TForm)
    PLBass1: TPLBass;
    PLBassStream1: TPLBassStream;
    DevicesOut: TListBox;
    Button1: TButton;
    DevicesIn: TListBox;
    LinesIn: TListBox;
    PLBassMixerRecord1: TPLBassMixerRecord;
    TrackBar1: TTrackBar;
    Label1: TLabel;
    Button2: TButton;
    procedure Button1Click(Sender: TObject);
    procedure DevicesInClick(Sender: TObject);
    procedure TrackBar1Change(Sender: TObject);
    procedure LinesInClick(Sender: TObject);
    procedure Button2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

procedure TForm1.Button1Click(Sender: TObject);
begin
  PLBass1.GetDevicesIn(DevicesIn.Items);
  PLBass1.GetDevicesOut(DevicesOut.Items);
end;

procedure TForm1.Button2Click(Sender: TObject);
begin
   PLBassMixerRecord1.FadeTo(500, 3);
end;

procedure TForm1.DevicesInClick(Sender: TObject);
begin
  PLBass1.GetInputs(DevicesIn.ItemIndex, LinesIn.Items);
end;

procedure TForm1.LinesInClick(Sender: TObject);
begin
  PLBassMixerRecord1.Device := DevicesIn.ItemIndex;
  PLBassMixerRecord1.Line := LinesIn.ItemIndex;
  TrackBar1.Max :=   PLBassMixerRecord1.MaxVolume;
  TrackBar1.Position := PLBassMixerRecord1.Volume;
end;

procedure TForm1.TrackBar1Change(Sender: TObject);
begin
  PLBassMixerRecord1.Volume := TrackBar1.Position;
  Label1.Caption := IntToStr(PLBassMixerRecord1.Volume);
end;

end.
 