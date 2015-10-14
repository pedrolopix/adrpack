object FCfgPPreview: TFCfgPPreview
  Left = 569
  Top = 229
  ActiveControl = edNumLinPag
  BorderStyle = bsSingle
  Caption = 'Configurar Impress'#227'o'
  ClientHeight = 278
  ClientWidth = 236
  Color = clBtnFace
  Constraints.MinHeight = 238
  Constraints.MinWidth = 211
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
    236
    278)
  PixelsPerInch = 96
  TextHeight = 13
  object lblOrientacao: TLabel
    Left = 29
    Top = 54
    Width = 55
    Height = 13
    Anchors = [akTop, akRight]
    Caption = 'Orienta'#231#227'o:'
  end
  object Bevel1: TBevel
    Left = 0
    Top = 245
    Width = 234
    Height = 28
    Anchors = [akLeft, akRight, akBottom]
    Shape = bsTopLine
  end
  object Label1: TLabel
    Left = 98
    Top = 100
    Width = 119
    Height = 13
    Anchors = [akTop, akRight]
    Caption = '(0 - Larg. Real da Grelha)'
  end
  object lblTamanhoPapel: TLabel
    Left = 6
    Top = 30
    Width = 78
    Height = 13
    Anchors = [akTop, akRight]
    Caption = 'Tamanho Papel:'
  end
  object edNumLinPag: TCGEditNum
    Left = 176
    Top = 3
    Width = 53
    Height = 21
    Anchors = [akTop, akRight]
    MaxLength = 4
    TabOrder = 0
    Text = '25'
    FloatValue = 25.000000000000000000
    ErrorMessage = 'Valor Incorrecto!'
    Decimals = 0
    MaxValue = 2147483647.000000000000000000
    MinValue = -2147483648.000000000000000000
    CheckRange = False
    AllowNeg = True
    CursorAtEnd = False
    EditLabel.Width = 106
    EditLabel.Height = 13
    EditLabel.Caption = 'N'#186'. Linhas por P'#225'gina:'
    EditLabel.FocusControl = edNumLinPag
    EditLabel.Transparent = True
    Caption = 'N'#186'. Linhas por P'#225'gina:'
    LabelPosition = lp_Left
    LabelSpacing = 3
    OnValidate = edNumLinPagValidate
    NextControl = edLargGrelha
    ValidChars = '0123456789.'
    ValidateChars = True
    InvalidateChars = False
    ColorFocus = clWindow
    IgnoreSQLChar = True
    Alignment = taRightJustify
  end
  object btnGravar: TCGBitBtn
    Left = 77
    Top = 251
    Width = 75
    Height = 25
    Anchors = [akRight, akBottom]
    Caption = '&Gravar'
    TabOrder = 2
    OnClick = btnGravarClick
    GlyphTemplate = bgCustom
  end
  object btnCancelar: TCGBitBtn
    Left = 158
    Top = 251
    Width = 75
    Height = 25
    Anchors = [akRight, akBottom]
    Caption = '&Cancelar'
    TabOrder = 3
    OnClick = btnCancelarClick
    GlyphTemplate = bgCustom
  end
  object grpMargens: TGroupBox
    Left = 3
    Top = 120
    Width = 226
    Height = 115
    Anchors = [akLeft, akTop, akRight]
    Caption = 'Margens: '
    TabOrder = 4
    DesignSize = (
      226
      115)
    object edMargemEsquerda: TCGEditNum
      Left = 69
      Top = 15
      Width = 145
      Height = 21
      Anchors = [akLeft, akTop, akRight]
      TabOrder = 0
      Text = '0'
      ErrorMessage = 'Valor Incorrecto!'
      Decimals = 0
      MaxValue = 2147483647.000000000000000000
      MinValue = -2147483648.000000000000000000
      CheckRange = False
      AllowNeg = True
      CursorAtEnd = False
      EditLabel.Width = 48
      EditLabel.Height = 13
      EditLabel.Caption = 'Esquerda:'
      EditLabel.FocusControl = edMargemEsquerda
      EditLabel.Transparent = True
      Caption = 'Esquerda:'
      LabelPosition = lp_Left
      LabelSpacing = 3
      NextControl = edMargemDireita
      PrevControl = edLargGrelha
      ValidChars = '0123456789.'
      ValidateChars = True
      InvalidateChars = False
      ColorFocus = clWindow
      IgnoreSQLChar = True
      Alignment = taLeftJustify
    end
    object edMargemDireita: TCGEditNum
      Left = 69
      Top = 39
      Width = 145
      Height = 21
      Anchors = [akLeft, akTop, akRight]
      TabOrder = 1
      Text = '0'
      ErrorMessage = 'Valor Incorrecto!'
      Decimals = 0
      MaxValue = 2147483647.000000000000000000
      MinValue = -2147483648.000000000000000000
      CheckRange = False
      AllowNeg = True
      CursorAtEnd = False
      EditLabel.Width = 33
      EditLabel.Height = 13
      EditLabel.Caption = 'Direita:'
      EditLabel.FocusControl = edMargemDireita
      EditLabel.Transparent = True
      Caption = 'Direita:'
      LabelPosition = lp_Left
      LabelSpacing = 3
      NextControl = edMargemSuperior
      PrevControl = edMargemEsquerda
      ValidChars = '0123456789.'
      ValidateChars = True
      InvalidateChars = False
      ColorFocus = clWindow
      IgnoreSQLChar = True
      Alignment = taLeftJustify
    end
    object edMargemSuperior: TCGEditNum
      Left = 69
      Top = 63
      Width = 145
      Height = 21
      Anchors = [akLeft, akTop, akRight]
      TabOrder = 2
      Text = '0'
      ErrorMessage = 'Valor Incorrecto!'
      Decimals = 0
      MaxValue = 2147483647.000000000000000000
      MinValue = -2147483648.000000000000000000
      CheckRange = False
      AllowNeg = True
      CursorAtEnd = False
      EditLabel.Width = 42
      EditLabel.Height = 13
      EditLabel.Caption = 'Superior:'
      EditLabel.FocusControl = edMargemSuperior
      EditLabel.Transparent = True
      Caption = 'Superior:'
      LabelPosition = lp_Left
      LabelSpacing = 3
      NextControl = edMargemInferior
      PrevControl = edMargemDireita
      ValidChars = '0123456789.'
      ValidateChars = True
      InvalidateChars = False
      ColorFocus = clWindow
      IgnoreSQLChar = True
      Alignment = taLeftJustify
    end
    object edMargemInferior: TCGEditNum
      Left = 69
      Top = 87
      Width = 145
      Height = 21
      Anchors = [akLeft, akTop, akRight]
      TabOrder = 3
      Text = '0'
      ErrorMessage = 'Valor Incorrecto!'
      Decimals = 0
      MaxValue = 2147483647.000000000000000000
      MinValue = -2147483648.000000000000000000
      CheckRange = False
      AllowNeg = True
      CursorAtEnd = False
      EditLabel.Width = 35
      EditLabel.Height = 13
      EditLabel.Caption = 'Inferior:'
      EditLabel.FocusControl = edMargemInferior
      EditLabel.Transparent = True
      Caption = 'Inferior:'
      LabelPosition = lp_Left
      LabelSpacing = 3
      NextControl = btnGravar
      PrevControl = edMargemSuperior
      ValidChars = '0123456789.'
      ValidateChars = True
      InvalidateChars = False
      ColorFocus = clWindow
      IgnoreSQLChar = True
      Alignment = taLeftJustify
    end
  end
  object edLargGrelha: TCGEditNum
    Left = 86
    Top = 75
    Width = 143
    Height = 21
    Anchors = [akTop, akRight]
    MaxLength = 3
    TabOrder = 5
    Text = '100'
    FloatValue = 100.000000000000000000
    ErrorMessage = 'Valor Incorrecto!'
    Decimals = 0
    MaxValue = 2147483647.000000000000000000
    MinValue = -2147483648.000000000000000000
    CheckRange = False
    AllowNeg = True
    CursorAtEnd = False
    EditLabel.Width = 61
    EditLabel.Height = 13
    EditLabel.Caption = 'Larg. Grelha:'
    EditLabel.FocusControl = edLargGrelha
    EditLabel.Transparent = True
    Caption = 'Larg. Grelha:'
    LabelPosition = lp_Left
    LabelSpacing = 3
    OnValidate = edNumLinPagValidate
    NextControl = edMargemEsquerda
    PrevControl = edNumLinPag
    ValidChars = '0123456789.'
    ValidateChars = True
    InvalidateChars = False
    ColorFocus = clWindow
    IgnoreSQLChar = True
    Alignment = taRightJustify
  end
  object cboOrientation: TComboBox
    Left = 86
    Top = 51
    Width = 143
    Height = 21
    Style = csDropDownList
    Anchors = [akTop, akRight]
    ItemHeight = 13
    ItemIndex = 0
    TabOrder = 1
    Text = 'Horizontal'
    Items.Strings = (
      'Horizontal'
      'Vertical')
  end
  object cboTamanhoPapel: TComboBox
    Left = 86
    Top = 27
    Width = 143
    Height = 21
    Style = csDropDownList
    Anchors = [akTop, akRight]
    ItemHeight = 13
    ItemIndex = 0
    TabOrder = 6
    Text = 'A4'
    Items.Strings = (
      'A4'
      'A3'
      'A2'
      'A1'
      'A0')	  
  end
end
