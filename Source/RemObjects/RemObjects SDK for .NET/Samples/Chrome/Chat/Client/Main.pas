namespace ChartClient;

interface

uses
  System.Windows.Forms, System.Drawing, ChartServer;

type
  ClientMainForm = class(System.Windows.Forms.Form, IChatEvents)
  {$REGION Windows Form Designer generated fields}
  private
    mainChannel: RemObjects.SDK.IpHttpClientChannel;
    eventChannel: RemObjects.SDK.IpHttpClientChannel;
    binMessage: RemObjects.SDK.BinMessage;
    eventReceiver: RemObjects.SDK.EventReceiver;
    components: System.ComponentModel.IContainer;
    lb_Chat: System.Windows.Forms.ListBox;
    btn_Send: System.Windows.Forms.Button;
    ed_Message: System.Windows.Forms.TextBox;
    ed_Name: System.Windows.Forms.TextBox;
    lbl_PollInterval: System.Windows.Forms.Label;
    lbllabel1: System.Windows.Forms.Label;
    btn_Login: System.Windows.Forms.Button;
    btn_Logoff: System.Windows.Forms.Button;
    method eventReceiver_OnPollIntervalChanged(sender: System.Object; e: System.EventArgs);
    method eventReceiver_OnPollException(aSender: System.Object; ea: RemObjects.SDK.ExceptionEventArgs);
    method btn_Send_Click(sender: System.Object; e: System.EventArgs);
    method btn_Logoff_Click(sender: System.Object; e: System.EventArgs);
    method btn_Login_Click(sender: System.Object; e: System.EventArgs);
    method InitializeComponent;
  {$ENDREGION}
  protected
    method Dispose(aDisposing: boolean); override;
  public
    constructor;
    class method Main;
    
    method OnUserEntered(aUser: System.String);
    method OnUserLeft(aUser: System.String);
    method OnMessage(aFrom: System.String; aMessage: System.String);
  end;

implementation

{$REGION ClientMainForm IChatEvents}            
method ClientMainForm.OnUserEntered(aUser: System.String);        
begin        
  lb_Chat.Items.Add(String.Format('* user {0} joined the chat.', aUser));
end;

method ClientMainForm.OnUserLeft(aUser: System.String);
begin
  lb_Chat.Items.Add(String.Format('* user {0} left the chat.', aUser));
end;

method ClientMainForm.OnMessage(aFrom: System.String; aMessage: System.String);
begin
  lb_Chat.Items.Add(String.Format('<{0}> {1}',aFrom, aMessage));
end;      
{$ENDREGION}

{$REGION Contruction and Disposition}
constructor ClientMainForm;
begin
  //
  // Required for Windows Form Designer support
  //
  InitializeComponent();

  //
  // TODO: Add any constructor code after InitializeComponent call
  //
end;

method ClientMainForm.Dispose(aDisposing: boolean);
begin
  if aDisposing then begin
    if assigned(components) then
      components.Dispose();

    //
    // TODO: Add custom disposition code here
    //
  end;
  inherited Dispose(aDisposing);
end;
{$ENDREGION}

