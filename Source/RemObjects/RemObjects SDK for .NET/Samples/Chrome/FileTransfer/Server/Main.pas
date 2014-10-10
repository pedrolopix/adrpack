namespace FileTransferServer;

interface

{$REGION Uses declarations }
uses
  System.Windows.Forms, 
  System.Drawing;
{$ENDREGION}

{$REGION FileServerForm }
type
  FileServerForm = class(System.Windows.Forms.Form)
  {$REGION Windows Form Designer generated fields}
  private
    poweredByButton1: RemObjects.SDK.PoweredByButton;
    serverChannel: RemObjects.SDK.Server.IpHttpServerChannel;
    serverMessage: RemObjects.SDK.BinMessage;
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

{$REGION Construction and Disposition}
constructor FileServerForm;
begin
  //
  // Required for Windows Form Designer support
  //
  InitializeComponent();

  //
  // TODO: Add any constructor code after InitializeComponent call
  //
end;

method FileServerForm.Dispose(aDisposing: boolean);
begin
  if aDisposing then
  begin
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
method FileServerForm.InitializeComponent;
begin
  self.components := new System.ComponentModel.Container();
  var resources: System.Resources.ResourceManager := new System.Resources.ResourceManager(typeof(FileServerForm));
  self.poweredByButton1 := new RemObjects.SDK.PoweredByButton();
  self.serverChannel := new RemObjects.SDK.Server.IpHttpServerChannel(self.components);
  self.serverMessage := new RemObjects.SDK.BinMessage();
  (self.serverChannel as System.ComponentModel.ISupportInitialize).BeginInit();
  self.SuspendLayout();
  // 
  // poweredByButton1
  // 
  self.poweredByButton1.ApplicationType := RemObjects.SDK.ApplicationType.Server;
  self.poweredByButton1.Cursor := System.Windows.Forms.Cursors.Hand;
  self.poweredByButton1.Location := new System.Drawing.Point(40, 14);
  self.poweredByButton1.Name := 'poweredByButton1';
  self.poweredByButton1.Size := new System.Drawing.Size(212, 48);
  self.poweredByButton1.TabIndex := 1;
  // 
  // serverChannel
  // 
  self.serverChannel.Active := true;
  self.serverChannel.Dispatchers.Add(new RemObjects.SDK.Server.MessageDispatcher('bin', self.serverMessage));
  // 
  // serverChannel.HttpServer
  // 
  self.serverChannel.HttpServer.Port := 8099;
  self.serverChannel.HttpServer.ServerName := 'RemObjects SDK for .NET HTTP Server/3.0';
  self.serverChannel.HttpServer.ValidateRequests := false;
  // 
  // FileServerForm
  // 
  self.AutoScaleBaseSize := new System.Drawing.Size(5, 13);
  self.ClientSize := new System.Drawing.Size(292, 77);
  self.Controls.Add(self.poweredByButton1);
  self.Icon := (resources.GetObject('$this.Icon') as System.Drawing.Icon);
  self.Name := 'FileServerForm';
  self.Text := 'RemObjects SDK for .NET Server';
  (self.serverChannel as System.ComponentModel.ISupportInitialize).EndInit();
  self.ResumeLayout(false);
end;
{$ENDREGION}

{$REGION Application Entry Point}
[STAThread]
class method FileServerForm.Main;
begin
  try
    with lForm := new FileServerForm() do
      Application.Run(lForm);
  except
    on E: Exception do begin
      MessageBox.Show(E.Message);
    end;
  end;
end;
{$ENDREGION}

end.
