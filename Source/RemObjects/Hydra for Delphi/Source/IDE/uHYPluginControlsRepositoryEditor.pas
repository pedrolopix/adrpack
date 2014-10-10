unit uHYPluginControlsRepositoryEditor;

{$INCLUDE 'Hydra.inc'}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, Buttons, ActnList, Menus, ToolWin, ImgList, StdCtrls,
  {$IFDEF DESIGNTIME}
  {$IFDEF DELPHI5}DsgnIntf, DMDesigner, {$ELSE}DesignIntf, DesignEditors, {$ENDIF}
  {$ENDIF}
  uHYPluginControlsRepository;

type
  THYPluginControlsRepositoryEditor = class(TForm)
    PageControl1: TPageControl;
    tsMenus: TTabSheet;
    tsToolbars: TTabSheet;
    TreeView: TTreeView;
    mItemClasses: TPopupMenu;
    ActionList: TActionList;
    ImageList: TImageList;
    actDeleteMenuItem: TAction;
    actMoveMenuItemUp: TAction;
    actMoveMenuItemDown: TAction;
    actAddSubItem: TAction;
    BitBtn2: TSpeedButton;
    BitBtn3: TSpeedButton;
    BitBtn5: TSpeedButton;
    BitBtn4: TSpeedButton;
    actRefresh: TAction;
    BitBtn1: TSpeedButton;
    lvToolbars: TListView;
    lvToolbarItems: TListView;
    actAddToolbar: TAction;
    actDeleteToolbar: TAction;
    actAddToolbarItem: TAction;
    actDeleteToolbarItem: TAction;
    actMoveToolbarItemUp: TAction;
    actMoveToolbarItemDown: TAction;
    BitBtn6: TSpeedButton;
    BitBtn7: TSpeedButton;
    BitBtn8: TSpeedButton;
    BitBtn9: TSpeedButton;
    BitBtn10: TSpeedButton;
    BitBtn11: TSpeedButton;
    Label1: TLabel;
    procedure actDeleteMenuItemExecute(Sender: TObject);
    procedure actMoveMenuItemUpExecute(Sender: TObject);
    procedure actMoveMenuItemDownExecute(Sender: TObject);
    procedure TreeViewChange(Sender: TObject; Node: TTreeNode);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure actAddSubItemExecute(Sender: TObject);
    procedure actRefreshExecute(Sender: TObject);
    procedure actAddToolbarExecute(Sender: TObject);
    procedure actDeleteToolbarExecute(Sender: TObject);
    procedure actAddToolbarItemExecute(Sender: TObject);
    procedure actDeleteToolbarItemExecute(Sender: TObject);
    procedure actMoveToolbarItemUpExecute(Sender: TObject);
    procedure actMoveToolbarItemDownExecute(Sender: TObject);
    procedure lvToolbarItemsChange(Sender: TObject; Item: TListItem;
      Change: TItemChange);
    procedure lvToolbarsChange(Sender: TObject; Item: TListItem;
      Change: TItemChange);
    procedure FormActivate(Sender: TObject);
  private
    fControlsRepository: THYPluginControlsRepository;
    {$IFDEF DESIGNTIME}
    fDesigner: {$IFDEF DELPHI5}IFormDesigner{$ELSE}IDesigner{$ENDIF};
    {$ENDIF}
    fBuildingTree: boolean;

    function GetSelectedNodeSubItems: THYMenuItemDefList;
    function GetSelectedMenuDef: THYMenuItemDef;
    function GetSelectedToolbar: THYToolbarDef;
    function GetSelectedToolbarItem: THYToolbarItemDef;
    { Private declarations }

  protected
    procedure BuildTree(aSelectedMenuDef: THYMenuItemDef);
    procedure ListToolbars(aSelectedToolbar: THYToolbarDef);
    procedure ListToolbarItems(aToolbar: THYToolbarDef;aSelectedToolbarItem: THYToolbarItemDef);

    procedure SelectItemInObjectInspector(const aPersistent: TPersistent);
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;


  public
    constructor Create(aOwner: TComponent;
                       aControlsRepository: THYPluginControlsRepository
                       {$IFDEF DESIGNTIME};const aDesigner:
                       {$IFDEF DELPHI5}IFormDesigner{$ELSE}IDesigner{$ENDIF}{$ENDIF}); reintroduce;
    destructor Destroy; override;

    {$IFDEF DESIGNTIME}
    property Designer: {$IFDEF DELPHI5}IFormDesigner{$ELSE}IDesigner{$ENDIF} read fDesigner;
    {$ENDIF}

    property ControlsRepository: THYPluginControlsRepository read fControlsRepository;

    property SelectedMenuDef: THYMenuItemDef read GetSelectedMenuDef;
    property SelectedNodeSubItems: THYMenuItemDefList read GetSelectedNodeSubItems;

    property SelectedToolbar: THYToolbarDef read GetSelectedToolbar;
    property SelectedToolbarItem: THYToolbarItemDef read GetSelectedToolbarItem;

  end;

