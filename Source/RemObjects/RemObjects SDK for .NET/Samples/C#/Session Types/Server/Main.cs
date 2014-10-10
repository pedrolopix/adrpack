using System;
using System.Data;
using System.Drawing;
using System.Collections;
using System.Windows.Forms;
using System.ComponentModel;
using RemObjects.SDK;
using RemObjects.SDK.Server;

namespace SessionTypes
{
	public class MainForm : System.Windows.Forms.Form
	{
		#region Windows Form Designer
		#region Windows Form Designer Fields
		private RemObjects.SDK.PoweredByButton poweredByButton;
		private RemObjects.SDK.Server.IpHttpServerChannel serverChannel;
		private RemObjects.SDK.BinMessage message;
		private System.Windows.Forms.TextBox txtLog;
		private System.Windows.Forms.GroupBox gbSessions;
		private System.Windows.Forms.RadioButton rbMemorySessionManager;
		public RemObjects.SDK.Server.MemorySessionManager memorySessionManager;
		private System.Windows.Forms.RadioButton rbMasterServerSessionManager;
		private System.Windows.Forms.Label lblInfo;
		private RemObjects.SDK.Server.MasterServerSessionManager masterServerSessionManager;
		private System.Windows.Forms.RadioButton rbCustomSessionManager;
		private System.Windows.Forms.Button btnConfigDB;
		private RemObjects.SDK.IpTcpClientChannel ipTcpClientChannel;
		private System.ComponentModel.IContainer components;
		#endregion

