using System;
using System.Data;
using System.Drawing;
using System.Collections;
using System.Windows.Forms;
using System.ComponentModel;
using RemObjects.SDK;
using SessionTypes;
namespace SessionTypesClient
{
	public class Form1 : System.Windows.Forms.Form
	{
		#region Windows Form Designer
		#region Windows Form Designer Fields
		private RemObjects.SDK.PoweredByButton poweredByButton;
		private RemObjects.SDK.IpHttpClientChannel clientChannel;
		private RemObjects.SDK.BinMessage message;
		private System.Windows.Forms.Label lblUserID;
		private System.Windows.Forms.Label lblPassword;
		private System.Windows.Forms.GroupBox gbLogin;
		private System.Windows.Forms.GroupBox gbGetManagerName;
		private System.Windows.Forms.GroupBox gbSessionValues;
		private System.Windows.Forms.TextBox txtValue;
		private System.Windows.Forms.Label lblValue;
		private System.Windows.Forms.Label lblName;
		private System.Windows.Forms.TextBox txtName;
		private System.Windows.Forms.Button btnSetValue;
		private System.Windows.Forms.Button btnGetValue;
		private System.Windows.Forms.TextBox txtSessionID;
		private System.Windows.Forms.Label lblManagerName;
		private System.Windows.Forms.Label lblSessionID;
		private System.Windows.Forms.Button btnLogin;
		private System.Windows.Forms.Button btnLogout;
		private System.Windows.Forms.TextBox txtManName;
		private System.Windows.Forms.ComboBox cbxUserID;
		private System.Windows.Forms.TextBox txtPassword;
		private System.Windows.Forms.Button btnGetManagerName;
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
			this.poweredByButton = new RemObjects.SDK.PoweredByButton();
			this.clientChannel = new RemObjects.SDK.IpHttpClientChannel();
			this.message = new RemObjects.SDK.BinMessage();
			this.lblUserID = new System.Windows.Forms.Label();
			this.txtPassword = new System.Windows.Forms.TextBox();
			this.cbxUserID = new System.Windows.Forms.ComboBox();
			this.lblPassword = new System.Windows.Forms.Label();
			this.btnLogin = new System.Windows.Forms.Button();
			this.btnLogout = new System.Windows.Forms.Button();
			this.gbLogin = new System.Windows.Forms.GroupBox();
			this.gbGetManagerName = new System.Windows.Forms.GroupBox();
			this.txtManName = new System.Windows.Forms.TextBox();
			this.txtSessionID = new System.Windows.Forms.TextBox();
			this.lblManagerName = new System.Windows.Forms.Label();
			this.lblSessionID = new System.Windows.Forms.Label();
			this.gbSessionValues = new System.Windows.Forms.GroupBox();
			this.txtValue = new System.Windows.Forms.TextBox();
			this.lblValue = new System.Windows.Forms.Label();
			this.lblName = new System.Windows.Forms.Label();
			this.txtName = new System.Windows.Forms.TextBox();
			this.btnSetValue = new System.Windows.Forms.Button();
			this.btnGetValue = new System.Windows.Forms.Button();
			this.btnGetManagerName = new System.Windows.Forms.Button();
			this.gbLogin.SuspendLayout();
			this.gbGetManagerName.SuspendLayout();
			this.gbSessionValues.SuspendLayout();
			this.SuspendLayout();
			// 
			// poweredByButton
			// 
			this.poweredByButton.ApplicationType = RemObjects.SDK.ApplicationType.Client;
			this.poweredByButton.Cursor = System.Windows.Forms.Cursors.Hand;
			this.poweredByButton.Location = new System.Drawing.Point(8, 8);
			this.poweredByButton.Name = "poweredByButton";
			this.poweredByButton.Size = new System.Drawing.Size(212, 48);
			this.poweredByButton.TabIndex = 0;
			// 
			// lblUserID
			// 
			this.lblUserID.AutoSize = true;
			this.lblUserID.Location = new System.Drawing.Point(51, 21);
			this.lblUserID.Name = "lblUserID";
			this.lblUserID.Size = new System.Drawing.Size(43, 16);
			this.lblUserID.TabIndex = 1;
			this.lblUserID.Text = "&UserID:";
			// 
			// txtPassword
			// 
			this.txtPassword.Location = new System.Drawing.Point(104, 48);
			this.txtPassword.Name = "txtPassword";
			this.txtPassword.Size = new System.Drawing.Size(168, 20);
			this.txtPassword.TabIndex = 2;
			this.txtPassword.Text = "";
			// 
			// cbxUserID
			// 
			this.cbxUserID.Items.AddRange(new object[] {
														   "John",
														   "Elsa",
														   "Nick",
														   "Katy"});
			this.cbxUserID.Location = new System.Drawing.Point(104, 16);
			this.cbxUserID.Name = "cbxUserID";
			this.cbxUserID.Size = new System.Drawing.Size(168, 21);
			this.cbxUserID.TabIndex = 3;
			this.cbxUserID.SelectedIndexChanged += new System.EventHandler(this.cbxUserID_SelectedIndexChanged);
			// 
			// lblPassword
			// 
			this.lblPassword.AutoSize = true;
			this.lblPassword.Location = new System.Drawing.Point(37, 52);
			this.lblPassword.Name = "lblPassword";
			this.lblPassword.Size = new System.Drawing.Size(57, 16);
			this.lblPassword.TabIndex = 4;
			this.lblPassword.Text = "&Password:";
			// 
			// btnLogin
			// 
			this.btnLogin.Location = new System.Drawing.Point(280, 16);
			this.btnLogin.Name = "btnLogin";
			this.btnLogin.TabIndex = 5;
			this.btnLogin.Text = "&Login";
			this.btnLogin.Click += new System.EventHandler(this.btnLogin_Click);
			// 
			// btnLogout
			// 
			this.btnLogout.Location = new System.Drawing.Point(280, 48);
			this.btnLogout.Name = "btnLogout";
			this.btnLogout.TabIndex = 7;
			this.btnLogout.Text = "L&ogout";
			this.btnLogout.Click += new System.EventHandler(this.btnLogout_Click);
			// 
			// gbLogin
			// 
			this.gbLogin.Controls.Add(this.lblUserID);
			this.gbLogin.Controls.Add(this.lblPassword);
			this.gbLogin.Controls.Add(this.cbxUserID);
			this.gbLogin.Controls.Add(this.txtPassword);
			this.gbLogin.Controls.Add(this.btnLogin);
			this.gbLogin.Controls.Add(this.btnLogout);
			this.gbLogin.Location = new System.Drawing.Point(8, 64);
			this.gbLogin.Name = "gbLogin";
			this.gbLogin.Size = new System.Drawing.Size(368, 88);
			this.gbLogin.TabIndex = 8;
			this.gbLogin.TabStop = false;
			this.gbLogin.Text = "Login";
			// 
			// gbGetManagerName
			// 
			this.gbGetManagerName.Controls.Add(this.txtManName);
			this.gbGetManagerName.Controls.Add(this.txtSessionID);
			this.gbGetManagerName.Controls.Add(this.lblManagerName);
			this.gbGetManagerName.Controls.Add(this.lblSessionID);
			this.gbGetManagerName.Controls.Add(this.btnGetManagerName);
			this.gbGetManagerName.Enabled = false;
			this.gbGetManagerName.Location = new System.Drawing.Point(8, 152);
			this.gbGetManagerName.Name = "gbGetManagerName";
			this.gbGetManagerName.Size = new System.Drawing.Size(368, 88);
			this.gbGetManagerName.TabIndex = 9;
			this.gbGetManagerName.TabStop = false;
			this.gbGetManagerName.Text = "Manager Name:";
			// 
			// txtManName
			// 
			this.txtManName.Location = new System.Drawing.Point(104, 24);
			this.txtManName.Name = "txtManName";
			this.txtManName.ReadOnly = true;
			this.txtManName.Size = new System.Drawing.Size(168, 20);
			this.txtManName.TabIndex = 0;
			this.txtManName.Text = "";
			// 
			// txtSessionID
			// 
			this.txtSessionID.Location = new System.Drawing.Point(104, 56);
			this.txtSessionID.Name = "txtSessionID";
			this.txtSessionID.ReadOnly = true;
			this.txtSessionID.Size = new System.Drawing.Size(248, 20);
			this.txtSessionID.TabIndex = 0;
			this.txtSessionID.Text = "";
			// 
			// lblManagerName
			// 
			this.lblManagerName.AutoSize = true;
			this.lblManagerName.Location = new System.Drawing.Point(9, 24);
			this.lblManagerName.Name = "lblManagerName";
			this.lblManagerName.Size = new System.Drawing.Size(85, 16);
			this.lblManagerName.TabIndex = 1;
			this.lblManagerName.Text = "Manager Name:";
			// 
			// lblSessionID
			// 
			this.lblSessionID.AutoSize = true;
			this.lblSessionID.Location = new System.Drawing.Point(32, 56);
			this.lblSessionID.Name = "lblSessionID";
			this.lblSessionID.Size = new System.Drawing.Size(62, 16);
			this.lblSessionID.TabIndex = 1;
			this.lblSessionID.Text = "Session ID:";
			// 
			// gbSessionValues
			// 
			this.gbSessionValues.Controls.Add(this.txtValue);
			this.gbSessionValues.Controls.Add(this.lblValue);
			this.gbSessionValues.Controls.Add(this.lblName);
			this.gbSessionValues.Controls.Add(this.txtName);
			this.gbSessionValues.Controls.Add(this.btnSetValue);
			this.gbSessionValues.Controls.Add(this.btnGetValue);
			this.gbSessionValues.Enabled = false;
			this.gbSessionValues.Location = new System.Drawing.Point(8, 240);
			this.gbSessionValues.Name = "gbSessionValues";
			this.gbSessionValues.Size = new System.Drawing.Size(368, 80);
			this.gbSessionValues.TabIndex = 10;
			this.gbSessionValues.TabStop = false;
			this.gbSessionValues.Text = "Session Values";
			// 
			// txtValue
			// 
			this.txtValue.Location = new System.Drawing.Point(104, 48);
			this.txtValue.Name = "txtValue";
			this.txtValue.Size = new System.Drawing.Size(168, 20);
			this.txtValue.TabIndex = 2;
			this.txtValue.Text = "";
			// 
			// lblValue
			// 
			this.lblValue.AutoSize = true;
			this.lblValue.Location = new System.Drawing.Point(58, 48);
			this.lblValue.Name = "lblValue";
			this.lblValue.Size = new System.Drawing.Size(36, 16);
			this.lblValue.TabIndex = 4;
			this.lblValue.Text = "&Value:";
			// 
			// lblName
			// 
			this.lblName.AutoSize = true;
			this.lblName.Location = new System.Drawing.Point(56, 16);
			this.lblName.Name = "lblName";
			this.lblName.Size = new System.Drawing.Size(38, 16);
			this.lblName.TabIndex = 1;
			this.lblName.Text = "&Name:";
			// 
			// txtName
			// 
			this.txtName.Location = new System.Drawing.Point(104, 16);
			this.txtName.Name = "txtName";
			this.txtName.Size = new System.Drawing.Size(168, 20);
			this.txtName.TabIndex = 2;
			this.txtName.Text = "";
			// 
			// btnSetValue
			// 
			this.btnSetValue.Location = new System.Drawing.Point(280, 16);
			this.btnSetValue.Name = "btnSetValue";
			this.btnSetValue.TabIndex = 5;
			this.btnSetValue.Text = "&Set Value";
			this.btnSetValue.Click += new System.EventHandler(this.btnSetValue_Click);
			// 
			// btnGetValue
			// 
			this.btnGetValue.Location = new System.Drawing.Point(280, 48);
			this.btnGetValue.Name = "btnGetValue";
			this.btnGetValue.TabIndex = 7;
			this.btnGetValue.Text = "&Get Value";
			this.btnGetValue.Click += new System.EventHandler(this.btnGetValue_Click);
			// 
			// btnGetManagerName
			// 
			this.btnGetManagerName.Location = new System.Drawing.Point(280, 27);
			this.btnGetManagerName.Name = "btnGetManagerName";
			this.btnGetManagerName.TabIndex = 8;
			this.btnGetManagerName.Text = "Get";
			this.btnGetManagerName.Click += new System.EventHandler(this.btnGetManagerName_Click);
			// 
			// Form1
			// 
			this.AutoScaleBaseSize = new System.Drawing.Size(5, 13);
			this.ClientSize = new System.Drawing.Size(384, 326);
			this.Controls.Add(this.gbSessionValues);
			this.Controls.Add(this.gbGetManagerName);
			this.Controls.Add(this.gbLogin);
			this.Controls.Add(this.poweredByButton);
			this.FormBorderStyle = System.Windows.Forms.FormBorderStyle.FixedSingle;
			this.Icon = ((System.Drawing.Icon)(resources.GetObject("$this.Icon")));
			this.MaximizeBox = false;
			this.Name = "Form1";
			this.Text = "RemObjects SDK for .NET Client";
			this.Load += new System.EventHandler(this.Form1_Load);
			this.gbLogin.ResumeLayout(false);
			this.gbGetManagerName.ResumeLayout(false);
			this.gbSessionValues.ResumeLayout(false);
			this.ResumeLayout(false);

		}
		#endregion
		#endregion

