unit uHYNonVisualPlugin;

{$INCLUDE Hydra.inc}

interface

uses
  {$IFDEF DELPHI5}uHYD5Helpers,{$ENDIF}
  {$IFDEF MSWINDOWS}ActnList, Forms, uHYInterfaceHelpers,{$ENDIF}
  {$IFDEF LINUX}QActnList, {$ENDIF}
  Classes, SysUtils,
  uHYIntf, uHYCrossPlatformInterfaces, uHYPluginControlsRepository;

type
  { THYNonVisualPlugin }
  THYNonVisualPlugin = class(TDataModule, IInterface, IInterfaceComponentReference,
    IHYHostAware, IHYPlugin, IHYCrossPlatformInterface, IHYCrossPlatformPlugin,
    IHYCrossPlatformNonVisualPlugin, IHYNonVisualPlugin)
  private
    fRefCount: integer;
    fOnStop: TNotifyEvent;
    fOnStart: TNotifyEvent;
    fOnPause: TNotifyEvent;
    fOnResume: TNotifyEvent;
    fHost: IHYHost;
    fOnSetHost: THYHostSetEvent;
    fPluginActions: TActionList;
    fControlsRepository: THYPluginControlsRepository;
    fHostParameters: TStringList;
    fOnSetHostParameters: THYHostParametersChangeEvent;
    fOnReferenceCountChange: THYReferenceCountChangeEvent;
    function GetCrossPlatformHost: IHYCrossPlatformHost;
    procedure SetControlsRepository(
      const Value: THYPluginControlsRepository);
    procedure MergePluginControls;
    procedure UnMergePluginControls;
    function GetControlAsNonVisualPlugin: IHYCrossPlatformNonVisualPlugin;
    function GetControlAsPlugin: IHYCrossPlatformPlugin;

  protected
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;
    procedure OnHostParametersChange(Sender: TObject); virtual;

    { IInterface }
    function QueryInterface(const IID: TGUID; out Obj): HResult; reintroduce; virtual; stdcall;
    function _AddRef: Integer; virtual; stdcall;
    function _Release: Integer; virtual; stdcall;

    {IInterfaceComponentReference}
    function GetComponent: TComponent;

    { IHYHostAware }
    procedure SetHost(const Value: IHYHost);
    function GetHost: IHYHost;
    function GetHostParameters: TStrings;
    procedure SetHostParameters(Value: TStrings);

    property Host: IHYHost read GetHost;
    property CrossPlatformHost: IHYCrossPlatformHost read GetCrossPlatformHost;

    { IHYPlugin }
    function GetObject: TObject;
    function GetInstanceID: integer;
    function GetPluginActions: TActionList;
    procedure SetPluginActions(const Value: TActionList);

    { IHYNonVisualPlugin }
    procedure Start;
    procedure Stop;
    procedure Pause;
    procedure Resume;

  public
    fHYControlAsNonVisualPlugin: THYControlAsNonVisualPlugin;
    property ControlAsNonVisualPlugin: IHYCrossPlatformNonVisualPlugin read GetControlAsNonVisualPlugin implements IHYCrossPlatformNonVisualPlugin;
    property ControlAsPlugin: IHYCrossPlatformPlugin read GetControlAsPlugin implements IHYCrossPlatformPlugin;

  public
    constructor Create(aOwner: TComponent); override;
    destructor Destroy; override;
    procedure ResetRefCount; virtual;
    procedure MyFree; virtual; 
  published
    property OnReferenceCountChange: THYReferenceCountChangeEvent read fOnReferenceCountChange write fOnReferenceCountChange;

    property OnStart: TNotifyEvent read fOnStart write fOnStart;
    property OnStop: TNotifyEvent read fOnStop write fOnStop;
    property OnPause: TNotifyEvent read fOnPause write fOnPause;
    property OnResume: TNotifyEvent read fOnResume write fOnResume;

    property OnSetHost: THYHostSetEvent read fOnSetHost write fOnSetHost;
    property OnSetHostParameters: THYHostParametersChangeEvent read fOnSetHostParameters write fOnSetHostParameters;

    property PluginActions: TActionList read GetPluginActions write SetPluginActions;
    property ControlsRepository: THYPluginControlsRepository read fControlsRepository write SetControlsRepository;
  end;

implementation

uses
  {$IFDEF MSWINDOWS}Windows, {$ENDIF}
  {$IFDEF DEBUG_HYDRA_INSTANCES}eDebugServer,{$ENDIF DEBUG_HYDRA_INSTANCES}
  uHYModuleController;

constructor THYNonVisualPlugin.Create(aOwner: TComponent);
begin
  {$IFDEF DEBUG_HYDRA_INSTANCES}
  DebugServer.EnterMethod(['Hydra','Instances','Creation'],'%s.Create',[ClassName]);
  try
  {$ENDIF}
    inherited;
    fHYControlAsNonVisualPlugin := THYControlAsNonVisualPlugin.Create(self);
    fHostParameters := TStringList.Create;
    fHostParameters.OnChange := OnHostParametersChange;
  {$IFDEF DEBUG_HYDRA_INSTANCES}
  finally
    DebugServer.ExitMethod(['Hydra','Instances','Creation'],'%s.Create',[ClassName]);
  end;
  {$ENDIF}
end;

destructor THYNonVisualPlugin.Destroy;
begin
  {$IFDEF DEBUG_HYDRA_INSTANCES}
  DebugServer.EnterMethod(['Hydra','Instances','Destruction'],'%s.Destroy',[ClassName]);
  try
  {$ENDIF}
    UnMergePluginControls;  
    inherited;
    fHost := nil;
    fHostParameters.Free;
    FreeAndNil(fHYControlAsNonVisualPlugin);
  {$IFDEF DEBUG_HYDRA_INSTANCES}
  finally
    DebugServer.ExitMethod(['Hydra','Instances','Destruction'],'%s.Destroy',[ClassName]);
  end;
  {$ENDIF}
