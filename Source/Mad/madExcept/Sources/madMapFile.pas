// ***************************************************************
//  madMapFile.pas            version: 1.7.2  ·  date: 2014-05-05
//  -------------------------------------------------------------
//  map file functions
//  -------------------------------------------------------------
//  Copyright (C) 1999 - 2014 www.madshi.net, All Rights Reserved
// ***************************************************************

// 2014-05-05 1.7.2 (1) fixed rare crashes in TDS debug info parsing
//                  (2) PDB now takes preference over MAP (if both exist)
// 2013-03-13 1.7.1 (1) added ImportMapFile
//                  (2) fixed: map cache failed when dll base address changed
// 2012-04-05 1.7.0 (1) added x64 and unicode support
//                  (2) added support for pdb files
// 2011-10-03 1.6m  Delphi XE2 support
// 2011-03-27 1.6l  (1) fixed: Delphi 2010 TD32 infos were ignored
//                  (2) fixed: Delphi XE TD32 infos were not read properly
// 2009-10-06 1.6k  added undocumented function "GetMapFileAddress"
// 2009-02-11 1.6j  (1) Delphi 2009 support
//                  (2) added parameter "onlyAcceptMadFile" to LoadMapFile
// 2006-05-21 1.6i  (1) GetMyProcName function added
//                  (2) additional security checks for TDS parsing
// 2005-11-12 1.6h  (1) fixed td32 debug info bug (introduced by 1.6g)
//                  (2) td32 debug info parsing slightly improved
// 2005-06-19 1.6g  (1) support for ".itext" section added
//                  (2) import for external *.jdbg files added
//                  (3) TD32 debug infos: line numbers are sorted now
//                  (4) support for madExcept future minimal debug info format
//                  (5) outdated "tds" files are ignored now
//                  (6) support for seperate initialization section added
// 2005-01-21 1.6f  (1) map file parsing speed slightly improved (up to 25%)
//                  (2) TD32 debug parsing speed greatly improved (up to 7000%)
// 2004-11-15 1.6e  (1) bugfix for BCB TD32 debug info parsing
//                  (2) version variable didn't work properly in BCB, anymore
// 2004-11-08 1.6d  several improvements in TD32 debug info interpretation
// 2004-06-26 1.6c  line number info helper function exported (for madDisAsm)
// 2004-04-09 1.6b  (1) "try..except" added to "FindMapFile" (just to be sure)
//                  (2) BCB: two little bugs in td32 debug info parsing
// 2004-03-07 1.6a  "Export" optionally supresses publics without line numbers
// 2003-11-10 1.6   (1) full td32 support for Delphi + BCB
//                  (2) incorrect line numbers are ignored now
//                  (3) GetMapFileInfos function added
// 2003-06-09 1.5a  (1) tricky linking gives madDisAsm access to map file infos
//                  (2) EntryPoint is saved again -> Armadillo support
// 2002-10-25 1.5   (1) removed lots of stuff, which was not needed for madExcept
//                  (2) IMapFile -> TMapFile reduces footprint
//                  (3) td32 debug info support added, but disabled by default
// 2002-10-21 1.4i  (1) map file cache didn't work for external map/mad files
//                  (2) crypt password calculation crashed on D6 < SP2
// 2002-10-09 1.4h  (1) map file stream gets zipped now
//                  (2) map file stream gets encrypted now (blowfish)
//                  (3) the map file stream is now loaded by using resource APIs
//                  (4) external "mad" file support (mad = compressed map file)
// 2001-06-06 1.4g  the most important find functions got a *lot* faster
// 2001-05-01 1.4f  little bug in IMapFile.AddrToStr fixed
// 2001-04-30 1.4e  minor changes in order to get rid of SysUtils and Classes
// 2000-11-23 1.4d  little bug in FindMapFile fixed

unit madMapFile;

{$I mad.inc}

interface

uses Windows, madTypes;

// ***************************************************************

{$define td32}  // support td32 debug infos? enabled by default
{$define jdbg}  // support jdbg debug files? enabled by default
{$define pdb}   // support pdb  debug files? enabled by default

// ***************************************************************

{$ifdef pdb}

  type
    TSymTagEnum = (SymTagNull, SymTagExe, SymTagCompiland, SymTagCompilandDetails, SymTagCompilandEnv, SymTagFunction,
                   SymTagBlock, SymTagData, SymTagAnnotation, SymTagLabel, SymTagPublicSymbol, SymTagUDT, SymTagEnum,
                   SymTagFunctionType, SymTagPointerType, SymTagArrayType, SymTagBaseType, SymTagTypedef, SymTagBaseClass,
                   SymTagFriend, SymTagFunctionArgType, SymTagFuncDebugStart, SymTagFuncDebugEnd, SymTagUsingNamespace,
                   SymTagVTableShape, SymTagVTable, SymTagCustom, SymTagThunk, SymTagCustomType, SymTagManagedType,
                   SymTagDimension, SymTagCallSite, SymTagMax);
    TImageHlpModule64 = packed record
      SizeOfStruct         : dword;
      Dummy                : dword;
      BaseOfImage          : int64;
      ImageSize            : dword;
      TimeDateStamp        : dword;
      CheckSum             : dword;
      NumSyms              : dword;
      SymType              : dword;
      ModuleName           : array [0.. 31] of WideChar;
      ImageName            : array [0..255] of WideChar;
      LoadedImageName      : array [0..255] of WideChar;
      LoadedPdbName        : array [0..255] of WideChar;
      CVSig                : dword;
      CVData               : array [0..MAX_PATH * 3 - 1] of WideChar;
      PdbSig               : dword;
      PdbSig70             : TGuid;
      PdbAge               : dword;
      PdbUnmatched         : bool;
      DbgUnmatched         : bool;
      LineNumbers          : bool;
      GlobalSymbols        : bool;
      TypeInfo             : bool;
      SourceIndexed        : bool;
//      Publics              : bool;
    end;
    TSymbolInfo = packed record
      SizeOfStruct : dword;
      TypeIndex    : dword;
      Reserved     : array [0..1] of int64;
      Index        : dword;
      Size         : dword;
      ModBase      : int64;
      Flags        : dword;
      Dummy        : dword;
      Value        : int64;
      Address      : int64;
      Register     : dword;
      Scope        : dword;
      Tag          : dword;
      NameLen      : dword;
      MaxNameLen   : dword;
      Name         : array [0..0] of WideChar;
    end;
    TSrcCodeInfo = packed record
      SizeOfStruct : dword;
      Key          : pointer;
      ModBase      : int64;
      Obj          : array [0..MAX_PATH] of WideChar;
      FileName     : array [0..MAX_PATH] of WideChar;
      LineNumber   : dword;
      Address      : int64;
    end;
    TSymEnumSymbolsCallback = function (const symInfo: TSymbolInfo; symSize: dword; context: pointer) : bool; stdcall;
    TSymEnumLinesCallback = function (const lineInfo: TSrcCodeInfo; context: pointer) : bool; stdcall;
  var
    SymInitialize      : function (process: THandle; userSearchPath: PWideChar; invadeProcess: bool) : bool stdcall = nil;
    SymCleanup         : function (process: THandle) : bool stdcall = nil;
    SymLoadModuleEx    : function (process, file_: THandle; imageName, moduleName: PWideChar; baseOfDll: int64; dllSize: dword; data: pointer; flags: dword) : int64 stdcall = nil;
    SymUnloadModule64  : function (process: THandle; baseOfDll: int64) : bool stdcall = nil;
    SymGetModuleInfo64 : function (process: THandle; baseOfDll: int64; var moduleInfo: TImageHlpModule64) : bool stdcall = nil;
    SymEnumSymbols     : function (process: THandle; baseOfDll: int64; mask: PWideChar; enumCallback: TSymEnumSymbolsCallback; context: pointer) : bool stdcall = nil;
    SymEnumLines       : function (process: THandle; baseOfDll: int64; obj, file_: PWideChar; enumCallback: TSymEnumLinesCallback; context: pointer) : bool stdcall = nil;

{$endif}

// ***************************************************************

type
  //Detailed map of segments
  //
  // 0001:00000000 00005C34 C=CODE     S=.text    G=(none)   M=System   ACBP=A9
  // 0001:00005C34 00000174 C=CODE     S=.text    G=(none)   M=SysInit  ACBP=A9
  // 0001:00005DA8 00000512 C=CODE     S=.text    G=(none)   M=mm       ACBP=A9
  // [...]
  TMfSegment = record
    IsValid      : boolean;
    Code         : boolean;
    StartAddress : pointer;
    Length       : dword;
    Unit_        : UnicodeString;
    LineNumbers  : boolean;
  end;

  //  Address         Publics by Name          |    Address         Publics by Value
  //                                           |
  // 0001:00002328       @AfterConstruction    |   0001:00000228       CloseHandle
  // 0001:00023690       AbortProc             |   0001:00000230       CreateFileA
  // 0001:00116EE4       AbortVideo            |   0001:00000238       GetFileType
  // 0001:0002FD1C       AbsMin                |   0001:00000240       GetSystemTime
  // [...]                                     |   [...]
  TMfPublic = record
    IsValid : boolean;
    Code    : boolean;
    Name    : UnicodeString;
    Address : pointer;
  end;

  //Line numbers for Consts(Consts.pas) segment .text
  //
  //   351 0001:0000E10C   351 0001:0000E113
  //
  //Line numbers for types(types.pas) segment .text
  //
  //   169 0001:0007027C   170 0001:00070282   171 0001:0007028A   172 0001:0007029B
  //   173 0001:000702A6   174 0001:000702AA   175 0001:000702CD   174 0001:000702EC
  //   177 0001:000702EF   181 0001:00070306   182 0001:0007030D   184 0001:0007034D
  //   [...]
  TMfLine = record
    Line    : integer;
    Address : pointer;
  end;

  // IMapFile reads/parses a complete map file
  TMapFile = class
  private
    FCodeOnly       : boolean;
    FSItems         : array of TMfSegment;
    FSCount         : integer;
    FSCapacity      : integer;
    FPItems         : array of TMfPublic;
    FPCount         : integer;
    FPCapacity      : integer;
    FLItems         : array of TMfLine;
    FLCount         : integer;
    FLCapacity      : integer;
    FEntryPoint     : pointer;
    FBaseOfData     : NativeUInt;
    FTopOfData      : NativeUInt;
    FHInstance      : HMODULE;
    FValid          : boolean;
    FBaseOfCode     : NativeUInt;
    FTopOfCode      : NativeUInt;
    FModuleFileName : UnicodeString;
    FMapFileName    : UnicodeString;
    FMinDebugInfo   : AnsiString;
    FSLastAdded     : array [boolean] of integer;
    {$ifdef pdb}
      FLastLineInfo   : TSrcCodeInfo;
      FCorrectBase    : dword;
    {$endif}
    procedure Segment_NewItem (code_, addBase: boolean; startAddress_: NativeUInt; length_: dword; unit__: UnicodeString; td32, sort: boolean);
    procedure Public_NewItem (code_: boolean; name_: UnicodeString; address_: NativeUInt; td32: boolean);
    procedure Line_NewItem (line_: integer; address_: pointer; mustBeHigherThanLast: boolean);
  public
    constructor Create (valid: boolean; const streamBuf: AnsiString; const moduleFileName: UnicodeString; hInstance: HMODULE; codeOnly, onlyAcceptMadFile: boolean);

    // is this map file valid?
    property IsValid : boolean read FValid;

    // does this map file only contain min debug information?
    property MinDebugInfo : AnsiString read FMinDebugInfo;

    // find the segment, public and line to which the "address" belongs
    function FindSegment (code: boolean; address: pointer) : TMfSegment; overload;
    function FindSegment (index: integer) : TMfSegment; overload;
    function FindPublic  (address: pointer) : TMfPublic; overload;
    function FindPublic  (code: boolean; const unit_, name: UnicodeString; caseSensitive: boolean = true) : pointer; overload;
    function FindPublic  (index: integer) : TMfPublic; overload;
    function FindLine    (address: pointer) : integer; overload;
    function FindLine    (address: pointer; var next: pointer) : integer; overload;
    function FindAddress (const segment, public_: UnicodeString) : pointer;

    // return the entry point which was stored in the map file
    property EntryPoint : pointer read FEntryPoint;

    // start/end of the code/data block
    property BaseOfCode : NativeUInt read FBaseOfCode;
    property TopOfCode  : NativeUInt read FTopOfCode;

    // name of the module
    property ModuleFileName : UnicodeString read FModuleFileName;

    // name of the map file (= module name, if the map file is attached to the module)
    property MapFileName : UnicodeString read FMapFileName;

    // exports the map file infos into a compressed and encrypted string stream
    function Export (newFormat, minDebugInfoOnly: boolean; hideUglyItems: boolean = false) : AnsiString;
  end;

// find the map file that belongs to the address "addr"
// "addr" can be a code address, a data address or a hInstance value
// (1) looks in which module the address is located
// (2) looks in that module file (exe or dll) if it has an appended map file
// (3) if not, looks in that module file if it has debug infos attached
// (4) if not, looks for a seperate map or mad file
// give in nil or hInstance to get the map file for our own application/library
function FindMapFile (addr: pointer = nil) : TMapFile;

// load and parse the specified seperate *.map or *.mad file
function LoadMapFile (const mapFile: UnicodeString; onlyAcceptMadFile: boolean = false) : TMapFile;

// import a *.mad stream from an AnsiString buffer
function ImportMapFile (const mapStream: AnsiString) : TMapFile;

