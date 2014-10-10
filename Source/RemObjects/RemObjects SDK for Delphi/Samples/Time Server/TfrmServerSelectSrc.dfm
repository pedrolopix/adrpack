object frmServerSelect: TfrmServerSelect
  Left = 501
  Top = 272
  BorderStyle = bsDialog
  Caption = 'frmServerSelect'
  ClientHeight = 323
  ClientWidth = 392
  Color = clBtnFace
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object lbServers: TCheckListBox
    Left = 8
    Top = 8
    Width = 369
    Height = 249
    OnClickCheck = lbServersClickCheck
    ItemHeight = 13
    Items.Strings = (
      '1'
      '2'
      '3')
    Sorted = True
    TabOrder = 0
  end
  object pnlButtons: TPanel
    Left = 0
    Top = 282
    Width = 392
    Height = 41
    Align = alBottom
    TabOrder = 1
    object btnOk: TButton
      Left = 224
      Top = 8
      Width = 75
      Height = 25
      Caption = '&Ok'
      ModalResult = 1
      TabOrder = 0
    end
    object btCancel: TButton
      Left = 304
      Top = 8
      Width = 75
      Height = 25
      Caption = '&Cancel'
      ModalResult = 2
      TabOrder = 1
    end
  end
end
