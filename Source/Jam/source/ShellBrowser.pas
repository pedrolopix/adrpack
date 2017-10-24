unit ShellBrowser;

// TShellBrowser is a Delphi component, which allows easy browsing through the
// shell name space of Windows 95/NT. For every object it can show the explorer
// context menu, the properties dialog, the correct icon, etc. So it is easy to
// add typical Win95 functions to your application and you can build an explorer
// like application with only a few lines of code.
//
// Author: Joachim Marder, JAM Software
// E-mail: marder@jam-software.com
// Copyright (c) 1997-2004 by Joachim Marder
//

interface
{$R ShellBrowser.res}
{$I VER.INC}
{$BOOLEVAL OFF}
{$ifdef _VCL_7_UP}
  {$WARN UNSAFE_TYPE OFF}
  {$WARN UNSAFE_CODE OFF}
  {$WARN UNSAFE_CAST OFF}
  {$WARN SYMBOL_PLATFORM OFF}
  {$WARN UNIT_PLATFORM OFF}
{$endif}
{$IFDEF _CPPB_4_UP}
  {$HPPEMIT '#define NO_WIN32_LEAN_AND_MEAN' }
  {$HPPEMIT '#include <shlobj.hpp>' }
  {$HPPEMIT '#define _WIN32_IE 0x0500' }
{$ENDIF}
{$IFDEF CLR}{$UNSAFECODE ON}{$ENDIF}


uses
  Windows, Messages, SysUtils, Graphics, Controls, Forms, Classes, Dialogs,
  Menus, ShellApi, ComCtrls, Shlobj, ActiveX, StdCtrls, ExtCtrls,
  ComObj ,ImgList, {$ifdef WIN32} Shell_Win32 {$else} WinUtils, System.Runtime.InteropServices, System.Text, Shell_DotNet {$endif};

{$IFDEF _CPPB_3_UP}
  {$ObjExportAll On}
{$ENDIF}

{$ifdef _CPPB_5_UP}{$ifndef NO_WIN32_LEAN_AND_MEAN}
  C++ Builder users: Due to some changes that Borland has done to the shell
  header files, you have to add the conditional define NO_WIN32_LEAN_AND_MEAN
  to the Coniditonal Defines section of your project options. Otherwise the
  header files containing the Windows shell stuff will not be included and
  your project won't compile. For more information see:
  http://www.borland.com/devsupport/bcppbuilder/patches/bcpp5/Upd1rdme.txt
  This compiler error will disappear when the conditional define
  NO_WIN32_LEAN_AND_MEAN is added to your project options.
{$endif}{$endif}

const

JAM_COMPONENT_VERSION = ' V3.32';


type
  TJamShellFolder = (SF_FILESYSTEMFOLDER, SF_BITBUCKET, SF_CONTROLS, SF_DESKTOP,
                     SF_DESKTOPDIRECTORY, SF_DRIVES, SF_FONTS, SF_NETHOOD, SF_NETWORK,
                     SF_PERSONAL, SF_PRINTERS, SF_PROGRAMS, SF_RECENT, SF_SENDTO,
                     SF_STARTMENU, SF_STARTUP, SF_TEMPLATES, SF_FAVORITES,
                     SF_COMMON_STARTMENU, SF_COMMON_STARTUP, SF_COMMON_DESKTOPDIRECTORY,
                     SF_APPDATA, SF_PRINTHOOD, SF_COMMON_FAVORITES, SF_INTERNET_CACHE,
                     SF_COOKIES, SF_HISTORY, SF_COMMON_PROGRAMS
                     {$ifdef _VCL_6_UP}
                     , SF_ALTSTARTUP, SF_COMMON_APPDATA, SF_COMMON_DOCUMENTS, SF_INTERNET,
                     SF_LOCAL_APPDATA, SF_MYPICTURES, SF_PROGRAM_FILES, SF_SYSTEM,
                     SF_PROGRAM_FILES_COMMON
                     {$endif}
                   );

const  SF_UNKNOWN = SF_FILESYSTEMFOLDER;

//////////////////////////////// SHELLBROWSER //////////////////////////////////
type
  TOnContextMenuSelectEvent = procedure(const command: String; var execute: Boolean) of object;

  TShellBrowser = class(TComponent)
  private
    FDirectory        : TFilename;       // Path of the current folder
    FFolderIdList     : PItemIdList;  // Absolute ItemIdList of the current folder
    FShellFolder      : IShellFolder; // IShellFolder Interface of the current folder
    FItemIDList       : PItemIDList;  // Relative ItemIdList of the active object
    FAbsoluteIdList   : PItemIdList;  // Cache for the absolute IdList of the currebt object
    Objects           : IEnumIdList;  // For Enumerating Objects in a Folder
    FFileSystemOnly   : Boolean;      // Show Only file system objects
    FMultiObjects     : TStringList;  // StringList for Multiple objects
    FSortDirection    : Integer;      // Sort direction for HandleColumnClick
    FLastColSorted    : Integer;      // Last Column Sorted by HandleColumnClick
    FFilter           : TStrings;     // Filter for the visible files, e.g. *.doc
    ActiveIContextMenu: IContextMenu2; // For handling submenus of the context menu
    ActiveDelphiContextMenu: TPopupMenu; // dto
    Ishd              : IShellDetails;    // IShellDetails interface for the current folder
    IShF2             : IShellFolder2;    // IShellFolder2 interface (including IShellDetails intertface in Win2000 and later
    TriedIshd         : Boolean;
    FindData          : TWin32FindData;
    FileSystemFolder  : Boolean;      // For FillListView
    fOnRename         : TNotifyEvent;
    fOnContextMenuSelect: TOnContextMenuSelectEvent;
    fInitialized      : Boolean;       // Component Initialized?
    fReadOnly         : Boolean;
    fHasSubFolders    : Integer;
    fShowErrorMessages: Boolean;       // -> property ShowErrorMessages
    fShowContextMenuOnTop: Boolean;
    {$ifdef WIN32}
    ColumnWidth       : Array [0..15] of Integer;
    {$endif}

  protected
    procedure SetDirectory(const Path: TFilename);
    procedure SetObjectName(ObjName: TFilename);
    procedure SetItemIdList(IdList: PItemIdList);
    procedure SetFolderIdList(IdList: PItemIdList);
    procedure SetShellfolder(Folder: IShellfolder);
    procedure SetAbsoluteItemIdList(IdList: PItemIdList);
    procedure Loaded; override;
    function  GetIconNumber: Integer;
    function  GetSelectedIconNumber: Integer;
    function  GetItemIdList: PItemIdList;
    function  GetFolderIdList: PItemIdList;
    function  GetObjectName: TFilename;
    function  GetIShellDetails: Boolean;
    function  GetDomain: TFilename;
    function  GetAbsoluteItemIdList: PItemIdList;
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;
    procedure SetFilter(aFilter: TFilename);
    function  GetFilter: TFilename;
    function  GetVersion: String;
    procedure SetVersion(s: String);
    function  GetWinHandle: THandle;
    function  PrepareItemIdLists(var pidls: Array of PItemIdList): Integer;
    function  FilterMatch: Boolean;
    property  WinHandle: THandle read GetWinHandle;

  public
    // Constructor of TShellBrowser
    constructor Create(AOwner: TComponent); override;
    // Destructor of TShellBrowser
    destructor  Destroy; override;
    // Mainly for internal use. Initializes the component after it has been successfully created or loaded
    procedure Initialize;
    // Enumerate the next object in the current folder
    function  Next: Boolean;
    // Shows the context menu for the current object at Point lppt of the screen
    function  ShowContextMenu(lppt: TPoint; M: TPopUpMenu): String;{$ifdef CLR} unsafe; {$endif}
    // Invokes a command of the context menu of the current object
    function  InvokeContextMenuCommand(verb: String): Boolean;
    // Returns, if the current object is a folder
    function  IsFolder: Boolean;
    // Returns, if the current object is a folder which has subfolders
    function  HasSubFolders: Boolean;
    // Returns, if the current object can be renamed
    function  CanRename: Boolean;
    // Returns, if the current object is a hidden object
    function IsHidden: Boolean;
    // Returns True, if the current object is a link
    function IsLink: Boolean;
    // Returns the target path, if the current object is a link to a folder, emtpy string otherwise
    function IsLinkToFolder: TFilename;
    // Get Attributes of the current object
    function GetAttributes(Attributes: UINT): UINT;
    // Displays the windows BrowseForFolder Dialog
    {$ifdef WIN32}function BrowseForFolder(Msg: String): Boolean; {$endif}
    // Gets the well formatted shell name of the current object
    function  GetShellObjectName: TFilename;
    // Selects the parent folder of the current folder
    function  SelectParent: Boolean;
    // Browses into the current object
    function  BrowseObject: Boolean;
    {$ifdef WIN32}
    // Fills a ListView with data of the current folder
    function  FillListView(ListView: TListView; Details: Boolean): Boolean;
    // Handles a Column Click on a ListView Column, Called autimatically if FillListView was called
    procedure HandleColumnClick(Sender: TObject; Column: TListColumn);
    {$endif}
    // Renames the current object
    procedure RenameObject(var NewName: TFilename);
    // Shows the net connection dialog. which allows thr user to connect a network drive
    function  ShowNetConnectionDialog: Boolean;
    // Allows you to select special (non file system) folders
    function BrowseSpecialFolder(folder: TJamShellFolder): Boolean;
    // Number of the icon for the current file in the system image list
    property IconNumber  : Integer read GetIconNumber;
    property SelectedIconNumber: Integer read GetSelectedIconNumber;
    // Returns the icon index of the desktop icon
    function  GetDesktopIconIndex: Integer;
    // Returns the overlay index of the current object;
    function GetOverlayIndex: Integer;
    // Returns the language dependant name of the Desktop
    function  GetDesktopName: TFilename;
    // Copies a thumbnail preview to the given Bitmap/Iamge
    function GetThumbnailBitmap(width, height: Integer): THandle;
    function GetThumbnailImage(Image: TImage): Boolean;
    // ItemIdList of the current Folder
    property FolderIdList: PItemIdList read GetFolderIdList write SetFolderIdList;
    // ItemIdList of the current object
    property ItemIdList : PItemIDList read GetItemIdList write SetItemIdList;
    // Absolute ItemIdList of the current object
    property AbsoluteItemIdList: PItemIDList read GetAbsoluteItemIdList write SetAbsoluteItemIdList;
    // IShellFolder interface for the current folder
    property ShellFolder : IShellfolder read FShellFolder write SetShellFolder;
    // Set this property to True to prevent operations like 'delete', 'cut', 'paste'
    property ReadOnly: Boolean read fReadOnly write fReadOnly;
    // Returns a TShellFolder constant if the current Folder is a special folder, SF_UNKNOWN otherwise
    function IsSpecialFolder: TJamShellFolder;
    // Returns a TShellFolder constant if the current Object is a special folder, SF_UNKNOWN otherwise
    function IsSpecialObject: TJamShellFolder;
    // Returns the Text which should appear in column col of a ListView
    function GetColumnText(col: Integer; Header: Boolean): String;
    // Returns the Alignment and size of column col
    function GetColumnInfo(col: Integer; var Width: Integer): TAlignment;
    // Returns the size of the current file in Bytes and -1 upon error
    function GetFileSize: Int64;
    // Handles messages of popup messages, neccessary to show Send To submenu correct
    procedure HandlePopupMessages(var Message: TMessage);
    // saves Thumbnailimage as a Jpeg-file
    procedure SaveThumbnailToJPEG(const SourceFilename, ThumbnailFilename: TFilename; Width: Longint = 100; height: LongInt = 100; Quality: LongInt = 80);
    // Returns a string with the InfoTip
    function GetInfoTip: String;


  published
    property Filter      : TFilename read GetFilter write SetFilter;
    // Path of the current folder
    property Folder      : TFilename read FDirectory write SetDirectory;
    // Name of the current object in Folder
    property ObjectName  : TFilename read GetObjectName write SetObjectName;
    // Show only file system objects or not
    property FileSystemOnly: Boolean read FFileSystemOnly write FFileSystemOnly default False;
    // Handles operations for multiple objects
    property MultiObjects: TStringList read FMultiObjects write FMultiObjects;
    // Show error messages or not?
    property ShowErrorMessages: Boolean read fShowErrorMessages write fShowErrorMessages default False;
    // This property lets you decide, if the shell context menu should be added on Top or on Bottom of the supplied TPopupMenu
    property ShowContextMenuOnTop: Boolean read fShowContextMenuOnTop write fShowContextMenuOnTop default True;
    // Version information for this component
    property Version     : String read GetVersion write SetVersion stored false;
    // OnRename Event is fired if the user selected the "Rename" menu item from the context menu
    property OnRename: TNotifyEvent read fOnRename write fOnRename;
    // This event occurs when the user has selected an item of the context menu
    property OnContextMenuSelect: TOnContextMenuSelectEvent read fOnContextMenuSelect write fOnContextMenuSelect;
  end;//TShellBrowser

  EShellBrowserError = class(Exception);

  TJamImageListSize = (si_small, si_large);

  TJamSystemImageList = class(TCustomImageList)
  private
    fSize: TJamImageListSize;
  protected
    procedure SetSize(aSize: TJamImageListSize);
    procedure WriteState(Writer: TWriter); override;
    function  GetShareImages: Boolean;
    procedure SetShareImages(val: Boolean);
    procedure ReadState(Reader: TReader); override;
  public
    constructor Create(AOwner: TComponent); override;
    procedure SetImageListHandle;
    function GetIndexFromExtension(Extension: TFilename): Integer;
    function GetIndexFromFileName(FileName: TFilename): Integer;
    function GetFolderIconNumber: Integer;
    function GetSpecialFolderIcon(folder: TJamShellFolder): Integer;
  published
    property ShareImages: Boolean read GetShareImages  write SetShareImages nodefault;
    property Size: TJamImageListSize read fSize write SetSize;
    property DrawingStyle;
    property OnChange;
  end;

