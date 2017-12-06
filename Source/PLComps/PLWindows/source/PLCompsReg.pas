unit PLCompsReg;

interface

procedure Register;


implementation

uses
  PiscaLabel, System.Classes;

procedure Register;
begin
  RegisterComponents('PLComps', [TPiscaLabel]);
end;

end.
