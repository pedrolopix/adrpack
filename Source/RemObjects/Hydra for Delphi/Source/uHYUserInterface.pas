unit uHYUserInterface;

{$INCLUDE Hydra.inc}

interface

uses
  {$IFDEF DELPHI5}uHYD5Helpers,{$ENDIF}
  Classes, SysUtils, uHYConsts, uHYIntf,
  {$IFDEF MSWINDOWS}
  ActnList, Controls, ImgList, Menus, ComCtrls, ComObj, Forms;
  {$ENDIF MSWINDOWS}
  {$IFDEF LINUX}
  QActnList, QControls, QImgList, QMenus, QComCtrls, QForms;
  {$ENDIF LINUX}

type
  { Forwards }
  THYBaseController = class;
  THYBaseMenuController = class;
  THYBaseToolbarController = class;

  { THYObjectReference }
  THYObjectReference = class(TInterfacedObject, IHYObjectReference)
  private
    fRefObject: TObject;
    fOwnsObject: boolean;

  protected
    { IHYObjectReference }
    function GetRefObject: TObject;

    procedure SetProperty(const aName: string; const aPropertyValue: variant);
    function GetProperty(const aName: string): variant;

    procedure DestroyObject;

  public
    constructor Create(anObject: TObject; OwnsObject: boolean = FALSE); reintroduce; virtual;
    destructor Destroy; override;
  end;

  { THYControl }
  THYControl = class(THYObjectReference, IHYControl)
  private
    fController: THYBaseController;

  protected
    { To be overridden }
    function DoGetIndex: integer; virtual; abstract;

    { IHYControl }
    function GetAction: TBasicAction; dynamic;
    procedure SetAction(Value: TBasicAction); dynamic;
    function GetCaption: string; dynamic;
    procedure SetCaption(const Value: string); dynamic;
    function GetIndex: integer; dynamic;

  public
    constructor Create(anObject: TObject; aController: THYBaseController); reintroduce; virtual;

    property Controller: THYBaseController read fController;
  end;

  { THYBaseMenuItem }
  THYBaseMenuItem = class(THYControl, IHYMenuItem)
  private
    function GetController: THYBaseMenuController;

  protected
    { To be overridded }
    function DoGetItems(Index: integer): IHYMenuItem; virtual; abstract;
    function DoGetCount: integer; virtual;
    function DoInsert(anIndex: integer; anAction: TBasicAction): IHYMenuItem; virtual; abstract;
    procedure DoDelete(Index: integer); virtual; abstract;
    function DoInsertMenu(anIndex: integer; const aCaption: string): IHYMenuItem; virtual; abstract;
    function DoInsertSeparator(anIndex: integer): IHYMenuItem; virtual; abstract;

    function GetImages: TCustomImageList; virtual; abstract;
    procedure SetImages(Value: TCustomImageList); virtual; abstract;

    { IHYMenuItem }
    function GetItems(Index: integer): IHYMenuItem;
    function GetCount: integer;
    function Insert(anIndex: integer; anAction: TBasicAction): IHYMenuItem; overload;
    function Add(anAction: TBasicAction): IHYMenuItem; overload;
    function Insert(anIndex: integer; const aCaption: string): IHYMenuItem; overload;
    function Add(const aCaption: string): IHYMenuItem; overload;
    procedure Delete(Index: integer);
    function FindMenuItem(const aCaption: string): IHYMenuItem;
    function MenuItemByCaption(const aCaption: string): IHYMenuItem;
    function InsertMenu(anIndex: integer; const aCaption: string): IHYMenuItem;
    function AddMenu(const aCaption: string): IHYMenuItem;
    function InsertSeparator(anIndex: integer): IHYMenuItem;
    function AddSeparator: IHYMenuItem;

  public
    constructor Create(anObject: TObject; aController: THYBaseMenuController); reintroduce; virtual;

    property Controller: THYBaseMenuController read GetController;
  end;

  { THYUpdateableController }
  THYUpdateableController = class(TComponent, IHYUpdateableController)
  private
    fUpdateLists: TStringList;
    fCurrentUpdateList: TInterfaceList;

    function GetUpdateList(const aGUID: TGUID;
                           out anIndex: integer;
                           Silent: boolean): TInterfaceList;

  protected
    { IHYUpdateableController }
    function GetIsUpdating: boolean;

    procedure BeginUpdate(const aGUID: TGUID); virtual;
    procedure EndUpdate(const aGUID: TGUID); virtual;
    procedure DeleteUpdates(const aGUID: TGUID); virtual;

    function GetUpdateCount(const aGUID: TGUID): integer;

    procedure AddReference(const anItem: IHYObjectReference);

  public
    constructor Create(aOwner: TComponent); override;
    destructor Destroy; override;

  published
  end;

  { THYBaseController }
  THYBaseController = class(THYUpdateableController)
  private
  protected
  public
  end;

  { THYBaseMenuController }
  THYBaseMenuController = class(THYBaseController, IHYMenuController)
  private
  protected
    { To be overridden }
    function DoGetItems: IHYMenuItem; virtual; abstract;

    { IHYMenuController }
    function GetItems: IHYMenuItem;

  public
    constructor Create(aOwner: TComponent); override;
    destructor Destroy; override;

  published
  end;
  
  { THYBaseToolbarItem }
  THYBaseToolbarItem = class(THYControl, IHYToolbarItem)
  private
    function GetController: THYBaseToolbarController;
  protected
  public
    constructor Create(anObject: TObject; aController: THYBaseToolbarController); reintroduce; virtual;

    property Controller: THYBaseToolbarController read GetController;
  end;

  { THYBaseToolbar }
  THYBaseToolbar = class(THYObjectReference, IHYToolbar)
  private
    fController: THYBaseToolbarController;
    fModifying: boolean;

  protected
    { To be overridden }
    function DoGetItems(Index: integer): IHYToolbarItem; virtual; abstract;
    function DoGetCount: integer; virtual; abstract;
    function DoInsert(anIndex: integer; anAction: TBasicAction): IHYToolbarItem; virtual; abstract;
    procedure DoInsertSeparator(anIndex: integer); virtual; abstract;

    function GetRow: integer; virtual; abstract;
    procedure SetRow(Value: integer); virtual; abstract;
    function GetLeft: integer; virtual; abstract;
    procedure SetLeft(Value: integer); virtual; abstract;
    function GetTop: integer; virtual; abstract;
    procedure SetTop(Value: integer); virtual; abstract;

    { IHYToolbar }
    function GetItems(Index: integer): IHYToolbarItem;
    function GetCount: integer;
    function Insert(anIndex: integer; anAction: TBasicAction): IHYToolbarItem;
    function Add(anAction: TBasicAction): IHYToolbarItem;
    procedure InsertSeparator(anIndex: integer);
    procedure AddSeparator;
    procedure BeginModify; dynamic;
    procedure EndModify; dynamic;
    function GetIsModifying: boolean; dynamic;
    function GetDockable: boolean; dynamic;
    function GetShowHint: boolean; dynamic; abstract;
    procedure SetShowHint(Value: boolean); dynamic; abstract;

  public
    constructor Create(anObject: TObject; aController: THYBaseToolbarController); reintroduce; virtual;

    property Controller: THYBaseToolbarController read fController;
  end;

  { THYBaseToolbarController }
  THYBaseToolbarController = class(THYBaseController, IHYToolbarController)
  private
  protected
    { To be overridden }
    function DoGetItems(Index: integer): IHYToolbar; virtual; abstract;
    function DoGetCount: integer; virtual; abstract;
    function DoInsert(const Name: string; anIndex: integer): IHYToolbar; virtual; abstract;

    { IHYToolbarController }
    function GetItems(Index: integer): IHYToolbar;
    function GetCount: integer;

    function GetSupportsMultipleBars: boolean; dynamic;

    function Insert(const aName: string; anIndex: integer): IHYToolbar;
    function Add(const aName: string): IHYToolbar;

  public
    constructor Create(aOwner: TComponent); override;
    destructor Destroy; override;

  published
  end;