const
  // Overlay Indexes
  NoOverlay = -1;
  ShareOverlay = 0;
  LinkOverlay = 1;

  WM_GETISHELLBROWSER = (WM_USER+7);

type

  TPidlHistory = class(TList)
  private
    fPosition: Integer;
  protected
    function GetCurrentItemIDList: PItemIdList;
    procedure SetPosition(const Value: Integer);
  public
    procedure Add(pidl: PItemIdList); virtual;
    procedure Delete(Index: Integer); virtual;
    procedure MoveForward(const Delta: Integer); virtual;
    procedure MoveBack(const Delta: Integer); virtual;
    property  Position: Integer read fPosition write SetPosition;
    property  CurrentItemIDList: PItemIdList read GetCurrentItemIDList;
  end;//TPidlList

var
  Allocator : IMalloc;          // Memory allocator of the shell
  Desktop   : IShellFolder;     // IShellFolder Interface of the Desktop
  DesktopIdList  : PItemIdList; // Absolute ItemIdList of the Desktop folder
  NetHoodIdList : PItemIdList;  // Fully qualified ItemIdList of the Net Hood
  CF_IDLIST: TClipFormat;       // Registered clipboard format for ItemIdLists
  IsNT      : Boolean;          // True if the current operating system is Windows NT or later
  IsOldWindows : Boolean;       // True if the current Windows Version is Win95/Win98/WinNT4

  function  GetIdListFromSpecialFolder(folder: TJamShellFolder): PItemIdList;
  function  GetPathFromSpecialFolder(folder: TJamShellFolder): TFilename;
  function  GetMyDocumentsPath: TFilename; {$ifdef _VCL_6_UP} deprecated; {$endif} // Use GetPathFromSpecialFolder(SF_PERSONAL) instead
  function  TestForSpecialFolder(pidl_1: PItemIdList): TJAmShellFolder;
  function  IsNetworkPidl(full_pidl: PItemIdList): Boolean;
  function GetFriendlyName(fullpath: TFilename): TFilename;
  function  GetPathFromPidl(Pidl: PItemIDList): TFilename;
  function  GetRelativePath(const absolute_path: TFilename; const abs_to_relative: TFilename): TFilename; //returns the path for the second parameter relative to the first parameter
  function  EnableAutoComplete(Edit: TEdit; FileSystem: Boolean; URL: Boolean): Boolean; //Enables or Disables Windows Autocomplete feature for a givern TEdit box
  procedure FreeStrRet(const str: TStrRet);// For internal use
  function  GetFilenamesFromClipboard: TStrings;
  function  EnsureBackSlash(const Path : TFilename) : TFilename;// Returns the given directory path with a trailing backslash
  function  IsDrive(const path: TFilename): Boolean;
  function  IsDriveReady(const Path: TFilename): Boolean;
  function  GetFileSize(const FilePAth: TFilename): Int64;
  function  GetOwningWindowHandle: THandle;
  function  GetLinkTarget(const filepath: TFilename): TFilename; // returns the target path of a link
  function GetFilenamesFromDataObject(lpdobj: IDataObject): TStrings;


  // Undocumented Shell Change Notify Functions
const
  JAM_SHELLNOTIFICATION = WM_USER + 987; // may be freely defined

type
  NOTIFYREGISTER = record
    pidlPath : PItemIDList;
    bWatchSubtree : boolean;
  end;
  PNOTIFYREGISTER = ^NOTIFYREGISTER;

var
{  fGetDiskFreeSpaceEx: function (lpDirectoryName: PChar; var lpFreeBytesAvailableToCaller, lpTotalNumberOfBytes, lpTotalNumberOfFreeBytes: Int64): BOOL; stdcall;}

  JamSHChangeNotifyRegister: function ( hWnd: HWND; dwFlags: integer; wEventMask : cardinal; uMsg: UINT; cItems : integer; lpItems : PNOTIFYREGISTER) : HWND; stdcall;
  JamSHChangeNotifyDeregister: function (hWnd: HWND) : boolean; stdcall;
  JamSHILCreateFromPath: function (Path: Pointer; PIDL: PItemIDList; var Attributes: ULONG):HResult; stdcall;

procedure Register;



implementation /////////////////////////////////////////////////////////////////////////////////////

uses ShellStrings, CommCtrl, Clipbrd {$ifndef _VCL_8_UP}, jpeg {$endif}
  {$ifdef _VCL_6_UP}, SHFolder, Masks {$endif};

const
  SpecialFolders : Array [TJamShellFolder] of Integer = (
     CSIDL_DRIVES, CSIDL_BITBUCKET,
     CSIDL_CONTROLS, CSIDL_DESKTOP, CSIDL_DESKTOPDIRECTORY, CSIDL_DRIVES,
     CSIDL_FONTS, CSIDL_NETHOOD, CSIDL_NETWORK, CSIDL_PERSONAL,
     CSIDL_PRINTERS, CSIDL_PROGRAMS, CSIDL_RECENT, CSIDL_SENDTO,
     CSIDL_STARTMENU, CSIDL_STARTUP, CSIDL_TEMPLATES, CSIDL_FAVORITES,
     CSIDL_COMMON_STARTMENU, CSIDL_COMMON_STARTUP,
     CSIDL_COMMON_DESKTOPDIRECTORY, CSIDL_APPDATA, CSIDL_PRINTHOOD
     , CSIDL_COMMON_FAVORITES, CSIDL_INTERNET_CACHE, CSIDL_COOKIES, CSIDL_HISTORY,
     CSIDL_COMMON_PROGRAMS
     {$ifdef _VCL_6_UP}
     , CSIDL_ALTSTARTUP, CSIDL_COMMON_APPDATA, CSIDL_COMMON_DOCUMENTS, CSIDL_INTERNET,
     CSIDL_LOCAL_APPDATA, CSIDL_MYPICTURES, CSIDL_PROGRAM_FILES, CSIDL_SYSTEM,
     CSIDL_PROGRAM_FILES_COMMON
     {$endif}
    );


var  _dummy_menu_items : Array [0..255] of TMenuItem;


function EnsureBackSlash(const Path: TFilename): TFilename;
begin
  if (length(path)<=0) then begin Result := ''; exit end;
  if Path[length(Path)] <> '\' then
    Result := Path + '\'
  else
    Result := Path;
end;//EnsureBackSlash


procedure FreeStrRet(const str: TStrRet);
begin
  if (str.uType = STRRET_WSTR) and Assigned(str.pOleStr) then
    Allocator.Free(str.pOleStr);
end;//FreeStrRet

// Returns a TStringList that contains the file names of a DragDrop operation or the clipboard
// The returned TStringList must be freed by the calling application
function GetFilenamesFromClipboard: TStrings;
begin
  Result := GetFilenamesFromHandle(Clipboard.GetAsHandle(CF_HDROP));
end;//GetFilenamesFromClipboard

// Returns an ItemIdList for the spcified special folder
function GetIdListFromSpecialFolder(folder: TJamShellFolder): PItemIdList;
begin
  if not SHGetSpecialFolderLocation(0, SpecialFolders[folder], Result)=NOERROR then
    Result := nil
end;//GetIdListFromSpecialFolder

function GetPathFromSpecialFolder(folder: TJamShellFolder): TFilename;
var ItemIdList: PItemIdList;
begin
  Result := '';
  if not SHGetSpecialFolderLocation(0, SpecialFolders[folder], ItemIdList)=NOERROR then exit;
  Result := GetPathFromPidl(ItemIdList);
  Allocator.Free(ItemIdList);
end;//GetIdListFromSpecialFolder

function TestForSpecialFolder(pidl_1: PItemIdList): TJAmShellFolder;
var pidl_2: PItemIdList;
    f     : TJamShellFolder;
    hr    : HResult;
begin
  Result := SF_UNKNOWN;
  // We start the for loop with the second item, cause SF_FILESYSTEMFOLDER matsches nealry everything
  for f:= Succ(Low(f)) to HIGH(f) do
    try
      if SHGetSpecialFolderLocation(0, SpecialFolders[f], pidl_2)=NOERROR then begin
        hr := DeskTop.CompareIds(0, pidl_1, pidl_2);
        if hr=0 then begin
          Result := f;
          break;//for
        end;
        Allocator.Free(pidl_2);
      end;//if
    except
    end;
end;

// Returns True if the given path is a drive like 'C:' or 'D:\'
function IsDrive(const path: TFilename): Boolean;
begin
  Result := (Length(path) in [2..3]) and (path[2] = ':')
end;//IsDrive

// Returns True if a (removable) can be accessed / has a media inserted
function IsDriveReady(const Path: TFilename): Boolean;{$ifdef CLR}unsafe;{$endif}
var OldErrorMode: UINT;
    test1,test2,test3 : TLargeInteger;
begin
  OldErrorMode := SetErrorMode(SEM_FAILCRITICALERRORS);
  Result := GetDiskFreeSpaceEx(PChar(ExtractFileDrive(Path)),test1,test2,{$ifdef WIN32}@{$endif}test3);
  SetErrorMode(OldErrorMode);
end;//IsDriveReady

// Returns the file system path to the personal documents
function GetMyDocumentsPath: TFilename;
begin
  Result := GetPathFromSpecialFolder(SF_PERSONAL);
end;//GetMyDocumentsPAth

function GetPathFromPidl(Pidl: PItemIDList): TFilename; {$ifdef CLR}unsafe;{$endif}
var Tmp: Array [0..MAX_PATH] of Char;
    FindData: TWin32FindData;
begin
  Result := '';
  if not Assigned(Pidl) then exit;
  //Elements on the first or second level of the namespace (Desktop, Nethood, My Computer) do not have a file system name. We even found some shell extensions that didn't like the call of SHGetPathFromIdList()
  if (GetItemIdListDepth(PIDL)<2) and not
     ((TestForSpecialFolder(PIDL)=SF_PERSONAL) or (SHGetDataFromIdList(Desktop, Pidl, SHGDFIL_FINDDATA, IntPtr(@FindData), sizeof(FindData)) = NO_ERROR))
     then exit;
  // Now call SHGetPathFromIdList() to get the file system path of the given PIDL
  try
    if SHGetPathFromIdList(Pidl, IntPtr(@Tmp[0])) then Result := Tmp
  except
  end;
