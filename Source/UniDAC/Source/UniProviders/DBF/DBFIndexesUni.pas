
//////////////////////////////////////////////////
//  DBF Data Access Components
//  Copyright © 2008-2016 Devart. All right reserved.
//////////////////////////////////////////////////

{$I DBFDac.inc}
unit DBFIndexesUni;

interface

{$IFDEF DBFENGINE}
uses
{$IFDEF LOG_PACKETS}
{$IFDEF MSWINDOWS}
  Windows,
{$ENDIF}
{$ENDIF}
  SysUtils, Classes, DateUtils,
{$IFDEF LOG_PACKETS}
  LogHandler,
{$ENDIF}
  FmtBcd, CRTypes, CRFunctions,
{$IFNDEF UNIDACPRO}
  DBFConsts, DBFStructs, DBFUtils;
{$ELSE}
  DBFConstsUni, DBFStructsUni, DBFUtilsUni;
{$ENDIF}

type
  TIndexFileType = (itNDX, itMDX, itCDX, itNTX);
  TMDXKeyFormat = (kfMdxCalculated, kfMdxData);

  PDBFLinkedListEntry = ^TDBFLinkedListEntry;
  TDBFLinkedListEntry = record
    Parent, Child: PDBFLinkedListEntry;
    BlockNo: integer; // MDX: offset = BlockNo * PageSize; CDX: pure offset
    EntryNo: integer;
    IsLeaf: boolean;
  end;

  TDBFIndexFile = class
  protected
    FDBF: TObject; // TDBFFile;
    FPageSize: integer;
    FFileName: string;
    FFileStream: TFileStream;

    function Compare(K1, K2: PAnsiChar; KeyType: AnsiChar): integer;
    procedure ReadBlock(BlockNo: integer; var Block: TBytes); virtual; abstract;
    procedure WriteBlock(BlockNo: integer; const Block: TBytes); virtual; abstract;
  public
    constructor Create(FileName: string; Parent: TObject; New: boolean = False);
    destructor Destroy; override;

    class function BcdToDBaseNumeric(B: PBcd): TDBaseNumeric;
    class function DBaseNumericToBcd(N: PDBaseNumeric): TBcd;

    procedure Open; virtual; abstract;
    procedure Close; virtual;
    function GetIndexNo(const Expression: AnsiString): integer; virtual; abstract;
    function GetIndexCount: integer; virtual;
    function GetIndexName(IdxNo: integer): string; virtual; abstract;
    function GetIndexExpression(IdxNo: integer): string; virtual; abstract;
    function GetIndexIsDescending(IdxNo: integer): boolean; virtual;
    function GetIndexIsUnique(IdxNo: integer): boolean; virtual;
    function GetIndexKeyType(IdxNo: integer): AnsiChar; virtual; abstract;
    procedure GetIndexFields(List: TStringList); virtual; abstract;

    class function LinkedListRoot(Entry: PDBFLinkedListEntry): PDBFLinkedListEntry;
    class function LinkedListLeaf(Entry: PDBFLinkedListEntry): PDBFLinkedListEntry;
    class function LinkedListDepth(Entry: PDBFLinkedListEntry): integer;
    class function CloneLinkedList(Entry: PDBFLinkedListEntry): PDBFLinkedListEntry;
    class procedure FreeLinkedList(var Entry: PDBFLinkedListEntry);

    function IncEntryNo(Entry: PDBFLinkedListEntry; IdxNo: integer): boolean; virtual; abstract;
    function DecEntryNo(Entry: PDBFLinkedListEntry; IdxNo: integer): boolean; virtual; abstract;

    { Search }
    function GetLeftmostEntry(IdxNo: integer): PDBFLinkedListEntry; virtual; abstract;
    function GetRightmostEntry(IdxNo: integer): PDBFLinkedListEntry; virtual; abstract;
    function FindFirstEntry(IdxNo: integer; Value: PAnsiChar; out IsFound: boolean): PDBFLinkedListEntry; virtual; abstract;
    function FindLastEntry(IdxNo: integer; Value: PAnsiChar; out IsFound: boolean): PDBFLinkedListEntry; virtual; abstract;
    function GetEqualRightEntry(FirstEntry: PDBFLinkedListEntry; IdxNo: integer; Value: PAnsiChar; out IsFound: boolean): PDBFLinkedListEntry; virtual; abstract;
    procedure FillListByEntries(FirstEntry, LastEntry: PDBFLinkedListEntry; IdxNo: integer; List: TList); virtual; abstract;
    procedure CheckPathByEntries(FirstEntry, LastEntry: PDBFLinkedListEntry; IdxNo: integer; List: TList); virtual; abstract;
    function Find(Parent: PDBFLinkedListEntry; BlockNo, IdxNo: integer; Value: PAnsiChar; out IsFound: boolean): PDBFLinkedListEntry; virtual; abstract;

    { Tree manipulation }
    // (even deleted records still indexed)
    // todo Rebuild
    procedure Add(IdxNo, RecNo: integer; Value: PAnsiChar); virtual; abstract;
    procedure Delete(IdxNo, RecNo: integer; Value: PAnsiChar); virtual; abstract;
  end;

  TMDXFile = class(TDBFIndexFile)
  private
    FHeader: TMDXHeader;
    FTags: array of TMDXTag;
    FIndexHeaders: array of TIndexHeader;
    FKeyBuffers: array of TBytes; // to reduce memory allocation for each key copy

    procedure CreateNew;

    function GetEntry(const Block: TBytes; IdxNo, EntryNo: integer; out Valid: boolean): PMDXEntry;
    function GetEntryValue(Entry: PMDXEntry; IdxNo: integer): PAnsiChar;
    function CompareEntryValue(Entry: PMDXEntry; IdxNo: integer; Value: PAnsiChar): integer;
    procedure SetIsLeaf(var Block: TBytes; IdxNo: integer);
    function CreateBlock(IdxNo: integer; out BlockNo: integer): TBytes;
    procedure WriteHeader;
    procedure WriteIndexHeader(IdxNo: integer);

    procedure RemoveEntry(Entry: PDBFLinkedListEntry; IdxNo: integer; var Block: TBytes; EntryNo: integer);
    procedure InsertIntoNode(var Entry: PDBFLinkedListEntry; IdxNo, LeftRecBlockNo, RightBlockNo: integer; Value: PAnsiChar);

    //function GetTagCount: integer;
    //function GetTag(Index: integer): TMDXTag;
  protected
    procedure ReadBlock(BlockNo: integer; var Block: TBytes); override;
    procedure WriteBlock(BlockNo: integer; const Block: TBytes); override;
    function GetIsLeaf(const Block: TBytes; IdxNo: integer): boolean;
  public
    constructor Create(FileName: string; Parent: TObject; New: boolean = False);
    destructor Destroy; override;

    // todo Create new index file

    procedure Open; override;
    procedure GetIndexFields(List: TStringList); override;
    function GetIndexNo(const Expression: AnsiString): integer; override;
    function GetIndexCount: integer; override;
    function GetIndexName(IdxNo: integer): string; override;
    function GetIndexExpression(IdxNo: integer): string; override;
    function GetIndexIsDescending(IdxNo: integer): boolean; override;
    function GetIndexIsUnique(IdxNo: integer): boolean; override;
    function GetIndexKeyType(IdxNo: integer): AnsiChar; override;

    function IncEntryNo(Entry: PDBFLinkedListEntry; IdxNo: integer): boolean; override;
    function DecEntryNo(Entry: PDBFLinkedListEntry; IdxNo: integer): boolean; override;

    { Search }
    function GetLeftmostEntry(IdxNo: integer): PDBFLinkedListEntry; override;
    function GetRightmostEntry(IdxNo: integer): PDBFLinkedListEntry; override;
    function FindFirstEntry(IdxNo: integer; Value: PAnsiChar; out IsFound: boolean): PDBFLinkedListEntry; override;
    function FindLastEntry(IdxNo: integer; Value: PAnsiChar; out IsFound: boolean): PDBFLinkedListEntry; override;
    function GetEqualRightEntry(FirstEntry: PDBFLinkedListEntry; IdxNo: integer; Value: PAnsiChar; out IsFound: boolean): PDBFLinkedListEntry; override;
    procedure FillListByEntries(FirstEntry, LastEntry: PDBFLinkedListEntry; IdxNo: integer; List: TList); override;
    procedure CheckPathByEntries(FirstEntry, LastEntry: PDBFLinkedListEntry; IdxNo: integer; List: TList); override;
    function Find(Parent: PDBFLinkedListEntry; BlockNo, IdxNo: integer; Value: PAnsiChar; out IsFound: boolean): PDBFLinkedListEntry; override;

    { Tree manipulation }
    procedure Add(IdxNo, RecNo: integer; Value: PAnsiChar); override;
    procedure Delete(IdxNo, RecNo: integer; Value: PAnsiChar); override;
  end;

  TCDXCompKeyInfo = record
    RecNo: integer;
    DupCount: integer;
    TrailCount: integer;
  end;

  TCDXKeyInfo = record
    Key: TBytes;
    RecNo: integer;
    Offset: integer;
  end;

  TCDXIndexInfo = record
    Name: AnsiString;
    KeyType: AnsiChar;
    IsDesc: boolean;
    RootNode: integer;
    KeyLength: Word;
    Options: Byte;
  end;

  TCDXKeyInfoArray = array of TCDXKeyInfo;
  TCDXIndexInfoArray = array of TCDXIndexInfo;

  TCDXFile = class(TDBFIndexFile)
  private
    FHeader: TCDXHeader;
    FIndexInfos: TCDXIndexInfoArray;

    procedure ExtractIdxInfo(PNode: PCDXCompactIndexNode; Idx: integer; var CompKeyInfo: TCDXCompKeyInfo);
    function GetIndexKey(PNode: PCDXCompactIndexNode; KeyLen: integer; var Offs: integer;
      const CompKeyInfo: TCDXCompKeyInfo; var PrevKey: TBytes): TBytes;
    function ExtractCdxNode(PNode: PCDXCompactIndexNode; IdxNo: integer): TCDXKeyInfoArray;
  protected
    procedure ReadBlock(BlockNo: integer; var Block: TBytes); override;
    procedure WriteBlock(BlockNo: integer; const Block: TBytes); override;
    function GetIsLeaf(PNode: PCDXCompactIndexNode; IdxNo: integer): boolean;
  public
    constructor Create(FileName: string; Parent: TObject; New: boolean = False);

    procedure Open; override;
    //procedure Close; override;
    procedure GetIndexFields(List: TStringList); override;
    function GetIndexNo(const Expression: AnsiString): integer; override;
    function GetIndexCount: integer; override;
    function GetIndexName(IdxNo: integer): string; override;
    function GetIndexExpression(IdxNo: integer): string; override;
    function GetIndexIsDescending(IdxNo: integer): boolean; override;
    function GetIndexIsUnique(IdxNo: integer): boolean; override;
    function GetIndexKeyType(IdxNo: integer): AnsiChar; override;

    function IncEntryNo(Entry: PDBFLinkedListEntry; IdxNo: integer): boolean; override;
    function DecEntryNo(Entry: PDBFLinkedListEntry; IdxNo: integer): boolean; override;

    { Search }
    function GetLeftmostEntry(IdxNo: integer): PDBFLinkedListEntry; override;
    function GetRightmostEntry(IdxNo: integer): PDBFLinkedListEntry; override;
    function FindFirstEntry(IdxNo: integer; Value: PAnsiChar; out IsFound: boolean): PDBFLinkedListEntry; override;
    function FindLastEntry(IdxNo: integer; Value: PAnsiChar; out IsFound: boolean): PDBFLinkedListEntry; override;
    function GetEqualRightEntry(FirstEntry: PDBFLinkedListEntry; IdxNo: integer; Value: PAnsiChar; out IsFound: boolean): PDBFLinkedListEntry; override;
    procedure FillListByEntries(FirstEntry, LastEntry: PDBFLinkedListEntry; IdxNo: integer; List: TList); override;
    procedure CheckPathByEntries(FirstEntry, LastEntry: PDBFLinkedListEntry; IdxNo: integer; List: TList); override;
    function Find(Parent: PDBFLinkedListEntry; BlockNo, IdxNo: integer; Value: PAnsiChar; out IsFound: boolean): PDBFLinkedListEntry; override;

    { Tree manipulation }
    procedure Add(IdxNo, RecNo: integer; Value: PAnsiChar); override;
    procedure Delete(IdxNo, RecNo: integer; Value: PAnsiChar); override;
  end;

