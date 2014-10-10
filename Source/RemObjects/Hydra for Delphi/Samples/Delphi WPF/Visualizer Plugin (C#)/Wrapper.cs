using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Text;
using RemObjects.Hydra.WPF.Internal;

namespace Visualizer
{
  [Guid("6df54f69-0022-4d6f-b755-d855d92d4b96")]
  public class VisualizerWrapper : VisualPluginWrapper, IVisualizerControl
  {

    private new Plugin PluginInstance { get { return base.PluginInstance as Plugin; } }
                                     
    #region IVisualizerControl Members

    public bool BarsVisible
    {
      get
      {
        return PluginInstance.BarsVisible;
      }
      set
      {
        PluginInstance.BarsVisible = value;
      }
    }

    public void Randomize()
    {
      PluginInstance.Randomize();
    }

    public void Sinus(Double aRange)
    {
      PluginInstance.Sinus(aRange);
    }

    #endregion
  }
}
