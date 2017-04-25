object frmMadExceptViewer: TfrmMadExceptViewer
  Left = 231
  Top = 141
  Caption = 'madExcept Viewer'
  ClientHeight = 567
  ClientWidth = 699
  Color = 12508128
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDefault
  OnClose = FormClose
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object dxDockSite1: TdxDockSite
    Left = 0
    Top = 26
    Width = 699
    Height = 521
    Align = alClient
    DockType = 0
    OriginalWidth = 699
    OriginalHeight = 521
    object dxLayoutDockSite1: TdxLayoutDockSite
      Left = 0
      Top = 329
      Width = 699
      Height = 192
      DockType = 1
      OriginalWidth = 300
      OriginalHeight = 200
      object dxLayoutDockSite2: TdxLayoutDockSite
        Left = 0
        Top = 0
        Width = 699
        Height = 192
        DockType = 1
        OriginalWidth = 300
        OriginalHeight = 200
      end
      object dpDetails: TdxTabContainerDockSite
        Left = 0
        Top = 0
        Width = 699
        Height = 192
        Color = clBtnFace
        ManagerColor = False
        ActiveChildIndex = 0
        AllowFloating = True
        OnActiveChildChanged = dpDetailsActiveChildChanged
        AutoHide = False
        CaptionButtons = []
        Dockable = False
        TabsPosition = tctpTop
        DockType = 1
        OriginalWidth = 713
        OriginalHeight = 140
        object dpGeneral: TdxDockPanel
          Left = 0
          Top = 0
          Width = 695
          Height = 144
          AllowFloating = True
          AutoHide = False
          Caption = 'General'
          CaptionButtons = []
          Dockable = False
          DockType = 1
          OriginalWidth = 713
          OriginalHeight = 140
          object cvgGeneral: TcxDBVerticalGrid
            Left = 0
            Top = 0
            Width = 695
            Height = 144
            Align = alClient
            LookAndFeel.Kind = lfOffice11
            OptionsView.ScrollBars = ssVertical
            OptionsView.RowHeaderWidth = 160
            OptionsBehavior.AllowChangeRecord = False
            OptionsData.Editing = False
            OptionsData.Deleting = False
            OptionsData.Inserting = False
            TabOrder = 0
            DataController.DataSource = tMainInfo
            Version = 1
            object cvgGeneraldate_time: TcxDBEditorRow
              Properties.DataBinding.FieldName = 'date_time'
              ID = 0
              ParentID = -1
              Index = 0
              Version = 1
            end
            object cvgGeneralcomputer_name: TcxDBEditorRow
              Properties.DataBinding.FieldName = 'computer_name'
              ID = 1
              ParentID = -1
              Index = 1
              Version = 1
            end
            object cvgGeneralwts_client_name: TcxDBEditorRow
              Properties.DataBinding.FieldName = 'wts_client_name'
              ID = 2
              ParentID = -1
              Index = 2
              Version = 1
            end
            object cvgGeneraluser_name: TcxDBEditorRow
              Properties.DataBinding.FieldName = 'user_name'
              ID = 3
              ParentID = -1
              Index = 3
              Version = 1
            end
            object cvgGeneraloperating_system: TcxDBEditorRow
              Properties.DataBinding.FieldName = 'operating_system'
              ID = 4
              ParentID = -1
              Index = 4
              Version = 1
            end
            object cvgGeneralsystem_language: TcxDBEditorRow
              Properties.DataBinding.FieldName = 'system_language'
              ID = 5
              ParentID = -1
              Index = 5
              Version = 1
            end
            object cvgGeneralsystem_up_time: TcxDBEditorRow
              Properties.DataBinding.FieldName = 'system_up_time'
              ID = 6
              ParentID = -1
              Index = 6
              Version = 1
            end
            object cvgGeneralprogram_up_time: TcxDBEditorRow
              Properties.DataBinding.FieldName = 'program_up_time'
              ID = 7
              ParentID = -1
              Index = 7
              Version = 1
            end
            object cvgGeneralProcessor: TcxDBEditorRow
              Properties.DataBinding.FieldName = 'Processor'
              ID = 8
              ParentID = -1
              Index = 8
              Version = 1
            end
            object cvgGeneralprocessors: TcxDBEditorRow
              Properties.DataBinding.FieldName = 'processors'
              ID = 9
              ParentID = -1
              Index = 9
              Version = 1
            end
            object cvgGeneralphysical_memory: TcxDBEditorRow
              Properties.DataBinding.FieldName = 'physical_memory'
              ID = 10
              ParentID = -1
              Index = 10
              Version = 1
            end
            object cvgGeneralsystem_resources: TcxDBEditorRow
              Properties.DataBinding.FieldName = 'system_resources'
              ID = 11
              ParentID = -1
              Index = 11
              Version = 1
            end
            object cvgGeneralfree_disk_space: TcxDBEditorRow
              Properties.DataBinding.FieldName = 'free_disk_space'
              ID = 12
              ParentID = -1
              Index = 12
              Version = 1
            end
            object cvgGeneraldisplay_mode: TcxDBEditorRow
              Properties.DataBinding.FieldName = 'display_mode'
              ID = 13
              ParentID = -1
              Index = 13
              Version = 1
            end
            object cvgGeneralprocess_id: TcxDBEditorRow
              Properties.DataBinding.FieldName = 'process_id'
              ID = 14
              ParentID = -1
              Index = 14
              Version = 1
            end
            object cvgGeneralcommand_line: TcxDBEditorRow
              Properties.DataBinding.FieldName = 'command_line'
              ID = 15
              ParentID = -1
              Index = 15
              Version = 1
            end
            object cvgGeneralexecutable: TcxDBEditorRow
              Properties.DataBinding.FieldName = 'executable'
              ID = 16
              ParentID = -1
              Index = 16
              Version = 1
            end
            object cvgGeneralexec__date_time: TcxDBEditorRow
              Properties.DataBinding.FieldName = 'exec__date_time'
              ID = 17
              ParentID = -1
              Index = 17
              Version = 1
            end
            object cvgGeneralcurrent_module: TcxDBEditorRow
              Properties.DataBinding.FieldName = 'current_module'
              ID = 18
              ParentID = -1
              Index = 18
              Version = 1
            end
            object cvgGeneralmodule_date_time: TcxDBEditorRow
              Properties.DataBinding.FieldName = 'module_date_time'
              ID = 19
              ParentID = -1
              Index = 19
              Version = 1
            end
            object cvgGeneralversion: TcxDBEditorRow
              Properties.DataBinding.FieldName = 'version'
              ID = 20
              ParentID = -1
              Index = 20
              Version = 1
            end
            object cvgGeneralmadExcept_version: TcxDBEditorRow
              Properties.DataBinding.FieldName = 'madExcept_version'
              ID = 21
              ParentID = -1
              Index = 21
              Version = 1
            end
            object cvgGeneralbde_version: TcxDBEditorRow
              Properties.DataBinding.FieldName = 'bde_version'
              ID = 22
              ParentID = -1
              Index = 22
              Version = 1
            end
            object cvgGeneralexception_class: TcxDBEditorRow
              Properties.DataBinding.FieldName = 'exception_class'
              ID = 23
              ParentID = -1
              Index = 23
              Version = 1
            end
            object cvgGeneralexception_message: TcxDBEditorRow
              Properties.DataBinding.FieldName = 'exception_message'
              ID = 24
              ParentID = -1
              Index = 24
              Version = 1
            end
          end
        end
        object dpModule: TdxDockPanel
          Left = 0
          Top = 0
          Width = 695
          Height = 144
          AllowFloating = True
          AutoHide = False
          Caption = 'Module'
          CaptionButtons = []
          Dockable = False
          DockType = 1
          OriginalWidth = 713
          OriginalHeight = 140
          object cxGrid4: TcxGrid
            Left = 0
            Top = 0
            Width = 695
            Height = 144
            Align = alClient
            TabOrder = 0
            LookAndFeel.Kind = lfOffice11
            object ctvModule: TcxGridDBTableView
              NavigatorButtons.ConfirmDelete = False
              FilterBox.CustomizeDialog = False
              FilterBox.Visible = fvNever
              DataController.DataSource = tModules
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <>
              DataController.Summary.SummaryGroups = <>
              OptionsBehavior.CellHints = True
              OptionsCustomize.ColumnFiltering = False
              OptionsData.CancelOnExit = False
              OptionsData.Deleting = False
              OptionsData.DeletingConfirmation = False
              OptionsData.Editing = False
              OptionsData.Inserting = False
              OptionsSelection.CellSelect = False
              OptionsView.ColumnAutoWidth = True
              OptionsView.GridLines = glHorizontal
              OptionsView.GroupByBox = False
              object ctvModuleAdress: TcxGridDBColumn
                Caption = 'Address'
                DataBinding.FieldName = 'Adress'
                Width = 80
              end
              object ctvModuleModule: TcxGridDBColumn
                DataBinding.FieldName = 'Module'
                Width = 183
              end
              object ctvModuleVersion: TcxGridDBColumn
                DataBinding.FieldName = 'Version'
                Width = 110
              end
              object ctvModulePath: TcxGridDBColumn
                DataBinding.FieldName = 'Path'
                Width = 310
              end
              object ctvModuleID: TcxGridDBColumn
                Caption = 'ID'
                DataBinding.FieldName = 'RID'
                Visible = False
                VisibleForCustomization = False
              end
            end
            object cxGridLevel3: TcxGridLevel
              GridView = ctvModule
            end
          end
        end
        object dpCThread: TdxDockPanel
          Left = 0
          Top = 0
          Width = 695
          Height = 144
          AllowFloating = True
          AutoHide = False
          Caption = 'Crashed Thread'
          CaptionButtons = []
          Dockable = False
          DockType = 1
          OriginalWidth = 713
          OriginalHeight = 140
          object lstCrashedThread: TcxGrid
            Left = 0
            Top = 0
            Width = 695
            Height = 144
            Align = alClient
            TabOrder = 0
            LookAndFeel.Kind = lfOffice11
            object cxThreadDetails: TcxGridDBTableView
              OnDblClick = cxThreadDetailsDblClick
              NavigatorButtons.ConfirmDelete = False
              DataController.DataSource = tThread
              DataController.DetailKeyFieldNames = 'TID'
              DataController.KeyFieldNames = 'RecId'
              DataController.MasterKeyFieldNames = 'ID'
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <>
              DataController.Summary.SummaryGroups = <>
              OptionsBehavior.CellHints = True
              OptionsCustomize.ColumnFiltering = False
              OptionsCustomize.ColumnSorting = False
              OptionsSelection.CellSelect = False
              OptionsView.ColumnAutoWidth = True
              OptionsView.GridLines = glHorizontal
              OptionsView.GroupByBox = False
              Preview.Column = cxThreadDetailsKommentar
              Preview.Place = ppTop
              Preview.Visible = True
              object cxThreadDetailsRecId: TcxGridDBColumn
                DataBinding.FieldName = 'RecId'
                Visible = False
              end
              object cxThreadDetailsAdress: TcxGridDBColumn
                Caption = 'Address'
                DataBinding.FieldName = 'Adress'
                Width = 80
              end
              object cxThreadDetailsRelativeAdresse: TcxGridDBColumn
                Caption = 'rel. Address'
                DataBinding.FieldName = 'RelAdress'
                Width = 80
              end
              object cxThreadDetailsModule: TcxGridDBColumn
                DataBinding.FieldName = 'Module'
                Width = 120
              end
              object cxThreadDetailsUnit: TcxGridDBColumn
                DataBinding.FieldName = 'Unit'
                Width = 100
              end
              object cxThreadDetailsLine: TcxGridDBColumn
                DataBinding.FieldName = 'Line'
                Width = 60
              end
              object cxThreadDetailsRelLine: TcxGridDBColumn
                Caption = 'rel. Line'
                DataBinding.FieldName = 'RelLine'
                Width = 60
              end
              object cxThreadDetailsMethod: TcxGridDBColumn
                DataBinding.FieldName = 'Method'
                Width = 200
              end
              object cxThreadDetailsTID: TcxGridDBColumn
                DataBinding.FieldName = 'TID'
                Visible = False
                VisibleForCustomization = False
              end
              object cxThreadDetailsKommentar: TcxGridDBColumn
                DataBinding.FieldName = 'Kommentar'
                HeaderGlyphAlignmentVert = vaTop
                Width = 100
              end
            end
            object ctvCrashedThread: TcxGridDBTableView
              NavigatorButtons.ConfirmDelete = False
              FilterBox.Visible = fvNever
              OnFocusedRecordChanged = ctvCrashedThreadFocusedRecordChanged
              DataController.DataSource = tThreadName
              DataController.KeyFieldNames = 'ID'
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <>
              DataController.Summary.SummaryGroups = <>
              OptionsBehavior.CellHints = True
              OptionsSelection.CellSelect = False
              OptionsView.ColumnAutoWidth = True
              OptionsView.GridLines = glHorizontal
              OptionsView.GroupByBox = False
              object ctvCrashedThreadRecId: TcxGridDBColumn
                DataBinding.FieldName = 'RecId'
                Visible = False
              end
              object ctvCrashedThreadRID: TcxGridDBColumn
                DataBinding.FieldName = 'RID'
                Visible = False
                VisibleForCustomization = False
              end
              object ctvCrashedThreadName: TcxGridDBColumn
                DataBinding.FieldName = 'Name'
                Options.Filtering = False
                Width = 672
              end
              object ctvCrashedThreadCrashed: TcxGridDBColumn
                DataBinding.FieldName = 'Crashed'
                Visible = False
                VisibleForCustomization = False
              end
            end
            object cxGridLevel4: TcxGridLevel
              GridView = ctvCrashedThread
              object lstCrashedThreadLevel1: TcxGridLevel
                GridView = cxThreadDetails
              end
            end
          end
        end
        object dpThread: TdxDockPanel
          Left = 0
          Top = 0
          Width = 695
          Height = 144
          AllowFloating = True
          AutoHide = False
          Caption = 'Other Threads'
          CaptionButtons = []
          Dockable = False
          DockType = 1
          OriginalWidth = 713
          OriginalHeight = 140
          object lstOtherThreads: TcxGrid
            Left = 0
            Top = 0
            Width = 695
            Height = 144
            Align = alClient
            TabOrder = 0
            LookAndFeel.Kind = lfOffice11
            object ctvOtherThreadsDetail: TcxGridDBTableView
              OnDblClick = cxThreadDetailsDblClick
              NavigatorButtons.ConfirmDelete = False
              FilterBox.Visible = fvNever
              DataController.DataSource = tThread
              DataController.DetailKeyFieldNames = 'TID'
              DataController.KeyFieldNames = 'RecId'
              DataController.MasterKeyFieldNames = 'ID'
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <>
              DataController.Summary.SummaryGroups = <>
              OptionsBehavior.CellHints = True
              OptionsCustomize.ColumnFiltering = False
              OptionsCustomize.ColumnSorting = False
              OptionsSelection.CellSelect = False
              OptionsView.ColumnAutoWidth = True
              OptionsView.GridLines = glHorizontal
              OptionsView.GroupByBox = False
              Preview.Column = ctvOtherThreadsDetailKommentar
              Preview.Place = ppTop
              Preview.Visible = True
              object ctvOtherThreadsDetailRecId: TcxGridDBColumn
                DataBinding.FieldName = 'RecId'
                Visible = False
              end
              object ctvOtherThreadsDetailAdress: TcxGridDBColumn
                Caption = 'Address'
                DataBinding.FieldName = 'Adress'
                Width = 80
              end
              object ctvOtherThreadsDetailRelAdress: TcxGridDBColumn
                Caption = 'rel. Address'
                DataBinding.FieldName = 'RelAdress'
                Width = 80
              end
              object ctvOtherThreadsDetailModule: TcxGridDBColumn
                DataBinding.FieldName = 'Module'
                Width = 120
              end
              object ctvOtherThreadsDetailUnit: TcxGridDBColumn
                DataBinding.FieldName = 'Unit'
                Width = 100
              end
              object ctvOtherThreadsDetailLine: TcxGridDBColumn
                DataBinding.FieldName = 'Line'
                Width = 60
              end
              object ctvOtherThreadsDetailRelLine: TcxGridDBColumn
                Caption = 'rel. Line'
                DataBinding.FieldName = 'RelLine'
                Width = 60
              end
              object ctvOtherThreadsDetailMethod: TcxGridDBColumn
                DataBinding.FieldName = 'Method'
                Width = 200
              end
              object ctvOtherThreadsDetailTID: TcxGridDBColumn
                DataBinding.FieldName = 'TID'
                Visible = False
                VisibleForCustomization = False
              end
              object ctvOtherThreadsDetailKommentar: TcxGridDBColumn
                DataBinding.FieldName = 'Kommentar'
                Width = 100
              end
            end
            object ctvOtherThreads: TcxGridDBTableView
              NavigatorButtons.ConfirmDelete = False
              FilterBox.Visible = fvNever
              OnFocusedRecordChanged = ctvCrashedThreadFocusedRecordChanged
              DataController.DataSource = tThreadName
              DataController.KeyFieldNames = 'ID'
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <>
              DataController.Summary.SummaryGroups = <>
              OptionsBehavior.CellHints = True
              OptionsSelection.CellSelect = False
              OptionsView.ColumnAutoWidth = True
              OptionsView.GridLines = glHorizontal
              OptionsView.GroupByBox = False
              object ctvOtherThreadsRecId: TcxGridDBColumn
                DataBinding.FieldName = 'RecId'
                Visible = False
              end
              object ctvOtherThreadsRID: TcxGridDBColumn
                DataBinding.FieldName = 'RID'
                Visible = False
                VisibleForCustomization = False
              end
              object ctvOtherThreadsName: TcxGridDBColumn
                DataBinding.FieldName = 'Name'
                Options.Filtering = False
                Width = 676
              end
              object ctvOtherThreadsCrashed: TcxGridDBColumn
                DataBinding.FieldName = 'Crashed'
                Visible = False
              end
            end
            object cxGridLevel1: TcxGridLevel
              GridView = ctvOtherThreads
              object cxGridLevel5: TcxGridLevel
                GridView = ctvOtherThreadsDetail
              end
            end
          end
        end
        object dpHardware: TdxDockPanel
          Left = 0
          Top = 0
          Width = 695
          Height = 144
          AllowFloating = True
          AutoHide = False
          Caption = 'Hardware'
          Dockable = False
          DockType = 1
          OriginalWidth = 713
          OriginalHeight = 140
          object tvHardware: TTreeView
            Left = 0
            Top = 17
            Width = 695
            Height = 127
            Align = alClient
            BorderStyle = bsNone
            Indent = 19
            ReadOnly = True
            RowSelect = True
            TabOrder = 0
          end
          object cxHeader1: TcxHeader
            Left = 0
            Top = 0
            Width = 695
            Height = 17
            Align = alTop
            LookAndFeel.Kind = lfOffice11
            Sections = <
              item
                AutoSize = True
                Text = 'Hardware'
                Width = 695
              end>
          end
        end
        object dpAssembler: TdxDockPanel
          Left = 0
          Top = 0
          Width = 695
          Height = 144
          AllowFloating = True
          AutoHide = False
          Caption = 'Assembler'
          CaptionButtons = []
          Dockable = False
          DockType = 1
          OriginalWidth = 713
          OriginalHeight = 140
          object cxGrid3: TcxGrid
            Left = 0
            Top = 0
            Width = 695
            Height = 144
            Align = alClient
            TabOrder = 0
            LookAndFeel.Kind = lfOffice11
            object ctvAssembler: TcxGridDBTableView
              NavigatorButtons.ConfirmDelete = False
              FilterBox.CustomizeDialog = False
              FilterBox.Visible = fvNever
              OnCustomDrawCell = ctvAssemblerCustomDrawCell
              DataController.DataSource = tAssembler
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <>
              DataController.Summary.SummaryGroups = <>
              OptionsBehavior.CellHints = True
              OptionsCustomize.ColumnFiltering = False
              OptionsCustomize.ColumnSorting = False
              OptionsData.CancelOnExit = False
              OptionsData.Deleting = False
              OptionsData.DeletingConfirmation = False
              OptionsData.Editing = False
              OptionsData.Inserting = False
              OptionsSelection.CellSelect = False
              OptionsView.ColumnAutoWidth = True
              OptionsView.GridLines = glHorizontal
              OptionsView.GroupByBox = False
              object ctvAssemblerRecId: TcxGridDBColumn
                DataBinding.FieldName = 'RecId'
                Visible = False
              end
              object ctvAssemblerAdress: TcxGridDBColumn
                Caption = 'Address'
                DataBinding.FieldName = 'Adress'
                Width = 106
              end
              object ctvAssemblerZeile: TcxGridDBColumn
                DataBinding.FieldName = 'Zeile'
                PropertiesClassName = 'TcxTextEditProperties'
                Properties.Alignment.Horz = taLeftJustify
                Width = 66
              end
              object ctvAssemblerAssembler: TcxGridDBColumn
                DataBinding.FieldName = 'Assembler'
                Width = 314
              end
              object ctvAssemblerComment: TcxGridDBColumn
                DataBinding.FieldName = 'Comment'
                Width = 215
              end
              object ctvAssemblerID: TcxGridDBColumn
                Caption = 'ID'
                DataBinding.FieldName = 'RID'
                Visible = False
                VisibleForCustomization = False
              end
              object ctvAssemblerCrashedLine: TcxGridDBColumn
                Caption = 'Crashed?'
                DataBinding.FieldName = 'CrashedLine'
                Visible = False
                VisibleForCustomization = False
              end
            end
            object cxGridLevel2: TcxGridLevel
              GridView = ctvAssembler
            end
          end
        end
        object dxDockPanel1: TdxDockPanel
          Left = 0
          Top = 0
          Width = 695
          Height = 144
          AllowFloating = True
          AutoHide = False
          Caption = 'Additional Info'
          DockType = 1
          OriginalWidth = 185
          OriginalHeight = 140
          object cxGrid2: TcxGrid
            Left = 0
            Top = 0
            Width = 695
            Height = 144
            Align = alClient
            TabOrder = 0
            LookAndFeel.Kind = lfOffice11
            object ctvUnknown: TcxGridDBTableView
              NavigatorButtons.ConfirmDelete = False
              FilterBox.CustomizeDialog = False
              FilterBox.Visible = fvNever
              DataController.DataSource = tUnknown
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <>
              DataController.Summary.SummaryGroups = <>
              OptionsBehavior.CellHints = True
              OptionsCustomize.ColumnFiltering = False
              OptionsCustomize.ColumnSorting = False
              OptionsData.CancelOnExit = False
              OptionsData.Deleting = False
              OptionsData.DeletingConfirmation = False
              OptionsData.Editing = False
              OptionsData.Inserting = False
              OptionsSelection.CellSelect = False
              OptionsView.ColumnAutoWidth = True
              OptionsView.GridLines = glHorizontal
              OptionsView.GroupRowStyle = grsOffice11
              object ctvUnknownRecId: TcxGridDBColumn
                DataBinding.FieldName = 'RecId'
                Visible = False
              end
              object ctvUnknownRID: TcxGridDBColumn
                DataBinding.FieldName = 'RID'
                Visible = False
                VisibleForCustomization = False
              end
              object ctvUnknownFirstLine: TcxGridDBColumn
                Caption = 'Header'
                DataBinding.FieldName = 'FirstLine'
                Visible = False
                GroupIndex = 0
              end
              object ctvUnknownContent: TcxGridDBColumn
                DataBinding.FieldName = 'Content'
                PropertiesClassName = 'TcxTextEditProperties'
              end
            end
            object cxGridLevel6: TcxGridLevel
              GridView = ctvUnknown
            end
          end
        end
      end
    end
    object dpExceptionList: TdxDockPanel
      Left = 0
      Top = 0
      Width = 699
      Height = 329
      AllowFloating = True
      AutoHide = False
      Caption = 'Exception-List'
      CaptionButtons = [cbMaximize]
      Dockable = False
      DockType = 3
      OriginalWidth = 713
      OriginalHeight = 329
      object cxGrid1: TcxGrid
        Left = 0
        Top = 0
        Width = 695
        Height = 305
        Align = alClient
        TabOrder = 0
        LookAndFeel.Kind = lfOffice11
        object ctvMain: TcxGridDBTableView
          NavigatorButtons.ConfirmDelete = False
          NavigatorButtons.Insert.Visible = False
          NavigatorButtons.Edit.Visible = False
          NavigatorButtons.Post.Visible = False
          NavigatorButtons.Cancel.Visible = False
          NavigatorButtons.Refresh.Visible = False
          FilterBox.CustomizeDialog = False
          OnFocusedRecordChanged = ctvMainFocusedRecordChanged
          DataController.DataSource = tMainInfo
          DataController.KeyFieldNames = 'RecId'
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          OptionsBehavior.CellHints = True
          OptionsData.CancelOnExit = False
          OptionsData.Inserting = False
          OptionsSelection.HideFocusRectOnExit = False
          OptionsSelection.MultiSelect = True
          OptionsSelection.UnselectFocusedRecordOnExit = False
          OptionsView.Navigator = True
          OptionsView.ColumnAutoWidth = True
          OptionsView.GridLines = glHorizontal
          OptionsView.GroupRowStyle = grsOffice11
          object ctvMainStatus: TcxGridDBColumn
            Caption = 'Status'
            DataBinding.FieldName = 'AStatus'
            PropertiesClassName = 'TcxImageComboBoxProperties'
            Properties.Images = imStat
            Properties.ImmediatePost = True
            Properties.Items = <
              item
                Description = 'New'
                ImageIndex = 4
                Value = 1
              end
              item
                Description = 'Postponed'
                ImageIndex = 5
                Value = 2
              end
              item
                Description = 'Fixed'
                ImageIndex = 6
                Value = 3
              end
              item
                Description = 'Rejected'
                ImageIndex = 7
                Value = 4
              end>
          end
          object ctvMainKommentar: TcxGridDBColumn
            Caption = 'Comment'
            DataBinding.FieldName = 'AKommentar'
            PropertiesClassName = 'TcxBlobEditProperties'
            Properties.BlobEditKind = bekMemo
            Properties.BlobPaintStyle = bpsText
            Properties.ImmediatePost = True
          end
          object ctvMainDate: TcxGridDBColumn
            DataBinding.FieldName = 'date_time'
            Options.Editing = False
            SortIndex = 0
            SortOrder = soAscending
            Styles.Content = cxStyle1
            Width = 128
          end
          object ctvMainEXE: TcxGridDBColumn
            DataBinding.FieldName = 'executable'
            Options.Editing = False
            Styles.Content = cxStyle1
            Width = 114
          end
          object ctvMainTyp: TcxGridDBColumn
            DataBinding.FieldName = 'exception_class'
            Options.Editing = False
            Styles.Content = cxStyle1
            Width = 133
          end
          object ctvMainMessage: TcxGridDBColumn
            DataBinding.FieldName = 'exception_message'
            Options.Editing = False
            Styles.Content = cxStyle1
            Width = 320
          end
        end
        object cxGrid1Level1: TcxGridLevel
          GridView = ctvMain
        end
      end
    end
  end
  object InfoBar: TdxStatusBar
    Left = 0
    Top = 547
    Width = 699
    Height = 20
    Panels = <
      item
        PanelStyleClassName = 'TdxStatusBarTextPanelStyle'
        Text = 'Version 0.9.0.8'
        Width = 80
      end
      item
        PanelStyleClassName = 'TdxStatusBarTextPanelStyle'
        Fixed = False
        MinWidth = 200
        Width = 500
      end
      item
        PanelStyleClassName = 'TdxStatusBarTextPanelStyle'
        PanelStyle.Font.Charset = DEFAULT_CHARSET
        PanelStyle.Font.Color = clWindowText
        PanelStyle.Font.Height = -9
        PanelStyle.Font.Name = 'MS Sans Serif'
        PanelStyle.Font.Style = []
        PanelStyle.ParentFont = False
        MinWidth = 100
        Text = 'Bugreport-Manager'
        Width = 100
      end>
    PaintStyle = stpsOffice11
    LookAndFeel.Kind = lfOffice11
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
  end
  object mdMainInfo: TdxMemData
    Indexes = <>
    Persistent.Data = {
      566572CDCCCCCCCCCCFC3F1B0000003300000001000A00646174655F74696D65
      003300000001000E00636F6D70757465725F6E616D6500330000000100100077
      74735F636C69656E745F6E616D65003300000001000A00757365725F6E616D65
      007F000000010011006F7065726174696E675F73797374656D00330000000100
      100073797374656D5F6C616E6775616765003300000001000F0073797374656D
      5F75705F74696D6500330000000100100070726F6772616D5F75705F74696D65
      003300000001000A0050726F636573736F72003300000001000B0070726F6365
      73736F7273003300000001001000706879736963616C5F6D656D6F7279003300
      00000100110073797374656D5F7265736F757263657300330000000100100066
      7265655F6469736B5F7370616365003300000001000D00646973706C61795F6D
      6F6465003300000001000B0070726F636573735F6964006500000001000D0063
      6F6D6D616E645F6C696E65006500000001000B0065786563757461626C650033
      00000001001000657865635F5F646174655F74696D65006500000001000F0063
      757272656E745F6D6F64756C650033000000010011006D6F64756C655F646174
      655F74696D6500330000000100080076657273696F6E0033000000010012006D
      61644578636570745F76657273696F6E001500000001000C006264655F766572
      73696F6E006500000001001000657863657074696F6E5F636C61737300650000
      0001001200657863657074696F6E5F6D65737361676500040000000300080041
      53746174757300000000000E000B00414B6F6D6D656E74617200}
    SortOptions = []
    BeforeDelete = mdMainInfoBeforeDelete
    Left = 24
    Top = 96
    object Date: TStringField
      DisplayLabel = 'date/time'
      FieldName = 'date_time'
      Size = 50
    end
    object CompName: TStringField
      DisplayLabel = 'computer name'
      FieldName = 'computer_name'
      Size = 50
    end
    object mdMainInfowts_client_name: TStringField
      DisplayLabel = 'wts client name'
      FieldName = 'wts_client_name'
      Size = 50
    end
    object UserName: TStringField
      DisplayLabel = 'user name'
      FieldName = 'user_name'
      Size = 50
    end
    object OS: TStringField
      DisplayLabel = 'operating system'
      FieldName = 'operating_system'
      Size = 126
    end
    object SysLanguage: TStringField
      DisplayLabel = 'system language'
      FieldName = 'system_language'
      Size = 50
    end
    object SysUpTime: TStringField
      DisplayLabel = 'system up time'
      FieldName = 'system_up_time'
      Size = 50
    end
    object ProgUpTime: TStringField
      DisplayLabel = 'program up time'
      FieldName = 'program_up_time'
      Size = 50
    end
    object mdMainInfoProcessor: TStringField
      DisplayLabel = 'processor'
      FieldName = 'Processor'
      Size = 50
    end
    object mdMainInfoprocessors: TStringField
      DisplayWidth = 100
      FieldName = 'processors'
      Size = 50
    end
    object Memory: TStringField
      DisplayLabel = 'physical memory'
      FieldName = 'physical_memory'
      Size = 50
    end
    object mdMainInfosystem_resources: TStringField
      DisplayLabel = 'system resources'
      FieldName = 'system_resources'
      Size = 50
    end
    object FreeDiskSpace: TStringField
      DisplayLabel = 'free disk space'
      FieldName = 'free_disk_space'
      Size = 50
    end
    object mdMainInfodisplaymode: TStringField
      DisplayLabel = 'display mode'
      FieldName = 'display_mode'
      Size = 50
    end
    object ProcessID: TStringField
      DisplayLabel = 'process id'
      FieldName = 'process_id'
      Size = 50
    end
    object ComLine: TStringField
      DisplayLabel = 'command line'
      FieldName = 'command_line'
      Size = 100
    end
    object EXE: TStringField
      FieldName = 'executable'
      Size = 100
    end
    object EXEDate: TStringField
      DisplayLabel = 'exec. date/time'
      FieldName = 'exec__date_time'
      Size = 50
    end
    object mdMainInfocurrent_module: TStringField
      DisplayLabel = 'current module'
      FieldName = 'current_module'
      Size = 100
    end
    object mdMainInfomodule_date_time: TStringField
      DisplayLabel = 'module date/time'
      FieldName = 'module_date_time'
      Size = 50
    end
    object EXEVersion: TStringField
      FieldName = 'version'
      Size = 50
    end
    object MadExceptVersion: TStringField
      DisplayLabel = 'madExcept version'
      FieldName = 'madExcept_version'
      Size = 50
    end
    object mdMainInfobde_version: TStringField
      DisplayLabel = 'bde version'
      FieldName = 'bde_version'
    end
    object Fehlertyp: TStringField
      DisplayLabel = 'exception class'
      FieldName = 'exception_class'
      Size = 100
    end
    object Fehlermessage: TStringField
      DisplayLabel = 'exception message'
      FieldName = 'exception_message'
      Size = 100
    end
    object mdMainInfoAStatus: TIntegerField
      FieldName = 'AStatus'
    end
    object mdMainInfoAKommentar: TMemoField
      FieldName = 'AKommentar'
      BlobType = ftMemo
    end
    object mdMainInfoID: TAutoIncField
      AutoGenerateValue = arAutoInc
      FieldName = 'ID'
    end
  end
  object tMainInfo: TDataSource
    DataSet = mdMainInfo
    Left = 24
    Top = 124
  end
  object OpenDialog: TOpenDialog
    Filter = 'Textfile (*.txt)|*.txt|All Files|*.*'
    Options = [ofHideReadOnly, ofAllowMultiSelect, ofEnableSizing]
    Left = 280
    Top = 120
  end
  object mdThread: TdxMemData
    Indexes = <>
    Persistent.Data = {
      566572CDCCCCCCCCCCFC3F090000006500000001000700416472657373006500
      0000010007004D6F64756C65006500000001000500556E697400650000000100
      05004C696E650065000000010007004D6574686F640004000000030004005449
      44003300000001000A004B6F6D6D656E746172001500000001000A0052656C41
      647265737300150000000100080052656C4C696E6500}
    SortOptions = []
    OnFilterRecord = mdHardwareFilterRecord
    Left = 80
    Top = 104
    object mdThreadAdress: TStringField
      FieldName = 'Adress'
      Size = 100
    end
    object mdThreadModule: TStringField
      FieldName = 'Module'
      Size = 100
    end
    object mdThreadUnit: TStringField
      FieldName = 'Unit'
      Size = 100
    end
    object mdThreadLine: TStringField
      FieldName = 'Line'
      Size = 100
    end
    object mdThreadMethod: TStringField
      FieldName = 'Method'
      Size = 100
    end
    object mdThreadTID: TIntegerField
      FieldName = 'TID'
    end
    object mdThreadKommentar: TStringField
      FieldName = 'Kommentar'
      Size = 50
    end
    object mdThreadRelAdress: TStringField
      FieldName = 'RelAdress'
    end
    object mdThreadRelLine: TStringField
      FieldName = 'RelLine'
    end
    object mdThreadRID: TIntegerField
      FieldName = 'RID'
    end
  end
  object mdModules: TdxMemData
    Indexes = <>
    Persistent.Data = {
      566572CDCCCCCCCCCCFC3F050000000400000003000400524944006500000001
      0007004164726573730065000000010007004D6F64756C650065000000010008
      0056657273696F6E0065000000010005005061746800}
    SortOptions = []
    OnFilterRecord = mdHardwareFilterRecord
    Left = 140
    Top = 100
    object IntegerField2: TIntegerField
      FieldName = 'RID'
    end
    object StringField23: TStringField
      FieldName = 'Adress'
      Size = 100
    end
    object StringField24: TStringField
      FieldName = 'Module'
      Size = 100
    end
    object StringField25: TStringField
      FieldName = 'Version'
      Size = 100
    end
    object StringField26: TStringField
      FieldName = 'Path'
      Size = 100
    end
  end
  object mdAssembler: TdxMemData
    Indexes = <>
    Persistent.Data = {
      566572CDCCCCCCCCCCFC3F060000001500000001000400524944006500000001
      000700416472657373006500000001000A00417373656D626C65720065000000
      01000800436F6D6D656E740004000000030006005A65696C6500020000000500
      0C00437261736865644C696E6500}
    SortOptions = []
    OnFilterRecord = mdHardwareFilterRecord
    Left = 170
    Top = 100
    object StringField27: TStringField
      FieldName = 'RID'
    end
    object StringField28: TStringField
      FieldName = 'Adress'
      Size = 100
    end
    object StringField29: TStringField
      FieldName = 'Assembler'
      Size = 100
    end
    object StringField30: TStringField
      FieldName = 'Comment'
      Size = 100
    end
    object mdAssemblerZeile: TIntegerField
      FieldName = 'Zeile'
    end
    object mdAssemblerCrashedLine: TBooleanField
      FieldName = 'CrashedLine'
    end
  end
  object mdThreadName: TdxMemData
    Indexes = <>
    Persistent.Data = {
      566572CDCCCCCCCCCCFC3F030000001500000001000400524944003300000001
      0005004E616D650002000000050008004372617368656400}
    SortOptions = []
    OnFilterRecord = mdHardwareFilterRecord
    Left = 52
    Top = 100
    object mdThreadnameRID: TStringField
      FieldName = 'RID'
    end
    object mdThreadNameName: TStringField
      FieldName = 'Name'
      Size = 50
    end
    object mdThreadNameCrashed: TBooleanField
      FieldName = 'Crashed'
    end
    object mdThreadNameID: TAutoIncField
      AutoGenerateValue = arAutoInc
      FieldName = 'ID'
    end
  end
  object tThread: TDataSource
    DataSet = mdThread
    Left = 80
    Top = 132
  end
  object tModules: TDataSource
    DataSet = mdModules
    Left = 140
    Top = 128
  end
  object tAssembler: TDataSource
    DataSet = mdAssembler
    Left = 170
    Top = 128
  end
  object tThreadName: TDataSource
    DataSet = mdThreadName
    Left = 52
    Top = 128
  end
  object dxDockingManager1: TdxDockingManager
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
    Options = [doActivateAfterDocking, doDblClickDocking, doFloatingOnTop, doTabContainerHasCaption, doTabContainerCanAutoHide, doSideContainerCanClose, doSideContainerCanAutoHide, doTabContainerCanInSideContainer]
    ViewStyle = vsOffice11
    Left = 344
    Top = 48
  end
  object mdHardware: TdxMemData
    Indexes = <>
    Persistent.Data = {
      566572CDCCCCCCCCCCFC3F030000006500000001000500546578740004000000
      03000900506172656E74494400040000000300040052494400}
    SortOptions = []
    OnFilterRecord = mdHardwareFilterRecord
    Left = 110
    Top = 100
    object mdHardwareText: TStringField
      FieldName = 'Text'
      Size = 100
    end
    object mdHardwareParentID: TIntegerField
      FieldName = 'ParentID'
    end
    object mdHardwareRID: TIntegerField
      FieldName = 'RID'
    end
    object mdHardwareID: TAutoIncField
      AutoGenerateValue = arAutoInc
      FieldName = 'ID'
    end
  end
  object tHardware: TDataSource
    DataSet = mdHardware
    Left = 110
    Top = 128
  end
  object imStat: TImageList
    Left = 224
    Top = 56
    Bitmap = {
      494C01010D000E000C0010001000FFFFFFFFFF10FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000400000004000000001002000000000000040
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000F5837700F5837700F5837700F583
      7700F5837700F5837700F5837700F5837700F5837700F5837700F5837700F583
      7700F5837700F5837700F5837700F58377000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000F5837700F9B2AB00F9B2AB00F9B2
      AB00F9B2AB00F9B2AB00F9B2AB00F9B2AB00F9B2AB00F9B2AB00F9B2AB00F9B2
      AB00F9B2AB00F9B2AB00F9B2AB00F58377000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000F7998F00FFC6C600FFC6C600FFC6
      C600A5A5A500FFC6C600FFC6C600FFC6C600A5A5A500FFC6C600FFC6C600FFC6
      C600A5A5A500FFC6C600FFC6C600F7998F000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000F7998F00FFDEDE0096969600FFDE
      DE002D2D2D0058534E0096969600FFDEDE0096969600FFDEDE0096969600FFDE
      DE0096969600FFDEDE00FFDEDE00F7998F000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFC6C600FFC6C600FFC6C600FFC6
      C60058534E004544420051606100FFC6C600FFC6C600FFC6C600FFC6C600FFC6
      C600FFC6C600FFC6C600FFC6C600FFC6C6000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000F7998F00F57E7100F57E
      7100F57E710054777B001A9CC20018556F00425A9400F57E7100F57E7100F799
      8F00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000F7998F00FFDEDE00FFB7
      AF00FFB7AF0054777B0029799A00947E75001A9CC200425A9400F7998F000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000F7998F00FFDEDE00FFC6
      C600FFC6C600FFC6C60098B9D70027D1FC0004B8EC001A9CC200425A94000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000F7998F00FFDEDE00F57E
      7100F57E7100F57E710098B9D700ACEDFC0027D1FC0004B8EC001A9CC200425A
      9400000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000F7998F00FFDEDE00F799
      8F00F57E7100FFC6C600FFCECD0098B9D700ACEDFC0027D1FC0004B8EC001A9C
      C200425A94000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000F7998F00FFDEDE00F57E
      7100FFC6C600FFCECD00F7998F000000000098B9D700ACEDFC0027D1FC0004B8
      EC001A9CC200425A940000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000F7998F00FFDEDE00FFC6
      C600FFCECD00F7998F0000000000000000000000000098B9D700ACEDFC0027D1
      FC0035A8F500222F9B0011087500000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000F7998F00FFDEDE00FFCE
      CD00F7998F00000000000000000000000000000000000000000098B9D7004A9E
      ED00455FC400455FC400222F9B00110875000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000F7998F00FFDEDE00F799
      8F0000000000000000000000000000000000000000000000000000000000455F
      C400889FE1008997DF00455FC400000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000F7998F00F7998F000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000455FC400455FC40000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000AFAFAF009A9D9E009A9D9E009A9D9E009A9D9E009A9D9E009A9D
      9E009A9D9E009A9D9E009A9D9E00000000000000000000000000C8B3A4006947
      3100694731006947310069473100694731006947310069473100694731006947
      3100694731006947310069473100000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000097EC900096EB000096E
      B000096EB000AFAFAF00FEFEFD00FCFCFB00F8F8F700F3F3F200EEEEED00EAEA
      E900DDDDDC00D2D2D2009A9D9E00000000000000000000000000C8B3A400EEE6
      E100B7A29300B7A29300B7A29300B7A29300B7A29300B7A29300B7A29300B7A2
      9300B7A29300B7A2930069473100000000000000000000000000000000000000
      000000000000C8765200BE583400C1563500D06C400000000000000000000000
      000000000000000000000000000000000000000000000000000020769E002076
      9E0020769E0020769E0020769E0020769E0020769E0020769E0020769E002076
      9E0020769E0020769E000000000000000000000000000B8ADA003BB5ED003AB3
      EB0038B1EA00AFAFAF00FEFEFD00FEFEFD00FEFEFD00FAFAF900F5F5F400F1F1
      F000ECECEB00E8E8E7009A9D9E00000000000000000000000000C8B3A400F1EA
      E600EEE6E100EBE2DD00E9DED800E6D9D300E3D5CE00E0D1C900DDCDC400DBC9
      BF00DBC9BF00B7A293006947310000000000000000000000000000000000BD59
      2F00AA4216008E4E1B0095481600A6401600AD472000B6512F00C75F4000D28B
      6C000000000000000000000000000000000000000000269FCC0025A0CE0025A0
      CE0025A0CE0025A0CE0025A0CE0025A0CE0026983E0025A0CE0025A0CE0025A0
      CE0025A0CE0025A0CE0020769E0000000000000000000B8ADA003CB7EE003BB5
      ED0026B1EC00AFAFAF00FEFEFD00DCDCDC00C9C9C900C9C9C900C9C9C900C9C9
      C900C9C9C900ECECEB009A9D9E00000000000000000000000000C8B3A400F4EE
      EB00F1EAE6000000980000009800E9DED800E6D9D300E3D5CE00000098000000
      9800DBC9BF00B7A2930069473100000000000000000000000000A53E0900A23C
      0200A7410000874C04003C5B09009C3C00009F3801009E380400006600000066
      0000C8785C0000000000000000000000000000000000269FCC00F5F5F500A8DE
      F000A2DCEF009EDAEE0098D7ED0021AD39004BCD6A001E78310081CEE90073C9
      E70057BEE30034B0DD0020769E0000000000000000000B8ADA003EB8F0003CB7
      EE0026B1EC00AFAFAF00FEFEFD00FEFEFD00FEFEFD00FEFEFD00FEFEFD00FAFA
      F900F5F5F400F1F1F0009A9D9E00000000000000000000000000C8B3A400F6F2
      F000F4EEEB004A5DE2003948D10000009800E9DED80000009800000098000000
      9800DDCDC400B7A29300694731000000000000000000A83C0D00AA430000B14B
      0000B8510000945B00000C6D00006D570000AD470000A74000000066000024B5
      3A0000660000D28B6C00000000000000000000000000269FCC00F5F5F500ADE0
      F100A7DDF000A2DCEF0021AD39004BCD6A0032A749002DA041001E78310081CE
      E9006EC7E70034B0DD0020769E0000000000000000000B8ADA003FBAF1003EB8
      F00026B1EC00AFAFAF00FEFEFD00DCDCDC00C9C9C900C9C9C900C9C9C900C9C9
      C900C9C9C900F5F5F4009A9D9E00000000000000000000000000C8B3A400F9F6
      F500F6F2F000F4EEEB004A5DE2003948D10000009800191FB10000009800E3D5
      CE00E0D1C900B7A29300694731000000000000000000B0490000BD560000C660
      0000C669000050780000007E00000675000000660000006600000066000025B9
      3A0028BE400000660000000000000000000000000000269FCC00F5F5F500B3E2
      F200ADE0F10021AD390021AD390021AD390021AD390021AD390021AD39002698
      3E0081CEE90034B0DD0020769E0000000000000000000B8ADA0041BCF3003FBA
      F10026B1EC00AFAFAF00FEFEFD00FEFEFD00FEFEFD00FEFEFD00FEFEFD00FEFE
      FD00FEFEFD00FAFAF9009A9D9E00000000000000000000000000C8B3A400FCFB
      FA00F9F6F500F6F2F000F4EEEB004A5DE2003948D10000009800E9DED800E6D9
      D300E3D5CE00B7A293006947310000000000D4700700BE560000CC660000D66F
      0000C77A0000548800002D890000687A0000006600000CA1140016AB220021BA
      34002AC3420035CB5200006600000000000000000000269FCC00F5F5F500B7E4
      F300B1E2F200ADE0F100A7DDF00021AD39004BCD6A002288350092D5EC008DD3
      EB0087D1EA0034B0DD0020769E0000000000000000000B8ADA0042BEF40041BC
      F30026B1EC00AFAFAF00FEFEFD00DCDCDC00C9C9C900C9C9C900C9C9C900FEFE
      FD00FEFEFD00FEFEFD009A9D9E00000000000000000000000000C8B3A400FFFF
      FF00FCFBFA00F9F6F500637CFB005A71F2005267EA004152D90000009800E9DE
      D800E6D9D300B7A293006947310000000000C75D1800CE680000C27901006D8E
      07008390030082960A00CC910200EF860000006600000DA6160017B0240021BA
      34002AC3420039D2580049DF71000066000000000000269FCC00F5F5F500BFE7
      F500B9E5F400B5E3F300AFE1F20021AD39004BCD6A0026983E009AD8EE0095D6
      ED008FD4EC0034B0DD0020769E0000000000000000000B8ADA0043C0F60042BE
      F40026B1EC00AFAFAF00FEFEFD00FEFEFD00FEFEFD00FEFEFD00FEFEFD00FEFE
      FD009A9D9E009A9D9E009A9D9E00000000000000000000000000C8B3A400FFFF
      FF00FFFFFF00637CFB00637CFB0000009800F5F0EE005267EA004152D9000000
      9800EAE0DA00B7A293006947310000000000D4700700D57200005E940E0013AA
      230050A925008AAB2700FBA71F00FB9D0F00006600000DA6160017B0240021BA
      34002AC3420039D2580049DF71000066000000000000269FCC00F5F5F500C4E9
      F600BEE7F400B9E5F400B3E2F20021AD390026983E00A4DCF0009EDAEE009AD8
      EE0094D6EC0034B0DD0020769E0000000000000000000B8ADA0045C2F80044C0
      F70026B1EC00AFAFAF00FEFEFD00FEFEFD00FEFEFD00FEFEFD00FEFEFD00FEFE
      FD009A9D9E00FFFFFF009A9D9E00000000000000000000000000C8B3A400FFFF
      FF00FFFFFF00637CFB0000009800FBF9F800F8F4F300F5F0EE005267EA000000
      9800EDE4DF00B7A293006947310000000000EA933200D17D03002AAF300022BC
      47002CC3560039C65B00C8CD6C00FBC15400006600000DA6160017B0240021BA
      34002AC3420035CB5200006600000000000000000000269FCC00F5F5F500CAEB
      F700C4E9F600BFE7F50021AD390026983E00AFE1F200AADFF100A4DCF000A0DA
      EF009AD8EE0034B0DD0020769E0000000000000000000B8ADA0047C4FA0045C2
      F80026B1EC00AFAFAF00FEFEFD00FEFEFD00FEFEFD00FEFEFD00FEFEFD00FEFE
      FD009A9D9E009A9D9E0000000000000000000000000000000000C8B3A400FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FDFDFD00FBF9F800F8F4F300F5F0EE00F2EC
      E900D5BFB100B7A29300694731000000000000000000948F110026BC470036CA
      63006AD67C0065D87F009BDE8E00F9DA870000660000006600000066000024B9
      390028BE400000660000000000000000000000000000269FCC00F5F5F500CEED
      F800C8EBF60021AD390026983E00F5F5F500F5F5F500F5F5F500F5F5F500F5F5
      F500F5F5F500F5F5F50020769E0000000000000000000B8ADA0048C6FB0047C4
      FA0045C2F800AFAFAF009A9D9E009A9D9E009A9D9E009A9D9E009A9D9E009A9D
      9E009A9D9E000000000000000000000000000000000000000000C8B3A400FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FDFDFD00FBF9F800F8F4F300C8B3
      A40069473100694731006947310000000000000000004BBB56002FC75D0054D7
      7C00B7E79F00BCF0B400D7F4C500ACE19300C1BD4B008DA41A000066000024B5
      3A000066000000000000000000000000000000000000269FCC00F5F5F500D5F0
      F900CFEEF800CAECF700F5F5F500269FCC00227EA800227EA800227EA800227E
      A800227EA800227EA80020769E0000000000000000000B8ADA004AC8FD0048C6
      FB0026B1EC0026B1EC0026B1EC0026B1EC0026B1EC0026B1EC003FB9F1003DB8
      EF000A70B1000000000000000000000000000000000000000000C8B3A400FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FDFDFD00FBF9F800C8B3
      A400F3EBE600DBC9BF006947310000000000000000000000000061C3630073D6
      7A00B4E79F00D1F1B500CDEDAB0070DB860042BF4D0089A21900006600000066
      0000A9963E0000000000000000000000000000000000269FCC00F5F5F500F5F5
      F500F5F5F500E8F2F600269FCC0020769E0020769E0020769E0020769E002076
      9E0020769E0020769E000000000000000000000000000B84D1004BC9FE0026B1
      EC009DA1A3009DA1A3009DA1A3009DA1A3009DA1A3009DA1A30026B1EC003FB9
      F1000A7BC4000000000000000000000000000000000000000000C8B3A400FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FDFDFD00C8B3
      A400DBC9BF0069473100000000000000000000000000000000000000000099CB
      7A00ABD88000B0E2940095DB860047D3750025BD4A006DA01A00EB870800D28B
      6C00000000000000000000000000000000000000000000000000269FCC00269F
      CC00269FCC00269FCC0000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000000B84D1000B84
      D1009DA1A300FFFFFF00E5E6E700E5E6E700B5B7B9009DA1A3000A70B1000A7B
      C400000000000000000000000000000000000000000000000000C8B3A400FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00C8B3
      A400694731000000000000000000000000000000000000000000000000000000
      00000000000099CB7A0047D375008ABF590044BC490000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000009DA1A3009DA1A3009DA1A3009DA1A30000000000000000000000
      0000000000000000000000000000000000000000000000000000C8B3A400C8B3
      A400C8B3A400C8B3A400C8B3A400C8B3A400C8B3A400C8B3A400C8B3A400C8B3
      A400000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000008484
      8400848484008484840084848400848484000000000000000000000000008484
      8400000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000848484000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000848484008484
      8400848484008484840000000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000000000000000000000008484
      8400FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00000000000000000000000000000000000000000000000000000000000000
      00000000000084848400FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF000000000000000000000000000000000084848400FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00000000000000000000000000000000000000000084848400FFFF
      FF00FFFFFF00FFFFFF00FFFFFF0000000000000000000000000000000000FFFF
      FF0000FFFF00FFFFFF0000FFFF00FFFFFF000000000000000000000000008484
      8400FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00000000000000000000000000000000000000000000000000000000000000
      00000000000084848400FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF000000000000000000000000000000000084848400FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00000000000000000000000000000000000000000084848400FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0000000000FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000000000000000000000008484
      8400FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00000000000000000000000000000000000000000000000000000000000000
      00000000000084848400FFFFFF00008400000084000000840000008400000084
      000000840000FFFFFF000000000000000000000000000000000084848400FFFF
      FF00FFFFFF00FFFFFF008484840084848400FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00000000000000000000000000000000000000000084848400FFFF
      FF00008400000084000000840000FFFFFF00FFFFFF0000000000FFFFFF000000
      000000FFFF00FFFFFF0000FFFF00FFFFFF000000000000000000000000008484
      8400FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00000000000000000000000000000000000000000000000000000000000000
      00000000000084848400FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF000000000000000000000000000000000084848400FFFF
      FF00FFFFFF00FFFFFF000084000084848400C6C6C600FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00000000000000000000000000000000000000000084848400FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0000000000FFFFFF0000000000FFFF
      FF000000000000FFFF00FFFFFF00FFFFFF000000000000000000000000008484
      8400FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00000000000000000000000000000000000000000000000000000000000000
      00000000000084848400FFFFFF00FFFFFF000084000000840000008400000084
      000000840000FFFFFF000000000000000000000000000000000084848400FFFF
      FF00FFFFFF0000840000008400000084000084848400C6C6C600FFFFFF00FFFF
      FF00FFFFFF00000000000000000000000000000000000000000084848400FFFF
      FF000084000000840000FFFFFF0000000000FFFFFF0000000000FFFFFF000000
      0000FFFFFF000000000000FFFF00C6C6C6000000000000000000000000008484
      8400FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF000000000000000000000000000000000084848400FFFF
      FF000084000000840000FFFFFF00008400000084000084848400FFFFFF00FFFF
      FF00FFFFFF00000000000000000000000000000000000000000084848400FFFF
      FF00FFFFFF00FFFFFF0000000000FFFFFF0000000000FFFFFF0000000000FFFF
      FF0000000000FFFFFF0000000000000000000000000000000000000000008484
      8400FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00000000000000000000000000000000000000000000000000000000000000
      000000000000848400008484000000000000FFFFFF0000840000008400000084
      000000840000FFFFFF000000000000000000000000000000000084848400FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00008400008484840084848400FFFF
      FF00FFFFFF00000000000000000000000000000000000000000084848400FFFF
      FF00FFFFFF0000000000FFFFFF0000000000FFFFFF0000000000FFFFFF000000
      0000FFFFFF000000000000000000000000000000000000000000000000008484
      8400FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00000000000000000000000000000000000000000084840000848400000000
      000000000000000000008484000000000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF000000000000000000000000000000000084848400FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000084000084848400C6C6
      C600FFFFFF00000000000000000000000000000000000000000084848400FFFF
      FF00FFFFFF000000000000000000FFFFFF0000000000FFFFFF0000000000FFFF
      FF00000000000000000000000000000000000000000000000000000000008484
      8400FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF000000000000000000000000000000000000000000FFFF0000848400000000
      0000FFFF00000000000084840000000000000000000000000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF000000000000000000000000000000000084848400FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00008400008484
      8400FFFFFF00000000000000000000000000000000000000000084848400FFFF
      FF00FFFFFF00FFFFFF000000000000000000FFFFFF0000000000FFFFFF000000
      0000000000000000000000000000000000000000000000000000000000008484
      8400FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0000000000000000000000
      00000000000000000000000000000000000000000000FFFF0000FFFF00000000
      000000000000FFFF0000FFFF000000000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF000000000000000000000000000000000084848400FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000084
      0000FFFFFF00000000000000000000000000000000000000000084848400FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00000000000000000000000000000000008484
      8400000000000000000000000000000000000000000000000000000000008484
      8400FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0000000000C6C6C6000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF000000000000000000000000000000000084848400FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00000000000000000000000000000000000000000084848400FFFF
      FF00008400000084000000840000FFFFFF00FFFFFF00FFFFFF00FFFFFF000000
      0000000000000000000000000000000000000000000000000000000000008484
      8400FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000084848400FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF000000000000000000000000000000000084848400FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00000000000000000000000000000000000000000084848400FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000
      0000000000000000000000000000000000000000000000000000000000008484
      8400848484008484840084848400848484008484840000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000008484840084848400848484008484840084848400848484008484
      8400848484008484840000000000000000000000000000000000848484008484
      8400848484008484840084848400848484008484840084848400848484008484
      8400848484008484840000000000000000000000000000000000848484008484
      8400848484008484840084848400848484008484840084848400848484000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FF000000C6C6C600000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C6C6C600C6C6C600C6C6C6000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000084848400848484008484840084848400848484008484
      8400848484008484840000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FF000000FF000000FF000000C6C6C6000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000FF000000FF000000FF00C6C6C6000000
      0000000000000000000000000000000000000000000000000000848484000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000084848400000000000000000000000000000000000000
      0000848484000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FF000000FF000000FF000000FF000000FF000000C6C6
      C600000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000FF000000FF000000FF00C6C6C6000000
      000000000000000000000000000000000000000000000000000084848400FFFF
      FF00FFFFFF0084848400FFFFFF0000FFFF00FFFFFF0000FFFF00FFFFFF0000FF
      FF00FFFFFF0000FFFF0000000000000000000000000000000000000000000000
      000084848400FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF000000000000000000000000000000000000000000000000000000
      000000000000FF000000FF000000FF000000FF000000FF000000FF000000FF00
      0000C6C6C6000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000FF000000FF000000FF00000000000000
      000000000000000000000000000000000000000000000000000084848400FFFF
      FF00FFFFFF008484840000FFFF00FFFFFF0000FFFF000000840000000000FFFF
      FF0000FFFF00FFFFFF0000000000000000000000000000000000000000000000
      000084848400FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF000000000000000000000000000000000000000000000000000000
      0000FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF00
      0000FF0000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C6C6C600C6C6C600C6C6C6000000
      000000000000000000000000000000000000000000000000000084848400FFFF
      FF00FFFFFF00FFFFFF008484840000FFFF00FFFFFF0000FFFF00FFFFFF0000FF
      FF00FFFFFF000000000084848400000000000000000000000000000000000000
      000084848400FFFFFF00FFFFFF0000840000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FF000000FF000000FF000000C6C6C6000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000FF000000FF000000FF00C6C6C6000000
      000000000000000000000000000000000000000000000000000084848400FFFF
      FF00FFFFFF00FFFFFF0084848400FFFFFF0000FFFF000000840000000000FFFF
      FF0000FFFF000000000084848400000000000000000000000000000000000000
      000084848400FFFFFF00FFFFFF000084000000840000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FF000000FF000000FF000000C6C6C6000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000FF000000FF000000FF00C6C6C6000000
      000000000000000000000000000000000000000000000000000084848400FFFF
      FF0000840000FFFFFF00FFFFFF0084848400FFFFFF00000084000000000000FF
      FF00000000008484840000000000000000000000000000840000008400000084
      0000008400000084000000840000008400000084000000840000FFFFFF00FFFF
      FF00FFFFFF000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FF000000FF000000FF000000C6C6C6000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000FF000000FF000000FF00C6C6C6000000
      000000000000000000000000000000000000000000000000000084848400FFFF
      FF00FFFFFF00FFFFFF00FFFFFF008484840000FFFF000000840000000000FFFF
      FF00000000008484840000000000000000000000000000840000008400000084
      000000840000008400000084000000840000008400000084000000840000FFFF
      FF00FFFFFF000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FF000000FF000000FF000000C6C6C6000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000FF000000FF000000FF00C6C6C6000000
      000000000000000000000000000000000000000000000000000084848400FFFF
      FF000084000000840000FFFFFF00FFFFFF008484840000FFFF00FFFFFF000000
      0000848484000000000000000000000000000000000000840000008400000084
      0000008400000084000000840000008400000084000000840000FFFFFF00FFFF
      FF00FFFFFF000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FF000000FF000000FF000000C6C6C6000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000FF000000FF000000FF00C6C6C6000000
      000000000000000000000000000000000000000000000000000084848400FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0084848400FFFFFF0000FFFF000000
      0000848484000000000000000000000000000000000000000000000000000000
      000084848400FFFFFF00FFFFFF000084000000840000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FF000000FF000000FF000000C6C6C6000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000FF000000FF000000FF00C6C6C6000000
      000000000000000000000000000000000000000000000000000084848400FFFF
      FF00008400000084000000840000FFFFFF00FFFFFF0000000000000000008484
      8400000000000000000000000000000000000000000000000000000000000000
      000084848400FFFFFF00FFFFFF0000840000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FF000000FF000000FF000000C6C6C6000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000FF000000FF000000FF00C6C6C6000000
      000000000000000000000000000000000000000000000000000084848400FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000
      0000000000000000000000000000000000000000000000000000000000000000
      000084848400FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FF000000FF000000FF000000C6C6C6000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000FF000000FF000000FF00C6C6C6000000
      000000000000000000000000000000000000000000000000000084848400FFFF
      FF000084000000840000008400000084000000840000FFFFFF00FFFFFF000000
      0000000000000000000000000000000000000000000000000000000000000000
      000084848400FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0000000000C6C6
      C600000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FF000000FF000000FF000000C6C6C6000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000FF000000FF000000FF00C6C6C6000000
      000000000000000000000000000000000000000000000000000084848400FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000
      0000000000000000000000000000000000000000000000000000000000000000
      000084848400FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FF000000FF000000FF000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000FF000000FF000000FF00000000000000
      0000000000000000000000000000000000000000000000000000848484008484
      8400848484008484840084848400848484008484840084848400848484000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000848484008484840084848400848484008484840084848400000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000424D3E000000000000003E000000
      2800000040000000400000000100010000000000000200000000000000000000
      000000000000000000000000FFFFFF00FFFF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      800F000000000000801F000000000000801F000000000000800F000000000000
      80070000000000008103000000000000838100000000000087C0000000000000
      8FE10000000000009FF3000000000000FFFFF801C001FFFFFFFF8001C001F87F
      C0038001C001E00F80018001C001C00780018001C001800380018001C0018003
      80018001C001000180018001C001000080018001C001000080018001C0010001
      80018003C001800380018007C001800780018007C001C00780038007C003E00F
      C3FFC00FC007F87FFFFFF87FC00FFFFFFFFFFFFFFFFFFE00E007F801C003C000
      E007F801C003C000E007F801C003C000E007F801C003C000E007F801C003C000
      E007F801C003C000E007F801C003C001E0079001C003C003E0070001C003C007
      E0070001C003C00FE0070001C003C00FE00F9801C003C00FE01FF801C003C00F
      E03FF801C003C00FFFFFFFFFFFFFFFFFFF3FFF1FFC03FFFFFE1FFE1FC001F003
      FC0FFE1FC001F003F807FE3FC001F003F007FF1FC001F003FE1FFE1FC001F003
      FE1FFE1FC0038003FE1FFE1FC0038003FE1FFE1FC0078003FE1FFE1FC007F003
      FE1FFE1FC00FF003FE1FFE1FC00FF003FE1FFE1FC00FF007FE1FFE1FC00FF00F
      FE3FFE3FC00FF01FFFFFFFFFFFFFFFFF00000000000000000000000000000000
      000000000000}
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = cxGrid1
    PopupMenus = <
      item
        GridView = ctvMain
        HitTypes = [gvhtCell, gvhtRecord]
        Index = 0
        OnPopup = cxGridPopupMenu1PopupMenus0Popup
        PopupMenu = popMain
      end>
    Left = 424
    Top = 88
  end
  object dxBarManager1: TdxBarManager
    AllowReset = False
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = []
    CanCustomize = False
    Categories.Strings = (
      'Default')
    Categories.ItemsVisibles = (
      2)
    Categories.Visibles = (
      True)
    ImageOptions.Images = imStat
    PopupMenuLinks = <>
    Style = bmsOffice11
    UseSystemFont = True
    Left = 344
    Top = 112
    DockControlHeights = (
      0
      0
      26
      0)
    object dxBarManager1Bar1: TdxBar
      AllowClose = False
      AllowCustomizing = False
      AllowQuickCustomizing = False
      AllowReset = False
      Caption = 'Toolbar'
      CaptionButtons = <>
      DockedDockingStyle = dsTop
      DockedLeft = 0
      DockedTop = 0
      DockingStyle = dsTop
      FloatLeft = 404
      FloatTop = 341
      FloatClientWidth = 23
      FloatClientHeight = 22
      ItemLinks = <
        item
          UserDefine = [udPaintStyle]
          UserPaintStyle = psCaptionGlyph
          Visible = True
          ItemName = 'dxBarButton2'
        end
        item
          BeginGroup = True
          UserDefine = [udPaintStyle]
          UserPaintStyle = psCaptionGlyph
          Visible = True
          ItemName = 'dxBarButton1'
        end
        item
          Visible = True
          ItemName = 'mnuGotoWeb'
        end>
      NotDocking = [dsNone, dsLeft, dsRight, dsBottom]
      OldName = 'Toolbar'
      OneOnRow = True
      Row = 0
      UseOwnFont = False
      Visible = True
      WholeRow = True
    end
    object dxBarButton1: TdxBarButton
      Caption = 'Import from Clipboard'
      Category = 0
      Hint = 'Import from Clipboard'
      Visible = ivAlways
      ImageIndex = 9
      OnClick = fromClipboard1Click
    end
    object dxBarButton2: TdxBarButton
      Caption = 'Import from File'
      Category = 0
      Hint = 'Import from File'
      Visible = ivAlways
      ImageIndex = 8
      OnClick = File1Click
    end
    object mnuDelete: TdxBarButton
      Caption = 'Delete Exception'
      Category = 0
      Hint = 'Delete Exception'
      Visible = ivAlways
      ImageIndex = 10
      OnClick = mnuDeleteClick
    end
    object mnuGotoWeb: TdxBarButton
      Align = iaRight
      Caption = 'New Item'
      Category = 0
      Hint = 'Goto www.madshi.net'
      Visible = ivAlways
      ImageIndex = 11
      OnClick = mnuGotoWebClick
    end
    object dxBarButton3: TdxBarButton
      Align = iaRight
      Caption = 'New Item'
      Category = 0
      Hint = 'New Item'
      Visible = ivAlways
    end
    object mnuDocking: TdxBarButton
      Caption = 'New Item'
      Category = 0
      Hint = 'Docking'
      Visible = ivAlways
      ButtonStyle = bsChecked
      Down = True
      ImageIndex = 12
      OnClick = mnuDockingClick
    end
  end
  object popMain: TdxBarPopupMenu
    BarManager = dxBarManager1
    ItemLinks = <
      item
        Visible = True
        ItemName = 'mnuDelete'
      end>
    UseOwnFont = False
    Left = 296
    Top = 162
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 40
    Top = 194
    PixelsPerInch = 96
    object cxStyle1: TcxStyle
      AssignedValues = [svColor]
      Color = 15987699
    end
  end
  object mdUnknown: TdxMemData
    Indexes = <>
    Persistent.Data = {
      566572CDCCCCCCCCCCFC3F060000001500000001000400524944006500000001
      000700416472657373006500000001000A00417373656D626C65720065000000
      01000800436F6D6D656E740004000000030006005A65696C6500020000000500
      0C00437261736865644C696E6500}
    SortOptions = []
    OnFilterRecord = mdHardwareFilterRecord
    Left = 202
    Top = 100
    object StringField1: TStringField
      FieldName = 'RID'
    end
    object FirstLine: TStringField
      FieldName = 'FirstLine'
      Size = 100
    end
    object Content: TStringField
      FieldName = 'Content'
      Size = 100
    end
  end
  object tUnknown: TDataSource
    DataSet = mdUnknown
    Left = 202
    Top = 128
  end
end
