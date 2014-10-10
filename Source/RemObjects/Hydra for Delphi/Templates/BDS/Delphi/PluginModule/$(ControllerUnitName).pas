unit $(ControllerUnitName);

interface

uses
  {vcl:} SysUtils, Classes, 
  {Hydra:} uHYModuleController, uHYIntf, uHYCrossPlatformInterfaces;

type
  $(ControllerClassName) = class(THYModuleController)
  private
  public
  end;

var
  $(ControllerName) : $(ControllerClassName);

implementation

uses
  {Hydra:} uHYRes;

{$R *.dfm}

procedure HYGetCrossPlatformModule(out result: IHYCrossPlatformModule); stdcall;
begin
  result := $(ControllerName) as IHYCrossPlatformModule;
end;

function HYGetModuleController : THYModuleController;
begin
  result := $(ControllerName);
end;

exports
  HYGetCrossPlatformModule,
  HYGetModuleController name name_HYGetModuleController;

resourcestring
  sDescription = $(Description);

const
  sRequiredPrivilege = $(Privilege);

initialization
  $(ControllerName) := $(ControllerClassName).Create('$(FriendlyName)', $(MajorVersion), $(MinorVersion), sRequiredPrivilege, sDescription);

finalization
  FreeAndNil($(ControllerName));

end.