{$REGION Windows Form Designer generated code}
method ClientMainForm.InitializeComponent;
begin
  self.components := new System.ComponentModel.Container();
  var resources: System.Resources.ResourceManager := new System.Resources.ResourceManager(typeof(ClientMainForm));
  self.lb_Chat := new System.Windows.Forms.ListBox();
  self.btn_Send := new System.Windows.Forms.Button();
  self.ed_Message := new System.Windows.Forms.TextBox();
  self.ed_Name := new System.Windows.Forms.TextBox();
  self.lbl_PollInterval := new System.Windows.Forms.Label();
  self.lbllabel1 := new System.Windows.Forms.Label();
  self.btn_Login := new System.Windows.Forms.Button();
  self.btn_Logoff := new System.Windows.Forms.Button();
  self.mainChannel := new RemObjects.SDK.IpHttpClientChannel();
  self.eventChannel := new RemObjects.SDK.IpHttpClientChannel();
  self.binMessage := new RemObjects.SDK.BinMessage();
  self.eventReceiver := new RemObjects.SDK.EventReceiver(self.components);
  self.SuspendLayout();
  // 
  // lb_Chat
  // 
  self.lb_Chat.Anchor := ((((System.Windows.Forms.AnchorStyles.Top or System.Windows.Forms.AnchorStyles.Bottom) 
        or System.Windows.Forms.AnchorStyles.Left) 
        or System.Windows.Forms.AnchorStyles.Right) as System.Windows.Forms.AnchorStyles);
  self.lb_Chat.Location := new System.Drawing.Point(11, 40);
  self.lb_Chat.Name := 'lb_Chat';
  self.lb_Chat.Size := new System.Drawing.Size(312, 160);
  self.lb_Chat.TabIndex := 15;
  // 
  // btn_Send
  // 
  self.btn_Send.Anchor := ((System.Windows.Forms.AnchorStyles.Bottom or System.Windows.Forms.AnchorStyles.Right) as System.Windows.Forms.AnchorStyles);
  self.btn_Send.Enabled := false;
  self.btn_Send.Location := new System.Drawing.Point(251, 224);
  self.btn_Send.Name := 'btn_Send';
  self.btn_Send.TabIndex := 14;
  self.btn_Send.Text := 'Send';
  self.btn_Send.Click += new System.EventHandler(@self.btn_Send_Click);
  // 
  // ed_Message
  // 
  self.ed_Message.Anchor := (((System.Windows.Forms.AnchorStyles.Bottom or System.Windows.Forms.AnchorStyles.Left) 
        or System.Windows.Forms.AnchorStyles.Right) as System.Windows.Forms.AnchorStyles);
  self.ed_Message.Location := new System.Drawing.Point(11, 224);
  self.ed_Message.Name := 'ed_Message';
  self.ed_Message.Size := new System.Drawing.Size(232, 20);
  self.ed_Message.TabIndex := 13;
  self.ed_Message.Text := 'Message';
  // 
  // ed_Name
  // 
  self.ed_Name.Anchor := (((System.Windows.Forms.AnchorStyles.Top or System.Windows.Forms.AnchorStyles.Left) 
        or System.Windows.Forms.AnchorStyles.Right) as System.Windows.Forms.AnchorStyles);
  self.ed_Name.Location := new System.Drawing.Point(11, 8);
  self.ed_Name.Name := 'ed_Name';
  self.ed_Name.Size := new System.Drawing.Size(148, 20);
  self.ed_Name.TabIndex := 8;
  self.ed_Name.Text := 'Peter';
  // 
  // lbl_PollInterval
  // 
  self.lbl_PollInterval.Anchor := ((System.Windows.Forms.AnchorStyles.Bottom or System.Windows.Forms.AnchorStyles.Left) as System.Windows.Forms.AnchorStyles);
  self.lbl_PollInterval.Location := new System.Drawing.Point(99, 257);
  self.lbl_PollInterval.Name := 'lbl_PollInterval';
  self.lbl_PollInterval.Size := new System.Drawing.Size(176, 23);
  self.lbl_PollInterval.TabIndex := 12;
  self.lbl_PollInterval.Text := '[]';
  // 
  // lbllabel1
  // 
  self.lbllabel1.Anchor := ((System.Windows.Forms.AnchorStyles.Bottom or System.Windows.Forms.AnchorStyles.Left) as System.Windows.Forms.AnchorStyles);
  self.lbllabel1.Location := new System.Drawing.Point(11, 257);
  self.lbllabel1.Name := 'lbllabel1';
  self.lbllabel1.Size := new System.Drawing.Size(88, 23);
  self.lbllabel1.TabIndex := 11;
  self.lbllabel1.Text := 'Polling Interval:';
  // 
  // btn_Login
  // 
  self.btn_Login.Anchor := ((System.Windows.Forms.AnchorStyles.Top or System.Windows.Forms.AnchorStyles.Right) as System.Windows.Forms.AnchorStyles);
  self.btn_Login.Location := new System.Drawing.Point(171, 8);
  self.btn_Login.Name := 'btn_Login';
  self.btn_Login.TabIndex := 9;
  self.btn_Login.Text := 'Login';
  self.btn_Login.Click += new System.EventHandler(@self.btn_Login_Click);
  // 
  // btn_Logoff
  // 
  self.btn_Logoff.Anchor := ((System.Windows.Forms.AnchorStyles.Top or System.Windows.Forms.AnchorStyles.Right) as System.Windows.Forms.AnchorStyles);
  self.btn_Logoff.Enabled := false;
  self.btn_Logoff.Location := new System.Drawing.Point(251, 8);
  self.btn_Logoff.Name := 'btn_Logoff';
  self.btn_Logoff.TabIndex := 10;
  self.btn_Logoff.Text := 'Logoff';
  self.btn_Logoff.Click += new System.EventHandler(@self.btn_Logoff_Click);
  // 
  // eventReceiver
  // 
  self.eventReceiver.Channel := self.eventChannel;
  self.eventReceiver.Message := self.binMessage;
  self.eventReceiver.SynchronizeControl := self;
  self.eventReceiver.OnPollIntervalChanged += new System.EventHandler(@self.eventReceiver_OnPollIntervalChanged);
  self.eventReceiver.OnPollException += new RemObjects.SDK.ExceptionEventHandler(@self.eventReceiver_OnPollException);
  // 
  // ClientMainForm
  // 
  self.AutoScaleBaseSize := new System.Drawing.Size(5, 13);
  self.ClientSize := new System.Drawing.Size(336, 278);
  self.Controls.Add(self.lb_Chat);
  self.Controls.Add(self.btn_Send);
  self.Controls.Add(self.ed_Message);
  self.Controls.Add(self.ed_Name);
  self.Controls.Add(self.lbl_PollInterval);
  self.Controls.Add(self.lbllabel1);
  self.Controls.Add(self.btn_Login);
  self.Controls.Add(self.btn_Logoff);
  self.Icon := (resources.GetObject('$this.Icon') as System.Drawing.Icon);
  self.Name := 'ClientMainForm';
  self.Text := 'RemObjects SDK for .NET - Chat Client';
  self.ResumeLayout(false);
