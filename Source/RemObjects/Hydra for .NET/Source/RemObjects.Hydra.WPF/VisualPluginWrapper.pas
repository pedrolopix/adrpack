namespace RemObjects.Hydra.WPF.Internal;

interface

type
  VisualPluginWrapper = public class(IHYCrossPlatformVisualPlugin, IHYCrossPlatformWrapper)
  private
    fPlugin: IHYCrossPlatformVisualPlugin; implements IHYCrossPlatformVisualPlugin;
  protected 
    property PluginInstance: IHYCrossPlatformVisualPlugin read fPlugin;
  public
    constructor; empty;
    {$REGION IHYCrossPlatformWrapper}
    method CreateInternalInstance(aPluginType: &Type);
    {$ENDREGION}
  end;
  
implementation

{$REGION IHYCrossPlatformWrapper}
method VisualPluginWrapper.CreateInternalInstance(aPluginType: &Type); 
begin
  fPlugin := Activator.CreateInstance(aPluginType) as IHYCrossPlatformVisualPlugin;
end;
{$ENDREGION}

end.