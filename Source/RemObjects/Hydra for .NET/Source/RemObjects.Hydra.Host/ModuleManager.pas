namespace RemObjects.Hydra;

interface

uses
  System.Collections,
  System.ComponentModel,
  System.Drawing,
  System.IO,
  System.Reflection,
  RemObjects.Hydra.Unmanaged;

type
  {$REGION Design-Time Attributes}	
  {$IFDEF DESIGN}
  [ToolboxBitmap(typeof(RemObjects.Hydra.ModuleManager), 'Glyphs.ModuleManager.bmp') ]
  {$ENDIF}
  {$IFDEF ENABLELICENSE}
  [LicenseProvider(typeof(ROLicenseProvider))]
  {$ENDIF}
  {$ENDREGION}
  ModuleManager = public class(Component)
  private
    {$REGION Licensing}
    {$IFDEF ENABLELICENSE}
    fLicense: License;
    {$ENDIF}
    {$ENDREGION}
    fModules: Hashtable := new Hashtable();
    fPlugins: PluginList := new PluginList();
    method UnregisterPlugins(aModule: LoadedModule);
    method RegisterPlugins(aModule: LoadedModule);

    method TriggerModuleLoading(aModuleName: string; aUnmanaged: boolean := false);
    method TriggerModuleLoaded(aModule: LoadedModule);
  protected
  public
    {$REGION Licensing}
    {$IFDEF ENABLELICENSE}
    constructor;
    {$ENDIF}
    {$ENDREGION}
    
    method LoadManagedModule(aFilename: string; aInNewAppDomain: boolean): LoadedManagedModule;
    method LoadManagedModule(aFilename: string): LoadedManagedModule;
    method LoadManagedModule(aAssembly: array of Byte): LoadedManagedModule;
    method LoadManagedModule(aAssembly: &Assembly): LoadedManagedModule;
    method LoadUnmanagedModule(aFilename: string): LoadedUnmanagedModule;
    method LoadModule(aFilename: string; aInNewAppDomain: boolean): LoadedModule;
    method LoadModule(aFilename: string): LoadedModule;
    method TryLoadModule(aFilename: string): LoadedModule;
    method UnloadModule(aModule: LoadedModule);
    
    method CreateInstance(aPluginDescriptor: PluginDescriptor): IHYCrossPlatformPlugin;
    method CreateInstance(aName: string): IHYCrossPlatformPlugin;
    
    {$REGION Design-Time Attributes}
    {$IFDEF DESIGN}
    [Browsable(false)]
    {$ENDIF}
    {$ENDREGION}
    property Plugins: PluginList read fPlugins;
    {$REGION Design-Time Attributes}
    {$IFDEF DESIGN}
    [Browsable(false)]
    {$ENDIF}
    {$ENDREGION}
    property Modules: ICollection read fModules.Values;
    {$REGION Design-Time Attributes}
    {$IFDEF DESIGN}
    [Browsable(false)]
    {$ENDIF}
    {$ENDREGION}
    property Host: IHYCrossPlatformHost;
    
    event ModuleLoading: ModuleLoadingEvent;
    event ModuleLoaded: ModuleLoadedEvent;
  end;
  
implementation

{$REGION Licensing}
{$IFDEF ENABLELICENSE}
constructor ModuleManager; 
begin
  fLicense := LicenseManager.Validate(typeof(ModuleManager), self);
end;
{$ENDIF}
{$ENDREGION}

method ModuleManager.LoadManagedModule(aFilename: string; aInNewAppDomain: boolean): LoadedManagedModule; 
begin
  TriggerModuleLoading(aFilename);
  if aInNewAppDomain then begin
    var lAppDomain := AppDomain.CreateDomain(Path.GetFileName(aFilename)+' (Hydra)', AppDomain.CurrentDomain.Evidence, 
                                             Path.GetDirectoryName(aFilename), '', false);
    result := lAppDomain.CreateInstanceAndUnwrap(typeof(LoadedManagedModule).Assembly.FullName, 
                                                      typeof(LoadedManagedModule).FullName, false,
                                                      BindingFlags(0), nil, [aFilename, lAppDomain], nil, nil, AppDomain.CurrentDomain.Evidence) as LoadedManagedModule;
    fModules.Add(Path.GetFileName(aFilename), result);
    RegisterPlugins(result);
    TriggerModuleLoaded(result);
  end
  else begin
    result := new LoadedManagedModule(aFilename);
    fModules.Add(result.Assembly.FullName, result);
    RegisterPlugins(result);
    TriggerModuleLoaded(result);
  end;
