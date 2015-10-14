object frmLogin: TfrmLogin
  Left = 274
  Top = 309
  BorderStyle = bsDialog
  Caption = 'NexusDB Server Log On'
  ClientHeight = 182
  ClientWidth = 270
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Segoe UI'
  Font.Style = []
  FormStyle = fsStayOnTop
  OldCreateOrder = True
  Position = poScreenCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 77
    Width = 270
    Height = 105
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 0
    object lbUsername: TLabel
      Left = 31
      Top = 23
      Width = 60
      Height = 13
      Caption = '&User name: '
      FocusControl = edUserName
    end
    object lbPassword: TLabel
      Left = 31
      Top = 47
      Width = 55
      Height = 13
      Caption = '&Password: '
      FocusControl = edPassword
    end
    object edUserName: TEdit
      Left = 95
      Top = 19
      Width = 154
      Height = 21
      TabOrder = 0
    end
    object edPassword: TEdit
      Left = 95
      Top = 43
      Width = 154
      Height = 21
      PasswordChar = '*'
      TabOrder = 1
    end
    object btnOK: TButton
      Left = 95
      Top = 69
      Width = 75
      Height = 25
      Caption = '&OK'
      Default = True
      TabOrder = 2
      OnClick = btnOKClick
    end
    object btnCancel: TButton
      Left = 175
      Top = 69
      Width = 75
      Height = 25
      Cancel = True
      Caption = 'Cancel'
      ModalResult = 2
      TabOrder = 3
    end
  end
  object paTop: TPanel
    Left = 0
    Top = 0
    Width = 270
    Height = 77
    Align = alTop
    BevelOuter = bvNone
    BorderWidth = 3
    TabOrder = 1
    object laDescription: TLabel
      Left = 3
      Top = 3
      Width = 264
      Height = 71
      Align = alClient
      AutoSize = False
      WordWrap = True
    end
  end
end
