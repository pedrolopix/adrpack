unit uHYCLRManagedModuleController;

{$INCLUDE Hydra.inc}

interface

uses
  {$IFDEF DELPHI5}uHYD5Helpers,{$ENDIF}
  Windows, Classes, ActiveX, ComObj,
  uHYIntf, uHYCLRmscoree_TLB, uHYCLRmscorlib_TLB, uHYCrossPlatformInterfaces,
  uHYModuleController;

type
  THYManagedModuleController = class(THYModuleController)
  private
    fCLR: ICorRuntimeHost;
    fAppDomain: AppDomain;
    fModuleController: IHYCrossPlatformModuleController;
    fCoreAssembly, fAttributesAssembly: Assembly;
    fAssembly: _Assembly;

    fPluginAttribute, fNonVisualPluginAttribute,
    fVisualPluginAttribute, fPluginModuleAttribute,
    fModuleControllerAttribute, fNeedsManagedWrapperAttribute: _Type;

    fHydraNetVersion: string;
    fIsShutDown: boolean;
    function LoadAssembly(iName: string): _Assembly; overload;
    function LoadAssembly(aAssembly: PSafeArray): _Assembly;  overload;
    procedure CreateManagedControllerInstance;

    procedure InitializeAppDomain(aName: string; aBasePath: string='');
    procedure InitializeManagdController;

    procedure FillAssemblyDescriptior(aAssembly: _Assembly);
    procedure CheckHydraVersion; 

  protected
    procedure SetHost(const Value: IHYHost); override;
    procedure SetHostParameters(Value: TStrings); override;
    procedure InitializeObject; override;

    { IUnknown }
    function QueryInterface(const IID: TGUID; out Obj): HResult; override; stdcall;

  public
    constructor Create(aFilename: string; aSearchPath: string=''); overload;
    constructor Create(aAssembly: PSafeArray; aSearchPath: string=''); overload;
    destructor Destroy; override;

    procedure LoadAssemblies(const iSearchMask: string);


    procedure Shutdown;

    property AppDomain:_AppDomain read fAppDomain;
    //property CustomAssemblyFolder:string read fCustomAssemblyFolder;
    //property Assembly[iName:string]:_Assembly read GetAssembly; overload;
    property ManagedModuleController: IHYCrossPlatformModuleController read fModuleController;
    property Assembly: _Assembly read fAssembly;
    property IsShutDown:boolean read fIsShutDown;

    property PluginAttribute: _Type read fPluginAttribute;
    property NonVisualPluginAttribute: _Type read fNonVisualPluginAttribute;
    property VisualPluginAttribute: _Type read fVisualPluginAttribute;
    property NeedsManagedWrapperAttribute: _Type read fNeedsManagedWrapperAttribute;
  end;

implementation

uses
  {$IFDEF DELPHI6UP}Variants,{$ENDIF}
  uHYCLRHelpers, SysUtils, uHYCLRManagedPluginFactories, ImgList,
  Controls, Dialogs;

{ THYCLRAppDomain }

constructor THYManagedModuleController.Create(aFilename: string; aSearchPath: string='');
begin
  InitializeAppDomain(ExtractFileName(aFilename), ExtractFilePath(aFilename));

  // we may not call inherited, coz this class doesnt have a DFM resource
  InitializeObject();

  if aSearchPath <> '' then
    fAppDomain.AppendPrivatePath(aSearchPath);
  fAppDomain.AppendPrivatePath(ExtractFilePath(aFilename));

  if LowerCase(ExtractFileExt(aFileName)) = '.dll' then
    aFileName := ChangeFileExt(aFilename, '');
  fAssembly := LoadAssembly(ExtractFileName(aFilename));

  FillAssemblyDescriptior(fAssembly);
  CreateManagedControllerInstance();
end;

procedure THYManagedModuleController.CheckHydraVersion;
var
  lAttributes: PSafeArray;
  lAttribute: OleVariant;
  lStart,lEnd,i:integer;
  lVersion: Integer;
const
  sException = 'Unsupported version fo Hydra for .NET'#13#10#13#10+
               'The loaded version of Hydra for .NET is a pre-release version and not supported by this version of Hydra fopr Delphi';
