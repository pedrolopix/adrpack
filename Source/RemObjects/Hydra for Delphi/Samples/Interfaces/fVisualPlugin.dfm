object VisualPlugin: TVisualPlugin
  Left = 200
  Top = 113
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
  OnCreate = HYVisualPluginCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Memo: TMemo
    Left = 6
    Top = 32
    Width = 481
    Height = 298
    Anchors = [akLeft, akTop, akRight, akBottom]
    TabOrder = 0
  end
  object Button1: TButton
    Left = 411
    Top = 3
    Width = 75
    Height = 25
    Anchors = [akTop, akRight]
    Caption = 'Broadcast'
    TabOrder = 1
    OnClick = Button1Click
  end
  object eMessage: TEdit
    Left = 8
    Top = 5
    Width = 393
    Height = 21
    Anchors = [akLeft, akTop, akRight]
    TabOrder = 2
  end
end
