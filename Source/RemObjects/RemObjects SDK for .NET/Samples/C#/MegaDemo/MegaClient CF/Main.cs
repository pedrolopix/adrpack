using System;
using System.Text;
using System.Windows.Forms;
using RemObjects.SDK;
using RemObjects.SDK.Helpers;
using RemObjects.SDK.Types;
using RemObjects.Samples.MegaDemo;

namespace RemObjects.Samples.MegaDemo
{
	/// <summary>
	/// Summary description for Form1.
	/// </summary>
	public class Form1 : System.Windows.Forms.Form
	{
		private System.Windows.Forms.TabControl tabControl1;
		private System.Windows.Forms.TabPage tabPage1;
		private System.Windows.Forms.CheckBox cb_KeepAlive;
		private System.Windows.Forms.TabPage tabPage2;
		private System.Windows.Forms.Button btn_GetServerTime;
		private System.Windows.Forms.MainMenu mainMenu1;

		private System.Windows.Forms.CheckBox cb_UseCompression;
		private System.Windows.Forms.Button btn_Sum;
		private System.Windows.Forms.NumericUpDown ed_Sum2;
		private System.Windows.Forms.NumericUpDown ed_Sum1;
		private System.Windows.Forms.Panel panel1;
		private System.Windows.Forms.Label label1;
		private System.Windows.Forms.NumericUpDown ed_SumLoop;
		private System.Windows.Forms.Label lbl_Result;
		private System.Windows.Forms.Label label5;
		private System.Windows.Forms.Panel panel2;
		private System.Windows.Forms.NumericUpDown ed_ArraySize;
		private System.Windows.Forms.Label label2;
		private System.Windows.Forms.Button btn_EchoIntArray;
		private System.Windows.Forms.Button btn_EchoStringArray;
		private System.Windows.Forms.NumericUpDown ed_BinarySize;
		private System.Windows.Forms.Label label3;
		private System.Windows.Forms.Button btn_EchoBinary;
		private System.Windows.Forms.Panel panel3;
		private System.Windows.Forms.Panel panel4;
		private System.Windows.Forms.TabPage tabPage3;
		private System.Windows.Forms.Label label9;
		private System.Windows.Forms.Label label8;
		private System.Windows.Forms.Label label7;
		private System.Windows.Forms.Label label6;
		private System.Windows.Forms.TextBox ed_LastName;
		private System.Windows.Forms.TextBox ed_FirstName;
		private System.Windows.Forms.ComboBox ed_Sex;
		private System.Windows.Forms.NumericUpDown ed_Age;
		private System.Windows.Forms.Button btn_EchoPerson;
		private System.Windows.Forms.Panel panel5;
		private System.Windows.Forms.Label label4;