{$IFDEF LOG_PACKETS}
var
  AddIndexTickCount, AddIndexStartTick, CompareTickCount, CompareStartTick: Cardinal;
{$ENDIF}

{$ENDIF}

implementation

{$IFDEF DBFENGINE}
uses
  Math,
{$IFNDEF UNIDACPRO}
  DBFEngine;
{$ELSE}
  DBFEngineUni;
{$ENDIF}

  // All column names must be valid.
  // All columns must be in the same ascending or descending order.
  // The length of any single text column must be less than 100 bytes.
  // If more than one column exists, all of the columns must be text columns and the sum of the column sizes must be less than 100 bytes.
  // Memo fields cannot be indexed.
  // An index must not be specified for the current set of fields (that is, duplicate indexes are not allowed).
  // The index name must match the dBASE index naming convention. dBASE III requires that each index be in a separate file, each having an .ndx extension. In dBASE IV, indexes are created as tag names that are stored in a single .mdx file. The .mdx file has the same base name as the database file (for example, Emp.mdx is the index file for the Emp.dbf database).
  // dBASE defines a unique index as one where only one record from a set with identical key values is added to the index.

  // Field types that can be indexed
  // DBase 7: Autoincrement, Character, Numeric, Date, Float, Long, Timestamp, Double

  // index record's padding 4?

{ TDBFIndex }

constructor TDBFIndexFile.Create(FileName: string; Parent: TObject; New: boolean = False);
begin
  inherited Create;

  FDBF := Parent;
  FPageSize := 512;
  FFileName := FileName;
  if not New then
    FFileStream := TFileStream.Create(FFileName, fmOpenReadWrite);
end;

destructor TDBFIndexFile.Destroy;
begin
  Close;

  inherited;
end;

procedure TDBFIndexFile.Close;
begin
  FreeAndNil(FFileStream);
end;

function TDBFIndexFile.GetIndexCount: integer;
begin
  Result := 0;
end;

function TDBFIndexFile.GetIndexIsDescending(IdxNo: integer): boolean;
begin
  Result := False;
end;

function TDBFIndexFile.GetIndexIsUnique(IdxNo: integer): boolean;
begin
  Result := False;
end;

class function TDBFIndexFile.DBaseNumericToBcd(N: PDBaseNumeric): TBcd;
var
  IntLen, Precision, Scale, Sign: integer;
begin
  FillChar(Result, SizeOf(TBcd), 0);

  IntLen := N.IntLen - $34;
  Sign := N.SignScaleUnk and $80; // as is
  Precision := (N.SignScaleUnk and $7C) shr 2;
  if IntLen > Precision then
  	Precision := IntLen;
  Scale := Precision - IntLen;

  Result.Precision := Precision;
  Result.SignSpecialPlaces := Sign or (Scale and $3F);
  Move(N.Fraction, Result.Fraction, SizeOf(N.Fraction));
end;

class function TDBFIndexFile.BcdToDBaseNumeric(B: PBcd): TDBaseNumeric;
var
  IntLen, Scale, Sign: integer;
begin
  FillChar(Result, SizeOf(TDBaseNumeric), 0);

  Sign := B.SignSpecialPlaces and $80; // as is
  Scale := B.SignSpecialPlaces and $3F;
  IntLen := B.Precision - Scale + $34;

  Result.IntLen := IntLen;
  Result.SignScaleUnk := Sign or ((Scale and $1F) shl 2) or 1;
  Move(B.Fraction, Result.Fraction, SizeOf(Result.Fraction));
end;

function TDBFIndexFile.Compare(K1, K2: PAnsiChar; KeyType: AnsiChar): integer;
var
  s1, s2: string;
  i1, i2: integer;
  d1, d2: double;
  bcd1, bcd2: TBcd;
  dt1, dt2: TDateTime;
  pk1, pk2: PAnsiChar;
begin
{$IFDEF LOG_PACKETS}
  CompareStartTick := GetTickCount;
{$ENDIF}
  case KeyType of
    DBF_TYPE_CHAR: begin
      pk1 := K1;
      if Byte(pk1^) = DBF_CHARNULL then
        Inc(pk1);
      pk2 := K2;
      if Byte(pk2^) = DBF_CHARNULL then
        Inc(pk2);

      s1 := TrimRight(string(pk1));
      s2 := TrimRight(string(pk2));
      Result := AnsiCompareStr(s1, s2);
    end;
    DBF_TYPE_CURRENCY, DBF_TYPE_FLOAT: begin
      Assert(TDBFFile(FDBF).DBFFormat in [dfFoxPro2, dfVisualFoxPro]);
      d1 := DBase7DataToDouble(PDouble(K1)^);
      d2 := DBase7DataToDouble(PDouble(K2)^);
      Result := Math.CompareValue(d1, d2);
    end;
    DBF_TYPE_NUMERIC: begin
      if TDBFFile(FDBF).DBFFormat in [dfFoxPro2, dfVisualFoxPro] then begin
        // as double
        d1 := DBase7DataToDouble(PDouble(K1)^);
        d2 := DBase7DataToDouble(PDouble(K2)^);
        Result := Math.CompareValue(d1, d2);
      end
      else begin
        bcd1 := DBaseNumericToBcd(PDBaseNumeric(K1));
        bcd2 := DBaseNumericToBcd(PDBaseNumeric(K2));
        Result := BcdCompare(bcd1, bcd2);
      end;
    end;
    DBF_TYPE_DATE: begin // string YYYYMMDD like 20021201
      // 12:00:00 of day as dBase index value
      d1 := PDouble(K1)^;
      d2 := PDouble(K2)^;
      Result := Math.CompareValue(d1, d2);
    end;
    {DBF_TYPE_TIME: begin
      Move(FCurrentRecordBuffer[FOffsets[FieldIndex]], tsRec, SizeOf(TVFPTimeStamp));
      d := tsRec.Date;
      if d <> 0 then begin
        dt := JulianDateToDateTime(d);
        dt := IncMilliSecond(dt, tsRec.Time);
        Result := dt;
      end;
    end;}
    DBF_TYPE_TIMESTAMP: begin
      dt1 := DBaseTimeStampToDateTime(PInt64(K1)^);
      dt2 := DBaseTimeStampToDateTime(PInt64(K2)^); // RecodeMilliSecond(, 0): test data filled with milliseconds
      Result := Math.CompareValue(dt1, dt2);
    end;
    DBF_TYPE_INTEGER: begin
      i1 := DBase7DataToInteger(PInteger(K1)^);
      i2 := DBase7DataToInteger(PInteger(K2)^);
      Result := Math.CompareValue(i1, i2);
    end;
    {DBF_TYPE_LOGICAL: begin
      not indexed
    end;}
    DBF_TYPE_BINARY, DBF_TYPE_OLEBLOB: begin
      // Binary: dBASE 5,  Double: MS Visual FoxPro
      if (TDBFFile(FDBF).DBFFormat = dfdBaseVII) and (KeyType = DBF_TYPE_OLEBLOB) then begin // todo ((TDBFFile(FDBF).DBFVersion = dvVisualFoxPro) and (KeyType = DBF_TYPE_BINARY)) or
        d1 := DBase7DataToDouble(PDouble(K1)^);
        d2 := DBase7DataToDouble(PDouble(K2)^);
        Result := Math.CompareValue(d1, d2);
      end
      else
        raise Exception.CreateFmt('Type %s cannot be indexed', [KeyType]);
    end;
    DBF_TYPE_AUTOINC: begin
      // big-endian
      i1 := DBase7DataToInteger(PInteger(K1)^);
      i2 := DBase7DataToInteger(PInteger(K2)^);
      Result := Math.CompareValue(i1, i2);
    end;
    //DBF_TYPE_DOUBLE: begin
    //  Move(FCurrentRecordBuffer[FOffsets[FieldIndex]], d, SizeOf(Double));
    //  Result := d;
    //end;
    DBF_TYPE_VARBINARY: begin
      // todo len for varbinary suppose to be in first bytes
      raise Exception.CreateFmt('Type %s not implemented yet', [KeyType]);
    end;
    DBF_TYPE_VARCHAR: begin
      // Varchar: MS Visual FoxPro
      raise Exception.CreateFmt('Type %s not implemented yet', [KeyType]);
    end;
  else
    raise Exception.CreateFmt('Unknown type %s or cannot be indexed', [KeyType]);
  end;
{$IFDEF LOG_PACKETS}
  CompareTickCount := CompareTickCount + GetTickCount - CompareStartTick;
{$ENDIF}
end;

class function TDBFIndexFile.LinkedListRoot(Entry: PDBFLinkedListEntry): PDBFLinkedListEntry;
begin
  Result := Entry;
  while Result.Parent <> nil do
    Result := Result.Parent;
end;

class function TDBFIndexFile.LinkedListLeaf(Entry: PDBFLinkedListEntry): PDBFLinkedListEntry;
begin
  Result := Entry;
  while Result.Child <> nil do
    Result := Result.Child;
end;

class function TDBFIndexFile.LinkedListDepth(Entry: PDBFLinkedListEntry): integer;
var
  temp: PDBFLinkedListEntry;
begin
  temp := Entry;
  if temp.Child <> nil then
    temp := LinkedListLeaf(temp);

  Result := 1;
  while temp.Parent <> nil do begin
    temp := temp.Parent;
    Inc(Result);
  end;
end;

class function TDBFIndexFile.CloneLinkedList(Entry: PDBFLinkedListEntry): PDBFLinkedListEntry;
var
  parent, temp: PDBFLinkedListEntry;
