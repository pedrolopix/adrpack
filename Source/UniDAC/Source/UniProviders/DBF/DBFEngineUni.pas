
//////////////////////////////////////////////////
//  DBF Data Access Components
//  Copyright © 2008-2016 Devart. All right reserved.
//////////////////////////////////////////////////

{$I DBFDac.inc}
unit DBFEngineUni;

interface

{$IFDEF DBFENGINE}
uses
{$IFDEF LOG_PACKETS}
{$IFDEF MSWINDOWS}
  Windows,
{$ENDIF}
{$ENDIF}
  SysUtils, Classes, Variants, DateUtils, Types,
{$IFDEF LOG_PACKETS}
  LogHandler,
{$ENDIF}
  FMTBcd,
  CRTypes, CRProps, CRFunctions, CRAccess, CRParser, MemData, DAConsts,
  CRVirtualData, CRVirtualQuery,
  LiteClassesVirtual,
{$IFNDEF UNIDACPRO}
  DBFConsts, DBFProps, DBFStructs, DBFUtils, DBFConnection, DBFDataTypeMap, DBFIndexes, DBFParser;
{$ELSE}
  DBFConstsUni, DBFPropsUni, DBFStructsUni, DBFUtilsUni, DBFConnectionUni, DBFDataTypeMapUni, DBFIndexesUni, DBFParserUni;
{$ENDIF}

type
  TMemoFile = class
  private
    FDBFFormat: TDBFFormat;
    FHeader: TBytes;
    FBuffer: array of AnsiChar;
    FBlockSize: Word;
    FNextBlock: Cardinal;
    FFileName: string;
    FFileStream: TFileStream;

    procedure CreateMemo;
  public
    constructor Create(FileName: string; DBFFormat: TDBFFormat; New: boolean = False);
    destructor Destroy; override;

    procedure Open;
    procedure Close;
    procedure Read(Blob: TBlob; StartIndex: integer);
    function Write(const Value: variant; ValueType: TVirtualType): integer;
  end;

  TDBFFile = class
  private
    FTableName: string;
    FDatabase: string;
    FFileName: string;
    FFileStream: TFileStream;
    FMemo: TMemoFile;
    FFields: TBytes;
    FFieldCount: integer;
    FFieldSize: integer;
    FConstraints: array of TDBFDBase7StandardDescriptor;
    FPropDataOffs: Int64;
    FFieldNoToFieldMaskIndex: array of Byte; // used in FoxPro
    FOffsets: array of integer;
    FLengths: array of integer;
    FKeyFields: array of boolean;
    FHeader: TDBFDBase7Header;
    FHeaderSize: integer;
    FCurrentRecNo: integer;
    FCurrentRecordBuffer: TBytes;
    FDBFFormat: TDBFFormat;
    FHasSqlTableFiles, FHasDbtMemoFiles: boolean;
    FNullMaskFieldIndex: integer;
  {$IFDEF USE_TFORMATSETTINGS}
    FDateTimeFormatSettings: TFormatSettings;
  {$ENDIF}  
    FIndexFileType: TIndexFileType;
    FIndexFile: TDBFIndexFile;

    function GetFieldNullMaskIsSet(FieldNo: integer): boolean;

    procedure SetRecno(Value: integer);
    procedure SeekRecord;
    function ReadRecord: boolean;
    procedure WriteRecord;
    procedure WriteField(FieldNo: integer);
    procedure WriteHeader;
    function VirtualContainsValue(const Value: TVirtualValue): boolean;
    function GetIndexKeyData(const Value: TVirtualValue; FieldNo, IdxNo: integer): TBytes;
    function GetRecordDeleted: boolean;
    procedure SetRecordDeleted(Value: boolean);

    procedure CreateTable(const DBFFormat: TDBFFormat; const Members: TTableMembers);
    procedure DropTable;
    procedure PackTable(PackMemo, PackDbf: boolean);
    procedure ZapTable;
    procedure ReindexTable;
  public
    constructor Create(const Database, TableName: string);
    destructor Destroy; override;

    function Active: boolean;
    function Open: boolean;
    procedure Close;

    function EOF: boolean;
    procedure First;
    procedure Next;

    function GetRecordCount: integer;
    procedure SetRecordCount(Value: integer);
    function GetField(FieldNo: integer): pointer;
    function GetFieldIsKey(FieldNo: integer): boolean;
    function GetFieldType(FieldNo: integer): AnsiChar;
    function GetFieldName(FieldNo: integer): string;
    function GetFieldNo(FieldName: string): integer;
    function GetFieldCount: integer;
    function GetFieldNull(FieldNo: integer): boolean;
    function GetFieldValue(FieldNo: integer): variant;
    function GetPropValue(PropIndex: integer): variant;
    procedure SetFieldValue(FieldNo: integer; const Value: variant; ValueType: TVirtualType; GenerateAutoInc: boolean);
    procedure EditRecord(const Values: TVirtualValues);
    procedure InsertRecord(const Values: TVirtualValues);

    { test }
    function TestSearchDepth(FieldNo, First, Last: integer): integer;
    procedure TestDuplicateIndexPath(IdxName: string);

    property RecNo: integer read FCurrentRecNo write SetRecno;
    property DBFFormat: TDBFFormat read FDBFFormat;
    property RecordDeleted: boolean read GetRecordDeleted write SetRecordDeleted;
    property FieldCount: integer read FFieldCount;
  end;

  TSearchRecList = record
    List: TList;
    Valid: boolean;
  end;

  TDBFData = class(TVirtualData)
  private
    FFile: TDBFFile;
    FIndexedSearchInitialized: boolean;
    FIndexedSearchRecNoLists: array of TSearchRecList;
    FIndexedSearchIndex: integer;
    FUseIndexedSearch: boolean;

    procedure ClearSearchLists;
  protected
    function GetNextRecord(const Filter: TVirtualConstraints): boolean; override;
    procedure InternalGetNextRecord; override;
    function InternalEof: boolean; override;
    function InternalCompareFieldValue(FieldNo: integer; Operation: TExpressionType; const Value: variant): boolean; override;
  public
    constructor Create(const Database, TableName: string);
    destructor Destroy; override;

    function Active: boolean; override;

    procedure DescribeFields(const SpecificTypes: TSpecificTypes); override;
    procedure PrepareConstraints(const Filter: TVirtualConstraints; StartIndex, Count: integer; var Cost: integer); override;

    function Open(const Filter: TVirtualConstraints): TVirtualBookmark; override;
    procedure Close; override;

    function GetBookmark: TVirtualBookmark; override;
    procedure GotoBookmark(const Bookmark: TVirtualBookmark); override;

    function GetRecordCount: integer; override;
    function GetFieldNull(FieldNo: integer): boolean; override;
    function GetFieldValue(FieldNo: integer): variant; override;
    procedure FreeFieldValue(Value: variant); override;

    procedure EditRecord(const Values: TVirtualValues); override;
    procedure InsertRecord(const Values: TVirtualValues); override;
    procedure DeleteRecord; override;

    function InTransaction: boolean; override;
    procedure StartTransaction; override;
    procedure Commit; override;
    procedure Rollback; override;
  end;

  TDBFDatabase = class
  private
    {$IFDEF AUTOREFCOUNT}[weak]{$ENDIF}
    FConnection: TCRVirtualConnection;
    FPath: string;
    FDataSets: TStringList;
  public
    constructor Create(const Connection: TCRVirtualConnection; const Path: string);
    destructor Destroy; override;

    procedure GetTableNames(List: TStrings; AllTables: boolean = False; OnlyTables: boolean = False);
    function FindTableData(const TableName: string): TDBFData;

    property Path: string read FPath;
  end;

  TDBFDirectConnector = class(TCustomDBFDirectConnector)
  private
    FDatabase: TDBFDatabase;
  public
    constructor Create(Owner: TDBFConnection; const Database: string); override;
    destructor Destroy; override;

    procedure Connect; override;
    procedure Disconnect; override;
  end;

  TDBFTableAction = (taNone, taCreate, taDrop, taPack, taZap, taReindex);

  TDBFDirectCommand = class(TCRVirtualCommand)
  private
    {$IFDEF AUTOREFCOUNT}[weak]{$ENDIF}
    FDBFConnection: TDBFConnection;
    FTableName: string;
    FTableAction: TDBFTableAction;
    FMembers: TTableMembers;
    FPackMemo,
    FPackDbf: boolean;
  protected
    procedure InternalExecute; override;
  public
    procedure SetConnection(Value: TCRConnection); override;

    procedure Prepare; override;
    procedure Unprepare; override;
    function ParseSQL(const SQL: string; Params: TParamDescs; const RenamePrefix: string = ''): string; override;
  end;

  TDBFDirectRecordSet = class(TCRVirtualRecordSet)
  private
    {$IFDEF AUTOREFCOUNT}[weak]{$ENDIF}
    FDBFConnection: TDBFConnection;
  protected
    procedure CreateCommand; override;
  public
    procedure SetConnection(Value: TCRConnection); override;

    function SetProp(Prop: integer; const Value: variant): boolean; override;
    function GetProp(Prop: integer; out Value: variant): boolean; override;
  end;

  TDBFMetaData = class(TCRMetaData)
  protected
    function CreateRecordSet: TCRRecordSet; override;

    procedure InternalGetMetaDataKindsList(List: TStringList); override;
    procedure InternalGetRestrictionsList(List: TStringList; const MetaDataKind: string); override;
    function GetTables(Restrictions: TStrings): TData; override;
    function GetColumns(Restrictions: TStrings): TData; override;
    function GetProcedures(Restrictions: TStrings): TData; override;
    function GetProcedureParameters(Restrictions: TStrings): TData; override;
    function GetIndexes(Restrictions: TStrings): TData; override;
    function GetIndexColumns(Restrictions: TStrings): TData; override;
  public
    constructor Create; override;
    destructor Destroy; override;
  end;

  TDBFDirectTransaction = class(TCRTransaction)
  public
    procedure StartTransaction; override;
    procedure Commit; override;
    procedure Rollback; override;
  end;

{$IFDEF LOG_PACKETS}
var
  InsertRecordTickCount, InsertRecordStartTick: Cardinal;
{$ENDIF}

{$ENDIF}

implementation

{$IFDEF DBFENGINE}

uses Math;

{ TMemoFile }

constructor TMemoFile.Create(FileName: string; DBFFormat: TDBFFormat; New: boolean = False);
begin
  inherited Create;

  FDBFFormat := DBFFormat;

  case FDBFFormat of
    dfFoxPro2, dfVisualFoxPro:
      FFileName := Copy(FileName, 1, Length(FileName) - 3) + 'FPT';
  else
    FFileName := Copy(FileName, 1, Length(FileName) - 3) + 'DBT';
  end;

  if not New then
    FFileStream := TFileStream.Create(FFileName, fmOpenReadWrite)
  else
    CreateMemo;
end;

destructor TMemoFile.Destroy;
begin
  Close;

  inherited;
end;

procedure TMemoFile.Open;
var
  readed: integer;
begin
  FFileStream.Seek(LongInt(0), soFromBeginning);
  case FDBFFormat of
    dfFoxPro2, dfVisualFoxPro: begin
      SetLength(FHeader, SizeOf(TFPTHeader));
      readed := FFileStream.Read(FHeader[0], SizeOf(TFPTHeader));
      if readed <> SizeOf(TFPTHeader) then
        raise Exception.Create('TMemoFile.Open exception');
      FBlockSize := FastSwap(PFPTHeader(@FHeader[0]).BlockSize);
      SetLength(FBuffer, FBlockSize);
      FNextBlock := FastSwap(PFPTHeader(@FHeader[0]).NextBlock);
    end;
    dfdBaseIV, dfdBaseVII: begin
      // size of empty file is BlockSize
      SetLength(FHeader, SizeOf(TDBT4Header));
      readed := FFileStream.Read(FHeader[0], SizeOf(TDBT4Header));
      if readed <> SizeOf(TDBT4Header) then
        raise Exception.Create('TMemoFile.Open exception');
      FBlockSize := PDBT4Header(@FHeader[0]).BlockSize;
      SetLength(FBuffer, FBlockSize);
      FNextBlock := PDBT4Header(@FHeader[0]).NextBlock;
    end;
  else
    // size of empty file is 4
    SetLength(FHeader, SizeOf(TDBT3Header));
    readed := FFileStream.Read(FHeader[0], SizeOf(TDBT3Header));
    if readed <> SizeOf(TDBT3Header) then
      raise Exception.Create('TMemoFile.Open exception');
    FBlockSize := 512;
    SetLength(FBuffer, FBlockSize);
    FNextBlock := PDBT3Header(@FHeader[0]).NextBlock;
  end;
end;

procedure TMemoFile.CreateMemo;
var
  pDBT4Hdr: PDBT4Header;
  pDBT3Hdr: PDBT3Header;
  s: string;
  aStr: AnsiString;
  len, written: integer;
begin
  FFileStream := TFileStream.Create(FFileName, fmCreate);

  case FDBFFormat of
    dfFoxPro2, dfVisualFoxPro: begin
      // todo ?
    end;
    dfdBaseIV, dfdBaseVII: begin
      FBlockSize := $400;
      SetLength(FHeader, SizeOf(TDBT4Header));
      SetLength(FBuffer, FBlockSize);
      pDBT4Hdr := @FBuffer[0];
      FNextBlock := 1;
      pDBT4Hdr.NextBlock := FNextBlock;

      s := ExtractFileName(FFileName);
      s := Copy(s, 1, Length(s) - 4);
      aStr := AnsiString(s);
      len := Length(aStr);
      if len > 8 then
        len := 8;
      Move(PAnsiChar(aStr)^, pDBT4Hdr.TableName[0], len);

      pDBT4Hdr.Ver := $01020000;
      pDBT4Hdr.BlockSize := FBlockSize;

      Move(FBuffer[0], FHeader[0], SizeOf(TDBT4Header));

      written := FFileStream.Write(FBuffer[0], Length(FBuffer));
      if written <> Length(FBuffer) then
        raise Exception.CreateFmt('Write error, written %d instead of %d', [written, Length(FBuffer)]);
    end;
  else
    FBlockSize := 512;
    SetLength(FHeader, SizeOf(TDBT3Header));
    SetLength(FBuffer, FBlockSize);
    pDBT3Hdr := @FBuffer[0];
    FNextBlock := 1;
    pDBT3Hdr.NextBlock := FNextBlock;

    Move(FBuffer[0], FHeader[0], SizeOf(TDBT3Header));

    written := FFileStream.Read(FHeader[0], Length(FBuffer));
    if written <> Length(FBuffer) then
      raise Exception.CreateFmt('Write error, written %d instead of %d', [written, Length(FBuffer)]);
  end;
end;

procedure TMemoFile.Close;
begin
  FreeAndNil(FFileStream);
end;

procedure TMemoFile.Read(Blob: TBlob; StartIndex: integer);
var
  i, readed: integer;
  count, bytesLeft: Cardinal;
  PrevBlockTerminatedAtEnd, done: boolean;
