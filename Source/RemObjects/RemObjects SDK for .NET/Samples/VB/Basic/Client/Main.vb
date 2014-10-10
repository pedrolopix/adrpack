
Public Class Form1
    Inherits System.Windows.Forms.Form

#Region " Windows Form Designer generated code "

    Public Sub New()
        MyBase.New()

        'This call is required by the Windows Form Designer.
        InitializeComponent()

        'Add any initialization after the InitializeComponent() call
        BasicService = BasicServer.CoBasicService.Create(message, clientChannel)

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
    Friend WithEvents message As RemObjects.SDK.BinMessage
    Friend WithEvents clientChannel As RemObjects.SDK.IpHttpClientChannel
    Friend WithEvents groupBox3 As System.Windows.Forms.GroupBox
    Friend WithEvents bGetServerTime As System.Windows.Forms.Button
    Friend WithEvents groupBox2 As System.Windows.Forms.GroupBox
    Friend WithEvents bEchoTypes As System.Windows.Forms.Button
    Friend WithEvents groupBox1 As System.Windows.Forms.GroupBox
    Friend WithEvents nudB As System.Windows.Forms.NumericUpDown
    Friend WithEvents nudA As System.Windows.Forms.NumericUpDown
    Friend WithEvents bSum As System.Windows.Forms.Button
    Friend WithEvents label2 As System.Windows.Forms.Label
    Friend WithEvents label1 As System.Windows.Forms.Label
#Region "Required by the Windows Form Designer"
    <System.Diagnostics.DebuggerStepThrough()> Private Sub InitializeComponent()
        Dim resources As System.Resources.ResourceManager = New System.Resources.ResourceManager(GetType(Form1))
        Me.poweredByButton = New RemObjects.SDK.PoweredByButton
        Me.clientChannel = New RemObjects.SDK.IpHttpClientChannel
        Me.message = New RemObjects.SDK.BinMessage
        Me.groupBox3 = New System.Windows.Forms.GroupBox
        Me.bGetServerTime = New System.Windows.Forms.Button
        Me.groupBox2 = New System.Windows.Forms.GroupBox
        Me.bEchoTypes = New System.Windows.Forms.Button
        Me.groupBox1 = New System.Windows.Forms.GroupBox
        Me.nudB = New System.Windows.Forms.NumericUpDown
        Me.nudA = New System.Windows.Forms.NumericUpDown
        Me.bSum = New System.Windows.Forms.Button
        Me.label2 = New System.Windows.Forms.Label
        Me.label1 = New System.Windows.Forms.Label
        Me.groupBox3.SuspendLayout()
        Me.groupBox2.SuspendLayout()
        Me.groupBox1.SuspendLayout()
        CType(Me.nudB, System.ComponentModel.ISupportInitialize).BeginInit()
        CType(Me.nudA, System.ComponentModel.ISupportInitialize).BeginInit()
        Me.SuspendLayout()
        '
        'poweredByButton
        '
        Me.poweredByButton.ApplicationType = RemObjects.SDK.ApplicationType.Client
        Me.poweredByButton.Cursor = System.Windows.Forms.Cursors.Hand
        Me.poweredByButton.Location = New System.Drawing.Point(8, 8)
        Me.poweredByButton.Name = "poweredByButton"
        Me.poweredByButton.Size = New System.Drawing.Size(212, 48)
        Me.poweredByButton.TabIndex = 0
        Me.poweredByButton.Text = "PoweredByButton"
        '
        'groupBox3
        '
        Me.groupBox3.Controls.Add(Me.bGetServerTime)
        Me.groupBox3.Location = New System.Drawing.Point(200, 72)
        Me.groupBox3.Name = "groupBox3"
        Me.groupBox3.Size = New System.Drawing.Size(144, 67)
        Me.groupBox3.TabIndex = 5
        Me.groupBox3.TabStop = False
        Me.groupBox3.Text = "GetServerTime"
        '
        'bGetServerTime
        '
        Me.bGetServerTime.Location = New System.Drawing.Point(12, 25)
        Me.bGetServerTime.Name = "bGetServerTime"
        Me.bGetServerTime.Size = New System.Drawing.Size(120, 23)
        Me.bGetServerTime.TabIndex = 0
        Me.bGetServerTime.Text = "Get Server Time"
        '
        'groupBox2
        '
        Me.groupBox2.Controls.Add(Me.bEchoTypes)
        Me.groupBox2.Location = New System.Drawing.Point(352, 72)
        Me.groupBox2.Name = "groupBox2"
        Me.groupBox2.Size = New System.Drawing.Size(144, 67)
        Me.groupBox2.TabIndex = 4
        Me.groupBox2.TabStop = False
        Me.groupBox2.Text = "EchoTypes"
        '
        'bEchoTypes
        '
        Me.bEchoTypes.Location = New System.Drawing.Point(12, 24)
        Me.bEchoTypes.Name = "bEchoTypes"
        Me.bEchoTypes.Size = New System.Drawing.Size(120, 23)
        Me.bEchoTypes.TabIndex = 1
        Me.bEchoTypes.Text = "Echo Types"
        '
        'groupBox1
        '
        Me.groupBox1.Controls.Add(Me.nudB)
        Me.groupBox1.Controls.Add(Me.nudA)
        Me.groupBox1.Controls.Add(Me.bSum)
        Me.groupBox1.Controls.Add(Me.label2)
        Me.groupBox1.Controls.Add(Me.label1)
        Me.groupBox1.Location = New System.Drawing.Point(8, 72)
        Me.groupBox1.Name = "groupBox1"
        Me.groupBox1.Size = New System.Drawing.Size(184, 67)
        Me.groupBox1.TabIndex = 3
        Me.groupBox1.TabStop = False
        Me.groupBox1.Text = "Sum"
        '
        'nudB
        '
        Me.nudB.Location = New System.Drawing.Point(24, 40)
        Me.nudB.Name = "nudB"
        Me.nudB.Size = New System.Drawing.Size(48, 20)
        Me.nudB.TabIndex = 6
        Me.nudB.Value = New Decimal(New Integer() {2, 0, 0, 0})
        '
        'nudA
        '
        Me.nudA.Location = New System.Drawing.Point(24, 19)
        Me.nudA.Name = "nudA"
        Me.nudA.Size = New System.Drawing.Size(48, 20)
        Me.nudA.TabIndex = 5
        Me.nudA.Value = New Decimal(New Integer() {1, 0, 0, 0})
        '
        'bSum
        '
        Me.bSum.Location = New System.Drawing.Point(93, 25)
        Me.bSum.Name = "bSum"
        Me.bSum.TabIndex = 4
        Me.bSum.Text = "Sum"
        '
        'label2
        '
        Me.label2.Location = New System.Drawing.Point(8, 42)
        Me.label2.Name = "label2"
        Me.label2.Size = New System.Drawing.Size(24, 16)
        Me.label2.TabIndex = 3
        Me.label2.Text = "B:"
        '
        'label1
        '
        Me.label1.Location = New System.Drawing.Point(8, 19)
        Me.label1.Name = "label1"
        Me.label1.Size = New System.Drawing.Size(24, 16)
        Me.label1.TabIndex = 2
        Me.label1.Text = "A:"
        '
        'Form1
        '
        Me.AutoScaleBaseSize = New System.Drawing.Size(5, 13)
        Me.ClientSize = New System.Drawing.Size(512, 150)
        Me.Controls.Add(Me.groupBox1)
        Me.Controls.Add(Me.groupBox3)
        Me.Controls.Add(Me.groupBox2)
        Me.Controls.Add(Me.poweredByButton)
        Me.Icon = CType(resources.GetObject("$this.Icon"), System.Drawing.Icon)
        Me.Name = "Form1"
        Me.Text = "RemObjects SDK for .NET Client"
        Me.groupBox3.ResumeLayout(False)
        Me.groupBox2.ResumeLayout(False)
        Me.groupBox1.ResumeLayout(False)
        CType(Me.nudB, System.ComponentModel.ISupportInitialize).EndInit()
        CType(Me.nudA, System.ComponentModel.ISupportInitialize).EndInit()
        Me.ResumeLayout(False)

    End Sub