		private ISessionTypesService sessionService = null;
		private ILoginService loginService = null;

		private bool _isUserLogged = false;
		public bool isUserLogged
		{
			get {return _isUserLogged; }
			set 
			{
				if (value != _isUserLogged)
				{
					_isUserLogged = value;
					gbGetManagerName.Enabled = _isUserLogged;
					gbSessionValues.Enabled = _isUserLogged;
				}
			}
		}
		
		[STAThread]
		static void Main() 
		{
			Application.Run(new Form1());
		}

		private void Form1_Load(object sender, System.EventArgs e)
		{
			message.ClientID = System.Guid.NewGuid();
			loginService = CoLoginService.Create(message, clientChannel);
			sessionService = CoSessionTypesService.Create(message, clientChannel);
			txtSessionID.Text = message.ClientID.ToString();
		}

		private void btnLogin_Click(object sender, System.EventArgs e)
		{
      try {
			  isUserLogged = 
				  loginService.Login(cbxUserID.Text, txtPassword.Text);
      }
      catch(Exception _ex)
      {
        MessageBox.Show(_ex.ToString(), "Error", MessageBoxButtons.OK, MessageBoxIcon.Error);
        isUserLogged = false;
      }
		}

		private void btnLogout_Click(object sender, System.EventArgs e)
		{
			try
			{
				loginService.Logout(txtSessionID.Text);
				cbxUserID.SelectedIndex = -1;
				txtManName.Text = "";
			}
      catch(Exception _ex)
      {
        MessageBox.Show(_ex.ToString(), "Error",  MessageBoxButtons.OK, MessageBoxIcon.Error);
        isUserLogged = false;
      }
			finally
			{
				isUserLogged = false;
				txtName.Text = "";
				txtValue.Text = "";
			}
			
		}

		private void cbxUserID_SelectedIndexChanged(object sender, System.EventArgs e)
		{
			txtPassword.Text = cbxUserID.Text;
		}

		private void btnSetValue_Click(object sender, System.EventArgs e)
		{
			try
			{
				sessionService.SetSessionValue(txtName.Text, txtValue.Text);
			}
			catch(Exception _ex)
			{
				MessageBox.Show(_ex.ToString(), "Error", MessageBoxButtons.OK, MessageBoxIcon.Error);
				isUserLogged = false;
			}
		}

		private void btnGetValue_Click(object sender, System.EventArgs e)
		{
			try
			{
			  txtValue.Text = sessionService.GetSessionValue(txtName.Text);
			}
			catch(Exception _ex)
			{
				MessageBox.Show(_ex.ToString(), "Error",  MessageBoxButtons.OK, MessageBoxIcon.Error);
				isUserLogged = false;
			}
		}

		private void btnGetManagerName_Click(object sender, System.EventArgs e)
		{
			txtManName.Text = sessionService.GetSessionManagerName();		
		}

	}
}