begin
  lAttributes := fCoreAssembly.GetCustomAttributes_2(true);

  SafeArrayGetLBound(lAttributes,1,lStart);
  SafeArrayGetUBound(lAttributes,1,lEnd);
  for i := lStart to lEnd do begin

    OleCheck(SafeArrayGetElement(lAttributes, i, lAttribute));

    if (VarType(lAttribute) = varDispatch) and (lAttribute.ToString = 'RemObjects.Hydra.Internal.HydraVersionAttribute') then begin
      fHydraNetVersion := lAttribute.Version;
      break;
    end;

  end;

  if fHydraNetVersion <> '' then begin
    for i := Length(fHydraNetVersion) downto 1 do
      if fHydraNetVersion[i] = '.' then begin
        lVersion := StrToInt(Copy(fHydraNetVersion,i+1,Length(fHydraNetVersion)-i));

        // First interface-stable public release (3.0.1.541)
        if lVersion < 541 then raise Exception.Create(sException);

        // ToDo: in later releases, add additional checks here to check for compatibility.
        exit;
      end;
    raise Exception.Create(sException);
  end;

  // if Version is empty, this is a local test build; allow.

end;

constructor THYManagedModuleController.Create(aAssembly: PSafeArray; aSearchPath: string='');
begin
  InitializeAppDomain('[plugin module loaded from memory]');

  // we may not call inherited, coz this class doesnt have a DFM resource
  InitializeObject();

  if aSearchPath <> '' then
    fAppDomain.AppendPrivatePath(aSearchPath);

  fAssembly := LoadAssembly(aAssembly);

  FillAssemblyDescriptior(fAssembly);
  CreateManagedControllerInstance();

end;

procedure THYManagedModuleController.InitializeAppDomain(aName: string; aBasePath: string);
var
  pName:PWideChar;
  lInterface:IUnknown;
  lSetup, lEvidence: IUnknown;
