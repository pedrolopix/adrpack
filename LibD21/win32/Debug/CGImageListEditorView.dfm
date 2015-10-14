object CGImageListEditorForm: TCGImageListEditorForm
  Left = 327
  Top = 272
  Anchors = [akLeft, akTop, akRight, akBottom]
  BorderIcons = [biSystemMenu]
  Caption = 'CGImageListDLL'
  ClientHeight = 324
  ClientWidth = 534
  Color = clBtnFace
  Constraints.MinHeight = 352
  Constraints.MinWidth = 329
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -10
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = True
  ShowHint = True
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 13
  object cxOfficeGizmo: TcxOfficeGizmo
    Left = 0
    Top = 0
    Width = 534
    Height = 324
    Align = alClient
    Kind = gkVGradient
    TabOrder = 0
    DesignSize = (
      534
      324)
    object gbImages: TcxGroupBox
      Left = 4
      Top = 4
      Anchors = [akLeft, akTop, akRight, akBottom]
      Caption = 'Imagens'
      TabOrder = 3
      Transparent = True
      Height = 313
      Width = 292
      object lvImages: TListView
        Left = 2
        Top = 18
        Width = 288
        Height = 267
        Hint = 'Adicionar Image'
        Align = alClient
        Columns = <>
        DragMode = dmAutomatic
        HideSelection = False
        IconOptions.AutoArrange = True
        MultiSelect = True
        ReadOnly = True
        PopupMenu = pmCommands
        ShowColumnHeaders = False
        TabOrder = 0
        OnEndDrag = lvImagesEndDrag
        OnDragOver = lvImagesDragOver
        OnKeyDown = lvImagesKeyDown
        OnStartDrag = lvImagesStartDrag
      end
      object dxBarDockControl1: TdxBarDockControl
        Left = 2
        Top = 285
        Width = 288
        Height = 26
        Align = dalBottom
        BarManager = BarManager
        UseOwnColor = True
      end
    end
    object gbSelectedImage: TcxGroupBox
      Left = 303
      Top = 4
      Anchors = [akTop, akRight, akBottom]
      Caption = 'Imagem Selecionada'
      TabOrder = 4
      Transparent = True
      DesignSize = (
        225
        281)
      Height = 281
      Width = 225
      object pbPreview: TPaintBox
        Left = 10
        Top = 16
        Width = 205
        Height = 205
        Anchors = [akLeft, akTop, akRight]
        OnMouseDown = pbPreviewMouseDown
        OnMouseMove = pbPreviewMouseMove
        OnPaint = pbPreviewPaint
      end
      object lbTransparentColor: TLabel
        Left = 9
        Top = 225
        Width = 81
        Height = 13
        Anchors = [akLeft, akBottom]
        Caption = 'C'#244'r transparente:'
        Transparent = True
      end
      object cbTransparentColor: TComboBox
        Left = 10
        Top = 242
        Width = 206
        Height = 21
        Anchors = [akLeft, akRight, akBottom]
        TabOrder = 0
        OnChange = cbTransparentColorChange
        OnExit = cbTransparentColorExit
      end
    end
    object btnApply: TcxButton
      Left = 453
      Top = 292
      Width = 75
      Height = 25
      Action = CGImageListEditor.actApply
      Anchors = [akRight, akBottom]
      Glyph.Data = {
        CE040000424DCE04000000000000360000002800000012000000150000000100
        18000000000098040000C30E0000C30E00000000000000000000CED7D6CED7D6
        CED7D6CED7D6CED7D6CED7D6CED7D6CED7D6CED7D6CED7D6CED7D6CED7D6CED7
        D6CED7D6CED7D6CED7D6CED7D6CED7D60000CED7D6CED7D6CED7D6CED7D6CED7
        D6CED7D6CED7D6CED7D6CED7D6CED7D6CED7D6CED7D6CED7D6CED7D6CED7D6CE
        D7D6CED7D6CED7D60000CED7D6CED7D6CED7D6CED7D6CED7D60000007B797BCE
        D7D6CED7D6CED7D6CED7D6CED7D6CED7D6CED7D6CED7D6CED7D6CED7D6CED7D6
        0000CED7D6CED7D6CED7D6CED7D6CED7D67B797B0000007B797BCED7D6CED7D6
        CED7D6CED7D6CED7D6CED7D6CED7D6CED7D6CED7D6CED7D60000CED7D6CED7D6
        CED7D6CED7D6CED7D6CED7D60000000000007B797BCED7D6CED7D6CED7D6CED7
        D6CED7D6CED7D6CED7D6CED7D6CED7D60000CED7D6CED7D6CED7D6CED7D6CED7
        D6CED7D600000000FFFF0000007B797BCED7D6CED7D6CED7D6CED7D6CED7D6CE
        D7D6CED7D6CED7D60000CED7D6CED7D6CED7D6CED7D600000000000000000000
        000000FFFF0000007B797BCED7D6CED7D6CED7D6CED7D6CED7D6CED7D6CED7D6
        0000CED7D6CED7D6CED7D6CED7D600000000FFFF00FFFFFFFFFF00FFFF00FFFF
        0000007B797BCED7D6CED7D6CED7D6CED7D6CED7D6CED7D60000CED7D6CED7D6
        CED7D6CED7D6CED7D6000000FFFFFF00FFFF000000000000000000000000CED7
        D6CED7D6CED7D6CED7D6CED7D6CED7D60000CED7D6CED7D6CED7D6CED7D6CED7
        D600000000FFFFFFFFFF00FFFF0000007B797BCED7D6CED7D6CED7D6CED7D6CE
        D7D6CED7D6CED7D60000CED7D6CED7D600000000000000000000000000000000
        FFFFFFFFFF00FFFF0000007B797BCED7D6CED7D6CED7D6CED7D6CED7D6CED7D6
        0000CED7D6CED7D6000000FFFFFF00FFFFFFFFFF00FFFFFFFFFF00FFFFFFFFFF
        00FFFF0000007B797BCED7D6CED7D6CED7D6CED7D6CED7D60000CED7D6CED7D6
        CED7D6000000FFFFFF00FFFFFFFFFF00FFFF000000000000000000000000CED7
        D6CED7D6CED7D6CED7D6CED7D6CED7D60000CED7D6CED7D6CED7D600000000FF
        FFFFFFFF00FFFFFFFFFF00FFFF0000007B797BCED7D6CED7D6CED7D6CED7D6CE
        D7D6CED7D6CED7D60000CED7D6CED7D6CED7D6CED7D600000000FFFFFFFFFF00
        FFFFFFFFFF00FFFF0000007B797BCED7D6CED7D6CED7D6CED7D6CED7D6CED7D6
        0000CED7D6CED7D6CED7D6CED7D6000000FFFFFFFFFFFFFFFFFF00FFFFFFFFFF
        FFFFFF0000007B797BCED7D6CED7D6CED7D6CED7D6CED7D60000CED7D6CED7D6
        CED7D6CED7D6CED7D6000000FFFFFF00FFFFFFFFFFFFFFFF00FFFFFFFFFF0000
        007B797BCED7D6CED7D6CED7D6CED7D60000CED7D6CED7D6CED7D6CED7D6CED7
        D6000000000000000000000000000000000000000000000000000000CED7D6CE
        D7D6CED7D6CED7D60000CED7D6CED7D6CED7D6CED7D6CED7D6CED7D6CED7D6CE
        D7D6CED7D6CED7D6CED7D6CED7D6CED7D6CED7D6CED7D6CED7D6CED7D6CED7D6
        0000CED7D6CED7D6CED7D6CED7D6CED7D6CED7D6CED7D6CED7D6CED7D6CED7D6
        CED7D6CED7D6CED7D6CED7D6CED7D6CED7D6CED7D6CED7D60000CED7D6CED7D6
        CED7D6CED7D6CED7D6CED7D6CED7D6CED7D6CED7D6CED7D6CED7D6CED7D6CED7
        D6CED7D6CED7D6CED7D6CED7D6CED7D60000}
      TabOrder = 0
    end
    object btnCancel: TcxButton
      Left = 375
      Top = 292
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Cancel = True
      Caption = '&Cancelar'
      Glyph.Data = {
        42020000424D4202000000000000420000002800000010000000100000000100
        1000030000000002000000000000000000000000000000000000007C0000E003
        00001F0000001F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
        1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
        1F7C1F7C1F7C1F7C1F7C1F7C00001F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
        1F7C00001F7C1F7C1F7C0000000000001F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
        1F7C1F7C1F7C1F7C1F7C00000000000000001F7C1F7C1F7C1F7C1F7C1F7C1F7C
        00001F7C1F7C1F7C1F7C1F7C0000000000001F7C1F7C1F7C1F7C1F7C1F7C0000
        1F7C1F7C1F7C1F7C1F7C1F7C1F7C0000000000001F7C1F7C1F7C1F7C00000000
        1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C0000000000001F7C1F7C000000001F7C
        1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C000000000000000000001F7C1F7C
        1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C0000000000001F7C1F7C1F7C
        1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C000000000000000000001F7C1F7C
        1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C0000000000001F7C1F7C000000001F7C
        1F7C1F7C1F7C1F7C1F7C1F7C00000000000000001F7C1F7C1F7C1F7C00000000
        1F7C1F7C1F7C1F7C1F7C00000000000000001F7C1F7C1F7C1F7C1F7C1F7C0000
        00001F7C1F7C1F7C1F7C0000000000001F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
        1F7C00001F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
        1F7C1F7C1F7C}
      ModalResult = 2
      TabOrder = 1
    end
    object btnOk: TcxButton
      Left = 303
      Top = 292
      Width = 67
      Height = 25
      Action = CGImageListEditor.actOk
      Anchors = [akRight, akBottom]
      Default = True
      ModalResult = 1
      TabOrder = 2
    end
  end
  object pmImageLists: TPopupMenu
    Left = 88
    Top = 148
  end
  object pmCommands: TPopupMenu
    Left = 148
    Top = 172
    object miAdd: TMenuItem
      Action = CGImageListEditor.actAdd
    end
    object miReplace: TMenuItem
      Action = CGImageListEditor.actReplace
    end
    object miDelete: TMenuItem
      Action = CGImageListEditor.actDelete
    end
    object miClear: TMenuItem
      Action = CGImageListEditor.actClear
    end
    object miExport: TMenuItem
      Action = CGImageListEditor.actExport
    end
  end
  object BarManager: TdxBarManager
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = []
    CanCustomize = False
    Categories.Strings = (
      'Default')
    Categories.ItemsVisibles = (
      2)
    Categories.Visibles = (
      True)
    ImageOptions.Images = CGImageListEditor.imglSmall
    NotDocking = [dsNone, dsLeft, dsTop, dsRight, dsBottom]
    PopupMenuLinks = <>
    Style = bmsUseLookAndFeel
    UseF10ForMenu = False
    UseSystemFont = True
    Left = 224
    Top = 168
    DockControlHeights = (
      0
      0
      0
      0)
    object dxBarManagerBar: TdxBar
      AllowClose = False
      AllowCustomizing = False
      AllowQuickCustomizing = False
      AllowReset = False
      CaptionButtons = <>
      DockControl = dxBarDockControl1
      DockedDockControl = dxBarDockControl1
      DockedLeft = 0
      DockedTop = 0
      FloatLeft = 196
      FloatTop = 275
      FloatClientWidth = 53
      FloatClientHeight = 22
      IsMainMenu = True
      ItemLinks = <
        item
          Visible = True
          ItemName = 'btAdd'
        end
        item
          Visible = True
          ItemName = 'btReplace'
        end
        item
          Visible = True
          ItemName = 'btDelete'
        end
        item
          Visible = True
          ItemName = 'btClear'
        end
        item
          BeginGroup = True
          Visible = True
          ItemName = 'btExport'
        end>
      MultiLine = True
      NotDocking = [dsNone, dsLeft, dsTop, dsRight, dsBottom]
      OneOnRow = True
      Row = 0
      UseOwnFont = False
      UseRecentItems = False
      UseRestSpace = True
      Visible = True
      WholeRow = True
    end
    object btAdd: TdxBarButton
      Action = CGImageListEditor.actAdd
      Category = 0
    end
    object btReplace: TdxBarButton
      Action = CGImageListEditor.actReplace
      Category = 0
    end
    object btDelete: TdxBarButton
      Action = CGImageListEditor.actDelete
      Category = 0
    end
    object btClear: TdxBarButton
      Action = CGImageListEditor.actClear
      Category = 0
    end
    object btExport: TdxBarButton
      Action = CGImageListEditor.actExport
      Category = 0
    end
  end
end
