namespace LocalChannel 
{
  using System;
  using RemObjects.SDK;
  using RemObjects.SDK.Types;
  using RemObjects.SDK.Server;
  using RemObjects.SDK.Server.ClassFactories;
    
  [RemObjects.SDK.Server.ClassFactories.StandardClassFactory()]
  [RemObjects.SDK.Server.Service(Name="NewService", InvokerClass=typeof(NewService_Invoker))]
  public class NewService : RemObjects.SDK.Server.Service, INewService 
  {
    private System.ComponentModel.Container components = null;
    public NewService() : 
      base() 
    {
      this.InitializeComponent();
    }
    private void InitializeComponent() 
    {
    }
    protected override void Dispose(bool aDisposing) 
    {
      if (aDisposing) 
      {
        if ((this.components != null)) 
        {
          this.components.Dispose();
        }
      }
      base.Dispose(aDisposing);
    }
    public virtual int Sum(int A, int B) 
    {
      return A+B;
    }
  }
}
