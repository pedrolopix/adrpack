using System;
using System.Drawing;
using System.Collections;
using System.ComponentModel;
using System.Windows.Forms;
using System.Data;

namespace ChatServer
{
	/// <summary>
	/// Summary description for Form1.
	/// </summary>
	public class Form1 : System.Windows.Forms.Form
	{
		private System.ComponentModel.IContainer components;
		private RemObjects.SDK.PoweredByButton poweredByButton1;
		private RemObjects.SDK.Server.MemorySessionManager memorySessionManager;
		private RemObjects.SDK.Server.MemoryMessageQueueManager memoryMessageQueueManager;
		private RemObjects.SDK.BinMessage binMessage;
		private RemObjects.SDK.Server.IpHttpServerChannel serverChannel;
		private RemObjects.SDK.Server.EventSinkManager eventSinkManager;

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

		/// <summary>
		/// Clean up any resources being used.
		/// </summary>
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

		#region Windows Form Designer generated code
		/// <summary>
		/// Required method for Designer support - do not modify
		/// the contents of this method with the code editor.
		/// </summary>
		private void InitializeComponent()
		{
			this.components = new System.ComponentModel.Container();
			System.Resources.ResourceManager resources = new System.Resources.ResourceManager(typeof(Form1));
			this.memorySessionManager = new RemObjects.SDK.Server.MemorySessionManager(this.components);
			this.memoryMessageQueueManager = new RemObjects.SDK.Server.MemoryMessageQueueManager();
			this.binMessage = new RemObjects.SDK.BinMessage();
			this.eventSinkManager = new RemObjects.SDK.Server.EventSinkManager();
			this.poweredByButton1 = new RemObjects.SDK.PoweredByButton();
			this.serverChannel = new RemObjects.SDK.Server.IpHttpServerChannel(this.components);
			((System.ComponentModel.ISupportInitialize)(this.serverChannel)).BeginInit();
			this.SuspendLayout();
			// 
			// eventSinkManager
			// 
			this.eventSinkManager.Message = this.binMessage;
			// 
			// poweredByButton1
			// 
			this.poweredByButton1.ApplicationType = RemObjects.SDK.ApplicationType.Server;
			this.poweredByButton1.Cursor = System.Windows.Forms.Cursors.Hand;
			this.poweredByButton1.Location = new System.Drawing.Point(62, 18);
			this.poweredByButton1.Name = "poweredByButton1";
			this.poweredByButton1.Size = new System.Drawing.Size(212, 48);
			this.poweredByButton1.TabIndex = 0;
			this.poweredByButton1.Text = "poweredByButton1";
			// 
			// serverChannel
			// 
			this.serverChannel.Active = true;
			this.serverChannel.Dispatchers.Add(new RemObjects.SDK.Server.MessageDispatcher("bin", this.binMessage));
			// 
			// xserverChannel.HttpServer
			// 
			this.serverChannel.HttpServer.Port = 8099;
			this.serverChannel.HttpServer.ServerName = "RemObjects SDK for .NET HTTP Server/3.0";
			this.serverChannel.HttpServer.ValidateRequests = false;
			// 
			// Form1
			// 
			this.AutoScaleBaseSize = new System.Drawing.Size(5, 13);
			this.ClientSize = new System.Drawing.Size(336, 85);
			this.Controls.Add(this.poweredByButton1);
			this.Icon = ((System.Drawing.Icon)(resources.GetObject("$this.Icon")));
			this.Name = "Form1";
			this.Text = "RemObjects SDK for .NET - Chat Server";
			((System.ComponentModel.ISupportInitialize)(this.serverChannel)).EndInit();
			this.ResumeLayout(false);

		}
		#endregion

		/// <summary>
		/// The main entry point for the application.
		/// </summary>
		[STAThread]
		static void Main() 
		{
			Application.Run(new Form1());
		}
	}
}
