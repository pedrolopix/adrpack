namespace RemObjects.Hydra.Internal;

interface

uses
  System.IO,
  System.Xml;
  
type
  ActionAndToolbarStreamer = assembly class
  private
    fActions: ActionList;
    fToolbars: ToolbarList;
    fMenuItems: MenuItemList;
    
    method AddMenuItem(aNode: XmlNode; aMenuItem: MenuItem): XmlNode;
        
  protected
    method LoadActions(aNode: XmlNode);
    method LoadToolbars(aNode: XmlNode);
    method LoadMenuItems(aNode: XmlNode; aMenuItems: MenuItemList);
    
    method SaveActions(aNode: XmlNode);
    method SaveToolbars(aNode: XmlNode);
    //method SaveMenuItems(aNode: XmlNode);
    
    method FindActionByName(aName: String): Action;
    
  public
    constructor (aActions: ActionList; aToolbars: ToolbarList);
    
    method LoadFromStream(aStream: Stream);
    method SaveToStream(aStream: Stream);
    method SaveToString: String;
    method SaveToXml: XmlDocument;
    
    property Actions: ActionList read fActions;
    property Toolbars: ToolbarList read fToolbars;
    
  end;
  
implementation

constructor ActionAndToolbarStreamer(aActions: ActionList; aToolbars: ToolbarList); 
require
  assigned(aActions);
  assigned(aToolbars);
begin
  fActions := aActions;
  fToolbars := aToolbars;
end;

method ActionAndToolbarStreamer.LoadFromStream(aStream: Stream); 
var
  xml: XmlDocument;
  root: XmlNode;
begin
  Toolbars.Clear;
  //MenuItems.Clear;
  xml := new XmlDocument;
  xml.Load(aStream);
  root := xml.DocumentElement;
  if root.Name <> 'hydra' then exit;
  LoadActions(root['actions']);
  LoadToolbars(root);
end;

method ActionAndToolbarStreamer.SaveToXml: XmlDocument; 
var
  xml: XmlDocument;
begin
  xml := new XmlDocument;
  var root: XmlNode := xml.CreateElement('hydra');
  xml.AppendChild(root);
  SaveActions(root.AppendChild(xml.CreateElement('actions')));
  SaveToolbars(root);
  result := xml;
end;

method ActionAndToolbarStreamer.SaveToStream(aStream: Stream); 
begin  
  SaveToXml().Save(aStream);
end;

method ActionAndToolbarStreamer.SaveToString: String; 
begin
  result := SaveToXml().OuterXml;
end;

method ActionAndToolbarStreamer.LoadActions(aNode: XmlNode); 
begin
  if aNode.HasChildNodes then
    for i: Integer := 0 to aNode.ChildNodes.Count - 1 do
      with n := aNode.ChildNodes.Item(i) do begin
        if n.Name = 'action' then begin
          var a: Action := new Action;
          a.Name := n.Attributes['name'].Value;
          a.Caption := n.Attributes['caption'].Value;
          a.ImageIndex := Int32.Parse(n.Attributes['image'].Value);
          Actions.Add(a);
        end;
      end;
end;

method ActionAndToolbarStreamer.LoadToolbars(aNode: XmlNode); 
begin
  if aNode.HasChildNodes then
    for i: Integer := 0 to aNode.ChildNodes.Count - 1 do
      with n := aNode.ChildNodes.Item(i) do begin  
        
        var t: ToolBar := nil;
        if n.Name = 'toolbar' then 
          t := new Toolbar
        else if n.Name = 'menubar' then 
          t := new Menubar;
        
        if assigned(t) then begin
          t.Name := n.Attributes['name'].Value;
          t.Caption := n.Attributes['caption'].Value;
          t.ImageIndex := Int32.Parse(n.Attributes['image'].Value);
          if Assigned(n.Attributes['action'])
            then t.Action := FindActionByName(n.Attributes['action'].Value);
          Toolbars.Add(t);
          if aNode.HasChildNodes then
            LoadMenuItems(n, SubMenu(t).Items);
        end;
        
      end;  
end;

