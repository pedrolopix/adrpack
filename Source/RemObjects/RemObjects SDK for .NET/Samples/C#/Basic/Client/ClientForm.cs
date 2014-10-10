using System;
using System.Drawing;
using System.Collections;
using System.ComponentModel;
using System.Windows.Forms;
using System.Data;
using BasicLibrary.Namespace;
using RemObjects.SDK.Types;

namespace BasicClient
{
	/// <summary>
	/// Summary description for Form1.
	/// </summary>
	public class ClientForm : System.Windows.Forms.Form
	{
		private System.Windows.Forms.GroupBox groupBox1;
		private System.Windows.Forms.GroupBox groupBox2;
		private System.Windows.Forms.GroupBox groupBox3;
		private RemObjects.SDK.PoweredByButton poweredByButton1;
		private System.Windows.Forms.Label label1;
		private System.Windows.Forms.Label label2;
		private System.Windows.Forms.Button bEchoTypes;
		private System.Windows.Forms.Button bSum;
		private System.Windows.Forms.Button bGetServerTime;
		/// <summary>
		/// Required designer variable.
		/// </summary>
		private System.ComponentModel.Container components = null;
		private System.Windows.Forms.NumericUpDown nudA;
		private System.Windows.Forms.NumericUpDown nudB;
		private RemObjects.SDK.WinInetHttpClientChannel clientChannel;
		private RemObjects.SDK.BinMessage clientMessage;

		// Check the ClientForm's constructor
		private IBasicService BasicService = null;

		public ClientForm()
		{
			//
			// Required for Windows Form Designer support
			//
			InitializeComponent();

			// We create a proxy that will allow us to access the remote service
			// using binary messaging over a WinINet HTTP channel
			BasicService = CoBasicService.Create(clientMessage, clientChannel);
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
			System.Resources.ResourceManager resources = new System.Resources.ResourceManager(typeof(ClientForm));
			this.groupBox1 = new System.Windows.Forms.GroupBox();
			this.nudB = new System.Windows.Forms.NumericUpDown();
			this.nudA = new System.Windows.Forms.NumericUpDown();
			this.bSum = new System.Windows.Forms.Button();
			this.label2 = new System.Windows.Forms.Label();
			this.label1 = new System.Windows.Forms.Label();
			this.groupBox2 = new System.Windows.Forms.GroupBox();
			this.bEchoTypes = new System.Windows.Forms.Button();
			this.groupBox3 = new System.Windows.Forms.GroupBox();
			this.bGetServerTime = new System.Windows.Forms.Button();
			this.poweredByButton1 = new RemObjects.SDK.PoweredByButton();
			this.clientChannel = new RemObjects.SDK.WinInetHttpClientChannel();
			this.clientMessage = new RemObjects.SDK.BinMessage();
			this.groupBox1.SuspendLayout();
			((System.ComponentModel.ISupportInitialize)(this.nudB)).BeginInit();
			((System.ComponentModel.ISupportInitialize)(this.nudA)).BeginInit();
			this.groupBox2.SuspendLayout();
			this.groupBox3.SuspendLayout();
			this.SuspendLayout();
			// 
			// groupBox1
			// 
			this.groupBox1.Controls.Add(this.nudB);
			this.groupBox1.Controls.Add(this.nudA);
			this.groupBox1.Controls.Add(this.bSum);
			this.groupBox1.Controls.Add(this.label2);
			this.groupBox1.Controls.Add(this.label1);
			this.groupBox1.Location = new System.Drawing.Point(8, 73);
			this.groupBox1.Name = "groupBox1";
			this.groupBox1.Size = new System.Drawing.Size(184, 67);
			this.groupBox1.TabIndex = 0;
			this.groupBox1.TabStop = false;
			this.groupBox1.Text = "Sum";
			// 
			// nudB
			// 
			this.nudB.Location = new System.Drawing.Point(24, 40);
			this.nudB.Name = "nudB";
			this.nudB.Size = new System.Drawing.Size(48, 20);
			this.nudB.TabIndex = 6;
			this.nudB.Value = new System.Decimal(new int[] {
															   2,
															   0,
															   0,
															   0});
			// 
			// nudA
			// 
			this.nudA.Location = new System.Drawing.Point(24, 19);
			this.nudA.Name = "nudA";
			this.nudA.Size = new System.Drawing.Size(48, 20);
			this.nudA.TabIndex = 5;
			this.nudA.Value = new System.Decimal(new int[] {
															   1,
															   0,
															   0,
															   0});
			// 
			// bSum
			// 
			this.bSum.Location = new System.Drawing.Point(93, 25);
			this.bSum.Name = "bSum";
			this.bSum.TabIndex = 4;
			this.bSum.Text = "Sum";
			this.bSum.Click += new System.EventHandler(this.bSum_Click);
			// 
			// label2
			// 
			this.label2.Location = new System.Drawing.Point(8, 42);
			this.label2.Name = "label2";
			this.label2.Size = new System.Drawing.Size(24, 16);
			this.label2.TabIndex = 3;
			this.label2.Text = "B:";
			// 
			// label1
			// 
			this.label1.Location = new System.Drawing.Point(8, 19);
			this.label1.Name = "label1";
			this.label1.Size = new System.Drawing.Size(24, 16);
			this.label1.TabIndex = 2;
			this.label1.Text = "A:";
			// 
			// groupBox2
			// 
			this.groupBox2.Controls.Add(this.bEchoTypes);
			this.groupBox2.Location = new System.Drawing.Point(368, 73);
			this.groupBox2.Name = "groupBox2";
			this.groupBox2.Size = new System.Drawing.Size(144, 67);
			this.groupBox2.TabIndex = 1;
			this.groupBox2.TabStop = false;
			this.groupBox2.Text = "EchoTypes";
			// 
			// bEchoTypes
			// 
			this.bEchoTypes.Location = new System.Drawing.Point(12, 24);
			this.bEchoTypes.Name = "bEchoTypes";
			this.bEchoTypes.Size = new System.Drawing.Size(120, 23);
			this.bEchoTypes.TabIndex = 1;
			this.bEchoTypes.Text = "Echo Types";
			this.bEchoTypes.Click += new System.EventHandler(this.bEchoTypes_Click);
			// 
			// groupBox3
			// 
			this.groupBox3.Controls.Add(this.bGetServerTime);
			this.groupBox3.Location = new System.Drawing.Point(216, 73);
			this.groupBox3.Name = "groupBox3";
			this.groupBox3.Size = new System.Drawing.Size(144, 67);
			this.groupBox3.TabIndex = 2;
			this.groupBox3.TabStop = false;
			this.groupBox3.Text = "GetServerTime";
			// 
			// bGetServerTime
			// 
			this.bGetServerTime.Location = new System.Drawing.Point(12, 25);
			this.bGetServerTime.Name = "bGetServerTime";
			this.bGetServerTime.Size = new System.Drawing.Size(120, 23);
			this.bGetServerTime.TabIndex = 0;
			this.bGetServerTime.Text = "Get Server Time";
			this.bGetServerTime.Click += new System.EventHandler(this.bGetServerTime_Click);
			// 
			// poweredByButton1
			// 
			this.poweredByButton1.ApplicationType = RemObjects.SDK.ApplicationType.Client;
			this.poweredByButton1.Cursor = System.Windows.Forms.Cursors.Hand;
			this.poweredByButton1.Location = new System.Drawing.Point(8, 9);
			this.poweredByButton1.Name = "poweredByButton1";
			this.poweredByButton1.Size = new System.Drawing.Size(212, 48);
			this.poweredByButton1.TabIndex = 5;
			this.poweredByButton1.Text = "poweredByButton1";
			// 
			// clientChannel
			// 
			this.clientChannel.TargetUrl = "http://localhost:8099/BIN";
			// 
			// ClientForm
			// 
			this.AutoScaleBaseSize = new System.Drawing.Size(5, 13);
			this.ClientSize = new System.Drawing.Size(520, 149);
			this.Controls.Add(this.poweredByButton1);
			this.Controls.Add(this.groupBox3);
			this.Controls.Add(this.groupBox2);
			this.Controls.Add(this.groupBox1);
			this.Icon = ((System.Drawing.Icon)(resources.GetObject("$this.Icon")));
			this.Name = "ClientForm";
			this.StartPosition = System.Windows.Forms.FormStartPosition.CenterScreen;
			this.Text = "Basic RO Client";
			this.Load += new System.EventHandler(this.ClientForm_Load);
			this.groupBox1.ResumeLayout(false);
			((System.ComponentModel.ISupportInitialize)(this.nudB)).EndInit();
			((System.ComponentModel.ISupportInitialize)(this.nudA)).EndInit();
			this.groupBox2.ResumeLayout(false);
			this.groupBox3.ResumeLayout(false);
			this.ResumeLayout(false);

		}
		#endregion

