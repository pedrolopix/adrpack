{$I Sdac.inc}
unit Tds7NetUni;
interface
uses
{$IFDEF MSWINDOWS}
Windows,
{$ENDIF}
SysUtils,CRFunctions,CRTypes,MemData,
{$IFNDEF UNIDACPRO}
Tds7Consts,TdsNet;
{$ELSE}
Tds7ConstsUni,TdsNetUni;
{$ENDIF}
type
O0QOQQQ0Q0=class(OQQCO0COQ0)
public
constructor Create;
procedure OCC000COQ0(OOQOQQQ0Q0:Pointer;OQQOQQQ0Q0:Integer;OCQOQQQ0Q0:Boolean=False);override;
procedure OC0O00COQ0(O0COQQQ0Q0:TBlob;OOCOQQQ0Q0:Boolean=False);override;
procedure OQOO00COQ0(const OQCOQQQ0Q0:AnsiString;OCCOQQQ0Q0:Boolean=False);override;
procedure OQQO00COQ0(const OO0QOOQ0Q0:WideString;OQ0QOOQ0Q0:Boolean=False);override;
end;
implementation
constructor O0QOQQQ0Q0.Create;
begin
inherited;
O000O0COQ0:=Integer(OCC0OQQ0Q0);
end;
procedure O0QOQQQ0Q0.OCC000COQ0(OOQOQQQ0Q0:Pointer;OQQOQQQ0Q0:Integer;OCQOQQQ0Q0:Boolean=False);
begin
if OCQOQQQ0Q0 then begin
if OOQOQQQ0Q0=nil then
OCCQ00COQ0(UInt64(OCC0OQQ0Q0))
else begin
OOCQ00COQ0(OQQOQQQ0Q0);
OOQQ00COQ0(OQQOQQQ0Q0);
if OQQOQQQ0Q0>0 then begin
OO00O0COQ0(OQQOQQQ0Q0);
Move(OOQOQQQ0Q0^,OCQCO0COQ0[OOCCO0COQ0],OQQOQQQ0Q0);
OOQ0O0COQ0(OQQOQQQ0Q0);
OOQQ00COQ0(OO0OOQQ0Q0);
end;
end;
end
else begin
if OQQOQQQ0Q0>OCO0OQQ0Q0 then
raise Exception.Create(Format('US_VARBYTE size %d exceeds max length %d',[OQQOQQQ0Q0,OCO0OQQ0Q0]));
inherited;
end;
end;
procedure O0QOQQQ0Q0.OC0O00COQ0(O0COQQQ0Q0:TBlob;OOCOQQQ0Q0:Boolean=False);
begin
if OOCOQQQ0Q0 then begin
if O0COQQQ0Q0=nil then
OCCQ00COQ0(UInt64(OCC0OQQ0Q0))
else begin
OOCQ00COQ0(O0COQQQ0Q0.Size);
OOQQ00COQ0(O0COQQQ0Q0.Size);
if O0COQQQ0Q0.Size>0 then begin
OO00O0COQ0(O0COQQQ0Q0.Size);
O0QQC0COQ0(O0COQQQ0Q0);
OOQQ00COQ0(OO0OOQQ0Q0);
end;
end;
end
else begin
if O0COQQQ0Q0.Size>OCO0OQQ0Q0 then
raise Exception.Create(Format('US_VARBYTE size %d exceeds max length %d',[O0COQQQ0Q0.Size,OCO0OQQ0Q0]));
inherited;
end;
end;
procedure O0QOQQQ0Q0.OQOO00COQ0(const OQCOQQQ0Q0:AnsiString;OCCOQQQ0Q0:Boolean=False);
var
O00QOOQ0Q0:Integer;
begin
O00QOOQ0Q0:=LengthA(OQCOQQQ0Q0);
if OCCOQQQ0Q0 then begin
OOCQ00COQ0(O00QOOQ0Q0);
OOQQ00COQ0(O00QOOQ0Q0);
if O00QOOQ0Q0>0 then begin
OO00O0COQ0(O00QOOQ0Q0);
Move(PAnsiChar(OQCOQQQ0Q0)^,OCQCO0COQ0[OOCCO0COQ0],O00QOOQ0Q0);
OOQ0O0COQ0(O00QOOQ0Q0);
OOQQ00COQ0(OO0OOQQ0Q0);
end;
end
else begin
if O00QOOQ0Q0>OQO0OQQ0Q0 then
raise Exception.Create(Format('US_VARBYTE size %d exceeds max length %d',[O00QOOQ0Q0,OQO0OQQ0Q0]));
inherited;
end;
end;
procedure O0QOQQQ0Q0.OQQO00COQ0(const OO0QOOQ0Q0:WideString;OQ0QOOQ0Q0:Boolean=False);
var
OC0QOOQ0Q0:Integer;
begin
OC0QOOQ0Q0:=System.Length(OO0QOOQ0Q0)*2;
if OQ0QOOQ0Q0 then begin
OOCQ00COQ0(OC0QOOQ0Q0);
OOQQ00COQ0(OC0QOOQ0Q0);
if OC0QOOQ0Q0>0 then begin
OO00O0COQ0(OC0QOOQ0Q0);
Move(PWideChar(OO0QOOQ0Q0)^,OCQCO0COQ0[OOCCO0COQ0],OC0QOOQ0Q0);
OOQ0O0COQ0(OC0QOOQ0Q0);
OOQQ00COQ0(OO0OOQQ0Q0);
end;
end
else begin
if System.Length(OO0QOOQ0Q0)>OOO0OQQ0Q0 then
raise Exception.Create(Format('US_VARBYTE size %d exceeds max length %d',[System.Length(OO0QOOQ0Q0),OOO0OQQ0Q0]));
inherited;
end;
end;
end.