end;//GetPathFromPidl

function GetFriendlyName(fullpath: TFilename): TFilename;
var tmp1: WideString;
    IdList: PItemIdList;
    eaten: ULONG;
    Attributes: ULONG;
begin
  Result := fullpath;
  tmp1 := fullpath;
  if Desktop.ParseDisplayName(0, nil, PWideChar(tmp1), eaten, IdList, Attributes) <> S_OK then exit;
  Result := GetPathFromPidl(IdList);
  Allocator.Free(IdList);
end;

// Returns if the given ITemIdList is part of the network neighbourhood
function IsNetworkPidl(full_pidl: PItemIdList): Boolean;
var part_pidl : PItemIdList;
    nethood_pidl : PItemIdList;
begin
  Result := False;
  if SHGetSpecialFolderLocation(0, CSIDL_NETWORK, nethood_pidl) <> NOERROR then exit;
  part_pidl := GetItemIdListPart(full_pidl, 0); // Actually I thought I should have to use 1, but it works with 0 ....
  Result := Desktop.CompareIds(0, part_pidl, nethood_pidl) = 0;
  Allocator.Free(nethood_pidl);
  Allocator.Free(part_pidl);
End;//IsNetworkPidl


function GetRelativePath(const absolute_path: TFilename; const abs_to_relative: TFilename): TFilename;
var i: Integer;
begin
  Result := '';
  i:=1;
  while i<=Length(absolute_path) do begin
    if i>=Length(abs_to_relative) then begin
      //both path are identical
      Result := '.';
      exit;
    end;
    if UpCase(absolute_path[i])<>UpCase(abs_to_relative[i]) then break;
    Inc(i);
  end;
  if abs_to_relative[i]='\' then Inc(i);
  Result := Copy(abs_to_relative, i, MAX_PATH);
  if Length(Result)=0 then Result := '.';
end;//GetRelativePath

function GetFileSize(const FilePath: TFilename): Int64;
var h: Thandle;
    f: TWin32FindData;
begin
  Result := -1;
  h := FindFirstFile(PChar(FilePath), f);
  if h = INVALID_HANDLE_VALUE then exit;
  Result := Int64(f.nFileSizeLow) + f.nFileSizeHigh*High(f.nFileSizeLow);
  Windows.FindClose(h);
end;//GetFileSize

// This functions tries to return a window handle for API calls
function GetOwningWindowHandle: THandle;
begin
  Result := 0;
  if Assigned(Application) then begin
    if Assigned(Application.MainForm) then
      Result := Application.MainForm.Handle
    else
      Result := Application.Handle;
  end;//if
end;//GetOwningWindowHandle

function FileOrFolderExists(path: String): Boolean;
var h: THandle;
    f: TWin32FindData;
begin
  h := FindFirstFile(PChar(path), f);
  if (h = INVALID_HANDLE_VALUE) and not ISDrive(path) then
    Result := False
  else begin
    Result := True;
    Windows.FindClose(h);
  end;
end;//FileOrFolderExists

function EnableAutoComplete(Edit: TEdit; FileSystem: Boolean; URL: Boolean): Boolean;
const
  SHACF_DEFAULT = $0;
  SHACF_FILESYSTEM  = $1;
  SHACF_URLHISTORY  = $2;
  SHACF_URLMRU  = $4;
  SHACF_URLALL = (SHACF_URLHISTORY or SHACF_URLMRU);
  SHACF_USETAB = $8;
  SHACF_AUTOSUGGEST_FORCE_ON = $10000000;
  SHACF_AUTOSUGGEST_FORCE_OFF = $20000000;
  SHACF_AUTOAPPEND_FORCE_ON = $40000000;
  SHACF_AUTOAPPEND_FORCE_OFF = $80000000;
var flags: DWord;
begin
  flags := 0;
  if FileSystem then flags := flags or SHACF_FILESYSTEM;
  if URL then flags := flags or SHACF_URLALL;
  if flags=0 then flags := SHACF_AUTOSUGGEST_FORCE_OFF or SHACF_AUTOAPPEND_FORCE_OFF or SHACF_FILESYSTEM or SHACF_URLALL
  else flags := flags or SHACF_USETAB;
  {$ifdef WIN32}
  Result := False;
  if Assigned(JamShAutoComplete) then
  {$endif}
  Result := JamSHAutoComplete(Edit.Handle, flags) = 0;
end;//EnableAutoComplete


function GetLinkTarget(const filepath: TFilename): TFilename;
var F: TWin32FindData;
begin
  Result := _GetLinkTarget(filepath, F);// Use the platform specific version from the Shell_*.pas file
end;//GetLinkTarget

function GetFilenamesFromDataObject(lpdobj: IDataObject): TStrings;
var
  StgMedium: TStgMedium;
  FormatEtc: TFormatEtc;
  hr       : HResult;
begin
  Result := nil;
  // Fail the call if lpdobj is Nil.
  if not Assigned(lpdobj) then exit;

  with FormatEtc do begin
    cfFormat := CF_HDROP;
    ptd      := nil;
    dwAspect := DVASPECT_CONTENT;
    lindex   := -1;
    tymed    := TYMED_HGLOBAL;
  end;

  // Render the data referenced by the IDataObject pointer to an HGLOBAL
  // storage medium in CF_HDROP format.
  hr := lpdobj.GetData(FormatEtc, StgMedium);
  if Failed(hr) then begin
    Result := TStringList.Create; // Create dummy stringlist
    exit;
  end;//if
  Result := GetFilenamesFromHandle(StgMedium.hGlobal);
  ReleaseStgMedium(StgMedium);
end;//GetFilenamesFromDataObject


/////////////////////// TShellBrowser /////////////////////////////////////

// Constructor of TShellBrowser
constructor TShellBrowser.Create(AOwner: TComponent);
begin
  Inherited Create(AOwner);
  fInitialized    := False;
  fFileSystemOnly := False;
  Objects         := nil;
  FItemIdList     := nil;
  FFolderIdList   := nil;
  FShellFolder    := nil;
  FileSystemFolder:=False;
  FLastColSorted := -1;
  fSortDirection := 1;
  MultiObjects   := TStringList.Create;
  FFilter        := TStringList.Create;
  FFilter.Add('*');
  Folder := '';
  fReadOnly := False;
  fShowErrorMessages := True;
  fShowContextMenuOnTop := False;
end;


destructor TShellBrowser.Destroy;
begin
  if Assigned(FItemIdList) then Allocator.Free(FItemIdList);
  if Assigned(FFolderIdList) then Allocator.Free(FFolderIdList);
  if Assigned(FAbsoluteIdList) then Allocator.Free(FAbsoluteIdList);
  MultiObjects.Free;
  FFilter.Free;
  Inherited;
end;

procedure TShellBrowser.SaveThumbnailToJPEG(const SourceFilename, ThumbnailFilename: TFilename; Width: Longint = 100; height: LongInt = 100; Quality: LongInt = 80);
var jpegimage : TJpegImage;
    bitmap : TBitmap;
begin
  jpegimage := Tjpegimage.Create;
  bitmap := TBitmap.Create;
  Self.ObjectName := SourceFilename;
  bitmap.Handle := Self.GetThumbnailBitmap(Width, Height);
  jpegimage.Assign(bitmap);
  jpegimage.CompressionQuality := Quality;
  jpegimage.compress;
  jpegimage.savetofile(ThumbnailFilename);
end;

procedure TShellBrowser.Loaded;
begin
  Inherited;
  Initialize;
end;//Loaded

procedure TShellBrowser.Initialize;
begin
  fInitialized := True;
end;

// Get a valid window handle
function TShellBrowser.GetWinHandle: THandle;
begin
  if not ShowErrorMessages then begin
    Result := 0; // Dom't use a window handle, that should prevent most errors from being shown.
    exit;
  end;
  if (Owner is TWinControl) and fInitialized then
    Result := TWinControl(Owner).Handle
  else
    Result := Application.Handle;
end;//GetWinHandle

procedure TShellBrowser.Notification(AComponent: TComponent; Operation: TOperation);
begin
  inherited Notification(AComponent, Operation);
end;

// Retrieve the well formatted shell name for the current object
function TShellBrowser.GetShellObjectName: TFilename;
var str: TSTRRET;
begin
  if not Assigned(FItemIdList) then exit;
  if (NOERROR=FShellFolder.GetDisplayNameOf(FItemIdList, SHGDN_NORMAL, str)) then
  Result := GetStringFromStrRet(FItemIdList, str);
  if Result='' then Result := ObjectName;
  FreeStrRet(str);
end;

// Returns, if the current object is a folder or not
function TShellBrowser.IsFolder: Boolean;
var attr    : UINT;
begin
  if not Assigned(FItemIdList) then begin Result := False; exit end;
  if FileSystemOnly then begin
    attr := SFGAO_FOLDER or SFGAO_FILESYSANCESTOR;
    ShellFolder.GetAttributesOf(1, FItemIdList, attr);
    Result := ((attr and SFGAO_FOLDER)<> 0) and (IsOldWindows or ((attr and SFGAO_FILESYSANCESTOR)<>0));//SFGAO_FILESYSANCESTOR is not correctly returned on old Windows versions
  end//if FileSystemOnly
  else begin
    attr := SFGAO_FOLDER {or SFGAO_HASSUBFOLDER is slow for ZIP files!};
    ShellFolder.GetAttributesOf(1, FItemIdList, attr);
    Result := (attr and SFGAO_FOLDER)<> 0;
  end;//else
end;//IsFolder

// Returns, if the current object is a folder or not
function TShellBrowser.HasSubFolders: Boolean;
var attr    : UINT;
begin
  if not Assigned(FItemIdList) then begin Result := True; exit end;
  if fHasSubFolders<0 then begin
    // no cached value, get the value.
    // For the ZIP folders of XP it may take a very long time to get this
    // information, so we leave out ZIP "folders" here
    if (UpperCase(ExtractFileExt(ObjectName))='.ZIP') and not IsOldWindows then begin
      // special treatment for ZIP "folders"
      if FileSystemOnly then
        fHasSubFolders := 0
      else
        fHasSubFolders := 1;
    end//if
    else begin
      // the normal case
      if FileSystemOnly then begin
        attr := SFGAO_HASSUBFOLDER or SFGAO_FILESYSTEM OR SFGAO_FILESYSANCESTOR;
        ShellFolder.GetAttributesOf(1, FItemIdList, attr);
        if ((attr and SFGAO_HASSUBFOLDER) > 0) and (((attr and SFGAO_HASSUBFOLDER) > 0) or ((attr and SFGAO_HASSUBFOLDER)>0)) then
          fHasSubFolders := 1
        else
          fHasSubFolders := 0;
      end//if FileSystemOnly
      else begin
        attr := SFGAO_HASSUBFOLDER;
        ShellFolder.GetAttributesOf(1, FItemIdList, attr);
        if (attr and SFGAO_HASSUBFOLDER) <> 0 then
          fHasSubFolders := 1
        else
          fHasSubFolders := 0;
      end;//else
    end;//else
  end;//if
  Result := fHasSubFolders = 1;
end;//IsFolder

// Returns True, if the current object is a link to folder
function TShellBrowser.IsLinkToFolder: TFilename;
var F    : TWin32FindData;
begin
  Result := '';
  if not IsLink then exit;
  Result := _GetLinkTarget(Folder+ObjectName, F);
  if (F.dwFileAttributes AND FILE_ATTRIBUTE_DIRECTORY) = 0 then
    Result := '';
end;//IsLinkToFolder

// Returns, if the current object is a hidden object
function TShellBrowser.IsHidden: Boolean;
begin
  Result := GetAttributes(SFGAO_HIDDEN) AND SFGAO_HIDDEN <> 0;