#End Region
#End Region

    Private BasicService As BasicServer.IBasicService

    Private Sub bSum_Click(ByVal sender As System.Object, ByVal e As System.EventArgs) Handles bSum.Click
        Dim Result As Integer
        Result = BasicService.Sum(Convert.ToInt32(nudA.Value), Convert.ToInt32(nudB.Value))
        MessageBox.Show("The server returned " + Result.ToString())
    End Sub

    Private Sub bGetServerTime_Click(ByVal sender As System.Object, ByVal e As System.EventArgs) Handles bGetServerTime.Click
        Dim Result As DateTime
        Result = BasicService.GetServerTime()
        MessageBox.Show("The server time is " + Result.ToString())
    End Sub

    Private Sub bEchoTypes_Click(ByVal sender As System.Object, ByVal e As System.EventArgs) Handles bEchoTypes.Click
        Dim inInteger As Integer
        Dim outInteger As Integer
        Dim inString As String
        Dim outString As String
        Dim inWideString As String
        Dim outWideString As String
        Dim inBoolean As Boolean
        Dim outBoolean As Boolean
        Dim inDouble As Double
        Dim outDouble As Double
        Dim inDateTime As DateTime
        Dim outDateTime As DateTime
        Dim inBinary As RemObjects.SDK.Types.Binary
        Dim outBinary As RemObjects.SDK.Types.Binary

        inString = "A string"
        inWideString = "A widestring"
        inInteger = 10
        inBoolean = True
        inDouble = 12.4567
        inDateTime = DateTime.Now
        inBinary = New RemObjects.SDK.Types.Binary("This is my buffer")

        BasicService.EchoTypes(inString, inInteger, inBoolean, inDateTime, inDouble, inWideString, inBinary, outString, outInteger, outBoolean, outDateTime, outDouble, outWideString, outBinary)

        MessageBox.Show(inString & "=" & outString & Environment.NewLine & _
           inInteger & "=" & outInteger & Environment.NewLine & _
           inBoolean & "=" & outBoolean & Environment.NewLine & _
           inDateTime & "=" & outDateTime & Environment.NewLine & _
           inDouble & "=" & outDouble & Environment.NewLine & _
           inWideString & "=" & outWideString & Environment.NewLine & _
           inBinary.ToString() & "=" & outBinary.ToString())

    End Sub

End Class