begin
  Result := nil;
  temp := LinkedListRoot(Entry);
  while True do begin
    parent := Result;
    Result := AllocMem(SizeOf(TDBFLinkedListEntry));
    Move(temp^, Result^, SizeOf(TDBFLinkedListEntry));
    Result.Parent := parent;
    if Result.Parent <> nil then
      Result.Parent.Child := Result;
    if temp.Child = nil then
      Break;
    temp := temp.Child;
  end;
end;

class procedure TDBFIndexFile.FreeLinkedList(var Entry: PDBFLinkedListEntry);
var
  curEntry, parentEntry: PDBFLinkedListEntry;
begin
  parentEntry := LinkedListLeaf(Entry);
  repeat
    curEntry := parentEntry;
    parentEntry := parentEntry.Parent;
    FreeMem(curEntry);
  until parentEntry = nil;

  Entry := nil;
end;

{ TMDXFile }

constructor TMDXFile.Create(FileName: string; Parent: TObject; New: boolean = False);
begin
  inherited Create(FileName, Parent, New);

  FPageSize := 512;
  if New then
    CreateNew;
end;

destructor TMDXFile.Destroy;
var
  i: integer;
begin
  for i := 0 to Length(FKeyBuffers) - 1 do
    FKeyBuffers[i] := nil;

  inherited;
end;

procedure TMDXFile.CreateNew;
var
  i, idx, idxCount, len, TagOffset, headerPageNo, rootPageNo, written: integer;
  hdrBuf, buf: TBytes;
  year, month, day: Word;
  s: string;
  aStr: AnsiString;
  fieldPtr: PDBFField;
  pTag: PMDXTag;
  pIndexHdr: PIndexHeader;
begin
  idxCount := 0;
  for i := 0 to TDBFFile(FDBF).FieldCount - 1 do begin
    fieldPtr := TDBFFile(FDBF).GetField(i);
    if fieldPtr.DB7FlagMDX = DBF_FLAG_HAS_MDX then
      Inc(idxCount);
  end;
  if idxCount = 0 then
    Exit;

  FFileStream := TFileStream.Create(FFileName, fmCreate);

  SetLength(FTags, 0);
  SetLength(FIndexHeaders, 0);
  SetLength(FKeyBuffers, 0);
  SetLength(hdrBuf, FPageSize);

  if TDBFFile(FDBF).DBFFormat = dfdBaseVII then
    FHeader.MdxVersion := 3
  else
    FHeader.MdxVersion := 2;
  DecodeDate(Now, year, month, day);
  FHeader.Year := Byte(year - 1900);
  FHeader.Month := month;
  FHeader.Day := day;

  s := ExtractFileName(FFileName);
  s := Copy(s, 1, Length(s) - 4);
  aStr := AnsiString(s);
  len := Length(aStr);
  if len > 8 then
    len := 8;
  Move(PAnsiChar(aStr)^, FHeader.FileName[0], len);

  FHeader.BlockSize := 2;
  FHeader.BlockAdder := FHeader.BlockSize * FPageSize; // $400
  FHeader.ProdFlag := DBF_FLAG_HAS_MDX;
  FHeader.NumTags := $30;
  if FHeader.MdxVersion = 3 then
    FHeader.TagSize := $2B
  else
    FHeader.TagSize := $20;
  FHeader.TagsUsed := idxCount;
  FHeader.Dummy2 := 2;
  //if FHeader.MdxVersion = 3 then
  //  FHeader.Language := 0
  //else
    FHeader.Language := $57; // todo ?

  if FHeader.MdxVersion = 3 then begin
    // HeaderPage + TagsPages (5) + IndexHeaders (BlockSize * idxCount) + RootNodes (BlockSize * idxCount)
    rootPageNo := 1 + 5 + FHeader.BlockSize * idxCount;
    FHeader.NumPages := rootPageNo + FHeader.BlockSize * idxCount;
  end
  else begin
    // HeaderPage + TagsPages (3) + IndexHeaders (BlockSize * idxCount) + RootNodes (BlockSize * idxCount)
    rootPageNo := 1 + 3 + FHeader.BlockSize * idxCount;
    FHeader.NumPages := rootPageNo + FHeader.BlockSize * idxCount;
  end;
  FHeader.FreePage := 0;
  FHeader.BlockFree := 0;
  FHeader.UpdYear := Byte(year - 1900);
  FHeader.UpdMonth := month;
  FHeader.UpdDay := day;

  if FHeader.MdxVersion = 3 then
    SetLength(buf, $C00 - FPageSize) // index headers started at C00
  else
    SetLength(buf, $800 - FPageSize); // index headers started at 800

  TagOffset := FHeader.TagSize;

  if FHeader.MdxVersion = 3 then begin
    buf[$27] := 1; // ForwardTagMore ?
    headerPageNo := 6; // inc by BlockSize
  end
  else begin
    buf[$11] := 1;
    headerPageNo := 4;
  end;

  for i := 0 to TDBFFile(FDBF).FieldCount - 1 do begin
    fieldPtr := TDBFFile(FDBF).GetField(i);
    if fieldPtr.DB7FlagMDX = DBF_FLAG_HAS_MDX then begin
      if FHeader.TagsUsed > MDX_MAX_INDEX_COUNT then
        raise Exception.Create('Too much indexes');

      pTag := @buf[TagOffset];
      pTag.HeaderPageNo := headerPageNo;

      // set expression as field name
      s := TDBFFile(FDBF).GetFieldName(i);
      aStr := AnsiString(s);
      len := Length(aStr);

      if FHeader.MdxVersion = 3 then begin
        if len > Length(pTag.Ver3TagName) then
          len := Length(pTag.Ver3TagName);
        Move(PAnsiChar(aStr)^, pTag.Ver3TagName[0], len);

        pTag.Ver3TagInfo.KeyFormat := $10; // Data Field
        pTag.Ver3TagInfo.ForwardTagLess := 0;
        pTag.Ver3TagInfo.ForwardTagMore := 0;
        pTag.Ver3TagInfo.BackwardTag := 0;
        pTag.Ver3TagInfo.Reserved := 2;
        pTag.Ver3TagInfo.KeyType := Dbf7FieldTypeToIndexType[Byte(fieldPtr.DB7FType)];
        if Byte(pTag.Ver3TagInfo.KeyType) = 0 then
          raise Exception.CreateFmt('Unknown index type for field type %s', [Char(fieldPtr.DB7FType)]);
      end
      else begin
        if len > Length(pTag.Ver2TagName) then
          len := Length(pTag.Ver2TagName);
        Move(PAnsiChar(aStr)^, pTag.Ver2TagName[0], len);

        pTag.Ver2TagInfo.KeyFormat := $10; // Data Field
        pTag.Ver2TagInfo.ForwardTagLess := 0;
        pTag.Ver2TagInfo.ForwardTagMore := 0;
        pTag.Ver2TagInfo.BackwardTag := 0;
        pTag.Ver2TagInfo.Reserved := 2;
        pTag.Ver2TagInfo.KeyType := Dbf4FieldTypeToIndexType[Byte(fieldPtr.DB3FType)];
        if Byte(pTag.Ver2TagInfo.KeyType) = 0 then
          raise Exception.CreateFmt('Unknown index type for field type %s', [Char(fieldPtr.DB3FType)]);
      end;

      idx := Length(FTags);
      // store tag
      SetLength(FTags, idx + 1);
      Move(pTag^, FTags[idx], FHeader.TagSize);

      // create index header
      SetLength(FIndexHeaders, idx + 1);
      pIndexHdr := @FIndexHeaders[idx];
      pIndexHdr.RootPage := rootPageNo;
      pIndexHdr.NumPages := 2;
      pIndexHdr.KeyFormat := $10; // todo Desc, Unique, another dBaseVII has F0 here for Int/Primary
      if FHeader.MdxVersion = 3 then begin
        pIndexHdr.KeyType := pTag.Ver3TagInfo.KeyType; // C, N, D, I, +, @
        pIndexHdr.Dummy := $5700;
        pIndexHdr.KeyLen := DbfIndexTypeToLen[Byte(pIndexHdr.KeyType)];
        if pIndexHdr.KeyLen = 0 then
          pIndexHdr.KeyLen := fieldPtr.DB7Len;
      end
      else begin
        pIndexHdr.KeyType := pTag.Ver2TagInfo.KeyType; // C, N, D
        pIndexHdr.Dummy := $5700;
        pIndexHdr.KeyLen := DbfIndexTypeToLen[Byte(pIndexHdr.KeyType)];
        if pIndexHdr.KeyLen = 0 then
          pIndexHdr.KeyLen := fieldPtr.DB3Len;
      end;

      pIndexHdr.KeyRecLen := pIndexHdr.KeyLen + 4;
      pIndexHdr.MaxNumKeys := (FPageSize * FHeader.BlockSize - SizeOf(TMDXBlock) - 4) div pIndexHdr.KeyRecLen;
      pIndexHdr.Version := 1;
      Move(PAnsiChar(aStr)^, pIndexHdr.KeyDesc[0], Length(aStr));
      pIndexHdr.FirstBlock := rootPageNo;
      pIndexHdr.LastBlock := rootPageNo;
      pIndexHdr.UpdYear := Byte(year - 1900);
      pIndexHdr.UpdMonth := month;
      pIndexHdr.UpdDay := day;

      SetLength(FKeyBuffers, idx + 1);
      SetLength(FKeyBuffers[idx], FIndexHeaders[idx].KeyLen + 1);

      Inc(TagOffset, FHeader.TagSize);
      Inc(headerPageNo, FHeader.BlockSize);
      Inc(rootPageNo, FHeader.BlockSize);
    end;
  end;

  Move(FHeader, hdrBuf[0], SizeOf(FHeader));
  written := FFileStream.Write(hdrBuf[0], Length(hdrBuf));
  if written <> Length(hdrBuf) then
    raise Exception.Create('Write MDX header exception');

  written := FFileStream.Write(buf[0], Length(buf));
  if written <> Length(buf) then
    raise Exception.Create('Write MDX index tags exception');

  SetLength(buf, FPageSize * FHeader.BlockSize);
  // write IndexHeaders
  for i := 0 to Length(FIndexHeaders) - 1 do begin
    FillChar(buf[0], Length(buf), 0);
    Move(FIndexHeaders[i], buf[0], SizeOf(TIndexHeader));
    written := FFileStream.Write(buf[0], Length(buf));
    if written <> Length(buf) then
      raise Exception.Create('Write MDX index headers exception');
  end;
  // write empty root pages
  FillChar(buf[0], Length(buf), 0);
  for i := 0 to Length(FIndexHeaders) - 1 do begin
    written := FFileStream.Write(buf[0], Length(buf));
    if written <> Length(buf) then
      raise Exception.Create('Write MDX root pages exception');
  end;
end;

procedure TMDXFile.GetIndexFields(List: TStringList);
var
  i: integer;
  temp: AnsiString;
