object ExtendedFileTransferServerDataForm: TExtendedFileTransferServerDataForm
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Left = 276
  Top = 104
  Height = 192
  Width = 242
  object ROMessage: TROBinMessage
    Left = 42
    Top = 24
  end
  object ROServer: TROIndyHTTPServer
    Dispatchers = <
      item
        Name = 'ROMessage'
        Message = ROMessage
        Enabled = True
        PathInfo = 'Bin'
      end>
    Port = 8099
    Left = 90
    Top = 10
  end
  object ROInMemoryEventRepository: TROInMemoryEventRepository
    Message = ROMessage
    SessionManager = ROInMemorySessionManager
    Left = 41
    Top = 105
  end
  object ROInMemorySessionManager: TROInMemorySessionManager
    SessionDuration = 1
    Left = 40
    Top = 62
  end
end
