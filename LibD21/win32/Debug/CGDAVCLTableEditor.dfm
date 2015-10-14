object CGDAVCLTableEditorComp: TCGDAVCLTableEditorComp
  Left = 0
  Top = 0
  Width = 854
  Height = 500
  TabOrder = 0
  object LayoutControl: TdxLayoutControl
    Left = 0
    Top = 0
    Width = 854
    Height = 500
    Align = alClient
    TabOrder = 0
    LayoutLookAndFeel = dxLayoutCxLookAndFeel1
    inline CGDAVCLFieldsEditor: TPanel
      Left = 10
      Top = 10
      Width = 834
      Height = 286
      BevelOuter = bvNone
      ParentBackground = False
      TabOrder = 0
    end
    inline CGDAVCLIndexsEditor: TPanel
      Left = 10
      Top = 310
      Width = 414
      Height = 180
      BevelOuter = bvNone
      ParentBackground = False
      TabOrder = 1
    end
    inline CGDAVCLSegmentsEditor: TPanel
      Left = 430
      Top = 310
      Width = 414
      Height = 180
      BevelOuter = bvNone
      ParentBackground = False
      TabOrder = 2
    end
    object LayoutControlGroup_Root: TdxLayoutGroup
      AlignHorz = ahClient
      AlignVert = avClient
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = -1
    end
    object GroupChaves: TdxLayoutGroup
      CaptionOptions.Text = 'New Group'
      CaptionOptions.Visible = False
      Parent = LayoutControlGroup_Root
      ButtonOptions.Buttons = <>
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 2
    end
    object LayoutControlFields: TdxLayoutItem
      AlignHorz = ahClient
      AlignVert = avClient
      CaptionOptions.Visible = False
      Parent = LayoutControlGroup_Root
      Control = CGDAVCLFieldsEditor
      ControlOptions.AutoColor = True
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object LayoutControlIndexs: TdxLayoutItem
      AlignHorz = ahClient
      AlignVert = avClient
      CaptionOptions.Visible = False
      Parent = GroupChaves
      Control = CGDAVCLIndexsEditor
      ControlOptions.AutoColor = True
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object LayoutControlSegments: TdxLayoutItem
      AlignHorz = ahClient
      AlignVert = avClient
      CaptionOptions.Visible = False
      Parent = GroupChaves
      Control = CGDAVCLSegmentsEditor
      ControlOptions.AutoColor = True
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object LayoutControlSplitterItem1: TdxLayoutSplitterItem
      CaptionOptions.Text = 'Splitter'
      Parent = LayoutControlGroup_Root
      SizeOptions.AssignedValues = [sovSizableHorz, sovSizableVert]
      SizeOptions.SizableHorz = False
      SizeOptions.SizableVert = False
      Index = 1
    end
  end
  object dxLayoutLookAndFeelList1: TdxLayoutLookAndFeelList
    Left = 520
    Top = 208
    object dxLayoutCxLookAndFeel1: TdxLayoutCxLookAndFeel
    end
  end
end