end;

procedure THYNonVisualPlugin.OnHostParametersChange(Sender: TObject);
begin
  if Assigned(fOnSetHostParameters) then fOnSetHostParameters(Host, fHostParameters);
end;

function THYNonVisualPlugin._AddRef: Integer;
begin
  if (csDesigning in ComponentState) then
    result := -1
  else begin
    result := InterlockedIncrement(fRefCount);

    if Assigned(fOnReferenceCountChange)
      then fOnReferenceCountChange(Self, result, rcoAddRef);

    {$IFDEF DEBUG_HYDRA_INSTANCES}
    DebugServer.Write(['Hydra','Instances','Reference Counting'],'%s._AddRef; new count is %d.',[ClassName,fRefCount]);
    {$ENDIF}
  end;
end;

function THYNonVisualPlugin._Release: Integer;
begin
  if (csDesigning in ComponentState) then
    result := -1
  else begin
    result := InterlockedDecrement(fRefCount);

    if Assigned(fOnReferenceCountChange)
      then fOnReferenceCountChange(Self, result, rcoReleaseRef);

    {$IFDEF DEBUG_HYDRA_INSTANCES}
    DebugServer.Write(['Hydra','Instances','Reference Counting'],'%s._Release; new count is %d.',[ClassName,fRefCount]);
    {$ENDIF}
    
    if (result = 0) then
      Destroy;
  end;
end;

function THYNonVisualPlugin.QueryInterface(const IID: TGUID;
  out Obj): HResult;
begin
  result := inherited QueryInterface(IID, Obj);
end;

procedure THYNonVisualPlugin.Pause;
begin
  if Assigned(fOnPause) then fOnPause(Self);
end;

procedure THYNonVisualPlugin.ResetRefCount;
begin
  InterlockedExchange(fRefCount,1);  
end;

procedure THYNonVisualPlugin.Resume;
begin
  if Assigned(fOnResume) then fOnResume(Self);
end;

procedure THYNonVisualPlugin.Start;
begin
  if Assigned(fOnStart) then fOnStart(Self);
end;

procedure THYNonVisualPlugin.Stop;
begin
  if Assigned(fOnStop) then fOnStop(Self);
end;

function THYNonVisualPlugin.GetObject: TObject;
begin
  result := Self;
end;

function THYNonVisualPlugin.GetHost: IHYHost;
begin
  result := fHost
end;

procedure THYNonVisualPlugin.SetHost(const Value: IHYHost);
begin
  if (fHost=Value) then Exit;

  UnMergePluginControls;

  fHost := Value;
  if Assigned(fOnSetHost) then fOnSetHost(Self, Value);
  
  MergePluginControls;
end;

function THYNonVisualPlugin.GetInstanceID: integer;
begin
  result := integer(Self);
end;

function THYNonVisualPlugin.GetPluginActions: TActionList;
begin
  result := fPluginActions;
end;

procedure THYNonVisualPlugin.Notification(AComponent: TComponent;
  Operation: TOperation);
begin
  inherited;

  if (Operation = opRemove) then begin
    if (AComponent = fPluginActions) then
      fPluginActions := nil
    else
    if (AComponent = fControlsRepository) then
      fControlsRepository := nil;
  end;
end;

procedure THYNonVisualPlugin.SetPluginActions(const Value: TActionList);
begin
  fPluginActions := Value;
  if fPluginActions <> nil then fPluginActions.FreeNotification(Self);
end;

function THYNonVisualPlugin.GetHostParameters: TStrings;
begin
  result := fHostParameters
end;

procedure THYNonVisualPlugin.SetHostParameters(Value: TStrings);
begin
  if (Value <> nil) then fHostParameters.Assign(Value);
end;

function THYNonVisualPlugin.GetComponent: TComponent;
begin
  Result := Self;
end;

function THYNonVisualPlugin.GetCrossPlatformHost: IHYCrossPlatformHost;
begin
  result := fHYControlAsNonVisualPlugin.CrossPlatformHost;
  if not Assigned(result) and Assigned(Host) and Supports(Host, IHYCrossPlatformHost) then
    result := Host as IHYCrossPlatformHost;
end;

procedure THYNonVisualPlugin.SetControlsRepository(
  const Value: THYPluginControlsRepository);
begin
  fControlsRepository := Value;
  if Assigned(fControlsRepository) then
    fControlsRepository.FreeNotification(Self);
end;

procedure THYNonVisualPlugin.MergePluginControls;
begin
  if not (csDesigning in ComponentState) then begin
    if Assigned(fHost) and Assigned(ControlsRepository) then begin
      // Merges menu items and toobars
      ControlsRepository.Merge(fHost);
    end;
  end;
end;

procedure THYNonVisualPlugin.MyFree;
begin
  InterlockedExchange(fRefCount,0);
  Free;
end;

procedure THYNonVisualPlugin.UnMergePluginControls;
begin
  if not (csDesigning in ComponentState) then begin
    if Assigned(fHost) and Assigned(ControlsRepository) then begin
      // Unmerges the menu items and toolbars
      ControlsRepository.UnMerge(fHost);
    end;
  end;
end;

function THYNonVisualPlugin.GetControlAsNonVisualPlugin: IHYCrossPlatformNonVisualPlugin;
begin
  result := fHYControlAsNonVisualPlugin;
end;

function THYNonVisualPlugin.GetControlAsPlugin: IHYCrossPlatformPlugin;
begin
  result := fHYControlAsNonVisualPlugin;
end;

end.

