inherited cxGridWizardCommonOptionsFilteringSortingPageFrame: TcxGridWizardCommonOptionsFilteringSortingPageFrame
  inherited lcMain: TdxLayoutControl
    object pnPreviewGrid: TPanel [0]
      Left = 10
      Top = 10
      Width = 367
      Height = 407
      BevelOuter = bvNone
      Caption = 'pnPreviewGrid'
      TabOrder = 0
    end
    object chbFilterButton: TcxCheckBox [1]
      Left = 361
      Top = 83
      Caption = 'Filter Button Visibility'
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 4
      Transparent = True
      Width = 120
    end
    object rbShowButtonAlways: TcxRadioButton [2]
      Left = 377
      Top = 106
      Width = 59
      Height = 17
      Caption = 'Always'
      TabOrder = 5
      OnClick = RefreshPreviewGrid
      GroupIndex = 1
      Transparent = True
    end
    object rbShowButtonWhenSelected: TcxRadioButton [3]
      Left = 377
      Top = 129
      Width = 99
      Height = 17
      Caption = 'When selected'
      TabOrder = 6
      OnClick = RefreshPreviewGrid
      GroupIndex = 1
      Transparent = True
    end
    object rbShowAlways: TcxRadioButton [4]
      Left = 377
      Top = 37
      Width = 253
      Height = 17
      Caption = 'Always'
      TabOrder = 2
      OnClick = RefreshPreviewGrid
      Transparent = True
    end
    object rbShowNonEmpty: TcxRadioButton [5]
      Left = 377
      Top = 60
      Width = 253
      Height = 17
      Caption = 'Non empty'
      TabOrder = 3
      OnClick = RefreshPreviewGrid
      Transparent = True
    end
    object chbFilterBox: TcxCheckBox [6]
      Left = 361
      Top = 10
      Caption = 'Filter Box Visibility'
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      TabOrder = 1
      Transparent = True
      Width = 108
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
    object lcFilteringSortingPageGroup1: TdxLayoutGroup
      CaptionOptions.Text = 'Hidden Group'
      Parent = lcMainGroup5
      SizeOptions.Width = 269
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 1
    end
    object lciRowFiltering: TdxLayoutItem
      AlignHorz = ahLeft
      CaptionOptions.Text = 'cxCheckBox1'
      CaptionOptions.Visible = False
      Parent = lcFilteringSortingPageGroup2
      Control = chbFilterButton
      ControlOptions.ShowBorder = False
      Index = 0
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
    object lciShowButtonAlways: TdxLayoutItem
      CaptionOptions.Text = 'rbShowButtonAlways'
      CaptionOptions.Visible = False
      Parent = lcgRowFilteringGroup
      Control = rbShowButtonAlways
      ControlOptions.AutoColor = True
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object lciShowButtonWhenSelected: TdxLayoutItem
      CaptionOptions.Text = 'rbShowButtonWhenSelected'
      CaptionOptions.Visible = False
      Parent = lcgRowFilteringGroup
      Control = rbShowButtonWhenSelected
      ControlOptions.AutoColor = True
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object lcgRowFilteringGroup: TdxLayoutGroup
      CaptionOptions.Text = 'New Group'
      Offsets.Left = 16
      Parent = lcFilteringSortingPageGroup1
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 1
    end
    object lcFilteringSortingPageSeparatorItem: TdxLayoutSeparatorItem
      AlignVert = avCenter
      CaptionOptions.Text = 'Separator'
      Parent = lcFilteringSortingPageGroup3
      SizeOptions.AssignedValues = [sovSizableHorz, sovSizableVert]
      SizeOptions.SizableHorz = False
      SizeOptions.SizableVert = False
      Index = 0
    end
    object lcFilteringSortingPageGroup3: TdxLayoutGroup
      AlignHorz = ahClient
      CaptionOptions.Text = 'New Group'
      Parent = lcFilteringSortingPageGroup2
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 1
    end
    object lcMainItem1: TdxLayoutItem
      CaptionOptions.Text = 'rbShowAlways'
      CaptionOptions.Visible = False
      Parent = lcMainGroup1
      Control = rbShowAlways
      ControlOptions.AutoColor = True
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object lcMainItem3: TdxLayoutItem
      CaptionOptions.Text = 'rbShowNonEmpty'
      CaptionOptions.Visible = False
      Parent = lcMainGroup1
      Control = rbShowNonEmpty
      ControlOptions.AutoColor = True
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object lcMainItem4: TdxLayoutItem
      CaptionOptions.Text = 'lbFilterBox'
      CaptionOptions.Visible = False
      Parent = lcMainGroup4
      Control = chbFilterBox
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object lcMainGroup2: TdxLayoutGroup
      CaptionOptions.Text = 'Hidden Group'
      Parent = lcMainGroup5
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 0
    end
    object lcMainGroup1: TdxLayoutGroup
      CaptionOptions.Text = 'New Group'
      CaptionOptions.Visible = False
      Offsets.Left = 16
      Parent = lcMainGroup2
      ButtonOptions.Buttons = <>
      ShowBorder = False
      Index = 1
    end
    object lcMainGroup3: TdxLayoutGroup
      AlignHorz = ahClient
      CaptionOptions.Text = 'New Group'
      CaptionOptions.Visible = False
      Parent = lcMainGroup4
      ButtonOptions.Buttons = <>
      ShowBorder = False
      Index = 1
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
    object lcMainGroup4: TdxLayoutGroup
      CaptionOptions.Text = 'Hidden Group'
      Parent = lcMainGroup2
      ButtonOptions.Buttons = <>
      Hidden = True
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 0
    end
    object lcMainGroup5: TdxLayoutGroup
      CaptionOptions.Text = 'Hidden Group'
      Parent = lcMainGroup_Root
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 1
    end
  end
end
