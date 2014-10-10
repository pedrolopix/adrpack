using System;
using System.Data;
using System.Drawing;
using System.Collections;
using System.Windows.Forms;
using System.ComponentModel;
using RemObjects.SDK;
using RemObjects.SDK.Types;
using FileTransferLibrary.Namespace;
using System.Threading;
using System.IO;


namespace FIleTransferClient
{
	public class Form1 : System.Windows.Forms.Form
	{
		#region Windows Form Designer Fields
		private RemObjects.SDK.PoweredByButton poweredByButton1;
		private System.Windows.Forms.Button bGetDirectory;
		private System.Windows.Forms.ListView lvFileNames;
		private System.Windows.Forms.ColumnHeader columnHeader1;
		private System.Windows.Forms.ColumnHeader columnHeader2;
		private System.Windows.Forms.Button bDownload;
		private System.Windows.Forms.Label label2;
		private System.Windows.Forms.Label label3;
		private System.Windows.Forms.ProgressBar pbProgress;
		private RemObjects.SDK.IpHttpClientChannel clientChannel;
		private RemObjects.SDK.BinMessage clientMessage;
		private System.Windows.Forms.ColumnHeader columnHeader3;
		private System.Windows.Forms.ImageList ilSmall;
		private System.Windows.Forms.ComboBox cbxPathes;
		private System.Windows.Forms.SaveFileDialog saveDialog;
		private System.Windows.Forms.TextBox txtTarget;
		private System.Windows.Forms.Button button1;
		private System.ComponentModel.IContainer components = null;
		#endregion

		#region Windows Form Designer Creation & Cleanup
		public Form1()
		{
			//
			// Required for Windows Form Designer support
			//
			InitializeComponent();

			//
			// TODO: Add any constructor code after InitializeComponent call
			//
			
		}

		protected override void Dispose( bool disposing )
		{
			if( disposing )
			{
				if (components != null) 
				{
					components.Dispose();
				}
			}
			base.Dispose( disposing );
		}

		#endregion

