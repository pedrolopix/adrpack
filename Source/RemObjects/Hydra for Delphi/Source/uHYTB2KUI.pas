unit uHYTB2KUI;

interface

uses
  uHYIntf, uHYUserInterface, Classes, SysUtils, Menus, ActnList, ComCtrls,
  TB2Item, TB2Dock, TB2Toolbar, uHYConsts, Controls, ImgList;

const
  prop_MenuBar = 'MenuBar';
  prop_Toolbar = 'Toolbar';
  prop_Dock = 'Dock';

type
  { THYTB2KMenuItemWrapper }
  THYTB2KMenuItemWrapper = class(THYBaseMenuItem, IHYSubImageList)
  private
    function GetTBItem: TTBCustomItem;
  protected
  public
    { Overrides }
    function DoGetItems(Index: integer): IHYMenuItem; override;
    function DoGetCount: integer; override;
    function DoInsert(anIndex: integer; anAction: TBasicAction): IHYMenuItem; override;
    function DoInsertMenu(anIndex: integer; const aCaption: string): IHYMenuItem; override;
    function DoInsertSeparator(anIndex: integer): IHYMenuItem; override;
    procedure DoDelete(Index: integer); override;

    function DoGetIndex: integer; override;

    { IHYSubImageList }
    function GetImages: TCustomImageList; override;
    procedure SetImages(Value : TCustomImageList); override;

  public
    constructor Create(aTBItem: TTBCustomItem; aController: THYBaseMenuController); reintroduce;

    property TBItem: TTBCustomItem read GetTBItem;
  end;

  { THYTB2KMenuController }
  THYTB2KMenuController = class(THYBaseMenuController)
  private
    fMenuBar: TTBToolbar;

    procedure SetMenuBar(const Value: TTBToolbar);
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
    property MenuBar: TTBToolbar read fMenuBar write SetMenuBar;

  end;

  { THYTB2KToolbarItemWrapper }
  THYTB2KToolbarItemWrapper = class(THYBaseToolbarItem)
  private
    function GetTBItem: TTBCustomItem;
  protected
    { Overrides }
    function DoGetIndex: integer; override;

  public
    constructor Create(aTBItem: TTBCustomItem; aController: THYBaseToolbarController); reintroduce;

    property TBItem: TTBCustomItem read GetTBItem;
  end;

  { THYTB2KToolbarWrapper }
  THYTB2KToolbarWrapper = class(THYBaseToolbar, IHYSubImageList)
  private
    function GetToolbar: TTBToolbar;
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

    { IHYSubImageList }
    function GetImages: TCustomImageList;
    procedure SetImages(Value : TCustomImageList); 

  public
    constructor Create(aToolbar: TTBToolbar; aController: THYBaseToolbarController); reintroduce; virtual;

    property Toolbar: TTBToolbar read GetToolbar;
  end;

  { THYTB2KToolbarController }
  THYTB2KToolbarController = class(THYBaseToolbarController)
  private
    fDock: TTBDock;
    procedure SetDock(const Value: TTBDock);

  protected
    { Misc }
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;

    { Overrides }
    procedure BeginUpdate(const aGUID: TGUID); override;
    procedure EndUpdate(const aGUID: TGUID); override;
    procedure DeleteUpdates(const aGUID: TGUID); override;

    function DoGetItems(Index: integer): IHYToolbar; override;
    function DoGetCount: integer; override;
    function DoInsert(const aName: string; anIndex: integer): IHYToolbar; override;

    { Misc }
  public
  published
    property Dock: TTBDock read fDock write SetDock;
  end;

implementation

uses TypInfo;

{ THYTB2KMenuController }

function THYTB2KMenuController.DoGetItems: IHYMenuItem;
begin
  CheckReference(fMenuBar, Self, prop_MenuBar);

  result := THYTB2KMenuItemWrapper.Create(MenuBar.Items, Self);
end;

procedure THYTB2KMenuController.BeginUpdate(const aGUID: TGUID);
begin
  CheckReference(fMenuBar, Self, prop_MenuBar);

  fMenuBar.BeginUpdate;
  inherited;
end;

procedure THYTB2KMenuController.EndUpdate(const aGUID: TGUID);
begin
  CheckReference(fMenuBar, Self, prop_MenuBar);

  inherited;
  fMenuBar.EndUpdate;
end;

procedure THYTB2KMenuController.DeleteUpdates(const aGUID: TGUID);
begin
  CheckReference(fMenuBar, Self, prop_MenuBar);

  fMenuBar.BeginUpdate;
  try
    inherited;
  finally
    fMenuBar.EndUpdate;
  end;
