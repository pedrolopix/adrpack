inherited cxGridWizardCardViewOptionsSizingPageFrame: TcxGridWizardCardViewOptionsSizingPageFrame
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
    object chbCardAutoWidth: TcxCheckBox [1]
      Left = 377
      Top = 125
      Caption = 'Card auto width'
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 6
      Transparent = True
      Width = 253
    end
    object chbCellAutoHeight: TcxCheckBox [2]
      Left = 377
      Top = 33
      Caption = 'Cell auto height'
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 2
      Transparent = True
      Width = 253
    end
    object chbRowCaptionAutoHeight: TcxCheckBox [3]
      Left = 377
      Top = 79
      Caption = 'Row caption auto height'
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 4
      Transparent = True
      Width = 253
    end
    object chbCardSizing: TcxCheckBox [4]
      Left = 377
      Top = 171
      Caption = 'Card sizing'
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 8
      Transparent = True
      Width = 253
    end
    object lbAutoSizingOptions: TcxLabel [5]
      Left = 361
      Top = 10
      Caption = 'Auto Sizing Options'
      Style.HotTrack = False
    end
    object lbManualSizingOptions: TcxLabel [6]
      Left = 361
      Top = 148
      Caption = 'Manual Sizing Options'
      Style.HotTrack = False
    end
    object chbCellEndEllipsis: TcxCheckBox [7]
      Left = 377
      Top = 56
      Caption = 'Cell end ellipsis'
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 3
      Transparent = True
      Width = 253
    end
    object chbRowCaptionEndEllipsis: TcxCheckBox [8]
      Left = 377
      Top = 102
      Caption = 'Row caption end ellipsis'
      Properties.OnChange = RefreshPreviewGrid
      Style.HotTrack = False
      Style.TransparentBorder = False
      TabOrder = 5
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
    object lciCardAutoWidth: TdxLayoutItem
      CaptionOptions.Text = 'cxCheckBox1'
      CaptionOptions.Visible = False
      Offsets.Left = 16
      Parent = lciSizingPageGroup1
      Control = chbCardAutoWidth
      ControlOptions.ShowBorder = False
      Index = 4
    end
    object lciCellAutoHeight: TdxLayoutItem
      CaptionOptions.Text = 'cxCheckBox2'
      CaptionOptions.Visible = False
      Offsets.Left = 16
      Parent = lciSizingPageGroup1
      Control = chbCellAutoHeight
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object lciRowCaptionAutoHeight: TdxLayoutItem
      CaptionOptions.Text = 'cxCheckBox3'
      CaptionOptions.Visible = False
      Offsets.Left = 16
      Parent = lciSizingPageGroup1
      Control = chbRowCaptionAutoHeight
      ControlOptions.ShowBorder = False
      Index = 2
    end
    object lciCardSizing: TdxLayoutItem
      CaptionOptions.Text = 'cxCheckBox4'
      CaptionOptions.Visible = False
      Offsets.Left = 16
      Parent = lcMainGroup7
      Control = chbCardSizing
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object lciSizingPageGroup1: TdxLayoutGroup
      CaptionOptions.Text = 'Hidden Group'
      Parent = lcMainGroup3
      SizeOptions.Width = 269
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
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
    object lcMainItem1: TdxLayoutItem
      CaptionOptions.Text = 'cxLabel1'
      CaptionOptions.Visible = False
      Parent = lcMainGroup2
      Control = lbAutoSizingOptions
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object lcMainGroup3: TdxLayoutGroup
      CaptionOptions.Text = 'Hidden Group'
      Parent = lcMainGroup4
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 0
    end
    object lcMainItem2: TdxLayoutItem
      CaptionOptions.Visible = False
      Parent = lcMainGroup6
      Control = lbManualSizingOptions
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object lcMainGroup4: TdxLayoutGroup
      CaptionOptions.Text = 'Hidden Group'
      Parent = lcMainGroup7
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 0
    end
    object lcMainGroup2: TdxLayoutGroup
      CaptionOptions.Text = 'Hidden Group'
      Parent = lcMainGroup3
      ButtonOptions.Buttons = <>
      Hidden = True
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 0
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
    object lcMainGroup5: TdxLayoutGroup
      AlignHorz = ahClient
      CaptionOptions.Text = 'New Group'
      CaptionOptions.Visible = False
      Parent = lcMainGroup6
      ButtonOptions.Buttons = <>
      ShowBorder = False
      Index = 1
    end
    object lcMainGroup6: TdxLayoutGroup
      CaptionOptions.Text = 'Hidden Group'
      Parent = lcMainGroup4
      ButtonOptions.Buttons = <>
      Hidden = True
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 1
    end
    object lcMainSeparatorItem2: TdxLayoutSeparatorItem
      AlignVert = avCenter
      CaptionOptions.Text = 'Separator'
      Parent = lcMainGroup5
      SizeOptions.AssignedValues = [sovSizableHorz, sovSizableVert]
      SizeOptions.SizableHorz = False
      SizeOptions.SizableVert = False
      Index = 0
    end
    object lcMainGroup7: TdxLayoutGroup
      CaptionOptions.Text = 'Hidden Group'
      Parent = lcMainGroup_Root
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 1
    end
    object lcCellEndEllipsis: TdxLayoutItem
      CaptionOptions.Visible = False
      Offsets.Left = 16
      Parent = lciSizingPageGroup1
      Control = chbCellEndEllipsis
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object lcRowCaptionEndEllipsis: TdxLayoutItem
      CaptionOptions.Visible = False
      Offsets.Left = 16
      Parent = lciSizingPageGroup1
      Control = chbRowCaptionEndEllipsis
      ControlOptions.ShowBorder = False
      Index = 3
    end
  end
end