var
  gEditor: THYPluginControlsRepositoryEditor;

implementation

{$R *.dfm}

uses
  uHYUserInterface;

{ THYPluginControlsEditor }
procedure THYPluginControlsRepositoryEditor.BuildTree(aSelectedMenuDef: THYMenuItemDef);

  procedure BuildNode(aParent: TTreeNode; aMenuItemDef: THYMenuItemDef);
  var newitem: TTreeNode;
      s: string;
      i: integer;
  begin
    // Defines the caption
    case aMenuItemDef.ItemType of
      midMenuItem: begin
        if (aMenuItemDef.Action<>NIL)
          then s := NormalizeCaption(TAction(aMenuItemDef.Action).Caption)
          else s := '<No Action Assigned>';
      end;
      midSubMenu: begin
        s := aMenuItemDef.Caption;
        if (s='') then s := '<No Caption>';
      end;
      midSeparator: s := '--------------';
    end;

    // Adds the tree item
    newitem := TreeView.Items.AddChild(aParent, s);
    newitem.Data := aMenuItemDef;

    if (aMenuItemDef=aSelectedMenuDef) then newitem.Selected := TRUE; // To preserve current selection

    for i := 0 to (aMenuItemDef.Items.Count-1) do
      BuildNode(newitem, aMenuItemDef.Items[i]);
  end;

var i: integer;
    root: TTreeNode;
begin
  if fBuildingTree then Exit;
  fBuildingTree := TRUE;

  TreeView.Items.BeginUpdate;
  TreeView.Items.Clear;
  try
    root := TreeView.Items.AddChild(NIL, '[Root]');
    root.Selected := TRUE; // Default

    for i := 0 to (ControlsRepository.MenuItems.Count-1) do begin
      BuildNode(root, ControlsRepository.MenuItems.Items[i]);
    end;
  finally
    TreeView.Items.EndUpdate;
    TreeView.FullExpand;

    fBuildingTree := FALSE;
  end;
end;

constructor THYPluginControlsRepositoryEditor.Create(aOwner: TComponent;
  aControlsRepository: THYPluginControlsRepository{$IFDEF DESIGNTIME}
  ; const aDesigner: {$IFDEF DELPHI5}IFormDesigner{$ELSE}IDesigner{$ENDIF}{$ENDIF});
begin
  inherited Create(aOwner);

  {$IFDEF DESIGNTIME}
  fDesigner := aDesigner;
  {$ENDIF}

  fControlsRepository := aControlsRepository;
  fControlsRepository.FreeNotification(self);
end;

destructor THYPluginControlsRepositoryEditor.Destroy;
begin
  gEditor := nil;
  {$IFDEF DESIGNTIME}
  fDesigner := NIL;
  {$ENDIF}
  inherited;
