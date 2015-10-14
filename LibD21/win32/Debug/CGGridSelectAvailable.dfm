object CGGridSelectAvailable: TCGGridSelectAvailable
  Left = 0
  Top = 0
  Width = 345
  Height = 242
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  ParentFont = False
  TabOrder = 0
  object CGGridPanel: TCGGridPanel
    Left = 0
    Top = 0
    Width = 345
    Height = 242
    Align = alClient
    ColumnCollection = <
      item
        Value = 50.000000000000000000
      end
      item
        SizeStyle = ssAbsolute
        Value = 33.000000000000000000
      end
      item
        Value = 50.000000000000000000
      end>
    ControlCollection = <
      item
        Column = 0
        Control = pnlAvailable
        Row = 0
      end
      item
        Column = 1
        Control = pnlCommands
        Row = 0
      end
      item
        Column = 2
        Control = pnlSelected
        Row = 0
      end>
    RowCollection = <
      item
        Value = 100.000000000000000000
      end>
    TabOrder = 0
    object pnlAvailable: TCGTransPanel
      Left = 1
      Top = 1
      Width = 155
      Height = 240
      Align = alClient
      BevelOuter = bvNone
      TabOrder = 0
      object lblAvailable: TcxOfficeGizmo
        Left = 0
        Top = 0
        Width = 155
        Height = 19
        Align = alTop
        Caption = 'Poss'#237'veis'
        Kind = gkMiniHeader
        ShowBorder = False
        ShowCaption = True
        TabOrder = 0
      end
      object GridAvailable: TcxGrid
        Left = 0
        Top = 19
        Width = 155
        Height = 221
        Align = alClient
        BevelInner = bvNone
        TabOrder = 1
        object GridViewAvailable: TcxGridTableView
          NavigatorButtons.ConfirmDelete = False
          OnCellDblClick = GridViewAvailableCellDblClick
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          OptionsBehavior.IncSearch = True
          OptionsData.Deleting = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsSelection.CellSelect = False
          OptionsSelection.MultiSelect = True
          OptionsView.GroupByBox = False
        end
        object LevelAvailable: TcxGridLevel
          GridView = GridViewAvailable
        end
      end
    end
    object pnlCommands: TcxOfficeGizmo
      Left = 156
      Top = 1
      Width = 33
      Height = 240
      Align = alClient
      Borders = []
      TabOrder = 1
      object btMoveToRight: TCGBitBtn
        Left = 4
        Top = 57
        Width = 25
        Height = 25
        Hint = 'Mover para a Direita'
        TabOrder = 0
        OnClick = btMoveToRightClick
        ResourceName = 'ONETORIGHT16X16'
      end
      object btMoveAllToRight: TCGBitBtn
        Left = 4
        Top = 24
        Width = 25
        Height = 25
        Hint = 'Mover Tudo para a Direita'
        TabOrder = 1
        OnClick = btMoveAllToRightClick
        ResourceName = 'ALLTORIGHT16X16'
      end
      object btMoveToLeft: TCGBitBtn
        Left = 4
        Top = 88
        Width = 25
        Height = 25
        Hint = 'Mover para aEsquerda'
        TabOrder = 2
        OnClick = btMoveToLeftClick
        ResourceName = 'ONETOLEFT16X16'
      end
      object btMoveAllToLeft: TCGBitBtn
        Left = 4
        Top = 120
        Width = 25
        Height = 25
        Hint = 'Mover Tudo para a Direita'
        TabOrder = 3
        OnClick = btMoveAllToLeftClick
        ResourceName = 'ALLTOLEFT16X16'
      end
    end
    object pnlSelected: TCGTransPanel
      Left = 189
      Top = 1
      Width = 155
      Height = 240
      Align = alClient
      BevelOuter = bvNone
      TabOrder = 2
      object lblSelected: TcxOfficeGizmo
        Left = 0
        Top = 0
        Width = 155
        Height = 19
        Align = alTop
        Caption = 'Seleccionados'
        Kind = gkMiniHeader
        ShowBorder = False
        ShowCaption = True
        TabOrder = 0
      end
      object GridSelected: TcxGrid
        Left = 0
        Top = 19
        Width = 155
        Height = 221
        Align = alClient
        BevelInner = bvNone
        TabOrder = 1
        object GridViewSelected: TcxGridTableView
          NavigatorButtons.ConfirmDelete = False
          OnCellDblClick = GridViewSelectedCellDblClick
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          OptionsBehavior.IncSearch = True
          OptionsData.Deleting = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsSelection.CellSelect = False
          OptionsSelection.MultiSelect = True
          OptionsView.GroupByBox = False
        end
        object LevelSelected: TcxGridLevel
          GridView = GridViewSelected
        end
      end
    end
  end
end
