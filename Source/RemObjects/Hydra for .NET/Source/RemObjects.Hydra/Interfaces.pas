namespace RemObjects.Hydra;

interface

uses
  System.Runtime.InteropServices,
  System.Windows.Forms;

type
  {$REGION Attributes}
  [Guid('244C2436-050E-4a63-A0B0-A025DBECFA16')] // same as IHYCrossPlatformInterface
  {$ENDREGION}
  IBasePlugin = public interface
    // IBasePlugin must remain empty and may not implement any members!
  end;

  {$REGION Attributes}
  [Guid('244C2436-050E-4a63-A0B0-A025DBECFA16')] // same as IHYCrossPlatformInterface
  {$ENDREGION}
  IBaseHost = public interface
    // IBaseHost must remain empty and may not implement any members!
  end;
  
  {$REGION Attributes}
  [Guid('2022296A-EE42-4c2c-ACB0-C434A077414E')]
  {$ENDREGION}
  IPlugin = public interface(IBasePlugin)
    property Host: IHYCrossPlatformHost read write;
    property InstanceID: Int32 read;
  end;
  
  IVisualPlugin = public interface(IPlugin)
    method Hide;
    method Show;
    property Visible: boolean read write;
  end;

  IWinFormsVisualPlugin = public interface(IVisualPlugin)
    method ShowParented(aParent: Control);
  end;  
  
  IWin32VisualPlugin = public interface(IVisualPlugin)
    method ShowParented(aParent: IntPtr);
  end;  
  
  INonVisualPlugin = public interface(IPlugin)
    method Start;
    method Stop;
    method Pause;
    method Resume;
  end;
  
  IPluginActions = public interface(IPlugin)
    property Actions: ActionList read;
    property Toolbars: ToolbarList read;
    property Images: ImageList read;
    event ActionExecute: ActionExecuteEventHandler;
  end;
  
  RemObjects.Hydra.Internal.ISupportsActions = public interface
    property Actions: ActionList read;
    property Toolbars: ToolbarList read;
    property Images: ImageList read;
    method InvokeAction(aAction: Action);
  end;
  
implementation

end.