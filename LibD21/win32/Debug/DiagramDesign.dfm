object DiagramDesigner: TDiagramDesigner
  Left = 219
  Top = 117
  Width = 465
  Height = 93
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSizeToolWin
  Caption = 'DiagramDesigner'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  FormStyle = fsStayOnTop
  OldCreateOrder = False
  OnClose = FormClose
  OnCreate = FormCreate
  OnResize = FormResize
  PixelsPerInch = 96
  TextHeight = 13
  object Panel3: TPanel
    Left = 0
    Top = 0
    Width = 457
    Height = 59
    Align = alClient
    BevelOuter = bvNone
    BorderWidth = 4
    TabOrder = 0
    object TabControl1: TTabControl
      Left = 4
      Top = 4
      Width = 449
      Height = 51
      Align = alClient
      TabOrder = 0
      Tabs.Strings = (
        'All')
      TabIndex = 0
      OnChange = TabControl1Change
      object ToolBar: TDiagramToolBar
        Left = 4
        Top = 24
        Width = 441
        Height = 23
        Align = alClient
        KeepInsertingMode = kmNever
        Mode = tmObjects
        ButtonSize = 29
      end
    end
  end
  object ActionList1: TActionList
    Left = 59
    Top = 4
    object DiagramDelete1: TDiagramDelete
      Category = 'Diagram'
      Hint = 'Delete'
    end
  end
end
