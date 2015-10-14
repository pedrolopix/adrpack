inherited cxGridWizardChartViewOptionsViewSettingsPageFrame: TcxGridWizardChartViewOptionsViewSettingsPageFrame
  inherited lcMain: TdxLayoutControl
    object pnPreviewGrid: TPanel [0]
      Left = 10
      Top = 10
      Width = 415
      Height = 415
      BevelOuter = bvNone
      Caption = 'pnPreviewGrid'
      TabOrder = 0
    end
    object chbDataDrillDown: TcxCheckBox [1]
      Left = 447
      Top = 194
      Caption = 'Data drill down'
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 9
      Transparent = True
      Width = 95
    end
    object chbDataGroupHiding: TcxCheckBox [2]
      Left = 447
      Top = 33
      Caption = 'Data group hiding'
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 2
      Transparent = True
      Width = 109
    end
    object chbDataGroupMoving: TcxCheckBox [3]
      Left = 447
      Top = 56
      Caption = 'Data group moving'
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 3
      Transparent = True
      Width = 122
    end
    object chbOptionsCustomization: TcxCheckBox [4]
      Left = 447
      Top = 102
      Caption = 'Options customization'
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 5
      Transparent = True
      Width = 134
    end
    object chbSeriesCustomization: TcxCheckBox [5]
      Left = 447
      Top = 125
      Caption = 'Series customization'
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 6
      Transparent = True
      Width = 130
    end
    object chbAntialiasing: TcxCheckBox [6]
      Left = 447
      Top = 217
      Caption = 'Antialiasing'
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 10
      Transparent = True
      Width = 88
    end
    object chbTransparentCaptions: TcxCheckBox [7]
      Left = 447
      Top = 240
      Caption = 'Transparent captions'
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 11
      Transparent = True
      Width = 129
    end
    object chbCustomizeButton: TcxCheckBox [8]
      Left = 447
      Top = 148
      Caption = 'Customize button'
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 7
      Transparent = True
      Width = 109
    end
    object lbDataGroupOptions: TcxLabel [9]
      Left = 431
      Top = 10
      Caption = 'Data group options'
      Style.HotTrack = False
      Transparent = True
    end
    object lbCustomizationOptions: TcxLabel [10]
      Left = 431
      Top = 79
      Caption = 'Customization options'
      Style.HotTrack = False
      Transparent = True
    end
    object lbOther: TcxLabel [11]
      Left = 431
      Top = 171
      Caption = 'Other'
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
    object lciDataDrillDown: TdxLayoutItem
      AlignHorz = ahLeft
      CaptionOptions.Text = 'cxCheckBox1'
      CaptionOptions.Visible = False
      Parent = lcViewSettingsPageGroup4
      Control = chbDataDrillDown
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object lciDataGroupHiding: TdxLayoutItem
      AlignHorz = ahLeft
      CaptionOptions.Text = 'cxCheckBox2'
      CaptionOptions.Visible = False
      Parent = lcViewSettingsPageGroup2
      Control = chbDataGroupHiding
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object lciDataGroupMoving: TdxLayoutItem
      AlignHorz = ahLeft
      CaptionOptions.Text = 'cxCheckBox3'
      CaptionOptions.Visible = False
      Parent = lcViewSettingsPageGroup2
      Control = chbDataGroupMoving
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object lciOptionsCustomization: TdxLayoutItem
      AlignHorz = ahLeft
      CaptionOptions.Text = 'cxCheckBox4'
      CaptionOptions.Visible = False
      Parent = lcViewSettingsPageGroup3
      Control = chbOptionsCustomization
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object lciSeriesCustomization: TdxLayoutItem
      AlignHorz = ahLeft
      CaptionOptions.Text = 'cxCheckBox5'
      CaptionOptions.Visible = False
      Parent = lcViewSettingsPageGroup3
      Control = chbSeriesCustomization
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object lciAntialiasing: TdxLayoutItem
      AlignHorz = ahLeft
      CaptionOptions.Text = 'cxCheckBox6'
      CaptionOptions.Visible = False
      Parent = lcViewSettingsPageGroup4
      Control = chbAntialiasing
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object lciTransparentCaptions: TdxLayoutItem
      AlignHorz = ahLeft
      CaptionOptions.Text = 'cxCheckBox7'
      CaptionOptions.Visible = False
      Parent = lcViewSettingsPageGroup4
      Control = chbTransparentCaptions
      ControlOptions.ShowBorder = False
      Index = 2
    end
    object lciCustomizeButton: TdxLayoutItem
      AlignHorz = ahLeft
      CaptionOptions.Text = 'cxCheckBox1'
      CaptionOptions.Visible = False
      Parent = lcViewSettingsPageGroup3
      Control = chbCustomizeButton
      ControlOptions.ShowBorder = False
      Index = 2
    end
    object lcViewSettingsPageGroup1: TdxLayoutGroup
      CaptionOptions.Text = 'Hidden Group'
      Parent = lcMainGroup_Root
      SizeOptions.Width = 269
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 1
    end
    object lciDataGroupOptions: TdxLayoutItem
      CaptionOptions.Text = 'cxLabel1'
      CaptionOptions.Visible = False
      Parent = lcViewSettingsPageGroup5
      Control = lbDataGroupOptions
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object lciCustomizationOptions: TdxLayoutItem
      CaptionOptions.Text = 'cxLabel2'
      CaptionOptions.Visible = False
      Parent = lcViewSettingsPageGroup7
      Control = lbCustomizationOptions
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object lciOther: TdxLayoutItem
      CaptionOptions.Text = 'cxLabel1'
      CaptionOptions.Visible = False
      Parent = lcViewSettingsPageGroup9
      Control = lbOther
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object lcViewSettingsPageGroup2: TdxLayoutGroup
      CaptionOptions.Text = 'New Group'
      Offsets.Left = 16
      Parent = lcViewSettingsPageGroup1
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 1
    end
    object lcViewSettingsPageGroup3: TdxLayoutGroup
      CaptionOptions.Text = 'New Group'
      Offsets.Left = 16
      Parent = lcViewSettingsPageGroup1
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 3
    end
    object lcViewSettingsPageGroup4: TdxLayoutGroup
      CaptionOptions.Text = 'New Group'
      Offsets.Left = 16
      Parent = lcViewSettingsPageGroup1
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 5
    end
    object lcViewSettingsPageGroup5: TdxLayoutGroup
      CaptionOptions.Text = 'New Group'
      Parent = lcViewSettingsPageGroup1
      ButtonOptions.Buttons = <>
      Hidden = True
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 0
    end
    object lcViewSettingsPageGroup6: TdxLayoutGroup
      AlignHorz = ahClient
      CaptionOptions.Text = 'New Group'
      Parent = lcViewSettingsPageGroup5
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 1
    end
    object lcViewSettingsPageSeparatorItem1: TdxLayoutSeparatorItem
      AlignVert = avCenter
      CaptionOptions.Text = 'Separator'
      Parent = lcViewSettingsPageGroup6
      SizeOptions.AssignedValues = [sovSizableHorz, sovSizableVert]
      SizeOptions.SizableHorz = False
      SizeOptions.SizableVert = False
      Index = 0
    end
    object lcViewSettingsPageGroup7: TdxLayoutGroup
      CaptionOptions.Text = 'New Group'
      Parent = lcViewSettingsPageGroup1
      ButtonOptions.Buttons = <>
      Hidden = True
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 2
    end
    object lcViewSettingsPageGroup8: TdxLayoutGroup
      AlignHorz = ahClient
      CaptionOptions.Text = 'New Group'
      Parent = lcViewSettingsPageGroup7
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 1
    end
    object lcViewSettingsPageSeparatorItem2: TdxLayoutSeparatorItem
      AlignVert = avCenter
      CaptionOptions.Text = 'Separator'
      Parent = lcViewSettingsPageGroup8
      SizeOptions.AssignedValues = [sovSizableHorz, sovSizableVert]
      SizeOptions.SizableHorz = False
      SizeOptions.SizableVert = False
      Index = 0
    end
    object lcViewSettingsPageGroup9: TdxLayoutGroup
      CaptionOptions.Text = 'New Group'
      Parent = lcViewSettingsPageGroup1
      ButtonOptions.Buttons = <>
      Hidden = True
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 4
    end
    object lcViewSettingsPageGroup10: TdxLayoutGroup
      AlignHorz = ahClient
      CaptionOptions.Text = 'New Group'
      Parent = lcViewSettingsPageGroup9
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 1
    end
    object lcViewSettingsPageSeparatorItem3: TdxLayoutSeparatorItem
      AlignVert = avCenter
      CaptionOptions.Text = 'Separator'
      Parent = lcViewSettingsPageGroup10
      SizeOptions.AssignedValues = [sovSizableHorz, sovSizableVert]
      SizeOptions.SizableHorz = False
      SizeOptions.SizableVert = False
      Index = 0
    end
  end
end
