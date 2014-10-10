unit uHYModuleManager;

{$INCLUDE Hydra.inc}

interface

uses
  {$IFDEF DELPHI5}uHYD5Helpers,{$ENDIF}
  uHYCLRmscorlib_TLB,
  {$IFDEF MSWINDOWS}
  Windows, Messages, ActnList, Controls, Forms,
  {$ENDIF}
  {$IFDEF LINUX}
  QControls, QImgList, QActnList, QForms,
  {$ENDIF}
  SysUtils, Classes, Contnrs,
  uHYIntf, uHYUserInterface, uHYModuleController, uHYUserProfile, uHYPluginFactories,
  uHYCrossPlatformInterfaces, uHYCLRManagedModuleController;

type
  { Forwards }
  THYModuleManager = class;

  { THYModule }
  THYPluginMessageEvent = procedure(const Sender: IHYPLugin; aMessageID: integer; const aMessageData: System.Pointer) of object;

  THYModule = class
  protected
    fHandle: cardinal;
    fFileName: string;
    fModuleController: THYModuleController;

  public
    constructor Create(aFileName: string); virtual; abstract;

    property FileName: string read fFileName;
    property Handle: cardinal read fHandle;
    property ModuleController: THYModuleController read fModuleController write fModuleController;
  end;

  THYUnmanagedModule = class(THYModule)
  public
    constructor Create(aFileName: string); override;
    destructor Destroy; override;
  end;

  THYManagedModule = class(THYModule)
  private
    procedure RegisterPlugins;
    function GetController: THYManagedModuleController;
    function GetAssembly: _Assembly;
  public
    constructor Create(aFileName: string); override;
    destructor Destroy; override;

    property Controller: THYManagedModuleController read GetController;
    property Assembly: _Assembly read GetAssembly;
  end;

  { Events }
  THYLoadingModuleEvent = procedure(Sender: THYModuleManager; const aFileName: string; var Continue: boolean) of object;
  THYUnloadingModuleEvent = procedure(Sender: THYModuleManager; const aFileName: string) of object;
  THYLoadedModuleEvent = procedure(Sender: THYModuleManager; aModule: THYModule) of object;
  THYLoadModuleErrorEvent = procedure(Sender: THYModuleManager; anError: Exception; var RaiseException: boolean) of object;
  THYBeforeCreateInstanceEvent = procedure(Sender: THYModuleManager; const aPluginName: string) of object;
  THYAfterCreateInstanceEvent = procedure(Sender: THYModuleManager; const aPluginName: string; const anInstance: IInterface) of object;
  THYCustomPrivilegeCheckEvent = procedure(Sender: THYModuleManager; const aPrivilege: string; var HasPrivilege: boolean) of object;
  THYGetHostFormEvent = procedure(Sender: THYModuleManager; var Form: TForm) of object;

  { THYModuleManager }
  THYModuleManager = class(TComponent, IInterface, IHYHost, IHYCrossPlatformHost)
  private
    fOnAfterLoadModule: THYLoadedModuleEvent;
    fOnBeforeLoadModule: THYLoadingModuleEvent;
    fOnLoadModuleError: THYLoadModuleErrorEvent;
    fOnBeforeUnloadModule: THYLoadedModuleEvent;
    fOnAfterUnloadModule: THYUnloadingModuleEvent;
    fModulesToLoad: TStringList;
    fAutoLoading,
    fAutoLoad: boolean;

    fResolveInterfacesToOwner: boolean;
    fOnPluginMessage: THYPluginMessageEvent;
    fInstanceRefs: TList;
    fOnAfterCreateInstance: THYAfterCreateInstanceEvent;
    fOnBeforeCreateInstance: THYBeforeCreateInstanceEvent;
    fUserProfile: THYUserProfile;
    fEnforceSecurity: boolean;
    fOnPrivilegeCheck: THYCustomPrivilegeCheckEvent;

    fHostParameters: TStringList;
    fMenuController: THYBaseMenuController;
    fToolbarController: THYBaseToolbarController;
    fOnGetHostForm: THYGetHostFormEvent;

    function GetModuleCount: integer;
    function GetModules(Index: integer): THYModule;
    function GetModulesToLoad: TStrings;
    procedure SetModulesToLoad(const Value: TStrings);
    procedure SetAutoLoad(const Value: boolean);
    function GetFactories(Index: integer): THYBasePluginFactory;
    function GetFactoryCount: integer;
    procedure SetUserProfile(const Value: THYUserProfile);
    function GetPluginDescriptor(Index: integer): THYPluginDescriptor;
    function GetPluginDescriptorCount: integer;
    procedure SetMenuController(const Value: THYBaseMenuController);
    procedure SetToolbarController(const Value: THYBaseToolbarController);

  protected
    fModules: TObjectList;
    fFactoriesRefs: TList;
    procedure Loaded; override;
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;

    { IInterface }
    function QueryInterface(const IID: TGUID; out Obj): HResult; reintroduce; stdcall;
    function _AddRef: Integer; stdcall;
    function _Release: Integer; stdcall;

    { IHYHost }
    procedure SendMessage(const Sender: IHYPLugin; aMessageID: integer; const aMessageData: System.Pointer);
    function GetHostParameters: TStrings;
    procedure SetHostParameters(Value: TStrings);
    function GetInstanceCount: integer;
    function GetInstances(Index: integer): IHYPLugin;
    function GetToolbarController: IHYToolbarController;
    function GetMenuController: IHYMenuController;

    function GetForm: TForm;

    { Factories }
    function FindFactory(const aPluginName: string): THYBasePluginFactory;
    function FactoryByName(const aPluginName: string): THYBasePluginFactory;

    property Factories[Index: integer]: THYBasePluginFactory read GetFactories;
    property FactoryCount: integer read GetFactoryCount;

  public
    constructor Create(aOwner: TComponent); override;
    destructor Destroy; override;

    { Misc. }
    property AutoLoading: boolean read fAutoLoading;

    function GetModuleFileNames(aList: TStrings; const aSearchPath: string): integer;

    { Security }
    function HasPrivilege(const aPrivilege: string): boolean;
    procedure EnforceActionsSecurity(const anActionList: TActionList); overload;
    procedure EnforceActionsSecurity(const aVisualPlugin: IHYVisualPLugin); overload;

    { Instance creation/release }
    procedure CreateInstance(const aPluginName: string; out anInstance: IInterface); overload;
    function CreateInstance(const aPluginName: string): IInterface; overload;
    procedure CreateVisualPlugin(const aPluginName: string; out anInstance: IHYVisualPlugin; aParentControl: TWinControl = NIL);
    procedure CreateNonVisualPlugin(const aPluginName: string; out anInstance: IHYNonVisualPlugin);
    procedure CreateManagedPlugin(const aPluginName: string; out anInstance: OleVariant);
    procedure ReleaseInstance(var anInstance);

    { Plugin descriptors}
    function FindPluginDescriptor(const aPluginName: string): THYPluginDescriptor;
    function PluginDescriptorByName(const aPluginName: string): THYPluginDescriptor;

    property PluginDescriptors[Index: integer]: THYPluginDescriptor read GetPluginDescriptor;
    property PluginDescriptorCount: integer read GetPluginDescriptorCount;

    { Modules }
    function LoadModules(const aSearchPath: string): integer; overload;
    procedure LoadModules(const aFileNames: array of string); overload;
    procedure LoadModules(const aFileNames: TStrings); overload;
    procedure LoadModules; overload;
    //CG
    Property ModulesRef:TObjectList read FModules;
    Property FactoriesRefs: TList read FFactoriesRefs;

    function TryLoadModule(const aFileName: string): integer;
    function LoadModule(const aFileName: string): integer;
    function LoadUnmanagedModule(const aFileName: string): integer;
    function LoadManagedModule(const aFileName: string): integer;

    procedure UnloadModule(const aFileName: string); overload;
    procedure UnloadModule(Index: integer); overload;
    procedure UnloadModules;

    function FindModule(const aFileName: string): THYModule;
    function ModuleByFileName(const aFileName: string): THYModule;
    function ModuleByName(const aName: string): THYModule;

    property Modules[Index: integer]: THYModule read GetModules;
    property ModuleCount: integer read GetModuleCount;

    { Plugin instances }
    property Instances[Index: integer]: IHYPLugin read GetInstances;
    property InstanceCount: integer read GetInstanceCount;

  published
    property ModulesToLoad: TStrings read GetModulesToLoad write SetModulesToLoad;
    property AutoLoad: boolean read fAutoLoad write SetAutoLoad;

    property EnforceSecurity: boolean read fEnforceSecurity write fEnforceSecurity;

    property UserProfile: THYUserProfile read fUserProfile write SetUserProfile;

    property OnBeforeLoadModule: THYLoadingModuleEvent read fOnBeforeLoadModule write fOnBeforeLoadModule;
    property OnAfterLoadModule: THYLoadedModuleEvent read fOnAfterLoadModule write fOnAfterLoadModule;
    property OnLoadModuleError: THYLoadModuleErrorEvent read fOnLoadModuleError write fOnLoadModuleError;

    property OnBeforeUnloadModule: THYLoadedModuleEvent read fOnBeforeUnloadModule write fOnBeforeUnloadModule;
    property OnAfterUnloadModule: THYUnloadingModuleEvent read fOnAfterUnloadModule write fOnAfterUnloadModule;

    property ResolveInterfacesToOwner: boolean read fResolveInterfacesToOwner write fResolveInterfacesToOwner;

    property OnPluginMessage: THYPluginMessageEvent read fOnPluginMessage write fOnPluginMessage;

    property OnPrivilegeCheck: THYCustomPrivilegeCheckEvent read fOnPrivilegeCheck write fOnPrivilegeCheck;

    property OnBeforeCreateInstance: THYBeforeCreateInstanceEvent read fOnBeforeCreateInstance write fOnBeforeCreateInstance;
    property OnAfterCreateInstance: THYAfterCreateInstanceEvent read fOnAfterCreateInstance write fOnAfterCreateInstance;

    property HostParameters: TStrings read GetHostParameters write SetHostParameters;

    property MenuController: THYBaseMenuController read fMenuController write SetMenuController;
    property ToolbarController: THYBaseToolbarController read fToolbarController write SetToolbarController;

    property OnGetHostForm: THYGetHostFormEvent read fOnGetHostForm write fOnGetHostForm;
  end;

