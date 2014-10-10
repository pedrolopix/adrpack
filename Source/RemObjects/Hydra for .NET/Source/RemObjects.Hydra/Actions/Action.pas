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
  Action = public class
  private
    fCaption: String;
    method get_Caption: String;
  protected
  public
    constructor; empty;
    constructor(aName, aCaption: string; aImageIndex: Int32); 
    constructor(aName, aCaption: string; aImageIndex: Int32; aExecute: EventHandler); 

    {$REGION Design Time Attributes}  
    {$IFDEF DESIGN}
    [Category('Action')]
    {$ENDIF}
    {$ENDREGION}
    property Name: String;
    {$REGION Design Time Attributes}  
    {$IFDEF DESIGN}
    [Category('Action')]
    {$ENDIF}
    {$ENDREGION}
    property Caption: String read get_Caption write fCaption;
    {$REGION Design Time Attributes}  
    {$IFDEF DESIGN}
    [Category('Action')]
    {$ENDIF}
    {$ENDREGION}
    property ImageIndex: Int32 := -1;
    {$REGION Design Time Attributes}  
    {$IFDEF DESIGN}
    [Category('Action')]
    {$ENDIF}
    {$ENDREGION}
    event Execute: EventHandler;
    
    method Assign(Src: Object); virtual;
    method ToString: String; override;
  end;
  
implementation

constructor Action(aName, aCaption: string; aImageIndex: Int32); 
begin
  Name := aName;
  Caption := aCaption;
  ImageIndex := aImageIndex;
end;

constructor Action(aName, aCaption: string; aImageIndex: Int32; aExecute: EventHandler); 
begin
  constructor(aName, aCaption, aImageIndex);
  Execute += aExecute;
end;

method Action.get_Caption: String;
begin
  if Length(fCaption) = 0 then exit(Name);
  exit(fCaption);
end;

method Action.Assign(Src: Object); 
begin
  if Src is Action then begin
    Name := Action(Src).Name;
    fcaption := Action(Src).fCaption;
    ImageIndex := Action(Src).ImageIndex;
    Execute := EventHandler(Action(Src).Execute.Clone);
  end else 
    raise new Exception('Invalid type, cannot assign');
end;

method Action.ToString: String; 
begin
  if length(Caption) > 0 then 
    exit(Caption)
  else
    exit(inherited);
end;

end.