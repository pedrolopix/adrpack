object frmServiceInstall: TfrmServiceInstall
  Left = 274
  Top = 255
  BorderStyle = bsDialog
  Caption = 'NexusDB Server Log On'
  ClientHeight = 279
  ClientWidth = 356
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Segoe UI'
  Font.Style = []
  FormStyle = fsStayOnTop
  OldCreateOrder = True
  Position = poScreenCenter
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 57
    Width = 356
    Height = 222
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
    object Label1: TLabel
      Left = 48
      Top = 90
      Width = 281
      Height = 49
      AutoSize = False
      Caption = 
        '(If installing as LOCALSYSTEM the NexusDB server will run under ' +
        'a high privilege account. This can have severe security implicat' +
        'ions and is NOT recommended!)'
      WordWrap = True
    end
    object edUserName: TEdit
      Left = 95
      Top = 19
      Width = 234
      Height = 21
      TabOrder = 0
    end
    object edPassword: TEdit
      Left = 95
      Top = 43
      Width = 234
      Height = 21
      PasswordChar = '*'
      TabOrder = 1
    end
    object btnOK: TButton
      Left = 174
      Top = 153
      Width = 75
      Height = 25
      Caption = '&OK'
      Default = True
      TabOrder = 2
      OnClick = btnOKClick
    end
    object btnCancel: TButton
      Left = 254
      Top = 153
      Width = 75
      Height = 25
      Cancel = True
      Caption = 'Cancel'
      ModalResult = 2
      TabOrder = 3
    end
    object Button1: TButton
      Left = 31
      Top = 184
      Width = 298
      Height = 25
      Caption = 'Online installation instructions'
      TabOrder = 4
      OnClick = Button1Click
    end
    object cxLocalHost: TCheckBox
      Left = 31
      Top = 70
      Width = 298
      Height = 19
      Caption = 'Install with LOCALSYSTEM account'
      TabOrder = 5
      WordWrap = True
    end
  end
  object paTop: TPanel
    Left = 0
    Top = 0
    Width = 356
    Height = 57
    Align = alTop
    BevelOuter = bvNone
    BorderWidth = 3
    TabOrder = 1
    object laDescription: TLabel
      AlignWithMargins = True
      Left = 6
      Top = 6
      Width = 344
      Height = 45
      Align = alClient
      AutoSize = False
      WordWrap = True
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 267
      ExplicitHeight = 74
    end
  end
end
