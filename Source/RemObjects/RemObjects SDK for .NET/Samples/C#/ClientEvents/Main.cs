using System;
using System.Drawing;
using System.Collections;
using System.ComponentModel;
using System.Windows.Forms;
using System.Data;
using RemObjects.Samples.MegaDemo;
using RemObjects.SDK;
using RemObjects.SDK.Types;

namespace ClientEvents
{
  public class MainForm : System.Windows.Forms.Form
  {
    #region Formdesigner Stuff
    private System.Windows.Forms.ProgressBar pb_Progress;
    private System.Windows.Forms.Label lbllabel1;
    private System.Windows.Forms.NumericUpDown ed_Bytes;
    private System.Windows.Forms.Button btn_Start;
    private System.Windows.Forms.Label lbllabel2;
    private System.Windows.Forms.Label label1;
    private System.Windows.Forms.Label label2;
    private System.Windows.Forms.Label label3;
    private System.Windows.Forms.Label lbllabel4;
    private System.Windows.Forms.Label lbl_BytesToSend;
    private System.Windows.Forms.Label lbl_BytesSent;
    private System.Windows.Forms.Label lbl_BytesToReceive;
    private System.Windows.Forms.Label lbl_BytesReceived;
    private System.Windows.Forms.GroupBox groupBox1;
    private System.Windows.Forms.GroupBox groupBox2;
    private System.Windows.Forms.RadioButton rb_IpHttp;
    private System.Windows.Forms.RadioButton rb_IpTcp;
    private System.Windows.Forms.RadioButton rb_WinInet;
    private System.Windows.Forms.ListBox lb_Events;
  	private RemObjects.SDK.BinMessage binMessage;
  	private RemObjects.SDK.IpTcpClientChannel ipTcpClientChannel;
  	private RemObjects.SDK.IpHttpClientChannel ipHttpClientChannel;
  	private RemObjects.SDK.WinInetHttpClientChannel winInetHttpClientChannel;
  	private System.Windows.Forms.CheckBox cb_RemoveProcessDelay;
  	private System.Windows.Forms.GroupBox gb_Channel;
    private System.ComponentModel.Container components = null;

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
    /// <summary>
    /// Required method for Designer support - do not modify
    /// the contents of this method with the code editor.
    /// </summary>
    private void InitializeComponent()
		{
			System.Resources.ResourceManager resources = new System.Resources.ResourceManager(typeof(MainForm));
			this.pb_Progress = new System.Windows.Forms.ProgressBar();
			this.lbllabel1 = new System.Windows.Forms.Label();
			this.ed_Bytes = new System.Windows.Forms.NumericUpDown();
			this.btn_Start = new System.Windows.Forms.Button();
			this.lbllabel2 = new System.Windows.Forms.Label();
			this.label1 = new System.Windows.Forms.Label();
			this.label2 = new System.Windows.Forms.Label();
			this.label3 = new System.Windows.Forms.Label();
			this.lbllabel4 = new System.Windows.Forms.Label();
			this.lbl_BytesToSend = new System.Windows.Forms.Label();
			this.lbl_BytesSent = new System.Windows.Forms.Label();
			this.lbl_BytesToReceive = new System.Windows.Forms.Label();
			this.lbl_BytesReceived = new System.Windows.Forms.Label();
			this.binMessage = new RemObjects.SDK.BinMessage();
			this.ipTcpClientChannel = new RemObjects.SDK.IpTcpClientChannel();
			this.ipHttpClientChannel = new RemObjects.SDK.IpHttpClientChannel();
			this.winInetHttpClientChannel = new RemObjects.SDK.WinInetHttpClientChannel();
			this.groupBox1 = new System.Windows.Forms.GroupBox();
			this.cb_RemoveProcessDelay = new System.Windows.Forms.CheckBox();
			this.groupBox2 = new System.Windows.Forms.GroupBox();
			this.gb_Channel = new System.Windows.Forms.GroupBox();
			this.rb_WinInet = new System.Windows.Forms.RadioButton();
			this.rb_IpTcp = new System.Windows.Forms.RadioButton();
			this.rb_IpHttp = new System.Windows.Forms.RadioButton();
			this.lb_Events = new System.Windows.Forms.ListBox();
			((System.ComponentModel.ISupportInitialize)(this.ed_Bytes)).BeginInit();
			this.groupBox1.SuspendLayout();
			this.groupBox2.SuspendLayout();
			this.gb_Channel.SuspendLayout();
			this.SuspendLayout();
			// 
			// pb_Progress
			// 
			this.pb_Progress.Location = new System.Drawing.Point(16, 48);
			this.pb_Progress.Name = "pb_Progress";
			this.pb_Progress.Size = new System.Drawing.Size(224, 23);
			this.pb_Progress.TabIndex = 0;
			// 
			// lbllabel1
			// 
			this.lbllabel1.AutoSize = true;
			this.lbllabel1.Location = new System.Drawing.Point(16, 49);
			this.lbllabel1.Name = "lbllabel1";
			this.lbllabel1.Size = new System.Drawing.Size(133, 16);
			this.lbllabel1.TabIndex = 1;
			this.lbllabel1.Text = "Number of Bytes to Echo:";
			// 
			// ed_Bytes
			// 
			this.ed_Bytes.Location = new System.Drawing.Point(160, 47);
			this.ed_Bytes.Maximum = new decimal(new int[] {
						10485760,
						0,
						0,
						0});
			this.ed_Bytes.Name = "ed_Bytes";
			this.ed_Bytes.Size = new System.Drawing.Size(80, 20);
			this.ed_Bytes.TabIndex = 2;
			this.ed_Bytes.TextAlign = System.Windows.Forms.HorizontalAlignment.Right;
			this.ed_Bytes.Value = new decimal(new int[] {
						1048573,
						0,
						0,
						0});
			// 
			// btn_Start
			// 
			this.btn_Start.Location = new System.Drawing.Point(16, 80);
			this.btn_Start.Name = "btn_Start";
			this.btn_Start.Size = new System.Drawing.Size(224, 23);
			this.btn_Start.TabIndex = 3;
			this.btn_Start.Text = "Start";
			this.btn_Start.Click += new System.EventHandler(this.btn_Start_Click);
			// 
			// lbllabel2
			// 
			this.lbllabel2.Location = new System.Drawing.Point(16, 24);
			this.lbllabel2.Name = "lbllabel2";
			this.lbllabel2.TabIndex = 4;
			this.lbllabel2.Text = "Progress:";
			// 
			// label1
			// 
			this.label1.AutoSize = true;
			this.label1.Location = new System.Drawing.Point(16, 80);
			this.label1.Name = "label1";
			this.label1.Size = new System.Drawing.Size(78, 16);
			this.label1.TabIndex = 5;
			this.label1.Text = "Bytes to Send:";
			// 
			// label2
			// 
			this.label2.AutoSize = true;
			this.label2.Location = new System.Drawing.Point(16, 104);
			this.label2.Name = "label2";
			this.label2.Size = new System.Drawing.Size(62, 16);
			this.label2.TabIndex = 6;
			this.label2.Text = "Bytes Sent:";
			// 
			// label3
			// 
			this.label3.AutoSize = true;
			this.label3.Location = new System.Drawing.Point(16, 128);
			this.label3.Name = "label3";
			this.label3.Size = new System.Drawing.Size(92, 16);
			this.label3.TabIndex = 7;
			this.label3.Text = "Bytes to Receive:";
			// 
			// lbllabel4
			// 
			this.lbllabel4.AutoSize = true;
			this.lbllabel4.Location = new System.Drawing.Point(16, 152);
			this.lbllabel4.Name = "lbllabel4";
			this.lbllabel4.Size = new System.Drawing.Size(86, 16);
			this.lbllabel4.TabIndex = 8;
			this.lbllabel4.Text = "Bytes Reveived:";
			// 
			// lbl_BytesToSend
			// 
			this.lbl_BytesToSend.AutoSize = true;
			this.lbl_BytesToSend.Location = new System.Drawing.Point(123, 80);
			this.lbl_BytesToSend.Name = "lbl_BytesToSend";
			this.lbl_BytesToSend.Size = new System.Drawing.Size(8, 16);
			this.lbl_BytesToSend.TabIndex = 9;
			this.lbl_BytesToSend.Text = "-";
			// 
			// lbl_BytesSent
			// 
			this.lbl_BytesSent.AutoSize = true;
			this.lbl_BytesSent.Location = new System.Drawing.Point(123, 104);
			this.lbl_BytesSent.Name = "lbl_BytesSent";
			this.lbl_BytesSent.Size = new System.Drawing.Size(8, 16);
			this.lbl_BytesSent.TabIndex = 10;
			this.lbl_BytesSent.Text = "-";
			// 
			// lbl_BytesToReceive
			// 
			this.lbl_BytesToReceive.AutoSize = true;
			this.lbl_BytesToReceive.Location = new System.Drawing.Point(123, 128);
			this.lbl_BytesToReceive.Name = "lbl_BytesToReceive";
			this.lbl_BytesToReceive.Size = new System.Drawing.Size(8, 16);
			this.lbl_BytesToReceive.TabIndex = 11;
			this.lbl_BytesToReceive.Text = "-";
			// 
			// lbl_BytesReceived
			// 
			this.lbl_BytesReceived.AutoSize = true;
			this.lbl_BytesReceived.Location = new System.Drawing.Point(123, 152);
			this.lbl_BytesReceived.Name = "lbl_BytesReceived";
			this.lbl_BytesReceived.Size = new System.Drawing.Size(8, 16);
			this.lbl_BytesReceived.TabIndex = 12;
			this.lbl_BytesReceived.Text = "-";
			// 
			// binMessage
			// 
			this.binMessage.MaxDecompressedMessageSize = 52428800;
			this.binMessage.MaxMessageSize = 52428800;
			this.binMessage.OnFinalizeMessage += new RemObjects.SDK.FinalizeMessageEventHandler(this.binMessage1_OnFinalizeMessage);
			this.binMessage.AfterReadMessageParam += new RemObjects.SDK.MessageParamEventHander(this.binMessage1_AfterReadMessageParam);
			this.binMessage.BeforeWriteMessageParam += new RemObjects.SDK.MessageParamEventHander(this.binMessage1_BeforeWriteMessageParam);
			this.binMessage.OnInitializeMessage += new RemObjects.SDK.InitializeMessageEventHandler(this.binMessage1_OnInitializeMessage);
			// 
			// ipTcpClientChannel
			// 
			this.ipTcpClientChannel.OnTransferStart += new RemObjects.SDK.TransferStartEventHandler(this.ipTcpClientChannel1_OnTransferStart);
			this.ipTcpClientChannel.OnTransferProgress += new RemObjects.SDK.TransferProgressEventHandler(this.ipTcpClientChannel1_OnTransferProgress);
			this.ipTcpClientChannel.OnTransferEnd += new RemObjects.SDK.TransferEndEventHandler(this.ipTcpClientChannel1_OnTransferEnd);
			// 
			// ipHttpClientChannel
			// 
			this.ipHttpClientChannel.OnTransferStart += new RemObjects.SDK.TransferStartEventHandler(this.ipTcpClientChannel1_OnTransferStart);
			this.ipHttpClientChannel.OnTransferProgress += new RemObjects.SDK.TransferProgressEventHandler(this.ipTcpClientChannel1_OnTransferProgress);
			this.ipHttpClientChannel.OnTransferEnd += new RemObjects.SDK.TransferEndEventHandler(this.ipTcpClientChannel1_OnTransferEnd);
			// 
			// winInetHttpClientChannel
			// 
			this.winInetHttpClientChannel.OnTransferStart += new RemObjects.SDK.TransferStartEventHandler(this.ipTcpClientChannel1_OnTransferStart);
			this.winInetHttpClientChannel.OnTransferEnd += new RemObjects.SDK.TransferEndEventHandler(this.ipTcpClientChannel1_OnTransferEnd);
			this.winInetHttpClientChannel.OnTransferProgress += new RemObjects.SDK.TransferProgressEventHandler(this.ipTcpClientChannel1_OnTransferProgress);
			// 
			// groupBox1
			// 
			this.groupBox1.Controls.Add(this.cb_RemoveProcessDelay);
			this.groupBox1.Controls.Add(this.lbllabel1);
			this.groupBox1.Controls.Add(this.ed_Bytes);
			this.groupBox1.Controls.Add(this.btn_Start);
			this.groupBox1.Location = new System.Drawing.Point(8, 8);
			this.groupBox1.Name = "groupBox1";
			this.groupBox1.Size = new System.Drawing.Size(256, 112);
			this.groupBox1.TabIndex = 14;
			this.groupBox1.TabStop = false;
			this.groupBox1.Text = " Task ";
			// 
			// cb_RemoveProcessDelay
			// 
			this.cb_RemoveProcessDelay.Location = new System.Drawing.Point(16, 17);
			this.cb_RemoveProcessDelay.Name = "cb_RemoveProcessDelay";
			this.cb_RemoveProcessDelay.Size = new System.Drawing.Size(216, 24);
			this.cb_RemoveProcessDelay.TabIndex = 15;
			this.cb_RemoveProcessDelay.Text = "Remove transfer delay";
			// 
			// groupBox2
			// 
			this.groupBox2.Controls.Add(this.lbl_BytesToReceive);
			this.groupBox2.Controls.Add(this.lbl_BytesReceived);
			this.groupBox2.Controls.Add(this.lbllabel2);
			this.groupBox2.Controls.Add(this.label1);
			this.groupBox2.Controls.Add(this.label2);
			this.groupBox2.Controls.Add(this.label3);
			this.groupBox2.Controls.Add(this.lbllabel4);
			this.groupBox2.Controls.Add(this.lbl_BytesToSend);
			this.groupBox2.Controls.Add(this.pb_Progress);
			this.groupBox2.Controls.Add(this.lbl_BytesSent);
			this.groupBox2.Location = new System.Drawing.Point(8, 128);
			this.groupBox2.Name = "groupBox2";
			this.groupBox2.Size = new System.Drawing.Size(256, 184);
			this.groupBox2.TabIndex = 15;
			this.groupBox2.TabStop = false;
			this.groupBox2.Text = " Progress ";
			// 
			// gb_Channel
			// 
			this.gb_Channel.Controls.Add(this.rb_WinInet);
			this.gb_Channel.Controls.Add(this.rb_IpTcp);
			this.gb_Channel.Controls.Add(this.rb_IpHttp);
			this.gb_Channel.Location = new System.Drawing.Point(272, 8);
			this.gb_Channel.Name = "gb_Channel";
			this.gb_Channel.Size = new System.Drawing.Size(272, 112);
			this.gb_Channel.TabIndex = 16;
			this.gb_Channel.TabStop = false;
			this.gb_Channel.Text = " Channel ";
			// 
			// rb_WinInet
			// 
			this.rb_WinInet.Location = new System.Drawing.Point(8, 72);
			this.rb_WinInet.Name = "rb_WinInet";
			this.rb_WinInet.TabIndex = 2;
			this.rb_WinInet.Text = "WinInet HTTP";
			// 
			// rb_IpTcp
			// 
			this.rb_IpTcp.Location = new System.Drawing.Point(8, 48);
			this.rb_IpTcp.Name = "rb_IpTcp";
			this.rb_IpTcp.Size = new System.Drawing.Size(120, 24);
			this.rb_IpTcp.TabIndex = 1;
			this.rb_IpTcp.Text = "Internet Pack TCP";
			// 
			// rb_IpHttp
			// 
			this.rb_IpHttp.Checked = true;
			this.rb_IpHttp.Location = new System.Drawing.Point(8, 24);
			this.rb_IpHttp.Name = "rb_IpHttp";
			this.rb_IpHttp.Size = new System.Drawing.Size(128, 24);
			this.rb_IpHttp.TabIndex = 0;
			this.rb_IpHttp.TabStop = true;
			this.rb_IpHttp.Text = "Internet Pack HTTP";
			// 
			// lb_Events
			// 
			this.lb_Events.Location = new System.Drawing.Point(272, 136);
			this.lb_Events.Name = "lb_Events";
			this.lb_Events.Size = new System.Drawing.Size(272, 173);
			this.lb_Events.TabIndex = 17;
			// 
			// MainForm
			// 
			this.AutoScaleBaseSize = new System.Drawing.Size(5, 13);
			this.ClientSize = new System.Drawing.Size(552, 318);
			this.Controls.Add(this.lb_Events);
			this.Controls.Add(this.gb_Channel);
			this.Controls.Add(this.groupBox2);
			this.Controls.Add(this.groupBox1);
			this.Icon = ((System.Drawing.Icon)(resources.GetObject("$this.Icon")));
			this.Name = "MainForm";
			this.Text = "RemObjcts SDK for .NET - Events Sample";
			((System.ComponentModel.ISupportInitialize)(this.ed_Bytes)).EndInit();
			this.groupBox1.ResumeLayout(false);
			this.groupBox2.ResumeLayout(false);
			this.gb_Channel.ResumeLayout(false);
			this.ResumeLayout(false);
		}
    #endregion

