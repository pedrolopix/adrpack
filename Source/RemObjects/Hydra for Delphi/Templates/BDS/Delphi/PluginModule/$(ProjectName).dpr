library $(ProjectName);

uses
  SysUtils,
  Classes,
  $(ControllerUnitName) in '$(ControllerUnitName).pas' {$(ControllerName): THYModuleController};

{#HYDRAMODULE}
{$R *.res}

begin
end.
