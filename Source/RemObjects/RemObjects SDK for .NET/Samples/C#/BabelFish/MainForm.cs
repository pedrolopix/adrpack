using System;
using System.Drawing;
using System.Collections;
using System.ComponentModel;
using System.Windows.Forms;
using System.Data;

namespace BabelFish
{
	/// <summary>
	/// Summary description for Form1.
	/// </summary>
	public class MainForm : System.Windows.Forms.Form
	{
		private RemObjects.SDK.SoapMessage soapMessage;
		private RemObjects.SDK.WinInetHttpClientChannel winInetHttpClientChannel;
		private System.Windows.Forms.TextBox txtOriginal;
		private System.Windows.Forms.TextBox txtTranslated;
		/// <summary>
		/// Required designer variable.
		/// </summary>
		private System.ComponentModel.Container components = null;
		private System.Windows.Forms.Label label2;
		private System.Windows.Forms.Label label3;
		private RemObjects.SDK.IpHttpClientChannel ipHttpClientChannel;
		private System.Windows.Forms.Label label1;
		private RemObjects.SDK.PoweredByButton poweredByButton;
		private System.Windows.Forms.Button bbTranslate;


		private IBabelFishService service;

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
			System.Resources.ResourceManager resources = new System.Resources.ResourceManager(typeof(MainForm));
			this.txtOriginal = new System.Windows.Forms.TextBox();
			this.txtTranslated = new System.Windows.Forms.TextBox();
			this.soapMessage = new RemObjects.SDK.SoapMessage();
			this.winInetHttpClientChannel = new RemObjects.SDK.WinInetHttpClientChannel();
			this.poweredByButton = new RemObjects.SDK.PoweredByButton();
			this.label2 = new System.Windows.Forms.Label();
			this.label3 = new System.Windows.Forms.Label();
			this.ipHttpClientChannel = new RemObjects.SDK.IpHttpClientChannel();
			this.label1 = new System.Windows.Forms.Label();
			this.bbTranslate = new System.Windows.Forms.Button();
			this.SuspendLayout();
			// 
			// txtOriginal
			// 
			this.txtOriginal.Location = new System.Drawing.Point(8, 120);
			this.txtOriginal.Name = "txtOriginal";
			this.txtOriginal.ScrollBars = System.Windows.Forms.ScrollBars.Both;
			this.txtOriginal.Size = new System.Drawing.Size(368, 20);
			this.txtOriginal.TabIndex = 0;
			this.txtOriginal.Text = "RemObjects is the cool remoting framework for .NET!";
			this.txtOriginal.KeyDown += new System.Windows.Forms.KeyEventHandler(this.txtOriginal_KeyDown);
			// 
			// txtTranslated
			// 
			this.txtTranslated.Location = new System.Drawing.Point(8, 184);
			this.txtTranslated.Name = "txtTranslated";
			this.txtTranslated.ReadOnly = true;
			this.txtTranslated.Size = new System.Drawing.Size(368, 20);
			this.txtTranslated.TabIndex = 1;
			this.txtTranslated.Text = "";
			// 
			// soapMessage
			// 
			this.soapMessage.CustomLocation = "";
			this.soapMessage.LibraryName = "";
			this.soapMessage.SerializationOptions = ((RemObjects.SDK.SoapSerializationOptions)((RemObjects.SDK.SoapSerializationOptions.WriteMultiRefArray | RemObjects.SDK.SoapSerializationOptions.WriteMultiRefObject)));
			// 
			// winInetHttpClientChannel
			// 
			this.winInetHttpClientChannel.TargetUrl = "http://services.xmethods.net:80/perl/soaplite.cgi";
			// 
			// poweredByButton
			// 
			this.poweredByButton.ApplicationType = RemObjects.SDK.ApplicationType.Client;
			this.poweredByButton.Cursor = System.Windows.Forms.Cursors.Hand;
			this.poweredByButton.Location = new System.Drawing.Point(8, 8);
			this.poweredByButton.Name = "poweredByButton";
			this.poweredByButton.Size = new System.Drawing.Size(212, 48);
			this.poweredByButton.TabIndex = 3;
			this.poweredByButton.Text = "poweredByButton1";
			// 
			// label2
			// 
			this.label2.Location = new System.Drawing.Point(8, 104);
			this.label2.Name = "label2";
			this.label2.Size = new System.Drawing.Size(176, 16);
			this.label2.TabIndex = 5;
			this.label2.Text = "Enter text to translate";
			// 
			// label3
			// 
			this.label3.Location = new System.Drawing.Point(8, 168);
			this.label3.Name = "label3";
			this.label3.Size = new System.Drawing.Size(176, 16);
			this.label3.TabIndex = 7;
			this.label3.Text = "Result of translation";
			// 
			// ipHttpClientChannel
			// 
			this.ipHttpClientChannel.TargetUrl = "http://services.xmethods.net/perl/soaplite.cgi";
			this.ipHttpClientChannel.Timeout = 10;
			// 
			// label1
			// 
			this.label1.Location = new System.Drawing.Point(8, 80);
			this.label1.Name = "label1";
			this.label1.Size = new System.Drawing.Size(368, 23);
			this.label1.TabIndex = 8;
			this.label1.Text = "Translates text from English to French via the BabelFish WebService";
			// 
			// bbTranslate
			// 
			this.bbTranslate.Location = new System.Drawing.Point(301, 152);
			this.bbTranslate.Name = "bbTranslate";
			this.bbTranslate.TabIndex = 9;
			this.bbTranslate.Text = "Translate";
			this.bbTranslate.Click += new System.EventHandler(this.bbTranslate_Click);
			// 
			// MainForm
			// 
			this.AutoScaleBaseSize = new System.Drawing.Size(5, 13);
			this.ClientSize = new System.Drawing.Size(386, 224);
			this.Controls.Add(this.bbTranslate);
			this.Controls.Add(this.label1);
			this.Controls.Add(this.label3);
			this.Controls.Add(this.label2);
			this.Controls.Add(this.poweredByButton);
			this.Controls.Add(this.txtTranslated);
			this.Controls.Add(this.txtOriginal);
			this.FormBorderStyle = System.Windows.Forms.FormBorderStyle.FixedSingle;
			this.Icon = ((System.Drawing.Icon)(resources.GetObject("$this.Icon")));
			this.Name = "MainForm";
			this.Text = "BabelFish Sample";
			this.Load += new System.EventHandler(this.MainForm_Load);
			this.ResumeLayout(false);

		}
		#endregion

		/// <summary>
		/// The main entry point for the application.
		/// </summary>
		[STAThread]
		static void Main() 
		{
			Application.Run(new MainForm());
		}

		private void translate()
		{
			txtTranslated.Text = "Translation in process...";
			txtTranslated.Refresh();
			try
			{
				String toTranslate = txtOriginal.Text.Trim();
				txtTranslated.Text = service.BabelFish("en_fr", toTranslate);
			}
			catch (Exception ex)
			{
				MessageBox.Show(ex.Message, "Exception", MessageBoxButtons.OK, MessageBoxIcon.Exclamation);
				txtTranslated.Text = "Translation error";
			}
		}


		private void bbTranslate_Click(object sender, System.EventArgs e)
		{
			translate();
		}

		private void MainForm_Load(object sender, System.EventArgs e)
		{
			service = CoBabelFishService.Create(soapMessage, ipHttpClientChannel);
		}

		private void txtOriginal_KeyDown(object sender, System.Windows.Forms.KeyEventArgs e)
		{
			if (e.KeyCode == Keys.Return) 
				translate();
		}

		

	}
}
