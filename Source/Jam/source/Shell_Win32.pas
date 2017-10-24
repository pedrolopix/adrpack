unit Shell_Win32;

interface

uses Windows, ShlObj, ActiveX, SysUtils, Classes, ShellApi, Messages;
{$I VER.INC}
{$BOOLEVAL OFF}
{$ifdef _VCL_7_UP}
  {$WARN UNSAFE_TYPE OFF}
  {$WARN UNSAFE_CODE OFF}
  {$WARN UNSAFE_CAST OFF}
  {$WARN SYMBOL_PLATFORM OFF}
  {$WARN UNIT_PLATFORM OFF}
{$endif}

{$ifndef _VCL_7_UP}   // These declaration are missing in ShlObj.pas in Delphi 6 and below
const
  SID_IShellFolder2        = '{93F2F68C-1D1B-11D3-A30E-00C04F79ABD1}';
  // Some constants for IShellFolders.GetDefaultColumnState
  SHCOLSTATE_ONBYDEFAULT  = $00000010;   // should on by default in details view
  SHCOLSTATE_HIDDEN       = $00000100;   // not displayed in the UI
  {$EXTERNALSYM BIF_NEWDIALOGSTYLE}
  BIF_NEWDIALOGSTYLE = $0040;

type
  TShellDetails = packed record
    fmt: Integer; // Alignment
    cxChar: Integer; // Default width
    str: TStrRet;  // Column caption
  end;
  PShellDetails = ^TShellDetails;

  TSHColumnID = record
    fmtid: TGUID;
    pid:   DWORD;
  end;
  PSHColumnID = ^TSHColumnID;

  IShellFolder2 = interface(IShellFolder)
    [SID_IShellFolder2]
    function EnumSearches(ppEnum: Pointer): HResult; stdcall;
    function GetDefaultColumn(dwReserved: DWORD; var pSort: ULONG; var pDisplay: ULONG): HResult; stdcall;
    procedure F3; stdcall;
    function GetDefaultColumnState(iColumn: UINT; var pcsFlags: DWORD): HResult; stdcall;
    function GetDefaultSearchGUID(var lpGUID: TGUID): HResult; stdcall;
    function GetDetailsOf(pidl: PItemIdList; iColumn: UINT; var sd: TShellDetails): HResult; stdcall;
{    function EnumSearches(ppEnum: Pointer): HResult; stdcall;
    function GetDefaultColumnState(iColumn: UINT; var pcsFlags: DWORD): HResult; stdcall;
    function GetDefaultSearchGUID(var lpGUID: TGUID): HResult; stdcall;
    function GetDetailsEx(pidl: PItemIdList; pscid: PSHColumnID; pv: Variant): HResult; stdcall;
    function GetDetailsOf(pidl: PItemIdList; col: UINT; var info: TShellDetails): HResult; stdcall;
    function MapNameToSCID(pwszName: PWideChar; var pscid: TSHColumnID): Hresult; stdcall;
 } end;//IShellFolder2
{$endif}

