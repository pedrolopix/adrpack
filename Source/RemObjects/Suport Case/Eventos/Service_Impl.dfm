object Service: TService
  OldCreateOrder = True
  SessionManager = RoEventServer.ROInMemorySessionManager
  EventRepository = RoEventServer.ROInMemoryEventRepository
  Height = 300
  Width = 300
end