end;

procedure THYTB2KMenuController.Notification(AComponent: TComponent;
  Operation: TOperation);
begin
  inherited;

  if (Operation<>opRemove) then Exit;
  if AComponent = MenuBar then MenuBar := nil;
end;

procedure THYTB2KMenuController.SetMenuBar(const Value: TTBToolbar);
begin
  fMenuBar := Value;
  if (fMenuBar<>NIL) then
    fMenuBar.FreeNotification(Self);
end;

{ THYTB2KToolbarController }

procedure THYTB2KToolbarController.BeginUpdate(const aGUID: TGUID);
begin
  CheckReference(Dock, Self, prop_Dock);

  Dock.BeginUpdate;
  inherited;
end;

procedure THYTB2KToolbarController.DeleteUpdates(const aGUID: TGUID);
begin
  CheckReference(Dock, Self, prop_Dock);

  Dock.BeginUpdate;
  try
    inherited;
  finally
    fDock.EndUpdate;
  end;
end;


procedure THYTB2KToolbarController.EndUpdate(const aGUID: TGUID);
begin
  CheckReference(Dock, Self, prop_Dock);
  
  inherited;
  Dock.EndUpdate;
end;

function THYTB2KToolbarController.DoGetCount: integer;
var i: integer;
begin
  result := 0;
  for i := 0 to Owner.ComponentCount-1 do begin
    if (Owner.Components[i] is TTBToolbar) then Inc(result);
  end;
end;

function THYTB2KToolbarController.DoGetItems(Index: integer): IHYToolbar;
var cnt, i: integer;
begin
  cnt := -1;
  for i := 0 to Owner.ComponentCount-1 do begin
    if (Owner.Components[i] is TTBToolbar) then begin
      Inc(cnt);
      if (cnt=Index) then begin
        result := THYTB2KToolbarWrapper.Create(TTBToolbar(Owner.Components[i]), Self);
        Exit;
      end;
    end;
  end;

  raise EHYException.Create(msg_IndexOutOfBounds);
end;

function THYTB2KToolbarController.DoInsert(const aName: string; anIndex: integer): IHYToolbar;
var bar: TTBToolbar;
begin
  bar := TTBToolbar.Create(Self);
  //bar.Name := aName;
  bar.Caption := aName;
  bar.Parent := Owner as TWinControl;
  bar.CurrentDock := fDock;
  bar.Align := alBottom;
  result := THYTB2KToolbarWrapper.Create(bar, Self);
end;

procedure THYTB2KToolbarController.Notification(AComponent: TComponent;
  Operation: TOperation);
begin
  inherited;

  if (Operation<>opRemove) then Exit;

  if (AComponent=fDock)
    then fDock := NIL;
end;

procedure THYTB2KToolbarController.SetDock(const Value: TTBDock);
begin
  fDock := Value;
  if Assigned(fDock)
    then fDock.FreeNotification(Self);
end;

{ THYTB2KMenuItemWrapper }

constructor THYTB2KMenuItemWrapper.Create(aTBItem: TTBCustomItem;
  aController: THYBaseMenuController);
begin
  inherited Create(aTBItem, aController);
end;

procedure THYTB2KMenuItemWrapper.DoDelete(Index: integer);
begin

end;

function THYTB2KMenuItemWrapper.DoGetCount: integer;
begin
  result := TBItem.Count
end;

function THYTB2KMenuItemWrapper.DoGetIndex: integer;
begin
  result := -1;
  if (TBItem.Parent<>NIL)
    then result := TBItem.Parent.IndexOf(TBItem)
end;

function THYTB2KMenuItemWrapper.DoGetItems(Index: integer): IHYMenuItem;
begin
  result := THYTB2KMenuItemWrapper.Create(TBItem.Items[Index], Controller);
end;

function THYTB2KMenuItemWrapper.DoInsert(anIndex: integer;
  anAction: TBasicAction): IHYMenuItem;
var newitem: TTBItem;
begin
  newitem := TTBItem.Create(Controller);
  newitem.Action := anAction;
  TBItem.Insert(anIndex, newitem);

  result := THYTB2KMenuItemWrapper.Create(newitem, Controller);
end;

function THYTB2KMenuItemWrapper.DoInsertMenu(anIndex: integer;
  const aCaption: string): IHYMenuItem;
var newitem: TTBSubmenuItem;
begin
  newitem := TTBSubmenuItem.Create(Controller);
  newitem.Caption := aCaption;

  TBItem.Insert(anIndex, newitem);

  result := THYTB2KMenuItemWrapper.Create(newitem, Controller);
