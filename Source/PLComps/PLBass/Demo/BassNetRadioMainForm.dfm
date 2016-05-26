object Form1: TForm1
  Left = 382
  Top = 162
  Width = 570
  Height = 352
  Caption = 'PLBass'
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
  object lblDownloadPosition: TLabel
    Left = 352
    Top = 12
    Width = 95
    Height = 13
    Caption = 'lblDownloadPosition'
  end
  object lblIsMuted: TLabel
    Left = 352
    Top = 28
    Width = 48
    Height = 13
    Caption = 'lblIsMuted'
  end
  object lblQuiet: TLabel
    Left = 352
    Top = 44
    Width = 35
    Height = 13
    Caption = 'lblQuiet'
  end
  object lblInfo: TLabel
    Left = 40
    Top = 8
    Width = 28
    Height = 13
    Caption = 'lblInfo'
  end
  object Label1: TLabel
    Left = 352
    Top = 60
    Width = 32
    Height = 13
    Caption = 'estado'
  end
  object lblLevel: TLabel
    Left = 184
    Top = 272
    Width = 36
    Height = 13
    Caption = 'lblLevel'
  end
  object lblretry: TLabel
    Left = 352
    Top = 76
    Width = 44
    Height = 13
    Caption = 'timesretry'
  end
  object edUrl: TEdit
    Left = 40
    Top = 32
    Width = 265
    Height = 21
    TabOrder = 0
    Text = 'http://radios.dotsi.pt:2199/tunein/tomas_testes.pls'
  end
  object btPlay: TButton
    Left = 120
    Top = 72
    Width = 75
    Height = 25
    Caption = 'btPlay'
    TabOrder = 1
    OnClick = btPlayClick
  end
  object btOpen: TButton
    Left = 40
    Top = 72
    Width = 75
    Height = 25
    Caption = 'btOpen'
    TabOrder = 2
    OnClick = btOpenClick
  end
  object btStop: TButton
    Left = 200
    Top = 72
    Width = 75
    Height = 25
    Caption = 'btStop'
    TabOrder = 3
    OnClick = btStopClick
  end
  object btValido: TButton
    Left = 40
    Top = 104
    Width = 75
    Height = 25
    Caption = 'btValido'
    TabOrder = 4
    OnClick = btValidoClick
  end
  object btMute: TButton
    Left = 200
    Top = 104
    Width = 75
    Height = 25
    Caption = 'btMute'
    TabOrder = 5
    OnClick = btMuteClick
  end
  object btPlayWakeOnSound: TButton
    Left = 40
    Top = 152
    Width = 121
    Height = 25
    Caption = 'btPlayWakeOnSound'
    TabOrder = 6
    OnClick = btPlayWakeOnSoundClick
  end
  object btPlayOnBuffer: TButton
    Left = 40
    Top = 184
    Width = 121
    Height = 25
    Caption = 'btPlayOnBuffer'
    TabOrder = 7
    OnClick = btPlayOnBufferClick
  end
  object sldrVolume1: TSlider
    Left = 296
    Top = 104
    Width = 49
    Height = 121
    NumThumbStates = 2
    Orientation = soVertical
    Options = [soShowFocus, soShowPoints, soSmooth]
    Increment = 10
    MinValue = 0
    MaxValue = 100
    Value = 0
    TabOrder = 8
    Sliding = False
    OnChange = sldrVolume1Change
  end
  object sldrVolumeAmp: TSlider
    Left = 352
    Top = 104
    Width = 49
    Height = 121
    NumThumbStates = 2
    Orientation = soVertical
    Options = [soShowFocus, soShowPoints, soSmooth]
    Increment = 10
    MinValue = 0
    MaxValue = 100
    Value = 0
    TabOrder = 9
    Sliding = False
    OnChange = sldrVolumeAmpChange
  end
  object pb1: TProgressBar
    Left = 188
    Top = 148
    Width = 17
    Height = 117
    Min = 0
    Max = 32768
    Orientation = pbVertical
    TabOrder = 10
  end
  object pb2: TProgressBar
    Left = 212
    Top = 148
    Width = 17
    Height = 117
    Min = 0
    Max = 32768
    Orientation = pbVertical
    TabOrder = 11
  end
  object tmr1: TTimer
    Interval = 100
    OnTimer = tmr1Timer
    Left = 320
    Top = 112
  end
  object plbass: TPLBass
    Left = 480
    Top = 160
  end
  object plbstrm: TPLBassStream
    PLBass = plbass
    Volume = 10000
    VolumeAmp = 50
    OnStop = plbstrmStop
    OnLevel = plbstrmLevel
    onTimer = plbstrmTimer
    RetryOnFail = True
    RetryAfterMs = 2000
    RetryQuitMs = 10000
    Left = 480
    Top = 216
  end
end
