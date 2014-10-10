using System;
using System.Data;
using System.Drawing;
using System.Collections;
using System.Windows.Forms;
using System.ComponentModel;
using RemObjects.SDK;
using RemObjects.SDK.Server;
using System.IO;
using System.Reflection;

namespace Modular_Server
{
	public class Form1 : System.Windows.Forms.Form
	{
		#region Windows Form Designer
		#region Windows Form Designer Fields
		private RemObjects.SDK.PoweredByButton poweredByButton;
		private RemObjects.SDK.Server.IpHttpServerChannel serverChannel;
		private RemObjects.SDK.BinMessage message;
		private System.Windows.Forms.GroupBox gbLog;
		private System.Windows.Forms.TextBox txtLog;
		private System.Windows.Forms.Button btnLoadAllModules;
		private System.Windows.Forms.Button btnLoadOne;
		private System.Windows.Forms.OpenFileDialog openFileDialog;
		private System.ComponentModel.IContainer components;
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
			this.poweredByButton = new RemObjects.SDK.PoweredByButton();
			this.serverChannel = new RemObjects.SDK.Server.IpHttpServerChannel(this.components);
			this.message = new RemObjects.SDK.BinMessage();
			this.txtLog = new System.Windows.Forms.TextBox();
			this.gbLog = new System.Windows.Forms.GroupBox();
			this.btnLoadAllModules = new System.Windows.Forms.Button();
			this.btnLoadOne = new System.Windows.Forms.Button();
			this.openFileDialog = new System.Windows.Forms.OpenFileDialog();
			((System.ComponentModel.ISupportInitialize)(this.serverChannel)).BeginInit();
			this.gbLog.SuspendLayout();
			this.SuspendLayout();
			// 
			// poweredByButton
			// 
			this.poweredByButton.ApplicationType = RemObjects.SDK.ApplicationType.Server;
			this.poweredByButton.Cursor = System.Windows.Forms.Cursors.Hand;
			this.poweredByButton.Location = new System.Drawing.Point(8, 8);
			this.poweredByButton.Name = "poweredByButton";
			this.poweredByButton.Size = new System.Drawing.Size(212, 48);
			this.poweredByButton.TabIndex = 0;
			// 
			// serverChannel
			// 
			this.serverChannel.Active = true;
			this.serverChannel.Dispatchers.Add(new RemObjects.SDK.Server.MessageDispatcher("bin", this.message));
			// 
			// serverChannel.HttpServer
			// 
			this.serverChannel.HttpServer.Port = 8099;
			this.serverChannel.HttpServer.ServerName = "RemObjects SDK for .NET HTTP Server/4.0";
			this.serverChannel.HttpServer.ValidateRequests = false;
			// 
			// txtLog
			// 
			this.txtLog.BorderStyle = System.Windows.Forms.BorderStyle.None;
			this.txtLog.Dock = System.Windows.Forms.DockStyle.Fill;
			this.txtLog.Location = new System.Drawing.Point(3, 16);
			this.txtLog.Multiline = true;
			this.txtLog.Name = "txtLog";
			this.txtLog.ScrollBars = System.Windows.Forms.ScrollBars.Both;
			this.txtLog.Size = new System.Drawing.Size(482, 173);
			this.txtLog.TabIndex = 1;
			this.txtLog.Text = "";
			// 
			// gbLog
			// 
			this.gbLog.Anchor = ((System.Windows.Forms.AnchorStyles)((((System.Windows.Forms.AnchorStyles.Top | System.Windows.Forms.AnchorStyles.Bottom) 
				| System.Windows.Forms.AnchorStyles.Left) 
				| System.Windows.Forms.AnchorStyles.Right)));
			this.gbLog.Controls.Add(this.txtLog);
			this.gbLog.Location = new System.Drawing.Point(8, 64);
			this.gbLog.Name = "gbLog";
			this.gbLog.Size = new System.Drawing.Size(488, 192);
			this.gbLog.TabIndex = 2;
			this.gbLog.TabStop = false;
			this.gbLog.Text = "Log";
			// 
			// btnLoadAllModules
			// 
			this.btnLoadAllModules.Location = new System.Drawing.Point(264, 16);
			this.btnLoadAllModules.Name = "btnLoadAllModules";
			this.btnLoadAllModules.Size = new System.Drawing.Size(104, 23);
			this.btnLoadAllModules.TabIndex = 3;
			this.btnLoadAllModules.Text = "Load all modules";
			this.btnLoadAllModules.Click += new System.EventHandler(this.btnLoadAllModules_Click);
			// 
			// btnLoadOne
			// 
			this.btnLoadOne.Location = new System.Drawing.Point(381, 16);
			this.btnLoadOne.Name = "btnLoadOne";
			this.btnLoadOne.Size = new System.Drawing.Size(115, 23);
			this.btnLoadOne.TabIndex = 4;
			this.btnLoadOne.Text = "Load one module...";
			this.btnLoadOne.Click += new System.EventHandler(this.btnLoadOne_Click);
			// 
			// openFileDialog
			// 
			this.openFileDialog.DefaultExt = "*.dll";
			this.openFileDialog.Filter = "Library|*.dll|All files|*.*";
			// 
			// Form1
			// 
			this.AutoScaleBaseSize = new System.Drawing.Size(5, 13);
			this.ClientSize = new System.Drawing.Size(504, 262);
			this.Controls.Add(this.btnLoadOne);
			this.Controls.Add(this.btnLoadAllModules);
			this.Controls.Add(this.gbLog);
			this.Controls.Add(this.poweredByButton);
			this.FormBorderStyle = System.Windows.Forms.FormBorderStyle.FixedSingle;
			this.Icon = ((System.Drawing.Icon)(resources.GetObject("$this.Icon")));
			this.Name = "Form1";
			this.StartPosition = System.Windows.Forms.FormStartPosition.CenterScreen;
			this.Text = "RemObjects SDK for .NET Server";
			this.Load += new System.EventHandler(this.Form1_Load);
			((System.ComponentModel.ISupportInitialize)(this.serverChannel)).EndInit();
			this.gbLog.ResumeLayout(false);
			this.ResumeLayout(false);

		}
		#endregion
		#endregion

