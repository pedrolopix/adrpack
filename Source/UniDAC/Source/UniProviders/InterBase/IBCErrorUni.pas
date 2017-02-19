
//////////////////////////////////////////////////
//  InterBase Data Access Components
//  Copyright © 1998-2016 Devart. All right reserved.
//  InterBase Error
//////////////////////////////////////////////////


{$I IbDac.inc}
unit IBCErrorUni;


interface
uses
{$IFDEF MSWINDOWS}
  Windows,
{$ENDIF}
{$IFDEF UNIX}
  Unix,
{$ENDIF}
  SysUtils, Classes, CRTypes, {$IFNDEF NODBACCESS} DB, DBAccess,{$ENDIF}
  {$IFNDEF UNIDACPRO}IBCCall{$ELSE}IBCCallUni{$ENDIF};

type

{ EIBCError }

  EIBCError = class({$IFDEF NODBACCESS}Exception{$ELSE}EDAError{EDatabaseError}{$ENDIF})
  private
    FSQLErrorMsg: string;
    FErrorNumber: integer;
  {$IFDEF NODBACCESS}
    FErrorCode: integer;
  {$ENDIF}
    FSender: TComponent;

  public
    constructor Create(ErrorCode: integer; ErrorNumber: integer; ErrorMsg: string; SQLErrorMsg: string);
    destructor Destroy; override;

    class function IsFatalError(ErrorNumber: integer): boolean; reintroduce; overload;
  {$IFNDEF NODBACCESS}
    function IsFatalError: boolean; overload; override;
    function IsKeyViolation: boolean; override;
  {$ENDIF}

    property SQLErrorMsg: string read FSQLErrorMsg;
    property ErrorNumber: integer read FErrorNumber;
  {$IFDEF NODBACCESS}
    property ErrorCode: integer read FErrorCode;
  {$ENDIF}
    property Sender: TComponent read FSender write FSender;
  end;

  procedure RaiseError(Msg: string);

  procedure RaiseIBCError(ErrorCode, ErrorNumber: integer; ErrorMsg: string; SQLErrorMsg: string);

implementation

procedure RaiseError(Msg: string);
begin
  raise Exception.Create(Msg);
end;

procedure RaiseIBCError(ErrorCode, ErrorNumber: integer; ErrorMsg: string; SQLErrorMsg: string);
begin
  raise EIBCError.Create(ErrorCode, ErrorNumber, ErrorMsg, SQLErrorMsg);
end;

{ EIBCError }

constructor EIBCError.Create(ErrorCode: integer; ErrorNumber: integer; ErrorMsg: string; SQLErrorMsg: string);
begin
  inherited

  Message := ErrorMsg;
  FSQLErrorMsg := SQLErrorMsg;
  FErrorNumber := ErrorNumber;
  FErrorCode := ErrorCode;
  FSender := nil;
end;

destructor EIBCError.Destroy;
begin
  inherited;
end;

class function EIBCError.IsFatalError(ErrorNumber: integer): boolean;
begin
  case ErrorNumber of
    isc_network_error,
    isc_lost_db_connection,
    isc_conn_lost,
    isc_net_read_err,
    isc_net_write_err,
    isc_conn_shutdown_err:
      Result := True;
  else
    Result := False;
  end;
end;

{$IFNDEF NODBACCESS}
function EIBCError.IsFatalError: boolean;
begin
  Result := IsFatalError(ErrorNumber);
end;

function EIBCError.IsKeyViolation: boolean;
begin
  Result := ErrorNumber = isc_unique_key_violation;
end;
{$ENDIF}

end.
