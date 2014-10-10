object ROEventTestForm: TROEventTestForm
  Left = 0
  Top = 0
  Caption = 'RO File test'
  ClientHeight = 322
  ClientWidth = 687
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  OnCreate = FormCreate
  DesignSize = (
    687
    322)
  PixelsPerInch = 96
  TextHeight = 13
  object mmo1: TMemo
    Left = 8
    Top = 8
    Width = 671
    Height = 275
    Anchors = [akLeft, akTop, akRight, akBottom]
    ScrollBars = ssBoth
    TabOrder = 0
    ExplicitWidth = 567
    ExplicitHeight = 320
  end
  object btnTest: TButton
    Left = 604
    Top = 289
    Width = 75
    Height = 25
    Anchors = [akLeft, akBottom]
    Caption = 'Test'
    TabOrder = 1
    OnClick = btnTestClick
  end
  object CbSleep: TCheckBox
    Left = 512
    Top = 289
    Width = 65
    Height = 17
    Caption = 'Sleep'
    TabOrder = 2
  end
end
