object TreeNodeDescriptionEditor: TTreeNodeDescriptionEditor
  Left = 606
  Top = 215
  BorderIcons = [biSystemMenu]
  BorderStyle = bsDialog
  Caption = 'TreeNodeDescriptionEditor'
  ClientHeight = 270
  ClientWidth = 475
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnClose = FormClose
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object StringGrid1: TStringGrid
    Left = 0
    Top = 0
    Width = 475
    Height = 248
    Align = alClient
    ColCount = 2
    DefaultColWidth = 114
    DefaultRowHeight = 16
    FixedCols = 0
    RowCount = 2
    Options = [goFixedVertLine, goFixedHorzLine]
    PopupMenu = PopupMenu1
    TabOrder = 0
    OnDrawCell = StringGrid1DrawCell
    OnSelectCell = StringGrid1SelectCell
    ColWidths = (
      449
      19)
  end
  object Panel1: TPanel
    Left = 0
    Top = 248
    Width = 475
    Height = 22
    Align = alBottom
    Alignment = taLeftJustify
    BevelOuter = bvNone
    Caption = '   Edit values in object inspector'
    TabOrder = 1
  end
  object PopupMenu1: TPopupMenu
    OnPopup = PopupMenu1Popup
    Left = 104
    Top = 128
    object AddNodeDesc: TMenuItem
      Caption = 'Add node description'
      OnClick = AddNodeDescClick
    end
    object Removenodedescription1: TMenuItem
      Caption = 'Remove node description'
      OnClick = Removenodedescription1Click
    end
    object Addlistpart1: TMenuItem
      Caption = 'Add list part'
      OnClick = Addlistpart1Click
    end
    object Removelistpart1: TMenuItem
      Caption = 'Remove list part'
      OnClick = Removelistpart1Click
    end
    object GantItems: TMenuItem
      Caption = 'Gant'
      object Addtimelayer: TMenuItem
        Caption = 'Add time layer'
        OnClick = AddtimelayerClick
      end
    end
    object N1: TMenuItem
      Caption = '-'
    end
    object Moveup1: TMenuItem
      Caption = 'Move up'
      OnClick = Moveup1Click
    end
  end
end
