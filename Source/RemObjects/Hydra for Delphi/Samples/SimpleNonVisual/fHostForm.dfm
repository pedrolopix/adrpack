object Form1: TForm1
  Left = 320
  Top = 181
  AutoScroll = False
  Caption = 'Simple NonVisual Plugin Demo'
  ClientHeight = 269
  ClientWidth = 319
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnClose = FormClose
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object bLoad: TButton
    Left = 6
    Top = 8
    Width = 75
    Height = 25
    Caption = 'Load'
    TabOrder = 0
    OnClick = bLoadClick
  end
  object bUnload: TButton
    Left = 86
    Top = 8
    Width = 75
    Height = 25
    Caption = 'Unload'
    TabOrder = 1
    OnClick = bUnloadClick
  end
  object bStart: TButton
    Left = 8
    Top = 56
    Width = 75
    Height = 25
    Caption = 'Start'
    TabOrder = 2
    OnClick = bStartClick
  end
  object bStop: TButton
    Left = 8
    Top = 88
    Width = 75
    Height = 25
    Caption = 'Stop'
    TabOrder = 3
    OnClick = bStopClick
  end
  object bPause: TButton
    Left = 8
    Top = 120
    Width = 75
    Height = 25
    Caption = 'Pause'
    TabOrder = 4
    OnClick = bPauseClick
  end
  object bResume: TButton
    Left = 8
    Top = 152
    Width = 75
    Height = 25
    Caption = 'Resume'
    TabOrder = 5
    OnClick = bResumeClick
  end
  object Memo: TMemo
    Left = 88
    Top = 56
    Width = 225
    Height = 208
    Anchors = [akLeft, akTop, akRight, akBottom]
    TabOrder = 6
  end
  object ModuleManager: THYModuleManager
    AutoLoad = False
    EnforceSecurity = False
    ResolveInterfacesToOwner = True
    OnPluginMessage = ModuleManagerPluginMessage
    Left = 168
    Top = 8
  end
end
