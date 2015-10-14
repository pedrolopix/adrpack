inherited frmTask: TfrmTask
  Caption = 'Tarefa'
  ClientHeight = 321
  ClientWidth = 540
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  ExplicitWidth = 556
  ExplicitHeight = 357
  PixelsPerInch = 96
  TextHeight = 13
  inherited PnlBottom: TcxOfficeGizmo
    Top = 285
    Width = 540
    ExplicitTop = 285
    ExplicitWidth = 540
    DesignSize = (
      540
      36)
    inherited BtOk: TCGBitBtn
      Left = 373
      ExplicitLeft = 373
    end
    inherited btCancel: TCGBitBtn
      Left = 454
      ExplicitLeft = 454
    end
  end
  inherited PnlMain: TcxOfficeGizmo
    Width = 540
    Height = 285
    ExplicitWidth = 540
    ExplicitHeight = 285
    object PageControl: TcxPageControl
      Left = 0
      Top = 0
      Width = 540
      Height = 285
      ActivePage = TabSheetTarefa
      Align = alClient
      TabOrder = 0
      ClientRectBottom = 285
      ClientRectRight = 540
      ClientRectTop = 24
      object TabSheetHelp: TcxTabSheet
        Caption = 'Ajuda'
        ImageIndex = 5
        DesignSize = (
          540
          261)
        object EdHelpTitle: TCGEditBoxText
          Left = 13
          Top = 16
          Width = 521
          Height = 21
          Anchors = [akLeft, akTop, akRight]
          TabOrder = 0
          Caption = 'Titulo:'
          LabelPosition = lp_Above
          LabelSpacing = 0
          ColorFocus = clWindow
          EditProperties.Style.HotTrack = False
          EditProperties.Buttons = <>
          EditProperties.SelLength = 0
          EditProperties.SelStart = 0
          EditProperties.CharCase = ecNormal
        end
        object EdHelpDescription: TCGEditBoxMemo
          Left = 13
          Top = 51
          Width = 521
          Height = 181
          Anchors = [akLeft, akTop, akRight, akBottom]
          TabOrder = 2
          Caption = 'Descri'#231#227'o:'
          LabelPosition = lp_Above
          LabelSpacing = 0
          ColorFocus = clWindow
          EditProperties.AutoSelect = False
          EditProperties.Style.Color = clWindow
          EditProperties.Style.HotTrack = False
          EditProperties.Buttons = <>
        end
      end
      object TabSheetTarefa: TcxTabSheet
        Caption = 'Tarefa'
        ImageIndex = 0
        DesignSize = (
          540
          261)
        object chkUsaArquivo: TcxCheckBox
          Left = 24
          Top = 12
          Anchors = [akLeft, akBottom]
          Caption = 'Usa arquivo'
          TabOrder = 0
          Transparent = True
          Width = 121
        end
        object chkAllowComments: TcxCheckBox
          Left = 24
          Top = 36
          Anchors = [akLeft, akBottom]
          Caption = 'Permite Coment'#225'rios'
          TabOrder = 1
          Transparent = True
          Width = 129
        end
        object cbkAlowChooseUsers: TcxCheckBox
          AlignWithMargins = True
          Left = 24
          Top = 86
          Anchors = [akLeft, akBottom]
          Caption = 'Encaminhar para'
          TabOrder = 2
          Transparent = True
          OnClick = cbkAlowChooseUsersClick
          Width = 129
        end
        object chkPodeEditarAssunto: TcxCheckBox
          AlignWithMargins = True
          Left = 24
          Top = 110
          Anchors = [akLeft, akBottom]
          Caption = 'Pode editar assunto'
          TabOrder = 3
          Transparent = True
          OnClick = cbkAlowChooseUsersClick
          Width = 129
        end
        object chkPodeEditarDescription: TcxCheckBox
          AlignWithMargins = True
          Left = 24
          Top = 135
          Anchors = [akLeft, akBottom]
          Caption = 'Pode editar descri'#231#227'o'
          TabOrder = 4
          Transparent = True
          OnClick = cbkAlowChooseUsersClick
          Width = 129
        end
        object chkMostraHistorico: TcxCheckBox
          AlignWithMargins = True
          Left = 24
          Top = 160
          Anchors = [akLeft, akBottom]
          Caption = 'Mostra hist'#243'rico'
          TabOrder = 5
          Transparent = True
          OnClick = cbkAlowChooseUsersClick
          Width = 129
        end
        object chkMostraHistoricoComProcesso: TcxCheckBox
          AlignWithMargins = True
          Left = 24
          Top = 184
          Anchors = [akLeft, akBottom]
          Caption = 'Mostra hist'#243'rico com informa'#231#227'o de processo'
          TabOrder = 6
          Transparent = True
          OnClick = cbkAlowChooseUsersClick
          Width = 241
        end
        object chkComentarioObrigatorio: TcxCheckBox
          Left = 24
          Top = 61
          Anchors = [akLeft, akBottom]
          Caption = 'Coment'#225'rio obrigat'#243'rio'
          TabOrder = 7
          Transparent = True
          Width = 145
        end
        object cbkUsesDynamicActors: TcxCheckBox
          AlignWithMargins = True
          Left = 24
          Top = 209
          Caption = 'Pede lista de utilizadores'
          TabOrder = 8
          Transparent = True
          OnClick = cbkUsesDynamicActorsClick
          Width = 241
        end
        object cbkCancelarEliminaTicket: TcxCheckBox
          AlignWithMargins = True
          Left = 24
          Top = 234
          Caption = 'Ao cancelar ticket '#233' eliminado'
          TabOrder = 9
          Transparent = True
          OnClick = cbkUsesDynamicActorsClick
          Width = 241
        end
      end
      object TabSheetFields: TcxTabSheet
        Caption = 'Campos'
        ImageIndex = 1
        object GridFields: TcxGrid
          Left = 0
          Top = 0
          Width = 540
          Height = 261
          Align = alClient
          TabOrder = 0
          object GridViewFields: TcxGridTableView
            NavigatorButtons.ConfirmDelete = False
            NavigatorButtons.First.Hint = 'Primeiro'
            NavigatorButtons.PriorPage.Visible = False
            NavigatorButtons.Prior.Hint = 'Anterior'
            NavigatorButtons.Next.Hint = 'Seguinte'
            NavigatorButtons.NextPage.Visible = False
            NavigatorButtons.Last.Hint = #218'ltimo'
            NavigatorButtons.Insert.Hint = 'Inserir'
            NavigatorButtons.Append.Hint = 'Adicionar'
            NavigatorButtons.Append.Visible = True
            NavigatorButtons.Delete.Hint = 'Apagar'
            NavigatorButtons.Edit.Hint = 'Editar'
            NavigatorButtons.Post.Hint = 'Ok'
            NavigatorButtons.Cancel.Hint = 'Cancelar'
            NavigatorButtons.Refresh.Visible = False
            NavigatorButtons.SaveBookmark.Visible = False
            NavigatorButtons.GotoBookmark.Visible = False
            NavigatorButtons.Filter.Visible = False
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <>
            DataController.Summary.SummaryGroups = <>
            DataController.OnBeforeDelete = GridViewFieldsDataControllerBeforeDelete
            OptionsData.Appending = True
            OptionsData.DeletingConfirmation = False
            OptionsView.Navigator = True
            OptionsView.GroupByBox = False
          end
          object LevelFields: TcxGridLevel
            GridView = GridViewFields
          end
        end
      end
      object TabSheetState: TcxTabSheet
        Caption = 'Estados'
        ImageIndex = 2
        DesignSize = (
          540
          261)
        object cxGrid1: TcxGrid
          Left = 3
          Top = 3
          Width = 534
          Height = 255
          Anchors = [akLeft, akTop, akRight, akBottom]
          TabOrder = 0
          object TableView: TcxGridTableView
            NavigatorButtons.ConfirmDelete = False
            DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoImmediatePost]
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <>
            DataController.Summary.SummaryGroups = <>
            OptionsData.Appending = True
            OptionsView.Navigator = True
            OptionsView.GroupByBox = False
          end
          object cxGrid1Level1: TcxGridLevel
            GridView = TableView
          end
        end
      end
      object TabActoresAcess: TcxTabSheet
        Caption = 'Acesso'
        ImageIndex = 4
        object cxOfficeGizmo1: TcxOfficeGizmo
          Left = 0
          Top = 0
          Width = 540
          Height = 32
          Align = alTop
          BorderWidth = 0
          Caption = 'cxOfficeGizmo1'
          TabOrder = 0
          object edCboTasks: TCGEditBoxCombo
            Left = 191
            Top = 5
            Width = 327
            Height = 21
            TabOrder = 0
            Caption = 'Usar utilizadores escolhidos na Tarefa:'
            LabelSpacing = 0
            ColorFocus = clWindow
            EditProperties.Style.HotTrack = False
            EditProperties.Buttons = <
              item
              end>
            EditProperties.DropDownListStyle = lsFixedList
            EditProperties.ItemIndex = -1
            EditProperties.SelLength = 0
            EditProperties.SelStart = 0
          end
        end
        inline UsersAcess: TFrameActores
          Left = 0
          Top = 32
          Width = 540
          Height = 229
          Align = alClient
          TabOrder = 1
          ExplicitTop = 32
          ExplicitWidth = 540
          ExplicitHeight = 229
          inherited GridPanelUsers: TGridPanel
            Width = 540
            Height = 229
            ControlCollection = <
              item
                Column = 0
                Control = UsersAcess.GridUserAll
                Row = 1
              end
              item
                Column = 2
                Control = UsersAcess.GridUserSelect
                Row = 1
              end
              item
                Column = 1
                Control = UsersAcess.pnlMain
                Row = 1
              end
              item
                Column = 0
                Control = UsersAcess.lblUsersAll
                Row = 0
              end
              item
                Column = 2
                Control = UsersAcess.lblUsersSelect
                Row = 0
              end
              item
                Column = 0
                Control = UsersAcess.cxOfficeGizmo1
                Row = 2
              end
              item
                Column = 2
                Control = UsersAcess.cxOfficeGizmo2
                Row = 2
              end>
            ExplicitWidth = 540
            ExplicitHeight = 229
            DesignSize = (
              540
              229)
            inherited GridUserAll: TcxGrid
              Width = 255
              Height = 179
              ExplicitWidth = 255
              ExplicitHeight = 179
            end
            inherited GridUserSelect: TcxGrid
              Left = 285
              Width = 255
              Height = 179
              ExplicitLeft = 285
              ExplicitWidth = 255
              ExplicitHeight = 179
            end
            inherited pnlMain: TcxOfficeGizmo
              Left = 255
              Top = 44
              ExplicitLeft = 255
              ExplicitTop = 44
            end
            inherited lblUsersAll: TcxLabel
              ExplicitTop = 1
            end
            inherited lblUsersSelect: TcxLabel
              Left = 285
              ExplicitLeft = 285
              ExplicitTop = 1
            end
            inherited cxOfficeGizmo1: TcxOfficeGizmo
              Top = 199
              Width = 255
              ExplicitTop = 199
              ExplicitWidth = 255
            end
            inherited cxOfficeGizmo2: TcxOfficeGizmo
              Left = 285
              Top = 199
              Width = 255
              ExplicitLeft = 285
              ExplicitTop = 199
              ExplicitWidth = 255
            end
          end
          inherited CGImageList1: TCGImageListDll
            Resources = {
              02000000000E454449545F555345523136583136FFFFFF1F000F454449545F47
              524F55503136583136FFFFFF1F}
          end
        end
      end
      object TabActoresSelect: TcxTabSheet
        Caption = 'Encaminhar para'
        ImageIndex = 3
        inline UsersSelect: TFrameActores
          Left = 0
          Top = 22
          Width = 540
          Height = 239
          Align = alClient
          TabOrder = 0
          ExplicitTop = 22
          ExplicitWidth = 540
          ExplicitHeight = 239
          inherited GridPanelUsers: TGridPanel
            Width = 540
            Height = 239
            ControlCollection = <
              item
                Column = 0
                Control = UsersSelect.GridUserAll
                Row = 1
              end
              item
                Column = 2
                Control = UsersSelect.GridUserSelect
                Row = 1
              end
              item
                Column = 1
                Control = UsersSelect.pnlMain
                Row = 1
              end
              item
                Column = 0
                Control = UsersSelect.lblUsersAll
                Row = 0
              end
              item
                Column = 2
                Control = UsersSelect.lblUsersSelect
                Row = 0
              end
              item
                Column = 0
                Control = UsersSelect.cxOfficeGizmo1
                Row = 2
              end
              item
                Column = 2
                Control = UsersSelect.cxOfficeGizmo2
                Row = 2
              end>
            ExplicitWidth = 540
            ExplicitHeight = 239
            DesignSize = (
              540
              239)
            inherited GridUserAll: TcxGrid
              Width = 255
              Height = 189
              ExplicitWidth = 255
              ExplicitHeight = 189
            end
            inherited GridUserSelect: TcxGrid
              Left = 285
              Width = 255
              Height = 189
              ExplicitLeft = 285
              ExplicitWidth = 255
              ExplicitHeight = 189
            end
            inherited pnlMain: TcxOfficeGizmo
              Left = 255
              Top = 49
              ExplicitLeft = 255
              ExplicitTop = 49
            end
            inherited lblUsersAll: TcxLabel
              ExplicitTop = 1
            end
            inherited lblUsersSelect: TcxLabel
              Left = 285
              ExplicitLeft = 285
              ExplicitTop = 1
            end
            inherited cxOfficeGizmo1: TcxOfficeGizmo
              Top = 209
              Width = 255
              ExplicitTop = 209
              ExplicitWidth = 255
            end
            inherited cxOfficeGizmo2: TcxOfficeGizmo
              Left = 285
              Top = 209
              Width = 255
              ExplicitLeft = 285
              ExplicitTop = 209
              ExplicitWidth = 255
            end
          end
          inherited CGImageList1: TCGImageListDll
            Resources = {
              02000000000E454449545F555345523136583136FFFFFF1F000F454449545F47
              524F55503136583136FFFFFF1F}
          end
        end
        object cxOfficeGizmo3: TcxOfficeGizmo
          Left = 0
          Top = 0
          Width = 540
          Height = 22
          Align = alTop
          Borders = []
          Caption = 'cxOfficeGizmo3'
          TabOrder = 1
          object chkCanChooseActorsFreely: TCGEditBoxCheck
            Left = 3
            Top = 1
            Width = 22
            Height = 21
            TabOrder = 0
            Caption = 'Pode escolher utilizadores livremente'
            LabelPosition = lp_Right
            ColorFocus = clWindow
            EditProperties.Style.Color = clWindow
            EditProperties.Style.HotTrack = False
            EditProperties.Buttons = <>
            Checked = False
          end
        end
      end
      object TabEscolhadeActores: TcxTabSheet
        Caption = 'Escolha de utilizadores'
        ImageIndex = 6
        object cxOfficeGizmo2: TcxOfficeGizmo
          Left = 0
          Top = 0
          Width = 540
          Height = 47
          Align = alTop
          Borders = []
          Caption = 'cxOfficeGizmo3'
          TabOrder = 0
          DesignSize = (
            540
            47)
          object edCaptionEscolhaUsers: TCGEditBoxText
            Left = 54
            Top = 2
            Width = 190
            Height = 21
            MaxLength = 16
            Anchors = [akLeft, akTop, akRight]
            TabOrder = 0
            Caption = 'Caption:'
            LabelSpacing = 0
            NextControl = btCancel
            ColorFocus = clWindow
            EditProperties.Style.HotTrack = False
            EditProperties.Buttons = <>
            EditProperties.MaxLength = 16
            EditProperties.SelLength = 0
            EditProperties.SelStart = 0
            EditProperties.CharCase = ecNormal
          end
          object edPesquisaEscolhaUsers: TCGEditBoxText
            Left = 54
            Top = 25
            Width = 190
            Height = 21
            Anchors = [akLeft, akTop, akRight]
            TabOrder = 2
            Caption = 'Pesquisa:'
            LabelSpacing = 0
            NextControl = btCancel
            ColorFocus = clWindow
            EditProperties.Style.HotTrack = False
            EditProperties.Buttons = <>
            EditProperties.SelLength = 0
            EditProperties.SelStart = 0
            EditProperties.CharCase = ecNormal
          end
        end
        inline UsersEscolha: TFrameActores
          Left = 0
          Top = 47
          Width = 540
          Height = 214
          Align = alClient
          TabOrder = 1
          ExplicitTop = 47
          ExplicitWidth = 540
          ExplicitHeight = 214
          inherited GridPanelUsers: TGridPanel
            Width = 540
            Height = 214
            ControlCollection = <
              item
                Column = 0
                Control = UsersEscolha.GridUserAll
                Row = 1
              end
              item
                Column = 2
                Control = UsersEscolha.GridUserSelect
                Row = 1
              end
              item
                Column = 1
                Control = UsersEscolha.pnlMain
                Row = 1
              end
              item
                Column = 0
                Control = UsersEscolha.lblUsersAll
                Row = 0
              end
              item
                Column = 2
                Control = UsersEscolha.lblUsersSelect
                Row = 0
              end
              item
                Column = 0
                Control = UsersEscolha.cxOfficeGizmo1
                Row = 2
              end
              item
                Column = 2
                Control = UsersEscolha.cxOfficeGizmo2
                Row = 2
              end>
            ExplicitWidth = 540
            ExplicitHeight = 214
            inherited GridUserAll: TcxGrid
              Width = 255
              Height = 164
              ExplicitWidth = 255
              ExplicitHeight = 164
            end
            inherited GridUserSelect: TcxGrid
              Left = 285
              Width = 255
              Height = 164
              ExplicitLeft = 285
              ExplicitWidth = 255
              ExplicitHeight = 164
            end
            inherited pnlMain: TcxOfficeGizmo
              Left = 255
              Top = 36
              ExplicitLeft = 255
              ExplicitTop = 36
            end
            inherited lblUsersAll: TcxLabel
              ExplicitTop = 1
            end
            inherited lblUsersSelect: TcxLabel
              Left = 285
              ExplicitLeft = 285
              ExplicitTop = 1
            end
            inherited cxOfficeGizmo1: TcxOfficeGizmo
              Top = 184
              Width = 255
              ExplicitTop = 184
              ExplicitWidth = 255
            end
            inherited cxOfficeGizmo2: TcxOfficeGizmo
              Left = 285
              Top = 184
              Width = 255
              ExplicitLeft = 285
              ExplicitTop = 184
              ExplicitWidth = 255
            end
          end
          inherited CGImageList1: TCGImageListDll
            Resources = {
              02000000000E454449545F555345523136583136FFFFFF1F000F454449545F47
              524F55503136583136FFFFFF1F}
          end
        end
      end
    end
  end
  object EditRepository: TcxEditRepository
    Left = 488
    Top = 3
    object RepositoryCboVarType: TcxEditRepositoryImageComboBoxItem
      Properties.Items = <>
    end
  end
end
