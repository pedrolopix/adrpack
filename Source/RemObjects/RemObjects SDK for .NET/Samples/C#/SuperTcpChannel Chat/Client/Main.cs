using System;
using System.Data;
using System.Drawing;
using System.Collections;
using System.Windows.Forms;
using System.ComponentModel;
using RemObjects.SDK;
using ChatServer;

namespace ChatServerClient
{
	public class frmMain : System.Windows.Forms.Form, IChatEvents
	{
		#region Windows Form Designer
		#region Windows Form Designer Fields
		private RemObjects.SDK.PoweredByButton poweredByButton;
		private RemObjects.SDK.BinMessage message;
		private TextBox edText;
		private Button btnSend;
		private ListBox edUsers;
		private TextBox edOutput;
		private EventReceiver events;
		private SuperTcpClientChannel clientChannel;
		private System.ComponentModel.IContainer components = null;
		#endregion

		#region Windows Form Designer Creation & Cleanup
		public frmMain()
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
			System.Resources.ResourceManager resources = new System.Resources.ResourceManager(typeof(frmMain));
			this.poweredByButton = new RemObjects.SDK.PoweredByButton();
			this.message = new RemObjects.SDK.BinMessage();
			this.edText = new System.Windows.Forms.TextBox();
			this.btnSend = new System.Windows.Forms.Button();
			this.edUsers = new System.Windows.Forms.ListBox();
			this.edOutput = new System.Windows.Forms.TextBox();
			this.events = new RemObjects.SDK.EventReceiver(this.components);
			this.clientChannel = new RemObjects.SDK.SuperTcpClientChannel(this.components);
			((System.ComponentModel.ISupportInitialize)(this.clientChannel)).BeginInit();
			this.SuspendLayout();
			// 
			// poweredByButton
			// 
			this.poweredByButton.ApplicationType = RemObjects.SDK.ApplicationType.Client;
			this.poweredByButton.Cursor = System.Windows.Forms.Cursors.Hand;
			this.poweredByButton.Location = new System.Drawing.Point(12, 12);
			this.poweredByButton.Name = "poweredByButton";
			this.poweredByButton.Size = new System.Drawing.Size(212, 48);
			this.poweredByButton.TabIndex = 0;
			// 
			// edText
			// 
			this.edText.Anchor = ((System.Windows.Forms.AnchorStyles)(((System.Windows.Forms.AnchorStyles.Bottom | System.Windows.Forms.AnchorStyles.Left) 
				| System.Windows.Forms.AnchorStyles.Right)));
			this.edText.Location = new System.Drawing.Point(12, 422);
			this.edText.Name = "edText";
			this.edText.Size = new System.Drawing.Size(603, 20);
			this.edText.TabIndex = 1;
			this.edText.Text = "";
			// 
			// btnSend
			// 
			this.btnSend.Anchor = ((System.Windows.Forms.AnchorStyles)((System.Windows.Forms.AnchorStyles.Bottom | System.Windows.Forms.AnchorStyles.Right)));
			this.btnSend.Location = new System.Drawing.Point(621, 420);
			this.btnSend.Name = "btnSend";
			this.btnSend.Size = new System.Drawing.Size(79, 23);
			this.btnSend.TabIndex = 2;
			this.btnSend.Text = "&Send";
			this.btnSend.Click += new System.EventHandler(this.btnSend_Click);
			// 
			// edUsers
			// 
			this.edUsers.Anchor = ((System.Windows.Forms.AnchorStyles)(((System.Windows.Forms.AnchorStyles.Top | System.Windows.Forms.AnchorStyles.Bottom) 
				| System.Windows.Forms.AnchorStyles.Right)));
			this.edUsers.IntegralHeight = false;
			this.edUsers.Items.AddRange(new object[] {
														 "[All Users]"});
			this.edUsers.Location = new System.Drawing.Point(588, 62);
			this.edUsers.Name = "edUsers";
			this.edUsers.Size = new System.Drawing.Size(112, 354);
			this.edUsers.TabIndex = 3;
			// 
			// edOutput
			// 
			this.edOutput.Anchor = ((System.Windows.Forms.AnchorStyles)((((System.Windows.Forms.AnchorStyles.Top | System.Windows.Forms.AnchorStyles.Bottom) 
				| System.Windows.Forms.AnchorStyles.Left) 
				| System.Windows.Forms.AnchorStyles.Right)));
			this.edOutput.BackColor = System.Drawing.SystemColors.Window;
			this.edOutput.Location = new System.Drawing.Point(12, 62);
			this.edOutput.Multiline = true;
			this.edOutput.Name = "edOutput";
			this.edOutput.ReadOnly = true;
			this.edOutput.ScrollBars = System.Windows.Forms.ScrollBars.Vertical;
			this.edOutput.Size = new System.Drawing.Size(570, 354);
			this.edOutput.TabIndex = 4;
			this.edOutput.Text = "";
			// 
			// events
			// 
			this.events.Channel = this.clientChannel;
			this.events.Message = this.message;
			this.events.SynchronizeControl = null;
			// 
			// clientChannel
			// 
			this.clientChannel.ClientGuid = new System.Guid("00000000-0000-0000-0000-000000000000");
			this.clientChannel.EventThreadPool = null;
			// 
			// frmMain
			// 
			this.AcceptButton = this.btnSend;
			this.AutoScaleBaseSize = new System.Drawing.Size(5, 13);
			this.ClientSize = new System.Drawing.Size(712, 454);
			this.Controls.Add(this.edOutput);
			this.Controls.Add(this.edText);
			this.Controls.Add(this.edUsers);
			this.Controls.Add(this.btnSend);
			this.Controls.Add(this.poweredByButton);
			this.Icon = ((System.Drawing.Icon)(resources.GetObject("$this.Icon")));
			this.Name = "frmMain";
			this.Text = "RemObjects SDK for .NET Client";
			this.Closing += new System.ComponentModel.CancelEventHandler(this.frmMain_Closing);
			this.Load += new System.EventHandler(this.Form1_Load);
			((System.ComponentModel.ISupportInitialize)(this.clientChannel)).EndInit();
			this.ResumeLayout(false);

		}
		#endregion
		#endregion

