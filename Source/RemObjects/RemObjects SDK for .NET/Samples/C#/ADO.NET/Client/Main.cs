using System;
using System.Data;
using System.Data.SqlClient;
using System.Drawing;
using System.Windows.Forms;
using System.ComponentModel;
using RemObjects.SDK;
using RemObjects.SDK.Types;
using ADOLibrary.Namespace;

namespace ADOClient
{
	public class Form1 : System.Windows.Forms.Form
	{
		#region Windows Form Designer Fields
		private RemObjects.SDK.PoweredByButton poweredByButton1;
		private System.Windows.Forms.NumericUpDown nupMaxRecords;
		private System.Windows.Forms.TextBox tbSQL;
		private System.Windows.Forms.Label label2;
		private System.Windows.Forms.Button bQUery;
		private System.Windows.Forms.DataGrid dataGrid1;
		private RemObjects.SDK.IpHttpClientChannel clientChannel;
		private RemObjects.SDK.BinMessage clientMessage;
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
			this.poweredByButton1 = new RemObjects.SDK.PoweredByButton();
			this.clientChannel = new RemObjects.SDK.IpHttpClientChannel();
			this.clientMessage = new RemObjects.SDK.BinMessage();
			this.nupMaxRecords = new System.Windows.Forms.NumericUpDown();
			this.tbSQL = new System.Windows.Forms.TextBox();
			this.bQUery = new System.Windows.Forms.Button();
			this.label2 = new System.Windows.Forms.Label();
			this.dataGrid1 = new System.Windows.Forms.DataGrid();
			((System.ComponentModel.ISupportInitialize)(this.nupMaxRecords)).BeginInit();
			((System.ComponentModel.ISupportInitialize)(this.dataGrid1)).BeginInit();
			this.SuspendLayout();
			// 
			// poweredByButton1
			// 
			this.poweredByButton1.ApplicationType = RemObjects.SDK.ApplicationType.Client;
			this.poweredByButton1.Cursor = System.Windows.Forms.Cursors.Hand;
			this.poweredByButton1.Location = new System.Drawing.Point(8, 8);
			this.poweredByButton1.Name = "poweredByButton1";
			this.poweredByButton1.Size = new System.Drawing.Size(212, 48);
			this.poweredByButton1.TabIndex = 0;
			// 
			// nupMaxRecords
			// 
			this.nupMaxRecords.Location = new System.Drawing.Point(80, 136);
			this.nupMaxRecords.Name = "nupMaxRecords";
			this.nupMaxRecords.Size = new System.Drawing.Size(72, 20);
			this.nupMaxRecords.TabIndex = 3;
			this.nupMaxRecords.Value = new System.Decimal(new int[] {
																		100,
																		0,
																		0,
																		0});
			// 
			// tbSQL
			// 
			this.tbSQL.Anchor = ((System.Windows.Forms.AnchorStyles)(((System.Windows.Forms.AnchorStyles.Top | System.Windows.Forms.AnchorStyles.Left) 
				| System.Windows.Forms.AnchorStyles.Right)));
			this.tbSQL.Location = new System.Drawing.Point(8, 64);
			this.tbSQL.Multiline = true;
			this.tbSQL.Name = "tbSQL";
			this.tbSQL.Size = new System.Drawing.Size(432, 64);
			this.tbSQL.TabIndex = 4;
			this.tbSQL.Text = "SELECT * FROM Customers";
			// 
			// bQUery
			// 
			this.bQUery.Anchor = ((System.Windows.Forms.AnchorStyles)((System.Windows.Forms.AnchorStyles.Top | System.Windows.Forms.AnchorStyles.Right)));
			this.bQUery.Location = new System.Drawing.Point(365, 136);
			this.bQUery.Name = "bQUery";
			this.bQUery.TabIndex = 2;
			this.bQUery.Text = "&Query";
			this.bQUery.Click += new System.EventHandler(this.Query_Click);
			// 
			// label2
			// 
			this.label2.Location = new System.Drawing.Point(8, 136);
			this.label2.Name = "label2";
			this.label2.Size = new System.Drawing.Size(72, 16);
			this.label2.TabIndex = 5;
			this.label2.Text = "Max Records";
			// 
			// dataGrid1
			// 
			this.dataGrid1.Anchor = ((System.Windows.Forms.AnchorStyles)((((System.Windows.Forms.AnchorStyles.Top | System.Windows.Forms.AnchorStyles.Bottom) 
				| System.Windows.Forms.AnchorStyles.Left) 
				| System.Windows.Forms.AnchorStyles.Right)));
			this.dataGrid1.DataMember = "";
			this.dataGrid1.HeaderForeColor = System.Drawing.SystemColors.ControlText;
			this.dataGrid1.Location = new System.Drawing.Point(8, 168);
			this.dataGrid1.Name = "dataGrid1";
			this.dataGrid1.Size = new System.Drawing.Size(432, 192);
			this.dataGrid1.TabIndex = 6;
			// 
			// Form1
			// 
			this.AutoScaleBaseSize = new System.Drawing.Size(5, 13);
			this.ClientSize = new System.Drawing.Size(448, 365);
			this.Controls.Add(this.dataGrid1);
			this.Controls.Add(this.tbSQL);
			this.Controls.Add(this.nupMaxRecords);
			this.Controls.Add(this.poweredByButton1);
			this.Controls.Add(this.bQUery);
			this.Controls.Add(this.label2);
			this.Icon = ((System.Drawing.Icon)(resources.GetObject("$this.Icon")));
			this.Name = "Form1";
			this.Text = "RemObjects SDK for .NET Client";
			((System.ComponentModel.ISupportInitialize)(this.nupMaxRecords)).EndInit();
			((System.ComponentModel.ISupportInitialize)(this.dataGrid1)).EndInit();
			this.ResumeLayout(false);

		}
		#endregion

		[STAThread]
		static void Main() 
		{
			Application.Run(new Form1());
		}

		private void Query_Click(object sender, System.EventArgs e)
		{
			IADOService service = CoADOService.Create(clientMessage, clientChannel);
			using (Binary data = service.QueryData(tbSQL.Text,(int)nupMaxRecords.Value)) 
			{
				DataSet MyDataSet = new DataSet();

				MyDataSet.ReadXml(data, XmlReadMode.ReadSchema);
				dataGrid1.DataSource = MyDataSet.Tables[0];
			}
		}
	}
}
