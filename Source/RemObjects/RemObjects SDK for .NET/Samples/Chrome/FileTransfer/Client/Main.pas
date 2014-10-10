namespace FileTransferClient;

interface

{$REGION Uses declarations }
uses
  System.Windows.Forms, 
  System.Drawing,
  System.IO,
  FileTransferLibrary,
  RemObjects.SDK,
  RemObjects.SDK.Types;
{$ENDREGION}

{$REGION FileClientForm }
type
  FileClientForm = class(System.Windows.Forms.Form)
  {$REGION Windows Form Designer generated fields}
  private
    poweredByButton1: RemObjects.SDK.PoweredByButton;
    clientChannel: RemObjects.SDK.IpHttpClientChannel;
    bGetDirectory: System.Windows.Forms.Button;
    lvFileNames: System.Windows.Forms.ListView;
    bDownload: System.Windows.Forms.Button;
    label2: System.Windows.Forms.Label;
    clientMessage: RemObjects.SDK.BinMessage;
    ilSmall: System.Windows.Forms.ImageList;
    label3: System.Windows.Forms.Label;
    pbProgress: System.Windows.Forms.ProgressBar;
    columnHeader3: System.Windows.Forms.ColumnHeader;
    columnHeader2: System.Windows.Forms.ColumnHeader;
    columnHeader1: System.Windows.Forms.ColumnHeader;
    cbxPathes: System.Windows.Forms.ComboBox;
    txtTarget: System.Windows.Forms.TextBox;
    button1: System.Windows.Forms.Button;
    saveDialog: System.Windows.Forms.SaveFileDialog;
    components: System.ComponentModel.IContainer;
    method FileClientForm_Load(sender: System.Object; e: System.EventArgs);
    method clientChannel_OnTransferStart(aSender: System.Object; ea: RemObjects.SDK.TransferStartEventArgs);
    method clientChannel_OnTransferProgress(aSender: System.Object; ea: RemObjects.SDK.TransferProgressEventArgs);
    method clientChannel_OnTransferEnd(aSender: System.Object; ea: RemObjects.SDK.TransferEndEventArgs);
    method bGetDirectory_Click(sender: System.Object; e: System.EventArgs);
    method InitializeComponent;    
  {$ENDREGION}  
  private
    fFileTransfer: IFileTransferService;
    currentRemotePath: String;
    method lvFileNames_KeyDown(sender: System.Object; e: System.Windows.Forms.KeyEventArgs);
    method bDownload_Click(sender: System.Object; e: System.EventArgs);
    method button1_Click(sender: System.Object; e: System.EventArgs);
    method lvFileNames_SelectedIndexChanged(sender: System.Object; e: System.EventArgs);
    method cbxPathes_KeyDown(sender: System.Object; e: System.Windows.Forms.KeyEventArgs);
    method lvFileNames_DoubleClick(sender: System.Object; e: System.EventArgs);
    method getParentFolder(path: String): String;
    method stepToFolder(path: String; foldername: String): String;
		method getFolderContents(remotePath: String);
  protected
    method Dispose(aDisposing: boolean); override;
  public
    constructor;
    class method Main;
  end;
{$ENDREGION}

implementation

{$REGION Construction and Disposition}
constructor FileClientForm;
begin
  //
  // Required for Windows Form Designer support
  //
  InitializeComponent();

  //
  // TODO: Add any constructor code after InitializeComponent call
  //
end;

method FileClientForm.Dispose(aDisposing: boolean);
begin
  if aDisposing then begin
    if assigned(components) then
      components.Dispose();

    //
    // TODO: Add custom disposition code here
    //
  end;
  inherited Dispose(aDisposing);
end;
{$ENDREGION}

