using System;
using System.Drawing;
using System.Collections;
using System.ComponentModel;
using System.Windows.Forms;
using System.Data;
using RemObjects.SDK.Samples.Sessions;

namespace SessionsClient
{
	/// <summary>
	/// Summary description for Form1.
	/// </summary>
	public class Form1 : System.Windows.Forms.Form
	{
		private System.Windows.Forms.GroupBox groupBox1;
		private System.Windows.Forms.Button bLogin;
		private System.Windows.Forms.Button bLogout;
		private System.Windows.Forms.Button bSetValue;
		private System.Windows.Forms.Button bGetValue;
		private System.Windows.Forms.TextBox tbPassword;
		private System.Windows.Forms.Label label1;
		private System.Windows.Forms.Label label2;
		private System.Windows.Forms.Label label3;
		private System.Windows.Forms.Label label4;
		private System.Windows.Forms.TextBox tbUserID;
		private RemObjects.SDK.WinInetHttpClientChannel clientChannel;
		private RemObjects.SDK.BinMessage message;
		private System.Windows.Forms.Label lbLoginStatus;
		private System.Windows.Forms.TextBox tbItemName;
		private System.Windows.Forms.TextBox tbItemValue;
		private RemObjects.SDK.PoweredByButton poweredByButton1;
		private System.Windows.Forms.StatusBar statusBar;
		private System.Windows.Forms.GroupBox gbSessionItemEdits;
		private System.Windows.Forms.GroupBox groupBox3;
		private System.Windows.Forms.Label label6;
		private System.Windows.Forms.GroupBox groupBox2;
		private System.Windows.Forms.Label label5;
		/// <summary>
		/// Required designer variable.
		/// </summary>
		private System.ComponentModel.Container components = null;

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
			System.Resources.ResourceManager resources = new System.Resources.ResourceManager(typeof(Form1));
			this.groupBox1 = new System.Windows.Forms.GroupBox();
			this.lbLoginStatus = new System.Windows.Forms.Label();
			this.label2 = new System.Windows.Forms.Label();
			this.label1 = new System.Windows.Forms.Label();
			this.tbPassword = new System.Windows.Forms.TextBox();
			this.tbUserID = new System.Windows.Forms.TextBox();
			this.bLogout = new System.Windows.Forms.Button();
			this.bLogin = new System.Windows.Forms.Button();
			this.gbSessionItemEdits = new System.Windows.Forms.GroupBox();
			this.label4 = new System.Windows.Forms.Label();
			this.label3 = new System.Windows.Forms.Label();
			this.bGetValue = new System.Windows.Forms.Button();
			this.bSetValue = new System.Windows.Forms.Button();
			this.tbItemValue = new System.Windows.Forms.TextBox();
			this.tbItemName = new System.Windows.Forms.TextBox();
			this.clientChannel = new RemObjects.SDK.WinInetHttpClientChannel();
			this.message = new RemObjects.SDK.BinMessage();
			this.poweredByButton1 = new RemObjects.SDK.PoweredByButton();
			this.statusBar = new System.Windows.Forms.StatusBar();
			this.groupBox3 = new System.Windows.Forms.GroupBox();
			this.label6 = new System.Windows.Forms.Label();
			this.groupBox2 = new System.Windows.Forms.GroupBox();
			this.label5 = new System.Windows.Forms.Label();
			this.groupBox1.SuspendLayout();
			this.gbSessionItemEdits.SuspendLayout();
			this.groupBox3.SuspendLayout();
			this.groupBox2.SuspendLayout();
			this.SuspendLayout();
			// 
			// groupBox1
			// 
			this.groupBox1.Controls.Add(this.lbLoginStatus);
			this.groupBox1.Controls.Add(this.label2);
			this.groupBox1.Controls.Add(this.label1);
			this.groupBox1.Controls.Add(this.tbPassword);
			this.groupBox1.Controls.Add(this.tbUserID);
			this.groupBox1.Controls.Add(this.bLogout);
			this.groupBox1.Controls.Add(this.bLogin);
			this.groupBox1.Location = new System.Drawing.Point(12, 64);
			this.groupBox1.Name = "groupBox1";
			this.groupBox1.Size = new System.Drawing.Size(272, 128);
			this.groupBox1.TabIndex = 0;
			this.groupBox1.TabStop = false;
			this.groupBox1.Text = "Login";
			// 
			// lbLoginStatus
			// 
			this.lbLoginStatus.Location = new System.Drawing.Point(12, 104);
			this.lbLoginStatus.Name = "lbLoginStatus";
			this.lbLoginStatus.Size = new System.Drawing.Size(244, 16);
			this.lbLoginStatus.TabIndex = 6;
			this.lbLoginStatus.Text = "Not logged in";
			// 
			// label2
			// 
			this.label2.Location = new System.Drawing.Point(15, 48);
			this.label2.Name = "label2";
			this.label2.Size = new System.Drawing.Size(56, 23);
			this.label2.TabIndex = 5;
			this.label2.Text = "Password:";
			// 
			// label1
			// 
			this.label1.Location = new System.Drawing.Point(23, 21);
			this.label1.Name = "label1";
			this.label1.Size = new System.Drawing.Size(48, 23);
			this.label1.TabIndex = 4;
			this.label1.Text = "User ID:";
			// 
			// tbPassword
			// 
			this.tbPassword.Location = new System.Drawing.Point(75, 43);
			this.tbPassword.Name = "tbPassword";
			this.tbPassword.Size = new System.Drawing.Size(181, 20);
			this.tbPassword.TabIndex = 1;
			this.tbPassword.Text = "";
			// 
			// tbUserID
			// 
			this.tbUserID.Location = new System.Drawing.Point(75, 16);
			this.tbUserID.Name = "tbUserID";
			this.tbUserID.Size = new System.Drawing.Size(181, 20);
			this.tbUserID.TabIndex = 0;
			this.tbUserID.Text = "";
			// 
			// bLogout
			// 
			this.bLogout.Location = new System.Drawing.Point(143, 72);
			this.bLogout.Name = "bLogout";
			this.bLogout.TabIndex = 3;
			this.bLogout.Text = "Logout";
			this.bLogout.Click += new System.EventHandler(this.bLogout_Click);
			// 
			// bLogin
			// 
			this.bLogin.Location = new System.Drawing.Point(55, 72);
			this.bLogin.Name = "bLogin";
			this.bLogin.TabIndex = 2;
			this.bLogin.Text = "Login";
			this.bLogin.Click += new System.EventHandler(this.bLogin_Click);
			// 
			// gbSessionItemEdits
			// 
			this.gbSessionItemEdits.Controls.Add(this.label4);
			this.gbSessionItemEdits.Controls.Add(this.label3);
			this.gbSessionItemEdits.Controls.Add(this.bGetValue);
			this.gbSessionItemEdits.Controls.Add(this.bSetValue);
			this.gbSessionItemEdits.Controls.Add(this.tbItemValue);
			this.gbSessionItemEdits.Controls.Add(this.tbItemName);
			this.gbSessionItemEdits.Enabled = false;
			this.gbSessionItemEdits.Location = new System.Drawing.Point(12, 200);
			this.gbSessionItemEdits.Name = "gbSessionItemEdits";
			this.gbSessionItemEdits.Size = new System.Drawing.Size(272, 120);
			this.gbSessionItemEdits.TabIndex = 1;
			this.gbSessionItemEdits.TabStop = false;
			this.gbSessionItemEdits.Text = "Session Items";
			// 
			// label4
			// 
			this.label4.Location = new System.Drawing.Point(8, 53);
			this.label4.Name = "label4";
			this.label4.Size = new System.Drawing.Size(48, 23);
			this.label4.TabIndex = 5;
			this.label4.Text = "Value:";
			// 
			// label3
			// 
			this.label3.Location = new System.Drawing.Point(7, 24);
			this.label3.Name = "label3";
			this.label3.Size = new System.Drawing.Size(41, 23);
			this.label3.TabIndex = 4;
			this.label3.Text = "Name:";
			// 
			// bGetValue
			// 
			this.bGetValue.Location = new System.Drawing.Point(147, 84);
			this.bGetValue.Name = "bGetValue";
			this.bGetValue.TabIndex = 3;
			this.bGetValue.Text = "Get Value";
			this.bGetValue.Click += new System.EventHandler(this.bGetValue_Click);
			// 
			// bSetValue
			// 
			this.bSetValue.Location = new System.Drawing.Point(51, 84);
			this.bSetValue.Name = "bSetValue";
			this.bSetValue.TabIndex = 2;
			this.bSetValue.Text = "Set Value";
			this.bSetValue.Click += new System.EventHandler(this.bSetValue_Click);
			// 
			// tbItemValue
			// 
			this.tbItemValue.Location = new System.Drawing.Point(64, 48);
			this.tbItemValue.Name = "tbItemValue";
			this.tbItemValue.Size = new System.Drawing.Size(200, 20);
			this.tbItemValue.TabIndex = 1;
			this.tbItemValue.Text = "";
			// 
			// tbItemName
			// 
			this.tbItemName.Location = new System.Drawing.Point(64, 20);
			this.tbItemName.Name = "tbItemName";
			this.tbItemName.Size = new System.Drawing.Size(200, 20);
			this.tbItemName.TabIndex = 0;
			this.tbItemName.Text = "";
			// 
			// poweredByButton1
			// 
			this.poweredByButton1.ApplicationType = RemObjects.SDK.ApplicationType.Client;
			this.poweredByButton1.Cursor = System.Windows.Forms.Cursors.Hand;
			this.poweredByButton1.Location = new System.Drawing.Point(16, 8);
			this.poweredByButton1.Name = "poweredByButton1";
			this.poweredByButton1.Size = new System.Drawing.Size(212, 48);
			this.poweredByButton1.TabIndex = 2;
			this.poweredByButton1.Text = "poweredByButton1";
			// 
			// statusBar
			// 
			this.statusBar.Location = new System.Drawing.Point(0, 327);
			this.statusBar.Name = "statusBar";
			this.statusBar.Size = new System.Drawing.Size(410, 22);
			this.statusBar.TabIndex = 3;
			// 
			// groupBox3
			// 
			this.groupBox3.Controls.Add(this.label6);
			this.groupBox3.Location = new System.Drawing.Point(288, 200);
			this.groupBox3.Name = "groupBox3";
			this.groupBox3.Size = new System.Drawing.Size(112, 120);
			this.groupBox3.TabIndex = 7;
			this.groupBox3.TabStop = false;
			// 
			// label6
			// 
			this.label6.Dock = System.Windows.Forms.DockStyle.Fill;
			this.label6.ImageAlign = System.Drawing.ContentAlignment.TopCenter;
			this.label6.Location = new System.Drawing.Point(3, 16);
			this.label6.Name = "label6";
			this.label6.Size = new System.Drawing.Size(106, 101);
			this.label6.TabIndex = 0;
			this.label6.Text = "Take into consideration that session item name is case sensitive.";
			this.label6.TextAlign = System.Drawing.ContentAlignment.TopCenter;
			// 
			// groupBox2
			// 
			this.groupBox2.Controls.Add(this.label5);
			this.groupBox2.Location = new System.Drawing.Point(288, 64);
			this.groupBox2.Name = "groupBox2";
			this.groupBox2.Size = new System.Drawing.Size(112, 128);
			this.groupBox2.TabIndex = 6;
			this.groupBox2.TabStop = false;
			// 
			// label5
			// 
			this.label5.Dock = System.Windows.Forms.DockStyle.Fill;
			this.label5.ImageAlign = System.Drawing.ContentAlignment.TopCenter;
			this.label5.Location = new System.Drawing.Point(3, 16);
			this.label5.Name = "label5";
			this.label5.Size = new System.Drawing.Size(106, 109);
			this.label5.TabIndex = 0;
			this.label5.Text = "You can use any UserID to login. The essential thing is the password should coinc" +
				"ide with UserID. Otherwise login will fail.";
			this.label5.TextAlign = System.Drawing.ContentAlignment.TopCenter;
			// 
			// Form1
			// 
			this.AutoScaleBaseSize = new System.Drawing.Size(5, 13);
			this.ClientSize = new System.Drawing.Size(410, 349);
			this.Controls.Add(this.groupBox3);
			this.Controls.Add(this.groupBox2);
			this.Controls.Add(this.statusBar);
			this.Controls.Add(this.poweredByButton1);
			this.Controls.Add(this.gbSessionItemEdits);
			this.Controls.Add(this.groupBox1);
			this.FormBorderStyle = System.Windows.Forms.FormBorderStyle.FixedDialog;
			this.Icon = ((System.Drawing.Icon)(resources.GetObject("$this.Icon")));
			this.MaximizeBox = false;
			this.MinimizeBox = false;
			this.Name = "Form1";
			this.Text = "RemObjects SDK for .NET - Sessions Client";
			this.Load += new System.EventHandler(this.Form1_Load);
			this.groupBox1.ResumeLayout(false);
			this.gbSessionItemEdits.ResumeLayout(false);
			this.groupBox3.ResumeLayout(false);
			this.groupBox2.ResumeLayout(false);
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