    [STAThread]
    static void Main() 
    {
	  Application.Run(new MainForm());
    }
    #endregion



    private void binMessage1_AfterReadMessageParam(object aSender, RemObjects.SDK.MessageParamEventArgs ea)
    {
      Log(aSender, String.Format("AfterReadParam: {0}: {1}, StreamAs {2}", ea.Name, ea.Type.Name, ea.StreamAs.ToString()));
    }

    private void binMessage1_BeforeWriteMessageParam(object aSender, RemObjects.SDK.MessageParamEventArgs ea)
    {
      Log(aSender, String.Format("BeforeWriteParam: {0}: {1}, StreamAs {2}", ea.Name, ea.Type.Name, ea.StreamAs.ToString()));
    }

    private void binMessage1_OnFinalizeMessage(object aSender, System.EventArgs ea)
    {
		  Log(aSender, "OnFinalizeMessage");
    }

    private void binMessage1_OnInitializeMessage(object aSender, RemObjects.SDK.InitMessageEventArgs ea)
    {
      Log(aSender, String.Format("OnInitializeMessage: {0}.{1}", ea.InterfaceName, ea.MessageName));
    }

    private void ipTcpClientChannel1_AfterReceiveStream(object aSender, StreamEventArgs ea)
    {
      Log(aSender, String.Format("AfterReceiveStream: stream is {0} bytes.", ea.Stream.Length));
    }

