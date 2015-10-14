inherited cxGridWizardTableViewOptionsFilteringSortingPageFrame: TcxGridWizardTableViewOptionsFilteringSortingPageFrame
  inherited lcMain: TdxLayoutControl
    object chbFilterRow: TcxCheckBox [0]
      Left = 377
      Top = 290
      Caption = 'Filter row'
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 13
      Transparent = True
      Width = 248
    end
    object chbColumnSorting: TcxCheckBox [1]
      Left = 377
      Top = 267
      Caption = 'Column sorting'
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 12
      Transparent = True
      Width = 248
    end
    object pnPreviewGrid: TPanel [2]
      Left = 10
      Top = 10
      Width = 345
      Height = 430
      BevelOuter = bvNone
      Caption = 'pnPreviewGrid'
      TabOrder = 0
    end
    object rbAlways: TcxRadioButton [3]
      Left = 377
      Top = 198
      Width = 248
      Height = 17
      Caption = 'Always'
      TabOrder = 9
      OnClick = RefreshPreviewGrid
      GroupIndex = 2
      Transparent = True
    end
    object rbNonEmpty: TcxRadioButton [4]
      Left = 377
      Top = 221
      Width = 248
      Height = 17
      Caption = 'Non empty'
      TabOrder = 10
      OnClick = RefreshPreviewGrid
      GroupIndex = 2
      Transparent = True
    end
    object lbOther: TcxLabel [5]
      Left = 361
      Top = 244
      Caption = 'Other'
      Style.HotTrack = False
      Transparent = True
    end
    object lbFilterBox: TcxCheckBox [6]
      Left = 361
      Top = 171
      Caption = 'Filter Box Visibility'
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      TabOrder = 8
      Transparent = True
      Width = 111
    end
    object chbColumnFiltering: TcxCheckBox [7]
      Left = 361
      Top = 10
      Caption = 'Column filtering'
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 1
      Transparent = True
      Width = 98
    end
    object lbHeaderFilterButtonShowMode: TcxLabel [8]
      Left = 377
      Top = 33
      Caption = 'Filter button show mode'
      Style.HotTrack = False
      Transparent = True
    end
    object rbShowModeButton: TcxRadioButton [9]
      Left = 393
      Top = 56
      Width = 232
      Height = 17
      Caption = 'Button'
      TabOrder = 3
      OnClick = RefreshPreviewGrid
      Transparent = True
    end
    object rbShowWhenSelected: TcxRadioButton [10]
      Left = 393
      Top = 148
      Width = 232
      Height = 17
      Caption = 'When selected'
      TabOrder = 7
      OnClick = RefreshPreviewGrid
      GroupIndex = 1
      Transparent = True
    end
    object lbShowColumnFilterButtons: TcxLabel [11]
      Left = 377
      Top = 102
      Caption = 'Filter button visible'
      Style.HotTrack = False
      Transparent = True
    end
    object rbShowModeSmartTag: TcxRadioButton [12]
      Left = 393
      Top = 79
      Width = 232
      Height = 17
      Caption = 'Smart tag'
      TabOrder = 4
      OnClick = RefreshPreviewGrid
      Transparent = True
    end
    object rbShowAlways: TcxRadioButton [13]
      Left = 393
      Top = 125
      Width = 232
      Height = 17
      Caption = 'Always'
      TabOrder = 6
      OnClick = RefreshPreviewGrid
      GroupIndex = 1
      Transparent = True
    end
    inherited lcMainGroup_Root: TdxLayoutGroup
      LayoutDirection = ldHorizontal
      Index = -1
    end
    object lciFilterRow: TdxLayoutItem
      AlignHorz = ahLeft
      CaptionOptions.Text = 'cxCheckBox1'
      CaptionOptions.Visible = False
      Parent = lcFilteringSortingPageGroup4
      Control = chbFilterRow
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object lciColumnSorting: TdxLayoutItem
      AlignHorz = ahLeft
      CaptionOptions.Text = 'cxCheckBox1'
      CaptionOptions.Visible = False
      Parent = lcFilteringSortingPageGroup4
      Control = chbColumnSorting
      ControlOptions.ShowBorder = False
      Index = 0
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
    object lciAlways: TdxLayoutItem
      AlignHorz = ahLeft
      CaptionOptions.Text = 'cxRadioButton1'
      CaptionOptions.Visible = False
      Parent = lcFilteringSortingPageGroup3
      Control = rbAlways
      ControlOptions.AutoColor = True
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object lciNonEmpty: TdxLayoutItem
      AlignHorz = ahLeft
      CaptionOptions.Text = 'cxRadioButton3'
      CaptionOptions.Visible = False
      Parent = lcFilteringSortingPageGroup3
      Control = rbNonEmpty
      ControlOptions.AutoColor = True
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object lcFilteringSortingPageGroup1: TdxLayoutGroup
      CaptionOptions.Text = 'Hidden Group'
      Parent = lcMainGroup_Root
      SizeOptions.Width = 269
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 1
    end
    object lciOther: TdxLayoutItem
      CaptionOptions.Text = 'cxLabel1'
      CaptionOptions.Visible = False
      Parent = lcFilteringSortingPageGroup8
      Control = lbOther
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object lciFilterBox: TdxLayoutItem
      CaptionOptions.Text = 'cxLabel2'
      CaptionOptions.Visible = False
      Parent = lcFilteringSortingPageGroup6
      Control = lbFilterBox
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object lciColumnFiltering: TdxLayoutItem
      CaptionOptions.Text = 'cxCheckBox1'
      CaptionOptions.Visible = False
      Parent = lcFilteringSortingPageGroup2
      Control = chbColumnFiltering
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object lciHeaderFilterButtonShowMode: TdxLayoutItem
      CaptionOptions.Text = 'cxLabel1'
      CaptionOptions.Visible = False
      Parent = lciColumnFilteringGroup
      Control = lbHeaderFilterButtonShowMode
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object lciShowModeButton: TdxLayoutItem
      AlignHorz = ahLeft
      CaptionOptions.Text = 'cxRadioButton1'
      CaptionOptions.Visible = False
      Offsets.Left = 16
      Parent = lciColumnFilteringGroup
      Control = rbShowModeButton
      ControlOptions.AutoColor = True
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object lciShowWhenSelected: TdxLayoutItem
      AlignHorz = ahLeft
      CaptionOptions.Text = 'cxRadioButton2'
      CaptionOptions.Visible = False
      Offsets.Left = 16
      Parent = lciColumnFilteringGroup
      Control = rbShowWhenSelected
      ControlOptions.AutoColor = True
      ControlOptions.ShowBorder = False
      Index = 5
    end
    object lciShowColumnFilterButtons: TdxLayoutItem
      CaptionOptions.Text = 'cxLabel2'
      CaptionOptions.Visible = False
      Parent = lciColumnFilteringGroup
      Control = lbShowColumnFilterButtons
      ControlOptions.ShowBorder = False
      Index = 3
    end
    object lciShowModeSmartTag: TdxLayoutItem
      AlignHorz = ahLeft
      CaptionOptions.Text = 'cxRadioButton3'
      CaptionOptions.Visible = False
      Offsets.Left = 16
      Parent = lciColumnFilteringGroup
      Control = rbShowModeSmartTag
      ControlOptions.AutoColor = True
      ControlOptions.ShowBorder = False
      Index = 2
    end
    object lciShowAlways: TdxLayoutItem
      AlignHorz = ahLeft
      CaptionOptions.Text = 'cxRadioButton4'
      CaptionOptions.Visible = False
      Offsets.Left = 16
      Parent = lciColumnFilteringGroup
      Control = rbShowAlways
      ControlOptions.AutoColor = True
      ControlOptions.ShowBorder = False
      Index = 4
    end
    object lcFilteringSortingPageGroup2: TdxLayoutGroup
      CaptionOptions.Text = 'Hidden Group'
      Parent = lcFilteringSortingPageGroup1
      ButtonOptions.Buttons = <>
      Hidden = True
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 0
    end
    object lciColumnFilteringGroup: TdxLayoutGroup
      CaptionOptions.Text = 'Hidden Group'
      Offsets.Left = 16
      Parent = lcFilteringSortingPageGroup1
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 1
    end
    object lcFilteringSortingPageGroup3: TdxLayoutGroup
      CaptionOptions.Text = 'New Group'
      Offsets.Left = 16
      Parent = lcFilteringSortingPageGroup1
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 3
    end
    object lcFilteringSortingPageGroup4: TdxLayoutGroup
      CaptionOptions.Text = 'New Group'
      Offsets.Left = 16
      Parent = lcFilteringSortingPageGroup1
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 5
    end
    object lcFilteringSortingPageGroup5: TdxLayoutGroup
      AlignHorz = ahClient
      CaptionOptions.Text = 'New Group'
      Parent = lcFilteringSortingPageGroup2
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 1
    end
    object lcFilteringSortingPageSeparatorItem: TdxLayoutSeparatorItem
      AlignVert = avCenter
      CaptionOptions.Text = 'Separator'
      Parent = lcFilteringSortingPageGroup5
      SizeOptions.AssignedValues = [sovSizableHorz, sovSizableVert]
      SizeOptions.SizableHorz = False
      SizeOptions.SizableVert = False
      Index = 0
    end
    object lcFilteringSortingPageGroup6: TdxLayoutGroup
      CaptionOptions.Text = 'New Group'
      Parent = lcFilteringSortingPageGroup1
      ButtonOptions.Buttons = <>
      Hidden = True
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 2
    end
    object lcFilteringSortingPageGroup7: TdxLayoutGroup
      AlignHorz = ahClient
      CaptionOptions.Text = 'New Group'
      Parent = lcFilteringSortingPageGroup6
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 1
    end
    object lcFilteringSortingPageSeparatorItem1: TdxLayoutSeparatorItem
      AlignVert = avCenter
      CaptionOptions.Text = 'Separator'
      Parent = lcFilteringSortingPageGroup7
      SizeOptions.AssignedValues = [sovSizableHorz, sovSizableVert]
      SizeOptions.SizableHorz = False
      SizeOptions.SizableVert = False
      Index = 0
    end
    object lcFilteringSortingPageGroup8: TdxLayoutGroup
      CaptionOptions.Text = 'New Group'
      Parent = lcFilteringSortingPageGroup1
      ButtonOptions.Buttons = <>
      Hidden = True
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 4
    end
    object lcFilteringSortingPageGroup9: TdxLayoutGroup
      AlignHorz = ahClient
      CaptionOptions.Text = 'New Group'
      Parent = lcFilteringSortingPageGroup8
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 1
    end
    object lcFilteringSortingPageSeparatorItem2: TdxLayoutSeparatorItem
      AlignVert = avCenter
      CaptionOptions.Text = 'Separator'
      Parent = lcFilteringSortingPageGroup9
      SizeOptions.AssignedValues = [sovSizableHorz, sovSizableVert]
      SizeOptions.SizableHorz = False
      SizeOptions.SizableVert = False
      Index = 0
    end
  end
end
