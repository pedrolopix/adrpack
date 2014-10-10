unit uHYDXUI;

interface

uses
  Classes, SysUtils, Menus, ActnList, ComCtrls, dxBar, ImgList, Graphics,
  uHYIntf, uHYUserInterface, uHYConsts;

const
  prop_BarManager = 'BarManager';

type
  { THYDxItemWrapper }
  THYDxItemWrapper = class(THYBaseMenuItem, IHYImage)
  private
    fSourceLinks: TdxBarItemLinks;

    function GetBarItem: TdxBarItem;

  protected
    { Overrides }
    function DoGetItems(Index: integer): IHYMenuItem; override;
    function DoGetCount: integer; override;
    function DoInsert(anIndex: integer; anAction: TBasicAction): IHYMenuItem; override;
    function DoInsertMenu(anIndex: integer; const aCaption: string): IHYMenuItem; override;
    function DoInsertSeparator(anIndex: integer): IHYMenuItem; override;
    procedure DoDelete(Index: integer); override;

    function DoGetIndex: integer; override;

    function GetImages: TCustomImageList; override;
    procedure SetImages(Value : TCustomImageList); override;

    { IHYImage }
    function GetImage: TBitmap;

  public
    constructor Create(anItem: TdxBarItem; aSourceLinks: TdxBarItemLinks; aController: THYBaseMenuController); reintroduce;

    property BarItem: TdxBarItem read GetBarItem;
  end;

  { THYDxBarToItemWrapper }
  THYDxBarToItemWrapper = class(THYBaseMenuItem)
  private
    function GetBar: TdxBar;

  protected
    { Overrides }
    function DoGetItems(Index: integer): IHYMenuItem; override;
    function DoGetCount: integer; override;
    function DoInsert(anIndex: integer; anAction: TBasicAction): IHYMenuItem; override;
    function DoInsertMenu(anIndex: integer; const aCaption: string): IHYMenuItem; override;
    procedure DoDelete(Index: integer); override;
    function DoInsertSeparator(anIndex: integer): IHYMenuItem; override;
    function GetImages: TCustomImageList; override;
    procedure SetImages(Value : TCustomImageList); override;

    function DoGetIndex: integer; override;

  public
    constructor Create(anItem: TdxBar; aController: THYBaseMenuController); reintroduce;

    property Bar: TdxBar read GetBar;
  end;

  { THYDXMenuController }
  THYDXMenuController = class(THYBaseMenuController)
  private
    fBarManager: TdxBarManager;

    procedure SetBarManager(const Value: TdxBarManager);
  protected
    { Misc }
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;

    { Overrides }
    procedure BeginUpdate(const aGUID: TGUID); override;
    procedure EndUpdate(const aGUID: TGUID); override;
    procedure DeleteUpdates(const aGUID: TGUID); override;

    function DoGetItems: IHYMenuItem; override;

  public
  published
    property BarManager: TdxBarManager read fBarManager write SetBarManager;

  end;

  { THYDxToolbarItemWrapper }
  THYDxToolbarItemWrapper = class(THYBaseToolbarItem, IHYImage)
  private
    fSourceLinks: TdxBarItemLinks;

    function GetBarItem: TdxBarItem;
  protected
    { Overrides }
    function DoGetIndex: integer; override;

    { IHYImage }
    function GetImage: TBitmap;
    
  public
    constructor Create(aBarItem: TdxBarItem; aSourceLinks: TdxBarItemLinks; aController: THYBaseToolbarController); reintroduce;

    property BarItem: TdxBarItem read GetBarItem;
  end;

  { THYDXBarWrapper }
  THYDXBarWrapper = class(THYBaseToolbar)
  private
    function GetBar: TdxBar;
  protected
    { Overrides }
    function DoGetItems(Index: integer): IHYToolbarItem; override;
    function DoGetCount: integer; override;
    function DoInsert(anIndex: integer; anAction: TBasicAction): IHYToolbarItem; override;
    procedure DoInsertSeparator(anIndex: integer); override;
    procedure BeginModify; override;
    procedure EndModify; override;

    function GetRow: integer; override;
    procedure SetRow(Value: integer); override;
    function GetLeft: integer; override;
    procedure SetLeft(Value: integer); override;
    function GetTop: integer; override;
    procedure SetTop(Value: integer); override;
    function GetShowHint: boolean; override;
    procedure SetShowHint(Value: boolean); override;

  public
    constructor Create(aBar: TdxBar; aController: THYBaseToolbarController); reintroduce; virtual;

    property Bar: TdxBar read GetBar;
  end;

  { THYDXToolbarController }
  THYDXToolbarController = class(THYBaseToolbarController)
  private
    fBarManager: TdxBarManager;
    procedure SetBarManager(const Value: TdxBarManager);
  protected
    { Overrides }
    procedure BeginUpdate(const aGUID: TGUID); override;
    procedure EndUpdate(const aGUID: TGUID); override;
    procedure DeleteUpdates(const aGUID: TGUID); override;

    function DoGetItems(Index: integer): IHYToolbar; override;
    function DoGetCount: integer; override;
    function DoInsert(const aName: string; anIndex: integer): IHYToolbar; override;

    { Misc }
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;

  public
  published
    property BarManager: TdxBarManager read fBarManager write SetBarManager;

  end;