implementation

uses
  {$IFDEF DELPHI6UP}Variants,{$ENDIF}
  ComObj, ActiveX,  uHYRes, uHYConsts, uHYActions, uHYCLRManagedPluginFactories,
  uHYCLRHelpers;

{$IFDEF DELPHI5}
type
  TInterfacedComponent = class(TComponent, IInterface);
{$ENDIF}

{ THYUnmanagedModule }

constructor THYUnmanagedModule.Create(aFileName: string);
var getmodulecontrollerfunc: TGetModuleControllerFunc;
    initproc: TInitializeFinalizeHydraModule;
    lLastError: Integer;
begin
  fHandle := LoadLibrary(PChar(aFileName));

  if (fHandle = 0) then begin
    lLastError := GetLastError;
    raise EHYException.CreateFmt(err_CannotLoadModule, [aFileName, lLastError, SysErrorMessage(lLastError)])
  end;

  @getmodulecontrollerfunc := GetProcAddress(fHandle, PChar(name_HYGetModuleController));
  if (@getmodulecontrollerfunc=NIL)
    then raise EHYException.CreateFmt(err_NotAnHydraModule, [aFileName])
    else fModuleController := getmodulecontrollerfunc;

  fFileName := aFileName;

  @initproc := GetProcAddress(fHandle, PChar(name_HYInitializeModule));
  if (@initproc<>NIL) then initproc;
