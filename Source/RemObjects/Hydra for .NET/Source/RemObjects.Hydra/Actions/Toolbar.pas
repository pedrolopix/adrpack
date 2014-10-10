namespace RemObjects.Hydra.Actions;

interface

uses
  System.ComponentModel;

type
  {$REGION Design Time Attributes}  
  {$IFDEF DESIGN}
  [Serializable]
  {$ENDIF}
  {$ENDREGION}
  MenuItem = public class
  private
    fCaption: String;
    fParent: MenuItem;
    method get_Caption: String;
    method set_OwnerList(value: ToolbarList);
    method get_OwnerList: ToolbarList;
  protected
    method Initialize; empty; virtual;
  public
    constructor;
    constructor (aName, aCaption: string);
    constructor (aName, aCaption: string; aImageIndex: Int32);
    constructor (aName, aCaption: string; aImageIndex: Int32; aAction: Action);
    
    property Name: String;
    property Caption: String read get_Caption write fCaption;
    
    {$REGION Designtime Attributes}
    {$IFDEF DESIGN}
    [TypeConverter('RemObjects.Hydra.Designtime.MenuItemActionTypeConverter, '+DesigntimeConsts.DesigntimeAssembly)]
    {$ENDIF}
    {$ENDREGION}
    property Action: Action;
    property ImageIndex: Int32;
    
    {$REGION Design Time Attributes}  
    {$IFDEF DESIGN}
    [Browsable(false)]
    {$ENDIF}
    {$ENDREGION}
    property OwnerList: ToolbarList read get_OwnerList assembly write set_OwnerList; virtual; //todo: remove for Chrome 1.5.7
    {$REGION Design Time Attributes}  
    {$IFDEF DESIGN}
    [Browsable(false)]
    {$ENDIF}
    {$ENDREGION}
    property Parent: MenuItem read fParent assembly write fParent;
    
    method Assign(Src: Object); virtual;
  end;
  
  {$REGION Design Time Attributes}  
  {$IFDEF DESIGN}
  [Serializable]
  [TypeConverter('RemObjects.Hydra.Designtime.MenuTypeConverter, '+DesigntimeConsts.DesigntimeAssembly)]
  {$ENDIF}
  {$ENDREGION}
  SubMenu = public class(MenuItem)
  private
    fItems: MenuItemList;
    method set_MenuItems(aIndex: Int32; value: MenuItem);
  protected
    method Initialize; override;
  public
    {$REGION Design Time Attributes}  
    {$IFDEF DESIGN}
    [Browsable(false)]
    {$ENDIF}
    {$ENDREGION}
    property Items: MenuItemList read fItems; 
    
    property Count: Int32 read Items.Count;

    property MenuItems[aIndex: Int32]: MenuItem read GetMenuItemAt write set_MenuItems; default;
    method GetMenuItemAt(aIndex: Int32): MenuItem;
    method GetMenuItemAsSubMenuAt(aIndex: Int32): SubMenu;
    
    method &Add(aMenuItem: MenuItem);
    method &Remove(aMenuItem: MenuItem);
    
    method Assign(Src: Object); override;
  end;

  {$REGION Design Time Attributes}  
  {$IFDEF DESIGN}
  [Serializable]
  {$ENDIF}
  {$ENDREGION}
  Toolbar = public class(SubMenu)
  private
    fOwnerList: ToolbarList;
  protected
  public
    property OwnerList: ToolbarList read fOwnerList assembly write fOwnerList; override;
  end;
  
  {$REGION Design Time Attributes}  
  {$IFDEF DESIGN}
  [Serializable]
  {$ENDIF}
  {$ENDREGION}
  MenuBar = public class(Toolbar)
  private
  protected
  public
  end;  
    
implementation

constructor MenuItem; 
begin
  Initialize();
end;

constructor MenuItem(aName, aCaption: string); 
begin
  constructor;
  Name := aName;
  Caption := aCaption;
end;

constructor MenuItem(aName, aCaption: string; aImageIndex: Int32); 
begin
  constructor(aName, aCaption);
  ImageIndex := aImageIndex;
end;

constructor MenuItem(aName, aCaption: string; aImageIndex: Int32; aAction: Action); 
begin
  constructor(aName, aCaption, aImageIndex);
  Action := aAction;
end;

method MenuItem.Assign(Src: Object); 
begin
  if Src is MenuItem then begin
    Name := MenuItem(Src).Name;
    Caption := MenuItem(Src).Caption;
    Action := MenuItem(Src).Action;
    ImageIndex := MenuItem(Src).ImageIndex;
  end else
    raise new Exception('Cannot assign, invalid type');
end;

method MenuItem.get_OwnerList: ToolbarList;
begin
  result := Parent.OwnerList;
end;

method MenuItem.set_OwnerList(value: ToolbarList);
begin
  Parent.OwnerList := value;
end;

method MenuItem.get_Caption: String;
begin
  if Length(fCaption) = 0 then exit(Name);
  exit(fCaption);
end;

{ SubMenu }

method SubMenu.Initialize; 
begin
  inherited;
  fItems := new MenuItemList(self);
end;

method SubMenu.Assign(Src: Object); 
begin
  if Src is SubMenu then 
    Items.Assign(SubMenu(Src).Items)
  else
    raise new Exception('Cannot assign, invalid type');
    
  inherited Assign(Src);
end;

method SubMenu.Add(aMenuItem: MenuItem); 
begin
  Items.Add(aMenuItem);
end;

method SubMenu.Remove(aMenuItem: MenuItem); 
begin
  Items.Remove(aMenuItem);
end;

method SubMenu.GetMenuItemAt(aIndex: Int32): MenuItem;
begin
  result := Items[aIndex];
end;

method SubMenu.set_MenuItems(aIndex: Int32; value: MenuItem);
begin
  Items[aIndex] := value;
end;

method SubMenu.GetMenuItemAsSubMenuAt(aIndex: Int32): SubMenu; 
begin
  result := Items[aIndex] as SubMenu;
end;

end.