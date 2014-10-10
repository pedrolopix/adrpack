namespace RemObjects.Hydra.Internal;

interface

type
  PluginServices = public static class
  private
    fNextID: Int32;
  public
    method GetNextID: Int32; locked;
  end;


implementation

method PluginServices.GetNextID: Int32; 
begin
  inc(fNextID);
  result := fNextID;
end;

end.