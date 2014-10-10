object ClientForm: TClientForm
  Left = 372
  Top = 277
  Caption = 'RemObjects Client'
  ClientHeight = 262
  ClientWidth = 575
  Color = clBtnFace
  ParentFont = True
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  DesignSize = (
    575
    262)
  PixelsPerInch = 96
  TextHeight = 13
  object BtGetTime: TButton
    Left = 421
    Top = 40
    Width = 146
    Height = 25
    Anchors = [akTop, akRight]
    Caption = 'BtGetTime'
    TabOrder = 0
    OnClick = BtGetTimeClick
  end
  object MemoResult: TMemo
    Left = 4
    Top = 8
    Width = 411
    Height = 246
    Anchors = [akLeft, akTop, akRight, akBottom]
    Lines.Strings = (
      'MemoResult')
    TabOrder = 1
  end
  object BtSetVariable: TButton
    Left = 422
    Top = 71
    Width = 146
    Height = 25
    Anchors = [akTop, akRight]
    Caption = 'BtSetVariable'
    TabOrder = 2
    OnClick = BtSetVariableClick
  end
  object BtSendMessages: TButton
    Left = 422
    Top = 106
    Width = 146
    Height = 25
    Anchors = [akTop, akRight]
    Caption = 'BtSendMessages'
    TabOrder = 3
    OnClick = BtSendMessagesClick
  end
  object BtCancel: TButton
    Left = 422
    Top = 137
    Width = 146
    Height = 25
    Anchors = [akTop, akRight]
    Caption = 'BtCancel'
    TabOrder = 4
    OnClick = BtCancelClick
  end
  object RBIndy: TRadioButton
    Left = 422
    Top = 17
    Width = 62
    Height = 17
    Anchors = [akTop, akRight]
    Caption = 'RBIndy'
    TabOrder = 5
    OnClick = RBIndyClick
  end
  object RBSynapse: TRadioButton
    Left = 479
    Top = 17
    Width = 89
    Height = 17
    Anchors = [akTop, akRight]
    Caption = 'RBSynapse'
    Checked = True
    TabOrder = 6
    TabStop = True
    OnClick = RBSynapseClick
  end
  object ROMessage: TROBinMessage
    Envelopes = <>
    Left = 56
    Top = 60
  end
  object ROIndySuperTCPChannel: TROSuperTCPChannel
    OnFailure = ROIndySuperTCPChannelException
    OnException = ROIndySuperTCPChannelException
    Host = 'localhost'
    RequestTimeout = 1000
    OnConnected = ROIndySuperTCPChannelConnected
    SynchronizeEvents = True
    ConnectionWaitTimeout = 100
    ServerLocators = <>
    DispatchOptions = []
    OnLoginNeeded = ROIndySuperTCPChannelLoginNeeded
    Left = 52
    Top = 8
  end
  object ROEventReceiver: TROEventReceiver
    Interval = 250
    Message = ROMessage
    Channel = ROIndySuperTCPChannel
    ServiceName = 'Test'
    Left = 200
    Top = 60
  end
  object ROSynapseSuperTCPChannel: TROSynapseSuperTCPChannel
    Host = 'localhost'
    ServerLocators = <>
    DispatchOptions = []
    Left = 200
    Top = 8
  end
end