{$REGION Windows Form Designer generated code}
method FileClientForm.InitializeComponent;
begin
  self.components := new System.ComponentModel.Container();
  var resources: System.Resources.ResourceManager := new System.Resources.ResourceManager(typeof(FileClientForm));
  self.saveDialog := new System.Windows.Forms.SaveFileDialog();
  self.button1 := new System.Windows.Forms.Button();
  self.txtTarget := new System.Windows.Forms.TextBox();
  self.cbxPathes := new System.Windows.Forms.ComboBox();
  self.columnHeader1 := new System.Windows.Forms.ColumnHeader();
  self.columnHeader2 := new System.Windows.Forms.ColumnHeader();
  self.columnHeader3 := new System.Windows.Forms.ColumnHeader();
  self.pbProgress := new System.Windows.Forms.ProgressBar();
  self.label3 := new System.Windows.Forms.Label();
  self.ilSmall := new System.Windows.Forms.ImageList(self.components);
  self.clientMessage := new RemObjects.SDK.BinMessage();
  self.label2 := new System.Windows.Forms.Label();
  self.bDownload := new System.Windows.Forms.Button();
  self.lvFileNames := new System.Windows.Forms.ListView();
  self.bGetDirectory := new System.Windows.Forms.Button();
  self.clientChannel := new RemObjects.SDK.IpHttpClientChannel();
  self.poweredByButton1 := new RemObjects.SDK.PoweredByButton();
  self.SuspendLayout();
  // 
  // button1
  // 
  self.button1.Anchor := ((System.Windows.Forms.AnchorStyles.Top or System.Windows.Forms.AnchorStyles.Right) as System.Windows.Forms.AnchorStyles);
  self.button1.Location := new System.Drawing.Point(352, 84);
  self.button1.Name := 'button1';
  self.button1.Size := new System.Drawing.Size(56, 23);
  self.button1.TabIndex := 22;
  self.button1.Text := 'Change';
  self.button1.Click += new System.EventHandler(@self.button1_Click);
  // 
  // txtTarget
  // 
  self.txtTarget.Anchor := (((System.Windows.Forms.AnchorStyles.Top or System.Windows.Forms.AnchorStyles.Left) 
        or System.Windows.Forms.AnchorStyles.Right) as System.Windows.Forms.AnchorStyles);
  self.txtTarget.Enabled := false;
  self.txtTarget.Location := new System.Drawing.Point(8, 84);
  self.txtTarget.Name := 'txtTarget';
  self.txtTarget.Size := new System.Drawing.Size(336, 20);
  self.txtTarget.TabIndex := 21;
  self.txtTarget.Text := 'http://localhost:8099/bin';
  // 
  // cbxPathes
  // 
  self.cbxPathes.Anchor := (((System.Windows.Forms.AnchorStyles.Top or System.Windows.Forms.AnchorStyles.Left) 
        or System.Windows.Forms.AnchorStyles.Right) as System.Windows.Forms.AnchorStyles);
  self.cbxPathes.Location := new System.Drawing.Point(8, 132);
  self.cbxPathes.Name := 'cbxPathes';
  self.cbxPathes.Size := new System.Drawing.Size(336, 21);
  self.cbxPathes.TabIndex := 20;
  self.cbxPathes.Text := 'C:\';
  self.cbxPathes.KeyDown += new System.Windows.Forms.KeyEventHandler(@self.cbxPathes_KeyDown);
  // 
  // columnHeader1
  // 
  self.columnHeader1.Text := 'FileName';
  self.columnHeader1.Width := 167;
  // 
  // columnHeader2
  // 
  self.columnHeader2.Text := 'Size';
  self.columnHeader2.TextAlign := System.Windows.Forms.HorizontalAlignment.Right;
  self.columnHeader2.Width := 98;
  // 
  // columnHeader3
  // 
  self.columnHeader3.Text := 'Type';
  self.columnHeader3.TextAlign := System.Windows.Forms.HorizontalAlignment.Center;
  self.columnHeader3.Width := 78;
  // 
  // pbProgress
  // 
  self.pbProgress.Dock := System.Windows.Forms.DockStyle.Bottom;
  self.pbProgress.Location := new System.Drawing.Point(0, 379);
  self.pbProgress.Name := 'pbProgress';
  self.pbProgress.Size := new System.Drawing.Size(420, 23);
  self.pbProgress.TabIndex := 19;
  // 
  // label3
  // 
  self.label3.Location := new System.Drawing.Point(8, 68);
  self.label3.Name := 'label3';
  self.label3.Size := new System.Drawing.Size(100, 16);
  self.label3.TabIndex := 18;
  self.label3.Text := 'Target URL';
  // 
  // ilSmall
  // 
  self.ilSmall.ColorDepth := System.Windows.Forms.ColorDepth.Depth32Bit;
  self.ilSmall.ImageSize := new System.Drawing.Size(16, 16);
  self.ilSmall.ImageStream := (resources.GetObject('ilSmall.ImageStream') as System.Windows.Forms.ImageListStreamer);
  self.ilSmall.TransparentColor := System.Drawing.Color.Magenta;
  // 
  // label2
  // 
  self.label2.Location := new System.Drawing.Point(8, 108);
  self.label2.Name := 'label2';
  self.label2.Size := new System.Drawing.Size(100, 16);
  self.label2.TabIndex := 17;
  self.label2.Text := 'Remote Directory';
  // 
  // bDownload
  // 
  self.bDownload.Anchor := ((System.Windows.Forms.AnchorStyles.Bottom or System.Windows.Forms.AnchorStyles.Right) as System.Windows.Forms.AnchorStyles);
  self.bDownload.Enabled := false;
  self.bDownload.Location := new System.Drawing.Point(248, 346);
  self.bDownload.Name := 'bDownload';
  self.bDownload.Size := new System.Drawing.Size(160, 23);
  self.bDownload.TabIndex := 16;
  self.bDownload.Text := '&Download File';
  self.bDownload.Click += new System.EventHandler(@self.bDownload_Click);
  // 
  // lvFileNames
  // 
  self.lvFileNames.Anchor := ((((System.Windows.Forms.AnchorStyles.Top or System.Windows.Forms.AnchorStyles.Bottom) 
        or System.Windows.Forms.AnchorStyles.Left) 
        or System.Windows.Forms.AnchorStyles.Right) as System.Windows.Forms.AnchorStyles);
  self.lvFileNames.Columns.AddRange(array of System.Windows.Forms.ColumnHeader([self.columnHeader1,
      self.columnHeader2,
      self.columnHeader3]));
  self.lvFileNames.FullRowSelect := true;
  self.lvFileNames.Location := new System.Drawing.Point(8, 156);
  self.lvFileNames.Name := 'lvFileNames';
  self.lvFileNames.Size := new System.Drawing.Size(400, 184);
  self.lvFileNames.SmallImageList := self.ilSmall;
  self.lvFileNames.TabIndex := 15;
  self.lvFileNames.View := System.Windows.Forms.View.Details;
  self.lvFileNames.KeyDown += new System.Windows.Forms.KeyEventHandler(@self.lvFileNames_KeyDown);
  self.lvFileNames.DoubleClick += new System.EventHandler(@self.lvFileNames_DoubleClick);
  self.lvFileNames.SelectedIndexChanged += new System.EventHandler(@self.lvFileNames_SelectedIndexChanged);
  // 
  // bGetDirectory
  // 
  self.bGetDirectory.Anchor := ((System.Windows.Forms.AnchorStyles.Top or System.Windows.Forms.AnchorStyles.Right) as System.Windows.Forms.AnchorStyles);
  self.bGetDirectory.ImageAlign := System.Drawing.ContentAlignment.MiddleLeft;
  self.bGetDirectory.ImageIndex := 2;
  self.bGetDirectory.ImageList := self.ilSmall;
  self.bGetDirectory.Location := new System.Drawing.Point(352, 130);
  self.bGetDirectory.Name := 'bGetDirectory';
  self.bGetDirectory.Size := new System.Drawing.Size(56, 24);
  self.bGetDirectory.TabIndex := 14;
  self.bGetDirectory.Text := 'Go';
  self.bGetDirectory.TextAlign := System.Drawing.ContentAlignment.MiddleRight;
  self.bGetDirectory.Click += new System.EventHandler(@self.bGetDirectory_Click);
  // 
  // poweredByButton1
  // 
  self.poweredByButton1.ApplicationType := RemObjects.SDK.ApplicationType.Client;
  self.poweredByButton1.Cursor := System.Windows.Forms.Cursors.Hand;
  self.poweredByButton1.Location := new System.Drawing.Point(8, 4);
  self.poweredByButton1.Name := 'poweredByButton1';
  self.poweredByButton1.Size := new System.Drawing.Size(212, 48);
  self.poweredByButton1.TabIndex := 13;
  // 
  // FileClientForm
  // 
  self.AutoScaleBaseSize := new System.Drawing.Size(5, 13);
  self.ClientSize := new System.Drawing.Size(420, 402);
  self.Controls.Add(self.label3);
  self.Controls.Add(self.label2);
  self.Controls.Add(self.bDownload);
  self.Controls.Add(self.lvFileNames);
  self.Controls.Add(self.bGetDirectory);
  self.Controls.Add(self.poweredByButton1);
  self.Controls.Add(self.button1);
  self.Controls.Add(self.txtTarget);
  self.Controls.Add(self.cbxPathes);
  self.Controls.Add(self.pbProgress);
  self.FormBorderStyle := System.Windows.Forms.FormBorderStyle.FixedDialog;
  self.Icon := (resources.GetObject('$this.Icon') as System.Drawing.Icon);
  self.MaximizeBox := false;
  self.Name := 'FileClientForm';
  self.Text := 'RemObjects SDK for .NET Client';
  self.Load += new System.EventHandler(@self.FileClientForm_Load);
  self.ResumeLayout(false);
