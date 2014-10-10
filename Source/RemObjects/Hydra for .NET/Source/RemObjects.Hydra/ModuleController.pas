namespace RemObjects.Hydra;

interface

uses 
  System.Windows.Forms,
  System.ComponentModel,
  System.Collections.Specialized;  
  
type
  [ToolboxItem(false)]
  ModuleController = public class(System.ComponentModel.Component, IHYCrossPlatformModuleController)
  private
  protected
  public
    {$REGION IHYCrossPlatformModuleController}
    method GetSmallImages: Int32;
    method GetLargeImages: Int32;
    property Host: IHYCrossPlatformHost;
    {$ENDREGION IHYCrossPlatformModuleController}
    
    property HostParameters: StringCollection := new StringCollection; readonly;
    
    property SmallImages: ImageList;
    property LargeImages: ImageList;
    
  end;
  
implementation

{$REGION IHYCrossPlatformModuleController}
method ModuleController.GetLargeImages: Int32;
begin
  result := iif(assigned(LargeImages), LargeImages.Handle, 0);
end;

method ModuleController.GetSmallImages: Int32;
begin
  result := iif(assigned(SmallImages), SmallImages.Handle, 0);
end;
{$ENDREGION IHYCrossPlatformModuleController}
    
end.