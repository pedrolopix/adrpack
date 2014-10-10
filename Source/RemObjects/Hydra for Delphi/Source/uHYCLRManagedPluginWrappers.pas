unit uHYCLRManagedPluginWrappers;

{$INCLUDE Hydra.inc}

interface

uses
  {$IFDEF DELPHI5}uHYD5Helpers,{$ENDIF}
  Classes, ActnList, Controls, ExtCtrls, Windows, Messages, ImgList, ActiveX,
  Forms,
  uHYIntf, uHYCrossPlatformInterfaces, uHYPluginControlsRepository;

const
  WM_TABOUTOFPLUGIN = WM_USER+1;

type
  THYManagedWrapper = class(TObject, IInterface)
  private
    fRefCount: integer;
    fManagedInstance: IDispatch;

    { IUnknown }
    function QueryInterface(const IID: TGUID; out Obj): HResult; stdcall;
    function _AddRef: Integer; stdcall;
    function _Release: Integer; stdcall;
  protected

    function GetManagedInstance: IDispatch;
    property ManagedInstance: IDispatch read GetManagedInstance;
  public
    constructor Create(aManagedInstance: IDispatch);
  
  end;

  THYManagedPluginWrapper = class(THYManagedWrapper, IHYPlugin)
  private
    fHost: IHYHost;

    fActions: TActionList;
    fControlsRepository: THYPluginControlsRepository;
    fImages: TImageList;

    procedure MergePluginControls;
    procedure UnMergePluginControls;
    procedure LoadActions;

    procedure OnActionExecte(Sender: TObject);

    { IHYHostAware }
    function GetHostParameters: TStrings;
    procedure SetHostParameters(Value : TStrings);
    procedure SetHost(const aValue: IHYHost);
    function GetHost: IHYHost;

    { IHYPlugin }
    function GetInstanceID: integer;
    function GetObject: TObject;
    function GetPluginActions: TActionList;
    function GetPluginInstanceAsVariant: OleVariant;

  public
    constructor Create(aPluginInstance: IDispatch);
    destructor Destroy; override;

    property PluginInstanceAsIDispatch: IDispatch read GetManagedInstance;
    property PluginInstanceAsVariant: OleVariant read GetPluginInstanceAsVariant;
  end;

  THYManagedHostWrapper = class(THYManagedWrapper, IHYHost)
  private
    { IHYHost }
    function GetHostParameters: TStrings;
    procedure SetHostParameters(Value : TStrings);
    function GetInstanceCount: integer;
    function GetInstances(Index: integer): IHYPlugin;
    function GetToolbarController: IHYToolbarController;
    function GetMenuController: IHYMenuController;
    function GetForm: TForm;
    procedure SendMessage(const Sender: IHYPLugin; aMessageID: integer; const aMessageData: pointer); {$IFDEF DELPHI6UP}deprecated;{$ENDIF}
  end;

  THYManagedNonVisualPluginWrapper = class(THYManagedPluginWrapper, IHYNonVisualPlugin)
  private
    { IHYNonVisualPlugin }
    procedure Start;
    procedure Stop;
    procedure Pause;
    procedure Resume;
   
  public
    procedure AfterConstruction; override;
    procedure MyFree;
    procedure ResetRefCount;
  end;

  THYManagedVisualPluginWrapper = class;

  THYPluginPanelFocusPoint = class (TWinControl)
  protected
    procedure DoEnter; override;
  public
    constructor Create(aOwner: TComponent); override;
    function CanFocus: Boolean; override;
  end;

  THYPluginPanel = class(TPanel)
  private
    fActive: boolean;
    fFirst, fLast: THYPluginPanelFocusPoint;
    fPluginWrapper: THYManagedVisualPluginWrapper;
    procedure DoEnter(aFocusPoint: THYPluginPanelFocusPoint); reintroduce; overload;
  protected
    { Keyboard accellerator handling }
    procedure CNKeyDown(var Message: TWMKeyDown); message CN_KEYDOWN;
    procedure CMDialogChar(var Message: TCMDialogChar); message CM_DIALOGCHAR;
    procedure WMGetDlgCode(var Message: TMessage); message WM_GETDLGCODE;
    procedure CMWantSpecialKey(var Message: TCMWantSpecialKey); message CM_WANTSPECIALKEY;
    procedure WMTabOutOfPlugin(var Message: TMessage); message WM_TABOUTOFPLUGIN;
    procedure DoEnter; overload; override;
    procedure DoExit; override;
  public
    constructor Create(aOwner: TComponent; aPluginWrapper: THYManagedVisualPluginWrapper); reintroduce;
    destructor Destroy; override;
    procedure GetTabOrderList(List: TList); override;
  end;

  THYManagedVisualPluginWrapper = class(THYManagedPluginWrapper, IHYVisualPlugin)
  private
    fPanel: TPanel;
    procedure OnParentResized(aSender: TObject);

    { IHYVisualPlugin }
    function GetVisible: boolean;
    procedure SetVisible(Value: boolean);

    procedure ShowParented(aParent: TWinControl);

    procedure Hide;
    procedure Show;

  public
    destructor Destroy; override;
  end;