end;

method ModuleManager.LoadManagedModule(aFilename: string): LoadedManagedModule; 
begin
  result := LoadManagedModule(aFilename, false);
end;

method ModuleManager.LoadManagedModule(aAssembly: array of Byte): LoadedManagedModule; 
begin
  TriggerModuleLoading(nil);
  result := new LoadedManagedModule(aAssembly);
  fModules.Add(result.Assembly.FullName, result);
  RegisterPlugins(result);
  TriggerModuleLoaded(result);
end;

method ModuleManager.LoadManagedModule(aAssembly: &Assembly): LoadedManagedModule; 
begin
  TriggerModuleLoading(aAssembly.FullName);
  result := new LoadedManagedModule(aAssembly);
  fModules.Add(result.Assembly.FullName, result);
  RegisterPlugins(result);
  TriggerModuleLoaded(result);
end;

method ModuleManager.LoadUnmanagedModule(aFilename: string): LoadedUnmanagedModule; 
begin
  TriggerModuleLoading(aFilename, true);
  result := new LoadedUnmanagedModule(aFilename);
  fModules.Add(Path.GetFileName(aFilename), result);
  RegisterPlugins(result);
  TriggerModuleLoaded(result);
end;

method ModuleManager.LoadModule(aFilename: string): LoadedModule; 
begin
  result := LoadModule(aFilename, false);
end;

method ModuleManager.LoadModule(aFilename: string; aInNewAppDomain: boolean): LoadedModule; 
begin
  case UnmanagedUtilities.GetExecutableType(aFilename) of
    ExecutableType.Clr32,
    ExecutableType.Clr64: result := LoadManagedModule(aFilename, aInNewAppDomain);
    ExecutableType.Win32,
    ExecutableType.Win64: result := LoadUnmanagedModule(aFilename);
    else raise new Exception('Unsupported module type.');
  end;
  
  if assigned(result) and assigned(Host) then 
    result.ModuleController.Host := Host;
end;

method ModuleManager.TryLoadModule(aFilename: string): LoadedModule; 
begin
  try
    result := LoadModule(aFilename);
  except
  end;
end;

method ModuleManager.RegisterPlugins(aModule: LoadedModule); 
begin
  for each p: PluginDescriptor in aModule.Plugins.ToArray do // ToDo: .ToArray is a workaround, until iterators work acrs appdomains
    fPlugins.Add(p);
end;

method ModuleManager.UnregisterPlugins(aModule: LoadedModule); 
begin
  for each p: PluginDescriptor in aModule.Plugins do 
    fPlugins.Remove(p);
end;


method ModuleManager.CreateInstance(aPluginDescriptor: PluginDescriptor): IHYCrossPlatformPlugin; 
begin
  result := aPluginDescriptor.Module.CreateInstance(aPluginDescriptor);
  if assigned(result) and assigned(Host) then begin
    if (result is IPlugin) then
      (result as IPlugin).Host := Host
    else if (result is IHYCrossPlatformPlugin) then
      (result as IHYCrossPlatformPlugin).Host := Host;
  end;
end;

method ModuleManager.CreateInstance(aName: string): IHYCrossPlatformPlugin; 
begin
  result := CreateInstance(Plugins[aName]);
end;

method ModuleManager.TriggerModuleLoading(aModuleName: string; aUnmanaged: boolean := false);
begin
  if assigned(ModuleLoading) then 
    ModuleLoading(self, new ModuleLoadingEventArgs(aModuleName, aUnmanaged));
end;

method ModuleManager.TriggerModuleLoaded(aModule: LoadedModule);
begin
  if assigned(ModuleLoaded) then 
    ModuleLoaded(self, new ModuleLoadedEventArgs(aModule));
end;

method ModuleManager.UnloadModule(aModule: LoadedModule); 
begin
  UnregisterPlugins(aModule);
  fModules.Remove(Path.GetFileName(aModule.FileName));
  aModule.Dispose();
  with matching m: LoadedManagedModule := LoadedManagedModule(aModule) do 
    if assigned(m.AppDomain) and (m.AppDomain <> AppDomain.CurrentDomain) then
      AppDomain.Unload(m.AppDomain);
end;

end.