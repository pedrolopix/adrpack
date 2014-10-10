unit $(ControllerUnitName);

interface

uses
  System.Drawing, System.Collections, System.ComponentModel,
  System.Windows.Forms, System.Data,
  RemObjects.Hydra;

type
  [ModuleController]
  $(ControllerClassName) = class(RemObjects.Hydra.ModuleController)
  {$REGION 'Designer Managed Code'}
  strict private
    /// <summary>
    /// Required designer variable.
    /// </summary>
    components: System.ComponentModel.IContainer;
    SmallImages: System.Windows.Forms.ImageList;
    LargeImages: System.Windows.Forms.ImageList;
    /// <summary>
    /// Required method for Designer support - do not modify
    /// the contents of this method with the code editor.
    /// </summary>
    procedure InitializeComponent;
  {$ENDREGION}
  strict protected
    /// <summary>
    /// Clean up any resources being used.
    /// </summary>
    procedure Dispose(Disposing: Boolean); override;
  private
    { Private Declarations }
  public
    constructor Create;
  end;

// The Hydra PluginModule attribute specifies a name and version for
// the plugin module that can for example be shown in the host application
[assembly: RemObjects.Hydra.PluginModule(Name='$(FriendlyName)', Version='$(MajorVersion).$(MinorVersion).0.1')]

// The RuntimeRequired attribute prevents the Delphi linker from
// eliminating the controller class from the emitted assembly
[assembly: RuntimeRequired(typeof($(ControllerClassName)))]

implementation

uses
  System.Globalization;

{$AUTOBOX ON}

{$REGION 'Windows Form Designer generated code'}
/// <summary>
/// Required method for Designer support - do not modify
/// the contents of this method with the code editor.
/// </summary>
procedure $(ControllerClassName).InitializeComponent;
begin
  Self.components := System.ComponentModel.Container.Create;
  Self.SmallImages := System.Windows.Forms.ImageList.Create(Self.components);
  Self.LargeImages := System.Windows.Forms.ImageList.Create(Self.components);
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
constructor $(ControllerClassName).Create;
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

procedure $(ControllerClassName).Dispose(Disposing: Boolean);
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
