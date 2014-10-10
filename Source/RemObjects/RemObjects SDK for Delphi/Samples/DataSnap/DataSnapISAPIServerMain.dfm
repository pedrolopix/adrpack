object DataSnapISAPIServerMainForm: TDataSnapISAPIServerMainForm
  OldCreateOrder = False
  Actions = <>
  Left = 78
  Top = 52
  Height = 127
  Width = 301
  object msg_BIN: TROBinMessage
    Left = 108
    Top = 16
  end
  object mgs_SOAP: TROSOAPMessage
    SerializationOptions = [xsoWriteMultiRefArray, xsoWriteMultiRefObject]
    Left = 146
    Top = 18
  end
  object ROWebBrokerServer: TROWebBrokerServer
    Active = True
    Dispatchers = <
      item
        Name = 'msg_BIN'
        Message = msg_BIN
        Enabled = True
        PathInfo = 'BIN'
      end
      item
        Name = 'mgs_SOAP'
        Message = mgs_SOAP
        Enabled = True
        PathInfo = 'SOAP'
      end>
    Left = 64
    Top = 16
  end
end
