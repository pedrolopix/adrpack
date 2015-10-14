inherited cxGridWizardLayoutViewOptionsViewSettingsPageFrame: TcxGridWizardLayoutViewOptionsViewSettingsPageFrame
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
    object chbCenterRecords: TcxCheckBox [1]
      Left = 447
      Top = 183
      Caption = 'Center records'
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 8
      Transparent = True
      Width = 250
    end
    object lbSingleRecordStretch: TcxLabel [2]
      Left = 431
      Top = 206
      Caption = 'Single record stretch'
      Style.HotTrack = False
      Transparent = True
    end
    object lbViewMode: TcxLabel [3]
      Left = 431
      Top = 10
      Caption = 'View mode'
      Style.HotTrack = False
      Transparent = True
    end
    object rbNone: TcxRadioButton [4]
      Left = 447
      Top = 229
      Width = 250
      Height = 17
      Caption = 'None'
      TabOrder = 10
      OnClick = RefreshPreviewGrid
      Transparent = True
    end
    object rbHorizontal: TcxRadioButton [5]
      Left = 447
      Top = 252
      Width = 250
      Height = 17
      Caption = 'Horizontal'
      TabOrder = 11
      OnClick = RefreshPreviewGrid
      Transparent = True
    end
    object rbVertical: TcxRadioButton [6]
      Left = 447
      Top = 275
      Width = 250
      Height = 17
      Caption = 'Vertical'
      TabOrder = 12
      OnClick = RefreshPreviewGrid
      Transparent = True
    end
    object rbClient: TcxRadioButton [7]
      Left = 447
      Top = 298
      Width = 250
      Height = 17
      Caption = 'Client'
      TabOrder = 13
      OnClick = RefreshPreviewGrid
      Transparent = True
    end
    object rbSingleRecord: TcxRadioButton [8]
      Left = 447
      Top = 33
      Width = 250
      Height = 17
      Caption = 'Single record'
      TabOrder = 2
      OnClick = RefreshPreviewGrid
      GroupIndex = 1
      Transparent = True
    end
    object rbSingleRow: TcxRadioButton [9]
      Left = 447
      Top = 56
      Width = 250
      Height = 17
      Caption = 'Single row'
      TabOrder = 3
      OnClick = RefreshPreviewGrid
      GroupIndex = 1
      Transparent = True
    end
    object rbMultiRow: TcxRadioButton [10]
      Left = 447
      Top = 79
      Width = 250
      Height = 17
      Caption = 'Multi row'
      TabOrder = 4
      OnClick = RefreshPreviewGrid
      GroupIndex = 1
      Transparent = True
    end
    object rbSingleColumn: TcxRadioButton [11]
      Left = 447
      Top = 102
      Width = 250
      Height = 17
      Caption = 'Single column'
      TabOrder = 5
      OnClick = RefreshPreviewGrid
      GroupIndex = 1
      Transparent = True
    end
    object rbMultiColumn: TcxRadioButton [12]
      Left = 447
      Top = 125
      Width = 250
      Height = 17
      Caption = 'Multi column'
      TabOrder = 6
      OnClick = RefreshPreviewGrid
      GroupIndex = 1
      Transparent = True
    end
    object rbCarousel: TcxRadioButton [13]
      Left = 447
      Top = 148
      Width = 250
      Height = 17
      Caption = 'Carousel'
      TabOrder = 7
      OnClick = RefreshPreviewGrid
      GroupIndex = 1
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
    object lciCenterRecords: TdxLayoutItem
      AlignHorz = ahLeft
      CaptionOptions.Text = 'cxCheckBox1'
      CaptionOptions.Visible = False
      Parent = lcViewSettingsPageGroup3
      Control = chbCenterRecords
      ControlOptions.ShowBorder = False
      Index = 7
    end
    object lcViewSettingsPageGroup1: TdxLayoutGroup
      CaptionOptions.Text = 'Hidden Group'
      Parent = lcMainGroup1
      SizeOptions.Width = 269
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 0
    end
    object lciSingleRecordStretch: TdxLayoutItem
      CaptionOptions.Text = 'cxLabel1'
      CaptionOptions.Visible = False
      Parent = lcViewSettingsPageGroup4
      Control = lbSingleRecordStretch
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object lciViewMode: TdxLayoutItem
      CaptionOptions.Text = 'cxLabel2'
      CaptionOptions.Visible = False
      Parent = lcViewSettingsPageGroup6
      Control = lbViewMode
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object lciNone: TdxLayoutItem
      AlignHorz = ahLeft
      CaptionOptions.Text = 'cxRadioButton1'
      CaptionOptions.Visible = False
      Parent = lcViewSettingsPageGroup2
      Control = rbNone
      ControlOptions.AutoColor = True
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object lciHorizontal: TdxLayoutItem
      AlignHorz = ahLeft
      CaptionOptions.Text = 'cxRadioButton2'
      CaptionOptions.Visible = False
      Parent = lcViewSettingsPageGroup2
      Control = rbHorizontal
      ControlOptions.AutoColor = True
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object lciVertical: TdxLayoutItem
      AlignHorz = ahLeft
      CaptionOptions.Text = 'cxRadioButton3'
      CaptionOptions.Visible = False
      Parent = lcViewSettingsPageGroup2
      Control = rbVertical
      ControlOptions.AutoColor = True
      ControlOptions.ShowBorder = False
      Index = 2
    end
    object lciClient: TdxLayoutItem
      AlignHorz = ahLeft
      CaptionOptions.Text = 'cxRadioButton4'
      CaptionOptions.Visible = False
      Parent = lcViewSettingsPageGroup2
      Control = rbClient
      ControlOptions.AutoColor = True
      ControlOptions.ShowBorder = False
      Index = 3
    end
    object lciSingleRecord: TdxLayoutItem
      AlignHorz = ahLeft
      CaptionOptions.Text = 'cxRadioButton1'
      CaptionOptions.Visible = False
      Parent = lcViewSettingsPageGroup3
      Control = rbSingleRecord
      ControlOptions.AutoColor = True
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object lciSingleRow: TdxLayoutItem
      AlignHorz = ahLeft
      CaptionOptions.Text = 'cxRadioButton2'
      CaptionOptions.Visible = False
      Parent = lcViewSettingsPageGroup3
      Control = rbSingleRow
      ControlOptions.AutoColor = True
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object lciMultiRow: TdxLayoutItem
      AlignHorz = ahLeft
      CaptionOptions.Text = 'cxRadioButton3'
      CaptionOptions.Visible = False
      Parent = lcViewSettingsPageGroup3
      Control = rbMultiRow
      ControlOptions.AutoColor = True
      ControlOptions.ShowBorder = False
      Index = 2
    end
    object lciSingleColumn: TdxLayoutItem
      AlignHorz = ahLeft
      CaptionOptions.Text = 'cxRadioButton4'
      CaptionOptions.Visible = False
      Parent = lcViewSettingsPageGroup3
      Control = rbSingleColumn
      ControlOptions.AutoColor = True
      ControlOptions.ShowBorder = False
      Index = 3
    end
    object lciMultiColumn: TdxLayoutItem
      AlignHorz = ahLeft
      CaptionOptions.Text = 'cxRadioButton5'
      CaptionOptions.Visible = False
      Parent = lcViewSettingsPageGroup3
      Control = rbMultiColumn
      ControlOptions.AutoColor = True
      ControlOptions.ShowBorder = False
      Index = 4
    end
    object lciCarousel: TdxLayoutItem
      AlignHorz = ahLeft
      CaptionOptions.Text = 'cxRadioButton6'
      CaptionOptions.Visible = False
      Parent = lcViewSettingsPageGroup3
      Control = rbCarousel
      ControlOptions.AutoColor = True
      ControlOptions.ShowBorder = False
      Index = 5
    end
    object lcViewSettingsPageGroup2: TdxLayoutGroup
      CaptionOptions.Text = 'New Group'
      Offsets.Left = 16
      Parent = lcMainGroup1
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 2
    end
    object lcViewSettingsPageGroup3: TdxLayoutGroup
      CaptionOptions.Text = 'New Group'
      Offsets.Left = 16
      Parent = lcViewSettingsPageGroup1
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 1
    end
    object lcViewSettingsPageGroup4: TdxLayoutGroup
      CaptionOptions.Text = 'New Group'
      Parent = lcMainGroup1
      ButtonOptions.Buttons = <>
      Hidden = True
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 1
    end
    object lcViewSettingsPageGroup5: TdxLayoutGroup
      AlignHorz = ahClient
      CaptionOptions.Text = 'New Group'
      Parent = lcViewSettingsPageGroup4
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 1
    end
    object lcViewSettingsPageSeparatorItem1: TdxLayoutSeparatorItem
      AlignVert = avCenter
      CaptionOptions.Text = 'Separator'
      Parent = lcViewSettingsPageGroup5
      SizeOptions.AssignedValues = [sovSizableHorz, sovSizableVert]
      SizeOptions.SizableHorz = False
      SizeOptions.SizableVert = False
      Index = 0
    end
    object lcViewSettingsPageGroup6: TdxLayoutGroup
      CaptionOptions.Text = 'New Group'
      Parent = lcViewSettingsPageGroup1
      ButtonOptions.Buttons = <>
      Hidden = True
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 0
    end
    object lcViewSettingsPageGroup7: TdxLayoutGroup
      AlignHorz = ahClient
      CaptionOptions.Text = 'New Group'
      Parent = lcViewSettingsPageGroup6
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 1
    end
    object lcViewSettingsPageSeparatorItem2: TdxLayoutSeparatorItem
      AlignVert = avCenter
      CaptionOptions.Text = 'Separator'
      Parent = lcViewSettingsPageGroup7
      SizeOptions.AssignedValues = [sovSizableHorz, sovSizableVert]
      SizeOptions.SizableHorz = False
      SizeOptions.SizableVert = False
      Index = 0
    end
    object lcMainSeparatorItem1: TdxLayoutSeparatorItem
      CaptionOptions.Text = 'Separator'
      Parent = lcViewSettingsPageGroup3
      SizeOptions.AssignedValues = [sovSizableHorz, sovSizableVert]
      SizeOptions.SizableHorz = False
      SizeOptions.SizableVert = False
      Index = 6
    end
    object lcMainGroup1: TdxLayoutGroup
      CaptionOptions.Text = 'Hidden Group'
      Parent = lcMainGroup_Root
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 1
    end
  end
end
