unit uHYModuleController;

{$INCLUDE Hydra.inc}

interface

uses
  {$IFDEF DELPHI5}uHYD5Helpers,{$ENDIF}
  SysUtils, Classes, Contnrs,
  {$IFDEF MSWINDOWS}Windows, Messages, Menus, Graphics, Controls, Forms, Dialogs, ActiveX,{$ENDIF}
  {$IFDEF LINUX}QImgList,{$ENDIF}
  uHYPluginFactories, uHYIntf, uHYCrossPlatformInterfaces, uHYInterfaceHelpers,
  uHYCLRManagedPluginWrappers;

type
  { THYModuleDescriptor }
  THYModuleDescriptor = class(THYBaseDescriptor)
  end;

  { THYModuleController }
  THYModuleController = class(TDataModule, IInterface, ISupportErrorInfo, IHYHostAware,
    IHYModuleController, IHYCrossPlatformModuleController, IHYCrossPlatformModule)
  private
    fSmallImages: TImageList;
    fLargeImages: TImageList;
    fFactories: TObjectList;
    fDescriptor: THYModuleDescriptor;

    fHost: IHYHost;
    fOnSetHost: THYHostSetEvent;
    fCrossPlatformHost: IHYCrossPlatformHost;
    fHostParameters: TStringList;
    fOnSetHostParameters: THYHostParametersChangeEvent;
    fSmallImagesDisabled: TImageList;
    fSmallImagesHot: TImageList;
    fLargeImagesDisabled: TImageList;
    fLargeImagesHot: TImageList;

    function GetFactories(Index: integer): THYBasePluginFactory;
    function GetFactoryCount: integer;
    function GetPluginDescriptors(Index: integer): THYPluginDescriptor;
    function GetPluginDescriptorCount: integer;
    function GetHost: IHYHost;
    function GetHostParameters: TStrings; 
    //function GetOnSetHostParameters: THYHostParametersChangeEvent;
    procedure SetSmallImages(const Value: TImageList);
    procedure SetLargeImages(const Value: TImageList);
    procedure SetLargeImagesDisabled(const Value: TImageList);
    procedure SetLargeImagesHot(const Value: TImageList);
    procedure SetSmallImagesDisabled(const Value: TImageList);
    procedure SetSmallImagesHot(const Value: TImageList);

    { IHYCrossPlatformModuleController }
    function IHYCrossPlatformModuleController_GetSmallImages: Integer; safecall;
    function IHYCrossPlatformModuleController_GetLargeImages: Integer; safecall;
    function get_Host: IHYCrossPlatformHost; safecall;
    procedure set_Host(const value: IHYCrossPlatformHost); safecall;
    function IHYCrossPlatformModuleController.GetSmallImages = IHYCrossPlatformModuleController_GetSmallImages;
    function IHYCrossPlatformModuleController.GetLargeImages = IHYCrossPlatformModuleController_GetLargeImages;

    { IHYCrossPlatformModule }
    function CreateInstance(const aPluginName: WideString): IHYCrossPlatformPlugin; safecall;
    function GetModuleController: IHYCrossPlatformModuleController; safecall;
    function get_PluginCount: LongInt; safecall;
    function get_Plugin(aIndex: LongInt): IHYCrossPlatformPluginDescriptor; safecall;

    { ISupportErrorInfo }
    function InterfaceSupportsErrorInfo(const iid: TIID): HResult; stdcall;

  protected
    procedure InitializeObject; virtual;
    procedure OnHostParametersChange(Sender: TObject); virtual;

    procedure SetHost(const Value: IHYHost); virtual;
    procedure SetHostParameters(Value: TStrings); virtual;

    procedure Notification(AComponent: TComponent; Operation: TOperation); override;
  public
    constructor Create(aOwner: TComponent); overload; override; // For design-time only!!!
    constructor Create(const aLibraryName: string;
                       aMajorVersion: integer = 1;
                       aMinorVersion: integer = 0;
                       const aRequiredPrivilege: string = '';
                       const aDescription: string = ''); reintroduce; overload; virtual;
    destructor Destroy; override;

    function SafeCallException(ExceptObject: TObject; ExceptAddr: Pointer): HResult; override;

    function GetDLLInstance: cardinal;

    procedure RegisterPluginFactory(const aPluginFactory: THYBasePluginFactory);

    function FindFactory(const aPluginName: string): THYBasePluginFactory;

    property Factories[Index: integer]: THYBasePluginFactory read GetFactories;
    property FactoryCount: integer read GetFactoryCount;

    property PluginDescriptors[Index: integer]: THYPluginDescriptor read GetPluginDescriptors;
    property PluginDescriptorCount: integer read GetPluginDescriptorCount;

    property Descriptor: THYModuleDescriptor read fDescriptor;

    property Host: IHYHost read GetHost;
    property CrossPlatformHost: IHYCrossPlatformHost read get_Host;
  published
    property OnSetHost: THYHostSetEvent read fOnSetHost write fOnSetHost;
    property OnSetHostParameters: THYHostParametersChangeEvent read fOnSetHostParameters write fOnSetHostParameters;

    property SmallImages: TImageList read fSmallImages write SetSmallImages;
    property LargeImages: TImageList read fLargeImages write SetLargeImages;
    property SmallImagesDisabled: TImageList read fSmallImagesDisabled write SetSmallImagesDisabled;
    property LargeImagesDisabled: TImageList read fLargeImagesDisabled write SetLargeImagesDisabled;
    property SmallImagesHot: TImageList read fSmallImagesHot write SetSmallImagesHot;
    property LargeImagesHot: TImageList read fLargeImagesHot write SetLargeImagesHot;
  end;

  THYModuleControllerClass = class of THYModuleController;

  { DLL }
  TGetModuleControllerFunc = function: THYModuleController; stdcall;
  TInitializeFinalizeHydraModule = procedure; stdcall;

