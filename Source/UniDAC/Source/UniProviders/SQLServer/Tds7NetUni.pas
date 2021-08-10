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
OCQQ0OCCQ0=class(OQQCC0COQ0)
public
constructor Create;override;
procedure OCCQQ0COQ0(O0CQ0OCCQ0:Pointer;OOCQ0OCCQ0:Integer;OQCQ0OCCQ0:Boolean=False);override;
procedure OC0CQ0COQ0(OCCQ0OCCQ0:TBlob;O00C0OCCQ0:Boolean=False);override;
procedure OQOCQ0COQ0(OO0C0OCCQ0:IntPtr;OQ0C0OCCQ0:Integer;OC0C0OCCQ0:Boolean=False);override;
procedure O0CCQ0COQ0(const O0OC0OCCQ0:WideString;OOOC0OCCQ0:Boolean=False);override;
end;
implementation
constructor OCQQ0OCCQ0.Create;
begin
inherited;
OCQCC0COQ0:=Integer(OQC0CQCCQ0);
end;
procedure OCQQ0OCCQ0.OCCQQ0COQ0(O0CQ0OCCQ0:Pointer;OOCQ0OCCQ0:Integer;OQCQ0OCCQ0:Boolean=False);
begin
if OQCQ0OCCQ0 then begin
if O0CQ0OCCQ0=nil then
OCC0C0COQ0(UInt64(OQC0CQCCQ0))
else begin
OOC0C0COQ0(OOCQ0OCCQ0);
OOQ0C0COQ0(OOCQ0OCCQ0);
if OOCQ0OCCQ0>0 then begin
O0OOO0COQ0(OOCQ0OCCQ0);
Move(O0CQ0OCCQ0^,OOQ0O0COQ0[OCQ0O0COQ0],OOCQ0OCCQ0);
Inc(OCQ0O0COQ0,OOCQ0OCCQ0);
OOQ0C0COQ0(O00OCQCCQ0);
end;
end;
end
else begin
if OOCQ0OCCQ0>OQO0CQCCQ0 then
raise Exception.CreateFmt('US_VARBYTE size %d exceeds max length %d',[OOCQ0OCCQ0,OQO0CQCCQ0]);
inherited;
end;
end;
procedure OCQQ0OCCQ0.OC0CQ0COQ0(OCCQ0OCCQ0:TBlob;O00C0OCCQ0:Boolean=False);
begin
if O00C0OCCQ0 then begin
if OCCQ0OCCQ0=nil then
OCC0C0COQ0(UInt64(OQC0CQCCQ0))
else begin
OOC0C0COQ0(OCCQ0OCCQ0.Size);
OOQ0C0COQ0(OCCQ0OCCQ0.Size);
if OCCQ0OCCQ0.Size>0 then begin
O0C0Q0COQ0(OCCQ0OCCQ0);
OOQ0C0COQ0(O00OCQCCQ0);
end;
end;
end
else begin
if OCCQ0OCCQ0.Size>OQO0CQCCQ0 then
raise Exception.CreateFmt('US_VARBYTE size %d exceeds max length %d',[OCCQ0OCCQ0.Size,OQO0CQCCQ0]);
inherited;
end;
end;
procedure OCQQ0OCCQ0.OQOCQ0COQ0(OO0C0OCCQ0:IntPtr;OQ0C0OCCQ0:Integer;OC0C0OCCQ0:Boolean=False);
begin
if OC0C0OCCQ0 then begin
OOC0C0COQ0(OQ0C0OCCQ0);
OOQ0C0COQ0(OQ0C0OCCQ0);
if OQ0C0OCCQ0>0 then begin
O0OOO0COQ0(OQ0C0OCCQ0);
Move(OO0C0OCCQ0^,OOQ0O0COQ0[OCQ0O0COQ0],OQ0C0OCCQ0);
Inc(OCQ0O0COQ0,OQ0C0OCCQ0);
OOQ0C0COQ0(O00OCQCCQ0);
end;
end
else begin
if OQ0C0OCCQ0>OOO0CQCCQ0 then
raise Exception.CreateFmt('US_VARBYTE size %d exceeds max length %d',[OQ0C0OCCQ0,OOO0CQCCQ0]);
inherited;
end;
end;
procedure OCQQ0OCCQ0.O0CCQ0COQ0(const O0OC0OCCQ0:WideString;OOOC0OCCQ0:Boolean=False);
var
OQOC0OCCQ0:Integer;
begin
if OOOC0OCCQ0 then begin
OQOC0OCCQ0:=System.Length(O0OC0OCCQ0)*2;
OOC0C0COQ0(OQOC0OCCQ0);
OOQ0C0COQ0(OQOC0OCCQ0);
if OQOC0OCCQ0>0 then begin
O0OOO0COQ0(OQOC0OCCQ0);
Move(PWideChar(O0OC0OCCQ0)^,OOQ0O0COQ0[OCQ0O0COQ0],OQOC0OCCQ0);
Inc(OCQ0O0COQ0,OQOC0OCCQ0);
OOQ0C0COQ0(O00OCQCCQ0);
end;
end
else begin
if System.Length(O0OC0OCCQ0)>O0O0CQCCQ0 then
raise Exception.CreateFmt('US_VARBYTE size %d exceeds max length %d',[System.Length(O0OC0OCCQ0),O0O0CQCCQ0]);
inherited;
end;
end;
end.