end;

destructor THYUnmanagedModule.Destroy;
var finproc: TInitializeFinalizeHydraModule;
begin
  if (fHandle>0) then try
    @finproc := GetProcAddress(fHandle, PChar(name_HYFinalizeModule));
    if (@finproc<>NIL) then finproc;
  finally
    FreeLibrary(fHandle);
  end;

  inherited;
end;

{ THYManagedModule }

constructor THYManagedModule.Create(aFileName: string);
begin
  fModuleController := THYManagedModuleController.Create(aFilename);
  RegisterPlugins();

  fFileName := aFileName;
end;

destructor THYManagedModule.Destroy;
begin
  if assigned(ModuleController) then Controller.Shutdown();
  inherited;
end;

function THYManagedModule.GetAssembly: _Assembly;
begin
  result := Controller.Assembly;
end;

function THYManagedModule.GetController: THYManagedModuleController;
begin
  result := ModuleController as THYManagedModuleController;
end;

procedure THYManagedModule.RegisterPlugins;
var
  lTypes:PSafeArray;
  lType:_Type;
  lStart,lEnd,i:integer;
begin
  lTypes := Assembly.GetTypes();
  SafeArrayLock(lTypes);
  try
    SafeArrayGetLBound(lTypes,1,lStart);
    SafeArrayGetUBound(lTypes,1,lEnd);
    for i := lStart to lEnd do begin
      OleCheck(SafeArrayGetElement(lTypes,i,lType));

      if (not lType.IsNotPublic) and lType.IsDefined(Controller.PluginAttribute, true) then
        Controller.RegisterPluginFactory(THYManagedPluginFactory.Create(self, lType));
    end;
  finally
    SafeArrayUnlock(lTypes);
  end;