		#region Windows Form Designer generated code
		private void InitializeComponent()
		{
			this.components = new System.ComponentModel.Container();
			System.Resources.ResourceManager resources = new System.Resources.ResourceManager(typeof(Form1));
			this.poweredByButton1 = new RemObjects.SDK.PoweredByButton();
			this.clientChannel = new RemObjects.SDK.IpHttpClientChannel();
			this.clientMessage = new RemObjects.SDK.BinMessage();
			this.bGetDirectory = new System.Windows.Forms.Button();
			this.ilSmall = new System.Windows.Forms.ImageList(this.components);
			this.lvFileNames = new System.Windows.Forms.ListView();
			this.columnHeader1 = new System.Windows.Forms.ColumnHeader();
			this.columnHeader2 = new System.Windows.Forms.ColumnHeader();
			this.columnHeader3 = new System.Windows.Forms.ColumnHeader();
			this.bDownload = new System.Windows.Forms.Button();
			this.label2 = new System.Windows.Forms.Label();
			this.label3 = new System.Windows.Forms.Label();
			this.pbProgress = new System.Windows.Forms.ProgressBar();
			this.cbxPathes = new System.Windows.Forms.ComboBox();
			this.saveDialog = new System.Windows.Forms.SaveFileDialog();
			this.txtTarget = new System.Windows.Forms.TextBox();
			this.button1 = new System.Windows.Forms.Button();
			this.SuspendLayout();
			// 
			// poweredByButton1
			// 
			this.poweredByButton1.ApplicationType = RemObjects.SDK.ApplicationType.Client;
			this.poweredByButton1.Cursor = System.Windows.Forms.Cursors.Hand;
			this.poweredByButton1.Location = new System.Drawing.Point(8, 8);
			this.poweredByButton1.Name = "poweredByButton1";
			this.poweredByButton1.Size = new System.Drawing.Size(212, 48);
			this.poweredByButton1.TabIndex = 0;
			// 
			// clientChannel
			// 
			this.clientChannel.OnTransferStart += new RemObjects.SDK.TransferStartEventHandler(this.fClient_OnTransferStart);
			this.clientChannel.OnTransferProgress += new RemObjects.SDK.TransferProgressEventHandler(this.fClient_OnTransferProgress);
			this.clientChannel.OnTransferEnd += new RemObjects.SDK.TransferEndEventHandler(this.fClient_OnTransferEnd);
			// 
			// bGetDirectory
			// 
			this.bGetDirectory.Anchor = ((System.Windows.Forms.AnchorStyles)((System.Windows.Forms.AnchorStyles.Top | System.Windows.Forms.AnchorStyles.Right)));
			this.bGetDirectory.ImageAlign = System.Drawing.ContentAlignment.MiddleLeft;
			this.bGetDirectory.ImageIndex = 2;
			this.bGetDirectory.ImageList = this.ilSmall;
			this.bGetDirectory.Location = new System.Drawing.Point(352, 134);
			this.bGetDirectory.Name = "bGetDirectory";
			this.bGetDirectory.Size = new System.Drawing.Size(56, 24);
			this.bGetDirectory.TabIndex = 2;
			this.bGetDirectory.Text = "Go";
			this.bGetDirectory.TextAlign = System.Drawing.ContentAlignment.MiddleRight;
			this.bGetDirectory.Click += new System.EventHandler(this.bGetDirectory_Click);
			// 
			// ilSmall
			// 
			this.ilSmall.ColorDepth = System.Windows.Forms.ColorDepth.Depth32Bit;
			this.ilSmall.ImageSize = new System.Drawing.Size(16, 16);
			this.ilSmall.ImageStream = ((System.Windows.Forms.ImageListStreamer)(resources.GetObject("ilSmall.ImageStream")));
			this.ilSmall.TransparentColor = System.Drawing.Color.Magenta;
			// 
			// lvFileNames
			// 
			this.lvFileNames.Anchor = ((System.Windows.Forms.AnchorStyles)((((System.Windows.Forms.AnchorStyles.Top | System.Windows.Forms.AnchorStyles.Bottom) 
				| System.Windows.Forms.AnchorStyles.Left) 
				| System.Windows.Forms.AnchorStyles.Right)));
			this.lvFileNames.Columns.AddRange(new System.Windows.Forms.ColumnHeader[] {
																						  this.columnHeader1,
																						  this.columnHeader2,
																						  this.columnHeader3});
			this.lvFileNames.FullRowSelect = true;
			this.lvFileNames.Location = new System.Drawing.Point(8, 160);
			this.lvFileNames.Name = "lvFileNames";
			this.lvFileNames.Size = new System.Drawing.Size(400, 184);
			this.lvFileNames.SmallImageList = this.ilSmall;
			this.lvFileNames.TabIndex = 3;
			this.lvFileNames.View = System.Windows.Forms.View.Details;
			this.lvFileNames.DoubleClick += new System.EventHandler(this.lvFileNames_DoubleClick);
			this.lvFileNames.SelectedIndexChanged += new System.EventHandler(this.lvFileNames_SelectedIndexChanged);
			// 
			// columnHeader1
			// 
			this.columnHeader1.Text = "FileName";
			this.columnHeader1.Width = 167;
			// 
			// columnHeader2
			// 
			this.columnHeader2.Text = "Size";
			this.columnHeader2.TextAlign = System.Windows.Forms.HorizontalAlignment.Right;
			this.columnHeader2.Width = 98;
			// 
			// columnHeader3
			// 
			this.columnHeader3.Text = "Type";
			this.columnHeader3.TextAlign = System.Windows.Forms.HorizontalAlignment.Center;
			this.columnHeader3.Width = 78;
			// 
			// bDownload
			// 
			this.bDownload.Anchor = ((System.Windows.Forms.AnchorStyles)((System.Windows.Forms.AnchorStyles.Bottom | System.Windows.Forms.AnchorStyles.Right)));
			this.bDownload.Enabled = false;
			this.bDownload.Location = new System.Drawing.Point(248, 350);
			this.bDownload.Name = "bDownload";
			this.bDownload.Size = new System.Drawing.Size(160, 23);
			this.bDownload.TabIndex = 6;
			this.bDownload.Text = "&Download File";
			this.bDownload.Click += new System.EventHandler(this.bDownload_Click);
			// 
			// label2
			// 
			this.label2.Location = new System.Drawing.Point(8, 112);
			this.label2.Name = "label2";
			this.label2.Size = new System.Drawing.Size(100, 16);
			this.label2.TabIndex = 7;
			this.label2.Text = "Remote Directory";
			// 
			// label3
			// 
			this.label3.Location = new System.Drawing.Point(8, 72);
			this.label3.Name = "label3";
			this.label3.Size = new System.Drawing.Size(100, 16);
			this.label3.TabIndex = 8;
			this.label3.Text = "Target URL";
			// 
			// pbProgress
			// 
			this.pbProgress.Dock = System.Windows.Forms.DockStyle.Bottom;
			this.pbProgress.Location = new System.Drawing.Point(0, 377);
			this.pbProgress.Name = "pbProgress";
			this.pbProgress.Size = new System.Drawing.Size(418, 23);
			this.pbProgress.TabIndex = 9;
			// 
			// cbxPathes
			// 
			this.cbxPathes.Anchor = ((System.Windows.Forms.AnchorStyles)(((System.Windows.Forms.AnchorStyles.Top | System.Windows.Forms.AnchorStyles.Left) 
				| System.Windows.Forms.AnchorStyles.Right)));
			this.cbxPathes.Location = new System.Drawing.Point(8, 136);
			this.cbxPathes.Name = "cbxPathes";
			this.cbxPathes.Size = new System.Drawing.Size(336, 21);
			this.cbxPathes.TabIndex = 10;
			this.cbxPathes.Text = "C:\\";
			this.cbxPathes.KeyDown += new System.Windows.Forms.KeyEventHandler(this.cbxPathes_KeyDown);
			// 
			// txtTarget
			// 
			this.txtTarget.Anchor = ((System.Windows.Forms.AnchorStyles)(((System.Windows.Forms.AnchorStyles.Top | System.Windows.Forms.AnchorStyles.Left) 
				| System.Windows.Forms.AnchorStyles.Right)));
			this.txtTarget.Enabled = false;
			this.txtTarget.Location = new System.Drawing.Point(8, 88);
			this.txtTarget.Name = "txtTarget";
			this.txtTarget.Size = new System.Drawing.Size(336, 20);
			this.txtTarget.TabIndex = 11;
			this.txtTarget.Text = "http://localhost:8099/bin";
			// 
			// button1
			// 
			this.button1.Anchor = ((System.Windows.Forms.AnchorStyles)((System.Windows.Forms.AnchorStyles.Top | System.Windows.Forms.AnchorStyles.Right)));
			this.button1.Location = new System.Drawing.Point(352, 88);
			this.button1.Name = "button1";
			this.button1.Size = new System.Drawing.Size(56, 23);
			this.button1.TabIndex = 12;
			this.button1.Text = "Change";
			this.button1.Click += new System.EventHandler(this.button1_Click);
			// 
			// Form1
			// 
			this.AutoScaleBaseSize = new System.Drawing.Size(5, 13);
			this.ClientSize = new System.Drawing.Size(418, 400);
			this.Controls.Add(this.button1);
			this.Controls.Add(this.txtTarget);
			this.Controls.Add(this.cbxPathes);
			this.Controls.Add(this.pbProgress);
			this.Controls.Add(this.label3);
			this.Controls.Add(this.label2);
			this.Controls.Add(this.bDownload);
			this.Controls.Add(this.lvFileNames);
			this.Controls.Add(this.bGetDirectory);
			this.Controls.Add(this.poweredByButton1);
			this.Icon = ((System.Drawing.Icon)(resources.GetObject("$this.Icon")));
			this.MaximizeBox = false;
			this.Name = "Form1";
			this.Text = "RemObjects SDK for .NET Client";
			this.Load += new System.EventHandler(this.Form1_Load);
			this.ResumeLayout(false);

		}
		#endregion