end;
{$ENDREGION}

{$REGION Application Entry Point}
[STAThread]
class method ClientMainForm.Main;
begin
  try
    with lForm := new ClientMainForm() do
      Application.Run(lForm);
  except
    on E: Exception do begin
      MessageBox.Show(E.Message);
    end;
  end;
end;
{$ENDREGION}

{$REGION ClientMainForm Class event handlers}
method ClientMainForm.btn_Login_Click(sender: System.Object; e: System.EventArgs);
begin    
  ChartServer.CoChatService.&Create(binMessage, mainChannel).Enter(ed_Name.Text, 'xxx');
  eventReceiver.RegisterEventHandler(self);
  
  btn_Logoff.Enabled := true;
  btn_Login.Enabled := false;
  btn_Send.Enabled := true;
    
  eventReceiver_OnPollIntervalChanged(eventReceiver, EventArgs.Empty);  
end;

method ClientMainForm.btn_Logoff_Click(sender: System.Object; e: System.EventArgs);
begin
  CoChatService.&Create(binMessage, mainChannel).Leave();   
  eventReceiver.UnregisterEventHandler(self);
  
  btn_Logoff.Enabled := false;
  btn_Login.Enabled := true;
  btn_Send.Enabled := false; 
end;

method ClientMainForm.btn_Send_Click(sender: System.Object; e: System.EventArgs);
begin
  CoChatService.&Create(binMessage, mainChannel).SendMessage(ed_Message.Text);
end;

method ClientMainForm.eventReceiver_OnPollException(aSender: System.Object; ea: RemObjects.SDK.ExceptionEventArgs);
begin
  lb_Chat.Items.Add( String.Format('# error: ({0}) {1}', ea.Exception.GetType().Name, ea.Exception.Message ) );    
end;

method ClientMainForm.eventReceiver_OnPollIntervalChanged(sender: System.Object; e: System.EventArgs);
begin
  lbl_PollInterval.Text := eventReceiver.CurrentPollInterval.ToString() + 's';
end;
{$ENDREGION}

end.
