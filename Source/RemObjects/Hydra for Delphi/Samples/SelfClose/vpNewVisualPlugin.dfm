object NewVisualPlugin: TNewVisualPlugin
  Left = 51
  Top = 78
  Width = 189
  Height = 125
  Caption = 'HYVisualPlugin1'
  Color = 3
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = True
  PixelsPerInch = 96
  TextHeight = 13
  object Button1: TButton
    Left = 53
    Top = 36
    Width = 75
    Height = 25
    Anchors = [akTop]
    Caption = 'Close &Me!'
    TabOrder = 0
    OnClick = Button1Click
  end
end