		private RemObjects.SDK.WinInetHttpClientChannel WinInetHttpChannel = new RemObjects.SDK.WinInetHttpClientChannel();
		private System.Windows.Forms.MenuItem menuItem1;
		private System.Windows.Forms.TextBox ed_HttpChannelUrl;
		private RemObjects.SDK.BinMessage binMessage = new RemObjects.SDK.BinMessage();
			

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
			base.Dispose( disposing );
		}
		#region Windows Form Designer generated code
		/// <summary>
		/// Required method for Designer support - do not modify
		/// the contents of this method with the code editor.
		/// </summary>
		private void InitializeComponent()
		{
			this.mainMenu1 = new System.Windows.Forms.MainMenu();
			this.menuItem1 = new System.Windows.Forms.MenuItem();
			this.tabControl1 = new System.Windows.Forms.TabControl();
			this.tabPage1 = new System.Windows.Forms.TabPage();
			this.cb_UseCompression = new System.Windows.Forms.CheckBox();
			this.cb_KeepAlive = new System.Windows.Forms.CheckBox();
			this.label4 = new System.Windows.Forms.Label();
			this.tabPage2 = new System.Windows.Forms.TabPage();
			this.panel2 = new System.Windows.Forms.Panel();
			this.ed_ArraySize = new System.Windows.Forms.NumericUpDown();
			this.label2 = new System.Windows.Forms.Label();
			this.btn_EchoIntArray = new System.Windows.Forms.Button();
			this.btn_EchoStringArray = new System.Windows.Forms.Button();
			this.panel1 = new System.Windows.Forms.Panel();
			this.lbl_Result = new System.Windows.Forms.Label();
			this.label5 = new System.Windows.Forms.Label();
			this.ed_SumLoop = new System.Windows.Forms.NumericUpDown();
			this.label1 = new System.Windows.Forms.Label();
			this.ed_Sum2 = new System.Windows.Forms.NumericUpDown();
			this.btn_Sum = new System.Windows.Forms.Button();
			this.ed_Sum1 = new System.Windows.Forms.NumericUpDown();
			this.panel3 = new System.Windows.Forms.Panel();
			this.btn_EchoBinary = new System.Windows.Forms.Button();
			this.label3 = new System.Windows.Forms.Label();
			this.ed_BinarySize = new System.Windows.Forms.NumericUpDown();
			this.panel4 = new System.Windows.Forms.Panel();
			this.btn_GetServerTime = new System.Windows.Forms.Button();
			this.tabPage3 = new System.Windows.Forms.TabPage();
			this.panel5 = new System.Windows.Forms.Panel();
			this.label6 = new System.Windows.Forms.Label();
			this.label7 = new System.Windows.Forms.Label();
			this.btn_EchoPerson = new System.Windows.Forms.Button();
			this.label9 = new System.Windows.Forms.Label();
			this.label8 = new System.Windows.Forms.Label();
			this.ed_LastName = new System.Windows.Forms.TextBox();
			this.ed_Age = new System.Windows.Forms.NumericUpDown();
			this.ed_FirstName = new System.Windows.Forms.TextBox();
			this.ed_Sex = new System.Windows.Forms.ComboBox();
			this.ed_HttpChannelUrl = new System.Windows.Forms.TextBox();
			// 
			// mainMenu1
			// 
			this.mainMenu1.MenuItems.Add(this.menuItem1);
			// 
			// menuItem1
			// 
			this.menuItem1.Text = "&Close";
			this.menuItem1.Click += new System.EventHandler(this.menuItem1_Click);
			// 
			// tabControl1
			// 
			this.tabControl1.Controls.Add(this.tabPage1);
			this.tabControl1.Controls.Add(this.tabPage2);
			this.tabControl1.Controls.Add(this.tabPage3);
			this.tabControl1.SelectedIndex = 0;
			this.tabControl1.Size = new System.Drawing.Size(240, 272);
			// 
			// tabPage1
			// 
			this.tabPage1.Controls.Add(this.ed_HttpChannelUrl);
			this.tabPage1.Controls.Add(this.cb_UseCompression);
			this.tabPage1.Controls.Add(this.cb_KeepAlive);
			this.tabPage1.Controls.Add(this.label4);
			this.tabPage1.Location = new System.Drawing.Point(4, 4);
			this.tabPage1.Size = new System.Drawing.Size(232, 246);
			this.tabPage1.Text = "Settings";
			this.tabPage1.EnabledChanged += new System.EventHandler(this.tabPage1_EnabledChanged);
			// 
			// cb_UseCompression
			// 
			this.cb_UseCompression.Checked = true;
			this.cb_UseCompression.CheckState = System.Windows.Forms.CheckState.Checked;
			this.cb_UseCompression.Location = new System.Drawing.Point(8, 72);
			this.cb_UseCompression.Size = new System.Drawing.Size(128, 24);
			this.cb_UseCompression.Text = "Use &Compression";
			// 
			// cb_KeepAlive
			// 
			this.cb_KeepAlive.Checked = true;
			this.cb_KeepAlive.CheckState = System.Windows.Forms.CheckState.Checked;
			this.cb_KeepAlive.Location = new System.Drawing.Point(8, 96);
			this.cb_KeepAlive.Text = "KeepAlive";
			// 
			// label4
			// 
			this.label4.Location = new System.Drawing.Point(8, 24);
			this.label4.Size = new System.Drawing.Size(64, 20);
			this.label4.Text = "Server";
			// 
			// tabPage2
			// 
			this.tabPage2.Controls.Add(this.panel2);
			this.tabPage2.Controls.Add(this.panel1);
			this.tabPage2.Controls.Add(this.panel3);
			this.tabPage2.Controls.Add(this.panel4);
			this.tabPage2.Location = new System.Drawing.Point(4, 4);
			this.tabPage2.Size = new System.Drawing.Size(232, 246);
			this.tabPage2.Text = "Simple";
			// 
			// panel2
			// 
			this.panel2.BackColor = System.Drawing.Color.LightGray;
			this.panel2.Controls.Add(this.ed_ArraySize);
			this.panel2.Controls.Add(this.label2);
			this.panel2.Controls.Add(this.btn_EchoIntArray);
			this.panel2.Controls.Add(this.btn_EchoStringArray);
			this.panel2.Location = new System.Drawing.Point(104, 8);
			this.panel2.Size = new System.Drawing.Size(100, 104);
			// 
			// ed_ArraySize
			// 
			this.ed_ArraySize.Location = new System.Drawing.Point(44, 8);
			this.ed_ArraySize.Maximum = new System.Decimal(new int[] {
																		 1000,
																		 0,
																		 0,
																		 0});
			this.ed_ArraySize.Size = new System.Drawing.Size(50, 20);
			this.ed_ArraySize.Value = new System.Decimal(new int[] {
																	   10,
																	   0,
																	   0,
																	   0});
			// 
			// label2
			// 
			this.label2.Location = new System.Drawing.Point(4, 12);
			this.label2.Size = new System.Drawing.Size(34, 13);
			this.label2.Text = "Count";
			// 
			// btn_EchoIntArray
			// 
			this.btn_EchoIntArray.Location = new System.Drawing.Point(4, 40);
			this.btn_EchoIntArray.Size = new System.Drawing.Size(90, 23);
			this.btn_EchoIntArray.Text = "Int32 Array";
			this.btn_EchoIntArray.Click += new System.EventHandler(this.btn_EchoIntArray_Click);
			// 
			// btn_EchoStringArray
			// 
			this.btn_EchoStringArray.Location = new System.Drawing.Point(4, 72);
			this.btn_EchoStringArray.Size = new System.Drawing.Size(90, 23);
			this.btn_EchoStringArray.Text = "String Array";
			this.btn_EchoStringArray.Click += new System.EventHandler(this.btn_EchoStringArray_Click);
			// 
			// panel1
			// 
			this.panel1.BackColor = System.Drawing.Color.LightGray;
			this.panel1.Controls.Add(this.lbl_Result);
			this.panel1.Controls.Add(this.label5);
			this.panel1.Controls.Add(this.ed_SumLoop);
			this.panel1.Controls.Add(this.label1);
			this.panel1.Controls.Add(this.ed_Sum2);
			this.panel1.Controls.Add(this.btn_Sum);
			this.panel1.Controls.Add(this.ed_Sum1);
			this.panel1.Location = new System.Drawing.Point(28, 8);
			this.panel1.Size = new System.Drawing.Size(68, 184);
			// 
			// lbl_Result
			// 
			this.lbl_Result.Location = new System.Drawing.Point(12, 116);
			this.lbl_Result.Size = new System.Drawing.Size(15, 13);
			this.lbl_Result.Text = "---";
			// 
			// label5
			// 
			this.label5.Location = new System.Drawing.Point(12, 100);
			this.label5.Size = new System.Drawing.Size(39, 13);
			this.label5.Text = "Result:";
			// 
			// ed_SumLoop
			// 
			this.ed_SumLoop.Location = new System.Drawing.Point(8, 156);
			this.ed_SumLoop.Maximum = new System.Decimal(new int[] {
																	   999,
																	   0,
																	   0,
																	   0});
			this.ed_SumLoop.Size = new System.Drawing.Size(50, 20);
			this.ed_SumLoop.Value = new System.Decimal(new int[] {
																	 1,
																	 0,
																	 0,
																	 0});
			// 
			// label1
			// 
			this.label1.Location = new System.Drawing.Point(8, 140);
			this.label1.Size = new System.Drawing.Size(33, 13);
			this.label1.Text = "Loop:";
			// 
			// ed_Sum2
			// 
			this.ed_Sum2.Location = new System.Drawing.Point(8, 40);
			this.ed_Sum2.Size = new System.Drawing.Size(50, 20);
			this.ed_Sum2.Value = new System.Decimal(new int[] {
																  2,
																  0,
																  0,
																  0});
			// 
			// btn_Sum
			// 
			this.btn_Sum.Location = new System.Drawing.Point(8, 72);
			this.btn_Sum.Size = new System.Drawing.Size(50, 23);
			this.btn_Sum.Text = "Sum";
			this.btn_Sum.Click += new System.EventHandler(this.btn_Sum_Click);
			// 
			// ed_Sum1
			// 
			this.ed_Sum1.Location = new System.Drawing.Point(8, 8);
			this.ed_Sum1.Size = new System.Drawing.Size(50, 20);
			this.ed_Sum1.Value = new System.Decimal(new int[] {
																  1,
																  0,
																  0,
																  0});
			// 
			// panel3
			// 
			this.panel3.BackColor = System.Drawing.Color.LightGray;
			this.panel3.Controls.Add(this.btn_EchoBinary);
			this.panel3.Controls.Add(this.label3);
			this.panel3.Controls.Add(this.ed_BinarySize);
			this.panel3.Location = new System.Drawing.Point(104, 120);
			this.panel3.Size = new System.Drawing.Size(100, 72);
			// 
			// btn_EchoBinary
			// 
			this.btn_EchoBinary.Location = new System.Drawing.Point(4, 36);
			this.btn_EchoBinary.Size = new System.Drawing.Size(88, 23);
			this.btn_EchoBinary.Text = "Echo Binary";
			this.btn_EchoBinary.Click += new System.EventHandler(this.btn_EchoBinary_Click);
			// 
			// label3
			// 
			this.label3.Location = new System.Drawing.Point(4, 12);
			this.label3.Size = new System.Drawing.Size(26, 13);
			this.label3.Text = "Size";
			// 
			// ed_BinarySize
			// 
			this.ed_BinarySize.Location = new System.Drawing.Point(44, 8);
			this.ed_BinarySize.Maximum = new System.Decimal(new int[] {
																		  100000,
																		  0,
																		  0,
																		  0});
			this.ed_BinarySize.Size = new System.Drawing.Size(50, 20);
			this.ed_BinarySize.Value = new System.Decimal(new int[] {
																		5000,
																		0,
																		0,
																		0});
			// 
			// panel4
			// 
			this.panel4.BackColor = System.Drawing.Color.LightGray;
			this.panel4.Controls.Add(this.btn_GetServerTime);
			this.panel4.Location = new System.Drawing.Point(28, 200);
			this.panel4.Size = new System.Drawing.Size(176, 36);
			// 
			// btn_GetServerTime
			// 
			this.btn_GetServerTime.Location = new System.Drawing.Point(32, 8);
			this.btn_GetServerTime.Size = new System.Drawing.Size(112, 23);
			this.btn_GetServerTime.Text = "Get Server Time";
			this.btn_GetServerTime.Click += new System.EventHandler(this.btn_GetServerTime_Click);
			// 
			// tabPage3
			// 
			this.tabPage3.Controls.Add(this.panel5);
			this.tabPage3.Location = new System.Drawing.Point(4, 4);
			this.tabPage3.Size = new System.Drawing.Size(232, 246);
			this.tabPage3.Text = "Person";
			// 
			// panel5
			// 
			this.panel5.BackColor = System.Drawing.Color.LightGray;
			this.panel5.Controls.Add(this.label6);
			this.panel5.Controls.Add(this.label7);
			this.panel5.Controls.Add(this.btn_EchoPerson);
			this.panel5.Controls.Add(this.label9);
			this.panel5.Controls.Add(this.label8);
			this.panel5.Controls.Add(this.ed_LastName);
			this.panel5.Controls.Add(this.ed_Age);
			this.panel5.Controls.Add(this.ed_FirstName);
			this.panel5.Controls.Add(this.ed_Sex);
			this.panel5.Location = new System.Drawing.Point(8, 4);
			this.panel5.Size = new System.Drawing.Size(216, 124);
			// 
			// label6
			// 
			this.label6.Location = new System.Drawing.Point(8, 20);
			this.label6.Size = new System.Drawing.Size(59, 13);
			this.label6.Text = "First Name";
			// 
			// label7
			// 
			this.label7.Location = new System.Drawing.Point(8, 64);
			this.label7.Size = new System.Drawing.Size(24, 13);
			this.label7.Text = "Age";
			// 
			// btn_EchoPerson
			// 
			this.btn_EchoPerson.Location = new System.Drawing.Point(8, 88);
			this.btn_EchoPerson.Size = new System.Drawing.Size(200, 23);
			this.btn_EchoPerson.Text = "Echo Person ";
			this.btn_EchoPerson.Click += new System.EventHandler(this.btn_EchoPerson_Click);
			// 
			// label9
			// 
			this.label9.Location = new System.Drawing.Point(120, 64);
			this.label9.Size = new System.Drawing.Size(24, 13);
			this.label9.Text = "Sex";
			// 
			// label8
			// 
			this.label8.Location = new System.Drawing.Point(8, 40);
			this.label8.Size = new System.Drawing.Size(59, 13);
			this.label8.Text = "Last Name";
			// 
			// ed_LastName
			// 
			this.ed_LastName.Location = new System.Drawing.Point(68, 36);
			this.ed_LastName.Size = new System.Drawing.Size(140, 22);
			this.ed_LastName.Text = "Smith";
			// 
			// ed_Age
			// 
			this.ed_Age.Location = new System.Drawing.Point(68, 60);
			this.ed_Age.Size = new System.Drawing.Size(48, 20);
			this.ed_Age.Value = new System.Decimal(new int[] {
																 33,
																 0,
																 0,
																 0});
			// 
			// ed_FirstName
			// 
			this.ed_FirstName.Location = new System.Drawing.Point(68, 12);
			this.ed_FirstName.Size = new System.Drawing.Size(140, 22);
			this.ed_FirstName.Text = "John";
			// 
			// ed_Sex
			// 
			this.ed_Sex.Items.Add("Female");
			this.ed_Sex.Items.Add("Male");
			this.ed_Sex.Location = new System.Drawing.Point(152, 60);
			this.ed_Sex.Size = new System.Drawing.Size(56, 21);
			// 
			// ed_HttpChannelUrl
			// 
			this.ed_HttpChannelUrl.Location = new System.Drawing.Point(8, 40);
			this.ed_HttpChannelUrl.Size = new System.Drawing.Size(216, 22);
			this.ed_HttpChannelUrl.Text = "http://10.0.0.1:8099/bin";
			// 
			// Form1
			// 
			this.Controls.Add(this.tabControl1);
			this.Menu = this.mainMenu1;
			this.Text = "Megademo Client";
			this.Load += new System.EventHandler(this.Form1_Load);
			this.Closed += new System.EventHandler(this.Form1_Closed);

		}
		#endregion

