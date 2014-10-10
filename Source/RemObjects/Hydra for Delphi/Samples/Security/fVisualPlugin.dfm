object VisualPlugin: TVisualPlugin
  Left = 179
  Top = 63
  AutoScroll = False
  Caption = 'VisualPlugin'
  ClientHeight = 336
  ClientWidth = 492
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PluginActions = ActionList
  PixelsPerInch = 96
  TextHeight = 13
  object ListBox: TListBox
    Left = 6
    Top = 32
    Width = 481
    Height = 300
    Anchors = [akLeft, akTop, akRight, akBottom]
    ItemHeight = 13
    TabOrder = 0
  end
  object Button1: TButton
    Left = 334
    Top = 3
    Width = 75
    Height = 25
    Action = actAdd
    Anchors = [akTop, akRight]
    TabOrder = 1
  end
  object Button2: TButton
    Left = 412
    Top = 3
    Width = 75
    Height = 25
    Action = actDelete
    Anchors = [akTop, akRight]
    TabOrder = 2
  end
  object eText: TEdit
    Left = 8
    Top = 5
    Width = 321
    Height = 21
    Anchors = [akLeft, akTop, akRight]
    TabOrder = 3
    Text = 'Some text...'
  end
  object ActionList: TActionList
    Left = 72
    Top = 72
    object actAdd: THYHydraAction
      Category = 'Hydra'
      Caption = '&Add'
      OnExecute = actAddExecute
      RequiredPrivilege = 'ADD'
      DisableOptions = [adoHide, adoDisable]
      DisplayOptions = [adsMainMenu, adsToolBar, adsSideBar]
    end
    object actDelete: THYHydraAction
      Category = 'Hydra'
      Caption = '&Delete'
      OnExecute = actDeleteExecute
      RequiredPrivilege = 'DELETE'
      DisableOptions = [adoHide, adoDisable]
      DisplayOptions = [adsMainMenu, adsToolBar, adsSideBar]
    end
  end
end
