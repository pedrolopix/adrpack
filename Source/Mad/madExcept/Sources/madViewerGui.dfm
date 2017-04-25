object ViewerForm: TViewerForm
  Left = 344
  Top = 140
  Caption = 'madExcept Viewer'
  ClientHeight = 629
  ClientWidth = 798
  Color = clBtnFace
  DefaultMonitor = dmPrimary
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = False
  OnCloseQuery = FormCloseQuery
  OnDestroy = FormDestroy
  OnKeyDown = FormKeyDown
  OnKeyPress = FormKeyPress
  PixelsPerInch = 96
  TextHeight = 13
  object Splitter1: TSplitter
    Left = 0
    Top = 329
    Width = 798
    Height = 5
    Cursor = crVSplit
    Align = alTop
    AutoSnap = False
    Beveled = True
    MinSize = 100
  end
  object ExcList: TListView
    Left = 0
    Top = 0
    Width = 798
    Height = 329
    Align = alTop
    Columns = <
      item
        Caption = 'date/time'
        Width = 100
      end
      item
        Caption = 'type'
        Width = 70
      end
      item
        Caption = 'executable'
        Width = 100
      end
      item
        Caption = 'module'
        Width = 80
      end
      item
        Caption = 'exception class'
        Width = 120
      end
      item
        Caption = 'exception message'
        Width = 200
      end>
    DoubleBuffered = True
    HideSelection = False
    OwnerData = True
    ReadOnly = True
    RowSelect = True
    ParentDoubleBuffered = False
    TabOrder = 0
    ViewStyle = vsReport
    OnChange = ExcListChange
    OnColumnClick = ExcListColumnClick
    OnKeyDown = ExcListKeyDown
  end
  object DetailsPanel: TPanel
    Left = 0
    Top = 334
    Width = 798
    Height = 295
    Align = alClient
    BevelOuter = bvNone
    Font.Charset = DEFAULT_CHARSET
    Font.Color = cl3DDkShadow
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
  end
  object DeselectTimer: TTimer
    Enabled = False
    Interval = 100
    OnTimer = DeselectTimerTimer
    Left = 32
    Top = 40
  end
  object ClipboardTimer: TTimer
    Enabled = False
    Interval = 500
    OnTimer = ClipboardTimerTimer
    Left = 104
    Top = 40
  end
end
