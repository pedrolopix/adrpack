namespace RemObjects.Hydra;

interface

uses 
  System.Collections,
  System.ComponentModel,
  System.Reflection,
  System.Runtime.InteropServices,
  System.Windows.Forms;  
  
type
  {$REGION Design-Time Attributes}	
  [ToolboxItem(false)]
  {$IFDEF ENABLELICENSE}
  [LicenseProvider(typeof(ROLicenseProvider))]
  {$ENDIF}
  {$ENDREGION}
  [Plugin, VisualPlugin]
  VisualPlugin = public class(System.Windows.Forms.UserControl, IBasePlugin, IPlugin, IPluginActions, IHYCrossPlatformVisualPlugin, IVisualPlugin, IWinFormsVisualPlugin, IHYCrossPlatformActions, ISupportsActions)
  private
    fPluginActions: PluginActions; implements IHYCrossPlatformActions;
    fParentHandle: IntPtr;
    {$REGION Licensing}
    {$IFDEF ENABLELICENSE}
    fLicense: License;
    {$ENDIF}
    {$ENDREGION}
    
    {$REGION IHYCrossPlatformVisualPlugin}
    method ShowParented(aParentHandle: System.IntPtr); 
    method SetSize(aWidth, aHeight: Int32);
    method HandleKeyboardAccelerator(aChar: word): boolean;
    method GetDialogCode: Int32;
    method GetHandle: Int32;
    method IHYCrossPlatformVisualPlugin_ProcessTabKey(aForward: boolean): boolean; implements IHYCrossPlatformVisualPlugin.ProcessTabKey;
    method IHYCrossPlatformVisualPlugin_Hide; implements IHYCrossPlatformVisualPlugin.Hide, IVisualPlugin.Hide;
    method IHYCrossPlatformVisualPlugin_Show; implements IHYCrossPlatformVisualPlugin.Show, IVisualPlugin.Show;
    property IHYCrossPlatformVisualPlugin_Visible: boolean read Visible write Visible; implements IHYCrossPlatformVisualPlugin.Visible, IVisualPlugin.Visible;
    {$ENDREGION}
    {$REGION IWinFormsVisualPlugin}
    method ShowParented(aParent: Control);
    {$ENDREGION}
    {$REGION ISupportsActions}
    method InvokeAction(aAction: Action);
    {$ENDREGION}
  {$REGION Tab Handling}
  private
    const 
      WM_TABOUTOFPLUGIN = $400+$001;

    var
      fUnmanagedHost: boolean := true;
    
    method GetParentForm(aControl: Control): Form;
    method SelectEntryControl(aForward: boolean): Boolean;
  protected
    method ChildSelectNextControl(aControl: ContainerControl; aForward: boolean; aTabStopOnly: Boolean; aNested: Boolean; aWrap: Boolean): Boolean; virtual;
    method OnParentChanged(e: EventArgs); override;
  {$ENDREGION}
    
  protected
    {$REGION IPlugin & IHYCrossPlatformPlugin}
    property Host: IHYCrossPlatformHost;
    property InstanceID: Int32 := PluginServices.GetNextID; readonly;
    {$ENDREGION}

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
  
  RemObjects.Hydra.Internal.UnsafeNativeMethods = public class  
  public
    [DllImport('user32.dll', CharSet := CharSet.Auto, ExactSpelling := true)]
    class method GetParent(hWnd: HandleRef): IntPtr; external;
    [DllImport('user32.dll', CharSet := CharSet.Auto, ExactSpelling := true)]
    class method SetParent(hWnd: IntPtr; hWndParent: IntPtr): IntPtr; external;
    [DllImport('user32.dll', ExactSpelling := true)]
    class method GetKeyState(key: Int32): Int16; external;
    [DllImport('user32.dll', ExactSpelling := true)]
    class method SendMessage(hWnd: IntPtr; Msg: UInt32; wParam, lParam: Int32): Int32; external;
  end;
      
implementation

constructor VisualPlugin; 
begin
  Toolbars.Actions := Actions;
  fPluginActions := new PluginActions(self);
  {$REGION Licensing}
  {$IFDEF ENABLELICENSE}
  fLicense := LicenseManager.Validate(typeof(VisualPlugin), self);
  {$ENDIF}
  {$ENDREGION}
end;

{$REGION IWinFormsVisualPlugin}
method VisualPlugin.ShowParented(aParent: Control); 
begin
  Parent := aParent;
  Show();
  Dock := DockStyle.Fill;
end;
{$ENDREGION}

{$REGION IHYCrossPlatformVisualPlugin}
method VisualPlugin.ShowParented(aParentHandle: IntPtr);
begin
  Show();
  fParentHandle := aParentHandle;
  RemObjects.Hydra.Internal.UnsafeNativeMethods.SetParent(Handle, aParentHandle);
end;

method VisualPlugin.IHYCrossPlatformVisualPlugin_Show; 
begin
  Show();
end;

method VisualPlugin.IHYCrossPlatformVisualPlugin_Hide; 
begin
  Hide();
end;

method VisualPlugin.SetSize(aWidth, aHeight: Int32); 
begin
  SetBounds(0,0, aWidth, aHeight);
end;

method VisualPlugin.HandleKeyboardAccelerator(aChar: word): boolean; 
begin
  result := ProcessDialogChar(Char(aChar));
end;

method VisualPlugin.GetDialogCode: Int32; 
begin
  result := $80 // DLGC_WANTCHARS    
end;

method VisualPlugin.GetHandle: Int32; 
begin
  result := Handle;
end;

method VisualPlugin.IHYCrossPlatformVisualPlugin_ProcessTabKey(aForward: boolean): boolean; 
begin
  if ContainsFocus then 
    result := ChildSelectNextControl(self, aForward, true, true, false)
  else
    result := SelectEntryControl(aForward);

  if fUnmanagedHost and (result = false) then
    result := UnsafeNativeMethods.SendMessage(fParentHandle, WM_TABOUTOFPLUGIN, iif(aForward, 1, 0), 0) = 1;
end;
{$ENDREGION}

{$REGION ISupportsActions}
method VisualPlugin.InvokeAction(aAction: Action); 
begin
  if assigned(ActionExecute) then ActionExecute(self, new ActionExecuteEventArgs(aAction));
end;
{$ENDREGION}

{$REGION Tab Handling}
method VisualPlugin.SelectEntryControl(aForward: boolean): Boolean;
begin
  self.Focus();
  result := SelectNextControl(self, aForward, true, true, true);
end;

method VisualPlugin.ChildSelectNextControl(aControl: ContainerControl; aForward: boolean; aTabStopOnly: Boolean; aNested: Boolean; aWrap: Boolean): Boolean; 
begin
  if assigned(aControl) and aControl.CanSelect then begin

    var aActiveControl := aControl.ActiveControl;

    if assigned(aActiveControl) and (aActiveControl is ContainerControl) then 
      if ChildSelectNextControl(ContainerControl(aActiveControl), aForward, aTabStopOnly, aNested, aWrap) then
        exit(true);
    
    result := aControl.SelectNextControl(aActiveControl, aForward, aTabStopOnly, aNested, aWrap);
  end
  else
    result := false;
end;

method VisualPlugin.GetParentForm(aControl: Control): Form; 
begin
  while assigned(AControl.Parent) do
    aControl := aControl.Parent;
  result := Form(aControl); // will be nil, if aControl is not a form
end;

method VisualPlugin.OnParentChanged(e: EventArgs); 
begin
  inherited OnParentChanged(e);
  fUnmanagedHost := not assigned(GetParentForm(self));
end;

{$ENDREGION}

end.