end;//IsHidden

// Returns, if the current object is a hidden object
function TShellBrowser.IsLink: Boolean;
begin
  Result := GetAttributes(SFGAO_LINK) AND SFGAO_LINK <> 0;
end;//IsLink

// Returns domain name like '\\domain' if the current folder is a domain, empty string otherwise
function TShellBrowser.GetDomain: TFilename;
begin
  Result := GetDomainFromIdList(ShellFolder, fItemIdList);
end;//GetDomain

// Makes the parent folder the active folder and the current folder the current object
function TShellBrowser.SelectParent: Boolean;
begin
  AbsoluteItemIdList := fFolderIdList;
  Result := True;
end;//SelectParent

{function MenuCallbackProc(Wnd: HWND; Message: TMessage): LResult; stdcall; export;
var aShellBrowser: TShellBrowser;
begin
  if Message.Msg=WM_CREATE then begin
    SetWindowLong(Wnd, GWL_USERDATA, Longint(PCreateStruct(Message.lParam).lpCreateParams));
  end;//if WM_CREATE;
  aShellBrowser := TShellBrowser(GetWindowLong(Wnd, GWL_USERDATA));
  if Assigned(aShellBrowser) then
    aShellBrowser.HandlePopupMessages(Message);
  Result := DefWindowProc(Wnd, Message.Msg, Message.wParam, Message.lParam);
end;}

function TShellBrowser.GetInfoTip: String;{$ifdef CLR}unsafe;{$endif}
var pidls: Array [0..1] of PItemIdList;
    QueryInfo: IQueryInfo;
    hr: HRESULT;
    InfoTip: {$ifdef CLR}^WideChar{$else}PWideChar{$endif};
    OldErrorMode: UINT;
begin
  Result := '';
  InfoTip := nil;
  PrepareItemIdLists(pidls);
  try
    hr := ShellFolder.GetUIObjectOf(WinHandle, 1, pidls[0], IID_IQueryInfo, nil, {$ifdef WIN32}Pointer(QueryInfo){$endif}{$ifdef CLR}QueryInfo{$endif});
    if hr<>NO_ERROR then exit;
    OldErrorMode := SetErrorMode(SEM_FAILCRITICALERRORS); // This prevents ugly error messages for empty drives
    try
      if FAILED(QueryInfo.GetInfoTip(0, {$ifdef CLR}IntPtr(InfoTip){$else}InfoTip{$endif})) then
        Result := ''
      else begin
        try
          Result := WideCharToString(InfoTip);
        finally
          Allocator.Free(IntPtr(InfoTip));
        end;//try..finally
      end;//else
    finally
      SetErrorMode(OldErrorMode);
    end;
  finally
    QueryInfo := nil;
  end;//try..finally
end;

function TShellBrowser.PrepareItemIdLists(var pidls: Array of PItemIdList): Integer;
var TempIdList: PItemIdList;
    i         : Integer;
begin
  if MultiObjects.Count>0 then begin
    try // next line may fail
      TempIdList := ItemIdList;//Save for later restore
      for i:=0 to MultiObjects.Count-1 do begin
          pidls[i] := GetIdListFromPath(ShellFolder, MultiObjects.Strings[i]);
          if not Assigned(pidls[i]) then begin // Use more difficult method
            ObjectName := MultiObjects[i];
            pidls[i] := CopyItemIdList(FItemIdList);
          end;//if
      end;//for counter
      SetItemIdList(TempIdList);// restore previous ItemIdList
      Result := MultiObjects.Count;
    finally
      MultiObjects.Clear;
    end;//try
  end {if} else begin
    pidls[0] := CopyItemIdList(FItemIdList);
    Result   := 1;
  end;
end;//PrepareItemIdLists

// Shows the explorer context menu for the current object
function TShellBrowser.ShowContextMenu(lppt: TPoint; M: TPopUpMenu): String; {$ifdef CLR} unsafe; {$endif}

  // Returns a copy of the given Menu item
  function CopyMenuItem(M: TMenuItem): TMenuItem;
  begin
    Result := NewItem(M.Caption, M.ShortCut, False, True, M.OnClick, 0, M.Name+'2');
    Result.Break      := M.Break;
    Result.Checked    := M.Checked;
    Result.Default    := M.Default;
    Result.Enabled    := M.Enabled;
    Result.GroupIndex := M.GroupIndex;
    Result.HelpContext:= M.HelpContext;
    Result.RadioItem  := M.RadioItem;
    Result.Tag        := M.Tag;
    Result.Visible    := M.Visible;
    Result.Name       := M.Name;
    Result.ImageIndex := M.ImageIndex;
    Result.Hint       := M.Hint;
    Result.Action     := M.Action;
  end;//CopyMenuItem

  // Copies menu Source to Menu Destination, including the submenus
  procedure CopySubMenu(Source: TMenuItem; Destination: TMenuItem);
  var i: Integer;
  begin
    for i:=0 to Source.Count-1 do
    begin
      Destination.Add(CopyMenuItem(Source.Items[i])); // copy menu item
      if Source.Items[i].Count>0 then // submenu present?
        CopySubMenu(Source.Items[i], Destination.items[i]); // copy submenu
    end;//for i
  end;//CopySubMenu

  // Searches the passed Menu for the command id passed in idcmd and executes
  // the associated code. Returns 0 if the command id was found, and returns
  // idcmd otherwise
  function TriggerUserMenuItem(Menu: TMenuItem; const idcmd: Word): Word;
  var i: Integer;
  begin
    Result := idcmd;
    for i:=0 to Menu.Count-1 do begin
      if Menu.Items[i].Count>0 then  // Submenu present?
        Result := TriggerUserMenuItem(Menu.Items[i], idcmd); // test submenu items
      if (idcmd=Menu.Items[i].Command) then begin // is this the menu item we are loik
        Menu.Items[i].Click;
        Result := 0;
      end;//if
      if Result=0 then break;// leave for loop if the command id was found
    end;//for j
  end;//TriggerUserMenuItem

var hr      : HRESULT;
    lpcm    : IContextMenu;
    ContextMenuFlags: UINT;
    idcmd   : WORD;
    pidls   : Array [0..60000] of PItemIdList;
    counter : Integer; // counts the number of ItemIdList in pidls
    cmi     : TCMInvokeCommandInfo;
    cmd_verb: Array [0..MAX_PATH] of char;
    i     : Integer;
    Menu    : TPopUpMenu;
    ExecuteCommand: Boolean;
    insert_context_menu_position: Integer;
    CallbackWnd: HWnd; // callback window for handling menu messages
    filename  : String;
begin
  Result := '';
  ExecuteCommand := True;
  Menu := TPopUpMenu.Create(Self);
  if Assigned(M) then begin
    // Copy User Defined Popup Menu
    CopySubMenu(M.Items, Menu.Items);
    Menu.Images := M.Images;
  end;//if
  // Get ItemIdList(s)
  counter := PrepareItemIdLists(pidls);
  if MultiObjects.Count>0 then
    filename := Folder+MultiObjects.Strings[0]   // Store the file name and path
  else
    filename := Folder+ObjectName;   // Store the file name and path
  // Get Shell Context Menu
  try
    hr := ShellFolder.GetUIObjectOf(WinHandle, counter, pidls[0], IID_IContextMenu, nil, {$ifdef WIN32}Pointer(lpcm){$endif}{$ifdef CLR}lpcm{$endif});
    If SUCCEEDED(hr) then begin
      try
        ActiveIContextMenu := lpcm as IContextMenu2;
      except
        ActiveIContextMenu := nil;
      end;
      if Menu.Handle<>0 then begin
        ActiveDelphiContextMenu := Menu; // for handling the messages
        ContextMenuFlags := CMF_EXPLORE;
        if Assigned(OnRename) then ContextMenuFlags := ContextMenuFlags + CMF_CANRENAME;
        if Self.ShowContextMenuOnTop then
          insert_context_menu_position := 0
        else
          insert_context_menu_position := Menu.Items.Count;
        hr := lpcm.QueryContextMenu(Menu.Handle, insert_context_menu_position , 1, High(_dummy_menu_items), ContextMenuFlags);
        if Succeeded(hr) then begin
          //Create a new window class for the callbacks
          CallbackWnd := AllocateHwnd(HandlePopupMessages);
          try
            // Call OnPopup event handler
            if Assigned(M) and Assigned(M.OnPopup) then M.OnPopup(M);
            // Show context menu
            idCmd := WORD(TrackPopupMenu(Menu.Handle, TPM_LEFTALIGN or TPM_RETURNCMD or TPM_RIGHTBUTTON, lppt.x, lppt.y, 0, CallbackWnd, nil));
            idCmd := TriggerUserMenuItem(Menu.Items, idCmd);
            if idcmd>0 then with cmi do begin
              lpcm.GetCommandString(idcmd-1, GCS_VERB, nil, IntPtr(@cmd_verb[0]), MAX_PATH);
              // Get command string
              Result := {$ifdef CLR}Marshal.PtrToStringAnsi(IntPtr(@cmd_verb[0])) {$else} PChar(@cmd_verb[0]) {$endif};
              if Assigned(OnContextMenuSelect) then
                OnContextMenuSelect(Result, ExecuteCommand)
              else
                ExecuteCommand := not (ReadOnly and ((CompareText(Result, 'delete')=0) or (CompareText(Result, 'cut')=0) or (CompareText(Result, 'paste')=0)));
              if ExecuteCommand then begin
                if (CompareText(Result, 'rename')=0) and Assigned(OnRename) and ExecuteCommand then begin
                  if Assigned(OnRename) then OnRename(Self)
                end//if rename
                else begin
                  cbSize    := sizeof(cmi);
                  fMask     := 0;
                  hwnd      := WinHandle;
                  lpVerb    := IntPtr(idCmd -1);
                  dwHotkey  := 0;
                  hicon     := 0;
                  nShow     := SW_SHOWNORMAL;
                  lpParameters:=nil;
                  lpDirectory:=nil;
                  hr := lpcm.InvokeCommand(cmi);
                  if not SUCCEEDED(hr) then Result := '';//no command string on failure
                end//else
              end//if ExecuteCommand
              else Result := '';
            end;//if idcmd>0
          finally
            if CallbackWnd>0 then DeallocateHWND(CallbackWnd);
          end;//try..finally
        end;//if Succeeded(hr)
      end;//if Menu.Handle<>0
    end;//if Succeeded(hr)
  finally
    lpcm := nil;
    Menu.Free;
    ActiveIContextMenu := nil;
    ActiveDelphiContextMenu := nil;
    for i:=0 to counter-1 do
      Allocator.Free(pidls[i]);
  end;
  // Check if it is really deleted
  if (UpperCase(Result)='DELETE') and FileOrFolderExists(filename) then
    Result := '';
end;//ShowContextMenu

function TShellBrowser.GetAttributes(Attributes: UINT): UINT;
begin
  if Assigned(FItemIdList) and (ShellFolder.GetAttributesOf(1, FItemIdList, Attributes) = NO_ERROR) then
    result := Attributes
  else
    result := 0;
end;//GetAttributes

{$ifdef WIN32}
// Shows the Windows standard dialog to choose a folder
function  TShellBrowser.BrowseForFolder(Msg: String): Boolean; {$ifdef _VCL_6_UP}deprecated;{$endif}
var IdList: PItemIdList;
    BrowseInfo: TBrowseInfo;
    DisplayName: Array [0..MAX_PATH] of Char;
begin
  IdList := nil;
  SHGetSpecialFolderLocation(WinHandle, $FEFE{CSIDL_DESKTOPEXPANDED, undocumented by MS}, IdList);// <> NOERROR) then begin Result:=False; exit end;
  With BrowseInfo Do Begin
    hWndOwner := WinHandle;
    pidlRoot  := IdList;
    pszDisplayName := DisplayName;
    lpszTitle := PChar(Msg);
    ulFlags   := 0; if FileSystemOnly then ulFlags := ulFlags + BIF_RETURNONLYFSDIRS;
    lpfn      := Nil;
    lparam    := 0;
  End;
  IDList := SHBrowseForFolder(BrowseInfo);
  Result := True;
  If Assigned(IdList) then SetFolderIdList(IdList)
  else Result := False;
