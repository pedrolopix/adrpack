inherited cxGridWizardLayoutViewOptionsCarouselModePageFrame: TcxGridWizardLayoutViewOptionsCarouselModePageFrame
  inherited lcMain: TdxLayoutControl
    AutoSize = True
    object pnPreviewGrid: TPanel [0]
      Left = 10
      Top = 10
      Width = 345
      Height = 430
      BevelOuter = bvNone
      Caption = 'pnPreviewGrid'
      TabOrder = 0
    end
    object seAnimationInterval: TcxSpinEdit [1]
      Left = 468
      Top = 286
      Properties.Increment = 100.000000000000000000
      Properties.LargeIncrement = 1000.000000000000000000
      Properties.MinValue = 100.000000000000000000
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      TabOrder = 10
      Value = 100
      Width = 75
    end
    object seRadius: TcxSpinEdit [2]
      Left = 468
      Top = 313
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      TabOrder = 11
      Width = 75
    end
    object trbBackgroundRecordAlphaLevel: TcxTrackBar [3]
      Left = 468
      Top = 33
      Properties.Frequency = 10
      Properties.Max = 255
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 2
      Transparent = True
      Height = 30
      Width = 160
    end
    object trbBackgroundRecordStartScale: TcxTrackBar [4]
      Left = 468
      Top = 69
      Properties.Frequency = 5
      Properties.Max = 100
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 3
      Transparent = True
      Height = 30
      Width = 160
    end
    object trbBackgroundRecordEndScale: TcxTrackBar [5]
      Left = 468
      Top = 105
      Properties.Frequency = 5
      Properties.Max = 100
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 4
      Transparent = True
      Height = 30
      Width = 160
    end
    object seRecordCount: TcxSpinEdit [6]
      Left = 468
      Top = 340
      Properties.MinValue = 1.000000000000000000
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      TabOrder = 12
      Value = 1
      Width = 75
    end
    object trbRollAngle: TcxTrackBar [7]
      Left = 468
      Top = 164
      Properties.Frequency = 20
      Properties.Max = 360
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 6
      Transparent = True
      Height = 30
      Width = 160
    end
    object trbPitchAngle: TcxTrackBar [8]
      Left = 468
      Top = 200
      Properties.Frequency = 10
      Properties.Max = 180
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 7
      Transparent = True
      Height = 30
      Width = 141
    end
    object chbAutoPitchAngle: TcxCheckBox [9]
      Left = 468
      Top = 236
      Caption = 'Auto'
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      TabOrder = 8
      Transparent = True
      Width = 117
    end
    object lbBackgroundRecordOptions: TcxLabel [10]
      Left = 361
      Top = 10
      Caption = 'Background record options'
      Style.HotTrack = False
      Transparent = True
    end
    object lbAngleOptions: TcxLabel [11]
      Left = 361
      Top = 141
      Caption = 'Angle options'
      Style.HotTrack = False
      Transparent = True
    end
    object lbOther: TcxLabel [12]
      Left = 361
      Top = 263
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
    object lciAnimationInterval: TdxLayoutItem
      AlignHorz = ahLeft
      CaptionOptions.Text = 'Animation interval'
      Parent = lcCarouselModeSettingsPageGroup4
      Control = seAnimationInterval
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object lciRadius: TdxLayoutItem
      AlignHorz = ahLeft
      CaptionOptions.Text = 'Radius'
      Parent = lcCarouselModeSettingsPageGroup4
      Control = seRadius
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object lciBackgroundRecordAlphaLevel: TdxLayoutItem
      CaptionOptions.Text = 'Alpha level'
      Parent = lcCarouselModeSettingsPageGroup2
      Control = trbBackgroundRecordAlphaLevel
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object lciBackgroundRecordStartScale: TdxLayoutItem
      CaptionOptions.Text = 'Start scale'
      Parent = lcCarouselModeSettingsPageGroup2
      Control = trbBackgroundRecordStartScale
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object lciBackgroundRecordEndScale: TdxLayoutItem
      CaptionOptions.Text = 'End scale'
      Parent = lcCarouselModeSettingsPageGroup2
      Control = trbBackgroundRecordEndScale
      ControlOptions.ShowBorder = False
      Index = 2
    end
    object lciRecordCount: TdxLayoutItem
      AlignHorz = ahLeft
      CaptionOptions.Text = 'Record count'
      Parent = lcCarouselModeSettingsPageGroup4
      Control = seRecordCount
      ControlOptions.ShowBorder = False
      Index = 2
    end
    object lciRollAngle: TdxLayoutItem
      CaptionOptions.Text = 'Roll angle'
      Parent = lcCarouselModeSettingsPageGroup3
      Control = trbRollAngle
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object lciPitchAngle: TdxLayoutItem
      CaptionOptions.Text = 'Pitch angle'
      Parent = lcCarouselModeSettingsPageGroup3
      Control = trbPitchAngle
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object lciAutoPitchAngle: TdxLayoutItem
      AlignHorz = ahLeft
      CaptionOptions.Text = ' '
      Parent = lcCarouselModeSettingsPageGroup3
      Control = chbAutoPitchAngle
      ControlOptions.ShowBorder = False
      Index = 2
    end
    object lcCarouselModeSettingsPageGroup1: TdxLayoutGroup
      CaptionOptions.Text = 'Hidden Group'
      Offsets.Right = 2
      Parent = lcMainGroup_Root
      SizeOptions.Width = 267
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 1
    end
    object lciBackgroundRecordOptions: TdxLayoutItem
      CaptionOptions.Text = 'cxLabel1'
      CaptionOptions.Visible = False
      Parent = lcCarouselModeSettingsPageGroup5
      Control = lbBackgroundRecordOptions
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object lciAngleOptions: TdxLayoutItem
      CaptionOptions.Text = 'cxLabel2'
      CaptionOptions.Visible = False
      Parent = lcCarouselModeSettingsPageGroup7
      Control = lbAngleOptions
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object lciOther: TdxLayoutItem
      CaptionOptions.Text = 'cxLabel1'
      CaptionOptions.Visible = False
      Parent = lcCarouselModeSettingsPageGroup9
      Control = lbOther
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object lcCarouselModeSettingsPageGroup2: TdxLayoutGroup
      CaptionOptions.Text = 'New Group'
      Offsets.Left = 16
      Parent = lcCarouselModeSettingsPageGroup1
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 1
    end
    object lcCarouselModeSettingsPageGroup3: TdxLayoutGroup
      CaptionOptions.Text = 'New Group'
      Offsets.Left = 16
      Parent = lcCarouselModeSettingsPageGroup1
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 3
    end
    object lcCarouselModeSettingsPageGroup4: TdxLayoutGroup
      CaptionOptions.Text = 'New Group'
      Offsets.Left = 16
      Parent = lcCarouselModeSettingsPageGroup1
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 5
    end
    object lcCarouselModeSettingsPageGroup5: TdxLayoutGroup
      CaptionOptions.Text = 'New Group'
      Parent = lcCarouselModeSettingsPageGroup1
      ButtonOptions.Buttons = <>
      Hidden = True
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 0
    end
    object lcCarouselModeSettingsPageGroup6: TdxLayoutGroup
      AlignHorz = ahClient
      CaptionOptions.Text = 'New Group'
      Parent = lcCarouselModeSettingsPageGroup5
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 1
    end
    object lcCarouselModeSettingsPageSeparatorItem1: TdxLayoutSeparatorItem
      AlignVert = avCenter
      CaptionOptions.Text = 'Separator'
      Parent = lcCarouselModeSettingsPageGroup6
      SizeOptions.AssignedValues = [sovSizableHorz, sovSizableVert]
      SizeOptions.SizableHorz = False
      SizeOptions.SizableVert = False
      Index = 0
    end
    object lcCarouselModeSettingsPageGroup7: TdxLayoutGroup
      CaptionOptions.Text = 'New Group'
      Parent = lcCarouselModeSettingsPageGroup1
      ButtonOptions.Buttons = <>
      Hidden = True
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 2
    end
    object lcCarouselModeSettingsPageGroup8: TdxLayoutGroup
      AlignHorz = ahClient
      CaptionOptions.Text = 'New Group'
      Parent = lcCarouselModeSettingsPageGroup7
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 1
    end
    object lcCarouselModeSettingsPageSeparatorItem2: TdxLayoutSeparatorItem
      AlignVert = avCenter
      CaptionOptions.Text = 'Separator'
      Parent = lcCarouselModeSettingsPageGroup8
      SizeOptions.AssignedValues = [sovSizableHorz, sovSizableVert]
      SizeOptions.SizableHorz = False
      SizeOptions.SizableVert = False
      Index = 0
    end
    object lcCarouselModeSettingsPageGroup9: TdxLayoutGroup
      CaptionOptions.Text = 'New Group'
      Parent = lcCarouselModeSettingsPageGroup1
      ButtonOptions.Buttons = <>
      Hidden = True
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 4
    end
    object lcCarouselModeSettingsPageGroup10: TdxLayoutGroup
      AlignHorz = ahClient
      CaptionOptions.Text = 'New Group'
      Parent = lcCarouselModeSettingsPageGroup9
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 1
    end
    object lcCarouselModeSettingsPageSeparatorItem3: TdxLayoutSeparatorItem
      AlignVert = avCenter
      CaptionOptions.Text = 'Separator'
      Parent = lcCarouselModeSettingsPageGroup10
      SizeOptions.AssignedValues = [sovSizableHorz, sovSizableVert]
      SizeOptions.SizableHorz = False
      SizeOptions.SizableVert = False
      Index = 0
    end
  end
end