end;

{ THYModuleManager }

constructor THYModuleManager.Create(aOwner: TComponent);
begin
  inherited;
  
  fHostParameters := TStringList.Create;
  fInstanceRefs := TList.Create;
  fResolveInterfacesToOwner :=  TRUE;
  fFactoriesRefs := TList.Create;
  fModulesToLoad := TStringList.Create;
  fModules := TObjectList.Create;
end;

destructor THYModuleManager.Destroy;
begin
  UnloadModules;

  fHostParameters.Free;
  fModules.Free;
  fModulesToLoad.Free;
  fFactoriesRefs.Free;
  fInstanceRefs.Free;

  inherited;
end;

function THYModuleManager.FindModule(const aFileName: string): THYModule;
var i: integer;
begin
  result := NIL;

  for i := 0 to (ModuleCount-1) do
    if SameText(aFileName, Modules[i].FileName) then begin
      result := Modules[i];
      Exit;
    end;
end;

function THYModuleManager.GetModuleCount: integer;
begin
  result := fModules.Count;
end;

function THYModuleManager.GetModules(Index: integer): THYModule;
begin
  result := THYModule(fModules[Index]);
end;

function THYModuleManager.LoadManagedModule(const aFileName: string): integer;
var
  lNewModule: THYModule;
  lOk: boolean;
  lController: THYModuleController;
  i: integer;
