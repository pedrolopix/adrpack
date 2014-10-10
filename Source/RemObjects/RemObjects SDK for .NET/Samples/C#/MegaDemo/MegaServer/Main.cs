using System;
using System.Drawing;
using System.Collections;
using System.ComponentModel;
using System.Windows.Forms;
using System.Data;
using RemObjects.SDK;
using RemObjects.SDK.Server;
                            
namespace MegaServer
{
	public class MainForm : System.Windows.Forms.Form
	{
		private System.ComponentModel.IContainer components;
		private RemObjects.SDK.BinMessage serverMessage;
		private RemObjects.SDK.Server.IpHttpServerChannel ipHttpServerChannel;
		private RemObjects.SDK.Server.IpTcpServerChannel ipTcpServerChannel;
		private RemObjects.SDK.PoweredByButton poweredByButton1;

		public MainForm()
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

		#region Windows Form Designer generated code
		private void InitializeComponent()
		{
			this.components = new System.ComponentModel.Container();
			System.Resources.ResourceManager resources = new System.Resources.ResourceManager(typeof(MainForm));
			this.serverMessage = new RemObjects.SDK.BinMessage();
			this.poweredByButton1 = new RemObjects.SDK.PoweredByButton();
			this.ipHttpServerChannel = new RemObjects.SDK.Server.IpHttpServerChannel(this.components);
			this.ipTcpServerChannel = new RemObjects.SDK.Server.IpTcpServerChannel(this.components);
			((System.ComponentModel.ISupportInitialize)(this.ipHttpServerChannel)).BeginInit();
			((System.ComponentModel.ISupportInitialize)(this.ipTcpServerChannel)).BeginInit();
			this.SuspendLayout();
			// 
			// serverMessage
			// 
			this.serverMessage.MaxDecompressedMessageSize = 52428800;
			this.serverMessage.MaxMessageSize = 52428800;
			// 
			// poweredByButton1
			// 
			this.poweredByButton1.ApplicationType = RemObjects.SDK.ApplicationType.Server;
			this.poweredByButton1.Cursor = System.Windows.Forms.Cursors.Hand;
			this.poweredByButton1.Location = new System.Drawing.Point(40, 8);
			this.poweredByButton1.Name = "poweredByButton1";
			this.poweredByButton1.Size = new System.Drawing.Size(212, 48);
			this.poweredByButton1.TabIndex = 0;
			// 
			// ipHttpServerChannel
			// 
			this.ipHttpServerChannel.Active = true;
			this.ipHttpServerChannel.Dispatchers.Add(new RemObjects.SDK.Server.MessageDispatcher("bin", this.serverMessage));
			// 
			// ipHttpServerChannel.HttpServer
			// 
			this.ipHttpServerChannel.HttpServer.Port = 8099;
			this.ipHttpServerChannel.HttpServer.ServerName = "RemObjects SDK for .NET HTTP Server/3.0";
			this.ipHttpServerChannel.HttpServer.ValidateRequests = false;
			this.ipHttpServerChannel.SecurityOptions.EnforceSecurity = false;
			// 
			// ipTcpServerChannel
			// 
			this.ipTcpServerChannel.Active = true;
			this.ipTcpServerChannel.Dispatchers.Add(new RemObjects.SDK.Server.MessageDispatcher("bin", this.serverMessage));
			this.ipTcpServerChannel.SecurityOptions.EnforceSecurity = false;
			// 
			// ipTcpServerChannel.TcpServer
			// 
			this.ipTcpServerChannel.TcpServer.Port = 8090;
			// 
			// MainForm
			// 
			this.AutoScaleBaseSize = new System.Drawing.Size(5, 13);
			this.ClientSize = new System.Drawing.Size(292, 69);
			this.Controls.Add(this.poweredByButton1);
			this.Icon = ((System.Drawing.Icon)(resources.GetObject("$this.Icon")));
			this.Name = "MainForm";
			this.Text = "RemObjects SDK for .NET Mega Server";
			((System.ComponentModel.ISupportInitialize)(this.ipHttpServerChannel)).EndInit();
			((System.ComponentModel.ISupportInitialize)(this.ipTcpServerChannel)).EndInit();
			this.ResumeLayout(false);

		}
		#endregion

		[STAThread]
		static void Main() 
		{
			try
			{
				Application.Run(new MainForm());
			}
			catch (Exception e)
			{
				MessageBox.Show(e.Message);
			}
		}
	}
}
