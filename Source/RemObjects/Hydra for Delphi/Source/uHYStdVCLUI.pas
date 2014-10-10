unit uHYStdVCLUI;

interface

uses
  uHYIntf, uHYUserInterface, Classes, SysUtils,
  {$IFDEF MSWINDOWS}
  Menus, ActnList, ImgList, ComCtrls, Controls, Forms;
  {$ENDIF MSWINDOWS}
  {$IFDEF LINUX}
  QMenus, QActnList, QImgList, QComCtrls, QControls, QForms;
  {$ENDIF LINUX}


const
  prop_MainMenu = 'MainMenu';
  prop_Toolbar = 'Toolbar';

type
  { THYMenuItemWrapper }
  THYMenuItemWrapper = class(THYBaseMenuItem, IHYSubImageList)
  private
    function GetMenuItem: TMenuItem;

  protected
    { Overrides }
    function DoGetItems(Index: integer): IHYMenuItem; override;
    function DoGetCount: integer; override;
    function DoInsert(anIndex: integer; anAction: TBasicAction): IHYMenuItem; override;
    procedure DoDelete(Index: integer); override;
    function DoInsertMenu(anIndex: integer; const aCaption: string): IHYMenuItem; override;
    function DoGetIndex: integer; override;
    function DoInsertSeparator(anIndex: integer): IHYMenuItem; override;

    { IHYSubImageList }
    function GetImages: TCustomImageList; override;
    procedure SetImages(Value : TCustomImageList); override;

  public
    constructor Create(aMenuItem: TMenuItem; aController: THYBaseMenuController); reintroduce;

    property MenuItem: TMenuItem read GetMenuItem;
  end;

  { THYStdVCLMenuController }
  THYStdVCLMenuController = class(THYBaseMenuController)
  private
    fMainMenu: TMainMenu;

    procedure SetMainMenu(const Value: TMainMenu);
  protected
    { Overrides }
    function DoGetItems: IHYMenuItem; override;

    { Misc }
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;

  public
  published
    property MainMenu: TMainMenu read fMainMenu write SetMainMenu;
  end;

  { THYStdVCLToolButtonWrapper }
  THYStdVCLToolButtonWrapper = class(THYBaseToolbarItem)
  private
    function GetToolButton: TToolButton;
  protected
    { Overrides }
    function DoGetIndex: integer; override;

  public
    constructor Create(aToolbarButton: TToolButton; aController: THYBaseToolbarController); reintroduce;

    property ToolButton: TToolButton read GetToolButton;
  end;

  { THYStdToolbar }
  THYStdVCLToolbarWrapper = class(THYBaseToolbar, IHYSubImageList)
  private
    function GetToolbar: TToolbar;
  protected
    { Overrides }
    function DoGetItems(Index: integer): IHYToolbarItem; override;
    function DoGetCount: integer; override;
    function DoInsert(anIndex: integer; anAction: TBasicAction): IHYToolbarItem; override;
    procedure DoInsertSeparator(anIndex: integer); override;

    function GetRow: integer; override;
    procedure SetRow(Value: integer); override;
    function GetLeft: integer; override;
    procedure SetLeft(Value: integer); override;
    function GetTop: integer; override;
    procedure SetTop(Value: integer); override;
    function GetDockable: boolean; override;
    function GetShowHint: boolean; override;
    procedure SetShowHint(Value: boolean); override;

    { IHYSubImageList }
    function GetImages: TCustomImageList;
    procedure SetImages(Value : TCustomImageList); 

  public
    constructor Create(aToolbar: TToolbar; aController: THYBaseToolbarController); reintroduce; virtual;

    property Toolbar: TToolbar read GetToolbar;
  end;

  { THYStdVCLToolbarController }
  THYStdVCLToolbarController = class(THYBaseToolbarController)
  private

  protected
    { Misc }
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;

    { Overrides }
    function DoGetItems(Index: integer): IHYToolbar; override;
    function DoGetCount: integer; override;
    function DoInsert(const aName: string; anIndex: integer): IHYToolbar; override;
  public

  published
  end;

implementation

