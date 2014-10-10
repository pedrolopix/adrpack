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
        // Entry assembly is set to the assembly containing the RODL resource.
        EntryAssembly = typeof(ASP.NETClassLib.NewService).Assembly;
        // This security feature defines if the RODL is publicly visible or not.
        ServeRodl = true;
        // Add the BinMessage message type to this channel. This will be accessible via http://path/to/Handler.ahsx/bin
        Dispatchers.Add("bin", new BinMessage());
        // Optionally, soap can be added with:
        // Dispatchers.Add("soap", new SoapMessage());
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