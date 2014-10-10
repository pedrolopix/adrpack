object SessionTypes_ServerMainForm: TSessionTypes_ServerMainForm
  Left = 308
  Top = 255
  Width = 609
  Height = 413
  Caption = 'SessionTypes - Server'
  Color = clBtnFace
  ParentFont = True
  OldCreateOrder = False
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 13
  object ROPoweredByRemObjectsButton1: TROPoweredByRemObjectsButton
    Left = 194
    Top = 3
    Width = 212
    Height = 48
    Cursor = crHandPoint
  end
  object infotext: TLabel
    Left = 179
    Top = 60
    Width = 417
    Height = 84
    Anchors = [akLeft, akTop, akRight]
    AutoSize = False
    Caption = 'infotext'
    WordWrap = True
  end
  object Memo: TMemo
    Left = 0
    Top = 149
    Width = 601
    Height = 235
    Align = alCustom
    Anchors = [akLeft, akTop, akRight, akBottom]
    TabOrder = 0
  end
  object rgSessions: TRadioGroup
    Left = 0
    Top = 53
    Width = 176
    Height = 96
    Align = alCustom
    Caption = 'Session'
    ItemIndex = 0
    Items.Strings = (
      'InMemorySessionManager'
      'MasterServerSessionManager'
      'EventSessionManager'
      'RODBSessionManager')
    TabOrder = 1
    OnClick = rgSessionsClick
  end
  object ROBinMessage: TROBinMessage
    Envelopes = <>
    Left = 52
    Top = 5
  end
  object ROServer: TROSuperTCPServer
    Dispatchers = <
      item
        Name = 'ROBinMessage'
        Message = ROBinMessage
        Enabled = True
      end>
    DefaultResponse = 'ROSC:Invalid connection string'
    Left = 81
    Top = 5
  end
  object EventSessionManager: TROEventSessionManager
    OnSessionCreated = SessionManagerSessionCreated
    OnSessionDeleted = SessionManagerSessionDeleted
    OnDeleteSession = EventSessionManagerDeleteSession
    OnFindSession = EventSessionManagerFindSession
    OnReleaseSession = EventSessionManagerReleaseSession
    OnClearSessions = EventSessionManagerClearSessions
    OnGetSessionCount = EventSessionManagerGetSessionCount
    Left = 75
    Top = 209
  end
  object InMemorySessionManager: TROInMemorySessionManager
    OnSessionCreated = SessionManagerSessionCreated
    OnSessionDeleted = SessionManagerSessionDeleted
    Left = 74
    Top = 152
  end
  object MasterServerSessionManager: TROMasterServerSessionManager
    OnSessionCreated = SessionManagerSessionCreated
    OnSessionDeleted = SessionManagerSessionDeleted
    OnException = MasterServerSessionManagerException
    Channel = ROIndyTCPChannel
    Left = 75
    Top = 181
  end
  object RODBSessionManager: TRODBSessionManager
    OnSessionCreated = SessionManagerSessionCreated
    OnSessionDeleted = SessionManagerSessionDeleted
    OnException = RODBSessionManagerException
    FieldNameSessionID = 'SessionID'
    FieldNameCreated = 'Created'
    FieldNameLastAccessed = 'LastAccessed'
    FieldNameData = 'Data'
    InsertDataset = SessionTypes_Server_DBSessionManagerForm.quInsertSession
    DeleteDataset = SessionTypes_Server_DBSessionManagerForm.quDeleteSession
    UpdateDataset = SessionTypes_Server_DBSessionManagerForm.quUpdateSession
    SelectDataset = SessionTypes_Server_DBSessionManagerForm.quSelectSession
    GetCountDataset = SessionTypes_Server_DBSessionManagerForm.quGetSessionCount
    ClearSessionsDataset = SessionTypes_Server_DBSessionManagerForm.quClearSessions
    SelectAllDataset = SessionTypes_Server_DBSessionManagerForm.quSelectAllSessions
    ClearSessionsOnCreate = False
    ClearSessionsOnDestroy = False
    Left = 75
    Top = 256
  end
  object ROIndyTCPChannel: TROIndyTCPChannel
    ServerLocators = <>
    DispatchOptions = []
    Port = 8090
    Host = '127.0.0.1'
    Left = 198
    Top = 164
  end
end
