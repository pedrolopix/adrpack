inherited VCLMainForm: TVCLMainForm
  Caption = 'VCLMainForm'
  Menu = MainMenu
  OldCreateOrder = True
  PixelsPerInch = 96
  TextHeight = 13
  object ToolBar1: TToolBar [0]
    Left = 0
    Top = 0
    Width = 505
    Height = 29
    Caption = 'ToolBar1'
    Images = ImageList
    TabOrder = 0
    object ToolButton1: TToolButton
      Left = 0
      Top = 2
      Action = actExit
    end
    object ToolButton3: TToolButton
      Left = 23
      Top = 2
      Width = 8
      Caption = 'ToolButton3'
      ImageIndex = 2
      Style = tbsSeparator
    end
    object ToolButton2: TToolButton
      Left = 31
      Top = 2
      Action = actSupport
    end
    object ToolButton4: TToolButton
      Left = 54
      Top = 2
      Width = 8
      Caption = 'ToolButton4'
      ImageIndex = 2
      Style = tbsSeparator
    end
    object cbPlugins: TComboBox
      Left = 62
      Top = 2
      Width = 203
      Height = 21
      Style = csDropDownList
      ItemHeight = 13
      TabOrder = 0
    end
    object ToolButton5: TToolButton
      Left = 265
      Top = 2
      Action = actLoadPlugin
      ParentShowHint = False
      ShowHint = True
    end
  end
  object MainPanel: TPanel [1]
    Left = 0
    Top = 29
    Width = 505
    Height = 65
    Align = alClient
    BevelOuter = bvLowered
    TabOrder = 1
  end
  object StatusBar: TStatusBar [2]
    Left = 0
    Top = 94
    Width = 505
    Height = 19
    Panels = <>
  end
  inherited pPluginHost: TPanel
    Top = 29
    Height = 65
    TabOrder = 3
  end
  inherited ModuleManager: THYModuleManager
    MenuController = HYStdVCLMenuController1
    ToolbarController = HYStdVCLToolbarController1
  end
  object MainMenu: TMainMenu
    Images = ImageList
    Left = 104
    Top = 64
    object File1: TMenuItem
      Caption = '&File'
      object Exit1: TMenuItem
        Caption = 'E&xit'
        ImageIndex = 0
        OnClick = actExitExecute
      end
    end
    object Help1: TMenuItem
      Caption = '&Help'
      object Contents1: TMenuItem
        Caption = '&Support'
        ImageIndex = 1
        OnClick = actSupportExecute
      end
      object About1: TMenuItem
        Caption = '&About...'
      end
    end
  end
  object HYStdVCLMenuController1: THYStdVCLMenuController
    MainMenu = MainMenu
    Left = 136
    Top = 48
  end
  object HYStdVCLToolbarController1: THYStdVCLToolbarController
    Left = 136
    Top = 80
  end
  object HYPluginControlsRepository1: THYPluginControlsRepository
    MergeOptions = [mcoMenuItems, mcoToolbars]
    MenuItems = <>
    Toolbars = <>
    Left = 272
    Top = 53
  end
end
