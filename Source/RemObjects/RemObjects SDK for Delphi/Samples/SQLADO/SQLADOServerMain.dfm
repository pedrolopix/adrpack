object SQLADOServerMainForm: TSQLADOServerMainForm
  Left = 179
  Top = 133
  BorderStyle = bsDialog
  Caption = 'SQL ADO Server'
  ClientHeight = 272
  ClientWidth = 401
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 8
    Top = 4
    Width = 85
    Height = 13
    Caption = 'Connection String'
  end
  object Label2: TLabel
    Left = 78
    Top = 137
    Width = 48
    Height = 13
    Anchors = [akLeft, akBottom]
    Caption = 'HTTP Port'
  end
  object RoPoweredByRemObjectsButton1: TROPoweredByRemObjectsButton
    Left = 94
    Top = 213
    Width = 212
    Height = 48
    Cursor = crHandPoint
    Anchors = [akLeft, akBottom]
  end
  object bBuild: TButton
    Left = 320
    Top = 20
    Width = 75
    Height = 25
    Caption = 'Build'
    TabOrder = 1
    OnClick = bBuildClick
  end
  object bActivate: TButton
    Left = 229
    Top = 131
    Width = 75
    Height = 25
    Anchors = [akLeft, akBottom]
    Caption = 'Activate'
    Default = True
    TabOrder = 3
    OnClick = bActivateClick
  end
  object sePort: TSpinEdit
    Left = 134
    Top = 132
    Width = 89
    Height = 22
    Anchors = [akLeft, akBottom]
    MaxValue = 0
    MinValue = 0
    TabOrder = 2
    Value = 8090
  end
  object eBinStr: TEdit
    Left = 24
    Top = 159
    Width = 350
    Height = 21
    Anchors = [akLeft, akRight, akBottom]
    Color = clSilver
    ReadOnly = True
    TabOrder = 4
  end
  object eSOAPStr: TEdit
    Left = 24
    Top = 183
    Width = 350
    Height = 21
    Anchors = [akLeft, akRight, akBottom]
    Color = clSilver
    ReadOnly = True
    TabOrder = 5
  end
  object ConnectionMemo: TMemo
    Left = 11
    Top = 21
    Width = 304
    Height = 101
    Lines.Strings = (
      'Provider=SQLOLEDB.1;Initial Catalog=Northwind;Data '
      'Source=.;User ID=sa;Persist Security Info=False;')
    TabOrder = 0
    WantReturns = False
  end
  object BINMessage: TROBinMessage
    Left = 367
    Top = 82
  end
  object ROServer: TROIndyHTTPServer
    Dispatchers = <
      item
        Name = 'BINMessage'
        Message = BINMessage
        Enabled = True
        PathInfo = '/BIN'
      end
      item
        Name = 'SOAPMessage'
        Message = SOAPMessage
        Enabled = True
        PathInfo = '/SOAP'
      end>
    Port = 8090
    Left = 21
    Top = 47
  end
  object SOAPMessage: TROSOAPMessage
    SerializationOptions = [xsoWriteMultiRefArray, xsoWriteMultiRefObject]
    Left = 367
    Top = 114
  end
end
