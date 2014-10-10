object LoginForm: TLoginForm
  Left = 223
  Top = 67
  BorderStyle = bsDialog
  Caption = 'Login'
  ClientHeight = 160
  ClientWidth = 254
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 16
    Top = 76
    Width = 39
    Height = 13
    Caption = 'User ID:'
  end
  object Label2: TLabel
    Left = 6
    Top = 100
    Width = 49
    Height = 13
    Caption = 'Password:'
  end
  object Bevel1: TBevel
    Left = 4
    Top = 125
    Width = 245
    Height = 2
    Anchors = [akLeft, akRight, akBottom]
  end
  object eUserID: TEdit
    Left = 59
    Top = 72
    Width = 188
    Height = 21
    Anchors = [akLeft, akTop, akRight]
    TabOrder = 0
  end
  object ePassword: TEdit
    Left = 59
    Top = 96
    Width = 188
    Height = 21
    Anchors = [akLeft, akTop, akRight]
    TabOrder = 1
  end
  object bOK: TBitBtn
    Left = 110
    Top = 132
    Width = 65
    Height = 25
    Anchors = [akRight, akBottom]
    Caption = 'OK'
    ModalResult = 1
    TabOrder = 2
  end
  object bCancel: TBitBtn
    Left = 182
    Top = 132
    Width = 65
    Height = 25
    Anchors = [akRight, akBottom]
    Caption = 'Cancel'
    ModalResult = 2
    TabOrder = 3
  end
  object pnl_NexusDB: TPanel
    Left = 4
    Top = 3
    Width = 243
    Height = 62
    Anchors = [akLeft, akTop, akRight]
    BevelOuter = bvLowered
    Color = clInfoBk
    TabOrder = 4
    object Label7: TLabel
      Left = 8
      Top = 8
      Width = 234
      Height = 13
      Caption = 'Possible UserID/Password Combinations:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label3: TLabel
      Left = 47
      Top = 27
      Width = 49
      Height = 13
      Caption = 'john/smith'
      OnClick = Label3Click
      OnMouseEnter = Label5MouseEnter
      OnMouseLeave = Label5MouseLeave
    end
    object Label4: TLabel
      Left = 47
      Top = 43
      Width = 43
      Height = 13
      Caption = 'lara/croft'
      OnClick = Label3Click
      OnMouseEnter = Label5MouseEnter
      OnMouseLeave = Label5MouseLeave
    end
    object Label5: TLabel
      Left = 139
      Top = 27
      Width = 36
      Height = 13
      Caption = 'joe/hills'
      OnClick = Label3Click
      OnMouseEnter = Label5MouseEnter
      OnMouseLeave = Label5MouseLeave
    end
    object Label6: TLabel
      Left = 139
      Top = 43
      Width = 48
      Height = 13
      Caption = 'carlo/lean'
      OnClick = Label3Click
      OnMouseEnter = Label5MouseEnter
      OnMouseLeave = Label5MouseLeave
    end
  end
end
