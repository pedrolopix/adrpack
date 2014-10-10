Public Class Form1
	Inherits System.Windows.Forms.Form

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

	Friend WithEvents poweredByButton As RemObjects.SDK.PoweredByButton
    Private WithEvents binMessage As RemObjects.SDK.BinMessage
    Private WithEvents eventSinkManager As RemObjects.SDK.Server.EventSinkManager
    Private WithEvents memoryMessageQueueManager As RemObjects.SDK.Server.MemoryMessageQueueManager
    Private WithEvents memorySessionManager As RemObjects.SDK.Server.MemorySessionManager
    Private WithEvents serverChannel As RemObjects.SDK.Server.IpHttpServerChannel

	<System.Diagnostics.DebuggerStepThrough()> Private Sub InitializeComponent()
        Me.components = New System.ComponentModel.Container
        Dim resources As System.Resources.ResourceManager = New System.Resources.ResourceManager(GetType(Form1))
        Me.poweredByButton = New RemObjects.SDK.PoweredByButton
        Me.binMessage = New RemObjects.SDK.BinMessage
        Me.eventSinkManager = New RemObjects.SDK.Server.EventSinkManager
        Me.memoryMessageQueueManager = New RemObjects.SDK.Server.MemoryMessageQueueManager
        Me.memorySessionManager = New RemObjects.SDK.Server.MemorySessionManager(Me.components)
        Me.serverChannel = New RemObjects.SDK.Server.IpHttpServerChannel(Me.components)
        CType(Me.serverChannel, System.ComponentModel.ISupportInitialize).BeginInit()
        Me.SuspendLayout()
        '
        'poweredByButton
        '
        Me.poweredByButton.ApplicationType = RemObjects.SDK.ApplicationType.Server
        Me.poweredByButton.Cursor = System.Windows.Forms.Cursors.Hand
        Me.poweredByButton.Location = New System.Drawing.Point(8, 8)
        Me.poweredByButton.Name = "poweredByButton"
        Me.poweredByButton.Size = New System.Drawing.Size(212, 48)
        Me.poweredByButton.TabIndex = 0
        Me.poweredByButton.Text = "PoweredByButton"
        '
        'eventSinkManager
        '
        Me.eventSinkManager.Message = Me.binMessage
        '
        'serverChannel
        '
        Me.serverChannel.Active = True
        Me.serverChannel.Dispatchers.Add(New RemObjects.SDK.Server.MessageDispatcher("bin", Me.binMessage))
        '
        'serverChannel.HttpServer
        '
        Me.serverChannel.HttpServer.Port = 8099
        Me.serverChannel.HttpServer.ServerName = "RemObjects SDK for .NET HTTP Server/3.0"
        Me.serverChannel.HttpServer.ValidateRequests = False
        '
        'Form1
        '
        Me.AutoScaleBaseSize = New System.Drawing.Size(5, 13)
        Me.ClientSize = New System.Drawing.Size(304, 62)
        Me.Controls.Add(Me.poweredByButton)
        Me.Icon = CType(resources.GetObject("$this.Icon"), System.Drawing.Icon)
        Me.Name = "Form1"
        Me.Text = "RemObjects SDK for .NET Server"
        CType(Me.serverChannel, System.ComponentModel.ISupportInitialize).EndInit()
        Me.ResumeLayout(False)

    End Sub

#End Region

End Class
