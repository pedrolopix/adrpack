unit uHYPluginControlsRepository;

{$INCLUDE Hydra.inc}

interface

uses
  {$IFDEF DELPHI5}uHYD5Helpers,{$ENDIF}
  {$IFDEF DELPHI6UP}XMLIntf, XMLDoc, Variants, {$ENDIF}
  {$IFDEF LINUX}QActnList, QMenus, QImgList, {$ENDIF}
  {$IFDEF WIN32}ActnList, Menus, ImgList, {$ENDIF}
  SysUtils, Classes, Dialogs, Graphics, uHYIntf, uHYUserInterface;

type
  { Fordwards }
  THYPluginControlsRepository = class;
  THYMenuItemDefList = class;
  THYRepositoryCollection = class;

  { THYRepositoryCollectionItem }
  THYRepositoryCollectionItem = class(TCollectionItem)
  private
    function GetCollection: THYRepositoryCollection;

  public
    constructor Create(aCollection: TCollection); override;

    property Collection: THYRepositoryCollection read GetCollection;

  end;

  { THYActionItemDef }
  THYActionItemDef = class(THYRepositoryCollectionItem)
  private
    fAction: TBasicAction;

  protected
    procedure SetAction(const Value: TBasicAction); virtual;

  public
    procedure Assign(Source: TPersistent); override;
  
  published
    property Action: TBasicAction read fAction write SetAction;

  end;

  THYActionItemDefClass = class of THYActionItemDef;

  { THYRepositoryCollection }
  THYRepositoryCollection = class(TCollection)
  private
    fRepository: THYPluginControlsRepository;

  protected
    function GetOwner: TPersistent; override;

  public
    constructor Create(aRepository: THYPluginControlsRepository; anItemType: TCollectionItemClass); reintroduce;

    property Repository: THYPluginControlsRepository read fRepository;
  end;

  { Misc }
  THYMenuItemDefType = (midMenuItem, midSubMenu, midSeparator);

  { THYMenuItemDef }
  THYMenuPositioning = (mpNone, mpLeftOf, mpRightOf);

  THYMenuItemDef = class(THYActionItemDef)
  private
    fItems: THYMenuItemDefList;
    fCaption: string;
    fItemType: THYMenuItemDefType;
    fReferenceCaption: string;
    fReferencePositioning: THYMenuPositioning;

    function GetItems: THYMenuItemDefList;
    procedure SetItems(const Value: THYMenuItemDefList);
    procedure SetCaption(const Value: string);
    procedure SetItemType(const Value: THYMenuItemDefType);
    function GetReferenceCaptionStored: Boolean;

  protected
    procedure SetAction(const Value: TBasicAction); override;

  public
    constructor Create(aCollection: TCollection); override;
    destructor Destroy; override;

    procedure Assign(Source: TPersistent); override;
  published
    property Items: THYMenuItemDefList read GetItems write SetItems;
    property Caption: string read fCaption write SetCaption;
    property ItemType: THYMenuItemDefType read fItemType write SetItemType;
    property ReferencePositioning: THYMenuPositioning read fReferencePositioning write fReferencePositioning;
    property ReferenceCaption: string read fReferenceCaption write fReferenceCaption stored GetReferenceCaptionStored;
  end;

  { THYMenuItemDefList }
  THYMenuItemDefList = class(THYRepositoryCollection)
  private
    function GetItems(Index: integer): THYMenuItemDef;
    procedure SetItems(Index: integer; const Value: THYMenuItemDef);

  protected

  public
    constructor Create(aRepository: THYPluginControlsRepository); reintroduce;

    function Insert(Index: integer): THYMenuItemDef; reintroduce;
    function Add: THYMenuItemDef; reintroduce;

    property Items[Index: integer]: THYMenuItemDef read GetItems write SetItems; default;
  end;

  { THYToolbarItemDef }
  THYToolbarItemDef = class(THYActionItemDef)
  private
  protected
  public
  end;

  { THYToolbarItemDefList }
  THYToolbarItemDefList = class(THYRepositoryCollection)
  private
    function GetItems(Index: integer): THYToolbarItemDef;
    procedure SetItems(Index: integer; const Value: THYToolbarItemDef);

  protected
  public
    constructor Create(aRepository: THYPluginControlsRepository); reintroduce;

    function Add: THYToolbarItemDef; reintroduce;
    function Insert(Index: integer): THYToolbarItemDef; reintroduce;

    property Items[Index: integer]: THYToolbarItemDef read GetItems write SetItems; default;
  end;

  { THYToolbarDef }
  THYToolbarDef = class(THYRepositoryCollectionItem)
  private
    fItems: THYToolbarItemDefList;
    fName: string;
    fLeft: integer;
    fTop: integer;
    fRow: integer;
    procedure SetItems(const Value: THYToolbarItemDefList);

  public
    constructor Create(aCollection: TCollection); override;
    destructor Destroy; override;

    procedure Assign(Source: TPersistent); override;
  published
    property Name: string read fName write fName;
    property Items: THYToolbarItemDefList read fItems write SetItems;
    property Row: integer read fRow write fRow;
    property Left: integer read fLeft write fLeft;
    property Top: integer read fTop write fTop;
  end;

  { THYToolbarDefList }
  THYToolbarDefList = class(THYRepositoryCollection)
  private
    function GetItems(Index: integer): THYToolbarDef;
    procedure SetItems(Index: integer; const Value: THYToolbarDef);

  protected
  public
    constructor Create(aRepository: THYPluginControlsRepository); reintroduce;

    function Add: THYToolbarDef; reintroduce;
    function Insert(Index: integer): THYToolbarDef; reintroduce;

    property Items[Index: integer]: THYToolbarDef read GetItems write SetItems; default;
  end;

  { THYPluginControlsRepository }
  THYMergeControlOption = (mcoMenuItems, mcoToolbars);
  THYMergeControlOptions = set of THYMergeControlOption;

  THYOnMergeEvent = procedure(Sender: THYPluginControlsRepository; const aHost: IHYHost; const anUpdateID: TGUID) of object;

  THYPluginControlsRepository = class(TComponent)
  private
    fMenuItems: THYMenuItemDefList;
    fToolbars: THYToolbarDefList;
    fMergeOptions: THYMergeControlOptions;
    fMenuUpdateID: TGUID;
    fToolbarUpdateID: TGUID;
    fActions: TActionList;
    fOnBeforeMergeMenuItems: THYOnMergeEvent;
    fOnAfterMergeMenuItems: THYOnMergeEvent;
    fOnBeforeUnMergeMenuItems: THYOnMergeEvent;
    fOnAfterUnMergeMenuItems: THYOnMergeEvent;
    fOnAfterUnMergeToolbars: THYOnMergeEvent;
    fOnBeforeMergeToolbars: THYOnMergeEvent;
    fOnBeforeUnMergeToolbars: THYOnMergeEvent;
    fOnAfterMergeToolbars: THYOnMergeEvent;

    procedure SetMenuItems(const Value: THYMenuItemDefList);
    procedure SetToolbars(const Value: THYToolbarDefList);
    procedure SetActions(const Value: TActionList);
    function GetActionListImages: TCustomImageList;

    function LoadActions(aNode: IXMLNode): TAction;
    function LoadMenuItems(aNode: IXMLNode; aMenuItems: THYMenuItemDefList): THYMenuItemDef;
    function LoadToolbarItems(aNode: IXMLNode; aToolbarItems: THYToolbarItemDefList): THYToolbarItemDef;
    function LoadToolbars(aNode: IXMLNode): THYToolbarDef;

    function SaveActions(aNode: IXMLNode): IXMLNode;
    function SaveMenuItems(aNode: IXMLNode; aMenuItems: THYMenuItemDefList): IXMLNode;
    function SaveToolbarItems(aNode: IXMLNode; aToolbarItems: THYToolbarItemDefList): IXMLNode;
    function SaveToolbars(aNode: IXMLNode): IXMLNode;

    function FindAction(aName: string): TBasicAction;

  protected
    procedure MergeMenuItems(const aHost: IHYHost); virtual;
    procedure UnMergeMenuItems(const aHost: IHYHost); virtual;
    procedure MergeToolbars(const aHost: IHYHost); virtual;
    procedure UnMergeToolbars(const aHost: IHYHost); virtual;

  public
    constructor Create(aOwner: TComponent); override;
    destructor Destroy; override;

    procedure Merge(const aHost: IHYHost);
    procedure UnMerge(const aHost: IHYHost);

    procedure SaveToStream(aStream: TStream);
    procedure LoadFromStream(aStream: TStream);
    procedure LoadFromString(aString: String);

    property MenuUpdateID: TGUID read fMenuUpdateID;
    property ToolbarUpdateID: TGUID read fToolbarUpdateID;

    property ActionListImages: TCustomImageList read GetActionListImages;
  published
    property MergeOptions: THYMergeControlOptions read fMergeOptions write fMergeOptions;

    property MenuItems: THYMenuItemDefList read fMenuItems write SetMenuItems;
    property Toolbars: THYToolbarDefList read fToolbars write SetToolbars;

    property Actions: TActionList read fActions write SetActions;

    property OnBeforeMergeMenuItems: THYOnMergeEvent read fOnBeforeMergeMenuItems write fOnBeforeMergeMenuItems;
    property OnAfterMergeMenuItems: THYOnMergeEvent read fOnAfterMergeMenuItems write fOnAfterMergeMenuItems;
    property OnBeforeUnMergeMenuItems: THYOnMergeEvent read fOnBeforeUnMergeMenuItems write fOnBeforeUnMergeMenuItems;
    property OnAfterUnMergeMenuItems: THYOnMergeEvent read fOnAfterUnMergeMenuItems write fOnAfterUnMergeMenuItems;

    property OnBeforeMergeToolbars: THYOnMergeEvent read fOnBeforeMergeToolbars write fOnBeforeMergeToolbars;
    property OnAfterMergeToolbars: THYOnMergeEvent read fOnAfterMergeToolbars write fOnAfterMergeToolbars;
    property OnBeforeUnMergeToolbars: THYOnMergeEvent read fOnBeforeUnMergeToolbars write fOnBeforeUnMergeToolbars;
    property OnAfterUnMergeToolbars: THYOnMergeEvent read fOnAfterUnMergeToolbars write fOnAfterUnMergeToolbars;
  end;