end;

procedure THYPluginControlsRepositoryEditor.actAddSubItemExecute(Sender: TObject);
begin
  SelectedNodeSubItems.Add;
  BuildTree(SelectedMenuDef);
end;

procedure THYPluginControlsRepositoryEditor.actDeleteMenuItemExecute(
  Sender: TObject);
begin
  // Cannot delete the root
  if (TreeView.Selected.Parent<>NIL) then begin
    Designer.SelectComponent(ControlsRepository);
    SelectedMenuDef.Free;
    TreeView.Selected.Free;
  end;
end;

procedure THYPluginControlsRepositoryEditor.actMoveMenuItemUpExecute(
  Sender: TObject);
begin
  if (SelectedMenuDef.Index>0) then begin
    SelectedMenuDef.Index := SelectedMenuDef.Index-1;
    BuildTree(SelectedMenuDef);
  end;
end;

procedure THYPluginControlsRepositoryEditor.actMoveMenuItemDownExecute(
  Sender: TObject);
begin
  if (SelectedMenuDef.Index<SelectedMenuDef.Collection.Count-1) then begin
    SelectedMenuDef.Index := SelectedMenuDef.Index+1;
    BuildTree(SelectedMenuDef);
  end;
end;

procedure THYPluginControlsRepositoryEditor.TreeViewChange(Sender: TObject;
  Node: TTreeNode);
begin
  SelectItemInObjectInspector(SelectedMenuDef);

  BuildTree(SelectedMenuDef); // Ensures that when we change the item, the changes made in the OI are displayed
end;

procedure THYPluginControlsRepositoryEditor.FormActivate(Sender: TObject);
begin
  BuildTree(NIL);
  ListToolbars(NIL);
  Caption := Format('RemObjects Hydra Controls Repository Editor - %s',[ControlsRepository.Name]);
end;

procedure THYPluginControlsRepositoryEditor.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  Action := caFree;
end;

function THYPluginControlsRepositoryEditor.GetSelectedNodeSubItems: THYMenuItemDefList;
begin
  // Root
  if (TreeView.Selected.Parent=NIL) then begin
    result := ControlsRepository.MenuItems;
    Exit;
  end
  // Any other item
  else result := SelectedMenuDef.Items;
end;

function THYPluginControlsRepositoryEditor.GetSelectedMenuDef: THYMenuItemDef;
begin
  result := THYMenuItemDef(TreeView.Selected.Data);
end;

procedure THYPluginControlsRepositoryEditor.actRefreshExecute(Sender: TObject);
begin
  BuildTree(SelectedMenuDef);
end;

procedure THYPluginControlsRepositoryEditor.actAddToolbarExecute(
  Sender: TObject);
begin
  ListToolbars(ControlsRepository.Toolbars.Add);
end;

procedure THYPluginControlsRepositoryEditor.actDeleteToolbarExecute(
  Sender: TObject);
begin
  Designer.SelectComponent(ControlsRepository);
  SelectedToolbar.Free;
  lvToolbars.Selected.Free;
end;

procedure THYPluginControlsRepositoryEditor.actAddToolbarItemExecute(
  Sender: TObject);
begin
  if SelectedToolbar <> nil
    then ListToolbarItems(SelectedToolbar, SelectedToolbar.Items.Add);
end;

procedure THYPluginControlsRepositoryEditor.actDeleteToolbarItemExecute(
  Sender: TObject);
begin
  Designer.SelectComponent(ControlsRepository);
  SelectedToolbarItem.Free;
  lvToolbarItems.Selected.Free;
end;

procedure THYPluginControlsRepositoryEditor.actMoveToolbarItemUpExecute(
  Sender: TObject);
begin
  if (SelectedToolbarItem.Index>0)
    then SelectedToolbar.Index := SelectedToolbar.Index-1;
end;

