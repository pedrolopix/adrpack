<%@ WebHandler Language="C#" Class="Handler" %>

using System;
using System.Web;
using RemObjects.SDK;
using RemObjects.SDK.Server;
using RemObjects.SDK.Server.Web;

public class HandlerFactory : WebProcessor
{
    private static HandlerFactory fInstance = new HandlerFactory();
    public static HandlerFactory Instance { get { return fInstance; } }
    
    private HandlerFactory() 
    {
        EntryAssembly = typeof(ASP.NETClassLib.NewService).Assembly;
        ServeRodl = true;
        Dispatchers.Add("bin", new BinMessage());
    }
}

public class Handler : IHttpHandler 
{
    public void ProcessRequest (HttpContext context) 
    {
        HandlerFactory.Instance.ProcessRequest(context);
    }

    public bool IsReusable
    {
        get
        {
            return true;
        }
    }
}