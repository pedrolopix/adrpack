inherited frmScript: TfrmScript
  Caption = 'Script'
  ClientHeight = 379
  ClientWidth = 694
  ExplicitWidth = 710
  ExplicitHeight = 417
  PixelsPerInch = 96
  TextHeight = 13
  inherited PnlBottom: TcxOfficeGizmo
    Top = 343
    Width = 694
    ExplicitTop = 343
    ExplicitWidth = 649
    inherited BtOk: TCGBitBtn
      Left = 527
      ExplicitLeft = 482
    end
    inherited btCancel: TCGBitBtn
      Left = 608
      ExplicitLeft = 563
    end
    object lblError: TcxLabel
      Left = 8
      Top = 6
      Anchors = [akLeft, akTop, akRight]
      AutoSize = False
      Transparent = True
      Height = 27
      Width = 417
    end
    object btCompile: TCGBitBtn
      Left = 424
      Top = 6
      Width = 97
      Height = 25
      Anchors = [akTop, akRight]
      Caption = '&Compile Script'
      TabOrder = 3
      OnClick = btCompileClick
      ResourceName = 'CGWarning18'
      GlyphTemplate = bgWarning18
    end
  end
  inherited PnlMain: TcxOfficeGizmo
    Top = 25
    Width = 694
    Height = 318
    ExplicitTop = 25
    ExplicitWidth = 649
    ExplicitHeight = 318
    object EdScript: TCGFastScriptMemo
      Left = 0
      Top = 0
      Width = 523
      Height = 318
      Align = alClient
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Courier New'
      Font.Style = []
      TabOrder = 0
      Gutter.Font.Charset = DEFAULT_CHARSET
      Gutter.Font.Color = clWindowText
      Gutter.Font.Height = -11
      Gutter.Font.Name = 'Courier New'
      Gutter.Font.Style = []
      Gutter.ShowLineNumbers = True
      Gutter.Gradient = True
      Lines.Strings = (
        'EdScript')
      WantTabs = True
      OnChange = EdScriptChange
      ExplicitWidth = 478
    end
    object ScriptTree: TCGFastScriptTree
      Left = 527
      Top = 0
      Width = 167
      Height = 318
      Align = alRight
      TabOrder = 1
      Properties.ActivePage = ScriptTree.VariablesTS
      Properties.CustomButtons.Buttons = <>
      ExplicitLeft = 482
      ClientRectBottom = 312
      ClientRectLeft = 3
      ClientRectRight = 161
      ClientRectTop = 26
    end
    object cxSplitter1: TcxSplitter
      Left = 523
      Top = 0
      Width = 4
      Height = 318
      AlignSplitter = salRight
      Control = ScriptTree
      ExplicitLeft = 478
    end
  end
  object BarManager: TdxBarManager
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = []
    Categories.Strings = (
      'Standard')
    Categories.ItemsVisibles = (
      2)
    Categories.Visibles = (
      True)
    PopupMenuLinks = <>
    UseSystemFont = True
    Left = 272
    Top = 128
    DockControlHeights = (
      0
      0
      25
      0)
    object dxBarManager1Bar1: TdxBar
      AllowClose = False
      AllowCustomizing = False
      AllowQuickCustomizing = False
      AllowReset = False
      Caption = 'Barra 1'
      CaptionButtons = <>
      DockedDockingStyle = dsTop
      DockedLeft = 0
      DockedTop = 0
      DockingStyle = dsTop
      FloatLeft = 595
      FloatTop = 8
      FloatClientWidth = 0
      FloatClientHeight = 0
      ItemLinks = <
        item
          UserDefine = [udWidth]
          UserWidth = 99
          Visible = True
          ItemName = 'CboSyntax'
        end>
      OneOnRow = True
      Row = 0
      UseOwnFont = False
      UseRestSpace = True
      Visible = True
      WholeRow = True
    end
    object CboSyntax: TdxBarCombo
      Caption = 'Linguagem:'
      Category = 0
      Hint = 'Linguagem:'
      Visible = ivAlways
      OnChange = CboSyntaxChange
      ShowCaption = True
      Sorted = True
      ItemIndex = -1
    end
    object dxBarButton1: TdxBarButton
      Caption = 'New Button'
      Category = 0
      Hint = 'New Button'
      Visible = ivAlways
    end
  end
  object CGSynTextSearchReplace1: TCGSynTextSearchReplace
    SynEdit = EdScript
    Images = CGSynTextSearchReplace1.ImageListDLL
    Left = 280
    Top = 172
  end
end
