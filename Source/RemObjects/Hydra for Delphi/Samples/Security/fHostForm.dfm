object HostForm: THostForm
  Left = 171
  Top = 79
  AutoScroll = False
  Caption = 'HostForm'
  ClientHeight = 261
  ClientWidth = 457
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Menu = MainMenu
  OldCreateOrder = False
  OnClose = FormClose
  OnHide = FormHide
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object StatusBar: TStatusBar
    Left = 0
    Top = 242
    Width = 457
    Height = 19
    Panels = <>
    SimplePanel = False
  end
  object MainPanel: TPanel
    Left = 0
    Top = 0
    Width = 457
    Height = 242
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 1
  end
  object MainMenu: TMainMenu
    Left = 8
    Top = 8
    object File1: TMenuItem
      Caption = '&File'
      object Logout1: TMenuItem
        Action = actLogout
      end
      object N1: TMenuItem
        Caption = '-'
      end
      object Exit1: TMenuItem
        Action = actExit
      end
    end
  end
  object ActionList: TActionList
    Left = 40
    Top = 8
    object actLogout: TAction
      Caption = '&Logout...'
      OnExecute = actLogoutExecute
    end
    object actExit: TAction
      Caption = 'E&xit'
      OnExecute = actExitExecute
    end
  end
  object ModuleManager: THYModuleManager
    ModulesToLoad.Strings = (
      'SecureModule.dll')
    AutoLoad = False
    EnforceSecurity = True
    UserProfile = MainData.UserProfile
    ResolveInterfacesToOwner = True
    Left = 72
    Top = 8
  end
end
