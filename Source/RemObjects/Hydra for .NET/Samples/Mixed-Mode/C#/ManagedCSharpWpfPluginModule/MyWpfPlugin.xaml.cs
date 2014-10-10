using System;
using System.Collections.Generic;
using System.Text;
using System.Windows;
using System.Windows.Controls;
using System.Windows.Data;
using System.Windows.Documents;
using System.Windows.Input;
using System.Windows.Media;
using System.Windows.Media.Imaging;
using System.Windows.Shapes;
using RemObjects.Hydra;

namespace ManagedCSharpWpfPluginModule
{
	/// <summary>
	/// Interaction logic for Plugin1.xaml
	/// </summary>
	[Plugin, VisualPlugin]
	public partial class WpfCSharpPlugin : RemObjects.Hydra.WPF.VisualPlugin
	{

        public WpfCSharpPlugin()
		{
			InitializeComponent();
		}

	}
}