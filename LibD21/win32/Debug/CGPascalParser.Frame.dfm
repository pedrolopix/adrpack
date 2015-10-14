object CGPascalParserFrame: TCGPascalParserFrame
  Left = 0
  Top = 0
  Width = 584
  Height = 328
  TabOrder = 0
  TabStop = True
  object pnlScript: TcxOfficeGizmo
    Left = 0
    Top = 0
    Width = 584
    Height = 328
    Align = alClient
    BorderWidth = 0
    Caption = 'pnlScript'
    TabOrder = 0
    object cxSplitterScriptMessages: TcxSplitter
      Left = 0
      Top = 320
      Width = 584
      Height = 8
      HotZoneClassName = 'TcxSimpleStyle'
      AlignSplitter = salBottom
      PositionAfterOpen = 48
      MinSize = 1
      Control = pnlScriptBottom
    end
    object pnlScriptBottom: TcxOfficeGizmo
      Left = 0
      Top = 279
      Width = 584
      Height = 41
      Align = alBottom
      Caption = 'pnlScriptBottom'
      TabOrder = 1
      object cxListBoxMessages: TcxListBox
        Left = 1
        Top = 1
        Width = 582
        Height = 39
        Hint = 'Duplo-Clique para saber posi'#231#227'o do erro'
        Align = alClient
        ItemHeight = 13
        TabOrder = 0
        OnDblClick = cxListBoxMessagesDblClick
      end
    end
    object pnlScriptTop: TcxOfficeGizmo
      Left = 0
      Top = 0
      Width = 584
      Height = 279
      Align = alClient
      BorderWidth = 0
      Caption = 'pnlScriptTop'
      TabOrder = 2
      object cxSplitterScriptTree: TcxSplitter
        Left = 576
        Top = 0
        Width = 8
        Height = 279
        Hint = 'Abrir para ver o Object Tree View'
        HotZoneClassName = 'TcxSimpleStyle'
        AlignSplitter = salRight
        PositionAfterOpen = 144
        MinSize = 1
        Control = pnlScriptRight
      end
      object SynEdit: TSynEdit
        Left = 0
        Top = 0
        Width = 391
        Height = 279
        Align = alClient
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Courier New'
        Font.Style = []
        TabOrder = 1
        Gutter.AutoSize = True
        Gutter.Font.Charset = DEFAULT_CHARSET
        Gutter.Font.Color = clWindowText
        Gutter.Font.Height = -11
        Gutter.Font.Name = 'Courier New'
        Gutter.Font.Style = []
        Highlighter = SynPasSyn
      end
      object pnlScriptRight: TcxOfficeGizmo
        Left = 391
        Top = 0
        Width = 185
        Height = 279
        Align = alRight
        Caption = 'pnlScriptRight'
        TabOrder = 2
        object cxTreeViewCode: TcxTreeView
          Left = 1
          Top = 1
          Width = 183
          Height = 277
          Hint = 'Duplo-Clique para copiar para o editor de script'
          Align = alClient
          TabOrder = 0
          OnDblClick = cxTreeViewCodeDblClick
        end
      end
    end
  end
  object scpCode: TSynCompletionProposal
    Options = [scoLimitToMatchedText, scoUseInsertList, scoUsePrettyText, scoUseBuiltInTimer, scoEndCharCompletion, scoCompleteWithTab, scoCompleteWithEnter]
    EndOfTokenChr = '()[]. '
    TriggerChars = '.'
    Title = 'CentralGest IntelliSense'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clBtnText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = [fsBold]
    Columns = <
      item
        BiggestWord = 'CONSTRUCTOR'
      end>
    OnExecute = scpCodeExecute
    ShortCut = 16416
    Editor = SynEdit
    OnAfterCodeCompletion = scpCodeAfterCodeCompletion
    Left = 112
    Top = 60
  end
  object SynPasSyn: TSynPasSyn
    Left = 216
    Top = 144
  end
  object scpParams: TSynCompletionProposal
    DefaultType = ctParams
    Options = [scoLimitToMatchedText, scoUsePrettyText, scoUseBuiltInTimer]
    ClBackground = clInfoBk
    EndOfTokenChr = '()[]. '
    TriggerChars = '('
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clBtnText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = [fsBold]
    Columns = <>
    ShortCut = 24608
    Editor = SynEdit
    TimerInterval = 1200
    Left = 328
    Top = 104
  end
end
