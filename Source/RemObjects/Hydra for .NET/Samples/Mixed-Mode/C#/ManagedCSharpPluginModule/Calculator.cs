using System;
using System.Collections;
using System.ComponentModel;
using System.Drawing;
using System.Data;
using System.Windows.Forms;
using RemObjects.Hydra;

namespace ManagedCSharpPluginModule
{
	/// <summary>
	/// Summary description for MyManagedPlugin.
	/// </summary>
	[Plugin, VisualPlugin]
	public class Calculator : RemObjects.Hydra.VisualPlugin
	{
		/// <summary>
		/// Required designer variable.
		/// </summary>
		private System.ComponentModel.Container components = null;
		private System.Windows.Forms.Button button1;
		private System.Windows.Forms.TextBox txt;
		private System.Windows.Forms.Button button2;
		private System.Windows.Forms.Button button3;
		private System.Windows.Forms.Button button4;
		private System.Windows.Forms.Button button5;
		private System.Windows.Forms.Button button6;
		private System.Windows.Forms.Button button7;
		private System.Windows.Forms.Button button8;
		private System.Windows.Forms.Button button9;
		private System.Windows.Forms.Button button10;
		private System.Windows.Forms.Button buttonPlus;
		private System.Windows.Forms.Button buttonMinus;
		private System.Windows.Forms.Button buttonEqual;

		private Int32 A;
		private Int32 B;
		private Boolean operationJustClicked;
		private System.Windows.Forms.GroupBox groupBox1;
		private System.Windows.Forms.Button buttonClear;

		private enum enOperations { opPlus, opMinus };
		private enOperations currentOperation;

		public Calculator()
		{
			// This call is required by the Windows.Forms Designer.
			InitializeComponent();

			//
			// TODO: Add any constructor code after InitializeComponent call
			//

		}

		/// <summary>
		/// Clean up any resources being used.
		/// </summary>
		protected override void Dispose(bool disposing)
		{
			if (disposing)
			{
				if (components != null)
					components.Dispose();
			}
			base.Dispose(disposing);
		}

