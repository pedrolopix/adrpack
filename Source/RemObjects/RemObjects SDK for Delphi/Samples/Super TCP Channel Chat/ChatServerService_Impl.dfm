object ChatServerService: TChatServerService
  OldCreateOrder = True
  RequiresSession = True
  SessionManager = SuperTCPChannelChat_ServerMainForm.ROSessionManager
  EventRepository = SuperTCPChannelChat_ServerMainForm.ROEventRepository
  Left = 200
  Top = 200
  Height = 300
  Width = 300
end
