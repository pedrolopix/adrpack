using System;
using RemObjects.SDK;
using RemObjects.SDK.Types;
using RemObjects.SDK.Server;
    
namespace RemObjects.SDK.Samples.Sessions 
{
  [RemObjects.SDK.Server.Service(Name="SessionService", InvokerClass=typeof(SessionService_Invoker))]
  public class SessionService_Impl : RemObjects.SDK.Server.Service, ISessionService 
  {
    public SessionService_Impl() : base() 
    {
      InitializeComponent();
    }

    public virtual string GetSessionValue(string Name) 
    {
      return (string)Session[Name];
    }

    public virtual void SetSessionValue(string Name, string Value) 
    {
      Session[Name] = Value;
    }

    private void InitializeComponent()
    {
      // 
      // SessionService_Impl
      // 
      this.RequireSession = true;

    }

    public virtual string GetSessionID() 
    {
      return SessionID.ToString("b");
    }
  }
}
