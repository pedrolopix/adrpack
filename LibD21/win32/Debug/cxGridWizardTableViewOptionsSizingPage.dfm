inherited cxGridWizardTableViewOptionsSizingPageFrame: TcxGridWizardTableViewOptionsSizingPageFrame
  inherited lcMain: TdxLayoutControl
    object pnPreviewGrid: TPanel [0]
      Left = 10
      Top = 10
      Width = 415
      Height = 430
      BevelOuter = bvNone
      Caption = 'pnPreviewGrid'
      TabOrder = 0
    end
    object chbCellAutoheight: TcxCheckBox [1]
      Left = 447
      Top = 33
      Caption = 'Cell autoheight'
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 2
      Transparent = True
      OnClick = chbCellAutoheightClick
      Width = 250
    end
    object chbColumnAutowidth: TcxCheckBox [2]
      Left = 447
      Top = 79
      Caption = 'Column autowidth'
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 4
      Transparent = True
      Width = 250
    end
    object chbDataRowSizing: TcxCheckBox [3]
      Left = 447
      Top = 171
      Caption = 'Data row sizing'
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 8
      Transparent = True
      Width = 250
    end
    object chbFooterAutoheight: TcxCheckBox [4]
      Left = 447
      Top = 102
      Caption = 'Footer autoheight'
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 5
      Transparent = True
      Width = 250
    end
    object chbGroupRowSizing: TcxCheckBox [5]
      Left = 447
      Top = 194
      Caption = 'Group row sizing'
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 9
      Transparent = True
      Width = 250
    end
    object chbHeaderAutoheight: TcxCheckBox [6]
      Left = 447
      Top = 125
      Caption = 'Header autoheight'
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 6
      Transparent = True
      Width = 250
    end
    object chbCellEndEllipsis: TcxCheckBox [7]
      Left = 447
      Top = 56
      Caption = 'Cell end ellipsis'
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 3
      Transparent = True
      Width = 250
    end
    object lbAutoSizingOptions: TcxLabel [8]
      Left = 431
      Top = 10
      Caption = 'Auto sizing options'
      Style.HotTrack = False
      Transparent = True
    end
    object lbManualSizingOptions: TcxLabel [9]
      Left = 431
      Top = 148
      Caption = 'Manual sizing options'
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
    object lciCellAutoheight: TdxLayoutItem
      AlignHorz = ahLeft
      CaptionOptions.Text = 'cxCheckBox1'
      CaptionOptions.Visible = False
      Parent = lcSizingPageGroup2
      Control = chbCellAutoheight
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object lciColumnAutowidth: TdxLayoutItem
      AlignHorz = ahLeft
      CaptionOptions.Text = 'cxCheckBox2'
      CaptionOptions.Visible = False
      Parent = lcSizingPageGroup2
      Control = chbColumnAutowidth
      ControlOptions.ShowBorder = False
      Index = 2
    end
    object lciDataRowSizing: TdxLayoutItem
      AlignHorz = ahLeft
      CaptionOptions.Text = 'cxCheckBox3'
      CaptionOptions.Visible = False
      Parent = lcSizingPageGroup3
      Control = chbDataRowSizing
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object lciFooterAutoheight: TdxLayoutItem
      AlignHorz = ahLeft
      CaptionOptions.Text = 'cxCheckBox4'
      CaptionOptions.Visible = False
      Parent = lcSizingPageGroup2
      Control = chbFooterAutoheight
      ControlOptions.ShowBorder = False
      Index = 3
    end
    object lciGroupRowSizing: TdxLayoutItem
      AlignHorz = ahLeft
      CaptionOptions.Text = 'cxCheckBox5'
      CaptionOptions.Visible = False
      Parent = lcSizingPageGroup3
      Control = chbGroupRowSizing
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object lciHeaderAutoheight: TdxLayoutItem
      AlignHorz = ahLeft
      CaptionOptions.Text = 'cxCheckBox6'
      CaptionOptions.Visible = False
      Parent = lcSizingPageGroup2
      Control = chbHeaderAutoheight
      ControlOptions.ShowBorder = False
      Index = 4
    end
    object lciCellEndEllipsis: TdxLayoutItem
      AlignHorz = ahLeft
      CaptionOptions.Text = 'cxCheckBox1'
      CaptionOptions.Visible = False
      Parent = lcSizingPageGroup2
      Control = chbCellEndEllipsis
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object lcSizingPageGroup1: TdxLayoutGroup
      CaptionOptions.Text = 'Hidden Group'
      Parent = lcMainGroup_Root
      SizeOptions.Width = 269
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 1
    end
    object lciAutoSizingOptions: TdxLayoutItem
      CaptionOptions.Text = 'cxLabel1'
      CaptionOptions.Visible = False
      Parent = lcSizingPageGroup4
      Control = lbAutoSizingOptions
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object lciManualSizingOptions: TdxLayoutItem
      CaptionOptions.Text = 'cxLabel2'
      CaptionOptions.Visible = False
      Parent = lcSizingPageGroup6
      Control = lbManualSizingOptions
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object lcSizingPageGroup2: TdxLayoutGroup
      CaptionOptions.Text = 'New Group'
      Offsets.Left = 16
      Parent = lcSizingPageGroup1
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 1
    end
    object lcSizingPageGroup3: TdxLayoutGroup
      CaptionOptions.Text = 'New Group'
      Offsets.Left = 16
      Parent = lcSizingPageGroup1
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 3
    end
    object lcSizingPageGroup4: TdxLayoutGroup
      CaptionOptions.Text = 'New Group'
      Parent = lcSizingPageGroup1
      ButtonOptions.Buttons = <>
      Hidden = True
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 0
    end
    object lcSizingPageGroup5: TdxLayoutGroup
      AlignHorz = ahClient
      CaptionOptions.Text = 'New Group'
      Parent = lcSizingPageGroup4
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 1
    end
    object lcSizingPageSeparatorItem1: TdxLayoutSeparatorItem
      AlignVert = avCenter
      CaptionOptions.Text = 'Separator'
      Parent = lcSizingPageGroup5
      SizeOptions.AssignedValues = [sovSizableHorz, sovSizableVert]
      SizeOptions.SizableHorz = False
      SizeOptions.SizableVert = False
      Index = 0
    end
    object lcSizingPageSeparatorItem2: TdxLayoutSeparatorItem
      AlignVert = avCenter
      CaptionOptions.Text = 'Separator'
      Parent = lcSizingPageGroup7
      SizeOptions.AssignedValues = [sovSizableHorz, sovSizableVert]
      SizeOptions.SizableHorz = False
      SizeOptions.SizableVert = False
      Index = 0
    end
    object lcSizingPageGroup6: TdxLayoutGroup
      CaptionOptions.Text = 'New Group'
      Parent = lcSizingPageGroup1
      ButtonOptions.Buttons = <>
      Hidden = True
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 2
    end
    object lcSizingPageGroup7: TdxLayoutGroup
      AlignHorz = ahClient
      CaptionOptions.Text = 'New Group'
      Parent = lcSizingPageGroup6
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 1
    end
  end
end