		/// <summary>
		/// The main entry point for the application.
		/// </summary>
		[STAThread]
		static void Main() 
		{
			Application.Run(new ClientForm());
		}

		private void bSum_Click(object sender, System.EventArgs e)
		{
			int result = BasicService.Sum((int)nudA.Value, (int)nudB.Value);

			MessageBox.Show("The server returned "+result.ToString());
		}

		private void bGetServerTime_Click(object sender, System.EventArgs e)
		{
			DateTime result = BasicService.GetServerTime();

			MessageBox.Show("The server time is "+result.ToString());
		}

		private void bEchoTypes_Click(object sender, System.EventArgs e)
		{
			string inString = "A string", outString;
			string inWideString = "A widestring", outWidestring;
			int inInt = 10, outInt;
			bool inBoolean = true, outBoolean;
			double inDouble = 22.4567, outDouble;
			DateTime inDateTime = DateTime.Now, outDateTime;
			Binary inBinary = new Binary("This is my buffer"), outBinary = null;

			BasicService.EchoTypes(
				inString, inInt, inBoolean, inDateTime, inDouble, inWideString, inBinary,
				out outString, out outInt, out outBoolean, out outDateTime, out outDouble, out outWidestring, out outBinary);

			MessageBox.Show(
			  inString+'='+outString+'\n'+
			  inInt+'='+outInt+'\n'+
			  inBoolean+'='+outBoolean+'\n'+
			  inDateTime+'='+outDateTime+'\n'+ 
			  inDouble+'='+outDouble+'\n'+ 
			  inWideString+'='+outWidestring+'\n'+ 
			  inBinary.ToString()+'='+outBinary.ToString());

	}

		private void ClientForm_Load(object sender, System.EventArgs e)
		{
		
		}
	}
}