begin
  List.Clear;
  List.Sorted := True;
  List.Duplicates := dupIgnore;

  for i := 0 to Length(FIndexHeaders) - 1 do begin
  {$IFNDEF NEXTGEN}
    temp := FIndexHeaders[i].KeyDesc;
  {$ELSE}
    temp.SetLength(Length(FIndexHeaders[i].KeyDesc));
    Move(FIndexHeaders[i].KeyDesc[0], temp.Ptr^, temp.Length);
  {$ENDIF}

    // todo: separate field names from expressions
    if temp <> '' then
      List.Add(string(temp));
  end;
end;

function TMDXFile.GetIndexNo(const Expression: AnsiString): integer;
var
  i: integer;
  temp: AnsiString;
begin
  Result := -1;

  for i := 0 to Length(FIndexHeaders) - 1 do begin
  {$IFNDEF NEXTGEN}
    temp := FIndexHeaders[i].KeyDesc;
  {$ELSE}
    temp.SetLength(Length(FIndexHeaders[i].KeyDesc));
    Move(FIndexHeaders[i].KeyDesc[0], temp.Ptr^, temp.Length);
  {$ENDIF}

    if UpperCase(string(Expression)) = UpperCase(string(temp)) then begin
      Result := i;
      Break;
    end;
  end;
end;

function TMDXFile.GetIndexCount: integer;
begin
  Result := Length(FIndexHeaders);
end;

function TMDXFile.GetIndexName(IdxNo: integer): string;
begin
  if TDBFFile(FDBF).DBFFormat = dfdBaseVII then
    Result := Ver3TagNameToString(FTags[IdxNo])
  else
    Result := Ver2TagNameToString(FTags[IdxNo]);
end;

function TMDXFile.GetIndexExpression(IdxNo: integer): string;
var
  temp: AnsiString;
begin
  {$IFNDEF NEXTGEN}
    temp := FIndexHeaders[IdxNo].KeyDesc;
  {$ELSE}
    temp.SetLength(Length(FIndexHeaders[IdxNo].KeyDesc));
    Move(FIndexHeaders[IdxNo].KeyDesc[0], temp.Ptr^, temp.Length);
  {$ENDIF}
  Result := string(temp);
end;

function TMDXFile.GetIndexIsDescending(IdxNo: integer): boolean;
begin
  Result := (FIndexHeaders[IdxNo].KeyFormat and 8) <> 0;
end;

function TMDXFile.GetIndexIsUnique(IdxNo: integer): boolean;
begin
  Result := (FIndexHeaders[IdxNo].KeyFormat and $40) <> 0;
end;

function TMDXFile.GetIndexKeyType(IdxNo: integer): AnsiChar;
begin
  if TDBFFile(FDBF).DBFFormat = dfdBaseVII then
    Result := FTags[IdxNo].Ver3TagInfo.KeyType
  else
    Result := FTags[IdxNo].Ver2TagInfo.KeyType;
end;

procedure TMDXFile.Open;
var
  i, readed, TagOffset: integer;
begin
  FFileStream.Seek(LongInt(0), soFromBeginning);
  readed := FFileStream.Read(FHeader, SizeOf(TMDXHeader));
  if readed <> SizeOf(TMDXHeader) then
    raise Exception.Create('TMDXFile.Open exception');

  // todo get index field names and attributes
  Assert(FHeader.TagsUsed <= MDX_MAX_INDEX_COUNT);
  SetLength(FTags, FHeader.TagsUsed);
  SetLength(FIndexHeaders, FHeader.TagsUsed);
  SetLength(FKeyBuffers, FHeader.TagsUsed);
  TagOffset := FPageSize + FHeader.TagSize;
  for i := 0 to FHeader.TagsUsed - 1 do begin
    // read page FHeader
    FFileStream.Seek(LongInt(TagOffset + i * FHeader.TagSize), soFromBeginning);
    readed := FFileStream.Read(FTags[i], FHeader.TagSize);
    if readed <> FHeader.TagSize then
      raise Exception.Create('TMDXFile.Open tag exception');

    FFileStream.Seek(LongInt(FTags[i].HeaderPageNo * FPageSize), soFromBeginning);
    readed := FFileStream.Read(FIndexHeaders[i], SizeOf(TIndexHeader));
    if readed <> SizeOf(TIndexHeader) then
      raise Exception.Create('TIndexHeader exception');

    SetLength(FKeyBuffers[i], FIndexHeaders[i].KeyLen + 1);
  end;
end;

procedure TMDXFile.ReadBlock(BlockNo: integer; var Block: TBytes);
var
  readed: integer;
begin
  SetLength(Block, FHeader.BlockSize * FPageSize);
  FFileStream.Seek(LongInt(BlockNo * FPageSize), soFromBeginning);
  readed := FFileStream.Read(Block, FHeader.BlockSize * FPageSize);
  if readed <> FHeader.BlockSize * FPageSize then
    raise Exception.Create('Read FPageSize exception');
end;

procedure TMDXFile.WriteBlock(BlockNo: integer; const Block: TBytes);
var
  written: integer;
begin
  FFileStream.Seek(LongInt(BlockNo * FPageSize), soFromBeginning);
  written := FFileStream.Write(Block, FHeader.BlockSize * FPageSize);
  if written <> FHeader.BlockSize * FPageSize then
    raise Exception.Create('Write FPageSize exception');
end;

procedure TMDXFile.WriteHeader;
var
  written: integer;
begin
  // todo upd year, month, day
  FFileStream.Seek(LongInt(0), soFromBeginning);
  written := FFileStream.Write(FHeader, SizeOf(TMDXHeader));
  if written <> SizeOf(TMDXHeader) then
    raise Exception.Create('Write header exception');
end;

procedure TMDXFile.WriteIndexHeader(IdxNo: integer);
var
  written: integer;
begin
  FFileStream.Seek(LongInt(FTags[IdxNo].HeaderPageNo * FPageSize), soFromBeginning);
  written := FFileStream.Write(FIndexHeaders[IdxNo], SizeOf(TIndexHeader));
  if written <> SizeOf(TIndexHeader) then
    raise Exception.Create('TIndexHeader size exception');
end;

function TMDXFile.CreateBlock(IdxNo: integer; out BlockNo: integer): TBytes;
var
  pBlock: PMDXBlock;
begin
  // todo if FHeader.FreePage ??? reuse
  SetLength(Result, FHeader.BlockSize * FPageSize);
  pBlock := PMDXBlock(@Result[0]);
  pBlock.PrevBlock := FIndexHeaders[IdxNo].LastBlock;
  BlockNo := FHeader.NumPages;
  // write block here just in case of errors after?

  Inc(FIndexHeaders[IdxNo].NumPages, FHeader.BlockSize);
  FIndexHeaders[IdxNo].LastBlock := BlockNo;
  WriteIndexHeader(IdxNo);

  Inc(FHeader.NumPages, FHeader.BlockSize);
  WriteHeader;
end;

function TMDXFile.GetEntry(const Block: TBytes; IdxNo, EntryNo: integer; out Valid: boolean): PMDXEntry;
var
  pBlock: PMDXBlock;
begin
  pBlock := PMDXBlock(@Block[0]);
  Result := @Block[SizeOf(TMDXBlock) + EntryNo * FIndexHeaders[IdxNo].KeyRecLen];
  Valid := ((Result.RecBlockNo <> 0) and (EntryNo <= pBlock.NumEntries)) or (EntryNo < pBlock.NumEntries);
end;

function TMDXFile.GetEntryValue(Entry: PMDXEntry; IdxNo: integer): PAnsiChar;
begin
  FillChar(FKeyBuffers[IdxNo][0], Length(FKeyBuffers[IdxNo]), 0); // null terminated for AnsiString, suppose to be always same size and 0 at the same position
  Move(Entry.KeyData, FKeyBuffers[IdxNo][0], FIndexHeaders[IdxNo].KeyLen);
  Result := @FKeyBuffers[IdxNo][0];
end;

function TMDXFile.CompareEntryValue(Entry: PMDXEntry; IdxNo: integer; Value: PAnsiChar): integer;
begin
  Result := Compare(GetEntryValue(Entry, IdxNo), Value, FIndexHeaders[IdxNo].KeyType);
end;

function TMDXFile.GetIsLeaf(const Block: TBytes; IdxNo: integer): boolean;
var
  pEntry: PMDXEntry;
  valid: boolean;
begin
  pEntry := GetEntry(block, IdxNo, PMDXBlock(@block[0]).NumEntries, valid);
  Result := pEntry.RecBlockNo = 0; // is leaf = 0, else right block
end;

procedure TMDXFile.SetIsLeaf(var Block: TBytes; IdxNo: integer);
var
  //len, left: integer;
  pEntry: PMDXEntry;
  valid: boolean;
begin
  pEntry := GetEntry(block, IdxNo, PMDXBlock(@block[0]).NumEntries, valid);
  {len := RecLen;
  left := FHeader.BlockSize * FPageSize - (SizeOf(TMDXBlock) + PMDXBlock(@block[0]).NumEntries * RecLen);
  if len > left then
    len := left;
  FillChar(pEntry^, len, 0);}
  pEntry.RecBlockNo := 0;
end;

function TMDXFile.IncEntryNo(Entry: PDBFLinkedListEntry; IdxNo: integer): boolean;
var
  block: TBytes;
  pEntry: PMDXEntry;
  valid: boolean;
begin
  Result := True;
  Inc(Entry.EntryNo);
  ReadBlock(Entry.BlockNo, block);
  if ((Entry.EntryNo >= PMDXBlock(@block[0]).NumEntries) and (Entry.IsLeaf)) // leaf has extra node as zeros
    or ((Entry.EntryNo > PMDXBlock(@block[0]).NumEntries) and not Entry.IsLeaf) // other nodes as right pointer
    then begin
    // update higher node
    if Entry.Parent = nil then
      Result := False
    else
      Result := IncEntryNo(Entry.Parent, IdxNo);
  end;

  // reassign child
  if not Result then
    Dec(Entry.EntryNo)
  else begin
    ReadBlock(Entry.BlockNo, block);
    pEntry := GetEntry(block, IdxNo, Entry.EntryNo, valid);
    if not valid then begin
      Dec(Entry.EntryNo);
      Result := False;
    end
    else if Entry.Child <> nil then begin
      Entry.Child.BlockNo := pEntry.RecBlockNo;
      // start from 0 of next node
      Entry.Child.EntryNo := 0;
    end;
  end;
end;

function TMDXFile.DecEntryNo(Entry: PDBFLinkedListEntry; IdxNo: integer): boolean;
var
  block: TBytes;
  pEntry: PMDXEntry;
  valid: boolean;
