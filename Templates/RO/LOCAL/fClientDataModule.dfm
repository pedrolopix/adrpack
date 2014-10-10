object ClientDataModule: TClientDataModule
  OldCreateOrder = False
  Left = 448
  Top = 111
  Height = 150
  Width = 215
  object ROMessage: TRO$MSGCLSNAME
    Left = 24
    Top = 8
  end
  object ROChannel: TROLocalChannel
    ServerLocators = <>
    DispatchOptions = []
    ServerChannel = ServerDataModule.ROServer
    Left = 24
    Top = 56
  end
end
