inherited FrmRename: TFrmRename
  BorderStyle = bsDialog
  Caption = 'Renomear'
  ClientHeight = 134
  ClientWidth = 452
  OldCreateOrder = True
  ExplicitWidth = 458
  ExplicitHeight = 162
  PixelsPerInch = 96
  TextHeight = 13
  inherited PnlBottom: TcxOfficeGizmo
    Top = 98
    Width = 452
    ExplicitTop = 98
    ExplicitWidth = 452
    inherited BtOk: TCGBitBtn
      Left = 287
      ExplicitLeft = 287
    end
    inherited btCancel: TCGBitBtn
      Left = 368
      ExplicitLeft = 368
    end
  end
  inherited PnlMain: TcxOfficeGizmo
    Width = 452
    Height = 98
    ExplicitWidth = 452
    ExplicitHeight = 98
    object EdName: TcxTextEdit
      Left = 80
      Top = 24
      TabOrder = 0
      Width = 353
    end
    object EdDescription: TcxTextEdit
      Left = 80
      Top = 51
      TabOrder = 3
      Width = 353
    end
    object lblName: TcxLabel
      Left = 39
      Top = 25
      Caption = 'Nome:'
      Transparent = True
    end
    object lblDescricao: TcxLabel
      Left = 20
      Top = 51
      Caption = 'Descri'#231#227'o:'
      Transparent = True
    end
  end
end