		private ISessionService sessionService = null;
		private ILoginService loginService = null;
		private bool loggedIn = false;

		private void Form1_Load(object sender, System.EventArgs e)
		{
			loginService = CoLoginService.Create(message, clientChannel);
			sessionService = CoSessionService.Create(message, clientChannel);

			message.ClientID = System.Guid.NewGuid();

			statusBar.Text = "ClientID: "+message.ClientID.ToString().ToUpper();
		}

		private void bLogin_Click(object sender, System.EventArgs e)
		{
			loggedIn = loginService.Login(tbUserID.Text, tbPassword.Text);

			if (!loggedIn) 
			{
				lbLoginStatus.Text = "Login failed!";
			}
			else
			{
				lbLoginStatus.Text = "Successfully logged in";
			}

			gbSessionItemEdits.Enabled = loggedIn;
		}

		private void bLogout_Click(object sender, System.EventArgs e)
		{
			loginService.Logout(message.ClientID.ToString());
			lbLoginStatus.Text = "Not logged in";

			loggedIn = false;
			gbSessionItemEdits.Enabled = false;
		}

		private void bSetValue_Click(object sender, System.EventArgs e)
		{
			sessionService.SetSessionValue(tbItemName.Text, tbItemValue.Text);
		}

		private void bGetValue_Click(object sender, System.EventArgs e)
		{
			tbItemValue.Text = sessionService.GetSessionValue(tbItemName.Text);
		}
	}
}
