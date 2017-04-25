// ***************************************************************
//  meEditAssis.pas           version: 1.1.0  ·  date: 2012-04-05
//  -------------------------------------------------------------
//  madExcept IDE wizard: edit assistant properties
//  -------------------------------------------------------------
//  Copyright (C) 1999 - 2012 www.madshi.net, All Rights Reserved
// ***************************************************************

// 2012-04-05 1.1.0 added unicode support
// 2009-02-09 1.0a  Delphi 2009 support
// 2005-07-09 1.0   initial release

unit meEditAssis;

{$I mad.inc}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, madTypes;

// ***************************************************************

type
  TFEditAssis = class(TForm)
    Bevel1: TBevel;
    AbortBtn: TButton;
    OkBtn: TButton;
    Label1: TLabel;
    Label2: TLabel;
    FormsEdit: TEdit;
    AssisName: TEdit;
    Label3: TLabel;
    AssisTitle: TEdit;
    procedure FormsEditChange(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
  private
    { Private-Deklarationen }
    FAlreadyUsedNames : TDAUnicodeString;
    FAvailableForms   : TDAUnicodeString;
  public
    { Public-Deklarationen }
  end;

function EditAssis (var assis: UnicodeString; const alreadyUsedNames, availableForms: TDAUnicodeString) : boolean;

// ***************************************************************

implementation

{$R *.dfm}

uses madStrings;

// ***************************************************************

{$ifndef unicode}

  var EditWndProc : pointer = nil;
  function CallEditWndProc(wnd: HWND; msg: dword; wParam, lParam: NativeInt) : NativeInt;
  var edit : HWND;
  begin
    if EditWndProc = nil then begin
      edit := CreateWindowW('Edit', nil, 0, 0, 0, 100, 20, 0, 0, HInstance, nil);
      EditWndProc := pointer({$ifdef win64}GetWindowLongPtr{$else}GetWindowLong{$endif}(edit, GWL_WNDPROC));
      DestroyWindow(edit);
    end;
    if EditWndProc <> nil then
      result := CallWindowProcW(EditWndProc, wnd, msg, wParam, lParam)
    else
      result := DefWindowProc(wnd, msg, wParam, lParam);
  end;

{$endif}

function GetEditTextW(edit: TEdit) : UnicodeString;
begin
  {$ifdef unicode}
    result := edit.Text;
  {$else}
    SetLength(result, CallEditWndProc(edit.Handle, WM_GETTEXTLENGTH, 0, 0));
    if result <> '' then
      CallEditWndProc(edit.Handle, WM_GETTEXT, Length(result) + 1, NativeInt(result));
  {$endif}
end;

procedure SetEditTextW(edit: TEdit; const text: UnicodeString);
begin
  {$ifdef unicode}
    edit.Text := text;
  {$else}
    CallEditWndProc(edit.Handle, WM_SETTEXT, Length(text), NativeInt(text));
  {$endif}
end;

// ***************************************************************

procedure TFEditAssis.FormsEditChange(Sender: TObject);
var s1, s2 : UnicodeString;
    i1, i2 : integer;
    b1, b2 : boolean;
begin
  s1 := GetEditTextW(AssisName);
  if (Length(s1) < 255) and IsValidIdentW(s1) then begin
    b1 := true;
    if b1 then
      for i1 := 0 to high(FAlreadyUsedNames) do
        if IsTextEqualW(FAlreadyUsedNames[i1], s1) then begin
          b1 := false;
          break;
        end;
    if b1 then begin
      s1 := GetEditTextW(FormsEdit);
      FormatSubStrsW(s1, ',');
      b1 := s1 <> '';
      if b1 then
        for i1 := 1 to SubStrCountW(s1, ',') do begin
          s2 := SubStrW(s1, i1, ',');
          b2 := false;
          for i2 := 0 to high(FAvailableForms) do
            if IsTextEqualW(s2, FAvailableForms[i2]) then begin
              b2 := true;
              break;
            end;
          if not b2 then begin
            b1 := false;
            break;
          end;
        end;
    end;
    OkBtn.Enabled := b1;
  end else
    OkBtn.Enabled := false;
end;

function EditAssis(var assis: UnicodeString; const alreadyUsedNames, availableForms: TDAUnicodeString) : boolean;
var i1, i2 : integer;
    s1, s2 : UnicodeString;
begin
  with TFEditAssis.Create(nil) do begin
    FAlreadyUsedNames := alreadyUsedNames;
    FAvailableForms := availableForms;
    SetEditTextW(AssisName, SubStrW(assis, 1));
    SetEditTextW(AssisTitle, SubStrW(assis, 2));
    s1 := '';
    for i1 := 3 to SubStrCountW(assis) do
      s1 := s1 + ', ' + SubStrW(assis, i1);
    Delete(s1, 1, 2);
    SetEditTextW(FormsEdit, s1);
    result := ShowModal = mrOk;
    if result then begin
      assis := GetEditTextW(AssisName) + '|' + GetEditTextW(AssisTitle) + '|';
      s1 := GetEditTextW(FormsEdit);
      FormatSubStrsW(s1, ',');
      for i1 := 1 to SubStrCountW(s1, ',') do begin
        s2 := SubStrW(s1, i1, ',');
        for i2 := 0 to high(FAvailableForms) do
          if IsTextEqualW(s2, FAvailableForms[i2]) then begin
            assis := assis + FAvailableForms[i2] + '|';
            break;
          end;
      end;
      Delete(assis, Length(assis), 1);
    end else
      assis := '';
    Free;
  end;
end;

procedure TFEditAssis.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if (Key = #13) and AssisName.Focused then begin
    AssisTitle.SetFocus;
    Key := #0;
  end else
    if (Key = #13) and AssisTitle.Focused then begin
      FormsEdit.SetFocus;
      Key := #0;
    end else
      if (Key = #13) and FormsEdit.Focused then begin
        if OkBtn.Enabled then
             OkBtn.SetFocus
        else AbortBtn.SetFocus;
        Key := #0;
      end;
end;

// ***************************************************************

end.
 