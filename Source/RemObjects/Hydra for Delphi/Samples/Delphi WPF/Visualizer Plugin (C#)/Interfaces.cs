using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Text;
using RemObjects.Hydra.CrossPlatform;

namespace Visualizer
{
    [Guid("8032a51c-5961-41f5-9582-c77d98ea4d93")]
    public interface IVisualizerControl : IHYCrossPlatformInterface
    {

        bool BarsVisible { get; set; }
        void Randomize();
        void Sinus(Double aRange);

    }
}