function CreateDXBar(BarManager: TdxBarManager;
  ACaption: string; ADockingStyle: TdxBarDockingStyle;
  ARow, ACol: Integer; Insert: Boolean; AVisible: Boolean): TdxBar;

procedure CopyActionBitmap(aControl: TdxBarItem; anAction: TAction);

implementation

function CreateDXBar(BarManager: TdxBarManager;
  ACaption: string; ADockingStyle: TdxBarDockingStyle;
  ARow, ACol: Integer; Insert: Boolean; AVisible: Boolean): TdxBar;
var
  xDockControl: TdxDockControl;
  Vertical: Boolean;
begin
  Result := BarManager.Bars.Add;
  with Result do begin
    Caption := ACaption;
    DockingStyle := ADockingStyle;
    if ARow < 0 then
      ARow := 0;
    Row := ARow;
    OneOnRow := Insert;
    if (ACol <> -1) and (DockingStyle <> dsNone) then begin
      xDockControl := BarManager.Bars.DockControls[DockingStyle];
      if Row < xDockControl.RowList.Count then begin
        Vertical := DockingStyle in [dsLeft, dsRight];
        DockRow := TdxDockRow(xDockControl.RowList[Row]);
        if ACol < 0 then ACol := 0;

        if (DockRow.ColList.Count > 0) then begin
          if (ACol >= DockRow.ColList.Count) then
            with TdxDockCol(DockRow.ColList.Last) do
                if Vertical then
                  Result.DockedTop := DockedTop + BarControl.Height
                else
                  Result.DockedLeft := DockedLeft + BarControl.Width
          else
            with TdxDockCol(DockRow.ColList[ACol]).Pos do
              if Vertical then
                DockedTop := Y
              else
                DockedLeft := X;
        end;
      end;
    end;
    Visible := AVisible;
  end;
end;

procedure CopyActionBitmap(aControl: TdxBarItem; anAction: TAction);
begin
  if not (Assigned(anAction) and Assigned(anAction.ActionList.Images) and (anAction.ImageIndex>=0))
    then Exit;

  aControl.Glyph.PixelFormat := pf24bit;
  aControl.Glyph.Canvas.Brush.Color := aControl.Glyph.TransparentColor;
  anAction.ActionList.Images.GetBitmap(anAction.ImageIndex, aControl.Glyph);
end;

