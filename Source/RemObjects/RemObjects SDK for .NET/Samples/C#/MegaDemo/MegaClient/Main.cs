using System;
using System.IO;
using System.Text;
using System.Windows.Forms;
using RemObjects.SDK;
using RemObjects.SDK.Rodl;
using RemObjects.SDK.Types;
using RemObjects.Samples.MegaDemo;
//using RemObjects.DebugServer;

namespace RemObjects.Samples.MegaDemo
{
  public class NewWinForm : System.Windows.Forms.Form
  {
              
    #region Boilerplate Initialization Code
    public NewWinForm()
    {
      this.InitializeComponent();
    }

    public static void Main()
    {
      System.Windows.Forms.Application.Run(new NewWinForm());
    }

    private void InitializeComponent()
    {
      System.Resources.ResourceManager resources = new System.Resources.ResourceManager(typeof(NewWinForm));
      this.groupBox1 = new System.Windows.Forms.GroupBox();
      this.lbl_Result = new System.Windows.Forms.Label();
      this.label5 = new System.Windows.Forms.Label();
      this.label1 = new System.Windows.Forms.Label();
      this.ed_SumLoop = new System.Windows.Forms.NumericUpDown();
      this.btn_Sum = new System.Windows.Forms.Button();
      this.ed_Sum2 = new System.Windows.Forms.NumericUpDown();
      this.ed_Sum1 = new System.Windows.Forms.NumericUpDown();
      this.groupBox2 = new System.Windows.Forms.GroupBox();
      this.label9 = new System.Windows.Forms.Label();
      this.label8 = new System.Windows.Forms.Label();
      this.label7 = new System.Windows.Forms.Label();
      this.label6 = new System.Windows.Forms.Label();
      this.ed_LastName = new System.Windows.Forms.TextBox();
      this.ed_FirstName = new System.Windows.Forms.TextBox();
      this.ed_Sex = new System.Windows.Forms.ComboBox();
      this.ed_Age = new System.Windows.Forms.NumericUpDown();
      this.btn_EchoPerson = new System.Windows.Forms.Button();
      this.groupBox3 = new System.Windows.Forms.GroupBox();
      this.btn_RaiseException = new System.Windows.Forms.Button();
      this.groupBox5 = new System.Windows.Forms.GroupBox();
      this.ed_ArraySize = new System.Windows.Forms.NumericUpDown();
      this.label2 = new System.Windows.Forms.Label();
      this.btn_EchoIntArray = new System.Windows.Forms.Button();
      this.btn_EchoStringArray = new System.Windows.Forms.Button();
      this.groupBox6 = new System.Windows.Forms.GroupBox();
      this.btn_GetServerTime = new System.Windows.Forms.Button();
      this.groupBox7 = new System.Windows.Forms.GroupBox();
      this.ed_BinarySize = new System.Windows.Forms.NumericUpDown();
      this.label3 = new System.Windows.Forms.Label();
      this.btn_EchoBinary = new System.Windows.Forms.Button();
      this.groupBox4 = new System.Windows.Forms.GroupBox();
      this.ed_TcpPort = new System.Windows.Forms.NumericUpDown();
      this.label11 = new System.Windows.Forms.Label();
      this.ed_TcpHost = new System.Windows.Forms.ComboBox();
      this.label10 = new System.Windows.Forms.Label();
      this.rb_TcpChannel = new System.Windows.Forms.RadioButton();
      this.pnlpanel1 = new System.Windows.Forms.Panel();
      this.cb_KeepAlive = new System.Windows.Forms.CheckBox();
      this.rb_WinInet = new System.Windows.Forms.RadioButton();
      this.rb_InternetPack = new System.Windows.Forms.RadioButton();
      this.ed_HttpChannelUrl = new System.Windows.Forms.ComboBox();
      this.label4 = new System.Windows.Forms.Label();
      this.rb_HttpChannel = new System.Windows.Forms.RadioButton();
      this.groupBox8 = new System.Windows.Forms.GroupBox();
      this.poweredByButton1 = new RemObjects.SDK.PoweredByButton();
      this.cb_LogToDebugServer = new System.Windows.Forms.CheckBox();
      this.cb_UseCompression = new System.Windows.Forms.CheckBox();
      this.clientMessage = new RemObjects.SDK.BinMessage();
      this.clientIpTCPChannel = new RemObjects.SDK.IpTcpClientChannel();
      this.clientWinINetHTTPChannel = new RemObjects.SDK.WinInetHttpClientChannel();
      this.clientIpHTTPChannel = new RemObjects.SDK.IpHttpClientChannel();
      this.btn_ShowRodl = new System.Windows.Forms.Button();
      this.groupBox1.SuspendLayout();
      ((System.ComponentModel.ISupportInitialize)(this.ed_SumLoop)).BeginInit();
      ((System.ComponentModel.ISupportInitialize)(this.ed_Sum2)).BeginInit();
      ((System.ComponentModel.ISupportInitialize)(this.ed_Sum1)).BeginInit();
      this.groupBox2.SuspendLayout();
      ((System.ComponentModel.ISupportInitialize)(this.ed_Age)).BeginInit();
      this.groupBox3.SuspendLayout();
      this.groupBox5.SuspendLayout();
      ((System.ComponentModel.ISupportInitialize)(this.ed_ArraySize)).BeginInit();
      this.groupBox6.SuspendLayout();
      this.groupBox7.SuspendLayout();
      ((System.ComponentModel.ISupportInitialize)(this.ed_BinarySize)).BeginInit();
      this.groupBox4.SuspendLayout();
      ((System.ComponentModel.ISupportInitialize)(this.ed_TcpPort)).BeginInit();
      this.pnlpanel1.SuspendLayout();
      this.groupBox8.SuspendLayout();
      this.SuspendLayout();
      // 
      // groupBox1
      // 
      this.groupBox1.Controls.Add(this.lbl_Result);
      this.groupBox1.Controls.Add(this.label5);
      this.groupBox1.Controls.Add(this.label1);
      this.groupBox1.Controls.Add(this.ed_SumLoop);
      this.groupBox1.Controls.Add(this.btn_Sum);
      this.groupBox1.Controls.Add(this.ed_Sum2);
      this.groupBox1.Controls.Add(this.ed_Sum1);
      this.groupBox1.Location = new System.Drawing.Point(8, 176);
      this.groupBox1.Name = "groupBox1";
      this.groupBox1.Size = new System.Drawing.Size(80, 216);
      this.groupBox1.TabIndex = 0;
      this.groupBox1.TabStop = false;
      this.groupBox1.Text = " Sum ";
      // 
      // lbl_Result
      // 
      this.lbl_Result.AutoSize = true;
      this.lbl_Result.Location = new System.Drawing.Point(16, 136);
      this.lbl_Result.Name = "lbl_Result";
      this.lbl_Result.Size = new System.Drawing.Size(15, 16);
      this.lbl_Result.TabIndex = 6;
      this.lbl_Result.Text = "---";
      // 
      // label5
      // 
      this.label5.AutoSize = true;
      this.label5.Location = new System.Drawing.Point(16, 120);
      this.label5.Name = "label5";
      this.label5.Size = new System.Drawing.Size(39, 16);
      this.label5.TabIndex = 5;
      this.label5.Text = "Result:";
      // 
      // label1
      // 
      this.label1.AutoSize = true;
      this.label1.Location = new System.Drawing.Point(16, 168);
      this.label1.Name = "label1";
      this.label1.Size = new System.Drawing.Size(33, 16);
      this.label1.TabIndex = 4;
      this.label1.Text = "Loop:";
      // 
      // ed_SumLoop
      // 
      this.ed_SumLoop.Location = new System.Drawing.Point(16, 184);
      this.ed_SumLoop.Maximum = new System.Decimal(new int[] {
                                                               999,
                                                               0,
                                                               0,
                                                               0});
      this.ed_SumLoop.Name = "ed_SumLoop";
      this.ed_SumLoop.Size = new System.Drawing.Size(50, 20);
      this.ed_SumLoop.TabIndex = 3;
      this.ed_SumLoop.Value = new System.Decimal(new int[] {
                                                             1,
                                                             0,
                                                             0,
                                                             0});
      // 
      // btn_Sum
      // 
      this.btn_Sum.Location = new System.Drawing.Point(16, 88);
      this.btn_Sum.Name = "btn_Sum";
      this.btn_Sum.Size = new System.Drawing.Size(50, 23);
      this.btn_Sum.TabIndex = 2;
      this.btn_Sum.Text = "Sum";
      this.btn_Sum.Click += new System.EventHandler(this.btn_Sum_Click);
      // 
      // ed_Sum2
      // 
      this.ed_Sum2.Location = new System.Drawing.Point(16, 56);
      this.ed_Sum2.Name = "ed_Sum2";
      this.ed_Sum2.Size = new System.Drawing.Size(50, 20);
      this.ed_Sum2.TabIndex = 1;
      this.ed_Sum2.Value = new System.Decimal(new int[] {
                                                          2,
                                                          0,
                                                          0,
                                                          0});
      // 
      // ed_Sum1
      // 
      this.ed_Sum1.Location = new System.Drawing.Point(16, 24);
      this.ed_Sum1.Name = "ed_Sum1";
      this.ed_Sum1.Size = new System.Drawing.Size(50, 20);
      this.ed_Sum1.TabIndex = 0;
      this.ed_Sum1.Value = new System.Decimal(new int[] {
                                                          1,
                                                          0,
                                                          0,
                                                          0});
      // 
      // groupBox2
      // 
      this.groupBox2.Controls.Add(this.label9);
      this.groupBox2.Controls.Add(this.label8);
      this.groupBox2.Controls.Add(this.label7);
      this.groupBox2.Controls.Add(this.label6);
      this.groupBox2.Controls.Add(this.ed_LastName);
      this.groupBox2.Controls.Add(this.ed_FirstName);
      this.groupBox2.Controls.Add(this.ed_Sex);
      this.groupBox2.Controls.Add(this.ed_Age);
      this.groupBox2.Controls.Add(this.btn_EchoPerson);
      this.groupBox2.Location = new System.Drawing.Point(96, 176);
      this.groupBox2.Name = "groupBox2";
      this.groupBox2.Size = new System.Drawing.Size(232, 152);
      this.groupBox2.TabIndex = 1;
      this.groupBox2.TabStop = false;
      this.groupBox2.Text = " Echo Person ";
      // 
      // label9
      // 
      this.label9.AutoSize = true;
      this.label9.Location = new System.Drawing.Point(140, 75);
      this.label9.Name = "label9";
      this.label9.Size = new System.Drawing.Size(24, 16);
      this.label9.TabIndex = 8;
      this.label9.Text = "Sex";
      // 
      // label8
      // 
      this.label8.AutoSize = true;
      this.label8.Location = new System.Drawing.Point(8, 51);
      this.label8.Name = "label8";
      this.label8.Size = new System.Drawing.Size(59, 16);
      this.label8.TabIndex = 7;
      this.label8.Text = "Last Name";
      // 
      // label7
      // 
      this.label7.AutoSize = true;
      this.label7.Location = new System.Drawing.Point(8, 75);
      this.label7.Name = "label7";
      this.label7.Size = new System.Drawing.Size(24, 16);
      this.label7.TabIndex = 6;
      this.label7.Text = "Age";
      // 
      // label6
      // 
      this.label6.AutoSize = true;
      this.label6.Location = new System.Drawing.Point(8, 27);
      this.label6.Name = "label6";
      this.label6.Size = new System.Drawing.Size(59, 16);
      this.label6.TabIndex = 5;
      this.label6.Text = "First Name";
      // 
      // ed_LastName
      // 
      this.ed_LastName.Location = new System.Drawing.Point(80, 48);
      this.ed_LastName.Name = "ed_LastName";
      this.ed_LastName.Size = new System.Drawing.Size(144, 20);
      this.ed_LastName.TabIndex = 4;
      this.ed_LastName.Text = "Smith";
      // 
      // ed_FirstName
      // 
      this.ed_FirstName.Location = new System.Drawing.Point(80, 24);
      this.ed_FirstName.Name = "ed_FirstName";
      this.ed_FirstName.Size = new System.Drawing.Size(144, 20);
      this.ed_FirstName.TabIndex = 3;
      this.ed_FirstName.Text = "John";
      // 
      // ed_Sex
      // 
      this.ed_Sex.DropDownStyle = System.Windows.Forms.ComboBoxStyle.DropDownList;
      this.ed_Sex.DropDownWidth = 100;
      this.ed_Sex.Items.AddRange(new object[] {
                                                "Female",
                                                "Male"});
      this.ed_Sex.Location = new System.Drawing.Point(168, 72);
      this.ed_Sex.Name = "ed_Sex";
      this.ed_Sex.Size = new System.Drawing.Size(56, 21);
      this.ed_Sex.TabIndex = 2;
      // 
      // ed_Age
      // 
      this.ed_Age.Location = new System.Drawing.Point(80, 72);
      this.ed_Age.Name = "ed_Age";
      this.ed_Age.Size = new System.Drawing.Size(48, 20);
      this.ed_Age.TabIndex = 1;
      this.ed_Age.Value = new System.Decimal(new int[] {
                                                         33,
                                                         0,
                                                         0,
                                                         0});
      // 
      // btn_EchoPerson
      // 
      this.btn_EchoPerson.Location = new System.Drawing.Point(8, 104);
      this.btn_EchoPerson.Name = "btn_EchoPerson";
      this.btn_EchoPerson.Size = new System.Drawing.Size(216, 23);
      this.btn_EchoPerson.TabIndex = 0;
      this.btn_EchoPerson.Text = "Echo Person ";
      this.btn_EchoPerson.Click += new System.EventHandler(this.btn_EchoPerson_Click);
      // 
      // groupBox3
      // 
      this.groupBox3.Controls.Add(this.btn_RaiseException);
      this.groupBox3.Location = new System.Drawing.Point(96, 336);
      this.groupBox3.Name = "groupBox3";
      this.groupBox3.Size = new System.Drawing.Size(232, 56);
      this.groupBox3.TabIndex = 2;
      this.groupBox3.TabStop = false;
      this.groupBox3.Text = " Raise Exception ";
      // 
      // btn_RaiseException
      // 
      this.btn_RaiseException.Location = new System.Drawing.Point(8, 24);
      this.btn_RaiseException.Name = "btn_RaiseException";
      this.btn_RaiseException.Size = new System.Drawing.Size(216, 23);
      this.btn_RaiseException.TabIndex = 0;
      this.btn_RaiseException.Text = "Raise Exception";
      this.btn_RaiseException.Click += new System.EventHandler(this.btn_RaiseException_Click);
      // 
      // groupBox5
      // 
      this.groupBox5.Controls.Add(this.ed_ArraySize);
      this.groupBox5.Controls.Add(this.label2);
      this.groupBox5.Controls.Add(this.btn_EchoIntArray);
      this.groupBox5.Controls.Add(this.btn_EchoStringArray);
      this.groupBox5.Location = new System.Drawing.Point(336, 176);
      this.groupBox5.Name = "groupBox5";
      this.groupBox5.Size = new System.Drawing.Size(110, 216);
      this.groupBox5.TabIndex = 4;
      this.groupBox5.TabStop = false;
      this.groupBox5.Text = " Test Array ";
      // 
      // ed_ArraySize
      // 
      this.ed_ArraySize.Location = new System.Drawing.Point(48, 24);
      this.ed_ArraySize.Maximum = new System.Decimal(new int[] {
                                                                 1000,
                                                                 0,
                                                                 0,
                                                                 0});
      this.ed_ArraySize.Name = "ed_ArraySize";
      this.ed_ArraySize.Size = new System.Drawing.Size(50, 20);
      this.ed_ArraySize.TabIndex = 4;
      this.ed_ArraySize.Value = new System.Decimal(new int[] {
                                                               10,
                                                               0,
                                                               0,
                                                               0});
      // 
      // label2
      // 
      this.label2.AutoSize = true;
      this.label2.Location = new System.Drawing.Point(8, 27);
      this.label2.Name = "label2";
      this.label2.Size = new System.Drawing.Size(34, 16);
      this.label2.TabIndex = 5;
      this.label2.Text = "Count";
      // 
      // btn_EchoIntArray
      // 
      this.btn_EchoIntArray.Location = new System.Drawing.Point(8, 56);
      this.btn_EchoIntArray.Name = "btn_EchoIntArray";
      this.btn_EchoIntArray.Size = new System.Drawing.Size(90, 23);
      this.btn_EchoIntArray.TabIndex = 1;
      this.btn_EchoIntArray.Text = "Int32 Array";
      this.btn_EchoIntArray.Click += new System.EventHandler(this.btn_EchoIntArray_Click);
      // 
      // btn_EchoStringArray
      // 
      this.btn_EchoStringArray.Location = new System.Drawing.Point(8, 88);
      this.btn_EchoStringArray.Name = "btn_EchoStringArray";
      this.btn_EchoStringArray.Size = new System.Drawing.Size(90, 23);
      this.btn_EchoStringArray.TabIndex = 0;
      this.btn_EchoStringArray.Text = "String Array";
      this.btn_EchoStringArray.Click += new System.EventHandler(this.btn_EchoStringArray_Click);
      // 
      // groupBox6
      // 
      this.groupBox6.Controls.Add(this.btn_GetServerTime);
      this.groupBox6.Location = new System.Drawing.Point(456, 272);
      this.groupBox6.Name = "groupBox6";
      this.groupBox6.Size = new System.Drawing.Size(112, 56);
      this.groupBox6.TabIndex = 5;
      this.groupBox6.TabStop = false;
      this.groupBox6.Text = " Get Server Time";
      // 
      // btn_GetServerTime
      // 
      this.btn_GetServerTime.Location = new System.Drawing.Point(8, 24);
      this.btn_GetServerTime.Name = "btn_GetServerTime";
      this.btn_GetServerTime.Size = new System.Drawing.Size(96, 23);
      this.btn_GetServerTime.TabIndex = 0;
      this.btn_GetServerTime.Text = "Get Server Time";
      this.btn_GetServerTime.Click += new System.EventHandler(this.btn_GetServerTime_Click);
      // 
      // groupBox7
      // 
      this.groupBox7.Controls.Add(this.ed_BinarySize);
      this.groupBox7.Controls.Add(this.label3);
      this.groupBox7.Controls.Add(this.btn_EchoBinary);
      this.groupBox7.Location = new System.Drawing.Point(456, 176);
      this.groupBox7.Name = "groupBox7";
      this.groupBox7.Size = new System.Drawing.Size(112, 88);
      this.groupBox7.TabIndex = 6;
      this.groupBox7.TabStop = false;
      this.groupBox7.Text = " Echo Binary ";
      // 
      // ed_BinarySize
      // 
      this.ed_BinarySize.Location = new System.Drawing.Point(48, 24);
      this.ed_BinarySize.Maximum = new System.Decimal(new int[] {
                                                                  100000,
                                                                  0,
                                                                  0,
                                                                  0});
      this.ed_BinarySize.Name = "ed_BinarySize";
      this.ed_BinarySize.Size = new System.Drawing.Size(50, 20);
      this.ed_BinarySize.TabIndex = 2;
      this.ed_BinarySize.Value = new System.Decimal(new int[] {
                                                                5000,
                                                                0,
                                                                0,
                                                                0});
      // 
      // label3
      // 
      this.label3.AutoSize = true;
      this.label3.Location = new System.Drawing.Point(8, 27);
      this.label3.Name = "label3";
      this.label3.Size = new System.Drawing.Size(26, 16);
      this.label3.TabIndex = 1;
      this.label3.Text = "Size";
      // 
      // btn_EchoBinary
      // 
      this.btn_EchoBinary.Location = new System.Drawing.Point(16, 48);
      this.btn_EchoBinary.Name = "btn_EchoBinary";
      this.btn_EchoBinary.Size = new System.Drawing.Size(82, 23);
      this.btn_EchoBinary.TabIndex = 0;
      this.btn_EchoBinary.Text = "Echo Binary";
      this.btn_EchoBinary.Click += new System.EventHandler(this.btn_EchoBinary_Click);
      // 
      // groupBox4
      // 
      this.groupBox4.Controls.Add(this.ed_TcpPort);
      this.groupBox4.Controls.Add(this.label11);
      this.groupBox4.Controls.Add(this.ed_TcpHost);
      this.groupBox4.Controls.Add(this.label10);
      this.groupBox4.Controls.Add(this.rb_TcpChannel);
      this.groupBox4.Controls.Add(this.pnlpanel1);
      this.groupBox4.Controls.Add(this.ed_HttpChannelUrl);
      this.groupBox4.Controls.Add(this.label4);
      this.groupBox4.Controls.Add(this.rb_HttpChannel);
      this.groupBox4.Location = new System.Drawing.Point(256, 8);
      this.groupBox4.Name = "groupBox4";
      this.groupBox4.Size = new System.Drawing.Size(312, 160);
      this.groupBox4.TabIndex = 7;
      this.groupBox4.TabStop = false;
      this.groupBox4.Text = " Transport Channel ";
      // 
      // ed_TcpPort
      // 
      this.ed_TcpPort.Location = new System.Drawing.Point(232, 130);
      this.ed_TcpPort.Maximum = new System.Decimal(new int[] {
                                                               65535,
                                                               0,
                                                               0,
                                                               0});
      this.ed_TcpPort.Name = "ed_TcpPort";
      this.ed_TcpPort.Size = new System.Drawing.Size(72, 20);
      this.ed_TcpPort.TabIndex = 8;
      this.ed_TcpPort.TextAlign = System.Windows.Forms.HorizontalAlignment.Right;
      this.ed_TcpPort.Value = new System.Decimal(new int[] {
                                                             8090,
                                                             0,
                                                             0,
                                                             0});
      // 
      // label11
      // 
      this.label11.AutoSize = true;
      this.label11.Location = new System.Drawing.Point(196, 133);
      this.label11.Name = "label11";
      this.label11.Size = new System.Drawing.Size(28, 16);
      this.label11.TabIndex = 7;
      this.label11.Text = "Port:";
      // 
      // ed_TcpHost
      // 
      this.ed_TcpHost.Items.AddRange(new object[] {
                                                    "localhost"});
      this.ed_TcpHost.Location = new System.Drawing.Point(44, 130);
      this.ed_TcpHost.Name = "ed_TcpHost";
      this.ed_TcpHost.Size = new System.Drawing.Size(148, 21);
      this.ed_TcpHost.TabIndex = 6;
      this.ed_TcpHost.Text = "localhost";
      // 
      // label10
      // 
      this.label10.AutoSize = true;
      this.label10.Location = new System.Drawing.Point(12, 133);
      this.label10.Name = "label10";
      this.label10.Size = new System.Drawing.Size(31, 16);
      this.label10.TabIndex = 5;
      this.label10.Text = "Host:";
      // 
      // rb_TcpChannel
      // 
      this.rb_TcpChannel.Font = new System.Drawing.Font("Microsoft Sans Serif", 8.25F, System.Drawing.FontStyle.Bold, System.Drawing.GraphicsUnit.Point, ((System.Byte)(0)));
      this.rb_TcpChannel.Location = new System.Drawing.Point(8, 106);
      this.rb_TcpChannel.Name = "rb_TcpChannel";
      this.rb_TcpChannel.Size = new System.Drawing.Size(104, 16);
      this.rb_TcpChannel.TabIndex = 4;
      this.rb_TcpChannel.Text = "TCP Channel";
      // 
      // pnlpanel1
      // 
      this.pnlpanel1.Controls.Add(this.cb_KeepAlive);
      this.pnlpanel1.Controls.Add(this.rb_WinInet);
      this.pnlpanel1.Controls.Add(this.rb_InternetPack);
      this.pnlpanel1.Location = new System.Drawing.Point(48, 64);
      this.pnlpanel1.Name = "pnlpanel1";
      this.pnlpanel1.Size = new System.Drawing.Size(256, 40);
      this.pnlpanel1.TabIndex = 3;
      // 
      // cb_KeepAlive
      // 
      this.cb_KeepAlive.Checked = true;
      this.cb_KeepAlive.CheckState = System.Windows.Forms.CheckState.Checked;
      this.cb_KeepAlive.Location = new System.Drawing.Point(0, 18);
      this.cb_KeepAlive.Name = "cb_KeepAlive";
      this.cb_KeepAlive.TabIndex = 7;
      this.cb_KeepAlive.Text = "KeepAlive";
      // 
      // rb_WinInet
      // 
      this.rb_WinInet.Location = new System.Drawing.Point(96, 0);
      this.rb_WinInet.Name = "rb_WinInet";
      this.rb_WinInet.TabIndex = 6;
      this.rb_WinInet.Text = "WinINet";
      // 
      // rb_InternetPack
      // 
      this.rb_InternetPack.Checked = true;
      this.rb_InternetPack.Location = new System.Drawing.Point(0, 0);
      this.rb_InternetPack.Name = "rb_InternetPack";
      this.rb_InternetPack.Size = new System.Drawing.Size(96, 24);
      this.rb_InternetPack.TabIndex = 5;
      this.rb_InternetPack.TabStop = true;
      this.rb_InternetPack.Text = "Internet Pack";
      // 
      // ed_HttpChannelUrl
      // 
      this.ed_HttpChannelUrl.Items.AddRange(new object[] {
                                                           "http://localhost:8099/bin",
                                                           "http://localhost/isapi/MegaISAPI.dll/bin"});
      this.ed_HttpChannelUrl.Location = new System.Drawing.Point(44, 40);
      this.ed_HttpChannelUrl.Name = "ed_HttpChannelUrl";
      this.ed_HttpChannelUrl.Size = new System.Drawing.Size(256, 21);
      this.ed_HttpChannelUrl.TabIndex = 2;
      this.ed_HttpChannelUrl.Text = "http://localhost:8099/bin";
      // 
      // label4
      // 
      this.label4.AutoSize = true;
      this.label4.Location = new System.Drawing.Point(12, 43);
      this.label4.Name = "label4";
      this.label4.Size = new System.Drawing.Size(22, 16);
      this.label4.TabIndex = 1;
      this.label4.Text = "Url:";
      // 
      // rb_HttpChannel
      // 
      this.rb_HttpChannel.Checked = true;
      this.rb_HttpChannel.Font = new System.Drawing.Font("Microsoft Sans Serif", 8.25F, System.Drawing.FontStyle.Bold, System.Drawing.GraphicsUnit.Point, ((System.Byte)(0)));
      this.rb_HttpChannel.Location = new System.Drawing.Point(8, 16);
      this.rb_HttpChannel.Name = "rb_HttpChannel";
      this.rb_HttpChannel.TabIndex = 0;
      this.rb_HttpChannel.TabStop = true;
      this.rb_HttpChannel.Text = "HTTP Channel";
      // 
      // groupBox8
      // 
      this.groupBox8.Controls.Add(this.poweredByButton1);
      this.groupBox8.Controls.Add(this.cb_LogToDebugServer);
      this.groupBox8.Controls.Add(this.cb_UseCompression);
      this.groupBox8.Location = new System.Drawing.Point(8, 8);
      this.groupBox8.Name = "groupBox8";
      this.groupBox8.Size = new System.Drawing.Size(240, 112);
      this.groupBox8.TabIndex = 8;
      this.groupBox8.TabStop = false;
      this.groupBox8.Text = " Options ";
      // 
      // poweredByButton1
      // 
      this.poweredByButton1.ApplicationType = RemObjects.SDK.ApplicationType.Client;
      this.poweredByButton1.Cursor = System.Windows.Forms.Cursors.Hand;
      this.poweredByButton1.Location = new System.Drawing.Point(8, 56);
      this.poweredByButton1.Name = "poweredByButton1";
      this.poweredByButton1.Size = new System.Drawing.Size(212, 48);
      this.poweredByButton1.TabIndex = 2;
      // 
      // cb_LogToDebugServer
      // 
      this.cb_LogToDebugServer.Enabled = false;
      this.cb_LogToDebugServer.Location = new System.Drawing.Point(8, 32);
      this.cb_LogToDebugServer.Name = "cb_LogToDebugServer";
      this.cb_LogToDebugServer.Size = new System.Drawing.Size(128, 24);
      this.cb_LogToDebugServer.TabIndex = 1;
      this.cb_LogToDebugServer.Text = "Log to DebugServer";
      // 
      // cb_UseCompression
      // 
      this.cb_UseCompression.Checked = true;
      this.cb_UseCompression.CheckState = System.Windows.Forms.CheckState.Checked;
      this.cb_UseCompression.Location = new System.Drawing.Point(8, 14);
      this.cb_UseCompression.Name = "cb_UseCompression";
      this.cb_UseCompression.Size = new System.Drawing.Size(128, 24);
      this.cb_UseCompression.TabIndex = 0;
      this.cb_UseCompression.Text = "Use &Compression";
      // 
      // clientIpHTTPChannel
      // 
      this.clientIpHTTPChannel.UseConnectionPooling = true;
      // 
      // btn_ShowRodl
      // 
      this.btn_ShowRodl.Location = new System.Drawing.Point(8, 128);
      this.btn_ShowRodl.Name = "btn_ShowRodl";
      this.btn_ShowRodl.Size = new System.Drawing.Size(128, 23);
      this.btn_ShowRodl.TabIndex = 9;
      this.btn_ShowRodl.Text = "Show Server RODL";
      this.btn_ShowRodl.Click += new System.EventHandler(this.btn_ShowRodl_Click);
      // 
      // NewWinForm
      // 
      this.AutoScaleBaseSize = new System.Drawing.Size(5, 13);
      this.ClientSize = new System.Drawing.Size(576, 399);
      this.Controls.Add(this.btn_ShowRodl);
      this.Controls.Add(this.groupBox8);
      this.Controls.Add(this.groupBox4);
      this.Controls.Add(this.groupBox7);
      this.Controls.Add(this.groupBox5);
      this.Controls.Add(this.groupBox3);
      this.Controls.Add(this.groupBox2);
      this.Controls.Add(this.groupBox1);
      this.Controls.Add(this.groupBox6);
      this.Icon = ((System.Drawing.Icon)(resources.GetObject("$this.Icon")));
      this.Name = "NewWinForm";
      this.Text = "RemObjects SDK Samples - MegaClient for .NET";
      this.Load += new System.EventHandler(this.NewWinForm_Load);
      this.groupBox1.ResumeLayout(false);
      ((System.ComponentModel.ISupportInitialize)(this.ed_SumLoop)).EndInit();
      ((System.ComponentModel.ISupportInitialize)(this.ed_Sum2)).EndInit();
      ((System.ComponentModel.ISupportInitialize)(this.ed_Sum1)).EndInit();
      this.groupBox2.ResumeLayout(false);
      ((System.ComponentModel.ISupportInitialize)(this.ed_Age)).EndInit();
      this.groupBox3.ResumeLayout(false);
      this.groupBox5.ResumeLayout(false);
      ((System.ComponentModel.ISupportInitialize)(this.ed_ArraySize)).EndInit();
      this.groupBox6.ResumeLayout(false);
      this.groupBox7.ResumeLayout(false);
      ((System.ComponentModel.ISupportInitialize)(this.ed_BinarySize)).EndInit();
      this.groupBox4.ResumeLayout(false);
      ((System.ComponentModel.ISupportInitialize)(this.ed_TcpPort)).EndInit();
      this.pnlpanel1.ResumeLayout(false);
      this.groupBox8.ResumeLayout(false);
      this.ResumeLayout(false);

    }
    private System.Windows.Forms.GroupBox groupBox1;
    private System.Windows.Forms.GroupBox groupBox2;
    private System.Windows.Forms.GroupBox groupBox3;
    private System.Windows.Forms.GroupBox groupBox5;
    private System.Windows.Forms.GroupBox groupBox6;
    private System.Windows.Forms.GroupBox groupBox7;
    private System.Windows.Forms.NumericUpDown ed_Sum1;
    private System.Windows.Forms.NumericUpDown ed_Sum2;
    private System.Windows.Forms.Label label1;
    private System.Windows.Forms.Label label2;
    private System.Windows.Forms.Label label3;
    private System.Windows.Forms.GroupBox groupBox4;
    private System.Windows.Forms.Label label4;
    private System.Windows.Forms.GroupBox groupBox8;
    private System.Windows.Forms.CheckBox cb_UseCompression;
    private System.Windows.Forms.CheckBox cb_LogToDebugServer;
    private System.Windows.Forms.Button btn_Sum;
    private System.Windows.Forms.Button btn_RaiseException;
    private System.Windows.Forms.Button btn_EchoPerson;
    private System.Windows.Forms.Button btn_EchoIntArray;
    private System.Windows.Forms.Button btn_EchoStringArray;
    private System.Windows.Forms.Button btn_GetServerTime;
    private System.Windows.Forms.NumericUpDown ed_BinarySize;
    private System.Windows.Forms.Button btn_EchoBinary;
    private System.Windows.Forms.NumericUpDown ed_SumLoop;
    private System.Windows.Forms.Label label5;
    private System.Windows.Forms.Label lbl_Result;
    private System.Windows.Forms.NumericUpDown ed_ArraySize;
    private System.Windows.Forms.Label label6;
    private System.Windows.Forms.Label label7;
    private System.Windows.Forms.Label label8;
    private System.Windows.Forms.Label label9;
    private System.Windows.Forms.ComboBox ed_HttpChannelUrl;
    private System.Windows.Forms.TextBox ed_LastName;
    private System.Windows.Forms.TextBox ed_FirstName;
    private System.Windows.Forms.ComboBox ed_Sex;
    private System.Windows.Forms.NumericUpDown ed_Age;
    private System.Windows.Forms.Panel pnlpanel1;
    private System.Windows.Forms.RadioButton rb_WinInet;
    private System.Windows.Forms.RadioButton rb_InternetPack;
    private RemObjects.SDK.IpTcpClientChannel IpTcpClientChannel;
    private System.Windows.Forms.CheckBox cb_KeepAlive;
    private System.Windows.Forms.RadioButton rb_HttpChannel;
    private System.Windows.Forms.RadioButton rb_TcpChannel;
    private System.Windows.Forms.ComboBox ed_TcpHost;
    private System.Windows.Forms.Label label10;
    private System.Windows.Forms.Label label11;
    private System.Windows.Forms.NumericUpDown ed_TcpPort;
  	private RemObjects.SDK.BinMessage clientMessage;
  	private RemObjects.SDK.IpTcpClientChannel clientIpTCPChannel;
  	private RemObjects.SDK.WinInetHttpClientChannel clientWinINetHTTPChannel;
  	private RemObjects.SDK.IpHttpClientChannel clientIpHTTPChannel;
    private System.Windows.Forms.Button btn_ShowRodl;
    private RemObjects.SDK.PoweredByButton poweredByButton1;