{ THYMenuItemWrapper }
constructor THYMenuItemWrapper.Create(aMenuItem: TMenuItem; aController: THYBaseMenuController); 
begin
  inherited Create(aMenuItem, aController);
end;

procedure THYMenuItemWrapper.DoDelete(Index: integer);
begin
  MenuItem.Delete(Index);
end;

function THYMenuItemWrapper.DoGetCount: integer;
begin
  result := MenuItem.Count
end;

function THYMenuItemWrapper.DoGetIndex: integer;
begin
  result := MenuItem.Parent.IndexOf(MenuItem);
end;

function THYMenuItemWrapper.DoGetItems(Index: integer): IHYMenuItem;
begin
  result := THYMenuItemWrapper.Create(MenuItem[Index], Controller);
end;

function THYMenuItemWrapper.DoInsert(anIndex: integer; anAction: TBasicAction): IHYMenuItem;
var newitem: TMenuItem;
begin
  newitem := TMenuItem.Create(MenuItem.Owner);
  newitem.Action := anAction;

  MenuItem.Insert(anIndex, newitem);

  result := THYMenuItemWrapper.Create(newitem, Controller);
end;

function THYMenuItemWrapper.DoInsertMenu(anIndex: integer;
  const aCaption: string): IHYMenuItem;
begin
  result := Insert(anIndex, aCaption)
end;

function THYMenuItemWrapper.DoInsertSeparator(
  anIndex: integer): IHYMenuItem;
begin
  result := Insert(anIndex, '-');
end;

function THYMenuItemWrapper.GetImages: TCustomImageList;
begin
  {$IFDEF LINUX}
  Result := MenuItem.GetParentMenu.Images;
  {$ELSE}
  result := MenuItem.SubMenuImages
  {$ENDIF}
end;

function THYMenuItemWrapper.GetMenuItem: TMenuItem;
begin
  result := TMenuItem(GetRefObject)
end;

procedure THYMenuItemWrapper.SetImages(Value: TCustomImageList);
begin
  {$IFDEF LINUX}
  MenuItem.GetParentMenu.Images := Value;
  {$ELSE}
  MenuItem.SubMenuImages := Value;
  {$ENDIF}
end;

{ THYStdVCLMenuController }
function THYStdVCLMenuController.DoGetItems: IHYMenuItem;
begin
  CheckReference(fMainMenu, Self, prop_MainMenu);

  if (fMainMenu<>NIL)
    then result := THYMenuItemWrapper.Create(fMainMenu.Items, Self)
    else result := NIL;
end;

procedure THYStdVCLMenuController.Notification(AComponent: TComponent;
  Operation: TOperation);
begin
  inherited;

  if (Operation<>opRemove) then Exit;

  if (AComponent=fMainMenu) then fMainMenu := NIL;
end;

procedure THYStdVCLMenuController.SetMainMenu(const Value: TMainMenu);
begin
  fMainMenu := Value;
  if (fMainMenu<>NIL)
    then fMainMenu.FreeNotification(Self);
end;

{ THYStdVCLToolbarController }
function THYStdVCLToolbarController.DoGetCount: integer;
begin
  result := GetSubComponentCountByClass(Owner, TToolBar);
end;

function THYStdVCLToolbarController.DoGetItems(Index: integer): IHYToolbar;
begin
  result := THYStdVCLToolbarWrapper.Create(GetSubComponentByClass(Owner, Index, TToolbar) as TToolbar, Self);
end;

function THYStdVCLToolbarController.DoInsert(const aName: string; anIndex: integer): IHYToolbar;
var newbar: TToolbar;
begin
  newbar := TToolBar.Create(Self);
  newbar.Caption := aName;
  newbar.Parent := Owner as TForm;
  result := THYStdVCLToolbarWrapper.Create(newbar, Self);
end;

procedure THYStdVCLToolbarController.Notification(AComponent: TComponent;
  Operation: TOperation);
begin
  inherited;

  if (Operation<>opRemove) then Exit;
end;

{ THYStdVCLToolButtonWrapper }

constructor THYStdVCLToolButtonWrapper.Create(aToolbarButton: TToolButton;
  aController: THYBaseToolbarController);
begin
  inherited Create(aToolbarButton, aController);
end;