		ILoginService lLogin;
		IChatServerService lChat;

		[STAThread]
		static void Main() 
		{
			Application.Run(new frmMain());
		}

		private void Form1_Load(object sender, System.EventArgs e)
		{
			edUsers.SelectedIndex = 0;
			clientChannel.Hostname = "localhost";
			lLogin = CoLoginService.Create(message, clientChannel);
			lChat = CoChatServerService.Create(message, clientChannel);
			events.RegisterEventHandler(this, typeof(IChatEvents));
			using (LoginForm lFrm = new LoginForm())
			{
				lFrm.edNickname.Text = "User" + (DateTime.Now.Ticks % 0xffff).ToString("x");
				if (lFrm.ShowDialog() == DialogResult.Cancel)
					Application.Exit();
				lLogin.Login(lFrm.edNickname.Text);
			}
			Text = Text + " - " + clientChannel.ClientGuid.ToString();
		}

		private void SyncEvent(InvokeType aType, params object[] aArgs)
		{
			switch (aType)
			{
				case InvokeType.Message:
					if (aArgs[1] == null || ((string)aArgs[1]) == "")
						edOutput.Text += String.Format("<{0}> {1}\r\n", aArgs[0], aArgs[2]);
					else
						edOutput.Text += String.Format("<{0}: {2}> {1}\r\n", aArgs[0], aArgs[2], aArgs[1]);
					edOutput.SelectionStart = edOutput.Text.Length;
					edOutput.ScrollToCaret();
					break;
				case InvokeType.UserLogin:
					if (edUsers.Items.IndexOf(aArgs[0].ToString()) ==-1) 
						edUsers.Items.Add(aArgs[0].ToString());
					break;
				case InvokeType.UserLogout:
					int i = edUsers.Items.IndexOf(aArgs[0].ToString());
					if (i != -1)
						edUsers.Items.RemoveAt(i);
					break;
			}
		}

		#region IChatEvents Members

		public void Message(string From, string Target, string Message)
		{
			Invoke(new InvokeDelegate(SyncEvent), new object[] {InvokeType.Message, new object[] { From, Target, Message }});
		}

		public void UserLogin(string Nickname)
		{
			Invoke(new InvokeDelegate(SyncEvent), new object[] {InvokeType.UserLogin, new object[] { Nickname }});
		}

		public void UserLogout(string Nickname)
		{
			Invoke(new InvokeDelegate(SyncEvent), new object[] {InvokeType.UserLogout, new object[] { Nickname }});
		}

		#endregion

		private void btnSend_Click(object sender, System.EventArgs e)
		{
			int idx = edUsers.SelectedIndex;
			if (idx < 1)
				lChat.Talk(edText.Text);
			else
				lChat.TalkPrivate(edUsers.Items[idx] as string, edText.Text);
			edText.Text = "";
			ActiveControl = edText;
		}

		private void frmMain_Closing(object sender, System.ComponentModel.CancelEventArgs e)
		{
			events.UnregisterEventHandler(this); // no further events
			try
			{
				lLogin.Logout();
			} 
			catch 
			{
				// don't want an exception here
			}
		}
	}

	/*
	 * To avoid an unhandled exception of type 'System.Resources.MissingManifestResourceException' occurred in mscorlib.dll 
	 * Need to  move all of the other class definitions so that they appear after the form's class definition
	 * http://support.microsoft.com/default.aspx?scid=kb;en-us;Q318603
	 */
	enum InvokeType { Message, UserLogin, UserLogout }
	delegate void InvokeDelegate (InvokeType aType, params object[] aArgs);

}
