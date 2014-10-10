namespace ManagedHost;

interface

uses
  System.IO,
  System.Windows.Forms,
  System.Drawing,
  RemObjects.Hydra,
  RemObjects.Hydra.CrossPlatform;

type
  /// <summary>
  /// Summary description for MainForm.
  /// </summary>
  MainForm = class(System.Windows.Forms.Form)
  {$REGION Windows Form Designer generated fields}
  private
    pnl_Host: RemObjects.Hydra.HostPanel;
    moduleManager1: RemObjects.Hydra.ModuleManager;
    lb_Plugins: System.Windows.Forms.ListBox;
    components: System.ComponentModel.Container := nil;
    method InitializeComponent;
  {$ENDREGION}
  private
    fCurrentPlugin: IHYCrossPlatformPlugin;
    method lb_Plugins_DoubleClick(sender: System.Object; e: System.EventArgs);
    method lb_Plugins_SelectedIndexChanged(sender: System.Object; e: System.EventArgs);
    method MainForm_Load(sender: System.Object; e: System.EventArgs);
  protected
    method Dispose(aDisposing: boolean); override;
  public
    constructor;
  end;

implementation

{$REGION Construction and Disposition}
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
  var resources: System.ComponentModel.ComponentResourceManager := new System.ComponentModel.ComponentResourceManager(typeof(MainForm));
  self.lb_Plugins := new System.Windows.Forms.ListBox();
  self.pnl_Host := new RemObjects.Hydra.HostPanel();
  self.moduleManager1 := new RemObjects.Hydra.ModuleManager();
  self.SuspendLayout();
  // 
  // lb_Plugins
  // 
  self.lb_Plugins.Anchor := (((System.Windows.Forms.AnchorStyles.Bottom or System.Windows.Forms.AnchorStyles.Left) 
        or System.Windows.Forms.AnchorStyles.Right) as System.Windows.Forms.AnchorStyles);
  self.lb_Plugins.FormattingEnabled := true;
  self.lb_Plugins.Location := new System.Drawing.Point(12, 278);
  self.lb_Plugins.Name := 'lb_Plugins';
  self.lb_Plugins.Size := new System.Drawing.Size(528, 95);
  self.lb_Plugins.TabIndex := 0;
  self.lb_Plugins.DoubleClick += new System.EventHandler(@self.lb_Plugins_DoubleClick);
  // 
  // pnl_Host
  // 
  self.pnl_Host.Anchor := ((((System.Windows.Forms.AnchorStyles.Top or System.Windows.Forms.AnchorStyles.Bottom) 
        or System.Windows.Forms.AnchorStyles.Left) 
        or System.Windows.Forms.AnchorStyles.Right) as System.Windows.Forms.AnchorStyles);
  self.pnl_Host.Location := new System.Drawing.Point(12, 12);
  self.pnl_Host.Name := 'pnl_Host';
  self.pnl_Host.Size := new System.Drawing.Size(528, 256);
  self.pnl_Host.TabIndex := 1;
  // 
  // MainForm
  // 
  self.ClientSize := new System.Drawing.Size(552, 385);
  self.Controls.Add(self.pnl_Host);
  self.Controls.Add(self.lb_Plugins);
  self.Icon := (resources.GetObject('$this.Icon') as System.Drawing.Icon);
  self.Name := 'MainForm';
  self.Text := 'I am a managed Hydra Host Application (written in Oxygene)';
  self.Load += new System.EventHandler(@self.MainForm_Load);
  self.ResumeLayout(false);
end;
{$ENDREGION}

method MainForm.MainForm_Load(sender: System.Object; e: System.EventArgs);
begin
  { load all modules in the application's folder }
  var lFiles := Directory.GetFiles(Path.GetDirectoryName(typeof(self).Assembly.Location),'*PluginModule.dll');
  for each f: string in lFiles do try
    moduleManager1.LoadModule(f);
  except
    on Ex: System.Reflection.ReflectionTypeLoadException do begin
        lb_Plugins.Items.Add(Path.GetFileName(f)+' failed to load ('+Ex.LoaderExceptions[0].Message+')');
      end;
    on Ex: Exception do begin
        lb_Plugins.Items.Add(Path.GetFileName(f)+' failed to load ('+Ex.Message+')');
      end;
  end;
  
  { list all plugins }
  for each p: PluginDescriptor in moduleManager1.Plugins do
    lb_Plugins.Items.Add(p);
end;

method MainForm.lb_Plugins_SelectedIndexChanged(sender: System.Object; e: System.EventArgs);
begin
  
end;

method MainForm.lb_Plugins_DoubleClick(sender: System.Object; e: System.EventArgs);
begin
  try
    if lb_Plugins.SelectedIndex = -1 then exit;
    if lb_Plugins.SelectedItem is not PluginDescriptor then exit;
    
    { release previsuly loaded plugin }
    fCurrentPlugin := nil;
    pnl_Host.UnhostPlugin();
    
    fCurrentPlugin := moduleManager1.CreateInstance(lb_Plugins.SelectedItem as PluginDescriptor);
    pnl_Host.HostPlugin(fCurrentPlugin as IBasePlugin);
    
    if fCurrentPlugin is IHYCrossPlatformNonVisualPlugin then
      (fCurrentPlugin as IHYCrossPlatformNonVisualPlugin).Start();
  except
    on Ex: Exception do
      MessageBox.Show(Ex.Message);
  end;
end;

end.