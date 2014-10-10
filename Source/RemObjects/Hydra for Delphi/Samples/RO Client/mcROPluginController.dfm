object ROPluginController: TROPluginController
  OldCreateOrder = True
  OnSetHost = HYModuleControllerSetHost
  Left = 496
  Top = 216
  Height = 160
  Width = 241
  object svcNewService: TRORemoteService
    ServiceName = 'NewService'
    Left = 56
    Top = 16
  end
end
