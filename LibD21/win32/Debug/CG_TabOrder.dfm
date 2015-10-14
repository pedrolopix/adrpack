object fmTabOrder: TfmTabOrder
  Left = 406
  Top = 209
  BorderIcons = [biSystemMenu]
  Caption = 'Set Next Control'
  ClientHeight = 507
  ClientWidth = 439
  Color = clBtnFace
  Constraints.MinHeight = 300
  Constraints.MinWidth = 300
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clBlack
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = True
  Scaled = False
  PixelsPerInch = 96
  TextHeight = 13
  object pnlButtons: TPanel
    Left = 358
    Top = 0
    Width = 81
    Height = 507
    Align = alRight
    BevelOuter = bvNone
    TabOrder = 1
    ExplicitLeft = 230
    ExplicitHeight = 279
    DesignSize = (
      81
      507)
    object btnOK: TButton
      Left = 3
      Top = 14
      Width = 74
      Height = 26
      Anchors = [akTop, akRight]
      Caption = 'OK'
      Default = True
      ModalResult = 1
      TabOrder = 0
    end
    object btnClose: TButton
      Left = 3
      Top = 45
      Width = 74
      Height = 26
      Anchors = [akTop, akRight]
      Cancel = True
      Caption = 'Cancel'
      ModalResult = 2
      TabOrder = 1
    end
  end
  object pnlComponents: TPanel
    Left = 0
    Top = 0
    Width = 358
    Height = 507
    Align = alClient
    BevelOuter = bvNone
    BorderWidth = 5
    TabOrder = 0
    ExplicitWidth = 230
    ExplicitHeight = 279
    object gbxComponents: TGroupBox
      Left = 5
      Top = 5
      Width = 348
      Height = 497
      Align = alClient
      Caption = 'Escolhe o Pr'#243'ximo Ctrl'
      TabOrder = 0
      ExplicitWidth = 220
      ExplicitHeight = 269
      DesignSize = (
        348
        497)
      object lbxComps: TListBox
        Left = 7
        Top = 18
        Width = 333
        Height = 476
        Anchors = [akLeft, akTop, akRight, akBottom]
        ItemHeight = 13
        TabOrder = 0
        ExplicitWidth = 205
        ExplicitHeight = 248
      end
    end
  end
end