begin
  lNewModule := FindModule(aFileName);
  if assigned(lNewModule) then
    raise EHYException.CreateFmt(err_ModuleAlreadyLoaded, [aFileName]);

  if Assigned(fOnBeforeLoadModule) then begin
    lOk := true;
    fOnBeforeLoadModule(Self, aFileName, lOk);
    if not lOk then begin
      result := -1;
      exit;
    end;
  end;

  lNewModule := THYManagedModule.Create(aFileName);
  result := fModules.Add(lNewModule);

  lController := (lNewModule as THYManagedModule).Controller;
  (lController as IHYHostAware).Host := Self;
  (lController as IHYHostAware).HostParameters := Self.HostParameters;

  // Adds the references to the factories of this module
  for i := 0 to lController.FactoryCount-1 do
    fFactoriesRefs.Add(lController.Factories[i]);

  if Assigned(fOnAfterLoadModule) then
    fOnAfterLoadModule(Self, lNewModule);
end;

function THYModuleManager.LoadUnmanagedModule(const aFileName: string): integer;
var newmodule: THYModule;
    raiseexception: boolean;
    i: integer;
    ok: Boolean;
    controller: IHYHostAware;
begin
  result := -1;
  ok := TRUE;
  try
    newmodule := FindModule(aFileName);
    if (newmodule<>NIL)
      then raise EHYException.CreateFmt(err_ModuleAlreadyLoaded, [aFileName]);

    if Assigned(fOnBeforeLoadModule)
      then fOnBeforeLoadModule(Self, aFileName, ok);

    if not ok then Exit;

    newmodule := THYUnmanagedModule.Create(aFileName);
    result := fModules.Add(newmodule);

    // Sets the host and the parameters for the Module Controller
    controller := (newmodule.ModuleController as IHYHostAware);
    controller.Host := Self;
    controller.HostParameters := Self.HostParameters;

    // Adds the references to the factories of this module
    for i := 0 to newmodule.ModuleController.FactoryCount-1 do begin
      fFactoriesRefs.Add(newmodule.ModuleController.Factories[i]);
    end;

    if Assigned(fOnAfterLoadModule)
      then fOnAfterLoadModule(Self, newmodule);
  except
    on E:Exception do begin
      raiseexception := not fAutoLoading;

      if Assigned(fOnLoadModuleError)
        then fOnLoadModuleError(Self, E, raiseexception);

      if raiseexception then raise;
    end;
  end;
end;

procedure THYModuleManager.UnloadModule(Index: integer);
var filename: string;
    i, idx: integer;
    controller: THYModuleController;
begin
  filename := Modules[Index].FileName;
  controller := Modules[Index].ModuleController;

  if Assigned(fOnBeforeUnloadModule)
    then fOnBeforeUnloadModule(Self, Modules[Index]);

  // Adds the references to the factories of this module
  for i := 0 to controller.FactoryCount-1 do begin
    idx := fFactoriesRefs.IndexOf(controller.Factories[i]);
    if (idx>=0)
      then fFactoriesRefs.Delete(idx);
  end;

  fModules.Delete(Index);

  if Assigned(fOnAfterUnloadModule)
    then fOnAfterUnloadModule(Self, filename);
end;

procedure THYModuleManager.LoadModules(const aFileNames: array of string);
var i: integer;
begin
  for i := 0 to High(aFileNames) do
    LoadModule(aFileNames[i]);
end;

procedure THYModuleManager.LoadModules(const aFileNames: TStrings);
var i: integer;
begin
  for i := 0 to aFileNames.Count-1 do
    LoadModule(aFileNames[i]);
end;

function THYModuleManager.LoadModule(const aFileName: string): integer;
begin
  case GetExecutableType(aFilename) of
    etWin32, etWin64: result := LoadUnmanagedModule(aFilename);
    etCLR, etCLR64: result := LoadManagedModule(aFilename);
    else raise Exception.Create('Unsupported plugin module format: not a valid Win32 or .NET module.')
  end;
end;

function THYModuleManager.TryLoadModule(const aFileName: string): integer;
begin
  try
    result := LoadModule(aFileName);
  except
    on EOleException do begin
      result := -1;
    end;
  end;
end;

procedure THYModuleManager.LoadModules;
begin
  LoadModules(fModulesToLoad);
end;

function THYModuleManager.ModuleByFileName(
  const aFileName: string): THYModule;
