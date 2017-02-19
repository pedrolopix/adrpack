
//////////////////////////////////////////////////
//  DBF Data Access Components
//  Copyright © 2008-2016 Devart. All right reserved.
//////////////////////////////////////////////////

{$IFNDEF CLR}

{$I DBFDac.inc}
unit DBFServicesUni;
{$ENDIF}

interface

uses
  CLRClasses,
  SysUtils, Classes, Variants, DB,
  CRTypes, MemData, {$IFNDEF FPC}MemDS{$ELSE}MemDataSet{$ENDIF},
  CRParser, CRAccess, DBAccess, DAScript, DADump,
{$IFNDEF UNIDACPRO}
  {$IFDEF ODBC_PROVIDER}ODBCClasses, ODBCParser, ODBCCall, ODBCServices,{$ENDIF}
  DBFConnection;
{$ELSE}
  {$IFDEF ODBC_PROVIDER}ODBCClassesUni, ODBCParserUni, ODBCCallUni, ODBCServicesUni,{$ENDIF}
  DBFConnectionUni;
{$ENDIF}

type

{  TCustomDBFDataSetUpdater }

  TCustomDBFDataSetUpdater = class({$IFDEF ODBC_PROVIDER}TCustomODBCDataSetUpdater{$ELSE}TDADataSetUpdater{$ENDIF})
  protected
    function GetIdentityFieldValue(out Value: variant): boolean; override;
  end;

{ TCustomDBFDataSetService }

  TCustomDBFDataSetService = class({$IFDEF ODBC_PROVIDER}TCustomODBCDataSetService{$ELSE}TDADataSetService{$ENDIF})
  protected
  {$IFNDEF ODBC_PROVIDER}
    function DetectCanModify: boolean; override;
  {$ENDIF}
    procedure CreateDataSetUpdater; override;
  end;

{$IFNDEF ODBC_PROVIDER}

{ TCustomDBFFieldTypeMap }

  TCustomDBFFieldTypeMap = class(TDAFieldTypeMap)
  end;

{$ENDIF}

implementation

{ TCustomDBFDataSetUpdater }

function TCustomDBFDataSetUpdater.GetIdentityFieldValue(out Value: variant): boolean;
begin
  Value := SelectDBValue('Get identity value', 'SELECT @@IDENTITY');
  Result := True;
end;

{ TCustomDBFDataSetService }

{$IFNDEF ODBC_PROVIDER}

function TCustomDBFDataSetService.DetectCanModify: boolean;
begin
  Result := inherited DetectCanModify or
    not FDataSet.ReadOnly and FIsAnyFieldCanBeModified;
end;

{$ENDIF}

procedure TCustomDBFDataSetService.CreateDataSetUpdater;
begin
  SetDataSetUpdater(TCustomDBFDataSetUpdater.Create(Self));
end;

end.
