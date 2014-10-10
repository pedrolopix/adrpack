Public Class Form1
    Inherits System.Windows.Forms.Form
    Implements ChatServer.IChatEvents



#Region " Windows Form Designer generated code "

	Public Sub New()
		MyBase.New()

		'This call is required by the Windows Form Designer.
		InitializeComponent()

		'Add any initialization after the InitializeComponent() call

	End Sub

	'Form overrides dispose to clean up the component list.
	Protected Overloads Overrides Sub Dispose(ByVal disposing As Boolean)
		If disposing Then
			If Not (components Is Nothing) Then
				components.Dispose()
			End If
		End If
		MyBase.Dispose(disposing)
	End Sub

	'Required by the Windows Form Designer
	Private components As System.ComponentModel.IContainer

	'NOTE: The following procedure is required by the Windows Form Designer
	'It can be modified using the Windows Form Designer.
	'Do not modify it using the code editor.
    Private WithEvents binMessage As RemObjects.SDK.BinMessage
    Private WithEvents eventChannel As RemObjects.SDK.IpHttpClientChannel
    Private WithEvents eventReceiver As RemObjects.SDK.EventReceiver
    Private WithEvents mainChannel As RemObjects.SDK.IpHttpClientChannel
    Private WithEvents lb_Chat As System.Windows.Forms.ListBox
    Private WithEvents btn_Send As System.Windows.Forms.Button
    Private WithEvents ed_Message As System.Windows.Forms.TextBox
    Private WithEvents ed_Name As System.Windows.Forms.TextBox
    Private WithEvents lbl_PollInterval As System.Windows.Forms.Label
    Private WithEvents lbllabel1 As System.Windows.Forms.Label
    Private WithEvents btn_Logoff As System.Windows.Forms.Button
    Private WithEvents btn_Login As System.Windows.Forms.Button


	<System.Diagnostics.DebuggerStepThrough()> Private Sub InitializeComponent()
        Me.components = New System.ComponentModel.Container
        Dim resources As System.Resources.ResourceManager = New System.Resources.ResourceManager(GetType(Form1))
        Me.lb_Chat = New System.Windows.Forms.ListBox
        Me.btn_Send = New System.Windows.Forms.Button
        Me.binMessage = New RemObjects.SDK.BinMessage
        Me.ed_Message = New System.Windows.Forms.TextBox
        Me.ed_Name = New System.Windows.Forms.TextBox
        Me.eventChannel = New RemObjects.SDK.IpHttpClientChannel
        Me.lbl_PollInterval = New System.Windows.Forms.Label
        Me.eventReceiver = New RemObjects.SDK.EventReceiver(Me.components)
        Me.mainChannel = New RemObjects.SDK.IpHttpClientChannel
        Me.lbllabel1 = New System.Windows.Forms.Label
        Me.btn_Logoff = New System.Windows.Forms.Button
        Me.btn_Login = New System.Windows.Forms.Button
        Me.SuspendLayout()
        '
        'lb_Chat
        '
        Me.lb_Chat.Anchor = CType((((System.Windows.Forms.AnchorStyles.Top Or System.Windows.Forms.AnchorStyles.Bottom) _
                    Or System.Windows.Forms.AnchorStyles.Left) _
                    Or System.Windows.Forms.AnchorStyles.Right), System.Windows.Forms.AnchorStyles)
        Me.lb_Chat.Location = New System.Drawing.Point(11, 39)
        Me.lb_Chat.Name = "lb_Chat"
        Me.lb_Chat.Size = New System.Drawing.Size(312, 160)
        Me.lb_Chat.TabIndex = 15
        '
        'btn_Send
        '
        Me.btn_Send.Anchor = CType((System.Windows.Forms.AnchorStyles.Bottom Or System.Windows.Forms.AnchorStyles.Right), System.Windows.Forms.AnchorStyles)
        Me.btn_Send.Enabled = False
        Me.btn_Send.Location = New System.Drawing.Point(251, 219)
        Me.btn_Send.Name = "btn_Send"
        Me.btn_Send.TabIndex = 14
        Me.btn_Send.Text = "Send"
        '
        'ed_Message
        '
        Me.ed_Message.Anchor = CType(((System.Windows.Forms.AnchorStyles.Bottom Or System.Windows.Forms.AnchorStyles.Left) _
                    Or System.Windows.Forms.AnchorStyles.Right), System.Windows.Forms.AnchorStyles)
        Me.ed_Message.Location = New System.Drawing.Point(11, 219)
        Me.ed_Message.Name = "ed_Message"
        Me.ed_Message.Size = New System.Drawing.Size(232, 20)
        Me.ed_Message.TabIndex = 13
        Me.ed_Message.Text = "Message"
        '
        'ed_Name
        '
        Me.ed_Name.Anchor = CType(((System.Windows.Forms.AnchorStyles.Top Or System.Windows.Forms.AnchorStyles.Left) _
                    Or System.Windows.Forms.AnchorStyles.Right), System.Windows.Forms.AnchorStyles)
        Me.ed_Name.Location = New System.Drawing.Point(11, 7)
        Me.ed_Name.Name = "ed_Name"
        Me.ed_Name.Size = New System.Drawing.Size(148, 20)
        Me.ed_Name.TabIndex = 8
        Me.ed_Name.Text = "Peter"
        '
        'lbl_PollInterval
        '
        Me.lbl_PollInterval.Anchor = CType((System.Windows.Forms.AnchorStyles.Bottom Or System.Windows.Forms.AnchorStyles.Left), System.Windows.Forms.AnchorStyles)
        Me.lbl_PollInterval.Location = New System.Drawing.Point(99, 251)
        Me.lbl_PollInterval.Name = "lbl_PollInterval"
        Me.lbl_PollInterval.Size = New System.Drawing.Size(176, 23)
        Me.lbl_PollInterval.TabIndex = 12
        Me.lbl_PollInterval.Text = "[]"
        '
        'eventReceiver
        '
        Me.eventReceiver.Channel = Me.eventChannel
        Me.eventReceiver.Message = Me.binMessage
        Me.eventReceiver.SynchronizeControl = Me
        '
        'lbllabel1
        '
        Me.lbllabel1.Anchor = CType((System.Windows.Forms.AnchorStyles.Bottom Or System.Windows.Forms.AnchorStyles.Left), System.Windows.Forms.AnchorStyles)
        Me.lbllabel1.Location = New System.Drawing.Point(11, 251)
        Me.lbllabel1.Name = "lbllabel1"
        Me.lbllabel1.Size = New System.Drawing.Size(88, 23)
        Me.lbllabel1.TabIndex = 11
        Me.lbllabel1.Text = "Polling Interval:"
        '
        'btn_Logoff
        '
        Me.btn_Logoff.Anchor = CType((System.Windows.Forms.AnchorStyles.Top Or System.Windows.Forms.AnchorStyles.Right), System.Windows.Forms.AnchorStyles)
        Me.btn_Logoff.Enabled = False
        Me.btn_Logoff.Location = New System.Drawing.Point(251, 7)
        Me.btn_Logoff.Name = "btn_Logoff"
        Me.btn_Logoff.TabIndex = 10
        Me.btn_Logoff.Text = "Logoff"
        '
        'btn_Login
        '
        Me.btn_Login.Anchor = CType((System.Windows.Forms.AnchorStyles.Top Or System.Windows.Forms.AnchorStyles.Right), System.Windows.Forms.AnchorStyles)
        Me.btn_Login.Location = New System.Drawing.Point(171, 7)
        Me.btn_Login.Name = "btn_Login"
        Me.btn_Login.TabIndex = 9
        Me.btn_Login.Text = "Login"
        '
        'Form1
        '
        Me.AutoScaleBaseSize = New System.Drawing.Size(5, 13)
        Me.ClientSize = New System.Drawing.Size(336, 269)
        Me.Controls.Add(Me.lbl_PollInterval)
        Me.Controls.Add(Me.lbllabel1)
        Me.Controls.Add(Me.btn_Logoff)
        Me.Controls.Add(Me.btn_Login)
        Me.Controls.Add(Me.lb_Chat)
        Me.Controls.Add(Me.btn_Send)
        Me.Controls.Add(Me.ed_Message)
        Me.Controls.Add(Me.ed_Name)
        Me.Icon = CType(resources.GetObject("$this.Icon"), System.Drawing.Icon)
        Me.Name = "Form1"
        Me.Text = "RemObjects SDK for .NET Client"
        Me.ResumeLayout(False)

    End Sub

