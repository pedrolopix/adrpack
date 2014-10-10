unit mcSecureModuleController;

interface

uses
  SysUtils, Classes, uHYModuleController;

type
  { TPluginAController }
  TSecureModuleController = class(THYModuleController)
  private
  public
  end;

var
  SecureModuleController: TSecureModuleController;

implementation

uses
  uHYRes;

{$R *.dfm}

function HYGetModuleController : THYModuleController;
begin
  result := SecureModuleController;
end;

exports
  HYGetModuleController name name_HYGetModuleController;

initialization
  SecureModuleController := TSecureModuleController.Create('Secure Module');

finalization
  FreeAndNIL(SecureModuleController);


end.
