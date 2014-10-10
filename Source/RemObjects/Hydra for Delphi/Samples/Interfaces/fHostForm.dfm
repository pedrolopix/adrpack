object Form1: TForm1
  Left = 143
  Top = 94
  AutoScroll = False
  Caption = 'Simple Interface Communication Demo'
  ClientHeight = 330
  ClientWidth = 495
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnClose = FormClose
  OnCreate = FormCreate
  OnDestroy = FormDestroy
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
  object HostPanel1: TPanel
    Left = 6
    Top = 40
    Width = 483
    Height = 113
    Anchors = [akLeft, akTop, akRight]
    TabOrder = 2
  end
  object HostPanel2: TPanel
    Left = 4
    Top = 160
    Width = 483
    Height = 163
    Anchors = [akLeft, akTop, akRight, akBottom]
    TabOrder = 3
  end
  object ModuleManager: THYModuleManager
    AutoLoad = False
    EnforceSecurity = False
    ResolveInterfacesToOwner = True
    Left = 16
    Top = 48
  end
end
