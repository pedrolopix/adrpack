using System;
using System.Collections.Generic;
using System.Text;
using System.Windows;
using System.Windows.Controls;
using System.Windows.Data;
using System.Windows.Documents;
using System.Windows.Input;
using System.Windows.Media;
using System.Windows.Media.Animation;
using System.Windows.Media.Imaging;
using System.Windows.Shapes;
using RemObjects.Hydra;
using RemObjects.Hydra.CrossPlatform;
using RemObjects.Hydra.WPF;

namespace Visualizer
{
    [Plugin, VisualPluginAttribute, NeedsManagedWrapper(typeof(VisualizerWrapper))]
    public partial class Plugin : RemObjects.Hydra.WPF.VisualPlugin, IVisualizerControl
    {

        public Plugin()
        {
            InitializeComponent();
            FillGrid(50);
            AnimateRandom();
        }

        private void FadeIn()
        {
            Fade(0, 1);
        }

        private void FadeOut()
        {
            Fade(1, 0);
        }

        private void Fade(int aFrom, int aTo)
        {
            Duration d = new Duration(new TimeSpan(0, 0, 0, 0, 250));

            for (int i = 0; i < fRectangles.Length; i++)
            {
                DoubleAnimation a = new DoubleAnimation();
                a.Duration = d;
                //a.From = aFrom;
                a.To = aTo;
                fRectangles[i].BeginAnimation(Rectangle.OpacityProperty, a);
            }
        }
        private Rectangle[] fRectangles;
        private Random rnd = new Random();

        /// <summary>
        /// initializes the grid by creating a number of columns, each containing a rectangle to
        /// visualize a value
        /// </summary>
        private void FillGrid(int aCount)
        {
            fRectangles = new Rectangle[aCount];

            MainGrid.ColumnDefinitions.Add(new ColumnDefinition());
            for (int i = 0; i < aCount; i++)
            {
                MainGrid.ColumnDefinitions.Add(new ColumnDefinition());
                Rectangle r = new Rectangle();
                r.HorizontalAlignment = HorizontalAlignment.Stretch;
                r.VerticalAlignment = VerticalAlignment.Bottom;
                r.Fill = new LinearGradientBrush(Color.FromRgb(0xe0, 0xe0, 0xe0), Color.FromRgb(0xff, 0xff, 0xff), 20);
                r.Height = 0;// rnd.NextDouble() * 250;
                r.Opacity = 0;
                Grid.SetColumn(r, i + 1);
                fRectangles[i] = r;
                MainGrid.Children.Add(r);
            }
            MainGrid.ColumnDefinitions.Add(new ColumnDefinition());
        }

        /// <summary>
        /// Animates the bars to the values specified in the passed array
        /// </summary>
        private void AnimateRectangles(Double[] aNewHeights)
        {
            Duration d = new Duration(new TimeSpan(0, 0, 0, 1, 0));

            for (int i = 0; i < fRectangles.Length; i++)
            {
                DoubleAnimation a = new DoubleAnimation();
                a.Duration = d;
                a.To = aNewHeights[i];
                //if (i == 0) a.Completed += delegate(object sender, EventArgs ea) { AnimateRandom(); };
                fRectangles[i].BeginAnimation(Rectangle.HeightProperty, a);
            }

        }

        /// <summary>
        /// Animates the bars to random values
        /// </summary>
        private void AnimateRandom()
        {
            Double[] d = new Double[fRectangles.Length];
            for (int i = 0; i < fRectangles.Length; i++)
                d[i] = rnd.NextDouble() * 250;
            AnimateRectangles(d);
        }

        #region IVisualizerControl Members
        public bool BarsVisible
        {
            get
            {
                throw new Exception("The method or operation is not implemented.");
            }
            set
            {
                if (value)
                    FadeIn();
                else
                    FadeOut();
            }
        }

        public void Randomize()
        {
            AnimateRandom();
        }

        public void Sinus(Double aRange)
        {
            Double[] lNewValues = new Double[fRectangles.Length];
            for (int i = 0; i < lNewValues.Length; i++)
            {
                lNewValues[i] = (1 + Math.Sin(i * (aRange / lNewValues.Length))) * 125;
            }
            AnimateRectangles(lNewValues);
        }
        #endregion
    }
}