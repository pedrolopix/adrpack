using System;
using System.Data;
using System.Drawing;
using System.Collections;
using System.Windows.Forms;
using System.ComponentModel;
using RemObjects.SDK;

namespace Modular_Client
{
	public class Form1 : System.Windows.Forms.Form
	{
		#region Windows Form Designer
		#region Windows Form Designer Fields
		private RemObjects.SDK.PoweredByButton poweredByButton;
		private RemObjects.SDK.IpHttpClientChannel clientChannel;
		private RemObjects.SDK.BinMessage message;
		private System.Windows.Forms.GroupBox groupBox1;
		private System.Windows.Forms.GroupBox groupBox2;
		private System.Windows.Forms.GroupBox groupBox3;
		private System.Windows.Forms.Label label1;
		private System.Windows.Forms.Label label2;
		private System.Windows.Forms.Button btnAdd;
		private System.Windows.Forms.Button btnSubstract;
		private System.Windows.Forms.Button btnMultiply;
		private System.Windows.Forms.Button btnEcho;
		private System.Windows.Forms.Label label3;
		private System.Windows.Forms.Button btnGetName;
		private System.Windows.Forms.Button btnGetCurrentTime;
		private System.Windows.Forms.NumericUpDown txtOp2;
		private System.Windows.Forms.NumericUpDown txtOp1;
		private System.Windows.Forms.TextBox txtText;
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
			this.groupBox1 = new System.Windows.Forms.GroupBox();
			this.label1 = new System.Windows.Forms.Label();
			this.btnAdd = new System.Windows.Forms.Button();
			this.txtOp2 = new System.Windows.Forms.NumericUpDown();
			this.txtOp1 = new System.Windows.Forms.NumericUpDown();
			this.label2 = new System.Windows.Forms.Label();
			this.btnSubstract = new System.Windows.Forms.Button();
			this.btnMultiply = new System.Windows.Forms.Button();
			this.groupBox2 = new System.Windows.Forms.GroupBox();
			this.btnGetCurrentTime = new System.Windows.Forms.Button();
			this.groupBox3 = new System.Windows.Forms.GroupBox();
			this.label3 = new System.Windows.Forms.Label();
			this.txtText = new System.Windows.Forms.TextBox();
			this.btnEcho = new System.Windows.Forms.Button();
			this.btnGetName = new System.Windows.Forms.Button();
			this.groupBox1.SuspendLayout();
			((System.ComponentModel.ISupportInitialize)(this.txtOp2)).BeginInit();
			((System.ComponentModel.ISupportInitialize)(this.txtOp1)).BeginInit();
			this.groupBox2.SuspendLayout();
			this.groupBox3.SuspendLayout();
			this.SuspendLayout();
			// 
			// poweredByButton
			// 
			this.poweredByButton.ApplicationType = RemObjects.SDK.ApplicationType.Client;
			this.poweredByButton.Cursor = System.Windows.Forms.Cursors.Hand;
			this.poweredByButton.Location = new System.Drawing.Point(224, 8);
			this.poweredByButton.Name = "poweredByButton";
			this.poweredByButton.Size = new System.Drawing.Size(212, 48);
			this.poweredByButton.TabIndex = 0;
			// 
			// groupBox1
			// 
			this.groupBox1.Controls.Add(this.label1);
			this.groupBox1.Controls.Add(this.btnAdd);
			this.groupBox1.Controls.Add(this.txtOp2);
			this.groupBox1.Controls.Add(this.txtOp1);
			this.groupBox1.Controls.Add(this.label2);
			this.groupBox1.Controls.Add(this.btnSubstract);
			this.groupBox1.Controls.Add(this.btnMultiply);
			this.groupBox1.Location = new System.Drawing.Point(8, 64);
			this.groupBox1.Name = "groupBox1";
			this.groupBox1.Size = new System.Drawing.Size(216, 120);
			this.groupBox1.TabIndex = 1;
			this.groupBox1.TabStop = false;
			this.groupBox1.Text = "Math Library";
			// 
			// label1
			// 
			this.label1.Location = new System.Drawing.Point(16, 40);
			this.label1.Name = "label1";
			this.label1.Size = new System.Drawing.Size(16, 23);
			this.label1.TabIndex = 12;
			this.label1.Text = "A";
			// 
			// btnAdd
			// 
			this.btnAdd.Location = new System.Drawing.Point(120, 24);
			this.btnAdd.Name = "btnAdd";
			this.btnAdd.Size = new System.Drawing.Size(88, 24);
			this.btnAdd.TabIndex = 9;
			this.btnAdd.Text = "Add";
			this.btnAdd.Click += new System.EventHandler(this.btnAdd_Click);
			// 
			// txtOp2
			// 
			this.txtOp2.Location = new System.Drawing.Point(40, 64);
			this.txtOp2.Name = "txtOp2";
			this.txtOp2.Size = new System.Drawing.Size(50, 20);
			this.txtOp2.TabIndex = 8;
			this.txtOp2.Value = new System.Decimal(new int[] {
																 4,
																 0,
																 0,
																 0});
			// 
			// txtOp1
			// 
			this.txtOp1.Location = new System.Drawing.Point(40, 40);
			this.txtOp1.Name = "txtOp1";
			this.txtOp1.Size = new System.Drawing.Size(50, 20);
			this.txtOp1.TabIndex = 7;
			this.txtOp1.Value = new System.Decimal(new int[] {
																 7,
																 0,
																 0,
																 0});
			// 
			// label2
			// 
			this.label2.Location = new System.Drawing.Point(16, 64);
			this.label2.Name = "label2";
			this.label2.Size = new System.Drawing.Size(16, 23);
			this.label2.TabIndex = 12;
			this.label2.Text = "B";
			// 
			// btnSubstract
			// 
			this.btnSubstract.Location = new System.Drawing.Point(120, 56);
			this.btnSubstract.Name = "btnSubstract";
			this.btnSubstract.Size = new System.Drawing.Size(88, 24);
			this.btnSubstract.TabIndex = 9;
			this.btnSubstract.Text = "Substract";
			this.btnSubstract.Click += new System.EventHandler(this.btnSubstract_Click);
			// 
			// btnMultiply
			// 
			this.btnMultiply.Location = new System.Drawing.Point(120, 88);
			this.btnMultiply.Name = "btnMultiply";
			this.btnMultiply.Size = new System.Drawing.Size(88, 24);
			this.btnMultiply.TabIndex = 9;
			this.btnMultiply.Text = "Multiply";
			this.btnMultiply.Click += new System.EventHandler(this.btnMultiply_Click);
			// 
			// groupBox2
			// 
			this.groupBox2.Controls.Add(this.btnGetCurrentTime);
			this.groupBox2.Location = new System.Drawing.Point(440, 64);
			this.groupBox2.Name = "groupBox2";
			this.groupBox2.Size = new System.Drawing.Size(216, 120);
			this.groupBox2.TabIndex = 1;
			this.groupBox2.TabStop = false;
			this.groupBox2.Text = "DateTime Library";
			// 
			// btnGetCurrentTime
			// 
			this.btnGetCurrentTime.Location = new System.Drawing.Point(48, 48);
			this.btnGetCurrentTime.Name = "btnGetCurrentTime";
			this.btnGetCurrentTime.Size = new System.Drawing.Size(120, 23);
			this.btnGetCurrentTime.TabIndex = 0;
			this.btnGetCurrentTime.Text = "Get Current Time";
			this.btnGetCurrentTime.Click += new System.EventHandler(this.btnGetCurrentTime_Click);
			// 
			// groupBox3
			// 
			this.groupBox3.Controls.Add(this.label3);
			this.groupBox3.Controls.Add(this.txtText);
			this.groupBox3.Controls.Add(this.btnEcho);
			this.groupBox3.Controls.Add(this.btnGetName);
			this.groupBox3.Location = new System.Drawing.Point(224, 64);
			this.groupBox3.Name = "groupBox3";
			this.groupBox3.Size = new System.Drawing.Size(216, 120);
			this.groupBox3.TabIndex = 1;
			this.groupBox3.TabStop = false;
			this.groupBox3.Text = "Text Library";
			// 
			// label3
			// 
			this.label3.AutoSize = true;
			this.label3.Location = new System.Drawing.Point(8, 32);
			this.label3.Name = "label3";
			this.label3.Size = new System.Drawing.Size(33, 16);
			this.label3.TabIndex = 10;
			this.label3.Text = "Input:";
			// 
			// txtText
			// 
			this.txtText.Location = new System.Drawing.Point(48, 32);
			this.txtText.Name = "txtText";
			this.txtText.Size = new System.Drawing.Size(160, 20);
			this.txtText.TabIndex = 0;
			this.txtText.Text = "Type something...";
			// 
			// btnEcho
			// 
			this.btnEcho.Location = new System.Drawing.Point(120, 56);
			this.btnEcho.Name = "btnEcho";
			this.btnEcho.Size = new System.Drawing.Size(88, 24);
			this.btnEcho.TabIndex = 9;
			this.btnEcho.Text = "Echo";
			this.btnEcho.Click += new System.EventHandler(this.btnEcho_Click);
			// 
			// btnGetName
			// 
			this.btnGetName.Location = new System.Drawing.Point(120, 88);
			this.btnGetName.Name = "btnGetName";
			this.btnGetName.Size = new System.Drawing.Size(88, 24);
			this.btnGetName.TabIndex = 9;
			this.btnGetName.Text = "Get Name";
			this.btnGetName.Click += new System.EventHandler(this.btnGetName_Click);
			// 
			// Form1
			// 
			this.AutoScaleBaseSize = new System.Drawing.Size(5, 13);
			this.ClientSize = new System.Drawing.Size(664, 190);
			this.Controls.Add(this.groupBox1);
			this.Controls.Add(this.poweredByButton);
			this.Controls.Add(this.groupBox2);
			this.Controls.Add(this.groupBox3);
			this.FormBorderStyle = System.Windows.Forms.FormBorderStyle.FixedDialog;
			this.Icon = ((System.Drawing.Icon)(resources.GetObject("$this.Icon")));
			this.Name = "Form1";
			this.StartPosition = System.Windows.Forms.FormStartPosition.CenterScreen;
			this.Text = "RemObjects SDK for .NET Client";
			this.groupBox1.ResumeLayout(false);
			((System.ComponentModel.ISupportInitialize)(this.txtOp2)).EndInit();
			((System.ComponentModel.ISupportInitialize)(this.txtOp1)).EndInit();
			this.groupBox2.ResumeLayout(false);
			this.groupBox3.ResumeLayout(false);
			this.ResumeLayout(false);

		}
		#endregion
		#endregion

