object AutoServer_ServerMainForm: TAutoServer_ServerMainForm
  Left = 13
  Top = 4
  BorderStyle = bsDialog
  ClientHeight = 64
  ClientWidth = 228
  Color = clBtnFace
  ParentFont = True
  OldCreateOrder = False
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
    Left = 36
    Top = 8
  end
  object ROServer: TROIndyHTTPServer
    Dispatchers = <
      item
        Name = 'ROMessage'
        Message = ROMessage
        Enabled = True
        PathInfo = 'Bin'
      end>
    Port = 8099
    Left = 8
    Top = 8
  end
end