{$ifndef _VCL_8_UP}  // These declaration are midding in ShlObj.pas in Delphi 7 and below
const
  // Define some interfaces
  {$EXTERNALSYM IID_IDataObject}
  IID_IDataObject:    TGUID = (D1:$0000010E;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$EXTERNALSYM IID_IDropTarget}
  IID_IDropTarget:    TGUID = (D1:$00000122;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$EXTERNALSYM IID_IDropSource}
  IID_IDropSource:    TGUID = (D1:$00000121;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$EXTERNALSYM IID_IShellDetails}
  IID_IShellDetails:  TGUID = (D1:$000214EC;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$EXTERNALSYM IID_IShellFolder2}
  IID_IShellFolder2:  TGUID = (D1:$93f2f68c;D2:$1d1b;D3:$11d3;D4:($a3,$0e,$00,$c0,$4f,$79,$ab,$d1));
  {$EXTERNALSYM IID_IPersistFile}
  IID_IPersistFile:   TGUID = (D1:$0000010B;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$EXTERNALSYM IID_IQueryInfo}
  IID_IQueryInfo:     TGUID = (D1:$00021500;D2:$0000;D3:$0000;D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$EXTERNALSYM IID_IShellIconOverlay}
  IID_IShellIconOverlay:TGUID= SID_IShellIconOverlay;
  {$EXTERNALSYM IID_IShellLink}
  IID_IShellLink : TGUID = (D1:$000214EE; D2:$0000; D3:$0000; D4:($C0,$00,$00,$00,$00,$00,$00,$46));
  {$EXTERNALSYM IID_IExtractImage}
  IID_IExtractImage : TGUID = '{BB2E617C-0920-11d1-9A0B-00C04FC2D6C1}';
  {$EXTERNALSYM IID_IExtractImage2}
  IID_IExtractImage2: TGUID = '{953BB1EE-93B4-11d1-98A3-00C04FB687DA}';

  {$EXTERNALSYM HDropFormatEtc}
  HDropFormatEtc: TFormatEtc = (cfFormat: CF_HDROP;
    ptd: nil; dwAspect: DVASPECT_CONTENT; lindex: -1; tymed: TYMED_HGLOBAL);


  {$EXTERNALSYM IEI_PRIORITY_MAX}
  IEI_PRIORITY_MAX     = $0002;
  {$EXTERNALSYM IEI_PRIORITY_MIN}
  IEI_PRIORITY_MIN     = $0001;
  {$EXTERNALSYM IEI_PRIORITY_NORMAL}
  IEI_PRIORITY_NORMAL  = $0000;
  {$EXTERNALSYM IEIFLAG_ASYNC}
  IEIFLAG_ASYNC    = $0001;
  {$EXTERNALSYM IEIFLAG_CACHE}
  IEIFLAG_CACHE    = $0002;
  {$EXTERNALSYM IEIFLAG_ASPECT}
  IEIFLAG_ASPECT   = $0004;
  {$EXTERNALSYM IEIFLAG_OFFLINE}
  IEIFLAG_OFFLINE  = $0008;
  {$EXTERNALSYM IEIFLAG_GLEAM}
  IEIFLAG_GLEAM    = $0010;
  {$EXTERNALSYM IEIFLAG_SCREEN}
  IEIFLAG_SCREEN   = $0020;
  {$EXTERNALSYM IEIFLAG_ORIGSIZE}
  IEIFLAG_ORIGSIZE = $0040;
  {$EXTERNALSYM IEIFLAG_QUALITY}
  IEIFLAG_QUALITY  = $0200;
  {$EXTERNALSYM SFGAO_ENCRYPTED}
  SFGAO_ENCRYPTED = $00002000;


type
  IExtractImage = interface(IUnknown)
    ['{BB2E617C-0920-11d1-9A0B-00C04FC2D6C1}']
    function GetLocation(Buffer: PWideChar;
                         BufferSize: DWORD;
                         var Priority: DWORD;
                         var Size: TSize;
                         ColorDepth: DWORD;
                         var Flags: DWORD ): HResult; stdcall;
    function Extract(var BmpImage: HBITMAP): HResult; stdcall;
  end;//IExtractImage

  IExtractImage2 = interface(IExtractImage)
    ['{953BB1EE-93B4-11d1-98A3-00C04FB687DA}']
    function GetTimeStamp(var DateStamp: TFILETIME): HResult; stdcall;
  end;//IExtractImage2

type
  IShellDetails = interface(IUnknown)
    function GetDetailsOf( pidl: PItemIdList;  col: UINT;  var info: TShellDetails ): HResult; stdcall;
    function ColumnClick( col: UINT ): HResult; stdcall;
  end;
{$endif}

