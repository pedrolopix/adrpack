object FormInsertHTML: TFormInsertHTML
  Left = 419
  Top = 284
  BorderStyle = bsDialog
  Caption = 'Inserir HTML'
  ClientHeight = 243
  ClientWidth = 289
  Color = clBtnFace
  ParentFont = True
  KeyPreview = True
  OldCreateOrder = True
  Position = poMainFormCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Memo: TMemo
    Left = 0
    Top = 0
    Width = 289
    Height = 203
    Align = alClient
    ScrollBars = ssBoth
    TabOrder = 0
    WordWrap = False
    OnKeyPress = MemoKeyPress
  end
  object cxOfficeGizmo1: TcxOfficeGizmo
    Left = 0
    Top = 203
    Width = 289
    Height = 40
    Align = alBottom
    Borders = [bTop]
    Caption = 'cxOfficeGizmo1'
    TabOrder = 1
    DesignSize = (
      289
      40)
    object ButtonOK: TCGSpeedButton
      Left = 121
      Top = 6
      Width = 77
      Height = 25
      Anchors = [akTop, akRight]
      Caption = 'OK'
      ModalResult = 1
      TabOrder = 0
      TabStop = False
      ResourceName = 'ok16x16'
      Flat = False
    end
    object ButtonCancel: TCGSpeedButton
      Left = 204
      Top = 6
      Width = 77
      Height = 25
      Anchors = [akTop, akRight]
      Caption = 'Cancelar'
      ModalResult = 2
      TabOrder = 1
      TabStop = False
      ResourceName = 'cancel16x16'
      Flat = False
    end
  end
end
