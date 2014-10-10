object SessionTypes_ClientMainForm: TSessionTypes_ClientMainForm
  Left = 279
  Top = 260
  AutoScroll = False
  Caption = 'SessionTypes - Client'
  ClientHeight = 249
  ClientWidth = 385
  Color = clBtnFace
  ParentFont = True
  OldCreateOrder = False
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Label3: TLabel
    Left = 7
    Top = 16
    Width = 36
    Height = 13
    Caption = '&UserID:'
  end
  object Label4: TLabel
    Left = 7
    Top = 47
    Width = 49
    Height = 13
    Caption = 'Pass&word:'
  end
  object Label5: TLabel
    Left = 7
    Top = 69
    Width = 116
    Height = 13
    Caption = 'Session Manager Name:'
  end
  object GroupBox1: TGroupBox
    Left = 8
    Top = 156
    Width = 369
    Height = 88
    Anchors = [akLeft, akTop, akBottom]
    Caption = 'Session Values'
    TabOrder = 7
    object Label1: TLabel
      Left = 8
      Top = 28
      Width = 31
      Height = 13
      Caption = '&Name:'
    end
    object Label2: TLabel
      Left = 8
      Top = 60
      Width = 30
      Height = 13
      Caption = '&Value:'
    end
    object SetValueButton: TButton
      Left = 280
      Top = 22
      Width = 75
      Height = 25
      Caption = '&Set Value'
      TabOrder = 2
      OnClick = SetValueButtonClick
    end
    object GetValueButton: TButton
      Left = 280
      Top = 54
      Width = 75
      Height = 25
      Caption = '&Get Value'
      TabOrder = 3
      OnClick = GetValueButtonClick
    end
    object eName: TEdit
      Left = 48
      Top = 24
      Width = 225
      Height = 21
      TabOrder = 0
    end
    object eValue: TEdit
      Left = 48
      Top = 56
      Width = 225
      Height = 21
      TabOrder = 1
    end
  end
  object stSessionID: TStaticText
    Left = 32
    Top = 120
    Width = 314
    Height = 17
    AutoSize = False
    BorderStyle = sbsSunken
    Caption = 'stSessionID'
    TabOrder = 6
  end
  object LoginButton: TButton
    Left = 221
    Top = 10
    Width = 75
    Height = 25
    Caption = '&Login'
    TabOrder = 2
    OnClick = LoginButtonClick
  end
  object LogoutButton: TButton
    Left = 301
    Top = 9
    Width = 75
    Height = 25
    Caption = 'Log&out'
    TabOrder = 3
    OnClick = LogoutButtonClick
  end
  object cbUserID: TComboBox
    Left = 63
    Top = 12
    Width = 145
    Height = 21
    ItemHeight = 13
    TabOrder = 0
    OnChange = cbUserIDChange
  end
  object ePassword: TEdit
    Left = 63
    Top = 43
    Width = 145
    Height = 21
    TabOrder = 1
  end
  object stSessionManagerName: TStaticText
    Left = 32
    Top = 85
    Width = 314
    Height = 17
    AutoSize = False
    BorderStyle = sbsSunken
    TabOrder = 5
  end
  object GetSessionManagerNameButton: TButton
    Left = 222
    Top = 40
    Width = 154
    Height = 25
    Caption = 'Get Session Manager Name'
    TabOrder = 4
    OnClick = GetSessionManagerNameButtonClick
  end
  object ROBINMessage: TROBinMessage
    Left = 239
    Top = 200
  end
  object rsSessionService: TRORemoteService
    Message = ROBINMessage
    Channel = SuperTcpChannel
    ServiceName = 'SessionTypesService'
    Left = 239
    Top = 174
  end
  object rsLoginService: TRORemoteService
    Message = ROBINMessage
    Channel = SuperTcpChannel
    ServiceName = 'LoginService'
    Left = 211
    Top = 174
  end
  object SuperTcpChannel: TROSuperTcpChannel
    ServerLocators = <>
    DispatchOptions = []
    Host = '127.0.0.1'
    Left = 212
    Top = 202
  end
end
