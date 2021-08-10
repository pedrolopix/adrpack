//////////////////////////////////////////////////
//  SecureBridge Components
//  Copyright © 2007-2020 Devart. All right reserved.
//////////////////////////////////////////////////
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
OO0COCO0Q0=class(THashAlgorithm)
private
OQ0COCO0Q0:THashAlgorithm;
OC0COCO0Q0:THashAlgorithm;
O0OCOCO0Q0:OQ0Q0QQ0Q0;
OOOCOCO0Q0:TBytes;
procedure OQOCOCO0Q0(const OCOCOCO0Q0:TBytes);
protected
procedure HashCore(const OOQCOCO0Q0:TValueArr;OQQCOCO0Q0,OCQCOCO0Q0:Integer);override;
function HashFinal:TBytes;override;
public
constructor Create;override;
destructor Destroy;override;
procedure Initialize;override;
class function GetHashSize:Integer;override;
property OC00OCO0Q0:OQ0Q0QQ0Q0 read O0OCOCO0Q0 write O0OCOCO0Q0;
property O0O0OCO0Q0:TBytes read OOOCOCO0Q0 write OQOCOCO0Q0;
end;
implementation
uses
CLRClasses,CRDECUtil,CRHash,
{$IFNDEF UNIDACPRO}
TdsSSL3HandshakeLayer;
{$ELSE}
TdsSSL3HandshakeLayerUni;
{$ENDIF}
constructor OO0COCO0Q0.Create;
begin
inherited;
O0OCOCO0Q0:=OOCOOQQ0Q0;
OQ0COCO0Q0:=THash_MD5.Create;
OC0COCO0Q0:=THash_SHA1.Create;
end;
destructor OO0COCO0Q0.Destroy;
begin
OQ0COCO0Q0.Free;
OC0COCO0Q0.Free;
if Length(OOOCOCO0Q0)>0 then
FillChar(OOOCOCO0Q0[0],Length(OOOCOCO0Q0),0);
inherited;
end;
procedure OO0COCO0Q0.OQOCOCO0Q0(const OCOCOCO0Q0:TBytes);
begin
SetLength(OOOCOCO0Q0,Length(OCOCOCO0Q0));
if Length(OCOCOCO0Q0)>0 then
Move(OCOCOCO0Q0[0],OOOCOCO0Q0[0],Length(OCOCOCO0Q0));
end;
class function OO0COCO0Q0.GetHashSize:Integer;
begin
Result:=36;
end;
procedure OO0COCO0Q0.Initialize;
begin
OQ0COCO0Q0.Initialize;
OC0COCO0Q0.Initialize;
end;
procedure OO0COCO0Q0.HashCore(const OOQCOCO0Q0:TValueArr;OQQCOCO0Q0,OCQCOCO0Q0:Integer);
begin
OQ0COCO0Q0.TransformBlock(OOQCOCO0Q0,OQQCOCO0Q0,OCQCOCO0Q0,OOQCOCO0Q0,OQQCOCO0Q0);
OC0COCO0Q0.TransformBlock(OOQCOCO0Q0,OQQCOCO0Q0,OCQCOCO0Q0,OOQCOCO0Q0,OQQCOCO0Q0);
end;
function OO0COCO0Q0.HashFinal:TBytes;
var
OOCCOCO0Q0,OQCCOCO0Q0:THashAlgorithm;
begin
if O0OCOCO0Q0=OO0Q0QQ0Q0 then begin
OOCCOCO0Q0:=OO0OQ0QCQ0.Create(O00OCOQOQ0,OQ0COCO0Q0,OOOCOCO0Q0);
OQCCOCO0Q0:=OO0OQ0QCQ0.Create(OCQ0COQOQ0,OC0COCO0Q0,OOOCOCO0Q0);
end
else begin
OOCCOCO0Q0:=OQ0COCO0Q0;
OQCCOCO0Q0:=OC0COCO0Q0;
end;
try
SetLength(Result,36);
OOCCOCO0Q0.TransformFinalBlock(nil,0,0);
OQCCOCO0Q0.TransformFinalBlock(nil,0,0);
Buffer.BlockCopy(OOCCOCO0Q0.Hash,0,Result,0,16);
Buffer.BlockCopy(OQCCOCO0Q0.Hash,0,Result,16,20);
finally
if O0OCOCO0Q0=OO0Q0QQ0Q0 then begin
OOCCOCO0Q0.Free;
OQCCOCO0Q0.Free;
end;
end;
end;
end.
