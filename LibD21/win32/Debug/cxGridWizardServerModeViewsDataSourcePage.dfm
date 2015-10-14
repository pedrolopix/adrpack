inherited cxGridWizardServerModeViewsDataSourcePageFrame: TcxGridWizardServerModeViewsDataSourcePageFrame
  inherited lcMain: TdxLayoutControl
    AutoSize = True
    CustomizeFormTabbedView = True
    object cbDataSource: TcxComboBox [0]
      Left = 28
      Top = 33
      Properties.DropDownListStyle = lsFixedList
      Properties.OnChange = cbDataSourcePropertiesChange
      Style.HotTrack = False
      TabOrder = 1
      Width = 215
    end
    object btnTestConnection: TcxButton [1]
      Left = 28
      Top = 60
      Width = 215
      Height = 25
      Caption = 'Test connection'
      TabOrder = 2
      OnClick = btnTestConnectionClick
    end
    object lbDataSource: TcxLabel [2]
      Left = 28
      Top = 10
      Caption = 'Data Source:'
      Style.HotTrack = False
      Transparent = True
    end
    inherited lcMainGroup_Root: TdxLayoutGroup
      Index = -1
    end
    object lciDataSource: TdxLayoutItem
      AlignHorz = ahLeft
      Parent = lcgCommonGroup
      Control = cbDataSource
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object lcgCommonGroup: TdxLayoutGroup
      CaptionOptions.Text = 'New Group'
      Offsets.Left = 18
      Parent = lcMainGroup_Root
      ButtonOptions.Buttons = <>
      Hidden = True
      ShowBorder = False
      Index = 0
    end
    object lciTestConnection: TdxLayoutItem
      AlignHorz = ahLeft
      CaptionOptions.Text = 'cxButton1'
      CaptionOptions.Visible = False
      Parent = lcgCommonGroup
      Control = btnTestConnection
      ControlOptions.ShowBorder = False
      Index = 2
    end
    object lcMainItem1: TdxLayoutItem
      CaptionOptions.Text = 'cxLabel1'
      CaptionOptions.Visible = False
      Parent = lcgCommonGroup
      Control = lbDataSource
      ControlOptions.ShowBorder = False
      Index = 0
    end
  end
end
