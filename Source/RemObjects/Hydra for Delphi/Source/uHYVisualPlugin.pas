unit uHYVisualPlugin;

{$INCLUDE Hydra.inc}

interface

uses
  {$IFDEF DELPHI5}uHYD5Helpers,{$ENDIF}
  Classes, SysUtils, uHYIntf, uHYUserInterface, uHYPluginControlsRepository,
  uHYCrossPlatformInterfaces,
  {$IFDEF MSWINDOWS}
  Forms, Controls, ActnList, ComCtrls, Menus, uHYInterfaceHelpers;
  {$ENDIF}
  {$IFDEF LINUX}
  QForms, QControls, QActnList, QComCtrls, QMenus;
  {$ENDIF}

type
  { THYVisualPlugin }
  THYVisualPlugin = class(TForm, IInterface, IInterfaceComponentReference,
    IHYHostAware, IHYPlugin, IHYCrossPlatformInterface, IHYCrossPlatformPlugin,
    IHYCrossPlatformVisualPlugin, IHYVisualPlugin)
  private
    fRefCount: integer;
    fPluginActions: TActionList;
    fHost: IHYHost;
    fOnSetHost: THYHostSetEvent;
    fHostParameters: TStringList;
    fOnSetHostParameters: THYHostParametersChangeEvent;
    fControlsRepository: THYPluginControlsRepository;
    fOnReferenceCountChange: THYReferenceCountChangeEvent;
    function GetCrossPlatformHost: IHYCrossPlatformHost;
    procedure SetControlsRepository(
      const Value: THYPluginControlsRepository);
    procedure UnMergePluginControls;
    procedure MergePluginControls;
    function GetControlAsPlugin: IHYCrossPlatformPlugin;
    function GetControlAsVisualPlugin: IHYCrossPlatformVisualPlugin;

  protected
    procedure Paint; override;
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;
    procedure OnHostParametersChange(Sender: TObject); virtual;
    {$IFDEF LINUX}
    procedure InitWidget; override;
    {$ELSE}
    procedure CreateParams(var Params: TCreateParams); override;
    {$ENDIF}

    { IInterface }
    function QueryInterface(const IID: TGUID; out Obj): HResult; reintroduce; virtual; stdcall;
    function _AddRef: Integer; virtual; stdcall;
    function _Release: Integer; virtual; stdcall;

    {IInterfaceComponentReference}
    function GetComponent: TComponent;

    { IHYVisualPlugin }
    procedure ShowParented(aParent: TWinControl);
    function GetVisible: boolean;
    procedure SetVisible(Value: boolean);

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
    procedure SetPluginActions(const Value: TActionList);
    function GetPluginActions: TActionList;

  public
    fHYControlAsVisualPlugin: THYControlAsVisualPlugin;
    property ControlAsVisualPlugin: IHYCrossPlatformVisualPlugin read GetControlAsVisualPlugin implements IHYCrossPlatformVisualPlugin;
    property ControlAsPlugin: IHYCrossPlatformPlugin read GetControlAsPlugin implements IHYCrossPlatformPlugin;

  public
    constructor Create(aOwner: TComponent); override;
    destructor Destroy; override;

  published
    property OnReferenceCountChange: THYReferenceCountChangeEvent read fOnReferenceCountChange write fOnReferenceCountChange;
    property PluginActions: TActionList read GetPluginActions write SetPluginActions;
    property OnSetHost: THYHostSetEvent read fOnSetHost write fOnSetHost;
    property OnSetHostParameters: THYHostParametersChangeEvent read fOnSetHostParameters write fOnSetHostParameters;
    property ControlsRepository: THYPluginControlsRepository read fControlsRepository write SetControlsRepository;
  end;

implementation

uses
  {$IFDEF MSWINDOWS}Windows, {$IFDEF DELPHI7UP}Themes,{$ENDIF} {$ENDIF}
  {$IFDEF DEBUG_HYDRA_INSTANCES}eDebugServer,{$ENDIF DEBUG_HYDRA_INSTANCES}
  uHYModuleController, uHYConsts;

constructor THYVisualPlugin.Create(aOwner: TComponent);
begin
  {$IFDEF DEBUG_HYDRA_INSTANCES}
  DebugServer.EnterMethod(['Hydra','Instances','Creation'],'%s.Create',[ClassName]);
  try
  {$ENDIF}
    inherited;
    fHYControlAsVisualPlugin := THYControlAsVisualPlugin.Create(self);
    fHostParameters := TStringList.Create;
    fHostParameters.OnChange := OnHostParametersChange;
  {$IFDEF DEBUG_HYDRA_INSTANCES}
  finally
    DebugServer.ExitMethod(['Hydra','Instances','Creation'],'%s.Create',[ClassName]);
  end;
  {$ENDIF}
end;