implementation

uses
  uHYConsts;

{ THYMenuItemDefList }
function THYMenuItemDefList.GetItems(Index: integer): THYMenuItemDef;
begin
  result :=  THYMenuItemDef(inherited Items[Index])
end;

function THYMenuItemDefList.Add: THYMenuItemDef;
begin
  result := THYMenuItemDef(inherited Add);
end;

function THYMenuItemDefList.Insert(Index: integer): THYMenuItemDef;
begin
  result := THYMenuItemDef(inherited Insert(Index));
end;

procedure THYMenuItemDefList.SetItems(Index: integer; const Value: THYMenuItemDef);
begin
  Items[Index].Assign(Value);
end;

constructor THYMenuItemDefList.Create(aRepository: THYPluginControlsRepository);
begin
  inherited Create(aRepository, THYMenuItemDef);
end;

{ THYPluginControlsRepository }

constructor THYPluginControlsRepository.Create(aOwner: TComponent);
begin
  fMergeOptions := [mcoMenuItems, mcoToolbars];

  inherited;

  CreateGUID(fToolbarUpdateID);
  CreateGUID(fMenuUpdateID);
  
  fToolbars := THYToolbarDefList.Create(Self);
  fMenuItems := THYMenuItemDefList.Create(Self);
end;

destructor THYPluginControlsRepository.Destroy;
begin
  inherited;

  FreeAndNIL(fToolbars);
  FreeAndNIL(fMenuItems);
