object frmPluginWizard: TfrmPluginWizard
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'NexusDB Plugin Wizard'
  ClientHeight = 346
  ClientWidth = 392
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Segoe UI'
  Font.Style = []
  OldCreateOrder = False
  Position = poOwnerFormCenter
  PixelsPerInch = 96
  TextHeight = 13
  object bnOk: TBitBtn
    Left = 230
    Top = 315
    Width = 75
    Height = 25
    Kind = bkOK
    NumGlyphs = 2
    TabOrder = 11
  end
  object BitBtn2: TBitBtn
    Left = 311
    Top = 315
    Width = 75
    Height = 25
    Kind = bkCancel
    NumGlyphs = 2
    TabOrder = 12
  end
  object edPath: TLabeledEdit
    Left = 136
    Top = 6
    Width = 246
    Height = 21
    EditLabel.Width = 23
    EditLabel.Height = 13
    EditLabel.Caption = 'Path'
    LabelPosition = lpLeft
    TabOrder = 0
    Text = 'P:\Temp\'
    OnChange = edChange
  end
  object edTypePrefix: TLabeledEdit
    Left = 136
    Top = 33
    Width = 246
    Height = 21
    EditLabel.Width = 54
    EditLabel.Height = 13
    EditLabel.Caption = 'Type Prefix'
    LabelPosition = lpLeft
    TabOrder = 1
    Text = 'nx'
    OnChange = edChange
  end
  object edBaseName: TLabeledEdit
    Left = 136
    Top = 87
    Width = 246
    Height = 21
    EditLabel.Width = 85
    EditLabel.Height = 13
    EditLabel.Caption = 'Name (FileName)'
    LabelPosition = lpLeft
    TabOrder = 3
    Text = 'MathPlugin'
    OnChange = edChange
  end
  object edShortBaseName: TLabeledEdit
    Left = 136
    Top = 114
    Width = 246
    Height = 21
    EditLabel.Width = 60
    EditLabel.Height = 13
    EditLabel.Caption = 'Name Prefix'
    LabelPosition = lpLeft
    TabOrder = 4
    Text = 'mp'
    OnChange = edChange
  end
  object chkDependencies: TCheckBox
    Left = 136
    Top = 222
    Width = 246
    Height = 17
    Caption = 'Include Dependencies'
    Checked = True
    State = cbChecked
    TabOrder = 8
  end
  object edName: TLabeledEdit
    Left = 136
    Top = 60
    Width = 246
    Height = 21
    EditLabel.Width = 97
    EditLabel.Height = 13
    EditLabel.Caption = 'Name (Description)'
    LabelPosition = lpLeft
    TabOrder = 2
    Text = 'Math Plugin'
    OnChange = edChange
  end
  object edVersion: TLabeledEdit
    Left = 136
    Top = 141
    Width = 246
    Height = 21
    EditLabel.Width = 107
    EditLabel.Height = 13
    EditLabel.Caption = 'Version (Description)'
    LabelPosition = lpLeft
    TabOrder = 5
    Text = '1.00'
    OnChange = edChange
  end
  object edCopyright: TLabeledEdit
    Left = 136
    Top = 195
    Width = 246
    Height = 21
    EditLabel.Width = 51
    EditLabel.Height = 13
    EditLabel.Caption = 'Copyright'
    LabelPosition = lpLeft
    TabOrder = 7
    Text = 'NexusDB Pty. Ltd. 2006-2199'
    OnChange = edChange
  end
  object edVersionName: TLabeledEdit
    Left = 136
    Top = 168
    Width = 246
    Height = 21
    EditLabel.Width = 95
    EditLabel.Height = 13
    EditLabel.Caption = 'Version (FileName)'
    LabelPosition = lpLeft
    TabOrder = 6
    Text = '100'
    OnChange = edChange
  end
  object chkExample: TCheckBox
    Left = 136
    Top = 245
    Width = 246
    Height = 17
    Caption = 'Include Example Code'
    Checked = True
    State = cbChecked
    TabOrder = 9
  end
  object chkTestApplications: TCheckBox
    Left = 136
    Top = 292
    Width = 246
    Height = 17
    Caption = 'Include Test Applications'
    TabOrder = 10
    Visible = False
    OnClick = edChange
  end
  object chkSharedPackage: TCheckBox
    Left = 136
    Top = 268
    Width = 246
    Height = 17
    Caption = 'Create only one shared package'
    TabOrder = 13
  end
end
