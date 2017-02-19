
//////////////////////////////////////////////////
//  DBF Data Access Components
//  Copyright © 2008-2016 Devart. All right reserved.
//////////////////////////////////////////////////

{$I DBFDac.inc}
unit DBFConstsUni;

interface

uses
  Classes,
{$IFDEF NEXTGEN}
  CRTypes,
{$ENDIF}
{$IFNDEF UNIDACPRO}
  {$IFDEF ODBC_PROVIDER}ODBCDataTypeMap,{$ENDIF}
  DBFDataTypeMap;
{$ELSE}
  {$IFDEF ODBC_PROVIDER}ODBCDataTypeMapUni,{$ENDIF}
  DBFDataTypeMapUni;
{$ENDIF}

type
  TDBFFormat = (dfdBaseIII, dfdBaseIV, dfdBaseVII, dfFoxPro2, dfVisualFoxPro); // dfxBase,

const
  SInvalidPath = '"%s" is not a valid path';
  SDirectNotSupported    = 'Direct Mode is not supported';
  SNonDirectNotSupported = 'Non-Direct Mode is not supported';

  {DBF_VER_FOXBASE         = $02; // FoxBASE
  DBF_VER_FOXBASEP        = $03; // FoxBASE+/Dbase III plus, no memo
  DBF_VER_DBASE7          = $04; // dBASE VII
  DBF_VER_VFP             = $30; // Visual FoxPro
  DBF_VER_VFP_AUTOINC     = $31; // Visual FoxPro, autoincrement enabled
  DBF_VER_VFP_VARCHAR     = $32; // Visual FoxPro with field type Varchar or Varbinary = VFP 9
  DBF_VER_DBASE4_TABLE    = $43; // dBASE IV SQL table files, no memo
  DBF_VER_DBASE4_SYSTEM   = $63; // dBASE IV SQL system files, no memo
  DBF_VER_DBASE3P         = $83; // FoxBASE+/dBASE III PLUS, with memo
  DBF_VER_DBASE4          = $8B; // dBASE IV with memo = dBaseForWin, VisualDBase
  DBF_VER_DBASE4_MEMO     = $CB; // dBASE IV SQL table files, with memo
  DBF_VER_FOXPRO2         = $F5; // FoxPro 2.x (or earlier) with memo
  DBF_VER_HIPERSIX        = $E5; // HiPer-Six format with SMT memo file
  DBF_VER_FOXBASEP_MEMO   = $FB; // FoxBASE}
  // Bit 3 and bit 7 indicate presence of a dBASE IV or dBASE for Windows memo file;
  // bits 4-6 indicate the presence of a dBASE IV SQL table;
  // bit 7 indicates the presence of any .DBT memo file (either a dBASE III PLUS type or a dBASE IV or dBASE for Windows memo file)

  DBF_DBASE4_DBT          = 8;
  DBF_HAS_SQLTABLE        = $70;
  DBF_HAS_DBT             = $80;

  DBF_FLAG_HAS_MDX        = $01; // file has a structural cdx/mdx
  DBF_FLAG_HAS_MEMO       = $02; // file has a Memo field
  DBF_FLAG_IS_DBC         = $04; // file is a database (.dbc)

  ANSI_SPACE              = $20;

  CHAR_TRUE               = 'T';
  CHAR_FALSE              = 'F';

  DBF_FIELDFLAG_SYSTEM    = $01; // System Column (not visible to user)
  DBF_FIELDFLAG_NULLABLE  = $02; // Column can store null values
  DBF_FIELDFLAG_BINARY    = $04; // Binary column (for CHAR and MEMO only): Any Character data that you do not want translated across code pages
    //0x06   (0x02+0x04) When a field is NULL and binary (Integer, Currency, and Character/Memo fields)
  DBF_FIELDFLAG_AUTOINC   = $08;
    //0x0C   Column is autoincrementing

  DBF_RECORD_BEGIN        = $20;
  DBF_RECORD_DELETED      = $2A;
  DBF_SECTION_END         = $0D;
  DBF_RECORD_EOF: AnsiChar = {$IFNDEF NEXTGEN}#$1A{$ELSE}$1A{$ENDIF};

  DBF_TYPE_CHAR           = {$IFDEF NEXTGEN}Ord{$ENDIF}('C');
  DBF_TYPE_CURRENCY       = {$IFDEF NEXTGEN}Ord{$ENDIF}('Y');
  DBF_TYPE_NUMERIC        = {$IFDEF NEXTGEN}Ord{$ENDIF}('N');
  DBF_TYPE_FLOAT          = {$IFDEF NEXTGEN}Ord{$ENDIF}('F');
  DBF_TYPE_DATE           = {$IFDEF NEXTGEN}Ord{$ENDIF}('D'); // string YYYYMMDD like 20021201
  DBF_TYPE_TIME           = {$IFDEF NEXTGEN}Ord{$ENDIF}('T'); // DateTime, binary
  DBF_TYPE_TIMESTAMP      = {$IFDEF NEXTGEN}Ord{$ENDIF}('@');
  DBF_TYPE_BINARY         = {$IFDEF NEXTGEN}Ord{$ENDIF}('B'); // Binary: dBASE 5; // Double: MS Visual FoxPro
  DBF_TYPE_INTEGER        = {$IFDEF NEXTGEN}Ord{$ENDIF}('I'); // big-endian
  DBF_TYPE_LOGICAL        = {$IFDEF NEXTGEN}Ord{$ENDIF}('L');
  DBF_TYPE_MEMO           = {$IFDEF NEXTGEN}Ord{$ENDIF}('M'); // Memo
  DBF_TYPE_GENERAL        = {$IFDEF NEXTGEN}Ord{$ENDIF}('G'); // General (Reference to an OLE object)
  DBF_TYPE_PICTURE        = {$IFDEF NEXTGEN}Ord{$ENDIF}('P'); // Pictupe, FoxPro
  DBF_TYPE_AUTOINC        = {$IFDEF NEXTGEN}Ord{$ENDIF}('+');
  //DBF_TYPE_DOUBLE         = 'O'; // dBASE 7
  DBF_TYPE_OLEBLOB        = {$IFDEF NEXTGEN}Ord{$ENDIF}('O'); // dBASE for Win, VisDBase
  DBF_TYPE_BLOB           = {$IFDEF NEXTGEN}Ord{$ENDIF}('W'); // Blob: MS Visual FoxPro
  DBF_TYPE_NULLFLAGS      = {$IFDEF NEXTGEN}Ord{$ENDIF}('0'); // hidden, bitmask
  // FoxPro 9
  DBF_TYPE_VARBINARY      = {$IFDEF NEXTGEN}Ord{$ENDIF}('Q'); // Varbinary: MS Visual FoxPro 9
  DBF_TYPE_VARCHAR        = {$IFDEF NEXTGEN}Ord{$ENDIF}('V'); // Varchar: MS Visual FoxPro 9

  DBF_CHARNULL            = $80;

  DBT4_BLOCK_SIGN         = $0008FFFF;

  MDX_MAX_INDEX_COUNT     = $30;
  MDX_MAX_INDEX_NO        = MDX_MAX_INDEX_COUNT - 1;

  INDEX_KEY_FORMAT_CALCULATED = $00;
  INDEX_KEY_FORMAT_DATA       = $10;

  { dBaseVII }

  DBF7_PROP_REQUIRED      = 1;
  DBF7_PROP_MIN           = 2;
  DBF7_PROP_MAX           = 3;
  DBF7_PROP_DEFAULT       = 4;
  DBF7_PROP_DATABASE      = 6;

  DBF7_PROPTYPE_NONE      = 0;    // 00 No type - constraint
  DBF7_PROPTYPE_CHAR      = 1;    // 01 Char
  DBF7_PROPTYPE_NUMERIC   = 2;    // 02 Numeric
  DBF7_PROPTYPE_MEMO      = 3;    // 03 Memo
  DBF7_PROPTYPE_LOGICAL   = 4;    // 04 Logical
  DBF7_PROPTYPE_DATE      = 5;    // 05 Date
  DBF7_PROPTYPE_FLOAT     = 6;    // 06 Float
  DBF7_PROPTYPE_OLE       = 8;    // 08 OLE
  DBF7_PROPTYPE_BINARY    = 9;    // 09 Binary
  DBF7_PROPTYPE_LONG      = $B;   // 11 Long
  DBF7_PROPTYPE_TIMESTAMP = $C;   // 12 Timestamp
  DBF7_PROPTYPE_DOUBLE    = $D;   // 13 Double
  DBF7_PROPTYPE_AUTOINC   = $E;   // 14 AutoIncrement (not settable from the Inspector)

  { FoxPro }

  CDX_NODETYPE_INDEX      = 0;
  CDX_NODETYPE_ROOT       = 1;
  CDX_NODETYPE_LEAF       = 2;

var
  DbfCharTypeToDbfType, Dbf7CharTypeToDbfType, FoxProCharTypeToDbfType: array[0 .. 255] of Word;
  DbfAllowedFieldsDB3, DbfAllowedFieldsDB4, DbfAllowedFieldsDbForWin,
    DbfAllowedFieldsFoxPro, DbfAllowedFieldsDB7: array[0 .. 255] of boolean;
  DbfAllowedIndexesDB3, DbfAllowedIndexesDB4, DbfAllowedIndexesDbForWin,
    DbfAllowedIndexesFoxPro, DbfAllowedIndexesDB7: array[0 .. 255] of boolean;
  DbfPropTypeToDbfType: array[DBF7_PROPTYPE_NONE .. DBF7_PROPTYPE_AUTOINC] of AnsiChar;
  DbfFieldTypeToFieldLen, DbfIndexTypeToLen: array[0 .. 255] of integer;
  Dbf4FieldTypeToIndexType, Dbf7FieldTypeToIndexType: array[0 .. 255] of AnsiChar;
  SqlTypeToDbfType: TStringList;

implementation

initialization

  FillChar(DbfCharTypeToDbfType, SizeOf(DbfCharTypeToDbfType), 0);

  DbfCharTypeToDbfType[Byte('C')] := dbfChar; // Character/(binary)
{$IFDEF DBFENGINE}
  DbfCharTypeToDbfType[Byte('Y')] := dbfCurrency; // Currency
{$ENDIF}
  DbfCharTypeToDbfType[Byte('N')] := dbfNumeric; // Numeric
  DbfCharTypeToDbfType[Byte('F')] := dbfDouble; // Float
  DbfCharTypeToDbfType[Byte('D')] := dbfDate; // Date
  DbfCharTypeToDbfType[Byte('T')] := dbfTime; // DateTime
  DbfCharTypeToDbfType[Byte('B')] := dbfBlob; // Binary todo Double: MS Visual FoxPro
  DbfCharTypeToDbfType[Byte('I')] := dbfInteger; // Integer
  DbfCharTypeToDbfType[Byte('L')] := dbfLogical; // Logical
  DbfCharTypeToDbfType[Byte('M')] := dbfMemo; // Memo/(binary)
  DbfCharTypeToDbfType[Byte('G')] := dbfBlob; // OLE object
  DbfCharTypeToDbfType[Byte('P')] := dbfBlob; // Picture
  DbfCharTypeToDbfType[Byte('O')] := dbfBlob; // BLOB OLE Object
  DbfCharTypeToDbfType[Byte('Q')] := dbfBlob; // dbfVarBinary; not suppoertd by TSQLiteVirtualTableCursor.GetFieldValue
  DbfCharTypeToDbfType[Byte('V')] := dbfVarChar;
  DbfCharTypeToDbfType[Byte('W')] := dbfBlob;

  Move(DbfCharTypeToDbfType, Dbf7CharTypeToDbfType, SizeOf(DbfCharTypeToDbfType));
  Dbf7CharTypeToDbfType[Byte('@')] := dbfTime; // dbfTimeStamp; // Timestamp (dBase Level 7)
  Dbf7CharTypeToDbfType[Byte('O')] := dbfDouble; // Double (dBase Level 7)
{$IFDEF DBFENGINE}
  Dbf7CharTypeToDbfType[Byte('+')] := dbfAutoincrement; // Autoincrement (dBase Level 7)
{$ENDIF}

  Move(DbfCharTypeToDbfType, FoxProCharTypeToDbfType, SizeOf(DbfCharTypeToDbfType));
  FoxProCharTypeToDbfType[Byte('B')] := dbfDouble; // Double: MS Visual FoxPro
  //FoxProCharTypeToDbfType[Byte('G')] := dbfBlob; // OLE object
  FoxProCharTypeToDbfType[Byte('0')] := dbfVarBinary;

  FillChar(DbfAllowedFieldsDB3, SizeOf(DbfAllowedFieldsDB3), 0);

  DbfAllowedFieldsDB3[Byte('N')] := True;
  DbfAllowedFieldsDB3[Byte('C')] := True;
  DbfAllowedFieldsDB3[Byte('D')] := True;
  DbfAllowedFieldsDB3[Byte('L')] := True;
  DbfAllowedFieldsDB3[Byte('M')] := True;

  DbfAllowedIndexesDB3[Byte('N')] := True;
  DbfAllowedIndexesDB3[Byte('C')] := True;
  DbfAllowedIndexesDB3[Byte('D')] := True;

  Move(DbfAllowedFieldsDB3[0], DbfAllowedFieldsDB4[0], SizeOf(DbfAllowedFieldsDB3));
  Move(DbfAllowedIndexesDB3[0], DbfAllowedIndexesDB4[0], SizeOf(DbfAllowedIndexesDB3));

  Move(DbfAllowedFieldsDB3[0], DbfAllowedFieldsDbForWin[0], SizeOf(DbfAllowedFieldsDB3));
  Move(DbfAllowedIndexesDB3[0], DbfAllowedIndexesDbForWin[0], SizeOf(DbfAllowedIndexesDB3));

  DbfAllowedFieldsDbForWin[Byte('F')] := True;
  DbfAllowedFieldsDbForWin[Byte('O')] := True;
  DbfAllowedFieldsDbForWin[Byte('B')] := True;

  Move(DbfAllowedFieldsDB3[0], DbfAllowedFieldsFoxPro[0], SizeOf(DbfAllowedFieldsDB3));
  Move(DbfAllowedIndexesDB3[0], DbfAllowedIndexesFoxPro[0], SizeOf(DbfAllowedIndexesDB3));

  DbfAllowedFieldsFoxPro[Byte('Y')] := True;
  DbfAllowedFieldsFoxPro[Byte('F')] := True;
  DbfAllowedFieldsFoxPro[Byte('T')] := True;
  DbfAllowedFieldsFoxPro[Byte('B')] := True;
  DbfAllowedFieldsFoxPro[Byte('I')] := True;
  DbfAllowedFieldsFoxPro[Byte('G')] := True;

  DbfAllowedIndexesFoxPro[Byte('Y')] := True;
  DbfAllowedIndexesFoxPro[Byte('F')] := True;
  DbfAllowedIndexesFoxPro[Byte('T')] := True;
  DbfAllowedIndexesFoxPro[Byte('I')] := True;

  Move(DbfAllowedFieldsDB3[0], DbfAllowedFieldsDB7[0], SizeOf(DbfAllowedFieldsDB3));
  Move(DbfAllowedIndexesDB3[0], DbfAllowedIndexesDB7[0], SizeOf(DbfAllowedIndexesDB3));

  DbfAllowedFieldsDB7[Byte('+')] := True;
  DbfAllowedFieldsDB7[Byte('F')] := True;
  DbfAllowedFieldsDB7[Byte('G')] := True;
  DbfAllowedFieldsDB7[Byte('B')] := True;
  DbfAllowedFieldsDB7[Byte('I')] := True;
  DbfAllowedFieldsDB7[Byte('@')] := True;
  DbfAllowedFieldsDB7[Byte('O')] := True;

  DbfAllowedIndexesDB7[Byte('+')] := True;
  DbfAllowedIndexesDB7[Byte('F')] := True;
  DbfAllowedIndexesDB7[Byte('I')] := True;
  DbfAllowedIndexesDB7[Byte('@')] := True;
  DbfAllowedIndexesDB7[Byte('O')] := True; // double

  FillChar(DbfPropTypeToDbfType, SizeOf(DbfPropTypeToDbfType), {$IFDEF NEXTGEN}0{$ELSE}#0{$ENDIF});
  DbfPropTypeToDbfType[DBF7_PROPTYPE_NONE]      := {$IFDEF NEXTGEN}0{$ELSE}#0{$ENDIF};    // 00 No type - constraint
  DbfPropTypeToDbfType[DBF7_PROPTYPE_CHAR]      := DBF_TYPE_CHAR;    // 01 Char
  DbfPropTypeToDbfType[DBF7_PROPTYPE_NUMERIC]   := DBF_TYPE_NUMERIC;    // 02 Numeric
  DbfPropTypeToDbfType[DBF7_PROPTYPE_MEMO]      := DBF_TYPE_MEMO;    // 03 Memo
  DbfPropTypeToDbfType[DBF7_PROPTYPE_LOGICAL]   := DBF_TYPE_LOGICAL;    // 04 Logical
  DbfPropTypeToDbfType[DBF7_PROPTYPE_DATE]      := DBF_TYPE_DATE;    // 05 Date
  DbfPropTypeToDbfType[DBF7_PROPTYPE_FLOAT]     := DBF_TYPE_FLOAT;    // 06 Float
  DbfPropTypeToDbfType[DBF7_PROPTYPE_OLE]       := DBF_TYPE_OLEBLOB;    // 08 OLE
  DbfPropTypeToDbfType[DBF7_PROPTYPE_BINARY]    := DBF_TYPE_BINARY;    // 09 Binary
  DbfPropTypeToDbfType[DBF7_PROPTYPE_LONG]      := DBF_TYPE_INTEGER;   // 11 Long
  DbfPropTypeToDbfType[DBF7_PROPTYPE_TIMESTAMP] := DBF_TYPE_TIMESTAMP;   // 12 Timestamp
  DbfPropTypeToDbfType[DBF7_PROPTYPE_DOUBLE]    := DBF_TYPE_OLEBLOB;   // 13 Double  ???
  DbfPropTypeToDbfType[DBF7_PROPTYPE_AUTOINC]   := DBF_TYPE_AUTOINC;   // 14 AutoIncrement (not settable from the Inspector)

  // constant fields length
  // Float, Numeric: has decimals
  FillChar(DbfFieldTypeToFieldLen, SizeOf(DbfFieldTypeToFieldLen), 0);
  DbfFieldTypeToFieldLen[Byte(DBF_TYPE_NUMERIC)] := 20;
  DbfFieldTypeToFieldLen[Byte(DBF_TYPE_FLOAT)] := 20;
  DbfFieldTypeToFieldLen[Byte(DBF_TYPE_MEMO)] := 10; // dBase as string, VFP as Integer (4)
  DbfFieldTypeToFieldLen[Byte(DBF_TYPE_LOGICAL)] := 1;
  DbfFieldTypeToFieldLen[Byte(DBF_TYPE_DATE)] := 8;
  DbfFieldTypeToFieldLen[Byte(DBF_TYPE_GENERAL)] := 10; // dBase as string, VFP as Integer (4)
  DbfFieldTypeToFieldLen[Byte(DBF_TYPE_BINARY)] := 10;
  DbfFieldTypeToFieldLen[Byte(DBF_TYPE_TIMESTAMP)] := 8;
  DbfFieldTypeToFieldLen[Byte(DBF_TYPE_INTEGER)] := 4;
  DbfFieldTypeToFieldLen[Byte(DBF_TYPE_AUTOINC)] := 4;
  DbfFieldTypeToFieldLen[Byte(DBF_TYPE_OLEBLOB)] := 8; // double dBaseVII

  FillChar(DbfIndexTypeToLen, SizeOf(DbfIndexTypeToLen), 0);
  DbfIndexTypeToLen[Byte(DBF_TYPE_NUMERIC)] := 12;
  DbfIndexTypeToLen[Byte(DBF_TYPE_FLOAT)] := 12;
  DbfIndexTypeToLen[Byte(DBF_TYPE_DATE)] := 8;
  DbfIndexTypeToLen[Byte(DBF_TYPE_TIMESTAMP)] := 8;
  DbfIndexTypeToLen[Byte(DBF_TYPE_INTEGER)] := 4;
  DbfIndexTypeToLen[Byte(DBF_TYPE_AUTOINC)] := 4;
  DbfIndexTypeToLen[Byte(DBF_TYPE_OLEBLOB)] := 8; // double dBaseVII

  FillChar(Dbf4FieldTypeToIndexType, SizeOf(Dbf4FieldTypeToIndexType), 0);
  Dbf4FieldTypeToIndexType[Byte(DBF_TYPE_CHAR)] := DBF_TYPE_CHAR;
  Dbf4FieldTypeToIndexType[Byte(DBF_TYPE_NUMERIC)] := DBF_TYPE_NUMERIC;
  Dbf4FieldTypeToIndexType[Byte(DBF_TYPE_DATE)] := DBF_TYPE_DATE;

  FillChar(Dbf7FieldTypeToIndexType, SizeOf(Dbf7FieldTypeToIndexType), 0);
  Dbf7FieldTypeToIndexType[Byte(DBF_TYPE_CHAR)] := DBF_TYPE_CHAR;
  Dbf7FieldTypeToIndexType[Byte(DBF_TYPE_NUMERIC)] := DBF_TYPE_NUMERIC;
  Dbf7FieldTypeToIndexType[Byte(DBF_TYPE_FLOAT)] := DBF_TYPE_NUMERIC;
  Dbf7FieldTypeToIndexType[Byte(DBF_TYPE_DATE)] := DBF_TYPE_DATE;
  Dbf7FieldTypeToIndexType[Byte(DBF_TYPE_TIMESTAMP)] := DBF_TYPE_TIMESTAMP;
  Dbf7FieldTypeToIndexType[Byte(DBF_TYPE_INTEGER)] := DBF_TYPE_INTEGER;
  Dbf7FieldTypeToIndexType[Byte(DBF_TYPE_AUTOINC)] := DBF_TYPE_AUTOINC;
  Dbf7FieldTypeToIndexType[Byte(DBF_TYPE_OLEBLOB)] := DBF_TYPE_OLEBLOB; // double

  SqlTypeToDbfType := TStringList.Create;
  SqlTypeToDbfType.AddObject('CHAR', TObject(Byte(DBF_TYPE_CHAR)));
  //SqlTypeToDbfType.AddObject('CURRENCY', TObject(Byte(DBF_TYPE_CURRENCY))); FoxPro
  SqlTypeToDbfType.AddObject('NUMBER', TObject(Byte(DBF_TYPE_NUMERIC)));
  SqlTypeToDbfType.AddObject('NUMERIC', TObject(Byte(DBF_TYPE_NUMERIC)));
  SqlTypeToDbfType.AddObject('FLOAT', TObject(Byte(DBF_TYPE_FLOAT)));
  SqlTypeToDbfType.AddObject('DATE', TObject(Byte(DBF_TYPE_DATE)));
  SqlTypeToDbfType.AddObject('TIME', TObject(Byte(DBF_TYPE_TIME)));
  SqlTypeToDbfType.AddObject('TIMESTAMP', TObject(Byte(DBF_TYPE_TIMESTAMP)));
  SqlTypeToDbfType.AddObject('BINARY', TObject(Byte(DBF_TYPE_BINARY)));
  SqlTypeToDbfType.AddObject('INT', TObject(Byte(DBF_TYPE_INTEGER)));
  SqlTypeToDbfType.AddObject('INTEGER', TObject(Byte(DBF_TYPE_INTEGER)));
  SqlTypeToDbfType.AddObject('LOGICAL', TObject(Byte(DBF_TYPE_LOGICAL)));
  SqlTypeToDbfType.AddObject('MEMO', TObject(Byte(DBF_TYPE_MEMO)));
  SqlTypeToDbfType.AddObject('GENERAL', TObject(Byte(DBF_TYPE_GENERAL)));
  SqlTypeToDbfType.AddObject('PICTURE', TObject(Byte(DBF_TYPE_PICTURE)));
  SqlTypeToDbfType.AddObject('AUTOINC', TObject(Byte(DBF_TYPE_AUTOINC)));
  SqlTypeToDbfType.AddObject('DOUBLE', TObject(Byte(DBF_TYPE_OLEBLOB))); //DBF_TYPE_DOUBLE = 'O'; // dBASE 7
  SqlTypeToDbfType.AddObject('BLOB', TObject(Byte(DBF_TYPE_BLOB)));
  SqlTypeToDbfType.AddObject('VARBINARY', TObject(Byte(DBF_TYPE_VARBINARY)));
  SqlTypeToDbfType.AddObject('VARCHAR', TObject(Byte(DBF_TYPE_VARCHAR)));

finalization

  SqlTypeToDbfType.Free;

end.