		/// <summary>
		/// The main entry point for the application.
		/// </summary>

		static void Main() 
		{
			Application.Run(new Form1());
		}


		private IMegaDemoService GetService()
		{
            TypeManager.TypeAssemblies.Add(System.Reflection.Assembly.GetExecutingAssembly());

			ClientChannel lChannel;

			WinInetHttpChannel.TargetUrl = ed_HttpChannelUrl.Text;			lChannel = WinInetHttpChannel;
			binMessage.UseCompression = cb_UseCompression.Checked;
			return CoMegaDemoService.Create(binMessage,lChannel);
		}

		private void Form1_Load(object sender, System.EventArgs e)
		{
		}

		private void btn_GetServerTime_Click(object sender, System.EventArgs e)
		{
			MessageBox.Show("It's now "+GetService().GetServerTime().ToString()+" on the server.");
		}

		private void tabPage1_EnabledChanged(object sender, System.EventArgs e)
		{
		}

		private void btn_Sum_Click(object sender, System.EventArgs e)
		{
			try
			{
				int lStartTime = Environment.TickCount;

				for (int i = 0; i < Decimal.ToInt32(ed_SumLoop.Value); i++)
				{
					lbl_Result.Text = GetService().Sum(Decimal.ToInt32(ed_Sum1.Value),
						Decimal.ToInt32(ed_Sum2.Value)).ToString();
				}

				int StartTime = Environment.TickCount;
        
				double lTime = (((double)(Environment.TickCount)-(double)lStartTime)/1000.0);

				MessageBox.Show(String.Format("Done looping {0} times.\n\rResult is {1}\n\rElapsed Time:{2}s",
					ed_SumLoop.Value,lbl_Result.Text,lTime.ToString("F3")));
			}
			catch (System.Exception E)
			{
				MessageBox.Show("Exception: "+E.Message);
			}

		}

