object MultiChannel_ClientDataMain: TMultiChannel_ClientDataMain
  OldCreateOrder = False
  Left = 322
  Top = 227
  Height = 150
  Width = 215
  object LocalServer: TROLocalServer
    Dispatchers = <
      item
        Name = 'BinMessage'
        Message = BinMessage
        Enabled = True
      end>
    Left = 41
    Top = 21
  end
  object BinMessage: TROBinMessage
    OnInitializeMessage = BinMessageInitializeMessage
    Left = 38
    Top = 63
  end
end
