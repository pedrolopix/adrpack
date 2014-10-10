object Converter: TConverter
  Left = 250
  Top = 250
  Caption = 'HYVisualPlugin1'
  ClientHeight = 234
  ClientWidth = 441
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = True
  OnCreate = HYVisualPluginCreate
  PixelsPerInch = 96
  TextHeight = 13
  object gbConverter: TGroupBox
    Left = 0
    Top = 0
    Width = 436
    Height = 230
    Caption = 'Converter'
    TabOrder = 0
    object Label2: TLabel
      Left = 13
      Top = 29
      Width = 27
      Height = 13
      Caption = 'Input:'
    end
    object edInput: TEdit
      Left = 46
      Top = 26
      Width = 51
      Height = 21
      TabOrder = 0
      Text = '10.0'
    end
    object bbConvert: TBitBtn
      Left = 103
      Top = 24
      Width = 75
      Height = 25
      Caption = 'Convert'
      TabOrder = 1
      OnClick = bbConvertClick
    end
    object gbDegrees: TGroupBox
      Left = 9
      Top = 90
      Width = 417
      Height = 130
      Caption = 'Degree'
      TabOrder = 2
      object sgDegrees: TStringGrid
        Left = 5
        Top = 16
        Width = 409
        Height = 105
        ColCount = 4
        DefaultColWidth = 100
        RowCount = 4
        Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine]
        TabOrder = 0
      end
    end
    object gbDistance: TGroupBox
      Left = 208
      Top = 10
      Width = 217
      Height = 74
      Caption = 'Distance'
      TabOrder = 3
      object sgDistance: TStringGrid
        Left = 6
        Top = 17
        Width = 207
        Height = 52
        ColCount = 2
        DefaultColWidth = 100
        RowCount = 2
        FixedRows = 0
        Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine]
        TabOrder = 0
        RowHeights = (
          24
          22)
      end
    end
  end
end
