using System;
using System.Drawing;
using System.Collections;
using System.Windows.Forms;
using System.Data;
using ChatServer;

namespace ChatClient_CF
{
	/// <summary>
	/// Summary description for Form1.
	/// </summary>
	public class MainForm : System.Windows.Forms.Form, IChatEvents
	{
    private System.Windows.Forms.TextBox ed_Message;
    private System.Windows.Forms.MenuItem mu_Login;
    private System.Windows.Forms.MenuItem mu_Logout;
    private System.Windows.Forms.MenuItem mu_Send;
		private System.Windows.Forms.MainMenu mainMenu1;

    private RemObjects.SDK.EventReceiver eventReceiver;
    private RemObjects.SDK.BinMessage binMessage;
    private RemObjects.SDK.IpHttpClientChannel mainChannel;
    private System.Windows.Forms.ListBox lb_Chat;
    private System.Windows.Forms.MenuItem lbl_PollInterval;
    private Microsoft.WindowsCE.Forms.InputPanel inputPanel1;
    private System.Windows.Forms.MenuItem mu_Tools;
    private System.Windows.Forms.MenuItem mu_Options;
    private RemObjects.SDK.IpHttpClientChannel eventChannel; 
    
    #region Construction & Disposition
    public MainForm()
		{
			//
			// Required for Windows Form Designer support
			//
			InitializeComponent();

      //MinimizeBox = false;

      fFullHeight = inputPanel1.VisibleDesktop.Bottom;

      this.binMessage = new RemObjects.SDK.BinMessage();
      this.mainChannel = new RemObjects.SDK.IpHttpClientChannel();
      this.eventChannel = new RemObjects.SDK.IpHttpClientChannel();
      this.eventReceiver = new RemObjects.SDK.EventReceiver();
      // 
      // eventReceiver
      // 
      this.eventReceiver.Channel = this.eventChannel;
      this.eventReceiver.Message = this.binMessage;
      this.eventReceiver.OnPollIntervalChanged += new System.EventHandler(this.eventReceiver_OnPollIntervalChanged);
      this.eventReceiver.OnPollException += new RemObjects.SDK.ExceptionEventHandler(this.eventReceiver_OnPollException);

      this.mainChannel.TargetUrl = "http://mervyn:8099/bin";
      this.eventChannel.TargetUrl = this.mainChannel.TargetUrl;
    }

		protected override void Dispose( bool disposing )
		{
      base.Dispose( disposing );
    }
    #endregion

    #region Windows Form Designer generated code
		private void InitializeComponent()
		{
      System.Resources.ResourceManager resources = new System.Resources.ResourceManager(typeof(MainForm));
      this.mainMenu1 = new System.Windows.Forms.MainMenu();
      this.mu_Login = new System.Windows.Forms.MenuItem();
      this.mu_Logout = new System.Windows.Forms.MenuItem();
      this.mu_Send = new System.Windows.Forms.MenuItem();
      this.mu_Tools = new System.Windows.Forms.MenuItem();
      this.mu_Options = new System.Windows.Forms.MenuItem();
      this.lbl_PollInterval = new System.Windows.Forms.MenuItem();
      this.ed_Message = new System.Windows.Forms.TextBox();
      this.lb_Chat = new System.Windows.Forms.ListBox();
      this.inputPanel1 = new Microsoft.WindowsCE.Forms.InputPanel();
      // 
      // mainMenu1
      // 
      this.mainMenu1.MenuItems.Add(this.mu_Login);
      this.mainMenu1.MenuItems.Add(this.mu_Logout);
      this.mainMenu1.MenuItems.Add(this.mu_Send);
      this.mainMenu1.MenuItems.Add(this.mu_Tools);
      this.mainMenu1.MenuItems.Add(this.lbl_PollInterval);
      // 
      // mu_Login
      // 
      this.mu_Login.Enabled = false;
      this.mu_Login.Text = "Login";
      this.mu_Login.Click += new System.EventHandler(this.mu_Login_Click);
      // 
      // mu_Logout
      // 
      this.mu_Logout.Enabled = false;
      this.mu_Logout.Text = "Logout";
      this.mu_Logout.Click += new System.EventHandler(this.mu_Logout_Click);
      // 
      // mu_Send
      // 
      this.mu_Send.Enabled = false;
      this.mu_Send.Text = "Send";
      this.mu_Send.Click += new System.EventHandler(this.mu_Send_Click);
      // 
      // mu_Tools
      // 
      this.mu_Tools.MenuItems.Add(this.mu_Options);
      this.mu_Tools.Text = "Tools";
      // 
      // mu_Options
      // 
      this.mu_Options.Text = "Setup";
      this.mu_Options.Click += new System.EventHandler(this.mu_Options_Click);
      // 
      // lbl_PollInterval
      // 
      this.lbl_PollInterval.Enabled = false;
      this.lbl_PollInterval.Text = "[]";
      // 
      // ed_Message
      // 
      this.ed_Message.AcceptsReturn = true;
      this.ed_Message.ForeColor = System.Drawing.SystemColors.GrayText;
      this.ed_Message.Location = new System.Drawing.Point(8, 240);
      this.ed_Message.Size = new System.Drawing.Size(224, 22);
      this.ed_Message.Text = "<Login Name>";
      this.ed_Message.KeyDown += new System.Windows.Forms.KeyEventHandler(this.ed_Message_KeyDown);
      this.ed_Message.LostFocus += new System.EventHandler(this.ed_Message_LostFocus);
      this.ed_Message.GotFocus += new System.EventHandler(this.textBox1_GotFocus);
      this.ed_Message.TextChanged += new System.EventHandler(this.ed_Message_TextChanged);
      // 
      // lb_Chat
      // 
      this.lb_Chat.Location = new System.Drawing.Point(8, 8);
      this.lb_Chat.Size = new System.Drawing.Size(224, 226);
      // 
      // inputPanel1
      // 
      this.inputPanel1.EnabledChanged += new System.EventHandler(this.inputPanel1_EnabledChanged);
      // 
      // MainForm
      // 
      this.Controls.Add(this.lb_Chat);
      this.Controls.Add(this.ed_Message);
      this.Icon = ((System.Drawing.Icon)(resources.GetObject("$this.Icon")));
      this.Menu = this.mainMenu1;
      this.Text = "RemObjects Chat";

    }
		#endregion

