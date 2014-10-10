namespace RemObjects.Hydra;

interface

uses
  System.Reflection,
  System.Runtime.InteropServices;  
  
type
  [AttributeUsage(AttributeTargets.Class, AllowMultiple := false, &Inherited := true)]
  PluginAttribute = public class(System.Attribute)
  public
    constructor; empty;
    property Name: string;
    property Description: string;
    property UserData: string;
  end;

  PluginTypeAttribute = public abstract class(PluginAttribute)
  end;
  
  VisualPluginAttribute = public class(PluginTypeAttribute)
  public
    constructor; empty;
  end;

  NonVisualPluginAttribute = public class(PluginTypeAttribute)
  public
    constructor; empty;
  end;

  ModuleControllerAttribute = public class(System.Attribute)
  public
    constructor; empty;
  end;

  PluginModuleAttribute = public class(System.Attribute)
  public
    constructor; empty;
    property Name: string;
    property Version: string;
  end;

  [AttributeUsage(AttributeTargets.Interface, AllowMultiple := false, &Inherited := true)]
  RemObjects.Hydra.CrossPlatform.CrossPlatformInterfaceAttribute = public class(System.Attribute)
  public
    constructor; 
    constructor(aIsCrossPlatform: boolean); 
    property IsCrossPlatform: boolean; readonly;
  end;
  
  [AttributeUsage(AttributeTargets.Interface or AttributeTargets.Assembly, AllowMultiple := false, &Inherited := false)]
  RemObjects.Hydra.CrossPlatform.DelphiAttribute = public class(System.Attribute)
  public
    constructor; empty;
    property &Unit: string;
  end;
  
  [AttributeUsage(AttributeTargets.Class, AllowMultiple := false, &Inherited := true)]
  RemObjects.Hydra.CrossPlatform.NeedsManagedWrapperAttribute = public class(System.Attribute)
  public
    constructor; empty;
    constructor(aWrapperType: &Type); 
    property WrapperType: &Type;
  end;
  
  [AttributeUsage(AttributeTargets.Assembly, AllowMultiple := false, &Inherited := true)]
  RemObjects.Hydra.Internal.HydraVersionAttribute = public class(System.Attribute)
  public
    constructor(aVersion: string); 
    property Version: string; readonly;
  end;
      
implementation

constructor CrossPlatformInterfaceAttribute; 
begin
  IsCrossPlatform := true;
end;

constructor CrossPlatformInterfaceAttribute(aIsCrossPlatform: boolean); 
begin
  IsCrossPlatform := aIsCrossPlatform;
end;

constructor NeedsManagedWrapperAttribute(aWrapperType: &Type); 
begin
  WrapperType := aWrapperType;
end;

constructor HydraVersionAttribute(aVersion: string); 
begin
  Version := aVersion;
end;

end.