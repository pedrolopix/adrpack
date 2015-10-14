object FPropGant: TFPropGant
  Left = 419
  Top = 189
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Propriedades do Gantt'
  ClientHeight = 246
  ClientWidth = 321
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
  object ogFundo: TcxOfficeGizmo
    Left = 0
    Top = 0
    Width = 321
    Height = 246
    Align = alClient
    BorderWidth = 0
    TabOrder = 0
    DesignSize = (
      321
      246)
    object btnCancelar: TCGBitBtn
      Left = 236
      Top = 213
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = '&Cancelar'
      TabOrder = 0
      OnClick = btnCancelarClick
    end
    object btnOk: TCGBitBtn
      Left = 157
      Top = 213
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = '&Ok'
      TabOrder = 1
      OnClick = btnOkClick
    end
    object PageCtrl: TcxPageControl
      Left = 15
      Top = 3
      Width = 294
      Height = 205
      Anchors = [akLeft, akTop, akRight, akBottom]
      TabOrder = 2
      Properties.ActivePage = TSPropriedades
      Properties.CustomButtons.Buttons = <>
      ClientRectBottom = 201
      ClientRectLeft = 4
      ClientRectRight = 290
      ClientRectTop = 24
      object TSPropriedades: TcxTabSheet
        Caption = 'Propriedades'
        object Label3: TLabel
          Left = 45
          Top = 13
          Width = 77
          Height = 13
          Caption = 'Per'#237'odo Tempo:'
        end
        object chkMostrarLinhaTotal: TCheckBox
          Left = 143
          Top = 36
          Width = 117
          Height = 17
          Alignment = taLeftJustify
          BiDiMode = bdLeftToRight
          Caption = 'Mostrar Linhas Total'
          ParentBiDiMode = False
          TabOrder = 0
        end
        object chkMostrarJanEdRapBar: TCheckBox
          Left = 40
          Top = 56
          Width = 220
          Height = 17
          Alignment = taLeftJustify
          Caption = 'Mostrar Janela de Edi'#231#227'o R'#225'pida de Barra'
          TabOrder = 1
        end
        object chkMostrarTextoDasBarrasGantt: TCheckBox
          Left = 78
          Top = 76
          Width = 182
          Height = 17
          Alignment = taLeftJustify
          Caption = 'Mostrar Texto nas Barras do Gantt'
          TabOrder = 2
        end
        object cboTimePeriod: TcxImageComboBox
          Left = 136
          Top = 8
          EditValue = '3'
          Properties.DefaultDescription = 'Nenhum'
          Properties.ImmediatePost = True
          Properties.Items = <
            item
              Description = 'Nenhum'
              ImageIndex = 0
              Value = 6
            end
            item
              Description = 'Minutos'
              Value = 2
            end
            item
              Description = 'Hora'
              Value = 1
            end
            item
              Description = 'Dia'
              Value = 0
            end
            item
              Description = 'Semana'
              Value = 4
            end
            item
              Description = 'M'#234's'
              Value = 3
            end
            item
              Description = 'Ano'
              Value = 5
            end>
          Properties.OnChange = cboTimePeriodPropertiesChange
          TabOrder = 3
          Width = 129
        end
        object rgTipoDatas: TcxRadioGroup
          Left = 45
          Top = 99
          Caption = 'Tipo de data:'
          Properties.Items = <
            item
              Caption = 'Dias de calend'#225'rio'
            end
            item
              Caption = 'Dias'
            end>
          TabOrder = 4
          Height = 65
          Width = 185
        end
      end
      object TSCoresEstilos: TcxTabSheet
        Caption = 'Cores'
        object Label1: TLabel
          Left = 9
          Top = 13
          Width = 67
          Height = 13
          Caption = 'Cor de Fundo:'
        end
        object Label2: TLabel
          Left = 9
          Top = 37
          Width = 80
          Height = 13
          Caption = 'Cor Barra Fundo:'
        end
        object cboCorFundo: TCGColorPickerButton
          Left = 95
          Top = 10
          Width = 133
          Height = 21
          DropDownWidth = 16
          PopupSpacing = 8
          SelectionColor = clMaroon
          ShowSystemColors = False
        end
        object cboCorBarraFundo: TCGColorPickerButton
          Left = 95
          Top = 34
          Width = 133
          Height = 21
          DropDownWidth = 16
          PopupSpacing = 8
          SelectionColor = clMaroon
          ShowSystemColors = False
        end
        object chkDrawGradientBars: TCheckBox
          Left = 96
          Top = 63
          Width = 120
          Height = 17
          Caption = 'Barras Estilo Gradient'
          Checked = True
          State = cbChecked
          TabOrder = 0
        end
      end
    end
  end
end
