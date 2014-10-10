unit uHYCLRManagedPluginFactories;

{$INCLUDE Hydra.inc}

interface

uses
  {$IFDEF DELPHI5}uHYD5Helpers,{$ENDIF}
  uHYCLRManagedModuleController, uHYModuleManager, uHYCLRmscorlib_TLB,
  uHYPluginFactories, uHYIntf, uHYCrossPlatformInterfaces;

type
  { THYPluginDescriptor }
  THYManagedPluginDescriptor = class(THYPluginDescriptor)
  private
    fPluginClass: _Type;
  public
    constructor Create(aModule: THYManagedModule; aPluginClass: _Type;
                       const aName: string;
                       aMajorVersion, aMinorVersion: integer;
                       const aRequiredPrivilege, aDescription, aUserData: string);

    function CheckPluginInterface(const anIID: TGUID): boolean; override;
    function CheckPluginAttribute(const aAttribute: _Type; aInherited: boolean = true): boolean; overload;
    function CheckPluginAttribute(const aAttribute: string; aInherited: boolean = true): boolean; overload;
    function CheckPluginType(const aType: string): WordBool; override;
  end;

  THYManagedPluginFactory = class(THYBasePluginFactory)
  private
    fModule: THYManagedModule;
    fNeedsManagedWrapper: boolean;
    fPluginType,fManagedWrapperClass: _Type;
    procedure FindPluginWrapperType;
    procedure GetPluginInfos(var aName, aDescription, aUserData: string);
  public
    constructor Create(aModule: THYManagedModule; aPluginType: _Type);
    procedure CreateInstance(const aHost: IHYHost; out anInstance: IInterface); override;
  end;


implementation

uses
  {$IFDEF DELPHI6UP}Variants,{$ENDIF}
  uHYCLRManagedPluginWrappers, ActiveX, ComObj, SysUtils;

{ THYManagedPluginFactory }

constructor THYManagedPluginFactory.Create(aModule: THYManagedModule;  aPluginType: _Type);
var
  lName, lDescription, lUserData: string;
begin
  fModule := aModule;
  fPluginType := aPluginType;

  lName := fPluginType.FullName;
  GetPluginInfos(lName, lDescription, lUserData);

  fNeedsManagedWrapper := aPluginType.IsDefined(aModule.Controller.NeedsManagedWrapperAttribute, true);
  fDescriptor := THYManagedPluginDescriptor.Create(aModule, fPluginType, lName, 0, 0, '', lDescription, lUserData);
end;

procedure THYManagedPluginFactory.CreateInstance(const aHost: IHYHost; out anInstance: IInterface);
var
  lVariant: OleVariant;
  lManagedPlugin: IDispatch;
  lPlugin2: IHYPlugin;
begin
  if fNeedsManagedWrapper then begin
    FindPluginWrapperType();
    if not assigned(fManagedWrapperClass) then
      raise Exception.Create('This managed plugin type is not supported in unmanaged hosts.');

    lVariant := fManagedWrapperClass.Assembly.CreateInstance(fManagedWrapperClass.FullName);
    if VarType(lVariant) <> varDispatch then
      raise Exception.CreateFmt('Unable to instantiate managed wrapper class "%s". Most likely the type is not declared as "public", or type or assembly are marked as ComVisible(false).', [fManagedWrapperClass.FullName]);
    lManagedPlugin := IDispatch(lVariant);
    (lManagedPlugin as IHYCrossPlatformWrapper).CreateInternalInstance(fPluginType);
  end
  else begin
    lVariant := fModule.Assembly.CreateInstance(fPluginType.FullName);
    if VarType(lVariant) <> varDispatch then
      raise Exception.CreateFmt('Unable to instantiate managed plugin class "%s". Most likely the type is not declared as "public", or type or assembly are marked as ComVisible(false).', [fPluginType.FullName]);
    lManagedPlugin := IDispatch(lVariant);
  end;

  case Descriptor.PluginType of
    ptNonVisual: anInstance := THYManagedNonVisualPluginWrapper.Create(lManagedPlugin);
    ptVisual: anInstance := THYManagedVisualPluginWrapper.Create(lManagedPlugin);
    else anInstance := THYManagedPluginWrapper.Create(lManagedPlugin);
  end;

  if Supports(anInstance, IHYPlugin, lPlugin2) then
    lPlugin2.Host := aHost;
end;

procedure THYManagedPluginFactory.FindPluginWrapperType;
var
  lAttributes: PSafeArray;
  lAttribute: OleVariant;
  lStart,lEnd,i:integer;
