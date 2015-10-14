object FrmCreateTrigger: TFrmCreateTrigger
  Left = 316
  Top = 204
  BorderStyle = bsDialog
  Caption = 'Create trigger'
  ClientHeight = 272
  ClientWidth = 235
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 120
  TextHeight = 16
  object btnOk: TButton
    Left = 10
    Top = 235
    Width = 92
    Height = 31
    Caption = 'Ok'
    ModalResult = 1
    TabOrder = 0
  end
  object btnCancel: TButton
    Left = 128
    Top = 235
    Width = 92
    Height = 31
    Caption = 'Cancel'
    ModalResult = 2
    TabOrder = 1
  end
  object rgbTriggerType: TRadioGroup
    Left = 10
    Top = 5
    Width = 213
    Height = 218
    Caption = 'Trigger Type'
    ItemIndex = 0
    Items.Strings = (
      'One time only'
      'Daily'
      'Weekly'
      'Monthly (On date)'
      'Monthly (On day of week)'
      'When Computer Idle'
      'When Computer Starts'
      'On Logon')
    TabOrder = 2
  end
end