begin
  PrevBlockTerminatedAtEnd := False;
  done := False;
  FFileStream.Seek(LongInt(StartIndex * FBlockSize), soFromBeginning);
  Blob.RollbackEnabled := False;
  try
    case FDBFFormat of
      dfFoxPro2, dfVisualFoxPro: begin
        readed := FFileStream.Read(FBuffer[0], SizeOf(TFPTBlockHeader));
        if readed <> SizeOf(TFPTBlockHeader) then
          raise Exception.CreateFmt('DBT read error, %d bytes instead of %d', [readed, SizeOf(TFPTBlockHeader)]);

        bytesLeft := FastSwap(PFPTBlockHeader(@FBuffer[0]).Size);

        while bytesLeft > 0 do begin
          count := bytesLeft;
          if count > FBlockSize then
            count := FBlockSize;
          readed := FFileStream.Read(FBuffer[0], count);
          Blob.Write(Blob.Size, readed, @FBuffer[0]);

          Dec(bytesLeft, readed);
        end;
      end;
      dfdBaseIV, dfdBaseVII: begin
        readed := FFileStream.Read(FBuffer[0], SizeOf(TDBT4BlockHeader));
        if readed <> SizeOf(TDBT4BlockHeader) then
          raise Exception.CreateFmt('DBT read error, %d bytes instead of %d', [readed, SizeOf(TDBT4BlockHeader)]);

        Assert(PDBT4BlockHeader(@FBuffer[0]).Sign = DBT4_BLOCK_SIGN, Format('Wrong DBT BlockHeader Sign %.8X', [PDBT4BlockHeader(@FBuffer[0]).Sign]));
        bytesLeft := PDBT4BlockHeader(@FBuffer[0]).Size;
        Assert(bytesLeft >= SizeOf(TDBT4BlockHeader), Format('Wrong DBT BlockHeader Size %.8X', [bytesLeft]));

        Dec(bytesLeft, SizeOf(TDBT4BlockHeader));
        while bytesLeft > 0 do begin
          count := bytesLeft;
          if count > FBlockSize then
            count := FBlockSize;
          readed := FFileStream.Read(FBuffer[0], count);
          Blob.Write(Blob.Size, readed, @FBuffer[0]);

          Dec(bytesLeft, readed);
        end;
      end;
    else
      while not done do begin
        readed := FFileStream.Read(FBuffer[0], FBlockSize);
        if readed <> FBlockSize then
          raise Exception.CreateFmt('DBT read error, %d bytes instead of %d', [readed, FBlockSize]);

        // double 1A 1A is block terminator, it is possible that can be split between blocks (checked)
        if PrevBlockTerminatedAtEnd and (FBuffer[0] = DBF_RECORD_EOF) then
          Break;

        count := 0;
        for i := 0 to FBlockSize - 1 do
          if FBuffer[i] = DBF_RECORD_EOF then begin
            if i = FBlockSize - 1 then
              PrevBlockTerminatedAtEnd := True
            else
            if FBuffer[i + 1] = DBF_RECORD_EOF then begin
              done := True;
              Break;
            end;
          end
          else
            Inc(count);

        Blob.Write(Blob.Size, count, @FBuffer[0]);
      end;
    end;
  finally
    Blob.RollbackEnabled := True;
  end;
end;

function GetVirtualTypeSize(const Value: variant; ValueType: TVirtualType): Cardinal;
var
  v_type: Word;
  Blob: TBlob;
begin
  case ValueType of
    vrString:
      Result := Length(string(Value));
    vrBlob: begin
      v_type := TVarData(Value).VType;
      if (v_type and varByRef) <> 0 then begin
        Blob := TVarData(Value).VPointer;
        Result := Blob.Size;
      end
      else if v_type = varArray + varByte then
        Result := TVarData(Value).VArray.Bounds[0].ElementCount
      else
        raise Exception.CreateFmt('Unknown v_type %d', [v_type]);
    end;
  else
    raise Exception.CreateFmt('Unknown ValueType %d', [integer(ValueType)]);
  end;
end;

function GetVirtualTypeAsBytes(const Value: variant; ValueType: TVirtualType): TBytes;
var
  aStr: AnsiString;
  v_type: Word;
  Blob: TBlob;
begin
  case ValueType of
    vrString: begin
      aStr := AnsiString(Value);
      SetLength(Result, LengthA(aStr));
      if LengthA(aStr) > 0 then
        Move(PAnsiChar(aStr)^, Result[0], LengthA(aStr));
    end;
    vrBlob: begin
      v_type := TVarData(Value).VType;
      if (v_type and varByRef) <> 0 then begin
        Blob := TVarData(Value).VPointer;
        Result := Blob.AsBytes;
      end
      else if v_type = varArray + varByte then begin
        SetLength(Result, TVarData(Value).VArray.Bounds[0].ElementCount);
        if TVarData(Value).VArray.Bounds[0].ElementCount > 0 then
          Move(TVarData(Value).VArray.Data^, Result[0], TVarData(Value).VArray.Bounds[0].ElementCount);
      end
      else
        raise Exception.CreateFmt('Unknown v_type %d', [v_type]);
    end;
  else
    raise Exception.CreateFmt('Unknown ValueType %d', [integer(ValueType)]);
  end;
end;

function TMemoFile.Write(const Value: variant; ValueType: TVirtualType): integer;
var
  len, left, blocks: integer;
  bh4: TDBT4BlockHeader;
  bhfp: TFPTBlockHeader;

  procedure WriteData;

    procedure WriteBlob(Blob: TBlob);
    var
      BlobData: TCRBlobData;
      buf: TBytes;
      bufPos, bufLen: Cardinal;
    begin
      SetLength(buf, 65536); // todo ? static array instead
      bufPos := 0;
      BlobData := Blob.GetData;
      while bufPos < Blob.Size do begin
        bufLen := BlobData.Read(bufPos, System.Length(buf), @buf[0]);
        FFileStream.Write(buf[0], bufLen);
        Inc(bufPos, bufLen);
      end;
    end;

  var
    Blob: TBlob;
    v_type: Word;
    aStr: AnsiString;
  begin
    case ValueType of
      vrString: begin
        aStr := AnsiString(Value);
        if Length(aStr) > 0 then
          FFileStream.Write(PAnsiChar(aStr)^, Length(aStr));
      end;
      vrBlob: begin
        v_type := TVarData(Value).VType;
        if (v_type and varByRef) <> 0 then begin
          Blob := TVarData(Value).VPointer;
          WriteBlob(Blob);
        end
        else if v_type = varArray + varByte then
          FFileStream.Write(TVarData(Value).VArray.Data^, TVarData(Value).VArray.Bounds[0].ElementCount)
        else
          raise Exception.CreateFmt('Unknown v_type %d', [v_type]);
      end;
    else
      raise Exception.CreateFmt('Unknown ValueType %d', [integer(ValueType)]);
    end;
  end;

  procedure FillBlockFooter;
  var
    buf: TBytes;
  begin
    blocks := len div FBlockSize;
    if (len mod FBlockSize) > 0 then
      Inc(blocks);
    left := blocks * FBlockSize - len;
    if left > 0 then begin
      SetLength(buf, left);
      FFileStream.Write(buf[0], Length(buf));
    end;
  end;

begin
  // result is MemoIdx

  case FDBFFormat of
    dfFoxPro2, dfVisualFoxPro: begin
      Result := FastSwap(PFPTHeader(@FHeader[0]).NextBlock);
      FFileStream.Seek(LongInt(Result * FBlockSize), soFromBeginning);
      len := GetVirtualTypeSize(Value, ValueType);
      bhfp.Sign := FastSwap(integer(1)); // text (memo field type)
      bhfp.Size := FastSwap(len);
      FFileStream.Write(bhfp, SizeOf(TFPTBlockHeader));
      WriteData;

      Inc(len, SizeOf(TFPTBlockHeader));
      FillBlockFooter;

      // adjust NextBlock and store header
      PFPTHeader(@FHeader[0]).NextBlock := FastSwap(Result + blocks);
      Assert(FFileStream.Position = FastSwap(PFPTHeader(@FHeader[0]).NextBlock) * FBlockSize);
      FFileStream.Seek(LongInt(0), soFromBeginning);
      FFileStream.Write(FHeader[0], Length(FHeader));
    end;
    dfdBaseIV, dfdBaseVII: begin
      Result := PDBT4Header(@FHeader[0]).NextBlock;
      FFileStream.Seek(LongInt(Result * FBlockSize), soFromBeginning);
      len := GetVirtualTypeSize(Value, ValueType);
      bh4.Sign := DBT4_BLOCK_SIGN;
      bh4.Size := len + SizeOf(TDBT4BlockHeader);
      FFileStream.Write(bh4, SizeOf(TDBT4BlockHeader));
      WriteData;

      Inc(len, SizeOf(TDBT4BlockHeader));
      FillBlockFooter;

      // adjust NextBlock and store header
      PDBT4Header(@FHeader[0]).NextBlock := Result + blocks;
      Assert(FFileStream.Position = PDBT4Header(@FHeader[0]).NextBlock * FBlockSize);
      FFileStream.Seek(LongInt(0), soFromBeginning);
      FFileStream.Write(FHeader[0], Length(FHeader));
    end;
  else
    Result := PDBT3Header(@FHeader[0]).NextBlock;
    FFileStream.Seek(LongInt(Result * FBlockSize), soFromBeginning);
    len := GetVirtualTypeSize(Value, ValueType);
    WriteData;
    FFileStream.Write(DBF_RECORD_EOF, 1);
    FFileStream.Write(DBF_RECORD_EOF, 1);

    Inc(len, 2);
    FillBlockFooter;

    // adjust NextBlock and store header
    PDBT3Header(@FHeader[0]).NextBlock := Result + blocks;
    Assert(FFileStream.Position = PDBT3Header(@FHeader[0]).NextBlock * FBlockSize);
    FFileStream.Seek(LongInt(0), soFromBeginning);
    FFileStream.Write(FHeader[0], Length(FHeader));
  end;
end;

{ TDBFFile }

constructor TDBFFile.Create(const Database, TableName: string);
begin
  inherited Create;

{$IFDEF USE_TFORMATSETTINGS}
  FDateTimeFormatSettings.DateSeparator := '-';
  FDateTimeFormatSettings.LongDateFormat := 'yyyy-mm-dd';
  FDateTimeFormatSettings.ShortDateFormat := FDateTimeFormatSettings.LongDateFormat;
  FDateTimeFormatSettings.TimeSeparator := ':';
  FDateTimeFormatSettings.LongTimeFormat := 'hh:mm:ss';
  FDateTimeFormatSettings.ShortTimeFormat := FDateTimeFormatSettings.LongTimeFormat;
{$ENDIF}  

  FCurrentRecNo := -1;
  FTableName := TableName;
  FDatabase := Database;
  FIndexFileType := itNDX;
end;

destructor TDBFFile.Destroy;
begin
  Close;

  inherited;
end;

procedure TDBFFile.SetRecno(Value: integer);
begin
  if FCurrentRecNo <> Value then
    FCurrentRecNo := Value;
end;

procedure TDBFFile.SeekRecord;
begin
  if (FCurrentRecNo <> -1) and (FFileStream.Seek(LongInt(FHeader.DB3.dataOffset + FCurrentRecNo * FHeader.DB3.recLen), soBeginning) <= 0) then
    raise Exception.Create('DBFData seek error');
end;

function TDBFFile.ReadRecord: boolean;
var
  readed: integer;
begin
  Result := True;
  SeekRecord;
  readed := FFileStream.Read(FCurrentRecordBuffer[0], FHeader.DB3.recLen);
  if readed < FHeader.DB3.recLen then
    if AnsiChar(FCurrentRecordBuffer[0]) = DBF_RECORD_EOF then begin
      Result := False;
      SetRecordCount(FCurrentRecNo);
      WriteHeader;
    end
    else
      raise Exception.CreateFmt('Read %d bytes instead of %d', [readed, FHeader.DB3.recLen]);
end;

procedure TDBFFile.WriteRecord;
var
  written: integer;
begin
  SeekRecord;
  written := FFileStream.Write(FCurrentRecordBuffer[0], FHeader.DB3.recLen);
  if written <> FHeader.DB3.recLen then
    raise Exception.CreateFmt('Written %d bytes instead of %d', [written, FHeader.DB3.recLen]);
end;

procedure TDBFFile.WriteField(FieldNo: integer);
var
  written: integer;
begin
  if FFileStream.Seek(LongInt(FHeaderSize + FieldNo * FFieldSize), soBeginning) <= 0 then
    raise Exception.Create('DBFData seek error');

  written := FFileStream.Write(FFields[FieldNo * FFieldSize], FFieldSize);
  if written <> FFieldSize then
    raise Exception.CreateFmt('Written %d bytes instead of %d', [written, FFieldSize]);
end;

procedure TDBFFile.WriteHeader;
var
  written: integer;
begin
  if FFileStream.Seek(LongInt(0), soBeginning) < 0 then
    raise Exception.Create('DBFData seek error');

  // todo date modified ?
  written := FFileStream.Write(FHeader, FHeaderSize);
  if written <> FHeaderSize then
    raise Exception.CreateFmt('Written %d bytes instead of %d', [written, FHeaderSize]);
end;

function TDBFFile.VirtualContainsValue(const Value: TVirtualValue): boolean;
begin
  Result := not (VarIsNull(Value.Value) or VarIsEmpty(Value.Value) or (Value.ValueType = vrNull));
end;

function TDBFFile.GetIndexKeyData(const Value: TVirtualValue; FieldNo, IdxNo: integer): TBytes;
var
  fType: AnsiChar;
  i: integer;
  str: string;
  aStr: AnsiString;
  bcd: TBcd;
  n: TDBaseNumeric;
  dt: TDateTime;
  d: Double;
  i64: Int64;
begin
  Result := nil;
  fType := FIndexFile.GetIndexKeyType(IdxNo);
  case fType of
    // todo FoxPro CDX types
    DBF_TYPE_AUTOINC, DBF_TYPE_INTEGER: begin
      SetLength(Result, SizeOf(integer));
      if VirtualContainsValue(Value) then begin
        i := IntegerToDBase7Data(Value.Value);
        PInteger(@Result[0])^ := i;
      end;
    end;
    DBF_TYPE_CHAR: begin
      SetLength(Result, FLengths[FieldNo] + 1);
      FillChar(Result[0], FLengths[FieldNo], $20);
      if VirtualContainsValue(Value) then begin
        aStr := AnsiString(Value.Value);
        if LengthA(aStr) > 0 then
          Move(PAnsiChar(aStr)^, Result[0], LengthA(aStr));
      end;
    end;
    DBF_TYPE_NUMERIC: begin
      if FDBFFormat in [dfFoxPro2, dfVisualFoxPro] then begin
        // double with higher bit 1 (xor 1?), swapped?
        SetLength(Result, SizeOf(double));
        if VirtualContainsValue(Value) then begin
          d := DoubleToDBase7Data(Value.Value);
          PDouble(@Result[0])^ := d;
        end;
      end
      else begin
        SetLength(Result, SizeOf(TDBaseNumeric));
        if VirtualContainsValue(Value) then begin
          case Value.ValueType of
            vrNull:
              bcd := NullBcd;
            vrInteger:
              bcd := Int64ToBcd(Value.Value); // IntegerToBcd(Value.Value); - Range check error
            vrFloat:
              bcd := DoubleToBcd(Value.Value);
            vrString:
              bcd := StrToBcd(Value.Value);
          else
            raise Exception.CreateFmt('Wrong ValueType %d', [integer(Value.ValueType)]);
          end;
        end
        else
          bcd := NullBcd;
        n := TDBFIndexFile.BcdToDBaseNumeric(@bcd);
        Move(n, Result[0], SizeOf(TDBaseNumeric));
      end;
    end;
    DBF_TYPE_DATE: begin // string YYYY-MM-DD to string YYYYMMDD like 20021201
      SetLength(Result, SizeOf(double));
      if VirtualContainsValue(Value) then begin
        str := StringReplace(string(Value.Value), '-', '', [rfReplaceAll]);
        dt := EncodeDateTime(StrToInt(Copy(str, 1, 4)), StrToInt(Copy(str, 5, 2)), StrToInt(Copy(str, 7, 2)), 12, 0, 0, 0); // 12:00:00 of day must have!
        d := DateTimeToJulianDate(dt);
        Move(d, Result[0], SizeOf(double));
      end;
    end;
    DBF_TYPE_TIMESTAMP: begin
      SetLength(Result, SizeOf(Int64));
      if VirtualContainsValue(Value) then begin
        dt := TDateTime(Value.Value); // EncodeDateTime(2016, 5, 24, 17, 34, 46, 0); // todo!
        i64 := DateTimeToDBaseTimeStamp(dt);
        Move(i64, Result[0], SizeOf(Int64));
      end;
    end;
    DBF_TYPE_OLEBLOB: begin // Double field
      Assert(FDBFFormat = dfdBaseVII);
      SetLength(Result, SizeOf(double));
      if VirtualContainsValue(Value) then begin
        d := DoubleToDBase7Data(Value.Value);
        Move(d, Result[0], SizeOf(double));
      end;
    end;
    DBF_TYPE_CURRENCY, DBF_TYPE_FLOAT: begin
      Assert(FDBFFormat in [dfFoxPro2, dfVisualFoxPro]);
      SetLength(Result, SizeOf(double));
      if VirtualContainsValue(Value) then begin
        d := DoubleToDBase7Data(Value.Value);
        PDouble(@Result[0])^ := d;
      end;
    end;
  else
    raise Exception.CreateFmt('Unknown fType %d', [fType]);
  end;
end;

procedure TDBFFile.EditRecord(const Values: TVirtualValues);
var
  i, idxNo: integer;
  oldValue: TVirtualValue;
  fieldName: string;
  keyBuffer: TBytes;
