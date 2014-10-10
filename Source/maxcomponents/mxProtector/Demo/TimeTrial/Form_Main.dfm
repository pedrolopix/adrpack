object frm_MainWindow: Tfrm_MainWindow
  Left = 461
  Top = 283
  BorderIcons = []
  BorderStyle = bsDialog
  Caption = 'mxProtector Demo'
  ClientHeight = 236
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
    Width = 137
    Height = 16
    Caption = 'Time limited edition'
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
    Width = 117
    Height = 13
    Caption = 'This licence will expire ...'
  end
  object Label2: TLabel
    Left = 8
    Top = 64
    Width = 329
    Height = 73
    Alignment = taCenter
    AutoSize = False
    Caption = 
      'If you include the poWorkAfterExpiration to Options, the the OnS' +
      'tartTrial event will be called even the licence has expired.'#13#10'If' +
      ' you include the poCheckSystemTime to Options, the the OnInvalid' +
      'SystemTime event will be called when user turns back the system ' +
      'date & time.'
    WordWrap = True
  end
  object Label3: TLabel
    Left = 8
    Top = 48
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
    Top = 152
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
    Left = 248
    Top = 200
    Width = 75
    Height = 25
    Caption = 'Reset'
    TabOrder = 2
    OnClick = btn_ResetClick
  end
  object ProgressBar: TProgressBar
    Left = 8
    Top = 168
    Width = 329
    Height = 16
    Min = 0
    Max = 100
    TabOrder = 3
  end
  object mxProtector: TmxProtector
    CodeKey = 'Ignore1'
    ProtectionTypes = [stDayTrial, stTimeTrial]
    Options = [poAutoInit, poCheckSytemTime, poPasswordOnce]
    RegistryRootKey = rkLocalMachine
    Expiration = 37257
    MaxStartNumber = 5
    MaxDayNumber = 5
    UserName = '555'
    Version = '1.32'
    OnExpiration = mxProtectorExpiration
    OnTimeTrial = mxProtectorTimeTrial
    OnInvalidSystemTime = mxProtectorInvalidSystemTime
    OnGetRegistryPath = mxProtectorGetRegistryPath
    Left = 312
    Top = 8
    UniqueCodeID = 
      '7A3247463432334C4A27324E4F3A2221205626395426222F342A2B242D2B5919' +
      '63611B16115B'
    UniqueID = 
      '210927026A7765110576781D09576B1D7160646E1D706C0A49046C0D67640067' +
      '021E75547424'
  end
end