    #endregion

    private IClientChannel GetChannel()
    {
      if (rb_HttpChannel.Checked)
      {
        if (rb_InternetPack.Checked)
        {
          clientIpHTTPChannel.TargetUrl = ed_HttpChannelUrl.Text;          clientIpHTTPChannel.KeepAlive = cb_KeepAlive.Checked;
          return clientIpHTTPChannel;        }
        else
        {
          clientWinINetHTTPChannel.TargetUrl = ed_HttpChannelUrl.Text;          clientWinINetHTTPChannel.KeepAlive = cb_KeepAlive.Checked;          return clientWinINetHTTPChannel;        }
      }
      else if (rb_TcpChannel.Checked)
      {
        IpTcpClientChannel.Port = (int)ed_TcpPort.Value;
        IpTcpClientChannel.Hostname = ed_TcpHost.Text;
        return IpTcpClientChannel;      }
      return null;
    }

    private IMegaDemoService GetService()
    {
      clientMessage.UseCompression = cb_UseCompression.Checked;
      return CoMegaDemoService.Create(clientMessage,GetChannel());

      //SoapMessage soapMessage = new SoapMessage();
      //return CoNewService.Create(soapMessage,httpChannel);

    }


    private void NewWinForm_Load(object sender, System.EventArgs ea)
    {
      //cb_LogToDebugServer.Enabled = RemObjects.DebugServer.Debug.Debugging;
      IpTcpClientChannel = new IpTcpClientChannel();
    }


