namespace RemObjects.Hydra;

interface

uses
  System.Collections,
  System.IO,
  System.Reflection;

type
  LoadedModule = public abstract class(MarshalByRefObject, IDisposable)

  protected
    fPlugins: PluginList := new PluginList();
  public
    method Dispose; virtual; empty;
    method CreateInstance(aPluginDescriptor: PluginDescriptor): IHYCrossPlatformPlugin; abstract;

    property ModuleController: IHYCrossPlatformModuleController read; abstract;
    property Plugins: PluginList read fPlugins;
    property Name: string read; abstract;
    property FileName: string read; abstract;
    
  end;

  LoadedManagedModule = public class(LoadedModule)
  private
    fModuleController: ModuleController;
    fAssembly: &Assembly;
    fAppDomain: AppDomain;
    fFileName: string;
    method Initialize();    

  public
    constructor(aFilename: string);
    constructor(aFilename: string; aAppDomain: AppDomain);
    constructor(aAssembly: array of Byte);
    constructor(aAssembly: &Assembly);

    method CreateInstance(aPluginDescriptor: PluginDescriptor): IHYCrossPlatformPlugin; override;

    property ModuleController: IHYCrossPlatformModuleController read fModuleController; override;
    property &Assembly: &Assembly read fAssembly;
    property AppDomain: AppDomain read fAppDomain;
    property Name: string read fAssembly.GetName().Name; override;
    property FileName: string read fFileName; override;
  end;
      
implementation

constructor LoadedManagedModule(aFilename: string); 
begin
  fAssembly := &Assembly.LoadFrom(aFilename);
  fFileName := aFilename;
  Initialize();
end;

constructor LoadedManagedModule(aFilename: string; aAppDomain: AppDomain); 
begin
  constructor(aFilename);
  fAppDomain := aAppDomain;
end;

constructor LoadedManagedModule(aAssembly: array of Byte); 
begin
  fAssembly := &Assembly.Load(aAssembly);
  Initialize();
end;

constructor LoadedManagedModule(aAssembly: &Assembly); 
begin
  fAssembly := aAssembly;
  Initialize();
end;

method LoadedManagedModule.Initialize();    
begin
  for each t: &Type in fAssembly.GetTypes() do begin
    if t.IsPublic and not t.IsAbstract then begin
      if not assigned(fModuleController) and t.IsSubclassOf(typeof(RemObjects.Hydra.ModuleController)) then 
        fModuleController := Activator.CreateInstance(t) as ModuleController;
        
      if t.GetCustomAttributes(typeof(RemObjects.Hydra.PluginAttribute), true).Length > 0 then
        fPlugins.Add(new ManagedPluginDescriptor(self, t)); 
    end;
  end;
end;

method LoadedManagedModule.CreateInstance(aPluginDescriptor: PluginDescriptor): IHYCrossPlatformPlugin; 
begin
  try
    result := Activator.CreateInstance((aPluginDescriptor as ManagedPluginDescriptor).Type) as IHYCrossPlatformPlugin;
  except
    on E: System.Reflection.TargetInvocationException do
      raise E.InnerException;
  end;
end;

end.