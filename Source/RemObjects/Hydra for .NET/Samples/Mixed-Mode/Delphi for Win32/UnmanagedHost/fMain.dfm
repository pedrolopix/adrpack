object MainForm: TMainForm
  Left = 300
  Top = 300
  Caption = 'I am an unmanaged Hydra Host Application (written in Delphi)'
  ClientHeight = 419
  ClientWidth = 512
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  OnClose = FormClose
  OnCreate = FormCreate
  DesignSize = (
    512
    419)
  PixelsPerInch = 96
  TextHeight = 13
  object pnl_Host: TPanel
    Left = 8
    Top = 8
    Width = 496
    Height = 265
    Anchors = [akLeft, akTop, akRight, akBottom]
    BevelOuter = bvLowered
    BorderWidth = 1
    Caption = 'plugins will dock here'
    TabOrder = 0
  end
  object lb_Plugins: TListBox
    Left = 8
    Top = 279
    Width = 496
    Height = 101
    Anchors = [akLeft, akRight, akBottom]
    ItemHeight = 13
    TabOrder = 1
    OnDblClick = lb_PluginsDblClick
  end
  object Button1: TButton
    Left = 429
    Top = 386
    Width = 75
    Height = 25
    Anchors = [akRight, akBottom]
    Caption = '&Test'
    TabOrder = 2
    OnClick = Button1Click
  end
  object HYModuleManager1: THYModuleManager
    AutoLoad = False
    EnforceSecurity = False
    ResolveInterfacesToOwner = True
    Left = 16
    Top = 16
  end
end
