object WizRegisterForm: TWizRegisterForm
  Left = 0
  Top = 0
  ActiveControl = edname
  Caption = 'Application Name'
  ClientHeight = 323
  ClientWidth = 542
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  PixelsPerInch = 96
  TextHeight = 13
  object wzrd: TCGWizard
    Left = 0
    Top = 0
    Width = 542
    Height = 323
    ActivePage = WizNewUser
    ButtonBarHeight = 42
    ButtonStart.NumGlyphs = 1
    ButtonStart.Width = 85
    ButtonLast.NumGlyphs = 1
    ButtonLast.Width = 85
    ButtonBack.NumGlyphs = 1
    ButtonBack.Width = 75
    ButtonNext.NumGlyphs = 1
    ButtonNext.Width = 75
    ButtonFinish.NumGlyphs = 1
    ButtonFinish.Width = 75
    ButtonCancel.NumGlyphs = 1
    ButtonCancel.ModalResult = 2
    ButtonCancel.Width = 75
    ButtonHelp.NumGlyphs = 1
    ButtonHelp.Width = 75
    ShowRouteMap = False
    OnSelectNextPage = wzrdSelectNextPage
    OnSelectPriorPage = wzrdSelectPriorPage
    OnFinishButtonClick = wzrdFinishButtonClick
    OnCancelButtonClick = wzrdCancelButtonClick
    DesignSize = (
      542
      323)
    object WizWelcomePage: TWizardWelcomePage
      Header.Title.Color = clNone
      Header.Title.Text = 'Bem vindo'
      Header.Title.Anchors = [akLeft, akTop, akRight]
      Header.Title.Font.Charset = DEFAULT_CHARSET
      Header.Title.Font.Color = clWindowText
      Header.Title.Font.Height = -16
      Header.Title.Font.Name = 'Tahoma'
      Header.Title.Font.Style = [fsBold]
      Header.Subtitle.Color = clNone
      Header.Subtitle.Text = 'Assistente de registo da aplica'#231#227'o'
      Header.Subtitle.Anchors = [akLeft, akTop, akRight, akBottom]
      Header.Subtitle.Font.Charset = DEFAULT_CHARSET
      Header.Subtitle.Font.Color = clWindowText
      Header.Subtitle.Font.Height = -11
      Header.Subtitle.Font.Name = 'Tahoma'
      Header.Subtitle.Font.Style = []
      WaterMark.Visible = False
      WaterMark.BorderWidth = 0
      object lblBoasVindas: TcxLabel
        Left = 30
        Top = 88
        AutoSize = False
        Caption = 
          'Bem vindo ao assistente de registo da aplica'#231#227'o %APPNAME%.'#13#10#13#10'Es' +
          'te assistente vai gui'#225'-lo no registo da aplica'#231#227'o.'#13#10'Tem de ter i' +
          'nternet ligada para que possa concluir com '#234'xito o registo.'#13#10#13#10#13 +
          #10'Por favor escolha a op'#231#227'o abaixo conforme.'#13#10
        Properties.WordWrap = True
        Transparent = True
        Height = 69
        Width = 449
      end
      object RbNewUser: TcxRadioButton
        Left = 74
        Top = 168
        Width = 227
        Height = 17
        Caption = 'Novo Registo'
        Checked = True
        TabOrder = 1
        TabStop = True
        Transparent = True
      end
      object RbOldUser: TcxRadioButton
        Left = 74
        Top = 191
        Width = 113
        Height = 17
        Caption = 'J'#225' tenho um registo'
        TabOrder = 2
        Transparent = True
      end
    end
    object WizNewUser: TWizardInteriorPage
      Header.Title.Color = clNone
      Header.Title.Text = 'Registo do %APPNAME%'
      Header.Title.Anchors = [akLeft, akTop, akRight]
      Header.Title.Font.Charset = DEFAULT_CHARSET
      Header.Title.Font.Color = clWindowText
      Header.Title.Font.Height = -16
      Header.Title.Font.Name = 'Tahoma'
      Header.Title.Font.Style = [fsBold]
      Header.Subtitle.Color = clNone
      Header.Subtitle.Text = 
        'O %APPName% precisa de ser registrado. por favor siga os passos ' +
        'descritos.'
      Header.Subtitle.Anchors = [akLeft, akTop, akRight, akBottom]
      Header.Subtitle.Font.Charset = DEFAULT_CHARSET
      Header.Subtitle.Font.Color = clWindowText
      Header.Subtitle.Font.Height = -11
      Header.Subtitle.Font.Name = 'Tahoma'
      Header.Subtitle.Font.Style = []
      OnNextButtonClick = WizNewUserNextButtonClick
      object edname: TCGEditBoxText
        Left = 94
        Top = 183
        Width = 341
        Height = 21
        TabOrder = 1
        Caption = 'Nome:'
        ColorFocus = clWindow
        OnValidateEx = ednameValidateEx
        EditProperties.Style.HotTrack = False
        EditProperties.Buttons = <>
        EditProperties.SelLength = 0
        EditProperties.SelStart = 0
        EditProperties.CharCase = ecNormal
      end
      object edemail: TCGEditBoxText
        Left = 94
        Top = 210
        Width = 341
        Height = 21
        TabOrder = 2
        Caption = 'Email:'
        ColorFocus = clWindow
        OnValidateEx = edemailValidateEx
        EditProperties.Style.HotTrack = False
        EditProperties.Buttons = <>
        EditProperties.SelLength = 0
        EditProperties.SelStart = 0
        EditProperties.CharCase = ecNormal
      end
      object lblInfoRegisto: TcxLabel
        Left = 30
        Top = 73
        AutoSize = False
        Caption = 
          'Por favor indique o nome e email para activa'#231#227'o da aplica'#231#227'o.'#13#10'O' +
          ' nome e o email vai identifcar o registo desta aplica'#231#227'o.'#13#10#13#10'Cas' +
          'o n'#227'o receba a chave no email indicado dentro de minutos entre e' +
          'm contacto no site oficial da centralgest ou '#13#10'envie um email pa' +
          'ra: comercial@centralgest.com'#13#10'Verifique t'#225'mbem se o mail n'#227'o es' +
          't'#225' na caixa de correio n'#227'o solicitado.'
        Properties.WordWrap = True
        Transparent = True
        Height = 96
        Width = 506
      end
      object edmailcheck: TCGEditBoxText
        Left = 94
        Top = 237
        Width = 341
        Height = 21
        TabOrder = 3
        Caption = 'Confirmar Email:'
        ColorFocus = clWindow
        OnValidateEx = edmailcheckValidateEx
        EditProperties.Style.HotTrack = False
        EditProperties.Buttons = <>
        EditProperties.SelLength = 0
        EditProperties.SelStart = 0
        EditProperties.CharCase = ecNormal
      end
    end
    object WizOldUser: TWizardInteriorPage
      Header.Title.Color = clNone
      Header.Title.Text = 'Registo do %APPNAME%'
      Header.Title.Anchors = [akLeft, akTop, akRight]
      Header.Title.Font.Charset = DEFAULT_CHARSET
      Header.Title.Font.Color = clWindowText
      Header.Title.Font.Height = -16
      Header.Title.Font.Name = 'Tahoma'
      Header.Title.Font.Style = [fsBold]
      Header.Subtitle.Color = clNone
      Header.Subtitle.Text = 'Chave para desbloquear a aplica'#231#227'o'
      Header.Subtitle.Anchors = [akLeft, akTop, akRight, akBottom]
      Header.Subtitle.Font.Charset = DEFAULT_CHARSET
      Header.Subtitle.Font.Color = clWindowText
      Header.Subtitle.Font.Height = -11
      Header.Subtitle.Font.Name = 'Tahoma'
      Header.Subtitle.Font.Style = []
      OnEnterPage = WizOldUserEnterPage
      OnNextButtonClick = WizOldUserNextButtonClick
      object edKey: TCGEditBoxText
        Left = 70
        Top = 178
        Width = 341
        Height = 21
        TabOrder = 2
        Caption = 'Chave:'
        ColorFocus = clWindow
        EditProperties.Style.HotTrack = False
        EditProperties.Buttons = <>
        EditProperties.SelLength = 0
        EditProperties.SelStart = 0
        EditProperties.CharCase = ecNormal
      end
      object cxLabel1: TcxLabel
        Left = 30
        Top = 92
        AutoSize = False
        Caption = 
          'Por favor indique a chave que recebeu no mail para desbloquear a' +
          ' aplica'#231#227'o.'#13#10#13#10
        Properties.WordWrap = True
        Transparent = True
        Height = 41
        Width = 414
      end
      object lblInfoActivacao: TcxLabel
        Left = 70
        Top = 216
        Transparent = True
      end
    end
    object WizEndPage: TWizardInteriorPage
      Header.Title.Color = clNone
      Header.Title.Text = 'Registo do %APPNAME%'
      Header.Title.Anchors = [akLeft, akTop, akRight]
      Header.Title.Font.Charset = DEFAULT_CHARSET
      Header.Title.Font.Color = clWindowText
      Header.Title.Font.Height = -16
      Header.Title.Font.Name = 'Tahoma'
      Header.Title.Font.Style = [fsBold]
      Header.Subtitle.Color = clNone
      Header.Subtitle.Text = 'Activa'#231#227'o concluida'
      Header.Subtitle.Anchors = [akLeft, akTop, akRight, akBottom]
      Header.Subtitle.Font.Charset = DEFAULT_CHARSET
      Header.Subtitle.Font.Color = clWindowText
      Header.Subtitle.Font.Height = -11
      Header.Subtitle.Font.Name = 'Tahoma'
      Header.Subtitle.Font.Style = []
      EnabledButtons = [bkFinish, bkCancel, bkHelp]
      VisibleButtons = [bkBack, bkNext, bkFinish]
      OnFinishButtonClick = WizEndPageFinishButtonClick
      object lblResult: TcxLabel
        Left = 20
        Top = 84
        AutoSize = False
        Caption = 'Resultado final'#180
        Transparent = True
        Height = 165
        Width = 509
      end
    end
  end
end
