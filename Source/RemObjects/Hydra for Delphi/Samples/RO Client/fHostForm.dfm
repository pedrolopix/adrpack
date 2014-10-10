object HostForm: THostForm
  Left = 310
  Top = 156
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'HostForm'
  ClientHeight = 113
  ClientWidth = 337
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnClose = FormClose
  PixelsPerInch = 96
  TextHeight = 13
  object Bevel: TBevel
    Left = 8
    Top = 72
    Width = 97
    Height = 9
    Shape = bsTopLine
  end
  object pnlHost: TPanel
    Left = 112
    Top = 8
    Width = 217
    Height = 97
    Anchors = [akLeft, akTop, akRight, akBottom]
    TabOrder = 0
  end
  object btnLoadPlugin: TBitBtn
    Left = 8
    Top = 8
    Width = 97
    Height = 25
    Caption = '&Load Plugin'
    TabOrder = 1
    OnClick = btnLoadPluginClick
  end
  object btnUnloadPlugin: TBitBtn
    Left = 8
    Top = 40
    Width = 97
    Height = 25
    Caption = '&Unload Plugin'
    TabOrder = 2
    OnClick = btnUnloadPluginClick
  end
  object btnCallSumLocally: TButton
    Left = 8
    Top = 80
    Width = 97
    Height = 25
    Caption = 'Call Sum Locally'
    TabOrder = 3
    OnClick = btnCallSumLocallyClick
  end
  object ROModuleManager: THYROModuleManager
    AutoLoad = False
    EnforceSecurity = False
    ResolveInterfacesToOwner = True
    ROMessage = BinMessage
    ROChannel = HTTPChannel
    Left = 216
    Top = 16
  end
  object BinMessage: TROBinMessage
    Left = 120
    Top = 16
  end
  object HTTPChannel: TROWinInetHTTPChannel
    ServerLocators = <>
    DispatchOptions = []
    UserAgent = 'RemObjects SDK'
    TargetURL = 'http://localhost:8099/BIN'
    Left = 152
    Top = 16
  end
  object RemoteService: TRORemoteService
    Message = BinMessage
    Channel = HTTPChannel
    ServiceName = 'NewService'
    Left = 184
    Top = 16
  end
end