    private void ipTcpClientChannel1_BeforeSendStream(object aSender, StreamEventArgs ea)
    {
		  Log(aSender, String.Format("BeforeSendStream: stream is {0} bytes.", ea.Stream.Length));
    }

    private void ipTcpClientChannel1_OnTransferEnd(object aSender, RemObjects.SDK.TransferEndEventArgs ea)
    {
      if (ea.TransferDirection == TransferDirection.Send)
      {
        lbl_BytesSent.Text = String.Format("Done ({0} bytes)", lbl_BytesSent.Text);
      }
      else
      {
        lbl_BytesReceived.Text = String.Format("Done ({0} bytes)", lbl_BytesReceived.Text);
      }
      Application.DoEvents();
    }

    private void ipTcpClientChannel1_OnTransferProgress(object aSender, RemObjects.SDK.TransferProgressEventArgs ea)
    {
      if (ea.TransferDirection == TransferDirection.Send)
      {
        lbl_BytesSent.Text = ea.Current.ToString();
      }
      else
      {
        lbl_BytesReceived.Text = ea.Current.ToString();
      }
      pb_Progress.Value = (int)ea.Current;
      Application.DoEvents();
	  if (!cb_RemoveProcessDelay.Checked) System.Threading.Thread.Sleep(250);
    }

