inherited CGSynReplaceDialog: TCGSynReplaceDialog
  Caption = 'Localizar & Substituir'
  ClientHeight = 195
  ClientWidth = 304
  OnCloseQuery = nil
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlBackground: TcxOfficeGizmo
    Width = 304
    Height = 195
    inherited btnCancel: TCGSpeedButton
      Top = 162
    end
    inherited btnOK: TCGSpeedButton
      Top = 162
    end
    inherited CheckGroupOptions: TCGEditBox
      Top = 62
      Height = 125
    end
    inherited rgSearchDirection: TcxRadioGroup
      Top = 62
    end
    inherited cbSearchText: TcxComboBox
      Left = 85
      Width = 212
    end
    inherited Label1: TcxLabel
      Left = 27
      Top = 9
    end
  end
  object cxLabel1: TcxLabel
    Left = 8
    Top = 36
    Margins.Bottom = 0
    Caption = '&Substituir por :'
    Transparent = True
  end
  object cbReplaceText: TcxComboBox
    Left = 85
    Top = 35
    TabOrder = 2
    Width = 212
  end
end
