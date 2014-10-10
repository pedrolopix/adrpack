namespace RemObjects.Hydra.WPF;

interface

uses System.Windows;

type
  IWPFVisualPlugin = public interface(IVisualPlugin)
    method ShowParented(aParent: UIElement);
  end;  
  
implementation

end.