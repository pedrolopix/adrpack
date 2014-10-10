Public Class Setup
    Inherits System.Windows.Forms.Form
    Friend WithEvents pictureBox2 As System.Windows.Forms.PictureBox
    Friend WithEvents pictureBox1 As System.Windows.Forms.PictureBox
    Friend WithEvents label1 As System.Windows.Forms.Label
    Friend WithEvents ed_ServerUrl As System.Windows.Forms.TextBox
    Friend WithEvents MainMenu1 As System.Windows.Forms.MainMenu

#Region " Windows Form Designer generated code "

    Public Sub New()
        MyBase.New()

        'This call is required by the Windows Form Designer.
        InitializeComponent()

        'Add any initialization after the InitializeComponent() call

    End Sub

    'Form overrides dispose to clean up the component list.
    Protected Overloads Overrides Sub Dispose(ByVal disposing As Boolean)
        MyBase.Dispose(disposing)
    End Sub

    'NOTE: The following procedure is required by the Windows Form Designer
    'It can be modified using the Windows Form Designer.  
    'Do not modify it using the code editor.
    Private Sub InitializeComponent()
        Dim resources As System.Resources.ResourceManager = New System.Resources.ResourceManager(GetType(Setup))
        Me.MainMenu1 = New System.Windows.Forms.MainMenu
        Me.pictureBox2 = New System.Windows.Forms.PictureBox
        Me.pictureBox1 = New System.Windows.Forms.PictureBox
        Me.label1 = New System.Windows.Forms.Label
        Me.ed_ServerUrl = New System.Windows.Forms.TextBox
        '
        'pictureBox2
        '
        Me.pictureBox2.Image = CType(resources.GetObject("pictureBox2.Image"), System.Drawing.Image)
        Me.pictureBox2.Location = New System.Drawing.Point(56, 120)
        Me.pictureBox2.Size = New System.Drawing.Size(120, 30)
        '
        'pictureBox1
        '
        Me.pictureBox1.Image = CType(resources.GetObject("pictureBox1.Image"), System.Drawing.Image)
        Me.pictureBox1.Location = New System.Drawing.Point(56, 80)
        Me.pictureBox1.Size = New System.Drawing.Size(120, 30)
        '
        'label1
        '
        Me.label1.Location = New System.Drawing.Point(8, 16)
        Me.label1.Text = "Server Url:"
        '
        'ed_ServerUrl
        '
        Me.ed_ServerUrl.Location = New System.Drawing.Point(8, 40)
        Me.ed_ServerUrl.Size = New System.Drawing.Size(224, 20)
        Me.ed_ServerUrl.Text = "[]"
        '
        'Setup
        '
        Me.Controls.Add(Me.pictureBox2)
        Me.Controls.Add(Me.pictureBox1)
        Me.Controls.Add(Me.label1)
        Me.Controls.Add(Me.ed_ServerUrl)
        Me.Menu = Me.MainMenu1
        Me.Text = "Setup"

    End Sub

#End Region

    Property ServerUrl() As String
        Get
            Return ed_ServerUrl.Text
        End Get
        Set(ByVal Value As String)
            ed_ServerUrl.Text = Value
        End Set
    End Property

End Class
