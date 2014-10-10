object VisualPlugin: TVisualPlugin
  Left = 550
  Top = 190
  AutoScroll = False
  Caption = 'VisualPlugin'
  ClientHeight = 336
  ClientWidth = 492
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object Memo: TMemo
    Left = 6
    Top = 32
    Width = 481
    Height = 299
    Anchors = [akLeft, akTop, akRight, akBottom]
    Lines.Strings = (
      'This is an Hydra plugin!')
    TabOrder = 0
  end
  object Button1: TButton
    Left = 7
    Top = 3
    Width = 75
    Height = 25
    Caption = 'Write Time'
    TabOrder = 1
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 88
    Top = 3
    Width = 105
    Height = 25
    Caption = 'Raise Exception'
    TabOrder = 2
    OnClick = Button2Click
  end
end
