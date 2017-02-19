{$I Tds.inc}
unit TdsMD5SHA1CSPUni;
interface
uses
SysUtils,
CRTypes,CRHashAlgorithm,
{$IFNDEF UNIDACPRO}
TdsUtils,TdsSSLTypes,TdsBridge;
{$ELSE}
TdsUtilsUni,TdsSSLTypesUni,TdsBridgeUni;
{$ENDIF}
type
OOC00O0OQ0=class(THashAlgorithm)
private
OQC00O0OQ0:THashAlgorithm;
OCC00O0OQ0:THashAlgorithm;
O00O0O0OQ0:OQCQ0Q0OQ0;
OO0O0O0OQ0:TBytes;
protected
procedure HashCore(const OC0O0O0OQ0:TValueArr;O0OO0O0OQ0,OOOO0O0OQ0:Integer);override;
function HashFinal:TBytes;override;
public
constructor Create;override;
destructor Destroy;override;
procedure Initialize;override;
class function GetHashSize:Integer;override;
property OOCO0O0OQ0:OQCQ0Q0OQ0 read O00O0O0OQ0 write O00O0O0OQ0;
property OQCO0O0OQ0:TBytes read OO0O0O0OQ0 write OO0O0O0OQ0;
end;
implementation
uses
CLRClasses,CRDECUtil,CRHash,
{$IFNDEF UNIDACPRO}
TdsSSL3ClientHandshakeLayer;
{$ELSE}
TdsSSL3ClientHandshakeLayerUni;
{$ENDIF}
constructor OOC00O0OQ0.Create;
begin
inherited;
O00O0O0OQ0:=OQQQ0Q0OQ0;
OQC00O0OQ0:=THash_MD5.Create;
OCC00O0OQ0:=THash_SHA1.Create;
end;
destructor OOC00O0OQ0.Destroy;
begin
OQC00O0OQ0.Free;
OCC00O0OQ0.Free;
if Length(OO0O0O0OQ0)>0 then
FillChar(OO0O0O0OQ0[0],Length(OO0O0O0OQ0),0);
inherited;
end;
class function OOC00O0OQ0.GetHashSize:Integer;
begin
Result:=36;
end;
procedure OOC00O0OQ0.Initialize;
begin
OQC00O0OQ0.Initialize;
OCC00O0OQ0.Initialize;
end;
procedure OOC00O0OQ0.HashCore(const OC0O0O0OQ0:TValueArr;O0OO0O0OQ0,OOOO0O0OQ0:Integer);
begin
OQC00O0OQ0.TransformBlock(OC0O0O0OQ0,O0OO0O0OQ0,OOOO0O0OQ0,OC0O0O0OQ0,O0OO0O0OQ0);
OCC00O0OQ0.TransformBlock(OC0O0O0OQ0,O0OO0O0OQ0,OOOO0O0OQ0,OC0O0O0OQ0,O0OO0O0OQ0);
end;
function OOC00O0OQ0.HashFinal:TBytes;
var
OCOO0O0OQ0,O0QO0O0OQ0:THashAlgorithm;
begin
if O00O0O0OQ0=OOCQ0Q0OQ0 then begin
OCOO0O0OQ0:=OOCOQOO0Q0.Create(OOC0OQQOQ0,OQC00O0OQ0,OO0O0O0OQ0);
O0QO0O0OQ0:=OOCOQOO0Q0.Create(O0Q0OQQOQ0,OCC00O0OQ0,OO0O0O0OQ0);
end
else begin
OCOO0O0OQ0:=OQC00O0OQ0;
O0QO0O0OQ0:=OCC00O0OQ0;
end;
try
SetLength(Result,36);
OCOO0O0OQ0.TransformFinalBlock(Result,0,0);
O0QO0O0OQ0.TransformFinalBlock(Result,0,0);
Buffer.BlockCopy(OCOO0O0OQ0.Hash,0,Result,0,16);
Buffer.BlockCopy(O0QO0O0OQ0.Hash,0,Result,16,20);
finally
if O00O0O0OQ0=OOCQ0Q0OQ0 then begin
OCOO0O0OQ0.Free;
O0QO0O0OQ0.Free;
end;
end;
end;
end.
