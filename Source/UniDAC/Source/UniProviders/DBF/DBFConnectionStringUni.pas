/////////////////////////////////////////////////
//  DB Access Components
//  Copyright © 1998-2016 Devart. All right reserved.
//  DBF ConnectionString
//  Created:            18.09.14
//////////////////////////////////////////////////

{$I DBFDac.inc}
unit DBFConnectionStringUni;

interface

uses
  SysUtils, Classes,
{$IFDEF VER6P}
  Variants,
{$ENDIF}
  CRAccess, CRConnectionString,
{$IFNDEF UNIDACPRO}
  {$IFDEF ODBC_PROVIDER}ODBCConnectionString,{$ENDIF}
  {$IFDEF ODBC_PROVIDER}DBFClasses,{$ENDIF}
  DBFConnection;
{$ELSE}
  {$IFDEF ODBC_PROVIDER}ODBCConnectionStringUni,{$ENDIF}
  {$IFDEF ODBC_PROVIDER}DBFClassesUni,{$ENDIF}
  DBFConnectionUni;
{$ENDIF}

type

  TDBFConnectionStringBuilder = class({$IFDEF ODBC_PROVIDER}TCustomODBCConnectionStringBuilder{$ELSE}TCRConnectionStringBuilder{$ENDIF})
  public
    procedure InitParams; override;
  end;

implementation

uses
  CRProps,
{$IFNDEF UNIDACPRO}
  DBFProps;
{$ELSE}
  DBFPropsUni;
{$ENDIF}

{ TDBFConnectionStringBuilder }

procedure TDBFConnectionStringBuilder.InitParams;
begin
  inherited;

  AddParam(ppNormal, 'Database', [], prDatabase, varString, '');
  AddParam(ppNormal, 'CollatingSequence', [], prCollatingSequence, varString, '');
end;

end.
