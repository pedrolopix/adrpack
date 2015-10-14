object CGDelphiOptionsForm: TCGDelphiOptionsForm
  Left = 0
  Top = 0
  Caption = 'Delphi Options'
  ClientHeight = 357
  ClientWidth = 652
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object PageControl1: TPageControl
    Left = 0
    Top = 0
    Width = 652
    Height = 316
    ActivePage = TabSheet
    Align = alClient
    PopupMenu = PopupMenu
    TabOrder = 0
    object TabSheet: TTabSheet
      Caption = 'BrowsePath'
      DesignSize = (
        644
        288)
      object ListBox: TListBox
        Left = 8
        Top = 8
        Width = 624
        Height = 224
        Anchors = [akLeft, akTop, akRight, akBottom]
        ItemHeight = 13
        TabOrder = 0
        OnDblClick = ListBoxDblClick
      end
      object edPath: TEdit
        Left = 8
        Top = 249
        Width = 407
        Height = 21
        Anchors = [akLeft, akRight, akBottom]
        BevelEdges = [beLeft, beRight, beBottom]
        PopupMenu = PopupMenu
        TabOrder = 3
      end
      object BtAdd: TButton
        Left = 504
        Top = 247
        Width = 61
        Height = 25
        Anchors = [akRight, akBottom]
        Caption = 'Add'
        TabOrder = 1
        OnClick = BtAddClick
      end
      object EdSubFolders: TCheckBox
        Left = 428
        Top = 251
        Width = 70
        Height = 17
        Anchors = [akRight, akBottom]
        Caption = 'SubFolders'
        Checked = True
        State = cbChecked
        TabOrder = 4
      end
      object btRemove: TButton
        Left = 571
        Top = 247
        Width = 61
        Height = 25
        Anchors = [akRight, akBottom]
        Caption = 'Remove'
        TabOrder = 2
        OnClick = btRemoveClick
      end
    end
    object TabSheet2: TTabSheet
      Caption = 'Environment Options'
      ImageIndex = 1
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object ValueList: TValueListEditor
        Left = 0
        Top = 0
        Width = 644
        Height = 288
        Align = alClient
        Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goColSizing, goThumbTracking]
        PopupMenu = PopupMenu
        TabOrder = 0
        ColWidths = (
          165
          473)
      end
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 316
    Width = 652
    Height = 41
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 1
    DesignSize = (
      652
      41)
    object btCancel: TButton
      Left = 563
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
      Caption = 'Cancel'
      TabOrder = 1
      OnClick = btCancelClick
    end
    object BtOK: TButton
      Left = 482
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
      Caption = 'OK'
      TabOrder = 0
      OnClick = BtOKClick
    end
  end
  object PopupMenu: TPopupMenu
    Left = 456
    Top = 76
    object SavetoFile1: TMenuItem
      Caption = 'Save Envoriment Options to...'
      OnClick = SavetoFile1Click
    end
    object Add3rdPartSource1: TMenuItem
      Caption = 'Add 3rdPart Source'
      OnClick = Add3rdPartSource1Click
    end
    object AddCGPacksSource1: TMenuItem
      Caption = 'Add CGPacks Source'
      OnClick = AddCGPacksSource1Click
    end
    object AddWakePacksSource1: TMenuItem
      Caption = 'Add Wake Packs Source'
      OnClick = AddWakePacksSource1Click
    end
    object RemoveDuplicates1: TMenuItem
      Caption = 'Repair'
      OnClick = RemoveDuplicates1Click
    end
    object AddDefault1: TMenuItem
      Caption = 'Add Default'
      OnClick = AddDefault1Click
    end
  end
end
