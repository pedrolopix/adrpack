object CGTouchGrid: TCGTouchGrid
  Left = 0
  Top = 0
  Width = 306
  Height = 310
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  ParentFont = False
  TabOrder = 0
  object TopPanel: TcxOfficeGizmo
    Left = 0
    Top = 0
    Width = 306
    Height = 41
    Align = alTop
    Alignment = taCenter
    Borders = [bBottom]
    Caption = 'TopPanel'
    ImageIndex = 0
    Images = CGImageListDll1
    Kind = gkButton
    TabOrder = 0
  end
  object DownPanel: TcxOfficeGizmo
    Left = 0
    Top = 269
    Width = 306
    Height = 41
    Align = alBottom
    Alignment = taCenter
    Borders = [bTop]
    Caption = 'cxOfficeGizmo1'
    ImageIndex = 1
    Images = CGImageListDll1
    Kind = gkButton
    TabOrder = 1
  end
  object CGImageListDll1: TCGImageListDll
    Height = 32
    Width = 32
    Left = 248
    Top = 128
    Bitmap = {}
    Resources = {
      020000000008544F503332583332FFFFFF1F000B424F54544F4D3332583332FF
      FFFF1F}
  end
end
