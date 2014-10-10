Public Class Main
    Inherits System.Windows.Forms.Form
    Implements ChatServer.IChatEvents

    Friend WithEvents mu_Login As System.Windows.Forms.MenuItem
    Friend WithEvents mu_Logout As System.Windows.Forms.MenuItem
    Friend WithEvents mu_Tools As System.Windows.Forms.MenuItem
    Friend WithEvents mu_Options As System.Windows.Forms.MenuItem
    Friend WithEvents mu_Send As System.Windows.Forms.MenuItem
    Friend WithEvents mainMenu1 As System.Windows.Forms.MainMenu
    Friend WithEvents lbl_PollInterval As System.Windows.Forms.MenuItem
    Friend WithEvents lb_Chat As System.Windows.Forms.ListBox
    Friend WithEvents ed_Message As System.Windows.Forms.TextBox


#Region " Windows Form Designer generated code "

    Public Sub New()
        MyBase.New()

        'This call is required by the Windows Form Designer.
        InitializeComponent()

        'Add any initialization after the InitializeComponent() call
        fFullHeight = InputPanel1.VisibleDesktop.Bottom

        Me.binMessage = New RemObjects.SDK.BinMessage
        Me.mainChannel = New RemObjects.SDK.IpHttpClientChannel
        Me.eventChannel = New RemObjects.SDK.IpHttpClientChannel
        Me.eventReceiver = New RemObjects.SDK.EventReceiver
        ' 
        ' eventReceiver
        ' 
        Me.eventReceiver.Channel = Me.eventChannel
        Me.eventReceiver.Message = Me.binMessage
        Me.eventReceiver.AdjustPollInterval = True
        Me.eventReceiver.MinimumPollInterval = 1000
        Me.eventReceiver.MaximumMessagesPerPoll = 32000

        
        Me.mainChannel.TargetUrl = "http://alexnb:8099/bin"
        Me.mainChannel.Timeout = 10

        Me.eventChannel.TargetUrl = Me.mainChannel.TargetUrl
        Me.eventChannel.Timeout = 10
    End Sub

    Protected Overloads Overrides Sub Dispose(ByVal disposing As Boolean)
        MyBase.Dispose(disposing)
    End Sub

    'NOTE: The following procedure is required by the Windows Form Designer
    'It can be modified using the Windows Form Designer.  
    'Do not modify it using the code editor.
    Friend WithEvents InputPanel1 As Microsoft.WindowsCE.Forms.InputPanel
    <System.Diagnostics.DebuggerStepThrough()> Private Sub InitializeComponent()
        Me.mu_Login = New System.Windows.Forms.MenuItem
        Me.mu_Logout = New System.Windows.Forms.MenuItem
        Me.mu_Tools = New System.Windows.Forms.MenuItem
        Me.mu_Options = New System.Windows.Forms.MenuItem
        Me.mu_Send = New System.Windows.Forms.MenuItem
        Me.mainMenu1 = New System.Windows.Forms.MainMenu
        Me.lbl_PollInterval = New System.Windows.Forms.MenuItem
        Me.lb_Chat = New System.Windows.Forms.ListBox
        Me.ed_Message = New System.Windows.Forms.TextBox
        Me.InputPanel1 = New Microsoft.WindowsCE.Forms.InputPanel
        '
        'mu_Login
        '
        Me.mu_Login.Enabled = False
        Me.mu_Login.Text = "Login"
        '
        'mu_Logout
        '
        Me.mu_Logout.Enabled = False
        Me.mu_Logout.Text = "Logout"
        '
        'mu_Tools
        '
        Me.mu_Tools.MenuItems.Add(Me.mu_Options)
        Me.mu_Tools.Text = "Tools"
        '
        'mu_Options
        '
        Me.mu_Options.Text = "Setup"
        '
        'mu_Send
        '
        Me.mu_Send.Enabled = False
        Me.mu_Send.Text = "Send"
        '
        'mainMenu1
        '
        Me.mainMenu1.MenuItems.Add(Me.mu_Login)
        Me.mainMenu1.MenuItems.Add(Me.mu_Logout)
        Me.mainMenu1.MenuItems.Add(Me.mu_Send)
        Me.mainMenu1.MenuItems.Add(Me.mu_Tools)
        Me.mainMenu1.MenuItems.Add(Me.lbl_PollInterval)
        '
        'lbl_PollInterval
        '
        Me.lbl_PollInterval.Enabled = False
        Me.lbl_PollInterval.Text = "[]"
        '
        'lb_Chat
        '
        Me.lb_Chat.Location = New System.Drawing.Point(8, 8)
        Me.lb_Chat.Size = New System.Drawing.Size(224, 223)
        '
        'ed_Message
        '
        Me.ed_Message.AcceptsReturn = True
        Me.ed_Message.ForeColor = System.Drawing.SystemColors.GrayText
        Me.ed_Message.Location = New System.Drawing.Point(8, 240)
        Me.ed_Message.Size = New System.Drawing.Size(224, 20)
        Me.ed_Message.Text = "<Login Name>"
        Me.FormBorderStyle = System.Windows.Forms.FormBorderStyle.FixedSingle
        '
        'Main
        '
        Me.BackColor = System.Drawing.Color.White
        Me.ClientSize = New System.Drawing.Size(240, 270)
        Me.Controls.Add(Me.ed_Message)
        Me.Controls.Add(Me.lb_Chat)
        Me.Menu = Me.mainMenu1
        Me.Text = "Main"

    End Sub