type
  IntPtr = Pointer;// Introduced for compatibility reasons with .NET
  TFilenameBuffer = array [0..MAX_PATH] of Char;
  TFilenameBufferW = array [0..MAX_PATH] of WideChar;

  function GetStringFromStrRet(IdList: PItemIdList; str: TStrRet): TFilename;//For internal use
  function CreatePIDL(Size: UINT): PItemIDList;
  function GetPidlSize(pidl: PITEMIDLIST): integer;
  function CopyItemIdList(ID: PItemIDList): PItemIdList;
  function ConcatItemIdLists(ID1, ID2: PItemIDList): PItemIDList;
  function GetItemIdListDepth(P: PItemIdList): Cardinal;
  function GetItemIdListPart(Pidl: PItemIdList; idx: Cardinal): PItemIdList;
  function GetItemIdListStart(ItemIdList: PItemIdList; NumElements: Integer): PItemIdList;
  function GetIdListFromPath(Shlfolder: IShellfolder; path: TFilename): PItemIdList;
  function GetDomainFromIdList(ShellFolder: IShellFolder; ItemIdList: PItemIdList): TFilename;
  function GetErrorMessageText(ID: Integer): String;
  function GetFilenamesFromHandle(h: HGlobal): TStrings;
  function _GetLinkTarget(const filepath: TFilename; out Win32FindData: TWin32FindData): TFilename;
  function MatchPattern(element, pattern: PChar): Boolean;

const
  JAM_SHELLNOTIFICATION = WM_USER + 987; // may be freely defined

type
  NOTIFYREGISTER = record
    pidlPath : PItemIDList;
    bWatchSubtree : boolean;
  end;
  PNOTIFYREGISTER = ^NOTIFYREGISTER;

var
  JamSHChangeNotifyRegister: function ( hWnd: HWND; dwFlags: integer; wEventMask : cardinal; uMsg: UINT; cItems : integer; lpItems : PNOTIFYREGISTER) : HWND; stdcall = nil;
  JamSHChangeNotifyDeregister: function (hWnd: HWND) : boolean; stdcall = nil;
  JamSHILCreateFromPath: function (Path: Pointer; PIDL: PItemIDList; var Attributes: ULONG):HResult; stdcall = nil;
  JamSHAutoComplete: function(hwndEdit: HWND; dwFlags: dWord): LongInt; stdcall = nil;

implementation

uses ShellBrowser;

function GetStringFromStrRet(IdList: PItemIdList; str: TStrRet): TFilename;
begin
  case str.uType of
    STRRET_CSTR:
      Result := str.cstr;
    STRRET_OFFSET:
      if Assigned(IdList) then
        SetString(Result, PChar(UINT(IdList)+str.uOffset), StrLen(PChar(UINT(IdList)+str.uOffset)));
    STRRET_WSTR:
      Result := WideCharToString(str.pOleStr);
  end;
end;//GetStringFromStrRet

function GetErrorMessageText(ID: Integer): String;
const flags = FORMAT_MESSAGE_IGNORE_INSERTS or FORMAT_MESSAGE_FROM_SYSTEM;
var   msg: Array [0..255] of char;
begin    // MAKELANGID(LANG_NEUTRAL, SUBLANG_DEFAULT)
  FormatMessage(flags, nil, ID, 0, @msg[0], High(msg), nil);
  Result := msg;
end;//GetErrorMessageText