end;
{$endif}

function TShellBrowser.InvokeContextMenuCommand(verb: String): Boolean; {$ifdef CLR} unsafe; {$endif}
var hr       : HRESULT;
    lpcm     : IContextMenu;
    cmi      : TCMInvokeCommandInfo;
    Popup    : HMENU;
    MenuCmd  : Integer;
    pidls    : Array [0..60000] of PItemIdList; // Space for the PItemIdLists
    counter  : Integer; // counts the number of ItemIdList in pidls
    filename : String;  // space for name and full path of the object
    oldcursor: Integer;
    ExecuteCommand: Boolean;
begin
  // Get Shell Context Menu
  Result:=False;
  ExecuteCommand := True;
  if Assigned(OnContextMenuSelect) then OnContextMenuSelect(verb, ExecuteCommand);
  if not ExecuteCommand then exit;

  if not (Assigned(FItemIdList) or (MultiObjects.Count>0)) or not Assigned(ShellFolder) then exit;
  if verb='' then verb:='default';
  if (UpperCase(verb)='DELETE') and (MultiObjects.Count<=0) and (GetAttributes(SFGAO_CANDELETE) and SFGAO_CANDELETE = 0) then //this object cannot be deleted
      exit;
  oldcursor := Screen.Cursor;
  Screen.Cursor := crHourGlass;

  // Get ItemIdList(s)
  try
    counter := PrepareItemIdLists(pidls);
    if MultiObjects.Count>0 then
      filename := Folder+MultiObjects.Strings[0]   // Store the file name and path
    else
      filename := Folder+ObjectName;
    // Get Context Menu
    hr := FShellfolder.GetUIObjectOf(WinHandle, counter, pidls[0], IID_IContextMenu, nil, {$ifdef WIN32}Pointer(lpcm){$endif}{$ifdef CLR}lpcm{$endif});
    If SUCCEEDED(hr) then begin
      if UpperCase(verb)='DEFAULT' then begin  // Perform Default Action
        Popup := CreatePopupMenu;
        try
          if Succeeded(lpcm.QueryContextMenu(Popup, 0, 1, $7FFF, CMF_DEFAULTONLY)) then begin
            MenuCmd := GetMenuDefaultItem(Popup, 0, 0);
            if (MenuCmd <> 0) then with cmi do begin
               cbSize    := sizeof(cmi);
               fMask     := 0;
               hwnd      := WinHandle;
               lpVerb    := IntPtr(MenuCmd-1);
               dwHotkey  := 0;
               hicon     := 0;
               nShow     := SW_SHOWNORMAL;
               lpParameters:=nil;
               lpDirectory:=nil;
               hr := lpcm.InvokeCommand(cmi);
            end;//if
          end;//if
        finally
          DestroyMenu(Popup);
        end;//try..finally
      end//
      else if CompareText(verb, 'rename')=0 then begin
        if Assigned(OnRename) then OnRename(Self)
      end//else if
      else
      with cmi do
      begin // perform specified action via verb
        cbSize     := sizeof(cmi);
        fMask      := 0;
        hwnd       := WinHandle;
        lpVerb     := {$ifdef CLR} Marshal.StringToHGlobalAnsi(verb) {$else} LPCSTR(verb) {$endif};
        dwHotkey   := 0;
        hicon      := 0;
        nShow      := SW_SHOWNORMAL;
        lpParameters:=nil;
        lpDirectory:=nil;
        hr := lpcm.InvokeCommand(cmi);
        {$ifdef CLR}Marshal.FreeHGlobal(lpVerb){$endif}
      end;
      Result := SUCCEEDED(hr);
    end;
    if (UpperCase(verb)='DELETE') and FileOrFolderExists(filename) then
      Result := False;
  finally
    MultiObjects.Clear;//Multiobjects should be emptied after each use to avoid errors
    Screen.Cursor := oldcursor;
  end;//try..finally
end;//InvokeContextMenuCommand

function TShellBrowser.Next: Boolean;
var n     : ULONG;
    IdList: PItemIdList;
    OldErrorMode: UINT;
begin
  Result := False;
  // Set error mode for this thread according to ShowErrorMessages prooerty
  if Self.ShowErrorMessages then
    OldErrorMode := SetErrorMode(0)
  else
    OldErrorMode := SetErrorMode(SEM_FAILCRITICALERRORS);
  try
    if not Assigned(Objects) then begin
      if not Succeeded(FShellFolder.EnumObjects(WinHandle, SHCONTF_FOLDERS+SHCONTF_NONFOLDERS+SHCONTF_INCLUDEHIDDEN , Objects)) then exit;
      if not Assigned(Objects) then exit;// there sometimes occurs an access violation in wiashrxt.dll in the "while" line below. Maybe the reason is, that the EnumObjects call returns success but an invalid IEnumObjects interface
    end;//if not Assigned(Objects)
  finally
    // revert possible change of the ErrorMode
    SetErrorMode(OldErrorMode);
  end;//try..finally

  try // This try .. except block is necessary because of rare Access Violations in the shell extension wiashext.dll
    while (Objects.Next(1, IdList, n)=NOERROR) do begin
      ItemIdList := IdList;
      Allocator.Free(IdList); // free this as have have copied the ItemIdList
        if FileSystemOnly  and (GetAttributes(SFGAO_FILESYSTEM or SFGAO_FILESYSANCESTOR) = 0) and (UpperCase(Copy(ObjectName,1,7))<>'RECYCLE') then
          if not (IsSpecialObject in [SF_DRIVES,SF_NETWORK]) and not (IsSpecialFolder=SF_NETWORK) then
            continue; //Next item if no file system item
        if not FilterMatch then
          continue; // Next item if filter doesn't match
      Result := True;
      exit;
    end;//while
  except
    try // make another try
      if (Objects.Next(1, IdList, n)=NOERROR) then begin
        ItemIdList := IdList;
        Allocator.Free(IdList); // free this as have have copied the ItemIdList
        Result := True;
        exit;
      end;
    except end;
  end;
  Objects := nil;
end;//Next

{$ifndef CLR}

// Fills a given ListView with data of the current folder
function  TShellBrowser.FillListView(ListView: TListView; Details: Boolean): Boolean; {$ifdef _VCL_6_UP} deprecated; {$endif}

  procedure StoreColumnWidths;
  var i: Integer;
  begin
    for i:=0 to ListView.Columns.Count-1 do ColumnWidth[i]:=ListView.Columns[i].Width;
  end;//StoreColumnsWidthS

  procedure InitShellColumns;
  var i,w : Integer;
      col : TListColumn;
      txt : String;
  begin
    ListView.Columns.BeginUpdate;
    if FileSystemFolder then StoreColumnWidths;
    FileSystemFolder := Length(Folder)>0;
    ListView.Columns.Clear;
    i := 0;
    txt := GetColumnText(i,True);
    while Length(txt)>0 do begin
      col := ListView.Columns.Add;
      col.Caption := txt;
      col.Alignment := GetColumnInfo(i, w);
      if FileSystemFolder and (ColumnWidth[col.Index]>0) then
        col.Width := ColumnWidth[col.Index]
      else
        col.Width := w;
      Inc(i);
      if not Details then break;//while
      txt := GetColumnText(i, True);
    end;
    ListView.Columns.EndUpdate;
  end;

var Item : TListItem;
    i    : Integer;
begin
  Screen.Cursor := crHourGlass;
  ListView.Items.BeginUpdate;
  ListView.Items.Clear; // Clear list
  if ListView.AllocBy<32 then ListView.AllocBy := 32;
//  if (ListView.SmallImages <> SmallImages) and Assigned(SmallImages) then    ListView.SmallImages := SmallImages;
  InitShellColumns;

  While Next do begin // Enumerate Files
    Item := ListView.Items.Add;
    Item.Caption    := GetShellObjectName;
    Item.ImageIndex := IconNumber;
    Item.OverlayIndex := GetOverlayIndex;

    if not Details then continue;
    for i:=1 to ListView.Columns.Count-1 do
      Item.SubItems.Add(GetColumnText(i,False));
  end;//while

  if FileSystemFolder then HandleColumnClick(ListView, ListView.Columns[0]);
  ListView.Items.EndUpdate;
  Screen.Cursor := crDefault;
  Result := True;
end;

var _FolderIcon: Integer=-1;

function GetFolderIcon: integer; {$ifdef _VCL_6_UP} deprecated; {$endif}
var SHFileInfo: TSHFileInfo;
    path: TFilenameBuffer;
begin
  if _FolderIcon=-1 then begin
    GetTempPath(MAX_PATH, @path);// GetWindowsDirectory(@path[0], MAX_PATH);
    SHGetFileInfo(@path[0], 0, SHFileInfo, sizeof(SHFileInfo), SHGFI_SMALLICON+SHGFI_SYSICONINDEX);
    _FolderIcon := SHFileInfo.iIcon;
  end;
  Result := _FolderIcon;
end;//GetFolderIcon

var _SortDirection: Integer;
function _SortProc(Item1, Item2: TListItem; ColIndex: integer): integer; stdcall;{$ifdef _VCL_6_UP} deprecated; {$endif}

  function IsValidNumber(const S: string; var V: extended): boolean;
  var
    NumCode: integer;
    firstspace: integer;
  begin
    firstspace := pos(' ', S);
    if firstspace>0 then
      Val(Copy(S,1,firstspace-1), V, NumCode)
    else
      Val(S, V, NumCode);
    if Pos(FormatSettings.ThousandSeparator,S)>0 then V := V * 1000;
    Result := (NumCode = 0);
  end;//IsValidNumber

  function IsValidDateTime(const S: string; var D: TDateTime): boolean;
  var
    HasDate: boolean;
    HasTime: boolean;
  begin
    HasDate := (Pos(FormatSettings.DateSeparator, S) > 0) and (ColIndex>0);
    HasTime := Pos(FormatSettings.TimeSeparator, S) > 0;
    Result := HasDate or HasTime;
    if Result then
    begin
      try
        if HasDate and HasTime then
          D := StrToDateTime(S)
        else if HasDate then
          D := StrToDate(S)
        else if HasTime then
          D := StrToTime(S);
      except
        // Something failed to convert...
        D := 0;
        Result := FALSE;
      end;
    end;
  end; //IsValidDateTime

var
  Str1, Str2: string;
  Val1, Val2: extended;
  Date1, Date2: TDateTime;
  Diff: TDateTime;
begin
  if (Item1 = NIL) or (Item2 = NIL) then
  begin
    Result := 0;
    exit;
  end;

  try
    if ColIndex = -1 then begin
      if Item1.ImageIndex=Item2.ImageIndex then
        Result := AnsiCompareStr(Item1.Caption, Item2.Caption)
      else begin
        if Item1.ImageIndex=GetFolderIcon then
          Result := -1
        else if Item2.ImageIndex=GetFolderIcon then
          Result := 1
        else
          Result := AnsiCompareStr(Item1.Caption, Item2.Caption);
      end;
    end else begin
      if ColIndex < Item1.SubItems.Count then
        Str1 := Item1.SubItems[ColIndex]
      else
        Str1 := '';
      if ColIndex < Item2.SubItems.Count then
        Str2 := Item2.SubItems[ColIndex]
      else
        Str2 := '';

      if IsValidDateTime(Str1, Date1) and IsValidDateTime(Str2, Date2) then
      begin
        Diff := Date1 - Date2;
        if Diff < 0.0 then Result := -1
        else if Diff > 0.0 then Result := 1
        else Result := 0
      end else if IsValidNumber(Str1, Val1) and IsValidNumber(Str2, Val2) then
      begin
        if Val1 < Val2 then Result := -1
        else if Val1 > Val2 then Result := 1
        else Result := 0
      end else
      Result := AnsiCompareStr(Str1, Str2);
   end;
   Result := _SortDirection * Result; // Set direction flag.
  except
    Result := 0;  // Something went bad in the comparison.  Say they are equal.
  end;
