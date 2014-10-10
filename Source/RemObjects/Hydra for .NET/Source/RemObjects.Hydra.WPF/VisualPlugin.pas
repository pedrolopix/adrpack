namespace RemObjects.Hydra.WPF;

interface

uses
  System.Runtime.InteropServices,
  System.Windows.Forms,
  System.Windows,
  System.Windows.Controls,
  System.Windows.Data,
  System.Windows.Documents,
  System.Windows.Markup,
  System.Windows.Media.Animation,
  System.Windows.Navigation,
  System.Windows.Shapes,
  System.ComponentModel;

type
  {$REGION Design-Time Attributes}	
  {$IFDEF ENABLELICENSE}
  [LicenseProvider(typeof(ROLicenseProvider))]
  {$ENDIF}
  {$ENDREGION}
  [Plugin, VisualPlugin, NeedsManagedWrapper(typeof(RemObjects.Hydra.WPF.Internal.VisualPluginWrapper))]
  VisualPlugin = public partial class(System.Windows.Controls.UserControl, IBasePlugin, IPlugin, IWinFormsVisualPlugin, IWPFVisualPlugin, IHYCrossPlatformVisualPlugin)
  private
    {$REGION IHYCrossPlatformVisualPlugin}
    property Visible: System.Boolean read get_Visible write set_Visible;
    method ShowParented(aParentHandle: System.IntPtr);
    method HandleKeyboardAccelerator(aChar: word): boolean;
    method GetDialogCode: Int32;
    method GetHandle: Int32;
    method IHYCrossPlatformVisualPlugin_ProcessTabKey(aForward: boolean): boolean; implements IHYCrossPlatformVisualPlugin.ProcessTabKey;
    method IHYCrossPlatformVisualPlugin_Show; implements IHYCrossPlatformVisualPlugin.Show, IVisualPlugin.Show;
    method IHYCrossPlatformVisualPlugin_Hide; implements IHYCrossPlatformVisualPlugin.Hide, IVisualPlugin.Hide;
    method SetSize(aWidth: System.Int32; aHeight: System.Int32);
   {$ENDREGION}  
    {$REGION IWinFormsVisualPlugin}
    method ShowParented(aParent: System.Windows.Forms.Control);
    {$ENDREGION}  
    {$REGION IWPFVisualPlugin}
    method ShowParented(aParent: UIElement);
    {$ENDREGION}  
    {$REGION Licensing}
    {$IFDEF ENABLELICENSE}
    fLicense: License;
    {$ENDIF}
    {$ENDREGION}
    fWinformHost: System.Windows.Forms.Integration.ElementHost;
    fVisible: boolean;
    method get_WinformHost: System.Windows.Forms.Integration.ElementHost;
    method set_Visible(aValue: System.Boolean);
    method get_Visible: System.Boolean;
    method OnFadeInCompleted(sender: Object; e: EventArgs);
  protected
    property WinformHost: System.Windows.Forms.Integration.ElementHost read get_WinformHost;
    {$REGION IPlugin & IHYCrossPlatformPlugin}
    property Host: IHYCrossPlatformHost;
    property InstanceID: Int32 := PluginServices.GetNextID; readonly;
    {$ENDREGION}
  public
    constructor;
    property FadeOnShow: boolean := true;
    property FadeDuration: Int32 := 250;
  end;
  
implementation

constructor VisualPlugin;
begin
  //InitializeComponent();
  {$REGION Licensing}
  {$IFDEF ENABLELICENSE}
  fLicense := LicenseManager.Validate(typeof(VisualPlugin), self);
  {$ENDIF}
  {$ENDREGION}    
end;
  
method VisualPlugin.IHYCrossPlatformVisualPlugin_Show;
begin
end;

method VisualPlugin.OnFadeInCompleted(sender: Object; e: EventArgs); 
begin
  fWinformHost.Hide();
  fWinformHost.Parent := nil;
  fVisible := false;
  //BeginAnimation(self.OpacityProperty, nil);
  //Opacity := 0;
end;
        
