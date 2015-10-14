inherited cxGridWizardLayoutViewOptionsBehaviorPageFrame: TcxGridWizardLayoutViewOptionsBehaviorPageFrame
  inherited lcMain: TdxLayoutControl
    CustomizeFormTabbedView = True
    object pnPreviewGrid: TPanel [0]
      Left = 10
      Top = 10
      Width = 418
      Height = 415
      BevelOuter = bvNone
      Caption = 'pnPreviewGrid'
      TabOrder = 0
    end
    object chbCellSelect: TcxCheckBox [1]
      Left = 377
      Top = 217
      Caption = 'Cell select'
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 10
      Transparent = True
      Width = 250
    end
    object chbMultiSelect: TcxCheckBox [2]
      Left = 377
      Top = 240
      Caption = 'Record multiselect'
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 11
      Transparent = True
      Width = 250
    end
    object chbItemHotTrack: TcxCheckBox [3]
      Left = 377
      Top = 355
      Caption = 'Item hot track'
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 16
      Transparent = True
      Width = 250
    end
    object chbFocusCellOnTab: TcxCheckBox [4]
      Left = 377
      Top = 125
      Caption = 'Focus cell on tab'
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 6
      Transparent = True
      Width = 250
    end
    object chbFocusFirstCellOnNewRecord: TcxCheckBox [5]
      Left = 377
      Top = 148
      Caption = 'Focus first cell on new record'
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 7
      Transparent = True
      Width = 250
    end
    object chbGoToNextCellOnEnter: TcxCheckBox [6]
      Left = 377
      Top = 171
      Caption = 'Go to next cell on Enter'
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 8
      Transparent = True
      Width = 250
    end
    object chbRecordExpanding: TcxCheckBox [7]
      Left = 377
      Top = 33
      Caption = 'Record expanding'
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 2
      Transparent = True
      Width = 250
    end
    object chbGroupExpanding: TcxCheckBox [8]
      Left = 377
      Top = 56
      Caption = 'Group expanding'
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 3
      Transparent = True
      Width = 250
    end
    object chbExpandRecordOnDblClick: TcxCheckBox [9]
      Left = 377
      Top = 79
      Caption = 'Expand record on double click'
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 4
      Transparent = True
      Width = 250
    end
    object lbExpandingOptions: TcxLabel [10]
      Left = 361
      Top = 10
      Caption = 'Expanding options'
      Style.HotTrack = False
      Transparent = True
    end
    object lbFocusingOptions: TcxLabel [11]
      Left = 361
      Top = 102
      Caption = 'Focusing options'
      Style.HotTrack = False
      Transparent = True
    end
    object lbSelectionOptions: TcxLabel [12]
      Left = 361
      Top = 194
      Caption = 'Selection options'
      Style.HotTrack = False
      Transparent = True
    end
    object chbIncSearch: TcxCheckBox [13]
      Left = 377
      Top = 286
      Caption = 'Incremental search'
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 13
      Transparent = True
      Width = 250
    end
    object chbCellEndEllipsis: TcxCheckBox [14]
      Left = 377
      Top = 332
      Caption = 'Cell end ellipsis'
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 15
      Transparent = True
      Width = 250
    end
    object lbOther: TcxLabel [15]
      Left = 361
      Top = 309
      Caption = 'Other'
      Style.HotTrack = False
      Transparent = True
    end
    object chbHideSelection: TcxCheckBox [16]
      Left = 377
      Top = 263
      Caption = 'Hide selection'
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 12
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
    object lciCellSelect: TdxLayoutItem
      CaptionOptions.Text = 'cxCheckBox1'
      CaptionOptions.Visible = False
      Parent = lcSelectionPageGroup4
      Control = chbCellSelect
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object lciMultiSelect: TdxLayoutItem
      CaptionOptions.Text = 'cxCheckBox2'
      CaptionOptions.Visible = False
      Parent = lcSelectionPageGroup4
      Control = chbMultiSelect
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object lciItemHotTrack: TdxLayoutItem
      CaptionOptions.Text = 'cxCheckBox3'
      CaptionOptions.Visible = False
      Parent = lcMainGroup7
      Control = chbItemHotTrack
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object lciFocusCellOnTab: TdxLayoutItem
      CaptionOptions.Text = 'cxCheckBox4'
      CaptionOptions.Visible = False
      Parent = lcSelectionPageGroup3
      Control = chbFocusCellOnTab
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object lciFocusFirstCellOnNewRecord: TdxLayoutItem
      CaptionOptions.Text = 'cxCheckBox5'
      CaptionOptions.Visible = False
      Parent = lcSelectionPageGroup3
      Control = chbFocusFirstCellOnNewRecord
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object lciGoToNextCellOnEnter: TdxLayoutItem
      CaptionOptions.Text = 'cxCheckBox6'
      CaptionOptions.Visible = False
      Parent = lcSelectionPageGroup3
      Control = chbGoToNextCellOnEnter
      ControlOptions.ShowBorder = False
      Index = 2
    end
    object lciRecordExpanding: TdxLayoutItem
      CaptionOptions.Text = 'cxCheckBox7'
      CaptionOptions.Visible = False
      Parent = lcSelectionPageGroup2
      Control = chbRecordExpanding
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object lciGroupExpanding: TdxLayoutItem
      CaptionOptions.Text = 'cxCheckBox8'
      CaptionOptions.Visible = False
      Parent = lcSelectionPageGroup2
      Control = chbGroupExpanding
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object lciExpandRecordOnDblClick: TdxLayoutItem
      CaptionOptions.Text = 'cxCheckBox9'
      CaptionOptions.Visible = False
      Parent = lcSelectionPageGroup2
      Control = chbExpandRecordOnDblClick
      ControlOptions.ShowBorder = False
      Index = 2
    end
    object lciExpandingOptions: TdxLayoutItem
      CaptionOptions.Text = 'cxLabel1'
      CaptionOptions.Visible = False
      Parent = lcSelectionPageGroup5
      Control = lbExpandingOptions
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object lciFocusingOptions: TdxLayoutItem
      CaptionOptions.Text = 'cxLabel2'
      CaptionOptions.Visible = False
      Parent = lcSelectionPageGroup7
      Control = lbFocusingOptions
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object lciSelectionOptions: TdxLayoutItem
      CaptionOptions.Text = 'cxLabel3'
      CaptionOptions.Visible = False
      Parent = lcSelectionPageGroup9
      Control = lbSelectionOptions
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object lcSelectionPageGroup2: TdxLayoutGroup
      CaptionOptions.Text = 'New Group'
      Offsets.Left = 16
      Parent = lcMainGroup1
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 1
    end
    object lcSelectionPageGroup3: TdxLayoutGroup
      CaptionOptions.Text = 'New Group'
      Offsets.Left = 16
      Parent = lcMainGroup1
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 3
    end
    object lcSelectionPageGroup4: TdxLayoutGroup
      CaptionOptions.Text = 'New Group'
      Offsets.Left = 16
      Parent = lcMainGroup1
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 5
    end
    object lcSelectionPageGroup5: TdxLayoutGroup
      CaptionOptions.Text = 'New Group'
      Parent = lcMainGroup1
      ButtonOptions.Buttons = <>
      Hidden = True
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 0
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
    object lcSelectionPageSeparatorItem1: TdxLayoutSeparatorItem
      AlignVert = avCenter
      CaptionOptions.Text = 'Separator'
      Parent = lcSelectionPageGroup6
      SizeOptions.AssignedValues = [sovSizableHorz, sovSizableVert]
      SizeOptions.SizableHorz = False
      SizeOptions.SizableVert = False
      Index = 0
    end
    object lcSelectionPageGroup7: TdxLayoutGroup
      CaptionOptions.Text = 'New Group'
      Parent = lcMainGroup1
      ButtonOptions.Buttons = <>
      Hidden = True
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 2
    end
    object lcSelectionPageGroup8: TdxLayoutGroup
      AlignHorz = ahClient
      CaptionOptions.Text = 'New Group'
      Parent = lcSelectionPageGroup7
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 1
    end
    object lcSelectionPageSeparatorItem2: TdxLayoutSeparatorItem
      AlignVert = avCenter
      CaptionOptions.Text = 'Separator'
      Parent = lcSelectionPageGroup8
      SizeOptions.AssignedValues = [sovSizableHorz, sovSizableVert]
      SizeOptions.SizableHorz = False
      SizeOptions.SizableVert = False
      Index = 0
    end
    object lcSelectionPageGroup9: TdxLayoutGroup
      CaptionOptions.Text = 'New Group'
      Parent = lcMainGroup1
      ButtonOptions.Buttons = <>
      Hidden = True
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 4
    end
    object lcSelectionPageGroup10: TdxLayoutGroup
      AlignHorz = ahClient
      CaptionOptions.Text = 'New Group'
      Parent = lcSelectionPageGroup9
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 1
    end
    object lcSelectionPageSeparatorItem3: TdxLayoutSeparatorItem
      AlignVert = avCenter
      CaptionOptions.Text = 'Separator'
      Parent = lcSelectionPageGroup10
      SizeOptions.AssignedValues = [sovSizableHorz, sovSizableVert]
      SizeOptions.SizableHorz = False
      SizeOptions.SizableVert = False
      Index = 0
    end
    object lcMainItem1: TdxLayoutItem
      CaptionOptions.Visible = False
      Parent = lcSelectionPageGroup4
      Control = chbIncSearch
      ControlOptions.ShowBorder = False
      Index = 3
    end
    object lcMainItem2: TdxLayoutItem
      CaptionOptions.Visible = False
      Parent = lcMainGroup7
      Control = chbCellEndEllipsis
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object lcMainItem3: TdxLayoutItem
      CaptionOptions.Visible = False
      Parent = lcMainGroup2
      Control = lbOther
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object lcMainGroup1: TdxLayoutGroup
      CaptionOptions.Text = 'Hidden Group'
      Parent = lcMainGroup5
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 0
    end
    object lcMainSeparatorItem1: TdxLayoutSeparatorItem
      AlignVert = avCenter
      CaptionOptions.Text = 'Separator'
      Parent = lcMainGroup3
      SizeOptions.AssignedValues = [sovSizableHorz, sovSizableVert]
      SizeOptions.SizableHorz = False
      SizeOptions.SizableVert = False
      Index = 0
    end
    object lcMainGroup2: TdxLayoutGroup
      CaptionOptions.Text = 'Hidden Group'
      Parent = lcMainGroup5
      ButtonOptions.Buttons = <>
      Hidden = True
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 1
    end
    object lcMainGroup3: TdxLayoutGroup
      AlignHorz = ahClient
      CaptionOptions.Text = 'New Group'
      CaptionOptions.Visible = False
      Parent = lcMainGroup2
      ButtonOptions.Buttons = <>
      ShowBorder = False
      Index = 1
    end
    object lcMainGroup5: TdxLayoutGroup
      CaptionOptions.Text = 'Hidden Group'
      Parent = lcMainGroup4
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 0
    end
    object lcMainGroup4: TdxLayoutGroup
      CaptionOptions.Text = 'Hidden Group'
      Parent = lcMainGroup_Root
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 1
    end
    object lcMainGroup7: TdxLayoutGroup
      CaptionOptions.Text = 'New Group'
      CaptionOptions.Visible = False
      Offsets.Left = 16
      Parent = lcMainGroup4
      ButtonOptions.Buttons = <>
      ShowBorder = False
      Index = 1
    end
    object lcMainItem4: TdxLayoutItem
      CaptionOptions.Visible = False
      Parent = lcSelectionPageGroup4
      Control = chbHideSelection
      ControlOptions.ShowBorder = False
      Index = 2
    end
  end
end
