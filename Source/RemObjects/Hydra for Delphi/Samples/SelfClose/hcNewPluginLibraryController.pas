unit hcNewPluginLibraryController;

interface

uses
  {vcl:} SysUtils, Classes, 
  {Hydra:} uHYModuleController, uHYIntf;

type
  TNewPluginLibraryController = class(THYModuleController)
  private
  public
  end;

var
  NewPluginLibraryController : TNewPluginLibraryController;

implementation

uses
  uHYRes;

{$R *.dfm}

function HYGetModuleController : THYModuleController;
begin
  result := NewPluginLibraryController;
end;

exports
  HYGetModuleController name name_HYGetModuleController;


resourcestring
  sDescription = '';

const
  sRequiredPrivilege = '';

initialization
  NewPluginLibraryController := TNewPluginLibraryController.Create('NewPluginLibrary.Library', 1, 0, sRequiredPrivilege, sDescription);

finalization
  FreeAndNIL(NewPluginLibraryController);

end.
