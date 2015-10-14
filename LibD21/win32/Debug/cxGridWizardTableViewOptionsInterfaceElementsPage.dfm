inherited cxGridWizardTableViewOptionsInterfaceElementsPageFrame: TcxGridWizardTableViewOptionsInterfaceElementsPageFrame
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
    object lbInterfaceElements: TcxLabel [1]
      Left = 361
      Top = 10
      Caption = 'Interface elements'
      Style.HotTrack = False
      Transparent = True
    end
    object chbFooter: TcxCheckBox [2]
      Left = 377
      Top = 56
      Caption = 'Footer'
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 3
      Transparent = True
      Width = 253
    end
    object chbGroupBox: TcxCheckBox [3]
      Left = 377
      Top = 129
      Caption = 'Group box'
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 6
      Transparent = True
      Width = 253
    end
    object chbHeader: TcxCheckBox [4]
      Left = 377
      Top = 33
      Caption = 'Header'
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 2
      Transparent = True
      Width = 253
    end
    object chbIndicator: TcxCheckBox [5]
      Left = 377
      Top = 175
      Caption = 'Indicator'
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 8
      Transparent = True
      OnClick = chbIndicatorClick
      Width = 253
    end
    object chbNavigator: TcxCheckBox [6]
      Left = 377
      Top = 244
      Caption = 'Navigator'
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 11
      Transparent = True
      Width = 253
    end
    object chbNewItemRow: TcxCheckBox [7]
      Left = 377
      Top = 152
      Caption = 'New item row'
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 7
      Transparent = True
      Width = 253
    end
    object lbGridLines: TcxLabel [8]
      Left = 361
      Top = 317
      Caption = 'Grid lines'
      Style.HotTrack = False
      Transparent = True
    end
    object chbHorizontal: TcxCheckBox [9]
      Left = 377
      Top = 340
      Caption = 'Horizontal'
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 15
      Transparent = True
      Width = 253
    end
    object chbVertical: TcxCheckBox [10]
      Left = 377
      Top = 363
      Caption = 'Vertical'
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 16
      Transparent = True
      Width = 253
    end
    object chbPreview: TcxCheckBox [11]
      Left = 377
      Top = 267
      Caption = 'Preview column'
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 12
      Transparent = True
      OnClick = chbPreviewClick
      Width = 253
    end
    object cbPreviewColumn: TcxComboBox [12]
      Tag = -1
      Left = 395
      Top = 290
      Properties.DropDownListStyle = lsFixedList
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      Style.TransparentBorder = True
      TabOrder = 13
      Width = 235
    end
    object chbColumnsQuickCustomization: TcxCheckBox [13]
      Left = 377
      Top = 221
      Caption = 'Columns quick customization'
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 10
      Transparent = True
      Width = 253
    end
    object chbBandsQuickCustomization: TcxCheckBox [14]
      Left = 377
      Top = 198
      Caption = 'Bands quick customization'
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 9
      Transparent = True
      Width = 253
    end
    object chbGroupFooter: TcxCheckBox [15]
      Left = 377
      Top = 79
      Caption = 'Group Footer'
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 4
      OnClick = chbGroupFooterClick
      Width = 253
    end
    object cbGroupFooterMode: TcxComboBox [16]
      Tag = -1
      Left = 395
      Top = 102
      Properties.DropDownListStyle = lsFixedList
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      Style.TransparentBorder = True
      TabOrder = 5
      Width = 235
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
    object lcInterfaceElementsPageGroup1: TdxLayoutGroup
      CaptionOptions.Text = 'Hidden Group'
      Parent = lcMainGroup_Root
      SizeOptions.Width = 269
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 1
    end
    object lciInterfaceElements: TdxLayoutItem
      CaptionOptions.Text = 'cxLabel1'
      CaptionOptions.Visible = False
      Parent = lcInterfaceElementsPageGroup5
      Control = lbInterfaceElements
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object lciFooter: TdxLayoutItem
      AlignHorz = ahLeft
      CaptionOptions.Text = 'cxCheckBox1'
      CaptionOptions.Visible = False
      Parent = lcInterfaceElementsPageGroup3
      Control = chbFooter
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object lciGroupBox: TdxLayoutItem
      AlignHorz = ahLeft
      CaptionOptions.Text = 'cxCheckBox2'
      CaptionOptions.Visible = False
      Parent = lcInterfaceElementsPageGroup3
      Control = chbGroupBox
      ControlOptions.ShowBorder = False
      Index = 4
    end
    object lciHeader: TdxLayoutItem
      AlignHorz = ahLeft
      CaptionOptions.Text = 'cxCheckBox3'
      CaptionOptions.Visible = False
      Parent = lcInterfaceElementsPageGroup3
      Control = chbHeader
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object lciIndicator: TdxLayoutItem
      AlignHorz = ahLeft
      CaptionOptions.Text = 'cxCheckBox4'
      CaptionOptions.Visible = False
      Parent = lcInterfaceElementsPageGroup3
      Control = chbIndicator
      ControlOptions.ShowBorder = False
      Index = 6
    end
    object lciNavigator: TdxLayoutItem
      AlignHorz = ahLeft
      CaptionOptions.Text = 'cxCheckBox5'
      CaptionOptions.Visible = False
      Parent = lcInterfaceElementsPageGroup3
      Control = chbNavigator
      ControlOptions.ShowBorder = False
      Index = 9
    end
    object lciNewItemRow: TdxLayoutItem
      AlignHorz = ahLeft
      CaptionOptions.Text = 'cxCheckBox6'
      CaptionOptions.Visible = False
      Parent = lcInterfaceElementsPageGroup3
      Control = chbNewItemRow
      ControlOptions.ShowBorder = False
      Index = 5
    end
    object lciGridLines: TdxLayoutItem
      CaptionOptions.Text = 'cxLabel1'
      CaptionOptions.Visible = False
      Parent = lcInterfaceElementsPageGroup7
      Control = lbGridLines
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object lciHorizontal: TdxLayoutItem
      AlignHorz = ahLeft
      CaptionOptions.Text = 'cxCheckBox1'
      CaptionOptions.Visible = False
      Parent = lcInterfaceElementsPageGroup4
      Control = chbHorizontal
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object lciVertical: TdxLayoutItem
      AlignHorz = ahLeft
      CaptionOptions.Text = 'cxCheckBox2'
      CaptionOptions.Visible = False
      Parent = lcInterfaceElementsPageGroup4
      Control = chbVertical
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object lciPreview: TdxLayoutItem
      CaptionOptions.Text = 'cxCheckBox1'
      CaptionOptions.Visible = False
      Parent = lcInterfaceElementsPageGroup2
      Control = chbPreview
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object lciPreviewColumn: TdxLayoutItem
      CaptionOptions.Layout = clTop
      Offsets.Left = 18
      Parent = lcInterfaceElementsPageGroup3
      Control = cbPreviewColumn
      ControlOptions.ShowBorder = False
      Index = 11
    end
    object lcInterfaceElementsPageGroup2: TdxLayoutGroup
      CaptionOptions.Text = 'Hidden Group'
      Parent = lcInterfaceElementsPageGroup3
      ButtonOptions.Buttons = <>
      Hidden = True
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 10
    end
    object lcInterfaceElementsPageGroup3: TdxLayoutGroup
      CaptionOptions.Text = 'New Group'
      Offsets.Left = 16
      Parent = lcInterfaceElementsPageGroup1
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 1
    end
    object lcInterfaceElementsPageGroup4: TdxLayoutGroup
      CaptionOptions.Text = 'New Group'
      Offsets.Left = 16
      Parent = lcInterfaceElementsPageGroup1
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 3
    end
    object lcInterfaceElementsPageGroup5: TdxLayoutGroup
      CaptionOptions.Text = 'New Group'
      Parent = lcInterfaceElementsPageGroup1
      ButtonOptions.Buttons = <>
      Hidden = True
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 0
    end
    object lcInterfaceElementsPageGroup6: TdxLayoutGroup
      AlignHorz = ahClient
      CaptionOptions.Text = 'New Group'
      Parent = lcInterfaceElementsPageGroup5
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
      CaptionOptions.Text = 'New Group'
      Parent = lcInterfaceElementsPageGroup1
      ButtonOptions.Buttons = <>
      Hidden = True
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 2
    end
    object lcInterfaceElementsPageGroup8: TdxLayoutGroup
      AlignHorz = ahClient
      CaptionOptions.Text = 'New Group'
      Parent = lcInterfaceElementsPageGroup7
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 1
    end
    object lcInterfaceElementsPageSeparatorItem2: TdxLayoutSeparatorItem
      AlignVert = avCenter
      CaptionOptions.Text = 'Separator'
      Parent = lcInterfaceElementsPageGroup8
      SizeOptions.AssignedValues = [sovSizableHorz, sovSizableVert]
      SizeOptions.SizableHorz = False
      SizeOptions.SizableVert = False
      Index = 0
    end
    object lciColumnsQuickCustomization: TdxLayoutItem
      AlignHorz = ahLeft
      CaptionOptions.Text = 'cxCheckBox1'
      CaptionOptions.Visible = False
      Parent = lcInterfaceElementsPageGroup3
      Control = chbColumnsQuickCustomization
      ControlOptions.ShowBorder = False
      Index = 8
    end
    object lciBandsQuickCustomization: TdxLayoutItem
      AlignHorz = ahLeft
      CaptionOptions.Text = 'cxCheckBox1'
      CaptionOptions.Visible = False
      Parent = lcInterfaceElementsPageGroup3
      Control = chbBandsQuickCustomization
      ControlOptions.ShowBorder = False
      Index = 7
    end
    object lcMainItem1: TdxLayoutItem
      CaptionOptions.Visible = False
      Parent = lcInterfaceElementsPageGroup3
      Control = chbGroupFooter
      ControlOptions.ShowBorder = False
      Index = 2
    end
    object lciGroupFooter: TdxLayoutItem
      Offsets.Left = 18
      Parent = lcInterfaceElementsPageGroup3
      Control = cbGroupFooterMode
      ControlOptions.ShowBorder = False
      Index = 3
    end
  end
end
