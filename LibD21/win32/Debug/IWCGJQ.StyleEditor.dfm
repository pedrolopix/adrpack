object IWCGJQStyleEditor: TIWCGJQStyleEditor
  Left = 0
  Top = 0
  Caption = 'CG Style Editor'
  ClientHeight = 257
  ClientWidth = 392
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object PnlOptions: TPanel
    Left = 0
    Top = 219
    Width = 392
    Height = 38
    Align = alBottom
    TabOrder = 0
    DesignSize = (
      392
      38)
    object btnOK: TBitBtn
      Left = 307
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
      Kind = bkOK
      NumGlyphs = 2
      TabOrder = 0
    end
    object btnCancel: TBitBtn
      Left = 229
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 1
    end
  end
  object CGStyleListEditor: TValueListEditor
    Left = 0
    Top = 0
    Width = 392
    Height = 219
    Align = alClient
    KeyOptions = [keyEdit, keyAdd, keyDelete, keyUnique]
    TabOrder = 1
    TitleCaptions.Strings = (
      'Attribute'
      'Value')
    ColWidths = (
      170
      216)
  end
end
