object RoEventServer: TRoEventServer
  OldCreateOrder = False
  Height = 326
  Width = 435
  object ROSuperTcpServer: TROSuperTcpServer
    Dispatchers = <
      item
        Name = 'ROBinMessage'
        Message = ROBinMessage
        Enabled = True
      end>
    EventRepository = ROInMemoryEventRepository
    Left = 48
    Top = 16
  end
  object ROBinMessage: TROBinMessage
    Left = 176
    Top = 128
  end
  object ROInMemorySessionManager: TROInMemorySessionManager
    Left = 176
    Top = 16
  end
  object ROInMemoryEventRepository: TROInMemoryEventRepository
    Message = ROBinMessage
    SessionManager = ROInMemorySessionManager
    Left = 176
    Top = 72
  end
  object ROIndyTCPServer: TROIndyTCPServer
    Dispatchers = <
      item
        Name = 'ROBinMessage'
        Message = ROBinMessage
        Enabled = True
      end>
    IndyServer.Bindings = <>
    IndyServer.DefaultPort = 8090
    Port = 8090
    Left = 48
    Top = 80
  end
  object ROIndyHTTPServer: TROIndyHTTPServer
    Dispatchers = <
      item
        Name = 'ROBinMessage'
        Message = ROBinMessage
        Enabled = True
        PathInfo = 'Bin'
      end>
    IndyServer.Bindings = <>
    IndyServer.DefaultPort = 8099
    Port = 8099
    Left = 48
    Top = 144
  end
end
