unit ModuleController;

interface

uses
  System.Drawing, System.Collections, System.ComponentModel, System.Windows.Forms,
  RemObjects.Hydra;

type
  TTheController = class(RemObjects.Hydra.ModuleController)
  {$REGION 'Designer Managed Code'}
  strict private
    /// <summary>
    /// Required designer variable.
    /// </summary>
    Components: System.ComponentModel.Container;
		SmallImages: System.Windows.Forms.ImageList;
		LargeImages: System.Windows.Forms.ImageList;
    /// <summary>
    /// Required method for Designer support - do not modify
    /// the contents of this method with the code editor.
    /// </summary>
    procedure InitializeComponent;
  {$ENDREGION}
  strict protected
    procedure Dispose(Disposing: Boolean); override;
  private
    { Private Declarations }
  public
    constructor Create; overload;
    constructor Create(Container: System.ComponentModel.IContainer); overload;
  end;

// The Hydra PluginModule attribute can specify a name and version for
// the plugin to be shows in host applications
[assembly: PluginModule(Name='ManagedPluginModule3.Library', Version='1.0.0.1')]

// The RuntimeRequired attribute prevents the Delphi linker from
// eliminating the controller class from the emitted assembly
[assembly: RuntimeRequired(typeof(TTheController))]

implementation

uses
  System.Globalization;

{$AUTOBOX ON}

{$REGION 'Windows Form Designer generated code'}
/// <summary>
/// Required method for Designer support - do not modify
/// the contents of this method with the code editor.
/// </summary>
procedure TTheController.InitializeComponent;
begin
  Self.Components := System.ComponentModel.Container.Create;
  Self.SmallImages := System.Windows.Forms.ImageList.Create(Self.Components);
  Self.LargeImages := System.Windows.Forms.ImageList.Create(Self.Components);
  //
  // smallImages
  //
  Self.SmallImages.ColorDepth := System.Windows.Forms.ColorDepth.Depth8Bit;
  Self.SmallImages.ImageSize := System.Drawing.Size.Create(16, 16);
  Self.SmallImages.TransparentColor := System.Drawing.Color.Transparent;
  //
  // largeImages
  //
  Self.LargeImages.ColorDepth := System.Windows.Forms.ColorDepth.Depth8Bit;
  Self.LargeImages.ImageSize := System.Drawing.Size.Create(16, 16);
  Self.LargeImages.TransparentColor := System.Drawing.Color.Transparent;
  //
  // ModuleController
  //
  Self.LargeImages := Self.largeImages;
  Self.SmallImages := Self.smallImages;
end;
{$ENDREGION}

{$REGION 'Construction & Destruction'}
constructor TTheController.Create;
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

constructor TTheController.Create(Container: System.ComponentModel.IContainer);
begin
  inherited Create;
  //
  // Required for Windows Form Designer support
  //
  Container.Add(Self);
  InitializeComponent;
  //
  // TODO: Add any constructor code after InitializeComponent call
  //
end;

procedure TTheController.Dispose(Disposing: Boolean);
begin
  if Disposing then
  begin
    if Components <> nil then
      Components.Dispose();
  end;
  inherited Dispose(Disposing);
end;
{$ENDREGION}

end.
