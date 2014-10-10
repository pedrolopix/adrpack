object HostForm: THostForm
  Left = 179
  Top = 69
  AutoScroll = False
  Caption = 'Advanced Visual Plugin Demo'
  ClientHeight = 332
  ClientWidth = 638
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Menu = MainMenu
  OldCreateOrder = False
  OnClose = FormClose
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Splitter1: TSplitter
    Left = 177
    Top = 0
    Width = 5
    Height = 313
    Cursor = crHSplit
    Beveled = True
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 313
    Width = 638
    Height = 19
    Panels = <>
    SimplePanel = False
  end
  object TreeView: TTreeView
    Left = 0
    Top = 0
    Width = 177
    Height = 313
    Align = alLeft
    Indent = 19
    TabOrder = 1
    OnDblClick = TreeViewDblClick
  end
  object MainPanel: TPanel
    Left = 182
    Top = 0
    Width = 456
    Height = 313
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 2
  end
  object MainMenu: TMainMenu
    Images = ImageList
    Left = 9
    Top = 192
    object File1: TMenuItem
      Caption = '&File'
      object Exit1: TMenuItem
        Action = actExit
      end
    end
    object miPlugin: TMenuItem
      Caption = '&Plugin'
    end
  end
  object ModuleManager: THYModuleManager
    AutoLoad = False
    EnforceSecurity = False
    ResolveInterfacesToOwner = True
    Left = 40
    Top = 160
  end
  object ActionList: TActionList
    Left = 40
    Top = 192
    object actExit: TAction
      Caption = 'E&xit'
      OnExecute = actExitExecute
    end
  end
  object ImageList: TImageList
    Left = 72
    Top = 192
  end
end
