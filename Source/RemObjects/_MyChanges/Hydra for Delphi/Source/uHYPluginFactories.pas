unit uHYPluginFactories;

{$INCLUDE Hydra.inc}

interface

uses
  {$IFDEF DELPHI5}uHYD5Helpers,{$ENDIF}
  Classes, ComObj, ActiveX, uHYIntf, uHYCrossPlatformInterfaces, uHYInterfaceHelpers;

type
  { Misc. }
  THYPluginCreatorFunc = procedure(out anInstance: IInterface);

  { THYPluginDescriptor }
  THYPluginDescriptor = class(THYBaseDescriptor)
  protected
    fPluginType: THYPluginType;
    fLargeImageIndex: integer;
    fSmallImageIndex: integer;

  public
    constructor Create(const aName: string;
                       aMajorVersion, aMinorVersion: integer;
                       const aRequiredPrivilege, aDescription, aUserData: string);

    function CheckPluginInterface(const anIID: TGUID): boolean; virtual; abstract;
    function CheckPluginType(const aType: string): WordBool; virtual; abstract;

    property PluginType: THYPluginType read fPluginType;
    property SmallImageIndex: integer read fSmallImageIndex write fSmallImageIndex;
    property LargeImageIndex: integer read fLargeImageIndex write fLargeImageIndex;
  end;

  THYCrossPlaformPluginDescriptor = class(THYFakeIDispatch, ISupportErrorInfo,
    IHYCrossPlatformPluginDescriptor)
  private
    fPluginDescriptor: THYPluginDescriptor;
    { IHYCrossPlatformPluginDescriptor }
    function get_Name: WideString; safecall;
    function get_UserData: WideString; safecall;    
    function CheckPluginInterface(const aInterface: TGuid): WordBool; safecall;
    function CheckPluginType(const aType: WideString): WordBool; safecall;
  protected
    { ISupportErrorInfo }
    function InterfaceSupportsErrorInfo(const iid: TIID): HResult; stdcall;
  public
    constructor Create(aPluginDescriptor: THYPluginDescriptor);
    function SafeCallException(ExceptObject: TObject; ExceptAddr: Pointer): HResult; override;    
  end;

  { THYPluginDescriptor }
  THYUnmanagedPluginDescriptor = class(THYPluginDescriptor)
  private
    fPluginClass: TClass;

  public
    constructor Create(aPluginClass: TClass;
                       const aName: string;
                       aMajorVersion, aMinorVersion: integer;
                       const aRequiredPrivilege, aDescription, aUserData: string);

    function CheckPluginInterface(const anIID: TGUID): boolean; override;
    function CheckPluginType(const aType: string): WordBool; override;

    property PluginClass: TClass read fPluginClass;
  end;

  THYBasePluginFactory = class(TObject)
  protected
    fDescriptor: THYPluginDescriptor;
  public
    constructor Create;
    destructor Destroy; override;
    procedure CreateInstance(const aHost: IHYHost; out anInstance: IInterface); virtual; abstract;

    property Descriptor: THYPluginDescriptor read fDescriptor;
  end;

  { THYPluginFactory }
  THYPluginFactory = class(THYBasePluginFactory)
  private
    fCreatorFunc: THYPluginCreatorFunc;

  {protected
    function QueryInterface(const IID: TGUID; out Obj): HResult; stdcall;
    function _AddRef: Integer; stdcall;
    function _Release: Integer; stdcall;}
  public
    constructor Create(aModuleInstance: Cardinal;
                       const aPluginName: string;
                       aCreatorFunc: THYPluginCreatorFunc;
                       aPluginClass: TClass;
                       aMajorVersion: integer = 1;
                       aMinorVersion: integer = 0;
                       const aRequiredPrivilege: string = '';
                       const aDescription: string = '';
                       const aUserData: string = ''); overload;
    constructor Create(aModuleInstance: Cardinal; const aPluginName: string; aCreatorFunc: THYPluginCreatorFunc; aDescriptior: THYPluginDescriptor); overload;
    destructor Destroy; override;

    procedure CreateInstance(const aHost: IHYHost; out anInstance: IInterface); override;

  end;


implementation

uses
  {$IFDEF MSWINDOWS}Windows, {$ENDIF}
  SysUtils, uHYRes, uHYConsts, uHYModuleController;

{ THYPluginFactory }

constructor THYPluginFactory.Create(aModuleInstance: Cardinal; const aPluginName: string;
  aCreatorFunc: THYPluginCreatorFunc; aPluginClass: TClass; aMajorVersion,
  aMinorVersion: integer; const aRequiredPrivilege, aDescription, aUserData: string);
