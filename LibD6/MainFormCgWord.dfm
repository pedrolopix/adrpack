object FrmCGEditor: TFrmCGEditor
  Left = 126
  Top = 90
  Width = 806
  Height = 575
  Caption = 'FrmCGEditor'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  ShowHint = True
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  inline Texto: TEditorFramTxt
    Left = 0
    Top = 101
    Width = 798
    Height = 422
    Align = alClient
    TabOrder = 4
    inherited WPTPGeral: TWPToolPanel
      Width = 798
      Height = 422
      inherited WPTX: TWPRichText
        Width = 778
        Height = 379
        WPStyleCollection = WPStyleCollection1
        OnCharacterAttrChange = TextoWPTXCharacterAttrChange
        WPUndoStack = WPUndoStack1
        ActionList = ActionList
        EditOptions = [wpTableResizing, wpTableOneCellResizing, wpTableColumnResizing, wpObjectMoving, wpObjectResizingWidth, wpObjectResizingHeight, wpObjectResizingKeepRatio, wpObjectSelecting, wpObjectDeletion, wpSpreadsheetCursorMovement, wpAutoInsertRow, wpActivateUndo, wpActivateUndoHotkey, wpActivateRedo, wpActivateRedoHotkey, wpMoveCPOnPageUpDown, wpMDIDragAndDrop, wpUseHyphenation, wpStreamUndoOperation]
        OnTextObjectMouseUp = TextoWPTXTextObjectMouseUp
        OnMouseUp = TextoWPTXMouseUp
      end
      inherited TabSet: TTabSet
        Top = 401
        Width = 798
      end
      inherited WPRuler1: TWPRuler
        Width = 798
      end
      inherited WPVertRuler1: TWPVertRuler
        Height = 379
      end
    end
    inherited ActionListTexto: TActionList
      Images = ImageList
      Left = 648
      Top = 88
    end
  end
  object BarManager: TdxBarManager
    AllowCallFromAnotherForm = True
    AllowReset = False
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    Bars = <
      item
        AllowClose = False
        AllowCustomizing = False
        AllowQuickCustomizing = False
        Caption = 'Barra de menu'
        DockedDockingStyle = dsTop
        DockedLeft = 0
        DockedTop = 0
        DockingStyle = dsTop
        FloatLeft = 0
        FloatTop = 0
        FloatClientWidth = 54
        FloatClientHeight = 133
        IsMainMenu = True
        ItemLinks = <
          item
            Item = MNFicheiro
            Visible = True
          end
          item
            Item = MNEditar
            Visible = True
          end
          item
            Item = MNVer
            Visible = True
          end
          item
            Item = MNInserir
            Visible = True
          end
          item
            Item = MNFormatar
            Visible = True
          end
          item
            Item = dxBarSubItem4
            Visible = True
          end
          item
            Item = MNAjuda
            Visible = True
          end>
        MultiLine = True
        Name = 'TBMainMenu'
        OneOnRow = True
        Row = 0
        UseOwnFont = False
        Visible = True
        WholeRow = True
      end
      item
        AllowCustomizing = False
        AllowQuickCustomizing = False
        AllowReset = False
        Caption = 'Padr'#227'o'
        DockedDockingStyle = dsTop
        DockedLeft = 0
        DockedTop = 23
        DockingStyle = dsTop
        FloatLeft = 276
        FloatTop = 216
        FloatClientWidth = 100
        FloatClientHeight = 42
        ItemLinks = <
          item
            Item = Novo1
            Visible = True
          end
          item
            Item = FicheiroAbrir2
            Visible = True
          end
          item
            Item = FicheiroGuardar2
            Visible = True
          end
          item
            BeginGroup = True
            Item = FicheiroImprimir1
            Visible = True
          end
          item
            Item = dxBarButton46
            Visible = True
          end
          item
            Item = ConfigImpressora1
            Visible = True
          end
          item
            BeginGroup = True
            Item = Cortar1
            Visible = True
          end
          item
            Item = Copiar1
            Visible = True
          end
          item
            Item = Colar1
            Visible = True
          end
          item
            Item = Apagar1
            Visible = True
          end
          item
            Item = SeleccionarTodos1
            Visible = True
          end
          item
            BeginGroup = True
            Item = Voltar1
            Visible = True
          end
          item
            BeginGroup = True
            Item = TBIZoom
            Visible = True
          end>
        Name = 'TBPadrao'
        OneOnRow = False
        Row = 1
        UseOwnFont = False
        Visible = True
        WholeRow = False
      end
      item
        AllowCustomizing = False
        AllowQuickCustomizing = False
        Caption = 'Tabelas'
        DockedDockingStyle = dsTop
        DockedLeft = 0
        DockedTop = 75
        DockingStyle = dsTop
        FloatLeft = 276
        FloatTop = 216
        FloatClientWidth = 23
        FloatClientHeight = 22
        ItemLinks = <
          item
            Item = dxBarButton10
            Visible = True
          end
          item
            BeginGroup = True
            Item = dxBarButton13
            Visible = True
          end
          item
            Item = dxBarButton14
            Visible = True
          end
          item
            BeginGroup = True
            Item = dxBarButton11
            Visible = True
          end
          item
            Item = dxBarButton12
            Visible = True
          end
          item
            BeginGroup = True
            Item = dxBarButton9
            Visible = True
          end
          item
            Item = dxBarButton15
            Visible = True
          end
          item
            BeginGroup = True
            Item = dxBarButton1
            Visible = True
          end
          item
            Item = dxBarButton4
            Visible = True
          end
          item
            Item = dxBarButton6
            Visible = True
          end
          item
            Item = dxBarButton2
            Visible = True
          end
          item
            Item = dxBarButton3
            Visible = True
          end
          item
            Item = dxBarButton7
            Visible = True
          end
          item
            Item = dxBarButton8
            Visible = True
          end
          item
            Item = dxBarButton5
            Visible = True
          end>
        Name = 'TBTabelas'
        OneOnRow = True
        Row = 3
        UseOwnFont = False
        Visible = True
        WholeRow = False
      end
      item
        AllowCustomizing = False
        AllowQuickCustomizing = False
        Caption = 'Texto'
        DockedDockingStyle = dsTop
        DockedLeft = 0
        DockedTop = 49
        DockingStyle = dsTop
        FloatLeft = 276
        FloatTop = 216
        FloatClientWidth = 23
        FloatClientHeight = 22
        ItemLinks = <
          item
            Item = TXFontNameCombo
            Visible = True
          end
          item
            Item = TXFontSizeCombo
            Visible = True
          end
          item
            BeginGroup = True
            Item = dxBarButton20
            Visible = True
          end
          item
            Item = dxBarButton18
            Visible = True
          end
          item
            Item = dxBarButton19
            Visible = True
          end
          item
            Item = dxBarButton25
            Visible = True
          end
          item
            Item = dxBarButton22
            Visible = True
          end
          item
            BeginGroup = True
            Item = dxBarButton23
            Visible = True
          end
          item
            Item = dxBarButton24
            Visible = True
          end
          item
            BeginGroup = True
            Item = dxBarButton33
            Visible = True
          end
          item
            Item = dxBarButton29
            Visible = True
          end
          item
            Item = dxBarButton35
            Visible = True
          end
          item
            Item = dxBarButton32
            Visible = True
          end
          item
            Item = dxBarButton44
            Visible = True
          end
          item
            BeginGroup = True
            Item = dxBarButton34
            Visible = True
          end
          item
            Item = dxBarButton28
            Visible = True
          end
          item
            Item = dxBarButton31
            Visible = True
          end
          item
            Item = dxBarButton30
            Visible = True
          end
          item
            Item = TXFontColorCombo
            Visible = True
          end>
        Name = 'TBTexto'
        OneOnRow = True
        Row = 2
        UseOwnFont = False
        Visible = True
        WholeRow = False
      end
      item
        AllowCustomizing = False
        AllowQuickCustomizing = False
        Caption = 'Campos'
        DockedDockingStyle = dsTop
        DockedLeft = 410
        DockedTop = 23
        DockingStyle = dsTop
        FloatLeft = 276
        FloatTop = 213
        FloatClientWidth = 23
        FloatClientHeight = 22
        ItemLinks = <
          item
            Item = InserirCampo1
            Visible = True
          end
          item
            Item = verCampos
            Visible = True
          end
          item
            Item = SinalizarCampos
            Visible = True
          end>
        Name = 'Campos'
        OneOnRow = False
        Row = 1
        UseOwnFont = False
        Visible = True
        WholeRow = False
      end
      item
        AllowClose = False
        AllowCustomizing = False
        AllowQuickCustomizing = False
        BorderStyle = bbsNone
        Caption = 'Barra de Estado'
        DockedDockingStyle = dsBottom
        DockedLeft = 0
        DockedTop = 0
        DockingStyle = dsBottom
        FloatLeft = 276
        FloatTop = 213
        FloatClientWidth = 23
        FloatClientHeight = 22
        ItemLinks = <
          item
            Item = LblHint
            Visible = True
          end>
        Name = 'StatusBar'
        OneOnRow = True
        Row = 0
        UseOwnFont = False
        UseRecentItems = False
        Visible = True
        WholeRow = True
      end
      item
        AllowCustomizing = False
        AllowQuickCustomizing = False
        Caption = 'Bot'#245'es Utilizador'
        DockedDockingStyle = dsTop
        DockedLeft = 379
        DockedTop = 75
        DockingStyle = dsTop
        FloatLeft = 276
        FloatTop = 213
        FloatClientWidth = 23
        FloatClientHeight = 22
        ItemLinks = <
          item
            Item = BtUtilizador1
            Visible = True
          end
          item
            Item = BtUtilizador2
            Visible = True
          end
          item
            Item = BtUtilizador3
            Visible = True
          end>
        Name = 'Bot'#245'es Utilizador'
        OneOnRow = False
        Row = 3
        UseOwnFont = False
        Visible = False
        WholeRow = False
      end>
    CanCustomize = False
    Categories.Strings = (
      'Barra de Status'
      'Menus'
      'Ficheiro'
      'Editar'
      'Ajuda'
      'Ver'
      'Inserir'
      'Campos'
      'Formatar'
      'Barras de Ferramentas'
      'Tabelas'
      'Texto'
      'Imagens'
      'Moldagem'
      'Ver Campos'
      'Bot'#245'es de Utilizador')
    Categories.ItemsVisibles = (
      2
      2
      2
      2
      2
      2
      2
      2
      2
      2
      2
      2
      2
      2
      2
      2)
    Categories.Visibles = (
      True
      True
      True
      True
      True
      True
      True
      True
      True
      True
      True
      True
      True
      True
      True
      True)
    FlatCloseButton = True
    ImageListBkColor = clGray
    Images = ImageList
    PopupMenuLinks = <>
    ShowShortCutInHint = True
    StoreInRegistry = True
    UseFullReset = True
    UseSystemFont = True
    WaitForDockingTime = 26
    Left = 581
    Top = 193
    DockControlHeights = (
      0
      0
      101
      18)
    object MNFicheiro: TdxBarSubItem
      Caption = 'Ficheiro'
      Category = 1
      Visible = ivAlways
      ItemLinks = <
        item
          Item = Novo1
          Visible = True
        end
        item
          Item = FicheiroAbrir2
          Visible = True
        end
        item
          Item = FicheiroGuardar2
          Visible = True
        end
        item
          BeginGroup = True
          Item = dxBarButton48
          Visible = True
        end
        item
          Item = dxBarButton47
          Visible = True
        end
        item
          Item = dxBarButton51
          Visible = True
        end
        item
          BeginGroup = True
          Item = ConfigurarPagina1
          Visible = True
        end
        item
          Item = ConfigImpressora1
          Visible = True
        end
        item
          Item = dxBarButton46
          Visible = True
        end
        item
          Item = FicheiroImprimir1
          Visible = True
        end
        item
          BeginGroup = True
          Item = Sair1
          Visible = True
        end>
    end
    object Novo1: TdxBarButton
      Action = ActionNovo
      Category = 2
    end
    object FicheiroAbrir2: TdxBarButton
      Action = ActionOpen
      Category = 2
    end
    object FicheiroGuardar2: TdxBarButton
      Action = ActionSave
      Category = 2
    end
    object MNEditar: TdxBarSubItem
      Caption = 'Editar'
      Category = 1
      Visible = ivAlways
      ItemLinks = <
        item
          Item = Voltar1
          Visible = True
        end
        item
          BeginGroup = True
          Item = Cortar1
          Visible = True
        end
        item
          Item = Copiar1
          Visible = True
        end
        item
          Item = Colar1
          Visible = True
        end
        item
          BeginGroup = True
          Item = Apagar1
          Visible = True
        end
        item
          Item = SeleccionarTodos1
          Visible = True
        end
        item
          BeginGroup = True
          Item = dxBarButton49
          Visible = True
        end
        item
          Item = dxBarButton50
          Visible = True
        end>
    end
    object InserirCampo1: TdxBarButton
      Action = ActionCampoInserir
      Category = 7
    end
    object ApagarCampo1: TdxBarButton
      Caption = 'Apagar Campo'
      Category = 7
      Hint = 'Apagar Campo'
      Visible = ivAlways
    end
    object Sobre1: TdxBarButton
      Caption = 'Sobre'
      Category = 4
      Hint = 'Sobre'
      Visible = ivAlways
      ImageIndex = 66
      OnClick = Sobre1Click
    end
    object ConfigImpressora1: TdxBarButton
      Action = WPAPrinterSetup1
      Category = 2
    end
    object FicheiroImprimir1: TdxBarButton
      Action = WPAPrint1
      Category = 2
    end
    object MNVer: TdxBarSubItem
      Caption = 'Ver'
      Category = 1
      Visible = ivAlways
      ItemLinks = <
        item
          Item = WordWrap1
          Visible = True
        end
        item
          Item = MVEsquemadeImpressao
          Visible = True
        end
        item
          Item = dxBarButton40
          Visible = True
        end
        item
          Item = MVEsquemadeImpressaoSemCR
          Visible = True
        end
        item
          Item = MVNormal
          Visible = True
        end
        item
          Item = MVNormalcomSeparacaodePaginas
          Visible = True
        end
        item
          BeginGroup = True
          Item = TBIZoom
          Visible = True
        end
        item
          BeginGroup = True
          Item = dxBarButton44
          Visible = True
        end
        item
          Item = Visualizar1
          Visible = True
        end
        item
          Item = Ferramentas1
          Visible = True
        end>
    end
    object MNInserir: TdxBarSubItem
      Caption = 'Inserir'
      Category = 1
      Visible = ivAlways
      ItemLinks = <
        item
          Item = Simbolo1
          Visible = True
        end
        item
          Item = CriarObjectodoFicheiro1
          Visible = True
        end
        item
          Item = ImagemdeFundo1
          Visible = True
        end
        item
          Item = ImagemdoDisco1
          Visible = True
        end
        item
          Item = InserirNumeros
          Visible = True
        end>
    end
    object MNFormatar: TdxBarSubItem
      Caption = 'Formatar'
      Category = 1
      Visible = ivAlways
      ItemLinks = <
        item
          Item = Fonte1
          Visible = True
        end
        item
          Item = Paragrafo1
          Visible = True
        end
        item
          Item = LimiteseSombreado1
          Visible = True
        end
        item
          Item = Tabulacoes1
          Visible = True
        end
        item
          Item = MarcaseNumeracao1
          Visible = True
        end
        item
          Item = Estilos1
          Visible = True
        end
        item
          Item = dxBarSubItem2
          Visible = True
        end>
    end
    object Voltar1: TdxBarButton
      Action = WPAUndo1
      Category = 3
    end
    object Cortar1: TdxBarButton
      Action = WPACut1
      Category = 3
    end
    object Copiar1: TdxBarButton
      Action = WPACopy1
      Category = 3
    end
    object Colar1: TdxBarButton
      Action = WPAPaste1
      Category = 3
    end
    object Apagar1: TdxBarButton
      Action = WPAHideSelection1
      Category = 3
    end
    object SeleccionarTodos1: TdxBarButton
      Action = WPASellAll1
      Category = 3
    end
    object WordWrap1: TdxBarButton
      Action = Texto.ActionWordWrap
      Category = 5
      ButtonStyle = bsChecked
    end
    object Ferramentas1: TdxBarSubItem
      Caption = 'Barras de Ferramentas'
      Category = 5
      Hint = 'Ferramentas'
      Visible = ivAlways
      ItemLinks = <
        item
          Item = Padrao1
          Visible = True
        end
        item
          Item = Texto1
          Visible = True
        end
        item
          Item = Tabelas1
          Visible = True
        end
        item
          Item = dxBarButton45
          Visible = True
        end>
    end
    object MododeVisualizacao1: TdxBarSubItem
      Caption = 'Modos de Visualiza'#231#227'o'
      Category = 5
      Hint = 'Modos de Visualiza'#231#227'o'
      Visible = ivAlways
      ItemLinks = <>
    end
    object MododeResolucao1: TdxBarSubItem
      Caption = 'Modo de Resolu'#231#227'o'
      Category = 5
      Hint = 'Modo de Resolu'#231#227'o'
      Visible = ivAlways
      ItemLinks = <>
    end
    object Visualizar1: TdxBarSubItem
      Caption = 'Visualizar'
      Category = 5
      Hint = 'Visualizar'
      Visible = ivAlways
      ItemLinks = <
        item
          Item = VTextoCorpo1
          Visible = True
        end
        item
          Item = VTextoCabecalho1
          Visible = True
        end
        item
          Item = VTextoRodape1
          Visible = True
        end>
    end
    object Campos1: TdxBarButton
      Caption = 'Campos'
      Category = 6
      Hint = 'Campos'
      Visible = ivAlways
    end
    object Simbolo1: TdxBarButton
      Caption = 'S'#237'mbolo...'
      Category = 6
      Hint = 'S'#237'mbolo...'
      Visible = ivAlways
      OnClick = Simbolo1Click
    end
    object CriarObjectodoFicheiro1: TdxBarButton
      Caption = 'Criar Objecto do Ficheiro...'
      Category = 6
      Hint = 'Criar Objecto do Ficheiro...'
      Visible = ivNever
    end
    object ImagemdeFundo1: TdxBarButton
      Action = ActionInserirImagemFundo
      Category = 6
      ButtonStyle = bsChecked
    end
    object ImagemdoDisco1: TdxBarButton
      Caption = 'Imagem'
      Category = 6
      Hint = 'Imagem'
      Visible = ivAlways
      OnClick = ImagemdoDisco1Click
    end
    object Fonte1: TdxBarButton
      Caption = 'Fonte'
      Category = 8
      Hint = 'Fonte'
      Visible = ivAlways
      OnClick = Fonte1Click
    end
    object Paragrafo1: TdxBarButton
      Caption = 'Par'#225'grafo'
      Category = 8
      Hint = 'Par'#225'grafo'
      Visible = ivAlways
      OnClick = Paragrafo1Click
    end
    object LimiteseSombreado1: TdxBarButton
      Caption = 'Limites e Sombreado'
      Category = 8
      Hint = 'Limites e Sombreado'
      Visible = ivAlways
      OnClick = LimiteseSombreado1Click
    end
    object Tabulacoes1: TdxBarButton
      Caption = 'Tabula'#231#245'es'
      Category = 8
      Hint = 'Tabula'#231#245'es'
      Visible = ivAlways
      OnClick = Tabulacoes1Click
    end
    object MarcaseNumeracao1: TdxBarButton
      Caption = 'Marcas e Numera'#231#227'o'
      Category = 8
      Hint = 'Marcas e Numera'#231#227'o'
      Visible = ivAlways
      OnClick = MarcaseNumeracao1Click
    end
    object ConfigurarPagina1: TdxBarButton
      Caption = 'Configurar P'#225'gina'
      Category = 8
      Hint = 'Configurar P'#225'gina'
      Visible = ivAlways
      OnClick = ConfigurarPagina1Click
    end
    object Estilos1: TdxBarButton
      Caption = 'Estilos'
      Category = 8
      Hint = 'Estilos'
      Visible = ivAlways
      OnClick = Estilos1Click
    end
    object dxBarSubItem1: TdxBarSubItem
      Caption = 'Identificadores'
      Category = 8
      Hint = 'Identificadores'
      Visible = ivAlways
      ItemLinks = <>
    end
    object dxBarSubItem2: TdxBarSubItem
      Caption = 'Texto Protegido'
      Category = 8
      Hint = 'Texto Protegido'
      Visible = ivAlways
      ItemLinks = <
        item
          Item = MarcarTextocomoProtegido1
          Visible = True
        end
        item
          Item = DesmarcarTextocomoProtegido1
          Visible = True
        end>
    end
    object MarcarTextocomoProtegido1: TdxBarButton
      Tag = 2
      Action = WPAProtected1
      Category = 8
    end
    object DesmarcarTextocomoProtegido1: TdxBarButton
      Tag = 3
      Caption = 'Desportegido'
      Category = 8
      Hint = 'Desportegido'
      Visible = ivAlways
      OnClick = DesmarcarTextocomoProtegido1Click
    end
    object MNAjuda: TdxBarSubItem
      Caption = 'Ajuda'
      Category = 1
      Visible = ivAlways
      ItemLinks = <
        item
          Item = Sobre1
          Visible = True
        end>
    end
    object Padrao1: TdxBarButton
      Action = ActionBarradeFerramentasPadrao
      Category = 9
      ButtonStyle = bsChecked
    end
    object Texto1: TdxBarButton
      Tag = 1
      Action = ActionBarradeFerramentasTexto
      Category = 9
      ButtonStyle = bsChecked
    end
    object Tabelas1: TdxBarButton
      Tag = 2
      Action = ActionBarradeFerramentasTabelas
      Category = 9
      ButtonStyle = bsChecked
    end
    object Especial1: TdxBarSubItem
      Caption = 'Especial'
      Category = 5
      Hint = 'Especial'
      Visible = ivAlways
      ItemLinks = <>
    end
    object TBIZoom: TdxBarCombo
      Caption = 'Zoom'
      Category = 5
      Hint = 'Zoom'
      Visible = ivAlways
      Text = '100%'
      OnChange = TBIZoomChange
      Width = 100
      Items.Strings = (
        '500%'
        '400%'
        '300%'
        '200%'
        '100%'
        '75%'
        '50%'
        '25%'
        '10%')
      ItemIndex = 4
    end
    object dxBarButton1: TdxBarButton
      Action = WPABAllOff1
      Category = 10
    end
    object dxBarButton40: TdxBarButton
      Action = Texto.ActionVerNormal
      Category = 5
      ButtonStyle = bsChecked
    end
    object dxBarButton2: TdxBarButton
      Action = WPABAllOn1
      Category = 10
    end
    object MVEsquemadeImpressao: TdxBarButton
      Tag = 3
      Action = Texto.ActionVerEsquemaImpressao
      Category = 5
      ButtonStyle = bsChecked
    end
    object dxBarButton3: TdxBarButton
      Action = WPABBottom1
      Category = 10
    end
    object MVEsquemadeImpressaoSemCR: TdxBarButton
      Tag = 2
      Action = Texto.ActionEsqImprSemCR
      Category = 5
      ButtonStyle = bsChecked
    end
    object dxBarButton4: TdxBarButton
      Action = WPABInner1
      Category = 10
    end
    object MVNormal: TdxBarButton
      Action = Texto.ActionVerSeparacaoPaginas
      Category = 5
      ButtonStyle = bsChecked
    end
    object MVNormalcomSeparacaodePaginas: TdxBarButton
      Tag = 1
      Action = Texto.ActionVerSepPaginas
      Category = 5
      ButtonStyle = bsChecked
    end
    object dxBarButton5: TdxBarButton
      Action = WPABLeft1
      Category = 10
    end
    object VTextoCorpo1: TdxBarButton
      Action = Texto.ActionVerCorpo
      Category = 5
      ButtonStyle = bsChecked
      GroupIndex = 444
    end
    object dxBarButton6: TdxBarButton
      Action = WPABOuter1
      Category = 10
    end
    object VTextoCabecalho1: TdxBarButton
      Tag = 1
      Action = Texto.ActionVerCabecalho
      Category = 5
      ButtonStyle = bsChecked
      GroupIndex = 444
    end
    object dxBarButton7: TdxBarButton
      Action = WPABRight1
      Category = 10
    end
    object VTextoRodape1: TdxBarButton
      Tag = 2
      Action = Texto.ActionVerRodape
      Category = 5
      ButtonStyle = bsChecked
      GroupIndex = 444
    end
    object dxBarButton8: TdxBarButton
      Action = WPABTop1
      Category = 10
    end
    object dxBarButton9: TdxBarButton
      Action = WPACombineCell1
      Category = 10
    end
    object dxBarButton10: TdxBarButton
      Action = WPACreateTable1
      Category = 10
    end
    object dxBarButton11: TdxBarButton
      Action = WPADelRow1
      Category = 10
    end
    object dxBarButton12: TdxBarButton
      Action = WPAInsRow1
      Category = 10
    end
    object dxBarButton13: TdxBarButton
      Action = WPASelectColumn1
      Category = 10
    end
    object dxBarButton14: TdxBarButton
      Action = WPASelectRow1
      Category = 10
    end
    object dxBarButton15: TdxBarButton
      Action = WPASplitCells1
      Category = 10
    end
    object dxBarButton16: TdxBarButton
      Action = WPAInsCol1
      Category = 10
    end
    object dxBarButton17: TdxBarButton
      Action = WPADelCol1
      Category = 10
    end
    object dxBarButton18: TdxBarButton
      Action = WPABold1
      Category = 11
      ButtonStyle = bsChecked
    end
    object dxBarButton19: TdxBarButton
      Action = WPAItalic1
      Category = 11
      ButtonStyle = bsChecked
    end
    object dxBarButton20: TdxBarButton
      Action = WPANorm1
      Category = 11
    end
    object dxBarButton21: TdxBarButton
      Caption = 'Protected'
      Category = 11
      Hint = 'Protected'
      Visible = ivAlways
      ButtonStyle = bsChecked
      ImageIndex = 36
    end
    object dxBarButton22: TdxBarButton
      Action = WPAStrikeout1
      Category = 11
      ButtonStyle = bsChecked
    end
    object dxBarButton23: TdxBarButton
      Action = WPASubscript1
      Category = 11
      ButtonStyle = bsChecked
    end
    object dxBarButton24: TdxBarButton
      Action = WPASuperscript1
      Category = 11
      ButtonStyle = bsChecked
    end
    object dxBarButton25: TdxBarButton
      Action = WPAUnderline1
      Category = 11
      ButtonStyle = bsChecked
    end
    object dxBarButton26: TdxBarButton
      Action = WPAReplace1
      Category = 11
    end
    object dxBarButton27: TdxBarButton
      Action = WPASearch1
      Category = 11
    end
    object dxBarButton28: TdxBarButton
      Action = WPABullets1
      Category = 11
    end
    object dxBarButton29: TdxBarButton
      Action = WPACenter1
      Category = 11
      ButtonStyle = bsChecked
    end
    object dxBarButton30: TdxBarButton
      Action = WPAIncIndent1
      Category = 11
    end
    object dxBarButton31: TdxBarButton
      Action = WPADecIndent1
      Category = 11
    end
    object dxBarButton32: TdxBarButton
      Action = WPAJustified1
      Category = 11
      ButtonStyle = bsChecked
    end
    object dxBarButton33: TdxBarButton
      Action = WPALeft1
      Category = 11
      ButtonStyle = bsChecked
    end
    object dxBarButton34: TdxBarButton
      Action = WPANumbers1
      Category = 11
      ButtonStyle = bsChecked
    end
    object dxBarButton35: TdxBarButton
      Action = WPARight1
      Category = 11
      ButtonStyle = bsChecked
    end
    object TXFontNameCombo: TdxBarFontNameCombo
      Caption = 'Fonte'
      Category = 11
      Hint = 'Fonte'
      Visible = ivAlways
      OnChange = TXFontNameComboChange
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000000000000000000000000
        8000008000000080800080000000800080008080000080808000C0C0C0000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00888888888888
        8888888888888888888888888888888888888444488844444488887488888744
        7888888448888744888888874888844788888888444444488888888874884478
        8888888884484488888888888744478888888888884448888888888888747888
        8888888888848888888888888888888888888888888888888888}
      Width = 130
      ShowEditor = True
      DropDownCount = 12
    end
    object TXFontSizeCombo: TdxBarCombo
      Caption = 'Tamanho'
      Category = 11
      Hint = 'Tamanho'
      Visible = ivAlways
      OnChange = TXFontSizeComboChange
      Width = 50
      Items.Strings = (
        '8'
        '9'
        '10'
        '11'
        '12'
        '14'
        '16'
        '18'
        '20'
        '22'
        '24'
        '26'
        '28'
        '36'
        '48'
        '72')
      ItemIndex = -1
    end
    object ImagemEmbutidanoTexto1: TdxBarButton
      Caption = 'Imagem Embutida no Texto'
      Category = 6
      Hint = 'Imagem Embutida no Texto'
      Visible = ivAlways
    end
    object InserirTabela: TdxBarButton
      Action = WPACreateTable1
      Category = 6
    end
    object InserirNumeros: TdxBarSubItem
      Caption = 'N'#250'meros'
      Category = 6
      Hint = 'N'#250'meros'
      Visible = ivAlways
      ItemLinks = <
        item
          Item = NUMPagina1
          Visible = True
        end
        item
          Item = NUMPaginaSeg1
          Visible = True
        end
        item
          Item = NUMPaginaAnt1
          Visible = True
        end
        item
          Item = NUMNumPaginas1
          Visible = True
        end
        item
          Item = dxBarButton41
          Visible = True
        end
        item
          Item = dxBarButton42
          Visible = True
        end>
    end
    object Sair1: TdxBarButton
      Action = ActionSair
      Category = 2
      ImageIndex = 23
    end
    object dxBarSubItem3: TdxBarSubItem
      Caption = 'Moldagem'
      Category = 12
      Hint = 'Moldagem'
      Visible = ivAlways
      ItemLinks = <
        item
          Item = dxBarButton37
          Visible = True
        end
        item
          Item = dxBarButton38
          Visible = True
        end
        item
          Item = dxBarButton39
          Visible = True
        end>
    end
    object dxBarButton36: TdxBarButton
      Caption = 'Imagem Transparente'
      Category = 12
      Hint = 'Imagem Transparente'
      Visible = ivAlways
      ButtonStyle = bsChecked
      OnClick = dxBarButton36Click
    end
    object dxBarButton37: TdxBarButton
      Caption = 'Ligado ao Caractere'
      Category = 13
      Hint = 'Ligado ao Caractere'
      Visible = ivAlways
      OnClick = dxBarButton37Click
    end
    object dxBarButton38: TdxBarButton
      Caption = 'Moldagem Autom'#225'tica'
      Category = 13
      Hint = 'Moldagem Autom'#225'tica'
      Visible = ivAlways
      OnClick = dxBarButton38Click
    end
    object dxBarButton39: TdxBarButton
      Caption = 'Sem Moldagem'
      Category = 13
      Hint = 'Sem Moldagem'
      Visible = ivAlways
      OnClick = dxBarButton39Click
    end
    object TXFontColorCombo: TdxBarColorCombo
      Caption = 'C'#244'r'
      Category = 11
      Hint = 'C'#244'r'
      Visible = ivAlways
      OnChange = TXFontColorComboChange
      Glyph.Data = {
        36050000424D3605000000000000360400002800000010000000100000000100
        0800000000000001000000000000000000000001000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000C0DCC000F0CA
        A6000020400000206000002080000020A0000020C0000020E000004000000040
        20000040400000406000004080000040A0000040C0000040E000006000000060
        20000060400000606000006080000060A0000060C0000060E000008000000080
        20000080400000806000008080000080A0000080C0000080E00000A0000000A0
        200000A0400000A0600000A0800000A0A00000A0C00000A0E00000C0000000C0
        200000C0400000C0600000C0800000C0A00000C0C00000C0E00000E0000000E0
        200000E0400000E0600000E0800000E0A00000E0C00000E0E000400000004000
        20004000400040006000400080004000A0004000C0004000E000402000004020
        20004020400040206000402080004020A0004020C0004020E000404000004040
        20004040400040406000404080004040A0004040C0004040E000406000004060
        20004060400040606000406080004060A0004060C0004060E000408000004080
        20004080400040806000408080004080A0004080C0004080E00040A0000040A0
        200040A0400040A0600040A0800040A0A00040A0C00040A0E00040C0000040C0
        200040C0400040C0600040C0800040C0A00040C0C00040C0E00040E0000040E0
        200040E0400040E0600040E0800040E0A00040E0C00040E0E000800000008000
        20008000400080006000800080008000A0008000C0008000E000802000008020
        20008020400080206000802080008020A0008020C0008020E000804000008040
        20008040400080406000804080008040A0008040C0008040E000806000008060
        20008060400080606000806080008060A0008060C0008060E000808000008080
        20008080400080806000808080008080A0008080C0008080E00080A0000080A0
        200080A0400080A0600080A0800080A0A00080A0C00080A0E00080C0000080C0
        200080C0400080C0600080C0800080C0A00080C0C00080C0E00080E0000080E0
        200080E0400080E0600080E0800080E0A00080E0C00080E0E000C0000000C000
        2000C0004000C0006000C0008000C000A000C000C000C000E000C0200000C020
        2000C0204000C0206000C0208000C020A000C020C000C020E000C0400000C040
        2000C0404000C0406000C0408000C040A000C040C000C040E000C0600000C060
        2000C0604000C0606000C0608000C060A000C060C000C060E000C0800000C080
        2000C0804000C0806000C0808000C080A000C080C000C080E000C0A00000C0A0
        2000C0A04000C0A06000C0A08000C0A0A000C0A0C000C0A0E000C0C00000C0C0
        2000C0C04000C0C06000C0C08000C0C0A000F0FBFF00A4A0A000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00FFFF000101A6
        000202B4000404E4FFFFFFFF000101A6000202B4000404E4FFFFFFFF000EF9A7
        0030FABC00C0FCE4FFFFFFFF0000F9A70000FABC0000FCE4FFFFFFFF000001A7
        000002BC000004E4FFFFFFFF000001A7000002BC000004E4FFFFFFFF000001A7
        000002BC000004E4FFFFFFFF000001A7000002BC000004E4FFFFFFFF000001A7
        000002BC000004E4FFFFFFFF0000F9A70000FABC0000FCE4FFFFFFFF000EF9A7
        0030FABC00C0FCE4FFFFFFFF000101A6000202B4000404E4FFFFFFFF000101A6
        000202B4000404E4FFFFFFFF5201F9075202FA075204FC07FFFFFFFF070056FF
        070072FF0700D2FFFFFFFFFFFF5207FFFF5207FFFF5207FFFFFF}
      Width = 100
      Color = clBlack
    end
    object verCampos: TdxBarSubItem
      Caption = 'Ver Campos'
      Category = 7
      Visible = ivAlways
      ItemLinks = <
        item
          Item = DescricaoCampo
          Visible = True
        end
        item
          Item = NomeCampo
          Visible = True
        end
        item
          Item = DadoCampo
          Visible = True
        end>
    end
    object NomeCampo: TdxBarButton
      Action = ActionCampoNome
      Category = 14
      AllowAllUp = True
      ButtonStyle = bsChecked
      GroupIndex = 33
    end
    object NUMPagina1: TdxBarButton
      Action = WPAInsertNumberPageNumber
      Category = 7
    end
    object DadoCampo: TdxBarButton
      Action = ActionCampoValor
      Category = 14
      ButtonStyle = bsChecked
      GroupIndex = 33
    end
    object NUMPaginaSeg1: TdxBarButton
      Tag = 1
      Action = WPAInsertNumberNextPage
      Category = 7
    end
    object DescricaoCampo: TdxBarButton
      Action = ActionCampoDescricao
      Category = 14
      ButtonStyle = bsChecked
      GroupIndex = 33
    end
    object NUMPaginaAnt1: TdxBarButton
      Tag = 2
      Action = WPAInsertNumberPriorPage
      Category = 7
    end
    object SinalizarCampos: TdxBarButton
      Action = ActionCampoAssinalar
      Category = 14
      ButtonStyle = bsChecked
    end
    object NUMNumPaginas1: TdxBarButton
      Tag = 3
      Action = WPAInsertNumberPages
      Category = 7
    end
    object dxBarButton41: TdxBarButton
      Action = WPAInsertNumberDate
      Category = 7
    end
    object dxBarButton42: TdxBarButton
      Action = WPAInsertNumberHora
      Category = 7
    end
    object dxBarSubItem4: TdxBarSubItem
      Caption = 'Tabela'
      Category = 1
      Visible = ivAlways
      ItemLinks = <
        item
          Item = dxBarSubItem5
          Visible = True
        end
        item
          Item = dxBarSubItem6
          Visible = True
        end
        item
          Item = dxBarSubItem7
          Visible = True
        end
        item
          BeginGroup = True
          Item = dxBarButton9
          Visible = True
        end
        item
          Item = dxBarButton15
          Visible = True
        end
        item
          BeginGroup = True
          Item = ESPLinhasdasGrelhas1
          Visible = True
        end>
    end
    object dxBarSubItem5: TdxBarSubItem
      Caption = 'Inserir'
      Category = 10
      Visible = ivAlways
      ItemLinks = <
        item
          Item = dxBarButton43
          Visible = True
        end
        item
          BeginGroup = True
          Item = dxBarButton12
          Visible = True
        end
        item
          Item = dxBarButton16
          Visible = True
        end>
    end
    object dxBarSubItem6: TdxBarSubItem
      Caption = 'Eliminar'
      Category = 10
      Visible = ivAlways
      ItemLinks = <
        item
          Item = dxBarButton11
          Visible = True
        end
        item
          Item = dxBarButton17
          Visible = True
        end>
    end
    object dxBarSubItem7: TdxBarSubItem
      Caption = 'Seleccionar'
      Category = 10
      Visible = ivAlways
      ItemLinks = <
        item
          Item = dxBarButton14
          Visible = True
        end
        item
          Item = dxBarButton13
          Visible = True
        end>
    end
    object ESPLinhasdasGrelhas1: TdxBarButton
      Tag = 3
      Action = Texto.ActionLinhasGrelha
      Category = 10
      ButtonStyle = bsChecked
    end
    object dxBarButton43: TdxBarButton
      Caption = 'Inserir Tabela'
      Category = 10
      Hint = 'Inserir Tabela'
      Visible = ivAlways
      OnClick = dxBarButton43Click
    end
    object dxBarButton44: TdxBarButton
      Action = Texto.ActionSimboloParagrafo
      Category = 11
      ButtonStyle = bsChecked
      ImageIndex = 71
    end
    object MnuImagem: TdxBarSubItem
      Caption = 'Imagem'
      Category = 8
      Visible = ivAlways
      ItemLinks = <
        item
          Item = dxBarSubItem3
          Visible = True
        end
        item
          Item = dxBarButton36
          Visible = True
        end>
    end
    object dxBarButton45: TdxBarButton
      Action = ActionBarradeFerramentasCampos
      Category = 9
      ButtonStyle = bsChecked
    end
    object dxBarButton46: TdxBarButton
      Action = ActionPrintpreview
      Category = 2
    end
    object dxBarButton47: TdxBarButton
      Action = ActionExportToPDF
      Category = 2
    end
    object dxBarButton48: TdxBarButton
      Action = ActionPdfProperties
      Category = 2
    end
    object dxBarButton49: TdxBarButton
      Action = WPASearch1
      Category = 3
    end
    object dxBarButton50: TdxBarButton
      Action = WPAReplace1
      Category = 3
    end
    object LblHint: TdxBarStatic
      Align = iaClient
      Caption = 'CentralGest Software'
      Category = 0
      Hint = 'CentralGest Software'
      Visible = ivAlways
      Alignment = taLeftJustify
    end
    object dxBarButton51: TdxBarButton
      Action = WPAOpen1
      Caption = 'Importar'
      Category = 2
      Hint = 'Importar'
    end
    object BtUtilizador1: TdxBarButton
      Caption = 'BtUtilizador1'
      Category = 15
      Hint = 'BtUtilizador1'
      Visible = ivNever
    end
    object BtUtilizador2: TdxBarButton
      Caption = 'BtUtilizador2'
      Category = 15
      Hint = 'BtUtilizador2'
      Visible = ivNever
    end
    object BtUtilizador3: TdxBarButton
      Caption = 'BtUtilizador3'
      Category = 15
      Hint = 'BtUtilizador3'
      Visible = ivNever
    end
  end
  object BarPopEditar: TdxBarPopupMenu
    BarManager = BarManager
    ItemLinks = <
      item
        Item = MnuImagem
        Visible = True
      end
      item
        Item = Cortar1
        Visible = True
      end
      item
        Item = Copiar1
        Visible = True
      end
      item
        Item = Colar1
        Visible = True
      end
      item
        Item = Apagar1
        Visible = True
      end
      item
        BeginGroup = True
        Item = SeleccionarTodos1
        Visible = True
      end
      item
        BeginGroup = True
        Item = Voltar1
        Visible = True
      end>
    UseOwnFont = False
    Left = 577
    Top = 301
  end
  object WPPreviewDlg: TWPPreviewDlg
    EditBox = Texto.WPTX
    Caption = 'Print-Preview'
    DefaultLeft = 10
    DefaultTop = 10
    DefaultPosition = poScreenCenter
    DefaultWidth = 600
    DefaultHeight = 400
    MinHeight = 220
    MinWidth = 220
    FullPage = True
    ZoomMode = wp100Percent
    WindowState = wsNormal
    Left = 53
    Top = 339
  end
  object WPParagraphBorderDlg: TWPParagraphBorderDlg
    EditBox = Texto.WPTX
    AutoUpdate = True
    Left = 193
    Top = 224
  end
  object WPBulletDlg: TWPBulletDlg
    EditBox = Texto.WPTX
    Left = 275
    Top = 148
  end
  object WPSymbolDlg: TWPSymbolDlg
    EditBox = Texto.WPTX
    UseOKButton = False
    NotAttachedToEditBox = False
    Left = 47
    Top = 151
  end
  object WPTableDlg: TWPTableDlg
    EditBox = Texto.WPTX
    Left = 126
    Top = 147
  end
  object WPPagePropDlg: TWPPagePropDlg
    EditBox = Texto.WPTX
    UpdatePrinter = False
    Options = [ppoGetPrinterPaperList, ppoHeaderFooterMargins]
    Left = 53
    Top = 268
  end
  object WPTabDlg: TWPTabDlg
    EditBox = Texto.WPTX
    Left = 199
    Top = 147
  end
  object WPStyleDlg: TWPStyleDlg
    EditBox = Texto.WPTX
    ShowValueList = True
    Left = 351
    Top = 147
  end
  object WPParagraphPropDlg: TWPParagraphPropDlg
    EditBox = Texto.WPTX
    AutoUpdate = True
    Left = 53
    Top = 211
  end
  object ImageList: TImageList
    Left = 266
    Top = 259
    Bitmap = {
      494C010148004A00040010001000FFFFFFFFFF10FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000400000003001000001002000000000000030
      0100000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000084000000840000008400000084000000840000008400
      0000840000008400000084000000840000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000084000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00840000000000000084000000840000008400
      0000840000008400000084000000840000008400000084000000840000008400
      0000840000008400000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000084000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00840000000000000084000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00840000000000000000000000000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000084000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00840000000000000084000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00840000000000000000000000000000000000000000000000FFFF
      FF00FFFFFF000000000000000000FFFFFF000000000000000000FFFFFF00FFFF
      FF00FFFFFF000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000008400
      0000840000008400000084000000840000008400000084000000840000008400
      0000840000008400000084000000840000000000000084000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00840000000000000000000000000000000000000000000000FFFF
      FF00FFFFFF000000000000000000FFFFFF000000000000000000FFFFFF00FFFF
      FF00FFFFFF000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000008400
      0000FFFFFF00FFFFFF0084000000840000008400000084000000840000008400
      00008400000084000000FFFFFF00840000000000000084000000840000008400
      0000840000008400000084000000840000008400000084000000840000008400
      000084000000840000000000000000000000000000000000000000000000FFFF
      FF0000000000000000000000000000000000000000000000000000000000FFFF
      FF00FFFFFF000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000008400
      0000FFFFFF00FFFFFF0084000000840000008400000084000000840000008400
      0000840000008400000084000000840000000000000084000000840000008400
      0000840000008400000084000000840000008400000084000000840000008400
      0000FFFFFF00840000000000000000000000000000000000000000000000FFFF
      FF00FFFFFF000000000000000000FFFFFF000000000000000000FFFFFF00FFFF
      FF00FFFFFF000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000008400
      0000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00840000000000000000000000000000000000000084000000840000008400
      0000840000008400000084000000840000008400000084000000840000008400
      000084000000840000000000000000000000000000000000000000000000FFFF
      FF00FFFFFF000000000000000000FFFFFF000000000000000000FFFFFF00FFFF
      FF00FFFFFF000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000084000000840000008400
      0000840000008400000084000000840000008400000084000000840000008400
      0000840000000000000000000000000000000000000084000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00840000000000000000000000000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF000000000000000000FFFFFF000000000000000000FFFF
      FF00FFFFFF000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000084000000FFFFFF008400
      000084000000840000008400000084000000840000008400000084000000FFFF
      FF00840000000000000000000000000000000000000084000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00840000000000000000000000000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF000000000000000000FFFFFF000000000000000000FFFF
      FF00FFFFFF000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000084000000FFFFFF008400
      0000840000008400000084000000840000008400000084000000840000008400
      0000840000000000000000000000000000000000000084000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00840000000000000000000000000000000000000000000000FFFF
      FF00FFFFFF000000000000000000000000000000000000000000000000000000
      0000FFFFFF000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000084000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00840000000000
      0000000000000000000000000000000000000000000084000000840000008400
      0000840000008400000084000000840000008400000084000000840000008400
      000084000000840000000000000000000000000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF000000000000000000FFFFFF000000000000000000FFFF
      FF00FFFFFF000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000084000000840000008400
      0000840000008400000084000000840000008400000084000000840000000000
      0000000000000000000000000000000000000000000084000000840000008400
      0000840000008400000084000000840000008400000084000000840000008400
      0000FFFFFF00840000000000000000000000000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF000000000000000000FFFFFF000000000000000000FFFF
      FF00FFFFFF000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000084000000840000008400
      00008400000084000000840000008400000084000000FFFFFF00840000000000
      0000000000000000000000000000000000000000000084000000840000008400
      0000840000008400000084000000840000008400000084000000840000008400
      000084000000840000000000000000000000000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000084000000840000008400
      0000840000008400000084000000840000008400000084000000840000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000840000008400
      00008400000000000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000840000008400
      00008400000000000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00000000008484840000000000000000008484
      8400000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000840000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF0000000000848484000000000000000000FFFF00008484
      8400848484000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000840000008400
      0000840000008400000084000000000000000000000000000000000000000000
      0000840000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000840000008400
      00008400000000000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF0000000000000000000000000000000000000000008484
      8400000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000840000008400
      0000840000008400000000000000000000000000000000000000000000000000
      0000000000008400000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000840000008400
      00008400000000000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF000000000000000000FFFF000000000000000000008484
      8400000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000840000008400
      0000840000000000000000000000000000000000000000000000000000000000
      0000000000008400000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000008400
      00008400000084000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF000000000084848400FFFF0000FFFF0000000000008484
      8400848484000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FF00
      0000FF000000FF00000000000000000000000000000000000000840000008400
      0000000000008400000000000000000000000000000000000000000000000000
      0000000000008400000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00008400000084000000840000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00000000008484840000000000000000008484
      8400000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FF0000000000
      00000000000000000000FF000000000000000000000000000000840000000000
      0000000000000000000084000000840000000000000000000000000000000000
      0000840000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000840000008400000084000000000000000000
      00000000000084000000840000008400000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000FF00000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000008400000084000000840000008400
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000840000008400000084000000000000000000
      00000000000084000000840000008400000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FF00
      0000FF0000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000840000008400000084000000000000000000
      00000000000084000000840000008400000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FF0000000000
      00000000000000000000FF000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000008400000084000000840000008400
      00008400000084000000840000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FF00
      0000FF000000FF00000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000084000000840000008400
      00008400000084000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000084000000FFFFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000840000008400000084000000FFFFFF0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FF00
      0000FF000000FF00000000000000000000000000000000000000000000000000
      000084000000840000008400000084000000FFFFFF0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FF0000000000
      00000000000000000000FF000000000000000000000000000000000000008400
      00008400000084000000FFFFFF008400000084000000FFFFFF00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000FF00000000000000000000000000000000000000840000008400
      000084000000FFFFFF0000000000000000008400000084000000FFFFFF000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FF00
      0000FF0000000000000000000000000000000000000000000000000000008400
      0000FFFFFF000000000000000000000000000000000084000000FFFFFF000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000084848400000000008484840000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FF0000000000
      00000000000000000000FF000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000084000000FFFF
      FF00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FF00
      0000FF000000FF00000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000008400
      0000FFFFFF000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000FF000000FF000000
      FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF000000
      FF000000FF000000FF000000FF00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000084000000FFFFFF0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000FF000000FF000000
      FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF000000
      FF000000FF000000FF000000FF00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000084000000FFFFFF00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000084000000FFFFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000840000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000C6C6C60000FFFF00FFFFFF0000FFFF00FFFF
      FF0000FFFF00FFFFFF0000FFFF00FFFFFF0000000000FF000000FF000000FF00
      0000FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF00
      0000FF000000FF000000FF000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0000000000FF000000FF000000FF00
      0000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FF000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000FFFF00FFFFFF0000FFFF00FFFF
      FF0000FFFF00FFFFFF0000FFFF00FFFFFF000000000000000000FF000000FF00
      0000FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF00
      0000FF000000FF000000FF000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000840000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00000000000000000000000000FF00
      0000FF000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FF000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000008400848484000000000000FFFF00FFFF
      FF0000FFFF00FFFFFF0000FFFF00FFFFFF000000000000000000000000000000
      0000FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF00
      0000FF000000FF000000FF000000000000000000000000000000FFFFFF00FFFF
      FF00FFFFFF0000000000FF000000FF000000FF00000000000000FFFFFF00FFFF
      FF00FFFFFF00000000000000000000000000000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000008400000084008484840000000000FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000000000000000000000000000
      000000000000FF000000FF000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FF000000000000000000000000000000FFFFFF00FFFF
      FF00FFFFFF0000000000FF000000FF000000FF00000000000000FFFFFF00FFFF
      FF00FFFFFF000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000848484000000840000008400000084000000FF000000
      000000FFFF00FFFFFF0000FFFF00FFFFFF000000000000000000000000000000
      00000000000000000000FF000000FF000000FF000000FF000000FF000000FF00
      0000FF000000FF000000FF000000000000000000000000000000FFFFFF00FFFF
      FF00FFFFFF0000000000FF000000FF000000FF00000000000000FFFFFF00FFFF
      FF00FFFFFF00000000000000000000000000000000000000000000000000FF00
      0000FF000000FF000000FF000000FF00000000000000FF000000FF000000FF00
      0000FF0000000000000000000000000000000000000000000000000000000000
      00000000000000000000C6C6C600C6C6C600000084000000FF000000FF000000
      FF0000000000C6C6C600C6C6C600C6C6C6000000000000000000000000000000
      0000000000000000000000000000FF000000FF000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FF000000000000000000000000000000FFFFFF00FFFF
      FF00FFFFFF0000000000FF000000FF000000FF00000000000000FFFFFF00FFFF
      FF00FFFFFF00000000000000000000000000000000000000000000000000FF00
      0000FF000000FF000000FF000000FF00000000000000FF000000FF000000FF00
      0000FF0000000000000000000000000000000000000000000000000000000000
      00000000000000000000C6C6C600FFFFFF00FFFFFF000000FF000000FF000000
      FF000000FF000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FF000000FF000000FF000000FF00
      0000FF000000FF000000FF000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FF00
      0000FF000000FF000000FF000000FF00000000000000FF000000FF000000FF00
      0000FF0000000000000000000000000000000000000000000000000000000000
      000000000000C6C6C600FFFFFF00FFFFFF00FFFFFF00C6C6C600000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FF000000FF000000FFFF
      FF00FFFFFF00FFFFFF00FF000000000000000000000000000000FFFFFF00FFFF
      FF00FFFFFF0000000000FF000000FF000000FF00000000000000FFFFFF00FFFF
      FF00FFFFFF000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000C6C6C600FFFFFF00FFFFFF00C6C6C6000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FF000000FF00
      0000FF000000FF000000FF000000000000000000000000000000FFFFFF00FFFF
      FF00FFFFFF0000000000FF000000FF000000FF00000000000000FFFFFF00FFFF
      FF00FFFFFF00000000000000000000000000000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00000000000000000000000000000000000000000000000000C6C6
      C600FFFFFF00FFFFFF00FFFFFF00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FF00
      0000FF000000FFFFFF00FF000000000000000000000000000000FFFFFF00FFFF
      FF00FFFFFF0000000000FF000000FF000000FF00000000000000FFFFFF00FFFF
      FF00FFFFFF00000000000000000000000000000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF000000000000000000000000000000000000000000C6C6C600FFFF
      FF00FFFFFF00FFFFFF00000000000000FF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000FF000000FF000000FF000000000000000000000000000000FFFFFF00FFFF
      FF00FFFFFF0000000000FF000000FF000000FF00000000000000FFFFFF00FFFF
      FF00FFFFFF00000000000000000000000000000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF0000000000000000000000000000000000C6C6C600FFFFFF00FFFF
      FF00C6C6C600000000000000FF00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000FF000000FF000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C6C6C60000000000FFFFFF00C6C6
      C600000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C6C6C600C6C6C600000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000848484000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000084000000000000000000000000000000000000000000
      0000848484000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000008484000084
      8400000000000000000000000000000000000000000000000000000000000000
      0000000000000084840000000000000000000000000000000000000000000000
      0000000000000000000084000000840000000000000000000000000000000000
      0000848484000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000008484
      8400848484000000000084848400000000008484840000000000000000000000
      0000848484000000000000000000000000000000000000000000008484000084
      8400000000000000000000000000000000000000000000000000000000000000
      0000000000000084840000000000000000000000000000000000000000008484
      8400840000008400000084000000840000008400000000000000000000000000
      0000000000000000000000000000848484000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000848484000000000000000000000000008484
      8400000000000000000000000000000000000000000000000000008484000084
      8400000000000000000000000000000000000000000000000000000000000000
      0000000000000084840000000000000000000000000000000000848484008400
      0000000000000000000084000000840000000000000000000000000000000000
      0000848484000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000008484
      8400000000000000000000000000848484000000000000000000000000008484
      8400000000000000000000000000000000000000000000000000008484000084
      8400000000000000000000000000000000000000000000000000000000000000
      0000000000000084840000000000000000000000000000000000840000000000
      0000000000000000000084000000000000000000000000000000000000000000
      0000000000000000000000000000848484000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000848484000000000084848400000000008484840000000000000000000000
      0000848484000000000084848400000000000000000000000000008484000084
      8400008484000084840000848400008484000084840000848400008484000084
      8400008484000084840000000000000000000000000000000000840000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000008484000084
      8400000000000000000000000000000000000000000000000000000000000000
      0000008484000084840000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000008484000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000084840000000000000000000000000000000000848484000000
      0000848484000000000000000000000000000000000000000000000000000000
      0000000000000000000084000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000008484000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000084840000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000840000000000
      0000000000000000000084000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000008484000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000084840000000000000000000000000084848400000000000000
      0000000000000000000084848400000000000000000084000000840000000000
      0000000000008400000084848400000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000008484000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000084840000000000000000000000000000000000000000000000
      0000000000000000000000000000000000008400000084000000840000008400
      0000840000008484840000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000008484000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000848484000000
      0000000000008484840000000000000000000000000084000000840000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000008484000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000840000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF008484840084848400FFFFFF00FFFFFF000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF000084840000848400FFFFFF00FFFFFF000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF008484840084848400FFFFFF000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000FF000000FF000000FF00000000000000
      0000000000000000000000000000000000000000000000000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000084840000848400FFFFFF000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000FFFF0000FFFF0000FFFF00000000000000
      0000000000000000000000000000000000000000000000000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0084848400848484000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000FF000000FF000000FF00000000000000
      0000000000000000000000000000000000000000000000000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0000848400008484000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000848484008484840084848400000000000000
      0000000000000000000000000000000000000000000000000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00848484000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00008484000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FFFFFF00FFFF
      FF00FFFFFF00FF000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FF000000FFFFFF00FFFFFF000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FFFFFF00FFFF
      FF00FF000000FF000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FF000000FF000000FFFFFF000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FFFFFF00FF00
      0000FF000000FF000000FF000000FF000000FF000000FFFFFF00FFFFFF000000
      000000000000000000000000000000000000000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00000000000000
      0000000000000000000000000000000000000000000000000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FF000000FF000000FF000000FF000000FF0000000000
      000000000000000000000000000000000000000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000
      0000000000000000000000000000000000000000000000000000FFFFFF00FFFF
      FF00FF000000FF000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00000000008400
      0000840000008400000084000000840000000000000000000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FF000000FF000000FFFFFF000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000FFFFFF000000000000000000000000000000000000000000FFFFFF000000
      0000000000000000000000000000000000000000000000000000FFFFFF00FFFF
      FF00FFFFFF00FF000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000008400
      0000840000008400000084000000840000000000000000000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FF000000FFFFFF00FFFFFF000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00000000000000000000000000000000000000000000000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000
      0000000000000000000000000000000000000000000084000000840000008400
      0000840000008400000084000000840000008400000084000000840000008400
      0000840000000000000000000000000000000000000000000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000FFFFFF000000000000000000000000000000000000000000FFFF
      FF00000000000000000000000000000000000000000000000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000
      0000000000000000000000000000000000000000000084000000840000008400
      0000840000008400000084000000840000008400000084000000840000008400
      0000840000000000000000000000000000000000000000000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF000000000000000000000000000000000000000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000008400
      0000840000008400000084000000840000000000000000000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000008400
      0000840000008400000084000000840000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000FFFFFF00FFFFFF0000000000000000000000000000000000000000008484
      8400000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000000000000000000000008400
      000084000000FFFFFF00FFFFFF00000000000000000000000000000000008484
      8400000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000840000008400
      0000840000008400000084000000000000000000000000000000000000000000
      00008400000084000000FFFFFF00000000000000000000000000000000008484
      8400000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000840000008400
      0000840000008400000000000000000000000000000000000000000000000000
      00000000000084000000FFFFFF00000000000000000000000000000000008484
      8400000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000840000008400
      00008400000000000000FFFFFF00000000000000000000000000000000000000
      00000000000084000000FFFFFF00000000000000000000000000000000008484
      8400000000000000000000000000000000000000000084848400000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000084848400000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000084848400000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000840000008400
      0000000000008400000000000000FFFFFF00FFFFFF0000000000000000000000
      00000000000084000000FFFFFF00000000000000000000000000000000008484
      8400000000000000000000000000000000008484840000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000848484000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000848484000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000840000000000
      00000000000000000000840000008400000000000000FFFFFF00FFFFFF00FFFF
      FF00840000008400000000000000000000000000000000000000000000008484
      8400000000000000000000000000848484000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000008484840000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000008484840000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000008400000084000000840000008400
      0000840000000000000000000000000000000000000000000000000000008484
      8400000000000000000084848400000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000084848400000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000084848400000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000008484
      8400000000008484840000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000848484000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000848484000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000848484000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000008484
      8400000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000008484
      8400000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000840000008400000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000840000008400
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000084000000840000008400000084000000840000008400
      0000840000008400000084000000840000000000000000000000000000008400
      0000008400000084000084000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000840000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000008484000084
      8400008484000084840000848400008484000084840000848400008484000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000084000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00840000000000000000000000840000000084
      0000008400000084000000840000840000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000008400
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000FFFF00000000000084
      8400008484000084840000848400008484000084840000848400008484000084
      8400000000000000000000000000000000000000000084848400008484008484
      8400008484008484840084000000FFFFFF008400000084000000840000008400
      00008400000084000000FFFFFF00840000000000000084000000008400000084
      0000008400000084000000840000008400008400000000000000000000000000
      0000000000000000000000000000000000000000000000000000840000008400
      0000840000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF0000FFFF000000
      0000008484000084840000848400008484000084840000848400008484000084
      8400008484000000000000000000000000000000000000848400848484000084
      8400848484000084840084000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00840000008400000000840000008400000084
      000000FF00000084000000840000008400000084000084000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000FFFF00FFFFFF0000FF
      FF00000000000084840000848400008484000084840000848400008484000084
      8400008484000084840000000000000000000000000084848400008484008484
      8400008484008484840084000000FFFFFF00840000008400000084000000FFFF
      FF008400000084000000840000008400000000840000008400000084000000FF
      00000000000000FF000000840000008400000084000084000000000000000000
      0000000000000000000000000000000000000000000000000000840000008400
      0000840000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF0000FFFF00FFFF
      FF0000FFFF000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000848400848484000084
      8400848484000084840084000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF0084000000FFFFFF00840000000000000000FF00000084000000FF00000000
      0000000000000000000000FF0000008400000084000000840000840000000000
      0000000000000000000000000000000000000000000000000000000000008400
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000FFFF00FFFFFF0000FF
      FF00FFFFFF0000FFFF00FFFFFF0000FFFF00FFFFFF0000FFFF00000000000000
      0000000000000000000000000000000000000000000084848400008484008484
      8400008484008484840084000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00840000008400000000000000000000000000000000FF0000000000000000
      000000000000000000000000000000FF00000084000000840000008400008400
      0000000000000000000000000000000000000000000000000000000000000000
      0000840000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF0000FFFF00FFFF
      FF0000FFFF00FFFFFF0000FFFF00FFFFFF0000FFFF00FFFFFF00000000000000
      0000000000000000000000000000000000000000000000848400848484000084
      8400848484000084840084000000840000008400000084000000840000008400
      0000840000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000FF000000840000008400000084
      0000840000000000000000000000000000000000000000000000840000008400
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000FFFF00FFFFFF0000FF
      FF00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000084848400008484008484
      8400008484008484840000848400848484000084840084848400008484008484
      8400008484000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000FF0000008400000084
      0000008400008400000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000848400848484000000
      0000000000000000000000000000000000000000000000000000000000008484
      8400848484000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000FF00000084
      0000008400000084000084000000000000000000000000000000840000008400
      0000840000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000084848400848484000000
      0000000000000000000000000000000000000000000000000000000000008484
      8400008484000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000000000000000FF
      0000008400000084000000840000840000000000000000000000000000008400
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000848400848484000084
      84000000000000FFFF00000000000000000000FFFF0000000000848484000084
      8400848484000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000FF00000084000000840000840000000000000000000000840000008400
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000FFFF0000FFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000FF000000840000008400000000000000000000000000008400
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000FF0000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000848484000000
      0000000000000000000000000000000000000000000000000000848484000000
      000000000000000000000000000000000000000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000848484000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000848484000000
      0000000000000000000000000000000000000000000000000000848484000000
      000000000000000000000000000000000000000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00000000000000000000000000000000000000000000000000000000000000
      0000848484000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000848484000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000008484
      84000000000000000000000000000000000000000000848484000000000000FF
      FF0000FFFF0000FFFF000000000000000000000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00000000000000000000000000000000000000000000000000000000000000
      0000848484000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000848484000000000000000000000000000000000000000000848484000000
      0000000000000000000000000000000000000000000000000000000000008484
      8400000000000000000000000000000000000000000000000000000000000000
      000000FFFF0000FFFF000000000000000000000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00000000000000000000000000000000000000000000000000000000000000
      0000848484000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000848484000000000000000000000000000000000084848400848484000000
      0000000000000000000000000000000000000000000000000000000000000000
      00008484840000000000848484008484840084848400000000000000000000FF
      FF0000FFFF0000FFFF000000000000000000000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00000000000000000000000000000000000000000000000000000000000000
      0000848484000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000848484000000000000000000000000000000000000000000848484000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000848484000000000000000000000000008484840000000000000000000000
      000000FFFF0000FFFF000000000000000000000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00000000000000000000000000000000000000000000000000000000000000
      0000848484000000000000000000000000000000000000000000848484000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000848484000000000000000000000000008484840000000000848484000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000008484840000000000848484000000000000000000000000000000
      000000FFFF0000FFFF000000000000000000000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00000000000000000000000000000000000000000000000000000000000000
      0000848484000000000000000000000000000000000084848400000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000848484000000000000000000000000000000000000000000848484000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000084848400000000008484840000000000000000000000000000FF
      FF0000FFFF0000FFFF000000000000000000000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000848484000000000000000000000000008484840000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000848484000000000000000000848484000000000000000000848484000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000848484000000000084848400000000000000000000FFFF0000FF
      FF0000FFFF0000FFFF0000FFFF0000000000000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0000000000FFFFFF000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000848484000000000000000000848484000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000848484000000000084848400000000000000000000000000848484000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000008484840000000000000000000000000000FFFF0000FF
      FF000000000000FFFF0000FFFF0000000000000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000848484000000000084848400000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000848484000000000000000000000000000000000000000000848484000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000000000000000FF
      FF0000FFFF0000FFFF0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000008484840000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000848484000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000008484840000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000008484840000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000084848400000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000084848400000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000848484000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000848484000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000FF000000FF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FF00
      0000FF000000FF000000000000000000000000000000FF000000FF000000FF00
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000FF000000FF000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF000000000000000000000000000000000000000000000000000000
      000000000000FF000000000000000000000000000000FF000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000FF000000FF000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF000000000000000000000000000000000000000000000000000000
      000000000000FF000000000000000000000000000000FF000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00000000000000000000000000000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF000000000000000000000000000000000000000000000000000000
      000000000000FF000000000000000000000000000000FF000000000000000000
      00000000FF000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF000000FF000000FF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FF0000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000FF000000000000000000000000000000FF000000000000000000
      00000000FF000000FF0000000000000000000000000000000000840000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF000000FF000000FF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF000000000000000000000000000000000000000000FFFF0000FFFF
      0000FFFF0000FFFF0000FFFF0000000000000000000000000000FF000000FF00
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000FF000000FF000000FF000000FF000000FF000000000000000000
      00000000FF000000FF000000FF00000000000000000000000000840000008400
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF000000000000000000000000000000000000000000FFFF0000FFFF
      0000FFFF0000FFFF0000FFFF0000FF000000FF000000FF000000FF000000FF00
      0000FF0000000000000000000000000000000000000000000000000000000000
      000000000000FF000000FF000000FF000000FF000000FF000000000000000000
      00000000FF000000FF0000000000000000008400000084000000840000008400
      0000840000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF000000FF000000FF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF000000000000000000000000000000000000000000FFFF0000FFFF
      0000FFFF0000FFFF0000FFFF0000000000000000000000000000FF000000FF00
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000FF000000000000000000000000000000FF000000000000000000
      00000000FF000000000000000000000000000000000000000000840000008400
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF000000FF000000FF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FF0000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000FF000000000000000000000000000000FF000000000000000000
      0000000000000000000000000000000000000000000000000000840000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF000000FF000000FF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00000000000000000000000000000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF000000000000000000000000000000000000000000000000000000
      000000000000FF000000000000000000000000000000FF000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00000000000000000000000000000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00000000000000000000000000000000000000000000000000FF00
      0000FF000000FF000000000000000000000000000000FF000000FF000000FF00
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF000000FF000000FF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00000000000000000000000000000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000FF000000FF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000FF000000FF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000FFFF00FFFFFF0000FFFF00FFFF
      FF0000FFFF00FFFFFF0000FFFF00FFFFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000FFFF00FFFFFF0000FFFF00FFFF
      FF0000FFFF00FFFFFF0000FFFF00FFFFFF00000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF00FFFFFF000000FF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF0000000000000000000000000000000000000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000840000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF000000FF000000FF000000FF00FFFFFF00FFFFFF00FFFF
      FF0000000000000000000000000000000000000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000008400848484000000000000FFFF00FFFF
      FF0000FFFF00FFFFFF0000FFFF00FFFFFF00000000000000000000000000FFFF
      FF00FFFFFF000000FF000000FF000000FF000000FF000000FF00FFFFFF00FFFF
      FF0000000000000000000000000000000000000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF000000000000000000000000000000000000000000FF000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000008400000084008484840000000000FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF00FFFFFF000000FF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF0000000000000000000000000000000000000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF000000000000000000000000000000000000000000FF000000FF0000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000848484000000840000008400000084000000FF000000
      000000FFFF00FFFFFF0000FFFF00FFFFFF00000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF00FFFFFF000000FF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF0000000000000000000000000000000000000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF000000000000000000000000000000000000000000FF000000FF000000FF00
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000084000000FF000000FF000000
      FF0000000000FFFFFF00FFFFFF00FFFFFF00000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF00FFFFFF000000FF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF0000000000000000000000000000000000000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF000000000000000000000000000000000000000000FF000000FF000000FF00
      0000FF0000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FFFFFF00FFFFFF000000FF000000FF000000
      FF000000FF00000000000000000000000000000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF00FFFFFF000000FF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF0000000000000000000000000000000000000000000000000000000000FFFF
      FF00FFFFFF000000FF00FFFFFF00FFFFFF00FFFFFF000000FF00FFFFFF00FFFF
      FF000000000000000000000000000000000000000000FF000000FF000000FF00
      0000FF0000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00000000000000
      000000000000000000000000000000000000000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF00FFFFFF000000FF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF0000000000000000000000000000000000000000000000000000000000FFFF
      FF000000FF000000FF00FFFFFF00FFFFFF00FFFFFF000000FF000000FF00FFFF
      FF000000000000000000000000000000000000000000FF000000FF000000FF00
      0000FF000000FF00000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000FFFFFF00FFFFFF00FFFFFF000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF00FFFFFF000000FF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00000000000000000000000000000000000000000000000000000000000000
      FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF000000
      FF000000000000000000000000000000000000000000FF000000FF000000FF00
      0000FF000000FF000000FF000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000FFFFFF00FFFFFF00FFFFFF00000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FFFF
      FF00FFFFFF000000FF000000FF000000FF000000FF000000FF00FFFFFF00FFFF
      FF0000000000000000000000000000000000000000000000000000000000FFFF
      FF000000FF000000FF00FFFFFF00FFFFFF00FFFFFF000000FF000000FF00FFFF
      FF000000000000000000000000000000000000000000FF000000FF000000FF00
      0000FF000000FF000000FF000000FF0000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF00000000000000FF000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF000000FF000000FF000000FF00FFFFFF00FFFFFF00FFFF
      FF0000000000000000000000000000000000000000000000000000000000FFFF
      FF00FFFFFF000000FF00FFFFFF00FFFFFF00FFFFFF000000FF00FFFFFF00FFFF
      FF000000000000000000000000000000000000000000FF000000FF000000FF00
      0000FF000000FF000000FF000000FF000000FF00000000000000000000000000
      0000000000000000000000000000000000000000000000000000FFFFFF00FFFF
      FF00FFFFFF00000000000000FF00000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF00FFFFFF000000FF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF0000000000000000000000000000000000000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF000000000000000000000000000000000000000000FF000000FF000000FF00
      0000FF000000FF000000FF000000FF000000FF000000FF000000000000000000
      0000000000000000000000000000000000000000000000000000FFFFFF00FFFF
      FF00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FF000000FF000000FF00
      0000FF000000FF000000FF000000FF000000FF000000FF000000FF0000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      840000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FF
      FF00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      84000000840000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FF
      FF00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      8400000084000000840000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FF
      FF00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      840000008400000084000000000000FFFF0000FFFF0000FFFF0000FFFF0000FF
      FF00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000084848400000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      840000008400000084000000000000FFFF0000FFFF0000FFFF0000FFFF0000FF
      FF00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000084848400000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000FF00000000000000
      0000000000000000000000000000000000000000000084848400000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      840000008400000084000000000000FFFF0000FFFF0000FFFF0000FFFF0000FF
      FF00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FFFF0000FFFF
      0000FFFF0000FFFF0000FFFF0000000000000000FF000000FF00000000000000
      0000000000000000000000000000000000000000000000000000848484000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      840000008400000084000000000000FFFF0000FFFF0000FFFF0000FFFF0000FF
      FF00000000000000000000000000000000000000000000000000000000008484
      8400000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FFFF0000FFFF
      0000FFFF0000FFFF0000FFFF00000000FF000000FF000000FF000000FF000000
      FF000000FF000000FF000000FF00000000000000000000000000000000008484
      8400000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      840000008400000084000000000000FFFF0000FFFF0000FFFF0000FFFF0000FF
      FF00000000000000000000000000000000000000000000000000000000008484
      8400848484008484840084848400000000000000000084848400848484000000
      0000000000000000000000000000000000000000000000000000FFFF0000FFFF
      0000FFFF0000FFFF0000FFFF0000000000000000FF000000FF00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000848484000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      840000008400000084000000000000FFFF0000FFFF0000FFFF0000FFFF0000FF
      FF00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000084848400000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000FF00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000008484840000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      8400000084000000840000FFFF000000000000FFFF0000FFFF0000FFFF0000FF
      FF00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000084848400000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF000000000000000000000000000000000000000000000000000000
      0000000000000000000084848400000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      840000008400000084000000000000FFFF0000FFFF0000FFFF0000FFFF0000FF
      FF00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000084848400848484000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000848484000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      840000008400000084000000000000FFFF0000FFFF0000FFFF0000FFFF0000FF
      FF00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      8400FFFF0000000084000000000000FFFF0000FFFF0000FFFF0000FFFF0000FF
      FF00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      8400FFFF0000FFFF00000000000000FFFF0000FFFF0000FFFF0000FFFF0000FF
      FF00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000FF000000FF00000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000FF000000FF00000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF0000FF000000FF0000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000840000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF0000FF000000FF0000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000084000000840000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000008484
      8400848484008484840084848400848484008484840084848400848484008484
      8400848484000000000000000000000000000000000000000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FF000000FF000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000008400000084000000840000008400
      0000840000008400000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000848484000000000000000000000000000000000000000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FF000000FF000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000084000000840000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000848484000000000000000000000000000000000000000000FFFFFF00FFFF
      FF00FF000000FF000000FF000000FF000000FF000000FF000000FFFFFF00FFFF
      FF00FFFFFF000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000840000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FFFFFF00FFFF
      FF00FF000000FF000000FF000000FF000000FF000000FF000000FFFFFF00FFFF
      FF00FFFFFF000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FF000000FF000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FF000000FF000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF0000FF000000FF0000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000FF000000FF00000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000FF000000FF00000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000084000000840000008400000084000000840000008400
      0000840000008400000084000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000008484000084
      8400008484000084840000848400008484000084840000848400008484000084
      8400008484000000000000000000000000000000000000000000000000000000
      0000000000000000000084000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF0084000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000008484000084
      8400008484000084840000848400008484000084840000848400008484000084
      8400008484000000000000000000000000000000000000000000000000000000
      0000000000000000000084000000FFFFFF000000000000000000000000000000
      000000000000FFFFFF0084000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000008484000084
      8400008484000084840000848400008484000084840000848400008484000084
      8400008484000000000000000000000000000000000000000000000000000000
      0000000000000000000084000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF0084000000000000000000000000000000FFFFFF00FFFF
      FF00FFFFFF0000000000FFFFFF00FFFFFF00FFFFFF0000000000FFFFFF00FFFF
      FF00FFFFFF000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000008484000084
      8400008484000084840000848400008484000084840000848400008484000084
      84000084840000000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF0084000000FFFFFF000000000000000000000000000000
      000000000000FFFFFF0084000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000008484000084
      8400008484000084840000848400008484000084840000848400008484000084
      84000084840000000000000000000000000000000000FFFFFF00000000000000
      0000000000000000000084000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF0084000000000000000000000000000000FFFFFF00FFFF
      FF00FFFFFF0000000000FFFFFF00FFFFFF00FFFFFF0000000000FFFFFF00FFFF
      FF00FFFFFF000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000008484000084
      8400008484000084840000848400008484000084840000848400008484000084
      84000084840000000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF0084000000FFFFFF000000000000000000FFFFFF008400
      0000840000008400000084000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000008484000084
      8400008484000084840000848400008484000084840000848400008484000084
      84000084840000000000000000000000000000000000FFFFFF00000000000000
      0000000000000000000084000000FFFFFF00FFFFFF00FFFFFF00FFFFFF008400
      0000FFFFFF008400000000000000000000000000000000000000FFFFFF00FFFF
      FF00FFFFFF0000000000FFFFFF00FFFFFF00FFFFFF0000000000FFFFFF00FFFF
      FF00FFFFFF000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000084848400000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000084848400000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF0084000000FFFFFF00FFFFFF00FFFFFF00FFFFFF008400
      0000840000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF0000000000000000000000000000000000000000000000
      00000000000000000000000000008400000000000000FFFFFF00000000000000
      0000FFFFFF000000000084000000840000008400000084000000840000008400
      0000000000000000000000000000000000000000000000000000FFFFFF00FFFF
      FF00FFFFFF0000000000FFFFFF00FFFFFF00FFFFFF0000000000FFFFFF00FFFF
      FF00FFFFFF000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000008400000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF0000000000FFFFFF00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00008400000000000000840000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000084000000FF000000FF00
      0000FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF00
      0000FF0000008400000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000840000008400000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000084000000840000008400
      0000840000008400000084000000840000008400000084000000840000008400
      0000840000008400000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000840000008400000084000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000008484
      8400848484000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000084000000840000008400
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000000000FF000000
      8400000084008484840000000000000000000000000000000000000000000000
      FF00848484000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000084000000840000008400
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000000000FF000000
      84000000840000008400848484000000000000000000000000000000FF000000
      8400000084008484840000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000084000000840000008400
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000000000FF000000
      840000008400000084000000840084848400000000000000FF00000084000000
      8400000084000000840084848400000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      FF00000084000000840000008400000084008484840000008400000084000000
      8400000084000000840084848400000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000FF000000840000008400000084000000840000008400000084000000
      8400000084008484840000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000084000000840000008400
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000FF0000008400000084000000840000008400000084000000
      8400848484000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000084000000840000008400
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000008400000084000000840000008400000084008484
      8400000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000084000000840000008400
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000FF00000084000000840000008400000084008484
      8400000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000FF0000008400000084000000840000008400000084008484
      8400000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000FF000000840000008400000084008484840000008400000084000000
      8400848484000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000084000000840000008400
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      FF0000008400000084000000840084848400000000000000FF00000084000000
      8400000084008484840000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000084000000840000008400
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      FF000000840000008400848484000000000000000000000000000000FF000000
      8400000084000000840084848400000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000084000000840000008400
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000FF000000840000000000000000000000000000000000000000000000
      FF00000084000000840000008400000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000FF00000084000000FF00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000FFFF0000FFFF0000FFFF0000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000FFFF0000FFFF0000FFFF0000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FFFF
      0000FFFF0000FFFF0000FFFF0000FFFF00000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FFFF
      0000FFFF00000000FF00FFFF0000FFFF00000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FFFF0000FFFF
      0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF000000000000000000000000
      0000000000000000000000000000000000000000000000000000FFFF0000FFFF
      0000FFFF00000000FF00FFFF0000FFFF0000FFFF000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FFFF00000000
      FF000000FF000000FF000000FF000000FF00FFFF000000000000000000000000
      0000000000000000000000000000000000000000000000000000FFFF00000000
      FF000000FF000000FF000000FF000000FF00FFFF000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FFFF0000FFFF
      0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF000000000000000000000000
      0000000000000000000000000000000000000000000000000000FFFF0000FFFF
      0000FFFF00000000FF00FFFF0000FFFF0000FFFF000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FFFF
      0000FFFF0000FFFF0000FFFF0000FFFF00000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FFFF
      0000FFFF00000000FF00FFFF0000FFFF00000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000FFFF0000FFFF0000FFFF0000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000FFFF0000FFFF0000FFFF0000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000424D3E000000000000003E000000
      2800000040000000300100000100010000000000800900000000000000000000
      000000000000000000000000FFFFFF0000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000FC00FFFFFFFFFFFFFC008003C003FFFF
      FC008003C003FDBFFC008003C003FDBFE0008003C003FDBFE0008003C003FDBF
      E0008003C003FDBFE0078003C003F1BF80078003C003E1BF80078003C003C1BF
      80078003C003C1BF801F8003C003C1BF801F8003C003E1BF801F8003C003F00F
      801FFFFFC003FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF9FF000C
      FFFFFFFFF9FF0008FFFFFFFFF3C70001BEFFFFFF73C70063BEFFFFF727FF00C3
      C1FFC1F707C701EBDDFFC3FB00C7016BEBFFC7FB01E30023EBE3CBFB03F10067
      EBDDDCF70638000FF7FBFF0F0E38000FFFE7FFFF1E38000FFFDDFFFF3F01005F
      FFE3FFFF7F83003FFFFFFFFFFFFF007FFCFFFFFFFFFFFFFFF87FFFFFFFFFFFE3
      F07FE00FFFFFFFDDE03FFFFFF3CFFFFBC31FF83FF38FBEE7E79FF11FF30FBEDD
      FFCFF39FF30FC1E3FFE7F39F8001DDFFFFF3F39F8001EBFFD4E1F39FF0CFEBFF
      D55CF39FF0CFEBFFC4DEF39FF1CFF7FFD55FE10FF3CFFFFFECE7FFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE008001FFFFFFFFFF00
      8001FFFFC003FF00C001FFFFC003FE80E0018003C003FE4090018003C003FE20
      F8018003C003FC1084018003C003FC08FE018003C003FC0781018003C003F83F
      FF818003C003F0FF80418003C003E1FFFFE18003C003C2FF80118003C00385FF
      FFF98003C0034FFFFFFFFFFFFFFF3FFFFFFFFFFFFFFFFFFFFFE0FFFFFFFFC001
      FDE4F801FFFF8031FCE4FFFF81118031E060800174438031CCE4FFFF64458001
      DDE0F80191118001DFFFFFFFFFDF8001FFFF8001FFDF8FF110FDFFFFFFFF8FF1
      B9DDF801FFFF8FF18199FFFFFFFF8FF1D3038001FFFF8FF1C39FFFFFFFFF8FF5
      E7DFFFFFFFFF8001FFFFFFFFFFFFFFFFFFFFFFFFC007FFFFC007800FBFEB800F
      BFEB800F0005800F0005800F7E31800F7E31800F7E35800F7E35800F0006800F
      0006800F7FEA800F7FEA800F8015800F8014800FC003800FC00A800FE000800F
      E001800FE000800FE007800F8007800FF007800F8007800FF003800FFFE0800F
      F803800FFFE0800FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFF7E7E7EFFFEFFFF3E3E7E7CFFFCFE0E1E1E7E78FFF8F
      C1F1E0E7E70FFF0FC3F9E067E60FFE0FC5F9E027E40FFC0FCA79E067E60FFE0F
      DC83E0E7E70FFF0FFF07E1E7E78FFF8FFFFFE3E7E7CFFFCFFFFFF7E7E7EFFFEF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF3FFCFFF001FFC00E1FF
      F7FF000F8000C0FFEE0000070000807FC7FF00030000003FFFFF00010000083F
      C7FF000000011C1FEFFF001F0003BE0FF600001F0003FF07CFFF001F0003FF83
      FFFF8FF10003FFC1C7FFFFF90FC3FFE0EFFFFF750003FFF0CE00FF8F8007FFF8
      EFFFFFFFF87FFFFDFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC007FFFFFFFF
      FFFFC007FFFFFFFFCFCFC007FBFFF3CFCFCFC007F1FFF38FE783C007F0FFF30F
      E013C007F07FF30FF023C007F03FF24FF333C007F01FF24FF873C007F03FF0CF
      F863C007F07FF0CFF841C00FF0FFF1CFFCC9C01FF1FFF3CFFFE3C03FFBFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFF8001801FE07FE01FFFFFFFFFF8FFF18F80018001F8FFF18FFFFFFFFF
      FC7FF18F8001801FFC7FF01FFFFFFFFFFE3FF18F80018001FE3FF18FFFFFFFFF
      FF1FF18F8001801FFE0FE01FFFFFFFFFFFFFFFFF80018001FFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE00FFEFFFFFFFFFF
      FFFFFFFFFCFFC003E38FC27FFCFFC003FBBFFFFF8003C003FBBFC2008003C003
      FBB7FFFF80038003FBB3DE07800380CFF831CE0780038007F83307FF800380CF
      FBB7CE0080038003FBBFDE008003C003FBBFFFFF8003C003E38FC2008003C003
      FFFFFFFF8003C003FFFFFEFFFCFFFFFFFF00FFFFFFFFFFFFFF00C007C007FFFF
      FE00C007C0078001FC00C007C007FFFFFC00C007C007A001FC00C007C0079FFF
      F800C007C0078801FB00C007C00787FFF603C007C0078401EC07C007C00783FF
      D83FC007C0078101B0FFC007C00780FF60FFC007C007804141FFC007C007803F
      87FFC007C0078011CFFFFFFFFFFFFFFFFFFFFFFFFFFFC007FFFFFFFFFFFFC007
      FFFFC003FFFFC007FFFFC003FFFFC007FE7FC003FFFFC007FC7FC003FFFFC007
      FC7F80038007C007F00F803FC00FC007E00F8001E01FC007E01F803FF03FC007
      FC7F8003F87FC007FC7FC003FCFFC007FCFFC003FEFFC007FFFFC003FFFFC007
      FFFFC003FFFFC007FFFFFFFFFFFFC007FFFFFEFFFFFFFFFFF3FFFFFFFFFFFFFF
      ED9FC27FFFFFFFFFED6FFFFFFFFFFCFFED6FC200FFFF8003F16FFFFFFFFF8003
      FD1FDE07FFFF8003FC7F9E07E0078003FEFF03FFE0078003FC7F9E00E0078003
      FD7FDE00FFFF8003F93FFFFFFFFF8003FBBFC200FFFF8003FBBFFFFFFFFF8003
      FBBFFEFFFFFF8003FFFFFFFFFFFFFCFFFFFFFFFFFFFFFFFFFFFF8003FC01FFFF
      E0078003FC01FFFFFFFF8003FC0180038001800300018003FFFF800300018003
      E007800300018003FFFF8003000180038001800300038003FFFF800300078003
      E007C1FE000F8003FFFFE3FE00FF80038001FFF501FF8003FFFFFFF303FF8003
      FFFFFFF1FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE7FFFFFFFFFF8FFFC3E7
      AAABAAAB8C01C1C3FFFBFFFF8FFFC081BEFBBEFBFFFFE001FFFBFFFFFFFFF003
      BEFBBEFB8FFFF807FFFBFFFF8C01FC0FAAABAAAB8FFFFC0FFFFBFFFFFFFFF80F
      BEFBBEFBFFFFF007FFFBFFFF8FFFE083BEFBBEFB8C01E1C1FFFBFFFF8FFFF3E1
      AAAB8003FFFFFFF1FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      AAABAAAB80038003BFFFFFFFBEFBBFFBBEFBBEFBBEFBBEFBBFFFFFFFBEFBBFFB
      BEFBBEFBBEFBBEFBBFFFFFFFBEFBBFFBAAABAAAB8003AAABBFFFFFFFBEFBBFFB
      BEFBBEFBBEFBBEFBBFFFFFFFBEFBBFFBBEFBBEFBBEFBBEFBBFFFFFFFBEFBBFFB
      AAABAAAB80038003FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCFFFCFFFFFFFF
      FFF9FFF98003AAABFFF3FFF3FFFFFEFFFFE7FFE7BEFBBEFBFFCFFFCFFFFFFEFF
      F19FF19FBEFBBEFBE03FE03FFFFFFEFFC07FC07FAAAB8003803F803FFFFFFEFF
      803F803FBEFBBEFB803F803FFFFFFEFFC07FC07FBEFBBEFBE0FFE0FFFFFFFEFF
      F1FFF1FFAAABAAABFFFFFFFFFFFFFFFF00000000000000000000000000000000
      000000000000}
  end
  object ActionList: TActionList
    Images = ImageList
    Left = 356
    Top = 206
    object WPAZoomOut1: TWPAZoomOut
      Category = 'WPT_Print'
      UseOwnCaption = True
      UseOwnImageIndex = False
      Caption = '- Zoom'
      Hint = '- Zoom'
      ImageIndex = 0
    end
    object WPAZoomIn1: TWPAZoomIn
      Category = 'WPT_Print'
      UseOwnCaption = True
      UseOwnImageIndex = False
      Caption = '+ Zoom'
      Hint = '+ Zoom'
      ImageIndex = 1
    end
    object WPAFitHeight1: TWPAFitHeight
      Category = 'WPT_Print'
      UseOwnCaption = True
      UseOwnImageIndex = False
      Caption = 'Altura da p'#225'gina'
      Hint = 'Altura da p'#225'gina'
      ImageIndex = 25
    end
    object WPAFitWidth1: TWPAFitWidth
      Category = 'WPT_Print'
      UseOwnCaption = True
      UseOwnImageIndex = False
      Caption = 'Largura da p'#225'gina'
      Hint = 'Largura da p'#225'gina'
      ImageIndex = 26
    end
    object WPAPrint1: TWPAPrint
      Category = 'WPT_Print'
      UseOwnCaption = True
      UseOwnImageIndex = False
      Caption = 'Imprimir'
      Hint = 'Imprimir'
      ImageIndex = 48
    end
    object WPAPrinterSetup1: TWPAPrinterSetup
      Category = 'WPT_Print'
      UseOwnCaption = True
      UseOwnImageIndex = False
      Caption = 'Configurar Impressora'
      Hint = 'Configurar Impressora'
      ImageIndex = 50
    end
    object WPAPriorPage1: TWPAPriorPage
      Category = 'WPT_Print'
      UseOwnCaption = True
      UseOwnImageIndex = False
      Caption = 'P'#225'gina anterior'
      Hint = 'P'#225'gina anterior'
      ImageIndex = 49
    end
    object WPANextPage1: TWPANextPage
      Category = 'WPT_Print'
      UseOwnCaption = True
      UseOwnImageIndex = False
      Caption = 'P'#225'gina seguinte'
      Hint = 'P'#225'gina seguinte'
      ImageIndex = 51
    end
    object WPAUndo1: TWPAUndo
      Category = 'WPT_Edit'
      UseOwnCaption = True
      UseOwnImageIndex = False
      Caption = 'Desfazer'
      Hint = 'Desfazer'
      ImageIndex = 44
    end
    object WPARedo1: TWPARedo
      Category = 'WPT_Edit'
      UseOwnCaption = True
      UseOwnImageIndex = False
      Caption = 'Refazer'
      Hint = 'Refazer'
      ImageIndex = 69
    end
    object WPACopy1: TWPACopy
      Category = 'WPT_Edit'
      UseOwnCaption = True
      UseOwnImageIndex = False
      Caption = 'Copiar'
      Enabled = False
      Hint = 'Copiar'
      ImageIndex = 14
    end
    object WPACut1: TWPACut
      Category = 'WPT_Edit'
      UseOwnCaption = True
      UseOwnImageIndex = False
      Caption = 'Cortar'
      Enabled = False
      Hint = 'Cortar'
      ImageIndex = 16
    end
    object WPAPaste1: TWPAPaste
      Category = 'WPT_Edit'
      UseOwnCaption = True
      UseOwnImageIndex = False
      Caption = 'Colar'
      Enabled = False
      Hint = 'Colar'
      ImageIndex = 42
    end
    object WPASearch1: TWPASearch
      Category = 'WPT_Edit'
      UseOwnCaption = True
      UseOwnImageIndex = False
      Caption = 'Procurar'
      Hint = 'Procurar'
      ImageIndex = 24
    end
    object WPAReplace1: TWPAReplace
      Category = 'WPT_Edit'
      UseOwnCaption = True
      UseOwnImageIndex = False
      Caption = 'Substituir'
      Hint = 'Substituir'
      ImageIndex = 52
    end
    object WPASellAll1: TWPASellAll
      Category = 'WPT_Edit'
      UseOwnCaption = True
      UseOwnImageIndex = False
      Caption = 'Seleccionar tudo'
      Enabled = False
      Hint = 'Seleccionar tudo'
      ImageIndex = 27
    end
    object WPAHideSelection1: TWPAHideSelection
      Category = 'WPT_Edit'
      UseOwnCaption = True
      UseOwnImageIndex = False
      Caption = 'Esconder Selec'#231#227'o'
      Enabled = False
      Hint = 'Esconder Selec'#231#227'o'
      ImageIndex = 56
    end
    object WPASpellcheck1: TWPASpellcheck
      Category = 'WPT_Edit'
      UseOwnCaption = True
      UseOwnImageIndex = False
      Caption = 'Corre'#231#227'o Ortogr'#225'fica'
      Hint = 'Corre'#231#227'o Ortogr'#225'fica'
      ImageIndex = 60
    end
    object WPASpellAsYouGo1: TWPASpellAsYouGo
      Category = 'WPT_Edit'
      UseOwnCaption = True
      UseOwnImageIndex = False
      Caption = 'Spell-As-You-Go'
      Hint = 'Spell-As-You-Go'
      ImageIndex = 76
    end
    object WPAStartThesaurus1: TWPAStartThesaurus
      Category = 'WPT_Edit'
      UseOwnCaption = True
      UseOwnImageIndex = False
      Caption = 'Dicion'#225'rio'
      Hint = 'Dicion'#225'rio'
      ImageIndex = 77
    end
    object WPADeleteText1: TWPADeleteText
      Category = 'WPT_Edit'
      UseOwnCaption = True
      UseOwnImageIndex = True
      Caption = 'Apaga texto'
      Enabled = False
      Hint = 'Apaga texto'
      ImageIndex = 68
    end
    object WPABBottom1: TWPABBottom
      Category = 'WPT_Table'
      UseOwnCaption = True
      UseOwnImageIndex = False
      Caption = 'Limite inferior'
      Hint = 'Limite inferior'
      ImageIndex = 2
    end
    object WPABRight1: TWPABRight
      Category = 'WPT_Table'
      UseOwnCaption = True
      UseOwnImageIndex = False
      Caption = 'Limite direito'
      Hint = 'Limite direito'
      ImageIndex = 8
    end
    object WPABLeft1: TWPABLeft
      Category = 'WPT_Table'
      UseOwnCaption = True
      UseOwnImageIndex = False
      Caption = 'Limite esquerdo'
      Hint = 'Limite esquerdo'
      ImageIndex = 4
    end
    object WPABTop1: TWPABTop
      Category = 'WPT_Table'
      UseOwnCaption = True
      UseOwnImageIndex = False
      Caption = 'Limite superior'
      Hint = 'Limite superior'
      ImageIndex = 9
    end
    object WPABAllOff1: TWPABAllOff
      Category = 'WPT_Table'
      UseOwnCaption = True
      UseOwnImageIndex = False
      Caption = 'Sem limites'
      Hint = 'Sem limites'
      ImageIndex = 5
    end
    object WPABAllOn1: TWPABAllOn
      Category = 'WPT_Table'
      UseOwnCaption = True
      UseOwnImageIndex = False
      Caption = 'Todos os limites'
      Enabled = False
      Hint = 'Todos os limites'
      ImageIndex = 6
    end
    object WPADelRow1: TWPADelRow
      Category = 'WPT_Table'
      UseOwnCaption = True
      UseOwnImageIndex = False
      Caption = 'Eliminar linha'
      Enabled = False
      Hint = 'Eliminar linha'
      ImageIndex = 21
    end
    object WPABInner1: TWPABInner
      Category = 'WPT_Table'
      UseOwnCaption = True
      UseOwnImageIndex = False
      Caption = 'Limite interior'
      Enabled = False
      Hint = 'Limite interior'
      ImageIndex = 3
    end
    object WPABOuter1: TWPABOuter
      Category = 'WPT_Table'
      UseOwnCaption = True
      UseOwnImageIndex = False
      Caption = 'Limite exterior'
      Hint = 'Limite exterior'
      ImageIndex = 7
    end
    object WPACreateTable1: TWPACreateTable
      Category = 'WPT_Table'
      UseOwnCaption = True
      UseOwnImageIndex = False
      Caption = 'Criar Tabela'
      Hint = 'Criar Tabela'
      ImageIndex = 15
    end
    object WPACombineCell1: TWPACombineCell
      Category = 'WPT_Table'
      UseOwnCaption = True
      UseOwnImageIndex = False
      Caption = 'Unir c'#233'lulas'
      Enabled = False
      Hint = 'Unir c'#233'lulas'
      ImageIndex = 19
    end
    object WPASplitCells1: TWPASplitCells
      Category = 'WPT_Table'
      UseOwnCaption = True
      UseOwnImageIndex = False
      Caption = 'Dividir c'#233'lulas'
      Enabled = False
      Hint = 'Dividir c'#233'lulas'
      ImageIndex = 30
    end
    object WPAInsRow1: TWPAInsRow
      Category = 'WPT_Table'
      UseOwnCaption = True
      UseOwnImageIndex = False
      Caption = 'Inserir linha'
      Enabled = False
      Hint = 'Inserir linha'
      ImageIndex = 31
    end
    object WPASelectColumn1: TWPASelectColumn
      Category = 'WPT_Table'
      UseOwnCaption = True
      UseOwnImageIndex = False
      Caption = 'Seleccionar coluna'
      Enabled = False
      Hint = 'Seleccionar coluna'
      ImageIndex = 57
    end
    object WPASelectRow1: TWPASelectRow
      Category = 'WPT_Table'
      UseOwnCaption = True
      UseOwnImageIndex = False
      Caption = 'Seleccionar linha'
      Enabled = False
      Hint = 'Seleccionar linha'
      ImageIndex = 58
    end
    object WPAInsCol1: TWPAInsCol
      Category = 'WPT_Table'
      UseOwnCaption = True
      UseOwnImageIndex = True
      Caption = 'Inserir coluna'
      Enabled = False
      Hint = 'Inserir coluna'
      ImageIndex = 65
    end
    object WPADelCol1: TWPADelCol
      Category = 'WPT_Table'
      UseOwnCaption = True
      UseOwnImageIndex = True
      Caption = 'Eliminar Coluna'
      Enabled = False
      Hint = 'Eliminar Coluna'
      ImageIndex = 66
    end
    object WPALeft1: TWPALeft
      Category = 'WPT_ParAttr'
      UseOwnCaption = True
      UseOwnImageIndex = False
      Caption = 'Esquerda'
      Checked = True
      Hint = 'Esquerda'
      ImageIndex = 35
    end
    object WPACenter1: TWPACenter
      Category = 'WPT_ParAttr'
      UseOwnCaption = True
      UseOwnImageIndex = False
      Caption = 'Centrado'
      Hint = 'Centrado'
      ImageIndex = 12
    end
    object WPARight1: TWPARight
      Category = 'WPT_ParAttr'
      UseOwnCaption = True
      UseOwnImageIndex = False
      Caption = 'Direita'
      Hint = 'Direita'
      ImageIndex = 53
    end
    object WPAJustified1: TWPAJustified
      Category = 'WPT_ParAttr'
      UseOwnCaption = True
      UseOwnImageIndex = False
      Caption = 'Justificado'
      Hint = 'Justificado'
      ImageIndex = 34
    end
    object WPABullets1: TWPABullets
      Category = 'WPT_ParAttr'
      UseOwnCaption = True
      UseOwnImageIndex = False
      Caption = 'Marcas'
      Hint = 'Marcas'
      ImageIndex = 10
    end
    object WPANumbers1: TWPANumbers
      Category = 'WPT_ParAttr'
      UseOwnCaption = True
      UseOwnImageIndex = False
      Caption = 'Numera'#231#227'o'
      Hint = 'Numera'#231#227'o'
      ImageIndex = 40
    end
    object WPADecIndent1: TWPADecIndent
      Category = 'WPT_ParAttr'
      UseOwnCaption = True
      UseOwnImageIndex = False
      Caption = 'Diminuir avan'#231'o'
      Hint = 'Diminuir avan'#231'o'
      ImageIndex = 17
    end
    object WPAIncIndent1: TWPAIncIndent
      Category = 'WPT_ParAttr'
      UseOwnCaption = True
      UseOwnImageIndex = False
      Caption = 'Aumentar avan'#231'o'
      Hint = 'Aumentar avan'#231'o'
      ImageIndex = 29
    end
    object WPAIsOutlineMode1: TWPAIsOutlineMode
      Category = 'WPT_Outlines'
      UseOwnCaption = True
      UseOwnImageIndex = False
      Caption = 'Include in Outline'
      Hint = 'Include in Outline'
      ImageIndex = 72
    end
    object WPAInOutlineUp1: TWPAInOutlineUp
      Category = 'WPT_Outlines'
      UseOwnCaption = True
      UseOwnImageIndex = False
      Caption = 'Outline Level Up'
      Hint = 'Outline Level Up'
      ImageIndex = 73
    end
    object WPAInOutlineDown1: TWPAInOutlineDown
      Category = 'WPT_Outlines'
      UseOwnCaption = True
      UseOwnImageIndex = False
      Caption = 'Outline Level Down'
      Hint = 'Outline Level Down'
      ImageIndex = 74
    end
    object WPANorm1: TWPANorm
      Category = 'WPT_CharAttr'
      UseOwnCaption = True
      UseOwnImageIndex = False
      Caption = 'Normal'
      Checked = True
      Hint = 'Normal'
      ImageIndex = 39
    end
    object WPABold1: TWPABold
      Category = 'WPT_CharAttr'
      UseOwnCaption = True
      UseOwnImageIndex = False
      Caption = 'Negrito'
      Hint = 'Negrito'
      ImageIndex = 33
    end
    object WPAItalic1: TWPAItalic
      Category = 'WPT_CharAttr'
      UseOwnCaption = True
      UseOwnImageIndex = False
      Caption = 'It'#225'lico'
      Hint = 'It'#225'lico'
      ImageIndex = 32
    end
    object WPAProtected1: TWPAProtected
      Category = 'WPT_CharAttr'
      UseOwnCaption = True
      UseOwnImageIndex = False
      Caption = 'Protegido'
      Hint = 'Protegido'
      ImageIndex = 36
    end
    object WPAHidden1: TWPAHidden
      Category = 'WPT_CharAttr'
      UseOwnCaption = True
      UseOwnImageIndex = False
      Caption = 'Escondido'
      Hint = 'Escondido'
      ImageIndex = 28
    end
    object WPARTFCode1: TWPARTFCode
      Category = 'WPT_CharAttr'
      UseOwnCaption = True
      UseOwnImageIndex = False
      Caption = 'C'#243'digo RTF'
      Hint = 'C'#243'digo RTF'
      ImageIndex = 54
    end
    object WPAUnderline1: TWPAUnderline
      Category = 'WPT_CharAttr'
      UseOwnCaption = True
      UseOwnImageIndex = False
      Caption = 'Sublinhado'
      Hint = 'Sublinhado'
      ImageIndex = 61
    end
    object WPAStrikeout1: TWPAStrikeout
      Category = 'WPT_CharAttr'
      UseOwnCaption = True
      UseOwnImageIndex = False
      Caption = 'Riscado'
      Hint = 'Riscado'
      ImageIndex = 62
    end
    object WPASubscript1: TWPASubscript
      Category = 'WPT_CharAttr'
      UseOwnCaption = True
      UseOwnImageIndex = False
      Caption = 'Inferior '#224' linha'
      Hint = 'Inferior '#224' linha'
      ImageIndex = 63
    end
    object WPASuperscript1: TWPASuperscript
      Category = 'WPT_CharAttr'
      UseOwnCaption = True
      UseOwnImageIndex = False
      Caption = 'Superior '#224' linha'
      Hint = 'Superior '#224' linha'
      ImageIndex = 64
    end
    object WPAOpen1: TWPAOpen
      Category = 'WPT_File'
      UseOwnCaption = True
      UseOwnImageIndex = False
      Caption = 'Abrir'
      Hint = 'Abrir'
      ImageIndex = 41
    end
    object WPASave1: TWPASave
      Category = 'WPT_File'
      UseOwnCaption = True
      UseOwnImageIndex = False
      Caption = 'Gravar'
      Hint = 'Gravar'
      ImageIndex = 55
    end
    object WPASair1: TWPAExit
      Category = 'WPT_File'
      UseOwnCaption = True
      UseOwnImageIndex = False
      Caption = 'Sair'
      Hint = 'Sair'
      ImageIndex = 23
    end
    object WPAClose1: TWPAClose
      Category = 'WPT_File'
      UseOwnCaption = True
      UseOwnImageIndex = False
      Caption = 'Fechar'
      Hint = 'Fechar'
      ImageIndex = 13
    end
    object WPANovo1: TWPANew
      Category = 'WPT_File'
      UseOwnCaption = True
      UseOwnImageIndex = False
      Caption = 'Novo'
      Hint = 'Novo'
      ImageIndex = 37
    end
    object WPACancel1: TWPACancel
      Category = 'WPT_Data'
      UseOwnCaption = True
      UseOwnImageIndex = False
      Caption = 'Cancelar'
      Hint = 'Cancelar'
      ImageIndex = 11
    end
    object WPADelete1: TWPADelete
      Category = 'WPT_Data'
      UseOwnCaption = True
      UseOwnImageIndex = False
      Caption = 'Apagar'
      Hint = 'Apagar'
      ImageIndex = 18
    end
    object WPAAdd1: TWPAAdd
      Category = 'WPT_Data'
      UseOwnCaption = True
      UseOwnImageIndex = False
      Caption = 'Adicionar'
      Hint = 'Adicionar'
      ImageIndex = 20
    end
    object WPAEdit1: TWPAEdit
      Category = 'WPT_Data'
      UseOwnCaption = True
      UseOwnImageIndex = False
      Caption = 'Editar'
      Hint = 'Editar'
      ImageIndex = 22
    end
    object WPANext1: TWPANext
      Category = 'WPT_Data'
      UseOwnCaption = True
      UseOwnImageIndex = False
      Caption = 'Seguinte'
      Hint = 'Seguinte'
      ImageIndex = 38
    end
    object WPABack1: TWPABack
      Category = 'WPT_Data'
      UseOwnCaption = True
      UseOwnImageIndex = False
      Caption = 'Anterior'
      Hint = 'Anterior'
      ImageIndex = 47
    end
    object WPAOK1: TWPAOK
      Category = 'WPT_Data'
      UseOwnCaption = True
      UseOwnImageIndex = False
      Caption = 'Gravar'
      Hint = 'Gravar'
      ImageIndex = 43
    end
    object WPAToEnd1: TWPAToEnd
      Category = 'WPT_Data'
      UseOwnCaption = True
      UseOwnImageIndex = False
      Caption = 'Fim'
      Hint = 'Fim'
      ImageIndex = 45
    end
    object WPAToStart1: TWPAToStart
      Category = 'WPT_Data'
      UseOwnCaption = True
      UseOwnImageIndex = False
      Caption = 'Inicio'
      Hint = 'Inicio'
      ImageIndex = 46
    end
    object WPAInsertField1: TWPAInsertField
      Category = 'WPT_WithParam'
      UseOwnCaption = True
      UseOwnImageIndex = True
      Caption = 'Inserir Campo'
      Hint = 'Inserir Campo'
      ImageIndex = 70
    end
    object WPAEditHyperlink1: TWPAEditHyperlink
      Category = 'WPT_WithParam'
      UseOwnCaption = False
      UseOwnImageIndex = False
      Caption = 'Edit Hyperlink'
      Hint = 'Edit Hyperlink'
      ImageIndex = 75
    end
    object WPAInsertNumberPages: TWPAInsertNumber
      Category = 'WPT_WithParam'
      UseOwnCaption = True
      UseOwnImageIndex = False
      Caption = 'N'#250'mero de P'#225'ginas'
      Hint = 'N'#250'mero de P'#225'ginas'
      ImageIndex = 70
      FieldType = wpNumPages
    end
    object WPAInsertNumberDate: TWPAInsertNumber
      Category = 'WPT_WithParam'
      UseOwnCaption = True
      UseOwnImageIndex = False
      Caption = 'Data'
      Hint = 'Data'
      ImageIndex = 70
      FieldType = wpoDate
    end
    object WPAInsertNumberNextPage: TWPAInsertNumber
      Category = 'WPT_WithParam'
      UseOwnCaption = True
      UseOwnImageIndex = False
      Caption = 'P'#225'gina Seguinte'
      Hint = 'P'#225'gina Seguinte'
      ImageIndex = 70
      FieldType = wpoNextPage
    end
    object WPAInsertNumberPriorPage: TWPAInsertNumber
      Category = 'WPT_WithParam'
      UseOwnCaption = True
      UseOwnImageIndex = False
      Caption = 'P'#225'gina Anterior'
      Hint = 'P'#225'gina Anterior'
      ImageIndex = 70
      FieldType = wpoPriorPage
    end
    object WPAInsertNumberHora: TWPAInsertNumber
      Category = 'WPT_WithParam'
      UseOwnCaption = True
      UseOwnImageIndex = False
      Caption = 'Hora'
      Hint = 'Hora'
      ImageIndex = 70
      FieldType = wpoTime
    end
    object WPAInsertNumberPageNumber: TWPAInsertNumber
      Category = 'WPT_WithParam'
      UseOwnCaption = False
      UseOwnImageIndex = False
      Caption = 'Insert Number'
      Hint = 'Insert Number'
      ImageIndex = 70
      FieldType = wpoPageNumber
    end
    object ActionInserirImagemFundo: TAction
      Category = 'Inserir'
      Caption = 'Imagem de fundo'
      OnExecute = ActionInserirImagemFundoExecute
      OnUpdate = ActionInserirImagemFundoUpdate
    end
    object ActionBarradeFerramentasPadrao: TAction
      Tag = 1
      Category = 'Barra de Ferramentas'
      AutoCheck = True
      Caption = 'Padr'#227'o'
      OnExecute = ActionBarradeFerramentasPadraoExecute
      OnUpdate = ActionBarradeFerramentasPadraoUpdate
    end
    object ActionBarradeFerramentasTabelas: TAction
      Tag = 2
      Category = 'Barra de Ferramentas'
      AutoCheck = True
      Caption = 'Tabelas'
      OnExecute = ActionBarradeFerramentasPadraoExecute
      OnUpdate = ActionBarradeFerramentasPadraoUpdate
    end
    object ActionBarradeFerramentasTexto: TAction
      Tag = 3
      Category = 'Barra de Ferramentas'
      AutoCheck = True
      Caption = 'Texto'
      OnExecute = ActionBarradeFerramentasPadraoExecute
      OnUpdate = ActionBarradeFerramentasPadraoUpdate
    end
    object ActionBarradeFerramentasCampos: TAction
      Tag = 4
      Category = 'Barra de Ferramentas'
      AutoCheck = True
      Caption = 'Campos'
      OnExecute = ActionBarradeFerramentasPadraoExecute
      OnUpdate = ActionBarradeFerramentasPadraoUpdate
    end
    object ActionSair: TAction
      Category = 'Ficheiro'
      Caption = 'Sair'
      OnExecute = ActionSairExecute
    end
    object ActionCampoAssinalar: TAction
      Category = 'Campos'
      AutoCheck = True
      Caption = 'Assinalar Campos'
      HelpKeyword = 'Assinalar Campos'
      OnExecute = ActionCampoAssinalarExecute
      OnUpdate = ActionCampoAssinalarUpdate
    end
    object ActionPrintpreview: TAction
      Category = 'Ficheiro'
      Caption = 'Visualizar impress'#227'o'
      ImageIndex = 67
      OnExecute = ActionPrintpreviewExecute
    end
    object ActionPdfProperties: TAction
      Category = 'Ficheiro'
      Caption = 'Propriedades PDF'
      OnExecute = ActionPdfPropertiesExecute
    end
    object ActionExportToPDF: TAction
      Category = 'Ficheiro'
      Caption = 'Exportar para PDF'
      OnExecute = ActionExportToPDFExecute
    end
    object ActionOpen: TAction
      Category = 'Ficheiro'
      Caption = 'Abrir'
      ImageIndex = 41
      OnExecute = ActionOpenExecute
    end
    object ActionSave: TAction
      Category = 'Ficheiro'
      Caption = 'Gravar'
      ImageIndex = 55
      OnExecute = ActionSaveExecute
    end
    object ActionCampoDescricao: TAction
      Category = 'Campos'
      Caption = 'Descri'#231#227'o Campo'
      Checked = True
      GroupIndex = 33
      OnExecute = ActionCampoDescricaoExecute
    end
    object ActionCampoNome: TAction
      Category = 'Campos'
      Caption = 'Nome Campo'
      GroupIndex = 33
      OnExecute = ActionCampoNomeExecute
    end
    object ActionCampoValor: TAction
      Category = 'Campos'
      Caption = 'Valor do Campo'
      GroupIndex = 33
      OnExecute = ActionCampoValorExecute
      OnUpdate = ActionCampoValorUpdate
    end
    object ActionCampoInserir: TAction
      Category = 'Campos'
      Caption = 'Inserir Campo'
      OnExecute = ActionCampoInserirExecute
    end
    object ActionNovo: TAction
      Category = 'Ficheiro'
      Caption = 'Novo'
      ImageIndex = 37
      OnExecute = ActionNovoExecute
    end
  end
  object FontDialog: TFontDialog
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    Device = fdPrinter
    MinFontSize = 0
    MaxFontSize = 0
    Left = 432
    Top = 144
  end
  object OpenImagem: TOpenPictureDialog
    Left = 194
    Top = 296
  end
  object WPLanguageControl: TWPLanguageControl
    XMLParent = 'loc'
    Active = False
    AutoLoadStrings = False
    AutoSaveStrings = False
    XMLData.Data = {
      3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D227769
      6E646F77732D31323530223F3E0D0A3C6C6F633E3C50543E3C5750537472696E
      673E3C6D6544656661756C74556E69745F494E43485F6F725F434D3E434D3C2F
      6D6544656661756C74556E69745F494E43485F6F725F434D3E0D0A3C6D65556E
      6974496E63683E706F6C6567616461733C2F6D65556E6974496E63683E0D0A3C
      6D65556E6974436D3E436D3C2F6D65556E6974436D3E0D0A3C6D654465666175
      6C74436861725365743E303C2F6D6544656661756C74436861725365743E0D0A
      3C6D6546696C7465725254463E466963686569726F732052544620282A2E7274
      66297C2A2E5254463C2F6D6546696C7465725254463E0D0A3C6D6546696C7465
      7248544D4C3E466963686569726F732048544D4C20282A2E68746D2C2A2E6874
      6D6C297C2A2E48544D3B2A2E48544D4C3C2F6D6546696C74657248544D4C3E0D
      0A3C6D6546696C7465725458543E466963686569726F73206465546578746F20
      282A2E747874297C2A2E5458543C2F6D6546696C7465725458543E0D0A3C6D65
      46696C746572584D4C3E466963686569726F7320584D4C20282A2E786D6C297C
      2A2E584D4C3C2F6D6546696C746572584D4C3E0D0A3C6D6546696C7465724353
      533E466963686569726F7320646520657374696C6F7320282A2E435353297C2A
      2E4353533C2F6D6546696C7465724353533E0D0A3C6D6546696C746572414C4C
      3E546F646F73206F7320666963686569726F7320282A2E2A297C2A2E2A3C2F6D
      6546696C746572414C4C3E0D0A3C6D6546696C7465723E5254462066696C6573
      20282A2E727466297C2A2E5254467C48544D4C2066696C657320282A2E68746D
      2C2A2E68746D6C297C2A2E48544D3B2A2E48544D4C7C546578742066696C6573
      20282A2E747874297C2A2E5458547C416C6C2066696C657320282A2E2A297C2A
      2E2A3C2F6D6546696C7465723E0D0A3C6D6552656164793E50726F6E746F3C2F
      6D6552656164793E0D0A3C6D6552656164696E673E61206C6572202E2E2E3C2F
      6D6552656164696E673E0D0A3C6D6557726974696E673E612067726176617220
      2E2E2E3C2F6D6557726974696E673E0D0A3C6D65466F726D6174413E6120666F
      726D61746172202E2E2E3C2F6D65466F726D6174413E0D0A3C6D65466F726D61
      74423E6120666F726D61746172202E2E2E3C2F6D65466F726D6174423E0D0A3C
      6D65436C6561724D656D6F72793E696E696369616C697A61206D656DF3726961
      3C2F6D65436C6561724D656D6F72793E0D0A3C6D654E6F53656C656374696F6E
      3E73656D20746578746F2073656C656363696F6E61646F3C2F6D654E6F53656C
      656374696F6E3E0D0A3C6D6552696368546578743E524943483C2F6D65526963
      68546578743E0D0A3C6D65506C61696E546578743E504C41494E3C2F6D65506C
      61696E546578743E0D0A3C6D655379734572726F723E4572726F20696E746572
      6E6F3C2F6D655379734572726F723E0D0A3C6D65436C656172546162733E456C
      696D696E617220746F64617320617320746162756C61E7F565733F3C2F6D6543
      6C656172546162733E0D0A3C6D654F626A4772617068696346696C7465723E46
      6963686569726F7320646520696D6167656D20282A2E424D502C2A2E574D4629
      7C2A2E424D503B2A2E574D463C2F6D654F626A4772617068696346696C746572
      3E0D0A3C6D654F626A4772617068696346696C7465724578743E466963686569
      726F7320646520696D6167656D20282A2E424D502C2A2E574D462C2A2E4A5047
      2C2A2E474946297C2A2E424D503B2A2E574D463B2A2E4A50473B2A2E4749463C
      2F6D654F626A4772617068696346696C7465724578743E0D0A3C6D654F626A54
      65787446696C7465723E466963686569726F7320646520746578746F20282A2E
      545854297C2A2E5458543C2F6D654F626A5465787446696C7465723E0D0A3C6D
      654F626A4E6F74537570706F727465643E43616E6E6F7420757365206F746865
      72206F626A65637473207468616E206F662074797065205457504F626A656374
      2E3C2F6D654F626A4E6F74537570706F727465643E0D0A3C6D654F626A477261
      706869634E6F744C696E6B65643E4772617068696320737570706F7274207761
      73206E6F74206C696E6B65642E20506C6561736520696E636C75646520756E69
      74205750456D4F424A20746F2070726F6A6563742E3C2F6D654F626A47726170
      6869634E6F744C696E6B65643E0D0A3C6D654F626A44656C6574653E44656C65
      746520746865206F626A6563743C2F6D654F626A44656C6574653E0D0A3C6D65
      4F626A496E736572743E496E73657274206E6577206F626A6563743C2F6D654F
      626A496E736572743E0D0A3C6D65536176654368616E676564546578743E4465
      73656A61206775617264617220617320616C74657261E7F565733F3C2F6D6553
      6176654368616E676564546578743E0D0A3C6D65436C6561724368616E676564
      546578743E49676E6F72617220616C74657261E7F565733F3C2F6D65436C6561
      724368616E676564546578743E0D0A3C6D6543616E6E6F7452656E616D654669
      6C653E6EE36F20706F64652072656E6F6D656172206F20666963686569726F20
      2573213C2F6D6543616E6E6F7452656E616D6546696C653E0D0A3C6D65457272
      6F725772697465546F46696C653E4EE36F20E920706F7373ED76656C20677261
      766172206F20666963686569726F202573213C2F6D654572726F725772697465
      546F46696C653E0D0A3C6D654572726F7252656164696E6746696C653E457272
      6F2061206C6572206F20666963686569726F2573213C2F6D654572726F725265
      6164696E6746696C653E0D0A3C6D65526563757273697665546F6F6C62617255
      736167653E70726F7065727479204E657874546F6F6C42617220776173207573
      6564207265637572736976656C793C2F6D65526563757273697665546F6F6C62
      617255736167653E0D0A3C6D6557726F6E6753637265656E6D6F64653E57726F
      6E672053637265656E5265734D6F646520696E206F626A656374203C2F6D6557
      726F6E6753637265656E6D6F64653E0D0A3C6D65546578744E6F74466F756E64
      3E546578746F206EE36F20656E636F6E747261646F3C2F6D65546578744E6F74
      466F756E643E0D0A3C6D65556E646566696E6564496E73657274706F696E743E
      496E73657274706F696E74206E6F7420646566696E65642E2050726F76696465
      20746167206F72206669656C646E616D653C2F6D65556E646566696E6564496E
      73657274706F696E743E0D0A3C6D654E6F74537570706F7274656450726F7065
      7274793E546869732070726F7065727479206973206E6F742079657420737570
      706F727465643C2F6D654E6F74537570706F7274656450726F70657274793E0D
      0A3C6D655573654F6E6C794269746D6170733E506F72206661766F7220757365
      2073F3204269746D6170733C2F6D655573654F6E6C794269746D6170733E0D0A
      3C6D6557726F6E6755736167654F6646617374417070656E643E6EE36F20706F
      64652061646963696F6E617220746578746F207061726120266C743B73656C66
      2667743B3C2F6D6557726F6E6755736167654F6646617374417070656E643E0D
      0A3C6D6550616C65747465436F6D706C6574656C79557365643E546F64617320
      617320636F7265732064612070616C65746520657374E36F2061207365722075
      73616461733C2F6D6550616C65747465436F6D706C6574656C79557365643E0D
      0A3C6D65577269746572436C6173734E6F74466F756E643E546578742D577269
      74657220636C617373206E6F7420666F756E64203C2F6D65577269746572436C
      6173734E6F74466F756E643E0D0A3C6D65526561646572436C6173734E6F7446
      6F756E643E417267756D656E746F7320696E76E16C69646F73213C2F6D655265
      61646572436C6173734E6F74466F756E643E0D0A3C6D6557726F6E6741726775
      6D656E744572726F723E546578742D52656164657220636C617373206E6F7420
      666F756E64203C2F6D6557726F6E67417267756D656E744572726F723E0D0A3C
      6D65494F436C6173734572726F723E496E636F727265637420494F20436C6173
      73203A3C2F6D65494F436C6173734572726F723E0D0A3C6D654E6F7453757070
      6F727465644572726F723E4D6F646F206EE36F207375706F727461646F3C2F6D
      654E6F74537570706F727465644572726F723E0D0A3C6D657574416E793E416C
      74657261E7F565733C2F6D657574416E793E0D0A3C6D657574496E7075743E45
      6E74726164613C2F6D657574496E7075743E0D0A3C6D65757444656C65746554
      6578743E4170616761723C2F6D65757444656C657465546578743E0D0A3C6D65
      75744368616E6765417474726962757465733E416C74657261E7E36F20646520
      617472696275746F733C2F6D6575744368616E6765417474726962757465733E
      0D0A3C6D6575744368616E6765496E64656E743E496E64656E74204D6F646966
      69636174696F6E3C2F6D6575744368616E6765496E64656E743E0D0A3C6D6575
      744368616E676553706163696E673E53706163696E67204D6F64696669636174
      696F6E3C2F6D6575744368616E676553706163696E673E0D0A3C6D6575744368
      616E6765416C69676E6D656E743E416C69676E7B206D656E74204D6F64696669
      636174696F6E3C2F6D6575744368616E6765416C69676E6D656E743E0D0A3C6D
      6575744368616E6765546162733E54616273204D6F64696669636174696F6E3C
      2F6D6575744368616E6765546162733E0D0A3C6D6575744368616E6765426F72
      6465723E426F72646572204D6F64696669636174696F6E3C2F6D657574436861
      6E6765426F726465723E0D0A3C6D65757444656C65746553656C656374696F6E
      3E44656C6574696F6E3C2F6D65757444656C65746553656C656374696F6E3E0D
      0A3C6D65757444726167416E6444726F703E4472616720616E642044726F703C
      2F6D65757444726167416E6444726F703E0D0A3C6D65757450617374653E436F
      6C61723C2F6D65757450617374653E0D0A3C6D6575744368616E67655461626C
      653E416C746572617220746162656C613C2F6D6575744368616E67655461626C
      653E0D0A3C6D6575744368616E6765477261706869633E416C74657261722069
      6D6167656D3C2F6D6575744368616E6765477261706869633E0D0A3C6D657574
      4368616E6765436F64653E4368616E676520436F64653C2F6D6575744368616E
      6765436F64653E0D0A3C6D6575745570646174655374796C653E557064617465
      205374796C653C2F6D6575745570646174655374796C653E0D0A3C6D65757443
      68616E676554656D706C6174653E4368616E67652054656D706C6174653C2F6D
      6575744368616E676554656D706C6174653E0D0A3C6D657574496E7365727442
      6F6F6B6D61726B3E496E7365727420426F6F6B6D61726B3C2F6D657574496E73
      657274426F6F6B6D61726B3E0D0A3C6D657574496E7365727448797065726C69
      6E6B3E496E736572742048797065726C696E6B3C2F6D657574496E7365727448
      797065726C696E6B3E0D0A3C6D657574496E736572744669656C643E496E7365
      7274204669656C643C2F6D657574496E736572744669656C643E0D0A3C6D6544
      6961416C4C6566743E45737175657264613C2F6D65446961416C4C6566743E0D
      0A3C6D65446961416C43656E7465723E43656E747261646F3C2F6D6544696141
      6C43656E7465723E0D0A3C6D65446961416C52696768743E446972656974613C
      2F6D65446961416C52696768743E0D0A3C6D65446961416C4A75737469666965
      643E4A7573746966696361646F3C2F6D65446961416C4A75737469666965643E
      0D0A3C6D654469615965733E53696D3C2F6D654469615965733E0D0A3C6D6544
      69614E6F3E4EE36F3C2F6D654469614E6F3E0D0A3C6D65546B4C6566743E4573
      7175657264613C2F6D65546B4C6566743E0D0A3C6D65546B43656E7465723E44
      6972656974613C2F6D65546B43656E7465723E0D0A3C6D65546B52696768743E
      43656E747261646F3C2F6D65546B52696768743E0D0A3C6D65546B446563696D
      616C3E44E963696D616C3C2F6D65546B446563696D616C3E0D0A3C6D65537061
      63696E674D756C7469706C653E6D756C7469706C6F3C2F6D6553706163696E67
      4D756C7469706C653E0D0A3C6D6553706163696E6741744C656173743E6E6F20
      6D696E696D6F3C2F6D6553706163696E6741744C656173743E0D0A3C6D655370
      6163696E6745786163743E6578616374616D656E74653C2F6D6553706163696E
      6745786163743E0D0A3C6D655061706572437573746F6D3E437573746F6D2053
      697A653C2F6D655061706572437573746F6D3E0D0A3C6D6557726F6E67466F72
      6D61743E46696C65206861732077726F6E6720666F726D6174213C2F6D655772
      6F6E67466F726D61743E0D0A3C6D655265706F727454656D706C617465457272
      3E4572726F7220696E205265706F72742054656D706C617465213C2F6D655265
      706F727454656D706C6174654572723E0D0A3C2F5750537472696E673E0D0A3C
      5750416374696F6E3E2020202020202020203C7770615A6F6F6D4F757420433D
      224D656E6F73207A6F6F6D2220483D224D656E6F73207A6F6F6D222F3E3C7770
      6142426F74746F6D20433D22426F726461207375706572696F722220483D2242
      6F726461207375706572696F72222F3E3C77706142496E6E657220433D22426F
      72646120696E666572696F722220483D22426F72646120696E666572696F7222
      2F3E3C77706142416C6C4F666620433D2253656D20626F7264612220483D2253
      656D0D0A626F726461222F3E3C77706142416C6C4F6E20433D22546F64617320
      617320626F726461732220483D22546F64617320617320626F72646173222F3E
      3C77706142526967687420433D22426F72646120646972656974612220483D22
      426F7264612064697265697461222F3E3C77706142546F7020433D22426F7264
      61207375706572696F722220483D22426F7264610D0A7375706572696F72222F
      3E3C77706142756C6C65747320433D224D61726361646F7265732220483D224D
      61726361646F726573222F3E3C77706143616E63656C20433D2243616E63656C
      612220483D2243616E63656C61222F3E3C77706143656E74657220433D224365
      6E7472616C697A61646F2220483D2243656E7472616C697A61646F222F3E3C77
      7061436C6F736520433D224665636861722220483D22466563686172223E2020
      202020202020203C2F777061436C6F73653E0D0A3C777061436F707920433D22
      436F706961722220483D22436F70696172222F3E3C7770614372656174655461
      626C6520433D22496E736572697220746162656C612220483D22496E73657269
      720D0A746162656C61222F3E3C77706143757420433D225265636F7274617222
      20483D225265636F72746172222F3E3C777061446563496E64656E7420433D22
      4EED76656C0D0A616E746572696F722220483D224EED76656C20616E74657269
      6F72222F3E3C77706144656C65746520433D224578636C7569722220483D2245
      78636C756972222F3E3C777061436F6D62696E6543656C6C20433D224D657363
      6C61722063E96C756C61732220483D224D6573636C61720D0A63E96C756C6173
      222F3E3C77706141646420433D2241646963696F6E61722220483D2241646963
      696F6E6172222F3E3C77706144656C526F7720433D224578636C7569720D0A6C
      696E68612220483D224578636C756972206C696E6861222F3E3C777061456469
      7420433D224564697461722220483D22456469746172222F3E3C777061457869
      7420433D22536169722220483D2253616972222F3E3C77706153656172636820
      433D224C6F63616C697A61722220483D224C6F63616C697A6172222F3E3C7770
      61466974576964746820433D22416A75737461722061206C6172677572612064
      612070E167696E612220483D22416A757374617220610D0A6C61726775726120
      64612070E167696E61222F3E3C77706153656C6C416C6C20433D2253656C6563
      696F6E6172207475646F2220483D2253656C6563696F6E61720D0A7475646F22
      2F3E3C77706148696464656E20433D224573636F6E6469646F2220483D224573
      636F6E6469646F222F3E3C777061496E63496E64656E7420433D225072F37869
      6D6F0D0A6EED76656C2220483D225072F378696D6F206EED76656C222F3E3C77
      706153706C697443656C6C7320433D22446976696469722063E96C756C612220
      483D22446976696469720D0A63E96C756C61222F3E3C777061496E73526F7720
      433D22496E7365726972206C696E68612220483D22496E7365726972206C696E
      6861222F3E3C7770614974616C696320433D224974E16C69636F2220483D2249
      74E16C69636F222F3E3C777061426F6C6420433D224E65677269746F2220483D
      224E65677269746F222F3E3C7770614A757374696669656420433D224A757374
      6966696361646F2220483D224A7573746966696361646F222F3E3C7770614C65
      667420433D22416C696E68616D656E746F20722065737175657264612220483D
      22416C696E68616D656E746F2072206573717565726461222F3E3C7770615072
      6F74656374656420433D2250726F74656769646F2220483D2250726F74656769
      646F222F3E3C7770614E657720433D224E6F766F2220483D224E6F766F222F3E
      3C7770614E65787420433D225072F378696D6F2220483D225072F378696D6F22
      2F3E3C7770614E6F726D20433D224E6F726D616C2220483D224E6F726D616C22
      2F3E3C7770614E756D6265727320433D224E756D657261646F7265732220483D
      224E756D657261646F726573222F3E3C7770614F70656E20433D224162726972
      2220483D224162726972222F3E3C777061506173746520433D22436F6C617222
      20483D22436F6C6172222F3E3C7770614F4B20433D22417475616C697A617222
      20483D22417475616C697A6172222F3E3C777061556E646F20433D2244657366
      617A65722220483D2244657366617A6572222F3E3C777061546F456E6420433D
      2250617261206F2066696D2220483D2250617261206F2066696D222F3E3C7770
      614261636B20433D22416E746572696F722220483D22416E746572696F72222F
      3E3C7770615072696E7420433D22496D7072696D69722220483D22496D707269
      6D6972222F3E3C7770614E6578745061676520433D225072F378696D612070E1
      67696E612220483D225072F378696D610D0A70E167696E61222F3E3C77706152
      65706C61636520433D22537562737469747569722220483D2253756273746974
      756972222F3E3C7770615361766520433D2253616C7661722220483D2253616C
      766172222F3E3C7770614869646553656C656374696F6E20433D224573636F6E
      6465722073656C65E7616F2220483D224573636F6E6465720D0A73656C65E761
      6F222F3E3C77706153656C656374436F6C756D6E20433D2253656C6563696F6E
      617220636F6C756E612220483D2253656C6563696F6E61720D0A636F6C756E61
      222F3E3C77706153656C656374526F7720433D2253656C6563696E6172206C69
      6E68612220483D2253656C6563696E61720D0A6C696E6861222F3E3C77706146
      696E644E65787420433D224C6F63616C697A6172207072F378696D6F2220483D
      224C6F63616C697A61720D0A7072F378696D6F222F3E3C7770615370656C6C63
      6865636B20433D225665726966696361E7616F206F72746F6772E16669636122
      20483D225665726966696361E7616F0D0A6F72746F6772E166696361222F3E3C
      777061556E6465726C696E6520433D225375626C696E6861646F2220483D2253
      75626C696E6861646F222F3E3C777061537472696B656F757420433D22546163
      6861646F2220483D225461636861646F222F3E3C777061537562736372697074
      20433D2253756273637269746F2220483D2253756273637269746F222F3E3C77
      7061537570657273637269707420433D22536F62726573637269746F2220483D
      22536F62726573637269746F222F3E3C777061496E73436F6C20433D22496E73
      6572697220636F6C756E612220483D22496E73657269720D0A636F6C756E6122
      2F3E3C77706144656C436F6C20433D224578636C75697220636F6C756E612220
      483D224578636C7569720D0A636F6C756E61222F3E3C7770615072696E744469
      616C6F6720433D22496D7072696D69722220483D22496D7072696D6972222F3E
      3C7770615265646F20433D22526566617A65722220483D22526566617A657222
      2F3E3C777061496E736572744E756D62657220433D22496E7365726972206EFA
      6D65726F2064652070E167696E612220483D22496E73657269720D0A6EFA6D65
      726F2064652070E167696E61222F3E3C776170496E736572744669656C642043
      3D22496E73657269722063616D706F2220483D22496E73657269720D0A63616D
      706F222F3E3C77706149734F75746C696E6520433D22496E736572697220656D
      206E6976656C616D656E746F2220483D22496E736572697220656D0D0A6E6976
      656C616D656E746F222F3E3C7770614F75746C696E65557020433D224E697665
      6C616D656E746F206163696D612220483D224E6976656C616D656E746F0D0A61
      63696D61222F3E3C7770614F75746C696E65446F776E20433D224E6976656C61
      6D656E746F2061626169786F2220483D224E6976656C616D656E746F0D0A6162
      6169786F222F3E3C7770614564697448797065726C696E6B20433D2245646974
      61722068797065726C696E6B2220483D224564697461720D0A68797065726C69
      6E6B222F3E3C777061466F6E7453656C656374696F6E20433D224E6F6D652064
      6120666F6E74652220483D224E6F6D652064610D0A666F6E7465222F3E3C7770
      61466F6E7453697A6553656C656374696F6E20433D2254616D616E686F206461
      20666F6E74652220483D2254616D616E686F2064610D0A666F6E7465222F3E3C
      777061466F6E74436F6C6F7253656C656374696F6E20433D22436F7220646120
      666F6E74652220483D22436F722064610D0A666F6E7465222F3E3C777061466F
      6E74424B436F6C6F7253656C656374696F6E20433D22436F722064652066756E
      646F2220483D22436F722064650D0A66756E646F222F3E3C777061506172436F
      6C6F7253656C656374696F6E20433D22436F722064652066756E646F20646F20
      706172E1677261666F2220483D22436F722064650D0A66756E646F20646F2070
      6172E1677261666F222F3E3C7770615061725374796C6553656C656374696F6E
      20433D22457374696C6F2220483D22457374696C6F222F3E3C2F575041637469
      6F6E3E0D0A3C575054446C673E2020202020202020203C57505374796C654465
      66696E6974696F6E20433D22457374696C6F73222043533D2231223E20202020
      20202020202020203C6C616250726576696577466F6E7420433D225669737561
      6C697A61E7616F202D0D0A466F6E7465223E2020202020202020203C2F6C6162
      50726576696577466F6E743E0D0A3C6C61624E616D6520433D224E6F6D65222F
      3E3C6C616242617365644F6E20433D224261736561646F20656D222F3E3C4465
      6C5374796C6520483D224578636C756972206F0D0A657374696C6F222F3E3C4C
      6F61645374796C65536865657420483D224C657220756D20666963686569726F
      20646520657374696C6F73222F3E3C62746E4F6B20433D2226616D703B4F6B22
      2F3E3C62746E43616E63656C20433D2226616D703B26616D703B43616E63656C
      6172222F3E3C62746E4368616E67655374796C6520433D2226616D703B416C74
      657261722220483D22416C7465726172206F0D0A416C746572617220756D2065
      7374696C6F222F3E3C2F57505374796C65446566696E6974696F6E3E0D0A3C57
      504F6E655374796C65446566696E6974696F6E20433D22416C74657261722065
      7374696C6F222043533D2231223E2020202020202020202020203C6C61624261
      7365644F6E20433D2226616D703B4261736561646F656D222F3E3C6C61624E65
      78745374796C6520433D225072F326616D703B78696D6F20657374696C6F222F
      3E3C6C6162466F6E7420433D22466F6E26616D703B7465222F3E3C6C6162436F
      6C6F727320433D22436F26616D703B726573222F3E3C6C61624974616C696320
      433D2226616D703B4974E16C69636F222F3E3C6C616249734F75746C696E6520
      433D22C96E697626616D703B656C61646F222F3E3C6C61624B65657054657874
      546F657468657220433D2272657365727661646F222F3E3C6C61624973436861
      7261637465725374796C6520433D2272657365727661646F222F3E3C62746E4F
      6B20433D2226616D703B4F6B222F3E3C2F57504F6E655374796C65446566696E
      6974696F6E3E0D0A3C575050726576696577466F726D20433D22496D7072696D
      69722D56697375616C697A6172222043533D2231223E20202020202020202020
      20203C506167654C6162656C20433D2231222F3E3C5A6F6F6D4C6162656C2043
      3D2231303025222F3E3C62746E4578697420483D22466563686172222F3E3C62
      746E46756C6C5061676520483D224578696269722070E167696E610D0A696E74
      65697261222F3E3C62746E446F75626C655061676520483D2245786962697220
      647561732070E167696E6173222F3E3C62746E5A6F6F6D4F757420483D224D65
      6E6F73207A6F6F6D222F3E3C62746E5A6F6F6D496E20483D224D6169730D0A7A
      6F6F6D222F3E3C62746E507265765061676520483D2250E167696E6120616E74
      6572696F72222F3E3C62746E4E6578745061676520483D225072F378696D610D
      0A70E167696E61222F3E3C62746E5072696E7420483D22496D7072696D697222
      2F3E3C62746E5072696E74536574757020483D22436F6E666967757261E7616F
      2064610D0A696D70726573736F7261222F3E3C62746E536176654578706F7274
      20483D22477261766172206172717569766F222F3E3C2F575050726576696577
      466F726D3E0D0A3C57505061676550726F7020433D224C61796F757420646120
      70E167696E61222043533D2231223E2020202020202020202020203C50617065
      7253697A6520433D2254616D616E686F20646F0D0A706170656C222F3E3C6C61
      62576964746820433D2226616D703B4C617267757261222F3E3C4F7269656E74
      6174696F6E20433D224F7269656E7461E7616F222049303D22526526616D703B
      747261746F222049313D22526526616D703B747261746F222F3E3C4D61726769
      6E7320433D224D617267656E73222F3E3C6C6162426F74746F6D20433D224126
      616D703B626169786F222F3E3C6C6162526967687420433D2226616D703B4469
      7265697461222F3E3C466F6F7465724D61726720433D2226616D703B526F6461
      70E9222F3E3C62746E43616E63656C20433D2226616D703B43616E63656C6172
      222F3E3C2F57505061676550726F703E0D0A3C57505061726167726170685072
      6F7020433D22466F726D6174617220706172E1677261666F222043533D223122
      3E2020202020202020202020203C6C61624C65667420433D2226616D703B4573
      717565726461222F3E3C6C61624265666F726520433D224126616D703B6E7465
      73222F3E3C6C6162416674657220433D2244657026616D703B6F6973222F3E3C
      6C616256616C756520433D2226616D703B56616C6F72222F3E3C6C6162496E64
      656E7420433D22526563756F222F3E3C4275744F4B20433D2226616D703B4F4B
      222F3E3C42757455706461746520433D2226616D703B41706C69636172222F3E
      3C2F575050617261677261706850726F703E0D0A3C5750506172616772617068
      426F726420433D22426F72646173206520736F6D627265616D656E746F222043
      533D2231223E2020202020202020202020203C6472426F7820433D2226616D70
      3B446573656E686172206361697861222F3E3C62746E4F6B20433D2226616D70
      3B4F6B222F3E3C62746E55706461746520433D2226616D703B41706C69636172
      222F3E3C6C6162576964746820433D2226616D703B4C617267757261222F3E3C
      4E646F75626C6520433D224C696E686120647526616D703B706C61222F3E3C44
      6F7474656420433D224C696E686126616D703B706F6E74696C68616461222F3E
      3C2F5750506172616772617068426F72643E0D0A3C57505461624469616C6F67
      20433D22546162756C61E7616F222043533D2231223E20202020202020202020
      20203C6C616244656661756C7454616220433D22546162756C61E7616F26616D
      703B70616472E36F3A222F3E3C62746E44656C65746520433D2226616D703B45
      78636C756972222F3E3C62746E44656C657465416C6C20433D224578636C7569
      7226616D703B746F646173222F3E3C62746E4F6B20433D2226616D703B4F6B22
      2F3E3C416C69676E6D656E7447726F757020433D2220416C696E68616D656E74
      6F20222049303D224526616D703B73717565726461222049313D224573717565
      726461222049323D22436526616D703B6E747261646F222049333D2244E96369
      26616D703B6D616C222F3E3C62746E496E7365727420433D2226616D703B4164
      6963696F6E6172222F3E3C2F57505461624469616C6F673E0D0A3C575053796D
      626F6C4469616C6F6720433D2253ED6D626F6C6F73222043533D2231223E2020
      202020202020202020203C6C6162466F6E7420433D22466F6E7465222F3E3C62
      746E43616E63656C20433D2243616E63656C6172222F3E3C4F4B427574746F6E
      20433D224F4B222F3E3C2F575053796D626F6C4469616C6F673E0D0A3C575054
      61626C654469616C6F6720433D22496E736572697220746162656C6122204353
      3D2231223E2020202020202020202020203C6C6162436F6C756D6E7320433D22
      4EFA6D65726F2064650D0A636F6C756E61733A222F3E3C6C6162526F77732043
      3D224EFA6D65726F206465206C696E6861733A222F3E3C6C6162576964746820
      433D224C6172677572613A222F3E3C6C6162426F7264657220433D22426F7264
      61733A222F3E3C62746E43616E63656C20433D2243616E63656C6172222F3E3C
      2F57505461626C654469616C6F673E0D0A3C575042756C6C65744469616C6F67
      20433D224D61726361646F726573222043533D2231223E202020202020202020
      2020203C62746E43616E63656C20433D2243616E63656C6172222F3E3C2F5750
      42756C6C65744469616C6F673E0D0A3C2F575054446C673E0D0A3C2F50543E0D
      0A3C44453E2020202020203C5750416374696F6E3E2020202020202020203C77
      70615A6F6F6D4F757420433D225A6F6F6D202D2220483D22486572617573207A
      6F6F6D656E222F3E3C7770615A6F6F6D496E20433D225A6F6F6D202B2220483D
      2248696E65696E207A6F6F6D656E222F3E3C7770615072696F72506167652043
      3D22566F726865726967652053656974652220483D22566F7268657269676520
      5365697465222F3E3C77706146697448656967687420433D2253656974652065
      696E70617373656E2220483D2253656974652065696E70617373656E20285A6F
      6F6D29222F3E3C777061466974576964746820433D2253656974656E62726569
      74652065696E70617373656E2220483D2253656974656E627265697465206569
      6E70617373656E20285A6F6F6D29222F3E3C7770614E6578745061676520433D
      224EE463687374652053656974652220483D224EE46368737465205365697465
      222F3E3C7770614372656174655461626C6520433D22546162656C6C65206572
      7374656C6C656E2220483D22546162656C6C6520696E746572616B7469762065
      727374656C6C656E222F3E3C77706142416C6C4F666620433D224B65696E2052
      61686D656E2220483D22416C6C65205261686D656E206162736368616C74656E
      222F3E3C77706142416C6C4F6E20433D22416C6C65205261686D656E2220483D
      22416C6C65205261686D656E2065696E736368616C74656E222F3E3C77706142
      426F74746F6D20433D225261686D656E20756E74656E2220483D22556E746572
      6572205261686D656E2065696E2F617573222F3E3C77706142546F7020433D22
      5261686D656E206F62656E2220483D224F6265726572205261686D656E206569
      6E2F617573222F3E3C777061424C65667420433D225261686D656E206C696E6B
      732220483D224C696E6B6572205261686D656E2065696E2F617573222F3E3C77
      706142526967687420433D225261686D656E207265636874732220483D225265
      6368746572205261686D656E2065696E2F617573222F3E3C77706142496E6E65
      7220433D225261686D656E20696E6E656E2220483D22496E6E65726520526168
      6D656E2065696E2F617573222F3E3C777061424F7574657220433D225261686D
      656E206175DF656E2220483D22C475DF657265205261686D656E2065696E7363
      68616C74656E222F3E3C777061436F6D62696E6543656C6C20433D225A656C6C
      656E2076657262696E64656E2220483D2256657262696E6465205A656C6C656E
      20686F72697A6F6E74616C222F3E3C77706153706C697443656C6C7320433D22
      5A656C6C656E207465696C656E2220483D224D61726B6965727465205A656C6C
      656E20696E207A776569206175667370616C74656E222F3E3C77706144656C52
      6F7720433D225A65696C65206CF6736368656E2220483D224CF6736368652054
      6162656C6C656E205A65696C65222F3E3C777061496E73526F7720433D225A65
      696C652065696E66FC67656E2220483D225A65696C652065696E66FC67656E22
      2F3E3C77706153656C656374436F6C756D6E20433D225370616C746520617573
      77E4686C656E2220483D225370616C74652061757377E4686C656E222F3E3C77
      706153656C656374526F7720433D225A65696C652061757377E4686C656E2220
      483D225A65696C652061757377E4686C656E222F3E3C777061496E73436F6C20
      433D225370616C74652065696E66FC67656E2220483D225370616C7465206569
      6E66FC67656E222F3E3C77706144656C436F6C20433D225370616C7465204CF6
      736368656E2220483D225370616C7465206CF6736368656E222F3E3C77706143
      6C6F736520433D225363686C6965DF656E2220483D225363686C6965DF656E22
      2F3E3C7770614578697420433D224265656E64656E2220483D224265656E6465
      6E222F3E3C7770614E657720433D224E6575657220546578742220483D225465
      7874206CF6736368656E20756E64206E6575222F3E3C7770614F70656E20433D
      22446174656920F666666E656E2220483D22D666666E65742054657874646174
      6569222F3E3C7770615361766520433D225369636865726E2220483D22546578
      7420616273706569636865726E222F3E3C7770615072696E7420433D22447275
      636B656E2220483D22447275636B656E222F3E3C7770615072696E744469616C
      6F6720433D22447275636B656E202E2E2E2220483D22447275636B204469616C
      6F6720617566727566656E222F3E3C7770615072696E74657253657475702043
      3D22447275636B65722065696E7269636874656E202E2E2E2220483D22447275
      636B65722065696E7269636874656E222F3E3C77706143656E74657220433D22
      54657874207A656E7472696572656E2220483D2254657874207A656E74726965
      72656E222F3E3C7770614A757374696669656420433D22426C6F636B7361747A
      2220483D22546578742062656964736569746967206175737269636874656E22
      2F3E3C7770614C65667420433D224C696E6B7362FC6E6469672220483D225465
      7874206C696E6B7362FC6E646967206175737269636874656E222F3E3C777061
      526967687420433D2252656368747362FC6E6469672220483D22546578742072
      656368747362FC6E646967206175737269636874656E222F3E3C77706153656C
      6C416C6C20433D22416C6C65732061757377E4686C656E2220483D2247657361
      6D74656E20546578742061757377E4686C656E222F3E3C777061486964655365
      6C656374696F6E20433D224175737761686C206162736368616C74656E222048
      3D22546578746175737761686C206162736368616C74656E222F3E3C77706143
      6F707920433D224B6F70696572656E2220483D225465787420696E73204B6C65
      6D6D6272657474206B6F70696572656E222F3E3C77706143757420433D224175
      737363686E656964656E2220483D225465787420696E73204B6C656D6D627265
      7474206B6F70696572656E2C2064616E6E206CF6736368656E222F3E3C777061
      506173746520433D2245696E66FC67656E2220483D22546578742065696E66FC
      67656E222F3E3C77706144656C6574655465787420433D224CF6736368652054
      6578742220483D224CF6736368652054657874222F3E3C7770615265646F2043
      3D2257696465727566656E2220483D2257696465727566656E222F3E3C777061
      53656172636820433D2253756368656E202E2E2E2220483D2253756368652054
      657874222F3E3C7770615265706C61636520433D2245727365747A656E222048
      3D22537563686520756E642045727365747A65222F3E3C777061556E646F2043
      3D2252FC636B67E46E6769672220483D2252FC636B67E46E6769672028554E44
      4F29222F3E3C7770615370656C6C4173596F75476F20433D225370656C6C2D41
      732D596F752D476F2220483D225370656C6C2D41732D596F752D476F222F3E3C
      777061537461727454686573617572757320433D225468657361757275732220
      483D22546865736175727573222F3E3C77706142756C6C65747320433D224175
      667AE4686C756E672065696E2F6175732220483D224175667AE4686C756E6773
      7A65696368656E20756D736368616C74656E222F3E3C7770614E756D62657273
      20433D224E756D6D6572696572756E672065696E2F6175732220483D224E756D
      6D6572696572756E6720756D736368616C74656E222F3E3C777061446563496E
      64656E7420433D2241757372FC636B656E2220483D224E756D6D657269657275
      6E67736562656E652076657272696E6765726E20627A772E2061757372FC636B
      656E222F3E3C777061496E63496E64656E7420433D22456E72FC636B656E2220
      483D224E756D6D6572696572756E67736562656E6520657268F668656E20627A
      772E2065696E72FC636B656E222F3E3C7770614564697420433D22C46E646572
      6E2220483D22446174656E7361747A20C46E6465726E222F3E3C77706143616E
      63656C20433D22416262727563682220483D22C46E6465726E20416262726563
      68656E222F3E3C7770614F4B20433D22C46E646572756E672061627370656963
      6865726E2220483D22C46E646572756E6720616273706569636865726E222F3E
      3C7770614E65787420433D224EE463687374657220446174656E7361747A2220
      483D224EE463687374657220446174656E7361747A222F3E3C777061546F456E
      6420433D224C65747A74657220446174656E7361747A2220483D224C65747A74
      657220446174656E7361747A222F3E3C777061546F537461727420433D224572
      7374657220446174656E7361747A2220483D2245727374657220446174656E73
      61747A222F3E3C7770614261636B20433D225A7572FC636B2220483D225A7572
      FC636B222F3E3C77706141646420433D22446174656E7361747A2068696E7A75
      66FC67656E2220483D22446174656E7361747A2068696E7A7566FC67656E222F
      3E3C77706144656C65746520433D224CF67363686520446174656E7361747A22
      20483D224CF67363686520446174656E7361747A222F3E3C7770614869646465
      6E20433D22566572737465636B742220483D22566572737465636B7465722054
      657874222F3E3C7770614974616C696320433D224B75727369762220483D2254
      657874204B7572736976222F3E3C777061426F6C6420433D2246657474222048
      3D22546578742066657474222F3E3C77706150726F74656374656420433D2247
      65736368FC747A742220483D225465787420736368FC747A656E222F3E3C7770
      614E6F726D20433D224E6F726D616C2220483D224E6F726D616C657220546578
      74222F3E3C777061525446436F646520433D22436F64652220483D22436F6465
      222F3E3C777061556E6465726C696E6520433D22556E74657273747269636865
      6E2220483D22556E746572737472696368656E65722054657874222F3E3C7770
      61537472696B656F757420433D2244757263686765737472696368656E657220
      546578742220483D2244757263686765737472696368656E6572205465787422
      2F3E3C77706153756273637269707420433D225469656667657374656C6C7422
      20483D225469656667657374656C6C7465722054657874222F3E3C7770615375
      70657273637269707420433D22486F636867657374656C6C742220483D22486F
      636867657374656C6C7465722054657874222F3E3C77706146696E644E657874
      20433D2257656974657273756368656E2220483D225375636865207769656465
      72686F6C656E222F3E3C7770615370656C6C636865636B20433D225265636874
      736368726569627072FC66756E672220483D2252656368747363687265696270
      72FC66756E6720617566727566656E222F3E3C777061496E736572744E756D62
      657220433D225A61686C2065696E66FC67656E2220483D225A61686C2065696E
      66FC67656E222F3E3C776170496E736572744669656C6420433D2246656C6420
      45696E66FC67656E2220483D2246656C642045696E66FC67656E222F3E3C7770
      6149734F75746C696E6520433D22DC626572736368726966742220483D226D20
      496E68616C74737665727A656963686E6973206175666C697374656E222F3E3C
      7770614F75746C696E65557020433D224C6576656C202B2220483D2256657273
      6368696562652065696E65204562656E652068F6686572222F3E3C7770614F75
      746C696E65446F776E20433D224C6576656C202D2220483D2256657273636869
      6562652065696E65204562656E6520746965666572222F3E3C77706145646974
      48797065726C696E6B20433D2248797065726C696E6B2065727374656C6C656E
      2220483D224C696E6B2065727374656C6C656E206F64657220E46E6465726E22
      2F3E3C777061466F6E7453656C656374696F6E20433D225A65696368656E7361
      747A2220483D225A65696368656E7361747A222F3E3C777061466F6E7453697A
      6553656C656374696F6E20433D225A65696368656E2048F668652220483D225A
      65696368656E2048F66865222F3E3C777061466F6E74436F6C6F7253656C6563
      74696F6E20433D225A65696368656E2046617262652220483D225A6569636865
      6E204661726265222F3E3C777061466F6E74424B436F6C6F7253656C65637469
      6F6E20433D225A65696368656E2D48696E7465726772756E6466617262652220
      483D225A65696368656E2D48696E7465726772756E646661726265222F3E3C77
      7061506172436F6C6F7253656C656374696F6E20433D2241627361747A2D4869
      6E7465726772756E6466617262652220483D2241627361747A2D48696E746572
      6772756E646661726265222F3E3C7770615061725374796C6553656C65637469
      6F6E20433D22506172616772617068205374796C652220483D22506172616772
      617068205374796C65222F3E3C2F5750416374696F6E3E0D0A3C575053747269
      6E673E2020202020202020203C6D6544656661756C74556E69745F494E43485F
      6F725F434D3E434D3C2F6D6544656661756C74556E69745F494E43485F6F725F
      434D3E0D0A3C6D65556E6974496E63683E5A6F6C6C3C2F6D65556E6974496E63
      683E0D0A3C6D65556E6974436D3E434D3C2F6D65556E6974436D3E0D0A3C6D65
      44656661756C74436861725365743E303C2F6D6544656661756C744368617253
      65743E0D0A3C6D6546696C7465725254463E525446204461746569656E20282A
      2E727466297C2A2E5254463C2F6D6546696C7465725254463E0D0A3C6D654669
      6C74657248544D4C3E48544D4C204461746569656E20282A2E68746D2C2A2E68
      746D6C297C2A2E48544D3B2A2E48544D4C3C2F6D6546696C74657248544D4C3E
      0D0A3C6D6546696C7465725458543E54657874204461746569656E20282A2E74
      7874297C2A2E5458543C2F6D6546696C7465725458543E0D0A3C6D6546696C74
      6572584D4C3E584D4C204461746569656E20282A2E786D6C297C2A2E584D4C3C
      2F6D6546696C746572584D4C3E0D0A3C6D6546696C7465724353533E5374796C
      65736865657473204461746569656E20282A2E435353297C2A2E4353533C2F6D
      6546696C7465724353533E0D0A3C6D6546696C746572414C4C3E416C6C652046
      6F726D61746520282A2E2A297C2A2E2A3C2F6D6546696C746572414C4C3E0D0A
      3C6D6546696C7465723E525446204461746569656E20282A2E727466297C2A2E
      5254467C48544D4C204461746569656E20282A2E68746D2C2A2E68746D6C297C
      2A2E48544D3B2A2E48544D4C7C54657874204461746569656E20282A2E747874
      297C2A2E5458547C416C6C6520466F726D61746520282A2E2A297C2A2E2A3C2F
      6D6546696C7465723E0D0A3C6D655573657243616E63656C3E576F6C6C656E20
      5369652061626272656368656E3F3C2F6D655573657243616E63656C3E0D0A3C
      6D6552656164793E4665727469672E3C2F6D6552656164793E0D0A3C6D655265
      6164696E673E45696E6C6573656E206CE4756674202E2E2E3C2F6D6552656164
      696E673E0D0A3C6D6557726974696E673E53636872656962656E206CE4756674
      202E2E2E3C2F6D6557726974696E673E0D0A3C6D65466F726D6174413E466F72
      6D6174696572756E67206CE4756674202E2E2E3C2F6D65466F726D6174413E0D
      0A3C6D65466F726D6174423E466F726D6174696572756E67206CE47566743C2F
      6D65466F726D6174423E0D0A3C6D65436C6561724D656D6F72793E496E697469
      616C6973696572756E673C2F6D65436C6561724D656D6F72793E0D0A3C6D654E
      6F53656C656374696F6E3E4573207775726465206B65696E2054657874206175
      73676577E4686C74213C2F6D654E6F53656C656374696F6E3E0D0A3C6D655269
      6368546578743E464F524D4154494552543C2F6D6552696368546578743E0D0A
      3C6D65506C61696E546578743E4E4F524D414C3C2F6D65506C61696E54657874
      3E0D0A3C6D655379734572726F723E496E746572656E6572204665686C657220
      3C2F6D655379734572726F723E0D0A3C6D65436C656172546162733E416C6C65
      20546162756C61746F72656E206CF6736368656E3F3C2F6D65436C6561725461
      62733E0D0A3C6D654F626A4772617068696346696C7465723E47726166696B20
      466F726D61746520282A2E424D502C2A2E574D46297C2A2E424D503B2A2E574D
      463C2F6D654F626A4772617068696346696C7465723E0D0A3C6D654F626A4772
      617068696346696C7465724578743E47726166696B20466F726D61746520282A
      2E424D502C2A2E574D462C2A2E4A50472C2A2E474946297C2A2E424D503B2A2E
      574D463B2A2E4A50473B2A2E4749463C2F6D654F626A4772617068696346696C
      7465724578743E0D0A3C6D654F626A5465787446696C7465723E546578746461
      746569656E20282A2E545854297C2A2E5458543C2F6D654F626A546578744669
      6C7465723E0D0A3C6D654F626A44656C6574653E446965736573204F626A656B
      74206CF6736368656E3F3C2F6D654F626A44656C6574653E0D0A3C6D654F626A
      496E736572743E4E65757365204F626A656B742065696E66FC67656E3F3C2F6D
      654F626A496E736572743E0D0A3C6D65536176654368616E676564546578743E
      4465722054657874207775726465206765E46E646572742E20576F6C6C656E20
      5369652073706569636865726E3F3C2F6D65536176654368616E676564546578
      743E0D0A3C6D65436C6561724368616E676564546578743EC46E646572756E67
      656E2076657277657266656E3F3C2F6D65436C6561724368616E676564546578
      743E0D0A3C6D6543616E6E6F7452656E616D6546696C653E4665686C65723A20
      4461746569202573206B616E6E206E6963687420756D62656E616E6E74207765
      7264656E213C2F6D6543616E6E6F7452656E616D6546696C653E0D0A3C6D6545
      72726F725772697465546F46696C653E4665686C65723A20496E204461746569
      202573206B616E6E206E6963687420676573636872696562656E207765726465
      6E213C2F6D654572726F725772697465546F46696C653E0D0A3C6D654572726F
      7252656164696E6746696C653E4265696D206C6573656E206175732044617465
      6920257320747261742065696E204665686C657220617566213C2F6D65457272
      6F7252656164696E6746696C653E0D0A3C6D65546578744E6F74466F756E643E
      54657874207775726465206E6963687420676566756E64656E213C2F6D655465
      78744E6F74466F756E643E0D0A3C6D65526563757273697665546F6F6C626172
      55736167653E50726F7065727479204E657874546F6F6C426172207665727572
      736163687420456E646C6F7363686C65696665213C2F6D655265637572736976
      65546F6F6C62617255736167653E0D0A3C6D654F626A4E6F74537570706F7274
      65643E4469657365204F626A656B746B6C617373652077697264206E69636874
      20756E7465727374FC747A742120284E7572205457504F626A656374293C2F6D
      654F626A4E6F74537570706F727465643E0D0A3C6D654F626A47726170686963
      4E6F744C696E6B65643E50726F6772616D6D69657265723A2042697474652064
      696520756E6974205750456D4F424A2065696E62696E64656E20756D206D6974
      2042696C6465726E207A7520617262656974656E2E3C2F6D654F626A47726170
      6869634E6F744C696E6B65643E0D0A3C6D6557726F6E6753637265656E6D6F64
      653E50726F70657274792053637265656E5265734D6F64652066616C73636820
      67657365747A74213C2F6D6557726F6E6753637265656E6D6F64653E0D0A3C6D
      65556E646566696E6564496E73657274706F696E743E4461732046656C642069
      7374206E6963687420646566696E69657274213C2F6D65556E646566696E6564
      496E73657274706F696E743E0D0A3C6D654E6F74537570706F7274656450726F
      70657274793E446965736520456967656E7363686166742077697264206E6963
      687420756E7465727374FC747A74213C2F6D654E6F74537570706F7274656450
      726F70657274793E0D0A3C6D655573654F6E6C794269746D6170733E42697474
      65206E7572204269746D6170732076657277656E64656E213C2F6D655573654F
      6E6C794269746D6170733E0D0A3C6D6557726F6E6755736167654F6646617374
      417070656E643E4B616E6E206E69636874207465787420616E20266C743B7365
      6C662667743B20616E68E46E67656E213C2F6D6557726F6E6755736167654F66
      46617374417070656E643E0D0A3C6D6550616C65747465436F6D706C6574656C
      79557365643E4661726270616C65747465206572736368F6706674213C2F6D65
      50616C65747465436F6D706C6574656C79557365643E0D0A3C6D655772697465
      72436C6173734E6F74466F756E643E44696520536368726569626B6C61737365
      207775726465206E6963687420676566756E64656E213C2F6D65577269746572
      436C6173734E6F74466F756E643E0D0A3C6D65526561646572436C6173734E6F
      74466F756E643E417267756D656E74652066616C736368213C2F6D6552656164
      6572436C6173734E6F74466F756E643E0D0A3C6D6557726F6E67417267756D65
      6E744572726F723E446965204C6573656B6C61737365207775726465206E6963
      687420676566756E64656E213C2F6D6557726F6E67417267756D656E74457272
      6F723E0D0A3C6D65494F436C6173734572726F723E46616C7363686520494F20
      4B6C617373653A3C2F6D65494F436C6173734572726F723E0D0A3C6D654E6F74
      537570706F727465644572726F723E446965736572204D6F6475732077697264
      206E6963687420756E7465727374FC747A74213C2F6D654E6F74537570706F72
      7465644572726F723E0D0A3C6D657574416E793EC46E646572756E673C2F6D65
      7574416E793E0D0A3C6D657574496E7075743E45696E676162653C2F6D657574
      496E7075743E0D0A3C6D65757444656C657465546578743E4CF6736368656E3C
      2F6D65757444656C657465546578743E0D0A3C6D6575744368616E6765417474
      726962757465733EC46E646572756E6720646572204174747269627574653C2F
      6D6575744368616E6765417474726962757465733E0D0A3C6D6575744368616E
      6765496E64656E743EC46E646572756E67206465722045696E72FC636B756E67
      3C2F6D6575744368616E6765496E64656E743E0D0A3C6D6575744368616E6765
      53706163696E673EC46E646572756E67206465722041627374E46E64653C2F6D
      6575744368616E676553706163696E673E0D0A3C6D6575744368616E6765416C
      69676E6D656E743EC46E646572756E6720646572204175737269636874756E67
      3C2F6D6575744368616E6765416C69676E6D656E743E0D0A3C6D657574436861
      6E6765546162733EC46E646572756E672064657220546162756C61746F72656E
      3C2F6D6575744368616E6765546162733E0D0A3C6D6575744368616E6765426F
      726465723EC46E646572756E6720646572205261686D656E3C2F6D6575744368
      616E6765426F726465723E0D0A3C6D65757444656C65746553656C656374696F
      6E3E4CF6736368656E3C2F6D65757444656C65746553656C656374696F6E3E0D
      0A3C6D65757444726167416E6444726F703E4472616720756E642044726F703C
      2F6D65757444726167416E6444726F703E0D0A3C6D65757450617374653E4569
      6E66FC67656E3C2F6D65757450617374653E0D0A3C6D6575744368616E676554
      61626C653E546162656C6C656E20C46E646572756E673C2F6D6575744368616E
      67655461626C653E0D0A3C6D6575744368616E6765477261706869633E477261
      66696B20C46E646572756E673C2F6D6575744368616E6765477261706869633E
      0D0A3C6D6575744368616E6765436F64653E436F646520C46E646572756E673C
      2F6D6575744368616E6765436F64653E0D0A3C6D657574557064617465537479
      6C653E5374696C766F726C61676520C46E646572756E673C2F6D657574557064
      6174655374796C653E0D0A3C6D6575744368616E676554656D706C6174653E56
      6F726C6167656E20C46E646572756E673C2F6D6575744368616E676554656D70
      6C6174653E0D0A3C6D657574496E73657274426F6F6B6D61726B3E4C6573657A
      65696368656E2065696E66FC67656E3C2F6D657574496E73657274426F6F6B6D
      61726B3E0D0A3C6D657574496E7365727448797065726C696E6B3E4C696E6B20
      65696E66FC67656E3C2F6D657574496E7365727448797065726C696E6B3E0D0A
      3C6D657574496E736572744669656C643E46656C642065696E66FC67656E3C2F
      6D657574496E736572744669656C643E0D0A3C6D65446961416C4C6566743E4C
      696E6B733C2F6D65446961416C4C6566743E0D0A3C6D65446961416C43656E74
      65723E5A656E7472696572743C2F6D65446961416C43656E7465723E0D0A3C6D
      65446961416C52696768743E5265636874733C2F6D65446961416C5269676874
      3E0D0A3C6D65446961416C4A75737469666965643E426C6F636B7361747A3C2F
      6D65446961416C4A75737469666965643E0D0A3C6D654469615965733E4A613C
      2F6D654469615965733E0D0A3C6D654469614E6F3E4E65696E3C2F6D65446961
      4E6F3E0D0A3C6D65546B4C6566743E4C696E6B7362FC6E6469673C2F6D65546B
      4C6566743E0D0A3C6D65546B43656E7465723E52656368747362FC6E6469673C
      2F6D65546B43656E7465723E0D0A3C6D65546B52696768743E5A656E74726965
      72743C2F6D65546B52696768743E0D0A3C6D65546B446563696D616C3E44657A
      696D616C3C2F6D65546B446563696D616C3E0D0A3C6D6553706163696E674D75
      6C7469706C653E4D656872666163683C2F6D6553706163696E674D756C746970
      6C653E0D0A3C6D6553706163696E6741744C656173743E4D696E64657374656E
      733C2F6D6553706163696E6741744C656173743E0D0A3C6D6553706163696E67
      45786163743E4578616B743C2F6D6553706163696E6745786163743E0D0A3C6D
      655061706572437573746F6D3E416E676570617373743C2F6D65506170657243
      7573746F6D3E0D0A3C6D6557726F6E67466F726D61743E446174656920686174
      2066616C736368657320466F726D6174213C2F6D6557726F6E67466F726D6174
      3E0D0A3C6D655265706F727454656D706C6174654572723E4665686C65722069
      6E20566F726C616765213C2F6D655265706F727454656D706C6174654572723E
      0D0A3C2F5750537472696E673E0D0A3C575054446C673E202020202020202020
      3C57505374796C65446566696E6974696F6E20433D225374696C766F726C6167
      656E204B6174616C6F67222043533D2231223E2020202020202020202020203C
      6C61625072657669657750617261677261706820433D22566F72736368617520
      2D2041627361747A222F3E3C6C616250726576696577466F6E7420433D22566F
      727363686175202D2054657874222F3E3C6C61624E616D6520433D224E616D65
      222F3E3C6C616242617365644F6E20433D22426173696572656E642061756622
      2F3E3C4E65775374796C6520483D2245727A65756765206E65756520566F726C
      616765222F3E3C44656C5374796C6520483D22566F726C616765206CF6736368
      656E206F6465722065727365747A656E222F3E3C4C6F61645374796C65536865
      657420483D224C61646520566F726C6167656E204B6174616C6F67222F3E3C53
      6176655374796C65536865657420483D2244696573656E204B6174616C6F6720
      616273706569636865726E222F3E3C4C6F63617465546869735374796C65496E
      5465787420483D2254657874206D69742064696573657220566F726C61676520
      616E737072696E67656E3F222F3E3C62746E4F6B20433D2226616D703B4F6B22
      2F3E3C62746E43616E63656C20433D2241626272756368222F3E3C62746E4368
      616E67655374796C6520433D22C426616D703B6E6465726E2220483D22446965
      736520566F726C61676520E46E6465726E222F3E3C2F57505374796C65446566
      696E6974696F6E3E0D0A3C57504F6E655374796C65446566696E6974696F6E20
      433D225374696C766F726C61676520E46E6465726E222043533D2231223E2020
      202020202020202020203C6C61624E756D6265724C6576656C20433D224E756D
      2E204C6576656C222F3E3C6C616242617365644F6E20433D2242617369657265
      6E6420617566222F3E3C6C61624E6578745374796C6520433D224EE463687374
      6572205374696C222F3E3C6C61624E616D6520433D224E616D65222F3E3C6C61
      62466F6E7420433D22466F6E74222F3E3C6C616253697A6520433D224772F673
      7365222F3E3C6C6162436F6C6F727320433D2246617262656E222F3E3C6C6162
      426F6C6420433D2246657474222F3E3C6C61624974616C696320433D224B7572
      736976222F3E3C6C6162556E6465726C696E6520433D22556E74657273747269
      6368222F3E3C6C616249734F75746C696E6520433D2249737420DC6265727363
      6872696674222F3E3C6C61624B65657054657874546F657468657220433D225A
      7573616D6D656E68616C74656E222F3E3C6C61624B656570576974684E657874
      20433D225A7573616D6D656E68616C74656E206D6974206EE463687374656D22
      2F3E3C6C616249734368617261637465725374796C6520433D225A6569636865
      6E7374696C222F3E3C4D6F64696679456E74727920433D2226616D703B466F72
      6D6174222F3E3C62746E4F6B20433D2226616D703B4F6B222F3E3C62746E4361
      6E63656C20433D2226616D703B41626272756368222F3E3C506F7075704D656E
      75313E2020202020202020202020202020203C50617261677261706850726F70
      6572746965733120433D224175737269636874756E672F41627374E46E64652F
      45696E72FC636B756E67222F3E3C426F72646572733120433D225261686D656E
      2F536368617474696572756E67222F3E3C54616273746F70733120433D225461
      62756C61746F72656E222F3E3C4E756D626572733120433D224E756D6D657269
      6572756E67222F3E3C2F506F7075704D656E75313E0D0A3C2F57504F6E655374
      796C65446566696E6974696F6E3E0D0A3C575050726576696577466F726D2043
      3D22447275636B766F727363686175222043533D2231223E2020202020202020
      202020203C62746E4578697420483D225363686C6965DF656E222F3E3C62746E
      46756C6C5061676520483D2247616E7A65205365697465222F3E3C62746E446F
      75626C655061676520483D225A7765692053656974656E222F3E3C62746E5061
      6765576964746820483D2253656974656E627265697465222F3E3C62746E5A6F
      6F6D4F757420483D225665726B6C65696E65726E222F3E3C62746E5A6F6F6D49
      6E20483D225665726772F6737365726E222F3E3C62746E507265765061676520
      483D225A7572FC636B222F3E3C62746E4E6578745061676520483D2257656974
      6572222F3E3C62746E5072696E7420483D22447275636B656E222F3E3C62746E
      5072696E74536574757020483D22447275636B65722065696E7269636874656E
      2E2E2E222F3E3C62746E536176654578706F727420483D225465787420616273
      706569636865726E222F3E3C2F575050726576696577466F726D3E0D0A3C5750
      5061676550726F7020433D2253656974656E204C61796F7574222043533D2231
      223E2020202020202020202020203C506170657253697A6520433D2250617069
      65726772F6737365222F3E3C6C6162576964746820433D22427265697465222F
      3E3C6C616248656967687420433D2248F66865222F3E3C4F7269656E74617469
      6F6E20433D224175737269636874756E67222049303D225026616D703B6F7274
      72616974222049313D224C26616D703B616E647363617065222F3E3C4D617267
      696E7320433D2252E46E646572222F3E3C6C6162546F7020433D224F62656E22
      2F3E3C6C6162426F74746F6D20433D22556E74656E222F3E3C6C61624C656674
      20433D224C696E6B73222F3E3C6C6162526967687420433D2252656368747322
      2F3E3C4865616465724D61726720433D224B6F706662657265696368222F3E3C
      466F6F7465724D61726720433D224675DF62657265696368222F3E3C62746E4F
      4B20433D2226616D703B4F4B222F3E3C62746E43616E63656C20433D22416262
      72756368222F3E3C62746E5072696E74657220433D2226616D703B447275636B
      65722E2E2E222F3E3C2F57505061676550726F703E0D0A3C5750506172616772
      61706850726F7020433D2241627361747A20466F726D6174222043533D223122
      3E2020202020202020202020203C6C6162466972737420433D22457273746520
      5A65696C65222F3E3C6C61624C65667420433D224C696E6B73222F3E3C6C6162
      526967687420433D22526563687473222F3E3C6C61624265666F726520433D22
      4461766F72222F3E3C6C61624C696E6573706163696E6720433D225A65696C65
      6E61627374616E64222F3E3C6C6162416674657220433D2244616E616368222F
      3E3C6C6162416C69676E6D656E7420433D224175737269636874756E67222F3E
      3C6C616256616C756520433D2257657274222F3E3C6C616253706163696E6720
      433D2241627374E46E6465222F3E3C6C6162496E64656E7420433D2245696E72
      FC636B756E67222F3E3C4275744F4B20433D224F4B222F3E3C42757443616E63
      656C20433D2241626272756368222F3E3C42757455706461746520433D22416E
      77656E64656E222F3E3C2F575050617261677261706850726F703E0D0A3C5750
      506172616772617068426F726420433D225261686D656E20756E642053636861
      7474696572756E67222043533D2231223E2020202020202020202020203C6C61
      6253686164696E6720433D22536368617474696572756E67222F3E3C6472426F
      7820433D22556D72616E64656E222F3E3C426F726465727320433D225261686D
      656E222F3E3C62746E4F6B20433D2226616D703B4F6B222F3E3C62746E43616E
      63656C20433D2241626272756368222F3E3C62746E55706461746520433D2241
      6E77656E64656E222F3E3C5374796C6520433D225374696C222F3E3C6C616257
      6964746820433D22427265697465222F3E3C6C6162537061636520433D224162
      7374616E64222F3E3C4E646F75626C6520433D22446F7070656C74222F3E3C44
      6F7474656420433D22476570756E6B746574222F3E3C2F575050617261677261
      7068426F72643E0D0A3C57505461624469616C6F6720433D22546162756C6174
      6F72656E222043533D2231223E2020202020202020202020203C6C6162446566
      61756C7454616220433D225374616E646172642041627374616E64222F3E3C62
      746E44656C65746520433D2226616D703B4CF6736368656E222F3E3C62746E44
      656C657465416C6C20433D2226616D703B416C6C65204CF6736368656E222F3E
      3C62746E4F6B20433D2226616D703B4F6B222F3E3C62746E43616E63656C2043
      3D2241626272756368222F3E3C416C69676E6D656E7447726F757020433D2220
      4175737269636874756E6720222049303D2226616D703B4C696E6B7322204931
      3D2226616D703B526563687473222049323D2226616D703B5A656E7472696572
      74222049333D2226616D703B44657A696D616C222F3E3C67627854616253746F
      7020433D2220546162756C61746F7220222F3E3C62746E496E7365727420433D
      2226616D703B45696E66FC67656E222F3E3C2F57505461624469616C6F673E0D
      0A3C575053796D626F6C4469616C6F6720433D2253796D626F6C65222043533D
      2231223E2020202020202020202020203C6C6162466F6E7420433D225A656963
      68656E7361747A222F3E3C62746E43616E63656C20433D224162627275636822
      2F3E3C4F4B427574746F6E20433D224F4B222F3E3C2F575053796D626F6C4469
      616C6F673E0D0A3C57505461626C654469616C6F6720433D22546162656C6C65
      2045696E66FC67656E222043533D2231223E2020202020202020202020203C6C
      6162436F6C756D6E7320433D22416E7A61686C205370616C74656E3A222F3E3C
      6C6162526F777320433D22416E7A61686C205A65696C656E3A222F3E3C6C6162
      416C69676E6D656E7420433D224175737269636874756E67222F3E3C6C616257
      6964746820433D224272656974653A222F3E3C6C6162426F7264657220433D22
      5261686D656E3A222F3E3C62746E4F6B20433D2226616D703B4F6B222F3E3C62
      746E43616E63656C20433D2241626272756368222F3E3C2F57505461626C6544
      69616C6F673E0D0A3C575042756C6C65744469616C6F6720433D224175667AE4
      686C756E67656E222043533D2231223E2020202020202020202020203C62746E
      4F6B20433D2226616D703B4F6B222F3E3C62746E43616E63656C20433D224162
      6272756368222F3E3C2F575042756C6C65744469616C6F673E0D0A3C57505265
      706F727442616E64734469616C6F67466F726D20433D2242616E642045696765
      6E736368616674656E222043533D2231223E2020202020202020202020203C6C
      61625669736962696C69747920433D2253696368746261726B656974222F3E3C
      6C6162446174616261736520433D22446174656E62616E6B222F3E3C6C616242
      616E645479706520433D2242616E6420547970222F3E3C6C616242616E644F70
      74696F6E7320433D2242616E64204F7074696F6E656E222F3E3C466F726D5061
      6E656C3120433D2220222F3E3C6C61625374617274436F646520433D22537461
      727420436F6465222F3E3C6C616250726570617265436F646520433D22507265
      7061726520436F646520286A656465722044757263686C61756629222F3E3C6C
      6162456E64436F646520433D22456E6420436F6465222F3E3C4170706C79466F
      726D756C617320483D224E616D6520756E6420466F726D656C207A7577656973
      656E3F222F3E3C6C6162466F726D756C617320433D22466F726D656C6E222F3E
      3C49676E6F72654368616E676520483D224E6963687420DC6265726E65686D65
      6E222F3E3C436865636B5374726574636865644461746120433D225A77697363
      68656E20275374726574636865642720546578742220483D2256657277656E64
      65207A7769736368656E2067657374726574636874656D2054657874222F3E3C
      436865636B4265747765656E4461746120433D225A7769736368656E2042E46E
      6465726E2220483D2256657277656E6465207A7769736368656E2042E46E6465
      726E20627A772E204772757070656E222F3E3C436865636B4F75747369646544
      61746120433D22416D20416E66616E6720756E6420456E64652220483D224E75
      722048656164657220756E6420466F6F746572202D2061757373657268616C62
      2064657220446174656E2076657277656E64656E2E222F3E3C436865636B5374
      726574636861626C6520433D225374726574636820546578742220483D225465
      7874206B616E6E20676573747265746368742077657264656E222F3E3C2F5750
      5265706F727442616E64734469616C6F67466F726D3E0D0A3C2F575054446C67
      3E0D0A3C2F44453E0D0A3C42523E2020202020203C5750416374696F6E3E2020
      202020202020203C7770615A6F6F6D4F757420433D224D656E6F73207A6F6F6D
      2220483D224D656E6F73207A6F6F6D222F3E3C77706142426F74746F6D20433D
      22426F726461207375706572696F722220483D22426F72646120737570657269
      6F72222F3E3C77706142496E6E657220433D22426F72646120696E666572696F
      722220483D22426F72646120696E666572696F72222F3E3C77706142416C6C4F
      666620433D2253656D20626F7264612220483D2253656D0D0A626F726461222F
      3E3C77706142416C6C4F6E20433D22546F64617320617320626F726461732220
      483D22546F64617320617320626F72646173222F3E3C77706142526967687420
      433D22426F72646120646972656974612220483D22426F726461206469726569
      7461222F3E3C77706142546F7020433D22426F726461207375706572696F7222
      20483D22426F7264610D0A7375706572696F72222F3E3C77706142756C6C6574
      7320433D224D61726361646F7265732220483D224D61726361646F726573222F
      3E3C77706143616E63656C20433D2243616E63656C612220483D2243616E6365
      6C61222F3E3C77706143656E74657220433D2243656E7472616C697A61646F22
      20483D2243656E7472616C697A61646F222F3E3C777061436C6F736520433D22
      4665636861722220483D22466563686172222F3E3C777061436F707920433D22
      436F706961722220483D22436F70696172222F3E3C7770614372656174655461
      626C6520433D22496E736572697220746162656C612220483D22496E73657269
      720D0A746162656C61222F3E3C77706143757420433D225265636F7274617222
      20483D225265636F72746172222F3E3C777061446563496E64656E7420433D22
      4EED76656C0D0A616E746572696F722220483D224EED76656C20616E74657269
      6F72222F3E3C77706144656C65746520433D224578636C7569722220483D2245
      78636C756972222F3E3C777061436F6D62696E6543656C6C20433D224D657363
      6C61722063E96C756C61732220483D224D6573636C61720D0A63E96C756C6173
      222F3E3C77706141646420433D2241646963696F6E61722220483D2241646963
      696F6E6172222F3E3C77706144656C526F7720433D224578636C7569720D0A6C
      696E68612220483D224578636C756972206C696E6861222F3E3C777061456469
      7420433D224564697461722220483D22456469746172222F3E3C777061457869
      7420433D22536169722220483D2253616972222F3E3C77706153656172636820
      433D224C6F63616C697A61722220483D224C6F63616C697A6172222F3E3C7770
      61466974576964746820433D22416A75737461722061206C6172677572612064
      612070E167696E612220483D22416A757374617220610D0A6C61726775726120
      64612070E167696E61222F3E3C77706153656C6C416C6C20433D2253656C6563
      696F6E6172207475646F2220483D2253656C6563696F6E61720D0A7475646F22
      2F3E3C77706148696464656E20433D224573636F6E6469646F2220483D224573
      636F6E6469646F222F3E3C777061496E63496E64656E7420433D225072F37869
      6D6F0D0A6EED76656C2220483D225072F378696D6F206EED76656C222F3E3C77
      706153706C697443656C6C7320433D22446976696469722063E96C756C612220
      483D22446976696469720D0A63E96C756C61222F3E3C777061496E73526F7720
      433D22496E7365726972206C696E68612220483D22496E7365726972206C696E
      6861222F3E3C7770614974616C696320433D224974E16C69636F2220483D2249
      74E16C69636F222F3E3C777061426F6C6420433D224E65677269746F2220483D
      224E65677269746F222F3E3C7770614A757374696669656420433D224A757374
      6966696361646F2220483D224A7573746966696361646F222F3E3C7770614C65
      667420433D22416C696E68616D656E746F20722065737175657264612220483D
      22416C696E68616D656E746F2072206573717565726461222F3E3C7770615072
      6F74656374656420433D2250726F74656769646F2220483D2250726F74656769
      646F222F3E3C7770614E657720433D224E6F766F2220483D224E6F766F222F3E
      3C7770614E65787420433D225072F378696D6F2220483D225072F378696D6F22
      2F3E3C7770614E6F726D20433D224E6F726D616C2220483D224E6F726D616C22
      2F3E3C7770614E756D6265727320433D224E756D657261646F7265732220483D
      224E756D657261646F726573222F3E3C7770614F70656E20433D224162726972
      2220483D224162726972222F3E3C777061506173746520433D22436F6C617222
      20483D22436F6C6172222F3E3C7770614F4B20433D22417475616C697A617222
      20483D22417475616C697A6172222F3E3C777061556E646F20433D2244657366
      617A65722220483D2244657366617A6572222F3E3C777061546F456E6420433D
      2250617261206F2066696D2220483D2250617261206F2066696D222F3E3C7770
      614261636B20433D22416E746572696F722220483D22416E746572696F72222F
      3E3C7770615072696E7420433D22496D7072696D69722220483D22496D707269
      6D6972222F3E3C7770614E6578745061676520433D225072F378696D612070E1
      67696E612220483D225072F378696D610D0A70E167696E61222F3E3C77706152
      65706C61636520433D22537562737469747569722220483D2253756273746974
      756972222F3E3C7770615361766520433D2253616C7661722220483D2253616C
      766172222F3E3C7770614869646553656C656374696F6E20433D224573636F6E
      6465722073656C65E7616F2220483D224573636F6E6465720D0A73656C65E761
      6F222F3E3C77706153656C656374436F6C756D6E20433D2253656C6563696F6E
      617220636F6C756E612220483D2253656C6563696F6E61720D0A636F6C756E61
      222F3E3C77706153656C656374526F7720433D2253656C6563696E6172206C69
      6E68612220483D2253656C6563696E61720D0A6C696E6861222F3E3C77706146
      696E644E65787420433D224C6F63616C697A6172207072F378696D6F2220483D
      224C6F63616C697A61720D0A7072F378696D6F222F3E3C7770615370656C6C63
      6865636B20433D225665726966696361E7616F206F72746F6772E16669636122
      20483D225665726966696361E7616F0D0A6F72746F6772E166696361222F3E3C
      777061556E6465726C696E6520433D225375626C696E6861646F2220483D2253
      75626C696E6861646F222F3E3C777061537472696B656F757420433D22546163
      6861646F2220483D225461636861646F222F3E3C777061537562736372697074
      20433D2253756273637269746F2220483D2253756273637269746F222F3E3C77
      7061537570657273637269707420433D22536F62726573637269746F2220483D
      22536F62726573637269746F222F3E3C777061496E73436F6C20433D22496E73
      6572697220636F6C756E612220483D22496E73657269720D0A636F6C756E6122
      2F3E3C77706144656C436F6C20433D224578636C75697220636F6C756E612220
      483D224578636C7569720D0A636F6C756E61222F3E3C7770615072696E744469
      616C6F6720433D22496D7072696D69722220483D22496D7072696D6972222F3E
      3C7770615265646F20433D22526566617A65722220483D22526566617A657222
      2F3E3C777061496E736572744E756D62657220433D22496E7365726972206EFA
      6D65726F2064652070E167696E612220483D22496E73657269720D0A6EFA6D65
      726F2064652070E167696E61222F3E3C776170496E736572744669656C642043
      3D22496E73657269722063616D706F2220483D22496E73657269720D0A63616D
      706F222F3E3C77706149734F75746C696E6520433D22496E736572697220656D
      206E6976656C616D656E746F2220483D22496E736572697220656D0D0A6E6976
      656C616D656E746F222F3E3C7770614F75746C696E65557020433D224E697665
      6C616D656E746F206163696D612220483D224E6976656C616D656E746F0D0A61
      63696D61222F3E3C7770614F75746C696E65446F776E20433D224E6976656C61
      6D656E746F2061626169786F2220483D224E6976656C616D656E746F0D0A6162
      6169786F222F3E3C7770614564697448797065726C696E6B20433D2245646974
      61722068797065726C696E6B2220483D224564697461720D0A68797065726C69
      6E6B222F3E3C777061466F6E7453656C656374696F6E20433D224E6F6D652064
      6120666F6E74652220483D224E6F6D652064610D0A666F6E7465222F3E3C7770
      61466F6E7453697A6553656C656374696F6E20433D2254616D616E686F206461
      20666F6E74652220483D2254616D616E686F2064610D0A666F6E7465222F3E3C
      777061466F6E74436F6C6F7253656C656374696F6E20433D22436F7220646120
      666F6E74652220483D22436F722064610D0A666F6E7465222F3E3C777061466F
      6E74424B436F6C6F7253656C656374696F6E20433D22436F722064652066756E
      646F2220483D22436F722064650D0A66756E646F222F3E3C777061506172436F
      6C6F7253656C656374696F6E20433D22436F722064652066756E646F20646F20
      706172E1677261666F2220483D22436F722064650D0A66756E646F20646F2070
      6172E1677261666F222F3E3C7770615061725374796C6553656C656374696F6E
      20433D22457374696C6F2220483D22457374696C6F222F3E3C2F575041637469
      6F6E3E0D0A3C5750537472696E673E2020202020202020203C6D6546696C7465
      723E4172717569766F732052544620282A2E727466297C2A2E5254467C417271
      7569766F732048544D4C282A2E68746D2C2A2E68746D6C297C2A2E48544D3B2A
      2E48544D4C7C4172717569766F7320546578746F20282A2E747874297C2A2E54
      58547C546F646F73206F736172717569766F7320282A2E2A297C2A2E2A3C2F6D
      6546696C7465723E0D0A3C6D655573657243616E63656C3E446573656A612063
      616E63656C61722061206F70657261E7616F3F3C2F6D655573657243616E6365
      6C3E0D0A3C6D6552656164793E50726F6E746F3C2F6D6552656164793E0D0A3C
      6D6552656164696E673E6C656E646F202E2E2E3C2F6D6552656164696E673E0D
      0A3C6D6557726974696E673E67726176616E646F202E2E2E3C2F6D6557726974
      696E673E0D0A3C6D65466F726D6174413E666F726D6174616E646F202E2E2E3C
      2F6D65466F726D6174413E0D0A3C6D65466F726D6174423E666F726D6174616E
      646F202E2E2E3C2F6D65466F726D6174423E0D0A3C6D65436C6561724D656D6F
      72793E696E696369616C7A696172206D656DF37269613C2F6D65436C6561724D
      656D6F72793E0D0A3C6D654E6F53656C656374696F6E3E6E656E68756D207465
      78746F2073656C6563696F6E61646F3C2F6D654E6F53656C656374696F6E3E0D
      0A3C6D6552696368546578743E524943483C2F6D6552696368546578743E0D0A
      3C6D65506C61696E546578743E504C41494E3C2F6D65506C61696E546578743E
      0D0A3C6D655379734572726F723E4572726F20496E7465726E6F3C2F6D655379
      734572726F723E0D0A3C6D65436C656172546162733E4578636C75697220746F
      64617320617320746162756C61E76F65733F3C2F6D65436C656172546162733E
      0D0A3C6D654F626A4772617068696346696C7465723E4172717569766F732067
      72E16669636F73282A2E424D502C2A2E574D46297C2A2E424D503B2A2E574D46
      3C2F6D654F626A4772617068696346696C7465723E0D0A3C6D654F626A477261
      7068696346696C7465724578743E4172717569766F73206772E16669636F7328
      2A2E424D502C2A2E574D462C2A2E4A50472C2A2E474946297C2A2E424D503B2A
      2E574D463B2A2E4A50473B2A2E4749463C2F6D654F626A477261706869634669
      6C7465724578743E0D0A3C6D654F626A5465787446696C7465723E4172717569
      766F7320746578746F20282A2E545854297C2A2E5458543C2F6D654F626A5465
      787446696C7465723E0D0A3C6D654F626A4E6F74537570706F727465643E4E61
      6F20706F64652075736172206F7574726F73206F626A65746F7320717565206E
      616F206F7320646F207469706F5457504F626A6563742E3C2F6D654F626A4E6F
      74537570706F727465643E0D0A3C6D654F626A477261706869634E6F744C696E
      6B65643E537570727465206120696D6167656E73206E616F20666F6920267175
      6F743B6C696E6B61646F2671756F743B2E20506F72206661766F72696E636C75
      61206120756E6974205750456D4F424A20616F2070726F6A65746F2E3C2F6D65
      4F626A477261706869634E6F744C696E6B65643E0D0A3C6D654F626A44656C65
      74653E4578636C756972206F206F626A65746F3C2F6D654F626A44656C657465
      3E0D0A3C6D654F626A496E736572743E496E7365726972206E6F766F206F626A
      65746F3C2F6D654F626A496E736572743E0D0A3C6D65536176654368616E6765
      64546578743E53616C766172206172717569766F206D6F646966696361646F3F
      3C2F6D65536176654368616E676564546578743E0D0A3C6D65436C6561724368
      616E676564546578743E43616E63656C6172206D6F646966696361E76F65733F
      3C2F6D65436C6561724368616E676564546578743E0D0A3C6D65526563757273
      697665546F6F6C62617255736167653E70726F7072696564616465204E657874
      546F6F6C42617220666F692075736164617265637572736976616D656E74653C
      2F6D65526563757273697665546F6F6C62617255736167653E0D0A3C6D655772
      6F6E6753637265656E6D6F64653E53637265656E5265734D6F646520696E636F
      727265746F206E6F206F626A65746F3C2F6D6557726F6E6753637265656E6D6F
      64653E0D0A3C6D65546578744E6F74466F756E643E546578746F206E616F2065
      6E636F6E747261646F3C2F6D65546578744E6F74466F756E643E0D0A3C6D6555
      6E646566696E6564496E73657274706F696E743E496E73657274706F696E7420
      6E616F20646566696E69646F2E20496E666F726D65202671756F743B74616726
      71756F743B206F75206F6E6F6D6520646F2063616D706F3C2F6D65556E646566
      696E6564496E73657274706F696E743E0D0A3C6D654E6F74537570706F727465
      6450726F70657274793E457374612070726F7072696564616465206E616F20E9
      7375706F72746164613C2F6D654E6F74537570706F7274656450726F70657274
      793E0D0A3C6D655573654F6E6C794269746D6170733E506F72206661766F7220
      7574696C697A65206170656E6173206269746D6170733C2F6D655573654F6E6C
      794269746D6170733E0D0A3C6D6557726F6E6755736167654F66466173744170
      70656E643E6E616F20706F64652061646963696F6E6172206F20746578746F20
      266C743B73656C663F67743B3C2F6D6557726F6E6755736167654F6646617374
      417070656E643E0D0A3C6D6550616C65747465436F6D706C6574656C79557365
      643E546F64617320617320636F726573206E612070616C65746120656D207573
      6F3C2F6D6550616C65747465436F6D706C6574656C79557365643E0D0A3C6D65
      577269746572436C6173734E6F74466F756E643E436C6173736520546578742D
      577269746572206E616F20656E636F6E74726164613C2F6D6557726974657243
      6C6173734E6F74466F756E643E0D0A3C6D65526561646572436C6173734E6F74
      466F756E643E417267756D656E746F732065727261646F73213C2F6D65526561
      646572436C6173734E6F74466F756E643E0D0A3C6D6557726F6E67417267756D
      656E744572726F723E436C6173736520546578742D526561646572206E616F20
      656E636F6E74726164613C2F6D6557726F6E67417267756D656E744572726F72
      3E0D0A3C6D65494F436C6173734572726F723E436C6173736520494F20696E63
      6F7272657461203A3C2F6D65494F436C6173734572726F723E0D0A3C6D654E6F
      74537570706F727465644572726F723E4D6F646F206E616F207375706F727461
      646F3C2F6D654E6F74537570706F727465644572726F723E0D0A3C6D65757441
      6E793E414C74657261E76F65733C2F6D657574416E793E0D0A3C6D657574496E
      7075743E496E73657269723C2F6D657574496E7075743E0D0A3C6D6575744465
      6C657465546578743E4578636C7569723C2F6D65757444656C65746554657874
      3E0D0A3C6D6575744368616E6765417474726962757465733E416C74657261E7
      616F20646520617472696275746F733C2F6D6575744368616E67654174747269
      62757465733E0D0A3C6D6575744368616E6765496E64656E743E416C74657261
      E7616F20646520726563756F3C2F6D6575744368616E6765496E64656E743E0D
      0A3C6D6575744368616E676553706163696E673E416C74657261E7616F206465
      2065737061E7616D656E746F3C2F6D6575744368616E676553706163696E673E
      0D0A3C6D6575744368616E6765416C69676E6D656E743E416C696E68616D656E
      746F7B206D656E744D6F64696669636174696F6E3C2F6D6575744368616E6765
      416C69676E6D656E743E0D0A3C6D6575744368616E6765546162733E416C7465
      7261E7616F20646520746162756C61E7616F3C2F6D6575744368616E67655461
      62733E0D0A3C6D6575744368616E6765426F726465723E416C74657261E7616F
      20646520626F726461733C2F6D6575744368616E6765426F726465723E0D0A3C
      6D65757444656C65746553656C656374696F6E3E4578636C7573616F3C2F6D65
      757444656C65746553656C656374696F6E3E0D0A3C6D65757444726167416E64
      44726F703E4172726173746172206520736F6C7461723C2F6D65757444726167
      416E6444726F703E0D0A3C6D65757450617374653E436F6C61723C2F6D657574
      50617374653E0D0A3C6D65446961416C4C6566743E45737175657264613C2F6D
      65446961416C4C6566743E0D0A3C6D65446961416C43656E7465723E43656E74
      72616C697A61646F3C2F6D65446961416C43656E7465723E0D0A3C6D65446961
      416C52696768743E446972656974613C2F6D65446961416C52696768743E0D0A
      3C6D65446961416C4A75737469666965643E4A7573746966696361646F3C2F6D
      65446961416C4A75737469666965643E0D0A3C6D654469615965733E53696D3C
      2F6D654469615965733E0D0A3C6D654469614E6F3E2020202020202020203C2F
      6D654469614E6F3E0D0A3C6D65546B4C6566743E45737175657264613C2F6D65
      546B4C6566743E0D0A3C6D65546B43656E7465723E44697265697461743C2F6D
      65546B43656E7465723E0D0A3C6D65546B52696768743E43656E74726F3C2F6D
      65546B52696768743E0D0A3C6D65546B446563696D616C3E446563696D616C3C
      2F6D65546B446563696D616C3E0D0A3C6D6553706163696E674D756C7469706C
      653E6DFA6C7469706C6F3C2F6D6553706163696E674D756C7469706C653E0D0A
      3C6D6553706163696E6741744C656173743E616F206D656E6F733C2F6D655370
      6163696E6741744C656173743E0D0A3C6D6553706163696E6745786163743E65
      786174616D656E74653C2F6D6553706163696E6745786163743E0D0A3C6D6550
      61706572437573746F6D3E54616D616E686F20706572736F6E616C697A61646F
      3C2F6D655061706572437573746F6D3E0D0A3C6D6557726F6E67466F726D6174
      3E4172717569766F20636F6D20666F726D61746F20696E76E16C69646F213C2F
      6D6557726F6E67466F726D61743E0D0A3C6D655265706F727454656D706C6174
      654572723E4572726F206E6F206D6F64656C6F2064652072656C6174F372696F
      213C2F6D655265706F727454656D706C6174654572723E0D0A3C2F5750537472
      696E673E0D0A3C575054446C673E2020202020202020203C57505374796C6544
      6566696E6974696F6E20433D22457374696C6F73222043533D2231223E202020
      2020202020202020203C6C616250726576696577466F6E7420433D2256697375
      616C697A61E7616F202D0D0A466F6E7465223E2020202020202020203C2F6C61
      6250726576696577466F6E743E0D0A3C6C61624E616D6520433D224E6F6D6522
      2F3E3C6C616242617365644F6E20433D224261736561646F20656D222F3E3C44
      656C5374796C6520483D224578636C756972206F0D0A657374696C6F222F3E3C
      4C6F61645374796C65536865657420483D224C657220756D207374796C657368
      656574222F3E3C62746E4F6B20433D2226616D703B4F6B222F3E3C62746E4361
      6E63656C20433D2226616D703B43616E63656C6172222F3E3C62746E4368616E
      67655374796C6520433D2226616D703B4174657261722220483D22416C746572
      6172206F0D0A657374696C6F222F3E3C2F57505374796C65446566696E697469
      6F6E3E0D0A3C57504F6E655374796C65446566696E6974696F6E20433D22416C
      746572617220657374696C6F222043533D2231223E2020202020202020202020
      203C6C616242617365644F6E20433D2226616D703B4261736561646F656D222F
      3E3C6C61624E6578745374796C6520433D225072F326616D703B78696D6F2065
      7374696C6F222F3E3C6C6162466F6E7420433D22466F6E26616D703B7465222F
      3E3C6C6162436F6C6F727320433D22436F26616D703B726573222F3E3C6C6162
      4974616C696320433D2226616D703B4974E16C69636F222F3E3C6C616249734F
      75746C696E6520433D22C96E697626616D703B656C61646F222F3E3C6C61624B
      65657054657874546F657468657220433D2272657365727661646F222F3E3C6C
      616249734368617261637465725374796C6520433D2272657365727661646F22
      2F3E3C62746E4F6B20433D2226616D703B4F6B222F3E3C506F7075704D656E75
      313E2020202020202020202020202020203C426F72646572733120433D22426F
      726461732F536F6D627261732220483D22426F72222F3E3C54616273746F7073
      3120433D22546162756C61E7616F222F3E3C4E756D626572733120433D224E75
      6D657261646F7265732220483D224E756D222F3E3C5061726167726170685072
      6F706572746965733120433D22416C696E68616D656E746F2F45737061E7616D
      656E746F2F526563756F222F3E3C2F506F7075704D656E75313E0D0A3C2F5750
      4F6E655374796C65446566696E6974696F6E3E0D0A3C57505072657669657746
      6F726D20433D22496D7072696D69722D56697375616C697A6172222043533D22
      31223E2020202020202020202020203C506167654C6162656C20433D2231222F
      3E3C5A6F6F6D4C6162656C20433D2231303025222F3E3C62746E457869742048
      3D22466563686172222F3E3C62746E46756C6C5061676520483D224578696269
      722070E167696E610D0A696E7465697261222F3E3C62746E446F75626C655061
      676520483D2245786962697220647561732070E167696E6173222F3E3C62746E
      5A6F6F6D4F757420483D224D656E6F73207A6F6F6D222F3E3C62746E5A6F6F6D
      496E20483D224D6169730D0A7A6F6F6D222F3E3C62746E507265765061676520
      483D2250E167696E6120616E746572696F72222F3E3C62746E4E657874506167
      6520483D225072F378696D610D0A70E167696E61222F3E3C62746E5072696E74
      20483D22496D7072696D6972222F3E3C62746E5072696E74536574757020483D
      22436F6E666967757261E7616F2064610D0A696D70726573736F7261222F3E3C
      62746E536176654578706F727420483D2253616C766172206172717569766F22
      2F3E3C2F575050726576696577466F726D3E0D0A3C57505061676550726F7020
      433D224C61796F75742064612070E167696E61222043533D2231223E20202020
      20202020202020203C506170657253697A6520433D2254616D616E686F20646F
      0D0A706170656C222F3E3C6C6162576964746820433D2226616D703B4C617267
      757261222F3E3C4F7269656E746174696F6E20433D224F7269656E7461E7616F
      222049303D22526526616D703B747261746F222049313D22526526616D703B74
      7261746F2671756F743B49222F3E3C4D617267696E7320433D224D617267656E
      73222F3E3C6C6162426F74746F6D20433D224126616D703B626169786F222F3E
      3C6C6162526967687420433D2226616D703B44697265697461222F3E3C466F6F
      7465724D61726720433D2226616D703B526F646170E9222F3E3C62746E43616E
      63656C20433D2226616D703B43616E63656C6172222F3E3C2F57505061676550
      726F703E0D0A3C575050617261677261706850726F7020433D22466F726D6174
      617220706172E1677261666F222043533D2231223E2020202020202020202020
      203C6C61624C65667420433D2226616D703B4573717565726461222F3E3C6C61
      624265666F726520433D224126616D703B6E746573222F3E3C6C616241667465
      7220433D2244657026616D703B6F6973222F3E3C6C616256616C756520433D22
      26616D703B56616C6F72222F3E3C6C6162496E64656E7420433D22526563756F
      222F3E3C4275744F4B20433D2226616D703B4F4B222F3E3C4275745570646174
      6520433D2226616D703B41706C69636172222F3E3C2F57505061726167726170
      6850726F703E0D0A3C5750506172616772617068426F726420433D22426F7264
      6173206520736F6D627265616D656E746F222043533D2231223E202020202020
      2020202020203C6472426F7820433D2226616D703B446573656E686172206361
      697861222F3E3C62746E4F6B20433D2226616D703B4F6B222F3E3C62746E5570
      6461746520433D2226616D703B41706C69636172222F3E3C6C61625769647468
      20433D2226616D703B4C617267757261222F3E3C4E646F75626C6520433D224C
      696E686120647526616D703B706C61222F3E3C446F7474656420433D224C696E
      686126616D703B706F6E74696C68616461222F3E3C2F57505061726167726170
      68426F72643E0D0A3C57505461624469616C6F6720433D22546162756C61E761
      6F222043533D2231223E2020202020202020202020203C6C616244656661756C
      7454616220433D22546162756C61E7616F26616D703B70616472616F3A222F3E
      3C62746E44656C65746520433D2226616D703B4578636C756972222F3E3C6274
      6E44656C657465416C6C20433D224578636C75697226616D703B746F64617322
      2F3E3C62746E4F6B20433D2226616D703B4F6B222F3E3C416C69676E6D656E74
      47726F757020433D2220416C696E68616D656E746F20222049303D224526616D
      703B73717565726461222049313D224526616D703B7371756572646122204932
      3D22436526616D703B6E7472616C697A61646F222049333D224465636926616D
      703B6D616C222F3E3C62746E496E7365727420433D2226616D703B4164696369
      6F6E6172222F3E3C2F57505461624469616C6F673E0D0A3C575053796D626F6C
      4469616C6F6720433D2253ED6D626F6C6F73222043533D2231223E2020202020
      202020202020203C6C6162466F6E7420433D22466F6E7465222F3E3C62746E43
      616E63656C20433D2243616E63656C6172222F3E3C4F4B427574746F6E20433D
      224F4B222F3E3C2F575053796D626F6C4469616C6F673E0D0A3C57505461626C
      654469616C6F6720433D22496E736572697220746162656C61222043533D2231
      223E2020202020202020202020203C6C6162436F6C756D6E7320433D224EFA6D
      65726F2064650D0A636F6C756E61733A222F3E3C6C6162526F777320433D224E
      FA6D65726F206465206C696E6861733A222F3E3C6C6162576964746820433D22
      4C6172677572613A222F3E3C6C6162426F7264657220433D22426F726461733A
      222F3E3C62746E43616E63656C20433D2243616E63656C6172222F3E3C2F5750
      5461626C654469616C6F673E0D0A3C575042756C6C65744469616C6F6720433D
      224D61726361646F726573222043533D2231223E202020202020202020202020
      3C62746E43616E63656C20433D2243616E63656C6172222F3E3C2F575042756C
      6C65744469616C6F673E0D0A3C2F575054446C673E0D0A3C2F42523E0D0A3C46
      523E2020202020203C5750416374696F6E3E2020202020202020203C77706143
      6C6F736520433D22436C6F73652220483D224665726D6572222F3E3C77706145
      78697420433D22457869742220483D2251756974746572222F3E3C7770614E65
      7720433D224E65772220483D224E6F7576656175222F3E3C7770614F70656E20
      433D224F70656E2220483D224F7576726972222F3E3C7770615361766520433D
      22536176652220483D22536175766572222F3E3C7770615072696E7420433D22
      5072696E742220483D22496D7072696D6572222F3E3C7770615072696E746572
      536574757020433D22436F6E66696775726174696F6E206465206C27696D7072
      696D616E74652220483D22436F6E66696775726174696F6E206465206C27696D
      7072696D616E7465222F3E3C7770615072696E744469616C6F6720433D22496D
      7072657373696F6E202E2E2E2220483D22496D7072657373696F6E202E2E2E22
      2F3E3C777061556E646F20433D22416E6E756C65722220483D22416E6E756C65
      72223E2020202020202020203C2F777061556E646F3E0D0A3C7770615265646F
      20433D22526566616972652220483D2252656661697265222F3E3C7770615365
      6C6C416C6C20433D2253656C656374696F6E6E657220546F75742220483D2253
      656C656374696F6E6E657220546F7574222F3E3C7770614869646553656C6563
      74696F6E20433D22436163686572206C612073E96C656374696F6E2220483D22
      436163686572206C612073E96C656374696F6E222F3E3C777061436F70792043
      3D22436F706965722220483D22436F70696572222F3E3C77706143757420433D
      22436F757065722220483D22436F75706572223E2020202020202020203C2F77
      70614375743E0D0A3C777061506173746520433D22436F6C6C65722220483D22
      436F6C6C6572222F3E3C77706144656C6574655465787420433D224566666163
      6572206C652074657874652220483D2245666661636572206C65207465787465
      222F3E3C77706153656172636820433D2243686572636865722220483D224368
      657263686572222F3E3C7770615265706C61636520433D225265706C61636572
      2220483D225265706C61636572222F3E3C77706146696E644E65787420433D22
      52656368657263686572206C652073756976616E742220483D22526563686572
      63686572206C652073756976616E74222F3E3C7770615370656C6C4173596F75
      476F20433D225370656C6C2D41732D596F752D476F2220483D225370656C6C2D
      41732D596F752D476F222F3E3C77706153746172745468657361757275732043
      3D225468657361757275732220483D22546865736175727573222F3E3C777061
      5370656C6C636865636B20433D2256E972696669636174696F6E206F7274686F
      6772617068697175652220483D2256E972696669636174696F6E206F7274686F
      677261706869717565222F3E3C7770615A6F6F6D4F757420433D22416772616E
      6469722220483D22416772616E646972222F3E3C7770615A6F6F6D496E20433D
      2252E97472E96369722220483D2252E97472E9636972222F3E3C777061507269
      6F725061676520433D2250616765205072E963E964656E74652220483D225061
      6765205072E963E964656E7465222F3E3C7770614E6578745061676520433D22
      506167652053756976616E74652220483D22506167652053756976616E746522
      2F3E3C77706146697448656967687420433D22456C61726769722072206C6120
      7461696C6C65206465206C6120706167652220483D22456C6172676972207220
      6C61207461696C6C65206465206C612070616765222F3E3C7770614669745769
      64746820433D22416772616E6469722072206C61206C61726765757220646520
      6C6120706167652220483D22416772616E6469722072206C61206C6172676575
      72206465206C612070616765222F3E3C77706142426F74746F6D20433D22426F
      726473204261732220483D22426F72647320426173222F3E3C77706142496E6E
      657220433D22426F72647320496E74E97269657572732220483D22426F726473
      20496E74E9726965757273222F3E3C777061424C65667420433D22426F726473
      204761756368652220483D22426F72647320676175636865222F3E3C77706142
      416C6C4F666620433D22436163686572206C657320426F7264732220483D2243
      6163686572206C657320426F726473222F3E3C77706142416C6C4F6E20433D22
      4166666963686572206C657320426F7264732220483D22416666696368657220
      6C657320426F726473222F3E3C777061424F7574657220433D22426F72647320
      457874E97269657572732220483D22426F72647320457874E972696575727322
      2F3E3C77706142526967687420433D22426F7264732044726F6974732220483D
      22426F7264732044726F697473222F3E3C77706142546F7020433D22426F7264
      732048617574732220483D22426F726473204861757473222F3E3C7770614372
      656174655461626C6520433D224372E9657220756E65207461626C652220483D
      224372E9657220756E65207461626C65222F3E3C777061436F6D62696E654365
      6C6C20433D224A6F696E647265206465732063656C6C756C65732220483D224A
      6F696E647265206465732063656C6C756C6573222F3E3C77706153706C697443
      656C6C7320433D225363696E646572206C612063656C6C756C652220483D2253
      63696E646572206C612063656C6C756C65222F3E3C77706153656C656374526F
      7720433D2253E96C656374696F6E6E657220756E65206C69676E652220483D22
      53E96C656374696F6E6E657220756E65206C69676E65222F3E3C77706153656C
      656374436F6C756D6E20433D2253E96C656374696F6E6E657220756E6520436F
      6C6F6E6E652220483D2253E96C656374696F6E6E657220756E6520436F6C6F6E
      6E65222F3E3C777061496E73436F6C20433D22496E736572657220756E652043
      6F6C6F6E6E652220483D22496E736572657220756E6520436F6C6F6E6E65222F
      3E3C77706144656C436F6C20433D224566666163657220756E6520436F6C6F6E
      6E652220483D224566666163657220756E6520636F6C6F6E6E65222F3E3C7770
      61496E73526F7720433D22496E736572657220756E65204C69676E652220483D
      22496E736572657220756E65204C69676E65222F3E3C77706144656C526F7720
      433D224566666163657220756E65204C69676E652220483D2245666661636572
      20756E65204C69676E65222F3E3C77706142756C6C65747320433D225369676E
      6574732220483D225369676E657473222F3E3C7770614E756D6265727320433D
      224E6F6D627265732220483D224E6F6D62726573222F3E3C777061446563496E
      64656E7420433D224E6976656175205072E963E964656E742220483D224E6976
      656175205072E963E964656E74222F3E3C777061496E63496E64656E7420433D
      224E69766561752053756976616E742220483D224E6976656175205375697661
      6E74222F3E3C77706143656E74657220433D2243656E7472E92220483D224365
      6E7472E9222F3E3C7770614A757374696669656420433D224A757374696669E9
      2220483D224A757374696669E9222F3E3C7770614C65667420433D2247617563
      68652220483D22476175636865222F3E3C777061526967687420433D2244726F
      6974652220483D2244726F697465222F3E3C7770614E6F726D20433D224E6F72
      6D616C2220483D224E6F726D616C222F3E3C77706148696464656E20433D2243
      616368E92220483D2243616368E9222F3E3C7770614974616C696320433D2249
      74616C697175652220483D224974616C69717565222F3E3C777061426F6C6420
      433D22477261732220483D2247726173222F3E3C77706150726F746563746564
      20433D2250726F74E967E92220483D2250726F74E967E9222F3E3C7770615254
      46436F646520433D22436F6465205254462220483D22436F646520525446222F
      3E3C777061556E6465726C696E6520433D22536F756C69676EE92220483D2253
      6F756C69676EE9222F3E3C777061537472696B656F757420433D2242617272E9
      2220483D2242617272E9222F3E3C77706153756273637269707420433D22496E
      646963652220483D22496E64696365222F3E3C77706153757065727363726970
      7420433D224578706F73616E742220483D224578706F73616E74222F3E3C7770
      61496E736572744E756D62657220433D22496E736572657A20756E204E6F6D62
      72652220483D22496E736572657A20756E204E6F6D627265222F3E3C77617049
      6E736572744669656C6420433D22496E736572657A20756E204368616D702220
      483D22496E736572657A20756E204368616D70222F3E3C77706149734F75746C
      696E6520433D22496E636C75657A2064616E73206C65204E6976656175222048
      3D22496E636C75657A2064616E73206C65204E6976656175222F3E3C7770614F
      75746C696E65557020433D224D6F6E74657A206427756E206E69766561752220
      483D224D6F6E74657A206427756E206E6976656175222F3E3C7770614F75746C
      696E65446F776E20433D2244657363656E647265206427756E206E6976656175
      2220483D2244657363656E647265206427756E206E6976656175222F3E3C7770
      614564697448797065726C696E6B20433D22456469746572206C276879706572
      6C69656E2220483D22456469746572206C2768797065726C69656E222F3E3C77
      7061466F6E7453656C656374696F6E20433D224E6F6D206465206C6120506F6C
      6963652220483D224E6F6D206465206C6120506F6C696365222F3E3C77706146
      6F6E7453697A6553656C656374696F6E20433D225461696C6C65206465206C61
      20506F6C6963652220483D225461696C6C65206465206C6120506F6C69636522
      2F3E3C777061466F6E74436F6C6F7253656C656374696F6E20433D22436F756C
      657572206465206C6120506F6C6963652220483D22436F756C65757220646520
      6C6120506F6C696365222F3E3C777061466F6E74424B436F6C6F7253656C6563
      74696F6E20433D224172726963726520706C616E206465732063617261637463
      7265732220483D224172726963726520706C616E206465732063617261637463
      726573222F3E3C777061506172436F6C6F7253656C656374696F6E20433D2241
      72726963726520706C616E206465732070617261677261706865732220483D22
      4172726963726520706C616E20646573207061726167726170686573222F3E3C
      7770615061725374796C6553656C656374696F6E20433D225374796C65206465
      7320617272696372657320706C616E2220483D225374796C6520646573206172
      72696372657320706C616E222F3E3C777061546F456E6420433D224C65206465
      726E6965722220483D224C65206465726E696572222F3E3C777061546F537461
      727420433D224C65207072656D6965722220483D224C65207072656D69657222
      2F3E3C7770614E65787420433D2253756976616E742220483D2253756976616E
      74222F3E3C7770614F4B20433D22506F73746572206C6573206D6F6469666963
      6174696F6E732220483D22506F73746572206C6573206D6F6469666963617469
      6F6E73222F3E3C77706143616E63656C20433D224162616E646F6E6E65722220
      483D224162616E646F6E6E6572222F3E3C77706141646420433D22416A6F7574
      65722220483D22416A6F75746572222F3E3C77706144656C65746520433D2245
      6666616365722220483D2245666661636572222F3E3C7770614564697420433D
      224564697465722220483D22456469746572222F3E3C7770614261636B20433D
      225072E963E964656E742220483D225072E963E964656E74222F3E3C2F575041
      6374696F6E3E0D0A3C5750537472696E673E2020202020202020203C6D654465
      6661756C74556E69745F494E43485F6F725F434D3E494E43483C2F6D65446566
      61756C74556E69745F494E43485F6F725F434D3E0D0A3C6D65556E6974496E63
      683E506F756365733C2F6D65556E6974496E63683E0D0A3C6D65556E6974436D
      3E436D3C2F6D65556E6974436D3E0D0A3C6D6544656661756C74436861725365
      743E303C2F6D6544656661756C74436861725365743E0D0A3C6D6546696C7465
      725254463E46696368696572732052544620282A2E727466297C2A2E5254463C
      2F6D6546696C7465725254463E0D0A3C6D6546696C74657248544D4C3E466963
      68696572732048544D4C20282A2E68746D2C2A2E68746D6C297C2A2E48544D3B
      2A2E48544D4C3C2F6D6546696C74657248544D4C3E0D0A3C6D6546696C746572
      5458543E466963686965727320546578746520282A2E747874297C2A2E545854
      3C2F6D6546696C7465725458543E0D0A3C6D6546696C746572584D4C3E466963
      686965727320584D4C20282A2E786D6C297C2A2E584D4C3C2F6D6546696C7465
      72584D4C3E0D0A3C6D6546696C7465724353533E466963686965727320646520
      5374796C6520282A2E435353297C2A2E4353533C2F6D6546696C746572435353
      3E0D0A3C6D6546696C746572414C4C3E546F7573206C65732066696368696572
      7320282A2E2A297C2A2E2A3C2F6D6546696C746572414C4C3E0D0A3C6D654669
      6C7465723E46696368696572732052544620282A2E727466297C2A2E5254467C
      46696368696572732048544D4C20282A2E68746D2C2A2E68746D6C297C2A2E48
      544D3B2A2E48544D4C7C46696368696572732074657874657320282A2E747874
      297C2A2E5458547C546F7573206C657320666963686965727320282A2E2A297C
      2A2E2A3C2F6D6546696C7465723E0D0A3C6D654F626A4772617068696346696C
      7465723E4669636869657273206772617068697175657320282A2E424D502C2A
      2E574D46297C2A2E424D503B2A2E574D463C2F6D654F626A4772617068696346
      696C7465723E0D0A3C6D654F626A4772617068696346696C7465724578743E46
      69636869657273206772617068697175657320282A2E424D502C2A2E574D462C
      2A2E4A50472C2A2E474946297C2A2E424D503B2A2E574D463B2A2E4A50473B2A
      2E4749463C2F6D654F626A4772617068696346696C7465724578743E0D0A3C6D
      654F626A5465787446696C7465723E5465787466696C657320282A2E54585429
      7C2A2E5458543C2F6D654F626A5465787446696C7465723E0D0A3C6D65446961
      416C4C6566743E4761756368653C2F6D65446961416C4C6566743E0D0A3C6D65
      446961416C43656E7465723E43656E747265723C2F6D65446961416C43656E74
      65723E0D0A3C6D65446961416C52696768743E44726F6974653C2F6D65446961
      416C52696768743E0D0A3C6D65446961416C4A75737469666965643E4A757374
      696669E93C2F6D65446961416C4A75737469666965643E0D0A3C6D6544696159
      65733E4F75693C2F6D654469615965733E0D0A3C6D654469614E6F3E4E6F6E3C
      2F6D654469614E6F3E0D0A3C6D65546B4C6566743E4761756368653C2F6D6554
      6B4C6566743E0D0A3C6D65546B43656E7465723E44726F6974653C2F6D65546B
      43656E7465723E0D0A3C6D65546B52696768743E43656E747265723C2F6D6554
      6B52696768743E0D0A3C6D65546B446563696D616C3E44E963696D616C3C2F6D
      65546B446563696D616C3E0D0A3C6D6553706163696E674D756C7469706C653E
      6D756C7469706C653C2F6D6553706163696E674D756C7469706C653E0D0A3C6D
      6553706163696E6741744C656173743E6175206D6F696E733C2F6D6553706163
      696E6741744C656173743E0D0A3C6D6553706163696E6745786163743E657861
      6374656D656E743C2F6D6553706163696E6745786163743E0D0A3C6D65506170
      6572437573746F6D3E5461696C6C65207370E9636966697175653C2F6D655061
      706572437573746F6D3E0D0A3C6D65436C656172546162733E45666661636572
      20746F7574206C657320746162756C6174696F6E73203F3C2F6D65436C656172
      546162733E0D0A3C6D654F626A44656C6574653E45666661636572206C276F62
      6A65743C2F6D654F626A44656C6574653E0D0A3C6D654F626A496E736572743E
      45666661636572206C6573206F626A6574733C2F6D654F626A496E736572743E
      0D0A3C6D65536176654368616E676564546578743E5361757665676172646572
      206C6573206D6F64696669636174696F6E732064752074657874653F3C2F6D65
      536176654368616E676564546578743E0D0A3C6D65436C6561724368616E6765
      64546578743E4E65207061732074656E697220636F6D70746520646573206D6F
      64696669636174696F6E733F3C2F6D65436C6561724368616E67656454657874
      3E0D0A3C6D6543616E6E6F7452656E616D6546696C653E6E6520706575742072
      656E6F6D6D6572206C652066696368696572202573213C2F6D6543616E6E6F74
      52656E616D6546696C653E0D0A3C6D654572726F725772697465546F46696C65
      3E4E65207065757420E963726972652064616E73206C65206669636869657220
      2573213C2F6D654572726F725772697465546F46696C653E0D0A3C6D65457272
      6F7252656164696E6746696C653E556E65206572726575722073276573207072
      6F64756974206C6F7273206465206C2761636363732061752066696368696572
      202573213C2F6D654572726F7252656164696E6746696C653E0D0A3C6D655573
      657243616E63656C3E566F756C657A20766F7573206162616E646F6E6E657220
      6365747465206F70E9726174696F6E3F3C2F6D655573657243616E63656C3E0D
      0A3C6D6557726F6E67466F726D61743E4C652066696368696572207220756E20
      6D61757661697320666F726D617420213C2F6D6557726F6E67466F726D61743E
      0D0A3C6D655265706F727454656D706C6174654572723E457272657572206461
      6E73206C65206D6F64636C6520647520526170706F727420213C2F6D65526570
      6F727454656D706C6174654572723E0D0A3C6D65546578744E6F74466F756E64
      3E5465787465206E6F6E2074726F7576E93C2F6D65546578744E6F74466F756E
      643E0D0A3C6D654E6F53656C656374696F6E3E50617320646520746578746520
      73E96C656374696F6E6EE9213C2F6D654E6F53656C656374696F6E3E0D0A3C6D
      654F626A4E6F74537570706F727465643E4E652070657574207574696C697365
      7220646573206F626A6574732064696666E972656E7473206475207479706520
      54574F626A6563742E3C2F6D654F626A4E6F74537570706F727465643E0D0A3C
      6D654F626A477261706869634E6F744C696E6B65643E4C6520737570706F7274
      2064657320666F6E6374696F6E732067726170686971756573206E2765737420
      70617320696E636C75732E20566575696C6C657A2072616A6F75746572206C27
      756E6974E9205750456D4F424A207220766F7472652070726F6A65742E3C2F6D
      654F626A477261706869634E6F744C696E6B65643E0D0A3C6D65526563757273
      697665546F6F6C62617255736167653E4C612070726F707269E974E9204E6578
      74546F6F6C42617220657374207574696C6973E9206465206D616E6963726520
      72E9637572736976653C2F6D65526563757273697665546F6F6C626172557361
      67653E0D0A3C6D6557726F6E6753637265656E6D6F64653E4D61757661697320
      53637265656E5265734D6F64652064616E73206C276F626A6574203C2F6D6557
      726F6E6753637265656E6D6F64653E0D0A3C6D65556E646566696E6564496E73
      657274706F696E743E506F696E74206427696E73657274696F6E206E6F6E2064
      E966696E692E20496E64697175657220756E20546167206F7520756E204E6F6D
      206465206368616D703C2F6D65556E646566696E6564496E73657274706F696E
      743E0D0A3C6D654E6F74537570706F7274656450726F70657274793E43657474
      652070726F707269E974E9206E276573742070617320656E636F726520737570
      706F7274E9653C2F6D654E6F74537570706F7274656450726F70657274793E0D
      0A3C6D655573654F6E6C794269746D6170733E5574696C6973657220756E6971
      75656D656E7420646573206269746D6170733C2F6D655573654F6E6C79426974
      6D6170733E0D0A3C6D6557726F6E6755736167654F6646617374417070656E64
      3E4E6520706575742072616A6F75746572206475207465787465206175206669
      6368696572203A20266C743B73656C662667743B3C2F6D6557726F6E67557361
      67654F6646617374417070656E643E0D0A3C6D6550616C65747465436F6D706C
      6574656C79557365643E546F75746573206C657320636F756C65757273206465
      206C612070616C65747465206F6E7420E974E9207574696C6973E93C2F6D6550
      616C65747465436F6D706C6574656C79557365643E0D0A3C6D65577269746572
      436C6173734E6F74466F756E643E4C6120636C61737365202671756F743B5465
      78742D5772697465722671756F743B2065737420696E74726F757661626C653C
      2F6D65577269746572436C6173734E6F74466F756E643E0D0A3C6D6552656164
      6572436C6173734E6F74466F756E643E4D61757661697320617267756D656E74
      73213C2F6D65526561646572436C6173734E6F74466F756E643E0D0A3C6D6557
      726F6E67417267756D656E744572726F723E4C6120636C61737365202671756F
      743B546578742D5265616465722671756F743B2065737420696E74726F757661
      626C653C2F6D6557726F6E67417267756D656E744572726F723E0D0A3C6D6549
      4F436C6173734572726F723E436C61737365202671756F743B494F2671756F74
      3B20696E636F72727265637465203A3C2F6D65494F436C6173734572726F723E
      0D0A3C6D654E6F74537570706F727465644572726F723E4D6F6465206E6F6E20
      737570706F7274E93C2F6D654E6F74537570706F727465644572726F723E0D0A
      3C6D6552656164793E507265743C2F6D6552656164793E0D0A3C6D6552656164
      696E673E6C656374757265202E2E2E3C2F6D6552656164696E673E0D0A3C6D65
      57726974696E673EE963726974757265202E2E2E3C2F6D6557726974696E673E
      0D0A3C6D65466F726D6174413E666F726D617474616765202E2E2E3C2F6D6546
      6F726D6174413E0D0A3C6D65466F726D6174423E666F726D617474616765202E
      2E2E3C2F6D65466F726D6174423E0D0A3C6D65436C6561724D656D6F72793E69
      6E697469616C69736174696F6E206DE96D6F6972653C2F6D65436C6561724D65
      6D6F72793E0D0A3C6D6552696368546578743E524943483C2F6D655269636854
      6578743E0D0A3C6D65506C61696E546578743E504C41494E3C2F6D65506C6169
      6E546578743E0D0A3C6D655379734572726F723E45727265757220496E746572
      6E653C2F6D655379734572726F723E0D0A3C6D657574416E793E4D6F64696669
      636174696F6E733C2F6D657574416E793E0D0A3C6D657574496E7075743E456E
      7472E9653C2F6D657574496E7075743E0D0A3C6D65757444656C657465546578
      743E456666616365723C2F6D65757444656C657465546578743E0D0A3C6D6575
      744368616E6765417474726962757465733E4D6F64696669636174696F6E2064
      6573204174747269627574733C2F6D6575744368616E67654174747269627574
      65733E0D0A3C6D6575744368616E6765496E64656E743E4D6F64696669636174
      696F6E20647520666F726D61746167653C2F6D6575744368616E6765496E6465
      6E743E0D0A3C6D6575744368616E676553706163696E673E4D6F646966696361
      74696F6E20646573206573706163656D656E74733C2F6D6575744368616E6765
      53706163696E673E0D0A3C6D6575744368616E6765416C69676E6D656E743E4D
      6F64696669636174696F6E2064657320616C69676E656D656E74733C2F6D6575
      744368616E6765416C69676E6D656E743E0D0A3C6D6575744368616E67655461
      62733E4D6F64696669636174696F6E2064657320546162756C6174696F6E733C
      2F6D6575744368616E6765546162733E0D0A3C6D6575744368616E6765426F72
      6465723E4D6F64696669636174696F6E2064657320426F7264733C2F6D657574
      4368616E6765426F726465723E0D0A3C6D65757444656C65746553656C656374
      696F6E3E4566666163656D656E743C2F6D65757444656C65746553656C656374
      696F6E3E0D0A3C6D65757444726167416E6444726F703E476C69737365722044
      E9706C616365723C2F6D65757444726167416E6444726F703E0D0A3C6D657574
      50617374653E436F6C6C65723C2F6D65757450617374653E0D0A3C6D65757443
      68616E67655461626C653E4368616E676572206C61205461626C653C2F6D6575
      744368616E67655461626C653E0D0A3C6D6575744368616E6765477261706869
      633E4368616E676572206C65204772617068697175653C2F6D6575744368616E
      6765477261706869633E0D0A3C6D6575744368616E6765436F64653E4368616E
      676572206C6520436F64653C2F6D6575744368616E6765436F64653E0D0A3C6D
      6575745570646174655374796C653E4D6973652072206A6F7572206475205374
      796C653C2F6D6575745570646174655374796C653E0D0A3C6D6575744368616E
      676554656D706C6174653E4D6973652072206A6F7572206475204D6F64636C65
      3C2F6D6575744368616E676554656D706C6174653E0D0A3C6D657574496E7365
      7274426F6F6B6D61726B3E496E73E972657220756E20626F6F6B6D61726B3C2F
      6D657574496E73657274426F6F6B6D61726B3E0D0A3C6D657574496E73657274
      48797065726C696E6B3E496E73E972657220756E2068797065726C69656E203C
      2F6D657574496E7365727448797065726C696E6B3E0D0A3C6D657574496E7365
      72744669656C643E496E73E972657A20756E206368616D703C2F6D657574496E
      736572744669656C643E0D0A3C2F5750537472696E673E0D0A3C575054446C67
      3E2020202020202020203C57505374796C65446566696E6974696F6E20433D22
      5374796C6520646573207061726167726170686573222043533D2231223E2020
      202020202020202020203C6C6162507265766965775061726167726170682043
      3D225072E976697375616C69736572202D2050617261677261706865222F3E3C
      6C616250726576696577466F6E7420433D225072E976697375616C6973657220
      2D20506F6C696365732064652063617261637463726573222F3E3C6C61624E61
      6D6520433D224E6F6D222F3E3C6C616242617365644F6E20433D22426173E920
      737572222F3E3C4E65775374796C6520483D224372E9657220756E206E6F7576
      656175207374796C65222F3E3C44656C5374796C6520483D2245666661636572
      2F5265706C61636572206C65207374796C65222F3E3C4C6F61645374796C6553
      6865657420483D224368617267657220756E6520666575696C6C652064652073
      74796C65222F3E3C536176655374796C65536865657420483D22536175766572
      20636574746520666575696C6C65206465207374796C65222F3E3C4C6F636174
      65546869735374796C65496E5465787420483D224C6F63616C69736572206C65
      207374796C652073E96C656374696F6E6EE92064616E73206C65207465787465
      222F3E3C62746E4F6B20433D2226616D703B56616C69646572222F3E3C62746E
      43616E63656C20433D224162616E646F6E6E6572222F3E3C62746E4368616E67
      655374796C6520433D2226616D703B4368616E6765722220483D224368616E67
      6572206365207374796C65222F3E3C2F57505374796C65446566696E6974696F
      6E3E0D0A3C57504F6E655374796C65446566696E6974696F6E20433D224D6F64
      6966696572206365205374796C65222043533D2231223E202020202020202020
      2020203C6C61624E756D6265724C6576656C20433D224E6976656175206E756D
      E9726F222F3E3C6C616242617365644F6E20433D22426173E920737572222F3E
      3C6C61624E6578745374796C6520433D2250726F636861696E207374796C6522
      2F3E3C6C61624E616D6520433D224E6F6D222F3E3C6C6162466F6E7420433D22
      506F6C696365222F3E3C6C616253697A6520433D225461696C6C65222F3E3C6C
      6162436F6C6F727320433D22436F756C65757273222F3E3C6C6162426F6C6420
      433D2247726173222F3E3C6C61624974616C696320433D224974616C69717565
      222F3E3C6C6162556E6465726C696E6520433D22536F756C69676E6572222F3E
      3C6C616249734F75746C696E6520433D22457374206175206E6976656175204F
      75746C696E65222F3E3C6C61624B65657054657874546F657468657220433D22
      726573657276E9222F3E3C6C61624B656570576974684E65787420433D227265
      73657276E9222F3E3C6C616249734368617261637465725374796C6520433D22
      726573657276E9222F3E3C4D6F64696679456E74727920433D2226616D703B46
      6F726D6174222F3E3C62746E4F6B20433D2226616D703B56616C69646572222F
      3E3C62746E43616E63656C20433D224162616E646F6E6E6572222F3E3C506F70
      75704D656E75313E2020202020202020202020202020203C5061726167726170
      6850726F706572746965733120433D22416C69676E656D656E742F4573706163
      656D656E74732F496E64656E746174696F6E73222F3E3C426F72646572733120
      433D22426F7264732F4F6D627261676573222F3E3C54616273746F7073312043
      3D22546162756C6174696F6E73222F3E3C4E756D626572733120433D224E756D
      E9726F73222F3E3C2F506F7075704D656E75313E0D0A3C2F57504F6E65537479
      6C65446566696E6974696F6E3E0D0A3C575050726576696577466F726D20433D
      22416666696368616765206176616E7420696D7072657373696F6E222043533D
      2231223E2020202020202020202020203C62746E4578697420483D224665726D
      6572206C612066656E657465222F3E3C62746E46756C6C5061676520483D2241
      66666963686572206C61207061676520656E7469637265222F3E3C62746E446F
      75626C655061676520483D224166666963686572206465757820706167657322
      2F3E3C62746E50616765576964746820483D2246616972652074656E69722064
      616E73206C61206C617267657572222F3E3C62746E5A6F6F6D4F757420483D22
      416772616E646972222F3E3C62746E5A6F6F6D496E20483D2252E97472E96369
      72222F3E3C62746E507265765061676520483D2250616765207072E963E96465
      6E7465222F3E3C62746E4E6578745061676520483D2250616765207375697661
      6E7465222F3E3C62746E5072696E7420483D22496D7072696D6572222F3E3C62
      746E5072696E74536574757020483D22436F6E66696775726174696F6E206465
      206C27696D7072696D616E7465222F3E3C62746E536176654578706F72742048
      3D22536175766572206C652066696368696572222F3E3C2F5750507265766965
      77466F726D3E0D0A3C57505061676550726F7020433D224D69736520656E2070
      616765222043533D2231223E2020202020202020202020203C50617065725369
      7A6520433D225461696C6C6520647520506170696572222F3E3C6C6162576964
      746820433D224C617267657572222F3E3C6C616248656967687420433D226861
      7574657572222F3E3C4F7269656E746174696F6E20433D224F7269656E746174
      696F6E222049303D22506F727472616974222049313D2250617973616765222F
      3E3C4D617267696E7320433D224D6172676573222F3E3C6C6162546F7020433D
      2248617574222F3E3C6C6162426F74746F6D20433D22426173222F3E3C6C6162
      4C65667420433D22476175636865222F3E3C6C6162526967687420433D224472
      6F697465222F3E3C4865616465724D61726720433D22456E74657465222F3E3C
      466F6F7465724D61726720433D2250696564732064652050616765222F3E3C62
      746E4F4B20433D2256616C69646572222F3E3C62746E43616E63656C20433D22
      4162616E646F6E6E6572222F3E3C62746E5072696E74657220433D2226616D70
      3B496D7072696D6572202E2E2E222F3E3C2F57505061676550726F703E0D0A3C
      575050617261677261706850726F7020433D22466F726D617420647520506172
      616772617068222043533D2231223E2020202020202020202020203C6C616246
      6972737420433D225072656D69637265204C69676E65222F3E3C6C61624C6566
      7420433D22476175636865222F3E3C6C6162526967687420433D2244726F6974
      65222F3E3C6C61624265666F726520433D224176616E74222F3E3C6C61624C69
      6E6573706163696E6720433D224573706163656D656E7420646573206C69676E
      6573222F3E3C6C6162416674657220433D22417072E973222F3E3C6C6162416C
      69676E6D656E7420433D22416C69676E656D656E74222F3E3C6C616256616C75
      6520433D2256616C657572222F3E3C6C616253706163696E6720433D22457370
      6163656D656E74222F3E3C6C6162496E64656E7420433D22496E64656E746174
      696F6E222F3E3C4275744F4B20433D224F4B222F3E3C42757443616E63656C20
      433D224162616E646F6E6E6572222F3E3C42757455706461746520433D224D69
      73652072206A6F7572222F3E3C2F575050617261677261706850726F703E0D0A
      3C5750506172616772617068426F726420433D22426F726473206574204F6D62
      7261676573222043533D2231223E2020202020202020202020203C6C61625368
      6164696E6720433D224F6D627261676573222F3E3C6472426F7820433D22426F
      697465222F3E3C426F726465727320433D22426F726473222F3E3C62746E4F6B
      20433D2226616D703B56616C69646572222F3E3C62746E43616E63656C20433D
      224162616E646F6E6E6572222F3E3C62746E55706461746520433D224D697365
      2072206A6F7572222F3E3C5374796C6520433D225374796C65222F3E3C6C6162
      576964746820433D224C617267657572222F3E3C6C6162537061636520433D22
      4573706163656D656E74222F3E3C4E646F75626C6520433D224C69676E652044
      6F75626C65222F3E3C446F7474656420433D224C69676E6520706F696E74696C
      6CE9222F3E3C2F5750506172616772617068426F72643E0D0A3C575054616244
      69616C6F6720433D22546162756C6174696F6E73222043533D2231223E202020
      2020202020202020203C6C616244656661756C7454616220433D22546162756C
      6174696F6E207061722064E9666175743A222F3E3C62746E44656C6574652043
      3D223F222F3E3C62746E44656C657465416C6C20433D22456666616365722026
      616D703B546F7574222F3E3C62746E4F6B20433D2226616D703B56616C696465
      72222F3E3C62746E43616E63656C20433D224162616E646F6E6E6572222F3E3C
      416C69676E6D656E7447726F757020433D2220416C69676E656D656E74202220
      49303D2226616D703B476175636865222049313D2226616D703B44726F697465
      222049323D2226616D703B43656E7472E9222049333D2226616D703B44656369
      6D616C65222F3E3C67627854616253746F7020433D2220417272657420646520
      6C6120546162756C6174696F6E20222F3E3C62746E496E7365727420433D2226
      616D703B496E73E9726572222F3E3C2F57505461624469616C6F673E0D0A3C57
      5053796D626F6C4469616C6F6720433D2253796D626F6C65222043533D223122
      3E2020202020202020202020203C6C6162466F6E7420433D22506F6C69636522
      2F3E3C43686172436F646520433D222020222F3E3C62746E43616E63656C2043
      3D224162616E646F6E6E6572222F3E3C4F4B427574746F6E20433D2256616C69
      646572222F3E3C2F575053796D626F6C4469616C6F673E0D0A3C57505461626C
      654469616C6F6720433D22496E73657274696F6E206427756E65205461626C65
      222043533D2231223E2020202020202020202020203C6C6162436F6C756D6E73
      20433D224E6F6D62726520646520636F6C6F6E6E6573203A222F3E3C6C616252
      6F777320433D224E6F6D627265206465206C69676E6573203A222F3E3C6C6162
      416C69676E6D656E7420433D22416C69676E656D656E74222F3E3C6C61625769
      64746820433D224C6172676575723A222F3E3C6C6162426F7264657220433D22
      426F7264733A222F3E3C62746E4F6B20433D2226616D703B56616C6964657222
      2F3E3C62746E43616E63656C20433D224162616E646F6E6E6572222F3E3C2F57
      505461626C654469616C6F673E0D0A3C575042756C6C65744469616C6F672043
      3D225369676E657473222043533D2231223E2020202020202020202020203C62
      746E4F6B20433D2226616D703B56616C69646572222F3E3C62746E43616E6365
      6C20433D224162616E646F6E6E6572222F3E3C2F575042756C6C65744469616C
      6F673E0D0A3C57505265706F727442616E64734469616C6F67466F726D20433D
      2250726F707269E974E973206465732062616E6465732064657320526170706F
      727473222043533D2231223E2020202020202020202020203C6C616256697369
      62696C69747920433D225669736962696C6974E9222F3E3C6C61624461746162
      61736520433D224261736520646520646F6E6EE96573222F3E3C6C616242616E
      645479706520433D22547970652064652042616E6465222F3E3C6C616242616E
      644F7074696F6E7320433D224F7074696F6E73206465732042616E646573222F
      3E3C466F726D50616E656C3120433D2220222F3E3C6C61625374617274436F64
      6520433D22436F64652064652064E970617274222F3E3C6C6162507265706172
      65436F646520433D22436F64652028506F75722063686171756520626F75636C
      6529222F3E3C6C6162456E64436F646520433D22436F64652064652046696E22
      2F3E3C4170706C79466F726D756C617320483D2244E966696E697220756E206E
      6F6D20657420756E6520666F726D756C652072206C612063656C6C756C65206F
      752061752072206C612073E96C656374696F6E2064652063656C6C756C652063
      6F7572616E746520222F3E3C6C6162466F726D756C617320433D22466F726D75
      6C6573222F3E3C49676E6F72654368616E676520483D22566F7573206E652070
      6F7576657A20706173206368616E67657221222F3E3C436865636B5374726574
      636865644461746120433D22456E747265206C657320646F6E6EE9657320E974
      6972E965732220483D225574696C6973657220756E697175656D656E74206176
      616E742F617072E973206C657320646F6E6EE9657320E9746972E96573222F3E
      3C436865636B4265747765656E4461746120433D22456E747265206C65732064
      6F6E6EE96573206465732042616E6465732220483D225574696C69736572206C
      657320656E74657465732F7069656473206465207061676520656E747265206C
      657320646F6E6EE96573206465732062616E646573222F3E3C436865636B4F75
      74736964654461746120433D2244E96275742F46696E2064657320646F6E6EE9
      6573206465207A6F6E652220483D225365756C656D656E7420706F7572206C65
      7320656E74657465732F70696564732064652070616765203A205574696C6973
      6572206C657320646F6E6EE965732072206C27657874E97269657572222F3E3C
      436865636B5374726574636861626C6520433D22457469726572206C65207465
      7874652220483D225574696C6973657220756E697175656D656E74206176616E
      742F617072E97320756E20746578746520E9746972E9222F3E3C2F5750526570
      6F727442616E64734469616C6F67466F726D3E0D0A3C2F575054446C673E0D0A
      3C2F46523E0D0A3C454E3E2020202020203C5750537472696E673E2020202020
      202020203C6D6544656661756C74556E69745F494E43485F6F725F434D3E494E
      43483C2F6D6544656661756C74556E69745F494E43485F6F725F434D3E0D0A3C
      6D65556E6974496E63683E496E63683C2F6D65556E6974496E63683E0D0A3C6D
      65556E6974436D3E436D3C2F6D65556E6974436D3E0D0A3C6D6544656661756C
      74436861725365743E303C2F6D6544656661756C74436861725365743E0D0A3C
      6D6546696C7465725254463E5254462066696C657320282A2E727466297C2A2E
      5254463C2F6D6546696C7465725254463E0D0A3C6D6546696C74657248544D4C
      3E48544D4C2066696C657320282A2E68746D2C2A2E68746D6C297C2A2E48544D
      3B2A2E48544D4C3C2F6D6546696C74657248544D4C3E0D0A3C6D6546696C7465
      725458543E546578742066696C657320282A2E747874297C2A2E5458543C2F6D
      6546696C7465725458543E0D0A3C6D6546696C746572584D4C3E584D4C206669
      6C657320282A2E786D6C297C2A2E584D4C3C2F6D6546696C746572584D4C3E0D
      0A3C6D6546696C7465724353533E5374796C657368656574732066696C657320
      282A2E435353297C2A2E4353533C2F6D6546696C7465724353533E0D0A3C6D65
      46696C746572414C4C3E416C6C2066696C657320282A2E2A297C2A2E2A3C2F6D
      6546696C746572414C4C3E0D0A3C6D6546696C7465723E5254462066696C6573
      20282A2E727466297C2A2E5254467C48544D4C2066696C657320282A2E68746D
      2C2A2E68746D6C297C2A2E48544D3B2A2E48544D4C7C546578742066696C6573
      20282A2E747874297C2A2E5458547C416C6C2066696C657320282A2E2A297C2A
      2E2A3C2F6D6546696C7465723E0D0A3C6D654F626A4772617068696346696C74
      65723E477261706869632046696C657320282A2E424D502C2A2E574D46297C2A
      2E424D503B2A2E574D463C2F6D654F626A4772617068696346696C7465723E0D
      0A3C6D654F626A4772617068696346696C7465724578743E4772617068696320
      46696C657320282A2E424D502C2A2E574D462C2A2E4A50472C2A2E474946297C
      2A2E424D503B2A2E574D463B2A2E4A50473B2A2E4749463C2F6D654F626A4772
      617068696346696C7465724578743E0D0A3C6D654F626A5465787446696C7465
      723E5465787466696C657320282A2E545854297C2A2E5458543C2F6D654F626A
      5465787446696C7465723E0D0A3C6D65446961416C4C6566743E4C6566743C2F
      6D65446961416C4C6566743E0D0A3C6D65446961416C43656E7465723E43656E
      7465723C2F6D65446961416C43656E7465723E0D0A3C6D65446961416C526967
      68743E52696768743C2F6D65446961416C52696768743E0D0A3C6D6544696141
      6C4A75737469666965643E4A75737469666965643C2F6D65446961416C4A7573
      7469666965643E0D0A3C6D654469615965733E5965733C2F6D65446961596573
      3E0D0A3C6D654469614E6F3E4E6F3C2F6D654469614E6F3E0D0A3C6D65546B4C
      6566743E4C6566743C2F6D65546B4C6566743E0D0A3C6D65546B43656E746572
      3E52696768743C2F6D65546B43656E7465723E0D0A3C6D65546B52696768743E
      43656E7465723C2F6D65546B52696768743E0D0A3C6D65546B446563696D616C
      3E446563696D616C3C2F6D65546B446563696D616C3E0D0A3C6D655370616369
      6E674D756C7469706C653E6D756C7469706C653C2F6D6553706163696E674D75
      6C7469706C653E0D0A3C6D6553706163696E6741744C656173743E6174206C65
      6173743C2F6D6553706163696E6741744C656173743E0D0A3C6D655370616369
      6E6745786163743E65786163746C793C2F6D6553706163696E6745786163743E
      0D0A3C6D655061706572437573746F6D3E437573746F6D2053697A653C2F6D65
      5061706572437573746F6D3E0D0A3C6D65436C656172546162733E44656C6574
      6520616C6C207461622073746F70733F3C2F6D65436C656172546162733E0D0A
      3C6D654F626A44656C6574653E44656C65746520746865206F626A6563743C2F
      6D654F626A44656C6574653E0D0A3C6D654F626A496E736572743E496E736572
      74206E6577206F626A6563743C2F6D654F626A496E736572743E0D0A3C6D6553
      6176654368616E676564546578743E53617665206368616E6765642074657874
      3F3C2F6D65536176654368616E676564546578743E0D0A3C6D65436C65617243
      68616E676564546578743E44697363617264206368616E6765733F3C2F6D6543
      6C6561724368616E676564546578743E0D0A3C6D6543616E6E6F7452656E616D
      6546696C653E43616E6E6F742072656E616D652066696C65202573213C2F6D65
      43616E6E6F7452656E616D6546696C653E0D0A3C6D654572726F725772697465
      546F46696C653E43616E6E6F7420777269746520746F2066696C65202573213C
      2F6D654572726F725772697465546F46696C653E0D0A3C6D654572726F725265
      6164696E6746696C653E4572726F72206F63637572726564207768656E207265
      6164696E672066696C65202573213C2F6D654572726F7252656164696E674669
      6C653E0D0A3C6D655573657243616E63656C3E446F20796F752077616E742074
      6F2061626F7274206F7065726174696F6E3F3C2F6D655573657243616E63656C
      3E0D0A3C6D6557726F6E67466F726D61743E46696C65206861732077726F6E67
      20666F726D6174213C2F6D6557726F6E67466F726D61743E0D0A3C6D65526570
      6F727454656D706C6174654572723E4572726F7220696E205265706F72742054
      656D706C617465213C2F6D655265706F727454656D706C6174654572723E0D0A
      3C6D65546578744E6F74466F756E643E54657874206E6F7420666F756E643C2F
      6D65546578744E6F74466F756E643E0D0A3C6D654E6F53656C656374696F6E3E
      4E6F2074657874207761732073656C6563746564213C2F6D654E6F53656C6563
      74696F6E3E0D0A3C6D654F626A4E6F74537570706F727465643E43616E6E6F74
      20757365206F74686572206F626A65637473207468616E206F66207479706520
      5457504F626A6563742E3C2F6D654F626A4E6F74537570706F727465643E0D0A
      3C6D654F626A477261706869634E6F744C696E6B65643E477261706869632073
      7570706F727420776173206E6F74206C696E6B65642E20506C6561736520696E
      636C75646520756E6974205750456D4F424A20746F2070726F6A6563742E3C2F
      6D654F626A477261706869634E6F744C696E6B65643E0D0A3C6D655265637572
      73697665546F6F6C62617255736167653E70726F7065727479204E657874546F
      6F6C426172207761732075736564207265637572736976656C793C2F6D655265
      63757273697665546F6F6C62617255736167653E0D0A3C6D6557726F6E675363
      7265656E6D6F64653E57726F6E672053637265656E5265734D6F646520696E20
      6F626A656374203C2F6D6557726F6E6753637265656E6D6F64653E0D0A3C6D65
      556E646566696E6564496E73657274706F696E743E496E73657274706F696E74
      206E6F7420646566696E65642E2050726F7669646520746167206F7220666965
      6C646E616D653C2F6D65556E646566696E6564496E73657274706F696E743E0D
      0A3C6D654E6F74537570706F7274656450726F70657274793E54686973207072
      6F7065727479206973206E6F742079657420737570706F727465643C2F6D654E
      6F74537570706F7274656450726F70657274793E0D0A3C6D655573654F6E6C79
      4269746D6170733E506C6561736520757365206F6E6C79206269746D6170733C
      2F6D655573654F6E6C794269746D6170733E0D0A3C6D6557726F6E6755736167
      654F6646617374417070656E643E63616E6E6F7420617070656E642074657874
      20746F20266C743B73656C662667743B3C2F6D6557726F6E6755736167654F66
      46617374417070656E643E0D0A3C6D6550616C65747465436F6D706C6574656C
      79557365643E416C6C20636F6C6F727320696E2070616C6574746520696E2075
      73653C2F6D6550616C65747465436F6D706C6574656C79557365643E0D0A3C6D
      65577269746572436C6173734E6F74466F756E643E546578742D577269746572
      20636C617373206E6F7420666F756E64203C2F6D65577269746572436C617373
      4E6F74466F756E643E0D0A3C6D65526561646572436C6173734E6F74466F756E
      643E57726F6E6720417267756D656E7473213C2F6D65526561646572436C6173
      734E6F74466F756E643E0D0A3C6D6557726F6E67417267756D656E744572726F
      723E546578742D52656164657220636C617373206E6F7420666F756E64203C2F
      6D6557726F6E67417267756D656E744572726F723E0D0A3C6D65494F436C6173
      734572726F723E496E636F727265637420494F20436C617373203A3C2F6D6549
      4F436C6173734572726F723E0D0A3C6D654E6F74537570706F72746564457272
      6F723E4D6F6465206E6F7420737570706F727465643C2F6D654E6F7453757070
      6F727465644572726F723E0D0A3C6D6552656164793E52656164793C2F6D6552
      656164793E0D0A3C6D6552656164696E673E72656164696E67202E2E2E3C2F6D
      6552656164696E673E0D0A3C6D6557726974696E673E77726974696E67202E2E
      2E3C2F6D6557726974696E673E0D0A3C6D65466F726D6174413E666F726D6174
      74696E67202E2E2E3C2F6D65466F726D6174413E0D0A3C6D65466F726D617442
      3E666F726D617474696E67202E2E2E3C2F6D65466F726D6174423E0D0A3C6D65
      436C6561724D656D6F72793E696E697469616C697A65206D656D6F72793C2F6D
      65436C6561724D656D6F72793E0D0A3C6D6552696368546578743E524943483C
      2F6D6552696368546578743E0D0A3C6D65506C61696E546578743E504C41494E
      3C2F6D65506C61696E546578743E0D0A3C6D655379734572726F723E496E7465
      726E616C204572726F723C2F6D655379734572726F723E0D0A3C6D657574416E
      793E4368616E6765733C2F6D657574416E793E0D0A3C6D657574496E7075743E
      496E7075743C2F6D657574496E7075743E0D0A3C6D65757444656C6574655465
      78743E44656C6574653C2F6D65757444656C657465546578743E0D0A3C6D6575
      744368616E6765417474726962757465733E417474726962757465204D6F6469
      6669636174696F6E3C2F6D6575744368616E6765417474726962757465733E0D
      0A3C6D6575744368616E6765496E64656E743E496E64656E74204D6F64696669
      636174696F6E3C2F6D6575744368616E6765496E64656E743E0D0A3C6D657574
      4368616E676553706163696E673E53706163696E67204D6F6469666963617469
      6F6E3C2F6D6575744368616E676553706163696E673E0D0A3C6D657574436861
      6E6765416C69676E6D656E743E416C69676E7B206D656E74204D6F6469666963
      6174696F6E3C2F6D6575744368616E6765416C69676E6D656E743E0D0A3C6D65
      75744368616E6765546162733E54616273204D6F64696669636174696F6E3C2F
      6D6575744368616E6765546162733E0D0A3C6D6575744368616E6765426F7264
      65723E426F72646572204D6F64696669636174696F6E3C2F6D6575744368616E
      6765426F726465723E0D0A3C6D65757444656C65746553656C656374696F6E3E
      44656C6574696F6E3C2F6D65757444656C65746553656C656374696F6E3E0D0A
      3C6D65757444726167416E6444726F703E4472616720616E642044726F703C2F
      6D65757444726167416E6444726F703E0D0A3C6D65757450617374653E506173
      74653C2F6D65757450617374653E0D0A3C6D6575744368616E67655461626C65
      3E4368616E6765205461626C653C2F6D6575744368616E67655461626C653E0D
      0A3C6D6575744368616E6765477261706869633E4368616E6765204772617068
      69633C2F6D6575744368616E6765477261706869633E0D0A3C6D657574436861
      6E6765436F64653E4368616E676520436F64653C2F6D6575744368616E676543
      6F64653E0D0A3C6D6575745570646174655374796C653E557064617465205374
      796C653C2F6D6575745570646174655374796C653E0D0A3C6D6575744368616E
      676554656D706C6174653E4368616E67652054656D706C6174653C2F6D657574
      4368616E676554656D706C6174653E0D0A3C6D657574496E73657274426F6F6B
      6D61726B3E496E7365727420426F6F6B6D61726B3C2F6D657574496E73657274
      426F6F6B6D61726B3E0D0A3C6D657574496E7365727448797065726C696E6B3E
      496E736572742048797065726C696E6B3C2F6D657574496E7365727448797065
      726C696E6B3E0D0A3C6D657574496E736572744669656C643E496E7365727420
      4669656C643C2F6D657574496E736572744669656C643E0D0A3C2F5750537472
      696E673E0D0A3C575054446C673E2020202020202020203C57505374796C6544
      6566696E6974696F6E20433D22506172616772617068205374796C6573222043
      533D2231223E2020202020202020202020203C6C616250726576696577506172
      61677261706820433D2250726576696577202D20506172616772617068222F3E
      3C6C616250726576696577466F6E7420433D2250726576696577202D20466F6E
      74222F3E3C6C61624E616D6520433D224E616D65222F3E3C6C61624261736564
      4F6E20433D224261736564206F6E222F3E3C4E65775374796C6520483D224372
      656174652061206E6577205374796C65222F3E3C44656C5374796C6520483D22
      44656C6574652F5265706C61636520746865207374796C65222F3E3C4C6F6164
      5374796C65536865657420483D224C6F61642061207374796C65736865657422
      2F3E3C536176655374796C65536865657420483D225361766520746869732073
      74796C657368656574222F3E3C4C6F63617465546869735374796C65496E5465
      787420483D224C6F63617465207468652073656C6563746564207374796C6520
      696E207468652074657874222F3E3C62746E4F6B20433D2226616D703B4F6B22
      2F3E3C62746E43616E63656C20433D2243616E63656C222F3E3C62746E436861
      6E67655374796C6520433D2226616D703B4368616E67652220483D224368616E
      67652074686973205374796C65222F3E3C2F57505374796C65446566696E6974
      696F6E3E0D0A3C57504F6E655374796C65446566696E6974696F6E20433D224D
      6F64696679205374796C65222043533D2231223E202020202020202020202020
      3C6C61624E756D6265724C6576656C20433D224E756D626572204C6576656C22
      2F3E3C6C616242617365644F6E20433D224261736564206F6E222F3E3C6C6162
      4E6578745374796C6520433D224E657874205374796C65222F3E3C6C61624E61
      6D6520433D224E616D65222F3E3C6C6162466F6E7420433D22466F6E74222F3E
      3C6C616253697A6520433D2253697A65222F3E3C6C6162436F6C6F727320433D
      22436F6C6F7273222F3E3C6C6162426F6C6420433D22426F6C64222F3E3C6C61
      624974616C696320433D224974616C6963222F3E3C6C6162556E6465726C696E
      6520433D22556E6465726C696E65222F3E3C6C616249734F75746C696E652043
      3D224973204F75746C696E65204C6576656C222F3E3C6C61624B656570546578
      74546F657468657220433D227265736572766564222F3E3C6C61624B65657057
      6974684E65787420433D227265736572766564222F3E3C6C6162497343686172
      61637465725374796C6520433D227265736572766564222F3E3C4D6F64696679
      456E74727920433D2226616D703B466F726D6174222F3E3C62746E4F6B20433D
      2226616D703B4F6B222F3E3C62746E43616E63656C20433D2243616E63656C22
      2F3E3C506F7075704D656E75313E2020202020202020202020202020203C5061
      7261677261706850726F706572746965733120433D22416C69676E6D656E742F
      53706163696E672F496E64656E7473222F3E3C426F72646572733120433D2242
      6F72646572732F53686164696E67222F3E3C54616273746F70733120433D2254
      616273746F7073222F3E3C4E756D626572733120433D224E756D62657273222F
      3E3C2F506F7075704D656E75313E0D0A3C2F57504F6E655374796C6544656669
      6E6974696F6E3E0D0A3C575050726576696577466F726D20433D225072696E74
      2D50726576696577222043533D2231223E2020202020202020202020203C6274
      6E4578697420483D22436C6F7365204469616C6F67222F3E3C62746E46756C6C
      5061676520483D2253686F772046756C6C2050616765222F3E3C62746E446F75
      626C655061676520483D2253686F772054776F205061676573222F3E3C62746E
      50616765576964746820483D2246697420746F205769647468222F3E3C62746E
      5A6F6F6D4F757420483D225A6F6F6D204F7574222F3E3C62746E5A6F6F6D496E
      20483D225A6F6F6D20496E222F3E3C62746E507265765061676520483D225072
      6576696F732050616765222F3E3C62746E4E6578745061676520483D224E6578
      742050616765222F3E3C62746E5072696E7420483D225072696E74222F3E3C62
      746E5072696E74536574757020483D225365747570205072696E746572222F3E
      3C62746E536176654578706F727420483D22536176652046696C65222F3E3C2F
      575050726576696577466F726D3E0D0A3C57505061676550726F7020433D2250
      616765204C61796F7574222043533D2231223E2020202020202020202020203C
      506170657253697A6520433D22506170657273697A65222F3E3C6C6162576964
      746820433D225769647468222F3E3C6C616248656967687420433D2248656967
      6874222F3E3C4F7269656E746174696F6E20433D224F7269656E746174696F6E
      222049303D225026616D703B6F727472616974222049313D224C26616D703B61
      6E647363617065222F3E3C4D617267696E7320433D224D617267696E73222F3E
      3C6C6162546F7020433D22546F70222F3E3C6C6162426F74746F6D20433D2242
      6F74746F6D222F3E3C6C61624C65667420433D224C656674222F3E3C6C616252
      6967687420433D225269676874222F3E3C4865616465724D61726720433D2248
      6561646572222F3E3C466F6F7465724D61726720433D22466F6F746572222F3E
      3C62746E4F4B20433D224F4B222F3E3C62746E43616E63656C20433D2243616E
      63656C222F3E3C62746E5072696E74657220433D2226616D703B5072696E7465
      722E2E2E222F3E3C2F57505061676550726F703E0D0A3C575050617261677261
      706850726F7020433D2250617261677261706820466F726D6174222043533D22
      31223E2020202020202020202020203C6C6162466972737420433D2246697273
      74204C696E65222F3E3C6C61624C65667420433D224C656674222F3E3C6C6162
      526967687420433D225269676874222F3E3C6C61624265666F726520433D2242
      65666F7265222F3E3C6C61624C696E6573706163696E6720433D224C696E6573
      706163696E67222F3E3C6C6162416674657220433D224166746572222F3E3C6C
      6162416C69676E6D656E7420433D22416C69676E6D656E74222F3E3C6C616256
      616C756520433D2256616C7565222F3E3C6C616253706163696E6720433D2253
      706163696E67222F3E3C6C6162496E64656E7420433D22496E64656E74617469
      6F6E222F3E3C4275744F4B20433D224F4B222F3E3C42757443616E63656C2043
      3D2243616E63656C222F3E3C42757455706461746520433D2255706461746522
      2F3E3C2F575050617261677261706850726F703E0D0A3C575050617261677261
      7068426F726420433D22426F726465727320616E642053686164696E67222043
      533D2231223E2020202020202020202020203C6C616253686164696E6720433D
      2253686164696E67222F3E3C6472426F7820433D224472617720626F78222F3E
      3C426F726465727320433D22426F7264657273222F3E3C62746E4F6B20433D22
      26616D703B4F6B222F3E3C62746E43616E63656C20433D2243616E63656C222F
      3E3C62746E55706461746520433D22557064617465222F3E3C5374796C652043
      3D225374796C65222F3E3C6C6162576964746820433D225769647468222F3E3C
      6C6162537061636520433D225370616365222F3E3C4E646F75626C6520433D22
      446F7526616D703B626C65204C696E65222F3E3C446F7474656420433D22446F
      74746564204C696E65222F3E3C2F5750506172616772617068426F72643E0D0A
      3C57505461624469616C6F6720433D2254616273222043533D2231223E202020
      2020202020202020203C6C616244656661756C7454616220433D224465666175
      6C742074616273746F703A222F3E3C62746E44656C65746520433D2226616D70
      3B44656C657465222F3E3C62746E44656C657465416C6C20433D2244656C6574
      652026616D703B416C6C222F3E3C62746E4F6B20433D2226616D703B4F6B222F
      3E3C62746E43616E63656C20433D2243616E63656C222F3E3C416C69676E6D65
      6E7447726F757020433D2220416C69676E6D656E7420222049303D2226616D70
      3B4C656674222049313D2226616D703B5269676874222049323D2226616D703B
      43656E746572222049333D2226616D703B446563696D616C222F3E3C67627854
      616253746F7020433D22205461622073746F7020222F3E3C62746E496E736572
      7420433D2226616D703B496E73657274222F3E3C2F57505461624469616C6F67
      3E0D0A3C575053796D626F6C4469616C6F6720433D2253796D626F6C22204353
      3D2231223E2020202020202020202020203C6C6162466F6E7420433D22466F6E
      74222F3E3C43686172436F646520433D222020222F3E3C62746E43616E63656C
      20433D2243616E63656C222F3E3C4F4B427574746F6E20433D224F4B222F3E3C
      2F575053796D626F6C4469616C6F673E0D0A3C57505461626C654469616C6F67
      20433D22496E73657274205461626C65222043533D2231223E20202020202020
      20202020203C6C6162436F6C756D6E7320433D224E756D626572206F6620436F
      6C756D6E733A222F3E3C6C6162526F777320433D224E756D626572206F662052
      6F77733A222F3E3C6C6162416C69676E6D656E7420433D22416C69676E6D656E
      74222F3E3C6C6162576964746820433D2257696474683A222F3E3C6C6162426F
      7264657220433D22426F726465723A222F3E3C62746E4F6B20433D2226616D70
      3B4F6B222F3E3C62746E43616E63656C20433D2243616E63656C222F3E3C2F57
      505461626C654469616C6F673E0D0A3C575042756C6C65744469616C6F672043
      3D2242756C6C657473222043533D2231223E2020202020202020202020203C62
      746E4F6B20433D2226616D703B4F6B222F3E3C62746E43616E63656C20433D22
      43616E63656C222F3E3C2F575042756C6C65744469616C6F673E0D0A3C575052
      65706F727442616E64734469616C6F67466F726D20433D225265706F72742062
      616E642070726F70657274696573222043533D2231223E202020202020202020
      2020203C6C61625669736962696C69747920433D225669736962696C69747922
      2F3E3C6C6162446174616261736520433D224461746162617365222F3E3C6C61
      6242616E645479706520433D2242616E642054797065222F3E3C6C616242616E
      644F7074696F6E7320433D2242616E64204F7074696F6E73222F3E3C466F726D
      50616E656C3120433D2220222F3E3C6C61625374617274436F646520433D2253
      7461727420436F6465222F3E3C6C616250726570617265436F646520433D2250
      72657061726520436F6465202865616368206C6F6F7029222F3E3C6C6162456E
      64436F646520433D22456E6420436F6465222F3E3C4170706C79466F726D756C
      617320483D2241737369676E206E616D6520616E6420666F726D756C6120746F
      2063757272656E742063656C6C206F722073656C656374696F6E206F66206365
      6C6C73222F3E3C6C6162466F726D756C617320433D22466F726D756C6173222F
      3E3C49676E6F72654368616E676520483D22446F206E6F74206368616E676521
      222F3E3C436865636B5374726574636865644461746120433D22426574776565
      6E2053747265746368656420446174612220483D22557365206F6E6C79206265
      666F72652F6166746572207374726574636865642064617461222F3E3C436865
      636B4265747765656E4461746120433D224265747765656E2044617461204261
      6E64732220483D22557365206865616465722F666F6F74657220626574776565
      6E20646174612062616E6473222F3E3C436865636B4F75747369646544617461
      20433D2253746172742F456E64204461746120417265612220483D224F6E6C79
      20666F72204865616465722F466F6F7465723A20557365206F75747369646520
      6F662064617461222F3E3C436865636B5374726574636861626C6520433D2253
      74726574636820546578742220483D22557365206F6E6C79206265666F72652F
      6166746572207374726574636865642064617461222F3E3C2F57505265706F72
      7442616E64734469616C6F67466F726D3E0D0A3C2F575054446C673E0D0A3C2F
      454E3E0D0A3C2F6C6F633E0D0A}
    GlobalLanguage = 'EN'
    Left = 316
    Top = 296
  end
  object WPUndoStack1: TWPUndoStack
    Left = 492
    Top = 204
  end
  object WPStyleCollection1: TWPStyleCollection
    Styles = <>
    SaveToStreamFormat = wpSaveCSSFormat
    AssignDefaultAttr = True
    Left = 524
    Top = 252
  end
  object WPPDFProperties: TWPPDFProperties
    PDFPrinter = WPPDFPrinter1
    ShowStartButton = True
    Left = 444
    Top = 352
  end
  object SaveDialogPDF: TSaveDialog
    DefaultExt = 'PDF'
    Filter = 'PDF (*.pdf)|*.pdf'
    Options = [ofHideReadOnly, ofPathMustExist, ofEnableSizing]
    Title = 'Exportar para PDF'
    Left = 240
    Top = 364
  end
  object ApplicationEvents1: TApplicationEvents
    OnHint = ApplicationEvents1Hint
    Left = 112
    Top = 224
  end
  object ROWinInetHTTPChannel: TROWinInetHTTPChannel
    UserAgent = 'RemObjects SDK'
    Left = 540
    Top = 140
  end
  object ROBINMessage: TROBINMessage
    UseCompression = False
    Left = 620
    Top = 140
  end
  object OpenDialog: TOpenDialog
    DefaultExt = 'rtc'
    Filter = 
      'Ricth Text comprimido (*.rtc)|*.rtc|Ricth Text (*.rtf)|*.rtf|Htm' +
      'l (*.html;*.htm)|*.html;*.htm|Texto (*.txt)|*.txt|Todos (*.*)|*.' +
      '*'
    Options = [ofHideReadOnly, ofPathMustExist, ofFileMustExist, ofEnableSizing]
    Left = 396
    Top = 256
  end
  object SaveDialog: TSaveDialog
    DefaultExt = 'rtc'
    Filter = 
      'Ricth Text comprimido (*.rtc)|*.rtc|Ricth Text (*.rtf)|*.rtf|Htm' +
      'l (*.html;*.htm)|*.html;*.htm|Texto (*.txt)|*.txt|Todos (*.*)|*.' +
      '*'
    Options = [ofOverwritePrompt, ofHideReadOnly, ofPathMustExist, ofEnableSizing]
    Left = 444
    Top = 296
  end
  object PSPCrc: TPSPCrc
    Version = 'TPSPCrc v1.2'
    InstantCRC = False
    CRCType = ctCRC32
    CRC16 = 0
    CRC32 = 0
    ProcessMessages = False
    Left = 632
    Top = 268
  end
  object WPPDFPrinter1: TWPPDFPrinter
    PDFReadMode = wpdfStandard
    CanvasReference = wprefScreen
    AutoLaunch = False
    EncodeStreamMethod = wpEncodeNone
    CompressStreamMethod = wpCompressNone
    Info.Producer = 'wPDF - http://www.wptools.de'
    CreateThumbnails = False
    CreateOutlines = False
    Modes = [wpClipRectSupport]
    Options = []
    PageMode = pwUseNone
    ZoomMode = pwZoomDefault
    FontMode = wpUseTrueTypeFonts
    Encryption = []
    Security = wpp40bit
    InMemoryMode = False
    JPEGQuality = wpJPEG_100
    ExtraMessages = []
    InputfileMode = pwIgnoreInput
    ConvertJPEGData = False
    DebugMode = False
    Left = 372
    Top = 372
  end
  object WPPDFExport: TWPPDFExport
    PDFReadMode = wpdfStandard
    CanvasReference = wprefScreen
    AutoLaunch = False
    EncodeStreamMethod = wpEncodeNone
    CompressStreamMethod = wpCompressNone
    Info.Producer = 'wPDF - http://www.wptools.de'
    CreateThumbnails = False
    CreateOutlines = False
    Modes = [wpClipRectSupport]
    Options = []
    PageMode = pwUseNone
    ZoomMode = pwZoomDefault
    FontMode = wpUseTrueTypeFonts
    Encryption = []
    Security = wpp40bit
    InMemoryMode = False
    JPEGQuality = wpNoJPEG
    ExtraMessages = []
    InputfileMode = pwIgnoreInput
    Source = Texto.WPTX
    ConvertJPEGData = False
    HeaderFooterColor = clBtnShadow
    Left = 292
    Top = 212
  end
end
