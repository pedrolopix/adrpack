object ServerForm: TServerForm
  Left = 372
  Top = 277
  BorderStyle = bsDialog
  Caption = 'RemObjects Server'
  ClientHeight = 186
  ClientWidth = 409
  Color = clBtnFace
  ParentFont = True
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object RoPoweredByRemObjectsButton1: TROPoweredByRemObjectsButton
    Left = 8
    Top = 8
    Width = 212
    Height = 48
    Cursor = crHandPoint
  end
  object ROMessage: TROBinMessage
    Envelopes = <>
    Left = 24
    Top = 120
  end
  object ROServerSuperTCP: TROSuperTCPServer
    Dispatchers = <
      item
        Name = 'ROMessage'
        Message = ROMessage
        Enabled = True
      end>
    EventRepository = ROInMemoryEventRepository
    DefaultResponse = 'ROSC:Invalid connection string'
    Left = 28
    Top = 80
  end
  object ROInMemoryEventRepository: TROInMemoryEventRepository
    Message = ROMessage
    SessionManager = ROEventSessionManager1
    Left = 76
    Top = 84
  end
  object ROEventSessionManager1: TROEventSessionManager
    Left = 76
    Top = 116
  end
end
