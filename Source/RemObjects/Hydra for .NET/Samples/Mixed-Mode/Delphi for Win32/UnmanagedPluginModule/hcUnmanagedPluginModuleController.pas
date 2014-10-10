unit hcUnmanagedPluginModuleController;

interface

uses
  {vcl:} SysUtils, Classes, 
  {Hydra:} uHYModuleController, uHYIntf, uHYCrossPlatformInterfaces,
  Controls, StdCtrls;

type
  TUnmanagedPluginModuleController = class(THYModuleController)
  private
  public
  end;

var
  UnmanagedPluginModuleController : TUnmanagedPluginModuleController;

implementation

uses
  uHYRes;

{$R *.dfm}

procedure HYGetCrossPlatformModule(out result: IHYCrossPlatformModule); stdcall;
begin
  result := UnmanagedPluginModuleController as IHYCrossPlatformModule;
end;

function HYGetModuleController : THYModuleController;
begin
  result := UnmanagedPluginModuleController;
end;

exports
  HYGetCrossPlatformModule,
  HYGetModuleController name name_HYGetModuleController;


resourcestring
  sDescription = '';

const
  sRequiredPrivilege = '';

initialization
  UnmanagedPluginModuleController := TUnmanagedPluginModuleController.Create('UnmanagedPluginModule.Library', 1, 0, sRequiredPrivilege, sDescription);

finalization
  FreeAndNIL(UnmanagedPluginModuleController);

end.