		#region Windows Form Designer Creation & Cleanup
		public MainForm()
		{
			//
			// Required for Windows Form Designer support
			//
			InitializeComponent();

			this.customSessionManager = new CustomSessionManager();
			this.customSessionManager.OnSessionDestroyed += new RemObjects.SDK.Server.SessionIDEventHandler(this.SessionDestroyed);
			this.customSessionManager.OnSessionExpired += new RemObjects.SDK.Server.SessionEventHandler(this.SessionExpired);
			this.customSessionManager.OnSessionCreated += new RemObjects.SDK.Server.SessionEventHandler(this.SessionCreated);
			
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
			System.Resources.ResourceManager resources = new System.Resources.ResourceManager(typeof(MainForm));
			this.poweredByButton = new RemObjects.SDK.PoweredByButton();
			this.serverChannel = new RemObjects.SDK.Server.IpHttpServerChannel(this.components);
			this.message = new RemObjects.SDK.BinMessage();
			this.txtLog = new System.Windows.Forms.TextBox();
			this.gbSessions = new System.Windows.Forms.GroupBox();
			this.rbCustomSessionManager = new System.Windows.Forms.RadioButton();
			this.rbMasterServerSessionManager = new System.Windows.Forms.RadioButton();
			this.rbMemorySessionManager = new System.Windows.Forms.RadioButton();
			this.btnConfigDB = new System.Windows.Forms.Button();
			this.memorySessionManager = new RemObjects.SDK.Server.MemorySessionManager(this.components);
			this.lblInfo = new System.Windows.Forms.Label();
			this.masterServerSessionManager = new RemObjects.SDK.Server.MasterServerSessionManager(this.components);
			this.ipTcpClientChannel = new RemObjects.SDK.IpTcpClientChannel();
			((System.ComponentModel.ISupportInitialize)(this.serverChannel)).BeginInit();
			this.gbSessions.SuspendLayout();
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
			this.txtLog.Anchor = ((System.Windows.Forms.AnchorStyles)((((System.Windows.Forms.AnchorStyles.Top | System.Windows.Forms.AnchorStyles.Bottom) 
				| System.Windows.Forms.AnchorStyles.Left) 
				| System.Windows.Forms.AnchorStyles.Right)));
			this.txtLog.Location = new System.Drawing.Point(8, 168);
			this.txtLog.Multiline = true;
			this.txtLog.Name = "txtLog";
			this.txtLog.ScrollBars = System.Windows.Forms.ScrollBars.Both;
			this.txtLog.Size = new System.Drawing.Size(544, 208);
			this.txtLog.TabIndex = 1;
			this.txtLog.Text = "";
			// 
			// gbSessions
			// 
			this.gbSessions.Controls.Add(this.rbCustomSessionManager);
			this.gbSessions.Controls.Add(this.rbMasterServerSessionManager);
			this.gbSessions.Controls.Add(this.rbMemorySessionManager);
			this.gbSessions.Controls.Add(this.btnConfigDB);
			this.gbSessions.Location = new System.Drawing.Point(8, 64);
			this.gbSessions.Name = "gbSessions";
			this.gbSessions.Size = new System.Drawing.Size(272, 96);
			this.gbSessions.TabIndex = 2;
			this.gbSessions.TabStop = false;
			this.gbSessions.Text = "Sessions";
			// 
			// rbCustomSessionManager
			// 
			this.rbCustomSessionManager.Location = new System.Drawing.Point(8, 64);
			this.rbCustomSessionManager.Name = "rbCustomSessionManager";
			this.rbCustomSessionManager.Size = new System.Drawing.Size(152, 24);
			this.rbCustomSessionManager.TabIndex = 2;
			this.rbCustomSessionManager.Text = "Custom Session Manager";
			this.rbCustomSessionManager.CheckedChanged += new System.EventHandler(this.rbCustomSessionManager_CheckedChanged);
			// 
			// rbMasterServerSessionManager
			// 
			this.rbMasterServerSessionManager.Location = new System.Drawing.Point(8, 40);
			this.rbMasterServerSessionManager.Name = "rbMasterServerSessionManager";
			this.rbMasterServerSessionManager.Size = new System.Drawing.Size(184, 24);
			this.rbMasterServerSessionManager.TabIndex = 1;
			this.rbMasterServerSessionManager.Text = "Master Server Session Manager";
			this.rbMasterServerSessionManager.CheckedChanged += new System.EventHandler(this.rbMasterServerSessionManager_CheckedChanged);
			// 
			// rbMemorySessionManager
			// 
			this.rbMemorySessionManager.Checked = true;
			this.rbMemorySessionManager.Location = new System.Drawing.Point(8, 16);
			this.rbMemorySessionManager.Name = "rbMemorySessionManager";
			this.rbMemorySessionManager.Size = new System.Drawing.Size(160, 24);
			this.rbMemorySessionManager.TabIndex = 0;
			this.rbMemorySessionManager.TabStop = true;
			this.rbMemorySessionManager.Text = "Memory Session Manager";
			this.rbMemorySessionManager.CheckedChanged += new System.EventHandler(this.rbMemorySessionManager_CheckedChanged);
			// 
			// btnConfigDB
			// 
			this.btnConfigDB.Location = new System.Drawing.Point(184, 64);
			this.btnConfigDB.Name = "btnConfigDB";
			this.btnConfigDB.TabIndex = 4;
			this.btnConfigDB.Text = "Config DB";
			this.btnConfigDB.Click += new System.EventHandler(this.btnConfigDB_Click);
			// 
			// memorySessionManager
			// 
			this.memorySessionManager.Timeout = 600000;
			this.memorySessionManager.OnSessionDestroyed += new RemObjects.SDK.Server.SessionIDEventHandler(this.SessionDestroyed);
			this.memorySessionManager.OnSessionExpired += new RemObjects.SDK.Server.SessionEventHandler(this.SessionExpired);
			this.memorySessionManager.OnSessionCreated += new RemObjects.SDK.Server.SessionEventHandler(this.SessionCreated);
			// 
			// lblInfo
			// 
			this.lblInfo.Anchor = ((System.Windows.Forms.AnchorStyles)(((System.Windows.Forms.AnchorStyles.Top | System.Windows.Forms.AnchorStyles.Left) 
				| System.Windows.Forms.AnchorStyles.Right)));
			this.lblInfo.Location = new System.Drawing.Point(288, 72);
			this.lblInfo.Name = "lblInfo";
			this.lblInfo.Size = new System.Drawing.Size(264, 88);
			this.lblInfo.TabIndex = 3;
			this.lblInfo.Text = "lblInfo";
			// 
			// masterServerSessionManager
			// 
			this.masterServerSessionManager.Channel = this.ipTcpClientChannel;
			this.masterServerSessionManager.OnSessionDestroyed += new RemObjects.SDK.Server.SessionIDEventHandler(this.SessionDestroyed);
			this.masterServerSessionManager.OnSessionExpired += new RemObjects.SDK.Server.SessionEventHandler(this.SessionExpired);
			this.masterServerSessionManager.OnSessionCreated += new RemObjects.SDK.Server.SessionEventHandler(this.SessionCreated);
			// 
			// ipTcpClientChannel
			// 
			this.ipTcpClientChannel.TimeoutEnabled = false;
			// 
			// MainForm
			// 
			this.AutoScaleBaseSize = new System.Drawing.Size(5, 13);
			this.ClientSize = new System.Drawing.Size(560, 382);
			this.Controls.Add(this.lblInfo);
			this.Controls.Add(this.gbSessions);
			this.Controls.Add(this.txtLog);
			this.Controls.Add(this.poweredByButton);
			this.Icon = ((System.Drawing.Icon)(resources.GetObject("$this.Icon")));
			this.Name = "MainForm";
			this.Text = "RemObjects SDK for .NET Server";
			this.Load += new System.EventHandler(this.MainForm_Load);
			((System.ComponentModel.ISupportInitialize)(this.serverChannel)).EndInit();
			this.gbSessions.ResumeLayout(false);
			this.ResumeLayout(false);

		}
		#endregion
		#endregion