{ Misc routines }
function NormalizeCaption(const aCaption: string): string;

procedure CheckReference(anObject: TObject; aFaultyComponent: TComponent; const aFriendlyName: string);
function GetSubComponentCountByClass(aOwner: TComponent; aClassType: TClass): integer;
function GetSubComponentByClass(aOwner: TComponent; anIndex: integer; aClassType: TClass): TComponent;
procedure CheckOwnerIsForm(aOwner: TComponent);

procedure CopyBitmapToItem(const anItem: IInterface; anImageList: TCustomImageList; anImageIndex: integer); overload;
procedure CopyBitmapToItem(const anItem: IInterface; anAction: TAction); overload;

implementation

uses
  TypInfo;

{ Misc routines }
function NormalizeCaption(const aCaption: string): string;
begin
  result := StringReplace(aCaption, '&', '', []);
end;

procedure CheckReference(anObject: TObject; aFaultyComponent: TComponent; const aFriendlyName: string);
const Noname = '<Noname>';
var compname: string;
begin
  if (anObject=NIL) then begin
    if (aFaultyComponent<>NIL)
      then compname := aFaultyComponent.Name
      else compname := Noname;

    if (aFaultyComponent.Owner<>NIL)
      then compname := aFaultyComponent.Owner.Name+'.'+compname
      else compname := Noname+'.'+compname;

    raise EHYRequiredPropertyNotAssigned.CreateFmt(msg_RequiredPropertyNotAssigned, [aFriendlyName, compname]);
  end;
