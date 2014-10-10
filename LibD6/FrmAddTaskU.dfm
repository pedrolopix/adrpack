object FrmAddTask: TFrmAddTask
  Left = 300
  Top = 239
  BorderStyle = bsDialog
  Caption = 'Add task'
  ClientHeight = 153
  ClientWidth = 406
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 120
  TextHeight = 16
  object lblTaskName: TLabel
    Left = 15
    Top = 15
    Width = 71
    Height = 16
    Caption = 'Task Name'
  end
  object lblApplication: TLabel
    Left = 15
    Top = 54
    Width = 67
    Height = 16
    Caption = 'Application'
  end
  object edtTaskName: TEdit
    Left = 98
    Top = 10
    Width = 292
    Height = 24
    TabOrder = 0
    OnChange = OnTextChanged
  end
  object edtApplication: TEdit
    Left = 98
    Top = 54
    Width = 213
    Height = 24
    TabOrder = 1
    OnChange = OnTextChanged
  end
  object btnBrowse: TButton
    Left = 313
    Top = 52
    Width = 77
    Height = 30
    Caption = 'Browse ...'
    TabOrder = 2
    OnClick = btnBrowseClick
  end
  object btnOk: TButton
    Left = 187
    Top = 108
    Width = 92
    Height = 31
    Caption = 'Ok'
    Default = True
    Enabled = False
    ModalResult = 1
    TabOrder = 3
  end
  object btnCancel: TButton
    Left = 295
    Top = 108
    Width = 93
    Height = 31
    Caption = 'Cancel'
    ModalResult = 2
    TabOrder = 4
  end
  object dlgOpen: TOpenDialog
    Filter = 'Executable (*.exe)|*.exe|Any file (*.*)|*.*'
    Options = [ofHideReadOnly, ofPathMustExist, ofFileMustExist, ofEnableSizing]
    Left = 40
    Top = 80
  end
end
