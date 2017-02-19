
//////////////////////////////////////////////////
//  ODBC Data Access Components
//  Copyright © 2008-2016 Devart. All right reserved.
//////////////////////////////////////////////////

{$I ODBCDac.inc}
unit ODBCErrorUni;

interface

uses
  SysUtils, Classes,
  {$IFNDEF LITE}DB, DBAccess,{$ENDIF} CRTypes;

type

{ EODBCError }

  EODBCError = class({$IFDEF LITE}Exception{$ELSE}EDAError{EDatabaseError}{$ENDIF})
  private
  {$IFDEF LITE}
    FErrorCode: integer;
  {$ENDIF}
    FState: string;
    FNativeErrorCode: integer;

  public
    constructor Create(ErrorCode: integer; const ErrorMsg, State: string; NativeErrorCode: integer);
    destructor Destroy; override;

  {$IFNDEF LITE}
    function IsFatalError: boolean; override;
    function IsKeyViolation: boolean; override;
  {$ENDIF}

  {$IFDEF LITE}
    property ErrorCode: integer read FErrorCode;
  {$ENDIF}
    property State: string read FState;
  end;

implementation

uses
{$IFNDEF UNIDACPRO}
  ODBCCall;
{$ELSE}
  ODBCCallUni;
{$ENDIF}

{ EODBCError }

constructor EODBCError.Create(ErrorCode: integer; const ErrorMsg, State: string; NativeErrorCode: integer);
begin
{$IFDEF LITE}
  inherited Create(ErrorMsg);
  FErrorCode := ErrorCode;
{$ELSE}
  inherited Create(ErrorCode, ErrorMsg);
{$ENDIF}
  FState := State;
  FNativeErrorCode := NativeErrorCode;
end;

destructor EODBCError.Destroy;
begin
  inherited;
end;

{$IFNDEF LITE}
function EODBCError.IsFatalError: boolean;
begin
  Result := False;
end;

function EODBCError.IsKeyViolation: boolean;
begin
  Result := Copy(FState, 1, 2) = '23';
end;
{$ENDIF}

end.