end;

function THYPluginControlsRepository.GetActionListImages: TCustomImageList;
begin
  result := NIL;
  if (Actions<>NIL) then result := Actions.Images;
end;

procedure THYPluginControlsRepository.Merge(const aHost: IHYHost);
begin
  if (mcoMenuItems in MergeOptions) then
    MergeMenuItems(aHost);

  if (mcoToolbars in MergeOptions) then 
    MergeToolbars(aHost);
end;

procedure THYPluginControlsRepository.UnMerge(const aHost: IHYHost);
begin
  if (mcoMenuItems in MergeOptions) then
    UnMergeMenuItems(aHost);

  if (mcoToolbars in MergeOptions) then
    UnMergeToolbars(aHost);
end;

procedure THYPluginControlsRepository.MergeMenuItems(const aHost: IHYHost);

  procedure BuildMenu(const aParent: IHYMenuItem; aMenuItemDef: THYMenuItemDef; anIndex: integer);
  var newmenuitem: IHYMenuItem;
      subimages: IHYSubImageList;
      img: IHYImage;
      i: integer;
  begin
    case aMenuItemDef.ItemType of
      midMenuItem: begin
        if (anIndex>=0) then
          newmenuitem := aParent.Insert(anIndex, aMenuItemDef.Action)
        else
          newmenuitem := aParent.Add(aMenuItemDef.Action);

        if (ActionListImages<>NIL) and Supports(newmenuitem, IHYImage, img) then
          if (TAction(aMenuItemDef.Action).ImageIndex>=0) then begin
            img.Image.PixelFormat := pf24bit;
            img.Image.Canvas.Brush.Color := img.Image.TransparentColor;
            ActionListImages.GetBitmap(TAction(aMenuItemDef.Action).ImageIndex, img.Image);
          end;
      end;
      midSubMenu: begin
        if (anIndex>=0) then
          newmenuitem := aParent.InsertMenu(anIndex, aMenuItemDef.Caption)
        else
          newmenuitem := aParent.AddMenu(aMenuItemDef.Caption);

        // Adds the image list for controls such as VCL and TB2K
        if (ActionListImages<>NIL) and Supports(newmenuitem, IHYSubImageList, subimages) then
          subimages.Images := ActionListImages;

        for i := 0 to (aMenuItemDef.Items.Count-1) do
          BuildMenu(newmenuitem, aMenuItemDef.Items[i], -1);
      end;
      midSeparator: begin
      end;
    end;
  end;

