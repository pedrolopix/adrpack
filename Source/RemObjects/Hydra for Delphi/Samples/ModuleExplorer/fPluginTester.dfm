object PluginTester: TPluginTester
  Left = 40
  Top = 19
  AutoScroll = False
  Caption = 'Plugin Tester'
  ClientHeight = 463
  ClientWidth = 594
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
  object pInfo: TPanel
    Left = 0
    Top = 0
    Width = 594
    Height = 125
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 0
    DesignSize = (
      594
      125)
    object GroupBox1: TGroupBox
      Left = 4
      Top = 2
      Width = 586
      Height = 120
      Anchors = [akLeft, akTop, akRight]
      Caption = 'Plugin Information'
      TabOrder = 0
      DesignSize = (
        586
        120)
      object Label2: TLabel
        Left = 33
        Top = 26
        Width = 31
        Height = 13
        Caption = 'Name:'
      end
      object Label3: TLabel
        Left = 321
        Top = 50
        Width = 38
        Height = 13
        Anchors = [akTop, akRight]
        Caption = 'Version:'
      end
      object Label4: TLabel
        Left = 13
        Top = 51
        Width = 51
        Height = 13
        Caption = 'User Data:'
      end
      object Label5: TLabel
        Left = 413
        Top = 50
        Width = 89
        Height = 13
        Anchors = [akTop, akRight]
        Caption = 'Required Privilege:'
      end
      object Label6: TLabel
        Left = 8
        Top = 72
        Width = 56
        Height = 13
        Caption = 'Description:'
      end
      object modName: TEdit
        Left = 67
        Top = 22
        Width = 511
        Height = 21
        Anchors = [akLeft, akTop, akRight]
        ReadOnly = True
        TabOrder = 0
      end
      object modVersion: TEdit
        Left = 361
        Top = 46
        Width = 46
        Height = 21
        Anchors = [akTop, akRight]
        ReadOnly = True
        TabOrder = 1
      end
      object modUserData: TEdit
        Left = 67
        Top = 47
        Width = 248
        Height = 21
        Anchors = [akLeft, akTop, akRight]
        ReadOnly = True
        TabOrder = 2
      end
      object modPrivilege: TEdit
        Left = 505
        Top = 46
        Width = 73
        Height = 21
        Anchors = [akTop, akRight]
        ReadOnly = True
        TabOrder = 3
      end
      object modDescription: TMemo
        Left = 67
        Top = 72
        Width = 511
        Height = 41
        Anchors = [akLeft, akTop, akRight]
        ReadOnly = True
        ScrollBars = ssVertical
        TabOrder = 4
      end
    end
  end
  object pMain: TPanel
    Left = 0
    Top = 125
    Width = 594
    Height = 338
    Align = alClient
    BevelOuter = bvLowered
    TabOrder = 1
  end
end
