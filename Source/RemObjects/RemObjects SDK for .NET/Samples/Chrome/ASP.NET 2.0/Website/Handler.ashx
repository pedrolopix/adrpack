<%@ WebHandler Language="Chrome" Class="Handler" %>
namespace;

interface
uses
  System, System.Web, RemObjects.SDK, RemObjects.SDK.Server, RemObjects.SDK.Server.Web;
  
type
  HandlerFactory = public class(WebProcessor)
  private
    class var fInstance: HandlerFactory := new HandlerFactory;
  public
    constructor;
    
    class property Instance: HandlerFactory read fInstance;
  end;
  
  Handler = public class(IHttpHandler)
  public
    procedure ProcessRequest(context: HttpContext);
    property IsReusable: boolean read True;
  end;

implementation
  
constructor HandlerFactory;
begin
      EntryAssembly := typeof(ASP.NETClassLib.NewService).Assembly;
  ServeRodl := true;
  Dispatchers.Add('bin', new BinMessage);
end;

procedure Handler.ProcessRequest(context: HttpContext);
begin
  HandlerFactory.Instance.ProcessRequest(context);
end;
  
end.