var idx, i: integer;
    refmenu: IHYMenuItem;
begin
  if (aHost.MenuController=NIL) then Exit;

  with (aHost.MenuController as IHYMenuController) do try
    BeginUpdate(fMenuUpdateID);

    if Assigned(fOnBeforeMergeMenuItems) then fOnBeforeMergeMenuItems(Self, aHost, fMenuUpdateID);

    for i := 0 to (MenuItems.Count-1) do begin
      idx := -1;
      
      if (MenuItems[i].ReferencePositioning<>mpNone) then begin
        refmenu := Items.FindMenuItem(MenuItems[i].ReferenceCaption);
        if (refmenu<>NIL) then
          case MenuItems[i].ReferencePositioning of
            mpLeftOf:
              idx := refmenu.Index;
            mpRightOf:
              idx := refmenu.Index + 1;
          end;
      end;

      BuildMenu(Items, MenuItems[i], idx);
    end;

    if Assigned(fOnAfterMergeMenuItems) then fOnAfterMergeMenuItems(Self, aHost, fMenuUpdateID);

  finally
    EndUpdate(fMenuUpdateID);
  end;
end;

procedure THYPluginControlsRepository.MergeToolbars(const aHost: IHYHost);
var x, i: integer;
    bar: IHYToolbar;
    item: IHYToolbarItem;
    subimages: IHYSubImageList;
    img: IHYImage;
begin
  if (aHost.ToolbarController=NIL) then Exit;

  with aHost.ToolbarController do try
    BeginUpdate(fToolbarUpdateID);

    if Assigned(fOnBeforeMergeToolbars) then fOnBeforeMergeToolbars(Self, aHost, fToolbarUpdateID);

    for x := 0 to (Toolbars.Count-1) do begin
      bar := Add(Toolbars[x].Name);

      // Adds image list for components like VCL and TB2K
      if Supports(bar, IHYSubImageList, subimages) then
        subimages.Images := Toolbars[x].Collection.Repository.ActionListImages;

      bar.BeginModify;
      try
        for i := 0 to (Toolbars[x].Items.Count-1) do begin
          item := bar.Add(Toolbars[x].Items[i].Action);

          if (ActionListImages<>NIL) and Supports(item, IHYImage, img) then
            if (TAction(Toolbars[x].Items[i].Action).ImageIndex>=0) then begin
              img.Image.PixelFormat := pf24bit;
              img.Image.Canvas.Brush.Color := img.Image.TransparentColor;
              ActionListImages.GetBitmap(TAction(Toolbars[x].Items[i].Action).ImageIndex, img.Image);
            end;
        end;
      finally
        bar.EndModify;
      end;
    end;

    if Assigned(fOnBeforeUnMergeToolbars) then
      fOnBeforeUnMergeToolbars(Self, aHost, fToolbarUpdateID);

  finally
    EndUpdate(fToolbarUpdateID);
  end;
end;

