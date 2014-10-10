object Form1: TForm1
  Left = 396
  Top = 169
  BorderStyle = bsDialog
  Caption = 'DebugServer Test Application'
  ClientHeight = 510
  ClientWidth = 375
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
  object GroupBox1: TGroupBox
    Left = 4
    Top = 68
    Width = 180
    Height = 165
    Caption = ' Simple Strings '
    TabOrder = 1
    object Label1: TLabel
      Left = 10
      Top = 76
      Width = 149
      Height = 78
      Caption = 
        'Send a simple one-line string to the DebugServer using the Write' +
        '() methods. Actualy, these methods can be passed strings, intege' +
        'rs, Exceptions, Objects and so on.'
      WordWrap = True
    end
    object ed_String: TEdit
      Left = 10
      Top = 18
      Width = 160
      Height = 21
      TabOrder = 0
      Text = 'Sample String'
    end
    object btn_SendString: TButton
      Left = 10
      Top = 45
      Width = 160
      Height = 25
      Caption = '&Send String'
      TabOrder = 1
      OnClick = btn_SendStringClick
    end
  end
  object GroupBox2: TGroupBox
    Left = 192
    Top = 68
    Width = 180
    Height = 289
    Caption = ' Complex Data '
    TabOrder = 2
    object Label2: TLabel
      Left = 10
      Top = 176
      Width = 157
      Height = 104
      Caption = 
        'Send a Stringlist or a block of Data to the DebugServer. Binary ' +
        'Data can be put out as Hex dump using the WriteHexDump functions' +
        '. Again, you can pass String Lists (TStrings), Pointers or singl' +
        'e strings to be dumped as hex.'
      WordWrap = True
    end
    object ed_Memo: TMemo
      Left = 10
      Top = 18
      Width = 160
      Height = 89
      Lines.Strings = (
        'Sample Text of'
        'multiple lines. This'
        'can be send to the'
        'DebugServer as Stringlist or'
        'as Hexdump.')
      TabOrder = 0
    end
    object btn_SendStringList: TButton
      Left = 10
      Top = 114
      Width = 160
      Height = 25
      Caption = 'S&end StringList'
      TabOrder = 1
      OnClick = btn_SendStringsClick
    end
    object btn_SendHexDump: TButton
      Left = 10
      Top = 144
      Width = 160
      Height = 25
      Caption = 'Se&nd HexDump'
      TabOrder = 2
      OnClick = btn_SendHexDumpClick
    end
  end
  object GroupBox3: TGroupBox
    Left = 4
    Top = 248
    Width = 180
    Height = 109
    Caption = ' Exceptions '
    TabOrder = 3
    object Label3: TLabel
      Left = 10
      Top = 47
      Width = 149
      Height = 52
      Caption = 
        'Send an Expetion object to the DebugServer in an "except" statem' +
        'ent, to log the class and message of the Exception'
      WordWrap = True
    end
    object btn_Exception: TButton
      Left = 10
      Top = 18
      Width = 160
      Height = 25
      Caption = '&raise && send Exception'
      TabOrder = 0
      OnClick = btn_ExceptionClick
    end
  end
  object GroupBox4: TGroupBox
    Left = 4
    Top = 364
    Width = 368
    Height = 141
    Caption = 'Named Values'
    TabOrder = 4
    object Label4: TLabel
      Left = 8
      Top = 19
      Width = 39
      Height = 13
      Caption = 'Value &1:'
      FocusControl = ed_Value1
    end
    object Label5: TLabel
      Left = 8
      Top = 43
      Width = 39
      Height = 13
      Caption = 'Value &2:'
      FocusControl = ed_Value2
    end
    object Label7: TLabel
      Left = 8
      Top = 67
      Width = 39
      Height = 13
      Caption = 'Value &3:'
      FocusControl = ed_Value3
    end
    object ed_Value2: TEdit
      Left = 52
      Top = 40
      Width = 309
      Height = 21
      TabOrder = 1
      OnChange = ed_Value2Change
    end
    object ed_Value1: TEdit
      Left = 52
      Top = 16
      Width = 309
      Height = 21
      TabOrder = 0
      OnChange = ed_Value1Change
    end
    object ed_Value3: TMemo
      Left = 52
      Top = 64
      Width = 309
      Height = 55
      TabOrder = 2
      OnChange = ed_Value3Change
    end
    object cb_SHowAsHexDump: TCheckBox
      Left = 52
      Top = 120
      Width = 125
      Height = 17
      Caption = 'Show as HexDump'
      TabOrder = 3
      OnClick = cb_SHowAsHexDumpClick
    end
  end
  object GroupBox5: TGroupBox
    Left = 4
    Top = 4
    Width = 368
    Height = 61
    Caption = 'Categories'
    TabOrder = 0
    object Label6: TLabel
      Left = 10
      Top = 42
      Width = 239
      Height = 13
      Caption = 'Enter a categories to which the messages belong.'
    end
    object ed_Categories: TEdit
      Left = 10
      Top = 18
      Width = 229
      Height = 21
      TabOrder = 0
      Text = 'severe'
    end
    object BitBtn1: TBitBtn
      Left = 248
      Top = 16
      Width = 109
      Height = 25
      Caption = 'Send &Picture'
      ModalResult = 5
      TabOrder = 1
      OnClick = BitBtn1Click
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        18000000000000030000120B0000120B00000000000000000000FF00FFFF00FF
        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
        FFFF00FFFF00FFFF00FFFF00FF811E00811E00811E00811E00811E00811E0081
        1E00811E00811E00811E00811E00811E00811E00811E00FF00FFFF00FF811E00
        FFB15EFFAC53FFA946FFA33AFF9E30FF9924FF931BFF8F12FF8A0CFF8605FF83
        01FF8100811E00FF00FFFF00FF811E00FFB66CFFB163FFAD56FFA749FFA33FFF
        9E33FF9927FF931DFF8F15FF8B0CFF8806FF8302811E00FF00FFFF00FF811E00
        FFBB76FFB76EFFB465FFAF58FFAA4DFFA542FF9F35FF9A2AFF961FFF9016FF8C
        0DFF8807811E00FF00FFFF00FF811E00FFBB7AFFBB79FFB870FFB467FFAF5DFF
        AB51FFA644FFA138FF9D2DFF9722FF9218FF8E10811E00FF00FFFF00FF811E00
        FFBB7AFFBB7AFFBB79FFB873FFB56AFFB15EFFAD53FFA947FFA13BFF9D30FF97
        25FF921B811E00FF00FFFF00FF811E006BBCB788BCAAAFBB99DDBB87FABA77FF
        B66CFFB260FFAD56FFA94BFFA43FFF9E32FF9926811E00FF00FFFF00FF811E00
        00BDFF00BDFF00BDFF06BDF71FBDE238BCCF5DBAB683B69C82B4958FB186DEA6
        51FF9F36811E00FF00FFFF00FF811E0000BDFF00BDFF00BDFF00BDFF00BDFF00
        BDFF00BDFF00BDFF00BDFF00BDFF21B8D366B198811E00FF00FFFF00FF811E00
        11A56A1BB4A11FBABC12A56A05901F0E9F5421BCC624C0D821BCC518AF8E0EA0
        5510A465811E00FF00FFFF00FF811E002E732E486D48536A532F732F0E7B0E25
        7525586A585F685F65745D3F6E3F2675262D732D811E00FF00FFFF00FF811E00
        867E7376736D6D6C69676767676767676767958A79D4BA91F0CE9CD1B791998E
        7B847E73811E00FF00FFFF00FF811E00DDC095D0B690BBA6888880747B766F9C
        8F7BE7C799FFD9A1FFD9A1FFD9A1EDCB9ADDC095811E00FF00FFFF00FF811E00
        811E00811E00811E00811E00811E00811E00811E00811E00811E00811E00811E
        00811E00811E00FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
    end
  end
end