		private void btn_EchoIntArray_Click(object sender, System.EventArgs e)
		{
			Int32[] lArray = new Int32[Decimal.ToInt32(ed_ArraySize.Value)];

			Random lRandom = new Random();
			for (int i = 0; i < lArray.Length; i++)
			{
				lArray[i] = lRandom.Next();
			}
			lArray = GetService().TestIntegerArray(lArray);
      
			StringBuilder lString = new StringBuilder();
			for (int i = 0; i < lArray.Length; i++)
			{
				lString.Append(lArray[i].ToString()+"\r");
			}
			MessageBox.Show("Received array: \r\r"+lString);
		}

		private void btn_EchoStringArray_Click(object sender, System.EventArgs e)
		{
			String[] lArray = new String[Decimal.ToInt32(ed_ArraySize.Value)];

			Random lRandom = new Random();
			for (int i = 0; i < lArray.Length; i++)
			{
				lArray[i] = "String #"+i+": "+lRandom.Next();
			}
			lArray = GetService().TestStringArray(lArray);
      
			StringBuilder lString = new StringBuilder();
			for (int i = 0; i < lArray.Length; i++)
			{
				lString.Append(lArray[i].ToString()+"\r");
			}
			MessageBox.Show("Received array: \r\r"+lString);
		}