begin
  Result := True;
  Dec(Entry.EntryNo);
  if Entry.EntryNo < 0 then begin
    // update higher node
    if Entry.Parent = nil then
      Result := False
    else
      Result := DecEntryNo(Entry.Parent, IdxNo);
  end;

  // reassign child
  if not Result then
    Dec(Entry.EntryNo)
  else begin
    ReadBlock(Entry.BlockNo, block);
    pEntry := GetEntry(block, IdxNo, Entry.EntryNo, valid);
    if not valid then begin
      Inc(Entry.EntryNo); // Dec(Entry.EntryNo);
      Result := False;
    end
    else if Entry.Child <> nil then begin
      Entry.Child.BlockNo := pEntry.RecBlockNo;
      // start from end of next node
      ReadBlock(Entry.Child.BlockNo, block);
      if Entry.Child.IsLeaf then
        Entry.Child.EntryNo := PMDXBlock(@block[0]).NumEntries - 1
      else
        Entry.Child.EntryNo := PMDXBlock(@block[0]).NumEntries;
    end;
  end;
end;

{ Search }

function TMDXFile.GetLeftmostEntry(IdxNo: integer): PDBFLinkedListEntry;
var
  block: TBytes;
  blockNo: integer;
  parent: PDBFLinkedListEntry;
  valid: boolean;
  pEntry: PMDXEntry;
begin
  Result := nil;
  blockNo := 0;
  while True do begin
    if blockNo = 0 then // read root page
      blockNo := FIndexHeaders[IdxNo].RootPage;
    parent := Result;
    Result := AllocMem(SizeOf(TDBFLinkedListEntry));
    Result.Parent := parent;
    // Result.Child := nil;
    if parent <> nil then
      parent.Child := Result;
    ReadBlock(blockNo, block);
    Result.BlockNo := blockNo;
    Result.EntryNo := 0;
    Result.IsLeaf := GetIsLeaf(block, IdxNo);
    if Result.IsLeaf then
      Break;

    Assert(PMDXBlock(@block[0]).NumEntries > 0);
    pEntry := GetEntry(block, IdxNo, 0, valid);
    if not valid then
      Break;
    blockNo := pEntry.RecBlockNo;
  end;
end;

function TMDXFile.GetRightmostEntry(IdxNo: integer): PDBFLinkedListEntry;
var
  block: TBytes;
  pBlock: PMDXBlock;
  blockNo: integer;
  parent: PDBFLinkedListEntry;
  valid: boolean;
  pEntry: PMDXEntry;
begin
  Result := nil;
  blockNo := 0;
  while True do begin
    if blockNo = 0 then // read root page
      blockNo := FIndexHeaders[IdxNo].RootPage;
    parent := Result;
    Result := AllocMem(SizeOf(TDBFLinkedListEntry));
    Result.Parent := parent;
    // Result.Child := nil;
    if parent <> nil then
      parent.Child := Result;
    ReadBlock(blockNo, block);
    pBlock := PMDXBlock(@block[0]);
    Result.BlockNo := blockNo;
    Result.IsLeaf := GetIsLeaf(block, IdxNo);
    if not Result.IsLeaf then
      Result.EntryNo := pBlock.NumEntries
    else
      Result.EntryNo := pBlock.NumEntries - 1;
    if Result.IsLeaf then
      Break;

    Assert(PMDXBlock(@block[0]).NumEntries > 0);
    pEntry := GetEntry(block, IdxNo, Result.EntryNo, valid);
    if not valid then
      Break;
    blockNo := pEntry.RecBlockNo;
  end;
end;

function TMDXFile.FindFirstEntry(IdxNo: integer; Value: PAnsiChar; out IsFound: boolean): PDBFLinkedListEntry;
begin
  Result := Find(nil, 0, IdxNo, Value, IsFound);
end;

function TMDXFile.FindLastEntry(IdxNo: integer; Value: PAnsiChar; out IsFound: boolean): PDBFLinkedListEntry;
var
  FirstEntry: PDBFLinkedListEntry;
begin
  FirstEntry := Find(nil, 0, idxNo, Value, IsFound);
  if IsFound then begin
    Result := GetEqualRightEntry(FirstEntry, IdxNo, Value, IsFound);
    FreeLinkedList(FirstEntry);
  end
  else
    Result := FirstEntry;
end;

function TMDXFile.GetEqualRightEntry(FirstEntry: PDBFLinkedListEntry; IdxNo: integer; Value: PAnsiChar; out IsFound: boolean): PDBFLinkedListEntry;
var
  block: TBytes;
  wasFound: boolean;
  i, cmpResult: integer;
  pEntry: PMDXEntry;
  valid: boolean;
begin
  // returns rightmost equal
  Result := CloneLinkedList(FirstEntry);
  Result := LinkedListLeaf(Result);
  IsFound := False;
  wasFound := False;
  while True do begin
    ReadBlock(Result.BlockNo, block);
    // current EntryNo suppose to be from Find, start from it to have found True and try IncEntryNo
    for i := Result.EntryNo to PMDXBlock(@block[0]).NumEntries - 1 do begin
      pEntry := GetEntry(block, IdxNo, i, valid);
      Assert(valid);
      cmpResult := CompareEntryValue(pEntry, IdxNo, Value);
      if cmpResult <> 0 then begin
        if wasFound and (i = 0) then // we incremented before, but new node has no equal
          DecEntryNo(Result, IdxNo);
        Exit;
      end;
      IsFound := True;
      Result.EntryNo := i;
    end;

    if IsFound then begin // try next node, current contains equal at last entry
      if not IncEntryNo(Result, IdxNo) then // eof
        Break;
      wasFound := True;
    end;
  end;
end;

function TMDXFile.Find(Parent: PDBFLinkedListEntry; BlockNo, IdxNo: integer; Value: PAnsiChar; out IsFound: boolean): PDBFLinkedListEntry;
var
  block: TBytes;
  pBlock: PMDXBlock;
  i, cmpResult: integer;
  pEntry: PMDXEntry;
  found, isDescending, valid: boolean;
begin
  // finds leftmost equal or entryNo above (ASC) or below (DESC)
  // fills Nodes with left position of equal (or where it suppose to be if not found)
  IsFound := False;
  Result := AllocMem(SizeOf(TDBFLinkedListEntry));
  Result.Parent := Parent;
  // Result.Child := nil;
  if Parent <> nil then
    Parent.Child := Result;

  if BlockNo = 0 then
    Result.BlockNo := FIndexHeaders[IdxNo].RootPage
  else
    Result.BlockNo := BlockNo;
  ReadBlock(Result.BlockNo, block);
  pBlock := PMDXBlock(@block[0]);
  Result.IsLeaf := GetIsLeaf(block, IdxNo);

  isDescending := GetIndexIsDescending(IdxNo);

  if Result.IsLeaf then begin
    found := False;
    for i := 0 to pBlock.NumEntries - 1 do begin
      pEntry := GetEntry(block, IdxNo, i, valid);
      Assert(valid);
      cmpResult := CompareEntryValue(pEntry, IdxNo, Value);
      if (not isDescending and (cmpResult >= 0)) or (isDescending and (cmpResult <= 0)) then begin
        // duplicates possible to the right
        Result.EntryNo := i;
        IsFound := cmpResult = 0;
        found := True;
        Break;
      end;
    end;
    if not found then // set position
      if not isDescending then begin // to rigth from current
        //Result.EntryNo := pBlock.NumEntries - 1;
        //IncEntryNo(Result, IdxNo);
        Result.EntryNo := pBlock.NumEntries;
      end
      else begin // to left from current
        //Result.EntryNo := 0;
        //DecEntryNo(Result, IdxNo);
        Result.EntryNo := 0; //-1;
      end;
  end
  else begin
    // get proper block
    found := False;
    for i := 0 to pBlock.NumEntries - 1 do begin
      pEntry := GetEntry(block, IdxNo, i, valid);
      Assert(valid);
      cmpResult := CompareEntryValue(pEntry, IdxNo, Value);
      if (not isDescending and (cmpResult >= 0)) or (isDescending and (cmpResult <= 0)) then begin // goto left block pointer
        Result.EntryNo := i;
        Result := Find(Result, pEntry.RecBlockNo, IdxNo, Value, IsFound);
        found := True;
        Break;
      end;
    end;
    if not found then begin // goto right block
      Result.EntryNo := pBlock.NumEntries;
      pEntry := GetEntry(block, IdxNo, pBlock.NumEntries, valid);
      Assert(valid);
      Result := Find(Result, pEntry.RecBlockNo, IdxNo, Value, IsFound);
    end;
  end;
end;

procedure TMDXFile.FillListByEntries(FirstEntry, LastEntry: PDBFLinkedListEntry; IdxNo: integer; List: TList);
var
  lastEntryNo: integer;
  block: TBytes;
  pEntry: PMDXEntry;
  valid: boolean;
begin
  FirstEntry := LinkedListLeaf(FirstEntry);
  LastEntry := LinkedListLeaf(LastEntry);

  while True do begin
    ReadBlock(FirstEntry.BlockNo, block);
    if FirstEntry.BlockNo = LastEntry.BlockNo then
      lastEntryNo := LastEntry.EntryNo
    else
      lastEntryNo := PMDXBlock(@block[0]).NumEntries - 1;

    while FirstEntry.EntryNo <= lastEntryNo do begin
      pEntry := GetEntry(block, IdxNo, FirstEntry.EntryNo, valid);
      Assert(valid);
      List.Add(Pointer(NativeUInt(pEntry.RecBlockNo)));
      Inc(FirstEntry.EntryNo);
    end;

    if FirstEntry.BlockNo = LastEntry.BlockNo then
      Break;
    if not IncEntryNo(FirstEntry, IdxNo) then
      Break;
  end;
end;

procedure TMDXFile.CheckPathByEntries(FirstEntry, LastEntry: PDBFLinkedListEntry; IdxNo: integer; List: TList);
var
  i: integer;
  tempList: TList;
  block: TBytes;
  found: boolean;
  temp: PDBFLinkedListEntry;
begin
  FirstEntry := LinkedListLeaf(FirstEntry);
  LastEntry := LinkedListLeaf(LastEntry);

  tempList := TList.Create;
  try
    while True do begin
      found := False;
      for i := 0 to tempList.Count - 1 do
        if FirstEntry.BlockNo = PDBFLinkedListEntry(tempList[i]).BlockNo then begin
          List.Add(CloneLinkedList(tempList[i]));
          List.Add(CloneLinkedList(FirstEntry));
          found := True;
          Break;
        end;

      if not found then
        tempList.Add(CloneLinkedList(FirstEntry));

      if FirstEntry.BlockNo = LastEntry.BlockNo then
        Exit;

      ReadBlock(FirstEntry.BlockNo, block);
      FirstEntry.EntryNo := PMDXBlock(@block[0]).NumEntries - 1;
      if not IncEntryNo(FirstEntry, IdxNo) then
        raise Exception.Create('IncEntryNo Error');
    end;
  finally
    for i := 0 to tempList.Count - 1 do begin
      temp := tempList[i];
      FreeLinkedList(PDBFLinkedListEntry(temp));
    end;
    tempList.Free;
  end;
end;

{ Tree manipulation }

procedure TMDXFile.RemoveEntry(Entry: PDBFLinkedListEntry; IdxNo: integer; var Block: TBytes; EntryNo: integer);
var
  i, recLen: integer;
  pBlock: PMDXBlock;
  validFrom, validTo: boolean;
