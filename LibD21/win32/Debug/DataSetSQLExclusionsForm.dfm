object ExclusionsForm: TExclusionsForm
  Left = 0
  Top = 0
  Caption = 'Exclus'#245'es'
  ClientHeight = 300
  ClientWidth = 562
  Color = clBtnFace
  Constraints.MinHeight = 328
  Constraints.MinWidth = 570
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 13
  object pnlMain: TcxOfficeGizmo
    Left = 0
    Top = 0
    Width = 562
    Height = 300
    Align = alClient
    Caption = 'pnlMain'
    Kind = gkHGradient
    TabOrder = 0
    object CGGridPanel: TCGGridPanel
      AlignWithMargins = True
      Left = 4
      Top = 29
      Width = 554
      Height = 235
      Margins.Top = 0
      Align = alClient
      BevelOuter = bvNone
      Caption = 'CGGridPanel'
      ColumnCollection = <
        item
          Value = 50.000000000000000000
        end
        item
          SizeStyle = ssAbsolute
          Value = 30.000000000000000000
        end
        item
          Value = 50.000000000000000000
        end>
      ControlCollection = <
        item
          Column = 0
          Control = Grid
          Row = 0
        end
        item
          Column = 1
          Control = pnlMiddle
          Row = 0
        end
        item
          Column = 2
          Control = GridExclude
          Row = 0
        end>
      RowCollection = <
        item
          Value = 100.000000000000000000
        end
        item
          SizeStyle = ssAuto
        end>
      TabOrder = 1
      object Grid: TcxGrid
        Left = 0
        Top = 0
        Width = 262
        Height = 235
        Align = alClient
        TabOrder = 0
        object GridView: TcxGridDBTableView
          OnKeyDown = GridViewKeyDown
          NavigatorButtons.ConfirmDelete = False
          OnCellDblClick = GridViewCellDblClick
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          OptionsBehavior.IncSearch = True
          OptionsData.Deleting = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsSelection.MultiSelect = True
          OptionsView.GroupByBox = False
        end
        object GridLevel: TcxGridLevel
          GridView = GridView
        end
      end
      object pnlMiddle: TcxOfficeGizmo
        Left = 262
        Top = 0
        Width = 30
        Height = 235
        Align = alClient
        Borders = [bTop, bBottom]
        Caption = 'pnlMiddle'
        TabOrder = 1
        object btRight: TCGBitBtn
          Left = 3
          Top = 62
          Width = 24
          Height = 24
          Action = ActRight
          TabOrder = 0
        end
        object btLeft: TCGBitBtn
          Left = 3
          Top = 88
          Width = 24
          Height = 24
          Action = ActLeft
          TabOrder = 1
        end
        object btAllRight: TCGBitBtn
          Left = 3
          Top = 114
          Width = 24
          Height = 24
          Action = ActAllRight
          TabOrder = 2
        end
        object btAllLeft: TCGBitBtn
          Left = 3
          Top = 140
          Width = 24
          Height = 24
          Action = ActAllLeft
          TabOrder = 3
        end
      end
      object GridExclude: TcxGrid
        Left = 292
        Top = 0
        Width = 262
        Height = 235
        Align = alClient
        TabOrder = 2
        object GridExcludeView: TcxGridTableView
          NavigatorButtons.ConfirmDelete = False
          OnCellDblClick = GridExcludeViewCellDblClick
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          OptionsData.Deleting = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsSelection.MultiSelect = True
          OptionsView.GroupByBox = False
        end
        object GridExcludeLevel: TcxGridLevel
          GridView = GridExcludeView
        end
      end
    end
    object pnlCaption: TcxOfficeGizmo
      AlignWithMargins = True
      Left = 4
      Top = 4
      Width = 554
      Height = 22
      Align = alTop
      Caption = 'Tabela'
      Kind = gkMiniHeader
      ShowBorder = False
      ShowCaption = True
      TabOrder = 0
    end
    object pnlButtons: TcxOfficeGizmo
      Left = 1
      Top = 267
      Width = 560
      Height = 32
      Align = alBottom
      Caption = 'Bot'#245'es'
      ShowBorder = False
      TabOrder = 2
      Transparent = True
      DesignSize = (
        560
        32)
      object btOk: TCGBitBtn
        Left = 398
        Top = 2
        Width = 75
        Height = 25
        Action = ActOk
        Anchors = [akTop, akRight]
        TabOrder = 0
        ResourceName = 'CGOK18'
        GlyphTemplate = bgOK18
      end
      object btCancel: TCGBitBtn
        Left = 479
        Top = 2
        Width = 75
        Height = 25
        Action = ActCancel
        Anchors = [akTop, akRight]
        TabOrder = 1
        ResourceName = 'CGCANCEL18'
        GlyphTemplate = bgCancel18
      end
    end
  end
  object GridDS: TDataSource
    Left = 28
    Top = 32
  end
  object ActionList: TActionList
    Images = CGImageListDll
    Left = 268
    Top = 32
    object ActOk: TAction
      Caption = '&Ok'
      OnExecute = ActOkExecute
    end
    object ActCancel: TAction
      Caption = '&Cancelar'
      OnExecute = ActCancelExecute
    end
    object ActRight: TAction
      ImageIndex = 1
      OnExecute = ActRightExecute
    end
    object ActLeft: TAction
      ImageIndex = 0
      OnExecute = ActLeftExecute
    end
    object ActAllRight: TAction
      ImageIndex = 3
      OnExecute = ActAllRightExecute
    end
    object ActAllLeft: TAction
      ImageIndex = 2
      OnExecute = ActAllLeftExecute
    end
  end
  object CGImageListDll: TCGImageListDll
    Left = 268
    Top = 60
    Bitmap = {}
    Resources = {
      04000000000E4F4E45544F4C4546543136583136FFFFFF1F000F4F4E45544F52
      494748543136583136FFFFFF1F000E414C4C544F4C4546543136583136FFFFFF
      1F000F414C4C544F52494748543136583136FFFFFF1F}
  end
end
