Imports System
Imports System.Data
Imports System.Drawing
Imports System.Collections
Imports System.Windows.Forms
Imports System.ComponentModel
Imports RemObjects.SDK
Imports RemObjects.SDK.Types
Imports System.Threading
Imports System.IO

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

    Friend WithEvents message As RemObjects.SDK.BinMessage
    Friend WithEvents lvFileNames As System.Windows.Forms.ListView
    Friend WithEvents columnHeader1 As System.Windows.Forms.ColumnHeader
    Friend WithEvents columnHeader2 As System.Windows.Forms.ColumnHeader
    Friend WithEvents columnHeader3 As System.Windows.Forms.ColumnHeader
    Friend WithEvents ilSmall As System.Windows.Forms.ImageList
    Friend WithEvents IpHttpClientChannel1 As RemObjects.SDK.IpHttpClientChannel
    Friend WithEvents bGetDirectory As System.Windows.Forms.Button
    Friend WithEvents poweredByButton1 As RemObjects.SDK.PoweredByButton
    Friend WithEvents clientMessage As RemObjects.SDK.BinMessage
    Friend WithEvents button1 As System.Windows.Forms.Button
    Friend WithEvents txtTarget As System.Windows.Forms.TextBox
    Friend WithEvents cbxPathes As System.Windows.Forms.ComboBox
    Friend WithEvents pbProgress As System.Windows.Forms.ProgressBar
    Friend WithEvents label3 As System.Windows.Forms.Label
    Friend WithEvents label2 As System.Windows.Forms.Label
    Friend WithEvents bDownload As System.Windows.Forms.Button
    Friend WithEvents saveDialog As System.Windows.Forms.SaveFileDialog
    Private WithEvents clientChannel As RemObjects.SDK.IpHttpClientChannel

    <System.Diagnostics.DebuggerStepThrough()> Private Sub InitializeComponent()
        Me.components = New System.ComponentModel.Container
        Dim resources As System.Resources.ResourceManager = New System.Resources.ResourceManager(GetType(Form1))
        Me.clientChannel = New RemObjects.SDK.IpHttpClientChannel
        Me.message = New RemObjects.SDK.BinMessage
        Me.lvFileNames = New System.Windows.Forms.ListView
        Me.columnHeader1 = New System.Windows.Forms.ColumnHeader
        Me.columnHeader2 = New System.Windows.Forms.ColumnHeader
        Me.columnHeader3 = New System.Windows.Forms.ColumnHeader
        Me.ilSmall = New System.Windows.Forms.ImageList(Me.components)
        Me.IpHttpClientChannel1 = New RemObjects.SDK.IpHttpClientChannel
        Me.bGetDirectory = New System.Windows.Forms.Button
        Me.poweredByButton1 = New RemObjects.SDK.PoweredByButton
        Me.clientMessage = New RemObjects.SDK.BinMessage
        Me.button1 = New System.Windows.Forms.Button
        Me.txtTarget = New System.Windows.Forms.TextBox
        Me.cbxPathes = New System.Windows.Forms.ComboBox
        Me.pbProgress = New System.Windows.Forms.ProgressBar
        Me.label3 = New System.Windows.Forms.Label
        Me.label2 = New System.Windows.Forms.Label
        Me.bDownload = New System.Windows.Forms.Button
        Me.saveDialog = New System.Windows.Forms.SaveFileDialog
        Me.SuspendLayout()
        '
        'clientChannel
        '
        '
        'lvFileNames
        '
        Me.lvFileNames.Anchor = CType((((System.Windows.Forms.AnchorStyles.Top Or System.Windows.Forms.AnchorStyles.Bottom) _
                    Or System.Windows.Forms.AnchorStyles.Left) _
                    Or System.Windows.Forms.AnchorStyles.Right), System.Windows.Forms.AnchorStyles)
        Me.lvFileNames.Columns.AddRange(New System.Windows.Forms.ColumnHeader() {Me.columnHeader1, Me.columnHeader2, Me.columnHeader3})
        Me.lvFileNames.FullRowSelect = True
        Me.lvFileNames.Location = New System.Drawing.Point(8, 156)
        Me.lvFileNames.Name = "lvFileNames"
        Me.lvFileNames.Size = New System.Drawing.Size(400, 184)
        Me.lvFileNames.SmallImageList = Me.ilSmall
        Me.lvFileNames.TabIndex = 15
        Me.lvFileNames.View = System.Windows.Forms.View.Details
        '
        'columnHeader1
        '
        Me.columnHeader1.Text = "FileName"
        Me.columnHeader1.Width = 167
        '
        'columnHeader2
        '
        Me.columnHeader2.Text = "Size"
        Me.columnHeader2.TextAlign = System.Windows.Forms.HorizontalAlignment.Right
        Me.columnHeader2.Width = 98
        '
        'columnHeader3
        '
        Me.columnHeader3.Text = "Type"
        Me.columnHeader3.TextAlign = System.Windows.Forms.HorizontalAlignment.Center
        Me.columnHeader3.Width = 78
        '
        'ilSmall
        '
        Me.ilSmall.ColorDepth = System.Windows.Forms.ColorDepth.Depth32Bit
        Me.ilSmall.ImageSize = New System.Drawing.Size(16, 16)
        Me.ilSmall.ImageStream = CType(resources.GetObject("ilSmall.ImageStream"), System.Windows.Forms.ImageListStreamer)
        Me.ilSmall.TransparentColor = System.Drawing.Color.Magenta
        '
        'bGetDirectory
        '
        Me.bGetDirectory.Anchor = CType((System.Windows.Forms.AnchorStyles.Top Or System.Windows.Forms.AnchorStyles.Right), System.Windows.Forms.AnchorStyles)
        Me.bGetDirectory.ImageAlign = System.Drawing.ContentAlignment.MiddleLeft
        Me.bGetDirectory.ImageIndex = 2
        Me.bGetDirectory.ImageList = Me.ilSmall
        Me.bGetDirectory.Location = New System.Drawing.Point(352, 130)
        Me.bGetDirectory.Name = "bGetDirectory"
        Me.bGetDirectory.Size = New System.Drawing.Size(56, 24)
        Me.bGetDirectory.TabIndex = 14
        Me.bGetDirectory.Text = "Go"
        Me.bGetDirectory.TextAlign = System.Drawing.ContentAlignment.MiddleRight
        '
        'poweredByButton1
        '
        Me.poweredByButton1.ApplicationType = RemObjects.SDK.ApplicationType.Client
        Me.poweredByButton1.Cursor = System.Windows.Forms.Cursors.Hand
        Me.poweredByButton1.Location = New System.Drawing.Point(8, 4)
        Me.poweredByButton1.Name = "poweredByButton1"
        Me.poweredByButton1.Size = New System.Drawing.Size(212, 48)
        Me.poweredByButton1.TabIndex = 13
        '
        'button1
        '
        Me.button1.Anchor = CType((System.Windows.Forms.AnchorStyles.Top Or System.Windows.Forms.AnchorStyles.Right), System.Windows.Forms.AnchorStyles)
        Me.button1.Location = New System.Drawing.Point(352, 84)
        Me.button1.Name = "button1"
        Me.button1.Size = New System.Drawing.Size(56, 23)
        Me.button1.TabIndex = 22
        Me.button1.Text = "Change"
        '
        'txtTarget
        '
        Me.txtTarget.Anchor = CType(((System.Windows.Forms.AnchorStyles.Top Or System.Windows.Forms.AnchorStyles.Left) _
                    Or System.Windows.Forms.AnchorStyles.Right), System.Windows.Forms.AnchorStyles)
        Me.txtTarget.Enabled = False
        Me.txtTarget.Location = New System.Drawing.Point(8, 84)
        Me.txtTarget.Name = "txtTarget"
        Me.txtTarget.Size = New System.Drawing.Size(336, 20)
        Me.txtTarget.TabIndex = 21
        Me.txtTarget.Text = "http://localhost:8099/bin"
        '
        'cbxPathes
        '
        Me.cbxPathes.Anchor = CType(((System.Windows.Forms.AnchorStyles.Top Or System.Windows.Forms.AnchorStyles.Left) _
                    Or System.Windows.Forms.AnchorStyles.Right), System.Windows.Forms.AnchorStyles)
        Me.cbxPathes.Location = New System.Drawing.Point(8, 132)
        Me.cbxPathes.Name = "cbxPathes"
        Me.cbxPathes.Size = New System.Drawing.Size(336, 21)
        Me.cbxPathes.TabIndex = 20
        Me.cbxPathes.Text = "C:\"
        '
        'pbProgress
        '
        Me.pbProgress.Dock = System.Windows.Forms.DockStyle.Bottom
        Me.pbProgress.Location = New System.Drawing.Point(0, 377)
        Me.pbProgress.Name = "pbProgress"
        Me.pbProgress.Size = New System.Drawing.Size(418, 23)
        Me.pbProgress.TabIndex = 19
        '
        'label3
        '
        Me.label3.Location = New System.Drawing.Point(8, 68)
        Me.label3.Name = "label3"
        Me.label3.Size = New System.Drawing.Size(100, 16)
        Me.label3.TabIndex = 18
        Me.label3.Text = "Target URL"
        '
        'label2
        '
        Me.label2.Location = New System.Drawing.Point(8, 108)
        Me.label2.Name = "label2"
        Me.label2.Size = New System.Drawing.Size(100, 16)
        Me.label2.TabIndex = 17
        Me.label2.Text = "Remote Directory"
        '
        'bDownload
        '
        Me.bDownload.Anchor = CType((System.Windows.Forms.AnchorStyles.Bottom Or System.Windows.Forms.AnchorStyles.Right), System.Windows.Forms.AnchorStyles)
        Me.bDownload.Enabled = False
        Me.bDownload.Location = New System.Drawing.Point(248, 346)
        Me.bDownload.Name = "bDownload"
        Me.bDownload.Size = New System.Drawing.Size(160, 23)
        Me.bDownload.TabIndex = 16
        Me.bDownload.Text = "&Download File"
        '
        'Form1
        '
        Me.AutoScaleBaseSize = New System.Drawing.Size(5, 13)
        Me.ClientSize = New System.Drawing.Size(418, 400)
        Me.Controls.Add(Me.txtTarget)
        Me.Controls.Add(Me.cbxPathes)
        Me.Controls.Add(Me.pbProgress)
        Me.Controls.Add(Me.label3)
        Me.Controls.Add(Me.label2)
        Me.Controls.Add(Me.bDownload)
        Me.Controls.Add(Me.lvFileNames)
        Me.Controls.Add(Me.bGetDirectory)
        Me.Controls.Add(Me.poweredByButton1)
        Me.Controls.Add(Me.button1)
        Me.Icon = CType(resources.GetObject("$this.Icon"), System.Drawing.Icon)
        Me.Name = "Form1"
        Me.Text = "RemObjects SDK for .NET Client"
        Me.ResumeLayout(False)

    End Sub

