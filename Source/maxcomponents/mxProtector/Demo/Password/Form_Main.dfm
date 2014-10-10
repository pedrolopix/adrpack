object frm_MainWindow: Tfrm_MainWindow
  Left = 405
  Top = 276
  BorderIcons = []
  BorderStyle = bsDialog
  Caption = 'mxProtector Demo'
  ClientHeight = 231
  ClientWidth = 353
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 8
    Top = 8
    Width = 142
    Height = 16
    Caption = 'Password protection'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clNavy
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object lbl_Message: TLabel
    Left = 8
    Top = 24
    Width = 166
    Height = 13
    Caption = 'Please enter "delphi" for password.'
  end
  object Label2: TLabel
    Left = 16
    Top = 80
    Width = 317
    Height = 39
    Caption = 
      'Exclude the poPasswordOnce from Options and see the difference.'#13 +
      #10'If it is included you must enter the password only at the first' +
      ' start,'#13#10'on the other hand you must type always.'
    WordWrap = True
  end
  object Label3: TLabel
    Left = 8
    Top = 64
    Width = 29
    Height = 13
    Caption = 'Tips:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label4: TLabel
    Left = 16
    Top = 128
    Width = 244
    Height = 39
    Caption = 
      'Set the password and the codekey at design-time.'#13#10'The codekey hi' +
      'des the password in the executable file. If it is empty the pass' +
      'word is not hidden.'
    WordWrap = True
  end
  object btn_Go: TButton
    Left = 16
    Top = 200
    Width = 75
    Height = 25
    Caption = '&Go'
    TabOrder = 0
    OnClick = btn_GoClick
  end
  object btn_Cancel: TButton
    Left = 96
    Top = 200
    Width = 75
    Height = 25
    Caption = '&Quit'
    TabOrder = 1
    OnClick = btn_CancelClick
  end
  object btn_Reset: TButton
    Left = 264
    Top = 200
    Width = 75
    Height = 25
    Caption = 'Reset'
    TabOrder = 2
    OnClick = btn_ResetClick
  end
  object btn_Password: TButton
    Left = 184
    Top = 200
    Width = 75
    Height = 25
    Caption = '&Password'
    TabOrder = 3
    OnClick = Button1Click
  end
  object mxProtector: TmxProtector
    CodeKey = 'Type your codekey here'
    Password = '5D644C672764'
    ProtectionTypes = [stPassword]
    Options = [poAutoInit, poPasswordOnce]
    Expiration = 37162.6430508449
    MaxStartNumber = 0
    Version = '1.0'
    OnGetPassword = GetPassword
    OnValidPassword = ValidPassword
    OnWrongPassword = WrongPassword
    Left = 304
    Top = 16
    UniqueCodeID = 
      '7A3247463432334C3B27324E4F3A2221205626395426222F342A2B242D2B5919' +
      '63611B16115B'
    UniqueID = 
      '210927026A7765117676781D09576B1D7663646E1D706C0A49046C0D67640067' +
      '021E75547424'
  end
end