#End Region

    Private fLoggedIn As Boolean
    Private fLoginName As String
    Private fFullHeight As Integer

    Private WithEvents eventReceiver As RemObjects.SDK.EventReceiver
    Private binMessage As RemObjects.SDK.BinMessage
    Private mainChannel As RemObjects.SDK.IpHttpClientChannel
    Private eventChannel As RemObjects.SDK.IpHttpClientChannel

    Private Sub ed_Message_GotFocus(ByVal sender As Object, ByVal e As System.EventArgs) Handles ed_Message.GotFocus
        InputPanel1.Enabled = True
        If (fLoggedIn) Then
            Return
        End If

        If (ed_Message.Text = "<Login Name>") Then
            ed_Message.ForeColor = SystemColors.WindowText
            ed_Message.Text = ""
        End If
    End Sub

    Private Sub ed_Message_LostFocus(ByVal sender As Object, ByVal e As System.EventArgs) Handles ed_Message.LostFocus
        InputPanel1.Enabled = False
        If (fLoggedIn) Then
            Return
        End If

        If ed_Message.Text = "" Then
            ed_Message.ForeColor = SystemColors.GrayText
            ed_Message.Text = "<Login Name>"
        End If

    End Sub

    Private Sub ed_Message_TextChanged(ByVal sender As Object, ByVal e As System.EventArgs) Handles ed_Message.TextChanged
        If (fLoggedIn) Then
            mu_Send.Enabled = (ed_Message.Text <> "")
        Else
            mu_Login.Enabled = (ed_Message.Text <> "" And ed_Message.Text <> "<Login Name>")
        End If
    End Sub

    Private Sub mu_Login_Click(ByVal sender As Object, ByVal e As System.EventArgs) Handles mu_Login.Click

        Try
            ChatServer.CoChatService.Create(binMessage, mainChannel).Enter(ed_Message.Text, "xxx")
        Catch ex As Exception
            MessageBox.Show(ex.Message)
        End Try


        eventReceiver.RegisterEventHandler(Me)

        fLoginName = ed_Message.Text
        fLoggedIn = True

        ed_Message.Text = "Hello!"
        mu_Logout.Enabled = True
        mu_Login.Enabled = False

        eventReceiver_OnPollIntervalChanged(eventReceiver, EventArgs.Empty)
    End Sub

    Private Sub eventReceiver_OnPollIntervalChanged(ByVal sender As System.Object, ByVal e As System.EventArgs) Handles eventReceiver.OnPollIntervalChanged
        lbl_PollInterval.Text = eventReceiver.CurrentPollInterval.ToString() + "s"
    End Sub

    Private Sub eventReceiver_OnPollException(ByVal aSender As System.Object, ByVal ea As RemObjects.SDK.ExceptionEventArgs) Handles eventReceiver.OnPollException
        lb_Chat.Items.Add(String.Format("# error: ({0}) {1}", ea.Exception.GetType().Name, ea.Exception.Message))
    End Sub

    Private Sub mu_Logout_Click(ByVal sender As Object, ByVal e As System.EventArgs) Handles mu_Logout.Click
        ChatServer.CoChatService.Create(binMessage, mainChannel).Leave()
        eventReceiver.UnregisterEventHandler(Me)

        fLoggedIn = False
        ed_Message.Text = fLoginName

        mu_Logout.Enabled = False
        mu_Send.Enabled = False
    End Sub

    Private Sub mu_Send_Click(ByVal sender As Object, ByVal e As System.EventArgs) Handles mu_Send.Click
        ChatServer.CoChatService.Create(binMessage, mainChannel).SendMessage(ed_Message.Text)
        ed_Message.Text = ""
    End Sub

    Private fDiff As Integer
    Private fOldHeight As Integer

    Private Sub InputPanel1_EnabledChanged(ByVal sender As Object, ByVal e As System.EventArgs) Handles InputPanel1.EnabledChanged
        If (InputPanel1.Enabled) Then
            fDiff = fFullHeight - InputPanel1.VisibleDesktop.Bottom - 24
            fOldHeight = lb_Chat.Height
            lb_Chat.Height -= fDiff
            ed_Message.Top -= fDiff
        Else
            lb_Chat.Height = fOldHeight
            ed_Message.Top += fDiff
        End If
    End Sub

    Private fSavedCaption As String


    Private Sub mu_Options_Click(ByVal sender As Object, ByVal e As System.EventArgs) Handles mu_Options.Click

        fSavedCaption = Me.Text
        Me.Text = ""
        Try
            Dim lSetup As Setup
            lSetup = New Setup

            lSetup.Text = fSavedCaption
            lSetup.ServerUrl = mainChannel.TargetUrl

            If (lSetup.ShowDialog() = DialogResult.OK) Then
                mainChannel.TargetUrl = lSetup.ServerUrl
                eventChannel.TargetUrl = lSetup.ServerUrl
            End If

        Finally
            Me.Text = fSavedCaption
            Me.BringToFront()
        End Try

    End Sub

    Private Sub ed_Message_KeyDown(ByVal sender As Object, ByVal e As System.Windows.Forms.KeyEventArgs) Handles ed_Message.KeyDown

        If (e.KeyCode = Keys.Return) Then

            If fLoggedIn Then
                If (mu_Send.Enabled) Then
                    mu_Send_Click(Me, EventArgs.Empty)
                End If
            Else
                If (mu_Login.Enabled) Then
                    mu_Login_Click(Me, EventArgs.Empty)
                End If
            End If
        End If
    End Sub

#Region "IChatEvents"

    Public Sub OnMessage(ByVal aFrom As String, ByVal aMessage As String) Implements ChatServer.IChatEvents.OnMessage
        lb_Chat.Items.Add(String.Format("<{0}> {1}", aFrom, aMessage))
    End Sub

    Public Sub OnUserEntered(ByVal aUser As String) Implements ChatServer.IChatEvents.OnUserEntered
        lb_Chat.Items.Add(String.Format("* user {0} joined the chat.", aUser))
    End Sub

    Public Sub OnUserLeft(ByVal aUser As String) Implements ChatServer.IChatEvents.OnUserLeft
        lb_Chat.Items.Add(String.Format("* user {0} left the chat.", aUser))
    End Sub

#End Region



End Class