begin
  result := FindModule(aFileName);

  if (result=NIL)
    then raise EHYException.CreateFmt(err_UnknownModuleName, [aFileName]);
end;

function THYModuleManager.ModuleByName(const aName: string): THYModule;
var i: integer;
begin
  result := NIL;

  for i := 0 to (ModuleCount-1) do
    if SameText(aName, Modules[i].ModuleController.Descriptor.Name) then begin
      result := Modules[i];
      Exit;
    end;
end;

procedure THYModuleManager.SetModulesToLoad(const Value: TStrings);
begin
  fModulesToLoad.Assign(Value);
end;

function THYModuleManager.GetModulesToLoad: TStrings;
begin
  result := fModulesToLoad
end;

procedure THYModuleManager.UnloadModules;
var i: integer;
begin
  for i := ModuleCount-1 downto 0 do
    UnloadModule(i);
end;

procedure THYModuleManager.SetAutoLoad(const Value: boolean);
begin
  fAutoLoad := Value;
end;

procedure THYModuleManager.Loaded;
begin
  inherited;

  if not (csDesigning in ComponentState) and fAutoLoad then try
    fAutoLoading := TRUE;

    LoadModules;
  finally
    fAutoLoading := FALSE;
  end;
end;

function THYModuleManager.GetFactories(Index: integer): THYBasePluginFactory;
begin
  result := THYBasePluginFactory(fFactoriesRefs[Index]);
end;

function THYModuleManager.GetFactoryCount: integer;
begin
  result := fFactoriesRefs.Count
end;

function THYModuleManager.FactoryByName(const aPluginName: string): THYBasePluginFactory;
begin
  result := FindFactory(aPluginName);
  if (result=NIL)
    then raise EHYException.CreateFmt(err_UnknownPluginName, [aPluginName]);
end;

function THYModuleManager.FindFactory(const aPluginName: string): THYBasePluginFactory;
var i: integer;
begin
  result := NIL;
  for i := 0 to (FactoryCount-1) do
    if SameText(Factories[i].Descriptor.Name, aPluginName) then begin
      result := Factories[i];
      Exit;
    end;
end;

procedure THYModuleManager.ReleaseInstance(var anInstance);
var idx: integer;
begin
  // Helps avoiding multiple _Release(s) on interface pointers. This might happen if
  // variables are left non-NIL before the application ends but the DLL has been already unloaded

  idx := fInstanceRefs.IndexOf(System.pointer(anInstance));
  if (idx>=0)
    then fInstanceRefs.Delete(idx);

  if not (csDestroying in ComponentState)
    then IUnknown(anInstance) := NIL
    else integer(anInstance) := 0;
end;

procedure THYModuleManager.EnforceActionsSecurity(const anActionList: TActionList);
var i: integer;
    action: THYHydraAction;
begin
  if (anActionList=NIL) then Exit;

  with anActionList do
    for i := 0 to ActionCount-1 do begin
      if (Actions[i] is THYHydraAction) then begin
        action := THYHydraAction(Actions[i]);

        if not HasPrivilege(action.RequiredPrivilege) then begin
          if (adoHide in action.DisableOptions)
            then action.Visible := FALSE;

          if (adoDisable in action.DisableOptions)
            then action.Enabled := FALSE;
        end
        else begin
          action.Visible := TRUE;
          action.Enabled := TRUE;
        end;
      end;
    end;
end;

procedure THYModuleManager.EnforceActionsSecurity(const aVisualPlugin: IHYVisualPLugin);
begin
  EnforceActionsSecurity(aVisualPlugin.PluginActions);
end;

procedure THYModuleManager.CreateInstance(const aPluginName: string;
  out anInstance: IInterface);
var factory: THYBasePluginFactory;
    plugin: IHYPLugin;
    visualplugin: IHYVisualPlugin;