		static public MainForm globalMainForm = null; 
		public SessionManager currentSessionManager;
		private CustomSessionManager customSessionManager = null;
		

		[STAThread]
		static void Main()
		{
			globalMainForm = new MainForm();
			Application.Run(globalMainForm);
		}

		delegate void AddLogCallback(string message);
		public void addToLog(string message)
		{
			if (txtLog.InvokeRequired)
			{
				AddLogCallback cb = new AddLogCallback(addToLog);
				this.Invoke(cb, new object[] { message });
			}
			else
			{
				message = DateTime.Now.ToLongTimeString() + ": "+ message;
				txtLog.Text += message + Environment.NewLine;
				txtLog.SelectionStart = txtLog.Text.Length;
				txtLog.ScrollToCaret();
			}

		}

		private void rbMemorySessionManager_CheckedChanged(object sender, System.EventArgs e)
		{
			if (rbMemorySessionManager.Checked)
			{

				SessionManager.RegisterSessionManager(memorySessionManager);
				currentSessionManager = memorySessionManager;
				lblInfo.Text = 
					"Stores session data in local memory within the application server. " +
					"This provides fast access, but does not persist session " +
					"information when the server is restarted. Also, common session " +
					"data cannot be shared by a server farm.";
			}

		}

		private void rbMasterServerSessionManager_CheckedChanged(object sender, System.EventArgs e)
		{
			if (rbMasterServerSessionManager.Checked)
			{
				SessionManager.RegisterSessionManager(masterServerSessionManager);
				currentSessionManager = masterServerSessionManager;
				lblInfo.Text = 
					"Stores session data in a precompiled mini database server provided with" +
					"RemObjects SDK (the Master Server). Provides the same benefits " +
					"as the database session managers, without the need to manually maintain a " +
					"database or database server." + Environment.NewLine +
					@"Demands started '...\RemObjects SDK for Delphi\Bin\ROMasterServer.exe'";
			}
		}

		private void SessionCreated(object aSender, RemObjects.SDK.Server.SessionEventArgs ea)
		{
			

			addToLog(String.Format("{0}: Session '{1}' created.", 
				currentSessionManager.GetType().Name, 
				ea.Session.SessionID.ToString()
				)
			);
		}

		private void SessionExpired(object aSender, RemObjects.SDK.Server.SessionEventArgs ea)
		{
			
			addToLog(
				String.Format(
					"{0}: Session '{1}' expired!", 
					currentSessionManager.GetType().Name, 
					ea.Session.SessionID.ToString()
				)
			);
		}

		private void SessionDestroyed(object aSender, RemObjects.SDK.Server.SessionIDEventArgs ea)
		{
			addToLog(String.Format("{0}: Session '{1}' destroyed.", currentSessionManager.GetType().Name, ea.SessionID.ToString()));
		}

		private void MainForm_Load(object sender, System.EventArgs e)
		{
			rbMemorySessionManager.Checked = true;
			rbMemorySessionManager_CheckedChanged(this, null);
			rbCustomSessionManager.Enabled = ! customSessionManager.NeedDBUpdate();
			btnConfigDB.Enabled = ! rbCustomSessionManager.Enabled;
		}

		
		private void rbCustomSessionManager_CheckedChanged(object sender, System.EventArgs e)
		{
			if (rbCustomSessionManager.Checked)
			{
				SessionManager.RegisterSessionManager(customSessionManager);
				currentSessionManager = customSessionManager;
				lblInfo.Text = 
					"Our custom session manager that used Nortwind database for storing session data.\n" +
					"Demands Sessions table in Nortwind database";
			}
		}

		private void btnConfigDB_Click(object sender, System.EventArgs e)
		{
			customSessionManager.DoUpdate();
			rbCustomSessionManager.Enabled = ! customSessionManager.NeedDBUpdate();
			btnConfigDB.Enabled = !rbCustomSessionManager.Enabled;
		}


	}
}