end;

function GetSubComponentCountByClass(aOwner: TComponent; aClassType: TClass): integer;
var i: integer;
begin
  result := 0;
  for i := 0 to (aOwner.ComponentCount-1) do
    if (aOwner.Components[i] is aClassType)
      then Inc(result);
end;

function GetSubComponentByClass(aOwner: TComponent; anIndex: integer; aClassType: TClass): TComponent;
var cnt, i: integer;
begin
  cnt := -1;
  for i := 0 to (aOwner.ComponentCount-1) do
    if (aOwner.Components[i] is aClassType) then begin
      Inc(cnt);
      if (cnt=anIndex) then begin
        result := aOwner.Components[i];
        Exit;
      end;
    end;

  raise EHYException.CreateFmt(msg_IndexOutOfBounds, [anIndex]);
end;

procedure CheckOwnerIsForm(aOwner: TComponent);
begin
  if (aOwner=NIL) or not (aOwner is TForm) then raise EHYOwnerMustBeForm.Create(msg_OwnerMustBeForm);
end;

procedure CopyBitmapToItem(const anItem: IInterface; anImageList: TCustomImageList; anImageIndex: integer);
var imgintf: IHYImage;
begin
  if not Supports(anItem, IHYImage, imgintf) then Exit;

  if Assigned(anImageList) and (anImageIndex>=0)
    then anImageList.GetBitmap(anImageIndex, imgintf.Image);
end;

procedure CopyBitmapToItem(const anItem: IInterface; anAction: TAction);
begin
  if Assigned(anAction.ActionList.Images) and (anAction.ImageIndex>=0)
    then CopyBitmapToItem(anItem, anAction.ActionList.Images, anAction.ImageIndex);
end;

{ THYUpdateableController }
constructor THYUpdateableController.Create(aOwner: TComponent);
begin
  inherited;

  fUpdateLists := TStringList.Create;
  fUpdateLists.Duplicates := dupError;
  fUpdateLists.Sorted := TRUE;
end;

destructor THYUpdateableController.Destroy;
begin
  FreeAndNIL(fUpdateLists);

  inherited;
end;

procedure THYUpdateableController.BeginUpdate(const aGUID: TGUID);
var idx: integer;
    s: string;
begin
  if GetIsUpdating then raise Exception.Create(msg_AlreadyUpdating);

  s := GUIDToString(aGUID);

  idx := fUpdateLists.IndexOf(s);
  if (idx<=0) then idx := fUpdateLists.Add(s);

  fCurrentUpdateList := TInterfaceList.Create;
  fUpdateLists.Objects[idx] := fCurrentUpdateList;
end;

function THYUpdateableController.GetUpdateList(const aGUID: TGUID; out anIndex: integer; Silent: boolean): TInterfaceList;
var s: string;
begin
  result := NIL;
  s := GUIDToString(aGUID);

  anIndex := fUpdateLists.IndexOf(s);
  if (anIndex>=0)
    then result := fUpdateLists.Objects[anIndex] as TInterfaceList

  else if not Silent
    then raise Exception.CreateFmt(msg_UnknownUpdateList, [s]);
end;

procedure THYUpdateableController.DeleteUpdates(const aGUID: TGUID);
var list: TInterfaceList;
    objref: IHYObjectReference;
    idx, i: integer;
begin
  list := GetUpdateList(aGUID, idx, FALSE);
  try
    for i := (list.Count-1) downto 0 do begin
      objref := (list[i] as IHYObjectReference);
      objref.DestroyObject;
      list.Delete(i);
    end;
  finally
    FreeAndNIL(list);
    fUpdateLists.Delete(idx);
  end;
end;

procedure THYUpdateableController.EndUpdate(const aGUID: TGUID);
begin
  fCurrentUpdateList := NIL;
end;

function THYUpdateableController.GetIsUpdating: boolean;
begin
  result := fCurrentUpdateList<>NIL
end;

function THYUpdateableController.GetUpdateCount(
  const aGUID: TGUID): integer;
var idx: integer;
    list: TInterfaceList;
begin
  result := -1;
  list := GetUpdateList(aGUID, idx, TRUE);
  if (list<>NIL) then result := list.Count
