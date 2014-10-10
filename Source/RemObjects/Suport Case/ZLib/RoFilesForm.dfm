object RoFileTestForm: TRoFileTestForm
  Left = 0
  Top = 0
  Caption = 'RO File test'
  ClientHeight = 406
  ClientWidth = 464
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  DesignSize = (
    464
    406)
  PixelsPerInch = 96
  TextHeight = 13
  object BtStartTest: TButton
    Left = 381
    Top = 373
    Width = 75
    Height = 25
    Anchors = [akRight, akBottom]
    Caption = 'Start Test'
    TabOrder = 0
    OnClick = BtStartTestClick
    ExplicitLeft = 360
    ExplicitTop = 207
  end
  object mmo1: TMemo
    Left = 8
    Top = 8
    Width = 448
    Height = 359
    Anchors = [akLeft, akTop, akRight, akBottom]
    ScrollBars = ssBoth
    TabOrder = 1
    ExplicitHeight = 194
  end
end