begin
  recLen := FIndexHeaders[IdxNo].KeyRecLen;

  pBlock := PMDXBlock(@Block[0]);
  if EntryNo < pBlock.NumEntries - 1 then begin
    // move entries
    for i := EntryNo to pBlock.NumEntries - 1 do
      Move(PtrOffset(pBlock, SizeOf(TMDXBlock) + (i + 1) * recLen)^, PtrOffset(pBlock, SizeOf(TMDXBlock) + i * recLen)^, recLen);
    // copy right offset
    if not Entry.IsLeaf then
      GetEntry(Block, IdxNo, pBlock.NumEntries, validTo).RecBlockNo := GetEntry(Block, IdxNo, pBlock.NumEntries + 1, validFrom).RecBlockNo;
  end;

  Dec(PMDXBlock(@block[0]).NumEntries);
end;

procedure TMDXFile.InsertIntoNode(var Entry: PDBFLinkedListEntry; IdxNo, LeftRecBlockNo, RightBlockNo: integer; Value: PAnsiChar);
var
  recLen: integer;

  procedure InsertEntry(var Block: TBytes; EntryNo: integer);
  var
    i: integer;
    pBlock: PMDXBlock;
    validFrom, validTo: boolean;
  begin
    pBlock := PMDXBlock(@Block[0]);
    // copy right offset
    if not Entry.IsLeaf then
      GetEntry(Block, IdxNo, pBlock.NumEntries + 1, validTo).RecBlockNo := GetEntry(Block, IdxNo, pBlock.NumEntries, validFrom).RecBlockNo;
    // move entries
    for i := pBlock.NumEntries - 1 downto EntryNo do
      Move(PtrOffset(pBlock, SizeOf(TMDXBlock) + i * recLen)^, PtrOffset(pBlock, SizeOf(TMDXBlock) + (i + 1) * recLen)^, recLen);

    Inc(PMDXBlock(@block[0]).NumEntries);
  end;

  procedure SetEntry(var Block: TBytes; EntryNo: integer);
  var
    pEntry: PMDXEntry;
    valid: boolean;
  begin
    // set new entry RecBlockNo and Key
    pEntry := GetEntry(Block, IdxNo, EntryNo, valid);
    pEntry.RecBlockNo := LeftRecBlockNo;
    Move(Value^, pEntry.KeyData, FIndexHeaders[IdxNo].KeyLen);
    if not Entry.IsLeaf then
      GetEntry(Block, IdxNo, EntryNo + 1, valid).RecBlockNo := RightBlockNo;

    if FIndexHeaders[IdxNo].KeyExist = 0 then begin
      FIndexHeaders[IdxNo].Version := 2;
      FIndexHeaders[IdxNo].KeyExist := 1;
      WriteIndexHeader(IdxNo);
    end;
  end;

  procedure ClearEmptySpace(var Block: TBytes; EntryNo: integer);
  var
    from, len: integer;
  begin
    if EntryNo < FIndexHeaders[IdxNo].MaxNumKeys then begin
      from := SizeOf(TMDXBlock) + EntryNo * recLen;
      if not Entry.IsLeaf then
        Inc(from, SizeOf(integer));
      len := FHeader.BlockSize * FPageSize - from;
      FillChar(PtrOffset(@Block[0], from)^, len, 0);
    end;
  end;

var
  count, insertInto, blockNo, newBlockNo, pivot: integer;
  block, newBlock: TBytes;
  pBlock, pNewBlock: PMDXBlock;
  valid, validFrom, validTo: boolean;
  pEntry: PMDXEntry;
begin
  recLen := FIndexHeaders[IdxNo].KeyRecLen;

  if Entry = nil then begin
    // make new root
    Entry := AllocMem(SizeOf(TDBFLinkedListEntry));
    // Entry.IsLeaf := False;

    // make new node
    block := CreateBlock(IdxNo, blockNo);

    Entry.BlockNo := blockNo;
    Entry.EntryNo := 0;

    // update TIndexHeader and root page
    FIndexHeaders[IdxNo].RootPage := blockNo;
    //FIndexHeaders[IdxNo].Version := 3; // ??
    WriteIndexHeader(IdxNo);

    SetEntry(block, Entry.EntryNo);
    PMDXBlock(@block[0]).NumEntries := 1;
    WriteBlock(blockNo, block);
  end
  else begin
    blockNo := Entry.BlockNo;
    ReadBlock(blockNo, block);
    pBlock := PMDXBlock(@block[0]);
    insertInto := Entry.EntryNo;

    // if room in node insert
    if pBlock.NumEntries < FIndexHeaders[IdxNo].MaxNumKeys then begin
      InsertEntry(block, insertInto);
      SetEntry(block, insertInto);

      if Entry.IsLeaf then
        SetIsLeaf(block, IdxNo);
      WriteBlock(blockNo, block);
    end
    else begin
      // split and promote
      if insertInto >= FIndexHeaders[IdxNo].MaxNumKeys then
        count := insertInto
      else begin
        pivot := (FIndexHeaders[IdxNo].MaxNumKeys + 1) div 2; // HalfKeysPerNode
        count := pivot;
        if not GetIndexIsDescending(IdxNo) then begin
          if insertInto < pivot then
            Dec(count)
          else if insertInto > pivot then
            Inc(count);
        end
        else
          if insertInto < pivot then
            Dec(count, 2)
          else if insertInto > pivot then
            Inc(count, 2);
      end;

      // make new node
      newBlock := CreateBlock(IdxNo, newBlockNo);
      pNewBlock := PMDXBlock(@newBlock[0]);
      // move rigth part to new node
      if insertInto < FIndexHeaders[IdxNo].MaxNumKeys then
        Move(PtrOffset(pBlock, SizeOf(TMDXBlock) + count * recLen)^, PtrOffset(pNewBlock, SizeOf(TMDXBlock))^, (pBlock.NumEntries - count) * recLen);
      // set entryNo
      pNewBlock.NumEntries := pBlock.NumEntries - count;
      // copy offset to right block
      if not Entry.IsLeaf then
        GetEntry(newBlock, IdxNo, pNewBlock.NumEntries, validTo).RecBlockNo := GetEntry(Block, IdxNo, pBlock.NumEntries, validFrom).RecBlockNo;
      // clear the rest, temporary
      ClearEmptySpace(block, count);
      // set entryNo
      pBlock.NumEntries := count;

      if insertInto < count then begin
        InsertEntry(block, insertInto);
        SetEntry(block, insertInto);
      end
      else begin
        insertInto := insertInto - count;
        InsertEntry(newBlock, insertInto);
        SetEntry(newBlock, insertInto);
      end;

      // set isLeaf sign or rightBlockNo
      if Entry.IsLeaf then begin
        SetIsLeaf(block, IdxNo);
        SetIsLeaf(newBlock, IdxNo);
      end;
      WriteBlock(newBlockNo, newBlock);

      // update TIndexHeader
      //FIndexHeaders[IdxNo].Version := 3;
      //WriteIndexHeader(IdxNo);

      // add current node last entry key to higher node (promote)
      pEntry := GetEntry(block, IdxNo, pBlock.NumEntries - 1, valid);
      Assert(valid);
      InsertIntoNode(Entry.Parent, IdxNo, blockNo, newBlockNo, PAnsiChar(PtrOffset(pEntry, SizeOf(integer))));
      Entry.Parent.Child := Entry;
      if not Entry.IsLeaf then begin
        RemoveEntry(Entry, IdxNo, block, pBlock.NumEntries - 1);
        ClearEmptySpace(block, pBlock.NumEntries);
      end;
      WriteBlock(blockNo, block);
    end;
  end;
end;

{function TMDXFile.GetTagCount: integer;
begin
  Result := Length(FTags);
end;

function TMDXFile.GetTag(Index: integer): TMDXTag;
begin
  Result := FTags[Index];
end;}

procedure TMDXFile.Add(IdxNo, RecNo: integer; Value: PAnsiChar);
var
  entry: PDBFLinkedListEntry;
  found: boolean;
begin
{$IFDEF LOG_PACKETS}
  AddIndexStartTick := GetTickCount;
{$ENDIF}
  if not GetIndexIsDescending(IdxNo) then begin
    entry := FindLastEntry(IdxNo, Value, found);
    if found then
      IncEntryNo(entry, IdxNo);
  end
  else begin
    entry := FindFirstEntry(IdxNo, Value, found);
    if found then
      DecEntryNo(entry, IdxNo);
  end;

  if not GetIndexIsUnique(IdxNo) or not found then begin
    // index file RecNo 1 based
    Assert(entry.BlockNo > 0);
    InsertIntoNode(entry, IdxNo, RecNo + 1, 0, Value);
  end;
  FreeLinkedList(entry);
{$IFDEF LOG_PACKETS}
  AddIndexTickCount := AddIndexTickCount + GetTickCount - AddIndexStartTick;
{$ENDIF}
end;

procedure TMDXFile.Delete(IdxNo, RecNo: integer; Value: PAnsiChar);
var
  FirstEntry, LastEntry: PDBFLinkedListEntry;
  found, recNoFound: boolean;
  lastEntryNo: integer;
  block: TBytes;
  pEntry: PMDXEntry;
  valid: boolean;
begin
  FirstEntry := FindFirstEntry(IdxNo, Value, found);
  if found then begin
    LastEntry := GetEqualRightEntry(FirstEntry, idxNo, Value, found);

    recNoFound := False;
    while True do begin
      ReadBlock(FirstEntry.BlockNo, block);
      if FirstEntry.BlockNo = LastEntry.BlockNo then
        lastEntryNo := LastEntry.EntryNo
      else
        lastEntryNo := PMDXBlock(@block[0]).NumEntries - 1;

      while FirstEntry.EntryNo <= lastEntryNo do begin
        pEntry := GetEntry(block, IdxNo, FirstEntry.EntryNo, valid);
        Assert(valid);

        if pEntry.RecBlockNo = RecNo + 1 then begin
          // index file RecNo 1 based
          recNoFound := True;
          RemoveEntry(FirstEntry, IdxNo, block, FirstEntry.EntryNo);
          WriteBlock(FirstEntry.BlockNo, block);
          Break;
        end;
        Inc(FirstEntry.EntryNo);
      end;

      if recNoFound or (FirstEntry.BlockNo = LastEntry.BlockNo) then
        Break;
      if not IncEntryNo(FirstEntry, IdxNo) then
        Break;
    end;
    FreeLinkedList(LastEntry);
  end;
  FreeLinkedList(FirstEntry);
end;

{ TCDXFile }

constructor TCDXFile.Create(FileName: string; Parent: TObject; New: boolean = False);
begin
  inherited Create(FileName, Parent, New);

  FPageSize := 512; // 1024;
  // todo new
end;

procedure TCDXFile.ReadBlock(BlockNo: integer; var Block: TBytes);
var
  readed: integer;
