object FormTable: TFormTable
  Left = 338
  Top = 216
  BorderIcons = [biSystemMenu]
  Caption = 'Propriedades da Tabela'
  ClientHeight = 553
  ClientWidth = 457
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = True
  Position = poMainFormCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object GroupBoxTable: TcxGroupBox
    Left = 0
    Top = 0
    Align = alTop
    Caption = 'Tabela'
    TabOrder = 0
    DesignSize = (
      457
      261)
    Height = 261
    Width = 457
    object EditRows: TCGEditBox
      Left = 74
      Top = 48
      Width = 30
      Height = 21
      TabOrder = 1
      Caption = 'N'#186' Linhas:'
      ColorFocus = clWindow
      OnKeyPress = EditRowsKeyPress
      SubControlClassName = 'TCGSubControlText'
      EditProperties.Style.HotTrack = False
      EditProperties.Buttons = <>
      EditProperties.SelLength = 0
      EditProperties.SelStart = 0
      EditProperties.CharCase = ecNormal
      Value = '2'
      Text = '2'
    end
    object EditCols: TCGEditBox
      Left = 74
      Top = 21
      Width = 30
      Height = 21
      TabOrder = 0
      Caption = 'N'#186' Colunas:'
      ColorFocus = clWindow
      OnKeyPress = EditColsKeyPress
      SubControlClassName = 'TCGSubControlText'
      EditProperties.Style.HotTrack = False
      EditProperties.Buttons = <>
      EditProperties.SelLength = 0
      EditProperties.SelStart = 0
      EditProperties.CharCase = ecNormal
      Value = '5'
      Text = '5'
    end
    object EditCaption: TCGEditBox
      Left = 272
      Top = 21
      Width = 177
      Height = 21
      TabOrder = 2
      Caption = 'T'#237'tulo:'
      ColorFocus = clWindow
      SubControlClassName = 'TCGSubControlText'
      EditProperties.Style.HotTrack = False
      EditProperties.Buttons = <>
      EditProperties.SelLength = 0
      EditProperties.SelStart = 0
      EditProperties.CharCase = ecNormal
      Value = Null
    end
    object RadioGroupAlignment: TcxRadioGroup
      Left = 16
      Top = 75
      Anchors = [akLeft, akTop, akRight]
      Caption = 'Alinhamento:'
      Properties.Columns = 3
      Properties.Items = <>
      TabOrder = 7
      Height = 46
      Width = 433
    end
    object GroupBoxBorder: TcxGroupBox
      Left = 16
      Top = 127
      Anchors = [akLeft, akTop, akRight]
      Caption = 'Border:'
      TabOrder = 8
      Height = 54
      Width = 433
      object EditBorderWidth: TCGEditBox
        Left = 48
        Top = 20
        Width = 40
        Height = 21
        TabOrder = 0
        Caption = 'Width:'
        ColorFocus = clWindow
        OnKeyPress = EditBorderWidthKeyPress
        SubControlClassName = 'TCGSubControlText'
        EditProperties.Style.HotTrack = False
        EditProperties.Buttons = <>
        EditProperties.SelLength = 0
        EditProperties.SelStart = 0
        EditProperties.CharCase = ecNormal
        Value = '1'
        Text = '1'
      end
      object ButtonBorderColor: TCGSpeedButton
        Left = 102
        Top = 20
        Width = 75
        Height = 25
        Caption = 'Cor'
        TabOrder = 1
        TabStop = False
        OnClick = ButtonBorderColorClick
        Flat = False
      end
      object PanelBorderColor: TcxOfficeGizmo
        Left = 182
        Top = 20
        Width = 75
        Height = 25
        Alignment = taCenter
        Color = clNone
        PaintColor = True
        ShowCaption = True
        TabOrder = 2
      end
    end
    object GroupBoxBackground: TcxGroupBox
      Left = 16
      Top = 187
      Anchors = [akLeft, akTop, akRight]
      Caption = 'Fundo:'
      TabOrder = 9
      Height = 62
      Width = 433
      object SpeedButtonBackground: TSpeedButton
        Left = 352
        Top = 23
        Width = 23
        Height = 22
        Caption = '...'
        OnClick = SpeedButtonBackgroundClick
      end
      object EditBackground: TCGEditBox
        Left = 217
        Top = 24
        Width = 129
        Height = 21
        TabOrder = 2
        Caption = 'Imagem:'
        ColorFocus = clWindow
        SubControlClassName = 'TCGSubControlText'
        EditProperties.Style.HotTrack = False
        EditProperties.Buttons = <>
        EditProperties.SelLength = 0
        EditProperties.SelStart = 0
        EditProperties.CharCase = ecNormal
        Value = Null
      end
      object ButtonBgColor: TCGSpeedButton
        Left = 8
        Top = 24
        Width = 75
        Height = 25
        Caption = 'Cor'
        TabOrder = 0
        TabStop = False
        OnClick = ButtonBgColorClick
        Flat = False
      end
      object PanelBgColor: TcxOfficeGizmo
        Left = 88
        Top = 24
        Width = 75
        Height = 25
        Alignment = taCenter
        Color = clNone
        PaintColor = True
        ShowCaption = True
        TabOrder = 1
      end
    end
    object EditTableWidth: TCGEditBox
      Left = 272
      Top = 48
      Width = 30
      Height = 21
      TabOrder = 3
      Caption = 'Tamanho:'
      ColorFocus = clWindow
      OnKeyPress = EditTableWidthKeyPress
      SubControlClassName = 'TCGSubControlText'
      EditProperties.Style.HotTrack = False
      EditProperties.Buttons = <>
      EditProperties.SelLength = 0
      EditProperties.SelStart = 0
      EditProperties.CharCase = ecNormal
      Value = '75'
      Text = '75'
    end
    object CheckBoxTableWidthPercent: TCheckBox
      Left = 308
      Top = 48
      Width = 40
      Height = 17
      Caption = '%'
      Checked = True
      State = cbChecked
      TabOrder = 4
    end
    object EditCellSpacing: TCGEditBox
      Left = 184
      Top = 21
      Width = 30
      Height = 21
      TabOrder = 5
      Caption = 'Cell spacing:'
      ColorFocus = clWindow
      OnKeyPress = EditCellSpacingKeyPress
      SubControlClassName = 'TCGSubControlText'
      EditProperties.Style.HotTrack = False
      EditProperties.Buttons = <>
      EditProperties.SelLength = 0
      EditProperties.SelStart = 0
      EditProperties.CharCase = ecNormal
      Value = '1'
      Text = '1'
    end
    object EditCellPadding: TCGEditBox
      Left = 184
      Top = 48
      Width = 30
      Height = 21
      TabOrder = 6
      Caption = 'Cell padding:'
      ColorFocus = clWindow
      OnKeyPress = EditCellPaddingKeyPress
      SubControlClassName = 'TCGSubControlText'
      EditProperties.Style.HotTrack = False
      EditProperties.Buttons = <>
      EditProperties.SelLength = 0
      EditProperties.SelStart = 0
      EditProperties.CharCase = ecNormal
      Value = '1'
      Text = '1'
    end
  end
  object GroupBoxCells: TcxGroupBox
    Left = 0
    Top = 261
    Align = alClient
    Caption = 'Atributos das c'#233'lulas:'
    TabOrder = 1
    DesignSize = (
      457
      251)
    Height = 251
    Width = 457
    object RadioGroupCellAlignment: TcxRadioGroup
      Left = 8
      Top = 16
      Anchors = [akLeft, akTop, akRight]
      Caption = 'Alinhamento:'
      Properties.Columns = 3
      Properties.Items = <>
      TabOrder = 0
      Height = 49
      Width = 441
    end
    object RadioGroupCellVAlignment: TcxRadioGroup
      Left = 8
      Top = 67
      Anchors = [akLeft, akTop, akRight]
      Caption = 'Alinhamento vertical:'
      Properties.Columns = 3
      Properties.Items = <>
      TabOrder = 1
      Height = 54
      Width = 441
    end
    object CheckBoxNoWrap: TCheckBox
      Left = 300
      Top = 221
      Width = 97
      Height = 17
      Caption = 'No Wrap'
      TabOrder = 7
    end
    object GroupBoxCellEffects: TcxGroupBox
      Left = 8
      Top = 127
      Anchors = [akLeft, akTop, akRight]
      Caption = 'Efeitos:'
      TabOrder = 2
      Height = 86
      Width = 441
      object SpeedButtonCellBackground: TSpeedButton
        Left = 220
        Top = 50
        Width = 23
        Height = 22
        Caption = '...'
        OnClick = SpeedButtonCellBackgroundClick
      end
      object EditCellBackground: TCGEditBox
        Left = 88
        Top = 51
        Width = 129
        Height = 21
        TabOrder = 4
        Caption = 'Imagem Fundo:'
        ColorFocus = clWindow
        SubControlClassName = 'TCGSubControlText'
        EditProperties.Style.HotTrack = False
        EditProperties.Buttons = <>
        EditProperties.SelLength = 0
        EditProperties.SelStart = 0
        EditProperties.CharCase = ecNormal
        Value = Null
      end
      object ButtonCellBorderColor: TCGSpeedButton
        Left = 7
        Top = 21
        Width = 75
        Height = 25
        Caption = 'Bordas - Cor'
        TabOrder = 0
        TabStop = False
        OnClick = ButtonCellBorderColorClick
        Flat = False
      end
      object ButtonCellBgColor: TCGSpeedButton
        Left = 169
        Top = 20
        Width = 75
        Height = 25
        Caption = 'Fundo - Cor'
        TabOrder = 2
        TabStop = False
        OnClick = ButtonCellBgColorClick
        Flat = False
      end
      object PanelCellBorderColor: TcxOfficeGizmo
        Left = 88
        Top = 20
        Width = 75
        Height = 25
        Alignment = taCenter
        Color = clNone
        PaintColor = True
        ShowCaption = True
        TabOrder = 1
      end
      object PanelCellBgColor: TcxOfficeGizmo
        Left = 249
        Top = 20
        Width = 75
        Height = 25
        Alignment = taCenter
        Color = clNone
        PaintColor = True
        ShowCaption = True
        TabOrder = 3
      end
    end
    object EditCellWidth: TCGEditBox
      Left = 52
      Top = 219
      Width = 30
      Height = 21
      TabOrder = 3
      Caption = 'Width:'
      ColorFocus = clWindow
      OnKeyPress = EditTableWidthKeyPress
      SubControlClassName = 'TCGSubControlText'
      EditProperties.Style.HotTrack = False
      EditProperties.Buttons = <>
      EditProperties.SelLength = 0
      EditProperties.SelStart = 0
      EditProperties.CharCase = ecNormal
      Value = '0'
      Text = '0'
    end
    object CheckBoxCellWidthPercent: TCheckBox
      Left = 86
      Top = 221
      Width = 40
      Height = 17
      Caption = '%'
      Checked = True
      State = cbChecked
      TabOrder = 4
    end
    object EditCellHeight: TCGEditBox
      Left = 188
      Top = 219
      Width = 30
      Height = 21
      TabOrder = 5
      Caption = 'Height:'
      ColorFocus = clWindow
      OnKeyPress = EditTableWidthKeyPress
      SubControlClassName = 'TCGSubControlText'
      EditProperties.Style.HotTrack = False
      EditProperties.Buttons = <>
      EditProperties.SelLength = 0
      EditProperties.SelStart = 0
      EditProperties.CharCase = ecNormal
      Value = '0'
      Text = '0'
    end
    object CheckBoxCellHeightPercent: TCheckBox
      Left = 222
      Top = 221
      Width = 40
      Height = 17
      Caption = '%'
      TabOrder = 6
    end
  end
  object cxOfficeGizmo1: TcxOfficeGizmo
    Left = 0
    Top = 512
    Width = 457
    Height = 41
    Align = alBottom
    Caption = 'cxOfficeGizmo1'
    TabOrder = 2
    DesignSize = (
      457
      41)
    object ButtonOK: TCGSpeedButton
      Left = 293
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
      Default = True
      ModalResult = 1
      TabOrder = 0
      TabStop = False
      Flat = False
    end
    object ButtonCancel: TCGSpeedButton
      Left = 374
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
      Cancel = True
      ModalResult = 2
      TabOrder = 1
      TabStop = False
      Flat = False
    end
  end
  object ColorDialog: TColorDialog
    Left = 292
    Top = 84
  end
  object OpenDialogBackground: TOpenDialog
    Filter = '*.jpg;*.png;*.gif|*.jpg;*.png;*.gif'
    Left = 324
    Top = 32
  end
end
