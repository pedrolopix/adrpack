object NamedPipeServerService: TNamedPipeServerService
  OldCreateOrder = False
  DisplayName = 'NamedPipeServerService'
  OnContinue = ServiceContinue
  OnPause = ServicePause
  OnStart = ServiceStart
  OnStop = ServiceStop
  Left = 158
  Top = 156
  Height = 171
  Width = 215
  object ROMessage: TROBinMessage
    Left = 55
    Top = 52
  end
  object ROServer: TRONamedPipeServer
    Dispatchers = <
      item
        Name = 'ROMessage'
        Message = ROMessage
        Enabled = True
      end>
    ServerID = 'NamedPipeServerService_ID'
    Left = 56
    Top = 8
  end
end
