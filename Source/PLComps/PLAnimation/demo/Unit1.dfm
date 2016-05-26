object Form1: TForm1
  Left = 316
  Top = 123
  Width = 694
  Height = 276
  Caption = 'Form1'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 12
    Top = 8
    Width = 589
    Height = 81
    TabOrder = 0
    object lblProgress: TLabel
      Left = 40
      Top = 44
      Width = 51
      Height = 13
      Caption = 'lblProgress'
    end
    object ProgressBar: TProgressBar
      Left = 40
      Top = 24
      Width = 261
      Height = 17
      Min = 0
      Max = 100
      Position = 50
      Smooth = True
      TabOrder = 0
    end
    object btOut: TButton
      Left = 316
      Top = 20
      Width = 75
      Height = 25
      Caption = 'Out'
      TabOrder = 1
      OnClick = btOutClick
    end
    object btIn: TButton
      Left = 400
      Top = 20
      Width = 75
      Height = 25
      Caption = 'In'
      TabOrder = 2
      OnClick = btInClick
    end
  end
  object Panel2: TPanel
    Left = 12
    Top = 96
    Width = 589
    Height = 129
    TabOrder = 1
    object lblProgress1: TLabel
      Left = 40
      Top = 44
      Width = 57
      Height = 13
      Caption = 'lblProgress1'
    end
    object lblProgress2: TLabel
      Left = 40
      Top = 84
      Width = 57
      Height = 13
      Caption = 'lblProgress2'
    end
    object ProgressBar1: TProgressBar
      Left = 40
      Top = 24
      Width = 261
      Height = 17
      Min = 0
      Max = 100
      Position = 50
      Smooth = True
      TabOrder = 0
    end
    object btCrossFadeOut: TButton
      Left = 316
      Top = 20
      Width = 75
      Height = 25
      Caption = 'Out'
      TabOrder = 1
      OnClick = btCrossFadeOutClick
    end
    object btCrossFadeIn: TButton
      Left = 400
      Top = 20
      Width = 75
      Height = 25
      Caption = 'In'
      TabOrder = 2
      OnClick = btCrossFadeInClick
    end
    object ProgressBar2: TProgressBar
      Left = 40
      Top = 64
      Width = 261
      Height = 17
      Min = 0
      Max = 100
      Position = 50
      Smooth = True
      TabOrder = 3
    end
  end
end
