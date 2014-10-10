object frm_MainWindow: Tfrm_MainWindow
  Left = 308
  Top = 158
  BorderIcons = []
  BorderStyle = bsDialog
  Caption = 'mxProtector Demo'
  ClientHeight = 192
  ClientWidth = 352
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
    Width = 127
    Height = 16
    Caption = 'Shareware Edition'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clNavy
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label5: TLabel
    Left = 8
    Top = 24
    Width = 201
    Height = 13
    Caption = 'To enable the Go button you must register!'
  end
  object btn_Go: TButton
    Left = 16
    Top = 160
    Width = 75
    Height = 25
    Caption = '&Go'
    TabOrder = 0
    OnClick = btn_GoClick
  end
  object btn_Cancel: TButton
    Left = 96
    Top = 160
    Width = 75
    Height = 25
    Caption = '&Quit'
    TabOrder = 1
    OnClick = btn_CancelClick
  end
  object btn_Register: TButton
    Left = 184
    Top = 160
    Width = 75
    Height = 25
    Caption = '&Register'
    TabOrder = 2
    OnClick = btn_RegisterClick
  end
  object grp_Reg: TGroupBox
    Left = 8
    Top = 48
    Width = 337
    Height = 105
    TabOrder = 3
    object Label2: TLabel
      Left = 8
      Top = 16
      Width = 51
      Height = 13
      Caption = 'Username:'
    end
    object lbl_Serial: TLabel
      Left = 8
      Top = 56
      Width = 67
      Height = 13
      Caption = 'Serial number:'
    end
    object Edit_UserName: TEdit
      Left = 8
      Top = 32
      Width = 321
      Height = 21
      TabOrder = 0
      OnChange = Edit_SerialChange
    end
    object Edit_Serial: TEdit
      Left = 8
      Top = 72
      Width = 233
      Height = 21
      TabOrder = 1
      OnChange = Edit_SerialChange
    end
    object btn_GetSer: TButton
      Left = 248
      Top = 72
      Width = 80
      Height = 25
      Caption = '&Get Serial'
      TabOrder = 2
      OnClick = btn_GetSerClick
    end
  end
  object btn_Reset: TButton
    Left = 264
    Top = 160
    Width = 75
    Height = 25
    Caption = 'R&eset'
    TabOrder = 4
    OnClick = btn_ResetClick
  end
  object btn_About: TButton
    Left = 272
    Top = 8
    Width = 75
    Height = 25
    Caption = '&About...'
    TabOrder = 5
    OnClick = btn_AboutClick
  end
  object mxProtector: TmxProtector
    CodeKey = 'Ignore'
    ProtectionTypes = [stRegister]
    Options = [poAutoInit, poCheckSytemTime, poPasswordOnce]
    RegistryRootKey = rkLocalMachine
    Expiration = 37164.4102233333
    MaxStartNumber = 0
    MaxDayNumber = 0
    Version = '1.32'
    OnInvalidSerialNumber = mxProtectorInvalidSerialNumber
    OnGetSerialNumber = mxProtectorGetSerialNumber
    Left = 232
    Top = 8
    UniqueCodeID = 
      '7A4635343544463C3D2732483D3622212056263954262221342A2B242D2B5919' +
      '63611B16115B'
    UniqueID = 
      '217D52746C03176374777F1D7C5E6C1D7665646E1D706C794E066C7A67640067' +
      '021E75547424'
  end
end