function THYStdVCLToolButtonWrapper.DoGetIndex: integer;
begin
  result := ToolButton.Index
end;

function THYStdVCLToolButtonWrapper.GetToolButton: TToolButton;
begin
  result := TToolButton(inherited GetRefObject)
end;

{ THYStdVCLToolbarWrapper }

constructor THYStdVCLToolbarWrapper.Create(aToolbar: TToolbar;
  aController: THYBaseToolbarController);
begin
  inherited Create(aToolbar, aController);
end;

function THYStdVCLToolbarWrapper.DoGetCount: integer;
begin
  result := Toolbar.ButtonCount
end;

function THYStdVCLToolbarWrapper.DoGetItems(
  Index: integer): IHYToolbarItem;
begin
{$IFDEF LINUX}
  result :=  THYStdVCLToolButtonWrapper.Create(Toolbar.Controls[Index] as TToolButton, Controller);
{$ELSE}
  result :=  THYStdVCLToolButtonWrapper.Create(Toolbar.Buttons[Index], Controller);
{$ENDIF}
end;

function THYStdVCLToolbarWrapper.DoInsert(anIndex: integer;
  anAction: TBasicAction): IHYToolbarItem;
var newbutton: TToolButton;
    cnt, x: integer;
begin
  cnt := GetCount;

{$IFDEF LINUX}
  if (anIndex <= 0) then
    x := 0
  else
  if (anIndex <= cnt) then
    x := (Toolbar.Controls[anIndex-1] as TToolButton).Left + (Toolbar.Controls[anIndex-1] as TToolButton).Width + 1;
  else
    x := (Toolbar.Controls[cnt-1] as TToolButton).Left + (Toolbar.Controls[cnt-1] as TToolButton).Width + 1;
{$ELSE}
  if (anIndex <= 0) then
    x := 0
  else
  if (anIndex <= cnt) then
    x := Toolbar.Buttons[anIndex-1].Left + Toolbar.Buttons[anIndex-1].Width + 1
  else
    x := Toolbar.Buttons[cnt-1].Left + Toolbar.Buttons[cnt-1].Width + 1;
{$ENDIF}

  newbutton := TToolButton.Create(Controller);
  newbutton.Action := anAction;
  newbutton.Left := x;
  newbutton.Parent := Toolbar;
  
  result := THYStdVCLToolButtonWrapper.Create(newbutton, Controller);
end;

procedure THYStdVCLToolbarWrapper.DoInsertSeparator(anIndex: integer);
begin
  with DoInsert(anIndex, nil).RefObject as TToolButton do begin
    Style := tbsDivider;
    Width := 8;
  end;
end;

function THYStdVCLToolbarWrapper.GetDockable: boolean;
begin
  result := FALSE;
end;

function THYStdVCLToolbarWrapper.GetImages: TCustomImageList;
begin
  result := Toolbar.Images
end;

function THYStdVCLToolbarWrapper.GetLeft: integer;
begin
  result := Toolbar.Left;
end;

function THYStdVCLToolbarWrapper.GetRow: integer;
begin
  result := -1
end;

function THYStdVCLToolbarWrapper.GetShowHint: boolean;
begin
  result := TToolbar(inherited GetRefObject).ShowHint;
end;

function THYStdVCLToolbarWrapper.GetToolbar: TToolbar;
begin
  result := TToolbar(inherited GetRefObject);
end;

function THYStdVCLToolbarWrapper.GetTop: integer;
begin
  result := Toolbar.Top
end;

procedure THYStdVCLToolbarWrapper.SetImages(Value: TCustomImageList);
begin
  Toolbar.Images := Value;
end;

procedure THYStdVCLToolbarWrapper.SetLeft(Value: integer);
begin
  toolbar.Left := Value
end;

procedure THYStdVCLToolbarWrapper.SetRow(Value: integer);
begin
  // Nothing
end;

procedure THYStdVCLToolbarWrapper.SetShowHint(Value: boolean);
begin
  TToolbar(inherited GetRefObject).ShowHint := Value;
end;

procedure THYStdVCLToolbarWrapper.SetTop(Value: integer);
begin
  Toolbar.Top := Value
end;

end.
