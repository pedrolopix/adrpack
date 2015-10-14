object IWCGJQThemeForm: TIWCGJQThemeForm
  Left = 0
  Top = 0
  Caption = 'Design Time Theme'
  ClientHeight = 281
  ClientWidth = 313
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  OnShow = FormShow
  DesignSize = (
    313
    281)
  PixelsPerInch = 96
  TextHeight = 13
  object lblTheme: TLabel
    Left = 8
    Top = 8
    Width = 39
    Height = 13
    Caption = 'Theme: '
  end
  object lbThemes: TListBox
    Left = 8
    Top = 24
    Width = 297
    Height = 218
    Anchors = [akLeft, akTop, akRight, akBottom]
    ItemHeight = 13
    TabOrder = 0
    OnDblClick = lbThemesDblClick
  end
  object btOk: TButton
    Left = 147
    Top = 248
    Width = 75
    Height = 25
    Anchors = [akTop, akRight]
    Caption = '&Ok'
    ModalResult = 1
    TabOrder = 1
    OnClick = btOkClick
  end
  object btCancel: TButton
    Left = 228
    Top = 248
    Width = 75
    Height = 25
    Anchors = [akTop, akRight]
    Caption = '&Cancel'
    ModalResult = 2
    TabOrder = 2
  end
end
