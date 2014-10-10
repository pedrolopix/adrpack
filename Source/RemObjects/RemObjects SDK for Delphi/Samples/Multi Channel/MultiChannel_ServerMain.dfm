object MultiChannel_ServerMainForm: TMultiChannel_ServerMainForm
  Left = 331
  Top = 214
  Caption = 'MultiChannel_ServerMainForm'
  ClientHeight = 295
  ClientWidth = 386
  Color = clBtnFace
  ParentFont = True
  OldCreateOrder = False
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 13
  object ROPoweredByRemObjectsButton1: TROPoweredByRemObjectsButton
    Left = 96
    Top = 3
    Width = 212
    Height = 48
    Cursor = crHandPoint
  end
  object Memo: TMemo
    Left = 0
    Top = 128
    Width = 386
    Height = 166
    Align = alCustom
    Anchors = [akLeft, akTop, akRight, akBottom]
    ScrollBars = ssVertical
    TabOrder = 9
  end
  object cbIndyHTTPServer: TCheckBox
    Left = 7
    Top = 57
    Width = 120
    Height = 17
    Caption = 'IndyHTTPServer'
    TabOrder = 0
    OnClick = cbIndyHTTPServerClick
  end
  object cbBPDXHttpServer: TCheckBox
    Left = 7
    Top = 74
    Width = 120
    Height = 17
    Caption = 'BPDXHttpServer'
    TabOrder = 1
    OnClick = cbBPDXHttpServerClick
  end
  object cbSuperTcpServer: TCheckBox
    Left = 7
    Top = 91
    Width = 120
    Height = 17
    Caption = 'SuperTcpServer'
    TabOrder = 2
    OnClick = cbSuperTcpServerClick
  end
  object cbIndyTcpServer: TCheckBox
    Left = 129
    Top = 57
    Width = 120
    Height = 17
    Caption = 'IndyTcpServer'
    TabOrder = 3
    OnClick = cbIndyTcpServerClick
  end
  object cbBPDXTcpServer: TCheckBox
    Left = 129
    Top = 74
    Width = 120
    Height = 17
    Caption = 'BPDXTcpServer'
    TabOrder = 4
    OnClick = cbBPDXTcpServerClick
  end
  object cbIndyUdpServer: TCheckBox
    Left = 129
    Top = 91
    Width = 120
    Height = 17
    Caption = 'IndyUdpServer'
    TabOrder = 5
    OnClick = cbIndyUdpServerClick
  end
  object cbNamedPipeServer: TCheckBox
    Left = 250
    Top = 57
    Width = 120
    Height = 17
    Caption = 'NamedPipeServer'
    TabOrder = 6
    OnClick = cbNamedPipeServerClick
  end
  object cbWinMessageServer: TCheckBox
    Left = 250
    Top = 74
    Width = 120
    Height = 17
    Caption = 'WinMessageServer'
    TabOrder = 7
    OnClick = cbWinMessageServerClick
  end
  object ErrorMemo: TMemo
    Left = 0
    Top = 111
    Width = 386
    Height = 201
    Alignment = taCenter
    Anchors = [akLeft, akTop, akRight, akBottom]
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -25
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    Lines.Strings = (
      ''
      ''
      'Please activate '
      'at least one server!')
    ParentFont = False
    TabOrder = 10
  end
  object cbSuperHttpServer: TCheckBox
    Left = 250
    Top = 91
    Width = 120
    Height = 17
    Caption = 'SuperHttpServer'
    TabOrder = 8
    OnClick = cbSuperHttpServerClick
  end
  object ROBinMessage: TROBinMessage
    OnInitializeMessage = ROBinMessageInitializeMessage
    Envelopes = <>
    Left = 330
    Top = 243
  end
  object WinMessageServer: TROWinMessageServer
    Dispatchers = <
      item
        Name = 'ROBinMessage'
        Message = ROBinMessage
        Enabled = True
      end>
    OnWriteToStream = stub
    OnReadFromStream = stub
    ServerID = '{30221B5E-6C56-4A91-A4E4-455BB3DA22B9}'
    Left = 266
    Top = 192
  end
  object NamedPipeServer: TRONamedPipeServer
    Dispatchers = <
      item
        Name = 'ROBinMessage'
        Message = ROBinMessage
        Enabled = True
      end>
    ServerID = 'MultiChannel_ServerMainForm_NamedPipeServer'
    Left = 265
    Top = 148
  end
  object IndyHTTPServer: TROIndyHTTPServer
    Dispatchers = <
      item
        Name = 'ROBinMessage'
        Message = ROBinMessage
        Enabled = True
        PathInfo = 'Bin'
      end>
    Port = 8099
    Left = 15
    Top = 139
  end
  object IndyTCPServer: TROIndyTCPServer
    Dispatchers = <
      item
        Name = 'ROBinMessage'
        Message = ROBinMessage
        Enabled = True
      end>
    Port = 8090
    Left = 144
    Top = 144
  end
  object SuperTcpServer: TROSuperTCPServer
    Dispatchers = <
      item
        Name = 'ROBinMessage'
        Message = ROBinMessage
        Enabled = True
      end>
    DefaultResponse = 'ROSC:Invalid connection string'
    Left = 30
    Top = 189
  end
  object IndyUDPServer: TROIndyUDPServer
    Dispatchers = <
      item
        Name = 'ROBinMessage'
        Message = ROBinMessage
        Enabled = True
      end>
    IndyUDPServer.Bindings = <>
    IndyUDPServer.DefaultPort = 8090
    Port = 8090
    Left = 154
    Top = 194
  end
  object BPDXTCPServer: TROBPDXTCPServer
    Dispatchers = <
      item
        Name = 'ROBinMessage'
        Message = ROBinMessage
        Enabled = True
      end>
    BPDXServer.ReleaseDate = '2002-09-01'
    BPDXServer.ListenerThreadPriority = tpIdle
    BPDXServer.SpawnedThreadPriority = tpIdle
    BPDXServer.Suspend = False
    BPDXServer.UseSSL = False
    BPDXServer.UseThreadPool = False
    BPDXServer.ServerPort = 8089
    BPDXServer.ProtocolToBind = wpTCPOnly
    BPDXServer.SocketOutputBufferSize = bsfNormal
    BPDXServer.ServerType = stThreadBlocking
    BPDXServer.ThreadCacheSize = 10
    Port = 8089
    Left = 171
    Top = 145
  end
  object BPDXHTTPServer: TROBPDXHTTPServer
    Dispatchers = <
      item
        Name = 'ROBinMessage'
        Message = ROBinMessage
        Enabled = True
        PathInfo = 'Bin'
      end>
    BPDXServer.ReleaseDate = '2002-09-01'
    BPDXServer.ListenerThreadPriority = tpIdle
    BPDXServer.SpawnedThreadPriority = tpIdle
    BPDXServer.Suspend = False
    BPDXServer.UseSSL = False
    BPDXServer.UseThreadPool = False
    BPDXServer.ServerPort = 8098
    BPDXServer.ProtocolToBind = wpTCPOnly
    BPDXServer.SocketOutputBufferSize = bsfNormal
    BPDXServer.ServerType = stThreadBlocking
    BPDXServer.ThreadCacheSize = 10
    BPDXServer.Timeout = 50000
    BPDXServer.SupportKeepAlive = False
    Port = 8098
    SupportKeepAlive = False
    Left = 42
    Top = 139
  end
  object SuperHttpServer: TROIpSuperHTTPServer
    Dispatchers = <
      item
        Name = 'ROBinMessage'
        Message = ROBinMessage
        Enabled = True
        PathInfo = 'Bin'
      end>
    Port = 8094
    ServerName = 'RemObjects SDK Super IpHttp Server for Delphi'
    Left = 328
    Top = 152
  end
end