implementation

uses
  ComObj, SysUtils, Dialogs;

type
  THYWinControlHack = class(TWinControl)
  end;

{ THYManagedWrapper }

constructor THYManagedWrapper.Create(aManagedInstance: IDispatch);
begin
  fManagedInstance := aManagedInstance;
end;

function THYManagedWrapper.GetManagedInstance: IDispatch;
begin
  result := fManagedInstance;
end;

function THYManagedWrapper.QueryInterface(const IID: TGUID; out Obj): HResult;
begin
  if IsEqualGuid(IID, IDispatch) then begin
    Result := 0;
    Pointer(Obj) := Pointer(fManagedInstance);
  end
  else if GetInterface(IID, Obj) then begin
    Result := 0
  end
  else begin
    result := fManagedInstance.QueryInterface(IID, Obj);
  end;
end;

function THYManagedWrapper._AddRef: Integer;
begin
  result := InterlockedIncrement(fRefCount);
end;

function THYManagedWrapper._Release: Integer;
begin
  result := InterlockedDecrement(fRefCount);
  if Result = 0 then Destroy;
end;


{ THYManagedPluginWrapper }

constructor THYManagedPluginWrapper.Create(aPluginInstance: IDispatch);
begin
  inherited Create(aPluginInstance);

  fActions := TActionList.Create(nil);
  fControlsRepository := THYPluginControlsRepository.Create(nil);
  fControlsRepository.Actions := fActions;

  LoadActions;
end;

destructor THYManagedPluginWrapper.Destroy;
begin
  SetHost(nil);
  FreeAndNil(fImages);
  FreeAndNil(fActions);
  FreeAndNil(fControlsRepository);
  inherited;
end;

procedure THYManagedPluginWrapper.LoadActions;
var
  lCrossPlatformActions: IHYCrossPlatformActions;
  lDef: String;
  i: Integer;
begin
  if Supports(ManagedInstance, IHYCrossPlatformActions, lCrossPlatformActions) then begin
    lDef := lCrossPlatformActions.ActionDefintions;
    if lDef <> '' then begin
      fControlsRepository.LoadFromString(lDef);
      for i := 0 to fActions.ActionCount-1 do
        fActions.Actions[i].OnExecute := OnActionExecte;
    end;

    i := lCrossPlatformActions.GetActionImages();
    if i > 0 then begin
      fImages := TImageList.Create(nil);
      fImages.Handle := i;
      fActions.Images := fImages;
    end;

  end;
end;

procedure THYManagedPluginWrapper.OnActionExecte(Sender: TObject);
var
  lCrossPlatformActions: IHYCrossPlatformActions;
begin
  if Supports(ManagedInstance, IHYCrossPlatformActions, lCrossPlatformActions) then begin
    lCrossPlatformActions.InvokeAction((Sender as TAction).Name);
  end;
end;

function THYManagedPluginWrapper.GetHost: IHYHost;
begin
  result := fHost;
end;

function THYManagedPluginWrapper.GetHostParameters: TStrings;
begin
  result := nil;
  //ToDo: managed Host Parameters will be supported in 3.0.3
end;

procedure THYManagedPluginWrapper.SetHostParameters(Value: TStrings);
begin
  //ToDo: managed Host Parameters will be supported in 3.0.3
end;

function THYManagedPluginWrapper.GetInstanceID: integer;
begin
  result := integer(ManagedInstance);
end;

function THYManagedPluginWrapper.GetObject: TObject;
begin
  result := nil;
end;

function THYManagedPluginWrapper.GetPluginActions: TActionList;
begin
  result := fActions;
end;

