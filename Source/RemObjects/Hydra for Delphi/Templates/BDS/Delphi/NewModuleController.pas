unit $(Module);

interface

uses
  {vcl:} SysUtils, Classes, 
  {Hydra:} uHYModuleController, uHYIntf, uHYCrossPlatformInterfaces;

type
  $(FormClass) = class($(Ancestor))
  private
  public
  end;

 var
   $(FormName) : $(FormClass);

implementation

uses
  {Hydra:} uHYRes;

{$R *.dfm}

procedure HYGetCrossPlatformModule(out result: IHYCrossPlatformModule); stdcall;
begin
  result := $(FormName) as IHYCrossPlatformModule;
end;

function HYGetModuleController : THYModuleController;
begin
  result := $(FormName);
end;

exports
  HYGetCrossPlatformModule,
  HYGetModuleController name name_HYGetModuleController;

resourcestring
  sDescription = '';

const
  sRequiredPrivilege = '';

initialization
  $(FormName) := $(FormClass).Create('Library Name', 1, 0, sRequiredPrivilege, sDescription);

finalization
  FreeAndNil($(FormName));

end.