destructor THYVisualPlugin.Destroy;
begin
  {$IFDEF DEBUG_HYDRA_INSTANCES}
  DebugServer.EnterMethod(['Hydra','Instances','Destruction'],'%s.Destroy',[ClassName]);
  try
  {$ENDIF}
    UnMergePluginControls;
    inherited;
    fHost := NIL;
    fHostParameters.Free;
    FreeAndNil(fHYControlAsVisualPlugin);
  {$IFDEF DEBUG_HYDRA_INSTANCES}
  finally
    DebugServer.ExitMethod(['Hydra','Instances','Destruction'],'%s.Destroy',[ClassName]);
  end;
  {$ENDIF}
end;

procedure THYVisualPlugin.OnHostParametersChange(Sender: TObject);
begin
  if Assigned(fOnSetHostParameters) then fOnSetHostParameters(Host, fHostParameters);
end;

function THYVisualPlugin._AddRef: Integer;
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

function THYVisualPlugin._Release: Integer;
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

function THYVisualPlugin.QueryInterface(const IID: TGUID; out Obj): HResult;
begin
  result := inherited QueryInterface(IID, Obj);
end;

function THYVisualPlugin.GetComponent: TComponent;
begin
  Result := Self;
end;

function THYVisualPlugin.GetCrossPlatformHost: IHYCrossPlatformHost;
begin
  result := fHYControlAsVisualPlugin.CrossPlatformHost;
  if not Assigned(result) and Assigned(Host) and Supports(Host, IHYCrossPlatformHost) then
    result := Host as IHYCrossPlatformHost;
end;

procedure THYVisualPlugin.ShowParented(aParent: TWinControl);
begin
  Parent := aParent;

  if aParent <> nil then
    Align := alClient
  else
    Align := alNone;

  {$IFDEF MSWINDOWS}
  BorderStyle := bsSizeable;//bsNone;
  {$ENDIF}
  {$IFDEF LINUX}
  BorderStyle := fbsSizeable;//fbsNone;
  {$ENDIF}

  if not Visible then Show;
end;

function THYVisualPlugin.GetObject: TObject;
begin
  result := Self;
end;

function THYVisualPlugin.GetHost: IHYHost;
begin
  result := fHost;
end;

procedure THYVisualPlugin.UnMergePluginControls;
begin
  if not (csDesigning in ComponentState) then begin
    if Assigned(fHost) and Assigned(ControlsRepository) then begin
      // Unmerges the menu items and toolbars
      ControlsRepository.UnMerge(fHost);
    end;
  end;
end;

procedure THYVisualPlugin.MergePluginControls;
begin
  if not (csDesigning in ComponentState) then begin
    if Assigned(fHost) and Assigned(ControlsRepository) then begin
      // Merges menu items and toobars
      ControlsRepository.Merge(fHost);
    end;
  end;
end;

procedure THYVisualPlugin.SetHost(const Value: IHYHost);
begin
  if (fHost=Value) then Exit;

  UnMergePluginControls;

  // Sets the value and triggers the relative event
  fHost := Value;
  if Assigned(fOnSetHost) then fOnSetHost(Self, fHost);

  MergePluginControls;
end;

procedure THYVisualPlugin.SetPluginActions(const Value: TActionList);
begin
  fPluginActions := Value;
  if (fPluginActions <> nil) then fPluginActions.FreeNotification(Self);
end;

procedure THYVisualPlugin.Notification(AComponent: TComponent;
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

function THYVisualPlugin.GetInstanceID: integer;
begin
  result := integer(Self);
end;

function THYVisualPlugin.GetPluginActions: TActionList;
begin
  result := fPluginActions;
end;

function THYVisualPlugin.GetHostParameters: TStrings;
begin
  result := fHostParameters
end;

procedure THYVisualPlugin.SetHostParameters(Value: TStrings);
begin
  if (Value <> nil) then fHostParameters.Assign(Value);
end;

{$IFDEF LINUX}
procedure THYVisualPlugin.InitWidget;
begin
end;
{$ELSE}
procedure THYVisualPlugin.CreateParams(var Params: TCreateParams);
begin
  inherited CreateParams(Params);
  if not (csDesigning in ComponentState) and (FormStyle <> fsMDIChild) then begin
    Params.Style := Params.Style xor (Params.style and (WS_Caption or WS_THICKFRAME));
  end;
end;
{$ENDIF}

function THYVisualPlugin.GetVisible: boolean;
begin
  result := Visible
end;

procedure THYVisualPlugin.SetVisible(Value: boolean);
begin
  Visible := FALSE;
end;

procedure THYVisualPlugin.SetControlsRepository(
  const Value: THYPluginControlsRepository);
begin
  fControlsRepository := Value;
  if Assigned(fControlsRepository) then
    fControlsRepository.FreeNotification(Self);
end;

procedure THYVisualPlugin.Paint;
begin
  inherited;
  {$IFDEF DELPHI7UP}
  if ThemeServices.ThemesEnabled then
    ThemeServices.DrawParentBackground(Handle, Canvas.Handle, nil, False);
  {$ENDIF}
end;

function THYVisualPlugin.GetControlAsPlugin: IHYCrossPlatformPlugin;
begin
  result := fHYControlAsVisualPlugin;
end;

function THYVisualPlugin.GetControlAsVisualPlugin: IHYCrossPlatformVisualPlugin;
begin
  result := fHYControlAsVisualPlugin;
end;

end.
