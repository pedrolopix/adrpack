inherited FrmDecision: TFrmDecision
  Caption = 'Decis'#227'o'
  ClientHeight = 287
  ClientWidth = 575
  ExplicitWidth = 591
  ExplicitHeight = 323
  PixelsPerInch = 96
  TextHeight = 13
  inherited PnlBottom: TcxOfficeGizmo
    Top = 251
    Width = 575
    TabOrder = 1
    ExplicitTop = 251
    ExplicitWidth = 575
    inherited BtOk: TCGBitBtn
      Left = 411
      ExplicitLeft = 411
    end
    inherited btCancel: TCGBitBtn
      Left = 492
      ExplicitLeft = 492
    end
    object lblError: TcxLabel
      Left = 10
      Top = 6
      Anchors = [akLeft, akTop, akRight]
      AutoSize = False
      Transparent = True
      Height = 17
      Width = 395
    end
  end
  inherited PnlMain: TcxOfficeGizmo
    Width = 575
    Height = 251
    TabOrder = 0
    ExplicitWidth = 575
    ExplicitHeight = 251
    object EdScript: TCGFastScriptMemo
      Left = 0
      Top = 0
      Width = 575
      Height = 218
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
      Lines.Strings = (
        'EdScript')
      OnChange = EdScriptChange
    end
    object cxOfficeGizmo1: TcxOfficeGizmo
      Left = 0
      Top = 218
      Width = 575
      Height = 33
      Align = alBottom
      Caption = 'cxOfficeGizmo1'
      TabOrder = 1
      object EdOutPutFalse: TcxTextEdit
        Left = 296
        Top = 6
        TabOrder = 3
        Text = 'EdOutPutFalse'
        Width = 121
      end
      object EdOutPutTrue: TcxTextEdit
        Left = 103
        Top = 6
        TabOrder = 0
        Text = 'EdOutPutTrue'
        Width = 121
      end
      object LabelFalse: TcxLabel
        Left = 230
        Top = 6
        Caption = 'Valor falso:'
        Transparent = True
      end
      object LabelTrue: TcxLabel
        Left = 10
        Top = 6
        Caption = 'Valor verdadeiro:'
        Transparent = True
      end
    end
  end
end
