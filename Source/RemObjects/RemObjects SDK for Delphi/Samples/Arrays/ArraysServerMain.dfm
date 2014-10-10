object ArraysServerMainForm: TArraysServerMainForm
  Left = 69
  Top = 35
  AutoScroll = False
  Caption = 'Arrays Server'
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
  object ADOConnection1: TADOConnection
    ConnectionString = 
      'Provider=SQLOLEDB.1;Integrated Security=SSPI;Persist Security In' +
      'fo=False;Initial Catalog=Northwind;Data Source=localhost'
    LoginPrompt = False
    Provider = 'SQLOLEDB.1'
    Left = 64
    Top = 8
  end
  object tblCustomers: TADOTable
    Connection = ADOConnection1
    TableName = 'Customers'
    Left = 92
    Top = 8
  end
  object tblOrders: TADOTable
    Connection = ADOConnection1
    TableName = 'Orders'
    Left = 120
    Top = 8
  end
end