// ***************************************************************

// get all available information for a specific code address
// give in "nil" to get information about "yourself"
function GetMapFileInfos (address : pointer;
                          var moduleName : UnicodeString;
                          var unitName   : UnicodeString;
                          var publicName : UnicodeString;
                          var publicAddr : pointer;
                          var line       : integer      ) : boolean;

// get information about "yourself" (the code location calling this function)
// Example:
// yourUnit.yourFunction (105)
function GetMyProcName (includeLineNumber : boolean = false) : UnicodeString;

// get the address of the specified function
// Example:
// your.exe / yourUnit / yourFunction -> $420111
function GetMapFileAddress (const moduleName : UnicodeString;
                            const unitName   : UnicodeString;
                            const publicName : UnicodeString) : pointer;

// ***************************************************************
// internal stuff, please ignore

const CMapFileStreamDescriptor : PAnsiChar = 'www.madshi.net';
function LoadMapFileEx (const mapFile: UnicodeString; codeOnly: boolean) : TMapFile;

implementation

uses madStrings, madDisAsm, madZip, madCrypt, madTools;

(*var publicFile  : THandle = 0;
    segmentFile : THandle = 0;

procedure log(var fileHandle: THandle; const fileName: UnicodeString; const text: AnsiString);
var c1 : dword;
begin
  text := text + #$D#$A;
  if fileHandle = 0 then
    fileHandle := CreateFileW(PWideChar(fileName), GENERIC_WRITE, 0, nil, CREATE_ALWAYS, 0, 0);
  WriteFile(fileHandle, text[1], Length(text), c1, nil);
end;*)

// ***************************************************************

type
  TMiniStream = class(TObject)
  private
    FMemory   : pointer;
    FSize     : integer;
    FPosition : integer;
    FCapacity : integer;
    procedure SetSize (value: integer);
  public
    destructor Destroy; override;
    function Read  (var   buf; count: integer) : integer;
    function Write (const buf; count: integer) : integer;
    property Position : integer read FPosition write FPosition;
    property Size     : integer read FSize     write SetSize;
    property Memory   : pointer read FMemory;
  end;

destructor TMiniStream.Destroy;
begin
  if FCapacity <> 0 then FreeMem(FMemory);
  inherited;
end;

procedure TMiniStream.SetSize(value: integer);
const MemoryDelta = $2000;
begin
  FSize := value;
  if FPosition > value then
    FPosition := value;
  if value > 0 then
    value := (value + (MemoryDelta - 1)) and not (MemoryDelta - 1);
  if value <> FCapacity then begin
    if value = 0 then begin
      LocalFree(HLOCAL(FMemory));
      FMemory := nil;
    end else begin
      if FCapacity = 0 then
        GetMem(FMemory, value)
      else
        ReallocMem(FMemory, value);
    end;
    FCapacity := value;
  end;
end;

function TMiniStream.Read(var buf; count: integer) : integer;
begin
  if (FPosition >= 0) and (count >= 0) then begin
    result := FSize - FPosition;
    if result > 0 then begin
      if result > count then result := count;
      Move(pointer(NativeInt(FMemory) + FPosition)^, buf, result);
      inc(FPosition, result);
    end;
  end else
    result := 0;
end;

function TMiniStream.Write(const buf; count: integer) : integer;
var newPos : integer;
begin
  if (FPosition >= 0) and (count > 0) then begin
    newPos := FPosition + count;
    if newPos > FSize then SetSize(newPos);
    Move(buf, pointer(NativeInt(FMemory) + FPosition)^, count);
    FPosition := newPos;
    result := count;
  end else
    result := 0;
end;

// ***************************************************************

function CalcCryptPassword(len: integer) : AnsiString;
var s1, s2 : AnsiString;
begin
  SetLength(result, 6);
  // character by character, so that the string is hidden in the code
  result[1] := 'm';
  result[2] := 'a';
  result[3] := 'd';
  result[4] := 's';
  result[5] := 'h';
  result[6] := 'i';
  // original the next 3 lines were 1 line
  // but D6 < SP2 crashes with that <sigh>
  s1 := result + UpStrA(IntToHexExA(len, 7));
  s2 := result + IntToStrExA(len, 8);
  result := s1 + s2;
  result := result + result;
  OldEncrypt(result, result);
end;

procedure TMapFile.Segment_NewItem(code_, addBase: boolean; startAddress_: NativeUInt; length_: dword; unit__: UnicodeString; td32, sort: boolean);
var i1 : integer;
begin
  if FCodeOnly and (not code_) then
    exit;
  if FSCount = FSCapacity then begin
    if FSCapacity < 8 then FSCapacity := 16
    else                   FSCapacity := FSCapacity + FSCapacity div 2;
    SetLength(FSItems, FSCapacity);
  end;
  for i1 := Length(unit__) downto 1 do
    if (unit__[i1] = '.') and
       (Length(unit__) - i1 = 3) and
       ( ((lowCharW(unit__[i1 + 1]) = 'd') and (lowCharW(unit__[i1 + 2]) = 'p') and (lowCharW(unit__[i1 + 3]) = 'r')) or
         ((lowCharW(unit__[i1 + 1]) = 'p') and (lowCharW(unit__[i1 + 2]) = 'a') and (lowCharW(unit__[i1 + 3]) = 's'))    ) then begin
      Delete(unit__, i1, maxInt);
      break;
    end;
  if addBase then
    if code_ then inc(startAddress_, FBaseOfCode)
    else          inc(startAddress_, FBaseOfData);
  {$ifdef td32}
    if td32 then begin
      if FSLastAdded[code_] <> -1 then
        with FSItems[FSLastAdded[code_]] do
          if (Unit_ = unit__) and (NativeUInt(StartAddress) <= startAddress_) and
            (startAddress_ <= NativeUInt(StartAddress) + Length + 2) then begin
            FSItems[FSLastAdded[code_]].Length := startAddress_ + length_ - NativeUInt(StartAddress);
            exit;
          end;
      if (not sort) or (FSCount = 0) then
        i1 := FSCount
      else
        for i1 := FSCount downto 1 do
          if (code_ and (not FSItems[i1 - 1].Code)) or
             ( (code_ = FSItems[i1 - 1].Code) and
               (startAddress_ < NativeUInt(FSItems[i1 - 1].StartAddress)) ) or
             ( (code_ = FSItems[i1 - 1].Code) and
               (startAddress_ = NativeUInt(FSItems[i1 - 1].StartAddress)) and
               (length_ > FSItems[i1 - 1].Length) ) then
            FSItems[i1] := FSItems[i1 - 1]
          else
            break;
      FSLastAdded[code_] := i1;
    end else
  {$endif}
    i1 := FSCount;
  with FSItems[i1] do begin
    IsValid      := true;
    Code         := code_;
    StartAddress := pointer(startAddress_);
    Length       := length_;
    Unit_        := unit__;
    LineNumbers  := false;
  end;
  inc(FSCount);
end;

procedure TMapFile.Public_NewItem(code_: boolean; name_: UnicodeString; address_: NativeUInt; td32: boolean);
var unit_ : UnicodeString;
    old   : UnicodeString;
    b1    : boolean;
    mfs   : TMfSegment;
begin
  if FCodeOnly and (not code_) then
    exit;
  old := name_;
  if (Length(name_) > 5) and (name_[1] = '@') and (name_[2] = '$') and
                             (name_[3] = 'x') and (name_[5] = '$') then
    // this is a type - but we are not interested in types
    exit;
  UnmangleW(name_, unit_);
  if (Length(name_) > 2) and (name_[1] = '@') and (name_[2] = '@') then
    Delete(name_, 1, 2);
  if code_ then inc(address_, FBaseOfCode)
  else          inc(address_, FBaseOfData);
  b1 := true;
  mfs := FindSegment(code_, pointer(address_));
  if mfs.IsValid then begin
    b1 := false;
    if (unit_ = '') and (mfs.Unit_ <> '') and (Length(mfs.Unit_) < Length(name_)) and PosTextIs1W(mfs.Unit_, name_) and (name_[Length(mfs.Unit_) + 1] = '.') then begin
      unit_ := mfs.Unit_;
      Delete(name_, 1, Length(unit_) + 1);
    end;
    if name_ = mfs.Unit_ then
      name_ := 'initialization';
    if (unit_ <> '') and (not IsTextEqualW(unit_, mfs.Unit_)) then begin
      name_ := unit_ + '.' + name_;
      unit_ := mfs.Unit_;
      if (Length(mfs.Unit_) < Length(name_)) and (name_[Length(mfs.Unit_) + 1] = '.') and PosTextIs1W(mfs.Unit_ + '.', name_) then
        Delete(name_, 1, Length(mfs.Unit_) + 1);
    end;
  end;
  if FPCount = FPCapacity then begin
    if FPCapacity < 8 then FPCapacity := 16
    else                   FPCapacity := FPCapacity + FPCapacity div 2;
    SetLength(FPItems, FPCapacity);
  end;
  with FPItems[FPCount] do begin
    IsValid := true;
    Code    := code_;
    Name    := name_;
    Address := pointer(address_);
  end;
  inc(FPCount);
  if td32 then begin
    if FSLastAdded[code_] >= 0 then
      with FSItems[FSLastAdded[code_]] do
        if address_ = NativeUInt(StartAddress) then
          b1 := false
        else
          if address_ > NativeUInt(StartAddress) + Length then begin
            Length := address_ - NativeUInt(StartAddress);
            if (FSLastAdded[code_] + 1 < FSCount) and (code_ = FSItems[FSLastAdded[code_] + 1].Code) and
               (NativeUInt(StartAddress) + Length > NativeUInt(FSItems[FSLastAdded[code_] + 1].StartAddress)) then
              Length := NativeUInt(FSItems[FSLastAdded[code_] + 1].StartAddress) - NativeUInt(StartAddress);
          end;
    if b1 and ((FSLastAdded[code_] = -1) or (not IsTextEqualW(unit_, FSItems[FSLastAdded[code_]].Unit_))) then
      Segment_NewItem(code_, false, address_, 1, unit_, true, true);
  end;
end;

procedure TMapFile.Line_NewItem(line_: integer; address_: pointer; mustBeHigherThanLast: boolean);
begin
  if mustBeHigherThanLast and (FLCount > 0) and
     (NativeUInt(address_) <= NativeUInt(FLItems[FLCount - 1].Address)) then
    // sometimes Delphi map files have a bug in the line number section
    exit;
  if FLCount = FLCapacity then begin
    if FLCapacity < 8 then FLCapacity := 16
    else                   FLCapacity := FLCapacity + FLCapacity div 2;
    SetLength(FLItems, FLCapacity);
  end;
  with FLItems[FLCount] do begin
    Line    := line_;
    Address := address_;
  end;
  inc(FLCount);
end;

function ParsePdb_EnumSymbols(const symInfo: TSymbolInfo; symSize: dword; self: TMapFile) : bool; stdcall;
begin
  if (symInfo.Tag = dword(SymTagFunction)) or (symInfo.Tag = dword(SymTagPublicSymbol)) then
    self.Public_NewItem(true, PWideChar(@symInfo.Name[0]), NativeUInt(symInfo.Address) - $80000000 - self.FCorrectBase, false);
  result := true;
end;

function ParsePdb_EnumLines(const lineInfo: TSrcCodeInfo; self: TMapFile) : bool; stdcall;
var s1 : UnicodeString;
    i1 : integer;
