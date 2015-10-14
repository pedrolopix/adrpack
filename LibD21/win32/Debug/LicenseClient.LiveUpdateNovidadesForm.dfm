object FormNovidades: TFormNovidades
  Left = 0
  Top = 0
  Caption = 'Novidades'
  ClientHeight = 340
  ClientWidth = 663
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 13
  object cxGrid1: TcxGrid
    Left = 0
    Top = 0
    Width = 663
    Height = 299
    Align = alClient
    TabOrder = 0
    object TableView: TcxGridTableView
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsView.CellAutoHeight = True
      OptionsView.ColumnAutoWidth = True
      OptionsView.GroupByBox = False
      object ColumnVersao: TcxGridColumn
        Caption = 'Vers'#227'o'
        Options.Editing = False
        Options.Filtering = False
        Options.FilteringFilteredItemsList = False
        Options.FilteringMRUItemsList = False
        Options.FilteringPopup = False
        Options.FilteringPopupMultiSelect = False
        Options.IgnoreTimeForFiltering = False
        Options.IncSearch = False
        Options.CellMerging = True
        Options.GroupFooters = False
        Options.Grouping = False
        Options.Moving = False
        Width = 84
      end
      object ColumnDescrition: TcxGridColumn
        Caption = 'Descri'#231#227'o'
        Options.Editing = False
        Options.Filtering = False
        Options.FilteringFilteredItemsList = False
        Options.FilteringMRUItemsList = False
        Options.FilteringPopup = False
        Options.FilteringPopupMultiSelect = False
        Options.IgnoreTimeForFiltering = False
        Options.IncSearch = False
        Options.GroupFooters = False
        Options.Grouping = False
        Options.Moving = False
        Width = 468
      end
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = TableView
    end
  end
  object cxOfficeGizmo1: TcxOfficeGizmo
    Left = 0
    Top = 299
    Width = 663
    Height = 41
    Align = alBottom
    Borders = []
    Caption = 'cxOfficeGizmo1'
    TabOrder = 1
    DesignSize = (
      663
      41)
    object btClose: TCGSpeedButton
      Left = 580
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
      Caption = '&Fechar'
      Kind = bkClose
      TabOrder = 0
      TabStop = False
      OnClick = btCloseClick
      ResourceName = 'CGCLOSE18'
      GlyphTemplate = bgClose18
      Flat = False
    end
  end
end