		[STAThread]
		static void Main() 
		{
			Application.Run(new Form1());
		}

		private void btnAdd_Click(object sender, System.EventArgs e)
		{
			try
			{
				MathLibrary.IBasicMathService mathBasicService = MathLibrary.CoBasicMathService.Create(message, clientChannel);
				MessageBox.Show(mathBasicService.Add(Int32.Parse(txtOp1.Text), Int32.Parse(txtOp2.Text)).ToString());
			}
			catch (Exception ex)
			{
				MessageBox.Show("Exception occured: " + ex.Message);
			}  
		}

		private void btnSubstract_Click(object sender, System.EventArgs e)
		{
			try
			{
				MathLibrary.IBasicMathService mathBasicService = MathLibrary.CoBasicMathService.Create(message, clientChannel);
				MessageBox.Show(mathBasicService.Substract(Int32.Parse(txtOp1.Text), Int32.Parse(txtOp2.Text)).ToString());
			}
			catch (Exception ex)
			{
				MessageBox.Show("Exception occured: " + ex.Message);
			}
		}

		private void btnMultiply_Click(object sender, System.EventArgs e)
		{
			try
			{
				MathLibrary.IBasicMathService mathBasicService = MathLibrary.CoBasicMathService.Create(message, clientChannel);
				MessageBox.Show(mathBasicService.Multiply(Int32.Parse(txtOp1.Text), Int32.Parse(txtOp2.Text)).ToString());
			}
			catch (Exception ex)
			{
				MessageBox.Show("Exception occured: " + ex.Message);
			}
		}