begin
{$IFNDEF VER9P}
  keyBuffer := nil; // anti-warning
{$ENDIF}
  ReadRecord;
  for i := 0 to Length(Values) - 1 do begin
    oldValue.Value := GetFieldValue(i);
    case TVarData(oldValue.Value).VType of
      varEmpty, varNull:
        oldValue.ValueType := vrNull;
      varSmallint, varInteger, varShortInt,
      varByte, varWord, varLongWord,
      varInt64{$IFDEF VER12P}, varUInt64{$ENDIF}:
        oldValue.ValueType := vrInteger;
      varSingle, varDouble{$IFDEF WIN32_64}, varCurrency{$ENDIF}:
        oldValue.ValueType := vrFloat;
      varDate, // as string ?
      varOleStr, varString{$IFDEF VER12P}{$IFDEF VER16P}, varUStrArg{$ENDIF}, varUString{$ENDIF}:
        oldValue.ValueType := vrString;
    else
      oldValue.ValueType := vrNull; // ???
    end;

    SetFieldValue(i, Values[i].Value, Values[i].ValueType, False);
    // if indexed add to index
    case FIndexFileType of
      itMDX, itCDX: begin
        fieldName := GetFieldName(i);

        idxNo := FIndexFile.GetIndexNo(AnsiString(fieldName));
        // todo can be several by expression
        if idxNo >= 0 then begin
          keyBuffer := GetIndexKeyData(oldValue, i, idxNo);
          FIndexFile.Delete(idxNo, FCurrentRecNo, @keyBuffer[0]);
          keyBuffer := GetIndexKeyData(Values[i], i, idxNo);
          FIndexFile.Add(idxNo, FCurrentRecNo, @keyBuffer[0]);
        end;
      end;
    end;
  end;
  WriteRecord;
end;

procedure TDBFFile.InsertRecord(const Values: TVirtualValues);
var
  i, idxNo: integer;
  fieldName: string;
  keyBuffer: TBytes;
begin
{$IFDEF LOG_PACKETS}
  InsertRecordStartTick := GetTickCount;
{$ENDIF}
  //TestSearchDepth(1, 0, 16600);

{$IFNDEF VER9P}
  SetLength(keyBuffer, 0); // anti-warning
{$ENDIF}
  RecNo := GetRecordCount;
  FCurrentRecordBuffer[0] := DBF_RECORD_BEGIN; // SetRecordDeleted(False);
  for i := 0 to Length(Values) - 1 do begin
    SetFieldValue(i, Values[i].Value, Values[i].ValueType, True);
    // if indexed add to index
    case FIndexFileType of
      itMDX, itCDX: begin
        fieldName := GetFieldName(i);

        idxNo := FIndexFile.GetIndexNo(AnsiString(fieldName));
        // todo can be several by expression
        if idxNo >= 0 then begin
          keyBuffer := GetIndexKeyData(Values[i], i, idxNo);
          FIndexFile.Add(idxNo, FCurrentRecNo, @keyBuffer[0]);
        end;
      end;
    end;
  end;

  WriteRecord;
  FFileStream.Write(DBF_RECORD_EOF, 1);
  Inc(FHeader.DB3.numRecs);
  WriteHeader;

  //TestDuplicateIndexPath('C');
{$IFDEF LOG_PACKETS}
  InsertRecordTickCount := InsertRecordTickCount + GetTickCount - InsertRecordStartTick;
{$ENDIF}
end;

function TDBFFile.Active: boolean;
begin
  Result := FFileStream <> nil;
end;

function TDBFFile.Open: boolean;
var
  i, j, readed, offs: integer;
  fieldPtr: PDBFField;
  fType: AnsiChar;
  IndexNamesList: TStringList;
  constr: TDBFDBase7FieldProperties;
begin
  FFileName := IncludeTrailingPathDelimiter(FDatabase) + FTableName;
  Assert(FFileStream = nil);
  FFileStream := TFileStream.Create(FFileName, fmOpenReadWrite);
  Result := FFileStream <> nil;

  readed := FFileStream.Read(FHeader, SizeOf(TDBFHeader));
  if readed < SizeOf(TDBFHeader) then
    raise Exception.CreateFmt('Error: FileStream.Size %d, readed %d', [FFileStream.Size, readed]);

{$IFDEF LOG_PACKETS}
  AddToLog(Format('%s Ver %X (%d, 4-6: %X, 3: %d, 7: %d), YYMMDD %s, NumRec %d, DataOffset %.4X, NumBytesRec %X, Flags: %.2X, LandDrv %d', [
    FTableName,
    FHeader.DB3.version, FHeader.DB3.version and 3, (FHeader.DB3.version and $70) shr 4, (FHeader.DB3.version and 8) shr 3, (FHeader.DB3.version and $80) shr 7,
    DateTimeToStr(EncodeDate(FHeader.DB3.year + 1900, FHeader.DB3.month, FHeader.DB3.day)),
    FHeader.DB3.numRecs,
    FHeader.DB3.dataOffset,
    FHeader.DB3.recLen,
    FHeader.DB3.flags,
    FHeader.DB3.langDrv
    ]));
{$ENDIF}

  if (FHeader.DB3.version and $7F) = $75 then
    FDBFFormat := dfFoxPro2
  else if (FHeader.DB3.version and $F0) = $30 then
    FDBFFormat := dfVisualFoxPro
  else if (FHeader.DB3.version and $07) = 4 then
    FDBFFormat := dfdBaseVII
  else if (FHeader.DB3.version and DBF_DBASE4_DBT) <> 0 then
    FDBFFormat := dfdBaseIV
  else
    FDBFFormat := dfdBaseIII;

  if FDBFFormat = dfdBaseVII then begin
    FHeaderSize := SizeOf(TDBFDBase7Header);
    FFieldSize := $30; // SizeOf(TDBFDBase7Field);
    if FFileStream.Seek(LongInt(0), soBeginning) < 0 then
      raise Exception.Create('DBFData seek error');
    readed := FFileStream.Read(FHeader, FHeaderSize);
    if readed < FHeaderSize then
      raise Exception.CreateFmt('Error: FileStream.Size %d, readed %d', [FFileStream.Size, readed]);
  end
  else begin
    FHeaderSize := SizeOf(TDBFHeader);
    FFieldSize := $20; // SizeOf(TDBFField);
  end;
  FHasSqlTableFiles := (FHeader.DB3.version and DBF_HAS_SQLTABLE) <> 0;
  FHasDbtMemoFiles := ((FHeader.DB3.version and DBF_HAS_DBT) <> 0) or ((FDBFFormat = dfVisualFoxPro) and ((FHeader.DB3.flags and DBF_FLAG_HAS_MEMO) <> 0));
  Assert(FHeader.DB3.recLen > 0);
  SetLength(FCurrentRecordBuffer, FHeader.DB3.recLen);

  // if not FIsDBase7 then FFileStream.Seek(FHeaderSize, soFromBeginning);
  FFieldCount := 0;
  FFields := nil;
  FPropDataOffs := 0;
  while (FFileStream.Position + FFieldSize) <= FHeader.DB3.dataOffset do begin
    SetLength(FFields, Length(FFields) + FFieldSize);
    fieldPtr := @FFields[FFieldCount * FFieldSize];
    offs := FFileStream.Position;
    readed := FFileStream.Read(fieldPtr^, FFieldSize);
    if (readed > 0) and (PByte(fieldPtr)^ = DBF_SECTION_END) then begin // terminator
      FFileStream.Position := offs + 1;
      SetLength(FFields, Length(FFields) - FFieldSize);
      Break;
    end;

    if readed < FFieldSize then
      raise Exception.CreateFmt('error: readed %d', [readed]);

  {$IFDEF LOG_PACKETS}
    if FDBFFormat = dfdBaseVII then
      AddToLog(Format(
        '%d: name: %s, type: %s, len: %d, numDec: %d, flagMDX: %X',
        [FFieldCount, string(fieldPtr.DB7Name), string(fieldPtr.DB7FType), fieldPtr.DB7Len, fieldPtr.DB7NumDecimal, fieldPtr.DB7FlagMDX]))
    else
      AddToLog(Format(
        '%d: name: %s, type: %s, len: %d, numDec: %d, flagMDX: %X',
        [FFieldCount, string(fieldPtr.DB3Name), string(fieldPtr.DB3FType), fieldPtr.DB3Len, fieldPtr.DB3NumDecimal, fieldPtr.DB3FlagMDX]));
  {$ENDIF}
    Inc(FFieldCount);
  end;

  FConstraints := nil;
  if (FDBFFormat = dfdBaseVII) and (FFileStream.Position + SizeOf(TDBFDBase7FieldProperties) < FHeader.DB3.dataOffset) then begin
    Assert(FHeader.DB3.dataOffset - FFileStream.Position >= $200);
    FPropDataOffs := FFileStream.Position;
    // constraints: min, max, default, required
    readed := FFileStream.Read(constr, SizeOf(constr));
    if readed < SizeOf(constr) then
      raise Exception.CreateFmt('error: readed %d', [readed]);

    FFileStream.Position := FPropDataOffs + constr.StartOfStandardDescr;
    SetLength(FConstraints, constr.NumOfProps);
    for i := 0 to constr.NumOfProps - 1 do begin
      readed := FFileStream.Read(FConstraints[i], SizeOf(TDBFDBase7StandardDescriptor));
      if readed < SizeOf(TDBFDBase7StandardDescriptor) then
        raise Exception.CreateFmt('error: readed %d', [readed]);
    end;
  end;

  offs := 1; // zero offset reserved for "Deleted"
  SetLength(FOffsets, FFieldCount);
  SetLength(FLengths, FFieldCount);
  SetLength(FFieldNoToFieldMaskIndex, FFieldCount);
  FillChar(FFieldNoToFieldMaskIndex[0], FFieldCount, 0);

  for i := 0 to FFieldCount - 1 do begin
    fieldPtr := @FFields[i * FFieldSize];
    if FDBFFormat = dfVisualFoxPro then
      FOffsets[i] := fieldPtr.DB3Offset
    else
      FOffsets[i] := offs;
    if FDBFFormat = dfdBaseVII then begin
      FLengths[i] := fieldPtr.DB7Len;
      fType := fieldPtr.DB7FType;
    end
    else begin
      FLengths[i] := fieldPtr.DB3Len;
      fType := fieldPtr.DB3FType;
    end;

    case fType of
      DBF_TYPE_CHAR, DBF_TYPE_NUMERIC: begin
        Assert(FLengths[i] > 0);
      end;
      DBF_TYPE_CURRENCY:
        Assert(FLengths[i] = SizeOf(Currency));
      DBF_TYPE_FLOAT: begin
        Assert(FLengths[i] > 0);
      end;
      DBF_TYPE_DATE, DBF_TYPE_TIME, DBF_TYPE_TIMESTAMP: begin
        Assert(FLengths[i] = 8);
      end;
      DBF_TYPE_BINARY: begin
        // Binary: dBASE 5
        // Double: MS Visual FoxPro
        Assert(FLengths[i] > 0);
      end;
      DBF_TYPE_INTEGER:
        Assert(FLengths[i] = SizeOf(Integer));
      DBF_TYPE_LOGICAL:
        Assert(FLengths[i] = SizeOf(Byte));
      DBF_TYPE_MEMO: begin
        Assert(FLengths[i] > 0);
      end;
      DBF_TYPE_GENERAL: begin
        Assert(FLengths[i] > 0);
      end;
      DBF_TYPE_PICTURE: begin
        raise Exception.CreateFmt('Type %s not implemented yet', [fType]);
      end;
      DBF_TYPE_AUTOINC:
        Assert(FLengths[i] = SizeOf(Cardinal));
      //DBF_TYPE_DOUBLE:
      //  Assert(FFields[i].len = SizeOf(Double));
      DBF_TYPE_VARBINARY: begin
        // Varbinary: MS Visual FoxPro
        Assert(FLengths[i] > 0);
      end;
      DBF_TYPE_VARCHAR: begin
        // Varchar: MS Visual FoxPro
        Assert(FLengths[i] > 0);
      end;
      DBF_TYPE_BLOB, DBF_TYPE_OLEBLOB: begin
        // Blob: MS Visual FoxPro
        Assert(FLengths[i] > 0);
      end;
      DBF_TYPE_NULLFLAGS: begin
        Assert(FLengths[i] > 0);
      end;
    else
      raise Exception.CreateFmt('Unknown type %s', [fType]);
    end;
    offs := offs + FLengths[i];
  end;

  if FHasDbtMemoFiles then begin
    FMemo := TMemoFile.Create(FFileName, FDBFFormat);
    FMemo.Open;
  end;

  SetLength(FKeyFields, FFieldCount);
  // dBase 3 ndx, used only for fast search
  // dBase 4 has same version info except presence of DBF_FLAG_HAS_MDX
  if (FHeader.DB3.flags and DBF_FLAG_HAS_MDX) <> 0 then begin
    if FDBFFormat = dfVisualFoxPro then begin // dfFoxPro2?
      FIndexFileType := itCDX;
      FIndexFile := TCDXFile.Create(Copy(FFileName, 1, Length(FFileName) - 3) + 'CDX', Self);
      FIndexFile.Open;
      IndexNamesList := TStringList.Create;
      try
        FIndexFile.GetIndexFields(IndexNamesList);
        for i := 0 to IndexNamesList.Count - 1 do
          for j := 0 to FFieldCount - 1 do
            FKeyFields[j] := FKeyFields[j] or (UpperCase(IndexNamesList[i]) = UpperCase(GetFieldName(j)));
      finally
        IndexNamesList.Free;
      end;
    end
    else if FDBFFormat in [dfdBaseIV, dfdBaseVII] then begin
      FIndexFileType := itMDX;
      FIndexFile := TMDXFile.Create(Copy(FFileName, 1, Length(FFileName) - 3) + 'MDX', Self);
      FIndexFile.Open;
      IndexNamesList := TStringList.Create;
      try
        FIndexFile.GetIndexFields(IndexNamesList);
        for i := 0 to IndexNamesList.Count - 1 do begin
          for j := 0 to FFieldCount - 1 do
            FKeyFields[j] := FKeyFields[j] or (UpperCase(IndexNamesList[i]) = UpperCase(GetFieldName(j)));
        end;
      finally
        IndexNamesList.Free;
      end;
    end;
  end;
end;

procedure TDBFFile.Close;
begin
  FreeAndNil(FFileStream);
  FreeAndNil(FMemo);
  FreeAndNil(FIndexFile);
end;

function TDBFFile.EOF: boolean;
begin
  Result := FCurrentRecNo >= GetRecordCount;
end;

function TDBFFile.GetRecordDeleted: boolean;
begin
  Result := FCurrentRecordBuffer[0] = DBF_RECORD_DELETED;
end;

procedure TDBFFile.SetRecordDeleted(Value: boolean);
begin
  ReadRecord;
  if Value then
    FCurrentRecordBuffer[0] := DBF_RECORD_DELETED
  else
    FCurrentRecordBuffer[0] := DBF_RECORD_BEGIN;
  WriteRecord;
end;

procedure TDBFFile.CreateTable(const DBFFormat: TDBFFormat; const Members: TTableMembers);
var
  i, ftIdx, written: integer;
  year, month, day: Word;
  fieldPtr: PDBFField;
  aStr: AnsiString;
  defDriverName: AnsiString;
  hasMemo: boolean;
  buf: TBytes;