#End Region

    Private fFileTransfer As FileTransferLibrary.Namespace.IFileTransferService
    Private currentRemotePath As String

    Private Sub button1_Click(ByVal sender As System.Object, ByVal e As System.EventArgs) Handles button1.Click
        txtTarget.Enabled = Not txtTarget.Enabled
        If (txtTarget.Enabled) Then
            button1.Text = "Apply"
        Else
            button1.Text = "Change"
            clientChannel.TargetUrl = txtTarget.Text
            fFileTransfer = FileTransferLibrary.Namespace.CoFileTransferService.Create(clientMessage, clientChannel)
        End If

    End Sub

    Private Sub bGetDirectory_Click(ByVal sender As System.Object, ByVal e As System.EventArgs) Handles bGetDirectory.Click
        getFolderContents(cbxPathes.Text)
    End Sub



    Private Sub getFolderContents(ByVal remotePath As String)
        If (remotePath = "") Then
            Return
        End If

        If (remotePath.Substring(remotePath.Length - 1) <> "\") Then
            remotePath += "\"
        End If

        currentRemotePath = remotePath

        lvFileNames.BeginUpdate()
        Try

            ' store previous path in combo
            If Not cbxPathes.Items.Contains(remotePath) Then
                cbxPathes.Items.Insert(cbxPathes.Items.Count, remotePath)
            End If
            ' restrict combo with 10 items
            If cbxPathes.Items.Count >= 11 Then
                cbxPathes.Items.RemoveAt(cbxPathes.Items.Count - 1)
            End If

            lvFileNames.Items.Clear()
            lvFileNames.Items.Add("..", 0)

            ' read items
            Dim name As String
            Dim size As String
            Dim typename As String
            Dim files As FileTransferLibrary.Namespace.TFileInfo()
            files = fFileTransfer.GetDirectory(remotePath)
            For Each file As FileTransferLibrary.Namespace.TFileInfo In files

                name = file.FileName
                size = file.Size.ToString()
                typename = file.TypeName
                If typename.ToLower() = "folder" Then size = ""
                Dim li As ListViewItem
                Dim it(3) As String
                it(0) = name
                it(1) = size
                it(2) = typename
                li = New ListViewItem(it)

                If file.TypeName.ToLower() = "folder" Then
                    li.ImageIndex = 0
                Else
                    li.ImageIndex = 1
                End If

                lvFileNames.Items.Add(li)
            Next

        Catch ex As Exception
            Dim msg As String
            msg = "The following exception occured:" & Environment.NewLine & Environment.NewLine
            MessageBox.Show(msg + ex.Message + ex.StackTrace)
        Finally
            lvFileNames.Items(0).Selected = True
            lvFileNames.EndUpdate()
        End Try
    End Sub

    Private Sub Form1_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles MyBase.Load
        fFileTransfer = FileTransferLibrary.Namespace.CoFileTransferService.Create(clientMessage, clientChannel)
    End Sub


    Private Sub bDownload_Click(ByVal sender As System.Object, ByVal e As System.EventArgs) Handles bDownload.Click
        If lvFileNames.SelectedItems.Count = 0 Then Return
        Dim fileToDownload As String
        fileToDownload = lvFileNames.SelectedItems(0).Text
        Try

            saveDialog.FileName = fileToDownload
            If DialogResult.OK = saveDialog.ShowDialog() Then

                Dim localFileName As String
                localFileName = saveDialog.FileName
                Dim writeStream As FileStream
                writeStream = New FileStream( _
                 localFileName, _
                 FileMode.Create, _
                 FileAccess.Write _
                )
                Dim remoteFileName As String
                remoteFileName = currentRemotePath + lvFileNames.SelectedItems(0).Text
                fFileTransfer.ReadFile(remoteFileName).SaveToStream(writeStream)
                writeStream.Close()
                Dim msg As String
                msg = "Download completed." & Environment.NewLine & "Do you want to open file?"
                If DialogResult.Yes = MessageBox.Show(msg, "Download", MessageBoxButtons.YesNo, MessageBoxIcon.Question) Then
                    System.Diagnostics.Process.Start(localFileName)
                End If

            End If
        Catch ex As Exception
            MessageBox.Show("The following exception occured:\n\n" & ex.Message)
        End Try
    End Sub

    Private Sub clientChannel_OnTransferStart(ByVal aSender As Object, ByVal ea As RemObjects.SDK.TransferStartEventArgs) Handles clientChannel.OnTransferStart
        bDownload.Enabled = False
        bGetDirectory.Enabled = False
        If (ea.TransferDirection = TransferDirection.Receive) Then
            pbProgress.Maximum = Convert.ToInt32(ea.Total)
            pbProgress.Value = 0
        End If
    End Sub

    Private Sub clientChannel_OnTransferProgress(ByVal aSender As Object, ByVal ea As RemObjects.SDK.TransferProgressEventArgs) Handles clientChannel.OnTransferProgress
        If ea.TransferDirection = TransferDirection.Receive Then
            pbProgress.Value = Convert.ToInt32(ea.Current)
        End If
    End Sub

    Private Sub clientChannel_OnTransferEnd(ByVal aSender As Object, ByVal ea As RemObjects.SDK.TransferEndEventArgs) Handles clientChannel.OnTransferEnd
        bDownload.Enabled = True
        bGetDirectory.Enabled = True
        If (ea.TransferDirection = TransferDirection.Receive) Then
            pbProgress.Value = 0
        End If
    End Sub

    Private Sub lvFileNames_DoubleClick(ByVal sender As Object, ByVal e As System.EventArgs) Handles lvFileNames.DoubleClick
        If lvFileNames.SelectedItems.Count > 0 Then

            Dim li As ListViewItem
            li = lvFileNames.SelectedItems(0)
            If li.ImageIndex = 0 Then 'folder

                If li.Text = ".." Then
                    cbxPathes.Text = getParentFolder(cbxPathes.Text)
                Else
                    cbxPathes.Text = stepToFolder(cbxPathes.Text, li.Text)
                End If

                getFolderContents(cbxPathes.Text)
            End If
        End If
    End Sub

    Private Function getParentFolder(ByVal path As String) As String
        Dim pos As Integer
        pos = path.LastIndexOf("\")
        If pos = -1 Then
            Return path
        Else
            Return path.Substring(0, pos)
        End If
    End Function

    Private Function stepToFolder(ByVal path As String, ByVal foldername As String) As String
        If path.Substring(path.Length - 1) <> "\" Then
            Return path & "\" & foldername
        Else
            Return path & foldername
        End If
    End Function

    Private Sub cbxPathes_KeyDown(ByVal sender As Object, ByVal e As System.Windows.Forms.KeyEventArgs) Handles cbxPathes.KeyDown
        If e.KeyCode = Keys.Return Then
            getFolderContents(cbxPathes.Text)
        End If
    End Sub

    Private Sub lvFileNames_SelectedIndexChanged(ByVal sender As Object, ByVal e As System.EventArgs) Handles lvFileNames.SelectedIndexChanged
        Dim bAllowDownload As Boolean
        bAllowDownload = False
        If (lvFileNames.SelectedItems.Count > 0) Then
            bAllowDownload = (lvFileNames.SelectedItems(0).ImageIndex = 1)
        End If
        bDownload.Enabled = bAllowDownload
    End Sub
End Class