begin
  SetLength(Block, FPageSize);
  FFileStream.Seek(LongInt(BlockNo), soFromBeginning);
  readed := FFileStream.Read(Block, FPageSize);
  if readed <> FPageSize then
    raise Exception.Create('Read FPageSize exception');
end;

procedure TCDXFile.WriteBlock(BlockNo: integer; const Block: TBytes);
var
  written: integer;
begin
  FFileStream.Seek(LongInt(BlockNo), soFromBeginning);
  written := FFileStream.Write(Block, FPageSize);
  if written <> FPageSize then
    raise Exception.Create('Write FPageSize exception');
end;

function TCDXFile.GetIsLeaf(PNode: PCDXCompactIndexNode; IdxNo: integer): boolean;
begin
  Result := (PNode.Attributes and CDX_NODETYPE_LEAF) <> 0;
end;

procedure TCDXFile.GetIndexFields(List: TStringList);
var
  i: integer;
begin
  List.Clear;
  List.Sorted := True;
  List.Duplicates := dupIgnore;
  for i := 0 to Length(FIndexInfos) - 1 do
    if FIndexInfos[i].Name <> '' then
      List.Add(string(FIndexInfos[i].Name));
end;

procedure TCDXFile.ExtractIdxInfo(PNode: PCDXCompactIndexNode; Idx: integer; var CompKeyInfo: TCDXCompKeyInfo);
var
  i: integer; // int64 ?
begin
  i := PInteger(@PNode.IndexKeys[Idx * PNode.NumBytesRecNo])^;

  CompKeyInfo.RecNo := i and PNode.RecNumMask;
  i := i shr PNode.NumBitsRecNo;

  CompKeyInfo.DupCount := i and PNode.DupCountMask;
  i := i shr PNode.NumBitsDupCount;

  CompKeyInfo.TrailCount := i and PNode.TrailCountMask;
  //i := i shr PNode.NumBitsTrailCount;
end;

function TCDXFile.GetIndexKey(PNode: PCDXCompactIndexNode; KeyLen: integer; var Offs: integer;
  const CompKeyInfo: TCDXCompKeyInfo; var PrevKey: TBytes): TBytes;
var
  start, len, into: integer;
begin
  start := Offs - (KeyLen - CompKeyInfo.TrailCount - CompKeyInfo.DupCount);
  len := Offs - start;
  SetLength(Result, KeyLen + 1);

  into := 0;
  if (CompKeyInfo.DupCount > 0) and (Length(PrevKey) >= CompKeyInfo.DupCount) then begin
    Move(PrevKey[0], Result[0], CompKeyInfo.DupCount);
    into := CompKeyInfo.DupCount;
  end;

  if len > 0 then
    Move(PtrOffset(PNode, start)^, Result[into], len);
  Result[into + len] := 0; // zero for PChar

  Offs := start;
  SetLength(PrevKey, Length(Result));
  Move(Result[0], PrevKey[0], Length(Result));
end;

function TCDXFile.ExtractCdxNode(PNode: PCDXCompactIndexNode; IdxNo: integer): TCDXKeyInfoArray;
var
  i, offs, keyLen: integer;
  compKeyInfo: TCDXCompKeyInfo;
  pKeyInfo: PCDXNodeKeyInfo;
  prevKey: TBytes;
begin
  Result := nil;

  if IdxNo < 0 then
    keyLen := FHeader.KeyLength
  else
    keyLen := FIndexInfos[IdxNo].KeyLength;

  if (PNode.Attributes and CDX_NODETYPE_LEAF) <> 0 then begin // root the same + CDX_NODETYPE_LEAF
    offs := SizeOf(TCDXCompactIndexNode); // keys at the end of block
    prevKey := nil;
    SetLength(Result, PNode.NumOfKeys);

    for i := 0 to PNode.NumOfKeys - 1 do begin
      ExtractIdxInfo(PNode, i, compKeyInfo);
      Result[i].Key := GetIndexKey(PNode, keyLen, offs, compKeyInfo, prevKey);
      Result[i].RecNo := compKeyInfo.RecNo;
    end;
  end
  else {if (PNode.Attributes = CDX_NODETYPE_INDEX) or ((PNode.Attributes and CDX_NODETYPE_ROOT) <> 0) then} begin
    // interior
    // key of KeyLength
    // RecNo bigendian
    // file offset bigendian
    offs := 12; // start of data_pool
    SetLength(Result, PNode.NumOfKeys);
    for i := 0 to PNode.NumOfKeys - 1 do begin
      SetLength(Result[i].Key, keyLen);
      Move(PtrOffset(PNode, offs)^, Result[i].Key[0], keyLen);
      Inc(offs, keyLen);
      pKeyInfo := PCDXNodeKeyInfo(PtrOffset(PNode, offs));
      Result[i].RecNo := FastSwap(pKeyInfo.RecNo);
      Result[i].Offset := FastSwap(pKeyInfo.Offset);
      Inc(offs, SizeOf(TCDXNodeKeyInfo));
    end;
  end;
end;

procedure TCDXFile.Open;
var
  i, readed, len: integer;
  block: TBytes;
  pNode: PCDXCompactIndexNode;
  keyInfos: TCDXKeyInfoArray;
  hdr: TCDXHeader;
  fieldNo: integer;
begin
  FFileStream.Seek(LongInt(0), soFromBeginning);
  readed := FFileStream.Read(FHeader, SizeOf(TCDXHeader));
  if readed <> SizeOf(TCDXHeader) then
    raise Exception.Create('TCDXFile.Open exception');

  // get Root pages as RecNo
  ReadBlock(FHeader.RootNode, block);
  pNode := PCDXCompactIndexNode(@block[0]);

  keyInfos := ExtractCdxNode(pNode, -1);

  SetLength(FIndexInfos, Length(keyInfos));
  for i := 0 to Length(keyInfos) - 1 do begin
    FFileStream.Seek(LongInt(keyInfos[i].RecNo), soFromBeginning);
    readed := FFileStream.Read(hdr, SizeOf(TCDXHeader));
    if readed <> SizeOf(TCDXHeader) then
      raise Exception.Create('TCDXFile node exception');

    len := hdr.TotalExprLen - hdr.ForExprLen;
    Assert(len > 0);
    SetLengthA(FIndexInfos[i].Name, len);
    Move(hdr.KeyPool[0], PAnsiChar(FIndexInfos[i].Name)^, len);

    fieldNo := TDBFFile(FDBF).GetFieldNo(string(FIndexInfos[i].Name));
    if fieldNo >= 0 then
      FIndexInfos[i].KeyType := TDBFFile(FDBF).GetFieldType(fieldNo)
    else
      raise Exception.CreateFmt('Unknown index type of IdxNo %d', [i]);

    FIndexInfos[i].IsDesc := hdr.Desc <> 0;
    FIndexInfos[i].RootNode := hdr.RootNode;
    FIndexInfos[i].KeyLength := hdr.KeyLength;
    FIndexInfos[i].Options := hdr.Options;
  end;
end;

function TCDXFile.GetIndexNo(const Expression: AnsiString): integer;
var
  i: integer;
begin
  Result := -1;

  for i := 0 to Length(FIndexInfos) - 1 do begin
    if UpperCase(string(Expression)) = UpperCase(string(FIndexInfos[i].Name)) then begin
      Result := i;
      Break;
    end;
  end;
end;

function TCDXFile.GetIndexCount: integer;
begin
  Result := Length(FIndexInfos);
end;

function TCDXFile.GetIndexName(IdxNo: integer): string;
begin
  // one of them index name, another looks same but lowercase (in every index description)
  // VFP creates by default as same names as field names
  Result := string(FIndexInfos[IdxNo].Name);
end;

function TCDXFile.GetIndexExpression(IdxNo: integer): string;
begin
  Result := string(FIndexInfos[IdxNo].Name);
end;

function TCDXFile.GetIndexIsDescending(IdxNo: integer): boolean;
begin
  Result := FIndexInfos[IdxNo].IsDesc;
end;

function TCDXFile.GetIndexIsUnique(IdxNo: integer): boolean;
begin
  Result := (FIndexInfos[IdxNo].Options and 1) <> 0;
end;

function TCDXFile.GetIndexKeyType(IdxNo: integer): AnsiChar;
begin
  Result := FIndexInfos[IdxNo].KeyType;
end;

function TCDXFile.IncEntryNo(Entry: PDBFLinkedListEntry; IdxNo: integer): boolean;
var
  block: TBytes;
  pNode: PCDXCompactIndexNode;
begin
  Result := True;
  Inc(Entry.EntryNo);
  ReadBlock(Entry.BlockNo, block);
  pNode := PCDXCompactIndexNode(@block[0]);
  if Entry.EntryNo >= pNode.NumOfKeys then begin
    // update higher node
    if (Entry.Parent = nil) or (pNode.RightNode = -1) then begin
      Result := False;
      Dec(Entry.EntryNo);
    end
    else begin
      Result := IncEntryNo(Entry.Parent, IdxNo);
      Assert(Result = True); // suppose to be True
      Entry.BlockNo := pNode.RightNode;
      // start from 0 of next node
      Entry.EntryNo := 0;
    end;
  end;
end;

function TCDXFile.DecEntryNo(Entry: PDBFLinkedListEntry; IdxNo: integer): boolean;
var
  block: TBytes;
  pNode: PCDXCompactIndexNode;
begin
  Result := True;
  Dec(Entry.EntryNo);
  ReadBlock(Entry.BlockNo, block);
  pNode := PCDXCompactIndexNode(@block[0]);
  if Entry.EntryNo < 0 then begin
    // update higher node
    if (Entry.Parent = nil) or (pNode.LeftNode = -1) then begin
      Result := False;
      Inc(Entry.EntryNo);
    end
    else begin
      Assert(Result = True); // suppose to be True
      Entry.BlockNo := pNode.LeftNode;
      // start from end of next node
      ReadBlock(Entry.BlockNo, block);
      Entry.EntryNo := PCDXCompactIndexNode(@block[0]).NumOfKeys - 1;
    end;
  end;
end;

{ Search }

function TCDXFile.GetLeftmostEntry(IdxNo: integer): PDBFLinkedListEntry;
var
  block: TBytes;
  blockNo: integer;
  parent: PDBFLinkedListEntry;
  pNode: PCDXCompactIndexNode;
  keyInfos: TCDXKeyInfoArray;
begin
  Result := nil;
  blockNo := 0;
  SetLength(keyInfos, 0);

  while True do begin
    if blockNo = 0 then // read root page
      blockNo := FIndexInfos[IdxNo].RootNode;
    parent := Result;
    Result := AllocMem(SizeOf(TDBFLinkedListEntry));
    Result.Parent := parent;
    // Result.Child := nil;
    if parent <> nil then
      parent.Child := Result;
    ReadBlock(blockNo, block);
    pNode := PCDXCompactIndexNode(@block[0]);
    Result.BlockNo := blockNo;
    Result.EntryNo := 0;
    Result.IsLeaf := GetIsLeaf(pNode, IdxNo);
    if Result.IsLeaf then
      Break;

    Assert(pNode.NumOfKeys > 0);
    keyInfos := ExtractCdxNode(pNode, IdxNo);
    blockNo := keyInfos[0].Offset;
  end;
