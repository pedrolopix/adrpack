unit Hydra_RO_Reg;

{$INCLUDE Hydra.inc}

interface

{$R Hydra_RO_Glyphs.res}

procedure Register;

implementation

uses
  Classes, uHYLocalService, uHYRODLReader, uHYROModuleManager,
  uHYAutoUpdateClient;

procedure Register;
begin
  RegisterComponents('RemObjects Hydra', [THYLocalService, THYRODLReader, THYROModuleManager, THYAutoUpdateClient]);
end;

end.
