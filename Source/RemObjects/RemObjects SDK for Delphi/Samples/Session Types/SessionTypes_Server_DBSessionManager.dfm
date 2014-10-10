object SessionTypes_Server_DBSessionManagerForm: TSessionTypes_Server_DBSessionManagerForm
  OldCreateOrder = False
  Left = 478
  Top = 240
  Height = 212
  Width = 327
  object quClearSessions: TADOQuery
    Connection = ADOConnection
    Parameters = <
      item
        Name = 'LastAccessed'
        DataType = ftFloat
        Value = 37751.3380116088
      end>
    Prepared = True
    SQL.Strings = (
      'DELETE FROM Sessions '
      'WHERE LastAccessed<:LastAccessed')
    Left = 16
    Top = 120
  end
  object ADOConnection: TADOConnection
    ConnectionString = 
      'Provider=SQLOLEDB.1;Persist Security Info=False;User ID=sa;Initi' +
      'al Catalog=Northwind;Data Source=.'
    LoginPrompt = False
    Provider = 'SQLOLEDB.1'
    Left = 16
    Top = 80
  end
  object quInsertSession: TADOQuery
    Connection = ADOConnection
    Parameters = <
      item
        Name = 'SessionID'
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 38
        Value = Null
      end
      item
        Name = 'Created'
        Attributes = [paNullable]
        DataType = ftDateTime
        NumericScale = 3
        Precision = 23
        Size = 16
        Value = Null
      end
      item
        Name = 'LastAccessed'
        Attributes = [paNullable]
        DataType = ftDateTime
        NumericScale = 3
        Precision = 23
        Size = 16
        Value = Null
      end
      item
        Name = 'Data'
        Attributes = [paNullable, paLong]
        DataType = ftBlob
        Size = -1
        Value = Null
      end>
    Prepared = True
    SQL.Strings = (
      
        'INSERT INTO Sessions ([SessionID], [Created], [LastAccessed], [D' +
        'ata])'
      'VALUES(:SessionID, :Created, :LastAccessed, :Data)')
    Left = 48
    Top = 120
  end
  object quDeleteSession: TADOQuery
    Connection = ADOConnection
    Parameters = <
      item
        Name = 'SessionID'
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 38
        Value = Null
      end>
    Prepared = True
    SQL.Strings = (
      'DELETE FROM Sessions'
      'WHERE SessionID=:SessionID')
    Left = 80
    Top = 120
  end
  object quUpdateSession: TADOQuery
    Connection = ADOConnection
    Parameters = <
      item
        Name = 'LastAccessed'
        Attributes = [paNullable]
        DataType = ftDateTime
        NumericScale = 3
        Precision = 23
        Size = 16
        Value = Null
      end
      item
        Name = 'Data'
        Attributes = [paNullable, paLong]
        DataType = ftBlob
        Size = -1
        Value = Null
      end
      item
        Name = 'SessionID'
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 38
        Value = Null
      end>
    Prepared = True
    SQL.Strings = (
      'UPDATE Sessions SET LastAccessed=:LastAccessed, Data=:Data'
      'WHERE SessionID=:SessionID')
    Left = 112
    Top = 120
  end
  object quSelectSession: TADOQuery
    Connection = ADOConnection
    CursorType = ctStatic
    Parameters = <
      item
        Name = 'SessionID'
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 38
        Value = Null
      end>
    Prepared = True
    SQL.Strings = (
      'SELECT * FROM Sessions'
      'WHERE SessionID=:SessionID')
    Left = 144
    Top = 120
  end
  object quGetSessionCount: TADOQuery
    Connection = ADOConnection
    Parameters = <>
    Prepared = True
    SQL.Strings = (
      'SELECT COUNT(*) FROM Sessions')
    Left = 176
    Top = 120
  end
  object quSelectAllSessions: TADOQuery
    Connection = ADOConnection
    CursorType = ctStatic
    Parameters = <>
    Prepared = True
    SQL.Strings = (
      'SELECT * FROM Sessions')
    Left = 208
    Top = 120
  end
end
