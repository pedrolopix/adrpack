object CSDestinationEditDlg: TCSDestinationEditDlg
  Left = 374
  Top = 111
  BorderStyle = bsDialog
  Caption = 'CodeSite Destination Editor'
  ClientHeight = 413
  ClientWidth = 497
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Verdana'
  Font.Style = []
  OldCreateOrder = True
  Position = poScreenCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object lblPreview: TLabel
    Left = 8
    Top = 285
    Width = 102
    Height = 13
    Caption = 'Destination String'
  end
  object Panel1: TPanel
    Left = 8
    Top = 300
    Width = 481
    Height = 73
    BevelOuter = bvLowered
    BorderWidth = 2
    Color = clInfoBk
    TabOrder = 4
    object edtPreview: TMemo
      Left = 3
      Top = 3
      Width = 475
      Height = 67
      TabStop = False
      Align = alClient
      BorderStyle = bsNone
      ParentColor = True
      ReadOnly = True
      TabOrder = 0
    end
  end
  object PgcDetails: TPageControl
    Left = 8
    Top = 8
    Width = 481
    Height = 269
    ActivePage = tabFile
    TabOrder = 0
    object tabViewer: TTabSheet
      Caption = 'Viewer'
      object CSLabel2: TLabel
        Left = 12
        Top = 12
        Width = 449
        Height = 29
        AutoSize = False
        Caption = 
          'Check the Viewer box below to instruct the Dispatcher to forward' +
          ' messages to the CodeSite Viewer.'
        WordWrap = True
      end
      object CSLabel1: TLabel
        Left = 12
        Top = 160
        Width = 441
        Height = 33
        AutoSize = False
        Caption = 
          'If the Destination String is empty, CodeSite messages will be se' +
          'nt to the destination specifed in the CSObjectManager (default =' +
          ' Viewer).'
        WordWrap = True
      end
      object chkViewer: TCheckBox
        Left = 12
        Top = 44
        Width = 61
        Height = 17
        Caption = '&Viewer'
        TabOrder = 0
        OnClick = chkViewerClick
      end
    end
    object tabFile: TTabSheet
      Caption = 'LogFile'
      object CSLabel3: TLabel
        Left = 12
        Top = 12
        Width = 449
        Height = 29
        AutoSize = False
        Caption = 
          'Check the File box below to instruct the Dispatcher to forward m' +
          'essages to a CodeSite Log File.'
        WordWrap = True
      end
      object lblFilePath: TLabel
        Left = 12
        Top = 72
        Width = 48
        Height = 13
        Caption = 'File &Path'
        Enabled = False
        FocusControl = edtFilePath
      end
      object lblMaxSize: TLabel
        Left = 12
        Top = 128
        Width = 51
        Height = 13
        Caption = 'Max &Size'
        Enabled = False
      end
      object lblMaxParts: TLabel
        Left = 12
        Top = 156
        Width = 56
        Height = 13
        Caption = '&Max Parts'
        Enabled = False
      end
      object lblMaxPartsNote: TLabel
        Left = 171
        Top = 156
        Width = 164
        Height = 13
        Caption = 'Set to 0 for "unlimited" parts'
        Enabled = False
      end
      object lblMaxSizeKb: TLabel
        Left = 172
        Top = 128
        Width = 15
        Height = 13
        Caption = 'Kb'
        Enabled = False
      end
      object lblLogByDateNote: TLabel
        Left = 31
        Top = 204
        Width = 331
        Height = 13
        Caption = 
          'Log file names will contain date in                         form' +
          'at'
        Enabled = False
      end
      object lblFileName: TLabel
        Left = 12
        Top = 100
        Width = 56
        Height = 13
        Caption = 'File &Name'
        Enabled = False
        FocusControl = edtFileName
      end
      object chkFile: TCheckBox
        Left = 12
        Top = 44
        Width = 49
        Height = 17
        Caption = '&File'
        TabOrder = 0
        OnClick = chkFileClick
      end
      object edtFilePath: TEdit
        Left = 80
        Top = 68
        Width = 381
        Height = 21
        Enabled = False
        TabOrder = 1
        OnChange = DetailsChanged
      end
      object chkLogByDate: TCheckBox
        Left = 12
        Top = 184
        Width = 97
        Height = 17
        Caption = 'Log By Date'
        Enabled = False
        TabOrder = 7
        OnClick = DetailsChanged
      end
      object edtMaxSize: TEdit
        Left = 80
        Top = 124
        Width = 69
        Height = 21
        Enabled = False
        TabOrder = 2
        Text = '0'
        OnChange = DetailsChanged
      end
      object edtMaxParts: TEdit
        Left = 80
        Top = 152
        Width = 69
        Height = 21
        Enabled = False
        TabOrder = 4
        Text = '0'
        OnChange = DetailsChanged
      end
      object spnMaxSize: TUpDown
        Left = 149
        Top = 124
        Width = 16
        Height = 21
        Associate = edtMaxSize
        Enabled = False
        Max = 32767
        TabOrder = 3
        Thousands = False
      end
      object spnMaxParts: TUpDown
        Left = 149
        Top = 152
        Width = 16
        Height = 21
        Associate = edtMaxParts
        Enabled = False
        Max = 10000
        TabOrder = 5
        Thousands = False
      end
      object edtLogByDateFormat: TEdit
        Left = 232
        Top = 200
        Width = 85
        Height = 21
        TabOrder = 8
        OnChange = DetailsChanged
      end
      object chkLogFileCompressed: TCheckBox
        Left = 364
        Top = 123
        Width = 97
        Height = 17
        Caption = 'Compressed'
        Enabled = False
        TabOrder = 6
        OnClick = DetailsChanged
      end
      object edtFileName: TEdit
        Left = 80
        Top = 96
        Width = 381
        Height = 21
        Enabled = False
        TabOrder = 9
        OnChange = DetailsChanged
      end
    end
    object tabTCP: TTabSheet
      Caption = 'TCP'
      object lblTCPHost: TLabel
        Left = 12
        Top = 72
        Width = 25
        Height = 13
        Caption = '&Host'
        Enabled = False
        FocusControl = edtTCPHost
      end
      object lblTCPRemoteDestDetails: TLabel
        Left = 12
        Top = 128
        Width = 150
        Height = 13
        Caption = '&Remote Destination String'
        Enabled = False
        FocusControl = edtTCPRemoteDestDetails
      end
      object lblTCPPort: TLabel
        Left = 12
        Top = 100
        Width = 23
        Height = 13
        Caption = '&Port'
        Enabled = False
      end
      object CSLabel4: TLabel
        Left = 12
        Top = 12
        Width = 449
        Height = 33
        AutoSize = False
        Caption = 
          'Check the TCP box below to instruct the Dispatcher to forward me' +
          'ssages to a remote computer using the TCP protocol.'
        WordWrap = True
      end
      object lblTCPDefPort: TLabel
        Left = 168
        Top = 100
        Width = 113
        Height = 13
        Caption = 'Default port is 3434'
        Enabled = False
      end
      object chkTCP: TCheckBox
        Left = 12
        Top = 44
        Width = 45
        Height = 17
        Caption = '&TCP'
        TabOrder = 0
        OnClick = chkTCPClick
      end
      object edtTCPHost: TEdit
        Left = 80
        Top = 68
        Width = 381
        Height = 21
        Enabled = False
        TabOrder = 1
        OnChange = DetailsChanged
      end
      object edtTCPRemoteDestDetails: TEdit
        Left = 12
        Top = 144
        Width = 449
        Height = 21
        Enabled = False
        TabOrder = 4
        OnChange = DetailsChanged
      end
      object edtTCPPort: TEdit
        Left = 80
        Top = 96
        Width = 57
        Height = 21
        Enabled = False
        TabOrder = 2
        Text = '3434'
        OnChange = DetailsChanged
      end
      object spnTCPPort: TUpDown
        Left = 137
        Top = 96
        Width = 16
        Height = 21
        Associate = edtTCPPort
        Enabled = False
        Max = 32767
        Position = 3434
        TabOrder = 3
        Thousands = False
      end
      object chkTCPCompressed: TCheckBox
        Left = 364
        Top = 98
        Width = 97
        Height = 17
        Caption = 'Compressed'
        Enabled = False
        TabOrder = 5
        OnClick = DetailsChanged
      end
    end
    object tabUDP: TTabSheet
      Caption = 'UDP'
      object lblUDPHost: TLabel
        Left = 12
        Top = 72
        Width = 25
        Height = 13
        Caption = '&Host'
        Enabled = False
        FocusControl = edtUDPHost
      end
      object lblUDPRemoteDestDetails: TLabel
        Left = 12
        Top = 128
        Width = 150
        Height = 13
        Caption = '&Remote Destination String'
        Enabled = False
        FocusControl = edtUDPRemoteDestDetails
      end
      object lblUDPPort: TLabel
        Left = 12
        Top = 100
        Width = 23
        Height = 13
        Caption = '&Port'
        Enabled = False
      end
      object CSLabel5: TLabel
        Left = 12
        Top = 12
        Width = 449
        Height = 33
        AutoSize = False
        Caption = 
          'Check the UDP box below to instruct the Dispatcher to forward me' +
          'ssages to a remote computer using the UDP protocol.'
        WordWrap = True
      end
      object lblUDPDefPort: TLabel
        Left = 168
        Top = 100
        Width = 113
        Height = 13
        Caption = 'Default port is 3435'
        Enabled = False
      end
      object chkUDP: TCheckBox
        Left = 12
        Top = 44
        Width = 45
        Height = 17
        Caption = '&UDP'
        TabOrder = 0
        OnClick = chkUDPClick
      end
      object edtUDPHost: TEdit
        Left = 80
        Top = 68
        Width = 381
        Height = 21
        Enabled = False
        TabOrder = 1
        OnChange = DetailsChanged
      end
      object edtUDPRemoteDestDetails: TEdit
        Left = 12
        Top = 144
        Width = 449
        Height = 21
        Enabled = False
        TabOrder = 4
        OnChange = DetailsChanged
      end
      object edtUDPPort: TEdit
        Left = 80
        Top = 96
        Width = 57
        Height = 21
        Enabled = False
        TabOrder = 2
        Text = '3435'
        OnChange = DetailsChanged
      end
      object spnUDPPort: TUpDown
        Left = 137
        Top = 96
        Width = 15
        Height = 21
        Associate = edtUDPPort
        Enabled = False
        Max = 32767
        Position = 3435
        TabOrder = 3
        Thousands = False
      end
      object chkUDPCompressed: TCheckBox
        Left = 364
        Top = 98
        Width = 97
        Height = 17
        Caption = 'Compressed'
        Enabled = False
        TabOrder = 5
        OnClick = DetailsChanged
      end
    end
    object tabHTTP: TTabSheet
      Caption = 'HTTP'
      object lblHttpAlias: TLabel
        Left = 12
        Top = 100
        Width = 27
        Height = 13
        Caption = '&Alias'
        Enabled = False
        FocusControl = edtHttpAlias
      end
      object lblHttpProxyServer: TLabel
        Left = 12
        Top = 148
        Width = 39
        Height = 13
        Caption = '&Server'
        Enabled = False
        FocusControl = edtHttpProxyServer
      end
      object lblHttpProxyPort: TLabel
        Left = 328
        Top = 148
        Width = 23
        Height = 13
        Caption = '&Port'
        Enabled = False
      end
      object lblHttpProxyPassword: TLabel
        Left = 328
        Top = 176
        Width = 54
        Height = 13
        Caption = 'Pass&word'
        Enabled = False
        FocusControl = edtHttpProxyPassword
      end
      object lblHttpProxyUsername: TLabel
        Left = 12
        Top = 176
        Width = 63
        Height = 13
        Caption = 'User &Name'
        Enabled = False
        FocusControl = edtHttpProxyUsername
      end
      object lblHttpURL: TLabel
        Left = 12
        Top = 72
        Width = 22
        Height = 13
        Caption = '&URL'
        Enabled = False
        FocusControl = edtHttpURL
      end
      object CSLabel6: TLabel
        Left = 12
        Top = 12
        Width = 449
        Height = 33
        AutoSize = False
        Caption = 
          'Check the HTTP box below to instruct the Dispatcher to forward m' +
          'essages to the CSCGI.exe or CSISAPI.dll receivers running on a w' +
          'eb server.'
        WordWrap = True
      end
      object lblHttpProxyInfo: TLabel
        Left = 12
        Top = 128
        Width = 104
        Height = 13
        Caption = 'Proxy Information'
        Enabled = False
      end
      object chkHTTP: TCheckBox
        Left = 12
        Top = 44
        Width = 53
        Height = 17
        Caption = '&HTTP'
        TabOrder = 0
        OnClick = chkHTTPClick
      end
      object edtHttpURL: TEdit
        Left = 80
        Top = 68
        Width = 381
        Height = 21
        Enabled = False
        TabOrder = 1
        OnChange = DetailsChanged
      end
      object edtHttpAlias: TEdit
        Left = 80
        Top = 96
        Width = 381
        Height = 21
        Enabled = False
        TabOrder = 2
        OnChange = DetailsChanged
      end
      object edtHttpProxyServer: TEdit
        Left = 80
        Top = 144
        Width = 225
        Height = 21
        Enabled = False
        TabOrder = 3
        OnChange = DetailsChanged
      end
      object edtHttpProxyUsername: TEdit
        Left = 80
        Top = 172
        Width = 225
        Height = 21
        Enabled = False
        TabOrder = 6
        OnChange = DetailsChanged
      end
      object edtHttpProxyPassword: TEdit
        Left = 388
        Top = 172
        Width = 73
        Height = 21
        Enabled = False
        TabOrder = 7
        OnChange = DetailsChanged
      end
      object edtHttpProxyPort: TEdit
        Left = 388
        Top = 144
        Width = 57
        Height = 21
        Enabled = False
        TabOrder = 4
        Text = '0'
        OnChange = DetailsChanged
      end
      object spnHttpProxyPort: TUpDown
        Left = 445
        Top = 144
        Width = 15
        Height = 21
        Associate = edtHttpProxyPort
        Enabled = False
        Max = 32767
        TabOrder = 5
        Thousands = False
      end
    end
    object tabAlias: TTabSheet
      Caption = 'Alias'
      object lblAliasName: TLabel
        Left = 12
        Top = 72
        Width = 33
        Height = 13
        Caption = '&Name'
        Enabled = False
        FocusControl = edtAliasName
      end
      object CSLabel7: TLabel
        Left = 12
        Top = 12
        Width = 449
        Height = 33
        AutoSize = False
        Caption = 
          'Check the Alias box below to instruct the Dispatcher to obtain t' +
          'he destination details from the specified alias in the CSDispatc' +
          'her.ini file.'
        WordWrap = True
      end
      object chkAlias: TCheckBox
        Left = 12
        Top = 44
        Width = 53
        Height = 17
        Caption = '&Alias'
        TabOrder = 0
        OnClick = chkAliasClick
      end
      object edtAliasName: TEdit
        Left = 80
        Top = 68
        Width = 381
        Height = 21
        Enabled = False
        TabOrder = 1
        OnChange = DetailsChanged
      end
    end
  end
  object btnClear: TButton
    Left = 8
    Top = 380
    Width = 75
    Height = 25
    Caption = 'Clear'
    TabOrder = 1
    OnClick = btnClearClick
  end
  object btnOK: TButton
    Left = 332
    Top = 380
    Width = 75
    Height = 25
    Caption = 'OK'
    Default = True
    ModalResult = 1
    TabOrder = 2
  end
  object btnCancel: TButton
    Left = 415
    Top = 380
    Width = 75
    Height = 25
    Cancel = True
    Caption = 'Cancel'
    ModalResult = 2
    TabOrder = 3
  end
  object btnCopy: TButton
    Left = 92
    Top = 380
    Width = 75
    Height = 25
    Caption = 'Copy'
    TabOrder = 5
    OnClick = btnCopyClick
  end
end