#End Region




    Private Sub btn_Login_Click(ByVal sender As System.Object, ByVal e As System.EventArgs) Handles btn_Login.Click
        ChatServer.CoChatService.Create(binMessage, mainChannel).Enter(ed_Name.Text, "xxx")
        eventReceiver.RegisterEventHandler(Me)
        btn_Logoff.Enabled = True
        btn_Login.Enabled = False
        btn_Send.Enabled = True

        eventReceiver_OnPollIntervalChanged(eventReceiver, EventArgs.Empty)
    End Sub

    Private Sub btn_Logoff_Click(ByVal sender As System.Object, ByVal e As System.EventArgs) Handles btn_Logoff.Click
        ChatServer.CoChatService.Create(binMessage, mainChannel).Leave()
        eventReceiver.UnregisterEventHandler(Me)
        btn_Logoff.Enabled = False
        btn_Login.Enabled = True
        btn_Send.Enabled = False
    End Sub

    Private Sub eventReceiver_OnPollIntervalChanged(ByVal sender As System.Object, ByVal e As System.EventArgs) Handles eventReceiver.OnPollIntervalChanged
        lbl_PollInterval.Text = eventReceiver.CurrentPollInterval.ToString() + "s"
    End Sub

    Private Sub eventReceiver_OnPollException(ByVal aSender As System.Object, ByVal ea As RemObjects.SDK.ExceptionEventArgs) Handles eventReceiver.OnPollException
        lb_Chat.Items.Add(String.Format("# error: ({0}) {1}", ea.Exception.GetType().Name, ea.Exception.Message))
    End Sub

    Private Sub btn_Send_Click(ByVal sender As System.Object, ByVal e As System.EventArgs) Handles btn_Send.Click
        ChatServer.CoChatService.Create(binMessage, mainChannel).SendMessage(ed_Message.Text)
        ed_Message.Text = ""
    End Sub

    Private Sub ed_Name_KeyDown(ByVal sender As System.Object, ByVal e As System.Windows.Forms.KeyEventArgs) Handles ed_Name.KeyDown
        If e.KeyCode = Keys.Return Then
            btn_Login_Click(sender, Nothing)
        End If
    End Sub

    Private Sub ed_Message_KeyDown(ByVal sender As System.Object, ByVal e As System.Windows.Forms.KeyEventArgs) Handles ed_Message.KeyDown
        If e.KeyCode = Keys.Return Then
            btn_Send_Click(sender, Nothing)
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
