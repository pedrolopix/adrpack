namespace RemObjects.Hydra.Actions;

interface

uses
  System.Collections,
  System.ComponentModel,
  System.ComponentModel.Design.Serialization,
  System.Runtime.InteropServices;

type
  {$REGION Design Time Attributes}  
  {$IFDEF DESIGN}
  [Serializable]
  [TypeConverter('RemObjects.Hydra.Designtime.ToolbarListTypeConverter, '+DesigntimeConsts.DesigntimeAssembly)]
  [DesignerSerializer('RemObjects.Hydra.Designtime.ToolbarListSerializer, '+DesigntimeConsts.DesigntimeAssembly, DesigntimeConsts.CodeDomSerializer)]
  {$ENDIF}
  {$ENDREGION}
  ToolbarList = public class(Component, IList)
  private
    method set_Toolbars(aIndex: Int32; aValue: Toolbar);
    method get_Count: Int32;
    fToolbars: ArrayList := new ArrayList(); implements IList;
    
  public 
    constructor;
    
    {$REGION Design-Time Attributes}
    {$IFDEF DESIGN}
    [Browsable(false)]
    [DesignerSerializationVisibility(DesignerSerializationVisibility.Hidden)]
    {$ENDIF}
    {$ENDREGION}
    property Count: Int32 read get_Count;

    property Toolbars[aIndex: Int32]: Toolbar read GetToolbarAt write set_Toolbars; default;
    method GetToolbarAt(aIndex: Int32): Toolbar;
    
    {$REGION Design-Time Attributes}
    {$IFDEF DESIGN}
    [Browsable(false)]
    [DesignerSerializationVisibility(DesignerSerializationVisibility.Hidden)]
    {$ENDIF}
    {$ENDREGION}
    property Actions: ActionList;

    method &Add(aToolbar: Toolbar);
    method &Remove(aToolbar: Toolbar);
    method &RemoveAt(aIndex: Integer);
    method Insert(aIndex:Integer; aToolbar: Toolbar);
    method Clear();

    method Assign(Src: Object); virtual;
  end;

  {$REGION Design Time Attributes}  
  {$IFDEF DESIGN}
  [Serializable]
  {$ENDIF}
  {$ENDREGION}
  MenuItemList = public class(Component, IList)
  private
    method get_MenuItems(aIndex: Int32): MenuItem;
    method set_MenuItems(aIndex: Int32; aValue: MenuItem);
    method get_Count: Int32;
    fOwner: MenuItem;
    fMenuItems: ArrayList := new ArrayList(); implements IList;
  public 
    constructor (aOwner: MenuItem);
    
    {$REGION Design-Time Attributes}
    {$IFDEF DESIGN}
    [Browsable(false)]
    [DesignerSerializationVisibility(DesignerSerializationVisibility.Hidden)]
    [Category('MenuItems')]
    {$ENDIF}
    {$ENDREGION}
    property Count: Int32 read get_Count;

    property MenuItems[aIndex: Int32]: MenuItem read get_MenuItems write set_MenuItems; default;

    method &Add(aMenuItem: MenuItem);
    method &Remove(aMenuItem: MenuItem);
    method &RemoveAt(aIndex: Integer);
    method Insert(aIndex: Integer; aMenuItem: MenuItem);
    method Clear();
    
    method Assign(Src: Object); virtual;
  end;
    
implementation

{$REGION ToolbarList}
constructor ToolbarList; 
begin
  &Add(new MenuBar(Name := 'Main Menu'));
end;

method ToolbarList.Add(aToolbar: Toolbar); 
begin
  fToolbars.Add(aToolbar);
  aToolbar.OwnerList := self;
end;

method ToolbarList.Insert(aIndex:Integer; aToolbar: Toolbar); 
begin
  fToolbars.Insert(aIndex, aToolbar);
  aToolbar.OwnerList := self;
end;

method ToolbarList.Remove(aToolbar: Toolbar); 
begin
  aToolbar.OwnerList := nil;
  fToolbars.Remove(aToolbar);
end;

method ToolbarList.RemoveAt(aIndex: Integer); 
begin
  self[aIndex].OwnerList := nil;
  fToolbars.RemoveAt(aIndex);
end;

method ToolbarList.Clear(); 
begin
  fToolbars.Clear();
end;

method ToolbarList.GetToolbarAt(aIndex: Int32): Toolbar;
begin
  result := fToolbars[aIndex] as Toolbar;
end;

method ToolbarList.set_Toolbars(aIndex: Int32; aValue: Toolbar);
begin
  fToolbars[aIndex] := aValue;
end;

method ToolbarList.get_Count: Int32;
begin
  result := fToolbars.Count;
end;

method ToolbarList.Assign(Src: Object); 
begin
  if Src is ToolbarList then begin
    fToolbars.Clear;
    for i: Integer := 0 to ToolbarList(src).fToolbars.Count -1 do begin
      var tb: MenuItem := MenuItem(Activator.CreateInstance(ToolbarList(src).fToolbars[i].GetType));
      
      tb.Assign(ToolbarList(src).fToolbars[i]);
      fToolbars.Add(tb);
    end;
  end else
   raise new Exception('Cannot assign, invalid type');
end;

{$ENDREGION}

{$REGION MenuItemList}

constructor MenuItemList(aOwner: MenuItem); 
begin
  fOwner := aOwner;
end;

method MenuItemList.get_MenuItems(aIndex: Int32): MenuItem;
begin
  result := fMenuItems[aIndex] as MenuItem;
end;

method MenuItemList.set_MenuItems(aIndex: Int32; aValue: MenuItem);
begin
  fMenuItems[aIndex] := aValue;
end;

method MenuItemList.get_Count: Int32;
begin
  result := fMenuItems.Count;
end;

method MenuItemList.Assign(Src: Object); 
begin
  if Src is MenuItemList then begin
    fMenuItems.Clear;
    for i: Integer := 0 to MenuItemList(src).fMenuItems.Count -1 do begin
      var tb: MenuItem := MenuItem(Activator.CreateInstance(MenuItemList(src).fMenuItems[i].GetType));
      
      tb.Assign(MenuItemList(src).fMenuItems[i]);
      fMenuItems.Add(tb);
    end;
  end else
   raise new Exception('Cannot assign, invalid type');
end;

method MenuItemList.Add(aMenuItem: MenuItem); 
begin
  fMenuItems.Add(aMenuItem);
  aMenuItem.Parent := fOwner;
end;

method MenuItemList.Insert(aIndex: Integer; aMenuItem: MenuItem); 
begin
  fMenuItems.Insert(aIndex, aMenuItem);
  aMenuItem.Parent := fOwner;
end;

method MenuItemList.Remove(aMenuItem: MenuItem); 
begin
  aMenuItem.Parent := nil;
  fMenuItems.Remove(aMenuItem);
end;

method MenuItemList.RemoveAt(aIndex: Integer); 
begin
  self[aIndex].Parent := nil;
  fMenuItems.RemoveAt(aIndex);
end;

method MenuItemList.Clear(); 
begin
  fMenuItems.Clear();
end;

{$ENDREGION}

end.