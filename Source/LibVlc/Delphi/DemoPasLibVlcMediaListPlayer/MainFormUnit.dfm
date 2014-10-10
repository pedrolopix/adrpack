object MainForm: TMainForm
  Left = 147
  Top = 120
  Width = 769
  Height = 559
  Caption = 'MainForm'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object BottomPanel: TPanel
    Left = 0
    Top = 472
    Width = 761
    Height = 53
    Align = alBottom
    TabOrder = 0
    object PlayBtn: TButton
      Left = 12
      Top = 16
      Width = 50
      Height = 25
      Caption = 'Play'
      TabOrder = 0
      OnClick = PlayBtnClick
    end
    object PrevBtn: TButton
      Left = 140
      Top = 16
      Width = 50
      Height = 25
      Caption = 'Prev'
      TabOrder = 1
      OnClick = PrevBtnClick
    end
    object NextBtn: TButton
      Left = 196
      Top = 16
      Width = 50
      Height = 25
      Caption = 'Next'
      TabOrder = 2
      OnClick = NextBtnClick
    end
    object StopBtn: TButton
      Left = 260
      Top = 16
      Width = 50
      Height = 25
      Caption = 'Stop'
      TabOrder = 3
      OnClick = StopBtnClick
    end
    object ClearBtn: TButton
      Left = 420
      Top = 16
      Width = 50
      Height = 25
      Caption = 'Clear'
      TabOrder = 4
      OnClick = ClearBtnClick
    end
    object PlayModeNormalBtn: TButton
      Left = 492
      Top = 16
      Width = 75
      Height = 25
      Caption = 'Play Normal'
      TabOrder = 5
      OnClick = PlayModeNormalBtnClick
    end
    object PlayModeLoopBtn: TButton
      Left = 580
      Top = 16
      Width = 75
      Height = 25
      Caption = 'PlayLoop'
      TabOrder = 6
      OnClick = PlayModeLoopBtnClick
    end
    object PlayModeRepeatBtn: TButton
      Left = 669
      Top = 16
      Width = 75
      Height = 25
      Caption = 'Play Repeat'
      TabOrder = 7
      OnClick = PlayModeRepeatBtnClick
    end
    object PauseBtn: TButton
      Left = 76
      Top = 16
      Width = 50
      Height = 25
      Caption = 'Pause'
      TabOrder = 8
      OnClick = PauseBtnClick
    end
  end
  object RightPanel: TPanel
    Left = 412
    Top = 0
    Width = 349
    Height = 472
    Align = alRight
    BevelOuter = bvNone
    TabOrder = 1
    object PlayListBox: TListBox
      Left = 0
      Top = 0
      Width = 349
      Height = 145
      Align = alTop
      ItemHeight = 13
      TabOrder = 0
      OnClick = PlayListBoxClick
    end
    object EventsMemo: TMemo
      Left = 0
      Top = 145
      Width = 349
      Height = 327
      Align = alClient
      BevelInner = bvNone
      BevelOuter = bvNone
      BorderStyle = bsNone
      ScrollBars = ssBoth
      TabOrder = 1
      WordWrap = False
    end
  end
  object LeftPanel: TPanel
    Left = 0
    Top = 0
    Width = 412
    Height = 472
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 2
    object Player: TPasLibVlcPlayer
      Left = 0
      Top = 0
      Width = 412
      Height = 439
      Align = alClient
      VideoOnTop = True
      UseOverlay = True
      SnapShotFmt = 'png'
      OnMediaPlayerEndReached = PlayerMediaPlayerEndReached
      OnMediaPlayerTimeChanged = PlayerMediaPlayerTimeChanged
      OnMediaPlayerPositionChanged = PlayerMediaPlayerPositionChanged
      OnMediaPlayerLengthChanged = PlayerMediaPlayerLengthChanged
      UseEvents = True
    end
    object InfoPanel: TPanel
      Left = 0
      Top = 439
      Width = 412
      Height = 33
      Align = alBottom
      BevelOuter = bvNone
      TabOrder = 1
      object TimePanel: TPanel
        Left = 336
        Top = 0
        Width = 76
        Height = 33
        Align = alRight
        BevelOuter = bvNone
        TabOrder = 0
      end
      object TrackBar: TTrackBar
        Left = 0
        Top = 0
        Width = 336
        Height = 33
        Align = alClient
        Max = 100
        Orientation = trHorizontal
        PageSize = 10
        Frequency = 5
        Position = 0
        SelEnd = 0
        SelStart = 0
        TabOrder = 1
        TickMarks = tmBottomRight
        TickStyle = tsAuto
      end
    end
  end
  object PasLibVlcMediaList1: TPasLibVlcMediaList
    Player = Player
    OnItemAdded = PasLibVlcMediaList1ItemAdded
    OnItemDeleted = PasLibVlcMediaList1ItemDeleted
    OnNextItemSet = PasLibVlcMediaList1NextItemSet
    Left = 428
    Top = 16
  end
end
