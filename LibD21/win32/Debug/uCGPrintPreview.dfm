object FPrintPreview: TFPrintPreview
  Left = 368
  Top = 376
  Width = 780
  Height = 434
  Caption = 'FPrintPreview'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object PnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 772
    Height = 29
    Align = alTop
    BevelInner = bvRaised
    BevelOuter = bvLowered
    TabOrder = 0
    object Label1: TLabel
      Left = 140
      Top = 8
      Width = 30
      Height = 13
      Caption = 'Zoom:'
    end
    object Label2: TLabel
      Left = 292
      Top = 8
      Width = 52
      Height = 13
      Caption = 'Orienta'#231#227'o'
    end
    object BitBtn1: TBitBtn
      Left = 72
      Top = 4
      Width = 53
      Height = 21
      Action = ActionNext
      Caption = '>'
      TabOrder = 0
    end
    object CboZoom: TComboBox
      Left = 176
      Top = 4
      Width = 97
      Height = 21
      Style = csDropDownList
      ItemHeight = 13
      TabOrder = 1
      OnChange = CboZoomChange
      Items.Strings = (
        '50%'
        '100%'
        '150%'
        '200%'
        'Tamanho da p'#225'gina'
        'P'#225'gina inteira')
    end
    object CboOrientation: TComboBox
      Left = 352
      Top = 4
      Width = 101
      Height = 21
      Style = csDropDownList
      ItemHeight = 13
      TabOrder = 2
      OnChange = CboOrientationChange
      Items.Strings = (
        'Horizontal'
        'Vertical')
    end
    object BtPrinter: TBitBtn
      Left = 460
      Top = 4
      Width = 69
      Height = 21
      Action = ActionPrint
      Caption = '&Imprimir'
      TabOrder = 3
    end
    object CGBitBtn1: TCGBitBtn
      Left = 12
      Top = 4
      Width = 53
      Height = 21
      Action = ActionPrevious
      Caption = '<'
      TabOrder = 4
      GlyphTemplate = bgCustom
    end
    object BtConfig: TBitBtn
      Left = 532
      Top = 4
      Width = 81
      Height = 21
      Action = ActionSetup
      Caption = '&Configura'#231#227'o'
      TabOrder = 5
    end
    object BtConfPag: TButton
      Left = 616
      Top = 4
      Width = 69
      Height = 21
      Caption = 'P'#225'gina'
      TabOrder = 6
      OnClick = BtConfPagClick
    end
  end
  object ActionList: TActionList
    Left = 596
    Top = 56
    object ActionPrevious: TAction
      Caption = '<'
      OnExecute = ActionPreviousExecute
      OnUpdate = ActionPreviousUpdate
    end
    object ActionNext: TAction
      Caption = '>'
      OnExecute = ActionNextExecute
      OnUpdate = ActionNextUpdate
    end
    object ActionSetup: TAction
      Caption = '&Setup'
      OnExecute = ActionSetupExecute
    end
    object ActionPrint: TAction
      Caption = '&Print'
      OnExecute = ActionPrintExecute
    end
  end
  object PrintDialog1: TPrintDialog
    Options = [poPageNums]
    Left = 540
    Top = 56
  end
  object PrinterSetup: TPrinterSetupDialog
    Left = 540
    Top = 108
  end
end