end;

function THYTB2KMenuItemWrapper.DoInsertSeparator(
  anIndex: integer): IHYMenuItem;
var newitem: TTBSeparatorItem;
begin
  newitem := TTBSeparatorItem.Create(Controller);
  TBItem.Insert(anIndex, newitem);

  result := THYTB2KMenuItemWrapper.Create(newitem, Controller);
end;

function THYTB2KMenuItemWrapper.GetImages: TCustomImageList;
begin
  result := TBItem.SubMenuImages
end;

function THYTB2KMenuItemWrapper.GetTBItem: TTBCustomItem;
begin
  result := TTBCustomItem(inherited GetRefObject);
end;

procedure THYTB2KMenuItemWrapper.SetImages(Value: TCustomImageList);
begin
  TBItem.SubMenuImages := Value
end;

{ THYTB2KToolbarItemWrapper }

constructor THYTB2KToolbarItemWrapper.Create(aTBItem: TTBCustomItem;
  aController: THYBaseToolbarController);
begin
  inherited Create(aTBItem, aController);
end;

function THYTB2KToolbarItemWrapper.DoGetIndex: integer;
begin
  result := -1;
  if (TBItem.Parent<>NIL)
    then result := TBItem.Parent.IndexOf(TBItem)
end;

function THYTB2KToolbarItemWrapper.GetTBItem: TTBCustomItem;
begin
  result := TTBCustomItem(inherited GetRefObject);
end;

{ THYTB2KToolbarWrapper }

constructor THYTB2KToolbarWrapper.Create(aToolbar: TTBToolbar;
  aController: THYBaseToolbarController);
begin
  inherited Create(aToolbar, aController);
end;

function THYTB2KToolbarWrapper.DoGetCount: integer;
begin
  result := Toolbar.Items.Count
end;

function THYTB2KToolbarWrapper.DoGetItems(Index: integer): IHYToolbarItem;
begin
  result := THYTB2KToolbarItemWrapper.Create(Toolbar.Items[Index], Controller);
end;

function THYTB2KToolbarWrapper.DoInsert(anIndex: integer;
  anAction: TBasicAction): IHYToolbarItem;
var newitem: TTBItem;
begin
  newitem := TTBItem.Create(Controller);
  newitem.Action := anAction;
  Toolbar.Items.Insert(anIndex, newitem);

  result := THYTB2KToolbarItemWrapper.Create(newitem, Controller);
end;

procedure THYTB2KToolbarWrapper.DoInsertSeparator(anIndex: integer);
var newitem: TTBSeparatorItem;
begin
  newitem := TTBSeparatorItem.Create(Controller);
  Toolbar.Items.Insert(anIndex, newitem);
end;


procedure THYTB2KToolbarWrapper.BeginModify;
begin
  inherited;
  Toolbar.BeginUpdate;
end;

procedure THYTB2KToolbarWrapper.EndModify;
begin
  inherited;
  Toolbar.EndUpdate;  
end;

function THYTB2KToolbarWrapper.GetImages: TCustomImageList;
begin
  result := Toolbar.Images;
end;

function THYTB2KToolbarWrapper.GetLeft: integer;
begin
  result := Toolbar.Left;
end;

function THYTB2KToolbarWrapper.GetRow: integer;
begin
  result := Toolbar.DockRow;
end;

function THYTB2KToolbarWrapper.GetShowHint: boolean;
begin
  result := TTBToolbar(inherited GetRefObject).ShowHint;
end;

function THYTB2KToolbarWrapper.GetToolbar: TTBToolbar;
begin
  result := TTBToolbar(inherited GetRefObject);
end;

function THYTB2KToolbarWrapper.GetTop: integer;
begin
  result := Toolbar.Top;
end;

procedure THYTB2KToolbarWrapper.SetImages(Value: TCustomImageList);
begin
  Toolbar.Images := Value;
end;

procedure THYTB2KToolbarWrapper.SetLeft(Value: integer);
begin
  Toolbar.Left := Value;
end;

procedure THYTB2KToolbarWrapper.SetRow(Value: integer);
begin
  Toolbar.DockRow := Value;
end;

procedure THYTB2KToolbarWrapper.SetShowHint(Value: boolean);
begin
  TTBToolbar(inherited GetRefObject).ShowHint := Value;
end;

procedure THYTB2KToolbarWrapper.SetTop(Value: integer);
begin
  Toolbar.Top := Value
end;

end.