implementation

uses
  uHYRes, uHYConsts;

{ THYModuleController }

constructor THYModuleController.Create(aOwner: TComponent);
begin
  inherited;

  //if not (csDesigning in ComponentState)
    //then raise EHYException.Create(err_WrongConstructor);

  InitializeObject;
end;

constructor THYModuleController.Create(const aLibraryName: string;
  aMajorVersion, aMinorVersion: integer; const aRequiredPrivilege, aDescription: string);
begin
  inherited Create(NIL);

  InitializeObject;

  with Descriptor do begin
    Name := aLibraryName;
    Description := aDescription;
    MajorVersion := aMajorVersion;
    MinorVersion := aMinorVersion;
    RequiredPrivilege := aRequiredPrivilege;
  end;
end;

destructor THYModuleController.Destroy;
begin
  FreeAndNIL(fFactories);
  FreeAndNIL(fDescriptor);
  FreeAndNIL(fHostParameters);

  fHost := NIL;

  inherited;
end;

procedure THYModuleController.Notification(AComponent: TComponent; Operation: TOperation);
begin
  inherited Notification(AComponent, Operation);
  if Operation = opRemove then
  begin
    if AComponent = fSmallImages then fSmallImages := nil
    else if AComponent = fLargeImages then fLargeImages := nil
    else if (AComponent=fSmallImagesDisabled) then fSmallImagesDisabled := NIL
    else if (AComponent=fSmallImagesHot) then fSmallImagesHot:= NIL
    else if (AComponent=fLargeImagesDisabled) then fLargeImagesDisabled:= NIL
    else if (AComponent=fLargeImagesHot) then fLargeImagesHot:= NIL;
  end;
end;  { Notification }

procedure THYModuleController.InitializeObject;
begin
  fFactories := TObjectList.Create;
  fDescriptor := THYModuleDescriptor.Create;
  fHostParameters := TStringList.Create;
  fHostParameters.OnChange := OnHostParametersChange;
end;

function THYModuleController.FindFactory(const aPluginName: string): THYBasePluginFactory;
var i: integer;
begin
  result :=  NIL;
  for i := 0 to (fFactories.Count-1) do
    if SameText(Factories[i].Descriptor.Name, aPluginName) then begin
      result := Factories[i];
      Exit;
    end;
end;

function THYModuleController.GetFactories(Index: integer): THYBasePluginFactory;
begin
  result := THYBasePluginFactory(fFactories[Index])
end;

function THYModuleController.GetFactoryCount: integer;
begin
  result := fFactories.Count;
end;

procedure THYModuleController.RegisterPluginFactory(const aPluginFactory: THYBasePluginFactory);
begin
  if (FindFactory(aPluginFactory.Descriptor.Name)<>NIL)
    then raise EHYException.CreateFmt(err_DuplicatePluginName, [aPluginFactory.Descriptor.Name]);

  fFactories.Add(aPluginFactory);
end;

function THYModuleController.GetPluginDescriptorCount: integer;
begin
  result := FactoryCount
end;

function THYModuleController.GetPluginDescriptors(Index: integer): THYPluginDescriptor;
begin
  result := Factories[Index].Descriptor
end;

function THYModuleController.GetDLLInstance: cardinal;
begin
  result := HInstance
end;

function THYModuleController.GetHostParameters: TStrings;
begin
  result := fHostParameters
