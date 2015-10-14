object FPrintGantt: TFPrintGantt
  Left = 339
  Top = 132
  BorderStyle = bsSingle
  Caption = 'Imprimir'
  ClientHeight = 123
  ClientWidth = 224
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnClose = FormClose
  OnCreate = FormCreate
  DesignSize = (
    224
    123)
  PixelsPerInch = 96
  TextHeight = 13
  object rgrIntervaloPaginas: TRadioGroup
    Left = 3
    Top = 3
    Width = 217
    Height = 88
    Caption = 'Intervalo de P'#225'ginas:'
    ItemIndex = 0
    Items.Strings = (
      'Todas'
      'P'#225'gina Actual'
      'P'#225'ginas: ')
    TabOrder = 0
  end
  object btnImprimir: TCGBitBtn
    Left = 3
    Top = 95
    Width = 75
    Height = 25
    Anchors = [akLeft, akBottom]
    Caption = '&Imprimir'
    TabOrder = 1
    OnClick = btnImprimirClick
    GlyphTemplate = bgCustom
  end
  object btnCancelar: TCGBitBtn
    Left = 84
    Top = 95
    Width = 75
    Height = 25
    Anchors = [akLeft, akBottom]
    Caption = '&Cancelar'
    TabOrder = 2
    OnClick = btnCancelarClick
    GlyphTemplate = bgCustom
  end
  object edPaginas: TCgEdit
    Left = 75
    Top = 63
    Width = 136
    Height = 21
    ValidateChars = False
    InvalidateChars = False
    ColorFocus = clWindow
    CursorAtEnd = False
    IgnoreSQLChar = True
    EditLabel.Width = 3
    EditLabel.Height = 13
    EditLabel.FocusControl = edPaginas
    EditLabel.Transparent = True
    Alignment = taLeftJustify
    LabelPosition = lp_Left
    LabelSpacing = 3
    TabOrder = 3
  end
end