begin
  {CREATE TABLE | DBF TableName1 [NAME LongTableName] [FREE]
    [CODEPAGE = nCodePage]
    ( FieldName1 FieldType [( nFieldWidth [, nPrecision] )] [NULL | NOT NULL]
    [CHECK lExpression1 [ERROR cMessageText1]]
    [AUTOINC [NEXTVALUE NextValue [STEP StepValue]]] [DEFAULT eExpression1]
    [PRIMARY KEY | UNIQUE [COLLATE cCollateSequence]]
    [REFERENCES TableName2 [TAG TagName1]] [NOCPTRANS]
    [, FieldName2 ... ]
    [, PRIMARY KEY eExpression2 TAG TagName2 |, UNIQUE eExpression3 TAG TagName3
    [COLLATE cCollateSequence]]
    [, FOREIGN KEY eExpression4 TAG TagName4 [NODUP]
    [COLLATE cCollateSequence]
    REFERENCES TableName3 [TAG TagName5]] [, CHECK lExpression2 [ERROR cMessageText2]] )
    | FROM ARRAY ArrayName}

  {TODO:}
  // fill header
  FDBFFormat := dfdBaseVII; // Assert(DBFFormat = dfdBaseVII);
  FHeaderSize := SizeOf(TDBFDBase7Header);
  FillChar(FHeader, FHeaderSize, 0);
  FHeader.DB3.version := 4;
  // todo if indexes etc update version
  DecodeDate(Now, year, month, day);
  FHeader.DB3.year := year - 1900;
  FHeader.DB3.month := month;
  FHeader.DB3.day := day;
  FHeader.DB3.numRecs := 0;
  FHeader.DB3.dataOffset := $300; // todo after field's declarations
  FHeader.DB3.flags := 0;
  FHeader.DB3.langDrv := 0; // todo?
  FillChar(FHeader.langDrvName[0], Length(FHeader.langDrvName), 0);
  defDriverName := 'DBWINUS0';
  Move(PAnsiChar(defDriverName)^, FHeader.langDrvName[0], LengthA(defDriverName));

  FFileName := IncludeTrailingPathDelimiter(FDatabase) + FTableName + '.DBF';

  FFieldCount := Length(Members.Columns);
  FConstraints := nil;
  SetLength(FOffsets, FFieldCount);
  SetLength(FLengths, FFieldCount);
  SetLength(FFieldNoToFieldMaskIndex, FFieldCount);
  FillChar(FFieldNoToFieldMaskIndex[0], FFieldCount, 0);
  FKeyFields := nil;

  // field defs
  Assert(FFields = nil);
  FFieldSize := $30; // SizeOf(TDBFDBase7Field);
  SetLength(FFields, FFieldCount * FFieldSize);
  hasMemo := False;
  FHeader.DB3.recLen := 1;
  SetLength(buf, SizeOf(TDBFField) * FFieldCount + 2); // plus 0D properties(todo) 1A
  for i := 0 to FFieldCount - 1 do begin
    FOffsets[i] := FHeader.DB3.recLen;
    fieldPtr := @FFields[i * FFieldSize];
    //FillChar(fieldPtr^, SizeOf(TDBFField), 0);
    aStr := AnsiString(Members.Columns[i].Name);
    if Length(aStr) > Length(fieldPtr.DB7Name) then
      SetLengthA(aStr, Length(fieldPtr.DB7Name));
    if LengthA(aStr) > 0 then
      Move(PAnsiChar(aStr)^, fieldPtr.DB7Name[0], LengthA(aStr));

    // get DBF field type
    ftIdx := SqlTypeToDbfType.IndexOf(UpperCase(Members.Columns[i].DataType));
    if ftIdx < 0 then
      raise Exception.CreateFmt('Unknown field type %s', [Members.Columns[i].DataType]);
    fieldPtr.DB7FType := AnsiChar(SqlTypeToDbfType.Objects[ftIdx]);

    if not DbfAllowedFieldsDB7[Byte(fieldPtr.DB7FType)] then
      raise Exception.CreateFmt('Field type %s not allowed in dBaseVII', [Members.Columns[i].DataType]);
    if fieldPtr.DB7FType in [DBF_TYPE_MEMO, DBF_TYPE_GENERAL, DBF_TYPE_BINARY] then
    //  FHeader.DB3.flags := FHeader.DB3.flags or DBF_FLAG_HAS_MEMO;
      hasMemo := True;

    if Members.Columns[i].Length > 0 then
      fieldPtr.DB7Len := Byte(Members.Columns[i].Length)
    else if DbfFieldTypeToFieldLen[Byte(fieldPtr.DB7FType)] > 0 then
      fieldPtr.DB7Len := DbfFieldTypeToFieldLen[Byte(fieldPtr.DB7FType)]
    else
      raise Exception.CreateFmt('Unknown field length for field %s type %s', [Members.Columns[i].Name, Members.Columns[i].DataType]);
    Inc(FHeader.DB3.recLen, fieldPtr.DB7Len);

    if Members.Columns[i].Scale < 0 then
      fieldPtr.DB7NumDecimal := 0
    else
      fieldPtr.DB7NumDecimal := Members.Columns[i].Scale;

    if (Length(Members.Constraints) > i) and (Members.Constraints[i].ConstraintType = ctPrimaryKey) then begin
      FHeader.DB3.flags := FHeader.DB3.flags or DBF_FLAG_HAS_MDX;
      fieldPtr.DB7FlagMDX := DBF_FLAG_HAS_MDX;
    end
    else
      fieldPtr.DB7FlagMDX := 0;

    if Members.Columns[i].IsAutoincrement then // Next Autoincrement value, if the Field type is Autoincrement, 0x00 otherwise.
      fieldPtr.DB7AutoincNextValue := 1
    else
      fieldPtr.DB7AutoincNextValue := 0;

    Move(fieldPtr^, buf[i * SizeOf(TDBFField)], SizeOf(TDBFField));
  end;

  buf[Length(buf) - 2] := $0D;
  FPropDataOffs := FHeaderSize + Length(buf) - 1;
  // todo add constraints TDBFDBase7FieldProperties, array of TDBFDBase7StandardDescriptor
  buf[Length(buf) - 1] := $1A;
  // calculate and fix dataOffset
  FHeader.DB3.dataOffset := Word(FHeaderSize + Length(buf) - 1); // -1 byte, points to $1A DBF_RECORD_EOF

  Assert(FFileStream = nil);
  FFileStream := TFileStream.Create(FFileName, fmCreate);
  WriteHeader;
  written := FFileStream.Write(buf[0], Length(buf));
  if written <> Length(buf) then
    raise Exception.CreateFmt('Written %d bytes instead of %d', [written, Length(buf)]);

  if (FHeader.DB3.flags and DBF_FLAG_HAS_MDX) <> 0 then
    FIndexFile := TMDXFile.Create(Copy(FFileName, 1, Length(FFileName) - 3) + 'MDX', Self, true);
  if hasMemo then begin // (FHeader.DB3.flags and DBF_FLAG_HAS_MEMO) <> 0 then begin
    FHeader.DB3.version := FHeader.DB3.version or $88;
    FMemo := TMemoFile.Create(FFileName, FDBFFormat, True);
  end;
end;

procedure TDBFFile.DropTable;
var
  fName: string;

  procedure DoDelete(Ext: string);
  var
    s: string;
  {$IFNDEF FPC}
    LastError: Cardinal;
  {$ENDIF}  
  begin
    s := fName + Ext;
    if not SysUtils.DeleteFile(s) then begin
    {$IFNDEF FPC}
      LastError := GetLastError;
      if LastError <> 2 then // ERROR_FILE_NOT_FOUND
        raise Exception.CreateFmt('Cannot delete file, error "%s"', [SysErrorMessage(LastError)]);
    {$ELSE}
      raise Exception.Create('Cannot delete file');
    {$ENDIF}
    end;
  end;

begin
  fName := IncludeTrailingPathDelimiter(FDatabase) + FTableName;
  DoDelete('.DBF');
  DoDelete('.DBT');
  DoDelete('.FPT');
  DoDelete('.MDX');
  DoDelete('.CDX');
end;

procedure TDBFFile.PackTable(PackMemo, PackDbf: boolean);
begin
  {TODO:}
end;

procedure TDBFFile.ZapTable;
begin
  {TODO:}
end;

procedure TDBFFile.ReindexTable;
begin
  {TODO:}
end;

procedure TDBFFile.First;
begin
  if GetRecordCount > 0 then
    SetRecno(0)
  else
    SetRecno(-1);
end;

procedure TDBFFile.Next;
begin
  if not EOF then
    SetRecno(RecNo + 1);
end;

function TDBFFile.GetRecordCount: integer;
begin
  Result := FHeader.DB3.numRecs;
end;

procedure TDBFFile.SetRecordCount(Value: integer);
begin
  FHeader.DB3.numRecs := Value;
end;

function TDBFFile.GetField(FieldNo: integer): pointer;
begin
  Result := @FFields[FieldNo * FFieldSize];
end;

function TDBFFile.GetFieldIsKey(FieldNo: integer): boolean;
begin
  Result := FKeyFields[FieldNo];
end;

function TDBFFile.GetFieldNullMaskIsSet(FieldNo: integer): boolean;
var
  v: variant;
  MaskIdx: Byte;
begin
  Result := False;
  // bits applied only to fields with nullable flag, adjust
  if FNullMaskFieldIndex > 0 then begin
    v := GetFieldValue(FNullMaskFieldIndex);
    MaskIdx := FFieldNoToFieldMaskIndex[FieldNo];
    if not (VarIsNull(v) or VarIsEmpty(v)) and (MaskIdx > 0) then
      Result := (PByteArray(TVarData(v).VArray.Data)[(MaskIdx - 1) div 8] and (1 shl ((MaskIdx - 1) mod 8))) <> 0;
  end;
end;

function TDBFFile.GetFieldType(FieldNo: integer): AnsiChar;
begin
  if FDBFFormat = dfdBaseVII then
    Result := PDBFField(@FFields[FieldNo * FFieldSize]).DB7FType
  else
    Result := PDBFField(@FFields[FieldNo * FFieldSize]).DB3FType;
end;

function TDBFFile.GetFieldName(FieldNo: integer): string;
var
  fieldPtr: PDBFField;
begin
  fieldPtr := @FFields[FieldNo * FFieldSize];
  if DBFFormat = dfdBaseVII then
    Result := DB7NameToString(fieldPtr)
  else
    Result := DB3NameToString(fieldPtr);
end;

function TDBFFile.GetFieldNo(FieldName: string): integer;
var
  i: integer;
begin
  Result := -1;
  for i := 0 to GetFieldCount - 1 do
    if UpperCase(FieldName) = UpperCase(GetFieldName(i)) then begin
      Result := i;
      Break;
    end;
end;

function TDBFFile.GetFieldCount: integer;
begin
  Result := Length(FFields) div FFieldSize;
end;

function TDBFFile.GetFieldNull(FieldNo: integer): boolean;
var
  fType: AnsiChar;
  aStr: AnsiString;
begin
  Result := False;

  fType := GetFieldType(FieldNo);

  if FDBFFormat = dfVisualFoxPro then begin
    case fType of
      DBF_TYPE_VARBINARY, DBF_TYPE_VARCHAR:
        Result := Result and (FCurrentRecordBuffer[FOffsets[FieldNo] + FLengths[FieldNo] - 1] = 0);
      DBF_TYPE_NULLFLAGS:
        Result := False;
      DBF_TYPE_BINARY:
        Result := False;
      DBF_TYPE_MEMO, DBF_TYPE_GENERAL, DBF_TYPE_BLOB, DBF_TYPE_OLEBLOB: begin
        Assert(FLengths[FieldNo] = 4);
        Result := PInteger(@FCurrentRecordBuffer[FOffsets[FieldNo]])^ <= 0;
      end;
    else
      Result := GetFieldNullMaskIsSet(FieldNo);
    end;
  end
  else case fType of
    DBF_TYPE_CHAR: begin
      // FoxPro has both left to right and right to left (due to "binary" flag probably)
      // there can be leading spaces
      // Result := False;
      SetLengthA(aStr, FLengths[FieldNo]);
      Move(FCurrentRecordBuffer[FOffsets[FieldNo]], PAnsiChar(aStr)^, FLengths[FieldNo]);
      Result := TrimRight(string(aStr)) = '';
    end;
    DBF_TYPE_CURRENCY, DBF_TYPE_AUTOINC:
      Result := False;
    DBF_TYPE_TIME, DBF_TYPE_TIMESTAMP:
      Result := PInt64(@FCurrentRecordBuffer[FOffsets[FieldNo]])^ = 0;
    DBF_TYPE_NUMERIC, DBF_TYPE_FLOAT:
      Result := FCurrentRecordBuffer[FOffsets[FieldNo] + FLengths[FieldNo] - 1] = ANSI_SPACE;
    DBF_TYPE_INTEGER:
      Result := False; // Result := PInteger(@FCurrentRecordBuffer[FOffsets[FieldNo]])^ = 0;
    DBF_TYPE_DATE, DBF_TYPE_LOGICAL:
      Result := FCurrentRecordBuffer[FOffsets[FieldNo]] = ANSI_SPACE;
    DBF_TYPE_MEMO, DBF_TYPE_BINARY, DBF_TYPE_GENERAL, DBF_TYPE_BLOB, DBF_TYPE_OLEBLOB:
      if (FDBFFormat = dfdBaseVII) and (fType = DBF_TYPE_OLEBLOB) then
        Result := False
      else begin
        SetLengthA(aStr, FLengths[FieldNo]);
        Move(FCurrentRecordBuffer[FOffsets[FieldNo]], PAnsiChar(aStr)^, FLengths[FieldNo]);
        Result := Trim(string(aStr)) = '';
      end;
  else
    raise Exception.CreateFmt('Unknown type %s', [fType]);
  end;
end;

function TDBFFile.GetFieldValue(FieldNo: integer): variant;
var
  fType: AnsiChar;
  i, MemoIdx, len: integer;
  b: Byte;
  d: Double;
  i64: Int64;
  tsRec: TVFPTimeStamp;
  dt: TDateTime;
  aStr: AnsiString;
  str: string;
  Blob: TBlob;
  NullMaskIsSet: boolean;
