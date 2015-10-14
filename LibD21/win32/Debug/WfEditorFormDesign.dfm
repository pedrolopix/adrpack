object frmDesign: TfrmDesign
  Left = 0
  Top = 0
  Caption = 'frmDesign'
  ClientHeight = 290
  ClientWidth = 554
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = False
  Position = poMainFormCenter
  OnKeyUp = FormKeyUp
  PixelsPerInch = 96
  TextHeight = 13
  object PnlBottom: TcxOfficeGizmo
    Left = 0
    Top = 254
    Width = 554
    Height = 36
    Align = alBottom
    Borders = [bTop]
    Caption = 'PnlBottom'
    TabOrder = 0
    DesignSize = (
      554
      36)
    object BtOk: TCGBitBtn
      Left = 387
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
      Caption = '&OK'
      TabOrder = 0
      OnClick = BtOkClick
      ResourceName = 'CGOK18'
      GlyphTemplate = bgOK18
    end
    object btCancel: TCGBitBtn
      Left = 468
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
      Caption = '&Cancelar'
      TabOrder = 1
      OnClick = btCancelClick
      ResourceName = 'CGABORT18'
      GlyphTemplate = bgAbort18
    end
  end
  object PnlMain: TcxOfficeGizmo
    Left = 0
    Top = 0
    Width = 554
    Height = 254
    Align = alClient
    Borders = []
    Caption = 'PnlMain'
    TabOrder = 1
  end
end
