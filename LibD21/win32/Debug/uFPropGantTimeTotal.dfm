object FPropGantTimeTotal: TFPropGantTimeTotal
  Left = 363
  Top = 259
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Propriedades das Barras de Total'
  ClientHeight = 178
  ClientWidth = 283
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
  DesignSize = (
    283
    178)
  PixelsPerInch = 96
  TextHeight = 13
  object PageCtrl: TcxPageControl
    Left = 3
    Top = 3
    Width = 277
    Height = 142
    ActivePage = TSCoresEstilos
    Anchors = [akLeft, akTop, akRight, akBottom]
    TabOrder = 0
    ClientRectBottom = 142
    ClientRectRight = 277
    ClientRectTop = 24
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
        Properties.OnChange = cboEstiloPropertiesChange
        TabOrder = 0
        Width = 133
      end
    end
  end
  object btnCancelar: TCGBitBtn
    Left = 205
    Top = 150
    Width = 75
    Height = 25
    Anchors = [akRight, akBottom]
    Caption = '&Cancelar'
    TabOrder = 1
    OnClick = btnCancelarClick
    GlyphTemplate = bgCustom
  end
  object btnOk: TCGBitBtn
    Left = 126
    Top = 150
    Width = 75
    Height = 25
    Anchors = [akRight, akBottom]
    Caption = '&Ok'
    TabOrder = 2
    OnClick = btnOkClick
    GlyphTemplate = bgCustom
  end
end
