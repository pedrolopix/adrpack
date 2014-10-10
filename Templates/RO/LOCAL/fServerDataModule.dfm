object ServerDataModule: TServerDataModule
  OldCreateOrder = False
  Left = 192
  Top = 114
  Height = 150
  Width = 215
  object ROMessage: TRO$MSGCLSNAME
    Left = 24
    Top = 8
  end
  object ROServer: TROLocalServer
    Active = True
    Dispatchers = <
      item
        Name = 'ROMessage'
        Message = ROMessage
        Enabled = True
      end>
    Left = 24
    Top = 56
  end
end