begin
  lAttributes := fPluginType.GetCustomAttributes_2(true);

  SafeArrayGetLBound(lAttributes,1,lStart);
  SafeArrayGetUBound(lAttributes,1,lEnd);
  for i := lStart to lEnd do begin

    OleCheck(SafeArrayGetElement(lAttributes, i, lAttribute));

    if (VarType(lAttribute) = varDispatch) and (lAttribute.ToString = 'RemObjects.Hydra.CrossPlatform.NeedsManagedWrapperAttribute') then begin
      fManagedWrapperClass := IUnknown(lAttribute.WrapperType) as _Type;
      break;
    end;

  end;
end;


procedure THYManagedPluginFactory.GetPluginInfos(var aName, aDescription, aUserData: string);
var
  lAttributes: PSafeArray;
  lAttribute: OleVariant;
  lStart,lEnd,i:integer;
begin
  lAttributes := fPluginType.GetCustomAttributes_2(true);

  SafeArrayGetLBound(lAttributes,1,lStart);
  SafeArrayGetUBound(lAttributes,1,lEnd);
  for i := lStart to lEnd do begin

    OleCheck(SafeArrayGetElement(lAttributes, i, lAttribute));

    if (VarType(lAttribute) = varDispatch) and (lAttribute.ToString = 'RemObjects.Hydra.PluginAttribute') then begin
      if not VarIsEmpty(lAttribute.Name) then aName := lAttribute.Name;
      if not VarIsEmpty(lAttribute.Description) then aDescription := lAttribute.Description;
      if not VarIsEmpty(lAttribute.UserData) then aUserData := lAttribute.UserData;
      break;
    end;

  end;
end;

{ THYManagedPluginDescriptor }

constructor THYManagedPluginDescriptor.Create(aModule: THYManagedModule; aPluginClass: _Type;
  const aName: string; aMajorVersion, aMinorVersion: integer;
  const aRequiredPrivilege, aDescription, aUserData: string);
begin
  inherited Create(aName, aMajorVersion, aMinorVersion,aRequiredPrivilege, aDescription, aUserData);
  fPluginClass := aPluginClass;

  if aPluginClass.IsDefined(aModule.Controller.VisualPluginAttribute, true) then
    fPluginType := ptVisual
  else if aPluginClass.IsDefined(aModule.Controller.NonVisualPluginAttribute, true) then
    fPluginType := ptNonVisual
  else
    fPluginType := ptUnknown;
end;

function THYManagedPluginDescriptor.CheckPluginInterface(const anIID: TGUID): boolean;
var
  lTypes:PSafeArray;
  lType:_Type;
  lStart,lEnd,i:integer;
begin
  result := false;
  lTypes := fPluginClass.GetInterfaces();
  SafeArrayLock(lTypes);
  try
    SafeArrayGetLBound(lTypes,1,lStart);
    SafeArrayGetUBound(lTypes,1,lEnd);
    for i := lStart to lEnd do begin
      OleCheck(SafeArrayGetElement(lTypes,i,lType));

      if IsEqualGUID(lType.Guid, anIID) then begin
        result := true;
        exit;
      end
    end;
  finally
    SafeArrayUnlock(lTypes);
  end;
end;

function THYManagedPluginDescriptor.CheckPluginType(const aType: string): WordBool;
begin
  result := CheckPluginAttribute(aType);
end;

function THYManagedPluginDescriptor.CheckPluginAttribute(const aAttribute: _Type; aInherited: boolean = true): boolean;
begin
  result := fPluginClass.IsDefined(aAttribute, aInherited);
end;

function THYManagedPluginDescriptor.CheckPluginAttribute(const aAttribute: string; aInherited: boolean = true): boolean;
var
  lAttributes: PSafeArray;
  lAttribute: OleVariant;
  lAttributeName: string;
  lStart,lEnd,i:integer;
begin
  lAttributeName := LowerCase(aAttribute);
  lAttributes := fPluginClass.GetCustomAttributes_2({fModule.Controller.NeedsManagedWrapperAttribute, }true);

  SafeArrayGetLBound(lAttributes,1,lStart);
  SafeArrayGetUBound(lAttributes,1,lEnd);
  for i := lStart to lEnd do begin

    OleCheck(SafeArrayGetElement(lAttributes, i, lAttribute));

    if (LowerCase(lAttribute.GetType.Name) = aAttribute)             or (LowerCase(lAttribute.GetType.FullName) = aAttribute) or
       (LowerCase(lAttribute.GetType.Name) = aAttribute+'attribute') or (LowerCase(lAttribute.GetType.FullName) = aAttribute+'attribute') then begin
      result := true;
      exit;
    end;

  end;
  result := false;
end;

end.