begin
  factory := FactoryByName(aPluginName);

  // Checks the user has enough privileges
  if EnforceSecurity and not HasPrivilege(factory.Descriptor.RequiredPrivilege)
    then raise EHYException.Create(err_NotEnoughPrivileges);

  // Creates the instance
  if Assigned(fOnBeforeCreateInstance)
    then fOnBeforeCreateInstance(Self, aPluginName);

  factory.CreateInstance(Self, anInstance);

  if Supports(anInstance, IHYPLugin, plugin)
    then plugin.HostParameters := fHostParameters;

  if Supports(anInstance, IHYVisualPLugin, visualplugin) and EnforceSecurity
    then EnforceActionsSecurity(visualplugin);

  // Adds it to the internal reference list and moves on
  if Assigned(anInstance) then
    fInstanceRefs.Add(System.Pointer(anInstance));

  if Assigned(fOnAfterCreateInstance)
    then fOnAfterCreateInstance(Self, aPluginName, anInstance);
end;

function THYModuleManager._AddRef: Integer;
begin
  result := inherited _AddRef;
end;

function THYModuleManager._Release: Integer;
begin
  result := inherited _Release;
end;

function THYModuleManager.QueryInterface(const IID: TGUID;
  out Obj): HResult;
begin
  result := inherited QueryInterface(IID, Obj);

  if (result<>S_OK) and fResolveInterfacesToOwner and (Owner<>NIL) then
  {$IFDEF DELPHI5}
     result := TInterfacedComponent(Owner).QueryInterface(IID, Obj);
  {$ELSE}
     result := (Owner as IInterface).QueryInterface(IID, Obj);
  {$ENDIF}
end;

procedure THYModuleManager.SendMessage(const Sender: IHYPLugin; aMessageID: integer; const aMessageData: System.Pointer);
begin
  if Assigned(fOnPluginMessage) then fOnPluginMessage(Sender, aMessageID, aMessageData);
end;

function THYModuleManager.GetInstanceCount: integer;
begin
  result := fInstanceRefs.Count;
end;

function THYModuleManager.GetInstances(Index: integer): IHYPLugin;
begin
  result := IHYPLugin(fInstanceRefs.Items[Index]);
end;

procedure THYModuleManager.SetUserProfile(const Value: THYUserProfile);
begin
  fUserProfile := Value;
  
  if Assigned(fUserProfile)
    then fUserProfile.FreeNotification(Self);
end;

procedure THYModuleManager.Notification(AComponent: TComponent;
  Operation: TOperation);
begin
  inherited;

  if (Operation<>opRemove) then Exit;

  if (AComponent=fUserProfile)
    then fUserProfile := NIL

  else if (AComponent=fMenuController)
    then fMenuController := NIL

  else if (AComponent=fToolbarController)
    then fToolbarController := NIL;
end;

function THYModuleManager.HasPrivilege(const aPrivilege: string): boolean;
begin
  if not Assigned(fUserProfile)
    then result := FALSE
    else result := fUserProfile.HasPrivilege(aPrivilege);

  if Assigned(fOnPrivilegeCheck)
    then fOnPrivilegeCheck(Self, aPrivilege, result);
end;

function THYModuleManager.GetPluginDescriptor(
  Index: integer): THYPluginDescriptor;
begin
  result := Factories[Index].Descriptor
end;

function THYModuleManager.GetPluginDescriptorCount: integer;
begin
  result := FactoryCount
end;

function THYModuleManager.PluginDescriptorByName(
  const aPluginName: string): THYPluginDescriptor;
begin
  result := FactoryByName(aPluginName).Descriptor
end;

function THYModuleManager.FindPluginDescriptor(const aPluginName: string): THYPluginDescriptor;
var factory: THYBasePluginFactory;
begin
  result :=  NIL;
  factory := FindFactory(aPluginName);
  if factory<>NIL then result := factory.Descriptor;
end;