function GetItemIndex(anItem: TdxBarItem; aLinks: TdxBarItemLinks): integer;
var i: integer;
begin
  { Unfortunately it doesn't seem possible to do this in a better way... }
  result := -1;
  for i := 0 to (aLinks.Count-1) do
    if (aLinks[i].Item=anItem) then begin
      result := i;
      Exit;
    end;
end;

{ THYDXMenuController }
procedure THYDXMenuController.BeginUpdate(const aGUID: TGUID);
begin
  CheckReference(fBarManager, Self, prop_BarManager);

  fBarManager.MainMenuBar.LockUpdate := TRUE;
  inherited;
end;

procedure THYDXMenuController.DeleteUpdates(const aGUID: TGUID);
begin
  CheckReference(fBarManager, Self, prop_BarManager);

  fBarManager.MainMenuBar.LockUpdate := TRUE;
  try
    inherited;
  finally
    fBarManager.MainMenuBar.LockUpdate := FALSE;
  end;
end;

procedure THYDXMenuController.EndUpdate(const aGUID: TGUID);
begin
  CheckReference(fBarManager, Self, prop_BarManager);

  inherited;
  fBarManager.MainMenuBar.LockUpdate := FALSE;
end;

function THYDXMenuController.DoGetItems: IHYMenuItem;
begin
  result := NIL;
  CheckReference(fBarManager, Self, prop_BarManager);

  if (fBarManager.MainMenuBar=NIL) then Exit;

  result := THYDxBarToItemWrapper.Create(fBarManager.MainMenuBar, Self);
end;

procedure THYDXMenuController.Notification(AComponent: TComponent;
  Operation: TOperation);
begin
  inherited;
  if (Operation<>opRemove) then Exit;
  if AComponent = BarManager then BarManager := nil;
  
end;

procedure THYDXMenuController.SetBarManager(const Value: TdxBarManager);
begin
  fBarManager := Value;
  if (fBarManager<>NIL) then
    fBarManager.FreeNotification(Self);
end;

{ THYDXToolbarController }

function THYDXToolbarController.DoGetCount: integer;
begin
  result := BarManager.Bars.Count
end;

function THYDXToolbarController.DoGetItems(Index: integer): IHYToolbar;
begin
  result := THYDXBarWrapper.Create(BarManager.Bars[Index], Self);
end;

function THYDXToolbarController.DoInsert(const aName: string; anIndex: integer): IHYToolbar;
var newbar: TdxBar;
begin
  newbar := CreateDXBar(BarManager, aName, dsTop, 1, 1, TRUE, TRUE);
  result := THYDXBarWrapper.Create(newbar, Self);
end;

procedure THYDXToolbarController.Notification(AComponent: TComponent;
  Operation: TOperation);
begin
  inherited;
  if (Operation<>opRemove) then Exit;
end;

procedure THYDXToolbarController.SetBarManager(const Value: TdxBarManager);
begin
  fBarManager := Value;

  if (fBarManager<>NIL)
    then fBarManager.FreeNotification(Self);
end;
 
procedure THYDXToolbarController.BeginUpdate(const aGUID: TGUID);
begin
  CheckReference(fBarManager, Self, prop_BarManager);

  fBarManager.BeginUpdate;
  inherited;
end;

procedure THYDXToolbarController.EndUpdate(const aGUID: TGUID);
begin
  CheckReference(fBarManager, Self, prop_BarManager);

  inherited;
  fBarManager.EndUpdate;
end;

procedure THYDXToolbarController.DeleteUpdates(const aGUID: TGUID);
begin
  CheckReference(fBarManager, Self, prop_BarManager);
  
  fBarManager.BeginUpdate;
  try
    inherited;
  finally
    fBarManager.EndUpdate;
  end;
end;
  
{ THYDxItemWrapper }

constructor THYDxItemWrapper.Create(anItem: TdxBarItem; aSourceLinks: TdxBarItemLinks; aController: THYBaseMenuController);
begin
  inherited Create(anItem, aController);

  fSourceLinks := aSourceLinks;
end;

procedure THYDxItemWrapper.DoDelete(Index: integer);
begin
  if (BarItem is TdxBarSubItem)
    then TdxBarSubItem(BarItem).ItemLinks.Delete(Index)
    else raise EHYException.Create(msg_NotASubMenu);
end;

function THYDxItemWrapper.DoGetCount: integer;
begin
  // This has to be silent as the user might be walking through he menu
  result := 0;
  if (BarItem is TdxBarSubItem)
    then result := TdxBarSubItem(BarItem).ItemLinks.Count
end;

function THYDxItemWrapper.DoGetIndex: integer;
begin
  result := GetItemIndex(BarItem, fSourceLinks);
end;

function THYDxItemWrapper.DoGetItems(Index: integer): IHYMenuItem;
begin
  result := NIL;
  if (BarItem is TdxBarSubItem)
    then result := THYDxItemWrapper.Create(TdxBarSubItem(BarItem).ItemLinks[Index].Item, TdxBarSubItem(BarItem).ItemLinks, Controller)
    else raise EHYException.Create(msg_NotASubMenu);
end;

function THYDxItemWrapper.DoInsert(anIndex: integer;
  anAction: TBasicAction): IHYMenuItem;
var
  newitem: TdxBarItem;
  submenu: TdxBarSubItem;
  link: TdxBarItemLink;
begin
  if not (BarItem is TdxBarSubItem)
    then raise EHYException.Create(msg_NotASubMenu+' ('+TAction(anAction).Caption+')')
    else submenu := TdxBarSubItem(BarItem);

  newitem := TdxBarButton.Create(Controller);
  newitem.Action := anAction;
  link := submenu.ItemLinks.Insert(anIndex) as TdxBarItemLink;
  link.Item := newitem;

  CopyActionBitmap(newitem, TAction(anAction));

  result := THYDxItemWrapper.Create(newitem, submenu.ItemLinks, Controller);
end;

function THYDxItemWrapper.DoInsertMenu(anIndex: integer;
  const aCaption: string): IHYMenuItem;
var
  newitem: TdxBarItem;
  submenu: TdxBarSubItem;
  link: TdxBarItemLink;
begin
  if not (BarItem is TdxBarSubItem)
    then raise EHYException.Create(msg_NotASubMenu)
    else submenu := TdxBarSubItem(BarItem);

  newitem := TdxBarSubItem.Create(Controller);
  newitem.Caption := aCaption;
  link := submenu.ItemLinks.Insert(anIndex) as TdxBarItemLink;
  link.Item := newitem;

  result := THYDxItemWrapper.Create(newitem, submenu.ItemLinks, Controller);
end;

function THYDxItemWrapper.DoInsertSeparator(anIndex: integer): IHYMenuItem;
var
  newitem: TdxBarItem;
  submenu: TdxBarSubItem;
  link: TdxBarItemLink;
begin
  if not (BarItem is TdxBarSubItem)
    then raise EHYException.Create(msg_NotASubMenu)
    else submenu := TdxBarSubItem(BarItem);

  newitem := TdxBarSeparator.Create(Controller);
  (newitem as TdxBarSeparator).ShowCaption := False;
  link := submenu.ItemLinks.Insert(anIndex) as TdxBarItemLink;
  link.Item := newitem;

  result := THYDxItemWrapper.Create(newitem, submenu.ItemLinks, Controller);  
end;

function THYDxItemWrapper.GetBarItem: TdxBarItem;
begin
  result := TdxBarItem(GetRefObject)
end;

function THYDxItemWrapper.GetImage: TBitmap;
begin
  result := BarItem.Glyph
end;

function THYDxItemWrapper.GetImages: TCustomImageList;
begin
  result := NIL
end;

procedure THYDxItemWrapper.SetImages(Value: TCustomImageList);
begin

end;

{ THYDxBarToItemWrapper }

constructor THYDxBarToItemWrapper.Create(anItem: TdxBar;
  aController: THYBaseMenuController);
begin
  inherited Create(anItem, aController);
end;

procedure THYDxBarToItemWrapper.DoDelete(Index: integer);
begin
  Bar.ItemLinks.Delete(Index);
end;

function THYDxBarToItemWrapper.DoGetCount: integer;
begin
  result := Bar.ItemLinks.Count
end;

function THYDxBarToItemWrapper.DoGetIndex: integer;
begin
  result := -1
end;

function THYDxBarToItemWrapper.DoGetItems(Index: integer): IHYMenuItem;
begin
  result := THYDxItemWrapper.Create(Bar.ItemLinks[Index].Item, Bar.ItemLinks, Controller);
end;

function THYDxBarToItemWrapper.DoInsert(anIndex: integer;
  anAction: TBasicAction): IHYMenuItem;
var newitem: TdxBarItem;
    link: TdxBarItemLink;
begin
  newitem := TdxBarButton.Create(Controller);
  newitem.Action := anAction;
  link := Bar.ItemLinks.Insert(anIndex) as TdxBarItemLink;
  link.Item := newitem;

  CopyActionBitmap(newitem, TAction(anAction));

  result := THYDxItemWrapper.Create(newitem, Bar.ItemLinks, Controller);
end;

function THYDxBarToItemWrapper.DoInsertMenu(anIndex: integer;
  const aCaption: string): IHYMenuItem;
var newitem: TdxBarItem;
    link: TdxBarItemLink;
begin
  newitem := TdxBarSubItem.Create(Controller);
  newitem.Caption := aCaption;
  link := Bar.ItemLinks.Insert(anIndex) as TdxBarItemLink;
  link.Item := newitem;

  result := THYDxItemWrapper.Create(newitem, Bar.ItemLinks, Controller);
end;

function THYDxBarToItemWrapper.DoInsertSeparator(
  anIndex: integer): IHYMenuItem;
var newitem: TdxBarItem;
    link: TdxBarItemLink;
begin
  newitem := TdxBarSeparator.Create(Controller);
  (newitem as TdxBarSeparator).ShowCaption := False;
  link := Bar.ItemLinks.Insert(anIndex) as TdxBarItemLink;
  link.Item := newitem;

  Result := THYDxItemWrapper.Create(newitem, Bar.ItemLinks, Controller);
end;

function THYDxBarToItemWrapper.GetBar: TdxBar;
begin
  result := TdxBar(GetRefObject);
end;

function THYDxBarToItemWrapper.GetImages: TCustomImageList;
begin
  result := NIL
end;

procedure THYDxBarToItemWrapper.SetImages(Value: TCustomImageList);
begin

end;

{ THYDXBarWrapper }
constructor THYDXBarWrapper.Create(aBar: TdxBar;
  aController: THYBaseToolbarController);
begin
  inherited Create(aBar, aController);
end;

function THYDXBarWrapper.DoGetCount: integer;
begin
  result := Bar.ItemLinks.Count
end;

function THYDXBarWrapper.DoGetItems(Index: integer): IHYToolbarItem;
begin
  result := THYDxToolbarItemWrapper.Create(Bar.ItemLinks[Index].Item, Bar.ItemLinks, Controller);
end;

function THYDXBarWrapper.DoInsert(anIndex: integer;
  anAction: TBasicAction): IHYToolbarItem;
var newitem: TdxBarItem;
    link: TdxBarItemLink;
begin
  newitem := TdxBarButton.Create(Controller);
  newitem.Action := anAction;
  link := Bar.ItemLinks.Insert(anIndex) as TdxBarItemLink;
  link.Item := newitem;

  CopyActionBitmap(newitem, TAction(anAction));

  result := THYDxToolbarItemWrapper.Create(newitem, Bar.ItemLinks, Controller);
end;

procedure THYDXBarWrapper.DoInsertSeparator(anIndex: integer);
begin
end;

procedure THYDXBarWrapper.BeginModify;
begin
  inherited;
  Bar.LockUpdate := TRUE;
end;

procedure THYDXBarWrapper.EndModify;
begin
  inherited;
  Bar.LockUpdate := FALSE;
end;

function THYDXBarWrapper.GetBar: TdxBar;
begin
  result := TdxBar(inherited GetRefObject);
end;

function THYDXBarWrapper.GetLeft: integer;
begin
  result := Bar.DockedLeft;
end;

function THYDXBarWrapper.GetRow: integer;
begin
  result := Bar.Row;
end;

function THYDXBarWrapper.GetShowHint: boolean;
begin
  result := Bar.BarManager.ShowHint;
end;

function THYDXBarWrapper.GetTop: integer;
begin
  result := Bar.DockedTop;
end;

procedure THYDXBarWrapper.SetLeft(Value: integer);
begin
  Bar.DockedLeft := Value;
end;

procedure THYDXBarWrapper.SetRow(Value: integer);
begin
  Bar.Row := Value
end;

procedure THYDXBarWrapper.SetShowHint(Value: boolean);
begin
  Bar.BarManager.ShowHint := Value;
end;

procedure THYDXBarWrapper.SetTop(Value: integer);
begin
  Bar.DockedTop := Value
end;

{ THYDxToolbarItemWrapper }

constructor THYDxToolbarItemWrapper.Create(aBarItem: TdxBarItem;
  aSourceLinks: TdxBarItemLinks; aController: THYBaseToolbarController);
begin
  inherited Create(aBarItem, aController);

  fSourceLinks := aSourceLinks;
end;

function THYDxToolbarItemWrapper.DoGetIndex: integer;
begin
  result := GetItemIndex(BarItem, fSourceLinks);
end;

function THYDxToolbarItemWrapper.GetBarItem: TdxBarItem;
begin
  result := TdxBarItem(inherited GetRefObject);
end;

function THYDxToolbarItemWrapper.GetImage: TBitmap;
begin
  result := BarItem.Glyph
end;

end.