// Allocates the memory for a new ItemIdList
function CreatePIDL(Size: UINT): PItemIDList;
begin
  Result := Allocator.Alloc(Size);
  if Assigned(Result) then FillChar(Result^, Size, #0);
end;

// Calculates the size of an ItemIdList
function GetPidlSize(pidl: PITEMIDLIST): integer;
begin
  Result := 0;
  if pidl <> nil then begin
    Inc(Result, SizeOf(pidl^.mkid.cb));
    while pidl^.mkid.cb <> 0 do begin
      Inc(Result, pidl^.mkid.cb);
      Inc(longint(pidl), pidl^.mkid.cb);
    end;
  end;
end;

// Concatenates two ItemIdLists, e.g. to make an absolute ItemIdList
function ConcatItemIdLists(ID1, ID2: PItemIDList): PItemIDList;
var S1, S2: UINT;
begin
  // We need to copy ID1 even if ID2 is nil, since the result has to be an independent PITemIDList
  S1 := GetPIDLSize(ID1);
  S2 := GetPidlSize(ID2);
  if Assigned(ID1) and Assigned(ID2) then Dec(S1, SizeOf(ID1.mkid.cb));// We do not need to count the root of the pidl two times, if both PITemIdLists are assigned

  Result := CreatePIDL(S1 + S2);
  if Result <> NIL then begin
    if (ID1 <> NIL) then
      Move(ID1^, Result^, S1);
    if (ID2 <> NIL) then
      Move(ID2^, PChar(Result)[S1], S2);
  end;
end;//ConcatItemIsLists

// Copys an ItemIdList into new memeory
function CopyItemIdList(ID: PItemIDList): PItemIdList;
var S: UINT;
begin
  if not Assigned(ID) then begin Result:=nil; exit end;
  S := GetPIDLSize(ID);
  Result := CreatePIDL(S);
  If Assigned(Result) then
    Move(ID^, Result^, S);
end;//CopyItemIdList

// returns the number of elements in the given ItemIDList;
function GetItemIdListDepth(P: PItemIdList): Cardinal;
begin
  result := 0;
  if not Assigned(p) then exit;
  while PWord(p)^ <> 0 do
  begin
    Inc(PByte(p), PWord(p)^);
    Inc(result);
  end;
end;//GetItemIdListDepth

// Returns the part idx of the given ItemIdList
function GetItemIdListPart(Pidl: PItemIdList; idx: Cardinal): PItemIdList;
var p: Pointer;
    curidx: Cardinal;
begin
  p := Pidl;
  curidx := 0;
  while (PWord(p)^ <> 0) and (curidx <> idx) do
  begin
    Inc(PByte(p), PWord(p)^);
    Inc(curidx );
  end;

  if (curidx = idx) then
  begin
    Result := Allocator.Alloc( PWord(p)^ + 2 );
    Move(p^, Result^, PWord(p)^);
    PWord(UINT(Result) + PWord(p)^)^ := 0;
  end
  else
    Result := nil;
end;//GetItemIdListPart

// Returns the first NumElements parts of the given ItemIdList
function GetItemIdListStart(ItemIdList: PItemIdList; NumElements: Integer): PItemIdList;
var old, tmp: PItemIdList;
    depth   : Integer;
begin
  Result := CopyItemIdList(ItemIdList);
  tmp := Result; old := Result;
  depth := 0;
  while (tmp^.mkid.cb <> 0) and (depth<=NumElements) do begin
    old := tmp;
    Inc(longint(tmp), tmp^.mkid.cb);
    Inc(depth);
  end;
  old.mkid.cb := 0;
end;//GetItemIdListStart

// Returns an ItemIDList for the specified path, relative to th specified ShellFolder
// If nil is passed for Shlfolder, then the Desktopfolder is used
function GetIdListFromPath(Shlfolder: IShellfolder; path: TFilename): PItemIdList;
var szOleChar: Array [0..MAX_PATH] of widechar;
    ulEaten,
    ulAttribs: ULONG;
    lpifq    : PItemIDList;
    hr       : HRESULT;
begin
  if not Assigned(ShlFolder) then ShlFolder := Desktop;
  if Length(path)=0 then begin
    Result := CopyItemIdList(DesktopIdList);
    exit;
  end;
  MultiByteToWideChar(CP_ACP, MB_PRECOMPOSED, PAnsiChar(path), -1, @szOleChar, sizeof(szOleChar));
  hr := ShlFolder.ParseDisplayName(0, nil, @szOleChar, ulEaten, lpifq, ulAttribs);
  if hr=NOERROR then Result := lpifq
  else Result := nil;
end;//GetIdListFromPath

function GetDomainFromIdList(ShellFolder: IShellFolder; ItemIdList: PItemIdList): TFilename;
var pnr: PNetResource;
    nr_size: Cardinal;
    hr: HResult;
begin
  Result := '';
  nr_size := sizeof(TNetResource) + MAX_PATH;
  try GetMem(pnr, nr_size);
  except exit end;
  hr := SHGetDataFromIDList(ShellFolder, ItemIdList, SHGDFIL_NETRESOURCE, pnr, nr_size);
  if hr=NO_ERROR then begin
    if (pnr.dwDisplayType in [RESOURCEDISPLAYTYPE_DOMAIN,RESOURCEDISPLAYTYPE_SERVER]) then begin
      Result := pnr.lpRemoteName;
    end;//if
  end;//if
  FreeMem(pnr);
end;//IsDomain


// Returns a TStringList that contains the file names of a DragDrop operation or the clipboard
// The returned TStringList must be freed by the calling application
function GetFilenamesFromHandle(h: HGlobal): TStrings;
var num, i   : Integer;
    FFileName: TFilenameBuffer;
begin
  Result := nil;
  if h=0 then exit;
  num := DragQueryFile(h, $FFFFFFFF, nil, 0);
  if num<=0 then exit;
  Result := TStringList.Create;
  for i:=0 to num-1 do begin
    if Failed(DragQueryFile(h, i, @FFileName[0], SizeOf(FFileName))) then
      break;
    Result.Add(FFileName);
  end;//for
end;//GetFilenamesFromHandle

function _GetLinkTarget(const filepath: TFilename; out Win32FindData: TWin32FindData): TFilename;
var   Link  : IShellLink;
      PFile : IPersistFile;
      WBuff : array [0..MAX_PATH] of WideChar;
      Buff  : array [0..MAX_PATH] of Char;
begin
  Result := '';
  if CoCreateInstance(CLSID_ShellLink, nil, CLSCTX_INPROC_SERVER, IID_IShellLink, Link) <> NO_ERROR then exit;
  try
    if (Link.QueryInterface(IID_IPersistFile, PFile) <> NO_ERROR) or not Assigned(PFile) then exit;
    MultiByteToWideChar(CP_ACP, 0, PAnsiChar(filepath), -1, WBuff, MAX_PATH);
    try
      if PFile.Load(WBuff, STGM_READ) <> NO_ERROR then exit;
      if Link.GetPath(Buff, MAX_PATH, Win32FindData, SLGP_UNCPRIORITY) = NO_ERROR then begin
        Result := Buff;
        exit;
      end;//if
    finally
      Pfile := nil;
    end;//try..finally
  finally
    Link := nil;
  end;//try..finally
end;//_GetLinkTarget

// Helper function for pattern matching for old Delphi versions
function MatchPattern(element, pattern: PChar): Boolean;
begin
  // The function MatchesMask() from Delphi's Mask unit may also be used
  // by commentin in the next, line, unfortunately it is not part of every
  // Delphi / C++ version. Don't forget to add 'Masks' to the uses list.
  //  Result := MatchesMask(element, pattern); exit;
  if 0 = StrComp(pattern,'*') then
    Result := True
  else if (element^ = Chr(0)) and (pattern^ <> Chr(0)) then
    Result := False
  else if element^ = Chr(0) then
    Result := True
  else begin
    case pattern^ of
    '*': if MatchPattern(element,@pattern[1]) then
           Result := True
         else
           Result := MatchPattern(@element[1],pattern);
    '?': Result := MatchPattern(@element[1],@pattern[1]);
    else
      if UpperCase(element^) = Uppercase(pattern^) then
        Result := MatchPattern(@element[1],@pattern[1])
      else
        Result := False;
    end;
  end;
end;//MatchPattern

var h_shlwapidll : THandle;
    h_shell32dll : THandle;

initialization

  if not IsLibrary then OleInitialize(nil);
  // Load Shell32 library and get address of some API functions
  h_shell32dll := LoadLibrary('Shell32');
  if h_shell32dll<>0 then begin
    JamSHChangeNotifyRegister := GetProcAddress(h_shell32dll, MAKEINTRESOURCE(2));
    JamSHChangeNotifyDeregister := GetProcAddress(h_shell32dll, MAKEINTRESOURCE(4));
    JamSHILCreateFromPath := GetProcAddress(h_shell32dll, MAKEINTRESOURCE(28));
  end;

  h_shlwapidll := LoadLibrary('shlwapi');
  if (h_shlwapidll>0) then begin
    JamShAutoComplete := GetProcAddress(h_shlwapidll, 'SHAutoComplete');
  end;

finalization

  if (h_shlwapidll>0) then FreeLibrary(h_shlwapidll);
  if (h_shell32dll>0) then FreeLibrary(h_shell32dll);
  //if not IsLibrary then OleUninitialize; // This line of code should be present according to Micrsoft, but makes applications hang at the end, if the HP Share-To-Web shell extension has been loaded into the context of the application. :-(

end.//Shell_Win32
