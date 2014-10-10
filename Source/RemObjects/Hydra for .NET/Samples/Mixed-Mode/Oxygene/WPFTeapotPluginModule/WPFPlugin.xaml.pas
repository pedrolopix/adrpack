namespace WPFTeapotPluginModule;

interface

uses
  System.Windows,
  System.Windows.Controls,
  System.Windows.Data,
  System.Windows.Documents,
  System.Windows.Media,
  System.Windows.Navigation,
  System.Windows.Shapes,
  RemObjects.Hydra,
  RemObjects.Hydra.WPF;

type
  [VisualPlugin, Plugin]
  TEAPOT = public partial class(RemObjects.Hydra.WPF.VisualPlugin)
  private
  public
    constructor;
  end;
  
implementation

constructor TEAPOT;
begin
  InitializeComponent();
end;
  
end.