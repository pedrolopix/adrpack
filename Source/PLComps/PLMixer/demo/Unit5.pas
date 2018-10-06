unit Unit5;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, Dialogs, PLMixer, ExtCtrls, MMSystem;

type
  TForm5 = class(TForm)
    Panel1: TPanel;
  private
    FMixers: TPLAudioMixers;
    procedure LineChange(Sender: TObject; MixerH: HMixer; ID: Integer);
  public
    constructor Create(AOwner: TComponent); override;

  end;

var
  Form5: TForm5;

implementation

uses
  MixerTemplateForm;

{$R *.dfm}
{ TForm5 }

constructor TForm5.Create(AOwner: TComponent);
var
  I                : Integer;
  FormMixerTemplate: TFormMixerTemplate;
begin
  inherited;
  FMixers := TPLAudioMixers.Create(self);


  for I := 0 to FMixers.Count - 1 do
  begin
    FormMixerTemplate := TFormMixerTemplate.Create(self);
    FormMixerTemplate.Init(FMixers[I]);
    FormMixerTemplate.pnl.Parent := Panel1;
    FormMixerTemplate.pnl.Align  := alLeft;
  end;
  FMixers.OnLineChange    := LineChange;
  FMixers.OnControlChange := LineChange;
end;

procedure TForm5.LineChange(Sender: TObject; MixerH: HMixer; ID: Integer);
var
  I: Integer;
begin
  for I := 0 to ComponentCount - 1 do
  begin
    if (Components[I] is TFormMixerTemplate) then
    begin
      TFormMixerTemplate(Components[I]).UpdateForm;
    end;

  end;
end;

end.