function THYModuleManager.LoadModules(const aSearchPath: string): integer;
var modulelist: TStringList;
    cnt, i: integer;
begin
  result := 0;
  modulelist := TStringList.Create;
  try
    if (GetModuleFileNames(modulelist, aSearchPath)>0) then
      for i := 0 to (modulelist.Count-1) do begin
        cnt := ModuleCount;

        LoadModule(modulelist[i]);
        if (ModuleCount>cnt) then Inc(result);
      end;
  finally
    modulelist.Free;
  end;
end;

function THYModuleManager.CreateInstance(const aPluginName: string): IInterface;
begin
  CreateInstance(aPluginName, result);
end;

procedure THYModuleManager.CreateManagedPlugin(const aPluginName: string; out anInstance: OleVariant);
var
  temp: IInterface;
begin
  anInstance := Unassigned;
  CreateInstance(aPluginName, temp);
  anInstance := OleVariant(temp as IDispatch);
end;

procedure THYModuleManager.CreateNonVisualPlugin(const aPluginName: string; out anInstance: IHYNonVisualPlugin);
var temp: IInterface;
begin
  anInstance := NIL;
  CreateInstance(aPluginName, temp);
  anInstance := temp as IHYNonVisualPlugin;
end;

procedure THYModuleManager.CreateVisualPlugin(const aPluginName: string; out anInstance: IHYVisualPlugin;
  aParentControl: TWinControl = NIL);
var temp: IInterface;
begin
  anInstance := NIL;
  CreateInstance(aPluginName, temp);
  anInstance := temp as IHYVisualPlugin;

  if aParentControl<>NIL
    then anInstance.ShowParented(aParentControl);
end;

function THYModuleManager.GetModuleFileNames(aList: TStrings; const aSearchPath: string): integer;
var dirinfo: TSearchRec;
    dir, lCurrentDir: string;
begin
  result := 0;

  lCurrentDir := GetCurrentDir;
  SetCurrentDir(ExtractFileDir(Application.ExeName));
  try
    dir := ExtractFilePath(ExpandFileName(aSearchPath));
    if (dir <> '') then 
      dir := IncludeTrailingPathDelimiter(dir);

    if (FindFirst(aSearchPath, faArchive, dirinfo)=0) then repeat
      aList.Add(dir+dirinfo.Name);
      Inc(result);

    until (FindNext(dirinfo)<>0);
    FindClose(dirinfo);
  finally
    SetCurrentDir(lCurrentDir);
  end;
end;

function THYModuleManager.GetHostParameters: TStrings;
begin
  result := fHostParameters
end;

procedure THYModuleManager.SetHostParameters(Value: TStrings);
begin
  if (Value<>NIL)
    then fHostParameters.Assign(Value);
end;

procedure THYModuleManager.UnloadModule(const aFileName: string);
var i: integer;
begin
  for i := 0 to (ModuleCount-1) do
    if (Modules[i].FileName=aFileName) then begin
      UnloadModule(i);
      Exit;
    end;
end;

function THYModuleManager.GetMenuController: IHYMenuController;
begin
  result := fMenuController;
end;

function THYModuleManager.GetToolbarController: IHYToolbarController;
begin
  result := fToolbarController;
end;

procedure THYModuleManager.SetMenuController(
  const Value: THYBaseMenuController);
begin
  fMenuController := Value;
  if (fMenuController<>NIL)
    then fMenuController.FreeNotification(Self);
end;

procedure THYModuleManager.SetToolbarController(
  const Value: THYBaseToolbarController);
begin
  fToolbarController := Value;
  if (fToolbarController<>NIL)
    then fToolbarController.FreeNotification(Self);
end;

function THYModuleManager.GetForm: TForm;
begin
  if (Owner is TForm)
    then result := TForm(Owner)
    else result := NIL;

  if Assigned(fOnGetHostForm) then fOnGetHostForm(Self, result);
end;

end.
