object FrmWorkFlowEditor: TFrmWorkFlowEditor
  Left = 0
  Top = 0
  Caption = 'WorkFlow'
  ClientHeight = 588
  ClientWidth = 994
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  ShowHint = True
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 13
  object RibbonStatusBar: TdxRibbonStatusBar
    Left = 0
    Top = 565
    Width = 994
    Height = 23
    Panels = <>
    Ribbon = Ribbon
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clDefault
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
  end
  object Ribbon: TdxRibbon
    Left = 0
    Top = 0
    Width = 994
    Height = 99
    BarManager = BarManager
    ColorSchemeName = 'UserSkin'
    ShowTabHeaders = False
    Contexts = <>
    TabOrder = 1
    TabStop = False
    object dxRibbon1Tab1: TdxRibbonTab
      Active = True
      Caption = 'Base'
      Groups = <
        item
          ToolbarName = 'dxBarManager1Bar2'
        end
        item
          ToolbarName = 'dxBarManager1Bar3'
        end
        item
          ToolbarName = 'dxBarManager1Bar4'
        end
        item
          ToolbarName = 'dxBarManager1Bar6'
        end
        item
          ToolbarName = 'dxBarManagerTestes'
        end>
      Index = 0
    end
  end
  object DockSite: TdxDockSite
    Left = 0
    Top = 99
    Width = 994
    Height = 466
    Align = alClient
    ExplicitTop = 101
    ExplicitHeight = 464
    DockType = 0
    OriginalWidth = 994
    OriginalHeight = 466
    object dxLayoutDockSite3: TdxLayoutDockSite
      Left = 185
      Top = 0
      Width = 809
      Height = 466
      DockType = 1
      OriginalWidth = 300
      OriginalHeight = 200
      object dxLayoutDockSite1: TdxLayoutDockSite
        Left = 0
        Top = 0
        Width = 809
        Height = 226
        DockType = 1
        OriginalWidth = 300
        OriginalHeight = 200
        object dxLayoutDockSite2: TdxLayoutDockSite
          Left = 0
          Top = 0
          Width = 809
          Height = 226
          DockType = 1
          OriginalWidth = 300
          OriginalHeight = 200
        end
        object dxTabContainerDockSite2: TdxTabContainerDockSite
          Left = 0
          Top = 0
          Width = 809
          Height = 226
          ActiveChildIndex = 0
          AllowFloating = True
          AutoHide = False
          DockType = 1
          OriginalWidth = 185
          OriginalHeight = 140
          object DockPanelDiagram: TdxDockPanel
            Left = 0
            Top = 0
            Width = 797
            Height = 169
            AllowFloating = True
            AllowDock = [dtNone, dtClient, dtLeft, dtTop, dtRight, dtBottom]
            AutoHide = False
            Caption = 'Diagrama'
            CaptionButtons = []
            DockType = 1
            OriginalWidth = 185
            OriginalHeight = 140
            object Diagram: TwfDiagram
              Left = 0
              Top = 0
              Width = 797
              Height = 169
              PaintLinesFirst = True
              NettoExportOffset = 3
              AutomaticNodes = False
              AutoScroll = True
              AutoPage = True
              Background.Scroll = True
              Background.Style = biTile
              Background.Visible = False
              Background.Gradient.Direction = grTopBottom
              Background.Gradient.StartColor = clWhite
              Background.Gradient.EndColor = clYellow
              Background.Gradient.Visible = False
              Background.PrintGradient = False
              SnapGrid.Active = True
              SnapGrid.Force = False
              SnapGrid.Visible = True
              SnapGrid.SizeX = 8.000000000000000000
              SnapGrid.SizeY = 8.000000000000000000
              SnapGrid.Style = gsDots
              SnapGrid.SnapToRuler = False
              ShowLinkPoints = True
              LeftRuler.Visible = True
              LeftRuler.Divisions = 5
              LeftRuler.Font.Charset = DEFAULT_CHARSET
              LeftRuler.Font.Color = clWindowText
              LeftRuler.Font.Height = -9
              LeftRuler.Font.Name = 'Arial'
              LeftRuler.Font.Style = []
              LeftRuler.Units = unCenti
              LeftRuler.MinorTickLength = 4
              LeftRuler.MajorTickLength = 6
              LeftRuler.Color = clWhite
              LeftRuler.TickColor = clBlack
              LeftRuler.Size = 16
              LeftRuler.AutoFactor = True
              LeftRuler.GridColor = clBlack
              TopRuler.Visible = True
              TopRuler.Divisions = 5
              TopRuler.Font.Charset = DEFAULT_CHARSET
              TopRuler.Font.Color = clWindowText
              TopRuler.Font.Height = -9
              TopRuler.Font.Name = 'Arial'
              TopRuler.Font.Style = []
              TopRuler.Units = unCenti
              TopRuler.MinorTickLength = 4
              TopRuler.MajorTickLength = 6
              TopRuler.Color = clWhite
              TopRuler.TickColor = clBlack
              TopRuler.Size = 16
              TopRuler.AutoFactor = True
              TopRuler.GridColor = clBlack
              Zoom = 100
              BorderColor = clGray
              MouseWheelMode = mwOff
              Layers = <>
              LinkCursor = crHandPoint
              PanCursor = crHandPoint
              ZoomCursor = crDefault
              IgnoreScreenDPI = False
              ShowCrossIndicators = True
              PageLines.Visible = False
              PageLines.Pen.Style = psDot
              KeyActions = [kaEscape, kaMove, kaPage, kaResize, kaSelect]
              HandlesStyle = hsClassic
              SmoothMode = smAntiAlias
              TextRenderingMode = tmAntiAlias
              SelectionMode = slmMultiple
              CanMoveOutOfBounds = True
              PageSettings.PaperName = 'A4'
              PageSettings.PaperId = 9
              PageSettings.PaperWidth = 210.015666666666700000
              PageSettings.PaperHeight = 297.010666666666700000
              PageSettings.Orientation = dpoPortrait
              PageSettings.LeftMarginStr = '25.4'
              PageSettings.TopMarginStr = '25.4'
              PageSettings.RightMarginStr = '25.4'
              PageSettings.BottomMarginStr = '25.4'
              RulerAutoUnit = False
              MeasUnit = duCenti
              WheelZoom = True
              WheelZoomIncrement = 10
              WheelZoomMin = 10
              WheelZoomMax = 500
              OnInsertDControl = DiagramInsertDControl
              OnRemoveDControl = DiagramRemoveDControl
              OnSelectDControl = DiagramSelectDControl
              OnUnselectDControl = DiagramUnselectDControl
              OnInsertLink = DiagramInsertLink
              OnModified = DiagramModified
              OnLinkRemoved = DiagramLinkRemoved
              Align = alClient
              Anchors = [akLeft, akTop, akRight, akBottom]
              BiDiMode = bdLeftToRight
              BorderStyle = bsNone
              Enabled = False
              Color = clWhite
              ParentColor = False
              ShowHint = True
              TabOrder = 0
              OnEditControl = DiagramEditControl
              ExplicitWidth = 805
              ExplicitHeight = 176
            end
          end
          object DockPanelInstance: TdxDockPanel
            Left = 0
            Top = 0
            Width = 797
            Height = 169
            AllowFloating = True
            AutoHide = False
            Caption = 'Inst'#226'ncia'
            DockType = 1
            OriginalWidth = 185
            OriginalHeight = 140
          end
        end
      end
      object dxTabContainerDockSite1: TdxTabContainerDockSite
        Left = 0
        Top = 226
        Width = 809
        Height = 240
        ParentShowHint = False
        ShowHint = False
        ActiveChildIndex = 0
        AllowFloating = True
        AutoHide = False
        DockType = 5
        OriginalWidth = 185
        OriginalHeight = 240
        object DockPanelErros: TdxDockPanel
          Left = 0
          Top = 0
          Width = 797
          Height = 183
          AllowFloating = True
          AutoHide = False
          Caption = 'Erros'
          ExplicitWidth = 805
          ExplicitHeight = 192
          DockType = 1
          OriginalWidth = 185
          OriginalHeight = 240
          object LbxErros: TcxListBox
            Left = 0
            Top = 0
            Width = 797
            Height = 183
            Hint = 'Lista de erros'
            Align = alClient
            ItemHeight = 13
            TabOrder = 0
            OnDblClick = LbxErrosDblClick
            ExplicitWidth = 805
            ExplicitHeight = 192
          end
        end
        object DockPanelLog: TdxDockPanel
          Left = 0
          Top = 0
          Width = 797
          Height = 183
          AllowFloating = True
          AutoHide = False
          Caption = 'Log'
          ExplicitWidth = 805
          ExplicitHeight = 192
          DockType = 1
          OriginalWidth = 185
          OriginalHeight = 240
          object GridLog: TcxGrid
            Left = 0
            Top = 0
            Width = 797
            Height = 183
            Align = alClient
            TabOrder = 0
            ExplicitWidth = 805
            ExplicitHeight = 192
            object TableLog: TcxGridTableView
              NavigatorButtons.ConfirmDelete = False
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <>
              DataController.Summary.SummaryGroups = <>
              OptionsData.CancelOnExit = False
              OptionsData.Deleting = False
              OptionsData.DeletingConfirmation = False
              OptionsData.Editing = False
              OptionsData.Inserting = False
              OptionsView.CellAutoHeight = True
              OptionsView.GroupByBox = False
            end
            object GridLogLevel: TcxGridLevel
              GridView = TableLog
            end
          end
        end
        object DockPanelVars: TdxDockPanel
          Left = 0
          Top = 0
          Width = 797
          Height = 183
          AllowFloating = True
          AutoHide = False
          Caption = 'Vari'#225'veis'
          ExplicitWidth = 805
          ExplicitHeight = 192
          DockType = 1
          OriginalWidth = 185
          OriginalHeight = 240
          object GridVariables: TcxGrid
            Left = 0
            Top = 0
            Width = 797
            Height = 183
            Align = alClient
            TabOrder = 0
            ExplicitWidth = 805
            ExplicitHeight = 192
            object TableVars: TcxGridTableView
              NavigatorButtons.ConfirmDelete = False
              DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoImmediatePost]
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <>
              DataController.Summary.SummaryGroups = <>
              OptionsBehavior.FocusCellOnTab = True
              OptionsBehavior.FocusFirstCellOnNewRecord = True
              OptionsBehavior.GoToNextCellOnEnter = True
              OptionsBehavior.FocusCellOnCycle = True
              OptionsData.Appending = True
              OptionsView.Navigator = True
              OptionsView.GroupByBox = False
              Styles.OnGetContentStyle = TableVarsStylesGetContentStyle
            end
            object GridVariablesLevel: TcxGridLevel
              GridView = TableVars
            end
          end
        end
        object DockPanelEditor: TdxDockPanel
          Left = 0
          Top = 0
          Width = 797
          Height = 183
          AllowFloating = True
          AutoHide = False
          Caption = 'Editor'
          ExplicitWidth = 805
          ExplicitHeight = 192
          DockType = 1
          OriginalWidth = 185
          OriginalHeight = 240
          object cxLabel1: TcxLabel
            Left = 4
            Top = 3
            Caption = 'Sem op'#231#245'es'
            Transparent = True
          end
        end
        object DockTask: TdxDockPanel
          Left = 0
          Top = 0
          Width = 797
          Height = 183
          AllowFloating = True
          AutoHide = False
          Caption = 'Tarefas'
          ExplicitWidth = 805
          ExplicitHeight = 192
          DockType = 1
          OriginalWidth = 185
          OriginalHeight = 240
          object GridUserTask: TcxGrid
            Left = 0
            Top = 0
            Width = 797
            Height = 183
            Align = alClient
            TabOrder = 0
            ExplicitWidth = 805
            ExplicitHeight = 192
            object TableViewTaskInstance: TcxGridTableView
              NavigatorButtons.ConfirmDelete = False
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <>
              DataController.Summary.SummaryGroups = <>
              OptionsData.CancelOnExit = False
              OptionsData.Deleting = False
              OptionsData.DeletingConfirmation = False
              OptionsData.Editing = False
              OptionsData.Inserting = False
              OptionsView.GroupByBox = False
              object ableViewTaskInstanceColumn1: TcxGridColumn
                Width = 99
              end
            end
            object GridUserTaskLevel: TcxGridLevel
              GridView = TableViewTaskInstance
            end
          end
        end
        object DockUsers: TdxDockPanel
          Left = 0
          Top = 0
          Width = 797
          Height = 183
          AllowFloating = True
          AutoHide = False
          Caption = 'Utilizadores'
          ExplicitWidth = 805
          ExplicitHeight = 192
          DockType = 1
          OriginalWidth = 185
          OriginalHeight = 240
          inline UsersAcess: TFrameActores
            Left = 0
            Top = 32
            Width = 797
            Height = 151
            Align = alClient
            TabOrder = 0
            ExplicitTop = 32
            ExplicitWidth = 805
            ExplicitHeight = 160
            inherited GridPanelUsers: TGridPanel
              Width = 797
              Height = 151
              ControlCollection = <
                item
                  Column = 0
                  Control = UsersAcess.GridUserAll
                  Row = 1
                end
                item
                  Column = 2
                  Control = UsersAcess.GridUserSelect
                  Row = 1
                end
                item
                  Column = 1
                  Control = UsersAcess.pnlMain
                  Row = 1
                end
                item
                  Column = 0
                  Control = UsersAcess.lblUsersAll
                  Row = 0
                end
                item
                  Column = 2
                  Control = UsersAcess.lblUsersSelect
                  Row = 0
                end
                item
                  Column = 0
                  Control = UsersAcess.cxOfficeGizmo1
                  Row = 2
                end
                item
                  Column = 2
                  Control = UsersAcess.cxOfficeGizmo2
                  Row = 2
                end>
              ExplicitWidth = 805
              ExplicitHeight = 160
              inherited GridUserAll: TcxGrid
                Width = 383
                Height = 101
                ExplicitWidth = 387
                ExplicitHeight = 110
              end
              inherited GridUserSelect: TcxGrid
                Left = 413
                Width = 384
                Height = 101
                ExplicitLeft = 417
                ExplicitWidth = 388
                ExplicitHeight = 110
              end
              inherited pnlMain: TcxOfficeGizmo
                Left = 383
                Top = 20
                Height = 101
                ExplicitLeft = 387
                ExplicitTop = 20
                ExplicitHeight = 110
                inherited btAllLeft: TCGSpeedButton
                  Top = 69
                  ExplicitTop = 76
                end
                inherited btAllRight: TCGSpeedButton
                  Top = 2
                  ExplicitTop = 3
                end
                inherited btLeft: TCGSpeedButton
                  Top = 47
                  ExplicitTop = 52
                end
                inherited btRight: TCGSpeedButton
                  Top = 25
                  ExplicitTop = 28
                end
              end
              inherited lblUsersAll: TcxLabel
                ExplicitTop = 1
              end
              inherited lblUsersSelect: TcxLabel
                Left = 413
                ExplicitLeft = 417
                ExplicitTop = 1
              end
              inherited cxOfficeGizmo1: TcxOfficeGizmo
                Top = 121
                Width = 383
                ExplicitTop = 130
                ExplicitWidth = 387
              end
              inherited cxOfficeGizmo2: TcxOfficeGizmo
                Left = 413
                Top = 121
                Width = 384
                ExplicitLeft = 417
                ExplicitTop = 130
                ExplicitWidth = 388
              end
            end
            inherited CGImageList1: TCGImageListDll
              Resources = {
                02000000010E454449545F555345523136583136FFFFFF1F010F454449545F47
                524F55503136583136FFFFFF1F}
            end
          end
          object cxOfficeGizmo1: TcxOfficeGizmo
            Left = 0
            Top = 0
            Width = 797
            Height = 32
            Align = alTop
            BorderWidth = 0
            Caption = 'cxOfficeGizmo1'
            TabOrder = 1
            ExplicitWidth = 805
            object edCboTasks: TCGEditBoxCombo
              Left = 191
              Top = 5
              Width = 327
              Height = 21
              TabOrder = 0
              Caption = 'Usar utilizadores escolhidos na Tarefa:'
              LabelSpacing = 0
              ColorFocus = clWindow
              EditProperties.Style.HotTrack = False
              EditProperties.Buttons = <
                item
                end>
              EditProperties.DropDownListStyle = lsFixedList
              EditProperties.ItemIndex = -1
              EditProperties.SelLength = 0
              EditProperties.SelStart = 0
              EditProperties.OnCloseUp = edCboTasksEditPropertiesCloseUp
            end
          end
        end
      end
    end
    object DockPanelBlocks: TdxDockPanel
      Left = 0
      Top = 0
      Width = 185
      Height = 466
      AllowFloating = True
      AutoHide = False
      Caption = 'Blocos'
      DockType = 2
      OriginalWidth = 185
      OriginalHeight = 140
      object CategoryButtons: TCategoryButtons
        Left = 0
        Top = 26
        Width = 173
        Height = 408
        Align = alClient
        BevelEdges = []
        BevelInner = bvNone
        BevelOuter = bvNone
        BorderStyle = bsNone
        ButtonFlow = cbfVertical
        ButtonOptions = [boFullSize, boGradientFill, boShowCaptions, boUsePlusMinus]
        Categories = <>
        Images = CGImageListBlocks
        RegularButtonColor = clWhite
        SelectedButtonColor = 15132390
        TabOrder = 0
        ExplicitWidth = 181
        ExplicitHeight = 414
      end
      object dxBarDockControl1: TdxBarDockControl
        Left = 0
        Top = 0
        Width = 173
        Height = 26
        Align = dalTop
        AllowDocking = False
        BarManager = BarManager
        ExplicitWidth = 179
      end
    end
  end
  object ActionList: TActionList
    Images = CGImageList16
    Left = 344
    Top = 208
    object DiagramDelete: TDiagramDelete
      Category = 'Diagram'
      Caption = 'Apagar'
      Hint = 'Delete'
      ImageIndex = 5
      ShortCut = 16430
      Diagram = Diagram
    end
    object DiagramSelectAll: TDiagramSelectAll
      Category = 'Diagram'
      Caption = 'Seleccionar Tudo'
      Hint = 'Seleccionar Tudo'
      ImageIndex = 8
      OnUpdate = DiagramSelectAllUpdate
      Diagram = Diagram
    end
    object DiagramInsertBlock1: TDiagramInsertBlock
      Category = 'Diagram'
      Caption = 'DiagramInsertBlock1'
      KeepInsertingMode = kmNever
    end
    object DiagramCancelInsert1: TDiagramCancelInsert
      Category = 'Diagram'
      Caption = 'DiagramCancelInsert1'
      Hint = 'Cancel inserting'
    end
    object DiagramEditText1: TDiagramEditText
      Category = 'Diagram'
      Caption = 'DiagramEditText1'
      Hint = 'Edit text'
    end
    object DiagramCopy: TDiagramCopy
      Category = 'Diagram'
      Caption = 'Copiar'
      Hint = 'Copiar'
      ImageIndex = 2
      OnUpdate = DiagramCopyUpdate
      Diagram = Diagram
    end
    object DiagramCut: TDiagramCut
      Category = 'Diagram'
      Caption = 'Cortar'
      Hint = 'Cortar'
      ImageIndex = 4
      OnUpdate = DiagramCutUpdate
      Diagram = Diagram
    end
    object DiagramPaste: TDiagramPaste
      Category = 'Diagram'
      Caption = 'Colar'
      Hint = 'Colar'
      ImageIndex = 3
      OnUpdate = DiagramPasteUpdate
      Diagram = Diagram
    end
    object DiagramViewLeftRuler: TDiagramViewLeftRuler
      Category = 'Diagram'
      Caption = 'R'#233'gua da Esquerda'
      Diagram = Diagram
    end
    object DiagramViewTopRuler: TDiagramViewTopRuler
      Category = 'Diagram'
      AutoCheck = True
      Caption = 'R'#233'gua de cima'
      Hint = 'R'#233'gua de cima'
      Diagram = Diagram
    end
    object DiagramSetZoom: TDiagramSetZoom
      Category = 'Diagram'
      Caption = '100%'
      Diagram = Diagram
      Zoom = 100
    end
    object DiagramGrid1: TDiagramGrid
      Category = 'Diagram'
      Caption = 'Grelha'
    end
    object DiagramShapeColor1: TDiagramShapeColor
      Category = 'Diagram'
      Caption = 'DiagramShapeColor1'
    end
    object DiagramLineColor1: TDiagramLineColor
      Category = 'Diagram'
      Caption = 'DiagramLineColor1'
    end
    object DiagramBlockPicture1: TDiagramBlockPicture
      Category = 'Diagram'
      Caption = 'DiagramBlockPicture1'
    end
    object DiagramArrowShape1: TDiagramArrowShape
      Category = 'Diagram'
      Caption = 'DiagramArrowShape1'
      Shape = asNone
      Source = False
    end
    object DiagramSendToBack1: TDiagramSendToBack
      Category = 'Diagram'
      Caption = 'DiagramSendToBack1'
    end
    object DiagramBringToFront1: TDiagramBringToFront
      Category = 'Diagram'
      Caption = 'DiagramBringToFront1'
    end
    object DiagramControlFont1: TDiagramControlFont
      Category = 'Diagram'
      Caption = 'DiagramControlFont1'
    end
    object DiagramGradientSetting1: TDiagramGradientSetting
      Category = 'Diagram'
      Caption = 'DiagramGradientSetting1'
    end
    object DiagramShadow1: TDiagramShadow
      Category = 'Diagram'
      Caption = 'DiagramShadow1'
    end
    object DiagramUndoAction: TDiagramUndoAction
      Category = 'Diagram'
      Caption = 'Anular'
      Hint = 'Anular a '#250'ltima ac'#231#227'o'
      ImageIndex = 6
      ShortCut = 16474
      OnUpdate = DiagramUndoActionUpdate
      Diagram = Diagram
    end
    object DiagramRedoAction: TDiagramRedoAction
      Category = 'Diagram'
      Caption = 'Refazer'
      Hint = 'Refazer a '#250'ltima ac'#231#227'o'
      ImageIndex = 7
      OnUpdate = DiagramRedoActionUpdate
      Diagram = Diagram
    end
    object DiagramConnectionId1: TDiagramConnectionId
      Category = 'Diagram'
      Caption = 'DiagramConnectionId1'
    end
    object DiagramAlign1: TDiagramAlign
      Category = 'Diagram'
      Caption = 'Align horizontal centers'
      Hint = 'Align horizontal centers'
      BlockAlignment = baHorzCenter
    end
    object actNew: TAction
      Category = 'File'
      Caption = 'Novo'
      ImageIndex = 0
      OnExecute = actNewExecute
    end
    object actClose: TAction
      Category = 'File'
      Caption = 'Fechar'
    end
    object actSave: TAction
      Category = 'File'
      Caption = 'Gravar'
      ImageIndex = 1
      OnExecute = actSaveExecute
    end
    object actExport: TAction
      Category = 'File'
      Caption = 'Exportar'
      ImageIndex = 9
      OnExecute = actExportExecute
    end
    object actImport: TAction
      Category = 'File'
      Caption = 'Importar'
      ImageIndex = 10
      OnExecute = actImportExecute
    end
    object actCursor: TAction
      Caption = 'Cursor'
      OnExecute = actCursorExecute
    end
    object actValidate: TAction
      Category = 'File'
      Caption = 'Validar'
      ImageIndex = 11
      OnExecute = actValidateExecute
    end
    object actRename: TAction
      Caption = 'Renomear'
      ShortCut = 113
      OnExecute = actRenameExecute
      OnUpdate = actRenameUpdate
    end
    object actRun: TAction
      Category = 'Simula'#231#227'o'
      Caption = 'Executar'
      Hint = 'Executar'
      ImageIndex = 12
      OnExecute = actRunExecute
      OnUpdate = actRunUpdate
    end
    object actStep: TAction
      Category = 'Simula'#231#227'o'
      Caption = 'Passo a Passo'
      ImageIndex = 14
      OnExecute = actStepExecute
      OnUpdate = actStepUpdate
    end
    object actStop: TAction
      Category = 'Simula'#231#227'o'
      Caption = 'Parar'
      ImageIndex = 13
      OnExecute = actStopExecute
      OnUpdate = actStopUpdate
    end
    object actPrintPreview: TAction
      Category = 'File'
      Caption = 'Imprimir'
      ImageIndex = 15
      OnExecute = actPrintPreviewExecute
    end
  end
  object CGImageList16: TCGImageListDll
    Left = 512
    Top = 208
    Bitmap = {}
    Resources = {
      12000000010C46494C454E45573136583136FFFFFF1F010B4347534156453136
      583136FFFFFF1F0109434F50593136583136FFFFFF1F010A434F4C4152313658
      3136FFFFFF1F010B434F525441523136583136FFFFFF1F010B44454C45544531
      36583136FFFFFF1F010B4347554E444F3136583136FFFFFF1F01095245444F31
      36583136FFFFFF1F011553454C4543494F4E41525F544F444F533136583136FF
      FFFF1F010B4558504F52543136583136FFFFFF1F010B494D504F525431365831
      36FFFFFF1F01074F4B3136583136FFFFFF1F010A53544152543136583136FFFF
      FF1F010A41424F52543136583136FFFFFF1F0108454E443136583136FFFFFF1F
      010A5052494E543136583136FFFFFF1F010E454449545F555345523136583136
      FFFFFF1F010F454449545F47524F55503136583136FFFFFF1F}
  end
  object CGImageList32: TCGImageListDll
    Height = 32
    Width = 32
    Left = 616
    Top = 208
    Bitmap = {}
    Resources = {
      12000000010C46494C454E45573332583332FFFFFF1F010B4347534156453332
      583332FFFFFF1F0109434F50593332583332FFFFFF1F010A434F4C4152333258
      3332FFFFFF1F010B434F525441523332583332FFFFFF1F010D434744454C4554
      453332583332FFFFFF1F010B4347554E444F3332583332FFFFFF1F0109524544
      4F3332583332FFFFFF1F010E53454C454354414C4C3332583332FFFFFF1F010B
      4558504F52543332583332FFFFFF1F010B494D504F52543332583332FFFFFF1F
      01074F4B3332583332FFFFFF1F010A53544152543332583332FFFFFF1F010A41
      424F52543332583332FFFFFF1F0108454E443332583332FFFFFF1F010A505249
      4E543332583332FFFFFF1F010E454449545F555345523332583332FFFFFF1F01
      0F454449545F47524F55503332583332FFFFFF1F}
  end
  object CGImageListBlocks: TCGImageListDll
    Left = 720
    Top = 208
    Bitmap = {}
    Resources = {
      070000000109534554413136583136FFFFFF1F010C504F494E54455231365831
      36FFFFFF1F010E524554414E47554C4F3136583136FFFFFF1F010C4349524355
      4C4F3136583136FFFFFF1F011343495243554C4F5F494E534944453136583136
      FFFFFF1F010C4C4F53414E474F3136583136FFFFFF1F010E4D4F444946475249
      443136583136FFFFFF1F}
  end
  object BarManager: TdxBarManager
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
    ImageOptions.Images = CGImageList16
    ImageOptions.LargeImages = CGImageList32
    PopupMenuLinks = <>
    Style = bmsUseLookAndFeel
    UseSystemFont = True
    Left = 416
    Top = 208
    DockControlHeights = (
      0
      0
      0
      0)
    object dxBarManager1Bar1: TdxBar
      AllowClose = False
      AllowCustomizing = False
      AllowQuickCustomizing = False
      AllowReset = False
      Caption = 'BarBlock'
      CaptionButtons = <>
      DockControl = dxBarDockControl1
      DockedDockControl = dxBarDockControl1
      DockedLeft = 0
      DockedTop = 0
      FloatLeft = 958
      FloatTop = 8
      FloatClientWidth = 0
      FloatClientHeight = 0
      ItemLinks = <
        item
          UserDefine = [udWidth]
          UserWidth = 116
          Visible = True
          ItemName = 'EdPesq'
        end
        item
          Visible = True
          ItemName = 'dxBarButton1'
        end>
      NotDocking = [dsNone, dsLeft, dsTop, dsRight, dsBottom]
      OneOnRow = True
      Row = 0
      ShowMark = False
      SizeGrip = False
      UseOwnFont = False
      UseRecentItems = False
      UseRestSpace = True
      Visible = True
      WholeRow = True
    end
    object dxBarManager1Bar2: TdxBar
      Caption = 'Ficheiro'
      CaptionButtons = <>
      DockedLeft = 0
      DockedTop = 0
      FloatLeft = 958
      FloatTop = 8
      FloatClientWidth = 0
      FloatClientHeight = 0
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxBarLargeButton1'
        end
        item
          Position = ipContinuesRow
          Visible = True
          ItemName = 'dxBarLargeButton2'
        end
        item
          ViewLevels = [ivlSmallIconWithText, ivlSmallIcon, ivlControlOnly]
          Visible = True
          ItemName = 'dxBarLargeButton9'
        end
        item
          ViewLevels = [ivlSmallIconWithText, ivlSmallIcon, ivlControlOnly]
          Visible = True
          ItemName = 'dxBarLargeButton10'
        end
        item
          ViewLevels = [ivlSmallIconWithText, ivlSmallIcon, ivlControlOnly]
          Visible = True
          ItemName = 'dxBarLargeButton15'
        end>
      OneOnRow = False
      Row = 0
      UseOwnFont = False
      Visible = True
      WholeRow = False
    end
    object dxBarManager1Bar3: TdxBar
      Caption = #193'rea de Transfer'#234'ncia'
      CaptionButtons = <>
      DockedLeft = 179
      DockedTop = 0
      FloatLeft = 958
      FloatTop = 8
      FloatClientWidth = 0
      FloatClientHeight = 0
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxBarLargeButton3'
        end
        item
          ViewLevels = [ivlSmallIconWithText, ivlSmallIcon, ivlControlOnly]
          Visible = True
          ItemName = 'dxBarLargeButton4'
        end
        item
          ViewLevels = [ivlSmallIconWithText, ivlSmallIcon, ivlControlOnly]
          Visible = True
          ItemName = 'dxBarLargeButton5'
        end
        item
          ViewLevels = [ivlSmallIconWithText, ivlSmallIcon, ivlControlOnly]
          Visible = True
          ItemName = 'dxBarLargeButton6'
        end>
      OneOnRow = False
      Row = 0
      UseOwnFont = False
      Visible = True
      WholeRow = False
    end
    object dxBarManager1Bar4: TdxBar
      Caption = 'Ferramentas'
      CaptionButtons = <>
      DockedLeft = 352
      DockedTop = 0
      FloatLeft = 958
      FloatTop = 8
      FloatClientWidth = 0
      FloatClientHeight = 0
      ItemLinks = <
        item
          ViewLevels = [ivlSmallIconWithText, ivlSmallIcon, ivlControlOnly]
          Visible = True
          ItemName = 'dxBarLargeButton7'
        end
        item
          ViewLevels = [ivlSmallIconWithText, ivlSmallIcon, ivlControlOnly]
          Visible = True
          ItemName = 'dxBarLargeButton8'
        end
        item
          Visible = True
          ItemName = 'dxBarButton2'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButton11'
        end>
      OneOnRow = False
      Row = 0
      UseOwnFont = False
      Visible = True
      WholeRow = False
    end
    object dxBarManagerTestes: TdxBar
      Caption = 'Testes'
      CaptionButtons = <>
      DockedLeft = 708
      DockedTop = 0
      FloatLeft = 958
      FloatTop = 8
      FloatClientWidth = 0
      FloatClientHeight = 0
      ItemLinks = <
        item
          Visible = True
          ItemName = 'BtTestLoadDefinition'
        end
        item
          Visible = True
          ItemName = 'BtTestSaveDefinition'
        end
        item
          Position = ipBeginsNewColumn
          Visible = True
          ItemName = 'BtTestLoadInstance'
        end
        item
          Visible = True
          ItemName = 'BtTestSaveInstance'
        end>
      OneOnRow = False
      Row = 0
      UseOwnFont = False
      Visible = True
      WholeRow = False
    end
    object dxBarManager1Bar6: TdxBar
      Caption = 'Simular'
      CaptionButtons = <>
      DockedLeft = 480
      DockedTop = 0
      FloatLeft = 958
      FloatTop = 8
      FloatClientWidth = 0
      FloatClientHeight = 0
      ItemLinks = <
        item
          ViewLevels = [ivlSmallIconWithText, ivlSmallIcon, ivlControlOnly]
          Visible = True
          ItemName = 'dxBarLargeButton12'
        end
        item
          ViewLevels = [ivlSmallIconWithText, ivlSmallIcon, ivlControlOnly]
          Visible = True
          ItemName = 'dxBarLargeButton13'
        end
        item
          ViewLevels = [ivlSmallIconWithText, ivlSmallIcon, ivlControlOnly]
          Visible = True
          ItemName = 'dxBarLargeButton14'
        end
        item
          UserDefine = [udWidth]
          UserWidth = 72
          Visible = True
          ItemName = 'edSleep'
        end>
      OneOnRow = False
      Row = 0
      UseOwnFont = False
      Visible = True
      WholeRow = False
    end
    object EdPesq: TcxBarEditItem
      Caption = 'New Item'
      Category = 0
      Hint = 'New Item'
      Visible = ivAlways
      OnCurChange = EdPesqCurChange
      Width = 100
    end
    object dxBarLargeButton1: TdxBarLargeButton
      Action = actNew
      Category = 0
    end
    object dxBarLargeButton2: TdxBarLargeButton
      Action = actSave
      Category = 0
    end
    object dxBarLargeButton3: TdxBarLargeButton
      Action = DiagramPaste
      Category = 0
    end
    object dxBarLargeButton4: TdxBarLargeButton
      Action = DiagramCopy
      Category = 0
    end
    object dxBarLargeButton5: TdxBarLargeButton
      Action = DiagramCut
      Category = 0
    end
    object dxBarLargeButton6: TdxBarLargeButton
      Action = DiagramSelectAll
      Category = 0
    end
    object dxBarLargeButton7: TdxBarLargeButton
      Action = DiagramRedoAction
      Category = 0
    end
    object dxBarLargeButton8: TdxBarLargeButton
      Action = DiagramUndoAction
      Category = 0
    end
    object dxBarLargeButton9: TdxBarLargeButton
      Action = actExport
      Category = 0
    end
    object dxBarLargeButton10: TdxBarLargeButton
      Action = actImport
      Category = 0
    end
    object dxBarButton1: TdxBarButton
      Action = actCursor
      Category = 0
      Glyph.Data = {
        36040000424D3604000000000000360000002800000010000000100000000100
        2000000000000004000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0009000000540000000300000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000090909
        09FF545454FF030303FF00000003000000000000000000000000000000000000
        0000000000000000000000000000000000060000000000000000000000545454
        54FFFCFCFCFF212121FF00000021000000000000000000000000000000000000
        0000000000000000000000000006060606FF0000008D00000024000000AEAEAE
        AEFFB7B7B7FF000000B700000000000000000000000000000000000000000000
        000000000000000000000000002D2D2D2DFF8D8D8DFF00000096121212FFF9F9
        F9FF515151FF0000005100000000000000000000000000000000000000000000
        000000000000000000000000002D2D2D2DFFFFFFFFFF8A8A8AFF666666FFE7E7
        E7FF030303FF0000006C0000006C000000030000000000000000000000000000
        000000000000000000000000002D2D2D2DFFFFFFFFFFFFFFFFFFF3F3F3FFBABA
        BAFF666666FF6C6C6CFF6C6C6CFF0000006C0000000000000000000000000000
        000000000000000000000000002D2D2D2DFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFE4E4E4FF1B1B1BFF0000001B0000000000000000000000000000
        000000000000000000000000002D2D2D2DFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFF6F6F6FF363636FF0000007B000000000000000000000000000000000000
        000000000000000000000000002D2D2D2DFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFF4E4E4EFF0000008D00000000000000000000000000000000000000000000
        000000000000000000000000002D2D2D2DFFFFFFFFFFFFFFFFFFFFFFFFFF7878
        78FF000000960000000000000000000000000000000000000000000000000000
        000000000000000000000000002D2D2D2DFFFFFFFFFFFFFFFFFF9C9C9CFF0000
        009C0000000F0000000000000000000000000000000000000000000000000000
        000000000000000000000000002D2D2D2DFFFFFFFFFFBDBDBDFF060606FF0000
        0033000000000000000000000000000000000000000000000000000000000000
        000000000000000000000000002D2D2D2DFFDBDBDBFF121212FF000000540000
        0000000000000000000000000000000000000000000000000000000000000000
        000000000000000000000000001E1E1E1EFF242424FF00000072000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        00000000000000000000000000000000001E0000002400000000000000000000
        0000000000000000000000000000000000000000000000000000}
    end
    object dxBarLargeButton11: TdxBarLargeButton
      Action = actValidate
      Category = 0
    end
    object BtTestLoadDefinition: TdxBarButton
      Caption = 'Load Definition'
      Category = 0
      Hint = 'Load Definition'
      Visible = ivAlways
      OnClick = BtTestLoadDefinitionClick
    end
    object BtTestSaveDefinition: TdxBarButton
      Caption = 'Save Definition'
      Category = 0
      Hint = 'Save Definition'
      Visible = ivAlways
      OnClick = BtTestSaveDefinitionClick
    end
    object cxBarEditItem2: TcxBarEditItem
      Caption = 'New Item'
      Category = 0
      Hint = 'New Item'
      Visible = ivAlways
      Width = 100
    end
    object dxBarButton2: TdxBarButton
      Action = actRename
      Category = 0
    end
    object dxBarLargeButton12: TdxBarLargeButton
      Action = actRun
      Category = 0
    end
    object dxBarLargeButton13: TdxBarLargeButton
      Action = actStep
      Category = 0
    end
    object dxBarLargeButton14: TdxBarLargeButton
      Action = actStop
      Category = 0
    end
    object edSleep: TdxBarSpinEdit
      Caption = 'Espera:'
      Category = 0
      Hint = 'Espera:'
      Visible = ivAlways
      OnCurChange = edSleepCurChange
      Width = 100
      Increment = 100.000000000000000000
      Prefix = ' ms'
    end
    object dxBarLargeButton15: TdxBarLargeButton
      Action = actPrintPreview
      Category = 0
    end
    object dxBarLargeButton16: TdxBarLargeButton
      Caption = 'Painel de baixo'
      Category = 0
      Hint = 'Painel de baixo'
      Visible = ivAlways
      ButtonStyle = bsChecked
    end
    object dxBarLargeButton17: TdxBarLargeButton
      Caption = 'Painel Direito'
      Category = 0
      Visible = ivAlways
      ButtonStyle = bsChecked
    end
    object BtTestLoadInstance: TdxBarButton
      Caption = 'Load Instance'
      Category = 0
      Hint = 'Load Instance'
      Visible = ivAlways
      OnClick = BtTestLoadInstanceClick
    end
    object BtTestSaveInstance: TdxBarButton
      Caption = 'Save Instance'
      Category = 0
      Hint = 'Save Instance'
      Visible = ivAlways
      OnClick = BtTestSaveInstanceClick
    end
  end
  object GridPopupMenuLog: TcxGridPopupMenu
    Grid = GridLog
    PopupMenus = <>
    Left = 376
    Top = 336
  end
  object GridPopupMenuVariables: TcxGridPopupMenu
    Grid = GridVariables
    PopupMenus = <>
    Left = 376
    Top = 288
  end
  object EditRepository: TcxEditRepository
    Left = 624
    Top = 296
    object RepositoryCboVarType: TcxEditRepositoryImageComboBoxItem
      Properties.Items = <>
    end
    object RepositoryCboBlocoClass: TcxEditRepositoryImageComboBoxItem
      Properties.Images = CGImageListBlocks
      Properties.Items = <>
      Properties.LargeImages = CGImageListBlocks
    end
    object RepositoryLabelSystem: TcxEditRepositoryLabel
    end
  end
  object DockingManager: TdxDockingManager
    Color = clBtnFace
    DefaultHorizContainerSiteProperties.Dockable = True
    DefaultHorizContainerSiteProperties.ImageIndex = -1
    DefaultVertContainerSiteProperties.Dockable = True
    DefaultVertContainerSiteProperties.ImageIndex = -1
    DefaultTabContainerSiteProperties.Dockable = True
    DefaultTabContainerSiteProperties.ImageIndex = -1
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    Images = CGImageListBlocks
    Options = [doActivateAfterDocking, doDblClickDocking, doFloatingOnTop, doTabContainerHasCaption, doTabContainerCanAutoHide, doSideContainerCanAutoHide, doTabContainerCanInSideContainer, doRedrawOnResize]
    ViewStyle = vsUseLookAndFeel
    Left = 800
    Top = 280
  end
  object GridPopupMenuTaskInstance: TcxGridPopupMenu
    Grid = GridUserTask
    PopupMenus = <>
    Left = 456
    Top = 248
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 496
    Top = 368
    PixelsPerInch = 96
    object cxStyleReadOnly: TcxStyle
      AssignedValues = [svColor]
      Color = clAppWorkSpace
    end
  end
end
