namespace ChartServer;

interface

{$REGION Uses declarations }
uses
  System.Windows.Forms, System.Drawing;
{$ENDREGION}
    
{$REGION MainForm }
type
  MainForm = class(System.Windows.Forms.Form)
  
  {$REGION Windows Form Designer generated fields}
  private
    poweredByButton1: RemObjects.SDK.PoweredByButton;
    serverChannel: RemObjects.SDK.Server.IpHttpServerChannel;
    binMessage: RemObjects.SDK.BinMessage;
    memoryMessageQueueManager: RemObjects.SDK.Server.MemoryMessageQueueManager;
    memorySessionManager: RemObjects.SDK.Server.MemorySessionManager;
    eventSinkManager: RemObjects.SDK.Server.EventSinkManager;
    components: System.ComponentModel.IContainer;
    method InitializeComponent;
  {$ENDREGION}
    
  protected
      method Dispose(aDisposing: boolean); override;
        
  public      
    constructor;          
    class method Main;
       
  end;
{$ENDREGION}

implementation

{$REGION Contruction and Disposition}
constructor MainForm;
begin
  //
  // Required for Windows Form Designer support
  //
  InitializeComponent();

  //
  // TODO: Add any constructor code after InitializeComponent call
  //
end;

method MainForm.Dispose(aDisposing: boolean);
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
method MainForm.InitializeComponent;
begin
  self.components := new System.ComponentModel.Container();
  var resources: System.Resources.ResourceManager := new System.Resources.ResourceManager(typeof(MainForm));
  self.poweredByButton1 := new RemObjects.SDK.PoweredByButton();
  self.serverChannel := new RemObjects.SDK.Server.IpHttpServerChannel(self.components);
  self.binMessage := new RemObjects.SDK.BinMessage();
  self.memoryMessageQueueManager := new RemObjects.SDK.Server.MemoryMessageQueueManager();
  self.memorySessionManager := new RemObjects.SDK.Server.MemorySessionManager(self.components);
  self.eventSinkManager := new RemObjects.SDK.Server.EventSinkManager();
  (self.serverChannel as System.ComponentModel.ISupportInitialize).BeginInit();
  self.SuspendLayout();
  // 
  // poweredByButton1
  // 
  self.poweredByButton1.ApplicationType := RemObjects.SDK.ApplicationType.Server;
  self.poweredByButton1.Cursor := System.Windows.Forms.Cursors.Hand;
  self.poweredByButton1.Location := new System.Drawing.Point(62, 18);
  self.poweredByButton1.Name := 'poweredByButton1';
  self.poweredByButton1.Size := new System.Drawing.Size(212, 48);
  self.poweredByButton1.TabIndex := 1;
  self.poweredByButton1.Text := 'poweredByButton1';
  // 
  // serverChannel
  // 
  self.serverChannel.Active := true;
  self.serverChannel.Dispatchers.Add(new RemObjects.SDK.Server.MessageDispatcher('bin', self.binMessage));
  // 
  // serverChannel.HttpServer
  // 
  self.serverChannel.HttpServer.Port := 8099;
  self.serverChannel.HttpServer.ServerName := 'RemObjects SDK for .NET HTTP Server/3.0';
  self.serverChannel.HttpServer.ValidateRequests := false;
  // 
  // eventSinkManager
  // 
  self.eventSinkManager.Message := self.binMessage;
  // 
  // MainForm
  // 
  self.AutoScaleBaseSize := new System.Drawing.Size(5, 13);
  self.ClientSize := new System.Drawing.Size(336, 85);
  self.Controls.Add(self.poweredByButton1);
  self.Icon := (resources.GetObject('$this.Icon') as System.Drawing.Icon);
  self.Name := 'MainForm';
  self.Text := 'RemObjects SDK for .NET - Chat Server';
  (self.serverChannel as System.ComponentModel.ISupportInitialize).EndInit();
  self.ResumeLayout(false);
end;
{$ENDREGION}

{$REGION Application Entry Point}
[STAThread]
class method MainForm.Main;
begin
  try
    with lForm := new MainForm() do
      Application.Run(lForm);
  except
    on E: Exception do begin
      MessageBox.Show(E.Message);
    end;
  end;
end;
{$ENDREGION}

end. 

