namespace TicTacToePluginModule;

interface

uses
  System.Drawing,
  System.Collections,
  System.Windows.Forms,
  System.ComponentModel,
  RemObjects.Hydra;

type
  /// <summary>
  /// Summary description for ModuleController1.
  /// </summary>
  [ModuleController]
  TheModuleController = public class(RemObjects.Hydra.ModuleController)
  {$REGION Module Controller Designer generated fields}
  private
    components: System.ComponentModel.IContainer;
    iml_LargeImages: System.Windows.Forms.ImageList;
    iml_SmallImages: System.Windows.Forms.ImageList;
    method InitializeComponent;
  {$ENDREGION}
  private
  protected
    method Dispose(aDisposing: boolean); override;
  public
    constructor;
  end;

implementation

{$REGION Construction and Disposition}
constructor TheModuleController;
begin
  //
  // Required for Windows Form Designer support
  //
  InitializeComponent();

  //
  // TODO: Add any constructor code after InitializeComponent call
  //
end;

method TheModuleController.Dispose(aDisposing: boolean);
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

{$REGION Module Controller Designer generated code}
method TheModuleController.InitializeComponent;
begin
  self.components := new System.ComponentModel.Container();
  self.iml_SmallImages := new System.Windows.Forms.ImageList(self.components);
  self.iml_LargeImages := new System.Windows.Forms.ImageList(self.components);
  // 
  // iml_SmallImages
  // 
  self.iml_SmallImages.ColorDepth := System.Windows.Forms.ColorDepth.Depth8Bit;
  self.iml_SmallImages.ImageSize := new System.Drawing.Size(16, 16);
  self.iml_SmallImages.TransparentColor := System.Drawing.Color.Transparent;
  // 
  // iml_LargeImages
  // 
  self.iml_LargeImages.ColorDepth := System.Windows.Forms.ColorDepth.Depth8Bit;
  self.iml_LargeImages.ImageSize := new System.Drawing.Size(16, 16);
  self.iml_LargeImages.TransparentColor := System.Drawing.Color.Transparent;
  // 
  // ModuleController
  // 
  self.LargeImages := self.iml_LargeImages;
  self.SmallImages := self.iml_SmallImages;
end;
{$ENDREGION}

end.