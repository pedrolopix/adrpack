unit mcModuleController;

interface

uses
  SysUtils, Classes, uHYModuleController;

type
  { TPluginAController }
  TEMailModuleController = class(THYModuleController)
  private
  public
  end;

var
  EMailModuleController: TEMailModuleController;

implementation

uses
  uHYRes;

{$R *.dfm}

function HYGetModuleController : THYModuleController;
begin
  result := EMailModuleController;
end;

exports
  HYGetModuleController name name_HYGetModuleController;

initialization
  EMailModuleController := TEMailModuleController.Create('EMail Library');

finalization
  FreeAndNIL(EMailModuleController);

end.