    #region EntryPoint
		static void Main() 
		{
			Application.Run(new MainForm());
		}
    #endregion

    #region IChatEvents
    
    public void OnUserEntered(string aUser)
    {
      lb_Chat.Items.Add(String.Format("* user {0} joined the chat.", aUser));
    }

    public void OnUserLeft(string aUser)
    {
      lb_Chat.Items.Add(String.Format("* user {0} left the chat.", aUser));
    }

    public void OnMessage(string aFrom, string aMessage)
    {
      lb_Chat.Items.Add(String.Format("<{0}> {1}",aFrom, aMessage));
    }
    #endregion

    private bool fLoggedIn;
    private string fLoginName;
    private int fFullHeight;

    private void textBox1_GotFocus(object sender, System.EventArgs e)
    {
      inputPanel1.Enabled = true;
      if (fLoggedIn) return;
      if (ed_Message.Text == "<Login Name>")
      {
        ed_Message.ForeColor = SystemColors.WindowText;
        ed_Message.Text = "";
      }
    }

    private void ed_Message_LostFocus(object sender, System.EventArgs e)
    {
      inputPanel1.Enabled = false;
      if (fLoggedIn) return;
      if (ed_Message.Text == "")
      {
        ed_Message.ForeColor = SystemColors.GrayText;
        ed_Message.Text = "<Login Name>";
      }
    }

    private void ed_Message_TextChanged(object sender, System.EventArgs e)
    {
      if (fLoggedIn)
      {
        mu_Send.Enabled = (ed_Message.Text != "");
      }
      else
      {
        mu_Login.Enabled = (ed_Message.Text != "" && ed_Message.Text != "<Login Name>");
      }
    }

    private void mu_Login_Click(object sender, System.EventArgs e)
    {
      CoChatService.Create(binMessage, mainChannel).Enter(ed_Message.Text, "xxx");
      eventReceiver.RegisterEventHandler(this);
      
      fLoginName = ed_Message.Text;
      fLoggedIn = true;

      ed_Message.Text = "Hello!";
      mu_Logout.Enabled = true;
      mu_Login.Enabled = false;

      eventReceiver_OnPollIntervalChanged(eventReceiver, EventArgs.Empty);
    }

    private void mu_Logout_Click(object sender, System.EventArgs e)
    {
      CoChatService.Create(binMessage, mainChannel).Leave();
      eventReceiver.UnregisterEventHandler(this);
      
      fLoggedIn = false;
      ed_Message.Text = fLoginName;

      mu_Logout.Enabled = false;
      mu_Send.Enabled = false;
    }

    private void mu_Send_Click(object sender, System.EventArgs e)
    {
      CoChatService.Create(binMessage, mainChannel).SendMessage(ed_Message.Text);
    }
  
    private void eventReceiver_OnPollIntervalChanged(object sender, System.EventArgs e)
    {
      lbl_PollInterval.Text = eventReceiver.CurrentPollInterval.ToString()+"s";
    }

    private void eventReceiver_OnPollException(object aSender, RemObjects.SDK.ExceptionEventArgs ea)
    {
      lb_Chat.Items.Add(String.Format("# error: ({0}) {1}",ea.Exception.GetType().Name, ea.Exception.Message));    
    }

    private int fDiff, fOldHeight;
    private void inputPanel1_EnabledChanged(object sender, System.EventArgs e)
    {
      if (inputPanel1.Enabled) 
      { 
        fDiff = fFullHeight - inputPanel1.VisibleDesktop.Bottom - 24;
        fOldHeight = lb_Chat.Height;
        lb_Chat.Height -= fDiff;
        ed_Message.Top -= fDiff;
      }
      else 
      {
        lb_Chat.Height = fOldHeight;
        ed_Message.Top += fDiff;
      }
    }

    private string fSavedCaption;
    private void mu_Options_Click(object sender, System.EventArgs e)
    {

      fSavedCaption = this.Text;
      this.Text = "";
      try
      {

        Setup lSetup = new Setup();
        lSetup.Text = fSavedCaption;
        lSetup.ServerUrl = mainChannel.TargetUrl;
        if (lSetup.ShowDialog() == DialogResult.OK)
        {
          mainChannel.TargetUrl = lSetup.ServerUrl;
          eventChannel.TargetUrl = lSetup.ServerUrl;
        }
      }
      finally
      {
        this.Text = fSavedCaption;
        this.BringToFront();
      }

    }

    private void ed_Message_KeyDown(object sender, System.Windows.Forms.KeyEventArgs e)
    {
      if (e.KeyCode != Keys.Enter) return;
      
      if (fLoggedIn)
      {
        if (mu_Send.Enabled)
          mu_Send_Click(this, EventArgs.Empty);
      }
      else
      {
        if (mu_Login.Enabled)
          mu_Login_Click(this, EventArgs.Empty);
      }
    }

  }
}
