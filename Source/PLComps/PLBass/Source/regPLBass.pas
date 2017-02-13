unit regPLBass;

interface

uses
  Classes, PLBass;


procedure Register;


implementation

procedure Register;
begin
  RegisterComponents('lpsoft',[TPLBass, TPLBassStream, TPLBassMixerRecord]);
end;

end.
