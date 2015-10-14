inherited cxGridWizardTableViewOptionsBehaviorPageFrame: TcxGridWizardTableViewOptionsBehaviorPageFrame
  inherited lcMain: TdxLayoutControl
    object pnPreviewGrid: TPanel [0]
      Left = 10
      Top = 10
      Width = 185
      Height = 41
      BevelOuter = bvNone
      Caption = 'pnPreviewGrid'
      TabOrder = 0
    end
    object lbFocusingOptions: TcxLabel [1]
      Left = 361
      Top = 10
      Caption = 'Focusing options'
      Style.HotTrack = False
      Style.TransparentBorder = True
      Transparent = True
    end
    object chbFocusCellOnCycle: TcxCheckBox [2]
      Left = 377
      Top = 33
      Caption = 'Focus cell on cycle'
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 2
      Transparent = True
      Width = 253
    end
    object chbFocusCellOnTab: TcxCheckBox [3]
      Left = 377
      Top = 56
      Caption = 'Focus cell on Tab'
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 3
      Transparent = True
      Width = 253
    end
    object chbGoToNextCellOnEnter: TcxCheckBox [4]
      Left = 377
      Top = 79
      Caption = 'Go to next cell on Enter'
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 4
      Transparent = True
      Width = 253
    end
    object lbSelectionOptions: TcxLabel [5]
      Left = 361
      Top = 102
      Caption = 'Selection options'
      Style.HotTrack = False
      Style.TransparentBorder = True
      Transparent = True
    end
    object chbCellSelect: TcxCheckBox [6]
      Left = 377
      Top = 148
      Caption = 'Cell select'
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 7
      Transparent = True
      Width = 253
    end
    object chbCellMultiSelect: TcxCheckBox [7]
      Left = 377
      Top = 125
      Caption = 'Cell multiselect'
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 6
      Transparent = True
      Width = 253
    end
    object chbRecordMultiSelect: TcxCheckBox [8]
      Left = 377
      Top = 171
      Caption = 'Record multiselect'
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 8
      Transparent = True
      Width = 253
    end
    object chbIncSearch: TcxCheckBox [9]
      Left = 377
      Top = 217
      Caption = 'Incremental Search'
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 10
      Transparent = True
      Width = 114
    end
    object chbHideSelection: TcxCheckBox [10]
      Left = 377
      Top = 194
      Caption = 'Hide selection'
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 9
      Transparent = True
      Width = 253
    end
    inherited lcMainGroup_Root: TdxLayoutGroup
      LayoutDirection = ldHorizontal
      Index = -1
    end
    object lciPreviewGrid: TdxLayoutItem
      AlignHorz = ahClient
      AlignVert = avClient
      CaptionOptions.Text = 'Panel1'
      CaptionOptions.Visible = False
      Parent = lcMainGroup_Root
      Control = pnPreviewGrid
      ControlOptions.AutoColor = True
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object lciSelectionSizingPageGroup1: TdxLayoutGroup
      CaptionOptions.Text = 'Hidden Group'
      Parent = lcMainGroup_Root
      SizeOptions.Width = 269
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 1
    end
    object lciFocusingOptions: TdxLayoutItem
      CaptionOptions.Text = 'cxLabel1'
      CaptionOptions.Visible = False
      Parent = lcSelectionPageGroup3
      Control = lbFocusingOptions
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object lciFocusCellOnCycle: TdxLayoutItem
      AlignHorz = ahLeft
      CaptionOptions.Text = 'cxCheckBox1'
      CaptionOptions.Visible = False
      Parent = lcSelectionPageGroup1
      Control = chbFocusCellOnCycle
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object lciFocusCellOnTab: TdxLayoutItem
      AlignHorz = ahLeft
      CaptionOptions.Text = 'cxCheckBox2'
      CaptionOptions.Visible = False
      Parent = lcSelectionPageGroup1
      Control = chbFocusCellOnTab
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object lciGoToNextCellOnEnter: TdxLayoutItem
      AlignHorz = ahLeft
      CaptionOptions.Text = 'cxCheckBox3'
      CaptionOptions.Visible = False
      Parent = lcSelectionPageGroup1
      Control = chbGoToNextCellOnEnter
      ControlOptions.ShowBorder = False
      Index = 2
    end
    object lciSelectionOptions: TdxLayoutItem
      CaptionOptions.Text = 'cxLabel1'
      CaptionOptions.Visible = False
      Parent = lcSelectionPageGroup5
      Control = lbSelectionOptions
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object lciCellSelect: TdxLayoutItem
      AlignHorz = ahLeft
      CaptionOptions.Text = 'cxCheckBox1'
      CaptionOptions.Visible = False
      Parent = lcSelectionPageGroup2
      Control = chbCellSelect
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object lciCellMultiSelect: TdxLayoutItem
      AlignHorz = ahLeft
      CaptionOptions.Text = 'cxCheckBox2'
      CaptionOptions.Visible = False
      Parent = lcSelectionPageGroup2
      Control = chbCellMultiSelect
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object lciRecordMultiSelect: TdxLayoutItem
      AlignHorz = ahLeft
      CaptionOptions.Text = 'cxCheckBox3'
      CaptionOptions.Visible = False
      Parent = lcSelectionPageGroup2
      Control = chbRecordMultiSelect
      ControlOptions.ShowBorder = False
      Index = 2
    end
    object lcSelectionPageGroup1: TdxLayoutGroup
      CaptionOptions.Text = 'New Group'
      Offsets.Left = 16
      Parent = lciSelectionSizingPageGroup1
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 1
    end
    object lcSelectionPageGroup2: TdxLayoutGroup
      CaptionOptions.Text = 'New Group'
      Offsets.Left = 16
      Parent = lciSelectionSizingPageGroup1
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 3
    end
    object lcSelectionPageGroup3: TdxLayoutGroup
      CaptionOptions.Text = 'New Group'
      Parent = lciSelectionSizingPageGroup1
      ButtonOptions.Buttons = <>
      Hidden = True
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 0
    end
    object lcSelectionPageGroup4: TdxLayoutGroup
      AlignHorz = ahClient
      CaptionOptions.Text = 'New Group'
      Parent = lcSelectionPageGroup3
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 1
    end
    object lcSelectionPageSeparatorItem1: TdxLayoutSeparatorItem
      AlignVert = avCenter
      CaptionOptions.Text = 'Separator'
      Parent = lcSelectionPageGroup4
      SizeOptions.AssignedValues = [sovSizableHorz, sovSizableVert]
      SizeOptions.SizableHorz = False
      SizeOptions.SizableVert = False
      Index = 0
    end
    object lcSelectionPageGroup5: TdxLayoutGroup
      CaptionOptions.Text = 'New Group'
      Parent = lciSelectionSizingPageGroup1
      ButtonOptions.Buttons = <>
      Hidden = True
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 2
    end
    object lcSelectionPageGroup6: TdxLayoutGroup
      AlignHorz = ahClient
      CaptionOptions.Text = 'New Group'
      Parent = lcSelectionPageGroup5
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 1
    end
    object lcSelectionPageSeparatorItem2: TdxLayoutSeparatorItem
      AlignVert = avCenter
      CaptionOptions.Text = 'Separator'
      Parent = lcSelectionPageGroup6
      SizeOptions.AssignedValues = [sovSizableHorz, sovSizableVert]
      SizeOptions.SizableHorz = False
      SizeOptions.SizableVert = False
      Index = 0
    end
    object lcMainItem1: TdxLayoutItem
      CaptionOptions.Visible = False
      Parent = lcSelectionPageGroup2
      Control = chbIncSearch
      ControlOptions.ShowBorder = False
      Index = 4
    end
    object lcMainItem2: TdxLayoutItem
      CaptionOptions.Text = 'chbHideSelection'
      CaptionOptions.Visible = False
      Parent = lcSelectionPageGroup2
      Control = chbHideSelection
      ControlOptions.ShowBorder = False
      Index = 3
    end
  end
end
