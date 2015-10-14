object SelectTabForm: TSelectTabForm
  Left = 0
  Top = 0
  Caption = 'Select Active Tab'
  ClientHeight = 287
  ClientWidth = 219
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  DesignSize = (
    219
    287)
  PixelsPerInch = 96
  TextHeight = 13
  object lbTabs: TListBox
    Left = 8
    Top = 8
    Width = 201
    Height = 233
    Anchors = [akLeft, akTop, akRight, akBottom]
    ItemHeight = 13
    TabOrder = 0
    OnDblClick = lbTabsDblClick
  end
  object btOk: TButton
    Left = 56
    Top = 254
    Width = 75
    Height = 25
    Anchors = [akLeft, akTop, akRight, akBottom]
    Caption = '&Ok'
    ModalResult = 1
    TabOrder = 1
    OnClick = btOkClick
  end
  object btCancel: TButton
    Left = 136
    Top = 254
    Width = 75
    Height = 25
    Anchors = [akLeft, akTop, akRight, akBottom]
    Cancel = True
    Caption = '&Cancel'
    ModalResult = 2
    TabOrder = 2
  end
end
