inherited HYNewProjectWizardForm: THYNewProjectWizardForm
  Left = 394
  Top = 265
  Caption = 'HYNewProjectWizardForm'
  ClientHeight = 312
  OldCreateOrder = True
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  inherited pc_Pages: TPageControl
    Height = 233
    ActivePage = ts_Destination
    inherited ts_Welcome: TTabSheet
    end
    object ts_Destination: TTabSheet [1]
      Caption = 'Dest'
      ImageIndex = 2
      DesignSize = (
        444
        202)
      object Label7: TLabel
        Left = 8
        Top = 8
        Width = 254
        Height = 13
        Caption = 'Select a Destination Folder and Project Name'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label8: TLabel
        Left = 24
        Top = 32
        Width = 333
        Height = 13
        Caption = 
          'Select the folder where you would like the new project to be cre' +
          'ated:'
      end
      object Label9: TLabel
        Left = 24
        Top = 88
        Width = 173
        Height = 13
        Caption = 'Select the name of the new project:'
      end
      object lbl_ProjectExtension: TLabel
        Left = 229
        Top = 107
        Width = 20
        Height = 13
        Caption = '.dpr'
      end
      object Label10: TLabel
        Left = 24
        Top = 144
        Width = 169
        Height = 13
        Caption = 'Select the type of the new project:'
        Visible = False
      end
      object btn_Browse: TBitBtn
        Left = 352
        Top = 46
        Width = 75
        Height = 25
        Caption = 'Browse'
        Glyph.Data = {
          36030000424D3603000000000000360000002800000010000000100000000100
          18000000000000030000120B0000120B00000000000000000000FF00FF0274AC
          0274AC0274AC0274AC0274AC0274AC0274AC0274AC0274AC0274AC0274AC0274
          AC0274ACFF00FFFF00FF0274AC138AC457B7E06BCBF84BBFF74ABFF74ABFF74A
          BFF74ABFF64ABFF74ABFF64BC0F72398CC0274ACFF00FFFF00FF0274AC33AAE0
          2392C489D9FA54C7F854C7F753C7F854C7F754C7F854C7F854C7F853C7F7279D
          CE6ACBE50274ACFF00FF0274AC57CAF80274AC99E3FB5ED1FA5ED1FA5ED1FA5E
          D1FA5ED1FA5FD1FA5ED1F85ED1F82CA1CE99EDF70274ACFF00FF0274AC5ED3FA
          0B81B782D5EF79E0FA6ADCFA69DCFB69DCFB6ADCFB69DCFB69DCFA6ADDFB2FA6
          CF9FF0F70274ACFF00FF0274AC68DAFB2BA4D14AB2D797EBFC74E5FB74E5FB74
          E5FC74E5FC74E5FB74E5FC046B0B33A9CFA3F4F752BBD70274AC0274AC70E3FB
          5CD1EF1184B6FCFFFFB8F4FEBAF4FEBAF4FEBAF4FEB8F4FE046B0B25AA42046B
          0BD4F7FACAF3F70274AC0274AC7AEBFE7AEBFC0A7FB50274AC0274AC0274AC02
          74AC0274AC046B0B38CE6547E77F29B44A046B0B0274AC0274AC0274AC83F2FE
          82F3FE82F3FE83F2FC83F3FE82F3FE83F2FE046B0B2DC0513FDC6E3ED86E46E5
          7B28B04A046B0BFF00FF0274ACFEFEFE89FAFF89FAFE89FAFE8AF8FE8AFAFE04
          6B0B046B0B046B0B046B0B3CD86A2EBF53046B0B046B0B046B0BFF00FF0274AC
          FEFEFE8FFEFF8FFEFF8FFEFF0273A32BA4D12BA4D12BA4D1046B0B35D35E20A7
          3A046B0BFF00FFFF00FFFF00FFFF00FF0274AC0274AC0274AC0274ACFF00FFFF
          00FFFF00FFFF00FF046B0B28C24A046B0BFF00FFFF00FFFF00FFFF00FFFF00FF
          FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF046B0B17A42B19A730046B
          0BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
          00FFFF00FF046B0B11A122046B0BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
          FF00FFFF00FFFF00FFFF00FFFF00FF046B0B046B0B046B0B046B0BFF00FFFF00
          FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF046B0B046B0B04
          6B0B046B0BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
        TabOrder = 1
        OnClick = btn_BrowseClick
      end
      object ed_ProjectName: TEdit
        Left = 24
        Top = 104
        Width = 201
        Height = 21
        TabOrder = 2
        Text = 'NewPluginLibrary'
        OnChange = OnDestinationChanged
      end
      object ed_ProjectFolder: TComboBox
        Left = 24
        Top = 48
        Width = 321
        Height = 21
        Anchors = [akLeft, akTop, akRight]
        TabOrder = 0
        OnChange = OnDestinationChanged
      end
      object ch_VCLProject: TRadioButton
        Left = 24
        Top = 163
        Width = 52
        Height = 17
        Caption = 'VCL'
        Checked = True
        TabOrder = 3
        TabStop = True
        Visible = False
      end
      object ch_FMXProject: TRadioButton
        Left = 82
        Top = 163
        Width = 52
        Height = 17
        Caption = 'FMX'
        TabOrder = 4
        Visible = False
      end
    end
    inherited ts_Finish: TTabSheet
      inherited Label6: TLabel
        Width = 370
        Caption = 
          'The Wizard is now ready to create your project with the options ' +
          'listed below:'
      end
    end
  end
  inherited Panel2: TPanel
    Top = 277
  end
end
