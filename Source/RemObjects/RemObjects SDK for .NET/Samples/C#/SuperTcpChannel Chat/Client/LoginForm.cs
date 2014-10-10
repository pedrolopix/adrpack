using System;
using System.ComponentModel;
using System.Data;
using System.Drawing;
using System.Text;
using System.Windows.Forms;

namespace ChatServerClient
{
  public class LoginForm : Form
  {
    private Button btnOk;
    private Button btnCancel;
    private Label lbUser;
    public TextBox edNickname;
  
    public void InitializeComponent()
    {
      this.btnOk = new System.Windows.Forms.Button();
      this.btnCancel = new System.Windows.Forms.Button();
      this.lbUser = new System.Windows.Forms.Label();
      this.edNickname = new System.Windows.Forms.TextBox();
      this.SuspendLayout();
      // 
      // btnOk
      // 
      this.btnOk.DialogResult = System.Windows.Forms.DialogResult.OK;
      this.btnOk.Location = new System.Drawing.Point(124, 51);
      this.btnOk.Name = "btnOk";
      this.btnOk.TabIndex = 0;
      this.btnOk.Text = "&Ok";
      // 
      // btnCancel
      // 
      this.btnCancel.DialogResult = System.Windows.Forms.DialogResult.Cancel;
      this.btnCancel.Location = new System.Drawing.Point(205, 51);
      this.btnCancel.Name = "btnCancel";
      this.btnCancel.TabIndex = 1;
      this.btnCancel.Text = "&Cancel";
      // 
      // lbUser
      // 
      this.lbUser.AutoSize = true;
      this.lbUser.Location = new System.Drawing.Point(12, 9);
      this.lbUser.Name = "lbUser";
      this.lbUser.Size = new System.Drawing.Size(149, 16);
      this.lbUser.TabIndex = 2;
      this.lbUser.Text = "Please enter your &username:";
      // 
      // edNickname
      // 
      this.edNickname.Location = new System.Drawing.Point(15, 25);
      this.edNickname.Name = "edNickname";
      this.edNickname.Size = new System.Drawing.Size(265, 20);
      this.edNickname.TabIndex = 3;
      this.edNickname.Text = "";
      // 
      // LoginForm
      // 
      this.AcceptButton = this.btnOk;
      this.AutoScaleBaseSize = new System.Drawing.Size(5, 13);
      this.CancelButton = this.btnCancel;
      this.ClientSize = new System.Drawing.Size(290, 80);
      this.Controls.Add(this.edNickname);
      this.Controls.Add(this.lbUser);
      this.Controls.Add(this.btnCancel);
      this.Controls.Add(this.btnOk);
      this.FormBorderStyle = System.Windows.Forms.FormBorderStyle.FixedDialog;
      this.MaximizeBox = false;
      this.MinimizeBox = false;
      this.Name = "LoginForm";
      this.Text = "Username";
      this.ResumeLayout(false);

    }

    public LoginForm()
    {
      InitializeComponent();
    }
  }
}