begin
  if (lineInfo.Address < self.FLastLineInfo.Address) or (lineInfo.LineNumber < self.FLastLineInfo.LineNumber) or (lstrcmpiW(self.FLastLineInfo.FileName, lineInfo.FileName) <> 0) then begin
    s1 := lineInfo.FileName;
    i1 := PosStrW('\', s1, maxInt, 1);
    if i1 > 0 then
      Delete(s1, 1, i1);
    self.Segment_NewItem(true, true, NativeUInt(lineInfo.Address) - $80000000 - self.FCorrectBase, 1, s1, false, false);
  end;
  self.FLastLineInfo := lineInfo;
  self.Line_NewItem(lineInfo.LineNumber, pointer(NativeUInt(lineInfo.Address) - $80000000 - self.FCorrectBase + self.FBaseOfCode), false);
  result := true;
end;

constructor TMapFile.Create(valid: boolean; const streamBuf: AnsiString; const moduleFileName: UnicodeString; hInstance: HMODULE; codeOnly, onlyAcceptMadFile: boolean);
type TSegment = record
                  seg   : integer;
                  start : dword;
                  size  : dword;
                  name  : AnsiString;
                  code  : boolean;
                end;

  function LoadStrFromFile(const file_: UnicodeString; var str: AnsiString) : boolean;
  var fh : THandle;
      c1 : dword;
  begin
    result := false;
    if ((GetVersion and $80000000 =  0) and (GetFileAttributesW(PWideChar(           file_ )) <> INVALID_FILE_ATTRIBUTES)) or
       ((GetVersion and $80000000 <> 0) and (GetFileAttributesA(PAnsiChar(AnsiString(file_))) <> INVALID_FILE_ATTRIBUTES)) then begin
      if GetVersion and $80000000 = 0 then
        fh := CreateFileW(PWideChar(file_), GENERIC_READ, FILE_SHARE_READ or FILE_SHARE_WRITE, nil, OPEN_EXISTING, FILE_ATTRIBUTE_NORMAL, 0)
      else
        fh := CreateFileA(PAnsiChar(AnsiString(file_)), GENERIC_READ, FILE_SHARE_READ or FILE_SHARE_WRITE, nil, OPEN_EXISTING, FILE_ATTRIBUTE_NORMAL, 0);
      if fh <> INVALID_HANDLE_VALUE then
        try
          SetLength(str, GetFileSize(fh, nil));
          result := (str <> '') and ReadFile(fh, pointer(str)^, Length(str), c1, nil) and (c1 = dword(Length(str)));
        finally CloseHandle(fh) end;
    end;
  end;

  function ReadPackedInteger(st: TMiniStream) : integer;
  var si1 : shortInt;
      b1  : byte absolute si1;
  begin
    st.Read(b1, 1);
    if b1 = $80 then
      st.Read(result, 4)
    else
      result := si1;
  end;

  function ReadPackedString(st: TMiniStream) : UnicodeString;
  var b1  : byte;
      as1 : AnsiString;
  begin
    st.Read(b1, 1);
    if b1 > st.Size - st.Position then
      exit;
    SetLength(as1, b1);
    if b1 > 0 then
      st.Read(pointer(as1)^, b1);
    result := DecodeUtf8(as1);
  end;

  procedure Segment_Log(const fileName: UnicodeString);
  var i1 : integer;
      fh : THandle;
      c1 : dword;
      s1 : AnsiString;
  begin
    fh := CreateFileW(PWideChar('c:\desktop\' + fileName + '.txt'), GENERIC_WRITE, 0, nil, CREATE_ALWAYS, 0, 0);
    for i1 := 0 to FSCount - 1 do
      with FSItems[i1] do begin
        s1 := booleanToCharA(Code) + ' ' + IntToHexExA(NativeUInt(StartAddress), 8) + ' ' +
                                           IntToHexExA(NativeUInt(Length      ), 8) + ' ' + AnsiString(Unit_) + #$D#$A;
        WriteFile(fh, PAnsiChar(s1)^, system.Length(s1), c1, nil);
      end;
    CloseHandle(fh);
  end;

  function Segment_ParseStr(const str: AnsiString; pos, len: integer; const segs: array of TSegment) : boolean;
  var seg  : integer;
      i1   : integer;
      addr : NativeUInt;
  begin
    result := false;
    try
      if (len > 72) and (str[pos + 4] = ':') and (str[pos + 13] = ' ') and
         (str[pos + 22] = ' ') and (str[pos + 23] = 'C') and (str[pos + 24] = '=') then begin
        for i1 := pos + len - 1 downto pos do
          if str[i1] = ' ' then begin
            len := i1 - pos;
            break;
          end;
        for i1 := pos + len - 1 downto pos do
          if str[i1] <> ' ' then begin
            len := i1 - pos + 1;
            break;
          end;
        for i1 := pos + len downto pos + 1 do
          if str[i1 - 1] in ['=', '\', '|'] then begin
            seg := StrToIntExA(true, pointer(NativeUInt(str) - 1 + NativeUInt(pos)), 4) - 1;
            if (seg >= 0) and (seg < Length(segs)) then begin
              addr := NativeUInt({$ifdef d6}StrToIntExA{$else}StrToIntEx{$endif}(true, pointer(NativeUInt(str) - 1 + NativeUInt(pos) + 5), 8));
              inc(addr, segs[seg].start);
              Segment_NewItem(segs[seg].code, true, addr,
                              {$ifdef d6}StrToIntExA{$else}StrToIntEx{$endif}(true, pointer(NativeUInt(str) - 1 + NativeUInt(pos) + 14), 8),
                              DecodeUtf8(Copy(str, i1, pos + len - i1)), false, false);
              result := true;
            end;
            break;
          end;
      end;
    except result := false end;
  end;

  function Segment_LoadFromStream(st: TMiniStream) : boolean;
  var i1  : integer;
      dw1 : dword;
  begin
    st.Read(FSCount, 4);
    FSCapacity := FSCount;
    SetLength(FSItems, FSCapacity);
    for i1 := 0 to FSCount - 1 do
      with FSItems[i1] do begin
        IsValid := true;
        Code := true;
        st.Read(dw1, 4);
        NativeUInt(StartAddress) := dw1 + FBaseOfCode;
        st.Read(Length, 4);
        if FMinDebugInfo <> '' then begin
          Unit_ := 'segment%' + IntToStrExW(i1);
          st.Read(LineNumbers, 1);
        end else begin
          Unit_ := ReadPackedString(st);
          LineNumbers := false;
        end;
      end;
    result := true;
  end;

  function Public_ParseStr(const str: AnsiString; pos, len: integer; const segs: array of TSegment) : boolean;
  var b1   : boolean;
      i1   : integer;
      seg  : integer;
      addr : NativeUInt;
      mfs  : TMfSegment;
      name : UnicodeString;
  begin
    result := false;
    try
      if (len > 13) and (str[pos + 4] = ':') then begin
        b1 := false;
        if str[pos + len - 1] = ')' then
          for i1 := pos + len - 2 downto pos + 13 do
            if str[i1] = '(' then begin
              len := i1 - pos;
              break;
            end;
        for i1 := pos + len downto pos + 13 do
          if str[i1 - 1] = ' ' then begin
            b1 := true;
            break;
          end;
        if b1 then begin
          seg := StrToIntExA(true, pointer(NativeInt(str) - 1 + pos), 4) - 1;
          if (seg >= 0) and (seg < Length(segs)) and (i1 < pos + len) then begin
            name := DecodeUtf8(Copy(str, i1, pos + len - i1));
            addr := NativeUInt(StrToIntExA(true, pointer(NativeInt(str) - 1 + pos + 5), 8));
            inc(addr, segs[seg].start);
            if segs[seg].code then begin
              mfs := FindSegment(true, pointer(addr + FBaseOfCode));
              if mfs.IsValid and PosTextIs1W(mfs.Unit_, name) and (Length(name) > Length(mfs.Unit_)) then
                Delete(name, 1, Length(mfs.Unit_) + 1);
            end;
            Public_NewItem(segs[seg].code, name, addr, false);
            result := true;
          end;
        end;
      end;
    except result := false end;
  end;

  function Public_LoadFromStream(st: TMiniStream) : boolean;
  var i1  : integer;
      b1  : boolean;
      dw1 : dword;
  begin
    st.Read(FPCount, 4);
    FPCapacity := FPCount;
    SetLength(FPItems, FPCapacity);
    b1 := true;
    for i1 := 0 to FPCount - 1 do
      with FPItems[i1] do begin
        IsValid := true;
        Code := true;
        if FMinDebugInfo <> '' then
             Name := 'public%' + IntToStrExW(i1)
        else Name := ReadPackedString(st);
        if b1 then begin
          b1 := false;
          st.Read(dw1, 4);
          NativeUInt(Address) := dw1 + FBaseOfCode;
        end else
          NativeInt(Address) := NativeInt(FPItems[i1 - 1].Address) + ReadPackedInteger(st);
      end;
    result := true;
  end;

  function Line_ParseStr(const str: AnsiString; pos, len: integer; const segs: array of TSegment; mustBeHigherThanLast: boolean) : boolean;
  var b1   : boolean;
      i1   : integer;
      seg  : integer;
      addr : NativeUInt;
  begin
    result := false;
    try
      len := pos + len - 1;
      while pos < len do begin
        b1 := true;
        for pos := pos to len do
          if str[pos] <> ' ' then begin
            b1 := false;
            break;
          end;
        if b1 then
          exit;
        i1 := PosStrA(':', str, pos, pos+len-1);
        if (i1 = 0) or (i1 + 8 > len) or (str[i1 - 5] <> ' ') then begin
          result := false;
          exit;
        end;
        seg := {$ifdef d6}StrToIntExA{$else}StrToIntEx{$endif}(true, pointer(NativeInt(str) - 1 + i1 - 4), 4) - 1;
        if (seg >= 0) and (seg < Length(segs)) and segs[seg].code then begin
          addr := NativeUInt({$ifdef d6}StrToIntExA{$else}StrToIntEx{$endif}(true,  pointer(NativeInt(str) - 1 + i1 + 1), 8)) + FBaseOfCode;
          inc(addr, segs[seg].start);
          Line_NewItem({$ifdef d6}StrToIntExA{$else}StrToIntEx{$endif}(false, pointer(NativeInt(str) - 1 + pos), i1 - 5 - pos), pointer(addr), mustBeHigherThanLast);
          result := true;
        end;
        pos := i1 + 9;
      end;
    except result := false end;
  end;

  function Line_LoadFromStream(st: TMiniStream) : boolean;
  var i1  : integer;
      dw1 : dword;
  begin
    st.Read(FLCount, 4);
    FLCapacity := FLCount;
    SetLength(FLItems, FLCapacity);
    if FLCount > 0 then begin
      st.Read(FLItems[0].Line, 4);
      st.Read(dw1, 4);
      NativeUInt(FLItems[0].Address) := dw1 + FBaseOfCode;
      for i1 := 1 to FLCount - 1 do begin
        FLItems[i1].Line := FLItems[i1 - 1].Line + ReadPackedInteger(st);
        NativeInt(FLItems[i1].Address) := NativeInt(FLItems[i1 - 1].Address) + ReadPackedInteger(st);
      end;
    end;
    result := true;
  end;

  function FindMapFile(onlyMad: boolean = false) : boolean; forward;

  function ImportStr(str: AnsiString) : boolean;
  var ms  : TMiniStream;
      s1  : AnsiString;
      i1  : integer;
      dw1 : dword;
  begin
    result := (Length(str) > Length(CMapFileStreamDescriptor) + 8) and
              (TPInteger(NativeUInt(str) + dword(Length(CMapFileStreamDescriptor)) + 4)^ in [2, 3]) and
              (Copy(str, 1, Length(CMapFileStreamDescriptor)) = CMapFileStreamDescriptor) and
              ( (FMinDebugInfo = '') or
                (FMinDebugInfo = IntToHexExA(Length(str), 8) + ', ' +
                                 IntToHexExA(TPInteger(NativeUInt(str) + dword(Length(CMapFileStreamDescriptor)) + 08)^, 8) + ', ' +
                                 IntToHexExA(TPInteger(NativeUInt(str) + dword(Length(CMapFileStreamDescriptor)) + 12)^, 8)          ) );
    if result then begin
      if TPInteger(NativeUInt(str) + dword(Length(CMapFileStreamDescriptor)) + 16)^ and $1 = 1 then begin
        s1 := ResToStr(FHInstance, pointer(RT_RCDATA), 'TMADEXCEPT');
        i1 := PosStrA(#$c + 'MinDebugInfo' + #$c + #$1f#0#0#0, s1);
        if i1 > 0 then begin
          FMinDebugInfo := Copy(s1, i1 + 18, 31);
          if FindMapFile(true) then
            exit;
        end;
      end else
        FMinDebugInfo := '';
      if TPInteger(NativeUInt(str) + dword(Length(CMapFileStreamDescriptor)) + 4)^ = 3 then
        str := Copy(str, 1 + Length(CMapFileStreamDescriptor) + 20,
                          TPInteger(NativeUInt(str) + dword(Length(CMapFileStreamDescriptor)))^)
      else
        str := Copy(str, 1 + Length(CMapFileStreamDescriptor) + 8,
                          TPInteger(NativeUInt(str) + dword(Length(CMapFileStreamDescriptor)))^);
      OldDecrypt(str, CalcCryptPassword(Length(str)));
      str := Uncompress(str);
      FValid := str <> '';
      if FValid then begin
        ms := TMiniStream.Create;
        try
          ms.Size := Length(str) + 1;
          Move(pointer(str)^, ms.Memory^, Length(str) + 1);
          FValid := Segment_LoadFromStream(ms) and Public_LoadFromStream(ms) and Line_LoadFromStream(ms);
          if FValid and (ms.Size - ms.Position = 4) then begin
            ms.Read(dw1, 4);
            NativeUInt(FEntryPoint) := FBaseOfCode + dw1;
          end;
        finally ms.Free end;
      end;
    end;
  end;

  function GetMapFileFromResources : boolean;
  var s1 : AnsiString;
  begin
    s1 := ResToStr(FHInstance, 'MAD', 'EXCEPT');
    result := (s1 <> '') and ImportStr(s1);
  end;

  procedure SortLines(l, r: integer);
  var i1, i2, i3 : integer;
      mfl        : TMfLine;
  begin
    repeat
      i1 := l;
      i2 := r;
      i3 := (l + r) shr 1;
      repeat
        while NativeUInt(FLItems[i1].Address) < NativeUInt(FLItems[i3].Address) do inc(i1);
        while NativeUInt(FLItems[i2].Address) > NativeUInt(FLItems[i3].Address) do dec(i2);
        if i1 <= i2 then begin
          mfl         := FLItems[i1];
          FLItems[i1] := FLItems[i2];
          FLItems[i2] := mfl;
          if      i3 = i1 then i3 := i2
          else if i3 = i2 then i3 := i1;
          inc(i1);
          dec(i2);
        end;
      until i1 > i2;
      if l < i2 then SortLines(l, i2);
      l := i1;
    until i1 >= r;
  end;

  procedure SortPublics(l, r: integer);
  var i1, i2, i3 : integer;
      mfp        : TMfPublic;
  begin
    repeat
      i1 := l;
      i2 := r;
      i3 := (l + r) shr 1;
      repeat
        while NativeUInt(FPItems[i1].Address) < NativeUInt(FPItems[i3].Address) do inc(i1);
        while NativeUInt(FPItems[i2].Address) > NativeUInt(FPItems[i3].Address) do dec(i2);
        if i1 <= i2 then begin
          mfp         := FPItems[i1];
          FPItems[i1] := FPItems[i2];
          FPItems[i2] := mfp;
          if      i3 = i1 then i3 := i2
          else if i3 = i2 then i3 := i1;
          inc(i1);
          dec(i2);
        end;
      until i1 > i2;
      if l < i2 then SortPublics(l, i2);
      l := i1;
    until i1 >= r;
  end;

  procedure SortSegments(l, r: integer);
  var i1, i2, i3 : integer;
      mfs        : TMfSegment;
  begin
    repeat
      i1 := l;
      i2 := r;
      i3 := (l + r) shr 1;
      repeat
        while (FSItems[i1].Code and (not FSItems[i3].Code)) or
              ( (FSItems[i1].Code = FSItems[i3].Code) and
                (NativeUInt(FSItems[i1].StartAddress) < NativeUInt(FSItems[i3].StartAddress)) ) or
              ( (FSItems[i1].Code = FSItems[i3].Code) and
                (NativeUInt(FSItems[i1].StartAddress) = NativeUInt(FSItems[i3].StartAddress)) and
                (FSItems[i1].Length > FSItems[i3].Length) ) do
          inc(i1);
        while (FSItems[i3].Code and (not FSItems[i2].Code)) or
              ( (FSItems[i3].Code = FSItems[i2].Code) and
                (NativeUInt(FSItems[i3].StartAddress) < NativeUInt(FSItems[i2].StartAddress)) ) or
              ( (FSItems[i3].Code = FSItems[i2].Code) and
                (NativeUInt(FSItems[i3].StartAddress) = NativeUInt(FSItems[i2].StartAddress)) and
                (FSItems[i3].Length > FSItems[i2].Length) ) do
          dec(i2);
        if i1 <= i2 then begin
          mfs         := FSItems[i1];
          FSItems[i1] := FSItems[i2];
          FSItems[i2] := mfs;
          if      i3 = i1 then i3 := i2
          else if i3 = i2 then i3 := i1;
          inc(i1);
          dec(i2);
        end;
      until i1 > i2;
      if l < i2 then SortSegments(l, i2);
      l := i1;
    until i1 >= r;
  end;

  procedure OptimizeSegments(weak: boolean);
  var i1, i2 : integer;
      b1     : boolean;
  begin
    if FSCount = 0 then
      exit;
    i1 := 0;
    i2 := 1;
    while i2 < FSCount do begin
      b1 := false;
      if (FSItems[i1].Length = 0) or (FSItems[i1].StartAddress = FSItems[i2].StartAddress) then
        FSItems[i1] := FSItems[i2]
      else
        if FSItems[i1].Code <> FSItems[i2].Code then
          b1 := true
        else
          if weak and (NativeUInt(FSItems[i1].StartAddress) + FSItems[i1].Length < NativeUInt(FSItems[i2].StartAddress)) then
            b1 := true
          else begin
            FSItems[i1].Length := NativeUInt(FSItems[i2].StartAddress) - NativeUInt(FSItems[i1].StartAddress);
            if IsTextEqualW(FSItems[i1].Unit_, FSItems[i2].Unit_) then
              inc(FSItems[i1].Length, FSItems[i2].Length)
            else
              b1 := true
          end;
      if b1 then begin
        inc(i1);
        if i1 <> i2 then
          FSItems[i1] := FSItems[i2];
      end;
      inc(i2);
    end;
    FSCount := i1 + 1;
  end;

  procedure ParseStr(const str: AnsiString);
  var len, pos    : integer;
      nextLineLen : integer;
      nextLinePos : integer;

    function GetNextLine : boolean;
    var i1 : integer;
    begin
      result := pos < len;
      if result then begin
        while (pos < len) and (str[pos] = ' ') do inc(pos);
        nextLinePos := pos;
        i1 := PosStrA(#$D#$A, str, pos);
        if i1 <> 0 then begin
          nextLineLen := i1 - pos;
          pos := i1 + 2;
        end else begin
          nextLineLen := len + 1 - pos;
          pos := maxInt;
        end;
      end;
    end;

  var i1, i2, i3 : integer;
      b1         : boolean;
      decAddr    : dword;
      segs       : array of TSegment;
  begin
    len := length(str);
    pos := 1;
    segs := nil;
    while GetNextLine do
      if nextLineLen <> 0 then begin
        if {$ifdef d6}PosStrA{$else}PosStr{$endif}('Start         Length     Name                   Class', str, nextLinePos, nextLinePos + nextLineLen) <> 0 then begin
          if nextLineLen <> 0 then
            repeat
              if (nextLineLen >= 24 + 23) and (str[nextLinePos + 4] = ':') and (str[nextLinePos + 13] = ' ') and (str[nextLinePos + 22] = 'H') then begin
                i1 := Length(segs);
                SetLength(segs, i1 + 1);
                segs[i1].seg   := {$ifdef d6}StrToIntExA{$else}StrToIntEx{$endif}(false, @str[nextLinePos     ], 4);
                segs[i1].start := {$ifdef d6}StrToIntExA{$else}StrToIntEx{$endif}(true,  @str[nextLinePos +  5], 8);
                segs[i1].size  := {$ifdef d6}StrToIntExA{$else}StrToIntEx{$endif}(true,  @str[nextLinePos + 14], 8);
                segs[i1].name  := {$ifdef d6}RetTrimStrA{$else}RetTrimStr{$endif}(Copy(str, nextLinePos + 24, 23));
                if segs[i1].seg <> i1 + 1 then
                  SetLength(segs, i1);
              end;
            until (not GetNextLine) or (nextLineLen = 0);
          if segs <> nil then begin
            b1 := true;
            decAddr := segs[0].start;
            for i1 := 0 to high(segs) do begin
              if segs[i1].start < decAddr then begin
                SetLength(segs, i1);
                break;
              end;
              if b1 and ({$ifdef d6}PosTextA{$else}PosText{$endif}('data', segs[i1].name) > 0) then begin
                decAddr := segs[i1].start;
                b1 := false;
              end;
              segs[i1].code := b1;
              dec(segs[i1].start, decAddr);
            end;
          end;
        end else if {$ifdef d6}PosStrA{$else}PosStr{$endif}('Detailed map of segments', str, nextLinePos, nextLinePos + nextLineLen) <> 0 then begin
          while GetNextLine and (nextLineLen = 0) do ;
          if nextLineLen <> 0 then
            repeat
              Segment_ParseStr(str, nextLinePos, nextLineLen, segs);
            until (not GetNextLine) or (nextLineLen = 0);
          if FSCount > 0 then
            SortSegments(0, FSCount - 1);
        end else if {$ifdef d6}PosStrA{$else}PosStr{$endif}('Publics by Value', str, nextLinePos, nextLinePos + nextLineLen) <> 0 then begin
          while GetNextLine and (nextLineLen = 0) do ;
          if nextLineLen <> 0 then
            repeat
              Public_ParseStr(str, nextLinePos, nextLineLen, segs);
            until (not GetNextLine) or (nextLineLen = 0);
        end else if {$ifdef d6}PosStrA{$else}PosStr{$endif}('Line numbers for ', str, nextLinePos, nextLinePos + nextLineLen) <> 0 then begin
          b1 := false;
          i1 := nextLinePos + 17;
          i2 := {$ifdef d6}PosStrA{$else}PosStr{$endif}('(', str, i1, nextLinePos + nextLineLen);
          if i2 <> 0 then begin
            i3 := {$ifdef d6}PosStrA{$else}PosStr{$endif}(')', str, i2, nextLinePos + nextLineLen);
            if i3 <> 0 then begin
              while GetNextLine and (nextLineLen = 0) do ;
              if nextLineLen <> 0 then
                repeat
                  Line_ParseStr(str, nextLinePos, nextLineLen, segs, b1);
                  b1 := true;
                until (not GetNextLine) or (nextLineLen = 0);
            end;
          end;
        end else if {$ifdef d6}PosStrA{$else}PosStr{$endif}('Program entry point at ', str, nextLinePos, nextLinePos + nextLineLen) <> 0 then begin
          i1 := nextLinePos + 23;
          if (nextLineLen >= 35) and (str[i1 + 4] = ':') then
            FEntryPoint := pointer(FBaseOfCode + NativeUInt({$ifdef d6}StrToIntExA{$else}StrToIntEx{$endif}(true, @str[i1 + 5], 8)));
        end;
      end;
  end;

  {$ifdef jdbg}
    function ReadJdbg(const jdbg: UnicodeString) : boolean;
    // some parts copied from JCL
    //
    // - http://jcl.sf.net
    // - http://sourceforge.net/projects/jcl/
    // - http://homepages.borland.com/jedi/jcl/
    //
    //**************************************************************************************************
    //
    // Project JEDI Code Library (JCL)
    //
    // The contents of this file are subject to the Mozilla Public License Version 1.1 (the "License");
    // you may not use this file except in compliance with the License. You may obtain a copy of the
    // License at http://www.mozilla.org/MPL/
    //
    // Software distributed under the License is distributed on an "AS IS" basis, WITHOUT WARRANTY OF
    // ANY KIND, either express or implied. See the License for the specific language governing rights
    // and limitations under the License.
    //
    // The Original Code is JclDebug.pas.
    //
    // The Initial Developers of the Original Code are Petr Vones and Marcel van Brakel.
    // Portions created by these individuals are Copyright (C) of these individuals.
    // All Rights Reserved.
    //
    // Contributor(s):
    //   Marcel van Brakel
    //   Flier Lu (flier)
    //   Florent Ouchet (outchy)
    //   Robert Marquardt (marquardt)
    //   Robert Rossmair (rrossmair)
    //   Petr Vones (pvones)
    //
    // Various debugging support routines and classes. This includes: Diagnostics routines, Trace
    // routines, Stack tracing and Source Locations a la the C/C++ __FILE__ and __LINE__ macros.
    //
    // Unit owner: Petr Vones
    //
    //**************************************************************************************************

    const JclDbgDataSignature = $4742444A; // JDBG
          JclDbgHeaderVersion = 1;
    type TJclDbgHeader = packed record
                           signature     : dword;
                           version       : byte;
                           units         : integer;
                           sourceNames   : integer;
                           symbols       : integer;
                           lineNumbers   : integer;
                           words         : integer;
                           moduleName    : integer;
                           checkSum      : integer;
                           checkSumValid : boolean;
                         end;

      function GetStr(const buf: TJclDbgHeader; offset: integer) : UnicodeString;

        function DecodeNameString(s: PAnsiChar) : AnsiString;

          function SimpleCryptString(const s: AnsiString) : AnsiString;
          var i1  : integer;
              ch1 : AnsiChar;
          begin
            SetLength(result, Length(s));
            for i1 := 1 to Length(s) do begin
              ch1 := s[i1];
              if ch1 <> #$AA then
                byte(ch1) := byte(ch1) xor $AA;
              result[i1] := ch1;
            end;
          end;

        var
          i1  : integer;
          ch1 : byte;
          pb  : ^byte;
          buf : array [0..255] of AnsiChar;
          bi  : integer;
        begin
          result := '';
          bi := 0;
          pb := pointer(s);
          case pb^ of
            1: begin
                 inc(pb);
                 result := SimpleCryptString(PAnsiChar(pb));
                 exit;
               end;
            2: begin
                 inc(pb);
                 buf[bi] := '@';
                 inc(bi);
               end;
          end;
          i1 := 0;
          ch1 := 0;
          repeat
            case i1 and $03 of
              0: ch1 := pb^ and $3F;
              1: begin
                   ch1 := (pb^ shr 6) and $03;
                   inc(pb);
                   inc(ch1, (pb^ and $0F) shl 2);
                 end;
              2: begin
                   ch1 := (pb^ shr 4) and $0F;
                   inc(pb);
                   inc(ch1, (pb^ and $03) shl 4);
                 end;
              3: begin
                   ch1 := (pb^ shr 2) and $3F;
                   inc(pb);
                 end;
            end;
            case ch1 of
              $00      : break;
              $01..$0A : inc(ch1, ord('0') - $01);
              $0B..$24 : inc(ch1, ord('A') - $0B);
              $25..$3E : inc(ch1, ord('a') - $25);
              $3F      : ch1 := ord('_');
            end;
            buf[bi] := AnsiChar(ch1);
            inc(bi);
            inc(i1);
          until bi >= sizeOf(buf) - 1;
          buf[bi] := #0;
          result := buf;
        end;

      begin
        if offset > 0 then
          result := DecodeUtf8(DecodeNameString(PAnsiChar(NativeUInt(@buf) + NativeUInt(offset) + NativeUInt(buf.Words) - 1)))
        else
          result := '';
      end;

      function ReadValue(var buf: TPByte; var value: integer) : boolean;
      var i1 : integer;
          b1 : byte;
      begin
        i1 := 0;
        value := 0;
        repeat
          b1 := buf^;
          inc(buf);
          inc(value, (b1 and $7F) shl i1);
          inc(i1, 7);
        until b1 and $80 = 0;
        result := value <> maxInt;
      end;

    var fh         : THandle;
        map        : THandle;
        buf        : ^TJclDbgHeader;
        pi         : TPInteger;
        crc        : integer;
        i1         : integer;
        buf2       : TPByte;
        v1, v2, v3 : integer;
        s1         : UnicodeString;
        mfs        : TMfSegment;
    begin
      result := false;
      if GetVersion and $80000000 = 0 then
        fh := CreateFileW(PWideChar(jdbg), GENERIC_READ, FILE_SHARE_READ, nil, OPEN_EXISTING, 0, 0)
      else
        fh := CreateFileA(PAnsiChar(AnsiString(jdbg)), GENERIC_READ, FILE_SHARE_READ, nil, OPEN_EXISTING, 0, 0);
      if fh <> INVALID_HANDLE_VALUE then begin
        map := CreateFileMapping(fh, nil, PAGE_READONLY, 0, 0, nil);
        if map <> 0 then begin
          buf := MapViewOfFile(map, FILE_MAP_READ, 0, 0, 0);
          if buf <> nil then begin
            result := (GetFileSize(fh, nil) > sizeOf(buf^)) and (GetFileSize(fh, nil) mod 4 = 0) and
                      (buf^.Signature = JclDbgDataSignature) and (buf^.Version = JclDbgHeaderVersion);
            if result and buf^.CheckSumValid then begin
              crc := -buf^.CheckSum;
              pi := pointer(buf);
              for i1 := 1 to GetFileSize(fh, nil) div 4 do begin
                crc := crc + pi^;
                inc(pi);
              end;
              result := (crc shr 8) or (crc shl 24) = buf^.CheckSum;
            end;
            if result then begin
              // read segments
              NativeUInt(buf2) := NativeUInt(buf) + NativeUInt(buf^.SourceNames);
              v1 := 0;
              v2 := 0;
              while ReadValue(buf2, i1) do begin
                inc(v1, i1);
                ReadValue(buf2, i1);
                inc(v2, i1);
                s1 := GetStr(buf^, v2);
                Delete(s1, 1, PosStrW('\', s1, maxInt, 1));
                Segment_NewItem(true, true, dword(v1), 1, s1, false, false);
              end;
              // format segments
              if FSCount > 0 then begin
                SortSegments(0, FSCount - 1);
                OptimizeSegments(false);
                if FTopOfCode > 0 then
                  FSItems[FSCount - 1].Length := FTopOfCode - NativeUInt(FSItems[FSCount - 1].StartAddress);
              end;
              // read publics
              v1 := 0;
              v2 := 0;
              v3 := 0;
              NativeUInt(buf2) := NativeUInt(buf) + NativeUInt(buf^.Symbols);
              while ReadValue(buf2, i1) do begin
                inc(v1, i1);
                ReadValue(buf2, i1);
                inc(v2, i1);
                ReadValue(buf2, i1);
                inc(v3, i1);
                s1 := GetStr(buf^, v2);
                if v3 > 0 then begin
                  s1 := s1 + '.' + GetStr(buf^, v3);
                  mfs := FindSegment(true, pointer(NativeInt(FBaseOfCode) + v1));
                  if mfs.IsValid and PosTextIs1W(mfs.Unit_, s1) then
                    Delete(s1, 1, Length(mfs.Unit_) + 1);
                end;
                Public_NewItem(true, s1, dword(v1), false);
              end;
              // line numbers
              v1 := 0;
              v2 := 0;
              NativeUInt(buf2) := NativeUInt(buf) + NativeUInt(buf^.LineNumbers);
              while ReadValue(buf2, i1) do begin
                inc(v1, i1);
                ReadValue(buf2, i1);
                inc(v2, i1);
                Line_NewItem(v2, pointer(NativeUInt(v1) + FBaseOfCode), false);
              end;
            end;
            UnmapViewOfFile(buf);
          end;
          CloseHandle(map);
        end;
        CloseHandle(fh);
      end;
    end;
  {$endif}

  {$ifdef pdb}
    function ReadPdb(const pdb: UnicodeString) : boolean;

      function InitPdbReading : boolean;
      var dll   : HModule;
          arrCh : array [0..MAX_PATH] of WideChar;
          ws1   : UnicodeString;
          as1   : AnsiString;
      begin
        if @SymCleanup = nil then begin
          if GetVersion and $80000000 = 0 then begin
            GetModuleFileNameW(SysInit.HInstance, arrCh, MAX_PATH);
            ws1 := arrCh;
            Delete(ws1, PosStrW('\', ws1, maxInt, 1) + 1, maxInt);
            dll := LoadLibraryW(PWideChar(ws1 + 'dbghelp.dll'));
          end else begin
            GetModuleFileNameA(SysInit.HInstance, pointer(@arrCh), MAX_PATH);
            as1 := PAnsiChar(@arrCh);
            Delete(as1, PosStrA('\', as1, maxInt, 1) + 1, maxInt);
            dll := LoadLibraryA(PAnsiChar(as1 + 'dbghelp.dll'));
          end;
          if dll <> 0 then begin
            SymInitialize      := GetProcAddress(dll, 'SymInitializeW'     );
            SymCleanup         := GetProcAddress(dll, 'SymCleanup'         );
            SymLoadModuleEx    := GetProcAddress(dll, 'SymLoadModuleExW'   );
            SymUnloadModule64  := GetProcAddress(dll, 'SymUnloadModule64'  );
            SymGetModuleInfo64 := GetProcAddress(dll, 'SymGetModuleInfoW64');
            SymEnumSymbols     := GetProcAddress(dll, 'SymEnumSymbolsW'    );
            SymEnumLines       := GetProcAddress(dll, 'SymEnumLinesW'      );
          end;
        end;
        result := (@SymInitialize <> nil) and (@SymCleanup <> nil) and
                  (@SymLoadModuleEx <> nil) and (@SymUnloadModule64 <> nil) and (@SymGetModuleInfo64 <> nil) and
                  (@SymEnumSymbols <> nil) and (@SymEnumLines <> nil);
      end;

    var moduleInfo   : TImageHlpModule64;
        mutex        : THandle;
        oldErrorMode : integer;
        success      : boolean;
    begin
      result := false;
      if InitPdbReading then begin
        mutex := CreateMutex(nil, false, 'madExceptDbgHelp');
        WaitForSingleObject(mutex, INFINITE);
        try
          oldErrorMode := SetErrorMode(SEM_FAILCRITICALERRORS);
          try
            success := SymInitialize(GetCurrentProcess, nil, false);
          finally
            SetErrorMode(oldErrorMode);
          end;
          if success then begin
            if SymLoadModuleEx(GetCurrentProcess, 0, PWideChar(pdb), nil, $80000000, 0, nil, 0) = $80000000 then begin
              ZeroMemory(@moduleInfo, sizeOf(moduleInfo));
              moduleInfo.SizeOfStruct := sizeOf(moduleInfo);
              if SymGetModuleInfo64(GetCurrentProcess, $80000000, moduleInfo) and
                 SymEnumLines(GetCurrentProcess, $80000000, nil, nil, @ParsePdb_EnumLines, self) and (FSCount > 0) then begin
                SortSegments(0, FSCount - 1);
                OptimizeSegments(false);
                if FTopOfCode > 0 then
                  FSItems[FSCount - 1].Length := FTopOfCode - NativeUInt(FSItems[FSCount - 1].StartAddress);
                result := SymEnumSymbols(GetCurrentProcess, $80000000, nil, @ParsePdb_EnumSymbols, self);
                if result and (FPCount > 0) then
                  SortPublics(0, FPCount - 1);
              end;
              SymUnloadModule64(GetCurrentProcess, $80000000);
            end;
            SymCleanup(GetCurrentProcess);
          end;
        finally
          ReleaseMutex(mutex);
          CloseHandle(mutex);
        end;
      end;
    end;
  {$endif}

  {$ifdef td32}
    function ParseTd32(failIfDelphi: boolean; dataSeg: integer = 2; codeLen: integer = 0; mh: PImageNtHeaders32 = nil) : boolean;
    var names  : array of PAnsiChar;
        delphi : boolean;

      procedure ParseNames(buf: NativeUInt);
      var i1 : integer;
      begin
        SetLength(names, TPCardinal(buf)^ + 1);
        inc(buf, 4);
        for i1 := 1 to high(names) do begin
          names[i1] := pointer(buf + 1);
          inc(buf, TPByte(buf)^ + 2);
        end;
      end;

      procedure ParseSegments(buf: NativeUInt);
      var i1   : integer;
          s1   : UnicodeString;
          code : boolean;
          addr : dword;
      begin
        s1 := DecodeUtf8(names[TPCardinal(buf + 8)^]);
        for i1 := Length(s1) downto 1 do
          if s1[i1] = '\' then begin
            Delete(s1, 1, i1);
            break;
          end;
        i1 := TPWord(buf + 4)^;
        inc(buf, 28);
        for i1 := 0 to i1 - 1 do begin
          if TPCardinal(buf + 8)^ > 0 then begin
            code := TPWord(buf + 2)^ <> 0;
//            seg := TPWord(buf + 0)^;
//            if (seg >= 1) and (seg <= dataSeg) then begin
              addr := TPCardinal(buf + 4)^;
//              if (seg > 1) and (seg < dataSeg) then
//                inc(addr, codeLen);
              if code (*or (seg = dataSeg) *)then
                Segment_NewItem(code, true, addr, TPCardinal(buf + 8)^, s1, true, false);
//            end;
          end;
          inc(buf, 12);
        end;
      end;

      procedure ParsePublics(buf: NativeUInt; size: dword);
      var ds   : NativeUInt;  // debugSymbols
//          seg  : integer;
          addr : NativeUInt;
      begin
        ds := buf;
        while (ds + 2 <= buf + size) and (TPWord(ds)^ > 0) and (ds + TPWord(ds)^ <= buf + size) do begin
          if ((TPWord(ds + 2)^ = $204) or (TPWord(ds + 2)^ = $205)) and (TPWord(ds)^ >= 44) and (TPCardinal(ds + 40)^ <> 0) and (TPCardinal(ds + 40)^ < dword(Length(names))) then begin
//            seg := TPWord(ds + 32)^;
//            if (seg >= 1) and (seg <= dataSeg) then begin
              addr := TPCardinal(ds + 28)^;
//              if (seg > 1) and (seg < dataSeg) then
//                inc(addr, codeLen);
              Public_NewItem(true, DecodeUtf8(names[TPCardinal(ds + 40)^]), addr, true);
//            end;
          end else
            if ((TPWord(ds + 2)^ = $201) or (TPWord(ds + 2)^ = $202)) and (TPWord(ds)^ >= 20) and (TPCardinal(ds + 16)^ <> 0) and (TPCardinal(ds + 16)^ < dword(Length(names))) then
              Public_NewItem(false, DecodeUtf8(names[TPCardinal(ds + 16)^]), TPCardinal(ds + 4)^, true)
            else
              if (TPWord(ds + 2)^ = $20) and (TPWord(ds)^ >= 26) and (TPCardinal(ds + 12)^ < dword(Length(names))) then begin
//                seg := TPWord(ds + 24)^;
//                if (seg >= 1) and (seg <= dataSeg) then begin
                  addr := TPCardinal(ds + 20)^;
//                  if (seg > 1) and (seg < dataSeg) then
//                    inc(addr, codeLen);
                  Public_NewItem(true, DecodeUtf8(names[TPCardinal(ds + 12)^]), addr, true);
//                end;
              end else
                if (TPWord(ds + 2)^ = $21) and (TPWord(ds)^ >= 24) and (TPCardinal(ds + 12)^ < dword(Length(names))) then
                  Public_NewItem(false, DecodeUtf8(names[TPCardinal(ds + 12)^]), TPCardinal(ds + 20)^, true);
          inc(ds, TPWord(ds)^ + 2);
        end;
      end;

      procedure ParseLines(buf: NativeUInt);

        procedure ParseSrcFileLines(buf: NativeUInt; var first, last: pointer);
        var po  : TPCardinal;  // offsets
            pl  : TPWord;      // lines
            i1  : integer;
            seg : integer;
        begin
          seg := TPWord(buf)^;
          if (seg >= 1) and (seg <= dataSeg) then begin
            NativeUInt(po) := buf + 4;
            NativeUInt(pl) := NativeUInt(po) + TPWord(buf + 2)^ * 4;
            first := nil;
            last  := nil;
            for i1 := 0 to integer(TPWord(buf + 2)^) - 1 do begin
              last := pointer(po^ + FBaseOfCode);
              if (seg > 1) and (seg < dataSeg) then
                inc(NativeUInt(last), codeLen);
              if first = nil then
                first := last;
              Line_NewItem(pl^, last, false);
              inc(po);
              inc(pl);
            end;
          end;
        end;

        procedure ParseSrcFile(base, buf: NativeUInt);
        var plo    : TPCardinal;  // line array offsets
            i1     : integer;
            p1, p2 : pointer;
            s1     : UnicodeString;
        begin
          NativeUInt(plo) := buf + 6;
          if TPCardinal(buf + 2)^ <> 0 then begin
            s1 := DecodeUtf8(names[TPCardinal(buf + 2)^]);
            for i1 := Length(s1) downto 1 do
              if s1[i1] = '\' then begin
                Delete(s1, 1, i1);
                break;
              end;
          end;
          p1 := nil;
          p2 := nil;
          for i1 := 0 to integer(TPWord(buf)^) - 1 do begin
            if plo^ <> 0 then begin
              ParseSrcFileLines(base + plo^, p1, p2);
              if (s1 <> '') and (p1 <> nil) then
                Segment_NewItem(true, false, NativeUInt(p1), NativeUInt(p2) - NativeUInt(p1) + 1, s1, true, false);
            end;
            inc(plo);
          end;
        end;

      var i1  : integer;
          psf : TPCardinal;  // srcFiles
      begin
        NativeUInt(psf) := buf + 4;
        for i1 := 0 to integer(TPWord(buf)^) - 1 do begin
          if psf^ <> 0 then
            ParseSrcFile(buf, buf + psf^);
          inc(psf);
        end;
      end;

      function ParseTypes(buf: NativeUInt) : boolean;
      var //items : TPACardinal;
          count : integer;
          //tr    : pointer;
          i1    : integer;
      begin
        count := TPInteger(buf + 4)^;
        //NativeUInt(items) := buf + 8;
        result := true;
        for i1 := 0 to count - 1 do begin
          //NativeUInt(tr) := buf + items^[i1];
          // len: 2 byte
          // typ: 2 byte
        end;
      end;

      function ParseAll(base: NativeUInt; info: word) : boolean;
      var i1     : integer;
          dd, di : NativeUInt;   // debugDirectory, debugItem
      begin
        result := false;
        dd := base + TPCardinal(base + 4)^;
        repeat
          NativeUInt(di) := NativeUInt(dd) + TPWord(dd)^;
          for i1 := 0 to TPInteger(dd + 4)^ - 1 do begin
            if TPWord(di)^ = info then begin
              case info of
                $130 : ParseNames    (base + TPCardinal(di + 4)^);
//                $12b : ParseTypes    (base + TPCardinal(di + 4)^);
                $120 : ParseSegments (base + TPCardinal(di + 4)^);
                $127 : ParseLines    (base + TPCardinal(di + 4)^);
                $129 : ParsePublics  (base + TPCardinal(di + 4)^ + 8 * 4, TPCardinal(di + 8)^ - 4);  // bcb only
                $125 : ParsePublics  (base + TPCardinal(di + 4)^ + 4,     TPCardinal(di + 8)^ - 4);
              end;
              result := true;
            end;
            inc(NativeUInt(di), TPWord(dd + 2)^);
          end;
          dd := base + TPCardinal(dd + 8)^;
        until dd = base;
      end;

      function Parse(base: NativeUInt) : boolean;
      begin
        result := false;
        if (TPCardinal(base)^ = $39304246) or (TPCardinal(base)^ = $41304246) then begin
          delphi := TPCardinal(base)^ = $39304246;
          if (not delphi) or (not failIfDelphi) then begin
            FSLastAdded[false] := -1;
            FSLastAdded[true ] := -1;
            ParseAll(base, $130);
//            ParseAll(base, $12b);
            ParseAll(base, $120);
            ParseAll(base, $127);
            if FSCount > 0 then
              SortSegments(0, FSCount - 1);
            OptimizeSegments(true);
            if delphi then
              ParseAll(base, $125)
            else
              ParseAll(base, $129);
            if FPCount > 0 then
              SortPublics(0, FPCount - 1);
            OptimizeSegments(false);
            result := true;
          end;
        end;
      end;

      function IsTdsOld(const tds: UnicodeString) : boolean;

        function GetFileTime(const file_: UnicodeString) : int64;
        var wfd : TWin32FindDataW;
            c1  : dword;
        begin
          if GetVersion and $80000000 <> 0 then
            c1 := FindFirstFileA(PAnsiChar(AnsiString(file_)), PWin32FindDataA(@wfd)^)
          else
            c1 := FindFirstFileW(PWideChar(file_), wfd);
          if c1 <> INVALID_HANDLE_VALUE then begin
            result := int64(wfd.ftLastWriteTime);
            FindClose(c1);
          end else
            result := 0;
        end;

      var i64, i65 : int64;
      begin
        result := false;
        if IsTextEqualW(Copy(tds, PosStrW('.', tds, maxInt, 1), maxInt), '.tds') then begin
          i64 := GetFileTime(tds);
          i65 := GetFileTime(Copy(tds, 1, Length(tds) - 4) + '.map');
          if (i64 <> 0) and (i65 <> 0) then begin
            i64 := i64 div 10000000 div 60 div 60 div 24;
            i65 := i65 div 10000000 div 60 div 60 div 24;
            if i64 < i65 then
              result := true;
          end;
        end;
      end;

    var idd    : PImageDebugDirectory;
        psh    : PImageSectionHeader;
        fh     : THandle;
        map    : THandle;
        buf    : pointer;
        s1, s2 : UnicodeString;
        dbgDir : dword;
    begin
      result := false;
      if mh = nil then
        dbgDir := 0
      else
        if mh.OptionalHeader.Magic = IMAGE_NT_OPTIONAL_HDR64_MAGIC then
          dbgDir := PImageOptionalHeader64(@mh.OptionalHeader).DataDirectory[IMAGE_DIRECTORY_ENTRY_DEBUG].VirtualAddress
        else
          dbgDir := mh.OptionalHeader.DataDirectory[IMAGE_DIRECTORY_ENTRY_DEBUG].VirtualAddress;
      if dbgDir = 0 then begin
        s2 := Copy(FMapFileName, PosStrW('.', FMapFileName, maxInt, 1), maxInt);
        if not IsTextEqualW(s2, '.tds') then begin
          s1 := Copy(FMapFileName, 1, Length(FMapFileName) - Length(s2)) + '.tds';
          if ((GetVersion and $80000000 =  0) and (GetFileAttributesW(PWideChar(           s1 )) = INVALID_FILE_ATTRIBUTES)) or
             ((GetVersion and $80000000 <> 0) and (GetFileAttributesA(PAnsiChar(AnsiString(s1))) = INVALID_FILE_ATTRIBUTES)) then
            s1 := FMapFileName;
        end else
          s1 := FMapFileName;
        if ( ((GetVersion and $80000000 =  0) and (GetFileAttributesW(PWideChar(           s1 )) <> INVALID_FILE_ATTRIBUTES)) or
             ((GetVersion and $80000000 <> 0) and (GetFileAttributesA(PAnsiChar(AnsiString(s1))) <> INVALID_FILE_ATTRIBUTES))    ) and
           (not IsTdsOld(s1)) then begin
          if GetVersion and $80000000 = 0 then
            fh := CreateFileW(PWideChar(s1), GENERIC_READ, FILE_SHARE_READ or FILE_SHARE_WRITE, nil, OPEN_EXISTING, 0, 0)
          else
            fh := CreateFileA(PAnsiChar(AnsiString(s1)), GENERIC_READ, FILE_SHARE_READ or FILE_SHARE_WRITE, nil, OPEN_EXISTING, 0, 0);
          if fh <> INVALID_HANDLE_VALUE then begin
            map := CreateFileMapping(fh, nil, PAGE_READONLY, 0, 0, nil);
            if map <> 0 then begin
              buf := MapViewOfFile(map, FILE_MAP_READ, 0, 0, 0);
              if buf <> nil then begin
                mh := GetImageNtHeaders(NativeUInt(buf));
                if mh <> nil then begin
                  if mh.OptionalHeader.Magic = IMAGE_NT_OPTIONAL_HDR64_MAGIC then
                    NativeUInt(psh) := NativeUInt(mh) + sizeOf(TImageNtHeaders64)
                  else
                    NativeUInt(psh) := NativeUInt(mh) + sizeOf(TImageNtHeaders32);
                  inc(psh);
                  if psh.Characteristics and IMAGE_SCN_CNT_CODE <> 0 then begin
                    dataSeg := 3;
                    codeLen := psh.VirtualAddress;
                    dec(psh);
                    dec(codeLen, psh.VirtualAddress);
                  end else
                    dec(psh);
                  inc(psh, integer(mh.FileHeader.NumberOfSections) - 1);
                  if mh.OptionalHeader.Magic = IMAGE_NT_OPTIONAL_HDR64_MAGIC then
                    dbgDir := PImageOptionalHeader64(@mh.OptionalHeader).DataDirectory[IMAGE_DIRECTORY_ENTRY_DEBUG].VirtualAddress
                  else
                    dbgDir := mh.OptionalHeader.DataDirectory[IMAGE_DIRECTORY_ENTRY_DEBUG].VirtualAddress;
                  if (*(dataSeg = 2) and*) (psh.PointerToRawData <> 0) and (psh.VirtualAddress = dbgDir) then begin
                    NativeUInt(idd) := NativeUInt(buf) + psh.PointerToRawData;
                    result := Parse(NativeUInt(buf) + idd.PointerToRawData);
                  end;
                end else
                  result := (*(dataSeg = 2) and*) Parse(NativeUInt(buf));
                UnmapViewOfFile(buf);
              end;
              CloseHandle(map);
            end;
            CloseHandle(fh);
          end;
        end;
      end else begin
        NativeUInt(idd) := FHInstance + dbgDir;
        result := (*(dataSeg = 2) and*) Parse(FHInstance + idd.AddressOfRawData);
      end;
    end;
  {$endif}

  function FindMapFile(onlyMad: boolean = false) : boolean;
  var us1 : UnicodeString;
      as1 : AnsiString;
      fh  : THandle;
      map : THandle;
      buf : pointer;
      mh  : PImageNtHeaders32;
      sh  : PImageSectionHeader;
  begin
    result := false;
    us1 := FMapFileName;
    Delete(us1, PosStrW('.', us1, maxInt, 1), maxInt);
    {$ifdef pdb}
      if (GetFileAttributesW(PWideChar(us1 + '.pdb')) <> INVALID_FILE_ATTRIBUTES) and (not onlyMad) then begin
        FCorrectBase := FBaseOfCode - FHInstance;
        if FCorrectBase = 0 then begin
          FCorrectBase := $1000;
          if GetVersion and $80000000 = 0 then
            fh := CreateFileW(PWideChar(FMapFileName), GENERIC_READ, FILE_SHARE_READ, nil, OPEN_EXISTING, 0, 0)
          else
            fh := CreateFileA(PAnsiChar(AnsiString(FMapFileName)), GENERIC_READ, FILE_SHARE_READ, nil, OPEN_EXISTING, 0, 0);
          if fh <> INVALID_HANDLE_VALUE then begin
            map := CreateFileMappingA(fh, nil, PAGE_READONLY, 0, 0, nil);
            if map <> 0 then begin
              buf := MapViewOfFile(map, FILE_MAP_READ, 0, 0, 0);
              if buf <> nil then begin
                mh := GetImageNtHeaders(NativeUInt(buf));
                if mh <> nil then begin
                  if mh.OptionalHeader.Magic = IMAGE_NT_OPTIONAL_HDR64_MAGIC then
                    NativeUInt(sh) := NativeUInt(mh) + sizeOf(TImageNtHeaders64)
                  else
                    NativeUInt(sh) := NativeUInt(mh) + sizeOf(TImageNtHeaders32);
                  if sh.Characteristics and IMAGE_SCN_CNT_CODE <> 0 then begin
                    FCorrectBase := sh.VirtualAddress;
                    FTopOfCode := sh.Misc.VirtualSize;
                    inc(sh);
                    if sh.Characteristics and IMAGE_SCN_CNT_CODE <> 0 then
                      FTopOfCode := sh.VirtualAddress + sh.Misc.VirtualSize;
                  end else
                    if mh.OptionalHeader.Magic = IMAGE_NT_OPTIONAL_HDR64_MAGIC then begin
                      FCorrectBase := PImageOptionalHeader64(@mh.OptionalHeader).BaseOfCode;
                      FTopOfCode := FCorrectBase + PImageOptionalHeader64(@mh.OptionalHeader).SizeOfCode;
                    end else begin
                      FCorrectBase := mh.OptionalHeader.BaseOfCode;
                      FTopOfCode := FCorrectBase + mh.OptionalHeader.SizeOfCode;
                    end;
                end;
                UnmapViewOfFile(buf);
              end;
              CloseHandle(map);
            end;
            CloseHandle(fh);
          end;
        end;
        result := ReadPdb(us1 + '.pdb');
      end;
    {$endif}
    if not result then
      if (not onlyMad) and LoadStrFromFile(us1 + '.map', as1) then begin
        ParseStr(as1);
        result := true;
      end else begin
        result := LoadStrFromFile(us1 + '.mad', as1) and ImportStr(as1);
        {$ifdef jdbg}
          result := result or ((not onlyMad) and ReadJdbg(us1 + '.jdbg'));
        {$endif}
      end;
  end;

var mh      : PImageNtHeaders32;
    sh      : PImageSectionHeader;
    dataSeg : integer;
    codeLen : integer;
    i1      : integer;
(*s1:AnsiString;
fh:THandle;
c1:dword;*)
begin
  inherited Create;
  FValid := valid;
  if FValid then begin
    if streamBuf <> '' then
      FValid := ImportStr(streamBuf)
    else begin
      FCodeOnly    := codeOnly;
      FMapFileName := moduleFileName;
      FHInstance   := hInstance;
      if FHInstance <> 0 then begin
        mh := GetImageNtHeaders(FHInstance);
        if mh <> nil then begin
          dataSeg := 2;
          codeLen := 0;
          if mh.OptionalHeader.Magic = IMAGE_NT_OPTIONAL_HDR64_MAGIC then
            NativeUInt(sh) := NativeUInt(mh) + sizeOf(TImageNtHeaders64)
          else
            NativeUInt(sh) := NativeUInt(mh) + sizeOf(TImageNtHeaders32);
          if sh.Characteristics and IMAGE_SCN_CNT_CODE <> 0 then begin
            FBaseOfCode := FHInstance + sh.VirtualAddress;
            FTopOfCode  := FBaseOfCode + sh.Misc.VirtualSize;
            inc(sh);
            if sh.Characteristics and IMAGE_SCN_CNT_CODE <> 0 then begin
              FTopOfCode := FHInstance + sh.VirtualAddress + sh.Misc.VirtualSize;
              dataSeg := 3;
              codeLen := sh.VirtualAddress;
              dec(sh);
              dec(codeLen, sh.VirtualAddress);
            end;
          end else
            if mh.OptionalHeader.Magic = IMAGE_NT_OPTIONAL_HDR64_MAGIC then begin
              FBaseOfCode := FHInstance + PImageOptionalHeader64(@mh.OptionalHeader).BaseOfCode;
              FTopOfCode := FBaseOfCode + PImageOptionalHeader64(@mh.OptionalHeader).SizeOfCode;
            end else begin
              FBaseOfCode := FHInstance + mh.OptionalHeader.BaseOfCode;
              FTopOfCode := FBaseOfCode + mh.OptionalHeader.SizeOfCode;
            end;
          if mh.OptionalHeader.Magic = IMAGE_NT_OPTIONAL_HDR64_MAGIC then begin
            FBaseOfData := FTopOfCode;
            NativeUInt(sh) := NativeUInt(mh) + sizeOf(TImageNtHeaders64);
            for i1 := 0 to mh.FileHeader.NumberOfSections - 1 do begin
              if (sh.Characteristics and IMAGE_SCN_CNT_INITIALIZED_DATA   <> 0) or
                 (sh.Characteristics and IMAGE_SCN_CNT_UNINITIALIZED_DATA <> 0) then begin
                FBaseOfData := FHInstance + sh.VirtualAddress;
                break;
              end;
              inc(sh);
            end;
            FTopOfData  := FBaseOfData + PImageOptionalHeader64(@mh.OptionalHeader).SizeOfInitializedData + PImageOptionalHeader64(@mh.OptionalHeader).SizeOfUnInitializedData;
          end else begin
            FBaseOfData := FHInstance + mh.OptionalHeader.BaseOfData;
            FTopOfData  := FBaseOfData + mh.OptionalHeader.SizeOfInitializedData + mh.OptionalHeader.SizeOfUnInitializedData;
          end;
          FModuleFileName := moduleFileName;
          FValid := GetMapFileFromResources {$ifdef td32} or ((not onlyAcceptMadFile) and ParseTd32(true, dataSeg, codeLen, mh)){$endif} or FindMapFile(onlyAcceptMadFile) {$ifdef td32} or ((not onlyAcceptMadFile) and ParseTd32(false, dataSeg, codeLen, mh)){$endif};
        end else
          FValid := {$ifdef td32} ((not onlyAcceptMadFile) and ParseTd32(true)) or {$endif} FindMapFile(onlyAcceptMadFile) {$ifdef td32} or ((not onlyAcceptMadFile) and ParseTd32(false)){$endif};
      end else
        FValid := {$ifdef td32} ((not onlyAcceptMadFile) and ParseTd32(true)) or {$endif} FindMapFile(onlyAcceptMadFile) {$ifdef td32} or ((not onlyAcceptMadFile) and ParseTd32(false)){$endif};
    end;
    if FLCount > 0 then
      SortLines(0, FLCount - 1);
  end;
(*  s1 := '';
  for i1 := 0 to FSCount - 1 do
    s1 := s1 + #$D#$A + booleanToCharA(FSItems[i1].Code) + IntToHexExA(NativeUInt(FSItems[i1].StartAddress), 8) + ' ' + IntToHexExA(NativeUInt(FSItems[i1].Length), 4) + ' ' + AnsiString(FSItems[i1].Unit_);
  s1 := s1 + #$D#$A + #$D#$A;
  for i1 := 0 to FPCount - 1 do
    s1 := s1 + #$D#$A + booleanToCharA(FPItems[i1].Code) + IntToHexExA(NativeUInt(FPItems[i1].Address), 8) + ' ' + AnsiString(FPItems[i1].Name);
  fh := CreateFileW('c:\desktop\log.txt', GENERIC_WRITE, 0, nil, CREATE_ALWAYS, 0, 0);
  WriteFile(fh, s1[1], length(s1), c1, nil);
  CloseHandle(fh); *)
end;

function TMapFile.FindSegment(code: boolean; address: pointer) : TMfSegment;
var i1, i2, i3 : integer;
    b1         : boolean;
    c1         : NativeUInt;
begin
  if FValid and (FSCount > 0) then begin
    i3 := FSCount;
    i1 := i3 div 2;
    i2 := (i1 + 2) div 2;
    b1 := false;
    while i2 > 0 do begin
      c1 := NativeUInt(FSItems[i1].StartAddress);
      if (code and (not FSItems[i1].Code)) or
         ((code = FSItems[i1].Code) and (NativeUInt(address) < c1)) then begin
        dec(i1, i2);
        if i1 < 0 then i1 := 0;
      end else if (code = FSItems[i1].Code) and (NativeUInt(address) < c1 + FSItems[i1].Length) then begin
        result := FSItems[i1];
        exit;
      end else begin
        inc(i1, i2);
        if i1 >= i3 then i1 := i3 - 1;
      end;
      if b1 then break;
      if i2 = 1 then b1 := true
      else           i2 := (i2 + 1) div 2;
    end;
  end;
  result.IsValid := false;
  Finalize(result);
end;

function TMapFile.FindSegment(index: integer) : TMfSegment;
begin
  if (index < 0) or (index >= FSCount) then begin
    result.IsValid := false;
    result.Unit_ := '';
  end else
    result := FSItems[index];
end;

function TMapFile.FindPublic(address: pointer) : TMfPublic;
var i1, i2, i3 : integer;
    b1         : boolean;
begin
  if FValid and (FPCount > 0) then begin
    i3 := FPCount;
    i1 := i3 div 2;
    i2 := (i1 + 2) div 2;
    b1 := false;
    while i2 > 0 do begin
      if NativeUInt(address) < NativeUInt(FPItems[i1].Address) then begin
        dec(i1, i2);
        if i1 < 0 then i1 := 0;
      end else if ((i1 + 1 < i3) and (NativeUInt(address) < NativeUInt(FPItems[i1 + 1].Address))) or
                  ((i1 + 1 = i3) and ((FTopOfCode = 0) or (NativeUInt(address) < FTopOfCode))) then begin
        result := FPItems[i1];
        exit;
      end else begin
        inc(i1, i2);
        if i1 >= i3 then i1 := i3 - 1;
      end;
      if b1 then break;
      if i2 = 1 then b1 := true
      else           i2 := (i2 + 1) div 2;
    end;
  end;
  result.IsValid := false;
  Finalize(result);
end;

function TMapFile.FindPublic(code: boolean; const unit_, name: UnicodeString; caseSensitive: boolean = true) : pointer;
var i1, i2 : integer;
begin
  result := nil;
  for i1 := 0 to FSCount - 1 do
    if (FSItems[i1].Code = code) and IsTextEqualW(FSItems[i1].Unit_, unit_) then
      for i2 := 0 to FPCount - 1 do
        if (FPItems[i2].Code = code) and
           (NativeUInt(FPItems[i2].Address) >= NativeUInt(FSItems[i1].StartAddress)) and
           (NativeUInt(FPItems[i2].Address) <= NativeUInt(FSItems[i1].StartAddress) + FSItems[i1].Length) and
           ( ( (not caseSensitive) and IsTextEqualW(FPItems[i2].Name,  name) ) or
             (      caseSensitive  and             (FPItems[i2].Name = name) )    ) then begin
          result := FPItems[i2].Address;
          break;
        end;
  if (result = nil) and (PosStrW('.', unit_) = 0) then begin
    result := FindPublic(code, unit_ + '.cpp', name, caseSensitive);
    if result = nil then begin
      result := FindPublic(code, unit_ + '.h', name, caseSensitive);
      if result = nil then
        result := FindPublic(code, unit_ + '.c', name, caseSensitive);
    end;
  end;
end;

function TMapFile.FindPublic(index: integer) : TMfPublic;
begin
  if (index < 0) or (index >= FPCount) then begin
    result.IsValid := false;
    result.Name := '';
  end else
    result := FPItems[index];
end;

function TMapFile.FindLine(address: pointer) : integer;
var next : pointer;
begin
  result := FindLine(address, next);
end;

function TMapFile.FindLine(address: pointer; var next: pointer) : integer;
var i1, i2 : integer;
    b1     : boolean;
begin
  if FLCount > 0 then begin
    result := 0;
    NativeUInt(next) := NativeUInt(address) + 1;
    if FValid and (FLCount > 0) then begin
      i1 := FLCount div 2;
      i2 := (i1 + 2) div 2;
      b1 := false;
      while (i2 > 0) and (i2 < FLCount) do begin
        if NativeUInt(address) < NativeUInt(FLItems[i1].Address) then begin
          dec(i1, i2);
          if i1 < 0 then i1 := 0;
        end else if ((i1 + 1 < FLCount) and (NativeUInt(address) < NativeUInt(FLItems[i1 + 1].Address))) or
                    ((i1 + 1 = FLCount) and ((FTopOfCode = 0) or (NativeUInt(address) < FTopOfCode))) then begin
          with FindSegment(true, address) do
            if IsValid and (NativeUInt(FLItems[i1].Address) >= NativeUInt(StartAddress)         ) and
                           (NativeUInt(FLItems[i1].Address) <= NativeUInt(StartAddress) + Length) then begin
              result := FLItems[i1].line;
              if i1 + 1 < FLCount then
                next := FLItems[i1 + 1].Address;
            end;
          exit;
        end else begin
          inc(i1, i2);
          if i1 >= FLCount then i1 := FLCount - 1;
        end;
        if b1 then break;
        if i2 = 1 then b1 := true
        else           i2 := (i2 + 1) div 2;
      end;
    end;
  end else
    with FindSegment(true, address) do
      if IsValid and LineNumbers then
           result := -1
      else result :=  0;
end;

function TMapFile.FindAddress(const segment, public_: UnicodeString) : pointer;
var i1, i2 : integer;
begin
  for i1 := 0 to FSCount - 1 do
    if IsTextEqualW(FSItems[i1].Unit_, segment) then
      for i2 := 0 to FPCount - 1 do
        if (NativeUInt(FPItems[i2].Address) >= NativeUInt(FSItems[i1].StartAddress)) and
           (NativeUInt(FPItems[i2].Address) <  NativeUInt(FSItems[i1].StartAddress) + FSItems[i1].Length) and
           IsTextEqualW(FPItems[i2].Name, public_) then begin
          result := FPItems[i2].Address;
          exit;
        end;
  result := nil;
end;

function TMapFile.Export(newFormat, minDebugInfoOnly: boolean; hideUglyItems: boolean = false) : AnsiString;

  procedure WritePackedInteger(st: TMiniStream; int: integer);
  var intRec : packed record b1, b2, b3, b4 : byte; end absolute int;
      b1     : byte;
  begin
    if ((int > 127) or (int < -127)) or (intRec.b1 = $80) then begin
      b1 := $80;
      st.Write(b1, 1);
      st.Write(int, 4);
    end else
      st.Write(intRec.b1, 1);
  end;

  procedure WritePackedString(st: TMiniStream; const str: UnicodeString);
  var as1 : AnsiString;
      b1  : byte;
  begin
    as1 := EncodeUtf8(str);
    b1 := Length(as1) and $FF;
    st.Write(b1, 1);
    st.Write(pointer(as1)^, b1);
  end;

  procedure Segment_SaveToStream(st: TMiniStream);
  var i1     : integer;
      oldPos : integer;
      newPos : integer;
      cnt    : integer;
      dw1    : dword;
  begin
    oldPos := st.Position;
    cnt := FSCount;
    st.Write(FSCount, 4);
    for i1 := 0 to FSCount - 1 do
      with FSItems[i1] do
        if Code then begin
          dw1 := dword(StartAddress);
          st.Write(dw1, 4);
          st.Write(Length, 4);
          if minDebugInfoOnly then begin
            LineNumbers := LineNumbers or (FindLine(pointer(NativeUInt(StartAddress) + Length - 1)) > 0);
            st.Write(LineNumbers, 1);
          end else
            WritePackedString(st, Unit_);
        end else
          dec(cnt);
    if FSCount <> cnt then begin
      newPos := st.Position;
      st.Position := oldPos;
      st.Write(cnt, 4);
      st.Position := newPos;
    end;
  end;

  procedure Public_SaveToStream(st: TMiniStream);
  var i1     : integer;
      oldPos : integer;
      newPos : integer;
      cnt    : integer;
      b1     : boolean;
      iLast  : integer;
      dw1    : dword;
  begin
    oldPos := st.Position;
    cnt := FPCount;
    st.Write(FPCount, 4);
    b1 := true;
    iLast := 0;
    for i1 := 0 to FPCount - 1 do
      if FPItems[i1].Code then begin
        if not minDebugInfoOnly then
          if hideUglyItems and (FindLine(FPItems[i1].Address) = 0) then
               WritePackedString(st, '')
          else WritePackedString(st, FPItems[i1].Name);
        if b1 then begin
          b1 := false;
          dw1 := dword(FPItems[i1].Address);
          st.Write(dw1, 4);
        end else
          WritePackedInteger(st, NativeUInt(FPItems[i1].Address) - NativeUInt(FPItems[iLast].Address));
        iLast := i1;
      end else
        dec(cnt);
    if FPCount <> cnt then begin
      newPos := st.Position;
      st.Position := oldPos;
      st.Write(cnt, 4);
      st.Position := newPos;
    end;
  end;

  procedure Line_SaveToStream(st: TMiniStream);
  var i1  : integer;
      dw1 : dword;
  begin
    if minDebugInfoOnly then
         i1 := 0
    else i1 := FLCount;
    st.Write(i1, 4);
    if i1 > 0 then begin
      st.Write(FLItems[0].Line, 4);
      dw1 := dword(FLItems[0].Address);
      st.Write(dw1, 4);
      for i1 := 1 to FLCount - 1 do begin
        WritePackedInteger(st, FLItems[i1].Line - FLItems[i1 - 1].Line);
        WritePackedInteger(st, NativeUInt(FLItems[i1].Address) - NativeUInt(FLItems[i1 - 1].Address));
      end;
    end;
  end;

var ms     : TMiniStream;
    i1     : integer;
    crc    : integer;
    st     : TSystemTime;
    ft     : TFileTime;
    w1, w2 : word;
    dw1    : dword;
begin
  result := '';
  if FValid then begin
    ms := TMiniStream.Create;
    try
      Segment_SaveToStream(ms);
      Public_SaveToStream(ms);
      Line_SaveToStream(ms);
      dw1 := dword(FEntryPoint);
      ms.Write(dw1, 4);
      SetLength(result, ms.Size);
      Move(ms.Memory^, pointer(result)^, ms.Size);
    finally ms.Free end;
    result := Compress(result);
    crc := TPAInteger(result)^[2];
    OldEncrypt(result, CalcCryptPassword(Length(result)));
    i1 := Length(result);
    if newFormat then begin
      GetSystemTime(st);
      SystemTimeToFileTime(st, ft);
      FileTimeToDosDateTime(ft, w1, w2);
      //        'www.madshi.net'                     + len(result) + version  + date/time   + crc      + flags
      result := AnsiString(CMapFileStreamDescriptor) + #0#0#0#0    + #3#0#0#0 + #0#0 + #0#0 + #0#0#0#0 + #0#0#0#0 + result;
      TPInteger(NativeUInt(result) + NativeUInt(Length(CMapFileStreamDescriptor)) + 00)^ := i1;
      TPWord   (NativeUInt(result) + NativeUInt(Length(CMapFileStreamDescriptor)) + 08)^ := w1;
      TPWord   (NativeUInt(result) + NativeUInt(Length(CMapFileStreamDescriptor)) + 10)^ := w2;
      TPInteger(NativeUInt(result) + NativeUInt(Length(CMapFileStreamDescriptor)) + 12)^ := crc;
      TPInteger(NativeUInt(result) + NativeUInt(Length(CMapFileStreamDescriptor)) + 16)^ := ord(minDebugInfoOnly);
    end else begin
      //        'www.madshi.net'                     + len(result) + version
      result := AnsiString(CMapFileStreamDescriptor) + #0#0#0#0    + #2#0#0#0 + result;
      TPInteger(NativeUInt(result) + NativeUInt(Length(CMapFileStreamDescriptor)))^ := i1;
    end;
    i1 := Length(result);
    if i1 mod 4 <> 0 then begin
      SetLength(result, ((i1 + 3) div 4) * 4);
      for i1 := i1 + 1 to Length(result) do
        result[i1] := #0;
    end;
  end;
end;

var MapFileCache : array of record time: dword; imageBase: HMODULE; mf: TMapFile; end;

procedure MapFileCache_Add(mf: TMapFile; imageBase: HMODULE);
var wfd : TWin32FindDataW;
    fh  : THandle;
    dtt : array [0..1] of word;
    i1  : integer;
begin
  if GetVersion and $80000000 <> 0 then
    fh := FindFirstFileA(PAnsiChar(AnsiString(mf.MapFileName)), PWin32FindDataA(@wfd)^)
  else
    fh := FindFirstFileW(PWideChar(mf.MapFileName), wfd);
  Windows.FindClose(fh);
  FileTimeToDosDateTime(wfd.ftLastWriteTime, dtt[0], dtt[1]);
  i1 := Length(MapFileCache);
  SetLength(MapFileCache, i1 + 1);
  MapFileCache[i1].time      := dword(dtt);
  MapFileCache[i1].imageBase := imageBase;
  MapFileCache[i1].mf        := mf;
end;

function MapFileCache_Get(const file_: UnicodeString; imageBase: HMODULE) : TMapFile;
var i1, i2 : integer;
    wfd    : TWin32FindDataW;
    fh     : THandle;
    dtt    : array [0..1] of word;
begin
  result := nil;
  for i1 := 0 to high(MapFileCache) do
    if IsTextEqualW(MapFileCache[i1].mf.MapFileName, file_) then begin
      if GetVersion and $80000000 <> 0 then
        fh := FindFirstFileA(PAnsiChar(AnsiString(file_)), PWin32FindDataA(@wfd)^)
      else
        fh := FindFirstFileW(PWideChar(file_), wfd);
      Windows.FindClose(fh);
      FileTimeToDosDateTime(wfd.ftLastWriteTime, dtt[0], dtt[1]);
      if (MapFileCache[i1].time <> dword(dtt)) or (MapFileCache[i1].imageBase <> imageBase) then begin
        MapFileCache[i1].mf.Free;
        i2 := High(MapFileCache);
        MapFileCache[i1] := MapFileCache[i2];
        SetLength(MapFileCache, i2);
      end else
        result := MapFileCache[i1].mf;
      break;
    end;
end;

procedure MapFileCache_Clear;
var i1 : integer;
begin
  for i1 := 0 to high(MapFileCache) do
    MapFileCache[i1].mf.Free;
  MapFileCache := nil;
end;

function FindMapFile(addr: pointer = nil) : TMapFile;
var arrCh    : array [0..MAX_PATH] of WideChar;
    b1       : boolean;
    fileName : UnicodeString;
    mbi      : TMemoryBasicInformation;
begin
  if addr = nil then
    addr := pointer(hInstance);
  try
    if (VirtualQuery(addr, mbi, sizeOf(mbi)) = sizeOf(mbi)) and
       (mbi.State = MEM_COMMIT) and (mbi.AllocationBase <> nil) then begin
      if GetVersion and $80000000 = 0 then begin
        b1 := GetModuleFileNameW(NativeUInt(mbi.AllocationBase), arrCh, MAX_PATH) <> 0;
        if b1 then
          fileName := arrCh;
      end else begin
        b1 := GetModuleFileNameA(NativeUInt(mbi.AllocationBase), pointer(@arrCh), MAX_PATH) <> 0;
        if b1 then
          fileName := UnicodeString(AnsiString(PAnsiChar(@arrCh)));
      end;
      if b1 then begin
        result := MapFileCache_Get(fileName, HMODULE(mbi.AllocationBase));
        if result = nil then begin
          result := TMapFile.Create(true, '', fileName, NativeUInt(mbi.AllocationBase), true, false);
          if result.IsValid then
            MapFileCache_Add(result, HMODULE(mbi.AllocationBase));
        end;
      end else
        result := TMapFile.Create(false, '', '', 0, false, false);
    end else
      result := TMapFile.Create(false, '', '', 0, false, false);
  except result := TMapFile.Create(false, '', '', 0, false, false) end;
end;

function LoadMapFile(const mapFile: UnicodeString; onlyAcceptMadFile: boolean = false) : TMapFile;
begin
  result := TMapFile.Create(true, '', mapFile, 0, true, onlyAcceptMadFile);
end;

function LoadMapFileEx(const mapFile: UnicodeString; codeOnly: boolean) : TMapFile;
begin
  result := TMapFile.Create(true, '', mapFile, 0, codeOnly, false);
end;

function ImportMapFile(const mapStream: AnsiString) : TMapFile;
begin
  result := TMapFile.Create(true, mapStream, '', 0, true, false);
end;

// ***************************************************************

function GetMapFileInfos2(address        : pointer;
                          var moduleName : UnicodeString;
                          var unitName   : UnicodeString;
                          var publicName : UnicodeString;
                          var publicAddr : pointer;
                          var line       : integer;
                          caller         : pointer      ) : boolean;
var mf : TMapFile;
begin
  if address = nil then
    address := caller;
  if address <> nil then begin
    mf := FindMapFile(address);
    result := mf.IsValid;
    if result then begin
      moduleName := mf.ModuleFileName;
      unitName   := mf.FindSegment(true, address).Unit_;
      with mf.FindPublic(address) do begin
        publicName := Name;
        publicAddr := Address;
      end;
      line := mf.FindLine(address);
      if line < 0 then
        line := 0;
    end else
      mf.Free;
  end else
    result := false;
end;

{$W+}
function GetMapFileInfos(address: pointer;
                         var moduleName : UnicodeString;
                         var unitName   : UnicodeString;
                         var publicName : UnicodeString;
                         var publicAddr : pointer;
                         var line       : integer      ) : boolean;
{$ifdef xe2}
  begin
    result := GetMapFileInfos2(address, moduleName, unitName, publicName, publicAddr, line, pointer(NativeUInt(ReturnAddress) - 1));
  end;
{$else}
  var ebp_ : dword;
  begin
    asm
      mov ebp_, ebp
    end;
    result := GetMapFileInfos2(address, moduleName, unitName, publicName, publicAddr, line, pointer(NativeUInt(pointer(ebp_ + 4)^) - 1));
  end;
{$endif}
{$W-}

function GetMyProcName2(includeLineNumber: boolean; caller: pointer) : UnicodeString;
var line : integer;
    mf   : TMapFile;
begin
  mf := FindMapFile(caller);
  if mf.IsValid then begin
    result := mf.FindSegment(true, caller).Unit_ + '.' + mf.FindPublic(caller).Name;
    if includeLineNumber then begin
      line := mf.FindLine(caller);
      if line > 0 then
        result := result + ' (' + IntToStrExW(line) + ')';
    end;
  end else begin
    mf.Free;
    result := '???';
  end;
end;

{$W+}
function GetMyProcName(includeLineNumber: boolean = false) : UnicodeString;
{$ifdef xe2}
  begin
    result := GetMyProcName2(includeLineNumber, pointer(NativeUInt(ReturnAddress) - 1));
  end;
{$else}
  var ebp_ : dword;
  begin
    asm
      mov ebp_, ebp
    end;
    result := GetMyProcName2(includeLineNumber, pointer(NativeUInt(pointer(ebp_ + 4)^) - 1));
  end;
{$endif}
{$W-}

function GetProcNameFromMapFile(proc: pointer) : UnicodeString;
var mf    : TMapFile;
    arrCh : array [0..MAX_PATH] of WideChar;
    us1   : UnicodeString;
    i1    : integer;
    b1    : boolean;
begin
  result := '';
  mf := FindMapFile(proc);
  if mf.IsValid then begin
    with mf.FindPublic(proc) do
      if IsValid and (Address = proc) then begin
        result := mf.FindSegment(true, address).Unit_;
        if result <> '' then
          result := result + '.';
        result := result + Name;
        if (result <> '') and (PosStrW('%', result) > 0) then begin
          if GetVersion and $80000000 = 0 then begin
            b1 := GetModuleFileNameW(mf.FHInstance, arrCh, MAX_PATH) > 0;
            if b1 then
              us1 := arrCh;
          end else begin
            b1 := GetModuleFileNameA(mf.FHInstance, pointer(@arrCh), MAX_PATH) > 0;
            if b1 then
              us1 := UnicodeString(AnsiString(PAnsiChar(@arrCh)));
          end;
          if b1 then begin
            for i1 := Length(us1) downto 1 do
              if us1[i1] = '\' then begin
                Delete(us1, 1, i1);
                break;
              end;
            result := result + ' (' + us1 + ')';
          end;
        end;
      end;
  end else
    mf.Free;
end;

procedure GetLineNumber(proc: pointer; var line: integer; var minAddr, maxAddr: pointer);
var mf : TMapFile;
begin
  if (proc <> nil) and ((line = 0) or (NativeUInt(proc) < NativeUInt(minAddr)) or (NativeUInt(proc) >= NativeUInt(maxAddr))) then begin
    mf := FindMapFile(proc);
    if mf.IsValid then begin
      line := mf.FindLine(proc, maxAddr);
      if line < 0 then
        line := 0;
      minAddr := proc;
    end else
      mf.Free;
  end;
end;

function GetMapFileAddress(const moduleName : UnicodeString;
                           const unitName   : UnicodeString;
                           const publicName : UnicodeString) : pointer;
var module : HMODULE;
    arrCh  : array [0..MAX_PATH] of WideChar;
    mf     : TMapFile;
    b1     : boolean;
    us1    : UnicodeString;
begin
  result := nil;
  if GetVersion and $80000000 = 0 then
    module := GetModuleHandleW(PWideChar(moduleName))
  else
    module := GetModuleHandleA(PAnsiChar(AnsiString(moduleName)));
  if module <> 0 then begin
    if GetVersion and $80000000 = 0 then begin
      b1 := GetModuleFileNameW(module, arrCh, MAX_PATH) <> 0;
      if b1 then
        us1 := arrCh;
    end else begin
      b1 := GetModuleFileNameA(module, pointer(@arrCh), MAX_PATH) <> 0;
      if b1 then
        us1 := UnicodeString(AnsiString(PAnsiChar(@arrCh)));
    end;
    if b1 then begin
      mf := MapFileCache_Get(us1, module);
      if mf = nil then begin
        mf := TMapFile.Create(true, '', us1, module, true, false);
        if mf.IsValid then
          MapFileCache_Add(mf, module)
        else
          mf.Free;
      end;
      if mf <> nil then
        result := mf.FindAddress(unitName, publicName);
    end;
  end;
end;

// ***************************************************************

initialization
  madDisAsm.GetProcNameFromMapFile := GetProcNameFromMapFile;
  madDisAsm.GetLineNumber          := GetLineNumber;
finalization
  MapFileCache_Clear;
end.
