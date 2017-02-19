
//////////////////////////////////////////////////
//  DBF Data Access Components
//  Copyright © 2008-2016 Devart. All right reserved.
//////////////////////////////////////////////////

{$I DBFDac.inc}
unit DBFClassesUni;

{$IFNDEF ODBC_PROVIDER}
  Error
{$ENDIF}

interface

uses
{$IFDEF MSWINDOWS}
  Windows,
{$ENDIF}
  Classes, SysUtils, FMTBcd, Variants,
{$IFDEF VER12P}
  AnsiStrings,
{$ENDIF}
  CLRClasses, CRTypes, CRParser, CRAccess, CRDataTypeMap,
{$IFDEF ODBC_PROVIDER}
{$IFNDEF UNIDACPRO}
  ODBCCall, ODBCClasses,
{$ELSE}
  ODBCCallUni, ODBCClassesUni,
{$ENDIF}
{$ENDIF}
  MemData;

type
  TDBFSQLInfo = class({$IFDEF ODBC_PROVIDER}TODBCSQLInfo{$ELSE}TSQLInfo{$ENDIF})
  public
    function IdentCase: TIdentCase; override;
  end;

  TDBFCommand = class({$IFDEF ODBC_PROVIDER}TODBCCommand{$ELSE}TCRCommand{$ENDIF})
  protected
  public
    class function GetSQLInfoClass: TSQLInfoClass; override;
    class function GetMapRulesClass: TCRMapRulesClass; override;
  end;

  TDBFRecordSet = class({$IFDEF ODBC_PROVIDER}TODBCRecordSet{$ELSE}TCRRecordSet{$ENDIF})
  protected
    procedure CreateCommand; override;
  end;

  TDBFTransaction = class({$IFDEF ODBC_PROVIDER}TODBCTransaction{$ELSE}TCRTransaction{$ENDIF})
  end;

{$IFDEF ODBC_PROVIDER}
{$IFNDEF LITE}
  TDBFLoader = class(TODBCLoader)
  protected
    procedure CreateCommand; override;
  end;
{$ENDIF}
{$ENDIF}

implementation

uses
  CRFunctions,
{$IFNDEF UNIDACPRO}
  DBFDataTypeMap;
{$ELSE}
  DBFDataTypeMapUni;
{$ENDIF}

{ TDBFSQLInfo }

function TDBFSQLInfo.IdentCase: TIdentCase;
begin
  Result := icMixed;
end;

{ TDBFCommand }

class function TDBFCommand.GetSQLInfoClass: TSQLInfoClass;
begin
  Result := TDBFSQLInfo;
end;

class function TDBFCommand.GetMapRulesClass: TCRMapRulesClass;
begin
  Result := TDBFMapRules;
end;

{ TDBFRecordSet }

procedure TDBFRecordSet.CreateCommand;
begin
{$IFDEF ODBC_PROVIDER}
  SetCommand(TDBFCommand.Create);
{$ELSE}
  Assert(False);
{$ENDIF}
end;

{$IFDEF ODBC_PROVIDER}
{$IFNDEF LITE}

{ TDBFLoader }

procedure TDBFLoader.CreateCommand;
begin
  FCommand := TDBFCommand.Create;
end;

{$ENDIF}
{$ENDIF}

end.
