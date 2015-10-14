object FPropGantTime: TFPropGantTime
  Left = 675
  Top = 181
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Propriedades da Barra'
  ClientHeight = 178
  ClientWidth = 398
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  FormStyle = fsStayOnTop
  OldCreateOrder = False
  Position = poScreenCenter
  OnClose = FormClose
  PixelsPerInch = 96
  TextHeight = 13
  object PageCtrl: TcxPageControl
    Left = 3
    Top = 3
    Width = 391
    Height = 142
    ActivePage = TSGeral
    TabOrder = 0
    OnChange = PageCtrlChange
    ClientRectBottom = 142
    ClientRectRight = 391
    ClientRectTop = 24
    object TSGeral: TcxTabSheet
      Caption = 'Geral'
      object Label6: TLabel
        Left = 150
        Top = 46
        Width = 44
        Height = 13
        Caption = 'Dura'#231#227'o:'
      end
      object lblBarID: TLabel
        Left = 264
        Top = 16
        Width = 27
        Height = 13
        Caption = 'BarID'
      end
      object edNomeBarra: TCgEdit
        Left = 42
        Top = 9
        Width = 217
        Height = 21
        MaxLength = 100
        TabOrder = 0
        NextControl = dtInicio
        ValidateChars = False
        InvalidateChars = False
        ColorFocus = clWindow
        CursorAtEnd = False
        IgnoreSQLChar = True
        EditLabel.Width = 31
        EditLabel.Height = 13
        EditLabel.Caption = 'Nome:'
        EditLabel.FocusControl = edNomeBarra
        EditLabel.Transparent = True
        Alignment = taLeftJustify
        Caption = 'Nome:'
        LabelPosition = lp_Left
        LabelSpacing = 3
      end
      object GroupBox1: TGroupBox
        Left = 6
        Top = 36
        Width = 136
        Height = 73
        Caption = 'Datas:'
        TabOrder = 1
        object Label4: TLabel
          Left = 9
          Top = 22
          Width = 30
          Height = 13
          Caption = 'In'#237'cio:'
        end
        object Label5: TLabel
          Left = 9
          Top = 46
          Width = 19
          Height = 13
          Caption = 'Fim:'
        end
        object dtInicio: TCGDate
          Left = 45
          Top = 18
          EditValue = 37132d
          Properties.SaveTime = False
          Properties.ShowTime = False
          TabOrder = 0
          OnExit = dtInicioExit
          EditLabel.Width = 3
          EditLabel.Height = 13
          EditLabel.FocusControl = dtInicio
          EditLabel.Transparent = True
          LabelPosition = lp_Left
          LabelSpacing = 3
          OnValidate = dtInicioValidate
          NextControl = dtFim
          ColorFocus = clWindow
          Width = 82
        end
        object dtFim: TCGDate
          Left = 45
          Top = 42
          EditValue = 37132d
          Properties.SaveTime = False
          Properties.ShowTime = False
          TabOrder = 1
          OnExit = dtFimExit
          EditLabel.Width = 3
          EditLabel.Height = 13
          EditLabel.FocusControl = dtFim
          EditLabel.Transparent = True
          LabelPosition = lp_Left
          LabelSpacing = 3
          OnValidate = dtFimValidate
          NextControl = btnOk
          ColorFocus = clWindow
          Width = 82
        end
      end
      object edDuracao: TcxSpinEdit
        Left = 198
        Top = 42
        TabOrder = 2
        Value = 1
        OnExit = edDuracaoExit
        Width = 61
      end
    end
    object TSPredecessores: TcxTabSheet
      Caption = 'Predecessores'
      object GridPrede: TcxGrid
        Left = 0
        Top = 0
        Width = 391
        Height = 118
        Align = alClient
        TabOrder = 0
        object GridPredemtblPrede: TcxGridDBTableView
          NavigatorButtons.ConfirmDelete = False
          OnCustomDrawCell = GridPredemtblPredeCustomDrawCell
          OnEditing = GridPredemtblPredeEditing
          DataController.DataSource = DSmtblPrede
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          OptionsCustomize.ColumnFiltering = False
          OptionsCustomize.ColumnGrouping = False
          OptionsCustomize.ColumnMoving = False
          OptionsCustomize.ColumnSorting = False
          OptionsData.Deleting = False
          OptionsData.Inserting = False
          OptionsView.GroupByBox = False
          object GridPredemtblPredeNomeBarra: TcxGridDBColumn
            DataBinding.FieldName = 'NomeBarra'
            Options.Editing = False
            Width = 153
          end
          object GridPredemtblPredeTipoLigacao: TcxGridDBColumn
            DataBinding.FieldName = 'TipoLigacao'
            RepositoryItem = ERcbomtblTipoLig
            Width = 133
          end
          object GridPredemtblPredeOffSet: TcxGridDBColumn
            DataBinding.FieldName = 'OffSet'
            RepositoryItem = ERchkmtblOffSet
          end
          object GridPredemtblPredeFixo: TcxGridDBColumn
            DataBinding.FieldName = 'Fixo'
            RepositoryItem = ERchkmtblFixo
            Width = 43
          end
          object GridPredemtblPredeRecId: TcxGridDBColumn
            DataBinding.FieldName = 'RecId'
            Visible = False
            Options.Editing = False
          end
          object GridPredemtblPredeStartBarID: TcxGridDBColumn
            DataBinding.FieldName = 'StartBarID'
            Visible = False
            Options.Editing = False
          end
          object GridPredemtblPredeLinkID: TcxGridDBColumn
            DataBinding.FieldName = 'LinkID'
            Visible = False
            Options.Editing = False
          end
          object GridPredemtblPredeAlterado: TcxGridDBColumn
            DataBinding.FieldName = 'Alterado'
            Visible = False
            Options.Editing = False
          end
          object GridPredemtblPredeMesmaLinha: TcxGridDBColumn
            DataBinding.FieldName = 'MesmaLinha'
            Visible = False
            Options.Editing = False
          end
        end
        object GridPredeLevel1: TcxGridLevel
          GridView = GridPredemtblPrede
        end
      end
    end
    object TSCoresEstilos: TcxTabSheet
      Caption = 'Cores e Estilos'
      object Label1: TLabel
        Left = 9
        Top = 37
        Width = 67
        Height = 13
        Caption = 'Cor de Fundo:'
      end
      object Label2: TLabel
        Left = 9
        Top = 61
        Width = 28
        Height = 13
        Caption = 'Estilo:'
      end
      object cboCor: TCGColorPickerButton
        Left = 86
        Top = 33
        Width = 133
        Height = 21
        DropDownWidth = 16
        PopupSpacing = 8
        SelectionColor = clMaroon
        ShowSystemColors = False
        OnChange = cboCorChange
      end
      object PntBox: TPaintBox
        Left = 9
        Top = 6
        Width = 210
        Height = 22
        OnPaint = PntBoxPaint
      end
      object Bevel1: TBevel
        Left = 9
        Top = 6
        Width = 210
        Height = 22
        Style = bsRaised
      end
      object cboEstilo: TcxImageComboBox
        Left = 88
        Top = 56
        EditValue = 0
        Properties.Items = <
          item
            Description = 'S'#243'lido'
            ImageIndex = 0
            Value = 0
          end
          item
            Description = 'Limpo'
            Value = 1
          end
          item
            Description = 'Horizontal'
            Value = 2
          end
          item
            Description = 'Vertical'
            Value = 3
          end
          item
            Description = 'Diagonal Direita'
            Value = 4
          end
          item
            Description = 'Diagonal Esquerda'
            Value = 5
          end
          item
            Description = 'Cruzado'
            Value = 6
          end
          item
            Description = 'Diagonal Cruzado'
            Value = 7
          end>
        Properties.OnChange = cxImageComboBoxPropertiesChange
        TabOrder = 0
        Width = 133
      end
    end
  end
  object btnCancelar: TCGBitBtn
    Left = 319
    Top = 150
    Width = 75
    Height = 25
    Caption = '&Cancelar'
    TabOrder = 1
    OnClick = btnCancelarClick
    GlyphTemplate = bgCustom
  end
  object btnOk: TCGBitBtn
    Left = 240
    Top = 150
    Width = 75
    Height = 25
    Caption = '&Ok'
    TabOrder = 2
    OnClick = btnOkClick
    GlyphTemplate = bgCustom
  end
  object DSmtblPrede: TDataSource
    DataSet = mtblPrede
    Left = 252
    Top = 33
  end
  object mtblPrede: TdxMemData
    Indexes = <
      item
        FieldName = 'Alterado'
        SortOptions = []
      end
      item
        FieldName = 'RecId'
        SortOptions = [soCaseInsensitive]
      end
      item
        FieldName = 'Fixo'
        SortOptions = [soCaseInsensitive]
      end>
    SortOptions = []
    BeforeEdit = mtblPredeBeforeEdit
    BeforePost = mtblPredeBeforePost
    Left = 315
    Top = 33
    object mtblPredeNomeBarra: TStringField
      DisplayLabel = 'Nome'
      DisplayWidth = 25
      FieldName = 'NomeBarra'
      ReadOnly = True
      Size = 100
    end
    object mtblPredeTipoLigacao: TSmallintField
      DisplayLabel = 'C'#243'd. Tip. Lig.'
      DisplayWidth = 18
      FieldName = 'TipoLigacao'
    end
    object mtblPredeOffSet: TIntegerField
      DisplayWidth = 8
      FieldName = 'OffSet'
    end
    object mtblPredeFixo: TBooleanField
      DisplayWidth = 5
      FieldName = 'Fixo'
    end
    object mtblPredeStartBarID: TIntegerField
      DisplayLabel = 'ID'
      DisplayWidth = 10
      FieldName = 'StartBarID'
      ReadOnly = True
      Visible = False
    end
    object mtblPredeLinkID: TIntegerField
      FieldName = 'LinkID'
      ReadOnly = True
      Visible = False
    end
    object mtblPredeAlterado: TBooleanField
      FieldName = 'Alterado'
      ReadOnly = True
      Visible = False
    end
    object mtblPredeMesmaLinha: TBooleanField
      FieldName = 'MesmaLinha'
      ReadOnly = True
      Visible = False
    end
    object mtblPredeOldOffSet: TIntegerField
      FieldName = 'OldOffSet'
    end
    object mtblPredeOldFixo: TBooleanField
      FieldName = 'OldFixo'
    end
  end
  object mtblTipoLig: TdxMemData
    Active = True
    Indexes = <
      item
        FieldName = 'CodTipLig'
        SortOptions = [soCaseInsensitive]
      end>
    SortOptions = []
    SortedField = 'CodTipLig'
    Left = 260
    Top = 76
    object mtblTipoLigCodTipLig: TSmallintField
      FieldName = 'CodTipLig'
    end
    object mtblTipoLigDescricao: TStringField
      FieldName = 'Descricao'
      Size = 30
    end
  end
  object DSmtblTipoLig: TDataSource
    DataSet = mtblTipoLig
    Left = 336
    Top = 89
  end
  object cxEditRep: TcxEditRepository
    Left = 32
    Top = 104
    object ERcbomtblTipoLig: TcxEditRepositoryLookupComboBoxItem
      Properties.ImmediatePost = True
      Properties.KeyFieldNames = 'CodTipLig'
      Properties.ListColumns = <
        item
          FieldName = 'Descricao'
        end>
      Properties.ListOptions.ColumnSorting = False
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = DSmtblTipoLig
      Properties.OnCloseUp = ERcbomtblTipoLigPropertiesCloseUp
    end
    object ERchkmtblFixo: TcxEditRepositoryCheckBoxItem
      Properties.ImmediatePost = True
      Properties.OnChange = ERchkmtblFixoPropertiesChange
    end
    object ERchkmtblOffSet: TcxEditRepositorySpinItem
      Properties.ImmediatePost = True
    end
  end
end