		#region Component Designer generated code
		/// <summary>
		/// Required method for Designer support - do not modify 
		/// the contents of this method with the code editor.
		/// </summary>
		private void InitializeComponent()
		{
			this.button1 = new System.Windows.Forms.Button();
			this.txt = new System.Windows.Forms.TextBox();
			this.button2 = new System.Windows.Forms.Button();
			this.button3 = new System.Windows.Forms.Button();
			this.button4 = new System.Windows.Forms.Button();
			this.button5 = new System.Windows.Forms.Button();
			this.button6 = new System.Windows.Forms.Button();
			this.button7 = new System.Windows.Forms.Button();
			this.button8 = new System.Windows.Forms.Button();
			this.button9 = new System.Windows.Forms.Button();
			this.button10 = new System.Windows.Forms.Button();
			this.buttonPlus = new System.Windows.Forms.Button();
			this.buttonMinus = new System.Windows.Forms.Button();
			this.buttonEqual = new System.Windows.Forms.Button();
			this.groupBox1 = new System.Windows.Forms.GroupBox();
			this.buttonClear = new System.Windows.Forms.Button();
			this.groupBox1.SuspendLayout();
			this.SuspendLayout();
			// 
			// button1
			// 
			this.button1.Location = new System.Drawing.Point(12, 49);
			this.button1.Name = "button1";
			this.button1.Size = new System.Drawing.Size(35, 23);
			this.button1.TabIndex = 1;
			this.button1.Text = "1";
			this.button1.Click += new System.EventHandler(this.numberClicked);
			// 
			// txt
			// 
			this.txt.Font = new System.Drawing.Font("Verdana", 8.25F, System.Drawing.FontStyle.Bold, System.Drawing.GraphicsUnit.Point, ((byte)(204)));
			this.txt.ForeColor = System.Drawing.Color.White;
			this.txt.Location = new System.Drawing.Point(12, 23);
			this.txt.Name = "txt";
			this.txt.ReadOnly = true;
			this.txt.Size = new System.Drawing.Size(158, 21);
			this.txt.TabIndex = 2;
			this.txt.Text = "";
			this.txt.TextAlign = System.Windows.Forms.HorizontalAlignment.Right;
			// 
			// button2
			// 
			this.button2.Location = new System.Drawing.Point(53, 49);
			this.button2.Name = "button2";
			this.button2.Size = new System.Drawing.Size(35, 23);
			this.button2.TabIndex = 3;
			this.button2.Text = "2";
			this.button2.Click += new System.EventHandler(this.numberClicked);
			// 
			// button3
			// 
			this.button3.Location = new System.Drawing.Point(94, 49);
			this.button3.Name = "button3";
			this.button3.Size = new System.Drawing.Size(35, 23);
			this.button3.TabIndex = 4;
			this.button3.Text = "3";
			this.button3.Click += new System.EventHandler(this.numberClicked);
			// 
			// button4
			// 
			this.button4.Location = new System.Drawing.Point(12, 78);
			this.button4.Name = "button4";
			this.button4.Size = new System.Drawing.Size(35, 23);
			this.button4.TabIndex = 5;
			this.button4.Text = "4";
			this.button4.Click += new System.EventHandler(this.numberClicked);
			// 
			// button5
			// 
			this.button5.Location = new System.Drawing.Point(53, 78);
			this.button5.Name = "button5";
			this.button5.Size = new System.Drawing.Size(35, 23);
			this.button5.TabIndex = 6;
			this.button5.Text = "5";
			this.button5.Click += new System.EventHandler(this.numberClicked);
			// 
			// button6
			// 
			this.button6.Location = new System.Drawing.Point(94, 78);
			this.button6.Name = "button6";
			this.button6.Size = new System.Drawing.Size(35, 23);
			this.button6.TabIndex = 7;
			this.button6.Text = "6";
			this.button6.Click += new System.EventHandler(this.numberClicked);
			// 
			// button7
			// 
			this.button7.Location = new System.Drawing.Point(12, 107);
			this.button7.Name = "button7";
			this.button7.Size = new System.Drawing.Size(35, 23);
			this.button7.TabIndex = 8;
			this.button7.Text = "7";
			this.button7.Click += new System.EventHandler(this.numberClicked);
			// 
			// button8
			// 
			this.button8.Location = new System.Drawing.Point(53, 107);
			this.button8.Name = "button8";
			this.button8.Size = new System.Drawing.Size(35, 23);
			this.button8.TabIndex = 9;
			this.button8.Text = "8";
			this.button8.Click += new System.EventHandler(this.numberClicked);
			// 
			// button9
			// 
			this.button9.Location = new System.Drawing.Point(94, 107);
			this.button9.Name = "button9";
			this.button9.Size = new System.Drawing.Size(35, 23);
			this.button9.TabIndex = 10;
			this.button9.Text = "9";
			this.button9.Click += new System.EventHandler(this.numberClicked);
			// 
			// button10
			// 
			this.button10.Location = new System.Drawing.Point(53, 136);
			this.button10.Name = "button10";
			this.button10.Size = new System.Drawing.Size(35, 23);
			this.button10.TabIndex = 11;
			this.button10.Text = "0";
			this.button10.Click += new System.EventHandler(this.numberClicked);
			// 
			// buttonPlus
			// 
			this.buttonPlus.Location = new System.Drawing.Point(135, 78);
			this.buttonPlus.Name = "buttonPlus";
			this.buttonPlus.Size = new System.Drawing.Size(35, 23);
			this.buttonPlus.TabIndex = 12;
			this.buttonPlus.Text = "+";
			this.buttonPlus.Click += new System.EventHandler(this.operationClicked);
			// 
			// buttonMinus
			// 
			this.buttonMinus.Location = new System.Drawing.Point(135, 107);
			this.buttonMinus.Name = "buttonMinus";
			this.buttonMinus.Size = new System.Drawing.Size(35, 23);
			this.buttonMinus.TabIndex = 13;
			this.buttonMinus.Text = "-";
			this.buttonMinus.Click += new System.EventHandler(this.operationClicked);
			// 
			// buttonEqual
			// 
			this.buttonEqual.Location = new System.Drawing.Point(94, 136);
			this.buttonEqual.Name = "buttonEqual";
			this.buttonEqual.Size = new System.Drawing.Size(76, 23);
			this.buttonEqual.TabIndex = 14;
			this.buttonEqual.Text = "=";
			this.buttonEqual.Click += new System.EventHandler(this.equalClicked);
			// 
			// groupBox1
			// 
			this.groupBox1.Controls.Add(this.buttonClear);
			this.groupBox1.Controls.Add(this.button2);
			this.groupBox1.Controls.Add(this.buttonEqual);
			this.groupBox1.Controls.Add(this.button1);
			this.groupBox1.Controls.Add(this.buttonMinus);
			this.groupBox1.Controls.Add(this.txt);
			this.groupBox1.Controls.Add(this.buttonPlus);
			this.groupBox1.Controls.Add(this.button3);
			this.groupBox1.Controls.Add(this.button10);
			this.groupBox1.Controls.Add(this.button4);
			this.groupBox1.Controls.Add(this.button9);
			this.groupBox1.Controls.Add(this.button5);
			this.groupBox1.Controls.Add(this.button8);
			this.groupBox1.Controls.Add(this.button6);
			this.groupBox1.Controls.Add(this.button7);
			this.groupBox1.Location = new System.Drawing.Point(3, 3);
			this.groupBox1.Name = "groupBox1";
			this.groupBox1.Size = new System.Drawing.Size(180, 167);
			this.groupBox1.TabIndex = 15;
			this.groupBox1.TabStop = false;
			this.groupBox1.Text = "Calculator";
			// 
			// buttonClear
			// 
			this.buttonClear.Location = new System.Drawing.Point(135, 50);
			this.buttonClear.Name = "buttonClear";
			this.buttonClear.Size = new System.Drawing.Size(35, 23);
			this.buttonClear.TabIndex = 15;
			this.buttonClear.Text = "C";
			this.buttonClear.Click += new System.EventHandler(this.ClearClicked);
			// 
			// Calculator
			// 
			this.Actions.Clear();
			this.Actions.Add(new RemObjects.Hydra.Actions.Action("Add", "Add", -1));
			this.Controls.Add(this.groupBox1);
			this.Name = "Calculator";
			this.Size = new System.Drawing.Size(192, 176);
			this.Toolbars.Clear();
			this.Toolbars.Add(new RemObjects.Hydra.Actions.MenuBar("Main Menu", null));
			this.groupBox1.ResumeLayout(false);
			this.ResumeLayout(false);
		}
		#endregion
		
		

