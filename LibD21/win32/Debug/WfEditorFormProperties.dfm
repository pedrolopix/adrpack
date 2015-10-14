inherited frmProperties: TfrmProperties
  Caption = 'Propriedades disponiveis'
  ClientHeight = 292
  OnShow = FormShow
  ExplicitHeight = 330
  PixelsPerInch = 96
  TextHeight = 13
  inherited PnlBottom: TcxOfficeGizmo
    Top = 256
    ExplicitTop = 256
    object lblError: TcxLabel
      Left = 10
      Top = 9
      Anchors = [akLeft, akTop, akRight]
      AutoSize = False
      Transparent = True
      Height = 17
      Width = 359
    end
  end
  inherited PnlMain: TcxOfficeGizmo
    Height = 256
    ExplicitHeight = 256
    object EdScript: TCGFastScriptMemo
      Left = 0
      Top = 0
      Width = 554
      Height = 256
      Align = alClient
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Courier New'
      Font.Style = []
      TabOrder = 0
      Gutter.Font.Charset = DEFAULT_CHARSET
      Gutter.Font.Color = clWindowText
      Gutter.Font.Height = -11
      Gutter.Font.Name = 'Courier New'
      Gutter.Font.Style = []
      Gutter.ShowLineNumbers = True
      Gutter.Gradient = True
      OnChange = EdScriptChange
    end
  end
end
