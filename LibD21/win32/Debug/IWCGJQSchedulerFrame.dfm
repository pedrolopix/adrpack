object IWCGJQSchedulerFrame: TIWCGJQSchedulerFrame
  Left = 0
  Top = 0
  Width = 555
  Height = 356
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  ParentFont = False
  TabOrder = 0
  object IWFrameRegion: TIWCGJQDialog
    Left = 0
    Top = 0
    Width = 555
    Height = 356
    Version = '1.0'
    Align = alClient
    ZIndex = 9999
    JQDialogOptions.Height = 356
    JQDialogOptions.Modal = True
    JQDialogOptions.Title = 'Manage the Calendar'
    JQDialogOptions.Width = 555
    JQDialogOptions.zIndex = 9999
    JQDialogOptions.Buttons = <
      item
        Text = 'Apply'
        Icons.Primary = 'ui-icon-check'
        Label_ = 'Apply'
        OnClick.OnEvent = IWFrameRegionJQDialogOptionsButtonApplyClick
      end
      item
        Text = 'Save'
        Icons.Primary = 'ui-icon-disk'
        Label_ = 'Save'
        OnClick.OnEvent = IWFrameRegionJQDialogOptionsButtonSaveClick
      end
      item
        Text = 'Close'
        Icons.Primary = 'ui-icon-close'
        Label_ = 'Close'
        OnClick.OnEvent = IWFrameRegionJQDialogOptionsButtonCloseClick
      end>
    JQDialogOptions.OnClose.OnEvent = IWFrameRegionJQDialogOptionsClose
    ActiveControl = edSubject
    DesignSize = (
      555
      356)
    object lblSubject: TIWCGJQLabel
      Left = 24
      Top = 24
      Width = 52
      Height = 16
      Cursor = crAuto
      ParentShowHint = False
      ShowHint = True
      ZIndex = 0
      RenderSize = True
      Alignment = taLeftJustify
      BGColor = clNone
      Font.Color = clNone
      Font.Size = 10
      Font.Style = []
      NoWrap = False
      ConvertSpaces = False
      HasTabOrder = False
      FriendlyName = 'lblSubject'
      Caption = 'Subject:'
      RawText = False
    end
    object lblStart: TIWCGJQLabel
      Left = 24
      Top = 56
      Width = 72
      Height = 16
      Cursor = crAuto
      ParentShowHint = False
      ShowHint = True
      ZIndex = 0
      RenderSize = True
      Alignment = taLeftJustify
      BGColor = clNone
      Font.Color = clNone
      Font.Size = 10
      Font.Style = []
      NoWrap = False
      ConvertSpaces = False
      HasTabOrder = False
      FriendlyName = 'Start Time'
      Caption = 'Start Time:'
      RawText = False
    end
    object lblEnd: TIWCGJQLabel
      Left = 24
      Top = 88
      Width = 64
      Height = 16
      Cursor = crAuto
      ParentShowHint = False
      ShowHint = True
      ZIndex = 0
      RenderSize = True
      Alignment = taLeftJustify
      BGColor = clNone
      Font.Color = clNone
      Font.Size = 10
      Font.Style = []
      NoWrap = False
      ConvertSpaces = False
      HasTabOrder = False
      FriendlyName = 'End Time'
      Caption = 'End Time:'
      RawText = False
    end
    object lblLocation: TIWCGJQLabel
      Left = 24
      Top = 120
      Width = 57
      Height = 16
      Cursor = crAuto
      ParentShowHint = False
      ShowHint = True
      ZIndex = 0
      RenderSize = True
      Alignment = taLeftJustify
      BGColor = clNone
      Font.Color = clNone
      Font.Size = 10
      Font.Style = []
      NoWrap = False
      ConvertSpaces = False
      HasTabOrder = False
      FriendlyName = 'Location'
      Caption = 'Location:'
      RawText = False
    end
    object lblParticipants: TIWCGJQLabel
      Left = 24
      Top = 152
      Width = 78
      Height = 16
      Cursor = crAuto
      ParentShowHint = False
      ShowHint = True
      ZIndex = 0
      RenderSize = True
      Alignment = taLeftJustify
      BGColor = clNone
      Font.Color = clNone
      Font.Size = 10
      Font.Style = []
      NoWrap = False
      ConvertSpaces = False
      HasTabOrder = False
      FriendlyName = 'Participants'
      Caption = 'Participants:'
      RawText = False
    end
    object lblColorIndex: TIWCGJQLabel
      Left = 432
      Top = 88
      Width = 38
      Height = 16
      Cursor = crAuto
      ParentShowHint = False
      ShowHint = True
      ZIndex = 0
      RenderSize = True
      Alignment = taLeftJustify
      BGColor = clNone
      Font.Color = clNone
      Font.Size = 10
      Font.Style = []
      NoWrap = False
      ConvertSpaces = False
      HasTabOrder = False
      FriendlyName = 'Color'
      Caption = 'Color:'
      RawText = False
    end
    object edEndDate: TIWCGJQDatePicker
      Left = 104
      Top = 88
      Width = 121
      Height = 21
      TabOrder = 5
      Version = '1.0'
      ZIndex = 11000
      JQDatePickerOptions.DateFormat = 'mm/dd/yyyy'
    end
    object edEndTime: TIWCGJQTimePicker
      Left = 240
      Top = 88
      Width = 65
      Height = 21
      TabOrder = 6
      Version = '1.0'
      ZIndex = 11000
      JQTimePickerOptions.MyPosition = 'center center'
      Time = 41354.674042962960000000
    end
    object edStartDate: TIWCGJQDatePicker
      Left = 104
      Top = 56
      Width = 121
      Height = 21
      TabOrder = 1
      Version = '1.0'
      ZIndex = 11000
      JQDatePickerOptions.DateFormat = 'mm/dd/yyyy'
    end
    object edStartTime: TIWCGJQTimePicker
      Left = 240
      Top = 56
      Width = 65
      Height = 21
      TabOrder = 2
      Version = '1.0'
      ZIndex = 11000
      Time = 41354.674042962960000000
    end
    object edLocation: TIWCGJQEdit
      Left = 104
      Top = 120
      Width = 423
      Height = 21
      TabOrder = 9
      Font.Color = clNone
      Font.Enabled = False
      Font.Size = 10
      Font.Style = []
      Version = '1.0'
      Anchors = [akLeft, akTop, akRight]
      ZIndex = 11000
      ScriptEvents = <>
    end
    object edParticipants: TIWCGJQMemoEx
      Left = 104
      Top = 152
      Width = 423
      Height = 90
      TabOrder = 10
      Version = '1.0'
      Anchors = [akLeft, akTop, akRight]
      ZIndex = 11000
      JQMemoExOptions.TabReplacement.Use = False
      JQMemoExOptions.DisplayRemaining.Use = False
      BGColor = clNone
      Editable = True
      Required = False
      SubmitOnAsyncEvent = True
    end
    object edSubject: TIWCGJQEdit
      Left = 104
      Top = 24
      Width = 423
      Height = 21
      TabOrder = 0
      Font.Color = clNone
      Font.Enabled = False
      Font.Size = 10
      Font.Style = []
      Version = '1.0'
      Anchors = [akLeft, akTop, akRight]
      ZIndex = 11000
      ScriptEvents = <>
    end
    object edAllDay: TIWCGJQCheckBoxEx
      Left = 320
      Top = 56
      Width = 97
      Height = 21
      TabOrder = 3
      Version = '1.0'
      Anchors = [akLeft, akTop, akRight]
      ZIndex = 11000
      Caption = 'All day'
    end
    object edColorIndex: TIWCGJQSpinEdit
      Left = 480
      Top = 88
      Width = 48
      Height = 21
      TabOrder = 8
      Font.Color = clNone
      Font.Enabled = False
      Font.Size = 10
      Font.Style = []
      Version = '1.0'
      Alignment = taRightJustify
      ScriptEvents = <>
      JQSpinOptions.Min = '-1'
      JQSpinOptions.Max = '21'
    end
    object edCrossDay: TIWCGJQCheckBoxEx
      Left = 432
      Top = 56
      Width = 95
      Height = 21
      TabOrder = 4
      Version = '1.0'
      ZIndex = 11000
      Caption = 'Cross Day'
    end
    object edRecurring: TIWCGJQCheckBoxEx
      Left = 320
      Top = 88
      Width = 97
      Height = 21
      TabOrder = 7
      Version = '1.0'
      Anchors = [akLeft, akTop, akRight]
      ZIndex = 11000
      Caption = 'Recurring'
    end
  end
end
