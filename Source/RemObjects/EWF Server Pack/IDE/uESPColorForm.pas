unit uESPColorForm;

{----------------------------------------------------------------------------}
{ RemObjects EWF Server Pack 2.0 - Core Library
{
{ compiler: Delphi 6 and up
{ platform: Win32
{
{ (c)opyright RemObjects Software. All rights reserved.
{
{ Using this code requires a valid license of RemObjects EWF Server Pack 2.0
{ which can be obtained at http://www.remobjects.com.
{----------------------------------------------------------------------------}

{$INCLUDE EWFServerPack.inc}

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, Buttons;

type
  TESPColorForm = class(TForm)
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    btDelete: TSpeedButton;
    btSave: TSpeedButton;
    btColorDialog: TSpeedButton;
    lstColors: TListBox;
    edtDelphi: TEdit;
    edtRGB: TEdit;
    edtHTML: TEdit;
    pnl_Preview2: TPanel;
    ColorDialog1: TColorDialog;
    timerpicker: TTimer;
    btPick: TSpeedButton;
    btHTMLDecode: TSpeedButton;
    pnlPreview: TPanel;
    procedure btColorDialogClick(Sender: TObject);
    procedure btSaveClick(Sender: TObject);
    procedure lstColorsClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure Image1Click(Sender: TObject);
    procedure timerpickerTimer(Sender: TObject);
    procedure FormDeactivate(Sender: TObject);
    procedure btPickClick(Sender: TObject);
    procedure btDeleteClick(Sender: TObject);
    procedure btHTMLDecodeClick(Sender: TObject);
  private
    { Private declarations }
    ScreenDC: HDC;
    procedure DecodeColors(Color: string; aDontUpdateHtml:boolean=false);
    procedure WMLButtonDown(var Msg: TMessage); message WM_LBUTTONDOWN;
    procedure WMRButtonDown(var Msg: TMessage); message WM_RBUTTONDOWN;

    procedure SetMouseCapture;
    procedure ReleaseMouseCapture;
  public
    { Public declarations }
    myColors: TStringList;
  end;

var
  ESPColorForm: TESPColorForm;

implementation

{$R *.dfm}

procedure TESPColorForm.WMLButtonDown(var Msg: TMessage);
begin
  inherited;
  if timerpicker.Enabled then begin
    btPick.Down := False;
    timerpicker.Enabled := False;
    ReleaseMouseCapture;
    PostMessage(Application.Handle, WM_ACTIVATE, word(true), 0);
  end;
end;

procedure TESPColorForm.WMRButtonDown(var Msg: TMessage);
begin
  inherited;
  WMLButtonDown(Msg);
end;

procedure TESPColorForm.DecodeColors(Color: string; aDontUpdateHtml:boolean=false);
var
  Red, Green, Blue: Byte;
  SelColor: TColor;
begin

  if Color = '' then Exit;

  SelColor := StringToColor(Color);
  Red := GetRValue(SelColor);
  Green := GetGValue(SelColor);
  Blue := GetBValue(SelColor);

  //To Delphi
  if pos('$', ColorToString(SelColor)) = 0 then
    edtDelphi.Text := '$' + ColorToString(SelColor)
  else
    edtDelphi.Text := ColorToString(SelColor);

  //To RGB
  edtRGB.Text := IntToStr(Red) + ' ' + IntToStr(Green) + ' ' + IntToStr(Blue);

  //To HTML
  if not aDontUpdateHtml then
    edtHTML.Text := Format('#%.2x%.2x%.2x', [Red, Green, Blue]);

  //Show on panel
  pnlPreview.Color := SelColor;
end;

procedure TESPColorForm.btColorDialogClick(Sender: TObject);
begin

  ColorDialog1.Color := pnlpreview.Color;

  if ColorDialog1.Execute then begin
    pnlPreview.Color := ColorDialog1.Color;
    DecodeColors(ColorToString(pnlPreview.Color));
  end;

end;

procedure TESPColorForm.btSaveClick(Sender: TObject);
var
  colorname: string;
  addcolor: Boolean;
begin
  colorname := ColorToString(pnlPreview.Color);
  addcolor := InputQuery('Please enter a description for the color if you wish.', 'Color Custom Name.', colorname);
  if addColor then begin
    lstColors.Items.Add(colorname);
    myColors.Add(ColorToString(pnlPreview.Color));
    DecodeColors(ColorToString(pnlPreview.Color));
  end;

end;

procedure TESPColorForm.lstColorsClick(Sender: TObject);
begin
  if lstColors.ItemIndex = -1 then Exit;
  DecodeColors(MyColors.Strings[lstColors.ItemIndex]);
end;

procedure TESPColorForm.FormCreate(Sender: TObject);
begin
  MyColors := TStringList.Create;
  ScreenDC := GetDC(0);
end;

procedure TESPColorForm.FormDestroy(Sender: TObject);
begin
  FreeAndNil(MyColors);
  ReleaseDC(0, ScreenDC);
end;

procedure TESPColorForm.Image1Click(Sender: TObject);
begin
  SetMouseCapture();
  timerpicker.Enabled := True;
end;

procedure TESPColorForm.timerpickerTimer(Sender: TObject);
var
  CursorPos: TPoint;
  PixelCol: TColor;
  //x, y: shortint;
begin
  GetCursorPos(CursorPos);

  PixelCol := GetPixel(ScreenDC, CursorPos.x, CursorPos.y);
  pnlPreview.Color := PixelCol;
  DecodeColors(ColorToString(pnlPreview.Color));

end;

procedure TESPColorForm.FormDeactivate(Sender: TObject);
begin
  if not timerpicker.Enabled then SetMouseCapture();
end;

procedure TESPColorForm.btPickClick(Sender: TObject);
begin
  SetMouseCapture();
  btPick.Down := True;
  timerpicker.Enabled := True;
end;

procedure TESPColorForm.btDeleteClick(Sender: TObject);
var
  vIndex: Integer;
begin
  if lstColors.Items.Count >= 0 then
    if lstColors.ItemIndex >= 0 then begin
      vIndex := lstColors.ItemIndex;
      lstColors.Items.Delete(vIndex);
      myColors.Delete(vIndex);
    end;

end;

procedure TESPColorForm.btHTMLDecodeClick(Sender: TObject);
var
  Offset: Integer;
  Converted: Integer;
begin
  try
    if Copy(edtHTML.Text, 1, 1) = '#' then
      Offset := 1
    else
      Offset := 0;

    Converted :=
      Integer(StrToInt('$' + Copy(edtHTML.Text, Offset + 1, 2))) +
      Integer(StrToInt('$' + Copy(edtHTML.Text, Offset + 3, 2))) shl 8 +
      Integer(StrToInt('$' + Copy(edtHTML.Text, Offset + 5, 2))) shl 16;
    DecodeColors(IntToStr(Converted), true);
    edtHTML.ParentFont := true;
  except
    DecodeColors('0', true);
    edtHTML.Font.Color := clRed;
    //ShowMessage('Not a valid HTML color.');
  end;
end;

procedure TESPColorForm.SetMouseCapture;
begin
  Screen.Cursor := crCross;
  SetCapture(Application.Handle);
end;

procedure TESPColorForm.ReleaseMouseCapture;
begin
  ReleaseCapture();
  Screen.Cursor := crDefault;
end;


end.

