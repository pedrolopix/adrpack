object BabelFishMainForm: TBabelFishMainForm
  Left = 534
  Top = 265
  AutoScroll = False
  Caption = 'RemObjects SDK BabelFish Client'
  ClientHeight = 385
  ClientWidth = 494
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object RoPoweredByRemObjectsButton: TROPoweredByRemObjectsButton
    Left = 136
    Top = 332
    Width = 212
    Height = 48
    Cursor = crHandPoint
    Anchors = [akLeft, akBottom]
    ApplicationType = atClient
  end
  object Label1: TLabel
    Left = 7
    Top = 7
    Width = 97
    Height = 13
    Caption = 'BabelFish sample'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label3: TLabel
    Left = 9
    Top = 131
    Width = 26
    Height = 13
    Caption = 'Text:'
  end
  object ed_English: TEdit
    Left = 41
    Top = 127
    Width = 359
    Height = 21
    Anchors = [akLeft, akTop, akRight]
    TabOrder = 0
    Text = 'RemObjects is the cool remoting framework for Delphi!'
  end
  object TranslateButton: TButton
    Left = 409
    Top = 125
    Width = 75
    Height = 25
    Anchors = [akTop, akRight]
    Caption = 'Translate'
    TabOrder = 1
    OnClick = TranslateButtonClick
  end
  object Memo: TMemo
    Left = -1
    Top = 156
    Width = 495
    Height = 166
    Anchors = [akLeft, akTop, akRight, akBottom]
    TabOrder = 2
  end
  object rbBabelTransMode: TRadioGroup
    Left = 7
    Top = 27
    Width = 478
    Height = 92
    Anchors = [akLeft, akTop, akRight]
    Caption = 'Translates text via the BabelFish WebService'
    Columns = 2
    TabOrder = 3
  end
  object ROSOAPMessage: TROSOAPMessage
    SerializationOptions = [xsoWriteMultiRefArray, xsoWriteMultiRefObject]
    Left = 14
    Top = 337
  end
  object ROWinInetHTTPChannel: TROWinInetHTTPChannel
    ServerLocators = <>
    DispatchOptions = []
    UserAgent = 'RemObjects SDK'
    Left = 42
    Top = 337
  end
end
