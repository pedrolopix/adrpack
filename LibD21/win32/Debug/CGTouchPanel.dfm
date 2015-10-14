object CGTouchPanel: TCGTouchPanel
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
  object pnl: TcxOfficeGizmo
    Left = 0
    Top = 0
    Width = 306
    Height = 310
    Align = alClient
    BorderWidth = 0
    Caption = 'pnl'
    TabOrder = 0
    object DownPanel: TcxOfficeGizmo
      Left = 0
      Top = 269
      Width = 306
      Height = 41
      Align = alBottom
      Alignment = taCenter
      Borders = [bTop]
      Caption = 'cxOfficeGizmo1'
      ImageIndex = 3
      Images = CGImageListDll1
      Kind = gkButton
      TabOrder = 0
    end
    object LeftPanel: TcxOfficeGizmo
      Left = 0
      Top = 41
      Width = 41
      Height = 228
      Align = alLeft
      Alignment = taCenter
      Borders = [bRight]
      Caption = 'LeftPanel'
      ImageIndex = 1
      Images = CGImageListDll1
      Kind = gkButton
      TabOrder = 1
    end
    object RightPanel: TcxOfficeGizmo
      Left = 265
      Top = 41
      Width = 41
      Height = 228
      Align = alRight
      Alignment = taCenter
      Borders = [bLeft]
      Caption = 'RightPanel'
      ImageIndex = 0
      Images = CGImageListDll1
      Kind = gkButton
      TabOrder = 2
    end
    object TopPanel: TcxOfficeGizmo
      Left = 0
      Top = 0
      Width = 306
      Height = 41
      Align = alTop
      Alignment = taCenter
      Borders = [bBottom]
      Caption = 'TopPanel'
      ImageIndex = 2
      Images = CGImageListDll1
      Kind = gkButton
      TabOrder = 3
    end
  end
  object CGImageListDll1: TCGImageListDll
    Height = 32
    Width = 32
    Left = 48
    Top = 48
    Bitmap = {}
    Resources = {
      0400000000094E4558543332583332FFFFFF1F000D50524556494F5553333258
      3332FFFFFF1F0008544F503332583332FFFFFF1F000B424F54544F4D33325833
      32FFFFFF1F}
  end
end