function THYManagedPluginWrapper.GetPluginInstanceAsVariant: OleVariant;
begin
  result := OleVariant(ManagedInstance);
end;

procedure THYManagedPluginWrapper.SetHost(const aValue: IHYHost);
begin
  if fHost <> aValue then begin

    UnMergePluginControls;

    fHost := aValue;
    (ManagedInstance as IHYCrossPlatformPlugin).Host := aValue as IHYCrossPlatformHost;

    // Sets the value and triggers the relative event
    //if Assigned(fOnSetHost) then fOnSetHost(Self, fHost);

    MergePluginControls;
  end;
end;

procedure THYManagedPluginWrapper.UnMergePluginControls;
begin
  if Assigned(fHost) and Assigned(fControlsRepository) then begin
    // Unmerges the menu items and toolbars
    fControlsRepository.UnMerge(fHost);
  end;
end;

procedure THYManagedPluginWrapper.MergePluginControls;
begin
  if Assigned(fHost) and Assigned(fControlsRepository) then begin
    // Merges menu items and toobars
    fControlsRepository.Merge(fHost);
  end;
end;

{ THYManagdNonVisualPluginWrapper }

procedure THYManagedNonVisualPluginWrapper.AfterConstruction;
begin
  inherited;

end;

procedure THYManagedNonVisualPluginWrapper.MyFree;
begin

end;

procedure THYManagedNonVisualPluginWrapper.Pause;
begin
  (ManagedInstance as IHYCrossPlatformNonVisualPlugin).Pause;
end;

procedure THYManagedNonVisualPluginWrapper.ResetRefCount;
begin

end;

procedure THYManagedNonVisualPluginWrapper.Resume;
begin
  (ManagedInstance as IHYCrossPlatformNonVisualPlugin).Resume;
end;

procedure THYManagedNonVisualPluginWrapper.Start;
begin
  (ManagedInstance as IHYCrossPlatformNonVisualPlugin).Start;
end;

procedure THYManagedNonVisualPluginWrapper.Stop;
begin
  (ManagedInstance as IHYCrossPlatformNonVisualPlugin).Stop;
end;

{ THYManagedVisualPluginWrapper }

destructor THYManagedVisualPluginWrapper.Destroy;
begin
  FreeAndNil(fPanel);
  inherited;
end;

procedure THYManagedVisualPluginWrapper.Show;
begin
  (ManagedInstance as IHYCrossPlatformVisualPlugin).Show();
end;

procedure THYManagedVisualPluginWrapper.Hide;
begin
  (ManagedInstance as IHYCrossPlatformVisualPlugin).Hide();
end;

procedure THYManagedVisualPluginWrapper.OnParentResized(aSender: TObject);
begin
  if GetVisible then
    (ManagedInstance as IHYCrossPlatformVisualPlugin).SetSize(fPanel.Width, fPanel.Height);
end;

function THYManagedVisualPluginWrapper.GetVisible: boolean;
begin
  result := (ManagedInstance as IHYCrossPlatformVisualPlugin).Visible;
end;

procedure THYManagedVisualPluginWrapper.SetVisible(Value: boolean);
begin
  (ManagedInstance as IHYCrossPlatformVisualPlugin).Visible := Value;
end;

procedure THYManagedVisualPluginWrapper.ShowParented(aParent: TWinControl);
begin
  if not assigned(fPanel) then begin
    fPanel := THYPluginPanel.Create(aParent, self);
    fPanel.Align := alClient;
    fPanel.OnResize := OnParentResized;
    fPanel.BevelInner := bvNone;
    fPanel.BevelOuter := bvNone;
  end;
  fPanel.Parent := aParent;
  (ManagedInstance as IHYCrossPlatformVisualPlugin).ShowParented(Integer(fPanel.Handle));
  OnParentResized(fPanel);
end;

{ THYPluginPanel }

constructor THYPluginPanel.Create(aOwner: TComponent; aPluginWrapper: THYManagedVisualPluginWrapper);
begin
  inherited Create(aOwner);
  fPluginWrapper := aPluginWrapper;
  fFirst := THYPluginPanelFocusPoint.Create(self);
  fLast := THYPluginPanelFocusPoint.Create(self);
end;

destructor THYPluginPanel.Destroy;
begin
  FreeAndNil(fFirst);
  FreeAndNil(fLast);
  inherited;
end;