		private void numberClicked(object sender, System.EventArgs e)
		{
			if (operationJustClicked) txt.Text = "";
			operationJustClicked = false;
			if (txt.Text.Equals("0")) txt.Text = "";
			String val = txt.Text += (sender as Button).Text;

			try
			{
				Int32 tmp = Convert.ToInt32(val);
				txt.Text = val;
			}
			catch (OverflowException ex)
			{
				MessageBox.Show("Overflow! " + ex.Message);
			}
		}

		private void operationClicked(object sender, System.EventArgs e)
		{
			switch ((sender as Button).Text)
			{ 
				case "+":
					currentOperation = enOperations.opPlus;
					break;

				case "-":
					currentOperation = enOperations.opMinus;
					break;
			}
			A = Convert.ToInt32(txt.Text);
			operationJustClicked = true;
			//txt.Text = "0";
		}

		private void equalClicked(object sender, System.EventArgs e)
		{					
			Int32 result = 0;
			try
			{
				B = Convert.ToInt32(txt.Text);
				switch (currentOperation)
				{
					case enOperations.opPlus:
						result = A + B;
						break;

					case enOperations.opMinus:
						result = A - B;
						break;
				}
				txt.Text = result.ToString();				
			}
			catch (OverflowException ex)
			{
				MessageBox.Show("Overflow! " + ex.Message);
			}
			
		}

		private void ClearClicked(object sender, System.EventArgs e)
		{
			if (txt.Text.Length > 0)
				txt.Text = txt.Text.Substring(0, txt.Text.Length - 1);
			if (txt.Text.Length == 0) txt.Text = "0";
		}
		


	}
}
