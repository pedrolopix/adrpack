
//////////////////////////////////////////////////
//  ODBC Data Access Components
//  Copyright (c) 2008-2016 Devart. All right reserved.
//////////////////////////////////////////////////

{$I ODBCDac.inc}
unit ODBCConstsUni;

interface

const
{$IFDEF MSWINDOWS}
  ODBCDLLName = 'odbc32.dll';
{$ELSE}
{$IFDEF MACOS}
  ODBCDLLName = 'libiodbc.dylib';
{$ELSE}
  ODBCDLLName = 'libodbc.so';
{$ENDIF}
{$ENDIF}

resourcestring
  SWrongDatabaseName      = 'Changing database name to default value is not allowed';

implementation

end.
