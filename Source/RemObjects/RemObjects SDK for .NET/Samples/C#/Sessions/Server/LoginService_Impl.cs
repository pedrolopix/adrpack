using System;
using RemObjects.SDK;
using RemObjects.SDK.Server;
using RemObjects.SDK.Types;
    
namespace RemObjects.SDK.Samples.Sessions 
{
  [RemObjects.SDK.Server.Service(Name="LoginService", InvokerClass=typeof(LoginService_Invoker))]
  public class LoginService_Impl : RemObjects.SDK.Server.Service, ILoginService 
  {
    public LoginService_Impl() : base() 
    {
    }

    public virtual bool Login(string UserID, string Password) 
    {
      if (UserID == Password)
      {
        Session["UserID"] = UserID;
        return true;
      }
      else
      {
        DestroySession();
        return false;
      }
    }

    public virtual void Logout(string SessionID) 
    {
      DestroySession();
    }
  }
}