procedure THYPluginPanel.CMDialogChar(var Message: TCMDialogChar);
begin
  if (fPluginWrapper.ManagedInstance as IHYCrossPlatformVisualPlugin).HandleKeyboardAccelerator(Message.CharCode) then
    Message.Result := 1;
end;

procedure THYPluginPanel.WMGetDlgCode(var Message: TMessage);
begin
  Message.Result := (fPluginWrapper.ManagedInstance as IHYCrossPlatformVisualPlugin).GetDialogCode;
end;

procedure THYPluginPanel.CMWantSpecialKey(var Message: TCMWantSpecialKey);
begin
  case Message.CharCode of
     VK_LEFT, VK_RIGHT, VK_UP, VK_DOWN, VK_TAB: Message.Result := 1; // so cursor keys work in plugin
    else inherited;
  end;
end;

procedure THYPluginPanel.CNKeyDown(var Message: TWMKeyDown);
begin
  inherited;
  if Message.CharCode = VK_TAB then begin
    (fPluginWrapper.ManagedInstance as IHYCrossPlatformVisualPlugin).ProcessTabKey(KeyDataToShiftState(Message.KeyData) <> [ssShift]);
    Message.Result := 1
  end;
end;

procedure THYPluginPanel.DoEnter(aFocusPoint: THYPluginPanelFocusPoint);
begin
  if aFocusPoint = fFirst then begin
    (fPluginWrapper.ManagedInstance as IHYCrossPlatformVisualPlugin).ProcessTabKey(true);
  end
  else begin
    (fPluginWrapper.ManagedInstance as IHYCrossPlatformVisualPlugin).ProcessTabKey(false);
  end;
end;

procedure THYPluginPanel.WMTabOutOfPlugin(var Message: TMessage);
begin
  if Message.WParam = 1 then
    THYWinControlHack(GetParentForm(self)).SelectNext(fLast, true, true)
  else
    THYWinControlHack(GetParentForm(self)).SelectNext(fFirst, false, true);
end;

procedure THYPluginPanel.DoEnter;
begin
  fActive := true;
  inherited;
end;

procedure THYPluginPanel.DoExit;
begin
  inherited;
  fActive := false;
end;

procedure THYPluginPanel.GetTabOrderList(List: TList);
begin
  inherited;
  List.Add(fFirst);
  List.Add(fLast);
end;

{ THYPluginPanelFocusPoint }

function THYPluginPanelFocusPoint.CanFocus: Boolean;
begin
  result := (inherited CanFocus) and not (Owner as THYPluginPanel).fActive;
end;

constructor THYPluginPanelFocusPoint.Create(aOwner: TComponent);
begin
  inherited;
  TabStop := true;
  Parent := aOwner as TWinControl;
end;

procedure THYPluginPanelFocusPoint.DoEnter;
begin
  inherited;
  (Owner as THYPluginPanel).DoEnter(self);
end;

{ THYManagedHostWrapper }

function THYManagedHostWrapper.GetForm: TForm;
begin
  raise Exception.Create('IHYHost.Form is not accessible for managed hosts.');
end;

function THYManagedHostWrapper.GetHostParameters: TStrings;
begin
  raise Exception.Create('IHYHost.HostParameters is not accessible for managed hosts.');
end;

function THYManagedHostWrapper.GetInstanceCount: integer;
begin
  raise Exception.Create('IHYHost.InstanceCount is not accessible for managed hosts.');
end;

function THYManagedHostWrapper.GetInstances(Index: integer): IHYPlugin;
begin
  raise Exception.Create('IHYHost.Instances is not accessible for managed hosts.');
end;

function THYManagedHostWrapper.GetMenuController: IHYMenuController;
begin
  raise Exception.Create('IHYHost.MenuController is not accessible for managed hosts.');
end;

function THYManagedHostWrapper.GetToolbarController: IHYToolbarController;
begin
  raise Exception.Create('IHYHost.ToolbarController is not accessible for managed hosts.');
end;

procedure THYManagedHostWrapper.SendMessage(const Sender: IHYPLugin; aMessageID: integer; const aMessageData: pointer);
begin
  raise Exception.Create('IHYHost.SendMessage is not accessible for managed hosts.');
end;

procedure THYManagedHostWrapper.SetHostParameters(Value: TStrings);
begin
  raise Exception.Create('IHYHost.HostParameters is not accessible for managed hosts.');
end;

end.