begin
  GetMem(pName,(Length(aName)+1)*2);
  try
    StringToWideChar(aName, pName, Length(aName));
    fCLR := InitializeCLR(HYDRA_CLR_VERSION);
    Set8087CW(HYDRA_8087_CONTROL_WORD);
    OleCheck(fCLR.Start());
    OleCheck(fCLR.CreateDomainSetup(lSetup));
    OleCheck(fCLR.CreateEvidence(lEvidence));
    with (lSetup as IAppDomainSetup) do begin
      if aBasePath <> '' then
        Set_ApplicationBase(aBasePath);
      Set_ApplicationName(aName);
    end;
    OleCheck(fCLR.CreateDomainEx(pName, lSetup, nil, lInterface));
  finally
    FreeMem(pName);
  end;
  fAppDomain := lInterface as _AppDomain;
  if not Assigned(fAppDomain) then raise Exception.Create('Error creating AppDomain');

  fCoreAssembly := fAppDomain.Load_2(CLR_Hydra_Core_Assembly);
  fAttributesAssembly := fCoreAssembly;

  fPluginAttribute := fAttributesAssembly.GetType_2('RemObjects.Hydra.PluginAttribute');
  fNonVisualPluginAttribute := fAttributesAssembly.GetType_2('RemObjects.Hydra.NonVisualPluginAttribute');
  fVisualPluginAttribute := fAttributesAssembly.GetType_2('RemObjects.Hydra.VisualPluginAttribute');
  fPluginModuleAttribute := fAttributesAssembly.GetType_2('RemObjects.Hydra.PluginModuleAttribute');
  fModuleControllerAttribute := fAttributesAssembly.GetType_2('RemObjects.Hydra.ModuleControllerAttribute');
  fNeedsManagedWrapperAttribute := fAttributesAssembly.GetType_2('RemObjects.Hydra.CrossPlatform.NeedsManagedWrapperAttribute');

  {if not (assigned(fPluginAttribute) and
          assigned(fNonVisualPluginAttribute) and
          assigned(fVisualPluginAttribute) and
          assigned(fPluginModuleAttribute) and
          assigned(fModuleControllerAttribute) and
          assigned(fNeedsManagedWrapperAttribute)) then
    raise Exception.Create('Could not locate required types in RemObjects.Hydra.dll'#13#10'Are you using an outdated version of Hydra for .NET?');
   }
  CheckHydraVersion();
end;

destructor THYManagedModuleController.Destroy;
begin
  ShutDown();
  inherited;
end;

procedure THYManagedModuleController.InitializeObject;
begin
  inherited;
end;

procedure THYManagedModuleController.InitializeManagdController;
begin
  if assigned(fModuleController) then begin
    if fModuleController.GetSmallImages() > 0 then begin
      SmallImages := TImageList.Create(self);
      SmallImages.Handle := fModuleController.GetSmallImages();
    end;
    if fModuleController.GetLargeImages() > 0 then begin
      LargeImages := TImageList.Create(self);
      LargeImages.Handle := fModuleController.GetLargeImages();
    end;
  end;
end;

procedure THYManagedModuleController.CreateManagedControllerInstance;
var
  lTypes:PSafeArray;
  lType:_Type;
  lStart,lEnd,i:integer;
  lVariant: OleVariant;
begin
  lTypes := fAssembly.GetTypes();
  SafeArrayLock(lTypes);
  try
    SafeArrayGetLBound(lTypes,1,lStart);
    SafeArrayGetUBound(lTypes,1,lEnd);
    for i := lStart to lEnd do begin
      OleCheck(SafeArrayGetElement(lTypes,i,lType));

      if (not lType.IsNotPublic) and lType.IsDefined(fModuleControllerAttribute, true) then begin
        lVariant := IUnknown(fAssembly.CreateInstance(lType.FullName)) as IHYCrossPlatformModuleController;
        if VarType(lVariant) <> varDispatch then
          raise Exception.CreateFmt('Unable to instantiate module controller class "%s". Most likely the type is not declared as "public", or type or assembly are marked as ComVisible(false).', [lType.FullName]);
        fModuleController := IDispatch(lVariant) as IHYCrossPlatformModuleController;
        fModuleController.Host := Host as IHYCrossPlatformHost;
        InitializeManagdController();
        break;
      end;

    end;
  finally
    SafeArrayUnlock(lTypes);
  end;
end;

procedure THYManagedModuleController.FillAssemblyDescriptior(aAssembly: _Assembly);
var
  lAttributes: PSafeArray;
  lattribute: OleVariant;
  lStart,lEnd,i: integer;
begin
  Descriptor.Name := aAssembly.FullName;

  lAttributes := aAssembly.GetCustomAttributes_2(true);

  SafeArrayGetLBound(lAttributes,1,lStart);
  SafeArrayGetUBound(lAttributes,1,lEnd);
  for i := lStart to lEnd do begin

    OleCheck(SafeArrayGetElement(lAttributes, i, lAttribute));

    if (VarType(lAttribute) = varDispatch) and (lAttribute.ToString = 'RemObjects.Hydra.PluginModuleAttribute') then begin
      Descriptor.Name := lAttribute.Name;
      break;
    end;

  end;
end;

procedure THYManagedModuleController.LoadAssemblies(const iSearchMask:string);
var
  lSearch:TSearchRec;
  lOk:word;
begin
  lOk := FindFirst(iSearchMask,$3f,lSearch);
  try
    while lOk = 0 do begin
      LoadAssembly(ChangeFileExt(lSearch.Name,''));
      lOk := FindNext(lSearch)
    end;
  finally
    FindClose(lSearch);
  end;
end;

function THYManagedModuleController.LoadAssembly(iName: string): _Assembly;
begin
  result := fAppDomain.Load_2(iName);
end;

function THYManagedModuleController.LoadAssembly(aAssembly: PSafeArray): _Assembly;
begin
  result := fAppDomain.Load_3(aAssembly);
end;

procedure THYManagedModuleController.SetHost(const Value: IHYHost);
begin
  inherited;
  if assigned(fModuleController) and Supports(Value, IHYCrossPlatformHost) then
    fModuleController.Host := Value as IHYCrossPlatformHost;
end;

procedure THYManagedModuleController.SetHostParameters(Value: TStrings);
begin
  inherited;

end;

procedure THYManagedModuleController.Shutdown;
begin
  fCLR.UnloadDomain(fAppDomain);
  fIsShutDown := true;
end;

{ IUnknown }

function THYManagedModuleController.QueryInterface(const IID: TGUID; out Obj): HResult;
begin
  {if IsEqualGuid(IID, IDispatch) then begin
    Result := 0;
    Pointer(Obj) := Pointer(fPluginInstance);
  end
  else} if GetInterface(IID, Obj) then begin
    Result := 0
  end
  else begin
    if assigned(ManagedModuleController) then
      result := ManagedModuleController.QueryInterface(IID, Obj)
    else
      result := E_NOINTERFACE;
  end;
end;

end.
