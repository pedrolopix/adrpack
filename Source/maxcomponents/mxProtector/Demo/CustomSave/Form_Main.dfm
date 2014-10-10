object frm_MainWindow: Tfrm_MainWindow
  Left = 370
  Top = 383
  BorderIcons = []
  BorderStyle = bsDialog
  Caption = 'mxProtector Demo'
  ClientHeight = 270
  ClientWidth = 345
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
    Width = 234
    Height = 16
    Caption = 'Limited execute with Custom Save'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object lbl_Message: TLabel
    Left = 8
    Top = 24
    Width = 203
    Height = 13
    Caption = 'You can start this application only 10 times.'
  end
  object Label2: TLabel
    Left = 8
    Top = 136
    Width = 329
    Height = 41
    Alignment = taCenter
    AutoSize = False
    Caption = 
      'If you include the poWorkAfterExpiration to Options,'#13#10'the the On' +
      'StartTrial event will be called even the '#13#10'licence has expired.'
    WordWrap = True
  end
  object Label3: TLabel
    Left = 8
    Top = 120
    Width = 23
    Height = 13
    Caption = 'Tip:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object lbl_Remaining: TLabel
    Left = 8
    Top = 192
    Width = 329
    Height = 13
    Alignment = taCenter
    AutoSize = False
    Caption = 'lbl_Remaining'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label4: TLabel
    Left = 8
    Top = 40
    Width = 68
    Height = 13
    Caption = 'Information:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label5: TLabel
    Left = 6
    Top = 56
    Width = 329
    Height = 57
    Alignment = taCenter
    AutoSize = False
    Caption = 
      'This demo saves the registration data into customsave.ini file i' +
      'n the application folder. Of course it not a safe solution it sh' +
      'ow only how to use this feature. You can save the data into a fi' +
      'le, registry, the executable or anywhere you want.'
    WordWrap = True
  end
  object btn_Go: TButton
    Left = 16
    Top = 240
    Width = 75
    Height = 25
    Caption = '&Go'
    TabOrder = 0
    OnClick = btn_GoClick
  end
  object btn_Cancel: TButton
    Left = 96
    Top = 240
    Width = 75
    Height = 25
    Caption = '&Quit'
    TabOrder = 1
    OnClick = btn_CancelClick
  end
  object btn_Reset: TButton
    Left = 248
    Top = 240
    Width = 75
    Height = 25
    Caption = 'Reset'
    TabOrder = 2
    OnClick = btn_ResetClick
  end
  object ProgressBar: TProgressBar
    Left = 8
    Top = 208
    Width = 329
    Height = 16
    TabOrder = 3
  end
  object mxProtector: TmxProtector
    CodeKey = 'Ignore'
    ProtectionTypes = [stStartTrial]
    Options = [poAutoInit, poCheckSytemTime, poPasswordOnce]
    RegistryRootKey = rkCurrentUser
    Expiration = 37162.645515949100000000
    MaxStartNumber = 10
    MaxDayNumber = 0
    Version = '1.30'
    OnExpiration = mxProtectorExpiration
    OnStartTrial = mxProtectorStartTrial
    OnCodeData = mxProtectorCodeData
    OnDeCodeData = mxProtectorDeCodeData
    OnReset = mxProtectorReset
    OnGetString = mxProtectorGetString
    OnGetBoolean = mxProtectorGetBoolean
    OnPutString = mxProtectorPutString
    OnPutBoolean = mxProtectorPutBoolean
    Left = 304
    Top = 8
    UniqueCodeID = 
      '7A3247463432334C3127324E4F3A2221205626395426222F342A2B242D2B5919' +
      '63611B16115B'
    UniqueID = 
      '210927026A7765117076781D09576B1D7610646E1D706C0A49046C0D67640067' +
      '021E75547424'
  end
end