		[STAThread]
		static void Main()
		{
			Application.Run(new Form1());
		}

		private void LoadLibrary(string fileName)
		{
			string shortFileName = new FileInfo(fileName).Name;
			txtLog.Text += "Trying to load library '" + shortFileName + "'..." + Environment.NewLine; 
			try
			{
				Assembly.LoadFile(fileName);
				txtLog.Text += "Library '" + shortFileName + "' has been loaded successfully." + Environment.NewLine;
				txtLog.Text += "----------------------" + Environment.NewLine;        
			}
			catch(Exception ex)
			{
				txtLog.Text += "Error during loading library '" + shortFileName + "'." + ex.Message + Environment.NewLine;
				txtLog.Text += "----------------------" + Environment.NewLine;        
			}
		}

		private void LoadLibraries()
		{
			// Get executable folder.
			String currentDirectory = Path.GetDirectoryName(typeof(Form1).Assembly.Location);
			foreach (String fileName in Directory.GetFiles(currentDirectory, "*Library.dll"))
			{
				LoadLibrary(fileName);					
			}
		}

		private void Form1_Load(object sender, System.EventArgs e)
		{
			
		}

		private void btnLoadAllModules_Click(object sender, System.EventArgs e)
		{
			LoadLibraries();
		}

		private void btnLoadOne_Click(object sender, System.EventArgs e)
		{
			if (DialogResult.OK == openFileDialog.ShowDialog())
			{
				LoadLibrary(openFileDialog.FileName);
			}
		}		
	}
}
