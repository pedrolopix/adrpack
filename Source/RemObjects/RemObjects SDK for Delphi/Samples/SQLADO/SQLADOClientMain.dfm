object SQLADOClientMainForm: TSQLADOClientMainForm
  Left = 152
  Top = 81
  Caption = 'SQL ADO Client'
  ClientHeight = 240
  ClientWidth = 509
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object Label2: TLabel
    Left = 136
    Top = 12
    Width = 24
    Height = 13
    Caption = 'Port:'
  end
  object Label1: TLabel
    Left = 9
    Top = 36
    Width = 19
    Height = 13
    Caption = 'SQL'
  end
  object Label3: TLabel
    Left = 7
    Top = 12
    Width = 36
    Height = 13
    Caption = 'Server:'
  end
  object sePort: TSpinEdit
    Left = 179
    Top = 7
    Width = 52
    Height = 22
    MaxValue = 0
    MinValue = 0
    TabOrder = 1
    Value = 8090
  end
  object Memo: TMemo
    Left = 9
    Top = 52
    Width = 405
    Height = 81
    Lines.Strings = (
      'SELECT * FROM Customers')
    ScrollBars = ssBoth
    TabOrder = 5
  end
  object DBGrid: TDBGrid
    Left = 9
    Top = 137
    Width = 482
    Height = 91
    DataSource = DataSource1
    TabOrder = 7
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'Tahoma'
    TitleFont.Style = []
  end
  object ExecuteButton: TButton
    Left = 418
    Top = 52
    Width = 75
    Height = 21
    Caption = 'Execute'
    Default = True
    TabOrder = 6
    OnClick = ExecuteButtonClick
  end
  object eServer: TEdit
    Left = 50
    Top = 8
    Width = 81
    Height = 21
    TabOrder = 0
    Text = 'localhost'
  end
  object rbSOAP: TRadioButton
    Left = 235
    Top = 10
    Width = 57
    Height = 17
    Caption = 'SOAP'
    TabOrder = 2
  end
  object rbBinary: TRadioButton
    Left = 299
    Top = 10
    Width = 65
    Height = 17
    Caption = 'Binary'
    Checked = True
    TabOrder = 3
    TabStop = True
  end
  object CheckConnectionButton: TButton
    Left = 374
    Top = 7
    Width = 119
    Height = 22
    Caption = 'Check Connection'
    TabOrder = 4
    OnClick = CheckConnectionButtonClick
  end
  object DataSource1: TDataSource
    DataSet = ADODataSet1
    Left = 129
    Top = 80
  end
  object ADODataSet1: TADODataSet
    Parameters = <>
    Left = 101
    Top = 80
  end
  object BINMessage: TROBinMessage
    Envelopes = <>
    Left = 258
    Top = 7
  end
  object SOAPMessage: TROSOAPMessage
    Envelopes = <>
    SerializationOptions = [xsoWriteMultiRefArray, xsoWriteMultiRefObject]
    Left = 318
    Top = 8
  end
  object RORemoteService: TRORemoteService
    Message = BINMessage
    Channel = HTTPChannel
    ServiceName = 'SQLADOService'
    Left = 434
    Top = 163
  end
  object HTTPChannel: TROWinInetHTTPChannel
    UserAgent = 'RemObjects SDK'
    TargetURL = 'http://localhost:8099/BIN'
    ServerLocators = <>
    DispatchOptions = []
    Left = 461
    Top = 163
  end
end
