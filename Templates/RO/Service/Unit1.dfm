object Service1: TService1
  OldCreateOrder = False
  DisplayName = 'Service1'
  OnContinue = ServiceContinue
  OnPause = ServicePause
  OnStart = ServiceStart
  OnStop = ServiceStop
  Left = 623
  Top = 222
  Height = 150
  Width = 215
  object ROMessage: TRO$MSGCLSNAME
    Left = 64
    Top = 88
  end
  object ROServer: TRO$SRVCLSNAME
    Active = False
    Dispatchers = <
      item
        Name = 'ROMessage'
        Message = ROMessage
        Enabled = True
      end>
    Left = 56
    Top = 8
  end
end
