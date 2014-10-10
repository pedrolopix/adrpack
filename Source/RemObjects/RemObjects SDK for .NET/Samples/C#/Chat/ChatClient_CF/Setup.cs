using System;
using System.Drawing;
using System.Collections;
using System.ComponentModel;
using System.Windows.Forms;

namespace ChatClient_CF
{
	/// <summary>
	/// Summary description for Setup.
	/// </summary>
	public class Setup : System.Windows.Forms.Form
	{
    private System.Windows.Forms.TextBox ed_ServerUrl;
    private System.Windows.Forms.PictureBox pictureBox1;
    private System.Windows.Forms.PictureBox pictureBox2;
    private System.Windows.Forms.Label label1;
  
		public Setup()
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
			base.Dispose( disposing );
		}

		#region Windows Form Designer generated code
		/// <summary>
		/// Required method for Designer support - do not modify
		/// the contents of this method with the code editor.
		/// </summary>
		private void InitializeComponent()
		{
      System.Resources.ResourceManager resources = new System.Resources.ResourceManager(typeof(Setup));
      this.ed_ServerUrl = new System.Windows.Forms.TextBox();
      this.label1 = new System.Windows.Forms.Label();
      this.pictureBox1 = new System.Windows.Forms.PictureBox();
      this.pictureBox2 = new System.Windows.Forms.PictureBox();
      // 
      // ed_ServerUrl
      // 
      this.ed_ServerUrl.Location = new System.Drawing.Point(8, 32);
      this.ed_ServerUrl.Size = new System.Drawing.Size(224, 22);
      this.ed_ServerUrl.Text = "[]";
      // 
      // label1
      // 
      this.label1.Location = new System.Drawing.Point(8, 8);
      this.label1.Text = "Server Url:";
      // 
      // pictureBox1
      // 
      this.pictureBox1.Image = ((System.Drawing.Image)(resources.GetObject("pictureBox1.Image")));
      this.pictureBox1.Location = new System.Drawing.Point(60, 72);
      this.pictureBox1.Size = new System.Drawing.Size(120, 30);
      // 
      // pictureBox2
      // 
      this.pictureBox2.Image = ((System.Drawing.Image)(resources.GetObject("pictureBox2.Image")));
      this.pictureBox2.Location = new System.Drawing.Point(60, 112);
      this.pictureBox2.Size = new System.Drawing.Size(120, 30);
      // 
      // Setup
      // 
      this.Controls.Add(this.pictureBox2);
      this.Controls.Add(this.pictureBox1);
      this.Controls.Add(this.label1);
      this.Controls.Add(this.ed_ServerUrl);
      this.Text = "Setup";

    }
		#endregion

    public string ServerUrl
    {
      get { return ed_ServerUrl.Text; }
      set { ed_ServerUrl.Text = value; }
    }
	}
}