begin
  Result := Unassigned;

  fType := GetFieldType(FieldNo);

  case fType of
    DBF_TYPE_CHAR: begin
      SetLengthA(aStr, FLengths[FieldNo]);
      Move(FCurrentRecordBuffer[FOffsets[FieldNo]], PAnsiChar(aStr)^, FLengths[FieldNo]);
      Result := TrimRight(string(aStr));
    end;
    DBF_TYPE_CURRENCY: begin
      // little-endian
      Result := PCurrency(@FCurrentRecordBuffer[FOffsets[FieldNo]])^;
    end;
    DBF_TYPE_NUMERIC, DBF_TYPE_FLOAT: begin
      SetLengthA(aStr, FLengths[FieldNo]);
      Move(FCurrentRecordBuffer[FOffsets[FieldNo]], PAnsiChar(aStr)^, FLengths[FieldNo]);
      str := Trim(StringReplace(string(aStr), '.', FormatSettings.DecimalSeparator, []));
      if str <> '' then
        Result := str;
    end;
    DBF_TYPE_DATE: begin // string YYYYMMDD like 20021201
      SetLengthA(aStr, 8);
      Move(FCurrentRecordBuffer[FOffsets[FieldNo]], PAnsiChar(aStr)^, 8);
      str := string(aStr);
      if Trim(str) <> '' then
        Result := EncodeDate(StrToInt(Copy(str, 1, 4)), StrToInt(Copy(str, 5, 2)), StrToInt(Copy(str, 7, 2)));
    end;
    DBF_TYPE_TIME: begin
      Move(FCurrentRecordBuffer[FOffsets[FieldNo]], tsRec, SizeOf(TVFPTimeStamp));
      d := tsRec.Date;
      if d <> 0 then begin
        dt := JulianDateToDateTime(d);
        dt := IncSecond(dt, Round(tsRec.Time / 1000)); // IncMilliSecond(dt, tsRec.Time); for some reason VFoxPro sometime fills milliseconds +/- 1
        Result := dt;
      end;
    end;
    DBF_TYPE_TIMESTAMP: begin
      Move(FCurrentRecordBuffer[FOffsets[FieldNo]], i64, SizeOf(TTimeStamp));
      Result := DBaseTimeStampToDateTime(i64);
    end;
    DBF_TYPE_INTEGER: begin
      i := PInteger(@FCurrentRecordBuffer[FOffsets[FieldNo]])^;
      if FDBFFormat = dfdBaseVII then
        Result := DBase7DataToInteger(i)
      else
        Result := i;
    end;
    DBF_TYPE_LOGICAL: begin
      b := FCurrentRecordBuffer[FOffsets[FieldNo]];
      if b = Byte(CHAR_TRUE) then
        Result := True
      else
      if b = Byte(CHAR_FALSE) then
        Result := False;
    end;
    DBF_TYPE_MEMO, DBF_TYPE_BINARY, DBF_TYPE_GENERAL, DBF_TYPE_BLOB, DBF_TYPE_OLEBLOB: begin
      // Binary: dBASE 5,  Double: MS Visual FoxPro
      if ((FDBFFormat = dfVisualFoxPro) and (fType = DBF_TYPE_BINARY)) or ((FDBFFormat = dfdBaseVII) and (fType = DBF_TYPE_OLEBLOB)) then begin
        Assert(FLengths[FieldNo] = 8);
        d := PDouble(@FCurrentRecordBuffer[FOffsets[FieldNo]])^;
        if FDBFFormat = dfdBaseVII then
          Result := DBase7DataToDouble(d)
        else
          Result := d;
      end
      else begin
        if FDBFFormat = dfVisualFoxPro then begin
          Assert(FLengths[FieldNo] = 4);
          Move(FCurrentRecordBuffer[FOffsets[FieldNo]], MemoIdx, FLengths[FieldNo]);
        end
        else begin
          SetLengthA(aStr, FLengths[FieldNo]);
          Move(FCurrentRecordBuffer[FOffsets[FieldNo]], PAnsiChar(aStr)^, FLengths[FieldNo]);
          str := Trim(string(aStr));
          if str <> '' then
            MemoIdx := StrToInt(str)
          else
            MemoIdx := 0;
        end;
        if MemoIdx > 0 then begin
          Blob := TBlob.Create;
          TVarData(Result).VType := varSharedObject;
          TVarData(Result).VPointer := Blob;
          FMemo.Read(Blob, MemoIdx);
        end;
      end;
    end;
    DBF_TYPE_PICTURE: begin
      raise Exception.CreateFmt('Type %s not implemented yet', [fType]);
    end;
    DBF_TYPE_AUTOINC: begin
      // big-endian
      Result := FastSwap(PCardinal(@FCurrentRecordBuffer[FOffsets[FieldNo]])^) and $7FFFFFFF;
    end;
    //DBF_TYPE_DOUBLE: begin
    //  Move(FCurrentRecordBuffer[FOffsets[FieldNo]], d, SizeOf(Double));
    //  Result := d;
    //end;
    DBF_TYPE_VARBINARY: begin
      Assert(FDBFFormat = dfVisualFoxPro);
      NullMaskIsSet := GetFieldNullMaskIsSet(FieldNo);
      if NullMaskIsSet then
        // filled by spaces to the end, last byte is length if null bit is set
        len := FCurrentRecordBuffer[FOffsets[FieldNo] + FLengths[FieldNo] - 1]
      else
        len := FLengths[FieldNo];
      Blob := TBlob.Create;
      TVarData(Result).VType := varSharedObject;
      TVarData(Result).VPointer := Blob;
      Blob.RollbackEnabled := False;
      try
        Blob.Write(0, len, @FCurrentRecordBuffer[FOffsets[FieldNo]]);
      finally
        Blob.RollbackEnabled := True;
      end;
    end;
    DBF_TYPE_VARCHAR: begin
      Assert(FDBFFormat = dfVisualFoxPro);
      NullMaskIsSet := GetFieldNullMaskIsSet(FieldNo);
      if NullMaskIsSet then
        // filled by spaces to the end, last byte is length if null bit is set
        len := FCurrentRecordBuffer[FOffsets[FieldNo] + FLengths[FieldNo] - 1]
      else
        len := FLengths[FieldNo];
      SetLengthA(aStr, len);
      Move(FCurrentRecordBuffer[FOffsets[FieldNo]], PAnsiChar(aStr)^, len);
      Result := string(aStr);
    end;
    DBF_TYPE_NULLFLAGS: begin
      Result := VarArrayCreate([0, FLengths[FieldNo] - 1], varByte);
      Move(FCurrentRecordBuffer[FOffsets[FieldNo]], TVarData(Result).VArray.Data^, FLengths[FieldNo]);
    end;
  else
    raise Exception.CreateFmt('Unknown type %s', [fType]);
  end;
end;

function TDBFFile.GetPropValue(PropIndex: integer): variant;
var
  fType: AnsiChar;
  i, propLen, readed: integer;
  oldOffs: Int64;
  b: Byte;
  d: Double;
  i64: Int64;
  aStr: AnsiString;
  str: string;
  buf: TBytes;
begin
  // dBaseVII+ only
  Assert(FDBFFormat = dfdBaseVII);
  Result := Unassigned;

  fType := DbfPropTypeToDbfType[FConstraints[PropIndex].FieldType];
  propLen := FConstraints[PropIndex].DataLength;
  Assert(propLen > 0);
  SetLength(buf, propLen);
  oldOffs := FFileStream.Position;
  try
    FFileStream.Position := FPropDataOffs + FConstraints[PropIndex].DataOffset;
    readed := FFileStream.Read(buf[0], propLen);
    if readed < propLen then
      raise Exception.CreateFmt('error: readed %d', [readed]);
  finally
    FFileStream.Position := oldOffs;
  end;

  case fType of
    DBF_TYPE_CHAR: begin
      SetLengthA(aStr, propLen);
      Move(buf[0], PAnsiChar(aStr)^, propLen);
      Result := TrimRight(string(aStr));
    end;
    DBF_TYPE_NUMERIC, DBF_TYPE_FLOAT: begin
      SetLengthA(aStr, propLen);
      Move(buf[0], PAnsiChar(aStr)^, propLen);
      str := Trim(StringReplace(string(aStr), '.', FormatSettings.DecimalSeparator, []));
      if str <> '' then
        Result := str;
    end;
    DBF_TYPE_DATE: begin // string YYYYMMDD like 20021201
      Assert(propLen = 8);
      SetLengthA(aStr, 8);
      Move(buf[0], PAnsiChar(aStr)^, 8);
      str := string(aStr);
      if Trim(str) <> '' then
        Result := EncodeDate(StrToInt(Copy(str, 1, 4)), StrToInt(Copy(str, 5, 2)), StrToInt(Copy(str, 7, 2)));
    end;
    DBF_TYPE_TIMESTAMP: begin
      Assert(propLen = SizeOf(TTimeStamp));
      Move(buf[0], i64, SizeOf(TTimeStamp));
      Result := DBaseTimeStampToDateTime(i64);
    end;
    DBF_TYPE_INTEGER: begin
      Assert(propLen = SizeOf(integer));
      i := PInteger(@buf[0])^;
      Assert(FDBFFormat = dfdBaseVII);
      Result := DBase7DataToInteger(i);
    end;
    DBF_TYPE_LOGICAL: begin
      b := buf[0];
      if b = Byte(CHAR_TRUE) then
        Result := True
      else
      if b = Byte(CHAR_FALSE) then
        Result := False;
    end;
    DBF_TYPE_MEMO, DBF_TYPE_BINARY, DBF_TYPE_GENERAL, DBF_TYPE_BLOB, DBF_TYPE_OLEBLOB: begin
      // Binary: dBASE 5,  Double: dBaseVII
      if fType = DBF_TYPE_OLEBLOB then begin
        Assert(propLen = 8);
        d := PDouble(@buf[0])^;
        Result := DBase7DataToDouble(d);
      end
      else
        raise Exception.CreateFmt('Not supported: types memo, binary, blob in props %s', [fType]);
    end;
    DBF_TYPE_AUTOINC: begin
      // big-endian
      Result := FastSwap(PCardinal(@buf[0])^) and $7FFFFFFF;
    end;
  else
    raise Exception.CreateFmt('Unknown type %s', [fType]);
  end;
end;

procedure TDBFFile.SetFieldValue(FieldNo: integer; const Value: variant; ValueType: TVirtualType; GenerateAutoInc: boolean);

  procedure SetFieldNullMask;
  var
    v: variant;
    mask, MaskIdx: Byte;
  begin
    if (FNullMaskFieldIndex > 0) and (FNullMaskFieldIndex <> FieldNo) then begin
      v := GetFieldValue(FNullMaskFieldIndex);
      MaskIdx := FFieldNoToFieldMaskIndex[FieldNo];
      if not (VarIsNull(v) or VarIsEmpty(v)) and (MaskIdx > 0) then begin
        mask := PByteArray(TVarData(v).VArray.Data)[(MaskIdx - 1) div 8];
        if ValueType = vrNull then
          mask := mask or (1 shl ((MaskIdx - 1) mod 8))
        else
          mask := mask and not(1 shl ((MaskIdx - 1) mod 8));
        PByteArray(TVarData(v).VArray.Data)[(MaskIdx - 1) div 8] := mask;
        SetFieldValue(FNullMaskFieldIndex, v, vrBlob, False); // actually array, but there is no such type
      end;
    end;
  end;

  procedure WriteMemoIndex(Idx: integer);
  var
    aStr: AnsiString;
  begin
    if FDBFFormat = dfVisualFoxPro then begin
      Assert(FLengths[FieldNo] = 4);
      PInteger(@FCurrentRecordBuffer[FOffsets[FieldNo]])^ := Idx;
    end
    else begin
      FillChar(FCurrentRecordBuffer[FOffsets[FieldNo]], FLengths[FieldNo], ANSI_SPACE);
      if Idx > 0 then begin
        aStr := AnsiString(IntToStr(Idx));
        Move(PAnsiChar(aStr)^, FCurrentRecordBuffer[FOffsets[FieldNo] + FLengths[FieldNo] - Length(aStr)], Length(aStr));
      end;
    end;
  end;

  function ContainsValue: boolean;
  begin
    Result := not (VarIsNull(Value) or VarIsEmpty(Value) or (ValueType = vrNull));
  end;

{$IFNDEF USE_TFORMATSETTINGS}
var
  OldDateSeparator, OldTimeSeparator: char;
  OldDateFormat, OldLongDateFormat, OldTimeFormat, OldLongTimeFormat: string;

  procedure SetSeparators;
  begin
    OldDateSeparator := DateSeparator;
    OldDateFormat := ShortDateFormat;
    OldLongDateFormat := LongDateFormat;
    OldTimeSeparator := TimeSeparator;
    OldTimeFormat := ShortTimeFormat;
    OldLongTimeFormat := LongTimeFormat;

    DateSeparator := '-';
    ShortDateFormat := 'yyyy-mm-dd';
    LongDateFormat := 'yyyy-mm-dd';
    TimeSeparator := ':';
    ShortTimeFormat := 'hh:mm:ss';
    LongTimeFormat := 'hh:mm:ss';
  end;

  procedure RestoreSeparators;
  begin
    DateSeparator := OldDateSeparator;
    ShortDateFormat := OldDateFormat;
    LongDateFormat := OldLongDateFormat;
    TimeSeparator := OldTimeSeparator;
    ShortTimeFormat := OldTimeFormat;
    LongTimeFormat := OldLongTimeFormat;
  end;
{$ENDIF}

  function InternalStrToDateTime(const S: string): TDateTime;
  begin
  {$IFDEF USE_TFORMATSETTINGS}
  {$IFNDEF FPC}
    Result := StrToDateTimeDef(S, 0, FDateTimeFormatSettings);
  {$ELSE}
    if not TryStrToDateTime(S, Result, FDateTimeFormatSettings) then
      Result := 0;
  {$ENDIF}
  {$ELSE}
    SetSeparators;
    try
      Result := StrToDateTimeDef(S, 0);
    finally
      RestoreSeparators;
    end;
  {$ENDIF}
  end;

var
  fieldPtr: PDBFField;
  i, MemoIdx, len, prec: integer;
  fType: AnsiChar;
  b: Byte;
  d: Double;
  c: Currency;
  tsRec: TVFPTimeStamp;
  dt: TDateTime;
  i64: Int64;
  aStr: AnsiString;
  v: variant;
  Blob: TBlob;
  buf1, buf2: TBytes;
  equal: boolean;
begin
{$IFNDEF VER9P}
  buf1 := nil; // anti-warning
  buf2 := nil; // anti-warning
{$ENDIF}

  if FDBFFormat = dfVisualFoxPro then
    SetFieldNullMask;

  fieldPtr := @FFields[FieldNo * FFieldSize];
  if FDBFFormat = dfdBaseVII then
    fType := fieldPtr.DB7FType
  else
    fType := fieldPtr.DB3FType;

  case fType of
    DBF_TYPE_CHAR: begin
      FillChar(FCurrentRecordBuffer[FOffsets[FieldNo]], FLengths[FieldNo], ANSI_SPACE);
      if ContainsValue then begin
        aStr := AnsiString(Value);
        // with binary flag right alignment?
        Move(PAnsiChar(aStr)^, FCurrentRecordBuffer[FOffsets[FieldNo]], Length(aStr));
      end;
    end;
    DBF_TYPE_CURRENCY: begin
      // little-endian
      if ContainsValue then
        c := Value
      else
        c := 0;
      Move(c, FCurrentRecordBuffer[FOffsets[FieldNo]], SizeOf(Currency));
    end;
    DBF_TYPE_NUMERIC, DBF_TYPE_FLOAT: begin
      FillChar(FCurrentRecordBuffer[FOffsets[FieldNo]], FLengths[FieldNo], ANSI_SPACE);
      if ContainsValue then begin
        aStr := AnsiString(Trim(Value));
        d := StrToFloat(string(aStr));
        // with exponent string is up to 4 digits longer
        // 7 or less for values of type Single, 15 or less for values of type Double, and 18 or less for values of type Extended
        prec := FLengths[FieldNo];
        if prec > 15 then
          prec := 15;
        // it seems fixes abnormal FloatToStrF with precision 20
        if FDBFFormat = dfdBaseVII then
          aStr := AnsiString(FloatToStrF(d, ffGeneral, prec, fieldPtr.DB7NumDecimal))
        else
          aStr := AnsiString(FloatToStrF(d, ffGeneral, prec, fieldPtr.DB3NumDecimal));
        len := Length(aStr);
        if len > FLengths[FieldNo] then
          raise Exception.CreateFmt('Value %s length %d exceeds field %d length %d', [string(aStr), len, FieldNo, FLengths[FieldNo]]);
        Move(PAnsiChar(aStr)^, FCurrentRecordBuffer[FOffsets[FieldNo] + FLengths[FieldNo] - len], len);
      end;
    end;
    DBF_TYPE_DATE: begin // string YYYY-MM-DD to string YYYYMMDD like 20021201
      if ContainsValue then begin
        aStr := AnsiString(StringReplace(string(Value), '-', '', [rfReplaceAll]));
        Move(PAnsiChar(aStr)^, FCurrentRecordBuffer[FOffsets[FieldNo]], 8);
      end
      else
        FillChar(FCurrentRecordBuffer[FOffsets[FieldNo]], 8, ANSI_SPACE);
    end;
    DBF_TYPE_TIME: begin
      if ContainsValue then begin
        dt := InternalStrToDateTime(Value);
        dt := DateTimeToJulianDate(dt);
        tsRec.Date := Trunc(dt);
        tsRec.Time := MillisecondOfTheDay(dt);
      end
      else
        FillChar(tsRec, SizeOf(tsRec), 0);
      Move(tsRec, FCurrentRecordBuffer[FOffsets[FieldNo]], SizeOf(TVFPTimeStamp));
    end;
    DBF_TYPE_TIMESTAMP: begin
      i64 := 0;
      if ContainsValue then begin
        dt := InternalStrToDateTime(Value);
        i64 := DateTimeToDBaseTimeStamp(dt);
      end;
      Move(i64, FCurrentRecordBuffer[FOffsets[FieldNo]], SizeOf(TTimeStamp));
    end;
    DBF_TYPE_INTEGER: begin
      if (FDBFFormat = dfVisualFoxPro) and ((fieldPtr.FPFlags and DBF_FIELDFLAG_AUTOINC) <> 0) then begin
        if GenerateAutoInc then begin
          i := fieldPtr.FPAutoincNextValue;
          fieldPtr.FPAutoincNextValue := i + fieldPtr.FPAutoincStepValue;
          Move(i, FCurrentRecordBuffer[FOffsets[FieldNo]], SizeOf(Integer));
          WriteField(FieldNo);
        end;
      end
      else begin
        if ContainsValue then begin
          i := Value;
          if FDBFFormat = dfdBaseVII then
            i := IntegerToDBase7Data(i);
        end
        else
          i := 0;
        Move(i, FCurrentRecordBuffer[FOffsets[FieldNo]], SizeOf(Integer));
      end;
    end;
    DBF_TYPE_LOGICAL: begin
      if not ContainsValue then
        b := ANSI_SPACE
      else if boolean(Value) then
        b := Byte(CHAR_TRUE)
      else
        b := Byte(CHAR_FALSE);
      FCurrentRecordBuffer[FOffsets[FieldNo]] := b;
    end;
    DBF_TYPE_MEMO, DBF_TYPE_BINARY, DBF_TYPE_GENERAL, DBF_TYPE_BLOB, DBF_TYPE_OLEBLOB: begin
      if ((FDBFFormat = dfVisualFoxPro) and (fType = DBF_TYPE_BINARY)) or ((FDBFFormat = dfdBaseVII) and (fType = DBF_TYPE_OLEBLOB))  then begin
        Assert(FLengths[FieldNo] = 8);
        if ContainsValue then begin
          d := Value;
          if FDBFFormat = dfdBaseVII then
            d := DoubleToDBase7Data(d);
        end
        else
          d := 0;
        PDouble(@FCurrentRecordBuffer[FOffsets[FieldNo]])^ := d;
      end
      else if not ContainsValue then
        WriteMemoIndex(0)
      else begin
        Blob := nil;
        if not GetFieldNull(FieldNo) then begin
          v := GetFieldValue(FieldNo);
          Blob := TVarData(v).VPointer;
          equal :=  Blob.Size = GetVirtualTypeSize(Value, ValueType);
          if equal and (Blob.Size > 0) then begin
            buf1 := Blob.AsBytes;
            buf2 := GetVirtualTypeAsBytes(Value, ValueType);
            //Assert(Length(buf1) > 0, 'suppose to be same size and not empty');
            equal := CompareMem(@buf1[0], @buf2[0], Length(buf1));
          end;
        end
        else
          equal := VarIsNull(Value) or VarIsEmpty(Value);

        if not equal then begin
          MemoIdx := FMemo.Write(Value, ValueType);
          WriteMemoIndex(MemoIdx);
        end;
        Blob.Free;
      end;
    end;
    DBF_TYPE_PICTURE: begin
      raise Exception.CreateFmt('Type %s not implemented yet', [fType]);
    end;
    DBF_TYPE_AUTOINC: begin
      if GenerateAutoInc then begin
        i := fieldPtr.DB7AutoincNextValue;
        // little-endian
        fieldPtr.DB7AutoincNextValue := i + 1;
        // big-endian
        i := FastSwap(i) or $80;
        Move(i, FCurrentRecordBuffer[FOffsets[FieldNo]], SizeOf(Integer));
        WriteField(FieldNo);
      end;
    end;
    //DBF_TYPE_DOUBLE: begin
    //  Move(FCurrentRecordBuffer[FOffsets[FieldNo]], d, SizeOf(Double));
    //  Result := d;
    //end;
    DBF_TYPE_VARBINARY: begin
      // todo len for varbinary suppose to be in first bytes
      raise Exception.CreateFmt('Type %s not implemented yet', [fType]);
    end;
    DBF_TYPE_VARCHAR: begin
      // Varchar: MS Visual FoxPro
      raise Exception.CreateFmt('Type %s not implemented yet', [fType]);
    end;
    DBF_TYPE_NULLFLAGS: begin
      if ContainsValue then begin
        Assert(TVarData(Value).VType = varArray + varByte);
        Assert(TVarData(Value).VArray.Bounds[0].ElementCount = FLengths[FieldNo]);
        Move(TVarData(Value).VArray.Data^, FCurrentRecordBuffer[FOffsets[FieldNo]], FLengths[FieldNo]);
      end;
    end;
  else
    raise Exception.CreateFmt('Unknown type %s', [fType]);
  end;
