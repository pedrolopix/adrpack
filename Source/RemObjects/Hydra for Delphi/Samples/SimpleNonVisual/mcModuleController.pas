unit mcModuleController;

interface

uses
  SysUtils, Classes, uHYModuleController;

type
  { TPluginAController }
  TNonVisualModuleController = class(THYModuleController)
  private
  public
  end;

var
  NonVisualModuleController: TNonVisualModuleController;

implementation

uses
  uHYRes;

{$R *.dfm}

function HYGetModuleController : THYModuleController;
begin
  result := NonVisualModuleController;
end;

exports
  HYGetModuleController name name_HYGetModuleController;

initialization
  NonVisualModuleController := TNonVisualModuleController.Create('Non Visual Module');

finalization
  FreeAndNIL(NonVisualModuleController);

end.
