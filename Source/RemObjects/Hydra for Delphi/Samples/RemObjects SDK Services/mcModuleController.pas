unit mcModuleController;

interface

uses
  {vcl:} SysUtils, Classes, 
  {Hydra:} uHYModuleController, uHYIntf;

type
  { TModuleController }
  TModuleController = class(THYModuleController)
  private
  public
  end;

 var
   ModuleController : TModuleController = NIL;

implementation

uses
  uHYRes;

{$R *.dfm}

function HYGetModuleController : THYModuleController;
begin
  result := ModuleController;
end;

exports
  HYGetModuleController name name_HYGetModuleController;

initialization
  ModuleController := TModuleController.Create('Hydra Services');

finalization
  FreeAndNIL(ModuleController);

end.
