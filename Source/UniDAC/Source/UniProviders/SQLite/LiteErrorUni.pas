
//////////////////////////////////////////////////
//  SQLite Data Access Components
//  Copyright © 2008-2016 Devart. All right reserved.
//////////////////////////////////////////////////

{$IFNDEF VIRTUAL_QUERY}
{$I LiteDac.inc}
unit LiteErrorUni;
{$ENDIF}

interface

uses
  SysUtils, Classes,
  CRTypes, {$IFNDEF NODBACCESS} DB, DBAccess,{$ENDIF}
{$IFDEF VIRTUAL_QUERY}
  LiteCallVirtual;
{$ELSE}
{$IFNDEF UNIDACPRO}
  LiteCall;
{$ELSE}
  LiteCallUni;
{$ENDIF}
{$ENDIF}

type

{ ESQLiteError }

  ESQLiteError = class({$IFDEF NODBACCESS}Exception{$ELSE}EDAError{EDatabaseError}{$ENDIF})
  private
  {$IFDEF NODBACCESS}
    FErrorCode: integer;
  {$ENDIF}

  public
    constructor Create(ErrorCode: integer; ErrorMsg: string);
    destructor Destroy; override;

    function IsFatalError: boolean; {$IFNDEF NODBACCESS}override;{$ENDIF}
    function IsKeyViolation: boolean; {$IFNDEF NODBACCESS}override;{$ENDIF}

  {$IFDEF NODBACCESS}
    property ErrorCode: integer read FErrorCode;
  {$ENDIF}
  end;

implementation

{ ESQLiteError }

constructor ESQLiteError.Create(ErrorCode: integer; ErrorMsg: string);
begin
  inherited

  Message := ErrorMsg;
  FErrorCode := ErrorCode;
end;

destructor ESQLiteError.Destroy;
begin
  inherited;
end;

function ESQLiteError.IsFatalError: boolean;
begin
  Result := False;
end;

function ESQLiteError.IsKeyViolation: boolean;
begin
  Result := (FErrorCode and SQLITE_CONSTRAINT) = SQLITE_CONSTRAINT;
end;

end.
