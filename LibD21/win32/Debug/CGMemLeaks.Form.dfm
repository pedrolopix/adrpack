object CGMemLeaksForm: TCGMemLeaksForm
  Left = 0
  Top = 0
  Caption = 'CGMemLeaks'
  ClientHeight = 488
  ClientWidth = 789
  Color = clBtnFace
  Constraints.MinHeight = 400
  Constraints.MinWidth = 805
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 13
  object dxStatusBar: TdxStatusBar
    Left = 0
    Top = 468
    Width = 789
    Height = 20
    Panels = <
      item
        PanelStyleClassName = 'TdxStatusBarTextPanelStyle'
      end>
    PaintStyle = stpsUseLookAndFeel
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
  end
  object pnlCommands: TcxOfficeGizmo
    Left = 0
    Top = 355
    Width = 789
    Height = 113
    Align = alBottom
    TabOrder = 1
    DesignSize = (
      789
      113)
    object grpOptions: TcxGroupBox
      Left = 8
      Top = 4
      Caption = ' Op'#231#245'es '
      TabOrder = 0
      Transparent = True
      Height = 49
      Width = 513
      object chkMemLeaksActive: TcxCheckBox
        Left = 8
        Top = 18
        Action = actActivate
        TabOrder = 0
        Transparent = True
        Width = 57
      end
      object chkMemLeaksStackInfo: TcxCheckBox
        Left = 64
        Top = 18
        Action = actDetailedStackInfo
        TabOrder = 1
        Transparent = True
        Width = 106
      end
      object chkMemLeaksIncludeExe: TcxCheckBox
        Left = 168
        Top = 18
        Action = actIncludeExe
        TabOrder = 2
        Transparent = True
        Width = 81
      end
      object chkMemLeaksMainThreadOnly: TcxCheckBox
        Left = 248
        Top = 18
        Action = actMainThreadOnly
        TabOrder = 3
        Transparent = True
        Width = 125
      end
      object chkMemLeaksIndirectInstances: TcxCheckBox
        Left = 376
        Top = 18
        Action = actIndirectInstances
        TabOrder = 4
        Transparent = True
        Width = 126
      end
    end
    object grpCheck: TcxGroupBox
      Left = 527
      Top = 4
      Anchors = [akTop, akRight]
      Caption = ' Inst'#226'ncias Verificadas '
      TabOrder = 1
      Height = 49
      Width = 257
      object edTotalCreateCount: TCGEditBox
        Left = 56
        Top = 18
        Width = 65
        Height = 21
        Alignment = taCenter
        TabOrder = 0
        Caption = 'Creates:'
        ColorFocus = clWindow
        SubControlClassName = 'TCGSubControlStatic'
        EditProperties.LabelStyle = cxlsNormal
        EditProperties.Alignment = taCenter
        EditProperties.Style.BorderStyle = ebsSingle
        EditProperties.Style.Color = clWindow
        EditProperties.Style.HotTrack = False
        EditProperties.Buttons = <>
        EditProperties.Angle = 0
        EditProperties.Depth = 0
        EditProperties.LabelEffect = cxleNormal
        EditProperties.Orientation = cxoRightBottom
        EditProperties.PenWidth = 1
        EditProperties.ShadowedColor = clGrayText
        Value = ''
      end
      object edTotalDestroyCount: TCGEditBox
        Left = 180
        Top = 18
        Width = 65
        Height = 21
        Alignment = taCenter
        TabOrder = 2
        Caption = 'Destroys:'
        ColorFocus = clWindow
        SubControlClassName = 'TCGSubControlStatic'
        EditProperties.LabelStyle = cxlsNormal
        EditProperties.Alignment = taCenter
        EditProperties.Style.BorderStyle = ebsSingle
        EditProperties.Style.Color = clWindow
        EditProperties.Style.HotTrack = False
        EditProperties.Buttons = <>
        EditProperties.Angle = 0
        EditProperties.Depth = 0
        EditProperties.LabelEffect = cxleNormal
        EditProperties.Orientation = cxoRightBottom
        EditProperties.PenWidth = 1
        EditProperties.ShadowedColor = clGrayText
        Value = ''
      end
    end
    object grpMonitoring: TcxGroupBox
      Left = 8
      Top = 56
      Anchors = [akLeft, akTop, akRight]
      Caption = ' Monitoriza'#231#227'o '
      TabOrder = 2
      Transparent = True
      Height = 49
      Width = 776
      object btRefresh: TCGBitBtn
        Left = 680
        Top = 16
        Width = 83
        Height = 25
        Action = actRefresh
        TabOrder = 0
        ResourceName = 'CGREFRESH16X16'
      end
      object edInstanceCount: TCGEditBox
        Left = 72
        Top = 18
        Width = 65
        Height = 21
        Alignment = taCenter
        TabOrder = 1
        Caption = 'Inst'#226'ncias:'
        ColorFocus = clWindow
        SubControlClassName = 'TCGSubControlStatic'
        EditProperties.LabelStyle = cxlsNormal
        EditProperties.Alignment = taCenter
        EditProperties.Style.BorderStyle = ebsSingle
        EditProperties.Style.Color = clWindow
        EditProperties.Style.HotTrack = False
        EditProperties.Buttons = <>
        EditProperties.Angle = 0
        EditProperties.Depth = 0
        EditProperties.LabelEffect = cxleNormal
        EditProperties.Orientation = cxoRightBottom
        EditProperties.PenWidth = 1
        EditProperties.ShadowedColor = clGrayText
        Value = ''
      end
      object edQueuePriority: TCGEditBox
        Left = 256
        Top = 18
        Width = 129
        Height = 21
        Color = clBtnFace
        TabOrder = 3
        Caption = 'Prioridade da Queue:'
        ColorFocus = clWindow
        SubControlClassName = 'TCGSubControlTrackBar'
        EditProperties.Max = 4
        EditProperties.OnChange = edQueuePriorityEditPropertiesChange
        Value = 0
        Text = '0'
        object lblCurrentPriority: TcxLabel
          Left = 74
          Top = 0
          Align = alRight
          Caption = 'CurPriority'
          Transparent = True
        end
      end
      object edQueueSleep: TCGEditBox
        Left = 429
        Top = 18
        Width = 44
        Height = 21
        TabOrder = 5
        Caption = 'Sleep:'
        ColorFocus = clWindow
        SubControlClassName = 'TCGSubControlSpin'
        EditProperties.OnChange = edQueueSleepEditPropertiesChange
        EditProperties.Style.HotTrack = False
        EditProperties.Buttons = <
          item
          end
          item
          end>
        EditProperties.Circular = True
        EditProperties.Increment = 1.000000000000000000
        EditProperties.LargeIncrement = 10.000000000000000000
        EditProperties.ValueType = vtInt
        EditProperties.MaxValue = 100.000000000000000000
        Value = 0
        Text = '0'
      end
      object chkMemLeaksAllInstances: TcxCheckBox
        Left = 480
        Top = 18
        Action = actAllInstances
        TabOrder = 7
        Transparent = True
        Width = 126
      end
    end
  end
  object cxGridInstanceList: TcxGrid
    Left = 0
    Top = 0
    Width = 789
    Height = 193
    Align = alClient
    TabOrder = 2
    object cxGridInstanceListTableView: TcxGridTableView
      NavigatorButtons.ConfirmDelete = False
      OnCellDblClick = cxGridInstanceListTableViewCellDblClick
      OnFocusedRecordChanged = cxGridInstanceListTableViewFocusedRecordChanged
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Kind = skCount
        end>
      DataController.Summary.SummaryGroups = <>
      OptionsData.Deleting = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsView.Footer = True
    end
    object cxGridInstanceListLevel: TcxGridLevel
      GridView = cxGridInstanceListTableView
    end
  end
  object cxGridStackInfo: TcxGrid
    Left = 0
    Top = 201
    Width = 789
    Height = 154
    Align = alBottom
    TabOrder = 3
    object cxGridStackInfoTableView: TcxGridTableView
      NavigatorButtons.ConfirmDelete = False
      OnCellDblClick = cxGridStackInfoTableViewCellDblClick
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsData.Deleting = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsView.GroupByBox = False
    end
    object cxGridStackInfoLevel: TcxGridLevel
      GridView = cxGridStackInfoTableView
    end
  end
  object cxSplitterStackInfo: TcxSplitter
    Left = 0
    Top = 193
    Width = 789
    Height = 8
    AlignSplitter = salBottom
    Control = cxGridStackInfo
  end
  object Timer: TTimer
    OnTimer = TimerTimer
    Left = 424
    Top = 200
  end
  object ActionList: TActionList
    Left = 280
    Top = 232
    object actActivate: TAction
      AutoCheck = True
      Caption = 'Activo'
      OnExecute = actActivateExecute
    end
    object actDetailedStackInfo: TAction
      AutoCheck = True
      Caption = 'Stack Detalhado'
      OnExecute = actDetailedStackInfoExecute
    end
    object actIncludeExe: TAction
      AutoCheck = True
      Caption = 'Incluir Exe'
      OnExecute = actIncludeExeExecute
      OnUpdate = actCanChangeUpdate
    end
    object actMainThreadOnly: TAction
      AutoCheck = True
      Caption = 'Apenas Main Thread'
      OnExecute = actMainThreadOnlyExecute
      OnUpdate = actCanChangeUpdate
    end
    object actIndirectInstances: TAction
      AutoCheck = True
      Caption = 'Inst'#226'ncias Indirectas'
      OnExecute = actIndirectInstancesExecute
      OnUpdate = actCanChangeUpdate
    end
    object actRefresh: TAction
      Caption = 'Actualizar'
      OnExecute = actRefreshExecute
    end
    object actAllInstances: TAction
      Caption = 'Todas as Inst'#226'ncias'
      OnExecute = actAllInstancesExecute
      OnUpdate = actCanChangeUpdate
    end
  end
end
