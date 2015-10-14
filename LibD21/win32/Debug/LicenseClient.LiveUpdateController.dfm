object ClientController: TClientController
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  OnDestroy = DataModuleDestroy
  Height = 149
  Width = 296
  object ROMessage: TROBinMessage
    Envelopes = <>
    Left = 132
    Top = 16
  end
  object ROChannel: TROWinInetHTTPChannel
    UserAgent = 'RemObjects SDK'
    DispatchOptions = []
    ServerLocators = <>
    TargetURL = 'http://update.centralgest.com/Update.dll/bin'
    TrustInvalidCA = False
    Left = 32
    Top = 16
  end
  object RORemoteService: TRORemoteService
    ServiceName = 'UpdateServiceV1'
    Channel = ROChannel
    Message = ROMessage
    Left = 72
    Top = 72
  end
end
