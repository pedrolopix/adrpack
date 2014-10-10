object VariantsServerMainForm: TVariantsServerMainForm
  Left = 60
  Top = 50
  BorderStyle = bsDialog
  Caption = 'Variants Server'
  ClientHeight = 64
  ClientWidth = 228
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
  object BINMessage: TROBinMessage
    Left = 36
    Top = 8
  end
  object ROServer: TROIndyHTTPServer
    Dispatchers = <
      item
        Name = 'BINMessage'
        Message = BINMessage
        Enabled = True
        PathInfo = 'Bin'
      end
      item
        Name = 'ROSOAPMessage'
        Message = ROSOAPMessage
        Enabled = True
        PathInfo = 'SOAP'
      end>
    Port = 8099
    Left = 8
    Top = 8
  end
  object ROSOAPMessage: TROSOAPMessage
    SerializationOptions = [xsoWriteMultiRefArray, xsoWriteMultiRefObject]
    Left = 64
    Top = 8
  end
end
