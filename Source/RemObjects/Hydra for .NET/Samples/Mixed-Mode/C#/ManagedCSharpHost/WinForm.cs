using System;
using System.Drawing;
using System.Collections;
using System.ComponentModel;
using System.Windows.Forms;
using System.Data;
using System.IO;
using RemObjects.Hydra;
using RemObjects.Hydra.CrossPlatform;

namespace ManagedCSharpHost
{
	/// <summary>
	/// Summary description for WinForm.
	/// </summary>
	public class MainForm : System.Windows.Forms.Form
	{

    	private IHYCrossPlatformPlugin fCurrentPlugin;
		/// <summary>
		/// Required designer variable.
		/// </summary>
		private System.ComponentModel.Container components = null;
		private RemObjects.Hydra.ModuleManager moduleManager1;
		private RemObjects.Hydra.HostPanel pnl_Host;
		private System.Windows.Forms.ListBox lb_Plugins;

		public MainForm()
		{
			//
			// Required for Windows Form Designer support
			//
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
				{
					components.Dispose();
				}
			}
			base.Dispose(disposing);
		}

		#region Windows Form Designer generated code
		/// <summary>
		/// Required method for Designer support - do not modify
		/// the contents of this method with the code editor.
		/// </summary>
		private void InitializeComponent()
		{
			System.Resources.ResourceManager resources = new System.Resources.ResourceManager(typeof(MainForm));
			this.moduleManager1 = new RemObjects.Hydra.ModuleManager();
			this.pnl_Host = new RemObjects.Hydra.HostPanel();
			this.lb_Plugins = new System.Windows.Forms.ListBox();
			this.SuspendLayout();
			// 
			// pnl_Host
			// 
			this.pnl_Host.Anchor = ((System.Windows.Forms.AnchorStyles)((((System.Windows.Forms.AnchorStyles.Top | System.Windows.Forms.AnchorStyles.Bottom) 
						| System.Windows.Forms.AnchorStyles.Left) 
						| System.Windows.Forms.AnchorStyles.Right)));
			this.pnl_Host.Location = new System.Drawing.Point(12, 12);
			this.pnl_Host.Name = "pnl_Host";
			this.pnl_Host.Size = new System.Drawing.Size(528, 256);
			this.pnl_Host.TabIndex = 0;
			this.pnl_Host.Text = "hostPanel1";
			// 
			// lb_Plugins
			// 
			this.lb_Plugins.Anchor = ((System.Windows.Forms.AnchorStyles)(((System.Windows.Forms.AnchorStyles.Bottom | System.Windows.Forms.AnchorStyles.Left) 
						| System.Windows.Forms.AnchorStyles.Right)));
			this.lb_Plugins.HorizontalScrollbar = true;
			this.lb_Plugins.Location = new System.Drawing.Point(12, 278);
			this.lb_Plugins.Name = "lb_Plugins";
			this.lb_Plugins.Size = new System.Drawing.Size(528, 95);
			this.lb_Plugins.TabIndex = 1;
			this.lb_Plugins.DoubleClick += new System.EventHandler(this.lb_Plugins_DoubleClick);
			// 
			// MainForm
			// 
			this.AutoScaleBaseSize = new System.Drawing.Size(5, 13);
			this.ClientSize = new System.Drawing.Size(552, 385);
			this.Controls.Add(this.lb_Plugins);
			this.Controls.Add(this.pnl_Host);
			this.Icon = ((System.Drawing.Icon)(resources.GetObject("$this.Icon")));
			this.Name = "MainForm";
			this.Text = "I am a managed Hydra Host Application (written in CSharp)";
			this.Load += new System.EventHandler(this.MainForm_Load);
			this.ResumeLayout(false);
		}
		#endregion

		/// <summary>
		/// The main entry point for the application.
		/// </summary>
		[STAThread]
		static void Main() 
		{
			Application.Run(new MainForm());
		}
		
		private void MainForm_Load(object sender, System.EventArgs e)
		{
            // load all modules in the application's folder 
			String[] lFiles = Directory.GetFiles(Path.GetDirectoryName(typeof(MainForm).Assembly.Location), "*PluginModule.dll");
			foreach (string f in lFiles)
			{
				try
				{
					moduleManager1.LoadModule(f);
				}
				catch (System.Reflection.ReflectionTypeLoadException Ex)
				{
					lb_Plugins.Items.Add(Path.GetFileName(f) + " failed to load (" + Ex.LoaderExceptions[0].Message + ")");
				}
				catch (Exception Ex)
				{
					lb_Plugins.Items.Add(Path.GetFileName(f) + " failed to load (" + Ex.Message + ")");
				}
			}

			// list all plugins 
			foreach (PluginDescriptor p in moduleManager1.Plugins)
			{
				lb_Plugins.Items.Add(p);
			}
		}

		private void lb_Plugins_DoubleClick(object sender, System.EventArgs e)
		{
            try
			{
				if (lb_Plugins.SelectedIndex == -1) return;
				if (lb_Plugins.SelectedItem is PluginDescriptor)
				{
					// release previsuly loaded plugin 
					fCurrentPlugin = null;
					pnl_Host.UnhostPlugin();

					fCurrentPlugin = moduleManager1.CreateInstance(lb_Plugins.SelectedItem as PluginDescriptor);
					pnl_Host.HostPlugin(fCurrentPlugin as IBasePlugin);

					if (fCurrentPlugin is IHYCrossPlatformNonVisualPlugin)
						(fCurrentPlugin as IHYCrossPlatformNonVisualPlugin).Start();
				}
			}
			catch (Exception Ex)
			{
				MessageBox.Show(Ex.Message);
			}
		}
	}
}
