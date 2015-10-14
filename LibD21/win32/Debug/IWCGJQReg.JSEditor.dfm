object JSEditorForm: TJSEditorForm
  Left = 0
  Top = 0
  Caption = 'JS Editor'
  ClientHeight = 289
  ClientWidth = 649
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnClose = FormClose
  OnDragDrop = FormDragDrop
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object pnlBottom: TPanel
    Left = 0
    Top = 248
    Width = 649
    Height = 41
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 1
    DesignSize = (
      649
      41)
    object btCancel: TButton
      Left = 567
      Top = 8
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = '&Cancel'
      ModalResult = 2
      TabOrder = 0
    end
    object btOk: TButton
      Left = 488
      Top = 8
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = '&Ok'
      ModalResult = 1
      TabOrder = 1
    end
  end
  object tvComponents: TTreeView
    Left = 480
    Top = 0
    Width = 169
    Height = 248
    Align = alRight
    Indent = 19
    TabOrder = 0
  end
end
