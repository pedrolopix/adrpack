object DynamicRequestServerMainForm: TDynamicRequestServerMainForm
  Left = 65
  Top = 31
  BorderStyle = bsDialog
  Caption = 'Dynamic Request Server'
  ClientHeight = 61
  ClientWidth = 228
  Color = clBtnFace
  ParentFont = True
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object RoPoweredByRemObjectsButton1: TROPoweredByRemObjectsButton
    Left = 9
    Top = 4
    Width = 212
    Height = 48
    Cursor = crHandPoint
  end
  object BINMessage: TROBinMessage
    Left = 40
  end
  object IndyHttpServer: TROIndyHTTPServer
    Dispatchers = <
      item
        Name = 'BINMessage'
        Message = BINMessage
        Enabled = True
        PathInfo = '/BIN'
      end>
    Port = 8099
    Left = 80
  end
end