end;
{$ENDREGION}

{$REGION Application Entry Point}
[STAThread]
class method FileClientForm.Main;
begin
  try
    with lForm := new FileClientForm() do
      Application.Run(lForm);
  except
    on E: Exception do begin
      MessageBox.Show(E.Message);
    end;
  end;
end;
{$ENDREGION}

method FileClientForm.FileClientForm_Load(sender: System.Object; e: System.EventArgs);
begin
  fFileTransfer := CoFileTransferService.&Create(clientMessage, clientChannel);
end;

method FileClientForm.bGetDirectory_Click(sender: System.Object; e: System.EventArgs);
begin  
  getFolderContents(cbxPathes.Text);
end;



{$REGION Transfer status event handlers}
method FileClientForm.clientChannel_OnTransferEnd(aSender: System.Object; ea: RemObjects.SDK.TransferEndEventArgs);
begin
  bDownload.Enabled := true;
  bGetDirectory.Enabled := true;
  
  if ea.TransferDirection = TransferDirection.Receive then 
    pbProgress.Value := 0;
end;

method FileClientForm.clientChannel_OnTransferProgress(aSender: System.Object; ea: RemObjects.SDK.TransferProgressEventArgs);
begin
  if ea.TransferDirection = TransferDirection.Receive then begin
    pbProgress.Value := ea.Current as integer;        
    { Thread.Sleep(200); }
  end;