method VisualPlugin.IHYCrossPlatformVisualPlugin_Hide;
begin
  if assigned(fWinformHost) then begin
    if FadeOnShow then begin
      var lFadeIn := new DoubleAnimation(1, 0, new Duration(new Timespan(0,0,0,0,FadeDuration)));
      lFadeIn.Completed += OnFadeInCompleted;
      BeginAnimation(self.OpacityProperty, lFadeIn);
    end
    else begin
      fWinformHost.Hide();
      fWinformHost.Parent := nil;
      fVisible := false;
    end;
  end;
end;

method VisualPlugin.SetSize(aWidth: System.Int32; aHeight: System.Int32);
begin
  if assigned(fWinformHost) and (aWidth > 0) and (aHeight > 0) then
    WinformHost.SetBounds(0,0, aWidth, aHeight);
end;

method VisualPlugin.HandleKeyboardAccelerator(aChar: word): boolean; 
begin
  result := false;
  // ToDo: support dialog chars for WPF plugins
end;

method VisualPlugin.GetDialogCode: Int32; 
begin
  result := $80; // DLGC_WANTCHARS
end;

method VisualPlugin.GetHandle: Int32; 
begin
  if assigned(fWinformHost) then
    result := fWinformHost.Handle;
end;


method VisualPlugin.IHYCrossPlatformVisualPlugin_ProcessTabKey(aForward: boolean): boolean; 
begin
  result := false;
  // todo: proper TAB support for WPF
end;

method VisualPlugin.ShowParented(aParentHandle: System.IntPtr);
begin
  if FadeOnShow then Opacity := 0;
  Self.HorizontalAlignment := HorizontalAlignment.Stretch;
  Self.VerticalAlignment := VerticalAlignment.Stretch;
  WinformHost.Show();
  RemObjects.Hydra.Internal.UnsafeNativeMethods.SetParent(Winformhost.Handle, aParentHandle);
  if FadeOnShow then begin
    var lFadeIn := new DoubleAnimation(0, 1, new Duration(new Timespan(0,0,0,0,FadeDuration)));
    BeginAnimation(self.OpacityProperty, lFadeIn);
    fVisible := true;
  end;
end;

method VisualPlugin.ShowParented(aParent: System.Windows.Forms.Control);
begin
  if FadeOnShow then Opacity := 0;
  Self.HorizontalAlignment := HorizontalAlignment.Stretch;
  Self.VerticalAlignment := VerticalAlignment.Stretch;
  WinformHost.Parent := aParent;
  WinformHost.Show();
  WinformHost.SetBounds(0,0, aParent.Width, aParent.Height);
  if FadeOnShow then begin
    var lFadeIn := new DoubleAnimation(0, 1, new Duration(new Timespan(0,0,0,0,FadeDuration)));
    BeginAnimation(self.OpacityProperty, lFadeIn);
  end;
  fVisible := true;
end;

method VisualPlugin.ShowParented(aParent: UIElement); 
begin
  if FadeOnShow then Opacity := 0;
  if assigned(fWinformHost) then begin
    fWinformHost.Dispose();
    fWinformHost := nil;
  end;
  (aParent as IAddChild).AddChild(self);
  HorizontalAlignment := HorizontalAlignment.Stretch;
  VerticalAlignment := VerticalAlignment.Stretch;
  if FadeOnShow then begin
    var lFadeIn := new DoubleAnimation(0, 1, new Duration(new Timespan(0,0,0,0,FadeDuration)));
    BeginAnimation(self.OpacityProperty, lFadeIn);
  end;
  fVisible := true;
end;

method VisualPlugin.get_WinformHost: System.Windows.Forms.Integration.ElementHost; 
begin
  if not assigned(fWinformHost) then begin
    fWinformHost := new System.Windows.Forms.Integration.ElementHost();
    fWinformHost.Dock := System.Windows.Forms.DockStyle.Fill;
    fWinformHost.Child := self;
    HorizontalAlignment := HorizontalAlignment.Stretch;
    VerticalAlignment := VerticalAlignment.Stretch;
  end;
  result := fWinformHost; 
end;

method VisualPlugin.get_Visible: System.Boolean;
begin
  result := fVisible;
end;

method VisualPlugin.set_Visible(aValue: System.Boolean);
begin
  if aValue <> fVisible then begin
    //case aValue of
      //true: Show();
      //false: Hide();
    //end;
  end;
end;

end.