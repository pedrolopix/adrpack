object ThrottleDialog: TThrottleDialog
  Left = 291
  Top = 154
  BorderStyle = bsDialog
  Caption = 'Throttle settings'
  ClientHeight = 96
  ClientWidth = 250
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 8
    Top = 8
    Width = 51
    Height = 13
    Caption = 'Speed limit'
  end
  object Label2: TLabel
    Left = 168
    Top = 8
    Width = 35
    Height = 13
    Caption = 'Custom'
  end
  object cboxSpeedLimit: TComboBox
    Left = 8
    Top = 24
    Width = 145
    Height = 21
    Style = csDropDownList
    ItemHeight = 13
    TabOrder = 0
    OnChange = cboxSpeedLimitChange
    Items.Strings = (
      'No speed limit'
      'Dial-Up 28.8kbps'
      'Dial-Up 33.6kbps'
      'ISDN 64kbps'
      'ISDN 128kbps'
      'DSL/Cable 384kbps'
      'Ethernet 10mbps'
      'Custom')
  end
  object btnOK: TButton
    Left = 88
    Top = 64
    Width = 75
    Height = 25
    Caption = 'OK'
    ModalResult = 1
    TabOrder = 2
    OnClick = btnOKClick
  end
  object btnCancel: TButton
    Left = 168
    Top = 64
    Width = 75
    Height = 25
    Caption = 'Cancel'
    ModalResult = 2
    TabOrder = 3
  end
  object edtCustom: TEdit
    Left = 168
    Top = 24
    Width = 73
    Height = 21
    TabOrder = 1
  end
end
