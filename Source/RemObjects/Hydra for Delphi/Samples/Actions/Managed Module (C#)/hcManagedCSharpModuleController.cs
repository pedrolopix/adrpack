using System;
using System.ComponentModel;
using System.Data;
using System.Drawing;
using System.Text;
using System.Windows.Forms;
using RemObjects.Hydra;

namespace ManagedCSharpModule
{
	[ModuleController]
	public class ManagedCSharpModuleController: ModuleController
	{
		/// <summary>
		/// Required designer variable.
		/// </summary>
		private System.ComponentModel.IContainer components;
		private System.Windows.Forms.ImageList smallImages;
		private System.Windows.Forms.ImageList largeImages;

		#region Windows Form Designer generated code

		/// <summary>
		/// Required method for Designer support - do not modify
		/// the contents of this method with the code editor.
		/// </summary>
		private void InitializeComponent()
		{
			this.components = new System.ComponentModel.Container();
			this.smallImages = new System.Windows.Forms.ImageList(this.components);
			this.largeImages = new System.Windows.Forms.ImageList(this.components);
			// 
			// smallImages
			// 
			this.smallImages.ImageSize = new System.Drawing.Size(16, 16);
			this.smallImages.TransparentColor = System.Drawing.Color.Transparent;
			// 
			// largeImages
			// 
			this.largeImages.ImageSize = new System.Drawing.Size(16, 16);
			this.largeImages.TransparentColor = System.Drawing.Color.Transparent;
			// 
			// ManagedCSharpModuleController
			// 
			this.LargeImages = this.largeImages;
			this.SmallImages = this.smallImages;
		}

		#endregion

		#region Construction & Destruction
		public ManagedCSharpModuleController()
		{
			InitializeComponent();
		}

		/// <summary>
		/// Clean up any resources being used.
		/// </summary>
		/// <param name="disposing">true if managed resources should be disposed; otherwise, false.</param>
		protected override void Dispose(bool disposing)
		{
			if (disposing && (components != null))
			{
				components.Dispose();
			}
			base.Dispose(disposing);
		}
		#endregion
	}
}
