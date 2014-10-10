object MegaDemoClientForm: TMegaDemoClientForm
  Left = 619
  Top = 279
  BorderStyle = bsNone
  Caption = 'Mega Demo Client Form'
  ClientHeight = 96
  ClientWidth = 214
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = True
  PixelsPerInch = 96
  TextHeight = 13
  object gbxTestSum: TGroupBox
    Left = 7
    Top = 8
    Width = 201
    Height = 82
    Anchors = [akLeft, akTop, akRight, akBottom]
    Caption = ' Test RemObjects SDK Service '
    TabOrder = 0
    object lblA: TLabel
      Left = 10
      Top = 23
      Width = 10
      Height = 13
      Caption = '&A:'
    end
    object lblB: TLabel
      Left = 106
      Top = 23
      Width = 10
      Height = 13
      Caption = '&B:'
    end
    object edtA: TSpinEdit
      Left = 23
      Top = 18
      Width = 55
      Height = 22
      MaxValue = 0
      MinValue = 0
      TabOrder = 0
      Value = 1
    end
    object edtB: TSpinEdit
      Left = 119
      Top = 18
      Width = 55
      Height = 22
      MaxValue = 0
      MinValue = 0
      TabOrder = 1
      Value = 2
    end
    object btnSum: TBitBtn
      Left = 56
      Top = 47
      Width = 81
      Height = 25
      Caption = 'Get &Sum'
      Default = True
      TabOrder = 2
      OnClick = btnSumClick
    end
  end
end