		private void btn_EchoBinary_Click(object sender, System.EventArgs e)
		{
			try
			{
				byte[] lBuffer = new byte[Decimal.ToInt32(ed_BinarySize.Value)];
				Random lRandom = new Random();
        
				for (int i=0; i < lBuffer.Length; i++)
				{
					lBuffer[i] = (lRandom.Next(255) as IConvertible).ToByte(null);
				}
				Binary lOutBinary;
				Binary lInBinary = new Binary(lBuffer);
				GetService().EchoBinary(lInBinary,out lOutBinary);
				MessageBox.Show("Random Data (might get displayed truncated): \r\r"+lOutBinary.ToString());
			}
			catch (System.Exception E)
			{
				MessageBox.Show("Exception: "+E.Message);
			}
		}

		private void btn_EchoPerson_Click(object sender, System.EventArgs e)
		{
			TPerson outgoing = new TPerson();
			outgoing.FirstName = ed_FirstName.Text;
			outgoing.LastName = ed_LastName.Text;
			outgoing.Age = (int)ed_Age.Value;
			if (ed_Sex.Text == "Male")
				outgoing.Sex = TSex.sxMale;
			else
				outgoing.Sex = TSex.sxFemale;

			TPerson incoming;
			GetService().EchoPerson(outgoing, out incoming);

			MessageBox.Show("--- Outgoing ---"+"\r"+
				outgoing.FirstName+"\r"+
				outgoing.LastName+"\r"+
				outgoing.Age.ToString()+"\r"+
				outgoing.Sex.ToString()+"\r"+
				"--- Incoming ---"+"\r"+
				incoming.FirstName+"\r"+
				incoming.LastName+"\r"+
				incoming.Age.ToString()+"\r"+
				incoming.Sex.ToString());
		}

		private void Form1_Closed(object sender, System.EventArgs e)
		{
		
		}

		private void menuItem1_Click(object sender, System.EventArgs e)
		{
			Close();
		}
	}
}
