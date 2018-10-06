object Form1: TForm1
  Left = 365
  Top = 137
  Caption = 'Form1'
  ClientHeight = 516
  ClientWidth = 972
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 472
    Top = 376
    Width = 32
    Height = 13
    Caption = 'Label1'
  end
  object DevicesOut: TListBox
    Left = 16
    Top = 112
    Width = 201
    Height = 121
    ItemHeight = 13
    TabOrder = 0
  end
  object byInit: TButton
    Left = 208
    Top = 16
    Width = 75
    Height = 25
    Caption = 'byInit'
    TabOrder = 1
    OnClick = byInitClick
  end
  object DevicesIn: TListBox
    Left = 224
    Top = 112
    Width = 201
    Height = 121
    ItemHeight = 13
    TabOrder = 2
    OnClick = DevicesInClick
  end
  object LinesIn: TListBox
    Left = 224
    Top = 239
    Width = 201
    Height = 121
    ItemHeight = 13
    TabOrder = 3
    OnClick = LinesInClick
  end
  object TrackBar1: TTrackBar
    Left = 442
    Top = 220
    Width = 24
    Height = 150
    Max = 100
    Orientation = trVertical
    ParentShowHint = False
    PageSize = 1
    Position = 100
    ShowHint = True
    TabOrder = 4
    TickMarks = tmBoth
    TickStyle = tsNone
    OnChange = TrackBar1Change
  end
  object btPlay: TButton
    Left = 488
    Top = 256
    Width = 75
    Height = 25
    Caption = 'btPlay'
    TabOrder = 5
    OnClick = btPlayClick
  end
  object PLBass1: TPLBass
    Left = 36
    Top = 12
  end
  object PLBassStream1: TPLBassStream
    PLBass = PLBass1
    Volume = 10000
    VolumeAmp = 50
    RetryOnFail = True
    RetryAfterMs = 1000
    RetryQuitMs = 180000
    Left = 104
    Top = 8
  end
  object PLBassMixerRecord1: TPLBassMixerRecord
    PLBass = PLBass1
    Device = 2
    Line = 1
    Volume = 100
    MaxVolume = 1000
    Left = 104
    Top = 64
  end
end
