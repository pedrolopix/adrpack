namespace RemObjects.Hydra.Internal;

interface

type
  WindowWrapper = assembly class(System.Windows.Forms.IWin32Window)
  public
    constructor (aHandle: IntPtr);
    property Handle: IntPtr; readonly;
  end;
  
implementation

constructor WindowWrapper(aHandle: IntPtr); 
begin
  Handle := aHandle;
end;

end.