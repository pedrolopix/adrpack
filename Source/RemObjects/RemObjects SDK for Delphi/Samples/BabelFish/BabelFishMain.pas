unit BabelFishMain;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, uROClient,
  uROSOAPMessage, uROPoweredByRemObjectsButton,
  uROWinInetHttpChannel, ExtCtrls;

type
  TBabelFishMainForm = class(TForm)
    RoPoweredByRemObjectsButton: TROPoweredByRemObjectsButton;
    ROSOAPMessage: TROSOAPMessage;
    ed_English: TEdit;
    TranslateButton: TButton;
    Label1: TLabel;
    Label3: TLabel;
    ROWinInetHTTPChannel: TROWinInetHTTPChannel;
    Memo: TMemo;
    rbBabelTransMode: TRadioGroup;
    procedure TranslateButtonClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  BabelFishMainForm: TBabelFishMainForm;

implementation

uses BabelFishImportedService;

{$R *.DFM}

type
  TBabelOption = record
    ShowLabel,
      Code: string;
  end;

const
  BabelOptions: array[0..9] of TBabelOption = (
    (ShowLabel: 'English -> French'; Code: 'en_fr'),
    (ShowLabel: 'English -> German'; Code: 'en_de'),
    (ShowLabel: 'English -> Italian'; Code: 'en_it'),
    (ShowLabel: 'English -> Portugese'; Code: 'en_pt'),
    (ShowLabel: 'English -> Spanish'; Code: 'en_es'),
    (ShowLabel: 'French -> English'; Code: 'fr_en'),
    (ShowLabel: 'German -> English'; Code: 'de_en'),
    (ShowLabel: 'Italian -> English'; Code: 'it_en'),
    (ShowLabel: 'Portugese -> English'; Code: 'pt_en'),
    (ShowLabel: 'Spanish -> English'; Code: 'es_en'));

procedure TBabelFishMainForm.TranslateButtonClick(Sender: TObject);
var
  lResult: string;
begin
  with CoBabelFishService.Create(ROSOAPMessage, ROWinInetHTTPChannel) do begin
    Screen.Cursor := crHourGlass;
    try
      try
        lResult := BabelFish(BabelOptions[rbBabelTransMode.ItemIndex].Code, ed_English.Text)
      except
        lResult := 'The server has returned the incorrect respond!';
      end;
    finally
      Screen.Cursor := crDefault;
    end;
    with BabelOptions[rbBabelTransMode.ItemIndex] do begin
      Memo.Lines.Add(copy(ShowLabel, 1, pos(' ->', ShowLabel) - 1) + ':'#9 + ed_English.Text);
      Memo.Lines.Add(copy(ShowLabel, pos(' ->', ShowLabel) + 4, Length(ShowLabel)) + ':'#9 + lResult);
    end;
  end;
end;

procedure TBabelFishMainForm.FormCreate(Sender: TObject);
var
  i: integer;
begin
  for i := 0 to High(BabelOptions) do
    rbBabelTransMode.Items.Add(BabelOptions[i].ShowLabel);

  rbBabelTransMode.ItemIndex := 0;

end;

end.

