object FormMixerTemplate: TFormMixerTemplate
  Left = 346
  Top = 224
  Caption = 'FormMixerTemplate'
  ClientHeight = 321
  ClientWidth = 484
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  ShowHint = True
  PixelsPerInch = 96
  TextHeight = 13
  object pnl: TPanel
    Left = 48
    Top = 8
    Width = 129
    Height = 273
    BevelOuter = bvNone
    TabOrder = 0
    object lbl: TLabel
      Left = 0
      Top = 184
      Width = 129
      Height = 89
      Align = alBottom
      Alignment = taCenter
      AutoSize = False
      Caption = 'mix'
      ShowAccelChar = False
      Layout = tlCenter
      WordWrap = True
    end
    object TrackBar: TTrackBar
      Left = 41
      Top = 0
      Width = 45
      Height = 145
      Max = 65535
      Orientation = trVertical
      PageSize = 1
      TabOrder = 0
      TickMarks = tmBoth
      OnChange = TrackBarChange
    end
    object CheckBox1: TCheckBox
      Left = 54
      Top = 143
      Width = 25
      Height = 17
      TabOrder = 1
      OnClick = CheckBox1Click
    end
    object Button1: TButton
      Left = 80
      Top = 0
      Width = 27
      Height = 25
      Caption = 'Button1'
      TabOrder = 2
      OnClick = Button1Click
    end
    object Button2: TButton
      Left = 80
      Top = 31
      Width = 27
      Height = 25
      Caption = 'Button1'
      TabOrder = 3
      OnClick = Button2Click
    end
  end
end
