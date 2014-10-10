namespace ManagedOxygenePluginModule;

interface

uses
  System.Drawing,
  System.Collections,
  System.Windows.Forms,
  System.ComponentModel,
  RemObjects.Hydra;

type
  /// <summary>
  /// Summary description for MyManagedPlugin.
  /// </summary>
  [Plugin, VisualPlugin]
  MyOxygeneManagedPlugin = public class(RemObjects.Hydra.VisualPlugin)
  {$REGION Plugin Designer generated fields}
  private
    components: System.ComponentModel.IContainer;
    ed_Text: System.Windows.Forms.TextBox;
    btn_Add: System.Windows.Forms.Button;
    lb_Texts: System.Windows.Forms.ListBox;
    label1: System.Windows.Forms.Label;
    method InitializeComponent;
  {$ENDREGION}
  private
    method ed_Text_TextChanged(sender: System.Object; e: System.EventArgs);
    method btn_Add_Click(sender: System.Object; e: System.EventArgs);
  protected
    method Dispose(aDisposing: boolean); override;
  public
    constructor;
  end;

implementation

{$REGION Construction and Disposition}
constructor MyOxygeneManagedPlugin;
begin
  //
  // Required for Windows Form Designer support
  //
  InitializeComponent();

  //
  // TODO: Add any constructor code after InitializeComponent call
  //
end;

method MyOxygeneManagedPlugin.Dispose(aDisposing: boolean);
begin
  if aDisposing then begin
    if assigned(components) then
      components.Dispose();

    //
    // TODO: Add custom disposition code here
    //
  end;
  inherited Dispose(aDisposing);
end;
{$ENDREGION}

{$REGION Plugin Designer generated code}
method MyOxygeneManagedPlugin.InitializeComponent;
begin
  self.label1 := new System.Windows.Forms.Label();
  self.lb_Texts := new System.Windows.Forms.ListBox();
  self.btn_Add := new System.Windows.Forms.Button();
  self.ed_Text := new System.Windows.Forms.TextBox();
  self.SuspendLayout();
  // 
  // label1
  // 
  self.label1.AutoSize := true;
  self.label1.Location := new System.Drawing.Point(3, 3);
  self.label1.Name := 'label1';
  self.label1.Size := new System.Drawing.Size(145, 13);
  self.label1.TabIndex := 0;
  self.label1.Text := 'I am a &managed Hydra plugin';
  // 
  // lb_Texts
  // 
  self.lb_Texts.Anchor := ((((System.Windows.Forms.AnchorStyles.Top or System.Windows.Forms.AnchorStyles.Bottom) 
        or System.Windows.Forms.AnchorStyles.Left) 
        or System.Windows.Forms.AnchorStyles.Right) as System.Windows.Forms.AnchorStyles);
  self.lb_Texts.Location := new System.Drawing.Point(3, 19);
  self.lb_Texts.Name := 'lb_Texts';
  self.lb_Texts.Size := new System.Drawing.Size(399, 277);
  self.lb_Texts.TabIndex := 1;
  // 
  // btn_Add
  // 
  self.btn_Add.Anchor := ((System.Windows.Forms.AnchorStyles.Bottom or System.Windows.Forms.AnchorStyles.Right) as System.Windows.Forms.AnchorStyles);
  self.btn_Add.Location := new System.Drawing.Point(327, 317);
  self.btn_Add.Name := 'btn_Add';
  self.btn_Add.Size := new System.Drawing.Size(75, 23);
  self.btn_Add.TabIndex := 2;
  self.btn_Add.Text := '&Add';
  self.btn_Add.Click += new System.EventHandler(@self.btn_Add_Click);
  // 
  // ed_Text
  // 
  self.ed_Text.Anchor := (((System.Windows.Forms.AnchorStyles.Bottom or System.Windows.Forms.AnchorStyles.Left) 
        or System.Windows.Forms.AnchorStyles.Right) as System.Windows.Forms.AnchorStyles);
  self.ed_Text.Location := new System.Drawing.Point(3, 319);
  self.ed_Text.Name := 'ed_Text';
  self.ed_Text.Size := new System.Drawing.Size(318, 20);
  self.ed_Text.TabIndex := 3;
  self.ed_Text.Text := 'Some Text';
  self.ed_Text.TextChanged += new System.EventHandler(@self.ed_Text_TextChanged);
  // 
  // MyManagedPlugin
  // 
  self.Actions.Clear();
  self.Actions.Add(new RemObjects.Hydra.Actions.Action('Add', 'Add', -1));
  self.Controls.Add(self.ed_Text);
  self.Controls.Add(self.btn_Add);
  self.Controls.Add(self.lb_Texts);
  self.Controls.Add(self.label1);
  self.Name := 'MyManagedPlugin';
  self.Size := new System.Drawing.Size(405, 343);
  self.Toolbars.Clear();
  self.ResumeLayout(false);
  self.PerformLayout();
end;
{$ENDREGION}

method MyOxygeneManagedPlugin.btn_Add_Click(sender: System.Object; e: System.EventArgs);
begin
  lb_Texts.Items.Add(ed_Text.Text);
end;

method MyOxygeneManagedPlugin.ed_Text_TextChanged(sender: System.Object; e: System.EventArgs);
begin
  
end;

end.