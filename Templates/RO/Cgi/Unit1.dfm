object WebModule1: TWebModule1
  OldCreateOrder = False
  Actions = <>
  Left = 522
  Top = 415
  Height = 308
  Width = 462
  object ROMessage: TRO$MSGCLSNAME
    Left = 24
    Top = 16
  end
  object ROServer: TRO$SRVCLSNAME
    Active = True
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