procedure THYPluginControlsRepository.SetActions(const Value: TActionList);
begin
  fActions := Value;

  if (fActions<>NIL) then
    fActions.FreeNotification(Self);
end;

procedure THYPluginControlsRepository.SetMenuItems(const Value: THYMenuItemDefList);
begin
  fMenuItems.Assign(Value);
end;

procedure THYPluginControlsRepository.SetToolbars(
  const Value: THYToolbarDefList);
begin
  fToolbars.Assign(Value);
end;

procedure THYPluginControlsRepository.UnMergeMenuItems(
  const aHost: IHYHost);
begin
  if (aHost.MenuController=NIL) then Exit;

  aHost.MenuController.DeleteUpdates(fMenuUpdateID);
end;

procedure THYPluginControlsRepository.UnMergeToolbars(
  const aHost: IHYHost);
begin
  if (aHost.ToolbarController=NIL) then Exit;

  aHost.ToolbarController.DeleteUpdates(fToolbarUpdateID);
end;

procedure THYPluginControlsRepository.LoadFromString(aString: String);
var
  lStream: TStream;
begin
  lStream := TStringStream.Create(aString);
  try
    LoadFromStream(lStream);
  finally
    FreeAndnil(lStream);
  end;
end;

procedure THYPluginControlsRepository.LoadFromStream(aStream: TStream);
var
  doc: IXMLDocument;
  root: IXMLNode;
begin
  MenuItems.Clear;
  Toolbars.Clear;
  doc := TXMLDocument.Create(nil);
  doc.LoadFromStream(aStream);
  root := doc.ChildNodes.FindNode('hydra');
  LoadActions(root.ChildNodes.FindNode('actions'));
  LoadToolbars(root);
end;

procedure THYPluginControlsRepository.SaveToStream(aStream: TStream);
var
  doc: IXMLDocument;
  root: IXMLNode;
begin
  doc := TXMLDocument.Create(nil);
  doc.Active := True;
  root := doc.AddChild('hydra');
  SaveActions(root.AddChild('actions'));
  SaveToolbars(root);
  doc.SaveToStream(aStream);
end;

function THYPluginControlsRepository.LoadActions(aNode: IXMLNode): TAction;
var
  i: Integer;
begin
  Result := nil;
  if aNode = nil then Exit;
  if aNode.HasChildNodes then
    with aNode.ChildNodes do
    for i := 0 to Count - 1 do
      if Get(i).NodeName = 'action' then begin
        Result := TAction.Create(Owner);
        Result.ActionList := Actions;
        Result.Name := Get(i).Attributes['name'];
        Result.Caption := Get(i).Attributes['caption'];
        Result.ImageIndex := Get(i).Attributes['image'];
      end;
end;

function THYPluginControlsRepository.LoadMenuItems(aNode: IXMLNode;
  aMenuItems: THYMenuItemDefList): THYMenuItemDef;
var
  i: Integer;
begin
  Result := nil;
  if aNode = nil then Exit;
  if aNode.HasChildNodes then
    with aNode.ChildNodes do
      for i := 0 to Count - 1 do
        if (Get(i).NodeName = 'item') or (Get(i).NodeName = 'menu') then begin
          Result := aMenuItems.Add;
          if not VarIsNull(Get(i).Attributes['caption']) then
            Result.Caption := Get(i).Attributes['caption'];
          if not VarIsNull(Get(i).Attributes['action']) then
            Result.Action := FindAction(Get(i).Attributes['action']);
          LoadMenuItems(Get(i), Result.Items);
        end;
end;

function THYPluginControlsRepository.LoadToolbarItems(aNode: IXMLNode;
  aToolbarItems: THYToolbarItemDefList): THYToolbarItemDef;
var
  i: Integer;
begin
  Result := nil;
  if aToolbarItems = nil then Exit;
  if aNode.HasChildNodes then
    with aNode.ChildNodes do
      for i := 0 to Count - 1 do
        if Get(i).NodeName = 'item' then begin
          Result := aToolbarItems.Add;
          if not VarIsNull(Get(i).Attributes['action']) then
            Result.Action := FindAction(Get(i).Attributes['action']);
        end;
end;

function THYPluginControlsRepository.LoadToolbars(aNode: IXMLNode): THYToolbarDef;
var
  i: Integer;
