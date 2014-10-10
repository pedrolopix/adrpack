unit WinForm;

interface

uses
  System.Drawing,
  System.Collections,
  System.ComponentModel,
  System.Windows.Forms,
  System.Data,
  System.IO,
  System.Reflection,
  RemObjects.Hydra,
  RemObjects.Hydra.CrossPlatform, System.Resources;


type
  TWinForm = class(System.Windows.Forms.Form)
  {$REGION 'Designer Managed Code'}
  strict private
    /// <summary>
    /// Required designer variable.
    /// </summary>
    Components: System.ComponentModel.Container;
    ModuleManager1: RemObjects.Hydra.ModuleManager;
    pnl_Host: RemObjects.Hydra.HostPanel;
    lb_Plugins: System.Windows.Forms.ListBox;
    /// <summary>
    /// Required method for Designer support - do not modify
    /// the contents of this method with the code editor.
    /// </summary>
    procedure InitializeComponent;
    procedure TWinForm_Load(sender: System.Object; e: System.EventArgs);
    procedure lb_Plugins_DoubleClick(sender: System.Object; e: System.EventArgs);
  {$ENDREGION}
  strict protected
    /// <summary>
    /// Clean up any resources being used.
    /// </summary>
    procedure Dispose(Disposing: Boolean); override;
  private
    { Private Declarations }
    fCurrentPlugin: IHYCrossPlatformPlugin;
  public
    constructor Create;
  end;

  [assembly: RuntimeRequiredAttribute(TypeOf(TWinForm))]

implementation

{$AUTOBOX ON}

{$REGION 'Windows Form Designer generated code'}
/// <summary>
/// Required method for Designer support -- do not modify
/// the contents of this method with the code editor.
/// </summary>
procedure TWinForm.InitializeComponent;
var
  resources: System.Resources.ResourceManager;
begin
  resources := System.Resources.ResourceManager.Create(TypeOf(TWinForm));
  Self.ModuleManager1 := RemObjects.Hydra.ModuleManager.Create;
  Self.pnl_Host := RemObjects.Hydra.HostPanel.Create;
  Self.lb_Plugins := System.Windows.Forms.ListBox.Create;
  Self.SuspendLayout;
  // 
  // pnl_Host
  // 
  Self.pnl_Host.Anchor := (System.Windows.Forms.AnchorStyles((((System.Windows.Forms.AnchorStyles.Top 
    or System.Windows.Forms.AnchorStyles.Bottom) or System.Windows.Forms.AnchorStyles.Left) 
    or System.Windows.Forms.AnchorStyles.Right)));
  Self.pnl_Host.Location := System.Drawing.Point.Create(12, 12);
  Self.pnl_Host.Name := 'pnl_Host';
  Self.pnl_Host.Size := System.Drawing.Size.Create(528, 256);
  Self.pnl_Host.TabIndex := 0;
  Self.pnl_Host.Text := 'HostPanel1';
  // 
  // lb_Plugins
  // 
  Self.lb_Plugins.Anchor := (System.Windows.Forms.AnchorStyles(((System.Windows.Forms.AnchorStyles.Bottom 
    or System.Windows.Forms.AnchorStyles.Left) or System.Windows.Forms.AnchorStyles.Right)));
  Self.lb_Plugins.HorizontalScrollbar := True;
  Self.lb_Plugins.Location := System.Drawing.Point.Create(12, 278);
  Self.lb_Plugins.Name := 'lb_Plugins';
  Self.lb_Plugins.Size := System.Drawing.Size.Create(528, 95);
  Self.lb_Plugins.TabIndex := 1;
  Include(Self.lb_Plugins.DoubleClick, Self.lb_Plugins_DoubleClick);
  // 
  // TWinForm
  // 
  Self.AutoScaleBaseSize := System.Drawing.Size.Create(5, 13);
  Self.ClientSize := System.Drawing.Size.Create(552, 385);
  Self.Controls.Add(Self.lb_Plugins);
  Self.Controls.Add(Self.pnl_Host);
  Self.Icon := (System.Drawing.Icon(resources.GetObject('$this.Icon')));
  Self.Name := 'TWinForm';
  Self.Text := 'I am a managed Hydra Host Application (written in Delphi for' +
  ' .NET)';
  Include(Self.Load, Self.TWinForm_Load);
  Self.ResumeLayout(False);
end;
{$ENDREGION}

procedure TWinForm.Dispose(Disposing: Boolean);
begin
  if Disposing then
  begin
    if Components <> nil then
      Components.Dispose();
  end;
  inherited Dispose(Disposing);
end;

constructor TWinForm.Create;
begin
  inherited Create;
  //
  // Required for Windows Form Designer support
  //
  InitializeComponent;
  //
  // TODO: Add any constructor code after InitializeComponent call
  //
end;

procedure TWinForm.lb_Plugins_DoubleClick(sender: System.Object; e: System.EventArgs);
begin
  try
    if lb_Plugins.SelectedIndex = -1 then exit;
    if lb_Plugins.SelectedItem is PluginDescriptor then begin

    { release previsuly loaded plugin }
    fCurrentPlugin := nil;
    pnl_Host.UnhostPlugin();

    fCurrentPlugin := moduleManager1.CreateInstance(lb_Plugins.SelectedItem as PluginDescriptor);
    pnl_Host.HostPlugin(fCurrentPlugin as IBasePlugin);

    if fCurrentPlugin is IHYCrossPlatformNonVisualPlugin then
      (fCurrentPlugin as IHYCrossPlatformNonVisualPlugin).Start();
    end;
  except
    on Ex: Exception do
      MessageBox.Show(Ex.Message);
  end;

end;

procedure TWinForm.TWinForm_Load(sender: System.Object; e: System.EventArgs);
var
  lFiles: array of String;
  lPlugins: array of PluginDescriptor;
  i: Integer;
begin
  { load all modules in the application's folder }
  lFiles := Directory.GetFiles(Path.GetDirectoryName(typeof(self).Assembly.Location),'*PluginModule.dll');
  for i := Low(lFiles) to High(lFiles) do
  try
    moduleManager1.LoadModule(lFiles[i]);
  except
    on Ex: ReflectionTypeLoadException do begin
        lb_Plugins.Items.Add(Path.GetFileName(lFiles[i])+' failed to load ('+Ex.LoaderExceptions[0].Message+')');
      end;
    on Ex: Exception do begin
        lb_Plugins.Items.Add(Path.GetFileName(lFiles[i])+' failed to load ('+Ex.Message+')');
      end;
  end;

  { list all plugins }
  lPlugins := moduleManager1.Plugins.ToArray();
  for i := Low(lPlugins) to High(lPlugins) do
    lb_Plugins.Items.Add(lPlugins[i]);

end;

end.