end;

function TDBFFile.TestSearchDepth(FieldNo, First, Last: integer): integer;
var
  i, idxNo: integer;
  checkingIdxExpr: AnsiString;
  checkingIdxType: AnsiChar;
  keyBuffer: TBytes;
  FirstEntry: PDBFLinkedListEntry;
  dt: TDateTime;
  Value: TVirtualValue;
  found: boolean;
{$IFDEF LOG_PACKETS}
  recNo: integer;
{$ENDIF}
begin
{$IFNDEF VER9P}
  keyBuffer := nil; // anti-warning
{$ENDIF}

  Result := 0;
  Assert(FIndexFileType = itMDX);

  checkingIdxExpr := AnsiString(GetFieldName(FieldNo));
  checkingIdxType := GetFieldType(FieldNo);

  idxNo := FIndexFile.GetIndexNo(checkingIdxExpr);

  for i := First to Last{16386} do begin
    case checkingIdxType of
      DBF_TYPE_AUTOINC, DBF_TYPE_INTEGER: begin
        Value.Value := i;
        Value.ValueType := vrInteger;
      end;
      DBF_TYPE_CHAR: begin
        Value.Value := 'C' + IntToStr(i);
        Value.ValueType := vrString;
      end;
      DBF_TYPE_NUMERIC: begin
        Value.Value := i;
        Value.ValueType := vrFloat;
      end;
      DBF_TYPE_DATE: begin
        dt := EncodeDateTime(2016, 5, {19} 23, 12, 0, 0, 0); // 12:00:00 of day must have!
        dt := IncDay(dt, i);
        Value.Value := dt;
        Value.ValueType := vrFloat;
      end;
      DBF_TYPE_TIMESTAMP: begin
        dt := EncodeDateTime(2016, 5, 24, 17, 34, 46, 0);
        dt := IncDay(dt, i);
        Value.Value := dt;
        Value.ValueType := vrFloat;
      end;
      DBF_TYPE_OLEBLOB: begin // Double field
        Value.Value := i;
        Value.ValueType := vrFloat;
      end;
    end;
    keyBuffer := GetIndexKeyData(Value, FieldNo, idxNo);

    case FIndexFileType of
      itMDX: begin
        FirstEntry := FIndexFile.Find(nil, 0, idxNo, @keyBuffer[0], found);
        Result := FIndexFile.LinkedListDepth(FirstEntry);
      {$IFDEF LOG_PACKETS}
        recNo := FirstEntry.EntryNo;
        AddToLog(Format('%d '#9'found: %d '#9'depth: %d '#9'recNo: %d', [i, integer(found), Result, recNo]));
      {$ENDIF}
        FIndexFile.FreeLinkedList(FirstEntry);
      end;
      itCDX:
        ;
    end;
  end;
end;

procedure TDBFFile.TestDuplicateIndexPath(IdxName: string);
var
  i, idxNo: integer;
  FirstEntry, LastEntry, temp: PDBFLinkedListEntry;
  list: TList;
{$IFDEF LOG_PACKETS}
  s: string;
{$ENDIF}
begin
  case FIndexFileType of
    itMDX, itCDX: begin
      idxNo := FIndexFile.GetIndexNo(AnsiString(IdxName));
      if idxNo >= 0 then begin
        list := TList.Create;
        FirstEntry := FIndexFile.GetLeftmostEntry(idxNo);
        LastEntry := FIndexFile.GetRightmostEntry(idxNo);
        FIndexFile.CheckPathByEntries(FirstEntry, LastEntry, idxNo, list);
        FIndexFile.FreeLinkedList(FirstEntry);
        FIndexFile.FreeLinkedList(LastEntry);
        Assert(list.Count = 0); // todo as check somehow?
        for i := 0 to list.Count - 1 do begin
          temp := list[i];
        {$IFDEF LOG_PACKETS}
          temp := FIndexFile.LinkedListRoot(temp);
          s := '';
          while True do begin
            s := s + Format('B: %.2X, E: %d', [temp.BlockNo, temp.EntryNo]) + #9;
            if temp.Child <> nil then
              temp := temp.Child
            else
              Break;
          end;
          AddToLog(s);
        {$ENDIF}
          FIndexFile.FreeLinkedList(PDBFLinkedListEntry(temp));
        end;
        list.Free;
      end;
    end;
  end;
end;


{ TDBFData }

constructor TDBFData.Create(const Database, TableName: string);
begin
  inherited Create;

  FUseIndexedSearch := True; // False; // CDX not completely implemented yet, MDX has bug to fix
  FFile := TDBFFile.Create(Database, TableName);
end;

destructor TDBFData.Destroy;
begin
  FFile.Free;

  inherited;
end;

function TDBFData.GetNextRecord(const Filter: TVirtualConstraints): boolean;

  function ExistsInSecondaryLists(RecNo: integer): boolean;
  var
    i: integer;
  begin
    Result := True;
    // acts like "AND" for several filters
    for i := 1 to Length(FIndexedSearchRecNoLists) - 1 do
      if FIndexedSearchRecNoLists[i].Valid and (FIndexedSearchRecNoLists[i].List.IndexOf(pointer(NativeUInt(RecNo))) < 0) then begin
        Result := False;
        Break;
      end;
  end;

var
  idxNo: integer;
  keyBuffer: TBytes;
  idx: TDBFIndexFile;

  procedure FillEqual(ListIndex: integer);
  var
    FirstEntry, LastEntry: PDBFLinkedListEntry;
    isFound: boolean;
  begin
    FirstEntry := idx.FindFirstEntry(idxNo, @keyBuffer[0], isFound);
    try
      if isFound then begin
        LastEntry := idx.GetEqualRightEntry(FirstEntry, idxNo, @keyBuffer[0], isFound);
        try
          idx.FillListByEntries(FirstEntry, LastEntry, idxNo, FIndexedSearchRecNoLists[ListIndex].List);
        finally
          idx.FreeLinkedList(LastEntry);
        end;
      end;
    finally
      idx.FreeLinkedList(FirstEntry);
    end;
  end;

  procedure FillMoreAsc(ListIndex: integer);
  var
    FirstEntry, LastEntry: PDBFLinkedListEntry;
    isFound: boolean;
  begin
    FirstEntry := idx.FindLastEntry(idxNo, @keyBuffer[0], isFound);
    try
      if isFound then
        idx.IncEntryNo(FirstEntry, idxNo);
      LastEntry := idx.GetRightmostEntry(idxNo);
      try
        idx.FillListByEntries(FirstEntry, LastEntry, idxNo, FIndexedSearchRecNoLists[ListIndex].List);
      finally
        idx.FreeLinkedList(LastEntry);
      end;
    finally
      idx.FreeLinkedList(FirstEntry);
    end;
  end;

  procedure FillMoreDesc(ListIndex: integer);
  var
    FirstEntry, LastEntry: PDBFLinkedListEntry;
    isFound: boolean;
  begin
    FirstEntry := idx.GetLeftmostEntry(idxNo);
    try
      LastEntry := idx.FindFirstEntry(idxNo, @keyBuffer[0], isFound);
      try
        if isFound then
          idx.DecEntryNo(LastEntry, idxNo);
        idx.FillListByEntries(FirstEntry, LastEntry, idxNo, FIndexedSearchRecNoLists[ListIndex].List);
      finally
        idx.FreeLinkedList(LastEntry);
      end;
    finally
      idx.FreeLinkedList(FirstEntry);
    end;
  end;

  procedure FillLessAsc(ListIndex: integer);
  var
    FirstEntry, LastEntry: PDBFLinkedListEntry;
    isFound: boolean;
  begin
    FirstEntry := idx.GetLeftmostEntry(idxNo);
    try
      LastEntry := idx.FindFirstEntry(idxNo, @keyBuffer[0], isFound);
      try
        if isFound then
          idx.DecEntryNo(LastEntry, idxNo);
        idx.FillListByEntries(FirstEntry, LastEntry, idxNo, FIndexedSearchRecNoLists[ListIndex].List);
      finally
        idx.FreeLinkedList(LastEntry);
      end;
    finally
      idx.FreeLinkedList(FirstEntry);
    end;
  end;

  procedure FillLessDesc(ListIndex: integer);
  var
    FirstEntry, LastEntry: PDBFLinkedListEntry;
    isFound: boolean;
  begin
    FirstEntry := idx.FindLastEntry(idxNo, @keyBuffer[0], isFound);
    try
      if isFound then
        idx.IncEntryNo(FirstEntry, idxNo);
      LastEntry := idx.GetRightmostEntry(idxNo);
      try
        idx.FillListByEntries(FirstEntry, LastEntry, idxNo, FIndexedSearchRecNoLists[ListIndex].List);
      finally
        idx.FreeLinkedList(LastEntry);
      end;
    finally
      idx.FreeLinkedList(FirstEntry);
    end;
  end;

var
  i, recNo, firstValidKey: integer;
  validKeysFound: boolean;
begin
  // TExpressionType in MemData:
  //TExpressionType = (ntEqual, ntMore, ntLess, ntMoreEqual, ntLessEqual, ntNoEqual,
  //  ntAnd, ntOr, ntNot, ntField, ntValue, ntTrue, ntFalse, ntLike, ntNotLike, ntIn, ntNotIn, ntLower, ntUpper, ntBetween, ntNotBetween,
  //  // for TVirtualQuery
  //  ntMatch, ntGlob, ntRegExp);

  Result := True;

  if FUseIndexedSearch then begin
    SetLength(keyBuffer, 0);
    validKeysFound := False;
    firstValidKey := -1;

    if (Length(Filter) > 0) and (FFile.FIndexFile <> nil) then begin
      if not FIndexedSearchInitialized then begin
        FIndexedSearchIndex := 0;
        SetLength(FIndexedSearchRecNoLists, Length(Filter));
        for i := 0 to High(Filter) do begin
          FIndexedSearchRecNoLists[i].List := TList.Create;
          if FFile.VirtualContainsValue(Filter[i].Value) then begin
            // todo: get TIntegerList of RecNo by expression
            case FFile.FIndexFileType of
              itMDX, itCDX: begin
                idx := FFile.FIndexFile;
                idxNo := idx.GetIndexNo(AnsiString(FFields[Filter[i].FieldIndex].Name));
                FIndexedSearchRecNoLists[i].Valid := idxNo >= 0;
                validKeysFound := validKeysFound or FIndexedSearchRecNoLists[i].Valid;
                if FIndexedSearchRecNoLists[i].Valid then begin
                  if firstValidKey < 0 then
                    firstValidKey := i;
                  keyBuffer := FFile.GetIndexKeyData(Filter[i].Value, Filter[i].FieldIndex, idxNo);
                  if Length(keyBuffer) > 0 then begin
                    // below on the left, equal from while key equal, above after that
                    case Filter[i].Operation of
                      ntEqual:
                        FillEqual(i);
                      ntMore:
                        if not idx.GetIndexIsDescending(idxNo) then
                          FillMoreAsc(i)
                        else
                          FillMoreDesc(i);
                      ntLess:
                        if not idx.GetIndexIsDescending(idxNo) then
                          FillLessAsc(i)
                        else
                          FillLessDesc(i);
                      ntMoreEqual:
                        if not idx.GetIndexIsDescending(idxNo) then begin
                          FillEqual(i);
                          FillMoreAsc(i);
                        end
                        else begin
                          FillMoreDesc(i);
                          FillEqual(i);
                        end;
                      ntLessEqual:
                        if not idx.GetIndexIsDescending(idxNo) then begin
                          FillLessAsc(i);
                          FillEqual(i);
                        end
                        else begin
                          FillEqual(i);
                          FillLessDesc(i);
                        end;
                      ntNoEqual:
                        if not idx.GetIndexIsDescending(idxNo) then begin
                          FillLessAsc(i);
                          FillMoreAsc(i);
                        end
                        else begin
                          FillMoreDesc(i);
                          FillLessDesc(i);
                        end;
                    else
                      raise Exception.CreateFmt('Unknown operation %d', [Ord(Filter[i].Operation)]);
                    end;
                  end;
                end;
              end;
            else
              FIndexedSearchRecNoLists[i].Valid := False;
            end;
          end;
        end;

        FIndexedSearchInitialized := True;
      end;

      if FIndexedSearchInitialized and validKeysFound and (firstValidKey >= 0) then begin
        while True do begin
          // if there is no applicable indexes then "repeat" below
          // else ReadRecord that meets all requiremets and exit
          if FIndexedSearchIndex >= FIndexedSearchRecNoLists[firstValidKey].List.Count then begin
            Result := False;
            ClearSearchLists;
            Break;
          end
          else begin
            // index file RecNo 1 based
            recNo := integer(NativeUInt(FIndexedSearchRecNoLists[firstValidKey].List[FIndexedSearchIndex]));
            FFile.SetRecno(recNo - 1);
            Inc(FIndexedSearchIndex);
            FFile.ReadRecord;

            if FFile.RecordDeleted or (Length(FIndexedSearchRecNoLists) > 1) and not ExistsInSecondaryLists(recNo) or OmitRecord(Filter) then
              Continue
            else
              Break;
          end;
        end;
        Exit;
      end;
    end;
  end;

  repeat
    FFile.Next;

    if FFile.EOF then begin
      Result := False;
      Break;
    end;

    if not FFile.ReadRecord then
      Break;

    if FFile.RecordDeleted or OmitRecord(Filter) then
      Continue
    else
      Break;
  until False;
end;

procedure TDBFData.InternalGetNextRecord;
begin
  // do nothing
end;

function TDBFData.InternalEof: boolean;
begin
  Result := True;
end;

function TDBFData.InternalCompareFieldValue(FieldNo: integer;
  Operation: TExpressionType; const Value: variant): boolean;
var
  temp, v: variant;

  function VarCompare: boolean;
  var
    rl: TVariantRelationship;
  begin
    case Operation of
      ntEqual:
        Result := VarCompareValue(temp, v) = vrEqual;
      ntMore:
        Result := VarCompareValue(temp, v) = vrGreaterThan;
      ntLess:
        Result := VarCompareValue(temp, v) = vrLessThan;
      ntMoreEqual: begin
        rl := VarCompareValue(temp, v);
        Result := (rl = vrGreaterThan) or (rl = vrEqual);
      end;
      ntLessEqual: begin
        rl := VarCompareValue(temp, v);
        Result := (rl = vrLessThan) or (rl = vrEqual);
      end;
      ntNoEqual:
        Result := VarCompareValue(temp, v) = vrNotEqual;
    else
      Result := False;
    end;
  end;

  function ResultByOperation(Operation: TExpressionType; CompareResult: integer): boolean;
  begin
    case Operation of
      ntEqual: Result := CompareResult = 0;
      ntMore: Result := CompareResult = 1;
      ntLess: Result := CompareResult = -1;
      ntMoreEqual: Result := CompareResult >= 0;
      ntLessEqual: Result := CompareResult <= 0;
      ntNoEqual: Result := CompareResult <> 0;
    else
      Result := False;
    end;
  end;

var
  SingleField, SingleValue: single;
  FloatField, FloatValue: double;
  CompareResult: integer;
begin
  if FFile.GetFieldNull(FieldNo) then
    temp := Null
  else
    temp := FFile.GetFieldValue(FieldNo);

  if VarIsEmpty(Value) {or VarIsNull(Value)} then
    v := Null
  else
    v := Value;

  case FFields[FieldNo].DataType of
    dtSingle: begin
      SingleField := temp;
      SingleValue := v;
      CompareResult := Math.CompareValue(SingleField, SingleValue);
      Result := ResultByOperation(Operation, CompareResult);
    end;
    dtFloat,
    dtExtended: begin
      FloatField := temp;
      FloatValue := v;
      CompareResult := Math.CompareValue(FloatField, FloatValue);
      Result := ResultByOperation(Operation, CompareResult);
    end;
    dtFixedChar: begin
      if (FFile.DBFFormat <> dfVisualFoxPro) and ((VarIsNull(temp) or (AnsiString(temp) = '')) and (VarIsNull(v) or (AnsiString(v) = ''))) then begin
        CompareResult := 0;
        Result := ResultByOperation(Operation, CompareResult);
      end
      else
        Result := VarCompare;
    end;
  else
    Result := VarCompare;
  end;
end;

function TDBFData.Active: boolean;
begin
  Result := FFile.Active;
end;

procedure TDBFData.DescribeFields(const SpecificTypes: TSpecificTypes);
var
  fieldPtr: PDBFField;
  i, j, idxCount: integer;
  flags: Byte;
  dbfType: Word;
  v: variant;
begin
  if not FFile.Active then
    FFile.Open;

  inherited;

  SetLength(FFields, FFile.FieldCount);
  idxCount := 1;

  for i := 0 to FFile.GetFieldCount - 1 do begin
    fieldPtr := @FFile.FFields[i * FFile.FFieldSize];

    flags := 0;
    FFields[i].Name := FFile.GetFieldName(i);
    if FFile.DBFFormat = dfdBaseVII then
      dbfType := Dbf7CharTypeToDbfType[Byte(fieldPtr.DB7FType)]
    else if FFile.DBFFormat = dfVisualFoxPro then begin
      dbfType := FoxProCharTypeToDbfType[Byte(fieldPtr.DB3FType)];
      flags := fieldPtr.FPFlags;
    end
    else
      dbfType := DbfCharTypeToDbfType[Byte(fieldPtr.DB3FType)];

    // FoxPro autoincrement integer with flag
    if (FFile.DBFFormat = dfVisualFoxPro) and ((flags and DBF_FIELDFLAG_AUTOINC) <> 0) then
      dbfType := dbfAutoincrement;

    if FFile.DBFFormat = dfdBaseVII then begin
      FFields[i].Length := fieldPtr.DB7Len;
      FFields[i].Scale := fieldPtr.DB7NumDecimal;
    end
    else begin
      FFields[i].Length := fieldPtr.DB3Len;
      FFields[i].Scale := fieldPtr.DB3NumDecimal;
    end;

    case dbfType of
      dbfChar:  // Character/(binary)
        FFields[i].DataType := dtFixedChar;
      dbfCurrency:  // Currency
        FFields[i].DataType := dtCurrency;
      dbfNumeric: begin
        if FFields[i].Scale = 0 then begin
          if FFields[i].Length <= 9 then
            FFields[i].DataType := dtInteger
          else
            FFields[i].DataType := dtInt64;
        end
        else
          FFields[i].DataType := dtFloat; // Numeric
      end;
      dbfFloat:
        FFields[i].DataType := dtSingle; // Float
      dbfDate:
        FFields[i].DataType := dtDate; // Date
      dbfTime:
        FFields[i].DataType := dtDateTime;
      dbfTimeStamp:
        FFields[i].DataType := dtSQLTimeStamp;
      dbfDouble:
        FFields[i].DataType := dtFloat; // Double
      dbfInteger:
        FFields[i].DataType := dtInteger; // Integer
      dbfLogical:
        FFields[i].DataType := dtBoolean; // Logical
      dbfMemo:
        FFields[i].DataType := dtMemo; // Memo/(binary)
      dbfBlob:
        FFields[i].DataType := dtBlob; // Picture
      dbfAutoincrement:
        FFields[i].DataType := dtInteger; //dtUInt32;
      dbfVarBinary:
        FFields[i].DataType := dtVarBytes;
      dbfVarChar:
        FFields[i].DataType := dtString;
    else
      raise Exception.CreateFmt('Unknown dbfType %d', [dbfType]);
    end;

    // due to issue in SQLite if index field values are empty etc 'Update failed. Found 0 records'
    // FFields[i].IsKey := FFile.GetFieldIsKey(i); // possible bug if key field empty
    // FFields[i].IsAutoIncrement := dbfType = dbfAutoincrement;
    FFields[i].Required := (flags and DBF_FIELDFLAG_NULLABLE) = 0; // field can be empty, FoxPro uses it for Null mask in hidden field
    FFields[i].Hidden := (flags and DBF_FIELDFLAG_SYSTEM) <> 0;
    if FFields[i].Hidden and (FFields[i].Name = '_NullFlags') then
      FFile.FNullMaskFieldIndex := i;

    if ((flags and DBF_FIELDFLAG_NULLABLE) <> 0) or
      ((FFile.DBFFormat = dfVisualFoxPro) and ((fieldPtr.DB3FType = DBF_TYPE_VARBINARY) or (fieldPtr.DB3FType = DBF_TYPE_VARCHAR))) then begin
      FFile.FFieldNoToFieldMaskIndex[i] := idxCount;
      Inc(idxCount);
    end;

    {TODO: ?}//FFields[i].ReadOnly := FMemData.Fields[i].ReadOnly;

    if (FFile.FDBFFormat = dfdBaseVII) and (Length(FFile.FConstraints) > 0) then
      for j := 0 to Length(FFile.FConstraints) - 1 do
        if FFile.FConstraints[j].Offset - 1 = i then begin
          Assert(FFile.FConstraints[j].IsConstraint = 2);
          case FFile.FConstraints[j].Prop of
            DBF7_PROP_REQUIRED:
              FFields[i].Required := True;
            DBF7_PROP_MIN: begin
              //v := FFile.GetPropValue(j);
              // todo do something with v
            end;
            DBF7_PROP_MAX: begin
              //v := FFile.GetPropValue(j);
              // todo do something with v
            end;
            DBF7_PROP_DEFAULT: begin
              v := FFile.GetPropValue(j);
              FFields[i].Default := v;
            end;
            DBF7_PROP_DATABASE: begin
              // ???
            end;
          else
            raise Exception.CreateFmt('Unknown prop type %d', [FFile.FConstraints[j].Prop]);
          end;
        end;
  end;
end;

procedure TDBFData.PrepareConstraints(const Filter: TVirtualConstraints; StartIndex, Count: integer; var Cost: integer);
begin
  inherited;
end;

procedure TDBFData.ClearSearchLists;
var
  i: integer;
begin
  for i := 0 to Length(FIndexedSearchRecNoLists) - 1 do
    FIndexedSearchRecNoLists[i].List.Free;
  FIndexedSearchRecNoLists := nil;
end;

function TDBFData.Open(const Filter: TVirtualConstraints): TVirtualBookmark;
begin
  FFile.Recno := -1;
  FIndexedSearchInitialized := False;
  // free lists if left, else memory leak sometime
  ClearSearchLists;

  Result := inherited Open(Filter);
end;

procedure TDBFData.Close;
begin
  FFile.Close;
  ClearSearchLists;

  inherited;
end;

function TDBFData.GetBookmark: TVirtualBookmark;
begin
  Result := TVirtualBookmark(FFile.RecNo + 1);
end;

procedure TDBFData.GotoBookmark(const Bookmark: TVirtualBookmark);
begin
  if Bookmark <> nil then
    FFile.RecNo := Cardinal(NativeUInt(Bookmark)) - 1;
end;

function TDBFData.GetRecordCount: Integer;
begin
  Result := FFile.GetRecordCount;
end;

function TDBFData.GetFieldNull(FieldNo: integer): boolean;
begin
  Result := FFile.GetFieldNull(FieldNo);
end;

function TDBFData.GetFieldValue(FieldNo: integer): variant;
begin
  Result := FFile.GetFieldValue(FieldNo);
end;

procedure TDBFData.FreeFieldValue(Value: variant);
begin
  if TVarData(Value).VType = varSharedObject then
    TBlob(TVarData(Value).VPointer).Free;
end;

procedure TDBFData.EditRecord(const Values: TVirtualValues);
begin
  FFile.EditRecord(Values);
end;

procedure TDBFData.InsertRecord(const Values: TVirtualValues);
begin
  FFile.InsertRecord(Values);
end;

procedure TDBFData.DeleteRecord;
begin
  FFile.RecordDeleted := True;
end;

function TDBFData.InTransaction: boolean;
begin
  Result := False;
end;

procedure TDBFData.StartTransaction;
begin
  {TODO:}
end;

procedure TDBFData.Commit;
begin
  {TODO:}
end;

procedure TDBFData.Rollback;
begin
  {TODO:}
end;

{ TDBFDatabase }

constructor TDBFDatabase.Create(const Connection: TCRVirtualConnection; const Path: string);
begin
  inherited Create;

  FConnection := Connection;
  FPath := Path;
  FDataSets := TStringList.Create;
end;

destructor TDBFDatabase.Destroy;
begin
  while FDataSets.Count > 0 do begin
  {$IFNDEF NEXTGEN}
    FDataSets.Objects[0].Free;
  {$ELSE}
    FDataSets.Objects[0].DisposeOf;
  {$ENDIF}
    FDataSets.Delete(0);
  end;
  FDataSets.Free;

  inherited;
end;

procedure TDBFDatabase.GetTableNames(List: TStrings; AllTables, OnlyTables: boolean);
var
  rec: TSearchRec;
  path: string;
const
  SEARCH_MASK = '*.dbf';
begin
  path := IncludeTrailingPathDelimiter(FPath);

  if FindFirst(path + SEARCH_MASK, faAnyFile - faDirectory, rec) = 0 then begin
    List.BeginUpdate;
    try
      repeat
        List.Add(rec.Name);
      until FindNext(rec) <> 0;
    finally
      FindClose(rec);
      List.EndUpdate;
    end;
  end;
end;

function TDBFDatabase.FindTableData(const TableName: string): TDBFData;
begin
  Result := FConnection.FindVirtualData('', TableName) as TDBFData;
end;

{ TDBFDirectConnector }

constructor TDBFDirectConnector.Create(Owner: TDBFConnection; const Database: string);
begin
  inherited;

  FInternalConnection := TCRVirtualConnection.Create;
  FDatabase := TDBFDatabase.Create(TCRVirtualConnection(FInternalConnection), Database);
end;

destructor TDBFDirectConnector.Destroy;
begin
  FDatabase.Free;

  inherited;
end;

procedure TDBFDirectConnector.Connect;
var
  Tables: TStrings;
  TableFileName,
  TableName: string;
  i: integer;
begin
  if not DirectoryExists(FDatabase.Path) then
    raise Exception.CreateFmt(SInvalidPath, [FDatabase.Path]);

  Tables := TStringList.Create;
  try
    FDatabase.GetTableNames(Tables, True, True);

    for i := 0 to Tables.Count - 1 do begin
      TableFileName := Tables[i];
      TableName := Copy(TableFileName, 1, Length(TableFileName) - Length(ExtractFileExt(TableFileName)));
      TCRVirtualConnection(FInternalConnection).RegisterVirtualData('', TableName, TDBFData.Create(FDatabase.Path, TableFileName));
    end;

    FInternalConnection.Connect('');
  finally
    Tables.Free;
  end;
end;

procedure TDBFDirectConnector.Disconnect;
begin
  FInternalConnection.Disconnect;
end;

{ TDBFDirectCommand }

procedure TDBFDirectCommand.InternalExecute;
var
  DBFFile: TDBFFile;
  Database: variant;
  DBFFormat: variant;
  Table: TSQLiteVirtualTable;
  Conn: TCRVirtualConnection;
begin
  if FTableAction <> taNone then begin
    FDBFConnection.GetProp(prDBFFormat, DBFFormat);
    FDBFConnection.GetProp(prDatabase, Database);
    DBFFile := TDBFFile.Create(string(Database), FTableName);
    try
      case FTableAction of
        taCreate: begin
          Conn := TCRVirtualConnection(FDBFConnection.Connector.GetInternalConnection);
          Table := Conn.Tables.Find('', FTableName);
          if Table <> nil then
            raise Exception.Create('Table "' + FTableName + '" already exists');
          DBFFile.CreateTable(TDBFFormat(DBFFormat), FMembers);
          FreeAndNil(DBFFile);
          Conn.RegisterVirtualData('', FTableName, TDBFData.Create(Database, FTableName + '.dbf'));
          Table := Conn.Tables.Find('', FTableName);
          Assert(Table <> nil);
          Conn.DoCreateTable('', FTableName);
        end;
        taDrop: begin
          Table := TCRVirtualConnection(FDBFConnection.Connector.GetInternalConnection).Tables.Find('', FTableName);
          if (Table <> nil) then begin
            TCRVirtualConnection(FDBFConnection.Connector.GetInternalConnection).DoDropTable('', FTableName);
            TCRVirtualConnection(FDBFConnection.Connector.GetInternalConnection).Tables.Remove(Table);
            DBFFile.DropTable;
          end
          else
            raise Exception.Create('Table "' + FTableName + '" does not exist');
        end;
        taPack:
          DBFFile.PackTable(FPackMemo, FPackDbf);
        taZap:
          DBFFile.ZapTable;
        taReindex:
          DBFFile.ReindexTable;
      end;
    finally
      DBFFile.Free;
    end;
  end
  else
    inherited;
end;

procedure TDBFDirectCommand.SetConnection(Value: TCRConnection);
begin
  if Value <> nil then begin
    FDBFConnection := TDBFConnection(Value);
    inherited SetConnection(TDBFConnection(Value).Connector.GetInternalConnection)
  end
  else begin
    FDBFConnection := nil;
    inherited;
  end;
end;

procedure TDBFDirectCommand.Prepare;
begin
  if FTableAction = taNone then
    inherited
  else
    SetCursorState(csPrepared);
end;

procedure TDBFDirectCommand.Unprepare;
begin
  if FTableAction = taNone then
    inherited
  else
    SetCursorState(csInactive);
end;

function TDBFDirectCommand.ParseSQL(const SQL: string; Params: TParamDescs; const RenamePrefix: string = ''): string;
var
  Parser: TDBFParser;
  Code, NextCode: integer;
  St: string;
begin
  FTableAction := taNone;

  Result := inherited ParseSQL(SQL, Params, RenamePrefix);

  if FParsedSQLType = qtUnknown then begin
    Result := SQL;

    Parser := TDBFParser.Create(SQL);
    Parser.DecSeparator := '.';
    Parser.OmitBlank := True;
    Parser.OmitComment := True;

    try
      Parser.ToBegin;
      repeat
        Code := Parser.GetNext(St);
        if (Code = lxCREATE) or (Code = lxDROP) then begin
          NextCode := Parser.GetNext(St);

          if NextCode = lxTABLE then begin
            NextCode := Parser.GetNext(St);

            if NextCode = lcEnd then
              Exit;

            FTableName := St;
            case Code of
              lxCREATE:
                FTableAction := taCreate;
              lxDROP:
                FTableAction := taDrop;
            end;

            Break;
          end
          else
            Break;
        end
        else if Code = lxPack then begin
          FPackMemo := False;
          FPackDbf := False;

          Code := Parser.GetNext(St);

          if Code = lxMEMO then begin
            FPackMemo := True;
            Code := Parser.GetNext(St);
          end
          else if Code = lxDBF then begin
            FPackDbf := True;
            Code := Parser.GetNext(St);
          end;

          if Code = lcEnd then
            Exit;

          FTableName := St;
          FTableAction := taPack;
          Break;
        end
        else if (Code = lxZAP) or (Code = lxREINDEX)  then begin
          NextCode := Parser.GetNext(St);

          if NextCode = lcEnd then
            Exit;

          FTableName := St;
          case Code of
            lxZAP:
              FTableAction := taZap;
            lxREINDEX:
              FTableAction := taReindex;
          end;

          Break;
        end
        else
          Break;
      until False;
    finally
      Parser.Free;
    end;

    if FTableAction = taCreate then
      TSQLiteMetaData.ParseTableSQL(SQL, FTableName, FMembers);
  end;
end;

{ TDBFDirectRecordSet }

procedure TDBFDirectRecordSet.CreateCommand;
begin
  SetCommand(TDBFDirectCommand.Create);
end;

procedure TDBFDirectRecordSet.SetConnection(Value: TCRConnection);
begin
  if Value <> nil then begin
    FDBFConnection := TDBFConnection(Value);
    FCommand.SetConnection(FDBFConnection);
  end
  else begin
    FDBFConnection := nil;
    inherited;
  end;
end;

function TDBFDirectRecordSet.SetProp(Prop: integer;
  const Value: variant): boolean;
begin
  Result := True;
  case Prop of
    prCommandTimeout: ;
  else
    Result := inherited SetProp(Prop, Value);
  end;
end;

function TDBFDirectRecordSet.GetProp(Prop: integer;
  out Value: variant): boolean;
begin
  Result := True;
  case Prop of
    prCommandTimeout:
      Value := 0;
  else
    Result := inherited GetProp(Prop, Value);
  end;
end;

{ TDBFMetaData }

constructor TDBFMetaData.Create;
begin
  inherited;
end;

destructor TDBFMetaData.Destroy;
begin
  inherited;
end;

function TDBFMetaData.CreateRecordSet: TCRRecordSet;
begin
  Result := TDBFDirectRecordSet.Create;
end;

procedure TDBFMetaData.InternalGetMetaDataKindsList(List: TStringList);
begin
  List.Clear;
  List.Sorted := False;
  List.Add('MetaDataKinds');
  List.Add('Restrictions');
  List.Add('Tables');
  List.Add('Columns');
  List.Add('Indexes');
  List.Add('IndexColumns');
  List.Add('Constraints');
  List.Add('ConstraintColumns');
  List.Sorted := True;
end;

procedure TDBFMetaData.InternalGetRestrictionsList(List: TStringList; const MetaDataKind: string);
begin
  List.Clear;

  if MetaDataKind = 'restrictions' then begin
    List.Add('METADATA_NAME');
  end
  else
  if MetaDataKind = 'tables' then begin
    List.Add('TABLE_NAME');
  end
  else
  if MetaDataKind = 'columns' then begin
    List.Add('TABLE_NAME');
    List.Add('COLUMN_NAME');
  end
  else
  if MetaDataKind = 'indexes' then begin
    List.Add('TABLE_NAME');
    List.Add('INDEX_NAME');
  end
  else
  if MetaDataKind = 'indexcolumns' then begin
    List.Add('TABLE_NAME');
    List.Add('INDEX_NAME');
  end
  else
  if MetaDataKind = 'constraints' then begin
    List.Add('TABLE_NAME');
    List.Add('CONSTRAINT_NAME');
    List.Add('CONSTRAINT_TYPE');
  end
  else
  if MetaDataKind = 'constraintcolumns' then begin
    List.Add('TABLE_NAME');
    List.Add('CONSTRAINT_NAME');
    List.Add('COLUMN_NAME');
  end;
end;

function TDBFMetaData.GetTables(Restrictions: TStrings): TData;
const
  dnCATALOG_NAME  = 1;
  dnSCHEMA_NAME   = 2;
  dnTABLE_NAME    = 3;
  dnTABLE_TYPE    = 4;
var
  TableRestriction,
  TableName: string;
  Tables: TSQLiteVirtualTables;
  i: integer;
begin
  TableRestriction := LowerCase(Trim(Restrictions.Values['TABLE_NAME']));

  CreateTablesFields;
  FMemData.Open;
  FMemDataHelper.AllocBuffer;

  Tables := TCRVirtualConnection(TDBFDirectConnector(TDBFDirectRecordSet(FRecordSet).FDBFConnection.Connector).FInternalConnection).Tables;

  for i := 0 to Tables.Count - 1 do begin
    TableName := TSQLiteVirtualTable(Tables[i]).TableName;
    if (TableRestriction = '') or (LowerCase(TableName) = TableRestriction) then begin
      FMemDataHelper.InitRecord;
      FMemDataHelper.FieldValues[dnCATALOG_NAME] := TDBFDirectConnector(TDBFDirectRecordSet(FRecordSet).FDBFConnection.Connector).FDatabase.FPath;
      FMemDataHelper.FieldValues[dnTABLE_NAME] := TableName;
      FMemDataHelper.FieldValues[dnTABLE_TYPE] := 'TABLE';
      FMemDataHelper.AppendRecord;
    end;
  end;

  FMemData.SetToBegin;
  Result := FMemData;
end;

function TDBFMetaData.GetColumns(Restrictions: TStrings): TData;
const
  dnCATALOG_NAME  = 1;
  dnSCHEMA_NAME   = 2;
  dnTABLE_NAME    = 3;
  dnCOLUMN_NAME   = 4;
  dnPOSITION      = 5;
  dnDATA_TYPE     = 6;
  dnLENGTH        = 7;
  dnPRECISION     = 8;
  dnSCALE         = 9;
  dnNULLABLE      = 10;
  dnDEFAULT       = 11;
var
  TableRestriction,
  TableName,
  ColumnRestriction,
  ColumnName: string;
  Tables: TSQLiteVirtualTables;
  Data: TDBFData;
  Field: TVirtualFieldDesc;
  FileActive: boolean;
  i, j: integer;
begin
  TableRestriction := LowerCase(Trim(Restrictions.Values['TABLE_NAME']));
  ColumnRestriction := LowerCase(Trim(Restrictions.Values['COLUMN_NAME']));

  CreateColumnsFields;
  FMemData.Open;
  FMemDataHelper.AllocBuffer;

  Tables := TCRVirtualConnection(TDBFDirectConnector(TDBFDirectRecordSet(FRecordSet).FDBFConnection.Connector).FInternalConnection).Tables;

  for i := 0 to Tables.Count - 1 do begin
    TableName := TSQLiteVirtualTable(Tables[i]).TableName;
    if (TableRestriction = '') or (LowerCase(TableName) = TableRestriction) then begin
      Data := TDBFData(TSQLiteVirtualTable(Tables[i]).Data);
      FileActive := Data.FFile.Active;
      try
        if not FileActive then
          Data.DescribeFields(nil);
        for j := 0 to High(Data.Fields) do begin
          Field := Data.Fields[j];
          ColumnName := Field.Name;
          if (ColumnRestriction = '') or (LowerCase(ColumnName) = ColumnRestriction) then begin
            FMemDataHelper.InitRecord;
            FMemDataHelper.FieldValues[dnCATALOG_NAME] := TDBFDirectConnector(TDBFDirectRecordSet(FRecordSet).FDBFConnection.Connector).FDatabase.FPath;
            FMemDataHelper.FieldValues[dnTABLE_NAME] := TableName;
            FMemDataHelper.FieldValues[dnCOLUMN_NAME] := ColumnName;
            FMemDataHelper.FieldValues[dnPOSITION] := j + 1;
            FMemDataHelper.FieldValues[dnDATA_TYPE] := Data.GetFieldDataTypeName(Field);
            if Field.Scale <> 0 then begin
              FMemDataHelper.FieldValues[dnPRECISION] := Field.Length;
              FMemDataHelper.FieldValues[dnSCALE] := Field.Scale;
            end
            else if Field.Length <> 0 then
              FMemDataHelper.FieldValues[dnLENGTH] := Field.Length;
            FMemDataHelper.FieldValues[dnNULLABLE] := 1 - integer(Field.Required);
            FMemDataHelper.FieldValues[dnDEFAULT] := Field.Default;
            FMemDataHelper.AppendRecord;
          end;
        end;
      finally
        if not FileActive then
          Data.FFile.Close;
      end;
    end;
  end;

  FMemData.SetToBegin;
  Result := FMemData;
end;

function TDBFMetaData.GetProcedures(Restrictions: TStrings): TData;
begin
  raise Exception.Create(SUnsupportedMetaDataKind);
{$IFDEF FPC}
  Result := nil;
{$ENDIF}
end;

function TDBFMetaData.GetProcedureParameters(Restrictions: TStrings): TData;
begin
  raise Exception.Create(SUnsupportedMetaDataKind);
{$IFDEF FPC}
  Result := nil;
{$ENDIF}
end;

function TDBFMetaData.GetIndexes(Restrictions: TStrings): TData;
const
  dnTABLE_CATALOG = 1;
  dnTABLE_SCHEMA  = 2;
  dnTABLE_NAME    = 3;
  dnINDEX_CATALOG = 4;
  dnINDEX_SCHEMA  = 5;
  dnINDEX_NAME    = 6;
  dnUNIQUE        = 7;
var
  TableRestriction,
  TableName,
  IndexRestriction,
  IndexName: string;
  Tables: TSQLiteVirtualTables;
  Data: TDBFData;
  FileActive: boolean;
  idx: TDBFIndexFile;
  i, idxNo: integer;
begin
  TableRestriction := LowerCase(Trim(Restrictions.Values['TABLE_NAME']));
  IndexRestriction := LowerCase(Trim(Restrictions.Values['INDEX_NAME']));

  CreateIndexesFields;
  FMemData.Open;
  FMemDataHelper.AllocBuffer;

  Tables := TCRVirtualConnection(TDBFDirectConnector(TDBFDirectRecordSet(FRecordSet).FDBFConnection.Connector).FInternalConnection).Tables;

  for i := 0 to Tables.Count - 1 do begin
    TableName := TSQLiteVirtualTable(Tables[i]).TableName;
    if (TableRestriction = '') or (LowerCase(TableName) = TableRestriction) then begin
      Data := TDBFData(TSQLiteVirtualTable(Tables[i]).Data);
      FileActive := Data.FFile.Active;
      try
        if not FileActive then
          Data.FFile.Open;
        if Data.FFile.FIndexFile <> nil then begin
          idx := Data.FFile.FIndexFile;
          for idxNo := 0 to idx.GetIndexCount - 1 do begin
            IndexName := idx.GetIndexName(idxNo);
            if (IndexRestriction = '') or (LowerCase(IndexName) = IndexRestriction) then begin
              FMemDataHelper.InitRecord;
              FMemDataHelper.FieldValues[dnTABLE_CATALOG] := TDBFDirectConnector(TDBFDirectRecordSet(FRecordSet).FDBFConnection.Connector).FDatabase.FPath;
              FMemDataHelper.FieldValues[dnTABLE_NAME] := TableName;
              FMemDataHelper.FieldValues[dnINDEX_CATALOG] := TDBFDirectConnector(TDBFDirectRecordSet(FRecordSet).FDBFConnection.Connector).FDatabase.FPath;
              FMemDataHelper.FieldValues[dnINDEX_NAME] := IndexName;
              FMemDataHelper.FieldValues[dnUNIQUE] := idx.GetIndexIsUnique(idxNo);
              FMemDataHelper.AppendRecord;
            end;
          end;
        end;
      finally
        if not FileActive then
          Data.FFile.Close;
      end;
    end;
  end;

  FMemData.SetToBegin;
  Result := FMemData;
end;

function TDBFMetaData.GetIndexColumns(Restrictions: TStrings): TData;
const
  dnTABLE_CATALOG   = 1;
  dnTABLE_SCHEMA    = 2;
  dnTABLE_NAME      = 3;
  dnINDEX_CATALOG   = 4;
  dnINDEX_SCHEMA    = 5;
  dnINDEX_NAME      = 6;
  dnCOLUMN_NAME     = 7;
  dnPOSITION        = 8;
  dnSORT_ORDER      = 9;
var
  TableRestriction,
  TableName,
  IndexRestriction,
  IndexName,
  FieldName: string;
  Tables: TSQLiteVirtualTables;
  Data: TDBFData;
  FileActive: boolean;
  idx: TDBFIndexFile;
  i, idxNo, FieldNo: integer;
begin
  TableRestriction := LowerCase(Trim(Restrictions.Values['TABLE_NAME']));
  IndexRestriction := LowerCase(Trim(Restrictions.Values['INDEX_NAME']));

  CreateIndexColumnsFields;
  FMemData.Open;
  FMemDataHelper.AllocBuffer;

  Tables := TCRVirtualConnection(TDBFDirectConnector(TDBFDirectRecordSet(FRecordSet).FDBFConnection.Connector).FInternalConnection).Tables;

  for i := 0 to Tables.Count - 1 do begin
    TableName := TSQLiteVirtualTable(Tables[i]).TableName;
    if (TableRestriction = '') or (LowerCase(TableName) = TableRestriction) then begin
      Data := TDBFData(TSQLiteVirtualTable(Tables[i]).Data);
      FileActive := Data.FFile.Active;
      try
        if not FileActive then
          Data.FFile.Open;
        if Data.FFile.FIndexFile <> nil then begin
          idx := Data.FFile.FIndexFile;
          for idxNo := 0 to idx.GetIndexCount - 1 do begin
            IndexName := idx.GetIndexName(idxNo);
            if (IndexRestriction = '') or (LowerCase(IndexName) = IndexRestriction) then begin
              FMemDataHelper.InitRecord;
              FMemDataHelper.FieldValues[dnTABLE_CATALOG] := TDBFDirectConnector(TDBFDirectRecordSet(FRecordSet).FDBFConnection.Connector).FDatabase.FPath;
              FMemDataHelper.FieldValues[dnTABLE_NAME] := TableName;
              FMemDataHelper.FieldValues[dnINDEX_CATALOG] := TDBFDirectConnector(TDBFDirectRecordSet(FRecordSet).FDBFConnection.Connector).FDatabase.FPath;
              FMemDataHelper.FieldValues[dnINDEX_NAME] := IndexName;
              FieldName := idx.GetIndexExpression(idxNo);
              FieldNo := Data.FFile.GetFieldNo(FieldName);
              if FieldNo >= 0 then // else ? it is expression, field name or something
                FMemDataHelper.FieldValues[dnPOSITION] := FieldNo;
              if idx.GetIndexIsDescending(idxNo) then
                FMemDataHelper.FieldValues[dnSORT_ORDER] := 'DESC'
              else
                FMemDataHelper.FieldValues[dnSORT_ORDER] := 'ASC';
              FMemDataHelper.AppendRecord;
            end;
          end;
        end;
      finally
        if not FileActive then
          Data.FFile.Close;
      end;
    end;
  end;

  FMemData.SetToBegin;
  Result := FMemData;
end;

{ TDBFDirectTransaction }

procedure TDBFDirectTransaction.StartTransaction;
begin
  // do nothing
end;

procedure TDBFDirectTransaction.Commit;
begin
  // do nothing
end;

procedure TDBFDirectTransaction.Rollback;
begin
  // do nothing
end;
{$ENDIF}

end.