begin
  Create(aModuleInstance, aPluginName, aCreatorFunc, THYUnmanagedPluginDescriptor.Create(aPluginClass, aPluginName, aMajorVersion, aMinorVersion, aRequiredPrivilege, aDescription, aUserData));
end;

constructor THYPluginFactory.Create(aModuleInstance: Cardinal; const aPluginName: string;
  aCreatorFunc: THYPluginCreatorFunc; aDescriptior: THYPluginDescriptor);
var
  getmodulecontrollerfunc: TGetModuleControllerFunc;
  controller: THYModuleController;
begin
  inherited Create();
  fCreatorFunc := aCreatorFunc;
  fDescriptor := aDescriptior;

  @getmodulecontrollerfunc := GetProcAddress(aModuleInstance, name_HYGetModuleController);
  if (@getmodulecontrollerfunc=NIL)
    then Exit;

  controller := getmodulecontrollerfunc;
  controller.RegisterPluginFactory(Self);
end;

destructor THYPluginFactory.Destroy;
begin
  FreeAndNIL(fDescriptor);

  inherited;
end;

procedure THYPluginFactory.CreateInstance(const aHost: IHYHost; out anInstance: IInterface);
var plugin: IHYPlugin;
begin
  fCreatorFunc(anInstance);

  if Supports(anInstance, IHYPlugin, plugin) then
    plugin.Host := aHost;
end;

{ THYPluginDescriptor }

constructor THYPluginDescriptor.Create(const aName: string; aMajorVersion, aMinorVersion: integer;
  const aRequiredPrivilege, aDescription, aUserData: string);
begin
  inherited Create(aName, aMajorVersion, aMinorVersion, aRequiredPrivilege,  aDescription, aUserData);
end;

{ THYUnmanagedPluginDescriptor }

function THYUnmanagedPluginDescriptor.CheckPluginType(const aType: string): WordBool;
begin
  result := false; //ToDo: unmanaged CheckPluginType will be supported in 3.0.3
end;

constructor THYUnmanagedPluginDescriptor.Create(aPluginClass: TClass;
  const aName: string; aMajorVersion, aMinorVersion: integer;
  const aRequiredPrivilege, aDescription, aUserData: string);
begin
  inherited Create(aName, aMajorVersion, aMinorVersion, aRequiredPrivilege, aDescription, aUserData);
  fPluginClass := aPluginClass;

  if ((aPluginClass=NIL) or (aPluginClass.GetInterfaceEntry(IHYServicePlugin)<>NIL))
    then fPluginType := ptService

  else if (aPluginClass.GetInterfaceEntry(IHYVisualPlugin)<>NIL)
    then fPluginType := ptVisual

  else if (aPluginClass.GetInterfaceEntry(IHYNonVisualPlugin)<>NIL)
    then fPluginType := ptNonVisual

  else raise EHYException.CreateFmt(err_InvalidPluginClass, [aPluginClass.ClassName]);
end;

function THYUnmanagedPluginDescriptor.CheckPluginInterface(const anIID: TGUID): boolean;
begin
  result := assigned(fPluginClass) and assigned(fPluginClass.GetInterfaceEntry(anIID));
end;

{ THYBasePluginFactory }

constructor THYBasePluginFactory.Create;
begin
  inherited;
end;

destructor THYBasePluginFactory.Destroy;
begin
  FreeAndNil(fDescriptor);
  inherited;
end;

{ THYCrossPlaformPluginDescriptor }

function THYCrossPlaformPluginDescriptor.CheckPluginInterface(const aInterface: TGuid): WordBool;
begin
  result := fPluginDescriptor.CheckPluginInterface(aInterface);
end;

function THYCrossPlaformPluginDescriptor.CheckPluginType(const aType: WideString): WordBool;
begin

end;

constructor THYCrossPlaformPluginDescriptor.Create(aPluginDescriptor: THYPluginDescriptor);
begin
  fPluginDescriptor := aPluginDescriptor;
end;

function THYCrossPlaformPluginDescriptor.get_Name: WideString;
begin
  result := fPluginDescriptor.Name;
end;

function THYCrossPlaformPluginDescriptor.get_UserData: WideString;
begin
  result := fPluginDescriptor.UserData;
end;

function THYCrossPlaformPluginDescriptor.InterfaceSupportsErrorInfo(
  const iid: TIID): HResult;
begin
  if assigned(GetInterfaceEntry(iid)) then
    Result := S_OK
  else
    Result := S_FALSE;
end;

function THYCrossPlaformPluginDescriptor.SafeCallException(
  ExceptObject: TObject; ExceptAddr: Pointer): HResult;
begin
  Result := HYHandleSafeCallException(self, ExceptObject, ExceptAddr);
end;

end.