    private void ipTcpClientChannel1_OnTransferStart(object aSender, RemObjects.SDK.TransferStartEventArgs ea)
    {
      if (ea.TransferDirection == TransferDirection.Send)
      {
        lbl_BytesToSend.Text = ea.Total.ToString();
        lbl_BytesSent.Text = "-";
      }
      else
      {
        lbl_BytesToReceive.Text = ea.Total.ToString();
        lbl_BytesReceived.Text = "-";
      }
      pb_Progress.Maximum = (int)ea.Total;
      pb_Progress.Value = 0;
      Application.DoEvents();
    }

    private void Log(object aSender, string aMessage)
    {
      lb_Events.Items.Add(aMessage);
    }


    private void btn_Start_Click(object sender, System.EventArgs e)
    {
	
	  this.Cursor = Cursors.WaitCursor;	
      btn_Start.Enabled = false;
	  gb_Channel.Enabled = false;
	  lb_Events.Items.Clear();
      try
      {
        lbl_BytesToSend.Text = "-";
        lbl_BytesSent.Text = "-";
        lbl_BytesToReceive.Text = "-";
        lbl_BytesReceived.Text = "-";

        ClientChannel lChannel;
        if (rb_IpHttp.Checked)
          lChannel = ipHttpClientChannel;
        else if (rb_IpTcp.Checked)
          lChannel = ipTcpClientChannel;
        else
          lChannel = winInetHttpClientChannel;

        binMessage.UseCompression = false;
        IMegaDemoService lService = CoMegaDemoService.Create(binMessage, lChannel);
        Binary lBinary = new Binary(new byte[(int)ed_Bytes.Value]);
        Binary lOutBinary;
        lService.EchoBinary(lBinary, out lOutBinary);
        Log(this, "--- done ---");
        
      }
      catch (Exception E)
      {
        MessageBox.Show(E.Message);
      }
      finally
      {
        btn_Start.Enabled = true;
	    gb_Channel.Enabled = true;
		this.Cursor = Cursors.Default;
      }

    }

  }
}
