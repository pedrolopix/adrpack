object CGHtmlEditorFrm: TCGHtmlEditorFrm
  Left = 0
  Top = 0
  Width = 640
  Height = 407
  Ctl3D = False
  ParentCtl3D = False
  TabOrder = 0
  object Editor: TProfDHTMLEdit2
    Left = 0
    Top = 81
    Width = 640
    Height = 306
    TabOrder = 2
    Align = alClient
    TagsSubstitution = <>
    Timeout = 30.000000000000000000
    SourceCodeOptions = [LowercaseElementNames, AddSpaceInTerminatedEmptyElements, TerminateComments, LowercaseAttributeNames, QuoteAttributeValues, UnminimizeBooleanAttributes, LowercaseStylePropertyNames, UseEntityReferences, Preserve8BitCharacters, HideBaseElement, ExcludeFileProtocol, ExcludeBaseURL, UseBackSlashAsPathDelimiter, IndentSource, AddNbsp]
    OnDblClick = EditorDblClick
    OnMouseDown = EditorMouseDown
    OnDisplayChanged = EditorDisplayChanged
    OnCreate = EditorCreate
    OnTimeout = EditorTimeout
    SpecialCharToHtml = True
    Flat = True
    FlatScrollBars = True
    ExplicitTop = 79
    ExplicitHeight = 310
    ControlData = {
      4C000000254200000A2000000000000000000000000000000000000000000000
      000000004C000000000000000000000001000000E0D057007335CF11AE690800
      2B2E126208000000000000004C0000000114020000000000C000000000000046
      8000000000000000000000000000000000000000000000000000000000000000
      00000000000000000100000000000000000000000000000000000000}
  end
  object StatusBar: TdxStatusBar
    Left = 0
    Top = 387
    Width = 640
    Height = 20
    Panels = <
      item
        PanelStyleClassName = 'TdxStatusBarTextPanelStyle'
        Width = 75
      end
      item
        PanelStyleClassName = 'TdxStatusBarTextPanelStyle'
        Width = 75
      end
      item
        PanelStyleClassName = 'TdxStatusBarTextPanelStyle'
        Width = 100
      end
      item
        PanelStyleClassName = 'TdxStatusBarTextPanelStyle'
        Width = 100
      end>
    PaintStyle = stpsUseLookAndFeel
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
  end
  object dxBarManager: TdxBarManager
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = []
    Categories.Strings = (
      'Standard')
    Categories.ItemsVisibles = (
      2)
    Categories.Visibles = (
      True)
    ImageOptions.StretchGlyphs = False
    PopupMenuLinks = <>
    UseSystemFont = True
    Left = 356
    Top = 164
    DockControlHeights = (
      0
      0
      81
      0)
    object bmMainMenu: TdxBar
      AllowClose = False
      AllowCustomizing = False
      AllowQuickCustomizing = False
      AllowReset = False
      Caption = 'Barra 1'
      CaptionButtons = <>
      DockedDockingStyle = dsTop
      DockedLeft = 0
      DockedTop = 0
      DockingStyle = dsTop
      FloatLeft = 785
      FloatTop = 0
      FloatClientWidth = 0
      FloatClientHeight = 0
      IsMainMenu = True
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxBarSubItem1'
        end
        item
          Visible = True
          ItemName = 'dxBarSubItem2'
        end
        item
          Visible = True
          ItemName = 'dxBarSubItem3'
        end
        item
          Visible = True
          ItemName = 'dxBarSubItem4'
        end
        item
          Visible = True
          ItemName = 'dxBarSubItem5'
        end
        item
          Visible = True
          ItemName = 'dxBarSubItem6'
        end>
      MultiLine = True
      NotDocking = [dsNone, dsLeft, dsTop, dsRight, dsBottom]
      OneOnRow = True
      Row = 0
      UseOwnFont = False
      Visible = True
      WholeRow = True
    end
    object bmFastEdit: TdxBar
      AllowClose = False
      AllowCustomizing = False
      AllowQuickCustomizing = False
      AllowReset = False
      Caption = 'Barra 2'
      CaptionButtons = <>
      DockedDockingStyle = dsTop
      DockedLeft = 0
      DockedTop = 53
      DockingStyle = dsTop
      FloatLeft = 651
      FloatTop = 0
      FloatClientWidth = 0
      FloatClientHeight = 0
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxBarButton53'
        end
        item
          Visible = True
          ItemName = 'dxBarButton69'
        end
        item
          Visible = True
          ItemName = 'dxBarButton70'
        end
        item
          Visible = True
          ItemName = 'dxBarButton71'
        end
        item
          Visible = True
          ItemName = 'dxBarButton72'
        end
        item
          Visible = True
          ItemName = 'dxBarButton73'
        end
        item
          Visible = True
          ItemName = 'dxBarButton74'
        end
        item
          Visible = True
          ItemName = 'dxBarButton75'
        end
        item
          Visible = True
          ItemName = 'dxBarButton76'
        end
        item
          Visible = True
          ItemName = 'dxBarButton77'
        end
        item
          Visible = True
          ItemName = 'dxBarButton78'
        end
        item
          Visible = True
          ItemName = 'dxBarButton79'
        end
        item
          Visible = True
          ItemName = 'dxBarButton80'
        end>
      NotDocking = [dsNone, dsLeft, dsTop, dsRight, dsBottom]
      OneOnRow = True
      Row = 2
      UseOwnFont = False
      Visible = True
      WholeRow = False
    end
    object bmToolBar: TdxBar
      AllowClose = False
      AllowCustomizing = False
      AllowQuickCustomizing = False
      AllowReset = False
      Caption = 'Barra 3'
      CaptionButtons = <>
      DockedDockingStyle = dsTop
      DockedLeft = 0
      DockedTop = 25
      DockingStyle = dsTop
      FloatLeft = 651
      FloatTop = 0
      FloatClientWidth = 0
      FloatClientHeight = 0
      ItemLinks = <
        item
          UserDefine = [udWidth]
          UserWidth = 139
          Visible = True
          ItemName = 'ComboBoxFontName'
        end
        item
          Visible = True
          ItemName = 'dxBarButton81'
        end
        item
          UserDefine = [udWidth]
          UserWidth = 63
          Visible = True
          ItemName = 'ComboBoxFontHTMLSize'
        end
        item
          Visible = True
          ItemName = 'dxBarButton82'
        end
        item
          Visible = True
          ItemName = 'dxBtnToolBold'
        end
        item
          Visible = True
          ItemName = 'dxBtnToolItalic'
        end
        item
          Visible = True
          ItemName = 'dxBtnToolUndeline'
        end
        item
          Visible = True
          ItemName = 'dxBarButton86'
        end
        item
          Visible = True
          ItemName = 'dxBtnToolNumer'
        end
        item
          Visible = True
          ItemName = 'dxBtnToolMarcas'
        end
        item
          Visible = True
          ItemName = 'dxBtnToolDecInd'
        end
        item
          Visible = True
          ItemName = 'dxBtnToolIncInd'
        end
        item
          Visible = True
          ItemName = 'dxBarButton91'
        end
        item
          Visible = True
          ItemName = 'dxBtnToolAlignLeft'
        end
        item
          Visible = True
          ItemName = 'dxBtnToolAlignCenter'
        end
        item
          Visible = True
          ItemName = 'dxBtnToolAlignRight'
        end
        item
          Visible = True
          ItemName = 'dxBtnToolAlignJustify'
        end
        item
          Visible = True
          ItemName = 'dxBarButton96'
        end
        item
          Visible = True
          ItemName = 'dxBtnToolInsLine'
        end
        item
          Visible = True
          ItemName = 'dxBtnToolInsLink'
        end
        item
          Visible = True
          ItemName = 'dxBtnToolInsImage'
        end
        item
          Visible = True
          ItemName = 'dxBarButton100'
        end
        item
          Visible = True
          ItemName = 'dxBtnToolFmtBgColor'
        end
        item
          Visible = True
          ItemName = 'dxBtnToolFmtFontColor'
        end>
      NotDocking = [dsNone, dsLeft, dsTop, dsRight, dsBottom]
      OneOnRow = True
      Row = 1
      UseOwnFont = False
      Visible = True
      WholeRow = False
    end
    object dxBarSubItem1: TdxBarSubItem
      Caption = 'Ficheiro'
      Category = 0
      Visible = ivAlways
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxBarNewFile'
        end
        item
          Visible = True
          ItemName = 'dxBarOpenFile'
        end
        item
          Visible = True
          ItemName = 'dxBarSeparator1'
        end
        item
          Visible = True
          ItemName = 'dxBarSaveFile'
        end
        item
          Visible = True
          ItemName = 'dxBarSaveAsFile'
        end
        item
          Visible = True
          ItemName = 'dxBarSeparator2'
        end
        item
          Visible = True
          ItemName = 'dxBarConfgPage'
        end
        item
          Visible = True
          ItemName = 'dxBarPreview'
        end
        item
          Visible = True
          ItemName = 'dxBarPrint'
        end
        item
          Visible = True
          ItemName = 'dxBarSeparator3'
        end
        item
          Visible = True
          ItemName = 'dxBarExit'
        end>
    end
    object dxBarSubItem2: TdxBarSubItem
      Caption = 'Editar'
      Category = 0
      Visible = ivAlways
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxBarUndo'
        end
        item
          Visible = True
          ItemName = 'dxBarRedo'
        end
        item
          Visible = True
          ItemName = 'dxBarSeparator4'
        end
        item
          Visible = True
          ItemName = 'dxBarCut'
        end
        item
          Visible = True
          ItemName = 'dxBarCopy'
        end
        item
          Visible = True
          ItemName = 'dxBarPaste'
        end
        item
          Visible = True
          ItemName = 'dxBarSeparator5'
        end
        item
          Visible = True
          ItemName = 'dxBarClear'
        end
        item
          Visible = True
          ItemName = 'dxBarSelectAll'
        end
        item
          Visible = True
          ItemName = 'dxBarSeparator6'
        end
        item
          Visible = True
          ItemName = 'dxBarUpdCGFastScript'
        end
        item
          BeginGroup = True
          Visible = True
          ItemName = 'dxBarFind'
        end>
    end
    object dxBarSubItem3: TdxBarSubItem
      Caption = 'Ver'
      Category = 0
      Visible = ivAlways
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxBarSubItem7'
        end
        item
          Visible = True
          ItemName = 'dxBarSeparator7'
        end
        item
          Visible = True
          ItemName = 'dxBarDetalhes'
        end
        item
          Visible = True
          ItemName = 'dxBarSourceHtml'
        end>
    end
    object dxBarSubItem4: TdxBarSubItem
      Caption = 'Inserir'
      Category = 0
      Visible = ivAlways
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxBarInsImagem'
        end
        item
          Visible = True
          ItemName = 'dxBarInsLinha'
        end
        item
          Visible = True
          ItemName = 'dxBarSeparator8'
        end
        item
          Visible = True
          ItemName = 'dxBarInsLink'
        end
        item
          Visible = True
          ItemName = 'dxBarSeparator9'
        end
        item
          Visible = True
          ItemName = 'dxBarInsHTML'
        end
        item
          Visible = True
          ItemName = 'dxBarInsComment'
        end
        item
          Visible = True
          ItemName = 'dxBarSeparator10'
        end
        item
          Visible = True
          ItemName = 'dxBarSubItem8'
        end
        item
          Visible = True
          ItemName = 'dxBarInsIFrame'
        end
        item
          Visible = True
          ItemName = 'dxBarInsMarquee'
        end
        item
          Visible = True
          ItemName = 'dxBarSeparator11'
        end
        item
          Visible = True
          ItemName = 'dxBarInsObj'
        end
        item
          Visible = True
          ItemName = 'dxBarButton1'
        end
        item
          Visible = True
          ItemName = 'dxSubVariables'
        end
        item
          Visible = True
          ItemName = 'dxBarSeparator12'
        end
        item
          Visible = True
          ItemName = 'dxBarInsQuebraLinha'
        end
        item
          Visible = True
          ItemName = 'dxBarInsESP'
        end>
    end
    object dxBarSubItem5: TdxBarSubItem
      Caption = 'Formatar'
      Category = 0
      Visible = ivAlways
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxBarSubItem16'
        end
        item
          Visible = True
          ItemName = 'dxBarfmtStyle'
        end
        item
          Visible = True
          ItemName = 'dxBarSubItem9'
        end
        item
          Visible = True
          ItemName = 'dxBarSeparator13'
        end
        item
          Visible = True
          ItemName = 'dxBarButton51'
        end
        item
          Visible = True
          ItemName = 'dxBarButton52'
        end
        item
          Visible = True
          ItemName = 'dxBarSeparator14'
        end
        item
          Visible = True
          ItemName = 'dxBarSubItem12'
        end
        item
          Visible = True
          ItemName = 'dxBarButton57'
        end>
    end
    object dxBarSubItem6: TdxBarSubItem
      Caption = 'Tabela'
      Category = 0
      Visible = ivAlways
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxBarSubItem14'
        end
        item
          Visible = True
          ItemName = 'dxBarSubItem15'
        end
        item
          Visible = True
          ItemName = 'dxBarSeparator16'
        end
        item
          Visible = True
          ItemName = 'dxBarButton65'
        end
        item
          Visible = True
          ItemName = 'dxBarButton66'
        end
        item
          Visible = True
          ItemName = 'dxBarSeparator17'
        end
        item
          Visible = True
          ItemName = 'dxBarButton67'
        end
        item
          Visible = True
          ItemName = 'dxBarButton68'
        end>
    end
    object dxBarNewFile: TdxBarButton
      Action = ActNewFile
      Category = 0
    end
    object dxBarOpenFile: TdxBarButton
      Action = ActOpenFile
      Category = 0
    end
    object dxBarSeparator1: TdxBarSeparator
      Caption = 'New Separator'
      Category = 0
      Hint = 'New Separator'
      Visible = ivAlways
      ShowCaption = False
    end
    object dxBarSaveFile: TdxBarButton
      Action = ActSaveFile
      Category = 0
    end
    object dxBarSaveAsFile: TdxBarButton
      Action = ActSaveAsFile
      Category = 0
    end
    object dxBarSeparator2: TdxBarSeparator
      Caption = 'New Separator'
      Category = 0
      Hint = 'New Separator'
      Visible = ivAlways
      ShowCaption = False
    end
    object dxBarConfgPage: TdxBarButton
      Action = ActPageSetup
      Category = 0
    end
    object dxBarPreview: TdxBarButton
      Action = ActPrintPreview
      Category = 0
    end
    object dxBarPrint: TdxBarButton
      Action = ActPrint
      Category = 0
    end
    object dxBarSeparator3: TdxBarSeparator
      Caption = 'New Separator'
      Category = 0
      Hint = 'New Separator'
      Visible = ivAlways
      ShowCaption = False
    end
    object dxBarExit: TdxBarButton
      Action = ActExit
      Category = 0
    end
    object dxBarUndo: TdxBarButton
      Action = ActUndo
      Category = 0
    end
    object dxBarRedo: TdxBarButton
      Action = ActRedo
      Category = 0
    end
    object dxBarSeparator4: TdxBarSeparator
      Caption = 'New Separator'
      Category = 0
      Hint = 'New Separator'
      Visible = ivAlways
      ShowCaption = False
    end
    object dxBarCut: TdxBarButton
      Action = ActCut
      Category = 0
    end
    object dxBarCopy: TdxBarButton
      Action = ActCopy
      Category = 0
    end
    object dxBarPaste: TdxBarButton
      Action = ActPaste
      Category = 0
    end
    object dxBarSeparator5: TdxBarSeparator
      Caption = 'New Separator'
      Category = 0
      Hint = 'New Separator'
      Visible = ivAlways
      ShowCaption = False
    end
    object dxBarClear: TdxBarButton
      Action = ActClear
      Category = 0
    end
    object dxBarSelectAll: TdxBarButton
      Action = ActSelectAll
      Category = 0
    end
    object dxBarSeparator6: TdxBarSeparator
      Caption = 'New Separator'
      Category = 0
      Hint = 'New Separator'
      Visible = ivAlways
      ShowCaption = False
    end
    object dxBarFind: TdxBarButton
      Action = ActFind
      Category = 0
    end
    object dxBarSubItem7: TdxBarSubItem
      Caption = 'Tamanho'
      Category = 0
      Visible = ivAlways
      ImageIndex = 38
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxBarTextMaior'
        end
        item
          Visible = True
          ItemName = 'dxBarTextGrande'
        end
        item
          Visible = True
          ItemName = 'dxBarTextNormal'
        end
        item
          Visible = True
          ItemName = 'dxBarTextPequeno'
        end
        item
          Visible = True
          ItemName = 'dxBarTextMenor'
        end>
    end
    object dxBarTextMaior: TdxBarButton
      Action = ActTxtSizeLargest
      Category = 0
      ButtonStyle = bsChecked
      GroupIndex = 3
    end
    object dxBarTextGrande: TdxBarButton
      Action = ActTxtSizeLarger
      Category = 0
      ButtonStyle = bsChecked
      GroupIndex = 3
    end
    object dxBarTextNormal: TdxBarButton
      Action = ActTxtSizeMedium
      Category = 0
      ButtonStyle = bsChecked
      GroupIndex = 3
      Down = True
    end
    object dxBarTextPequeno: TdxBarButton
      Action = ActTxtSizeSmaller
      Category = 0
      ButtonStyle = bsChecked
      GroupIndex = 3
    end
    object dxBarTextMenor: TdxBarButton
      Action = ActTxtSizeSmallest
      Category = 0
      ButtonStyle = bsChecked
      GroupIndex = 3
    end
    object dxBarSeparator7: TdxBarSeparator
      Caption = 'New Separator'
      Category = 0
      Hint = 'New Separator'
      Visible = ivAlways
      ShowCaption = False
    end
    object dxBarDetalhes: TdxBarButton
      Action = ActDetails
      Category = 0
      ButtonStyle = bsChecked
    end
    object dxBarSourceHtml: TdxBarButton
      Action = ActSource
      Category = 0
    end
    object dxBarInsImagem: TdxBarButton
      Action = ActInsPicture
      Category = 0
    end
    object dxBarInsLinha: TdxBarButton
      Action = ActInsHorizLine
      Category = 0
      Glyph.Data = {
        36040000424D3604000000000000360000002800000010000000100000000100
        2000000000000004000000000000000000000000000000000000FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00000000000000000000000000000000000000000000000000000000000000
        000000000000000000000000000000000000FF00FF00FF00FF00FF00FF00FF00
        FF00000000000000000000000000000000000000000000000000000000000000
        000000000000000000000000000000000000FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
    end
    object dxBarSeparator8: TdxBarSeparator
      Caption = 'New Separator'
      Category = 0
      Hint = 'New Separator'
      Visible = ivAlways
      ShowCaption = False
    end
    object dxBarInsLink: TdxBarButton
      Action = ActInsHyperlink
      Category = 0
    end
    object dxBarSeparator9: TdxBarSeparator
      Caption = 'New Separator'
      Category = 0
      Hint = 'New Separator'
      Visible = ivAlways
      ShowCaption = False
    end
    object dxBarInsHTML: TdxBarButton
      Action = ActInsHTML
      Category = 0
    end
    object dxBarInsComment: TdxBarButton
      Action = ActInsComment
      Category = 0
    end
    object dxBarSeparator10: TdxBarSeparator
      Caption = 'New Separator'
      Category = 0
      Hint = 'New Separator'
      Visible = ivAlways
      ShowCaption = False
    end
    object dxBarSubItem8: TdxBarSubItem
      Caption = 'Controlo'
      Category = 0
      Visible = ivAlways
      Glyph.Data = {
        36040000424D3604000000000000360000002800000010000000100000000100
        2000000000000004000000000000000000000000000000000000000000000000
        000000000000000000000000000000000000000000000B0B0B0D9C9C9CFF9C9C
        9CFF9C9C9CFF9C9C9CFFC7C7C7FFDBDBDBFFDBDBDBFF9B9B9BFF000000000000
        0000000000000000000000000000000000003C3C3C5F9C9C9CFFDADADAFFE7E7
        E7FFDADADAFFCFCFCFFF9C9C9CFFB9B9B9FFDBDBDBFF9B9B9BFF000000000000
        00000000000000000000000000000B0B0B0C9C9C9CFFD8D8D8FDE7E7E7FFE7E7
        E7FFE7E7E7FFF0F0F0FFE7E7E7FF9C9C9CFFD0D0D0FF9B9B9BFF000000000000
        00000000000000000000000000009C9C9CFFC6C6C6FFE7E7E7FF9A9A9AFF2121
        21FF212121FF787878FFE7E7E7FFCFCFCFFF9C9C9CFF9B9B9BFF000000000000
        00000000000000000000000000009C9C9CFFC3C3C3FDE7E7E7FF4F4F4FFF2F2F
        2FFF161616FF212121FFE7E7E7FFDADADAFF9C9C9CFF9B9B9BFF0606060A9C9C
        9CFF9C9C9CFF9C9C9CFF9C9C9CFF9C9C9CFFC1C1C1FEE7E7E7FF787878FF6D6D
        6DFF2F2F2FFF212121FFE7E7E7FFE7E7E7FF9C9C9CFF9B9B9BFF9C9C9CFFACAC
        ACECDEDEDEFFDEDEDEFFDEDEDEFF9C9C9CFFC6C6C6FFDADADAFFCDCDCDFF6565
        65FF585858FFABABABFFE7E7E7FFE7E7E7FF9C9C9CFF9B9B9BFF9C9C9CFFCACA
        CAFFF1F1F1FFE0E0E0FF535353FF969696FF9C9C9CFFC6C6C6FFE7E7E7FFE7E7
        E7FFE7E7E7FFE7E7E7FFDADADAFF9C9C9CFFE9E9E9FF9B9B9BFF9C9C9CFFCACA
        CAFFD2D2D2FF5C5C5CFF040404FF3D3D3DFFCDCDCDFF9C9C9CFFCFCFCFFFC6C6
        C6FFC3C3C3FFC6C6C6FF9C9C9CFFB8B8B8FFF9F9F9FF9B9B9BFF9C9C9CFFCACA
        CAFF7A7A7AFF2C2C2CFFA4A4A4FF323232FFBFBFBFFFF2F2F2FF9C9C9CFF9C9C
        9CFF9C9C9CFF9C9C9CFFE6E6E6FFF8F8F8FFF8F8F8FF9B9B9BFF9C9C9CFFCACA
        CAFFE5E5E5FFCFCFCFFFEFEFEFFF808080FF5C5C5CFFE5E5E5FFDEDEDEFF9C9C
        9CFFBFBFBFFFBFBFBFFFBFBFBFFFBFBFBFFFBFBFBFFF9B9B9BFF9C9C9CFFCACA
        CAFFF4F4F4FFF4F4F4FFF4F4F4FFF4F4F4FF868686FF818181FFDEDEDEFF9C9C
        9CFFF4F4F4FFF5F5F5FFF6F6F6FFF6F6F6FFF7F7F7FF9B9B9BFF9C9C9CFFCACA
        CAFFF4F4F4FFF4F4F4FFF4F4F4FFF4F4F4FFE7E7E7FFB5B5B5FFDEDEDEFF9C9C
        9CFFF4F4F4FF000000FF000000FF000000FFF6F6F6FF9B9B9BFF9C9C9CFFAFAF
        AFECCACACAFFCACACAFFCACACAFFCACACAFFCACACAFFCACACAFFAFAFAFF09C9C
        9CFFF3F3F3FFF4F4F4FF000000FFF5F5F5FFF5F5F5FF9B9B9BFF0606060A9C9C
        9CFF9C9C9CFF9C9C9CFF9C9C9CFF9C9C9CFF9C9C9CFF9C9C9CFF9C9C9CFF9B9B
        9BFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF9B9B9BFF000000000000
        0000000000000000000000000000000000000000000000000000000000004545
        45729B9B9BFF9B9B9BFF9B9B9BFF9B9B9BFF9B9B9BFF53535388}
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxBarInsTextBox'
        end
        item
          Visible = True
          ItemName = 'dxBarInsTextArea'
        end
        item
          Visible = True
          ItemName = 'dxBarInsCheckBox'
        end
        item
          Visible = True
          ItemName = 'dxBarInsRadioBtn'
        end
        item
          Visible = True
          ItemName = 'dxBarInsComboBox'
        end
        item
          Visible = True
          ItemName = 'dxBarInsListBox'
        end
        item
          Visible = True
          ItemName = 'dxBarInsButton'
        end>
    end
    object dxBarInsTextBox: TdxBarButton
      Action = ActInsTextBox
      Category = 0
    end
    object dxBarInsTextArea: TdxBarButton
      Action = ActInsTextArea
      Category = 0
    end
    object dxBarInsCheckBox: TdxBarButton
      Action = ActInsCheckBox
      Category = 0
    end
    object dxBarInsRadioBtn: TdxBarButton
      Action = ActInsRadiobtn
      Category = 0
    end
    object dxBarInsComboBox: TdxBarButton
      Action = ActInsDropdownBox
      Category = 0
    end
    object dxBarInsListBox: TdxBarButton
      Action = ActInsListBox
      Category = 0
    end
    object dxBarInsButton: TdxBarButton
      Action = ActInsBtn
      Category = 0
    end
    object dxBarInsIFrame: TdxBarButton
      Action = ActInsIFrame
      Category = 0
      Glyph.Data = {
        36040000424D3604000000000000360000002800000010000000100000000100
        20000000000000040000000000000000000000000000000000000C2C92EF0C2D
        94EF0D2E93EF0E2E8EEF0E2E90EF0E2E8FEF0E2E8EEF0E2D8DEF0D2C8BEF0C2B
        89EF0B2A88EF0B2987EF0A2886EF0A2884EF07247FF106237DF10C2D94EF0C2D
        96F00D2E95EF0C2E94EF0D2F96F00E2E91EF0E2E90EF0D2D8FEF0D2C8EEF0C2B
        8EEF0B2B8DEF0B2989EF092786EF082682EF07247FF005227DF10B2D96EF0B2E
        98F00B2E99F00C2E98F00D2F99F00D2E96EF0D2E95EF0D2D98F00C2D96EF0C2C
        93EF0B2C92F00A2A8DF0092888F0082886F0082682F007247FF10A2D98EF0B2E
        9BF00B2E9FF10B2F9CF0FFFFFFFF0B2E9DF00C2E9BF00C2F9EF1FFFFFFFF0C2E
        98F00B2D96F10B2C91F0092A8DF1092888F1082685F1072582F10A2D9EF00A2E
        A1F1092FA5F1092EA4F1FFFFFFFF0A30A3F10B30A1F10B30A2F2FFFFFFFF0B2F
        9EF20C2F9CF20B2D97F10A2B93F108288CF1082789F1082786F1082DA4F1092F
        A8F20830ABF3092FA9F2FFFFFFFF0A31A9F30A31A8F30A31A9F3FFFFFFFF0A31
        A5F30A2FA1F20A2F9EF20A2E9AF2092B91F209298EF208288AF2062FACF30831
        ADF40830AEF40730AEF4FFFFFFFF0831ADF40932AEF50832ACF4FFFFFFFF0A31
        A9F30A31A7F30B30A5F40A2F9FF30A2C98F30A2B94F308298EF3042FB0F40730
        B2F60630B1F50630B1F5FFFFFFFF0631B0F50832AEF40732B0F5FFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFF0A2FA4F40A2E9DF30A2C98F30A2B93F4042FB3F60630
        B3F70530B2F60530B3F7FFFFFFFF0531B2F60731B2F60732B1F6FFFFFFFF0831
        B0F60830ADF50930AAF50B30A6F40A2EA1F40A2D9CF50B2C96F50330B5F80531
        B5F80531B5F80431B6F8FFFFFFFF0531B5F80631B3F70631B2F7FFFFFFFF0731
        B0F60830AEF6092FABF60A2FA6F50B2FA2F50B2E9EF60B2D96F6032FB8F90531
        B7F90531B6F80430B7F90632B5F80631B4F80530B3F70731B3F8FFFFFFFF0730
        AFF70830AEF70830ABF70A2FA8F60B2EA3F70C2E9CF70D2D96F8032FB9F90330
        B7F90430B7F90430B7FAFFFFFFFF0531B5F90531B4F80632B2F8FFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFF0C2F9FF80D2E99F80D2E94F9032FB9FC0430
        B8FB0330B7FA0430B7FB0530B6FB0531B4FA0531B3FA0631B2F90731B0F80731
        AFF90A31ABF90B30A7F90C30A2F90D309DF90E2F99FA0E2F96FA022FBBFC032F
        B8FB032FB9FB0430B7FB0430B6FB0530B5FB0631B2FB0731B1FA0731B0F90832
        AEFA0A32AAF90B31A7FA0D31A2FB0E309DFA0F309AFB0F3096FA022FBBFB0430
        B8FC0330B8FA0430B8FC0530B6FB0531B6FB0631B5FC0631B2FB0832B0FB0932
        ADFB0A32AAFB0C32A6FB0E31A1FB0F319DFB0E319AFB0E2F97FB0230BAFA0331
        BBFD0430B7FB0430B7FC0530B5FB0530B5FB0531B4FB0731B1FB0831AFFB0932
        ADFB0A32AAFC0C33A6FC0D31A1FC0E309CFB0E3099FB0D2F97FB}
    end
    object dxBarInsMarquee: TdxBarButton
      Action = ActInsMarquee
      Category = 0
      Glyph.Data = {
        36040000424D3604000000000000360000002800000010000000100000000100
        2000000000000004000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        000000000000000000002421D1FF000033330000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        00000000000000000000000000002421D1FF0000333300000000000000000000
        0000000033332421D1FF0000000000000000000033332421D1FF2421D1FF2421
        D1FF2421D1FF2421D1FF2421D1FF2421D1FF0000FFFF00003333000000000000
        33332421D1FF0000000000000000000000000000000000000000000000000000
        00000000000000000000000000000000FFFF0000333300000000000033330000
        FFFF2421D1FF2421D1FF2421D1FF2421D1FF2421D1FF2421D1FF2421D1FF0000
        333300000000000000002421D1FF000033330000000000000000000000000000
        33330000FFFF0000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000033332421D1FF00000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000210C0E30B1414BFFB1414BFFB1414BFFA83E
        47F2210C0E300000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000001608091FB1414BFFB1414BFF1608
        091F000000000000000000000000000000000000000000000000000000000000
        00000000000000000000000000000000000000000000B1414BFFB1414BFF0000
        0000000000000000000000000000000000000000000000000000000000000000
        00000000000000000000000000000000000000000000B1414BFFB1414BFF0000
        0000000000000000000000000000000000000000000000000000000000000000
        00000000000000000000000000000000000000000000B1414BFFB1414BFF0000
        0000000000000000000000000000000000000000000000000000000000000000
        00000000000000000000000000000000000000000000B1414BFFB1414BFF0000
        0000000000000000000000000000000000000000000000000000000000000000
        000000000000873139C22C1013400000000000000000B1414BFFB1414BFF0000
        0000000000004E1D2171782C33AD000000000000000000000000000000000000
        000000000000A83E47F2873139C22C1013402C101340B1414BFFB1414BFF2C10
        13402C101340A83E47F29F3A43E5000000000000000000000000000000000000
        000000000000873139C2B1414BFFB1414BFFB1414BFFB1414BFFB1414BFFB141
        4BFFB1414BFFB1414BFF802F36B9000000000000000000000000}
    end
    object dxBarSeparator11: TdxBarSeparator
      Caption = 'New Separator'
      Category = 0
      Hint = 'New Separator'
      Visible = ivAlways
      ShowCaption = False
    end
    object dxBarInsObj: TdxBarButton
      Action = ActInsObject
      Category = 0
    end
    object dxBarSeparator12: TdxBarSeparator
      Caption = 'New Separator'
      Category = 0
      Hint = 'New Separator'
      Visible = ivAlways
      ShowCaption = False
    end
    object dxBarInsQuebraLinha: TdxBarButton
      Action = ActInsLineBreak
      Category = 0
      Glyph.Data = {
        36040000424D3604000000000000360000002800000010000000100000000100
        2000000000000004000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        00000000000000000000000000030000000D0000001300000008000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000300000012000000340000003D00000018000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000030000001246342373E7AE73FF0000005A00000020000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        00030000001246362473E8B077FFE8B078FF0000006800000038000000200000
        0020000000200000001D000000150000000A0000000300000000000000000000
        000D47372671E9B47DFFE9B47EFFEAB47DFF0000007800000068000000600000
        0060000000600000005A00000047000000270000000A00000000000000004737
        275CEBB783FFEBB783FFEBB783FFEBB883FFEBB883FFEBB883FFEBB883FFEBB8
        83FFEBB883FF9B7956D34738289A00000047000000150000000000000000ECBC
        89FFEDBC89FFECBC89FFECBC89FFECBB89FFEDBB89FFEDBC89FFEDBC89FFEDBB
        89FFEDBC89FFECBB89FF9C7C5AD30000005A0000001D00000000000000004D40
        334FFFD4A8FFFFD4A8FFFFD4A8FFFFD4A8FFFFD4A8FFFFD4A8FFFFD4A8FFFFD4
        A8FFFFD4A8FFFFD4A8FFF2C393FF000000600000002000000000000000000000
        00004D40334FFFD4A8FFFFD4A8FFFFD4A8FF0000005A00000020000000000000
        0000FFD4A8FFFFD4A8FFFFD4A8FF000000600000002000000000000000000000
        0000000000004D40334FFFD4A8FFFFD4A8FF0000003D00000018000000000000
        0000FFD4A8FFFFD4A8FFFFD4A8FF000000600000002000000000000000000000
        000000000000000000004D40334FFFD4A8FF0000001300000008000000000000
        0000FFD4A8FFFFD4A8FFFFD4A8FF000000600000002000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000FFD4A8FFFFD4A8FFFFD4A8FF000000600000002000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000FFD4A8FFFFD4A8FFFFD4A8FF000000480000001800000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000FFD4A8FFFFD4A8FFFFD4A8FF000000180000000800000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000}
    end
    object dxBarInsESP: TdxBarButton
      Action = ActInsNOBreakSpace
      Category = 0
      Glyph.Data = {
        36040000424D3604000000000000360000002800000010000000100000000100
        2000000000000004000000000000000000000000000000000000000000000000
        000000000000000000000000000000000000FBFBFBFFDFDFDFFFD7D7D7FFF3F3
        F3FF000000000000000000000000000000000000000000000000000000000000
        000000000000000000000000000000000000F6F6F6FFB9B9B9FF9C9C9CFFCECE
        CEFFF5F5F5FF0000000000000000000000000000000000000000000000000000
        000000000000000000000000000000000000F4F4F4FFC9CAC9FF8D8E8DFF9595
        95FFCECECEFFF5F5F5FF00000000000000000000000000000000000000000000
        0000F4F4F4FFE7E7E7FFE5E5E5FFE6E6E6FFDEDEDEFFC8C9C7FFD8DAD4FF8A8A
        87FF959595FFCECECEFFF5F5F5FF00000000000000000000000000000000F2F2
        F2FFAAABAAFF939393FF909190FF909090FF929291FFBABBB7FFBCBDB9FFC7C7
        C2FF8A8A86FF959595FFCECECEFFF5F5F5FF000000000000000000000000E7E7
        E7FFC9C9C9FFCACBCAFFCECECEFFD1D1D0FFD0D1CFFFD0D1CEFFADADACFFBCBC
        BCFFD2D2CCFF8C8B88FF959595FFCECECEFFF5F5F5FF0000000000000000E6E6
        E6FFBABBBAFF979797FFD3D2D3FFE9E9E9FFE9E9E9FFE8E8E9FFEFEFEFFFF8F8
        F8FFCECECEFFD7D5D1FF8E8E8BFF979797FFD7D7D7FFFBFBFBFF00000000E6E6
        E6FFB6B7B5FF969696FFE6E6E6FF000000000000000000000000000000000000
        0000F9F9F9FFC0C0C0FFCECDCAFF8D8C8CFFC6C6C6FFFAFAFAFF00000000E6E6
        E6FFB3B4B0FF949494FFDFDFDFFFF8F8F8FFF9F9F9FFF9F9F9FFF9F9F9FFF9F9
        F9FFE5E5E5FF9E9E9EFFB3B1B0FF9B9B9BFFE2E2E2FF0000000000000000E6E6
        E6FFB0B1ADFF878786FFABABABFFB8B8B8FFB8B8B8FFB8B8B8FFBDBDBCFFC7C7
        C7FF9C9C9BFFA8A7A5FF9B9B9AFFDDDDDDFFFDFDFDFF0000000000000000E8E8
        E7FFC5C4BFFFB0B0AAFFAEADA7FFAEAEA8FFAFAEA9FFACABA6FF858483FF8383
        83FFADABAAFFA09F9EFFDDDDDDFFFDFDFDFF000000000000000000000000F5F5
        F5FFC7C7C6FFC3C3C2FFC3C3C2FFC3C3C2FFC4C3C3FFD9D8D6FFA4A2A0FFABAA
        A8FFA2A2A0FFDDDDDDFFFDFDFDFF000000000000000000000000000000000000
        000000000000000000000000000000000000F7F7F7FFD1D0CFFFCFCDCAFFA2A1
        A0FFDDDDDDFFFDFDFDFF00000000000000000000000000000000000000000000
        000000000000000000000000000000000000F5F5F5FFCECECDFFA5A4A4FFDDDD
        DDFFFDFDFDFF0000000000000000000000000000000000000000000000000000
        000000000000000000000000000000000000F8F8F8FFD6D6D6FFE0E0E0FFFDFD
        FDFF000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000}
    end
    object dxBarfmtStyle: TdxBarButton
      Action = ActFrmFont
      Category = 0
      ImageIndex = 41
    end
    object dxBarSubItem9: TdxBarSubItem
      Caption = 'Par'#225'grafo'
      Category = 0
      Visible = ivAlways
      Glyph.Data = {
        36040000424D3604000000000000360000002800000010000000100000000100
        2000000000000004000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        00000000000000000000000000000000000000000000A85E2BBBA85E2BBB0000
        0000A85C2ABBA65C2ABB00000000000000000000000000000000000000000000
        00000000000000000000000000000000000000000000A8602BBBA85F2BBB0000
        0000A85D2BBBA85D2ABB00000000000000000000000000000000000000000000
        00000000000000000000000000000000000000000000A8612BBBA8612BBB0000
        0000A85F2BBBA85E2BBB00000000000000000000000000000000000000000000
        00000000000000000000000000000000000000000000A8622DBBA8622CBB0000
        0000A8612BBBA85F2BBB00000000000000000000000000000000000000000000
        00000000000000000000000000000000000000000000A9642DBBA8642DBB0000
        0000A8622CBBA8612BBB00000000000000000000000000000000000000000000
        00000000000000000000000000000000000000000000A9672DBBA9642DBB0000
        0000A8642DBBA8622CBB00000000000000000000000000000000000000000000
        0000000000000000000000000000000000000F070211BA783ACCA9672DBB0000
        0000A9642DBBA8642DBB00000000000000000000000000000000000000000000
        000000000000000000000F080211995C25AAEFB571FFF1BB7EFFA9682EBB0000
        0000A9672DBBA9652DBB00000000000000000000000000000000000000000000
        00000000000000000000AB6E30BBF1BE7FFFF3C791FFF2C288FFAB6A2FBB0000
        0000A9682EBBA9672DBB00000000000000000000000000000000000000000000
        00000000000000000000EFB870FFF3C892FFF3C892FFF2C288FFAB6B2FBB0000
        0000AB6A2EBBA96A2EBB00000000000000000000000000000000000000000000
        00000000000000000000CD9349DDF2C485FFF3C992FFF2C389FFAB6D30BB0000
        0000AB6B2FBBAB6A2FBB00000000000000000000000000000000000000000000
        000000000000000000002D190733BC813CCCF1BA70FFEFB870FFEFB770FFEFB7
        70FFEFB770FFAB6B2FBB00000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000}
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxBarSubItem10'
        end
        item
          Visible = True
          ItemName = 'dxBarSubItem11'
        end>
    end
    object dxBarSubItem10: TdxBarSubItem
      Caption = 'Alinhar'
      Category = 0
      Visible = ivAlways
      Glyph.Data = {
        36040000424D3604000000000000360000002800000010000000100000000100
        2000000000000004000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000001616166B2F2F2FFF292929FF242424FF1E1E1EFF191919FF1414
        14FF0F0F0FFF0B0B0BFF0303036B000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        00004A4A4AFF444444FF3E3E3EFF383838FF323232FF2C2C2CFF262626FF2020
        20FF1B1B1BFF161616FF111111FF0C0C0CFF0000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000002222226B4C4C4CFF464646FF404040FF3A3A3AFF343434FF2E2E
        2EFF282828FF232323FF0C0C0C6B000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000646464FF5F5F5FFF5A5A5AFF545454FF4F4F4FFF494949FF434343FF3D3D
        3DFF373737FF313131FF2B2B2BFF252525FF0000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000002D2D2D6B666666FF616161FF5C5C5CFF575757FF515151FF4B4B
        4BFF454545FF3F3F3FFF1818186B000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000767676FF747474FF707070FF6C6C6CFF686868FF636363FF5E5E5EFF5959
        59FF535353FF4E4E4EFF484848FF424242FF0000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000}
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxBarAlignNone'
        end
        item
          Visible = True
          ItemName = 'dxBarAlignLeft'
        end
        item
          Visible = True
          ItemName = 'dxBarAlignCenter'
        end
        item
          Visible = True
          ItemName = 'dxBarAlignRight'
        end
        item
          Visible = True
          ItemName = 'dxBarAlignJustify'
        end>
    end
    object dxBarSubItem11: TdxBarSubItem
      Caption = 'Numera'#231#227'o/Marcas'
      Category = 0
      Visible = ivAlways
      Glyph.Data = {
        36040000424D3604000000000000360000002800000010000000100000000100
        2000000000000004000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        000000000000000000000000000000000000000000000000000000000000105C
        40FF105C40FF105C40FF00000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000001561
        44FF33936BFF156144FF00000000747474FF747474FF747474FF747474FF7474
        74FF747474FF747474FF747474FF747474FF0000000000000000000000001B67
        49FF1B6749FF1B6749FF00000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000002E7B
        5BFF2E7B5BFF2E7B5BFF00000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000003483
        61FF64B497FF348361FF000000008C8C8CFF8C8C8CFF8C8C8CFF8C8C8CFF8C8C
        8CFF8C8C8CFF8C8C8CFF8C8C8CFF8C8C8CFF0000000000000000000000003B8A
        67FF3B8A67FF3B8A67FF00000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000004D9D
        78FF4D9D78FF4D9D78FF00000000000000000000000000000000000000000000
        00000000000000000000000000000000000000000000000000000000000052A2
        7CFF91D2BFFF52A27CFF00000000A1A1A1FFA1A1A1FFA1A1A1FFA1A1A1FFA1A1
        A1FFA1A1A1FFA1A1A1FFA1A1A1FFA1A1A1FF00000000000000000000000056A7
        80FF56A780FF56A780FF00000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000}
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxBarButton48'
        end
        item
          Visible = True
          ItemName = 'dxBarButton49'
        end
        item
          Visible = True
          ItemName = 'dxBarButton50'
        end>
    end
    object dxBarAlignNone: TdxBarButton
      Action = ActFrmAlignNone
      Category = 0
      ButtonStyle = bsChecked
      GroupIndex = 1
      Down = True
    end
    object dxBarAlignLeft: TdxBarButton
      Action = ActFrmAlignLeft
      Category = 0
      ButtonStyle = bsChecked
      GroupIndex = 1
    end
    object dxBarAlignCenter: TdxBarButton
      Action = ActFrmAlignCenter
      Category = 0
      ButtonStyle = bsChecked
      GroupIndex = 1
    end
    object dxBarAlignRight: TdxBarButton
      Action = ActFrmAlignRight
      Category = 0
      ButtonStyle = bsChecked
      GroupIndex = 1
    end
    object dxBarAlignJustify: TdxBarButton
      Action = ActFrmAlignJustify
      Category = 0
      ButtonStyle = bsChecked
      GroupIndex = 1
    end
    object dxBarButton48: TdxBarButton
      Action = ActFrmBulletsNum
      Category = 0
      ButtonStyle = bsChecked
      GroupIndex = 2
    end
    object dxBarButton49: TdxBarButton
      Action = ActFrmBulletsBullets
      Category = 0
      ButtonStyle = bsChecked
      GroupIndex = 2
    end
    object dxBarButton50: TdxBarButton
      Action = ActFrmBulletsNone
      Category = 0
      ButtonStyle = bsChecked
      GroupIndex = 2
      Down = True
    end
    object dxBarSeparator13: TdxBarSeparator
      Caption = 'New Separator'
      Category = 0
      Hint = 'New Separator'
      Visible = ivAlways
      ShowCaption = False
    end
    object dxBarButton51: TdxBarButton
      Action = ActFrmIncIndent
      Category = 0
      Glyph.Data = {
        36040000424D3604000000000000360000002800000010000000100000000100
        2000000000000004000000000000000000000000000000000000FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF0000000000FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF0000000000000000000000000000000000FF00FF000000000000000000FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF0000000000000000000000000000000000FF00FF0000000000000000000000
        0000000000000000000000000000000000000000000000000000FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF0084000000FF00FF00FF00FF00FF00FF00FF00FF0000000000000000000000
        0000000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF008400000084000000FF00FF00FF00FF00FF00FF0000000000000000000000
        0000000000000000000000000000FF00FF00FF00FF00FF00FF00840000008400
        0000840000008400000084000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF008400000084000000FF00FF00FF00FF00FF00FF0000000000000000000000
        0000000000000000000000000000000000000000000000000000FF00FF00FF00
        FF0084000000FF00FF00FF00FF00FF00FF00FF00FF0000000000000000000000
        0000000000000000000000000000000000000000000000000000FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF0000000000000000000000000000000000FF00FF0000000000000000000000
        0000000000000000000000000000000000000000000000000000FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF0000000000FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
    end
    object dxBarButton52: TdxBarButton
      Action = ActFrmDecIndent
      Category = 0
      Glyph.Data = {
        36040000424D3604000000000000360000002800000010000000100000000100
        2000000000000004000000000000000000000000000000000000FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF0000000000FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF0000000000000000000000000000000000FF00FF000000000000000000FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF0000000000000000000000000000000000FF00FF0000000000000000000000
        0000000000000000000000000000000000000000000000000000FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF0084000000FF00FF00FF00FF00FF00FF00FF00FF0000000000000000000000
        0000000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF008400
        000084000000FF00FF00FF00FF00FF00FF00FF00FF0000000000000000000000
        0000000000000000000000000000FF00FF00FF00FF00FF00FF00840000008400
        0000840000008400000084000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF008400
        000084000000FF00FF00FF00FF00FF00FF00FF00FF0000000000000000000000
        0000000000000000000000000000000000000000000000000000FF00FF00FF00
        FF0084000000FF00FF00FF00FF00FF00FF00FF00FF0000000000000000000000
        0000000000000000000000000000000000000000000000000000FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF0000000000000000000000000000000000FF00FF0000000000000000000000
        0000000000000000000000000000000000000000000000000000FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF0000000000FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
    end
    object dxBarSeparator14: TdxBarSeparator
      Caption = 'New Separator'
      Category = 0
      Hint = 'New Separator'
      Visible = ivAlways
      ShowCaption = False
    end
    object dxBarSeparator15: TdxBarSeparator
      Caption = 'New Separator'
      Category = 0
      Hint = 'New Separator'
      Visible = ivAlways
      ShowCaption = False
    end
    object dxBarSubItem12: TdxBarSubItem
      Caption = 'Fundo'
      Category = 0
      Visible = ivAlways
      ImageIndex = 42
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxBarSubItem13'
        end
        item
          Visible = True
          ItemName = 'dxBarButton56'
        end>
    end
    object dxBarSubItem13: TdxBarSubItem
      Caption = 'Imagem'
      Category = 0
      Visible = ivAlways
      ImageIndex = 10
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxBarButton54'
        end
        item
          Visible = True
          ItemName = 'dxBarButton55'
        end>
    end
    object dxBarButton54: TdxBarButton
      Action = ActFrmPicChoose
      Category = 0
    end
    object dxBarButton55: TdxBarButton
      Action = ActFrmPicClear
      Category = 0
    end
    object dxBarButton56: TdxBarButton
      Action = ActFrmColor
      Category = 0
      Glyph.Data = {
        36040000424D3604000000000000360000002800000010000000100000000100
        2000000000000004000000000000000000000000000000000000FF00FF0000FF
        FF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FF
        FF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF00FF00FF0000FF
        FF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FF
        FF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF00FF00FF0000FF
        FF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FF
        FF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF00FF00FF0000FF
        FF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FF
        FF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF000000000000000000000000000000000000000000FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF0000000000FF00FF00FFFFFF00FFFFFF00FFFFFF0000000000FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF0000000000FF00FF00FFFFFF00FF000000848484000000
        0000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF0000000000FF000000FF000000848484008484
        840000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF0000000000FF000000848484000084
        00008484840000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF0000000000FFFFFF00FFFF
        FF00008400008484840000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF0000000000FFFF
        FF00FFFFFF00008400008484840000000000FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000
        0000FFFFFF00FFFFFF0000000000FF00000000000000FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF000000000000000000FFFFFF00FF00000000000000FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00000000000000000000000000FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
    end
    object dxBarButton57: TdxBarButton
      Action = ActFrmPageProp
      Category = 0
    end
    object dxBarSubItem14: TdxBarSubItem
      Caption = 'Inserir'
      Category = 0
      Visible = ivAlways
      ImageIndex = 39
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxBarButton58'
        end
        item
          Visible = True
          ItemName = 'dxBarButton59'
        end
        item
          Visible = True
          ItemName = 'dxBarButton60'
        end
        item
          Visible = True
          ItemName = 'dxBarButton61'
        end>
    end
    object dxBarSubItem15: TdxBarSubItem
      Caption = 'Eliminar'
      Category = 0
      Visible = ivAlways
      ImageIndex = 40
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxBarButton62'
        end
        item
          Visible = True
          ItemName = 'dxBarButton63'
        end
        item
          Visible = True
          ItemName = 'dxBarButton64'
        end>
    end
    object dxBarButton58: TdxBarButton
      Action = ActTableInsTable
      Category = 0
    end
    object dxBarButton59: TdxBarButton
      Action = ActTableInsColumn
      Category = 0
    end
    object dxBarButton60: TdxBarButton
      Action = ActTableInsRow
      Category = 0
    end
    object dxBarButton61: TdxBarButton
      Action = ActTableInsCell
      Category = 0
    end
    object dxBarButton62: TdxBarButton
      Action = ActTableDelColumn
      Category = 0
    end
    object dxBarButton63: TdxBarButton
      Action = ActTableDelRow
      Category = 0
    end
    object dxBarButton64: TdxBarButton
      Action = ActTableDelCells
      Category = 0
    end
    object dxBarSeparator16: TdxBarSeparator
      Caption = 'New Separator'
      Category = 0
      Hint = 'New Separator'
      Visible = ivAlways
      ShowCaption = False
    end
    object dxBarButton65: TdxBarButton
      Action = ActTableMergeCells
      Category = 0
    end
    object dxBarButton66: TdxBarButton
      Action = ActTableSplitCell
      Category = 0
      Glyph.Data = {
        36040000424D3604000000000000360000002800000010000000100000000100
        2000000000000004000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000B14A00FF9028
        00FF912900FF912900FF902800FFB64800FF38342EFF3E3327FF3E3327FF3F33
        28FF41352AFF3F3328FF3E3327FF3E3327FF3F3328FF5E534AFFCB6200FFFFD1
        71FFFFB237FFFFC366FFFFD89BFFCA5900FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFD1C7BCFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF756A62FFC85E00FFFFF5
        D8FFFFAA35FFFFBB66FFFFD19BFFC55500FFFAFCFEFFF7F2EDFFF7F2EDFFF9F4
        F0FFCCC1B8FFF9F4F0FFF7F2EDFFF6F1ECFFFFFFFFFF776D63FFFF9D00FFFF95
        00FFFF9400FFFF9400FFFF9800FFC65800FFD0CECBFFCFC5BBFFCFC5BBFFD0C6
        BCFFD2C9BFFFD0C6BCFFCFC5BBFFCEC5BBFFD5CBC1FF7F736AFFC85E00FFFFF3
        D4FFFFA933FFFFBB66FFFFD19BFFC55500FFFFFFFFFFFCF9F7FFFCF9F7FFFEFC
        F9FFD3C9BFFFFEFCF9FFFCF9F7FFFBF8F6FFFFFFFFFF83786DFFC85E00FFFFF3
        D4FFFFA933FFFFBB66FFFFD19BFFC55500FFFFFFFFFFFCFBF9FFFCFBF9FFFEFD
        FCFFD6CDC3FFFEFDFCFFFCFBF9FFFCFAF9FFFFFFFFFF887E72FFFF9D00FFFF95
        00FFFF9400FFFF9400FFFF9800FFC65700FFDBD9D7FFD8CFC6FFD8CFC6FFD9D0
        C7FFDBD3CAFFD9D0C7FFD8CFC6FFD8CFC6FFDED5CDFF908379FFC85E00FFFFF3
        D4FFFFA933FFFFBB66FFFFD19BFFC55400FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFDDD5CBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF94887BFFC85E00FFFFF3
        D4FFFFA933FFFFBB66FFFFD19BFFC65600FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFE7E5E0FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF9A958CFFFF9D00FFFF95
        00FFFF9400FFFF9400FFFF9700FFC65E00FF881B00FF891B00FF891B00FF8A1B
        00FF8B1D00FF8A1B00FF891B00FF891B00FF8A1C00FFB04300FFC85E00FFFFF3
        D5FFFFA62DFFFFB860FFFFCC98FFFF9800FFFFAB22FFFFAA1EFFFFAA1EFFFFAC
        22FFFF9D00FFFFAC22FFFFAA1EFFFFAA1EFFFFAF24FFCB6400FFC95F00FFFFDF
        9DFFFFEFCBFFFFEFC8FFFFF1D0FFFF9300FFFFF3D6FFFFF0CDFFFFF0CDFFFFF3
        D6FFFF9300FFFFF3D6FFFFF0CDFFFFF1CEFFFFE1AEFFC96000FFCB6400FFC95F
        00FFC85D00FFC85C00FFC55A00FFFF9D00FFC55A00FFC85C00FFC85C00FFC55A
        00FFFF9D00FFC55A00FFC85C00FFC85D00FFC95F00FFCB6400FF000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000}
    end
    object dxBarSeparator17: TdxBarSeparator
      Caption = 'New Separator'
      Category = 0
      Hint = 'New Separator'
      Visible = ivAlways
      ShowCaption = False
    end
    object dxBarButton67: TdxBarButton
      Action = ActTableTabCellProp
      Category = 0
    end
    object dxBarButton53: TdxBarButton
      Action = ActNewFile
      Category = 0
    end
    object dxBarButton69: TdxBarButton
      Action = ActOpenFile
      Category = 0
    end
    object dxBarButton70: TdxBarButton
      Action = ActSaveFile
      Category = 0
    end
    object dxBarButton71: TdxBarButton
      Caption = '|'
      Category = 0
      Enabled = False
      Hint = '|'
      Visible = ivAlways
    end
    object dxBarButton72: TdxBarButton
      Action = ActPrint
      Category = 0
    end
    object dxBarButton73: TdxBarButton
      Action = ActPrintPreview
      Category = 0
    end
    object dxBarButton74: TdxBarButton
      Caption = '|'
      Category = 0
      Enabled = False
      Hint = '|'
      Visible = ivAlways
    end
    object dxBarButton75: TdxBarButton
      Action = ActCut
      Category = 0
    end
    object dxBarButton76: TdxBarButton
      Action = ActCopy
      Category = 0
    end
    object dxBarButton77: TdxBarButton
      Action = ActPaste
      Category = 0
    end
    object dxBarButton78: TdxBarButton
      Caption = '|'
      Category = 0
      Enabled = False
      Hint = '|'
      Visible = ivAlways
    end
    object dxBarButton79: TdxBarButton
      Action = ActUndo
      Category = 0
    end
    object dxBarButton80: TdxBarButton
      Action = ActRedo
      Category = 0
    end
    object ComboBoxFontName: TdxBarCombo
      Caption = 'New Item'
      Category = 0
      Hint = 'New Item'
      Visible = ivAlways
      OnChange = ComboBoxFontNameChange
      ItemIndex = -1
    end
    object dxBarButton81: TdxBarButton
      Caption = '|'
      Category = 0
      Enabled = False
      Hint = '|'
      Visible = ivAlways
    end
    object ComboBoxFontHTMLSize: TdxBarCombo
      Caption = 'New Item'
      Category = 0
      Hint = 'New Item'
      Visible = ivAlways
      OnChange = ComboBoxFontHTMLSizeChange
      Items.Strings = (
        '1  (  8 pt)'
        '2  (10 pt)'
        '3  (12 pt)'
        '4  (14 pt)'
        '5  (18 pt)'
        '6  (24 pt)'
        '7  (36 pt)')
      ItemIndex = -1
    end
    object dxBarButton82: TdxBarButton
      Caption = '|'
      Category = 0
      Enabled = False
      Hint = '|'
      Visible = ivAlways
    end
    object dxBtnToolBold: TdxBarButton
      Action = ActToolBold
      Category = 0
      ButtonStyle = bsChecked
      Glyph.Data = {
        36040000424D3604000000000000360000002800000010000000100000000100
        2000000000000004000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        000000000000000800FF000800FF000800FF000800FF000800FF000800FF0008
        00F0000000600000001000000000000000000000000000000000000000000000
        00000000000000020040000800FF000800FF000800FF00000000000200400008
        00FF000000FF0000006000000000000000000000000000000000000000000000
        00000000000000000000000800FF000800FF000800FF00000000000000000008
        00FF000000FF000000E000000000000000000000000000000000000000000000
        00000000000000000000000800FF000800FF000800FF00000000000200400008
        00FF000000FF0000006000000000000000000000000000000000000000000000
        00000000000000000000000800FF000800FF000800FF000800FF000800FF0008
        00FF000000A00000001000000000000000000000000000000000000000000000
        00000000000000000000000800FF000800FF000800FF00000000000200400008
        00FF000000FF0000006000000000000000000000000000000000000000000000
        00000000000000000000000800FF000800FF000800FF00000000000000000008
        00FF000000FF000000E000000000000000000000000000000000000000000000
        00000000000000020030000800FF000800FF000800FF00000000000200400008
        00FF000000FF0000006000000000000000000000000000000000000000000000
        000000000000000800FF000800FF000800FF000800FF000800FF000800FF0008
        00F0000000600000001000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000}
    end
    object dxBtnToolItalic: TdxBarButton
      Action = ActToolItalic
      Category = 0
      ButtonStyle = bsChecked
      Glyph.Data = {
        36040000424D3604000000000000360000002800000010000000100000000100
        2000000000000004000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        00000000000000000000000000BB000000FF000000FF000000FF000000CC0000
        0000000000000000000000000000000000000000000000000000000000000000
        000000000000000000000000000000000066000000FF000000DD000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        000000000000000000000000000000000000000000EE000000FF000000220000
        0000000000000000000000000000000000000000000000000000000000000000
        000000000000000000000000000000000000000000AA000000FF000000770000
        0000000000000000000000000000000000000000000000000000000000000000
        00000000000000000000000000000000000000000066000000FF000000BB0000
        0000000000000000000000000000000000000000000000000000000000000000
        00000000000000000000000000000000000000000022000000FF000000EE0000
        0000000000000000000000000000000000000000000000000000000000000000
        00000000000000000000000000000000000000000000000000CC000000FF0000
        0055000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000077000000FF0000
        0099000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000044000000FF0000
        00DD000000110000000000000000000000000000000000000000000000000000
        00000000000000000000000000000000000000000033000000FF000000FF0000
        00FF000000FF0000005500000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000}
    end
    object dxBtnToolUndeline: TdxBarButton
      Action = ActToolUnderline
      Category = 0
      ButtonStyle = bsChecked
      Glyph.Data = {
        36040000424D3604000000000000360000002800000010000000100000000100
        2000000000000004000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        000000000000000000FF000000FF000000FF000000FF000000FF000000FF0000
        00FF000000FF000000FF00000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000010020090909A0000000FF000000FF000000FF0909
        09A0000100200000000000000000000000000000000000000000000000000000
        000000000000000000002F2923C0000000FF0808084000000000080808400000
        00FF332E26D00000000000000000000000000000000000000000000000000000
        00000000000000000000000000FF000000FF0000000000000000000000000000
        00FF000000FF0000000000000000000000000000000000000000000000000000
        00000000000000000000000000FF000000FF0000000000000000000000000000
        00FF000000FF0000000000000000000000000000000000000000000000000000
        00000000000000000000000000FF000000FF0000000000000000000000000000
        00FF000000FF0000000000000000000000000000000000000000000000000000
        00000000000000000000000000FF000000FF0000000000000000000000000000
        00FF000000FF0000000000000000000000000000000000000000000000000000
        00000000000000000000000000FF000000FF0000000000000000000000000000
        00FF000000FF0000000000000000000000000000000000000000000000000000
        0000000000000C0B0930000000FF000000FF100E0C4000000000100E0C400000
        00FF000000FF100E0C4000000000000000000000000000000000000000000000
        000000000000000000FF000000FF000000FF000000FF00000000000000FF0000
        00FF000000FF000000FF00000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000}
    end
    object dxBarButton86: TdxBarButton
      Caption = '|'
      Category = 0
      Enabled = False
      Hint = '|'
      Visible = ivAlways
    end
    object dxBtnToolNumer: TdxBarButton
      Action = ActFrmBulletsNum
      Category = 0
      Glyph.Data = {
        36040000424D3604000000000000360000002800000010000000100000000100
        2000000000000004000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        29FF000029FF001A29C700000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        000006080943000029FF00000000202020A9717171FF787878FF7E7E7EFF8585
        85FF898989FF8F8F8FFF949494FF989898FF0000000000000000000000000000
        0000000029FF0608094300000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        25FF000027FF000029FF00000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        16FF00001BFF000020FF00000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000607
        0843000013FF0000000000000000191919A9444444FF4B4B4BFF525252FF5959
        59FF606060FF686868FF6F6F6FFF767676FF0000000000000000000000000000
        00000507084300000FFF00000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        00FF000002FF0507084300000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        00FF000000FF000000FF00000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000FF0000000000000000141414A9252525FF282828FF2C2C2CFF3131
        31FF373737FF3C3C3CFF434343FF494949FF0000000000000000000000000000
        00FF000000FF0000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000507
        0843000000FF0000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000}
    end
    object dxBtnToolMarcas: TdxBarButton
      Action = ActFrmBulletsBullets
      Category = 0
      Glyph.Data = {
        36040000424D3604000000000000360000002800000010000000100000000100
        2000000000000004000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000004935
        2B70693319FF2E160B7000000000000000000000000000000000000000000000
        000000000000000000000000000000000000000000000000000000000000A778
        61FFC57249FF693319FF0000000000000000040204FF040204FF040204FF0402
        04FF040204FF040204FF040204FF040204FF0000000000000000000000004935
        2B70A77861FF49352B7000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        000000000000000000000000000000000000000000000000000000000000553D
        31707A3B1DFF361A0D7000000000000000000000000000000000000000000000
        000000000000000000000000000000000000000000000000000000000000C28B
        70FFE48455FF7A3B1DFF0000000000000000040204FF040204FF040204FF0402
        04FF040204FF040204FF040204FF040204FF000000000000000000000000553D
        3170C28B70FF553D317000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        000000000000000000000000000000000000000000000000000000000000553D
        31707A3B1DFF361A0D7000000000000000000000000000000000000000000000
        000000000000000000000000000000000000000000000000000000000000C28B
        70FFE48455FF7A3B1DFF0000000000000000040204FF040204FF040204FF0402
        04FF040204FF040204FF040204FF040204FF000000000000000000000000553D
        3170C28B70FF553D317000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000}
    end
    object dxBtnToolDecInd: TdxBarButton
      Action = ActFrmDecIndent
      Category = 0
      Glyph.Data = {
        36040000424D3604000000000000360000002800000010000000100000000100
        2000000000000004000000000000000000000000000000000000FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF0000000000FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF0000000000000000000000000000000000FF00FF000000000000000000FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF0000000000000000000000000000000000FF00FF0000000000000000000000
        0000000000000000000000000000000000000000000000000000FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF0084000000FF00FF00FF00FF00FF00FF00FF00FF0000000000000000000000
        0000000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF008400
        000084000000FF00FF00FF00FF00FF00FF00FF00FF0000000000000000000000
        0000000000000000000000000000FF00FF00FF00FF00FF00FF00840000008400
        0000840000008400000084000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF008400
        000084000000FF00FF00FF00FF00FF00FF00FF00FF0000000000000000000000
        0000000000000000000000000000000000000000000000000000FF00FF00FF00
        FF0084000000FF00FF00FF00FF00FF00FF00FF00FF0000000000000000000000
        0000000000000000000000000000000000000000000000000000FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF0000000000000000000000000000000000FF00FF0000000000000000000000
        0000000000000000000000000000000000000000000000000000FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF0000000000FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
    end
    object dxBtnToolIncInd: TdxBarButton
      Action = ActFrmIncIndent
      Category = 0
      Glyph.Data = {
        36040000424D3604000000000000360000002800000010000000100000000100
        2000000000000004000000000000000000000000000000000000FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF0000000000FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF0000000000000000000000000000000000FF00FF000000000000000000FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF0000000000000000000000000000000000FF00FF0000000000000000000000
        0000000000000000000000000000000000000000000000000000FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF0084000000FF00FF00FF00FF00FF00FF00FF00FF0000000000000000000000
        0000000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF008400000084000000FF00FF00FF00FF00FF00FF0000000000000000000000
        0000000000000000000000000000FF00FF00FF00FF00FF00FF00840000008400
        0000840000008400000084000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF008400000084000000FF00FF00FF00FF00FF00FF0000000000000000000000
        0000000000000000000000000000000000000000000000000000FF00FF00FF00
        FF0084000000FF00FF00FF00FF00FF00FF00FF00FF0000000000000000000000
        0000000000000000000000000000000000000000000000000000FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF0000000000000000000000000000000000FF00FF0000000000000000000000
        0000000000000000000000000000000000000000000000000000FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF0000000000FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
    end
    object dxBarButton91: TdxBarButton
      Caption = '|'
      Category = 0
      Enabled = False
      Hint = '|'
      Visible = ivAlways
    end
    object dxBtnToolAlignLeft: TdxBarButton
      Action = ActFrmAlignLeft
      Category = 0
      ButtonStyle = bsChecked
      Glyph.Data = {
        36040000424D3604000000000000360000002800000010000000100000000100
        2000000000000004000000000000000000000000000000000000FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000
        0000000000000000000000000000000000000000000000000000000000000000
        000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000
        0000000000000000000000000000000000000000000000000000000000000000
        00000000000000000000000000000000000000000000FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000
        0000000000000000000000000000000000000000000000000000000000000000
        000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000
        0000000000000000000000000000000000000000000000000000000000000000
        00000000000000000000000000000000000000000000FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000
        0000000000000000000000000000000000000000000000000000000000000000
        000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000
        0000000000000000000000000000000000000000000000000000000000000000
        00000000000000000000000000000000000000000000FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
    end
    object dxBtnToolAlignCenter: TdxBarButton
      Action = ActFrmAlignCenter
      Category = 0
      ButtonStyle = bsChecked
      Glyph.Data = {
        36040000424D3604000000000000360000002800000010000000100000000100
        2000000000000004000000000000000000000000000000000000FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000
        0000000000000000000000000000000000000000000000000000000000000000
        00000000000000000000000000000000000000000000FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000
        0000000000000000000000000000000000000000000000000000000000000000
        00000000000000000000000000000000000000000000FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000
        0000000000000000000000000000000000000000000000000000000000000000
        00000000000000000000000000000000000000000000FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
    end
    object dxBtnToolAlignRight: TdxBarButton
      Action = ActFrmAlignRight
      Category = 0
      ButtonStyle = bsChecked
      Glyph.Data = {
        36040000424D3604000000000000360000002800000010000000100000000100
        2000000000000004000000000000000000000000000000000000FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00000000000000000000000000000000000000
        00000000000000000000000000000000000000000000FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000
        0000000000000000000000000000000000000000000000000000000000000000
        00000000000000000000000000000000000000000000FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00000000000000000000000000000000000000
        00000000000000000000000000000000000000000000FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000
        0000000000000000000000000000000000000000000000000000000000000000
        00000000000000000000000000000000000000000000FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00000000000000000000000000000000000000
        00000000000000000000000000000000000000000000FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000
        0000000000000000000000000000000000000000000000000000000000000000
        00000000000000000000000000000000000000000000FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
    end
    object dxBtnToolAlignJustify: TdxBarButton
      Action = ActFrmAlignJustify
      Category = 0
      ButtonStyle = bsChecked
      Glyph.Data = {
        36040000424D3604000000000000360000002800000010000000100000000100
        2000000000000004000000000000000000000000000000000000FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000
        0000000000000000000000000000000000000000000000000000000000000000
        00000000000000000000000000000000000000000000FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000
        0000000000000000000000000000000000000000000000000000000000000000
        00000000000000000000000000000000000000000000FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000
        0000000000000000000000000000000000000000000000000000000000000000
        00000000000000000000000000000000000000000000FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000
        0000000000000000000000000000000000000000000000000000000000000000
        00000000000000000000000000000000000000000000FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000
        0000000000000000000000000000000000000000000000000000000000000000
        00000000000000000000000000000000000000000000FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000
        0000000000000000000000000000000000000000000000000000000000000000
        00000000000000000000000000000000000000000000FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
    end
    object dxBarButton96: TdxBarButton
      Caption = '|'
      Category = 0
      Enabled = False
      Hint = '|'
      Visible = ivAlways
    end
    object dxBtnToolInsLine: TdxBarButton
      Action = ActInsHorizLine
      Category = 0
      Glyph.Data = {
        36040000424D3604000000000000360000002800000010000000100000000100
        2000000000000004000000000000000000000000000000000000FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00000000000000000000000000000000000000000000000000000000000000
        000000000000000000000000000000000000FF00FF00FF00FF00FF00FF00FF00
        FF00000000000000000000000000000000000000000000000000000000000000
        000000000000000000000000000000000000FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
    end
    object dxBtnToolInsLink: TdxBarButton
      Action = ActInsHyperlink
      Category = 0
      Glyph.Data = {
        36040000424D3604000000000000360000002800000010000000100000000100
        2000000000000004000000000000000000000000000000000000FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF0000000000000000000000000000000000FF00
        FF0000000000000000000000000000000000FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF0000000000C6C6C600FFFFFF00C6C6C600FFFFFF000000
        0000FFFFFF00C6C6C600FFFFFF00C6C6C60000000000FF00FF00FF00FF00FF00
        FF00FF00FF0000000000C6C6C600000000000000000000000000000000000000
        000000000000000000000000000000000000C6C6C60000000000FF00FF00FF00
        FF00FF00FF0000000000FFFFFF00000000008484840000000000C6C6C600C6C6
        C600C6C6C600000000008484840000000000FFFFFF0000000000FF00FF00FF00
        FF00FF00FF0000000000C6C6C600000000000000000000000000000000000000
        000000000000000000000000000000000000C6C6C60000000000FF00FF00FF00
        FF00000000008400000000000000C6C6C600FFFFFF00C6C6C600FFFFFF000000
        0000FFFFFF00C6C6C600FFFFFF00C6C6C60000000000FF00FF00FF00FF000000
        0000FF000000FF000000FF000000000000000000000000000000000000008400
        000000000000000000000000000000000000FF00FF00FF00FF00848484008400
        0000FF000000FF000000FF00000000840000008400000084000000840000FF00
        00008400000084848400FF00FF00FF00FF00FF00FF00FF00FF0084848400FF00
        0000FF000000FF000000FF000000008400000084000000840000008400008484
        0000FF00000000000000FF00FF00FF00FF00FF00FF00FF00FF0084848400FF00
        0000FF000000008400000084000000840000008400000084000000840000FF00
        0000FF00000000000000FF00FF00FF00FF00FF00FF00FF00FF0084848400FF00
        0000008400000084000000840000008400000084000084000000848400008400
        00000084000000000000FF00FF00FF00FF00FF00FF00FF00FF0084848400FF00
        0000C6C6C6000084000000840000840000000084000000840000FF0000000084
        00000084000000000000FF00FF00FF00FF00FF00FF00FF00FF00848484008484
        8400FF000000FFFFFF00C6C6C600FF000000FF000000FF000000FF0000000084
        00000084000084848400FF00FF00FF00FF00FF00FF00FF00FF00FF00FF008484
        8400FFFFFF00C6C6C600FFFFFF00008400000084000000840000008400000084
        000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00848484008484840084840000C6C6C6000084000000840000008400000000
        0000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00848484008484840084848400848484008484840084848400FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
    end
    object dxBtnToolInsImage: TdxBarButton
      Action = ActInsPicture
      Category = 0
    end
    object dxBarButton100: TdxBarButton
      Caption = '|'
      Category = 0
      Enabled = False
      Hint = '|'
      Visible = ivAlways
    end
    object dxBtnToolFmtBgColor: TdxBarButton
      Action = ActFrmColor
      Category = 0
      Glyph.Data = {
        36040000424D3604000000000000360000002800000010000000100000000100
        2000000000000004000000000000000000000000000000000000FF00FF0000FF
        FF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FF
        FF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF00FF00FF0000FF
        FF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FF
        FF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF00FF00FF0000FF
        FF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FF
        FF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF00FF00FF0000FF
        FF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FF
        FF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF000000000000000000000000000000000000000000FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF0000000000FF00FF00FFFFFF00FFFFFF00FFFFFF0000000000FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF0000000000FF00FF00FFFFFF00FF000000848484000000
        0000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF0000000000FF000000FF000000848484008484
        840000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF0000000000FF000000848484000084
        00008484840000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF0000000000FFFFFF00FFFF
        FF00008400008484840000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF0000000000FFFF
        FF00FFFFFF00008400008484840000000000FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000
        0000FFFFFF00FFFFFF0000000000FF00000000000000FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF000000000000000000FFFFFF00FF00000000000000FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00000000000000000000000000FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
    end
    object dxBtnToolFmtFontColor: TdxBarButton
      Action = ActFrmFont
      Category = 0
      Glyph.Data = {
        36040000424D3604000000000000360000002800000010000000100000000100
        2000000000000004000000000000000000000000000000000000FF00FF000000
        FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF000000
        FF000000FF000000FF000000FF000000FF000000FF000000FF00FF00FF000000
        FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF000000
        FF000000FF000000FF000000FF000000FF000000FF000000FF00FF00FF000000
        FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF000000
        FF000000FF000000FF000000FF000000FF000000FF000000FF00FF00FF000000
        FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF000000
        FF000000FF000000FF000000FF000000FF000000FF000000FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF008400
        0000840000008400000084000000FF00FF00FF00FF00FF00FF00840000008400
        000084000000840000008400000084000000FF00FF00FF00FF00FF00FF00FF00
        FF008484840084000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF008484
        8400840000008400000084848400FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF008400000084000000FF00FF00FF00FF00FF00FF00FF00FF008484
        84008400000084000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF008484840084000000FF00FF00FF00FF00FF00FF00FF00FF008400
        00008400000084848400FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF0084000000840000008400000084000000840000008400
        000084000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF008484840084000000FF00FF00FF00FF00840000008400
        000084848400FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF008400000084000000FF00FF00840000008400
        0000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00848484008400000084000000840000008484
        8400FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00840000008400000084000000FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00848484008400000084848400FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF0084000000FF00FF00FF00
        FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
    end
    object dxBarSubItem16: TdxBarSubItem
      Caption = 'Style'
      Category = 0
      Visible = ivAlways
      ImageIndex = 16
      ItemLinks = <>
    end
    object dxBarButton68: TdxBarButton
      Action = ActTableShowInvGridLines
      Category = 0
      ButtonStyle = bsChecked
      ImageIndex = 43
    end
    object dxBarButton1: TdxBarButton
      Action = ActInsCGFastScript
      Category = 0
    end
    object dxSubVariables: TdxBarSubItem
      Caption = 'Vari'#225'veis'
      Category = 0
      Enabled = False
      Visible = ivAlways
      Glyph.Data = {
        36040000424D3604000000000000360000002800000010000000100000000100
        2000000000000004000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        00000000000000000000303030403B634F9F2D5E2DC52D5E2DC52D5E2DC52D5E
        2DC53B634F9F3030304000000000000000000000000000000000000000000000
        000000000000303030402D5E2DC55F9F7FFFC0D8C0FFC0D8C0FFC0D8C0FFC0D8
        C0FF5F9F7FFF2D5E2DC530303040000000000000000000000000000000000000
        0000303030402D5E2DC59DBD9DFFFFFFFFFFFFFFFFFF9BAB9BFFA8B6A8FFFFFF
        FFFFFFFFFFFF9DBD9DFF2D5E2DC5303030400000000000000000000000000000
        00003B634F9F5F9F7FFFFFFFFFFFFFFFFFFFC1CBC1FF385838FF385838FFE6EA
        E6FFFFFFFFFFFFFFFFFF5F9F7FFF3B634F9F0000000000000000000000000000
        00002D5E2DC5C0D8C0FFFFFFFFFFFFFFFFFF768C76FF385838FF385838FF8FA1
        8FFFFFFFFFFFFFFFFFFFC0D8C0FF2D5E2DC50000000000000000000000000000
        00002D5E2DC5C0D8C0FFFFFFFFFFE6EAE6FF385838FF768C76FF506C50FF4462
        44FFFFFFFFFFFFFFFFFFC0D8C0FF2D5E2DC50000000000000000000000000000
        00002D5E2DC5C0D8C0FFFFFFFFFF8FA18FFF385838FFB4C0B4FF8FA18FFF3858
        38FFB4C0B4FFFFFFFFFFC0D8C0FF2D5E2DC50000000000000000000000000000
        00002D5E2DC5C0D8C0FFFFFFFFFF446244FF446244FFFFFFFFFFE6EAE6FF3858
        38FF698169FFFFFFFFFFC0D8C0FF2D5E2DC50000000000000000000000000000
        00003B634F9F5F9F7FFFE6EAE6FF9BAB9BFFB4C0B4FFFFFFFFFFFFFFFFFFA8B6
        A8FF9BAB9BFFFFFFFFFF5F9F7FFF3B634F9F0000000000000000000000000000
        0000303030402D5E2DC59DBD9DFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFF9DBD9DFF2D5E2DC5303030400000000000000000000000000000
        000000000000303030402D5E2DC55F9F7FFFC0D8C0FFC0D8C0FFC0D8C0FFC0D8
        C0FF5F9F7FFF2D5E2DC530303040000000000000000000000000000000000000
        00000000000000000000303030403B634F9F2D5E2DC52D5E2DC52D5E2DC52D5E
        2DC53B634F9F3030304000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000}
      ItemLinks = <>
    end
    object dxBarUpdCGFastScript: TdxBarButton
      Action = ActUpdCGFastScript
      Category = 0
    end
  end
  object ActionList: TActionList
    Left = 340
    Top = 216
    object ActNewFile: TAction
      Category = 'File'
      Caption = 'Novo'
      ImageIndex = 0
      OnExecute = ActNewFileExecute
      OnUpdate = ActNewFileUpdate
    end
    object ActOpenFile: TAction
      Category = 'File'
      Caption = 'Abrir...'
      ImageIndex = 1
      OnExecute = ActOpenFileExecute
      OnUpdate = ActOpenFileUpdate
    end
    object ActSaveFile: TAction
      Category = 'File'
      Caption = 'Guardar'
      ImageIndex = 2
      OnExecute = ActSaveFileExecute
      OnUpdate = ActSaveFileUpdate
    end
    object ActSaveAsFile: TAction
      Category = 'File'
      Caption = 'Guardar como...'
      ImageIndex = 2
      OnExecute = ActSaveAsFileExecute
      OnUpdate = ActSaveAsFileUpdate
    end
    object ActPageSetup: TAction
      Category = 'File'
      Caption = 'Configurar P'#225'gina'
      ImageIndex = 11
      OnExecute = ActPageSetupExecute
      OnUpdate = ActPageSetupUpdate
    end
    object ActPrintPreview: TAction
      Category = 'File'
      Caption = 'Pr'#233'-visualizar'
      ImageIndex = 4
      OnExecute = ActPrintPreviewExecute
      OnUpdate = ActPrintPreviewUpdate
    end
    object ActPrint: TAction
      Category = 'File'
      Caption = 'Imprimir'
      ImageIndex = 3
      OnExecute = ActPrintExecute
      OnUpdate = ActPrintUpdate
    end
    object ActExit: TAction
      Category = 'File'
      Caption = 'Sair'
      ImageIndex = 12
    end
    object ActUndo: TAction
      Category = 'Edit'
      Caption = 'Anular'
      ImageIndex = 9
      OnExecute = ActUndoExecute
      OnUpdate = ActUndoUpdate
    end
    object ActRedo: TAction
      Category = 'Edit'
      Caption = 'Repetir'
      ImageIndex = 8
      OnExecute = ActRedoExecute
      OnUpdate = ActRedoUpdate
    end
    object ActCut: TAction
      Category = 'Edit'
      Caption = 'Cortar'
      ImageIndex = 5
      OnExecute = ActCutExecute
      OnUpdate = ActCutUpdate
    end
    object ActCopy: TAction
      Category = 'Edit'
      Caption = 'Copiar'
      ImageIndex = 7
      OnExecute = ActCopyExecute
      OnUpdate = ActCopyUpdate
    end
    object ActPaste: TAction
      Category = 'Edit'
      Caption = 'Colar'
      ImageIndex = 6
      OnExecute = ActPasteExecute
      OnUpdate = ActPasteUpdate
    end
    object ActClear: TAction
      Category = 'Edit'
      Caption = 'Limpar'
      ImageIndex = 26
      OnExecute = ActClearExecute
      OnUpdate = ActClearUpdate
    end
    object ActSelectAll: TAction
      Category = 'Edit'
      Caption = 'Selecionar Tudo'
      ImageIndex = 27
      OnExecute = ActSelectAllExecute
      OnUpdate = ActSelectAllUpdate
    end
    object ActFind: TAction
      Category = 'Edit'
      Caption = 'Procurar'
      ImageIndex = 13
      OnExecute = ActFindExecute
      OnUpdate = ActFindUpdate
    end
    object ActTxtSizeLargest: TAction
      Category = 'View'
      Caption = 'Maior'
      OnExecute = ActTxtSizeLargestExecute
      OnUpdate = ActTxtSizeLargestUpdate
    end
    object ActTxtSizeLarger: TAction
      Category = 'View'
      Caption = 'Grande'
      OnExecute = ActTxtSizeLargerExecute
      OnUpdate = ActTxtSizeLargerUpdate
    end
    object ActTxtSizeMedium: TAction
      Category = 'View'
      Caption = 'Normal'
      OnExecute = ActTxtSizeMediumExecute
      OnUpdate = ActTxtSizeMediumUpdate
    end
    object ActTxtSizeSmaller: TAction
      Category = 'View'
      Caption = 'Pequeno'
      OnExecute = ActTxtSizeSmallerExecute
      OnUpdate = ActTxtSizeSmallerUpdate
    end
    object ActTxtSizeSmallest: TAction
      Category = 'View'
      Caption = 'Menor'
      OnExecute = ActTxtSizeSmallestExecute
      OnUpdate = ActTxtSizeSmallestUpdate
    end
    object ActDetails: TAction
      Category = 'View'
      Caption = 'Detalhes'
      ImageIndex = 15
      OnExecute = ActDetailsExecute
      OnUpdate = ActDetailsUpdate
    end
    object ActSource: TAction
      Category = 'View'
      Caption = 'C'#243'digo HTML'
      ImageIndex = 14
      ShortCut = 49235
      OnExecute = ActSourceExecute
    end
    object ActInsPicture: TAction
      Category = 'Insert'
      Caption = 'Imagem...'
      ImageIndex = 10
      OnExecute = ActInsPictureExecute
      OnUpdate = ActInsPictureUpdate
    end
    object ActInsHorizLine: TAction
      Category = 'Insert'
      Caption = 'Linha'
      OnExecute = ActInsHorizLineExecute
      OnUpdate = ActInsHorizLineUpdate
    end
    object ActInsHyperlink: TAction
      Category = 'Insert'
      Caption = 'Link'
      ImageIndex = 22
      OnExecute = ActInsHyperlinkExecute
      OnUpdate = ActInsHyperlinkUpdate
    end
    object ActInsHTML: TAction
      Category = 'Insert'
      Caption = 'HTML'
      ImageIndex = 19
      OnExecute = ActInsHTMLExecute
      OnUpdate = ActInsHTMLUpdate
    end
    object ActInsComment: TAction
      Category = 'Insert'
      Caption = 'Coment'#225'rio'
      ImageIndex = 23
      OnExecute = ActInsCommentExecute
      OnUpdate = ActInsCommentUpdate
    end
    object ActInsTextBox: TAction
      Category = 'Insert'
      Caption = 'Text Box'
      ImageIndex = 17
      OnExecute = ActInsTextBoxExecute
    end
    object ActInsTextArea: TAction
      Category = 'Insert'
      Caption = 'Text Area'
      OnExecute = ActInsTextAreaExecute
    end
    object ActInsCheckBox: TAction
      Category = 'Insert'
      Caption = 'Check Box'
      OnExecute = ActInsCheckBoxExecute
    end
    object ActInsRadiobtn: TAction
      Category = 'Insert'
      Caption = 'Radio Bot'#227'o'
      OnExecute = ActInsRadiobtnExecute
    end
    object ActInsDropdownBox: TAction
      Category = 'Insert'
      Caption = 'Combo'
      ImageIndex = 18
      OnExecute = ActInsDropdownBoxExecute
    end
    object ActInsListBox: TAction
      Category = 'Insert'
      Caption = 'Listagem'
      OnExecute = ActInsListBoxExecute
    end
    object ActInsBtn: TAction
      Category = 'Insert'
      Caption = 'Bot'#227'o'
      OnExecute = ActInsBtnExecute
    end
    object ActInsIFrame: TAction
      Category = 'Insert'
      Caption = 'IFrame'
      OnExecute = ActInsIFrameExecute
    end
    object ActInsMarquee: TAction
      Category = 'Insert'
      Caption = 'Marquee'
      OnExecute = ActInsMarqueeExecute
    end
    object ActInsObject: TAction
      Category = 'Insert'
      Caption = 'Objecto...'
      ImageIndex = 20
      OnExecute = ActInsObjectExecute
    end
    object ActInsLineBreak: TAction
      Category = 'Insert'
      Caption = 'Quebra de Linha'
      OnExecute = ActInsLineBreakExecute
      OnUpdate = ActInsLineBreakUpdate
    end
    object ActInsNOBreakSpace: TAction
      Category = 'Insert'
      Caption = 'Espa'#231'o (&nbsp;)'
      OnExecute = ActInsNOBreakSpaceExecute
      OnUpdate = ActInsNOBreakSpaceUpdate
    end
    object ActFrmStyle: TAction
      Category = 'Format'
      Caption = 'Estilo'
    end
    object ActFrmFont: TAction
      Category = 'Format'
      Caption = 'Fonte'
      ImageIndex = 16
      OnExecute = ActFrmFontExecute
      OnUpdate = ActFrmFontUpdate
    end
    object ActFrmAlignNone: TAction
      Category = 'Format'
      Caption = 'Sem Alinhamento'
      OnExecute = ActFrmAlignNoneExecute
    end
    object ActFrmBulletsNum: TAction
      Category = 'Format'
      Caption = 'Numera'#231#227'o'
      OnExecute = ActFrmBulletsNumExecute
    end
    object ActFrmIncIndent: TAction
      Category = 'Format'
      Caption = 'Aumentar avan'#231'o'
      OnExecute = ActFrmIncIndentExecute
      OnUpdate = ActFrmIncIndentUpdate
    end
    object ActFrmDecIndent: TAction
      Category = 'Format'
      Caption = 'Diminuir avan'#231'o'
      OnExecute = ActFrmDecIndentExecute
      OnUpdate = ActFrmDecIndentUpdate
    end
    object ActFrmToggleAbsPos: TAction
      Category = 'Format'
      Caption = 'ActFrmToggleAbsPos'
      OnExecute = ActFrmToggleAbsPosExecute
    end
    object ActFrmPicChoose: TAction
      Category = 'Format'
      Caption = 'Escolher..'
      ImageIndex = 10
      OnExecute = ActFrmPicChooseExecute
    end
    object ActFrmPicClear: TAction
      Category = 'Format'
      Caption = 'Limpar'
      ImageIndex = 26
      OnExecute = ActFrmPicClearExecute
      OnUpdate = ActFrmPicClearUpdate
    end
    object ActFrmColor: TAction
      Category = 'Format'
      Caption = 'Cor'
      OnExecute = ActFrmColorExecute
      OnUpdate = ActFrmColorUpdate
    end
    object ActFrmPageProp: TAction
      Category = 'Format'
      Caption = 'Propriedades da P'#225'gina'
      ImageIndex = 25
      OnExecute = ActFrmPagePropExecute
    end
    object ActTableInsTable: TAction
      Category = 'Table'
      Caption = 'Tabela...'
      ImageIndex = 28
      OnExecute = ActTableInsTableExecute
      OnUpdate = ActTableInsTableUpdate
    end
    object ActTableInsColumn: TAction
      Category = 'Table'
      Caption = 'Coluna'
      ImageIndex = 29
      OnExecute = ActTableInsColumnExecute
    end
    object ActTableInsRow: TAction
      Category = 'Table'
      Caption = 'Linha'
      ImageIndex = 30
      OnExecute = ActTableInsRowExecute
    end
    object ActTableInsCell: TAction
      Category = 'Table'
      Caption = 'C'#233'lula'
      ImageIndex = 35
      OnExecute = ActTableInsCellExecute
    end
    object ActTableDelColumn: TAction
      Category = 'Table'
      Caption = 'Coluna'
      ImageIndex = 31
      OnExecute = ActTableDelColumnExecute
    end
    object ActTableDelRow: TAction
      Category = 'Table'
      Caption = 'Linha'
      ImageIndex = 32
      OnExecute = ActTableDelRowExecute
    end
    object ActTableDelCells: TAction
      Category = 'Table'
      Caption = 'C'#233'lula(s)'
      ImageIndex = 33
      OnExecute = ActTableDelCellsExecute
    end
    object ActTableMergeCells: TAction
      Category = 'Table'
      Caption = 'Unir C'#233'lulas'
      ImageIndex = 34
      OnExecute = ActTableMergeCellsExecute
    end
    object ActTableSplitCell: TAction
      Category = 'Table'
      Caption = 'Dividir C'#233'lulas'
      OnExecute = ActTableSplitCellExecute
    end
    object ActTableTabCellProp: TAction
      Category = 'Table'
      Caption = 'Propriedades'
      ImageIndex = 36
      OnExecute = ActTableTabCellPropExecute
    end
    object ActTableShowInvGridLines: TAction
      Category = 'Table'
      Caption = 'Mostrar Linhas'
      OnExecute = ActTableShowInvGridLinesExecute
    end
    object ActFrmAlignLeft: TAction
      Category = 'Format'
      Caption = #192' Esquerda'
      OnExecute = ActFrmAlignLeftExecute
    end
    object ActFrmAlignCenter: TAction
      Category = 'Format'
      Caption = 'Centrado'
      OnExecute = ActFrmAlignCenterExecute
    end
    object ActFrmAlignRight: TAction
      Category = 'Format'
      Caption = #192' Direita'
      OnExecute = ActFrmAlignRightExecute
    end
    object ActFrmAlignJustify: TAction
      Category = 'Format'
      Caption = 'Justificado'
      OnExecute = ActFrmAlignJustifyExecute
    end
    object ActFrmBulletsBullets: TAction
      Category = 'Format'
      Caption = 'Marcas'
      OnExecute = ActFrmBulletsBulletsExecute
    end
    object ActFrmBulletsNone: TAction
      Category = 'Format'
      Caption = 'Desactivar'
      OnExecute = ActFrmBulletsNoneExecute
    end
    object ActToolBold: TAction
      Caption = 'ActToolBold'
      OnExecute = ActToolBoldExecute
    end
    object ActToolItalic: TAction
      Caption = 'ActToolItalic'
      OnExecute = ActToolItalicExecute
    end
    object ActToolUnderline: TAction
      Caption = 'ActToolUnderline'
      OnExecute = ActToolUnderlineExecute
    end
    object ActInsCGFastScript: TAction
      Category = 'Insert'
      Caption = 'CG FastScript'
      ImageIndex = 37
      ShortCut = 113
      Visible = False
    end
    object ActUpdCGFastScript: TAction
      Category = 'Edit'
      Caption = 'CG FastScript'
      ImageIndex = 37
    end
  end
  object TdxBarSeparator
    Category = -1
    Visible = ivAlways
  end
  object TdxBarSeparator
    Category = -1
    Visible = ivAlways
  end
  object OpenDialogBackground: TOpenDialog
    Filter = '*.jpg;*.png;*.gif|*.jpg;*.png;*.gif'
    Left = 448
    Top = 164
  end
  object ColorDialog: TColorDialog
    Left = 452
    Top = 120
  end
end