end;

procedure THYUpdateableController.AddReference(const anItem: IHYObjectReference);
begin
  if not GetIsUpdating
    then raise EHYException.Create(msg_BeginUpdateHasNotBeenCalled);

  fCurrentUpdateList.Add(anItem);
end;

{ THYBaseMenuController }

constructor THYBaseMenuController.Create(aOwner: TComponent);
begin
  CheckOwnerIsForm(aOwner);

  inherited;
end;

destructor THYBaseMenuController.Destroy;
begin

  inherited;
end;

function THYBaseMenuController.GetItems: IHYMenuItem;
begin
  result := DoGetItems;
end;

{ THYBaseToolbarController }

constructor THYBaseToolbarController.Create(aOwner: TComponent);
begin
  CheckOwnerIsForm(aOwner);

  inherited;
end;

destructor THYBaseToolbarController.Destroy;
begin
  inherited;
end;

function THYBaseToolbarController.Add(const aName: string): IHYToolbar;
begin
  if (GetCount>0)
    then result := Insert(aName, GetCount)
    else result := Insert(aName, 0)
end;

function THYBaseToolbarController.GetCount: integer;
begin
  result := DoGetCount
end;

function THYBaseToolbarController.GetItems(Index: integer): IHYToolbar;
begin
  result := DoGetItems(Index)
end;

function THYBaseToolbarController.Insert(const aName: string; anIndex: integer): IHYToolbar;
begin
  result := DoInsert(aName, anIndex);

  if GetIsUpdating
    then AddReference(result);
end;

function THYBaseToolbarController.GetSupportsMultipleBars: boolean;
begin
  result := TRUE;
end;

{ THYObjectReference }

constructor THYObjectReference.Create(anObject: TObject;
  OwnsObject: boolean = FALSE);
begin
  inherited Create;

  if (anObject=NIL) then raise EHYException.Create(msg_InvalidReference);
  fRefObject := anObject;
  fOwnsObject := OwnsObject;
end;

destructor THYObjectReference.Destroy;
begin
  if fOwnsObject then DestroyObject;
  inherited;
end;

procedure THYObjectReference.DestroyObject;
begin
  FreeAndNIL(fRefObject);
end;

function THYObjectReference.GetProperty(const aName: string): variant;
begin
  result := GetPropValue(fRefObject, aName, FALSE);
end;

function THYObjectReference.GetRefObject: TObject;
begin
  result := fRefObject;
end;

procedure THYObjectReference.SetProperty(const aName: string;
  const aPropertyValue: variant);
begin
  SetPropValue(fRefObject, aName, aPropertyValue);
end;

{ THYControl }

const
  nme_Caption = 'Caption';
  nme_Action  = 'Action';

constructor THYControl.Create(anObject: TObject;
  aController: THYBaseController);
begin
  inherited Create(anObject, FALSE);

  if (aController=NIL) then raise EHYException.Create(msg_InvalidReferenceToController);

  fController := aController;
end;

function THYControl.GetAction: TBasicAction;
begin
  result := TBasicAction(GetObjectProp(GetRefObject, nme_Action))
end;

function THYControl.GetCaption: string;
begin
  result := GetStrProp(GetRefObject, nme_Caption)
end;

function THYControl.GetIndex: integer;
begin
  result := DoGetIndex;
end;

procedure THYControl.SetAction(Value: TBasicAction);
begin
  SetObjectProp(GetRefObject, nme_Action, Value);
end;

procedure THYControl.SetCaption(const Value: string);
begin
  SetStrProp(GetRefObject, nme_Caption, Value);
end;

{ THYBaseMenuItem }
constructor THYBaseMenuItem.Create(anObject: TObject;
  aController: THYBaseMenuController);
begin
  inherited Create(anObject, aController);
end;

procedure THYBaseMenuItem.Delete(Index: integer);
begin
  DoDelete(Index);
end;

function THYBaseMenuItem.DoGetCount: integer;
begin
  result := GetProperty('Count');
end;

function THYBaseMenuItem.FindMenuItem(const aCaption: string): IHYMenuItem;
var i: integer;
    item: IHYMenuItem;
    s: string;
begin
  result := NIL;
  s := NormalizeCaption(aCaption);

  for i := 0 to GetCount-1 do begin
    item := GetItems(i);
    if SameText(NormalizeCaption(item.Caption), s) then begin
      result := item;
      Exit;
    end;
  end;
end;

function THYBaseMenuItem.GetCount: integer;
begin
  result := DoGetCount;
end;

function THYBaseMenuItem.GetItems(Index: integer): IHYMenuItem;
begin
  result := DoGetItems(Index);
