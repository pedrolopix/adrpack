inherited cxGridWizardCardViewOptionsBehaviorPageFrame: TcxGridWizardCardViewOptionsBehaviorPageFrame
  inherited lcMain: TdxLayoutControl
    object pnPreviewGrid: TPanel [0]
      Left = 10
      Top = 10
      Width = 345
      Height = 430
      BevelOuter = bvNone
      Caption = 'pnPreviewGrid'
      TabOrder = 0
    end
    object chbCardExpanding: TcxCheckBox [1]
      Left = 377
      Top = 33
      Caption = 'Card expanding'
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 2
      Transparent = True
      Width = 253
    end
    object chbRowExpanding: TcxCheckBox [2]
      Left = 377
      Top = 56
      Caption = 'Row expanding'
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 3
      Transparent = True
      Width = 253
    end
    object chbExpandRowOnDblClick: TcxCheckBox [3]
      Left = 377
      Top = 79
      Caption = 'Expand row on double click'
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 4
      Transparent = True
      Width = 253
    end
    object chbFocusCellOnTab: TcxCheckBox [4]
      Left = 377
      Top = 125
      Caption = 'Focus cell on Tab'
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 6
      Transparent = True
      Width = 253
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
      Width = 253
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
      Width = 253
    end
    object chbCellSelect: TcxCheckBox [7]
      Left = 377
      Top = 217
      Caption = 'Cell select'
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 10
      Transparent = True
      Width = 253
    end
    object chbMultiSelect: TcxCheckBox [8]
      Left = 377
      Top = 240
      Caption = 'Record multiselect'
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 11
      Transparent = True
      Width = 253
    end
    object chbHideSelection: TcxCheckBox [9]
      Left = 377
      Top = 263
      Caption = 'Hide selection'
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 12
      Transparent = True
      Width = 253
    end
    object chbRowHiding: TcxCheckBox [10]
      Left = 377
      Top = 332
      Caption = 'Row hiding'
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 15
      Transparent = True
      Width = 253
    end
    object chbRowMoving: TcxCheckBox [11]
      Left = 377
      Top = 355
      Caption = 'Row moving'
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 16
      Transparent = True
      Width = 253
    end
    object lbExpandingOptions: TcxLabel [12]
      Left = 361
      Top = 10
      Caption = 'Expanding options'
      Style.HotTrack = False
      Transparent = True
    end
    object lbRowOptions: TcxLabel [13]
      Left = 361
      Top = 309
      Caption = 'Row options'
      Style.HotTrack = False
      Transparent = True
    end
    object lbSelectionOptions: TcxLabel [14]
      Left = 361
      Top = 194
      Caption = 'Selection options'
      Style.HotTrack = False
      Transparent = True
    end
    object lbFocusingOptions: TcxLabel [15]
      Left = 361
      Top = 102
      Caption = 'Focusing options'
      Style.HotTrack = False
      Transparent = True
    end
    object cbIncSearch: TcxCheckBox [16]
      Left = 377
      Top = 286
      Caption = 'Incremental Search'
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 13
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
    object lciCardExpanding: TdxLayoutItem
      CaptionOptions.Text = 'cxCheckBox1'
      CaptionOptions.Visible = False
      Parent = lcSelectionPageGroup2
      Control = chbCardExpanding
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object lciRowExpanding: TdxLayoutItem
      CaptionOptions.Text = 'cxCheckBox2'
      CaptionOptions.Visible = False
      Parent = lcSelectionPageGroup2
      Visible = False
      Control = chbRowExpanding
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object lciExpandRowOnDblClick: TdxLayoutItem
      CaptionOptions.Text = 'cxCheckBox3'
      CaptionOptions.Visible = False
      Parent = lcSelectionPageGroup2
      Visible = False
      Control = chbExpandRowOnDblClick
      ControlOptions.ShowBorder = False
      Index = 2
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
    object lciCellSelect: TdxLayoutItem
      CaptionOptions.Text = 'cxCheckBox7'
      CaptionOptions.Visible = False
      Parent = lcSelectionPageGroup4
      Control = chbCellSelect
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object lciMultiSelect: TdxLayoutItem
      CaptionOptions.Text = 'cxCheckBox8'
      CaptionOptions.Visible = False
      Parent = lcSelectionPageGroup4
      Control = chbMultiSelect
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object lciHideSelection: TdxLayoutItem
      CaptionOptions.Text = 'cxCheckBox9'
      CaptionOptions.Visible = False
      Parent = lcSelectionPageGroup4
      Control = chbHideSelection
      ControlOptions.ShowBorder = False
      Index = 2
    end
    object lciRowHiding: TdxLayoutItem
      CaptionOptions.Text = 'cxCheckBox10'
      CaptionOptions.Visible = False
      Parent = lcSelectionPageGroup5
      Control = chbRowHiding
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object lciRowMoving: TdxLayoutItem
      CaptionOptions.Text = 'cxCheckBox11'
      CaptionOptions.Visible = False
      Parent = lcSelectionPageGroup5
      Control = chbRowMoving
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object lcSelectionPageGroup1: TdxLayoutGroup
      CaptionOptions.Text = 'Hidden Group'
      Parent = lcMainGroup_Root
      SizeOptions.Width = 269
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 1
    end
    object lciExpandingOptions: TdxLayoutItem
      CaptionOptions.Text = 'cxLabel1'
      CaptionOptions.Visible = False
      Parent = lcSelectionPageGroup6
      Control = lbExpandingOptions
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object lciRowOptions: TdxLayoutItem
      CaptionOptions.Text = 'cxLabel2'
      CaptionOptions.Visible = False
      Parent = lcSelectionPageGroup12
      Control = lbRowOptions
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object lciSelectionOptions: TdxLayoutItem
      CaptionOptions.Text = 'cxLabel3'
      CaptionOptions.Visible = False
      Parent = lcSelectionPageGroup10
      Control = lbSelectionOptions
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object lciFocusingOptions: TdxLayoutItem
      CaptionOptions.Text = 'cxLabel4'
      CaptionOptions.Visible = False
      Parent = lcSelectionPageGroup8
      Control = lbFocusingOptions
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object lcSelectionPageGroup2: TdxLayoutGroup
      CaptionOptions.Text = 'New Group'
      Offsets.Left = 16
      Parent = lcSelectionPageGroup1
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 1
    end
    object lcSelectionPageGroup3: TdxLayoutGroup
      CaptionOptions.Text = 'New Group'
      Offsets.Left = 16
      Parent = lcSelectionPageGroup1
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 3
    end
    object lcSelectionPageGroup4: TdxLayoutGroup
      CaptionOptions.Text = 'New Group'
      Offsets.Left = 16
      Parent = lcSelectionPageGroup1
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 5
    end
    object lcSelectionPageGroup5: TdxLayoutGroup
      CaptionOptions.Text = 'New Group'
      Offsets.Left = 16
      Parent = lcSelectionPageGroup1
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 7
    end
    object lcSelectionPageGroup6: TdxLayoutGroup
      CaptionOptions.Text = 'New Group'
      Parent = lcSelectionPageGroup1
      ButtonOptions.Buttons = <>
      Hidden = True
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 0
    end
    object lcSelectionPageGroup7: TdxLayoutGroup
      AlignHorz = ahClient
      CaptionOptions.Text = 'New Group'
      Parent = lcSelectionPageGroup6
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 1
    end
    object lcSelectionPageSeparatorItem1: TdxLayoutSeparatorItem
      AlignVert = avCenter
      CaptionOptions.Text = 'Separator'
      Parent = lcSelectionPageGroup7
      SizeOptions.AssignedValues = [sovSizableHorz, sovSizableVert]
      SizeOptions.SizableHorz = False
      SizeOptions.SizableVert = False
      Index = 0
    end
    object lcSelectionPageGroup8: TdxLayoutGroup
      CaptionOptions.Text = 'New Group'
      Parent = lcSelectionPageGroup1
      ButtonOptions.Buttons = <>
      Hidden = True
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 2
    end
    object lcSelectionPageGroup9: TdxLayoutGroup
      AlignHorz = ahClient
      CaptionOptions.Text = 'New Group'
      Parent = lcSelectionPageGroup8
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 1
    end
    object lcSelectionPageSeparatorItem2: TdxLayoutSeparatorItem
      AlignVert = avCenter
      CaptionOptions.Text = 'Separator'
      Parent = lcSelectionPageGroup9
      SizeOptions.AssignedValues = [sovSizableHorz, sovSizableVert]
      SizeOptions.SizableHorz = False
      SizeOptions.SizableVert = False
      Index = 0
    end
    object lcSelectionPageGroup10: TdxLayoutGroup
      CaptionOptions.Text = 'New Group'
      Parent = lcSelectionPageGroup1
      ButtonOptions.Buttons = <>
      Hidden = True
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 4
    end
    object lcSelectionPageGroup11: TdxLayoutGroup
      AlignHorz = ahClient
      CaptionOptions.Text = 'New Group'
      Parent = lcSelectionPageGroup10
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 1
    end
    object lcSelectionPageSeparatorItem3: TdxLayoutSeparatorItem
      AlignVert = avCenter
      CaptionOptions.Text = 'Separator'
      Parent = lcSelectionPageGroup11
      SizeOptions.AssignedValues = [sovSizableHorz, sovSizableVert]
      SizeOptions.SizableHorz = False
      SizeOptions.SizableVert = False
      Index = 0
    end
    object lcSelectionPageGroup12: TdxLayoutGroup
      CaptionOptions.Text = 'New Group'
      Parent = lcSelectionPageGroup1
      ButtonOptions.Buttons = <>
      Hidden = True
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 6
    end
    object lcSelectionPageGroup13: TdxLayoutGroup
      AlignHorz = ahClient
      CaptionOptions.Text = 'New Group'
      Parent = lcSelectionPageGroup12
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 1
    end
    object lcSelectionPageSeparatorItem4: TdxLayoutSeparatorItem
      AlignVert = avCenter
      CaptionOptions.Text = 'Separator'
      Parent = lcSelectionPageGroup13
      SizeOptions.AssignedValues = [sovSizableHorz, sovSizableVert]
      SizeOptions.SizableHorz = False
      SizeOptions.SizableVert = False
      Index = 0
    end
    object lcMainItem1: TdxLayoutItem
      CaptionOptions.Visible = False
      Parent = lcSelectionPageGroup4
      Control = cbIncSearch
      ControlOptions.ShowBorder = False
      Index = 3
    end
  end
end
