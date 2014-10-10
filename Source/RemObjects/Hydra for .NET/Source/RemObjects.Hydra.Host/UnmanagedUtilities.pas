namespace RemObjects.Hydra.Unmanaged;

interface

uses
  System.IO,
  System.Reflection,
  System.Reflection.Emit,
  System.Runtime.InteropServices;

type
  ExecutableType = (Error, Win32, Win64, Clr32, Clr64);
  
  UnmanagedUtilities = assembly static class
    method GetExecutableType(Input: Stream): ExecutableType;
    method GetExecutableType(fn: string): ExecutableType;
  end;
 
  UnsafeNativeMethods = assembly static class
  private
    fMethodInfo: MethodInfo;
  public
    [DllImport('kernel32.dll', SetLastError := true)]
    method LoadLibrary(aFilename: string): IntPtr; external;
    [DllImport('kernel32.dll', SetLastError := true)]
    method FreeLibrary(aHandle: IntPtr): IntPtr; external;
    [DllImport('kernel32.dll', SetLastError := true)]
    method GetProcAddress(aHandle: IntPtr; aMethodName: string): UnmanagedEntryPoint; external;
    [DllImport('kernel32.dll', EntryPoint := 'GetProcAddress', SetLastError := true)]
    method GetProcAddressInt(aHandle: IntPtr; aMethodName: string): IntPtr; external;
    
    method CallUnmanagedEntryPoint(aMethod: IntPtr): RemObjects.Hydra.CrossPlatform.IHYCrossPlatformModule;
  end;
  
  //UnmanagedEntryPoint = public delegate: IHYCrossPlatformModule;
  UnmanagedEntryPoint = assembly delegate(out x: IHYCrossPlatformModule);

implementation

method UnmanagedUtilities.GetExecutableType(fn: string): ExecutableType;
begin
  using fs: FileStream := new FileStream(fn, FileMode.Open, FileAccess.Read) do
    result := GetExecutableType(fs)
end;

method UnmanagedUtilities.GetExecutableType(Input: Stream): ExecutableType;
var
  i: Integer;
  w: word;
  b: array of byte := new byte[4];
  x64: Boolean;
begin
  result := ExecutableType.Error;
  Input.Position := 0;
  
  if (Input.ReadByte <> ord('M')) or (Input.ReadByte <> Ord('Z')) then exit;
  if Input.Seek($3C, SeekOrigin.Begin) <> $3c then exit;
  if Input.Read(b, 0, 4) <> 4 then exit;
  i := BitConverter.ToInt32(b, 0);
  if Input.Seek(i, SeekOrigin.Begin) <> i then exit;
  if (Input.ReadByte <> ord('P')) or (Input.ReadByte <> Ord('E')) then exit;
  Input.Seek(22, SeekOrigin.Current);
  Input.Read(b, 0, 2);
  w := BitConverter.ToInt16(b, 0);
  if w = $10b then x64 := false else
  if w = $20b then x64 := true else exit;
  if x64 then
    Input.Seek(106, SeekOrigin.Current)
  else
    Input.Seek(90, SeekOrigin.Current);
  if Input.Read(b, 0, 4) <> 4 then exit;
  i := BitConverter.ToInt32(b, 0); // numdicts
  if x64 then
    result := ExecutableType.Win64
  else
    result := ExecutableType.Win32;
  if i <> 16 then exit;

  Input.Seek(14 * 8, SeekOrigin.Current); // dictionary tables
  if Input.Read(b, 0, 4) <> 4 then exit; // cil table
  i := BitConverter.ToInt32(b, 0);
  if i = 0 then exit;
  if x64 then
    result := ExecutableType.Clr64
  else
    result := ExecutableType.Clr32;
end;

method UnsafeNativeMethods.CallUnmanagedEntryPoint(aMethod: IntPtr): RemObjects.Hydra.CrossPlatform.IHYCrossPlatformModule; 
var
  fAssemblyBuilder: AssemblyBuilder;
  fModuleBuilder: ModuleBuilder;
  fTypeBuilder: TypeBuilder; 
  fMethodBuilder: MethodBuilder;
begin
  if fMethodInfo = nil then begin
    var an: AssemblyName := new AssemblyName();
    an.Name := 'InternalAssembly';
    fAssemblyBuilder := AppDomain.CurrentDomain.DefineDynamicAssembly(an, AssemblyBuilderAccess.Run);
    fModuleBuilder := fAssemblyBuilder.DefineDynamicModule('module');
    fTypeBuilder := fModuleBuilder.DefineType('MainType', TypeAttributes.&Public or TypeAttributes.&Class);
    fMethodBuilder := fTypeBuilder.DefineMethod('CallUnmanagedEntryPoint', 
      MethodAttributes.HideBySig or MethodAttributes.Static or MethodAttributes.Public, typeof(IHYCrossPlatformModule), [typeof(IntPtr)]);
    var lILGenerator: ILGenerator := fMethodBuilder.GetILGenerator;
    var lLocal: LocalBuilder := lILGenerator.DeclareLocal(typeof(RemObjects.Hydra.CrossPlatform.IHYCrossPlatformModule));
    lILGenerator.Emit(OpCodes.Ldloca, lLocal);
    lILGenerator.Emit(OpCodes.Ldarg_0);
    lILGenerator.EmitCalli(OpCodes.Calli, CallingConvention.StdCall, 
      typeof(SYstem.Void), [typeof(IHYCrossPlatformModule).&Assembly.GetType('RemObjects.Hydra.CrossPlatform.IHYCrossPlatformModule&', true, true)
      ]);
    lILGenerator.Emit(OpCodes.Ldloc, lLocal);
    lILGenerator.Emit(OpCodes.Ret);
    var lType := fTypeBuilder.CreateType;
    fMethodInfo := lType.GetMethod('CallUnmanagedEntryPoint');
  end;
  Result := RemObjects.Hydra.CrossPlatform.IHYCrossPlatformModule(fMethodInfo.Invoke(nil, [aMethod]));
end;

end.