		IFileTransferService fFileTransfer = null;

		private string currentRemotePath;

		[STAThread]
		static void Main() 
		{
			Application.Run(new Form1());
		}

		
		private void Form1_Load(object sender, System.EventArgs e)
		{
			fFileTransfer = CoFileTransferService.Create(clientMessage, clientChannel);		
		}


		private void getFolderContents(String remotePath)
		{
			if (remotePath == "") return;

			if (remotePath.Substring(remotePath.Length - 1) != @"\")
				remotePath += @"\";

			currentRemotePath = remotePath;

			lvFileNames.BeginUpdate();
			try
			{
				// store previous path in combo
				if (!cbxPathes.Items.Contains(remotePath))
					cbxPathes.Items.Insert(cbxPathes.Items.Count, remotePath);
				// restrict combo with 10 items
				if (cbxPathes.Items.Count >= 11)
					cbxPathes.Items.RemoveAt(cbxPathes.Items.Count - 1);

				lvFileNames.Items.Clear();
				lvFileNames.Items.Add("..", 0);
				
				// read items
				string name;
				string size;
				string typename;
				TFileInfo[] files = fFileTransfer.GetDirectory(remotePath);
				foreach (TFileInfo file in files) 
				{	
					name = file.FileName;
					size = file.Size.ToString();					
					typename = file.TypeName;
					if (typename.ToLower() == "folder") size = "";

					ListViewItem li = new ListViewItem(new String[] { name, size, typename });

					if (file.TypeName.ToLower() == "folder")
						li.ImageIndex = 0;
					else
						li.ImageIndex = 1;

					lvFileNames.Items.Add(li);
				}
				
			}
				
			catch (Exception ex)
			{
				MessageBox.Show("The following exception occured:\n\n"+ex.Message);
			}
			
			finally
			{
				lvFileNames.Items[0].Selected = true;
				lvFileNames.EndUpdate();
			}
		}


		private void bGetDirectory_Click(object sender, System.EventArgs e)
		{
			getFolderContents(cbxPathes.Text);	
		}

		
		private void bDownload_Click(object sender, System.EventArgs e)
		{
			if (lvFileNames.SelectedItems.Count == 0) return;
			string fileToDownload = lvFileNames.SelectedItems[0].Text;
			try
			{
				saveDialog.FileName = fileToDownload;
				if (DialogResult.OK == saveDialog.ShowDialog())
				{
					string localFileName = saveDialog.FileName;
					FileStream writeStream = new FileStream(
						localFileName,
						FileMode.Create,
						FileAccess.Write
						);
					string remoteFileName = currentRemotePath + lvFileNames.SelectedItems[0].Text;
					fFileTransfer.ReadFile(remoteFileName).SaveToStream(writeStream);
					writeStream.Close();	
					if (DialogResult.Yes == MessageBox.Show("Download completed.\nDo you want to open file?", "Download", MessageBoxButtons.YesNo, MessageBoxIcon.Question))
						System.Diagnostics.Process.Start(localFileName);
					
				}
			}
			catch (Exception ex)
			{
				MessageBox.Show("The following exception occured:\n\n"+ex.Message);
			}
		}

		
		private void fClient_OnTransferStart(object aSender, RemObjects.SDK.TransferStartEventArgs ea)
		{
			bDownload.Enabled = false;
			bGetDirectory.Enabled = false;
			if (ea.TransferDirection == TransferDirection.Receive)
			{
				pbProgress.Maximum = (int)ea.Total;
				pbProgress.Value = 0;
			}
		}

		
		private void fClient_OnTransferProgress(object aSender, RemObjects.SDK.TransferProgressEventArgs ea)
		{
			if (ea.TransferDirection == TransferDirection.Receive)
			{
				pbProgress.Value = (int)ea.Current;
				//Thread.Sleep(200);
			}
		}

		
		private void fClient_OnTransferEnd(object aSender, RemObjects.SDK.TransferEndEventArgs ea)
		{
			bDownload.Enabled = true;
			bGetDirectory.Enabled = true;
			if (ea.TransferDirection == TransferDirection.Receive)
			{
				pbProgress.Value = 0;
			}
		}

		
		private void lvFileNames_DoubleClick(object sender, System.EventArgs e)
		{
			if (lvFileNames.SelectedItems.Count > 0)
			{ 
				ListViewItem li = lvFileNames.SelectedItems[0];
				if (li.ImageIndex == 0)//folder
				{
					if (li.Text == "..")
						cbxPathes.Text = getParentFolder(cbxPathes.Text);
					else
						cbxPathes.Text = stepToFolder(cbxPathes.Text, li.Text);

					getFolderContents(cbxPathes.Text);
				}
			}
		}

		
		private String getParentFolder(String path)
		{
			int pos = path.LastIndexOf(@"\");
			if (pos == -1) return path;
			return path.Substring(0, pos);
		}
        
		
		private String stepToFolder(String path, String foldername)
		{
			if (path.Substring(path.Length - 1) != @"\")
				return path + @"\" + foldername;
			else
				return path + foldername;
		}

		
		private void cbxPathes_KeyDown(object sender, System.Windows.Forms.KeyEventArgs e)
		{
			if (e.KeyCode == Keys.Enter)
				getFolderContents(cbxPathes.Text);
		}

		private void button1_Click(object sender, System.EventArgs e)
		{
			txtTarget.Enabled = !txtTarget.Enabled;
			if (txtTarget.Enabled) 
				button1.Text = "Apply";
			else 
			{
				button1.Text = "Change";
				clientChannel.TargetUrl = txtTarget.Text;
				fFileTransfer = CoFileTransferService.Create(clientMessage, clientChannel);
			}
		
		}

		private void lvFileNames_SelectedIndexChanged(object sender, System.EventArgs e)
		{
			bool bAllowDownload = false;
			if (lvFileNames.SelectedItems.Count > 0)
			{
				bAllowDownload = lvFileNames.SelectedItems[0].ImageIndex == 1;
			}
			bDownload.Enabled = bAllowDownload;
		}




	}
}
