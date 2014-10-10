namespace RemObjects.Hydra;

interface

uses
  System.Collections;

type
  PluginDescriptor = public abstract class(MarshalByRefObject)
  assembly
    constructor(aModule: LoadedModule);
  public
    method ToString: string; override;

    method CheckPluginInterface(aInterface: &Type): boolean; abstract;
    method CheckPluginAttribute(aAttribute: &Type; aInherited: boolean): boolean; abstract;
    method CheckPluginAttribute(aAttribute: &Type): boolean; 
    method CheckPluginType(aType: string): boolean; abstract;
    
    property &Module: LoadedModule; readonly;
    property Name: string read; abstract;
    property UserData: string read; abstract;
  end;
  
  ManagedPluginDescriptor = public class(PluginDescriptor)
  assembly
    constructor(aModule: LoadedModule; aType: &Type);
  private
    method get_UserData: string;
  public
    property &Type: &Type; readonly;
    property Name: string read &Type.FullName; override;
    property UserData: string read get_UserData; override;
    
    method CheckPluginInterface(aInterface: &Type): boolean; override;
    method CheckPluginAttribute(aAttribute: &Type; aInherited: boolean): boolean; override;
    method CheckPluginType(aType: string): boolean; override;
    
  end;
  
  UnmanagedPluginDescriptor = public class(PluginDescriptor)
  assembly
    constructor(aModule: LoadedUnmanagedModule; aUnmanagedPluginDescriptor: IHYCrossPlatformPluginDescriptor);
  private
    fName: string;
    fUserData: string;
  public
    property &Type: &Type; readonly;
    property UnmanagedPluginDescriptor: IHYCrossPlatformPluginDescriptor; readonly;
    property Name: string read fName; override;
    property UserData: string read fUserData; override;

    method CheckPluginInterface(aInterface: &Type): boolean; override;
    method CheckPluginAttribute(aAttribute: &Type; aInherited: boolean): boolean; override;
    method CheckPluginType(aType: string): boolean; override;

  end;

  PluginList = public class(MarshalByRefObject, IEnumerable)
  private
    fPlugins: Hashtable := new Hashtable;
    method get_Items(aName: string): PluginDescriptor;
  protected
  public
    constructor; empty;
    method Add(aPlugin: PluginDescriptor);
    method Remove(aPlugin: PluginDescriptor);
    method GetEnumerator: IEnumerator; iterator;
    method ToArray: array of PluginDescriptor;
    property Items[aName: string]: PluginDescriptor read get_Items; default;
  end;
  
implementation

method PluginList.GetEnumerator: IEnumerator; 
begin
  for each p: PluginDescriptor in fPlugins.Values do
    yield(p);
end;

method PluginList.Add(aPlugin: PluginDescriptor); 
begin
  fPlugins.Add(aPlugin.Name, aPlugin);
end;

method PluginList.Remove(aPlugin: PluginDescriptor); 
begin
  fPlugins.Remove(aPlugin.Name);
end;

method PluginList.ToArray: array of PluginDescriptor; 
begin
  result := new PluginDescriptor[fPlugins.Count];
  var i: Int32 := 0;
  for each p: PluginDescriptor in fPlugins.values do begin
    result[i] := p;  
    inc(i);
  end;
end;

method PluginList.get_Items(aName: string): PluginDescriptor;
begin
  result := fPlugins[aName] as PluginDescriptor;
end;

{ ManagedPluginDescriptor }

constructor ManagedPluginDescriptor(aModule: LoadedModule; aType: &Type); 
begin
  inherited constructor(aModule);
  &Type := aType;
end;

method ManagedPluginDescriptor.CheckPluginInterface(aInterface: &Type): boolean; 
begin
  for each t: &Type in &Type.GetInterfaces do begin
    if t = aInterface then exit(true);
  end;
end;

method ManagedPluginDescriptor.CheckPluginAttribute(aAttribute: &Type; aInherited: boolean): boolean; 
begin
  result := length(&Type.GetCustomAttributes(aAttribute, aInherited)) > 0;
end;

method ManagedPluginDescriptor.CheckPluginType(aType: string): boolean; 
begin
  aType := aType.ToLower();
  for each a: Attribute in &Type.GetCustomAttributes(typeof(PluginTypeAttribute), false) do begin
    var lName := a.GetType().Name.ToLower();
    if lName.EndsWith('attribute') then 
      lName := lName.Substring(0,lName.Length-9);
    if lName = aType then exit(true);
  end;
end;

method ManagedPluginDescriptor.get_UserData: string;
begin
  for each a: PluginAttribute in &Type.GetCustomAttributes(typeof(PluginAttribute), false) do
    if assigned(a.UserData) then
      exit(a.UserData);
end;

{UnmanagedPluginDescriptor }

constructor UnmanagedPluginDescriptor(aModule: LoadedUnmanagedModule; aUnmanagedPluginDescriptor: IHYCrossPlatformPluginDescriptor); 
begin
  inherited constructor(aModule);
  UnmanagedPluginDescriptor := aUnmanagedPluginDescriptor;
  fName := aUnmanagedPluginDescriptor.Name;
  fUserData := aUnmanagedPluginDescriptor.UserData;
end;

method UnmanagedPluginDescriptor.CheckPluginInterface(aInterface: &Type): boolean; 
begin
  var lGuid := aInterface.GUID;
  result := UnmanagedPluginDescriptor.CheckPluginInterface(lGuid);
end;

method UnmanagedPluginDescriptor.CheckPluginAttribute(aAttribute: &Type; aInherited: boolean): boolean; 
begin
  result := false; // unmanaged plugins cannot have attributes
end;

method UnmanagedPluginDescriptor.CheckPluginType(aType: string): boolean; 
begin
  result := UnmanagedPluginDescriptor.CheckPluginType(aType);
end;

{ PluginDescriptor }

method PluginDescriptor.ToString: string; 
begin
  result := Name;
end;

constructor PluginDescriptor(aModule: LoadedModule); 
begin
  &Module := aModule;
end;

method PluginDescriptor.CheckPluginAttribute(aAttribute: &Type): boolean; 
begin
  CheckPluginAttribute(aAttribute, true);
end;

end.