object CGPainelFormula: TCGPainelFormula
  Left = 424
  Top = 234
  Width = 375
  Height = 310
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = True
  PixelsPerInch = 96
  TextHeight = 13
  object cxGrid1: TcxGrid
    Left = 0
    Top = 151
    Width = 367
    Height = 100
    Align = alBottom
    TabOrder = 1
    LookAndFeel.Kind = lfStandard
    LookAndFeel.NativeStyle = True
    object GridValores: TcxGridTableView
      NavigatorButtons.ConfirmDelete = False
      OnEditing = GridValoresEditing
      OnEditKeyUp = GridValoresEditKeyUp
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsBehavior.AlwaysShowEditor = True
      OptionsBehavior.IncSearchItem = GridValoresVariavel
      OptionsView.GroupByBox = False
      Styles.OnGetContentStyle = GridValoresStylesGetContentStyle
      object GridValoresVariavel: TcxGridColumn
        Caption = 'Vari'#225'vel'
        Options.Editing = False
        Styles.Content = cxStyleFixed
        Width = 113
      end
      object GridValoresValor: TcxGridColumn
        Caption = 'Valor'
        DataBinding.ValueType = 'Float'
        RepositoryItem = ValueEdit
        Options.IncSearch = False
        Width = 161
      end
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = GridValores
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 251
    Width = 367
    Height = 25
    Align = alBottom
    BevelOuter = bvNone
    ParentShowHint = False
    ShowHint = True
    TabOrder = 2
    object lblInfo: TLabel
      Left = 5
      Top = 6
      Width = 5
      Height = 13
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
    end
  end
  object cxSplitter1: TcxSplitter
    Left = 0
    Top = 143
    Width = 367
    Height = 8
    HotZoneClassName = 'TcxSimpleStyle'
    AlignSplitter = salBottom
    ResizeUpdate = True
    Control = cxGrid1
  end
  object MemoFormula: TCGSourceEdit
    Left = 0
    Top = 0
    Width = 367
    Height = 143
    ScrollBars = ssBoth
    Bitmapped = False
    OnChange = MemoFormulaChange
    AlwaysShowCaret = False
    LeftMargin = 2
    TopMargin = 0
    TabSize = 2
    Align = alClient
    Color = clWindow
    Constraints.MinHeight = 64
    Constraints.MinWidth = 64
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Courier New'
    Font.Style = [fsBold]
    ParentColor = False
    ParentFont = False
    TabOrder = 0
    OnKeyUp = MemoFormulaKeyUp
    SyntaxColoring.Enabled = True
    SyntaxColoring.SymbolColor = clOlive
    SyntaxColoring.SymbolStyle = []
    SyntaxColoring.SymbolCustomStyle = False
    SyntaxColoring.NumberColor = clGreen
    SyntaxColoring.NumberStyle = []
    SyntaxColoring.NumberCustomStyle = False
    SyntaxColoring.WordLists = <
      item
        Caption = 'Fun'#231#245'es'
        CustomColor = True
        Color = clPurple
        CustomStyle = False
        Style = []
        CaseSensitive = True
        Words.Strings = (
          'abs'#39' then V := Abs(V) else'
          'atan'
          'cos'
          'exp'
          'frac'
          'int'
          'n'
          'round'#39' then V := Round(V) else'
          'sgn'
          'sign'
          'sin'
          'sqrt'
          'tan'
          'trunc'#39' then V := Trunc(V) else'
          'xsgn')
      end>
    SyntaxColoring.CustomStyles = <
      item
        Caption = 'Variaveis'
        CustomColor = True
        Color = clBlue
        CustomStyle = False
        Style = []
        BeginText = '{'
        EndText = '}'
        Switchable = False
        DontSwitchToIndex1 = -1
        DontSwitchToIndex2 = -1
      end>
    SyntaxColoring.ParenthesisColors.Strings = (
      '$000000')
    SyntaxColoring.ParenthesisStyle = [fsBold]
    SyntaxColoring.ParenthesisCustomStyle = False
    AutoIndent = False
    AutoIndentIncrease = False
    AutoIndentIncreaseStart = '{'
    AutoIndentIncreaseEnd = '}'
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 248
    Top = 76
    object cxStyleFixed: TcxStyle
      AssignedValues = [svColor]
      Color = clBtnFace
    end
    object cxStyleReadOnly: TcxStyle
      AssignedValues = [svColor]
      Color = clMoneyGreen
    end
  end
  object cxEditRepository1: TcxEditRepository
    Left = 80
    Top = 32
    object ValueEdit: TcxEditRepositoryCurrencyItem
      Properties.Alignment.Horz = taRightJustify
      Properties.DisplayFormat = ',0.00 ;-,0.00'
      Properties.Nullable = False
      Properties.NullString = '0'
      Properties.UseDisplayFormatWhenEditing = True
      Properties.UseThousandSeparator = True
    end
  end
end
