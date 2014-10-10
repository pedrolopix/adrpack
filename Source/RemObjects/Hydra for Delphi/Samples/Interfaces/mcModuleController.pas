unit mcModuleController;

interface

uses
  SysUtils, Classes, uHYModuleController;

type
  { TPluginAController }
  TVisualModuleController = class(THYModuleController)
  private
  public
  end;

var
  VisualModuleController: TVisualModuleController;

implementation

uses
  uHYRes;

{$R *.dfm}

function HYGetModuleController : THYModuleController;
begin
  result := VisualModuleController;
end;

exports
  HYGetModuleController name name_HYGetModuleController;

initialization
  VisualModuleController := TVisualModuleController.Create('Visual Module');

finalization
  FreeAndNIL(VisualModuleController);

end.
