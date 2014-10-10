using System;
using System.Drawing;
using System.Collections;
using System.ComponentModel;
using System.Windows.Forms;
using System.Data;

namespace WindowsApplication1
{
	public class Form1 : System.Windows.Forms.Form
	{
		#region Windows Form Deisgner Fields
		private RemObjects.SDK.PoweredByButton poweredByButton1;
		private RemObjects.SDK.Server.IpHttpServerChannel serverChannel;
		private RemObjects.SDK.BinMessage serverMessage;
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
			((System.ComponentModel.ISupportInitialize)(this.serverChannel)).BeginInit();
			this.SuspendLayout();
			// 
			// poweredByButton1
			// 
			this.poweredByButton1.ApplicationType = RemObjects.SDK.ApplicationType.Server;
			this.poweredByButton1.Cursor = System.Windows.Forms.Cursors.Hand;
			this.poweredByButton1.Location = new System.Drawing.Point(40, 14);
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
			// Form1
			// 
			this.AutoScaleBaseSize = new System.Drawing.Size(5, 13);
			this.ClientSize = new System.Drawing.Size(292, 77);
			this.Controls.Add(this.poweredByButton1);
			this.Icon = ((System.Drawing.Icon)(resources.GetObject("$this.Icon")));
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
	}
}