    private void btn_Sum_Click(object sender, System.EventArgs ea)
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
      catch (System.Exception e)
      {
        MessageBox.Show(e.GetType().Name+": "+e.Message);
      }
    }

    private void btn_RaiseException_Click(object sender, System.EventArgs ea)
    {
      try
      {
        GetService().RaiseError();
      }
      catch (ETestException e)
      {
        MessageBox.Show(e.GetType().Name+": "+e.Message+
                        "\r\n\r\nCode: "+e.ErrorCode+"\r\nAdditionalInfo: "+e.AdditionalInfo+
                        "\r\n\r\n=== Server Stack Trace:\r\n"+e.ServerStackTrace+
                        "\r\n\r\n=== Client Stack Trace:\r\n"+e.StackTrace);
      }
      catch (System.Exception e)
      {
        MessageBox.Show(e.GetType().Name+": "+e.Message);
      }
    }

    private void btn_EchoBinary_Click(object sender, System.EventArgs ea)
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
      catch (System.Exception e)
      {
        MessageBox.Show(e.GetType().Name+": "+e.Message);
      }
    }        

    private void btn_GetServerTime_Click(object sender, System.EventArgs ea)
    {
      try
      {
        MessageBox.Show("It's now "+GetService().GetServerTime().ToString()+" on the server.");
      }
      catch (System.Exception e)
      {
        MessageBox.Show(e.GetType().Name+": "+e.Message);
      }
    }

    private void btn_EchoIntArray_Click(object sender, System.EventArgs ea)
    {
      try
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
      catch (System.Exception e)
      {
        MessageBox.Show(e.GetType().Name+": "+e.Message);
      }
    }

    private void btn_EchoStringArray_Click(object sender, System.EventArgs ea)
    {
      try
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
      catch (System.Exception e)
      {
        MessageBox.Show(e.GetType().Name+": "+e.Message);
      }
    }

    private void btn_EchoPerson_Click(object sender, System.EventArgs ea)
    {
      try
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
      catch (System.Exception e)
      {
        MessageBox.Show(e.GetType().Name+": "+e.Message);
      }
    }

    private void btn_ShowRodl_Click(object sender, System.EventArgs e)
    {
      RodlLibrary lRodl = ((IRodlAccess)GetChannel()).RetrieveRodl();
      MessageBox.Show(lRodl.Name);
    }
  }
}
