namespace RemObjects.Hydra;

interface

uses
  System.IO,
  RemObjects.Hydra.Unmanaged;

type
  LoadedUnmanagedModule = public class(LoadedModule)
  private
    fUnmanagedModuleController: IHYCrossPlatformModuleController;
    fUnmanagedModule: IHYCrossPlatformModule;
    fDllHandle: IntPtr;
    fName: string;
    fFileName: String;
  protected
  public
    constructor(aFilename: string);
    method Dispose; override;

    method CreateInstance(aPluginDescriptor: PluginDescriptor): IHYCrossPlatformPlugin; override;

    property UnmanagedModule: IHYCrossPlatformModule read fUnmanagedModule; 
    property ModuleController: IHYCrossPlatformModuleController read fUnmanagedModuleController; override;
    property Name: string read fName; override;
    property FileName: string read fFileName; override;
  end;
  
implementation

constructor LoadedUnmanagedModule(aFilename: string); 
begin
  fDllHandle := UnsafeNativeMethods.LoadLibrary(aFilename);
  if fDllHandle = 0 then raise new FileLoadException(String.Format('Could not load unmanaged module dll ({0})',System.Runtime.InteropServices.Marshal.GetLastWin32Error));
  
  try
    if Environment.Version.Major < 2 then begin
      var lEntryPoint: IntPtr := UnsafeNativeMethods.GetProcAddressInt(fDllHandle, 'HYGetCrossPlatformModule');
      if lEntryPoint = IntPtr.Zero then raise new Exception(String.Format('Module is not a Hydra plugin module ({0})', System.Runtime.InteropServices.Marshal.GetLastWin32Error));
      
      fUnmanagedModule := UnsafeNativeMethods.CallUnmanagedEntryPoint(lEntryPoint);
    end else begin
      var lEntryPoint := UnsafeNativeMethods.GetProcAddress(fDllHandle, 'HYGetCrossPlatformModule');
      if not assigned(lEntryPoint) then raise new Exception(String.Format('Module is not a Hydra plugin module ({0})', System.Runtime.InteropServices.Marshal.GetLastWin32Error));
      
      //fUnmanagedModule := lEntryPoint();
      lEntryPoint(fUnmanagedModule);
    end;
    fUnmanagedModuleController:= fUnmanagedModule.GetModuleController()
  except
    Dispose();
    raise;
  end;  

  fName := Path.GetFileName(aFilename);
  fFileName := aFilename;
    
  for i: Int32 := 0 to fUnmanagedModule.PluginCount-1 do 
    fPlugins.Add(new UnmanagedPluginDescriptor(self, fUnmanagedModule.Plugin[i]));
  
end;

method LoadedUnmanagedModule.Dispose;
begin
  inherited;
  if assigned(fDllHandle) then begin
    fUnmanagedModuleController := nil;
    fUnmanagedModule := nil;
    UnsafeNativeMethods.FreeLibrary(fDllHandle);
    fDllHandle := nil;
  end;
end;

method LoadedUnmanagedModule.CreateInstance(aPluginDescriptor: PluginDescriptor): IHYCrossPlatformPlugin; 
begin
  result := fUnmanagedModule.CreateInstance(aPluginDescriptor.Name);
end;

end.