object FormPageProperties: TFormPageProperties
  Left = 352
  Top = 280
  BorderStyle = bsDialog
  Caption = 'Propriedades da p'#225'gina'
  ClientHeight = 254
  ClientWidth = 206
  Color = clBtnFace
  ParentFont = True
  OldCreateOrder = True
  Position = poMainFormCenter
  PixelsPerInch = 96
  TextHeight = 13
  object EditTile: TCGEditBox
    Left = 39
    Top = 8
    Width = 164
    Height = 21
    Align = alCustom
    Anchors = [akLeft, akTop, akRight]
    TabOrder = 0
    Caption = 'T'#237'tulo:'
    ColorFocus = clWindow
    SubControlClassName = 'TCGSubControlText'
    EditProperties.Style.Color = clWindow
    EditProperties.Style.HotTrack = False
    EditProperties.Buttons = <>
    EditProperties.SelLength = 0
    EditProperties.SelStart = 0
    EditProperties.CharCase = ecNormal
    Value = ''
  end
  object GroupBoxColors: TcxGroupBox
    Left = 12
    Top = 37
    Align = alCustom
    Anchors = [akLeft, akTop, akRight, akBottom]
    Caption = 'Cores por defeito'
    TabOrder = 1
    Height = 170
    Width = 191
    object ButtonText: TCGSpeedButton
      Left = 16
      Top = 25
      Width = 75
      Height = 25
      Caption = 'Text'
      TabOrder = 4
      TabStop = False
      OnClick = ButtonTextClick
      Flat = False
    end
    object ButtonLink: TCGSpeedButton
      Left = 16
      Top = 56
      Width = 75
      Height = 25
      Caption = 'Link'
      TabOrder = 5
      TabStop = False
      OnClick = ButtonLinkClick
      Flat = False
    end
    object ButtonVisitedLink: TCGSpeedButton
      Left = 16
      Top = 87
      Width = 75
      Height = 25
      Caption = 'Visited Link'
      TabOrder = 6
      TabStop = False
      OnClick = ButtonVisitedLinkClick
      Flat = False
    end
    object ButtonActiveLink: TCGSpeedButton
      Left = 16
      Top = 118
      Width = 75
      Height = 25
      Caption = 'Active Link'
      TabOrder = 7
      TabStop = False
      OnClick = ButtonActiveLinkClick
      Flat = False
    end
    object PanelText: TcxOfficeGizmo
      Left = 104
      Top = 25
      Width = 75
      Height = 25
      Alignment = taCenter
      PaintColor = True
      PaintStyle = psStandard
      ShowCaption = True
      TabOrder = 0
    end
    object PanelLink: TcxOfficeGizmo
      Left = 104
      Top = 56
      Width = 75
      Height = 25
      Alignment = taCenter
      PaintColor = True
      ShowCaption = True
      TabOrder = 1
    end
    object PanelVisitedLink: TcxOfficeGizmo
      Left = 104
      Top = 87
      Width = 75
      Height = 25
      Alignment = taCenter
      PaintColor = True
      ShowCaption = True
      TabOrder = 2
    end
    object PanelActiveLink: TcxOfficeGizmo
      Left = 104
      Top = 118
      Width = 75
      Height = 25
      Alignment = taCenter
      PaintColor = True
      ShowCaption = True
      TabOrder = 3
    end
  end
  object cxOfficeGizmo1: TcxOfficeGizmo
    Left = 0
    Top = 213
    Width = 206
    Height = 41
    Align = alBottom
    Borders = [bTop]
    Caption = 'cxOfficeGizmo1'
    TabOrder = 3
    DesignSize = (
      206
      41)
    object ButtonOK: TCGSpeedButton
      Left = 27
      Top = 8
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
      Caption = 'OK'
      Default = True
      ModalResult = 1
      TabOrder = 0
      TabStop = False
      ResourceName = 'ok16x16'
      Flat = False
    end
    object ButtonCancel: TCGSpeedButton
      Left = 107
      Top = 8
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
      Cancel = True
      Caption = 'Cancelar'
      ModalResult = 2
      TabOrder = 1
      TabStop = False
      ResourceName = 'cancel16x16'
      Flat = False
    end
  end
  object ColorDialog: TColorDialog
    Left = 76
    Top = 156
  end
end
