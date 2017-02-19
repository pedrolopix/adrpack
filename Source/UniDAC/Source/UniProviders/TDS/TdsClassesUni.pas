//////////////////////////////////////////////////
//  SQL Server Data Access Components
//  Copyright © 1998-2016 Devart. All right reserved.
//  Access in Direct mode
//////////////////////////////////////////////////
{$I Tds.inc}
unit TdsClassesUni;
interface
uses
SysUtils,Classes,
{$IFDEF USE_DB_ERROR}
DBAccess,
{$ENDIF}
{$IFNDEF UNIDACPRO}
TdsConsts,TdsProtocol;
{$ELSE}
TdsConstsUni,TdsProtocolUni;
{$ENDIF}
type
ETDSError=class({$IFNDEF USE_DB_ERROR}Exception{$ELSE}EDAError{$ENDIF})
protected
{$IFNDEF USE_DB_ERROR}
FErrorCode:integer;
{$ENDIF}
O0COCQC0Q0:Integer;
OOCOCQC0Q0:Integer;
OQCOCQC0Q0:string;
OCCOCQC0Q0:string;
O00QQQC0Q0:Byte;
OO0QQQC0Q0:Byte;
OQ0QQQC0Q0:Word;
public
constructor Create(const OC0QQQC0Q0:string);overload;
constructor Create(const O0OQQQC0Q0:OQ00Q0COQ0);overload;
procedure Assign(OOOQQQC0Q0:ETDSError);virtual;
{$IFNDEF USE_DB_ERROR}
property ErrorCode:Integer read FErrorCode write FErrorCode;
{$ENDIF}
property TdsErrorCode:Integer read O0COCQC0Q0 write O0COCQC0Q0;
property ErrorSource:Integer read OOCOCQC0Q0 write OOCOCQC0Q0;
property ServerName:string read OQCOCQC0Q0 write OQCOCQC0Q0;
property ProcName:string read OCCOCQC0Q0 write OCCOCQC0Q0;
property State:Byte read O00QQQC0Q0 write O00QQQC0Q0;
property SeverityClass:Byte read OO0QQQC0Q0 write OO0QQQC0Q0;
property LineNumber:Word read OQ0QQQC0Q0 write OQ0QQQC0Q0;
{$IFDEF USE_DB_ERROR}
function IsFatalError:Boolean;override;
function IsKeyViolation:Boolean;override;
procedure SetErrorCode(OQOQQQC0Q0:Integer);
{$ENDIF}
end;
implementation
constructor ETDSError.Create(const OC0QQQC0Q0:string);
begin
{$IFNDEF USE_DB_ERROR}
inherited Create(OC0QQQC0Q0);
Message:=OC0QQQC0Q0;
{$ELSE}
inherited Create(0,OC0QQQC0Q0);
{$ENDIF}
OOCOCQC0Q0:=1;
O0COCQC0Q0:=0;
end;
constructor ETDSError.Create(const O0OQQQC0Q0:OQ00Q0COQ0);
begin
FErrorCode:=O0OQQQC0Q0.OC00Q0COQ0;
OQCOCQC0Q0:=O0OQQQC0Q0.O0Q0Q0COQ0;
OCCOCQC0Q0:=O0OQQQC0Q0.OOQ0Q0COQ0;
O00QQQC0Q0:=O0OQQQC0Q0.OOO0Q0COQ0;
OO0QQQC0Q0:=O0OQQQC0Q0.OQO0Q0COQ0;
OQ0QQQC0Q0:=O0OQQQC0Q0.O0O0Q0COQ0;
end;
procedure ETDSError.Assign(OOOQQQC0Q0:ETDSError);
begin
OOCOCQC0Q0:=OOOQQQC0Q0.OOCOCQC0Q0;
FErrorCode:=OOOQQQC0Q0.FErrorCode;
O0COCQC0Q0:=OOOQQQC0Q0.O0COCQC0Q0;
Message:=OOOQQQC0Q0.Message;
{$IFDEF USE_DB_ERROR}
Component:=OOOQQQC0Q0.Component;
{$ENDIF}
end;
{$IFDEF USE_DB_ERROR}
function ETDSError.IsFatalError:Boolean;
begin
if FErrorCode<>0 then
Result:=SeverityClass>=OO0Q0QCOQ0
else
Result:=OOCOCQC0Q0<>0;
end;
function ETDSError.IsKeyViolation:boolean;
begin
Result:=(ErrorCode=2627)
end;
procedure ETDSError.SetErrorCode(OQOQQQC0Q0:Integer);
begin
FErrorCode:=OQOQQQC0Q0;
end;
{$ENDIF}
end.
