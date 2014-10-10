object AboutForm: TAboutForm
  Left = 160
  Top = 86
  BorderIcons = [biSystemMenu]
  BorderStyle = bsDialog
  Caption = 'About'
  ClientHeight = 169
  ClientWidth = 270
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 13
  object bbOK: TBitBtn
    Left = 98
    Top = 137
    Width = 75
    Height = 25
    Anchors = [akLeft, akBottom]
    Caption = 'OK'
    Default = True
    ModalResult = 1
    TabOrder = 0
  end
  object GroupBox1: TGroupBox
    Left = 5
    Top = 2
    Width = 260
    Height = 127
    Anchors = [akLeft, akTop, akRight, akBottom]
    TabOrder = 1
    object ROPoweredByRemObjectsButton1: TROPoweredByRemObjectsButton
      Left = 24
      Top = 68
      Width = 212
      Height = 48
      Cursor = crHandPoint
    end
    object Label1: TLabel
      Left = 78
      Top = 16
      Width = 103
      Height = 13
      Caption = 'RemObjects Software'
    end
    object Label2: TLabel
      Left = 53
      Top = 37
      Width = 154
      Height = 20
      Caption = 'Auto Update Client'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
  end
end
