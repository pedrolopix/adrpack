namespace RemObjects.Hydra.Internal;

interface

type
  PluginActions = public class(IHYCrossPlatformActions)
  private
    method get_ActionDefintions: String;
    fSupportsActions: ISupportsActions;
    fToolbarList: ToolbarList;
  protected
  public
    constructor (aSupportsActions: ISupportsActions);
    {$REGION IHYCrossPlatformActions}
    property ActionDefintions: String read get_ActionDefintions;
    method InvokeAction(aActionName: String);
    method GetActionImages: Int32;
    {$ENDREGION}
  end;
  
implementation

constructor PluginActions(aSupportsActions: ISupportsActions); 
begin
  fSupportsActions := aSupportsActions;
  fToolbarList := fSupportsActions.Toolbars;
end;

method PluginActions.get_ActionDefintions: String;
begin
  with s := new ActionAndToolbarStreamer(fToolbarList.Actions, fToolbarList) do 
    result := s.SaveToString;
end;

method PluginActions.InvokeAction(aActionName: String); 
begin
  fSupportsActions.InvokeAction(fToolbarList.Actions.FindByName(aActionName));
end;

method PluginActions.GetActionImages: Int32; 
begin
  result := iif(assigned(fSupportsActions.Images), fSupportsActions.Images.Handle, 0);
end;

end.