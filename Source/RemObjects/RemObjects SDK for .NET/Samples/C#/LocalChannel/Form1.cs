using System;
using System.Drawing;
using System.Collections;
using System.ComponentModel;
using System.Windows.Forms;
using System.Data;

namespace LocalChannel
{
	/// <summary>
	/// Summary description for Form1.
	/// </summary>
	public class Form1 : System.Windows.Forms.Form
	{
    private RemObjects.SDK.Server.LocalServerChannel localServerChannel;
    private RemObjects.SDK.LocalClientChannel localClientChannel;
    private RemObjects.SDK.BinMessage serverBinMessage;
    private RemObjects.SDK.BinMessage clientBinMessage;
    private System.Windows.Forms.Button btn_Sum;
    private System.Windows.Forms.TextBox ed_A;
    private System.Windows.Forms.TextBox ed_B;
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
      this.localServerChannel = new RemObjects.SDK.Server.LocalServerChannel();
      this.localClientChannel = new RemObjects.SDK.LocalClientChannel();
      this.serverBinMessage = new RemObjects.SDK.BinMessage();
      this.clientBinMessage = new RemObjects.SDK.BinMessage();
      this.ed_A = new System.Windows.Forms.TextBox();
      this.ed_B = new System.Windows.Forms.TextBox();
      this.btn_Sum = new System.Windows.Forms.Button();
      ((System.ComponentModel.ISupportInitialize)(this.localServerChannel)).BeginInit();
      this.SuspendLayout();
      // 
      // localServerChannel
      // 
      this.localServerChannel.Dispatchers.Add(new RemObjects.SDK.Server.MessageDispatcher("bin", this.serverBinMessage));
      // 
      // localClientChannel
      // 
      this.localClientChannel.Server = this.localServerChannel;
      // 
      // ed_A
      // 
      this.ed_A.Location = new System.Drawing.Point(8, 16);
      this.ed_A.Name = "ed_A";
      this.ed_A.TabIndex = 0;
      this.ed_A.Text = "5";
      // 
      // ed_B
      // 
      this.ed_B.Location = new System.Drawing.Point(120, 16);
      this.ed_B.Name = "ed_B";
      this.ed_B.TabIndex = 1;
      this.ed_B.Text = "37";
      // 
      // btn_Sum
      // 
      this.btn_Sum.Location = new System.Drawing.Point(8, 48);
      this.btn_Sum.Name = "btn_Sum";
      this.btn_Sum.Size = new System.Drawing.Size(211, 23);
      this.btn_Sum.TabIndex = 2;
      this.btn_Sum.Text = "Sum";
      this.btn_Sum.Click += new System.EventHandler(this.btn_Sum_Click);
      // 
      // Form1
      // 
      this.AutoScaleBaseSize = new System.Drawing.Size(5, 13);
      this.ClientSize = new System.Drawing.Size(232, 86);
      this.Controls.Add(this.btn_Sum);
      this.Controls.Add(this.ed_B);
      this.Controls.Add(this.ed_A);
      this.Icon = ((System.Drawing.Icon)(resources.GetObject("$this.Icon")));
      this.Name = "Form1";
      this.Text = "Local Channel";
      ((System.ComponentModel.ISupportInitialize)(this.localServerChannel)).EndInit();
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

    private void btn_Sum_Click(object sender, System.EventArgs e)
    {
      INewService s = CoNewService.Create(clientBinMessage, localClientChannel);
      MessageBox.Show(s.Sum(Int32.Parse(ed_A.Text), Int32.Parse(ed_B.Text)).ToString());
    }
	}
}
