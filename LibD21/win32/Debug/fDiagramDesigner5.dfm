object fmDiagramDesigner5: TfmDiagramDesigner5
  Left = 199
  Top = 167
  Width = 898
  Height = 519
  Caption = 'Diagram Designer'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Menu = MainMenu1
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object atDiagram1: TatDiagram
    Left = 0
    Top = 143
    Width = 890
    Height = 303
    NettoExportOffset = 3
    AutomaticNodes = False
    AutoScroll = True
    AutoPage = False
    Background.Scroll = True
    Background.Style = biTile
    Background.Visible = True
    Background.Gradient.Direction = grLeftRight
    Background.Gradient.StartColor = clWhite
    Background.Gradient.EndColor = clTeal
    Background.Gradient.Visible = False
    Background.PrintGradient = False
    SnapGrid.Active = False
    SnapGrid.Force = False
    SnapGrid.Visible = False
    SnapGrid.SizeX = 7.55905511811024
    SnapGrid.SizeY = 7.55905511811024
    SnapGrid.Style = gsDots
    SnapGrid.Pen.Color = clGray
    SnapGrid.Pen.Style = psDot
    SnapGrid.SnapToRuler = False
    ShowLinkPoints = True
    LeftRuler.Visible = True
    LeftRuler.Divisions = 5
    LeftRuler.Font.Charset = DEFAULT_CHARSET
    LeftRuler.Font.Color = clWindowText
    LeftRuler.Font.Height = -9
    LeftRuler.Font.Name = 'Arial'
    LeftRuler.Font.Style = []
    LeftRuler.Units = unCenti
    LeftRuler.MinorTickLength = 4
    LeftRuler.MajorTickLength = 6
    LeftRuler.Color = clWhite
    LeftRuler.TickColor = clBlack
    LeftRuler.Size = 16
    LeftRuler.AutoFactor = True
    TopRuler.Visible = True
    TopRuler.Divisions = 5
    TopRuler.Font.Charset = DEFAULT_CHARSET
    TopRuler.Font.Color = clWindowText
    TopRuler.Font.Height = -9
    TopRuler.Font.Name = 'Arial'
    TopRuler.Font.Style = []
    TopRuler.Units = unCenti
    TopRuler.MinorTickLength = 4
    TopRuler.MajorTickLength = 6
    TopRuler.Color = clWhite
    TopRuler.TickColor = clBlack
    TopRuler.Size = 16
    TopRuler.AutoFactor = True
    Zoom = 100
    BorderColor = clGray
    MouseWheelMode = mwOff
    ActiveLayers = 0
    LinkCursor = crHandPoint
    PanCursor = crHandPoint
    ZoomCursor = crDefault
    IgnoreScreenDPI = False
    ShowCrossIndicators = False
    PageLines.Visible = False
    PageLines.Pen.Style = psDot
    KeyActions = [kaEscape, kaMove, kaResize, kaSelect]
    Align = alClient
    Anchors = [akLeft, akTop, akRight, akBottom]
    BiDiMode = bdLeftToRight
    BorderStyle = bsSingle
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Arial'
    Font.Style = []
    ParentFont = False
    PopupMenu = PopupMenu1
    ShowHint = False
    TabOrder = 0
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 446
    Width = 890
    Height = 19
    Panels = <
      item
        Width = 50
      end>
    SimplePanel = False
  end
  object ControlBar1: TControlBar
    Left = 0
    Top = 0
    Width = 890
    Height = 86
    Align = alTop
    AutoSize = True
    BevelEdges = []
    BevelInner = bvNone
    BevelOuter = bvNone
    BevelKind = bkNone
    RowSize = 28
    RowSnap = False
    TabOrder = 2
    object ToolBar1: TToolBar
      Left = 11
      Top = 2
      Width = 360
      Height = 26
      Align = alNone
      AutoSize = True
      BorderWidth = 1
      Caption = 'ToolBar1'
      EdgeBorders = []
      Flat = True
      Images = dmDiagramDesigner.ImageList1
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Action = dmDiagramDesigner.acNewDiagram
      end
      object ToolButton2: TToolButton
        Left = 23
        Top = 0
        Action = dmDiagramDesigner.acOpenDiagram
      end
      object ToolButton3: TToolButton
        Left = 46
        Top = 0
        Action = dmDiagramDesigner.acSaveDiagram
      end
      object ToolButton4: TToolButton
        Left = 69
        Top = 0
        Action = dmDiagramDesigner.acPrintDiagram
      end
      object ToolButton9: TToolButton
        Left = 92
        Top = 0
        Action = dmDiagramDesigner.acPreviewDiagram
      end
      object ToolButton5: TToolButton
        Left = 115
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 4
        Style = tbsSeparator
      end
      object ToolButton6: TToolButton
        Left = 123
        Top = 0
        Action = dmDiagramDesigner.DiagramCut1
      end
      object ToolButton7: TToolButton
        Left = 146
        Top = 0
        Action = dmDiagramDesigner.DiagramCopy1
      end
      object ToolButton8: TToolButton
        Left = 169
        Top = 0
        Action = dmDiagramDesigner.DiagramPaste1
      end
      object ToolButton19: TToolButton
        Left = 192
        Top = 0
        Width = 8
        Caption = 'ToolButton19'
        ImageIndex = 17
        Style = tbsSeparator
      end
      object ToolButton13: TToolButton
        Left = 200
        Top = 0
        Action = dmDiagramDesigner.DiagramBlockPicture1
      end
      object ToolButton14: TToolButton
        Left = 223
        Top = 0
        Action = dmDiagramDesigner.DiagramBringToFront1
      end
      object ToolButton15: TToolButton
        Left = 246
        Top = 0
        Action = dmDiagramDesigner.DiagramSendToBack1
      end
      object ToolButton16: TToolButton
        Left = 269
        Top = 0
        Action = dmDiagramDesigner.DiagramControlFont1
      end
      object ToolButton10: TToolButton
        Left = 292
        Top = 0
        Width = 8
        Caption = 'ToolButton10'
        ImageIndex = 8
        Style = tbsSeparator
      end
      object DgrZoomSelector1: TDgrZoomSelector
        Left = 300
        Top = 0
        Width = 56
        Height = 22
        Button.Color = 16572875
        Button.ColorTo = 14722429
        Button.ColorHot = 14483455
        Button.ColorHotTo = 6013175
        Button.ColorDown = 557032
        Button.ColorDownTo = 8182519
        Button.Width = 12
        DisplayRecentSelection = False
        DropDownCount = 8
        BorderColor = clNone
        BorderHotColor = clBlack
        LookUp = False
        SelectionColor = 14722429
        Text = '100%'
        Version = '1.1.0.0'
        Diagram = atDiagram1
      end
    end
    object DiagramToolBar2: TDiagramToolBar
      Left = 384
      Top = 2
      Width = 137
      Height = 26
      Buttons = [dbLines]
      Diagram = atDiagram1
      Align = alNone
      KeepInsertingMode = kmNever
      Mode = tmConnections
      ButtonSize = 26
    end
    object ToolBar3: TToolBar
      Left = 11
      Top = 61
      Width = 377
      Height = 23
      Align = alNone
      AutoSize = True
      ButtonHeight = 23
      EdgeBorders = []
      Flat = True
      Images = dmDiagramDesigner.ImageList2
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
      object ToolButton17: TToolButton
        Left = 0
        Top = 0
        Action = dmDiagramDesigner.DiagramAlign1
      end
      object ToolButton18: TToolButton
        Left = 23
        Top = 0
        Action = dmDiagramDesigner.DiagramAlign2
      end
      object ToolButton20: TToolButton
        Left = 46
        Top = 0
        Action = dmDiagramDesigner.DiagramAlign3
      end
      object ToolButton21: TToolButton
        Left = 69
        Top = 0
        Width = 8
        Caption = 'ToolButton21'
        ImageIndex = 3
        Style = tbsSeparator
      end
      object ToolButton22: TToolButton
        Left = 77
        Top = 0
        Action = dmDiagramDesigner.DiagramAlign4
      end
      object ToolButton23: TToolButton
        Left = 100
        Top = 0
        Action = dmDiagramDesigner.DiagramAlign5
      end
      object ToolButton24: TToolButton
        Left = 123
        Top = 0
        Action = dmDiagramDesigner.DiagramAlign6
      end
      object ToolButton25: TToolButton
        Left = 146
        Top = 0
        Width = 8
        Caption = 'ToolButton25'
        ImageIndex = 6
        Style = tbsSeparator
      end
      object ToolButton26: TToolButton
        Left = 154
        Top = 0
        Action = dmDiagramDesigner.DiagramAlign7
      end
      object ToolButton27: TToolButton
        Left = 177
        Top = 0
        Action = dmDiagramDesigner.DiagramAlign8
      end
      object ToolButton28: TToolButton
        Left = 200
        Top = 0
        Action = dmDiagramDesigner.DiagramAlign9
      end
      object ToolButton29: TToolButton
        Left = 223
        Top = 0
        Width = 8
        Caption = 'ToolButton29'
        ImageIndex = 9
        Style = tbsSeparator
      end
      object ToolButton30: TToolButton
        Left = 231
        Top = 0
        Action = dmDiagramDesigner.DiagramAlign10
      end
      object ToolButton31: TToolButton
        Left = 254
        Top = 0
        Action = dmDiagramDesigner.DiagramAlign11
      end
      object ToolButton32: TToolButton
        Left = 277
        Top = 0
        Action = dmDiagramDesigner.DiagramAlign12
      end
      object ToolButton34: TToolButton
        Left = 300
        Top = 0
        Width = 8
        Caption = 'ToolButton34'
        ImageIndex = 13
        Style = tbsSeparator
      end
      object ToolButton35: TToolButton
        Left = 308
        Top = 0
        Action = dmDiagramDesigner.DiagramAlign14
      end
      object ToolButton36: TToolButton
        Left = 331
        Top = 0
        Action = dmDiagramDesigner.DiagramAlign15
      end
      object ToolButton37: TToolButton
        Left = 354
        Top = 0
        Action = dmDiagramDesigner.DiagramAlign16
      end
    end
    object ToolBar2: TToolBar
      Left = 11
      Top = 32
      Width = 431
      Height = 25
      Align = alNone
      AutoSize = True
      ButtonHeight = 23
      Caption = 'ToolBar2'
      EdgeBorders = []
      ParentShowHint = False
      ShowHint = True
      TabOrder = 3
      object DgrColorSelector1: TDgrColorSelector
        Left = 0
        Top = 2
        Width = 36
        Height = 23
        Hint = 'Shape color'
        TabOrder = 0
        Version = '2.0.0.0'
        Diagram = atDiagram1
        SelectedColor = clWhite
        ShowRGBHint = True
        AutoThemeAdapt = False
        BorderDownColor = 7021576
        BorderHotColor = clBlack
        Color = clBtnFace
        ColorDown = 11900292
        ColorHot = 14073525
        ColorDropDown = 16251129
        ColorSelected = 14604246
        ColorSelectedTo = clNone
        DropDownButton = True
        Glyph.Data = {
          3E020000424D3E0200000000000036000000280000000D0000000D0000000100
          1800000000000802000000000000000000000000000000000000FFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FF00FFFFFFFFFFFFFFFFFFFFFFFF0000007B7B7B000000FFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFF00FFFFFFFFFFFFFFFFFF0000007B7B7B7B7B7B7B7B7B00
          0000FFFFFFFFFFFFFFFFFF7B7B7BFFFFFF00FFFFFFFFFFFF000000BDBDBDBDBD
          BDBDBDBD7B7B7B7B7B7B000000FFFFFFFFFFFF7B00007B7B7B00FFFFFF000000
          FFFFFFBDBDBDBDBDBDBDBDBDBDBDBD7B7B7B7B7B7B000000FFFFFF7B00007B00
          0000000000BDBDBDFFFFFFFFFFFFBDBDBDBDBDBDBDBDBDBDBDBD7B7B7B7B7B7B
          7B00007B00007B000000FFFFFF000000BDBDBDFFFFFFFFFFFFBDBDBD000000BD
          BDBDBDBDBD7B7B7B7B00007B00007B000000FFFFFFFFFFFF000000BDBDBDFFFF
          FF0000007B0000000000BDBDBD7B00007B00007B00007B000000FFFFFFFFFFFF
          FFFFFF000000BDBDBDFFFFFF7B0000BDBDBD7B7B7B7B00007B00007B0000FFFF
          FF00FFFFFFFFFFFFFFFFFF7B0000000000BDBDBD7B00007B7B7B0000007B7B7B
          FFFFFFFFFFFFFFFFFF00FFFFFFFFFFFFFFFFFF7B0000FFFFFF0000007B000000
          00007B7B7BFFFFFFFFFFFFFFFFFFFFFFFF00FFFFFFFFFFFFFFFFFF7B0000FFFF
          FFFFFFFF7B00007B7B7BFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF00FFFFFFFFFFFF
          FFFFFF7B7B7B7B00007B00007B7B7BFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FF00}
        Style = ssButton
        ShowMoreColors = False
      end
      object DgrGradientDirectionSelector1: TDgrGradientDirectionSelector
        Left = 36
        Top = 2
        Width = 36
        Height = 23
        Hint = 'Gradient'
        TabOrder = 1
        Version = '2.0.0.0'
        Diagram = atDiagram1
        ShowSelectedGradient = True
        StartColor = clWhite
        EndColor = clGray
        AutoThemeAdapt = False
        BorderDownColor = 7021576
        BorderHotColor = clBlack
        Color = clBtnFace
        ColorDown = 11900292
        ColorHot = 14073525
        ColorDropDown = 16251129
        ColorSelected = 14604246
        ColorSelectedTo = clNone
        DropDownButton = True
        Style = ssButton
        SelectedIndex = -1
      end
      object DgrBrushStyleSelector1: TDgrBrushStyleSelector
        Left = 72
        Top = 2
        Width = 23
        Height = 23
        Hint = 'Brush style'
        TabOrder = 2
        Version = '2.0.0.0'
        Diagram = atDiagram1
        BrushAutoColor = True
        AutoThemeAdapt = False
        BorderDownColor = 7021576
        BorderHotColor = clBlack
        Color = clBtnFace
        ColorDown = 11900292
        ColorHot = 14073525
        ColorDropDown = 16251129
        ColorSelected = 14604246
        ColorSelectedTo = clNone
        Glyph.Data = {
          B6030000424DB603000000000000360000002800000012000000100000000100
          18000000000080030000C40E0000C40E00000000000000000000FFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFA2B0B5575F6763757CFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFF0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF96ADB750
          68704078902038408E98A0FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF9EB2BC60708060B8D040A8C03090B0
          2038408F99A1FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FFFFFFFFFFFF
          FFFFFFFFFFFF98B3C37090A080D0E070D0E060B8D040A8C03090B0203840919A
          A2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FFFFFFFFFFFFFFFFFFAFCDD280B8
          C090D8E080E0F080D8F070D0E060B8D040A8C03090B0304050BCBDC0FFFFFFFF
          FFFFFFFFFFFFFFFF0000FFFFFFFFFFFFBDD8E490C0D0B0E8F0C0F8FFA0E8F090
          E0F080D8F070D0E060B8D06098A0605850504840B3B4B3FFFFFFFFFFFFFFFFFF
          0000FFFFFFFFFFFF90D0E0B0E8F0C0FFFFC0FFFFB0F8FFB0F0FF90E0F080D8F0
          80B8C0606060808080606060504840FFFFFFFFFFFFFFFFFF0000FFFFFFFFFFFF
          A0D8E0C0F8FFC0FFFFC0FFFFC0FFFFC0FFFFB0F8FF90C8D0807880A098A08078
          70707070505040FFFFFFFFFFFFFFFFFF0000FFFFFFFFFFFFFFFFFF9AC4D380B8
          C0B0F0F0C0FFFFC0FFFFB0E0E0A0A0A0E0E0E0908880B0A8B0505050918993E5
          E9EBFFFFFFFFFFFF0000FFFFFFFFFFFFFFFFFFFFFFFFDFE6E992BAC880B0C0B0
          D8E0B0B0B0F0E8F0D0C8C0E0D8E0808080806060674A4AB6B4B6E6EAECFFFFFF
          0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCDD8DDB0B0B0E0E0E0D0C8D0
          E0E0E0A0A0A0C09890D06060903840684A4AB8B5B6FFFFFF0000FFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD2D4D5B0B0B0B0B0B0B0B0B0CFC7C4B088
          90D09090D06060903840684A4AFFFFFF0000FFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDAC9CBC09090E09090B0
          6870806870FFFFFF0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE0D8D7C29595C08890FFFFFFFFFFFF
          0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000}
        Style = ssButton
        SelectedIndex = -1
      end
      object DgrShadowSelector1: TDgrShadowSelector
        Left = 95
        Top = 2
        Width = 36
        Height = 23
        Hint = 'Shadow'
        TabOrder = 3
        Version = '2.0.0.0'
        Diagram = atDiagram1
        ShowSettingsOption = True
        AutoThemeAdapt = False
        BorderDownColor = 7021576
        BorderHotColor = clBlack
        Color = clBtnFace
        ColorDown = 11900292
        ColorHot = 14073525
        ColorDropDown = 16251129
        ColorSelected = 14604246
        ColorSelectedTo = clNone
        DropDownButton = True
        Glyph.Data = {
          3E020000424D3E0200000000000036000000280000000D0000000D0000000100
          18000000000008020000C40E0000C40E00000000000000000000FFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FF00FFFFFF509050607060607060506050304030202820101810101810101810
          101810101810FFFFFF00FFFFFF50905070C08060A86060A06050986050905050
          8850508050507850407040101810FFFFFF00FFFFFF60986080C08070C08070B8
          7060B07060A86060A060509850509040507850101810FFFFFF00FFFFFF609860
          80C89080C08070C08070B87060B07060A86060A060509850508050101810FFFF
          FF00FFFFFF60987090D09080C89080C08070C08070B87060B07060A86060A060
          508850101810FFFFFF00FFFFFF70A070A0D0A090D09080C89080C08070C08070
          B87060B07060A860509050202820FFFFFF00FFFFFF70A880B0D8B0A0D0A090D0
          9080C89080C08070C08070B87060B070509860304030FFFFFF00FFFFFF80B080
          B0E0C0B0D8B0A0D0A090D09080C89080C08070C08070B87060A060506050FFFF
          FF00FFFFFF80B890C0E0C0B0E0C0B0D8B0A0D0A090D09080C89080C08070C080
          60A860607060FFFFFF00FFFFFF80C090C0E0C0C0E0C0B0E0C0B0D8B0A0D0A090
          D09080C89080C08070C080607060FFFFFF00FFFFFF90C8A080C09080B89080B0
          8070A88070A070609870609860609860509050509050FFFFFF00FFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FF00}
        Style = ssButton
        SelectedIndex = -1
      end
      object DgrPenStyleSelector1: TDgrPenStyleSelector
        Left = 131
        Top = 2
        Width = 23
        Height = 23
        Hint = 'Line style'
        TabOrder = 4
        Version = '2.0.0.0'
        Diagram = atDiagram1
        AutoThemeAdapt = False
        BorderDownColor = 7021576
        BorderHotColor = clBlack
        Color = clBtnFace
        ColorDown = 11900292
        ColorHot = 14073525
        ColorDropDown = 16251129
        ColorSelected = 14604246
        ColorSelectedTo = clNone
        Glyph.Data = {
          7E030000424D7E030000000000003600000028000000130000000E0000000100
          18000000000048030000C40E0000C40E00000000000000000000FFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFF000000FFFFFFFFFF
          FF000000000000FFFFFFFFFFFF000000FFFFFFFFFFFF000000000000FFFFFFFF
          FFFF000000FFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFF000000FFFFFFFFFFFF000000000000000000FFFFFF0000000000000000
          00FFFFFF000000000000000000FFFFFF000000000000000000FFFFFFFFFFFF00
          0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFF
          000000FFFFFF000000FFFFFF000000FFFFFF000000FFFFFF000000FFFFFF0000
          00FFFFFF000000FFFFFF000000FFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFF000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          00FFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF00
          0000}
        Style = ssButton
        SelectedIndex = -1
      end
      object DgrPenColorSelector1: TDgrPenColorSelector
        Left = 154
        Top = 2
        Width = 36
        Height = 23
        Hint = 'Line color'
        TabOrder = 5
        Version = '2.0.0.0'
        Diagram = atDiagram1
        AutoThemeAdapt = False
        BorderDownColor = 7021576
        BorderHotColor = clBlack
        Color = clBtnFace
        ColorDown = 11900292
        ColorHot = 14073525
        ColorDropDown = 16251129
        ColorSelected = 14604246
        ColorSelectedTo = clNone
        DropDownButton = True
        Glyph.Data = {
          3E020000424D3E0200000000000036000000280000000D0000000D0000000100
          1800000000000802000000000000000000000000000000000000FF00FF000000
          7B00007B00007B00007B7B7BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
          FF00FF00FFFF00FF000000FFFFFF7B00007B00007B0000FF00FFFF00FFFF00FF
          FF00FFFF00FFFF00FF00FF00FFFF00FFFF00FF000000FFFFFF7B00007B00007B
          0000FF00FFFF00FFFF00FFFF00FFFF00FF00FF00FFFF00FFFF00FF000000FFFF
          FF7B00007B00007B00007B0000FF00FFFF00FFFF00FFFF00FF00FF00FFFF00FF
          FF00FFFF00FF000000FFFFFF7B00007B00007B00007B0000FF00FFFF00FFFF00
          FF00FF00FFFF00FFFF00FFFF00FF000000FFFFFFFFFFFF7B00007B00007B0000
          FF00FFFF00FFFF00FF00FF00FFFF00FFFF00FFFF00FFFF00FF000000FFFFFFFF
          FFFF7B00007B0000FF00FFFF00FFFF00FF00FF00FFFF00FFFF00FFFF00FFFF00
          FFFF00FF000000000000000000000000FF00FFFF00FFFF00FF00FF00FFFF00FF
          FF00FFFF00FFFF00FFFF00FF7B7B7B00000000FFFF00FFFF000000FF00FFFF00
          FF00FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00000000FFFF00FFFF
          000000FF00FFFF00FF00FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
          00FF00000000FFFF00FFFF000000FF00FF00FF00FFFF00FFFF00FFFF00FFFF00
          FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00FF00FFFF00FF
          FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
          FF00}
        SelectedColor = clBlack
        Style = ssButton
        ShowMoreColors = False
      end
      object DgrPenWidthSelector1: TDgrPenWidthSelector
        Left = 190
        Top = 2
        Width = 23
        Height = 23
        Hint = 'Line width'
        TabOrder = 6
        Version = '2.0.0.0'
        Diagram = atDiagram1
        AutoThemeAdapt = False
        BorderDownColor = 7021576
        BorderHotColor = clBlack
        Color = clBtnFace
        ColorDown = 11900292
        ColorHot = 14073525
        ColorDropDown = 16251129
        ColorSelected = 14604246
        ColorSelectedTo = clNone
        Glyph.Data = {
          A6020000424DA6020000000000003600000028000000110000000C0000000100
          18000000000070020000C40E0000C40E00000000000000000000FFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFF00FFFFFF000000000000000000000000000000
          000000000000000000000000000000000000000000000000000000000000FFFF
          FF00FFFFFF000000000000000000000000000000000000000000000000000000
          000000000000000000000000000000000000FFFFFF00FFFFFF00000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000000FFFFFF00FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF00FFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF00FFFFFF0000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000FFFFFF00FFFFFF0000000000000000000000000000000000000000000000
          00000000000000000000000000000000000000000000FFFFFF00FFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFF00FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FF00FFFFFF000000000000000000000000000000000000000000000000000000
          000000000000000000000000000000000000FFFFFF00FFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFF00}
        Style = ssButton
        SelectedIndex = -1
      end
      object DgrTextColorSelector1: TDgrTextColorSelector
        Left = 213
        Top = 2
        Width = 36
        Height = 23
        Hint = 'Text color'
        TabOrder = 7
        Version = '2.0.0.0'
        Diagram = atDiagram1
        AutoThemeAdapt = False
        BorderDownColor = 7021576
        BorderHotColor = clBlack
        Color = clBtnFace
        ColorDown = 11900292
        ColorHot = 14073525
        ColorDropDown = 16251129
        ColorSelected = 14604246
        ColorSelectedTo = clNone
        DropDownButton = True
        Glyph.Data = {
          3E020000424D3E0200000000000036000000280000000D0000000D0000000100
          18000000000008020000C40E0000C40E00000000000000000000FFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FF00FFFFFFA87D6885513A766049FFFFFFFFFFFFFFFFFFFFFFFF603820704020
          70402067422BFFFFFF00FFFFFFDCDDDD94603AFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFF70382076422BFFFFFFFFFFFF00FFFFFFFFFFFFB58A74A47B5DFFFF
          FFFFFFFFFFFFFFFFFFFF804830704020936E5EFFFFFFFFFFFF00FFFFFFFFFFFF
          DBD6D4A058409F6C529265529F6C5294583A804830703820FFFFFFFFFFFFFFFF
          FF00FFFFFFFFFFFFFFFFFFAC795FFFFFFFFFFFFFFFFFFF95603B905030986F5E
          FFFFFFFFFFFFFFFFFF00FFFFFFFFFFFFFFFFFFCBB9ABAC795FFFFFFFD4C5BC90
          5830905030D0C3BCFFFFFFFFFFFFFFFFFF00FFFFFFFFFFFFFFFFFFFFFFFFA468
          4AE3E2E2A073529050309A6246FFFFFFFFFFFFFFFFFFFFFFFF00FFFFFFFFFFFF
          FFFFFFFFFFFFC59980BB9480A06040905030CDBBB2FFFFFFFFFFFFFFFFFFFFFF
          FF00FFFFFFFFFFFFFFFFFFFFFFFFE6E5E5B07050B07050A4684AFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFF00FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC08870B07050E3
          D5CCFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF00FFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFBF8F77FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF00FFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FF00}
        SelectedColor = clWindowText
        Style = ssButton
        ShowMoreColors = False
      end
      object ToolButton11: TToolButton
        Left = 249
        Top = 2
        Width = 8
        Caption = 'ToolButton11'
        Style = tbsDivider
      end
      object DgrFontSelector1: TDgrFontSelector
        Left = 257
        Top = 2
        Width = 127
        Height = 23
        Button.Color = 16572875
        Button.ColorTo = 14722429
        Button.ColorHot = 14483455
        Button.ColorHotTo = 6013175
        Button.ColorDown = 557032
        Button.ColorDownTo = 8182519
        Button.Width = 12
        DropDownCount = 8
        BorderColor = clNone
        BorderHotColor = clBlack
        SelectionColor = 14722429
        Text = 'Arial'
        Version = '1.1.0.0'
        Diagram = atDiagram1
        FontGlyphTT.Data = {
          D6000000424DD60000000000000076000000280000000D0000000C0000000100
          0400000000006000000000000000000000001000000000000000000000000000
          8000008000000080800080000000800080008080000080808000C0C0C0000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00DDDDD000000D
          D000DDDDDDD00DDDD000DDDDDDD00DDDD000D77777700DDDD000DDD77DD00DDD
          D000DDD70DD00DD0D000DDD70DD00DD0D000DDD700D00D00D0007DD700000000
          D0007DD77DD7DDDDD00077D77D77DDDDD00077777777DDDDD000}
        FontGlyphPS.Data = {
          D6000000424DD60000000000000076000000280000000D0000000C0000000100
          0400000000006000000000000000000000001000000000000000000000000000
          8000008000000080800080000000800080008080000080808000C0C0C0000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00DDDDDDDDDDDD
          D000D9997DD997DDD0009999979979DDD000997D7999D79DD000997DD7997DDD
          D000997DDD799DDDD000799DDDD997DDD000D997DDD799DDD000D799DDDD997D
          D000DD799DDD799DD000DDD799DD7997D000DDDDD9999779D000}
        FontGlyphPRN.Data = {
          D6000000424DD60000000000000076000000280000000D0000000C0000000100
          0400000000006000000000000000000000001000000000000000000000000000
          8000008000000080800080000000800080008080000080808000C0C0C0000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00D00000000000
          D00007777777AA7700000888888888870000D00000000000D000DD07FFFFF70D
          D000DD0F00000F0DD000DD07FFFFF70DD000DD0F00000F0DD000DD07FFFFF70D
          D000DD0F00000F0DD000DD07FFFFF70DD000DD000000000DD000}
        FontGlyphBMP.Data = {
          D6000000424DD60000000000000076000000280000000D0000000C0000000100
          0400000000006000000000000000000000001000000000000000000000000000
          8000008000000080800080000000800080008080000080808000C0C0C0000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00DDDDDDDDDDDD
          D000DDDDDD99DD99D000DDDDDD99DD99D000D11DD199DD99D000D11DD1999999
          D000D11DD199DD99D000D1111199DD99D000D11DD199DD99D000D11DD119999D
          D000D11DD11D99DDD000DD1111DDDDDDD000DDD11DDDDDDDD000}
        FontHeight = 12
        TabOrder = 8
      end
      object DgrFontSizeSelector1: TDgrFontSizeSelector
        Left = 384
        Top = 2
        Width = 47
        Height = 23
        Button.Color = 16572875
        Button.ColorTo = 14722429
        Button.ColorHot = 14483455
        Button.ColorHotTo = 6013175
        Button.ColorDown = 557032
        Button.ColorDownTo = 8182519
        Button.Width = 12
        DisplayRecentSelection = False
        DropDownCount = 8
        BorderColor = clNone
        BorderHotColor = clBlack
        LookUp = False
        SelectionColor = 14722429
        Text = '8'
        Version = '1.1.0.0'
        Diagram = atDiagram1
      end
    end
  end
  object TabControl1: TTabControl
    Left = 0
    Top = 86
    Width = 890
    Height = 57
    Align = alTop
    TabOrder = 3
    Tabs.Strings = (
      'All objects')
    TabIndex = 0
    object DiagramToolBar1: TDiagramToolBar
      Left = 4
      Top = 24
      Width = 882
      Height = 29
      Diagram = atDiagram1
      KeepInsertingMode = kmNever
      Mode = tmObjects
      ButtonSize = 29
    end
  end
  object MainMenu1: TMainMenu
    Images = dmDiagramDesigner.ImageList1
    Left = 88
    Top = 184
    object File1: TMenuItem
      Caption = '&File'
      object Newdiagram1: TMenuItem
        Action = dmDiagramDesigner.acNewDiagram
      end
      object Opendiagram1: TMenuItem
        Action = dmDiagramDesigner.acOpenDiagram
      end
      object Savediagram1: TMenuItem
        Action = dmDiagramDesigner.acSaveDiagram
      end
      object N1: TMenuItem
        Caption = '-'
      end
      object Print1: TMenuItem
        Action = dmDiagramDesigner.acPrintDiagram
      end
      object Preview1: TMenuItem
        Action = dmDiagramDesigner.acPreviewDiagram
      end
    end
    object Edit2: TMenuItem
      Caption = '&Edit'
      object Undo1: TMenuItem
        Action = dmDiagramDesigner.DiagramUndoAction1
      end
      object DiagramRedoAction11: TMenuItem
        Action = dmDiagramDesigner.DiagramRedoAction1
      end
      object N10: TMenuItem
        Caption = '-'
      end
      object Cut1: TMenuItem
        Action = dmDiagramDesigner.DiagramCut1
      end
      object Copy1: TMenuItem
        Action = dmDiagramDesigner.DiagramCopy1
      end
      object Paste1: TMenuItem
        Action = dmDiagramDesigner.DiagramPaste1
      end
      object N3: TMenuItem
        Caption = '-'
      end
      object Delete1: TMenuItem
        Action = dmDiagramDesigner.DiagramDelete1
      end
      object Selectall1: TMenuItem
        Action = dmDiagramDesigner.DiagramSelectAll1
      end
      object N4: TMenuItem
        Caption = '-'
      end
      object Copyasimage1: TMenuItem
        Action = dmDiagramDesigner.acCopyAsImage
      end
    end
    object View1: TMenuItem
      Caption = '&View'
      object Leftruler1: TMenuItem
        Action = dmDiagramDesigner.DiagramViewLeftRuler1
      end
      object Topruler1: TMenuItem
        Action = dmDiagramDesigner.DiagramViewTopRuler1
      end
      object Grid1: TMenuItem
        Action = dmDiagramDesigner.DiagramGrid1
      end
      object N2: TMenuItem
        Caption = '-'
      end
      object Zoom1: TMenuItem
        Caption = '&Zoom'
        object N1001: TMenuItem
          Action = dmDiagramDesigner.DiagramSetZoom3
        end
        object N5: TMenuItem
          Caption = '-'
        end
        object N3001: TMenuItem
          Action = dmDiagramDesigner.DiagramSetZoom1
        end
        object N1501: TMenuItem
          Action = dmDiagramDesigner.DiagramSetZoom2
        end
        object N751: TMenuItem
          Action = dmDiagramDesigner.DiagramSetZoom4
        end
        object N501: TMenuItem
          Action = dmDiagramDesigner.DiagramSetZoom5
        end
        object N251: TMenuItem
          Action = dmDiagramDesigner.DiagramSetZoom6
        end
        object N101: TMenuItem
          Action = dmDiagramDesigner.DiagramSetZoom7
        end
      end
      object N11: TMenuItem
        Caption = '-'
      end
      object Automaticnodes1: TMenuItem
        Action = dmDiagramDesigner.acAutomaticNodes
      end
    end
    object Edittext1: TMenuItem
      Caption = '&Object'
      object Shapecolor1: TMenuItem
        Action = dmDiagramDesigner.DiagramShapeColor1
      end
      object Linecolor1: TMenuItem
        Action = dmDiagramDesigner.DiagramLineColor1
      end
      object Gradient1: TMenuItem
        Action = dmDiagramDesigner.DiagramGradientSetting1
      end
      object Picture1: TMenuItem
        Action = dmDiagramDesigner.DiagramBlockPicture1
      end
      object Sourcearrow2: TMenuItem
        Action = dmDiagramDesigner.acHasArrow
        Caption = 'Source arrow'
        object None3: TMenuItem
          Action = dmDiagramDesigner.DiagramArrowShape1
        end
        object Solidarrow3: TMenuItem
          Action = dmDiagramDesigner.DiagramArrowShape2
        end
        object Linearrow3: TMenuItem
          Action = dmDiagramDesigner.DiagramArrowShape3
        end
        object Ellipse3: TMenuItem
          Action = dmDiagramDesigner.DiagramArrowShape4
        end
        object Rectangle3: TMenuItem
          Action = dmDiagramDesigner.DiagramArrowShape5
        end
        object Diamond3: TMenuItem
          Action = dmDiagramDesigner.DiagramArrowShape6
        end
      end
      object argetarrow2: TMenuItem
        Action = dmDiagramDesigner.acHasArrow
        Caption = 'Target arrow'
        object None4: TMenuItem
          Action = dmDiagramDesigner.DiagramArrowShape7
        end
        object Solidarrow4: TMenuItem
          Action = dmDiagramDesigner.DiagramArrowShape8
        end
        object Linearrow4: TMenuItem
          Action = dmDiagramDesigner.DiagramArrowShape9
        end
        object Ellipse4: TMenuItem
          Action = dmDiagramDesigner.DiagramArrowShape10
        end
        object Rectangle4: TMenuItem
          Action = dmDiagramDesigner.DiagramArrowShape11
        end
        object Diamond4: TMenuItem
          Action = dmDiagramDesigner.DiagramArrowShape12
        end
      end
      object N6: TMenuItem
        Caption = '-'
      end
      object Font1: TMenuItem
        Action = dmDiagramDesigner.DiagramControlFont1
      end
      object Edit1: TMenuItem
        Action = dmDiagramDesigner.DiagramEditText1
      end
    end
  end
  object PopupMenu1: TPopupMenu
    Left = 208
    Top = 120
    object DiagramShapeColor11: TMenuItem
      Action = dmDiagramDesigner.DiagramShapeColor1
    end
    object DiagramLineColor11: TMenuItem
      Action = dmDiagramDesigner.DiagramLineColor1
    end
    object DiagramBlockPicture11: TMenuItem
      Action = dmDiagramDesigner.DiagramBlockPicture1
    end
    object N9: TMenuItem
      Caption = '-'
    end
    object Font2: TMenuItem
      Action = dmDiagramDesigner.DiagramControlFont1
    end
    object Edittext2: TMenuItem
      Action = dmDiagramDesigner.DiagramEditText1
    end
    object N8: TMenuItem
      Caption = '-'
    end
    object DiagramBringToFront11: TMenuItem
      Action = dmDiagramDesigner.DiagramBringToFront1
    end
    object DiagramSendToBack11: TMenuItem
      Action = dmDiagramDesigner.DiagramSendToBack1
    end
    object N7: TMenuItem
      Caption = '-'
    end
    object Sourcearrow1: TMenuItem
      Action = dmDiagramDesigner.acHasArrow
      object None1: TMenuItem
        Action = dmDiagramDesigner.DiagramArrowShape1
      end
      object Solidarrow1: TMenuItem
        Action = dmDiagramDesigner.DiagramArrowShape2
      end
      object Linearrow1: TMenuItem
        Action = dmDiagramDesigner.DiagramArrowShape3
      end
      object Ellipse1: TMenuItem
        Action = dmDiagramDesigner.DiagramArrowShape4
      end
      object Rectangle1: TMenuItem
        Action = dmDiagramDesigner.DiagramArrowShape5
      end
      object Diamond1: TMenuItem
        Action = dmDiagramDesigner.DiagramArrowShape6
      end
    end
    object argetarrow1: TMenuItem
      Action = dmDiagramDesigner.acHasArrow
      object None2: TMenuItem
        Action = dmDiagramDesigner.DiagramArrowShape7
      end
      object Solidarrow2: TMenuItem
        Action = dmDiagramDesigner.DiagramArrowShape8
      end
      object Linearrow2: TMenuItem
        Action = dmDiagramDesigner.DiagramArrowShape9
      end
      object Ellipse2: TMenuItem
        Action = dmDiagramDesigner.DiagramArrowShape10
      end
      object Rectangle2: TMenuItem
        Action = dmDiagramDesigner.DiagramArrowShape11
      end
      object Diamond2: TMenuItem
        Action = dmDiagramDesigner.DiagramArrowShape12
      end
    end
  end
end
