object ServerForm: TServerForm
  Left = 154
  Top = 72
  AutoScroll = False
  Caption = 'RemObjects Server'
  ClientHeight = 498
  ClientWidth = 465
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object RoPoweredByRemObjectsButton1: TROPoweredByRemObjectsButton
    Left = 127
    Top = 7
    Width = 212
    Height = 48
    Cursor = crHandPoint
  end
  object Memo: TMemo
    Left = 7
    Top = 192
    Width = 451
    Height = 286
    Anchors = [akLeft, akTop, akRight, akBottom]
    ScrollBars = ssBoth
    TabOrder = 0
    WordWrap = False
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 479
    Width = 465
    Height = 19
    Panels = <>
    SimplePanel = False
  end
  object GroupBox1: TGroupBox
    Left = 192
    Top = 64
    Width = 265
    Height = 57
    Caption = 'THYLocalService Test'
    TabOrder = 2
    object bInvokeLocalService: TBitBtn
      Left = 8
      Top = 24
      Width = 121
      Height = 25
      Caption = 'Invoke Local Service'
      TabOrder = 0
      OnClick = bInvokeLocalServiceClick
    end
    object bInvokeHydraService: TBitBtn
      Left = 136
      Top = 24
      Width = 121
      Height = 25
      Caption = 'Invoke Hydra Service'
      TabOrder = 1
      OnClick = bInvokeHydraServiceClick
    end
  end
  object GroupBox2: TGroupBox
    Left = 192
    Top = 128
    Width = 169
    Height = 57
    Caption = 'IROModuleInfo Test'
    TabOrder = 3
    object bLoadRODL: TBitBtn
      Left = 7
      Top = 24
      Width = 75
      Height = 25
      Caption = 'Load RODL'
      TabOrder = 0
      OnClick = bLoadRODLClick
    end
    object bLoadWSDL: TBitBtn
      Left = 86
      Top = 24
      Width = 75
      Height = 25
      Caption = 'Load WSDL'
      TabOrder = 1
      OnClick = bLoadRODLClick
    end
  end
  object GroupBox3: TGroupBox
    Left = 8
    Top = 64
    Width = 169
    Height = 121
    Caption = 'THYModuleController Test'
    TabOrder = 4
    DesignSize = (
      169
      121)
    object lbServiceCount: TLabel
      Left = 9
      Top = 52
      Width = 72
      Height = 13
      Caption = 'lbServiceCount'
    end
    object Button2: TBitBtn
      Left = 8
      Top = 24
      Width = 153
      Height = 25
      Caption = 'Load/Unload Hydra Modules'
      TabOrder = 0
      OnClick = Button2Click
    end
    object ListBox1: TListBox
      Left = 8
      Top = 67
      Width = 153
      Height = 48
      Anchors = [akLeft, akTop, akBottom]
      ItemHeight = 13
      TabOrder = 1
    end
  end
  object GroupBox4: TGroupBox
    Left = 368
    Top = 128
    Width = 90
    Height = 58
    Caption = 'Misc.'
    TabOrder = 5
    object Button1: TButton
      Left = 8
      Top = 24
      Width = 75
      Height = 25
      Caption = 'Parse RODL'
      TabOrder = 0
      OnClick = Button1Click
    end
  end
  object BINMessage: TROBinMessage
    RODLReader = RODLReader
    Left = 92
    Top = 248
  end
  object ROServer: TROIndyHTTPServer
    Dispatchers = <
      item
        Name = 'BINMessage'
        Message = BINMessage
        Enabled = True
        PathInfo = 'Bin'
      end
      item
        Name = 'SOAPMessage'
        Message = SOAPMessage
        Enabled = True
        PathInfo = 'SOAP'
      end>
    Port = 8099
    OnGetRODLReader = ROServerGetRODLReader
    Left = 120
    Top = 216
  end
  object ModuleManager: THYModuleManager
    AutoLoad = False
    EnforceSecurity = False
    OnAfterLoadModule = ModuleManagerAfterLoadModule
    OnAfterUnloadModule = ModuleManagerAfterUnloadModule
    ResolveInterfacesToOwner = True
    Left = 240
    Top = 272
  end
  object svcMainService: THYLocalService
    ServiceName = 'MainService'
    Left = 216
    Top = 304
  end
  object RODLReader: THYRODLReader
    ModuleManager = ModuleManager
    Left = 48
    Top = 248
  end
  object SOAPMessage: TROSOAPMessage
    RODLReader = RODLReader
    SerializationOptions = [xsoWriteMultiRefArray, xsoWriteMultiRefObject]
    Left = 128
    Top = 248
  end
  object svcHydraService: THYLocalService
    ServiceName = 'HydraService'
    Left = 264
    Top = 304
  end
end
