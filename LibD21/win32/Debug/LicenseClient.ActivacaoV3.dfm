object ActivacaoCtrlV3: TActivacaoCtrlV3
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Height = 293
  Width = 338
  object ROChannel: TROWinInetHTTPChannel
    Encryption.EncryptionMethod = tetRijndael
    Encryption.EncryptionSendKey = '9BC0DE48A66F2D5408F5F883FB2CD0C9'
    Encryption.EncryptionRecvKey = '9BC0DE48A66F2D5408F5F883FB2CD0C9'
    UserAgent = 'RemObjects SDK'
    TargetURL = 'http://licenca1.centralgest.com:8095/bin'
    TrustInvalidCA = True
    DispatchOptions = []
    ServerLocators = <>
    Left = 52
    Top = 20
  end
  object ROMessage: TROBinMessage
    AddServerExceptionPrefix = False
    Envelopes = <>
    Left = 44
    Top = 76
  end
  object RORemoteService: TRORemoteService
    ServiceName = 'ActivacaoV2'
    CacheRODL = True
    Channel = ROChannel
    Message = ROMessage
    Left = 64
    Top = 148
  end
end
