inherited DXMainForm: TDXMainForm
  Caption = 'DXMainForm'
  OldCreateOrder = True
  PixelsPerInch = 96
  TextHeight = 13
  inherited pPluginHost: TPanel
    Top = 49
    Height = 263
  end
  object dxBarDockControl1: TdxBarDockControl [1]
    Left = 0
    Top = 0
    Width = 505
    Height = 23
    Align = dalTop
    BarManager = dxBarManager
  end
  inherited ModuleManager: THYModuleManager
    MenuController = HYDXMenuController1
    ToolbarController = HYDXToolbarController1
    Left = 80
    Top = 88
  end
  inherited ActionList: TActionList
    Left = 24
  end
  inherited ImageList: TImageList
    Top = 104
  end
  object HYDXMenuController1: THYDXMenuController
    BarManager = dxBarManager
    Left = 152
    Top = 104
  end
  object HYDXToolbarController1: THYDXToolbarController
    BarManager = dxBarManager
    Left = 152
    Top = 72
  end
  object dxBarManager: TdxBarManager
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    Bars = <
      item
        Caption = 'Main Menu'
        DockControl = dxBarDockControl1
        DockedDockControl = dxBarDockControl1
        DockedLeft = 0
        DockedTop = 0
        FloatLeft = 0
        FloatTop = 0
        FloatClientWidth = 0
        FloatClientHeight = 0
        IsMainMenu = True
        ItemLinks = <
          item
            Item = File1
            Visible = True
          end
          item
            Item = Help1
            Visible = True
          end>
        MultiLine = True
        Name = 'Main Menu'
        OneOnRow = True
        Row = 0
        UseOwnFont = False
        Visible = True
        WholeRow = True
      end
      item
        Caption = 'MainToolbar'
        DockedDockingStyle = dsTop
        DockedLeft = 0
        DockedTop = 0
        DockingStyle = dsTop
        FloatLeft = 604
        FloatTop = 357
        FloatClientWidth = 23
        FloatClientHeight = 22
        ItemLinks = <
          item
            Item = dxBarButton1
            Visible = True
          end
          item
            BeginGroup = True
            Item = dxBarButton2
            Visible = True
          end
          item
            BeginGroup = True
            Item = cbPluginNames
            UserDefine = [udWidth]
            UserWidth = 168
            Visible = True
          end
          item
            Item = dxBarButton3
            Visible = True
          end>
        Name = 'MainToolbar'
        OneOnRow = False
        Row = 0
        UseOwnFont = False
        Visible = True
        WholeRow = False
      end
      item
        Caption = 'Custom 1'
        DockedDockingStyle = dsTop
        DockedLeft = 309
        DockedTop = 0
        DockingStyle = dsTop
        FloatLeft = 604
        FloatTop = 357
        FloatClientWidth = 23
        FloatClientHeight = 22
        ItemLinks = <>
        Name = 'Custom 1'
        OneOnRow = False
        Row = 0
        UseOwnFont = False
        Visible = True
        WholeRow = False
      end>
    Categories.Strings = (
      'Default'
      'File'
      'Help'
      'Menus')
    Categories.ItemsVisibles = (
      2
      2
      2
      2)
    Categories.Visibles = (
      True
      True
      True
      True)
    Images = ImageList
    PopupMenuLinks = <>
    UseSystemFont = True
    Left = 232
    Top = 88
    DockControlHeights = (
      0
      0
      26
      0)
    object File1: TdxBarSubItem
      Caption = '&File'
      Category = 3
      Visible = ivAlways
      ItemLinks = <
        item
          Item = Exit1
          Visible = True
        end>
    end
    object Exit1: TdxBarButton
      Caption = 'E&xit'
      Category = 1
      Visible = ivAlways
      ImageIndex = 0
      OnClick = actExitExecute
    end
    object Help1: TdxBarSubItem
      Caption = '&Help'
      Category = 3
      Visible = ivAlways
      ItemLinks = <
        item
          Item = Contents1
          Visible = True
        end
        item
          Item = About1
          Visible = True
        end>
    end
    object Contents1: TdxBarButton
      Caption = '&Support'
      Category = 2
      Visible = ivAlways
      ImageIndex = 1
      OnClick = actSupportExecute
    end
    object About1: TdxBarButton
      Caption = '&About...'
      Category = 2
      Visible = ivAlways
    end
    object dxBarButton1: TdxBarButton
      Action = actExit
      Category = 0
    end
    object dxBarButton2: TdxBarButton
      Action = actSupport
      Category = 0
    end
    object dxBarButton3: TdxBarButton
      Action = actLoadPlugin
      Category = 0
    end
    object cbPluginNames: TdxBarCombo
      Caption = 'Plugins'
      Category = 0
      Hint = 'Plugins'
      Visible = ivAlways
      ShowCaption = True
      Width = 100
      ItemIndex = -1
    end
  end
end
