object FrmHolyDaysItems: TFrmHolyDaysItems
  Left = 394
  Top = 287
  BorderStyle = bsDialog
  Caption = 'Editar Itens de Feriados'
  ClientHeight = 260
  ClientWidth = 274
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnClose = FormClose
  DesignSize = (
    274
    260)
  PixelsPerInch = 96
  TextHeight = 13
  object Bevel1: TBevel
    Left = 3
    Top = 225
    Width = 268
    Height = 19
    Anchors = [akLeft, akRight, akBottom]
    Shape = bsTopLine
  end
  object lblDatas: TLabel
    Left = 3
    Top = 3
    Width = 31
    Height = 13
    Caption = 'Datas:'
  end
  object btnFechar: TButton
    Left = 195
    Top = 231
    Width = 75
    Height = 25
    Anchors = [akRight, akBottom]
    Caption = '&Fechar'
    TabOrder = 0
    OnClick = btnFecharClick
  end
  object btnGravar: TButton
    Left = 114
    Top = 231
    Width = 75
    Height = 25
    Anchors = [akRight, akBottom]
    Caption = '&Gravar'
    TabOrder = 1
    OnClick = btnGravarClick
  end
  object cxGrid: TcxGrid
    Left = 12
    Top = 20
    Width = 250
    Height = 200
    TabOrder = 2
    object GridHolyDaysItems: TcxGridDBBandedTableView
      NavigatorButtons.ConfirmDelete = False
      DataController.DataSource = DSmtblHolyDaysItems
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.FocusCellOnCycle = True
      OptionsSelection.HideSelection = True
      OptionsView.GroupByBox = False
      OptionsView.BandHeaders = False
      Bands = <
        item
          Width = 232
        end>
      object GridHolyDaysItemsDate1: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Date'
        Width = 91
        Position.BandIndex = 0
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object GridHolyDaysItemsColor1: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Color'
        PropertiesClassName = 'TcxColorComboBoxProperties'
        Properties.CustomColors = <>
        Width = 122
        Position.BandIndex = 0
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
    end
    object cxGridLevel: TcxGridLevel
      GridView = GridHolyDaysItems
    end
  end
  object mtblHolyDaysItems: TdxMemData
    Active = True
    Indexes = <
      item
        FieldName = 'Date'
        SortOptions = [soCaseInsensitive]
      end>
    SortOptions = []
    SortedField = 'Date'
    Left = 36
    Top = 57
    object mtblHolyDaysItemsDate: TDateField
      DisplayLabel = 'Data'
      DisplayWidth = 15
      FieldName = 'Date'
    end
    object mtblHolyDaysItemsColor: TIntegerField
      DisplayLabel = 'Cor'
      DisplayWidth = 19
      FieldName = 'Color'
    end
  end
  object DSmtblHolyDaysItems: TDataSource
    DataSet = mtblHolyDaysItems
    Left = 39
    Top = 105
  end
end