begin
  Result := nil;
  if aNode = nil then Exit;
  if aNode.HasChildNodes then
    with aNode.ChildNodes do
      for i := 0 to Count - 1 do
        if Get(i).NodeName = 'toolbar' then begin
          Result := Toolbars.Add;
          Result.Name := Get(i).Attributes['name'];
          LoadToolbarItems(Get(i), Result.Items);
        end
        else if Get(i).NodeName = 'menubar' then begin
          LoadMenuItems(Get(i), MenuItems);
        end
end;

function THYPluginControlsRepository.SaveActions(aNode: IXMLNode): IXMLNode;
var
  i: Integer;
begin
  if (aNode = nil) or not Assigned(Actions) then Exit;
  for i := 0 to Actions.ActionCount - 1 do
    with TAction(Actions.Actions[i]) do begin
      Result := aNode.AddChild('action');
      Result.Attributes['name'] := Name;
      Result.Attributes['caption'] := Caption;
      Result.Attributes['image'] := ImageIndex;
    end;
end;

function THYPluginControlsRepository.SaveMenuItems(aNode: IXMLNode;
  aMenuItems: THYMenuItemDefList): IXMLNode;
var
  i: Integer;
  newitem: IXMLNode;
begin
  Result := aNode;
  if (aNode = nil) or not Assigned(aMenuItems) then Exit;
  for i := 0 to aMenuItems.Count - 1 do
    with aMenuItems.Items[i] do
      if Items.Count > 0 then begin
        newitem := aNode.AddChild('menu');
        newitem.Attributes['name'] := Caption;
        SaveMenuItems(newitem, Items);
      end
      else begin
        newitem := aNode.AddChild('item');
        newitem.Attributes['name'] := Caption;
        if Action <> nil then
          newitem.Attributes['action'] := Action.Name;
      end;
end;

function THYPluginControlsRepository.SaveToolbarItems(aNode: IXMLNode;
  aToolbarItems: THYToolbarItemDefList): IXMLNode;
var
  i: Integer;
begin
  if (aToolbarItems = nil) or not Assigned(aToolbarItems) then Exit;
  for i := 0 to aToolbarItems.Count - 1 do
    with aToolbarItems.Items[i] do begin
      Result := aNode.AddChild('item');
      if Action <> nil then
        Result.Attributes['action'] := Action.Name;
    end;
end;

function THYPluginControlsRepository.SaveToolbars(aNode: IXMLNode): IXMLNode;
var
  i: Integer;
begin
  if (aNode = nil) or not Assigned(Toolbars) then Exit;
  SaveMenuItems(aNode.AddChild('menubar'), MenuItems).Attributes['name'] := 'Main Menu';
  for i := 0 to Toolbars.Count - 1 do
    with Toolbars.Items[i] do begin
      Result := aNode.AddChild('toolbar');
      Result.Attributes['name'] := Name;
      if Items.Count > 0 then begin
        SaveToolbarItems(Result, Items);
      end
    end;
end;

function THYPluginControlsRepository.FindAction(aName: string): TBasicAction;
var
  i: Integer;
begin
  Result := nil;
  for i := 0 to Actions.ActionCount-1 do begin
    if Actions.Actions[i].Name = aName then begin
      Result := Actions.Actions[i];
      break;
    end;
  end;
end;

{ THYMenuItemDef }

procedure THYMenuItemDef.Assign(Source: TPersistent);
var
  src: THYMenuItemDef;
begin
  if Source is THYMenuItemDef then begin
    src := Source as THYMenuItemDef;
    Caption := src.Caption;
    Items.Assign(src.Items);
    ItemType := src.ItemType;
    ReferenceCaption := src.ReferenceCaption;
    ReferencePositioning := src.ReferencePositioning;
  end
  else begin
    inherited Assign(Source);
  end;
end;

constructor THYMenuItemDef.Create(aCollection: TCollection);
begin
  fReferenceCaption := cap_HelpMenu; // See uHYConsts.pas for localization
  fReferencePositioning := mpLeftOf;

  inherited;

  fItems := THYMenuItemDefList.Create(Collection.Repository);
end;

destructor THYMenuItemDef.Destroy;
begin
  FreeAndNIL(fItems);

  inherited;
end;

function THYMenuItemDef.GetItems: THYMenuItemDefList;
begin
  result := fItems;
end;

