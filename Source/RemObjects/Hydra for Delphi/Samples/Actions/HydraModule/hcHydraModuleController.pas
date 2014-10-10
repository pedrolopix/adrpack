unit hcHydraModuleController;

interface

uses
  {vcl:} SysUtils, Classes, 
  {Hydra:} uHYModuleController, uHYIntf;

type
  THydraModuleController = class(THYModuleController)
  private
  public
  end;

var
  HydraModuleController : THydraModuleController;

implementation

uses
  uHYRes;

{$R *.dfm}

function HYGetModuleController : THYModuleController;
begin
  result := HydraModuleController;
end;

exports
  HYGetModuleController name name_HYGetModuleController;


resourcestring
  sDescription = '';

const
  sRequiredPrivilege = '';

initialization
  HydraModuleController := THydraModuleController.Create('HydraModule.Library', 1, 0, sRequiredPrivilege, sDescription);

finalization
  FreeAndNIL(HydraModuleController);

end.
