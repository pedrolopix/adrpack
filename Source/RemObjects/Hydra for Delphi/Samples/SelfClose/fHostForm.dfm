object Form1: TForm1
  Left = 378
  Top = 149
  AutoScroll = False
  Caption = 'Host Application'
  ClientHeight = 388
  ClientWidth = 434
  Color = clBtnFace
  Constraints.MinHeight = 415
  Constraints.MinWidth = 250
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
  object bbCreatePlugin: TBitBtn
    Left = 9
    Top = 14
    Width = 96
    Height = 25
    Caption = '&Create Plugins'
    TabOrder = 0
    OnClick = bbCreatePluginClick
  end
  object bbDestroyAll: TBitBtn
    Left = 113
    Top = 14
    Width = 120
    Height = 25
    Caption = '&Destroy All Plugins'
    TabOrder = 1
    OnClick = bbDestroyAllClick
  end
  object Panel1: TPanel
    Left = 9
    Top = 54
    Width = 416
    Height = 104
    Anchors = [akLeft, akTop, akRight]
    TabOrder = 2
  end
  object Panel2: TPanel
    Left = 9
    Top = 166
    Width = 416
    Height = 104
    Anchors = [akLeft, akTop, akRight]
    TabOrder = 3
  end
  object Panel3: TPanel
    Left = 9
    Top = 278
    Width = 416
    Height = 104
    Anchors = [akLeft, akTop, akRight]
    TabOrder = 4
  end
  object ModuleManager: THYModuleManager
    AutoLoad = False
    EnforceSecurity = False
    ResolveInterfacesToOwner = True
    Left = 152
    Top = 96
  end
  object Timer: TTimer
    Enabled = False
    Interval = 100
    OnTimer = TimerTimer
    Left = 272
    Top = 16
  end
end