procedure THYPluginControlsRepositoryEditor.actMoveToolbarItemDownExecute(
  Sender: TObject);
begin
  if (SelectedToolbarItem.Index<SelectedToolbarItem.Collection.Count-1)
    then SelectedToolbar.Index := SelectedToolbar.Index+1;
end;

function THYPluginControlsRepositoryEditor.GetSelectedToolbar: THYToolbarDef;
begin
  result := NIL;
  if (lvToolbars.Selected<>NIL)
    then result := THYToolbarDef(lvToolbars.Selected.Data)
end;

function THYPluginControlsRepositoryEditor.GetSelectedToolbarItem: THYToolbarItemDef;
begin
  result := NIL;
  if (lvToolbarItems.Selected<>NIL)
    then result := THYToolbarItemDef(lvToolbarItems.Selected.Data)
end;

procedure THYPluginControlsRepositoryEditor.ListToolbarItems(aToolbar: THYToolbarDef;
  aSelectedToolbarItem: THYToolbarItemDef);
var i: integer;
    newitem: TListItem;
    s: string;
begin
  if (csDestroying in ComponentState) then Exit;

  lvToolbarItems.Items.BeginUpdate;
  lvToolbarItems.Items.Clear;
  try
    if (aToolbar=NIL) then Exit;

    for i := 0 to aToolbar.Items.Count-1 do begin
      newitem := lvToolbarItems.Items.Add;

      s := '';
      if (aToolbar.Items[i].Action<>NIL)
        then s := TAction(aToolbar.Items[i].Action).Caption;
      if (s='') then s := '<No Caption>';

      newitem.Caption := s;
      newitem.Data := aToolbar.Items[i];

      if (aToolbar.Items[i]=aSelectedToolbarItem)
        then newitem.Selected := TRUE;

      if (newitem.Caption='') then newitem.Caption := '<No Caption>';
    end;
  finally
    lvToolbarItems.Items.EndUpdate;
  end;
end;

procedure THYPluginControlsRepositoryEditor.ListToolbars(
  aSelectedToolbar: THYToolbarDef);
var i: integer;
    newitem: TListItem;
begin
  if (csDestroying in ComponentState) then Exit;

  lvToolbars.Items.BeginUpdate;
  lvToolbars.Items.Clear;
  try
    for i := 0 to ControlsRepository.Toolbars.Count-1 do begin
      newitem := lvToolbars.Items.Add;
      newitem.Caption := ControlsRepository.Toolbars[i].Name;

      newitem.Data := ControlsRepository.Toolbars[i];

      if (ControlsRepository.Toolbars[i]=aSelectedToolbar)
        then newitem.Selected := TRUE;

      if (newitem.Caption='') then newitem.Caption := '<No Caption>';
    end;
  finally
    lvToolbars.Items.EndUpdate;
  end;
end;

procedure THYPluginControlsRepositoryEditor.SelectItemInObjectInspector(
  const aPersistent: TPersistent);
begin
  {$IFDEF DESIGNTIME}
  if not (csDestroying in ComponentState) and (Designer<>NIL) 
    then Designer.SelectComponent(aPersistent);
  {$ENDIF}
end;

procedure THYPluginControlsRepositoryEditor.lvToolbarItemsChange(
  Sender: TObject; Item: TListItem; Change: TItemChange);
begin
  SelectItemInObjectInspector(SelectedToolbarItem);
end;

procedure THYPluginControlsRepositoryEditor.lvToolbarsChange(
  Sender: TObject; Item: TListItem; Change: TItemChange);
begin
  ListToolbarItems(SelectedToolbar, NIL);

  SelectItemInObjectInspector(SelectedToolbar);
end;

procedure THYPluginControlsRepositoryEditor.Notification(AComponent: TComponent;
  Operation: TOperation);
begin
  inherited;
   if Operation <> opRemove then exit;
   if AComponent = ControlsRepository then begin
     Release();
   end;
end;

end.