end;

function TCDXFile.GetRightmostEntry(IdxNo: integer): PDBFLinkedListEntry;
var
  block: TBytes;
  blockNo: integer;
  parent: PDBFLinkedListEntry;
  pNode: PCDXCompactIndexNode;
  keyInfos: TCDXKeyInfoArray;
begin
  Result := nil;
  blockNo := 0;
  SetLength(keyInfos, 0);
  
  while True do begin
    if blockNo = 0 then // read root page
      blockNo := FIndexInfos[IdxNo].RootNode;
    parent := Result;
    Result := AllocMem(SizeOf(TDBFLinkedListEntry));
    Result.Parent := parent;
    // Result.Child := nil;
    if parent <> nil then
      parent.Child := Result;
    ReadBlock(blockNo, block);
    pNode := PCDXCompactIndexNode(@block[0]);
    Result.BlockNo := blockNo;
    Result.IsLeaf := GetIsLeaf(pNode, IdxNo);
    Result.EntryNo := pNode.NumOfKeys - 1; // if 0?
    if Result.IsLeaf then
      Break;

    Assert(pNode.NumOfKeys > 0);
    keyInfos := ExtractCdxNode(pNode, IdxNo);
    blockNo := keyInfos[0].Offset;
  end;
end;

function TCDXFile.FindFirstEntry(IdxNo: integer; Value: PAnsiChar; out IsFound: boolean): PDBFLinkedListEntry;
begin
  Result := Find(nil, 0, IdxNo, Value, IsFound);
end;

function TCDXFile.FindLastEntry(IdxNo: integer; Value: PAnsiChar; out IsFound: boolean): PDBFLinkedListEntry;
var
  FirstEntry: PDBFLinkedListEntry;
begin
  FirstEntry := Find(nil, 0, idxNo, Value, IsFound);
  if IsFound then begin
    Result := GetEqualRightEntry(FirstEntry, IdxNo, Value, IsFound);
    FreeLinkedList(FirstEntry);
  end
  else
    Result := FirstEntry;
end;

function TCDXFile.GetEqualRightEntry(FirstEntry: PDBFLinkedListEntry; IdxNo: integer; Value: PAnsiChar; out IsFound: boolean): PDBFLinkedListEntry;
var
  block: TBytes;
  pNode: PCDXCompactIndexNode;
  wasFound: boolean;
  i, cmpResult: integer;
  keyInfos: TCDXKeyInfoArray;
begin
  // returns rightmost equal
  Result := CloneLinkedList(FirstEntry);
  Result := LinkedListLeaf(Result);
  IsFound := False;
  wasFound := False;
  SetLength(keyInfos, 0);

  while True do begin
    ReadBlock(Result.BlockNo, block);
    pNode := PCDXCompactIndexNode(@block[0]);
    keyInfos := ExtractCdxNode(pNode, IdxNo);
    // current EntryNo suppose to be from Find, start from it to have found True and try IncEntryNo
    for i := Result.EntryNo to Length(keyInfos) - 1 do begin
      cmpResult := Compare(Value,  @keyInfos[i].Key[0], GetIndexKeyType(IdxNo));
      if cmpResult <> 0 then begin
        if wasFound and (i = 0) then // we incremented before, but new node has no equal
          DecEntryNo(Result, IdxNo);
        Exit;
      end;
      IsFound := True;
      Result.EntryNo := i;
    end;

    if IsFound then begin // try next node, current contains equal at last entry
      if not IncEntryNo(Result, IdxNo) then // eof
        Break;
      wasFound := True;
    end;
  end;
end;

procedure TCDXFile.CheckPathByEntries(FirstEntry, LastEntry: PDBFLinkedListEntry; IdxNo: integer; List: TList);
{var
  i: integer;
  tempList: TList;
  block: TBytes;
  found: boolean;
  temp: PDBFLinkedListEntry;}
begin
  {FirstEntry := LinkedListLeaf(FirstEntry);
  LastEntry := LinkedListLeaf(LastEntry);

  tempList := TList.Create;
  try
    while True do begin
      found := False;
      for i := 0 to tempList.Count - 1 do
        if FirstEntry.BlockNo = PDBFLinkedListEntry(tempList[i]).BlockNo then begin
          List.Add(CloneLinkedList(tempList[i]));
          List.Add(CloneLinkedList(FirstEntry));
          found := True;
          Break;
        end;

      if not found then
        tempList.Add(CloneLinkedList(FirstEntry));

      if FirstEntry.BlockNo = LastEntry.BlockNo then
        Exit;

      ReadBlock(FirstEntry.BlockNo, block);
      FirstEntry.EntryNo := PMDXBlock(@block[0]).NumEntries - 1;
      if not IncEntryNo(FirstEntry, IdxNo) then
        raise Exception.Create('IncEntryNo Error');
    end;
  finally
    for i := 0 to tempList.Count - 1 do begin
      temp := tempList[i];
      FreeLinkedList(PDBFLinkedListEntry(temp));
    end;
    tempList.Free;
  end;}
end;

function TCDXFile.Find(Parent: PDBFLinkedListEntry; BlockNo, IdxNo: integer; Value: PAnsiChar; out IsFound: boolean): PDBFLinkedListEntry;
var
  block: TBytes;
  pNode: PCDXCompactIndexNode;
  i, cmpResult: integer;
  found, isDescending: boolean;
  keyInfos: TCDXKeyInfoArray;
begin
  // finds leftmost equal
  // fills Nodes with left position of equal (or where it suppose to be if not found)
  IsFound := False;
  SetLength(keyInfos, 0);
  Result := AllocMem(SizeOf(TDBFLinkedListEntry));
  Result.Parent := Parent;
  // Result.Child := nil;
  if Parent <> nil then
    Parent.Child := Result;

  if BlockNo = 0 then
    Result.BlockNo := FIndexInfos[IdxNo].RootNode
  else
    Result.BlockNo := BlockNo;

  ReadBlock(Result.BlockNo, block);
  pNode := PCDXCompactIndexNode(@block[0]);

  Result.IsLeaf := GetIsLeaf(pNode, IdxNo);
  keyInfos := ExtractCdxNode(pNode, IdxNo);

  isDescending := GetIndexIsDescending(IdxNo);

  found := False;
  for i := 0 to Length(keyInfos) - 1 do begin
    cmpResult := Compare(Value,  @keyInfos[i].Key[0], GetIndexKeyType(IdxNo));
    if (not isDescending and (cmpResult <= 0)) or (isDescending and (cmpResult >= 0)) then begin
      Result.EntryNo := i;
      IsFound := cmpResult = 0;
      found := True;
      if not Result.IsLeaf then
        Result := Find(Result, keyInfos[i].Offset, IdxNo, Value, IsFound);
      Break;
    end;
  end;
  if not found then // set position
    if not isDescending then // to rigth from current
      Result.EntryNo := pNode.NumOfKeys
    else // to left from current
      Result.EntryNo := 0;
end;

procedure TCDXFile.FillListByEntries(FirstEntry, LastEntry: PDBFLinkedListEntry; IdxNo: integer; List: TList);
var
  lastEntryNo: integer;
  block: TBytes;
  pNode: PCDXCompactIndexNode;
  keyInfos: TCDXKeyInfoArray;
begin
  SetLength(keyInfos, 0);
  FirstEntry := LinkedListLeaf(FirstEntry);
  LastEntry := LinkedListLeaf(LastEntry);

  while True do begin
    ReadBlock(FirstEntry.BlockNo, block);
    pNode := PCDXCompactIndexNode(@block[0]);
    keyInfos := ExtractCdxNode(pNode, IdxNo);
    if FirstEntry.BlockNo = LastEntry.BlockNo then
      lastEntryNo := LastEntry.EntryNo
    else
      lastEntryNo := Length(keyInfos) - 1;

    while FirstEntry.EntryNo <= lastEntryNo do begin
      List.Add(Pointer(NativeUInt(keyInfos[FirstEntry.EntryNo].RecNo)));
      Inc(FirstEntry.EntryNo);
    end;

    if FirstEntry.BlockNo = LastEntry.BlockNo then
      Break;
    if not IncEntryNo(FirstEntry, IdxNo) then
      Break;
  end;
end;

procedure TCDXFile.Add(IdxNo, RecNo: integer; Value: PAnsiChar);
{var
  entry: PDBFLinkedListEntry;
  found: boolean;}
begin
(*{$IFDEF LOG_PACKETS}
  AddIndexStartTick := GetTickCount;
{$ENDIF}
  if not GetIndexIsDescending(IdxNo) then begin
    entry := FindLastEntry(IdxNo, Value, found);
    if found then
      IncEntryNo(entry, IdxNo);
  end
  else begin
    entry := FindFirstEntry(IdxNo, Value, found);
    if found then
      DecEntryNo(entry, IdxNo);
  end;

  if not GetIndexIsUnique(IdxNo) or not found then begin
    // index file RecNo 1 based
    Assert(entry.BlockNo > 0);
    InsertIntoNode(entry, IdxNo, RecNo + 1, 0, Value);
  end;
  FreeLinkedList(entry);
{$IFDEF LOG_PACKETS}
  AddIndexTickCount := AddIndexTickCount + GetTickCount - AddIndexStartTick;
{$ENDIF}*)
end;

procedure TCDXFile.Delete(IdxNo, RecNo: integer; Value: PAnsiChar);
{var
  FirstEntry, LastEntry: PDBFLinkedListEntry;
  found, recNoFound: boolean;
  lastEntryNo: integer;
  block: TBytes;
  pEntry: PMDXEntry;
  valid: boolean;}
begin
  {FirstEntry := FindFirstEntry(IdxNo, Value, found);
  if found then begin
    LastEntry := GetEqualRightEntry(FirstEntry, idxNo, Value, found);

    recNoFound := False;
    while True do begin
      ReadBlock(FirstEntry.BlockNo, block);
      if FirstEntry.BlockNo = LastEntry.BlockNo then
        lastEntryNo := LastEntry.EntryNo
      else
        lastEntryNo := PMDXBlock(@block[0]).NumEntries - 1;

      while FirstEntry.EntryNo <= lastEntryNo do begin
        pEntry := GetEntry(block, IdxNo, FirstEntry.EntryNo, valid);
        Assert(valid);

        if pEntry.RecBlockNo = RecNo + 1 then begin
          // index file RecNo 1 based
          recNoFound := True;
          RemoveEntry(FirstEntry, IdxNo, block, FirstEntry.EntryNo);
          WriteBlock(FirstEntry.BlockNo, block);
          Break;
        end;
        Inc(FirstEntry.EntryNo);
      end;

      if recNoFound or (FirstEntry.BlockNo = LastEntry.BlockNo) then
        Break;
      if not IncEntryNo(FirstEntry, IdxNo) then
        Break;
    end;
    FreeLinkedList(LastEntry);
  end;
  FreeLinkedList(FirstEntry);}
end;

{$ENDIF}

end.
