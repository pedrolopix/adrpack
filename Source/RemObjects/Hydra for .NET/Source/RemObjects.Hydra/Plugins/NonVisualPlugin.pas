namespace RemObjects.Hydra;

interface

uses 
  System.ComponentModel,
  System.Windows.Forms,
  System.Reflection;

type
  {$REGION Design-Time Attributes}	
  [ToolboxItem(false)]
  {$IFDEF ENABLELICENSE}
  [LicenseProvider(typeof(ROLicenseProvider))]
  {$ENDIF}
  {$ENDREGION}
  [Plugin, NonVisualPlugin]
  NonVisualPlugin = public class(System.ComponentModel.Component, IBasePlugin, IPlugin, IHYCrossPlatformNonVisualPlugin, INonVisualPlugin, IPluginActions, IHYCrossPlatformActions, ISupportsActions)
  private
    fPluginActions: PluginActions; implements IHYCrossPlatformActions;
    {$REGION Licensing}
    {$IFDEF ENABLELICENSE}
    fLicense: License;
    {$ENDIF}
    {$ENDREGION}
    {$REGION IHYCrossPlatformNonVisualPlugin}
    method Start; virtual;
    method Stop; virtual;
    method Resume; virtual;
    method Pause; virtual;
    {$ENDREGION}
    {$REGION ISupportsActions}
    method InvokeAction(aAction: Action);
    {$ENDREGION}
  protected
    {$REGION IPlugin & IHYCrossPlatformPlugin}
    property Host: IHYCrossPlatformHost;
    property InstanceID: Int32 := PluginServices.GetNextID; readonly;
    {$ENDREGION}
  public
    event OnStart: EventHandler;
    event OnStop: EventHandler;
    event OnResume: EventHandler;
    event OnPause: EventHandler;
  public
    constructor; 
    
    {$REGION Design-Time Attributes}
    {$IFDEF DESIGN}
    [DesignerSerializationVisibility(DesignerSerializationVisibility.Content)]
    [Editor('RemObjects.Hydra.Designtime.ActionListEditor, '+DesigntimeConsts.DesigntimeAssembly, DesigntimeConsts.UITypeEditor)]
    [Category('Hydra Actions')]
    {$ENDIF}
    {$ENDREGION}
    property Actions: ActionList := new ActionList(); readonly;
    {$REGION Design-Time Attributes}
    {$IFDEF DESIGN}
    [DesignerSerializationVisibility(DesignerSerializationVisibility.Content)]
    [Editor('RemObjects.Hydra.Designtime.ToolbarAndMenuEditor, '+DesigntimeConsts.DesigntimeAssembly, DesigntimeConsts.UITypeEditor)]
    [Category('Hydra Actions')]
    {$ENDIF}
    {$ENDREGION}
    property Toolbars: ToolbarList := new ToolbarList(); readonly;
    {$REGION Design-Time Attributes}
    {$IFDEF DESIGN}
    [Category('Hydra Actions')]
    {$ENDIF}
    {$ENDREGION}
    property Images: ImageList;
    {$REGION Design-Time Attributes}
    {$IFDEF DESIGN}
    [Category('Hydra Actions')]
    {$ENDIF}
    {$ENDREGION}
    event ActionExecute: ActionExecuteEventHandler;
  end;
  
implementation

constructor NonVisualPlugin; 
begin
  Toolbars.Actions := Actions;
  fPluginActions := new PluginActions(self);
  {$REGION Licensing}
  {$IFDEF ENABLELICENSE}
  fLicense := LicenseManager.Validate(typeof(NonVisualPlugin), self);
  {$ENDIF}
  {$ENDREGION}
end;

{$REGION IHYCrossPlatformNonVisualPlugin}
method NonVisualPlugin.Start; 
begin
  if assigned(OnStart) then OnStart(self, EventArgs.Empty);
end;

method NonVisualPlugin.Stop;
begin
  if assigned(OnStop) then OnStop(self, EventArgs.Empty);
end;

method NonVisualPlugin.Pause;
begin
  if assigned(OnPause) then OnPause(self, EventArgs.Empty);
end;

method NonVisualPlugin.Resume;
begin
  if assigned(OnResume) then OnResume(self, EventArgs.Empty);
end;
{$ENDREGION}

{$REGION ISupportsActions}
method NonVisualPlugin.InvokeAction(aAction: Action); 
begin
  if assigned(ActionExecute) then ActionExecute(self, new ActionExecuteEventArgs(aAction));
end;
{$ENDREGION}

end.