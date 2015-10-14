inherited cxGridWizardCardViewOptionsInterfaceElementsPageFrame: TcxGridWizardCardViewOptionsInterfaceElementsPageFrame
  inherited lcMain: TdxLayoutControl
    AutoSize = True
    object pnPreviewGrid: TPanel [0]
      Left = 10
      Top = 10
      Width = 415
      Height = 415
      BevelOuter = bvNone
      Caption = 'pnPreviewGrid'
      TabOrder = 0
    end
    object chbNavigator: TcxCheckBox [1]
      Left = 377
      Top = 194
      Caption = 'Navigator'
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 9
      Transparent = True
      Width = 253
    end
    object rbAlignmentRight: TcxRadioButton [2]
      Left = 377
      Top = 56
      Width = 253
      Height = 17
      Caption = 'Right'
      TabOrder = 3
      OnClick = RefreshPreviewGrid
      Transparent = True
    end
    object rbAlignmentLeft: TcxRadioButton [3]
      Left = 377
      Top = 33
      Width = 253
      Height = 17
      Caption = 'Left'
      TabOrder = 2
      OnClick = RefreshPreviewGrid
      Transparent = True
    end
    object chbEmptyRows: TcxCheckBox [4]
      Left = 377
      Top = 171
      Caption = 'Empty rows'
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 8
      Transparent = True
      Width = 253
    end
    object lbCardExpandButtonAlignment: TcxLabel [5]
      Left = 361
      Top = 10
      Caption = 'Expand button alignment'
      Style.HotTrack = False
      Transparent = True
    end
    object lbOther: TcxLabel [6]
      Left = 361
      Top = 148
      Caption = 'Other'
      Style.HotTrack = False
      Transparent = True
    end
    object rbLayoutHorizontal: TcxRadioButton [7]
      Left = 377
      Top = 102
      Width = 78
      Height = 17
      Caption = 'Horizontal'
      TabOrder = 5
      OnClick = RefreshPreviewGrid
      GroupIndex = 2
      Transparent = True
    end
    object rbLayoutVertical: TcxRadioButton [8]
      Left = 377
      Top = 125
      Width = 62
      Height = 17
      Caption = 'Vertical'
      TabOrder = 6
      OnClick = RefreshPreviewGrid
      GroupIndex = 2
      Transparent = True
    end
    object lbRowLayout: TcxLabel [9]
      Left = 361
      Top = 79
      Caption = 'Row Layout'
      Style.HotTrack = False
      Transparent = True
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
    object lciNavigator: TdxLayoutItem
      CaptionOptions.Text = 'cxCheckBox1'
      CaptionOptions.Visible = False
      Parent = lcMainGroup6
      Control = chbNavigator
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object lciAlignmentRight: TdxLayoutItem
      CaptionOptions.Text = 'cxRadioButton4'
      CaptionOptions.Visible = False
      Parent = lcInterfaceElementsPageGroup2
      Control = rbAlignmentRight
      ControlOptions.AutoColor = True
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object lciAlignmentLeft: TdxLayoutItem
      CaptionOptions.Text = 'cxRadioButton5'
      CaptionOptions.Visible = False
      Parent = lcInterfaceElementsPageGroup2
      Control = rbAlignmentLeft
      ControlOptions.AutoColor = True
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object lciEmptyRows: TdxLayoutItem
      CaptionOptions.Text = 'cxCheckBox4'
      CaptionOptions.Visible = False
      Parent = lcMainGroup6
      Control = chbEmptyRows
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object lcInterfaceElementsPageGroup1: TdxLayoutGroup
      CaptionOptions.Text = 'Hidden Group'
      Parent = lcMainGroup4
      SizeOptions.Width = 269
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 0
    end
    object lciCardExpandButtonAlignment: TdxLayoutItem
      CaptionOptions.Text = 'cxLabel1'
      CaptionOptions.Visible = False
      Parent = lcInterfaceElementsPageGroup7
      Control = lbCardExpandButtonAlignment
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object lciOther: TdxLayoutItem
      CaptionOptions.Text = 'cxLabel1'
      CaptionOptions.Visible = False
      Parent = lcInterfaceElementsPageGroup12
      Control = lbOther
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object lcInterfaceElementsPageGroup2: TdxLayoutGroup
      CaptionOptions.Text = 'New Group'
      Offsets.Left = 16
      Parent = lcInterfaceElementsPageGroup1
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 1
    end
    object lcInterfaceElementsPageGroup6: TdxLayoutGroup
      AlignHorz = ahClient
      CaptionOptions.Text = 'New Group'
      Parent = lcInterfaceElementsPageGroup7
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 1
    end
    object lcInterfaceElementsPageSeparatorItem1: TdxLayoutSeparatorItem
      AlignVert = avCenter
      CaptionOptions.Text = 'Separator'
      Parent = lcInterfaceElementsPageGroup6
      SizeOptions.AssignedValues = [sovSizableHorz, sovSizableVert]
      SizeOptions.SizableHorz = False
      SizeOptions.SizableVert = False
      Index = 0
    end
    object lcInterfaceElementsPageGroup7: TdxLayoutGroup
      CaptionOptions.Text = 'Hidden Group'
      Parent = lcInterfaceElementsPageGroup1
      ButtonOptions.Buttons = <>
      Hidden = True
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 0
    end
    object lcInterfaceElementsPageGroup12: TdxLayoutGroup
      CaptionOptions.Text = 'New Group'
      Parent = lcMainGroup4
      ButtonOptions.Buttons = <>
      Hidden = True
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 1
    end
    object lcInterfaceElementsPageGroup13: TdxLayoutGroup
      AlignHorz = ahClient
      CaptionOptions.Text = 'New Group'
      Parent = lcInterfaceElementsPageGroup12
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 1
    end
    object lcInterfaceElementsPageSeparatorItem4: TdxLayoutSeparatorItem
      AlignVert = avCenter
      CaptionOptions.Text = 'Separator'
      Parent = lcInterfaceElementsPageGroup13
      SizeOptions.AssignedValues = [sovSizableHorz, sovSizableVert]
      SizeOptions.SizableHorz = False
      SizeOptions.SizableVert = False
      Index = 0
    end
    object lcMainItem1: TdxLayoutItem
      CaptionOptions.Text = 'rbLayoutHorizontal'
      CaptionOptions.Visible = False
      Parent = lcMainGroup3
      Control = rbLayoutHorizontal
      ControlOptions.AutoColor = True
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object lcMainItem2: TdxLayoutItem
      CaptionOptions.Text = 'rbLayoutVertical'
      CaptionOptions.Visible = False
      Parent = lcMainGroup3
      Control = rbLayoutVertical
      ControlOptions.AutoColor = True
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object lcMainGroup1: TdxLayoutGroup
      AlignHorz = ahClient
      CaptionOptions.Text = 'New Group'
      CaptionOptions.Visible = False
      Parent = lcMainGroup2
      ButtonOptions.Buttons = <>
      ShowBorder = False
      Index = 1
    end
    object lcMainItem3: TdxLayoutItem
      CaptionOptions.Text = 'cxLabel1'
      CaptionOptions.Visible = False
      Parent = lcMainGroup2
      Control = lbRowLayout
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object lcMainGroup2: TdxLayoutGroup
      CaptionOptions.Text = 'Hidden Group'
      Parent = lcInterfaceElementsPageGroup1
      ButtonOptions.Buttons = <>
      Hidden = True
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 2
    end
    object lcMainSeparatorItem1: TdxLayoutSeparatorItem
      AlignVert = avCenter
      CaptionOptions.Text = 'Separator'
      Parent = lcMainGroup1
      SizeOptions.AssignedValues = [sovSizableHorz, sovSizableVert]
      SizeOptions.SizableHorz = False
      SizeOptions.SizableVert = False
      Index = 0
    end
    object lcMainGroup3: TdxLayoutGroup
      CaptionOptions.Text = 'New Group'
      CaptionOptions.Visible = False
      Offsets.Left = 16
      Parent = lcInterfaceElementsPageGroup1
      ButtonOptions.Buttons = <>
      ShowBorder = False
      Index = 3
    end
    object lcMainGroup4: TdxLayoutGroup
      CaptionOptions.Text = 'Hidden Group'
      Parent = lcMainGroup5
      ButtonOptions.Buttons = <>
      Hidden = True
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
    object lcMainGroup6: TdxLayoutGroup
      CaptionOptions.Text = 'New Group'
      CaptionOptions.Visible = False
      Offsets.Left = 16
      Parent = lcMainGroup5
      ButtonOptions.Buttons = <>
      ShowBorder = False
      Index = 1
    end
  end
end
