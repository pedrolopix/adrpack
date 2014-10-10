using System;
using System.Data;
using System.Drawing;
using System.Collections;
using System.Windows.Forms;
using System.ComponentModel;
using RemObjects.SDK;
using RemObjects.SDK.Server;

namespace RemObjects.SDK.Samples.Sessions
{	
	public class Form1 : System.Windows.Forms.Form
	{
		#region Windows Form Designer Fields
		private RemObjects.SDK.PoweredByButton poweredByButton1;
		private RemObjects.SDK.Server.IpHttpServerChannel serverChannel;
    private RemObjects.SDK.BinMessage serverMessage;
    private RemObjects.SDK.Server.MemorySessionManager memorySessionManager;
		private System.Windows.Forms.TextBox tbSessionEvents;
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
			this.poweredByButton1 = new RemObjects.SDK.PoweredByButton();
			this.serverChannel = new RemObjects.SDK.Server.IpHttpServerChannel(this.components);
			this.serverMessage = new RemObjects.SDK.BinMessage();
			this.memorySessionManager = new RemObjects.SDK.Server.MemorySessionManager(this.components);
			this.tbSessionEvents = new System.Windows.Forms.TextBox();
			((System.ComponentModel.ISupportInitialize)(this.serverChannel)).BeginInit();
			this.SuspendLayout();
			// 
			// poweredByButton1
			// 
			this.poweredByButton1.ApplicationType = RemObjects.SDK.ApplicationType.Server;
			this.poweredByButton1.Cursor = System.Windows.Forms.Cursors.Hand;
			this.poweredByButton1.Location = new System.Drawing.Point(207, 14);
			this.poweredByButton1.Name = "poweredByButton1";
			this.poweredByButton1.Size = new System.Drawing.Size(212, 48);
			this.poweredByButton1.TabIndex = 0;
			// 
			// serverChannel
			// 
			this.serverChannel.Active = true;
			this.serverChannel.Dispatchers.Add(new RemObjects.SDK.Server.MessageDispatcher("bin", this.serverMessage));
			// 
			// serverChannel.HttpServer
			// 
			this.serverChannel.HttpServer.Port = 8099;
			this.serverChannel.HttpServer.ServerName = "RemObjects SDK for .NET HTTP Server/3.0";
			this.serverChannel.HttpServer.ValidateRequests = false;
			// 
			// memorySessionManager
			// 
			this.memorySessionManager.Timeout = 180;
			this.memorySessionManager.OnSessionDestroyed += new RemObjects.SDK.Server.SessionIDEventHandler(this.memorySessionManager_OnSessionDestroyed);
			this.memorySessionManager.OnSessionExpired += new RemObjects.SDK.Server.SessionEventHandler(this.memorySessionManager_OnSessionExpired);
			this.memorySessionManager.OnSessionCreated += new RemObjects.SDK.Server.SessionEventHandler(this.memorySessionManager_OnSessionCreated);
			// 
			// tbSessionEvents
			// 
			this.tbSessionEvents.Location = new System.Drawing.Point(10, 74);
			this.tbSessionEvents.Multiline = true;
			this.tbSessionEvents.Name = "tbSessionEvents";
			this.tbSessionEvents.Size = new System.Drawing.Size(606, 152);
			this.tbSessionEvents.TabIndex = 1;
			this.tbSessionEvents.Text = "Session Server Started...";
			// 
			// Form1
			// 
			this.AutoScaleBaseSize = new System.Drawing.Size(5, 13);
			this.ClientSize = new System.Drawing.Size(626, 237);
			this.Controls.Add(this.tbSessionEvents);
			this.Controls.Add(this.poweredByButton1);
			this.FormBorderStyle = System.Windows.Forms.FormBorderStyle.FixedDialog;
			this.Icon = ((System.Drawing.Icon)(resources.GetObject("$this.Icon")));
			this.MaximizeBox = false;
			this.MinimizeBox = false;
			this.Name = "Form1";
			this.Text = "RemObjects SDK for .NET Server";
			((System.ComponentModel.ISupportInitialize)(this.serverChannel)).EndInit();
			this.ResumeLayout(false);

		}
		#endregion

		[STAThread]
		static void Main() 
		{
			Application.Run(new Form1());
		}

		private void SyncLogString(string s)
		{
			tbSessionEvents.Text += (s + "\r\n");
		}

		private void LogString(string s)
		{
			Invoke(new StringDelegate(SyncLogString), new object[] {s});
		}

		private void memorySessionManager_OnSessionCreated(object aSender, RemObjects.SDK.Server.SessionEventArgs ea)
		{
      		LogString("Session "+ea.Session.SessionID.ToString().ToUpper()+" created");
		}

		private void memorySessionManager_OnSessionDestroyed(object aSender, RemObjects.SDK.Server.SessionIDEventArgs ea)
		{
			LogString("Session "+ea.SessionID.ToString().ToUpper()+" destroyed");
		}

		private void memorySessionManager_OnSessionExpired(object aSender, RemObjects.SDK.Server.SessionEventArgs ea)
		{
			LogString("Session "+ea.Session.SessionID.ToString().ToUpper()+" expired");
		}
	}
	/* 
	 * Need to move all of the other class definitions so that they appear after the form's class definition
	 * To avoid System.Resources.MissingManifestResourceException
	 */
	delegate void StringDelegate(string s);
}