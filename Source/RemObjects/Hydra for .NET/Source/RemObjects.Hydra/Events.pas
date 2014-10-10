namespace RemObjects.Hydra;

interface

type
  ActionExecuteEventArgs = public class(EventArgs)
  private
  protected
  public
    constructor(aAction: Action);
    property Action: Action; readonly;
  end;
  
  ActionExecuteEventHandler = public delegate(aSender: Object; aArgs: ActionExecuteEventArgs);
  
implementation

constructor ActionExecuteEventArgs(aAction: Action); 
begin
  Action := aAction;
end;

end.