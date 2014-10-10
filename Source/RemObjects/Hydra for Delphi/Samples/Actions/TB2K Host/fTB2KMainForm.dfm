inherited TB2KMainForm: TTB2KMainForm
  Caption = 'TB2KMainForm'
  OldCreateOrder = True
  PixelsPerInch = 96
  TextHeight = 13
  inherited pPluginHost: TPanel
    Top = 49
    Height = 263
  end
  object TBDock1: TTBDock [1]
    Left = 0
    Top = 0
    Width = 505
    Height = 49
    object tb2kMenuBar: TTBToolbar
      Left = 0
      Top = 0
      Align = alTop
      Caption = 'tb2kMenuBar'
      CloseButton = False
      DefaultDock = TBDock1
      FullSize = True
      Images = ImageList
      MenuBar = True
      ProcessShortCuts = True
      ShrinkMode = tbsmWrap
      TabOrder = 0
      object File1: TTBSubmenuItem
        Caption = '&File'
        object Exit1: TTBItem
          Caption = 'E&xit'
          ImageIndex = 0
          OnClick = actExitExecute
        end
      end
      object Help1: TTBSubmenuItem
        Caption = '&Help'
        object Contents1: TTBItem
          Caption = '&Support'
          ImageIndex = 1
          OnClick = actSupportExecute
        end
        object About1: TTBItem
          Caption = '&About...'
        end
      end
    end
    object tb2kMainToolbar: TTBToolbar
      Left = 0
      Top = 23
      Align = alTop
      Caption = 'tb2kMainToolbar'
      Images = ImageList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      object TBItem1: TTBItem
        Action = actExit
      end
      object TBSeparatorItem1: TTBSeparatorItem
      end
      object TBItem2: TTBItem
        Action = actSupport
      end
      object TBSeparatorItem2: TTBSeparatorItem
      end
      object TBControlItem1: TTBControlItem
        Control = cbPluginNames
      end
      object TBItem3: TTBItem
        Action = actLoadPlugin
      end
      object cbPluginNames: TComboBox
        Left = 58
        Top = 0
        Width = 203
        Height = 21
        Style = csDropDownList
        ItemHeight = 13
        TabOrder = 0
      end
    end
    object TBToolbar1: TTBToolbar
      Left = 294
      Top = 23
      Caption = 'TBToolbar1'
      DockPos = 224
      TabOrder = 2
    end
  end
  inherited ModuleManager: THYModuleManager
    MenuController = HYTB2KMenuController1
    ToolbarController = HYTB2KToolbarController1
    Left = 48
  end
  object HYTB2KToolbarController1: THYTB2KToolbarController
    Dock = TBDock1
    Left = 104
    Top = 48
  end
  object HYTB2KMenuController1: THYTB2KMenuController
    MenuBar = tb2kMenuBar
    Left = 104
    Top = 80
  end
end
