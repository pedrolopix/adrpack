object CGFormCustomEditable: TCGFormCustomEditable
  Left = 0
  Top = 0
  Caption = 'CGFormCustomEditable'
  ClientHeight = 292
  ClientWidth = 365
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object ActionListCustomEditable: TActionList
    Left = 12
    Top = 12
    object actEditarForm: TAction
      Caption = 'actEditarForm'
      ShortCut = 49220
      OnExecute = actEditarFormExecute
    end
  end
end
