using System;
using System.ComponentModel;
using System.Data;
using System.Drawing;
using System.Text;
using System.Windows.Forms;

namespace ChatServer
{
  public class MainForm : Form
  {
    #region Windows Form Designer generated code

    /// <summary>
    /// Required designer variable.
    /// </summary>
    private System.ComponentModel.IContainer components = null;
    private RemObjects.SDK.PoweredByButton poweredByButton1;
    private RemObjects.SDK.Server.SuperTcpServerChannel serverChannel;
    private RemObjects.SDK.Server.MemorySessionManager mgr;
    private RemObjects.SDK.BinMessage message;
    private RemObjects.SDK.Server.EventSinkManager events;
    private RemObjects.SDK.Server.MemoryMessageQueueManager mqueue;

    /// <summary>
    /// Required method for Designer support - do not modify
    /// the contents of this method with the code editor.
    /// </summary>
    private void InitializeComponent()
    {
		this.components = new System.ComponentModel.Container();
		System.Resources.ResourceManager resources = new System.Resources.ResourceManager(typeof(MainForm));
		this.poweredByButton1 = new RemObjects.SDK.PoweredByButton();
		this.serverChannel = new RemObjects.SDK.Server.SuperTcpServerChannel(this.components);
		this.message = new RemObjects.SDK.BinMessage();
		this.mgr = new RemObjects.SDK.Server.MemorySessionManager(this.components);
		this.events = new RemObjects.SDK.Server.EventSinkManager();
		this.mqueue = new RemObjects.SDK.Server.MemoryMessageQueueManager();
		((System.ComponentModel.ISupportInitialize)(this.serverChannel)).BeginInit();
		this.SuspendLayout();
		// 
		// poweredByButton1
		// 
		this.poweredByButton1.ApplicationType = RemObjects.SDK.ApplicationType.Server;
		this.poweredByButton1.Cursor = System.Windows.Forms.Cursors.Hand;
		this.poweredByButton1.Location = new System.Drawing.Point(13, 12);
		this.poweredByButton1.Name = "poweredByButton1";
		this.poweredByButton1.Size = new System.Drawing.Size(212, 48);
		this.poweredByButton1.TabIndex = 0;
		this.poweredByButton1.Text = "poweredByButton1";
		// 
		// serverChannel
		// 
		this.serverChannel.Dispatchers.Add(new RemObjects.SDK.Server.MessageDispatcher("bin", this.message));
		this.serverChannel.ThreadPool = null;
		// 
		// events
		// 
		this.events.Message = this.message;
		// 
		// MainForm
		// 
		this.AutoScaleBaseSize = new System.Drawing.Size(5, 13);
		this.ClientSize = new System.Drawing.Size(236, 70);
		this.Controls.Add(this.poweredByButton1);
		this.Icon = ((System.Drawing.Icon)(resources.GetObject("$this.Icon")));
		this.Name = "MainForm";
		this.Text = "Main";
		((System.ComponentModel.ISupportInitialize)(this.serverChannel)).EndInit();
		this.ResumeLayout(false);

	}

    #endregion

    /// <summary>
    /// Clean up any resources being used.
    /// </summary>
    /// <param name="disposing">true if managed resources should be disposed; otherwise, false.</param>
    protected override void Dispose(bool disposing)
    {
      if (disposing && (components != null))
      {
        components.Dispose();
      }
      base.Dispose(disposing);
    }

    public MainForm()
    {
      InitializeComponent();
      serverChannel.Activate();
    }

    public static void Main()
    {
      Application.EnableVisualStyles();
      Application.Run(new MainForm());
    }
  }
}