end;

procedure THYModuleController.SetHostParameters(Value: TStrings);
begin
  if (Value<>NIL)
    then fHostParameters.Assign(Value);
end;

{function THYModuleController.GetOnSetHostParameters: THYHostParametersChangeEvent;
begin
  Result := fOnSetHostParameters;
end;}

procedure THYModuleController.SetHost(const Value: IHYHost);
begin
  fHost := Value;

  if Assigned(fOnSetHost)
    then fOnSetHost(Self, fHost);
end;

function THYModuleController.GetHost: IHYHost;
begin
  result := fHost;
end;

procedure THYModuleController.OnHostParametersChange(Sender: TObject);
begin
  if Assigned(fOnSetHostParameters)
    then fOnSetHostParameters(Host, fHostParameters);
end;

procedure THYModuleController.SetSmallImages(const Value: TImageList);
begin
  fSmallImages := Value;
  if (fSmallImages<>nil) then fSmallImages.FreeNotification(Self);
end;

procedure THYModuleController.SetLargeImages(const Value: TImageList);
begin
  fLargeImages := Value;
  if (fLargeImages<>nil) then fLargeImages.FreeNotification(Self);
end;  

procedure THYModuleController.SetLargeImagesDisabled(
  const Value: TImageList);
begin
  fLargeImagesDisabled := Value;
  if (fLargeImagesDisabled<>NIL) then fLargeImagesDisabled.FreeNotification(Self);
end;

procedure THYModuleController.SetLargeImagesHot(const Value: TImageList);
begin
  fLargeImagesHot := Value;
  if (fLargeImagesHot<>NIL) then fLargeImagesHot.FreeNotification(Self);
end;

procedure THYModuleController.SetSmallImagesDisabled(
  const Value: TImageList);
begin
  fSmallImagesDisabled := Value;
  if (fSmallImagesDisabled<>NIL) then fSmallImagesDisabled.FreeNotification(Self);
end;

procedure THYModuleController.SetSmallImagesHot(const Value: TImageList);
begin
  fSmallImagesHot := Value;
  if (fSmallImagesHot<>NIL) then fSmallImagesHot.FreeNotification(Self);
end;


{ IHYCrossPlatformModuleController }

function THYModuleController.get_Host: IHYCrossPlatformHost;
begin
  result := fCrossPlatformHost;
  if not Assigned(result) and Assigned(Host) and Supports(Host, IHYCrossPlatformHost) then
    result := Host as IHYCrossPlatformHost;
end;

procedure THYModuleController.set_Host(const value: IHYCrossPlatformHost);
var
  lHost: IHYHost;
begin
  fCrossPlatformHost := value;

  if Assigned(value) and Supports(value, IHYHost, lHost) then
    SetHost(lHost)
  else
    SetHost(THYManagedHostWrapper.Create(value));
end;

function THYModuleController.get_Plugin(aIndex: Integer): IHYCrossPlatformPluginDescriptor;
begin
  result := THYCrossPlaformPluginDescriptor.Create(PluginDescriptors[aIndex]);
end;

function THYModuleController.get_PluginCount: LongInt;
begin
  result := PluginDescriptorCount;
end;

function THYModuleController.CreateInstance(const aPluginName: WideString): IHYCrossPlatformPlugin;
var
  lFactory: THYBasePluginFactory;
  var lResult: IUnknown;
begin
  lFactory := FindFactory(aPluginName);
  if not assigned(lFactory) then
    raise Exception.CreateFmt('Plugin Factory for %s not found.', [aPluginName]);
  lFactory.CreateInstance(Host, lResult);
  result := lResult as IHYCrossPlatformPlugin;
end;

function THYModuleController.GetModuleController: IHYCrossPlatformModuleController;
begin
  result := self;
end;

function THYModuleController.IHYCrossPlatformModuleController_GetLargeImages: Integer;
begin
  if assigned(LargeImages) then
    result := LargeImages.Handle
  else
    result := 0;
end;

function THYModuleController.IHYCrossPlatformModuleController_GetSmallImages: Integer;
begin
  if assigned(SmallImages) then
    result := SmallImages.Handle
  else
    result := 0;
end;

function THYModuleController.InterfaceSupportsErrorInfo(
  const iid: TIID): HResult;
begin
  if assigned(GetInterfaceEntry(iid)) then
    Result := S_OK
  else
    Result := S_FALSE;
end;

function THYModuleController.SafeCallException(ExceptObject: TObject;
  ExceptAddr: Pointer): HResult;
begin
  Result := HYHandleSafeCallException(self, ExceptObject, ExceptAddr);
end;

end.


