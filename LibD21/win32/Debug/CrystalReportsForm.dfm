object FrmCrysTalReports: TFrmCrysTalReports
  Left = 97
  Top = 92
  Caption = 'FrmCrysTalReports'
  ClientHeight = 495
  ClientWidth = 631
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object TimerDesing: TTimer
    Enabled = False
    Interval = 10
    OnTimer = TimerDesingTimer
    Left = 384
    Top = 160
  end
  object TimerPreview: TTimer
    Enabled = False
    Interval = 100
    OnTimer = TimerPreviewTimer
    Left = 304
    Top = 236
  end
end