end;

function THYBaseMenuItem.AddMenu(const aCaption: string): IHYMenuItem;
begin
  if (GetCount>0)
    then result := InsertMenu(GetCount, aCaption)
    else result := InsertMenu(0, aCaption);
end;

function THYBaseMenuItem.InsertMenu(anIndex: integer;
  const aCaption: string): IHYMenuItem;
begin
  // Main submenu insert method. They all pass through here
  result := DoInsertMenu(anIndex, aCaption);

  if fController.GetIsUpdating
    then fController.AddReference(result);
end;

function THYBaseMenuItem.Insert(anIndex: integer; anAction: TBasicAction): IHYMenuItem;
begin
  // Main insert method. They all pass through here
  result := DoInsert(anIndex, anAction);

  if fController.GetIsUpdating
    then fController.AddReference(result);
end;

function THYBaseMenuItem.Add(anAction: TBasicAction): IHYMenuItem;
begin
  if (GetCount>0)
    then result := Insert(GetCount, anAction)
    else result := Insert(0, anAction);
end;

function THYBaseMenuItem.Add(const aCaption: string): IHYMenuItem;
begin
  result := Add(NIL);
  result.Caption := aCaption
end;

function THYBaseMenuItem.Insert(anIndex: integer;
  const aCaption: string): IHYMenuItem;
begin
  result := Insert(anIndex, NIL);
  result.Caption := aCaption;
end;

function THYBaseMenuItem.MenuItemByCaption(
  const aCaption: string): IHYMenuItem;
begin
  result := FindMenuItem(aCaption);
  if (result=NIL) then raise EHYException.CreateFmt(msg_CannotFindMenuItem, [aCaption]);
end;

function THYBaseMenuItem.GetController: THYBaseMenuController;
begin
  result := THYBaseMenuController(inherited Controller);
end;

function THYBaseMenuItem.AddSeparator: IHYMenuItem;
begin
  if (GetCount>0)
    then result := InsertSeparator(GetCount)
    else result := InsertSeparator(0);
end;

function THYBaseMenuItem.InsertSeparator(anIndex: integer): IHYMenuItem;
begin
  result := DoInsertSeparator(anIndex)
end;

{ THYBaseToolbar }
constructor THYBaseToolbar.Create(anObject: TObject;
  aController: THYBaseToolbarController);
begin
  inherited Create(anObject, FALSE);

  if (aController=NIL) then raise EHYException.Create(msg_InvalidReferenceToController);

  fController := aController;
end;

function THYBaseToolbar.GetCount: integer;
begin
  result := DoGetCount;
end;

function THYBaseToolbar.GetItems(Index: integer): IHYToolbarItem;
begin
  result := DoGetItems(Index);
end;

function THYBaseToolbar.Insert(anIndex: integer; anAction: TBasicAction): IHYToolbarItem;
begin
  // This is done to ensure that all component set behave simiarily.
  // Some components (i.e. DevX ones) require a call to LockUpdate (bool) in order
  // to be painted correctly. This ensures that also those that don't require a call to
  // BeginUpdate.

  if not GetIsModifying then
    raise EHYException.Create(msg_BeginModifyNotCalled);

  result := DoInsert(anIndex, anAction);

  if Controller.GetIsUpdating then
    Controller.AddReference(result);
end;

function THYBaseToolbar.Add(anAction: TBasicAction): IHYToolbarItem;
begin
  if (GetCount > 0) then
    result := Insert(GetCount, anAction)
  else
    result := Insert(0, anAction)
end;

procedure THYBaseToolbar.AddSeparator;
begin
  if (GetCount > 0) then
    InsertSeparator(GetCount)
  else
    InsertSeparator(0);
end;

procedure THYBaseToolbar.InsertSeparator(anIndex: integer);
begin
  DoInsertSeparator(anIndex)
end;

procedure THYBaseToolbar.BeginModify;
begin
  fModifying := TRUE;
end;

procedure THYBaseToolbar.EndModify;
begin
  fModifying := FALSE;
end;

function THYBaseToolbar.GetIsModifying: boolean;
begin
  result := fModifying;
end;

function THYBaseToolbar.GetDockable: boolean;
begin
  result := TRUE;
end;

{ THYBaseToolbarItem }

constructor THYBaseToolbarItem.Create(anObject: TObject;
  aController: THYBaseToolbarController);
begin
  inherited Create(anObject, aController);
end;

function THYBaseToolbarItem.GetController: THYBaseToolbarController;
begin
  result := THYBaseToolbarController(inherited Controller);
end;

end.
