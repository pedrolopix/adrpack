object IWCGJQIDEProgressBar: TIWCGJQIDEProgressBar
  Left = 0
  Top = 0
  Caption = 'Synchronizing "wwwroot" folder'
  ClientHeight = 56
  ClientWidth = 446
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object lblInfo: TLabel
    Left = 8
    Top = 8
    Width = 430
    Height = 13
    AutoSize = False
    Caption = 'lblInfo'
  end
  object pbar: TProgressBar
    Left = 8
    Top = 27
    Width = 430
    Height = 17
    TabOrder = 0
  end
end
