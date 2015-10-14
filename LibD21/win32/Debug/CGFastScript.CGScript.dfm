object CGHtmlEditorCGScriptForm: TCGHtmlEditorCGScriptForm
  Left = 0
  Top = 0
  ActiveControl = CGFastScriptMemo
  Caption = 'CG FastScript'
  ClientHeight = 341
  ClientWidth = 671
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 13
  object PnlBottom: TcxOfficeGizmo
    Left = 0
    Top = 305
    Width = 671
    Height = 36
    Align = alBottom
    Borders = [bTop]
    Caption = 'PnlBottom'
    TabOrder = 0
    DesignSize = (
      671
      36)
    object BtOk: TCGSpeedButton
      Left = 508
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
      Caption = '&Ok'
      TabOrder = 0
      TabStop = False
      OnClick = BtOkClick
      ResourceName = 'ok16x16'
      Flat = False
    end
    object btCancel: TCGSpeedButton
      Left = 589
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
      Cancel = True
      Caption = '&Cancelar'
      ModalResult = 2
      TabOrder = 1
      TabStop = False
      ResourceName = 'CANCEL16X16'
      Flat = False
    end
  end
  object CGFastScriptMemo: TCGFastScriptMemo
    Left = 0
    Top = 0
    Width = 671
    Height = 305
    Align = alClient
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Courier New'
    Font.Style = []
    TabOrder = 1
    Gutter.Font.Charset = DEFAULT_CHARSET
    Gutter.Font.Color = clWindowText
    Gutter.Font.Height = -11
    Gutter.Font.Name = 'Courier New'
    Gutter.Font.Style = []
    Gutter.ShowLineNumbers = True
    Gutter.Gradient = True
    Lines.Strings = (
      '')
    WantTabs = True
  end
end