end;// _SortProc

procedure TShellBrowser.HandleColumnClick(Sender: TObject; Column: TListColumn);{$ifdef _VCL_6_UP} deprecated; {$endif}
begin
  If Sender is TListView then begin
    if FLastColSorted = Column.Index then
      FSortDirection := -FSortDirection
    else begin
      FLastColSorted := Column.Index;
      FSortDirection := 1;
    end;
    _SortDirection := FSortDirection;
    (Sender as TListView).CustomSort(@_SortProc, Column.Index-1);
  end;
end;
{$endif}

// Set ItemIdList of object
procedure TShellBrowser.SetItemIdList(IdList: PItemIdList);
begin
  if Assigned(FItemIdList) and (FItemIdList<>IdList) then Allocator.Free(FItemIdList);
  if Assigned(FAbsoluteIdList) then begin
    Allocator.Free(FAbsoluteIdList);//AbsoluteIDList is not up to date any more
    FAbsoluteIdList := nil;
  end;
  FItemIdList := CopyItemIdList(IdList); // Copy ItemIdList
  FindData.cFileName := #0;// FindData record is not up to date
  fHasSubFolders := -1; // initilize cache value to indicate that it is not up to date
end;

// Get a copy of the ItemIdList of the current object
function TShellBrowser.GetItemIdList: PItemIdList;
begin
  Result := CopyItemIdList(FItemIdList);
end;

function TShellBrowser.GetAbsoluteItemIdList: PItemIdList;
begin
  if not Assigned(FAbsoluteIdList) then begin
    if Assigned(FItemIdList) then
      FAbsoluteIdList := ConcatItemIdLists(FFolderIdList, FItemIdList)
    else
      FAbsoluteIdList := CopyItemIdList(FFolderIdList);// We have no Obejct selected, so we supply the ItemIDList of the current folder
  end;//if
  Result := FAbsoluteIdList;
end;//GetAbsoluteIdList

procedure TShellBrowser.SetAbsoluteItemIdList(IdList: PItemIdList); {$ifdef CLR} unsafe {$endif}
var pidl1, pidl2: PItemIdList;
    Len: Integer;
begin
  if not Assigned(IdList) then exit;
  Len := GetItemIdListDepth(IdList);
  if Len=0 then begin//Desktop?
    BrowseSpecialFolder(SF_DESKTOP);
    exit;
  end;
  pidl1 := GetItemIdListStart(IdList, Len-1);
  pidl2 := GetItemIdListPart(IdList, Len-1);
  SetFolderIdList(pidl1);
  SetItemIdList(pidl2);
  Allocator.Free(pidl1);
  Allocator.Free(pidl2);
end;//SetAbsoluteItemIdList

// Set a new folder
procedure TShellBrowser.SetDirectory(const Path: TFilename);
var IdList: PItemIdList;
    oldPath: String;
