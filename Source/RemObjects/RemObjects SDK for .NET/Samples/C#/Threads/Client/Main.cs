using System;
using System.Data;
using System.Drawing;
using System.Collections;
using System.Windows.Forms;
using System.ComponentModel;
using RemObjects.SDK;
using System.Threading;
using ThreadServer.Namespace;

namespace ThreadClient
{
	public class Form1 : System.Windows.Forms.Form
	{
		#region Windows Form Designer Fields
		private RemObjects.SDK.PoweredByButton poweredByButton1;
		private System.Windows.Forms.Button bStart;
		private System.Windows.Forms.NumericUpDown nudThreadCount;
		private System.Windows.Forms.Label label1;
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
			System.Resources.ResourceManager resources = new System.Resources.ResourceManager(typeof(Form1));
			this.poweredByButton1 = new RemObjects.SDK.PoweredByButton();
			this.bStart = new System.Windows.Forms.Button();
			this.nudThreadCount = new System.Windows.Forms.NumericUpDown();
			this.label1 = new System.Windows.Forms.Label();
			((System.ComponentModel.ISupportInitialize)(this.nudThreadCount)).BeginInit();
			this.SuspendLayout();
			// 
			// poweredByButton1
			// 
			this.poweredByButton1.ApplicationType = RemObjects.SDK.ApplicationType.Client;
			this.poweredByButton1.Cursor = System.Windows.Forms.Cursors.Hand;
			this.poweredByButton1.Location = new System.Drawing.Point(40, 14);
			this.poweredByButton1.Name = "poweredByButton1";
			this.poweredByButton1.Size = new System.Drawing.Size(212, 48);
			this.poweredByButton1.TabIndex = 0;
			// 
			// bStart
			// 
			this.bStart.Location = new System.Drawing.Point(176, 77);
			this.bStart.Name = "bStart";
			this.bStart.TabIndex = 1;
			this.bStart.Text = "Start";
			this.bStart.Click += new System.EventHandler(this.bStart_Click);
			// 
			// nudThreadCount
			// 
			this.nudThreadCount.Location = new System.Drawing.Point(95, 78);
			this.nudThreadCount.Minimum = new System.Decimal(new int[] {
																		   1,
																		   0,
																		   0,
																		   0});
			this.nudThreadCount.Name = "nudThreadCount";
			this.nudThreadCount.Size = new System.Drawing.Size(56, 20);
			this.nudThreadCount.TabIndex = 2;
			this.nudThreadCount.Value = new System.Decimal(new int[] {
																		 3,
																		 0,
																		 0,
																		 0});
			// 
			// label1
			// 
			this.label1.Location = new System.Drawing.Point(16, 80);
			this.label1.Name = "label1";
			this.label1.Size = new System.Drawing.Size(80, 16);
			this.label1.TabIndex = 3;
			this.label1.Text = "Thread Count:";
			// 
			// Form1
			// 
			this.AutoScaleBaseSize = new System.Drawing.Size(5, 13);
			this.ClientSize = new System.Drawing.Size(292, 117);
			this.Controls.Add(this.label1);
			this.Controls.Add(this.nudThreadCount);
			this.Controls.Add(this.bStart);
			this.Controls.Add(this.poweredByButton1);
			this.Icon = ((System.Drawing.Icon)(resources.GetObject("$this.Icon")));
			this.Name = "Form1";
			this.Text = "RemObjects SDK for .NET Client";
			((System.ComponentModel.ISupportInitialize)(this.nudThreadCount)).EndInit();
			this.ResumeLayout(false);

		}
		#endregion

		[STAThread]
		static void Main() 
		{
			Application.Run(new Form1());
		}

		static Random delaygenerator = new Random();

		static void ThreadRequest()
		{
			RemObjects.SDK.BinMessage tempMessage = new RemObjects.SDK.BinMessage();
			RemObjects.SDK.IpHttpClientChannel tempChannel = new RemObjects.SDK.IpHttpClientChannel();
			
			tempChannel.TargetUrl = "http://localhost:8099/BIN";

			IThreadServerService service = CoThreadServerService.Create(tempMessage, tempChannel);
				
			int delay = delaygenerator.Next(1000, 4000);
			MessageBox.Show(service.DoSomethingLong(delay));
		}

		private void bStart_Click(object sender, System.EventArgs e)
		{
			int i = 0;

			for (i=1; i<=nudThreadCount.Value; i++) 
			{
				new Thread(new ThreadStart(ThreadRequest)).Start();		
			}
		}
	}
}