method ActionAndToolbarStreamer.LoadMenuItems(aNode: XmlNode; aMenuItems: MenuItemList);
var
  m: MenuItem;
begin
  if aNode.HasChildNodes then
    for i: Integer := 0 to aNode.ChildNodes.Count - 1 do
      with n := aNode.ChildNodes.Item(i) do begin
        if n.Name = 'menu'
          then m := new SubMenu else
        if n.Name = 'item'
          then m := new MenuItem else continue;
        m.Name := n.Attributes['name'].Value;
        m.Caption := n.Attributes['caption'].Value;
        m.ImageIndex := Int32.Parse(n.Attributes['image'].Value);
        if Assigned(n.Attributes['action'])
          then m.Action := FindActionByName(n.Attributes['action'].Value);
        aMenuItems.Add(m);
        if n.HasChildNodes
          then LoadMenuItems(n, SubMenu(m).Items);
      end;
end;

method ActionAndToolbarStreamer.SaveActions(aNode: XmlNode); 
begin
  var xml := aNode.OwnerDocument;
  for i: Integer := 0 to Actions.Count - 1 do begin
    with e := aNode.AppendChild(xml.CreateElement('action')).Attributes, a := Actions.Actions[i] do begin
      e.Append(xml.CreateAttribute('name')).Value := a.Name;
      e.Append(xml.CreateAttribute('caption')).Value := a.Caption;
      e.Append(xml.CreateAttribute('image')).Value := a.ImageIndex.ToString;
    end;
  end;
end;

method ActionAndToolbarStreamer.SaveToolbars(aNode: XmlNode); 
begin
  var xml := aNode.OwnerDocument;  
  for i: Integer := 0 to Toolbars.Count - 1 do begin
    var e: XmlNode;
    if Toolbars.Toolbars[i] is MenuBar then
      e := aNode.AppendChild(aNode.OwnerDocument.CreateElement('menubar'))
    else
      e := aNode.AppendChild(aNode.OwnerDocument.CreateElement('toolbar'));
          
    with t := Toolbars.Toolbars[i], a := e.Attributes do begin
      a.Append(xml.CreateAttribute('name')).Value := t.Name;
      a.Append(xml.CreateAttribute('caption')).Value := t.Caption;
      a.Append(xml.CreateAttribute('image')).Value := t.ImageIndex.ToString();
      if Assigned(t.Action) then
        a.Append(xml.CreateAttribute('action')).Value := t.Action.Name;
      for j: Integer := 0 to t.Items.Count - 1 do
        AddMenuItem(e, t.Items[j]);
    end;
    
  end;  
end;

method ActionAndToolbarStreamer.AddMenuItem(aNode: XmlNode; aMenuItem: MenuItem): XmlNode;
begin
  var xml := aNode.OwnerDocument;
  var e: XmlNode;
  if aMenuItem is SubMenu then 
    e := aNode.AppendChild(xml.CreateElement('menu'))
  else 
    e := aNode.AppendChild(xml.CreateElement('item'));  
  with a := e.Attributes do begin
    a.Append(xml.CreateAttribute('name')).Value := aMenuItem.Name;
    a.Append(xml.CreateAttribute('caption')).Value := aMenuItem.Caption;
    a.Append(xml.CreateAttribute('image')).Value := aMenuItem.ImageIndex.ToString();  
    if Assigned(aMenuItem.Action) then
      a.Append(xml.CreateAttribute('action')).Value := aMenuItem.Action.Name;    
  end;
  if aMenuItem is SubMenu then
    with m := SubMenu(aMenuItem) do
      for i: Integer := 0 to m.Items.Count - 1 do
        AddMenuItem(e, m.Items[i]);
  result := e;
end;

{method ActionAndToolbarStreamer.SaveMenuItems(aNode: XmlNode); 
begin
  for i: Integer := 0 to MenuItems.Count - 1 do
    AddMenuItem(aNode, MenuItems[i]);
end;}

method ActionAndToolbarStreamer.FindActionByName(aName: String): Action; 
begin
  for i: Integer := 0 to Actions.Count - 1 do
    with a := Actions.Actions[i] do
      if a.Name = aName then exit(a);
end;

end.