begin
  // Same Folder?
  if (CompareText(Path, Folder)=0) and (Length(Path)>0) then exit;
  oldPath := FDirectory;
  FDirectory := Path;
  if Length(FDirectory)=0 then
    SHGetSpecialFolderLocation(WinHandle, CSIDL_DRIVES, IdList)
  else
    IdList := GetIdListFromPath(nil, FDirectory);
  if not Assigned(IdList) then begin
    FDirectory := oldPath;
    raise EShellBrowserError.Create('Cannot Find Folder: ' + Path);
  end;//if
  if (Length(FDirectory)>0) and (FDirectory[Length(FDirectory)]<>'\') then FDirectory := FDirectory + '\';
  SetFolderIdList(IdList);
  Allocator.Free(IdList);
end;

// Sets the IdList of the folders and retrieves the correct IShellFolder interface
procedure TShellBrowser.SetFolderIdList(IdList: PItemIdList);{$ifdef CLR}unsafe;{$endif}
var l  : Integer;
    hr : HRESULT;
    NewFolder: IShellFolder;
begin
  {$ifndef CLR}
  // The following two lines raise an "invalid calling convention" exception in .NET
  ishd := nil; // now invalid
  ishf2:= nil;
  {$endif}
  if Assigned(FFolderIdList) and (FFolderIdList<>IdList) then Allocator.Free(FFolderIdList);
  FFolderIdList := nil;
  TriedIshd := False;
  if not Assigned(IdList) then exit;
  hr := Desktop.CompareIDs(0,IdList,DesktopIdList);
  if hr=0 then begin
    IdList    := DesktopIdList;
    NewFolder := Desktop;
  end else
    if Desktop.BindToObject(IdList, Nil, IID_IShellFolder, {$ifdef WIN32}Pointer(NewFolder){$endif}{$ifdef CLR}NewFolder{$endif})<>NOERROR then
      raise EShellBrowserError.Create('ShellBrowser.SetFolderIDList: Desktop.BindToObject: Could not get Folder');
  SetShellFolder(NewFolder);
  FFolderIdList := CopyItemIdList(IdList);
  SetItemIdList(nil); //now invalid. IMPORTANT: Don't place this line above FFolderIdList := ...
  fDirectory := GetPathFromPidl(FFolderIdList);
  {if SHGetPathFromIdList(, @Tmp)=True then FDirectory := PChar(@Tmp)
  else fDirectory := ''; // Disabled, because if a path like \\server was set through the Folder property, it will still work. SHGetPAthFromIdList fails for paths like \\server}
  l := Length(FDirectory);
  if (l>0) and (FDirectory[l]<>'\') then FDirectory := FDirectory + '\';
end;//SetDirectory

// Get a copy of the ItemIdList of the current object
function TShellBrowser.GetFolderIdList: PItemIdList;
begin
  Result := CopyItemIdList(FFolderIdList);
end;

// Sets the ShellFolder property
procedure TShellBrowser.SetShellFolder(Folder: IShellfolder);
begin
  FShellFolder := Folder;
  Objects := nil;
  // To do here: Put correct path in FDirectory, but how to get a path from a IShellfolder interface?
end;//SetShellFolder


// Make given object active and get ItemIdList
procedure TShellBrowser.SetObjectName(ObjName: TFilename);
begin
  if Length(ObjName)=0 then begin SetItemIdList(nil); exit end;
  // Eliminate backslash at the end, if it is not a drive
  if (ObjName[Length(ObjName)]='\') and (Length(ObjName)>3) then ObjName:=Copy(ObjName,1,Length(ObjName)-1);
  if (Pos('\', ObjName)>0) then  // Contains Path?
    if (Length(ObjName)>3) then begin  // then Divide path and name
      Folder     := ExtractFilePath(ObjName);
      ObjectName := ExtractFileName(ObjName);
    end else begin
      Folder := ObjName;
      SelectParent;
    end
  else begin
    SetItemIdList(GetIdListFromPath(ShellFolder, ObjName));
    if not Assigned(FItemIDList) then begin // Maybe a shell name, so search for it
      while Next do
        if (CompareText(GetShellObjectName,ObjName)=0) or (CompareText(ObjectName,ObjName)=0) then begin
          Objects := nil;
          exit;
        end;//if
      raise EShellBrowserError.Create('Error! Cannot find Object "'+ObjName+'" in Folder "'+Folder+'"');
    end
  end;
end;//SetFileName


function TShellBrowser.GetObjectName: TFilename; {$ifdef CLR}unsafe;{$endif}
var FindData: TWin32FindData;
    hr: HResult;
    size: Integer;
begin
  Result := '';
  if not Assigned(FFolderIdList) or not Assigned(FItemIdList) then exit;
  size := 320;//sizeof(FindData) returns a wrong value under Delphi 8 for .NET
  hr := SHGetDataFromIdList(ShellFolder, fItemIdList, SHGDFIL_FINDDATA, IntPtr(@FindData), size);
  if hr = NO_ERROR then
    Result := FindData.cFileName;
  if Length(Result)>0 then exit; // We already have what we were looking for -> exit
  // Try another way
  if GetItemIdListDepth(AbsoluteItemIdList)<2 then exit;//Elements on the first or second level of the namespace (Desktop, Nethood, My Computer) do not have a file system name. We even found some shell extensions that didn't like the call of SHGetPathFromIdList()
  Result := GetPathFromPidl(AbsoluteItemIdList);
  if (Length(Result)>0) and (ExtractFileDrive(Result) = Copy(Result, 1, Length(Result)-1)) then exit
  else Result := ExtractFileName(Result);
  if Result='' then Result:=GetDomain; // See if it is a domain
end;//GetObjectName


function TShellBrowser.GetIconNumber: Integer;
var FileInfo: TSHFileInfo;
begin
  SHGetFileInfo(IntPtr(GetAbsoluteItemIdList), 0, FileInfo, sizeof(FileInfo),
                SHGFI_PIDL+SHGFI_SMALLICON+SHGFI_SYSICONINDEX);
  Result := FileInfo.iIcon;
end;//GetIconNumber

// Gets the number of the selected-icon of the current object
function TShellBrowser.GetSelectedIconNumber: Integer;
var FileInfo: TSHFileInfo;
begin
  SHGetFileInfo(IntPtr(GetAbsoluteItemIdList), 0, FileInfo, sizeof(FileInfo),
                SHGFI_PIDL+SHGFI_SMALLICON+SHGFI_SYSICONINDEX+SHGFI_OPENICON);
  Result := FileInfo.iIcon;
end;//GetIconNumber

//Browses into the current object
function TShellBrowser.BrowseObject: Boolean;
begin
  Result := False;
  if not IsFolder then exit;
  SetFolderIdList(GetAbsoluteItemIdList);
  Result := Assigned(ShellFolder);
end;//BrowseObject

// Gives the current object a new name
procedure TShellBrowser.RenameObject(var NewName: TFilename);
var OleStr   : WideString;
    newIdList: PItemIdList;
    hr       : HResult;
    OldCursor: Integer;
begin
  OldCursor     := Screen.Cursor;
  Screen.Cursor := crHourGlass;
  //OleStr := StringToOleStr(NewName);
  OleStr := NewName;
  hr := ShellFolder.SetNameOf(WinHandle, FItemIdList, {$ifdef Win32}PWideChar{$endif}(OleStr), SHCONTF_FOLDERS, newidlist);
  if (hr=NOERROR) and Assigned(newIdList) then
    SetItemIdList(NewIdList);
  //SysFreeString(OleStr);
  NewName := GetShellObjectName;
  Screen.Cursor := OldCursor;
end;

function TShellBrowser.ShowNetConnectionDialog: Boolean;
var hr: HResult;
begin
  hr := WNetConnectionDialog(WinHandle, RESOURCETYPE_DISK);
  Result := hr = NOERROR;
end;

function TShellBrowser.BrowseSpecialFolder(folder: TJamShellFolder): Boolean;
var pidl: PItemIdList;
begin
  if SHGetSpecialFolderLocation(WinHandle, SpecialFolders[folder], pidl)=NOERROR then begin
    try
      SetFolderIdList(pidl);
      Allocator.Free(pidl);
      Result := True;
    except
      Result := False;
    end;//try..except
  end else
    Result:=False;
end;//BrowseSpecialFolder

procedure TShellBrowser.HandlePopupMessages(var Message: TMessage); {$ifdef CLR} unsafe {$endif}
var n: Integer;
    uItem: UInt;
    szBuf: Array [0..MAX_PATH] of Widechar;
    FindKind: TFindItemKind;
    Item: Integer;
    MenuItem: TMenuItem;
begin
  // Is a shell context menu affected?
  if not Assigned(ActiveIContextMenu) or Application.Terminated then exit;// nothing to do
  if (Message.Msg=WM_INITMENUPOPUP) or (Message.Msg=WM_MEASUREITEM) or (Message.Msg=WM_DRAWITEM) then begin
    // Check if it is a delphi menu
    n := GetMenuItemCount(ActiveDelphiContextMenu.Handle);
    n := n - ActiveDelphiContextMenu.Items.Count;
    if (Message.Msg=WM_INITMENUPOPUP) and (Message.LParamLo>=n) then exit;
    // forward handling of these messages to the IContextMenu
    ActiveIContextMenu.HandleMenuMsg(Message.Msg, Message.wparam, Message.lparam);
    // and forward handling of these messages to Delphi's handler
    {$ifndef _VCL_5_UP}
    ActiveDelphiContextMenu.Dispatch(Message.wParam);
    {$else}
    SendMessage(PopupList.Window, Message.Msg, Message.wparam, Message.lparam);
    {$endif}
    Message.Msg := 0;  // This message is already handled
  end;
  if (Message.Msg=WM_MENUSELECT) then begin
    uItem := LOWORD(Message.WParam);
    // if this is a shell item, get it's descriptive text and assign it to the application's hint property
    if ((MF_POPUP and HI(Message.WParam)) = 0) and (uItem >= 1) and (uItem <= High(_dummy_menu_items)) then begin
      ActiveIContextMenu.GetCommandString(uItem-1, GCS_HELPTEXTW, nil, IntPtr(@szBuf[0]), sizeof(szBuf) div sizeof(szBuf[0]));
      Application.Hint := szBuf;
    end//if
    else begin
      // get the hint of a delphi TMEnuItem
      with TWMMenuSelect{$ifdef CLR}.Create{$endif}(Message) do begin
        FindKind := fkCommand;
        if MenuFlag and MF_POPUP <> 0 then FindKind := fkHandle;
        if Assigned(ActiveDelphiContextMenu) then begin
          if FindKind = fkHandle then
          begin
            if Menu <> 0 then
              Item := GetSubMenu(Menu, IDItem) else
              Item := -1;
          end
          else
            Item := IDItem;
          MenuItem := ActiveDelphiContextMenu.FindItem(Item, FindKind);
          if MenuItem <> nil then
          begin
            Application.Hint := GetLongHint(MenuItem.Hint);
            Exit;
          end;
        end;//if Assigned(FMenu)
        Application.Hint := '';
      end;//with
    end;//else
  end//if WM_MENUSLECT
end;

// Returns the icon index of the Desktop itself
function TShellBrowser.GetDesktopIconIndex: Integer;{$ifdef CLR} unsafe; {$endif}
var root: Word;
    SHF: TSHFileInfo;
begin
  root := 0;
  SHGetFileInfo(IntPtr(@root), 0, SHF, sizeof(SHF), SHGFI_PIDL+SHGFI_SYSICONINDEX+SHGFI_SMALLICON);
  Result := SHF.iIcon;
end;//GetDesktopIconIndex;

// Returns the index of the overlay image for the current object
function TShellBrowser.GetOverlayIndex: Integer;
var Attributes : Cardinal;
    psio       : IShellIconOverlay;
    OldErrorMode: UINT;
begin
  Result := -1;
  if not Assigned(fItemIdList) then exit;
  if IsNT {$ifdef WIN32}and SUCCEEDED(ShellFolder.QueryInterface(IID_IShellIconOverlay, psio)){$endif} then begin // This code will prevent a rather frequent handled exception, that confused many customers since handled exceptions show up by default in the IDE
    try
      psio := (ShellFolder as IShellIconOverlay);// This works on .NET as well as WIN32
      OldErrorMode := SetErrorMode(SEM_FAILCRITICALERRORS);// This prevents ugly error messages for empty drives
      try
        if FAILED(psio.GetOverlayIndex(fItemIdList, Result)) then
          Result := -1
        else
          Dec(Result);
      finally
        SetErrorMode(OldErrorMode);
      end;//try..finally
      psio := nil;
      exit;
    except
      // simply continue if this failed
    end;//try..except
  end;//if IsNT
  // Fallback mechanism
  Attributes := GetAttributes(SFGAO_LINK or SFGAO_SHARE);
  if (Attributes and SFGAO_LINK) <> 0 then Result := LinkOverlay
  else if (Attributes and SFGAO_SHARE) <> 0 then Result := ShareOverlay
  else Result := -1;
end;//GetOverlayIndex

// Returns the language dependant name of the Desktop
function  TShellBrowser.GetDesktopName: TFilename;{$ifdef CLR}unsafe;{$endif}
var root: Word;
    SHF: TSHFileInfo;
begin
  root := 0;
  SHGetFileInfo(IntPtr(@root), 0, SHF, sizeof(SHF), SHGFI_PIDL+SHGFI_DISPLAYNAME);
  Result := SHF.szDisplayName;
end;//GetDesktopIconIndex;

function TShellBrowser.GetThumbnailImage(Image: TImage): Boolean;
var BitmapHandle: THandle;
begin
  Result := False;
  BitmapHandle := GetThumbnailBitmap(Image.Width, Image.Height);
  if BitmapHandle>0 then begin
    Result := True;
    Image.Picture.Bitmap.Handle := BitmapHandle;
  end;
end;//GetThumbNailImage

function TShellBrowser.GetThumbnailBitmap(width, height: Integer): THandle;{$ifdef CLR}unsafe;{$endif}
var hr: HRESULT;
    pIExtract: IExtractImage;
    wszPathBuffer: TFilenameBufferW;
    dwPriority: DWord;
    dwFlags: Dword;
    prgSize: TSize;
    Handle: HBITMAP;
begin
   Result := 0;
   try
     if IsOldWindows then exit;
     hr := ShellFolder.GetUIObjectOf(WinHandle, 1, fItemIdList, IID_IExtractImage,
                                     nil, {$ifdef WIN32}Pointer(pIExtract){$endif}{$ifdef CLR}pIExtract{$endif});
     if not Succeeded(hr) or not Assigned(pIExtract) then // early shell version, thumbs not supported
       exit;
     dwPriority := IEI_PRIORITY_MAX;// or: IEI_PRIORITY_NORMAL;
     dwFlags := IEIFLAG_ASPECT or IEIFLAG_QUALITY;//IEIFLAG_SCREEN;
     if (Width>0) and (Height>0) then begin
       prgSize.cx := Width; // use Bitmap size as thumbnail size
       prgSize.cy := Height;
     end else begin
       prgSize.cx := 64; // use 64x64 pixel thumbnail if no valid size was provided
       prgSize.cy := 64;
     end;//if/else

     {$ifdef WIN32}
     hr := pIExtract.GetLocation(PWideChar(@wszPathBuffer[0]), MAX_PATH, dwPriority, prgSize, 16, dwFlags);
     {$else}
     hr := pIExtract.GetLocation(wszPathBuffer, MAX_PATH, dwPriority, prgSize, 16, dwFlags);
     {$endif}
     // even if we've got shell v4.70+, not all files support thumbnails
     if Succeeded(hr) then begin
       hr := pIExtract.Extract(Handle);
       if Succeeded(hr) then begin
         Result := Handle;
       end;//if
     end;//if
{     else begin
        // try to get the icon instead, not yet complete
        if not Assigned(fLargeImages) the begin
          fLargeImages := TJamSystemImageList.Create(self);
          fLargeImages. Size := si_large;
        end;//if
        thumbnail := TBitmap.Create;
        thumbnail.Width  := Width;
        thumbnail.Height := Height;
        ImageList_Draw(fLargeImages.Handle, IconNumber,
              thumbnail.Canvas.Handle, (thumbnail.Width-fLargeImages.Width) div 2,
              (thumbnail.Height-fLargeImages.Height) div 2, ILD_NORMAL);
     end;//else}
   finally
     pIExtract := nil;
   end;//try
end;//GetThumbnailBitmap

function TShellBrowser.CanRename: Boolean;
var attr    : UINT;
    h       : HResult;
begin
  Result := False;
  if not Assigned(FItemIdList) then exit;
  attr := SFGAO_CANRENAME;
  h := ShellFolder.GetAttributesOf(1, FItemIdList, attr);
  Result := Succeeded(h) and ((attr AND SFGAO_CANRENAME) <> 0);
end;//CanRename

procedure TShellBrowser.SetFilter(aFilter: TFilename);
var p: Integer;
begin
  FFilter.Clear;
  if aFilter='' then aFilter:='*;';
  if aFilter[length(aFilter)] <> ';' then aFilter := aFilter + ';';

  p := Pos(';', aFilter);
  repeat
    FFilter.Add(Copy(aFilter, 1, p-1));
    Delete(aFilter, 1, p);
    p := Pos(';', aFilter);
  until p=0;
end;//SetFilter;

function TShellBrowser.GetFilter: TFilename;
var i: Integer;
begin
  for i:=0 to FFilter.Count-1 do
    Result := Result + FFilter[i] + ';';
  Delete(Result, Length(Result), 1);
end;//GetFilter

function TShellBrowser.FilterMatch: Boolean;
var i: Integer;
begin
  Result := False;
  if IsFolder then
    Result := True
  else
   for i:=0 to FFilter.Count-1 do
     {$ifndef _VCL_6_UP}
     if MatchPattern(PChar(ObjectName), PChar(fFilter[i])) then
     {$else}    // Use Delphi's MatchesMask() function if present
     if MatchesMask(ObjectName, fFilter[i]) then
     {$endif}
     begin
       Result := True;
       exit;
     end;//if
end;//FilterMatch

function TShellBrowser.IsSpecialFolder: TJamShellFolder;
begin
  Result := TestForSpecialFolder(fFolderIdList);
end;//IsSpecialfolder

function TShellBrowser.IsSpecialObject: TJamShellFolder;
begin
  Result := TestForSpecialFolder(GetAbsoluteItemIdList);
end;//IsSpecialfolder

function TShellBrowser.GetIShellDetails: Boolean;
begin
  if not Assigned(ishd) and not Assigned(ishf2) and not TriedIshd then  //Try to get IShellDetails interface
    try
      ishf2 := ShellFolder as IShellFolder2;
    except
      ishf2 := nil;
    end;
    if not Assigned(ishf2) then
    begin
      if not Succeeded(ShellFolder.CreateViewObject(WinHandle, IID_IShellDetails, {$ifdef Win32}Pointer(ishd){$endif}{$ifdef CLR}ishd{$endif})) then
      begin // Failed, Try IShellFolder2
        ishd := nil;
        TriedIshd := True;
      end;//if
    end;//if
  Result := Assigned(ishd) or Assigned(ishf2);
end;//GetIShellDetails

function TShellBrowser.GetColumnText(col: Integer; Header: Boolean): String;{$ifdef CLR}unsafe;{$endif}

  function GetDate(aFileTime: TFileTime): String;
  var sysTime: SystemTime;
      aDateTime: TDateTime;
  begin
    if aFileTime.dwHighDateTime>0 then begin
      FileTimeToSystemTime(aFileTime, sysTime);
      aDateTime := SystemTimeToDateTime(sysTime);
      Result := FormatDateTime(FormatSettings.ShortDateFormat+' '+FormatSettings.ShortTimeFormat, aDateTime);
    end else
      Result := '';
  end;//GetDate

var info: TShellDetails;
    pidl: PItemIdList;
    SHF : TSHFileInfo;
    OldErrorMode: UINT;
begin
  Result := '';
  if (col=0) and not Header then begin
    Result := GetShellObjectName;
    exit;
  end;

  if GetIShellDetails then begin
    if Header then pidl := nil else pidl := FItemIdList;
    ZeroMemory(IntPtr(@info), Sizeof(info));//This line is important, without it the follwing API calls may fail
    OldErrorMode := SetErrorMode(SEM_FAILCRITICALERRORS);// This prevents ugly error messages for empty drives
    try
      if Assigned(ishf2) and Succeeded(ishf2.GetDetailsOf(pidl, col, info)) then begin
        Result := GetStringFromStrRet(FItemIdList, info.str);
        FreeStrRet(info.str);
      end//if ishf2
      else if Assigned(ishd) and Succeeded(ishd.GetDetailsOf(pidl, col, info)) then begin
        Result := GetStringFromStrRet(FItemIdList, info.str);
        FreeStrRet(info.str);
      end;//else if ishd
    finally
      SetErrorMode(OldErrorMode);
    end;//try..finally
  end else begin
    if Header then begin
      if col>High(colData) then Result := ''
      else Result := colData[col].Title;
      exit;
    end;//if
    if (FindData.cFileName<>'') or
       Succeeded(SHGetDataFromIDList(ShellFolder, FItemIdList, SHGDFIL_FINDDATA, IntPtr(@FindData), SizeOf(FindData))) then
      case col of
       1: begin
            if FindData.dwFileAttributes and FILE_ATTRIBUTE_DIRECTORY > 0 then
              Result := ''
            else begin
              if (FindData.nFileSizeLow<1024) and (FindData.nFileSizeLow>0) then
                FindData.nFileSizeLow:=1024; // Minimum 1 KB
              Result := Format('%1.0n %s', [FindData.nFileSizeLow/1024, strKB]);
            end;//else
          end;//1:
       2: begin
           SHGetFileInfo(IntPtr(GetAbsoluteItemIdList), 0, SHF, sizeof(TSHFileInfo), SHGFI_TYPENAME+SHGFI_PIDL);
           Result := SHF.szTypeName;
          end;
       3: Result := GetDate(FindData.ftLastWriteTime);
      end;//case
  end;//else
end;//GetColumnText

function TShellBrowser.GetColumnInfo(col: Integer; var Width: Integer): TAlignment;
var info: TShellDetails;
var flags: DWord;
const _justify: array[0..2] of TAlignment = (taLeftJustify, taRightJustify, taCenter);
begin
  Result := taLeftJustify; Width := 120; // default values
  if not GetIShellDetails then begin
    Result := colData[col].Alignment;
    Width  := colData[col].Width;
    exit;
  end;//if
  if Assigned(ishf2) and Succeeded(ishf2.GetDetailsOf(nil, col, info)) then begin
    Result := _justify[info.fmt];
    Width  := info.cxChar*7;
    FreeStrRet(info.str);
    if Succeeded(ishf2.GetDefaultColumnState(col,flags)) and ( ((flags AND SHCOLSTATE_ONBYDEFAULT)=0) OR ((flags AND SHCOLSTATE_HIDDEN) > 0) ) then
      Width := 0;
    exit;
  end;
  if Assigned(ishd) and Succeeded(ishd.GetDetailsOf(nil, col, info)) then begin
    Result := _justify[info.fmt];
    Width  := info.cxChar*7;
    FreeStrRet(info.str);
    exit;
  end;
end;//GetColumnWidth


function TShellBrowser.GetFileSize: Int64;
begin
  Result := ShellBrowser.GetFileSize(Folder+ObjectName);
end;//GetFileSize

function TShellBrowser.GetVersion: String;
begin
  Result := ClassName + JAM_COMPONENT_VERSION;
end;//GetVersion

procedure TShellBrowser.SetVersion(s: String);
begin
  // empty
end;//SetVersion




/////////////////////////////////// TJamSystemImageList /////////////////////
constructor TJamSystemImageList.Create(AOwner: TComponent);
begin
  Inherited;
  Handle := 0;
  ShareImages := True;
  Size := si_small;
  //BkColor := clNone //This has not yet been tested, but will result in the images drawn without a background color
end;//Create

procedure TJamSystemImageList.SetSize(aSize: TJamImageListSize);
begin
  fSize := aSize;
  SetImageListHandle;
end;//SetSize

function TJamSystemImageList.GetIndexFromExtension(Extension: TFilename): Integer;
var FileInfo: TSHFileInfo;
    filename: String;
begin
  if Length(Extension)>0 then begin
    if Extension[1]='.' then
      filename := 'C:\test' + Extension
    else
      filename := 'C:\test.' + Extension;
  end else
    filename := 'c:\test';
  if Size=si_Large then
    SHGetFileInfo(PChar(filename), FILE_ATTRIBUTE_NORMAL , FileInfo, sizeof(FileInfo), SHGFI_LARGEICON+SHGFI_SYSICONINDEX+SHGFI_USEFILEATTRIBUTES)
  else
    SHGetFileInfo(PChar(filename), FILE_ATTRIBUTE_NORMAL , FileInfo, sizeof(FileInfo), SHGFI_SMALLICON+SHGFI_SYSICONINDEX+SHGFI_USEFILEATTRIBUTES);
  Result := FileInfo.iIcon;
end;//GetIndexFromExtension

function TJamSystemImageList.GetIndexFromFilename(filename: TFilename): Integer;
var FileInfo: TSHFileInfo;
begin
  if Size=si_Large then
    SHGetFileInfo(PChar(filename), 0, FileInfo, sizeof(FileInfo), SHGFI_LARGEICON+SHGFI_SYSICONINDEX)
  else
    SHGetFileInfo(PChar(filename), 0, FileInfo, sizeof(FileInfo), SHGFI_SMALLICON+SHGFI_SYSICONINDEX);
  Result := FileInfo.iIcon;
end;//GetIndexFromExtension

function TJamSystemImageList.GetFolderIconNumber: Integer;{$ifdef CLR}unsafe;{$endif}
var TempPath: TFilenameBuffer;
    Folder: String;
    FileInfo: TSHFileInfo;
begin
  GetTempPath(MAX_PATH, {$ifdef WIN32}@{$endif}TempPath);
  Folder := TempPath{$ifdef CLR}.ToString{$endif};
  if Size=si_Large then
    SHGetFileInfo(PChar(folder), 0, FileInfo, sizeof(FileInfo), SHGFI_LARGEICON+SHGFI_SYSICONINDEX)
  else
    SHGetFileInfo(PChar(folder), 0, FileInfo, sizeof(FileInfo), SHGFI_SMALLICON+SHGFI_SYSICONINDEX);
  Result := FileInfo.iIcon;
end;//GetFolderIconNumber

function TJamSystemImageList.GetSpecialFolderIcon(folder: TJamShellFolder): Integer;
var pidl: PItemIdList;
    FileInfo: TSHFileInfo;
begin
  Result := -1;
  if SHGetSpecialFolderLocation(0, SpecialFolders[folder], pidl)=NOERROR then begin
    if Size=si_Large then
      SHGetFileInfo(IntPtr(pidl), 0, FileInfo, sizeof(FileInfo), SHGFI_LARGEICON+SHGFI_SYSICONINDEX+SHGFI_PIDL)
    else
      SHGetFileInfo(IntPtr(pidl), 0, FileInfo, sizeof(FileInfo), SHGFI_SMALLICON+SHGFI_SYSICONINDEX+SHGFI_PIDL);
    Result := FileInfo.iIcon;
  end;
end;//GetSpecialFolderIcon

procedure TJamSystemImageList.WriteState(Writer: TWriter);
var Temp: HImageList;
begin
  // We don't want the system image list being streamed out to disk.
  // It could be quite large
  Temp := Handle;
  inherited Handle := 0;
  inherited WriteState(Writer);
  inherited Handle := Temp;
end;//WriteState

procedure TJamSystemImageList.ReadState(Reader: TReader);
begin
  inherited ReadState(Reader);
  SetImageListHandle;
end;//ReadState

procedure TJamSystemImageList.SetImageListHandle;
var FileInfo  : TSHFileInfo;
    TempList  : TImageList;
begin
  if Size=si_small then
    Handle := SHGetFileInfo('C:\', 0, FileInfo, sizeof(FileInfo), SHGFI_SMALLICON+SHGFI_SYSICONINDEX)
  else
    Handle := SHGetFileInfo('C:\', 0, FileInfo, sizeof(FileInfo), SHGFI_LARGEICON+SHGFI_SYSICONINDEX);

  if not ShareImages then begin
    // Make a copy of the complete list.
    TempList := TImageList.Create(Self);
    try
      TempList.ShareImages := True;
      TempList.Handle := Handle;
      Assign(TempList);
    finally
      TempList.Free;
    end;//try
  end;//if
end;//SetImageListHandle

function TJamSystemImageList.GetShareImages: Boolean;
begin
  Result := inherited ShareImages;
end;

procedure TJamSystemImageList.SetShareImages(val: Boolean);
begin
  Handle := 0;
  inherited ShareImages := val;
  SetImageListHandle;
end;

{==================================   T P I D L L I S T   =====================}

procedure TPidlHistory.SetPosition(const Value: Integer);
begin
  fPosition := Value;
end;

procedure TPidlHistory.Add(pidl: PItemIdList);
var i: Integer;
begin
  if not Assigned(pidl) then exit;
  if Position<Count-1 then begin//are we not at the end of the list with Position?
    for i := Count-1 downto Position+1 do //delete the rest of the list after current Position
      Delete(i);
  end;//if
  Inherited Add(pidl);
  Position := Count-1;
end;

procedure TPidlHistory.Delete(Index: Integer);
begin
  Allocator.Free(IntPtr(Items[Index]));
  Inherited Delete(Index);
end;

function TPidlHistory.GetCurrentItemIDList: PItemIdList;
begin
  Result := PItemIdList(Items[Position]);
end;

procedure TPidlHistory.MoveBack(const Delta: Integer);
var i: Integer;
begin
  for i:=1 to delta do begin
    if fPosition<=0 then break;
    Dec(fPosition);
  end;//for
end;

procedure TPidlHistory.MoveForward(const Delta: Integer);
var i: Integer;
begin
  for i:=1 to delta do begin
    if fPosition>=Count-1 then break;
    Inc(fPosition);
  end;//for
end;


// Registers the TShellBrowser component
procedure Register;
begin
  RegisterComponents('JAM Software', [TShellBrowser,TJamSystemImageList]);
end;//Register

const
  _w: Word=0;

var _itemindex : Integer;
    OsVer: TOSVersionInfo;

procedure _SetupDesktopIdList;{$ifdef CLR}unsafe;{$endif}
begin DesktopIdList := IntPtr(@_w); end;

Initialization
  {$ifdef Win32}
  {$endif}

  // Get the shell memory allocator
  if Not(Succeeded(SHGetMalloc(Allocator)) and
         Succeeded(SHGetDesktopFolder(Desktop))) then
  begin
    ShowMessage('Cannot find Shell!');
    Application.Terminate;
  end;
  _SetupDesktopIdList;
  if SHGetSpecialFolderLocation(0, CSIDL_NETHOOD, NetHoodIdList)<>S_OK then NetHoodIdList:=nil;
  CF_IDLIST := RegisterClipboardFormat( CFSTR_SHELLIDLIST );

  // Workaround for ShowContextMenu: Adjust unique command values to a number >255
  for _itemindex:=0 to High(_dummy_menu_items) do
    _dummy_menu_items[_itemindex] := TMenuItem.Create(nil);

// Shareware message
{$ifdef JAMSHAREWARE}
  if ((FindWindow('TPropertyInspector', nil)=0)) then
    Application.MessageBox('You are using an unregistered copy of the ShellBrowser components! For more information please visit http://www.jam-software.com/delphi/', 'TShellBrowser', MB_ICONEXCLAMATION);
{$endif}


  // Get information about the OS
  OSVer.dwOSVersionInfoSize := SizeOf(TOSVersionInfo);
  GetVersionEx(OSVer);
  IsNT := (OSVer.dwPlatformId = VER_PLATFORM_WIN32_NT);
  IsOldWindows := (OsVer.dwMajorVersion=4) and (OSVer.dwMinorVersion <=10);

Finalization

  _itemindex := 0;
  while _itemindex<=High(_dummy_menu_items) do begin
    _dummy_menu_items[_itemindex].Free;
    Inc(_itemindex);
  end;//while

  {$ifdef WIN32}
  // This produces an exception in .NET, maybe the Allocator has already been freed?
  if Assigned(NetHoodIdList) then Allocator.Free(NetHoodIdList);
  {$endif}
  Desktop := nil;
  Allocator := nil;
end.





