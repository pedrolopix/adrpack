object MappingForm: TMappingForm
  Left = 0
  Top = 0
  Caption = 'Rela'#231#245'es'
  ClientHeight = 422
  ClientWidth = 562
  Color = clBtnFace
  Constraints.MinHeight = 330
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
  object CGGridPanel: TCGGridPanel
    Left = 0
    Top = 0
    Width = 562
    Height = 213
    Align = alTop
    Caption = 'CGGridPanel'
    ColumnCollection = <
      item
        Value = 50.000000000000000000
      end
      item
        SizeStyle = ssAbsolute
        Value = 25.000000000000000000
      end
      item
        Value = 50.000000000000000000
      end>
    ControlCollection = <
      item
        Column = 0
        Control = pnlSource
        Row = 0
      end
      item
        Column = 1
        Control = pnlMiddleTop
        Row = 0
      end
      item
        Column = 2
        Control = pnlTarget
        Row = 0
      end
      item
        Column = 1
        Control = pnlMiddle
        Row = 1
      end
      item
        Column = 0
        Control = pnlGridSource
        Row = 1
      end
      item
        Column = 2
        Control = pnlGridTarget
        Row = 1
      end>
    RowCollection = <
      item
        SizeStyle = ssAbsolute
        Value = 20.000000000000000000
      end
      item
        Value = 100.000000000000000000
      end>
    TabOrder = 0
    object pnlSource: TcxOfficeGizmo
      Left = 1
      Top = 1
      Width = 267
      Height = 20
      Align = alClient
      Borders = [bLeft, bTop, bRight]
      Caption = 'Origem'
      Kind = gkMiniHeader
      ShowCaption = True
      TabOrder = 0
    end
    object pnlMiddleTop: TcxOfficeGizmo
      Left = 268
      Top = 1
      Width = 25
      Height = 20
      Align = alClient
      Caption = 'pnlMiddleTop'
      ShowBorder = False
      TabOrder = 1
    end
    object pnlTarget: TcxOfficeGizmo
      Left = 293
      Top = 1
      Width = 268
      Height = 20
      Align = alClient
      Borders = [bLeft, bTop, bRight]
      Caption = 'Destino'
      Kind = gkMiniHeader
      ShowCaption = True
      TabOrder = 2
    end
    object pnlMiddle: TcxOfficeGizmo
      Left = 268
      Top = 21
      Width = 25
      Height = 191
      Align = alClient
      Caption = 'pnlMiddle'
      ShowBorder = False
      TabOrder = 4
      object btAdd: TCGBitBtn
        Left = 2
        Top = 22
        Width = 20
        Height = 20
        TabOrder = 0
        Visible = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        OnClick = btAddClick
        ResourceName = 'ADICIONAR16X16'
      end
    end
    object pnlGridSource: TcxOfficeGizmo
      Left = 1
      Top = 21
      Width = 267
      Height = 191
      Align = alClient
      Caption = 'pnlGridSource'
      ShowBorder = False
      TabOrder = 3
      object GridSource: TcxGrid
        Left = 0
        Top = 0
        Width = 267
        Height = 191
        Align = alClient
        TabOrder = 0
        object GridSourceView: TcxGridTableView
          Navigator.Buttons.CustomButtons = <>
          OnCustomDrawCell = GridSourceViewCustomDrawCell
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          OptionsData.Deleting = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsSelection.CellSelect = False
          OptionsSelection.InvertSelect = False
          OptionsView.GroupByBox = False
        end
        object GridSourceLevel: TcxGridLevel
          GridView = GridSourceView
        end
      end
    end
    object pnlGridTarget: TcxOfficeGizmo
      Left = 293
      Top = 21
      Width = 268
      Height = 191
      Align = alClient
      Caption = 'pnlMiddle'
      ShowBorder = False
      TabOrder = 5
      object GridTarget: TcxGrid
        Left = 0
        Top = 0
        Width = 268
        Height = 191
        Align = alClient
        TabOrder = 0
        object GridTargetView: TcxGridTableView
          OnDragDrop = GridTargetViewDragDrop
          OnDragOver = GridTargetViewDragOver
          Navigator.Buttons.CustomButtons = <>
          FilterBox.Visible = fvNever
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          OptionsBehavior.DragFocusing = dfDragOver
          OptionsCustomize.ColumnFiltering = False
          OptionsData.Deleting = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsSelection.CellSelect = False
          OptionsSelection.InvertSelect = False
          OptionsView.GroupByBox = False
        end
        object GridTargetLevel: TcxGridLevel
          GridView = GridTargetView
        end
      end
    end
  end
  object pnlRelations: TcxOfficeGizmo
    Left = 0
    Top = 221
    Width = 562
    Height = 164
    Align = alClient
    Caption = 'pnlRelations'
    ShowBorder = False
    TabOrder = 2
    object GridRelations: TcxGrid
      Left = 0
      Top = 0
      Width = 562
      Height = 164
      Align = alClient
      TabOrder = 0
      object GridRelationsView: TcxGridTableView
        PopupMenu = PopupMenu
        Navigator.Buttons.CustomButtons = <>
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsView.GroupByBox = False
        object GridRelationsColumnSource: TcxGridColumn
          Caption = 'Origem'
          Width = 100
        end
        object GridRelationsColumnTarget: TcxGridColumn
          Caption = 'Destino'
          Width = 100
        end
        object GridRelationsColumnFixed: TcxGridColumn
          Caption = 'Valor Fixo'
          DataBinding.ValueType = 'Boolean'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Options.Editing = False
        end
      end
      object GridRelationsLevel: TcxGridLevel
        GridView = GridRelationsView
      end
    end
  end
  object cxSplitter: TcxSplitter
    Left = 0
    Top = 213
    Width = 562
    Height = 8
    HotZoneClassName = 'TcxMediaPlayer9Style'
    AlignSplitter = salTop
    ResizeUpdate = True
    Control = CGGridPanel
  end
  object pnlButtons: TcxOfficeGizmo
    Left = 0
    Top = 385
    Width = 562
    Height = 37
    Align = alBottom
    Borders = [bLeft, bRight, bBottom]
    Caption = 'pnlButtons'
    TabOrder = 3
    object btOk: TCGBitBtn
      Left = 401
      Top = 5
      Width = 75
      Height = 25
      Caption = '&OK'
      ModalResult = 1
      TabOrder = 0
      OnClick = btOkClick
      ResourceName = 'CGOK18'
      GlyphTemplate = bgOK18
    end
    object btCancel: TCGBitBtn
      Left = 481
      Top = 5
      Width = 75
      Height = 25
      Cancel = True
      Caption = '&Cancelar'
      Kind = bkCancel
      ModalResult = 2
      TabOrder = 1
      ResourceName = 'CGCANCEL18'
      GlyphTemplate = bgCancel18
    end
  end
  object PopupMenu: TPopupMenu
    Left = 8
    Top = 252
    object pmRemove: TMenuItem
      Caption = '&Remover'
      OnClick = pmRemoveClick
    end
  end
end
