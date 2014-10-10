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
  [TypeConverter('RemObjects.Hydra.Designtime.ActionListTypeConverter, '+DesigntimeConsts.DesigntimeAssembly)]
  [DesignerSerializer('RemObjects.Hydra.Designtime.ActionListSerializer, '+DesigntimeConsts.DesigntimeAssembly, DesigntimeConsts.CodeDomSerializer)]
  {$ENDIF}
  {$ENDREGION}
  ActionList = public class(Component, IList)
  private
    method set_Actions(aIndex: Int32; aValue: Action);
    method set_Content(value: String);
    method get_Content: String;
    method get_Count: Int32;
    fActions: ArrayList := new ArrayList(); implements IList;
    
    {$REGION IHYCrossPlatformActionList}
    property Content: String read get_Content write set_Content;
    {$ENDREGION}
    
  public 
    method &Add(aAction: Action);
    method &Add(aName, aCaption: string; aImageIndex: Int32): Action; 
    method &Add(aName, aCaption: string; aImageIndex: Int32; aExecute: EventHandler): Action; 
    method Clear;
    method IndexOf(aAction: Action): Int32;
    method IndexOf(aName: string; aIgnoreCase: Boolean := false): Integer;
    method FindByName(aActionName: string): Action;

    {$REGION Design-Time Attributes}
    {$IFDEF DESIGN}
    [Browsable(false)]
    [DesignerSerializationVisibility(DesignerSerializationVisibility.Hidden)]
    [Category('Actions')]
    {$ENDIF}
    {$ENDREGION}
    property Count: Int32 read get_Count;

    {$REGION IEnumerable}
    //method GetEnumerator: IEnumerator; 
    {$ENDREGION}

    property Actions[aIndex: Int32]: Action read GetActionAt write set_Actions; default;
    method GetActionAt(aIndex: Int32): Action;

    property InternalList: ArrayList read fActions;
  end;
  
implementation

{method ActionList.GetEnumerator: IEnumerator; 
begin
  result := fActions.GetEnumerator();
end;}

method ActionList.GetActionAt(aIndex: Int32): Action;
begin
  result := fActions[aIndex] as Action;
end;

method ActionList.set_Actions(aIndex: Int32; aValue: Action);
begin
  fActions[aIndex] := aValue;
end;

method ActionList.get_Content: String;
begin
  //ToDo: save to xml
  result := '<hydra />';
end;

method ActionList.set_Content(value: String);
begin
  //ToDo: load from
  fActions.Clear();
end;

method ActionList.get_Count: Int32;
begin
  result := fActions.Count;
end;

method ActionList.Add(aAction: Action); 
begin
  fActions.Add(aAction);
end;

method ActionList.Add(aName, aCaption: string; aImageIndex: Int32): Action; 
begin
  result := new Action(aName, aCaption, aImageIndex);
  Add(result);
end;

method ActionList.Add(aName, aCaption: string; aImageIndex: Int32; aExecute: EventHandler): Action; 
begin
  result := new Action(aName, aCaption, aImageIndex, aExecute);
  Add(result);
end;

method ActionList.Clear; 
begin
  fActions.Clear();
end;

method ActionList.IndexOf(aAction: Action): Int32; 
begin
  result := fActions.IndexOf(aAction);
end;

method ActionList.IndexOf(aName: string; aIgnoreCase: Boolean := false): Integer; 
begin
  for i:Integer := 0 to fActions.Count -1 do begin
    if String.Compare(Action(fActions[i]).Name, aName, aIgnoreCase) = 0 then
     exit(i);
  end;
  exit(-1);
end;

method ActionList.FindByName(aActionName: string): Action; 
begin
  for i: Int32 := 0 to fActions.Count-1 do
    if Actions[i].Name = aActionName then exit(Actions[i]);
end;

end.