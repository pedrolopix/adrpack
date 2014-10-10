namespace RemObjects.Hydra;

interface

type
  ModuleLoadingEventArgs = public class(EventArgs)
  public
    constructor (aModuleName: string; aUnmanaged: boolean);
    property ModuleName: string; readonly;
    property Unmanaged: boolean; readonly;
  end;

  ModuleLoadedEventArgs = public class(EventArgs)
  public
    constructor (aModule: LoadedModule);
    property &Module: LoadedModule; readonly;
  end;

  ModuleLoadErrorEventArgs = class(ModuleLoadingEventArgs)
  public
    constructor (aModuleName: string; aUnmanaged: boolean; aError: Exception);
    property Error: Exception; readonly;
  end;
  
  ModuleLoadingEvent   = public delegate(aSender: Object; aArgs: ModuleLoadingEventArgs);
  ModuleLoadedEvent    = public delegate(aSender: Object; aArgs: ModuleLoadedEventArgs);
  ModuleLoadErrorEvent =        delegate(aSender: Object; aArgs: ModuleLoadErrorEventArgs);
  
  
    
implementation

constructor ModuleLoadingEventArgs(aModuleName: string; aUnmanaged: boolean); 
begin
  ModuleName := aModuleName;
  Unmanaged := aUnmanaged;
end;

constructor ModuleLoadedEventArgs(aModule: LoadedModule); 
begin
  &Module := aModule;
end;

constructor ModuleLoadErrorEventArgs(aModuleName: string; aUnmanaged: boolean; aError: Exception); 
begin
  inherited constructor(aModuleName, aUnmanaged);
  Error := aError;
end;

end.