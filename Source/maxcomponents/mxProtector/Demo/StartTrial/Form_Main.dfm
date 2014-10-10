object frm_MainWindow: Tfrm_MainWindow
  Left = 390
  Top = 383
  BorderIcons = []
  BorderStyle = bsDialog
  Caption = 'mxProtector Demo'
  ClientHeight = 207
  ClientWidth = 343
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
    Width = 109
    Height = 16
    Caption = 'Limited execute'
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
    Top = 72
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
    Top = 128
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
    Top = 176
    Width = 75
    Height = 25
    Caption = '&Go'
    TabOrder = 0
    OnClick = btn_GoClick
  end
  object btn_Cancel: TButton
    Left = 96
    Top = 176
    Width = 75
    Height = 25
    Caption = '&Quit'
    TabOrder = 1
    OnClick = btn_CancelClick
  end
  object btn_Reset: TButton
    Left = 248
    Top = 176
    Width = 75
    Height = 25
    Caption = 'Reset'
    TabOrder = 2
    OnClick = btn_ResetClick
  end
  object ProgressBar: TProgressBar
    Left = 8
    Top = 144
    Width = 329
    Height = 16
    Min = 0
    Max = 100
    TabOrder = 3
  end
  object mxProtector: TmxProtector
    ProtectionTypes = [stStartTrial]
    Options = [poAutoInit, poCheckSytemTime, poPasswordOnce]
    Expiration = 37162.6455159491
    MaxStartNumber = 10
    Version = '1.0'
    OnExpiration = mxProtectorExpiration
    OnStartTrial = mxProtectorStartTrial
    Left = 304
    Top = 16
    UniqueCodeID = 
      '7A3247463432334C3127324E4F3A2221205626395426222F342A2B242D2B5919' +
      '63611B16115B'
    UniqueID = 
      '210927026A7765117076781D09576B1D7610646E1D706C0A49046C0D67640067' +
      '021E75547424'
  end
end
