object FormInsertComment: TFormInsertComment
  Left = 394
  Top = 254
  BorderStyle = bsDialog
  Caption = 'Inserir coment'#225'rio'
  ClientHeight = 243
  ClientWidth = 323
  Color = clBtnFace
  ParentFont = True
  OldCreateOrder = True
  Position = poMainFormCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object cxOfficeGizmo1: TcxOfficeGizmo
    Left = 0
    Top = 202
    Width = 323
    Height = 41
    Align = alBottom
    Borders = [bTop]
    Caption = 'cxOfficeGizmo1'
    TabOrder = 0
    DesignSize = (
      323
      41)
    object ButtonOK: TCGSpeedButton
      Left = 157
      Top = 8
      Width = 75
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
      Left = 238
      Top = 8
      Width = 75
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
  object Memo: TMemo
    Left = 0
    Top = 0
    Width = 323
    Height = 202
    Align = alClient
    ScrollBars = ssBoth
    TabOrder = 1
    WordWrap = False
    OnKeyPress = MemoKeyPress
  end
end
