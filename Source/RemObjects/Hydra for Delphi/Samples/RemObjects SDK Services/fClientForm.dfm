object ClientForm: TClientForm
  Left = 267
  Top = 142
  AutoScroll = False
  Caption = 'RemObjects Client'
  ClientHeight = 215
  ClientWidth = 326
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
  object Button1: TButton
    Left = 16
    Top = 40
    Width = 75
    Height = 25
    Caption = 'Sum'
    TabOrder = 0
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 104
    Top = 40
    Width = 121
    Height = 25
    Caption = 'Get Random Sentence'
    TabOrder = 1
    OnClick = Button2Click
  end
  object ROMessage: TROBinMessage
    Left = 36
    Top = 8
  end
  object ROChannel: TROWinInetHTTPChannel
    ServerLocators = <>
    DispatchOptions = []
    UserAgent = 'RemObjects SDK'
    TargetURL = 'http://localhost:8099/BIN'
    Left = 8
    Top = 8
  end
  object RORemoteService: TRORemoteService
    Message = ROMessage
    Channel = ROChannel
    ServiceName = 'MainService'
    Left = 64
    Top = 8
  end
  object svcHydraService: TRORemoteService
    Message = ROMessage
    Channel = ROChannel
    ServiceName = 'HydraService'
    Left = 96
    Top = 8
  end
end