function THYMenuItemDef.GetReferenceCaptionStored: Boolean;
begin
  result := fReferenceCaption<>cap_HelpMenu
end;

procedure THYMenuItemDef.SetAction(const Value: TBasicAction);
begin
  fAction := Value;
  fItemType := midMenuItem;
  fCaption := '';
end;

procedure THYMenuItemDef.SetCaption(const Value: string);
begin
  fCaption := Value;
  fItemType := midSubMenu;
  fAction := NIL;
end;

procedure THYMenuItemDef.SetItems(const Value: THYMenuItemDefList);
begin
  fItems.Assign(Value);
end;

procedure THYMenuItemDef.SetItemType(const Value: THYMenuItemDefType);
begin
  fItemType := Value;
end;

{ THYActionItemDef }
procedure THYActionItemDef.Assign(Source: TPersistent);
begin
  if Source is THYActionItemDef then begin
    Action := THYActionItemDef(Source).Action;
  end
  else begin
    inherited Assign(Source);
  end;
end;

procedure THYActionItemDef.SetAction(const Value: TBasicAction);
begin
  fAction := Value;
end;

{ THYToolbarItemDefList }

function THYToolbarItemDefList.Add: THYToolbarItemDef;
begin
  result := THYToolbarItemDef(inherited Add);
end;

constructor THYToolbarItemDefList.Create(aRepository: THYPluginControlsRepository);
begin
  inherited Create(aRepository, THYToolbarItemDef);
end;

function THYToolbarItemDefList.GetItems(Index: integer): THYToolbarItemDef;
begin
  result := THYToolbarItemDef(inherited Items[Index])
end;

function THYToolbarItemDefList.Insert(Index: integer): THYToolbarItemDef;
begin
  result := THYToolbarItemDef(inherited Insert(Index));
end;

procedure THYToolbarItemDefList.SetItems(Index: integer;
  const Value: THYToolbarItemDef);
begin
  Items[Index].Assign(Value);
end;

{ THYToolbarDefList }

function THYToolbarDefList.Add: THYToolbarDef;
begin
  result := THYToolbarDef(inherited Add);
end;

constructor THYToolbarDefList.Create(aRepository: THYPluginControlsRepository);
begin
  inherited Create(aRepository, THYToolbarDef);
end;

function THYToolbarDefList.GetItems(Index: integer): THYToolbarDef;
begin
  result := THYToolbarDef(inherited Items[Index]);
end;

function THYToolbarDefList.Insert(Index: integer): THYToolbarDef;
begin
  result := THYToolbarDef(inherited Insert(Index));
end;

procedure THYToolbarDefList.SetItems(Index: integer;
  const Value: THYToolbarDef);
begin
  Items[Index].Assign(Value);
end;

{ THYToolbarDef }

procedure THYToolbarDef.Assign(Source: TPersistent);
var
  src: THYToolbarDef;
begin
  if Source is THYToolbarDef then begin
    src := Source as THYToolbarDef;
    Items.Assign(src.Items);
    Left := src.Left;
    Name := src.Name;
    Row := src.Row;
    Top := src.Top;
  end
  else begin
    inherited Assign(Source);
  end;
end;

constructor THYToolbarDef.Create(aCollection: TCollection);
begin
  fRow := 1;
  inherited;
  fItems := THYToolbarItemDefList.Create(Collection.Repository);
end;

destructor THYToolbarDef.Destroy;
begin
  FreeAndNIL(fItems);
  inherited;
end;

procedure THYToolbarDef.SetItems(const Value: THYToolbarItemDefList);
begin
  fItems.Assign(Value);
end;

{ THYRepositoryCollection }

constructor THYRepositoryCollection.Create(
  aRepository: THYPluginControlsRepository;
  anItemType: TCollectionItemClass);
begin
  inherited Create(anItemType);
  fRepository := aRepository;
end;

function THYRepositoryCollection.GetOwner: TPersistent;
begin
  Result := fRepository;
end;

{ THYRepositoryCollectionItem }

constructor THYRepositoryCollectionItem.Create(aCollection: TCollection);
begin
  if not (aCollection is THYRepositoryCollection) then
    raise EHYException.Create(msg_InvalidCollectionType);

  inherited;
end;

function THYRepositoryCollectionItem.GetCollection: THYRepositoryCollection;
begin
  result := THYRepositoryCollection(inherited Collection);
end;

end.