		private void btnEcho_Click(object sender, System.EventArgs e)
		{
			try
			{
				TextLibrary.IBasicTextService textBasicService = TextLibrary.CoBasicTextService.Create(message, clientChannel);
				MessageBox.Show(textBasicService.Echo(txtText.Text));
			}
			catch (Exception ex)
			{
				MessageBox.Show("Exception occured: " + ex.Message);
			}
		}

		private void btnGetName_Click(object sender, System.EventArgs e)
		{
			try
			{
				TextLibrary.IBasicTextService textBasicService = TextLibrary.CoBasicTextService.Create(message, clientChannel);
				MessageBox.Show(textBasicService.GetName());
			}
			catch (Exception ex)
			{
				MessageBox.Show("Exception occured: " + ex.Message);
			}
		}

		private void btnGetCurrentTime_Click(object sender, System.EventArgs e)
		{
			try
			{
				DateTimeLibrary.IBasicDateTimeService dateTimeBasicService = DateTimeLibrary.CoBasicDateTimeService.Create(message, clientChannel);
				DateTime res = dateTimeBasicService.GetCurrentTime();
				MessageBox.Show(res.ToLongDateString() + Environment.NewLine + res.ToLongTimeString());
			}
			catch (Exception ex)
			{
				MessageBox.Show("Exception occured: " + ex.Message);
			}
		}
	}
}