end;

method FileClientForm.clientChannel_OnTransferStart(aSender: System.Object; ea: RemObjects.SDK.TransferStartEventArgs);
begin
  bDownload.Enabled := false;
  bGetDirectory.Enabled := false;
  
  if ea.TransferDirection = TransferDirection.Receive then begin
    pbProgress.Maximum := ea.Total as integer;
    pbProgress.Value := 0;
  end;
end;
{$ENDREGION}

method FileClientForm.getFolderContents(remotePath: String);
var
  name: String;
  size: String;
  typename: String;
	files: Array of TFileInfo; 
  i: Integer;
  file: TFileInfo;
  li: ListViewItem;
  itm: Array of String;  
begin
    if (remotePath = '') then exit;
    if (remotePath.Substring(remotePath.Length - 1) <> '\') then
				remotePath := remotePath + '\';
        
    currentRemotePath := remotePath;
    lvFileNames.BeginUpdate();
    try
      try
        // store previous path in combo
				if (not cbxPathes.Items.Contains(remotePath)) then 
					cbxPathes.Items.Insert(cbxPathes.Items.Count, remotePath);
        // restrict combo with 10 items
				if (cbxPathes.Items.Count >= 11) then 
					cbxPathes.Items.RemoveAt(cbxPathes.Items.Count - 1);
  
        lvFileNames.Items.Clear();
				lvFileNames.Items.Add('..', 0);
				
        // read items
				files := fFileTransfer.GetDirectory(remotePath);
        for i:= 0 to files.GetLength(0) - 1 do begin
          file := files[i];
					name := file.FileName;
					size := file.Size.ToString();					
					typename := file.TypeName;
					if (typename.ToLower() = 'folder') then size := '';
          itm := new String[3];
          itm[0] := name;
          itm[1] := size;
          itm[2] := typename;
          
					li := new ListViewItem(itm);

					if (file.TypeName.ToLower() = 'folder') then
						li.ImageIndex := 0
					else
						li.ImageIndex := 1;

					lvFileNames.Items.Add(li);
          
        end;
				  
		except
      On Ex: Exception do begin
        MessageBox.Show('The following exception occured:' + Environment.NewLine + Environment.NewLine + ex.Message);
      end;
    end;
    finally
      lvFileNames.Items[0].Selected := true;
			lvFileNames.EndUpdate();
    end;
  end;			

method FileClientForm.lvFileNames_DoubleClick(sender: System.Object; e: System.EventArgs);
var li: ListViewItem;
begin
  if (lvFileNames.SelectedItems.Count > 0) then begin
				li := lvFileNames.SelectedItems[0];
				if (li.ImageIndex = 0) then begin //folder				
					if (li.Text = '..') then
						cbxPathes.Text := getParentFolder(cbxPathes.Text)
					else
						cbxPathes.Text := stepToFolder(cbxPathes.Text, li.Text);

					getFolderContents(cbxPathes.Text);
				end;
			end;
end;

method FileClientForm.getParentFolder(path: String): String;
var pos: Integer;
begin
	pos := path.LastIndexOf('\');
	if (pos = -1) then 
    result := path
  else
    result := path.Substring(0, pos);
end;

method FileClientForm.cbxPathes_KeyDown(sender: System.Object; e: System.Windows.Forms.KeyEventArgs);
begin
  if (e.KeyCode = Keys.Enter) then 
				getFolderContents(cbxPathes.Text);
end;

method FileClientForm.stepToFolder(path: String; foldername: String): String;
begin
  if (path.Substring(path.Length - 1) <> '\') then 
    result := path + '\' + foldername
  else
	  result := path + foldername;
end;      

method FileClientForm.lvFileNames_SelectedIndexChanged(sender: System.Object; e: System.EventArgs);
var bAllowDownload: Boolean;
begin
  bAllowDownload := false;
	if (lvFileNames.SelectedItems.Count > 0) then 
	  bAllowDownload := (lvFileNames.SelectedItems[0].ImageIndex = 1);
			
	bDownload.Enabled := bAllowDownload;
end;

method FileClientForm.button1_Click(sender: System.Object; e: System.EventArgs);
begin
  txtTarget.Enabled := not txtTarget.Enabled;
	if (txtTarget.Enabled) then 
    button1.Text := 'Apply'
	else begin
      button1.Text := 'Change';
			clientChannel.TargetUrl := txtTarget.Text;
			fFileTransfer := CoFileTransferService.Create(clientMessage, clientChannel);	
  end;
end;

method FileClientForm.bDownload_Click(sender: System.Object; e: System.EventArgs);
var 
  fileToDownload: String;
  localFileName: String;
  remoteFileName: String;
  writeStream: FileStream;
begin
  if (lvFileNames.SelectedItems.Count = 0) then Exit;
  fileToDownload := lvFileNames.SelectedItems[0].Text;
  try
    saveDialog.FileName := fileToDownload;
    if (DialogResult.OK = saveDialog.ShowDialog()) then begin
      localFileName := saveDialog.FileName;
      writeStream := new FileStream(
			  localFileName,
				FileMode.&Create,
				FileAccess.Write
			);
      remoteFileName := currentRemotePath + lvFileNames.SelectedItems[0].Text;
      
			fFileTransfer.ReadFile(remoteFileName).SaveToStream(writeStream);
			writeStream.Close();	
			if (DialogResult.Yes = MessageBox.Show('Download completed.' + Environment.NewLine + 'Do you want to open file?', 'Download', MessageBoxButtons.YesNo, MessageBoxIcon.Question)) then 
         System.Diagnostics.Process.Start(localFileName);        
    end;
  except on ex: Exception do
    MessageBox.Show('The following exception occured:' + Environment.NewLine + Environment.NewLine + ex.Message);
  end;
end;

method FileClientForm.lvFileNames_KeyDown(sender: System.Object; e: System.Windows.Forms.KeyEventArgs);
begin
  if (e.KeyCode = Keys.Return) then begin
    lvFileNames_DoubleClick(sender, nil);
    lvFileNames.Focus();
  end;
end;

end.
