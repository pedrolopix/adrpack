using System;
using System.Collections;
using System.ComponentModel;
using System.Drawing;
using System.Data;
using System.Windows.Forms;
using RemObjects.Hydra;

namespace ManagedCSharpModule
{
	/// <summary>
	/// Summary description for ListBoxPlugin.
	/// </summary>
	[Plugin(Name="Listbox", Description="Listbox Sample"), VisualPlugin]
	public class ListBoxPlugin : RemObjects.Hydra.VisualPlugin
	{
		/// <summary>
		/// Required designer variable.
		/// </summary>
		private System.ComponentModel.IContainer components;
		private System.Windows.Forms.TextBox ed_Text;
		private System.Windows.Forms.ListBox lb_List;
		private System.Windows.Forms.ImageList img_Actions;

		public ListBoxPlugin()
		{
			// This call is required by the Windows.Forms Designer.
			InitializeComponent();

			//
			// TODO: Add any constructor code after InitializeComponent call
			//

		}

		/// <summary>
		/// Clean up any resources being used.
		/// </summary>
		protected override void Dispose(bool disposing)
		{
			if (disposing)
			{
				if (components != null)
					components.Dispose();
			}
			base.Dispose(disposing);
		}

		#region Component Designer generated code
		/// <summary>
		/// Required method for Designer support - do not modify 
		/// the contents of this method with the code editor.
		/// </summary>
		private void InitializeComponent()
		{
			this.components = new System.ComponentModel.Container();
			System.Resources.ResourceManager resources = new System.Resources.ResourceManager(typeof(ListBoxPlugin));
			this.ed_Text = new System.Windows.Forms.TextBox();
			this.lb_List = new System.Windows.Forms.ListBox();
			this.img_Actions = new System.Windows.Forms.ImageList(this.components);
			this.SuspendLayout();
			// 
			// ed_Text
			// 
			this.ed_Text.Anchor = ((System.Windows.Forms.AnchorStyles)(((System.Windows.Forms.AnchorStyles.Top | System.Windows.Forms.AnchorStyles.Left) 
						| System.Windows.Forms.AnchorStyles.Right)));
			this.ed_Text.Location = new System.Drawing.Point(8, 8);
			this.ed_Text.Name = "ed_Text";
			this.ed_Text.Size = new System.Drawing.Size(552, 20);
			this.ed_Text.TabIndex = 0;
			this.ed_Text.Text = "Add me";
			// 
			// lb_List
			// 
			this.lb_List.Anchor = ((System.Windows.Forms.AnchorStyles)((((System.Windows.Forms.AnchorStyles.Top | System.Windows.Forms.AnchorStyles.Bottom) 
						| System.Windows.Forms.AnchorStyles.Left) 
						| System.Windows.Forms.AnchorStyles.Right)));
			this.lb_List.Location = new System.Drawing.Point(8, 32);
			this.lb_List.Name = "lb_List";
			this.lb_List.Size = new System.Drawing.Size(552, 394);
			this.lb_List.TabIndex = 2;
			// 
			// img_Actions
			// 
			this.img_Actions.ImageSize = new System.Drawing.Size(16, 16);
			this.img_Actions.ImageStream = ((System.Windows.Forms.ImageListStreamer)(resources.GetObject("img_Actions.ImageStream")));
			this.img_Actions.TransparentColor = System.Drawing.Color.Transparent;
			// 
			// ListBoxPlugin
			// 
			this.Controls.Add(this.lb_List);
			this.Controls.Add(this.ed_Text);
			this.Images = this.img_Actions;
			this.Name = "ListBoxPlugin";
			this.Size = new System.Drawing.Size(568, 448);
			this.Actions.Clear();
			this.Actions.Add(new RemObjects.Hydra.Actions.Action("Add", "Add", 0));
			this.Actions.Add(new RemObjects.Hydra.Actions.Action("ClearList", "Clear List", 1));
			this.Controls.Add(this.lb_List);
			this.Controls.Add(this.ed_Text);
			this.Name = "ListBoxPlugin";
			this.Size = new System.Drawing.Size(568, 448);
			this.Toolbars.Clear();
			this.Toolbars.Add(new RemObjects.Hydra.Actions.MenuBar("Main Menu", null));
			this.Toolbars.GetToolbarAt(0).Add(new RemObjects.Hydra.Actions.SubMenu("ListBoxMenu", "ListBox", 0, null));
			this.Toolbars.GetToolbarAt(0).GetMenuItemAsSubMenuAt(0).Add(new RemObjects.Hydra.Actions.MenuItem("menuitem1", "Add", 0, this.Actions.GetActionAt(0)));
			this.Toolbars.GetToolbarAt(0).GetMenuItemAsSubMenuAt(0).Add(new RemObjects.Hydra.Actions.MenuItem("menuitem2", "Clear List", 1, this.Actions.GetActionAt(1)));
			this.Toolbars.Add(new RemObjects.Hydra.Actions.Toolbar("toolbar1", null));
			this.Toolbars.GetToolbarAt(1).Add(new RemObjects.Hydra.Actions.MenuItem("toolbaritem1", "Add", 0, this.Actions.GetActionAt(0)));
			this.Toolbars.GetToolbarAt(1).Add(new RemObjects.Hydra.Actions.MenuItem("toolbaritem2", "Clear List", 1, this.Actions.GetActionAt(1)));
			this.ActionExecute += new RemObjects.Hydra.ActionExecuteEventHandler(this.ListBoxPlugin_ActionExecute);
			this.ResumeLayout(false);
		}
		#endregion
		
		private void ListBoxPlugin_ActionExecute(object aSender, RemObjects.Hydra.ActionExecuteEventArgs aArgs)
		{
		  if (aArgs.Action == Actions[0])
		  {
			lb_List.Items.Add(ed_Text.Text);
		  }
		  else if (aArgs.Action == Actions[1])
		  {
			lb_List.Items.Clear();
		  }
		  else
          {
              MessageBox.Show("unknown action");
          }
		}
	}
}
