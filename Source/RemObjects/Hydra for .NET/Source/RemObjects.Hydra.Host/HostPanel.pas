namespace RemObjects.Hydra;

interface

uses
  System.Drawing,
  System.Collections,
  System.Windows.Forms,
  System.ComponentModel,
  RemObjects.Hydra.CrossPlatform,
  RemObjects.Hydra.Unmanaged;

type
  {$REGION Design-Time Attributes}	
  {$IFDEF DESIGN}
  [ToolboxBitmap(typeof(RemObjects.Hydra.ModuleManager), 'Glyphs.HostPanel.bmp') ]
  {$ENDIF}
  {$ENDREGION}
  HostPanel = public class(System.Windows.Forms.Control)
  {$REGION Windows Control Designer generated fields}
  private
    components: System.ComponentModel.Container := nil;
    method InitializeComponent;
  {$ENDREGION}
  private
    fPlugin: IBasePlugin;
  protected
    method Dispose(aDisposing: boolean); override;
    method OnPaint(pe: PaintEventArgs); override;
    method OnResize(e: EventArgs); override;
    method OnEnter(e: System.EventArgs); override;
    method ProcessDialogKey(keyData: Keys): System.Boolean; override;
    method ProcessMnemonic(charCode: System.Char): System.Boolean; override;
    method IsInputKey(keyData: Keys): System.Boolean; override;
  public
    constructor;
    method HostPlugin(aPlugin: IBasePlugin);
    method UnhostPlugin;
    
    {$REGION Design-Time Attributes}	
    {$IFDEF DESIGN}
    [DefaultValue(false)]
    [Browsable(false)]
    {$ENDIF}
    {$ENDREGION}
    property TabStop: Boolean read inherited TabStop write inherited TabStop; reintroduce;
  end;

implementation

{$REGION Construction and Disposition}
constructor HostPanel;
begin
  //
  // Required for Windows Control Designer support
  //
  InitializeComponent();
  SetStyle(ControlStyles.UserPaint or ControlStyles.AllPaintingInWmPaint or ControlStyles.DoubleBuffer, true); 
  TabStop := false;
  //
  // TODO: Add any constructor code after InitializeComponent call
  //
end;

method HostPanel.Dispose(aDisposing: boolean);
begin
  if aDisposing then begin
    if assigned(components) then
      components.Dispose();

    UnhostPlugin();
  end;
  inherited Dispose(aDisposing);
end;
{$ENDREGION}

{$REGION Windows Control Designer generated code}
method HostPanel.InitializeComponent;
begin
  //
  // HostPanel
  //
  self.Name := 'HostPanel';
end;
{$ENDREGION}

method HostPanel.OnPaint(pe: PaintEventArgs);
begin
  if not assigned(fPlugin) then begin
    var lBrush := new SolidBrush(BackColor);
    pe.Graphics.FillRectangle(lBrush, 0,0, Width-1, Height-1);
    pe.Graphics.DrawRectangle(new Pen(SystemColors.ControlDark), 0,0, Width-1, Height-1);
    pe.Graphics.DrawString('RemObjects Hydra Plugin Host Panel', new Font(Font, FontStyle.Bold), new SolidBrush(SystemColors.ControlDark), 2, 2);
  end;
end;

method HostPanel.OnResize(e: EventArgs); 
begin
  inherited;
  if not assigned(fPlugin) then
    Invalidate();
end;

method HostPanel.HostPlugin(aPlugin: IBasePlugin); 
begin
  if aPlugin <> fPlugin then UnhostPlugin();
  fPlugin := aPlugin;
  if assigned(fPlugin) then begin

    if fPlugin is IWinFormsVisualPlugin then begin
      (fPlugin as IWinFormsVisualPlugin).ShowParented(self);
      TabStop := false;
    end else if fPlugin is IHYCrossPlatformVisualPlugin then begin
      (fPlugin as IHYCrossPlatformVisualPlugin).ShowParented(self.Handle);
      TabStop := true;
    end;
      
  end;
end;

method HostPanel.UnhostPlugin; 
begin
  if assigned(fPlugin) then begin

    if fPlugin is IVisualPlugin then 
      (fPlugin as IVisualPlugin).Hide()
    else if fPlugin is IHYCrossPlatformVisualPlugin then
      (fPlugin as IHYCrossPlatformVisualPlugin).Hide();

  end;
end;

method HostPanel.OnEnter(e: System.EventArgs);
begin
 if fPlugin is IWinFormsVisualPlugin then
   inherited
 else if fPlugin is IHYCrossPlatformVisualPlugin then
   (fPlugin as IHYCrossPlatformVisualPlugin).ProcessTabKey(ModifierKeys and Keys.Shift <> Keys.Shift);
end;

method HostPanel.IsInputKey(keyData: Keys): System.Boolean;
begin
  if (keyData = Keys.Tab) or (keyData = Keys.Tab + Keys.Shift) then
    result := false
  else
    inherited;
end;

method HostPanel.ProcessDialogKey(keyData: Keys): System.Boolean;
var
  lForward: Boolean;
begin  
  if fPlugin is IWinFormsVisualPlugin then
    result := inherited
  else if fPlugin is IHYCrossPlatformVisualPlugin then
    if (keyData = Keys.Tab) or (keyData = Keys.Tab + Keys.Shift) then begin
      lForward := keyData = Keys.Tab;
      result := (fPlugin as IHYCrossPlatformVisualPlugin).ProcessTabKey(lForward);
      if not result then
        result := Parent.SelectNextControl(self, lForward, true, true, true);
    end else
      result := false
  else
    inherited;
end;

method HostPanel.ProcessMnemonic(charCode: System.Char): System.Boolean;
begin
  if fPlugin is IWinFormsVisualPlugin then
    result := inherited
  else if (fPlugin is IHYCrossPlatformVisualPlugin) then
    result := (fPlugin as IHYCrossPlatformVisualPlugin).HandleKeyboardAccelerator(word(charCode))
end;

end.