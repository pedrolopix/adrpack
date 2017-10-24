unit JAMControls;

{$I VER.INC}
{$BOOLEVAL OFF}

interface

uses
  Windows, Messages, Classes, Graphics, Controls, Forms, Dialogs, SysUtils,
  StdCtrls, ShellBrowser, CommCtrl, ComCtrls, ShellApi, ShlObj, ExtCtrls, ShellLink,
  ShellStrings, Menus, ActiveX, ClipBrd ,ImgList,
  {$ifdef WIN32} Shell_Win32 {$else} Shell_DotNet {$endif};

type

{$IFDEF _CPPB}
  {$ObjExportAll On}
{$ELSE}
  TOwnerDrawState = StdCtrls.TOwnerDrawState;
{$ENDIF}

  TJamComboItem = class (TObject)
    Caption    : String;
    DisplayName: String;
    Indent     : Integer;
    IconNumber : Integer;
    IsDrive    : Boolean;
  end;

  TJamFolderCombo = class(TCustomComboBox)
  private
    FShellBrowser : TShellBrowser;
    FImageList    : TJamSystemImageList;
    mIndentPixels : Integer;
    FIncludeDrives: Boolean;
    fIncludeMyDocuments: Boolean;
    fOldColor     : TColor;
    procedure CNDrawItem(var Message: TWMDrawItem); message CN_DRAWITEM;
    procedure WMRButtonDown(var Message: TWMRButtonDown); message WM_RBUTTONDOWN;
    procedure WMDeleteItem( var amsg: TWMDeleteItem ); message WM_DELETEITEM;
  protected
    procedure DrawItem(aIndex: Integer; aRect: TRect; aState: TOwnerDrawState); override;
    procedure Loaded; override;
    procedure CreateWnd; override;
    procedure DestroyWnd; override;
    function  GetIncludeDrives: Boolean;
    procedure SetIncludeDrives(aIncludeDrives: Boolean);
    procedure SetIncludeMyDocuments(aValue: Boolean);
    function  JamGetEnabled: Boolean;
    procedure JamSetEnabled(aValue: Boolean);
    function  GetVersion: String;
    procedure SetVersion(s: String);

  public
    // Constructor of the JamShellCombo
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    function  InsertItem(aIndex: Integer; aCaption: String; aDisplayName: String; aIconNumber: Integer; aIndent: Integer): Integer;
    function  AddComboItem(aCaption: String; aDisplayName: String; aIconNumber: Integer; aIndent: Integer): Integer;
    function  AddFolder(Path: String; Indent: Integer): Integer;
    function  SelectFolder(aFolder: String): Boolean;
    procedure Refresh;

  published
    property IncludeDrives: Boolean read GetIncludeDrives write SetIncludeDrives;
    property IncludeMyDocuments: Boolean read fIncludeMyDocuments write SetIncludeMyDocuments;
    property Enabled: Boolean read JamGetEnabled write JamSetEnabled;
    property Version: String read GetVersion write SetVersion stored false;
    property Text;
    property Align;
    property Color;
    property Ctl3D;
    property DragMode;
    property DragCursor;
    property DropDownCount;
    property Font;
    property ImeMode;
    property ImeName;
    property ItemHeight;
    property MaxLength;
    property ParentColor;
    property ParentCtl3D;
    property ParentFont;
    property ParentShowHint;
    property PopupMenu;
    property ShowHint;
    property Sorted;
    property TabOrder;
    property TabStop;
    property Visible;
    property OnChange;
    property OnClick;
    property OnDblClick;
    property OnDragDrop;
    property OnDragOver;
    property OnDrawItem;
    property OnDropDown;
    property OnEndDrag;
    property OnEnter;
    property OnExit;
    property OnKeyDown;
    property OnKeyPress;
    property OnKeyUp;
    property OnStartDrag;
    property DragKind;
    property Anchors;
{$ifdef _VCL_6_UP}
    property OnCloseUp;
{$endif}
  end;//TJamFolderCombo


  TJamThumbnailThread = class(TThread)
  private
    fTag          : Integer;
    fTag2         : Integer;
    fShellBrowser : TShellBrowser;
    fWidth        : Integer;
    fHeight       : Integer;
    fBitmap       : TBitmap;
    fBitmapHandle : THandle;
    fOnTerminate  : TNotifyEvent;
    fAbsoluteItemIdList: PItemIdList;
  protected
    procedure Execute; override;
    procedure ThreadDone(Sender: TObject);
  public
    constructor Create(aShellBrowser: TShellBrowser; aBitmap: TBitmap; TerminateProc: TNotifyEvent);
    property BitmapHandle: THandle read fBitmapHandle;
    property OnTerminate: TNotifyEvent read fOnTerminate write fOnTerminate;
    property Tag:  Integer read fTag write fTag; // May be freely used to store information
    property Tag2: Integer read fTag2 write fTag2; // May be freely used to store information
  end;//TJamThumbnailThread

  TJamThumbnailImage = class(TCustomPanel, IJamShellControl)
  private
    fShellBrowser   : TShellBrowser;
    FShellLink      : TJamShellLink;
    fImage          : TImage;
    fThumbNailThread: TJamThumbNailThread;
    procedure WMSize(var Message: TWMSize);  message WM_SIZE;
  protected
    procedure Loaded; override;
    procedure CreateWnd; override;
    procedure DestroyWnd; override;
    function  GetShellLink: TJamShellLink;
    procedure SetShellLink(newValue: TJamShellLink);
    function  GetPicture: TPicture;
    procedure SetPicture(aPicture: TPicture);
    function  GetPath: TFilename;
    procedure SetPath(const aPath: TFilename);
    procedure JamSetEnabled(aValue: Boolean);
    function  JamGetEnabled: Boolean;
    procedure GetThumbNailImage;
    procedure ThumbNailThreadDone(Sender: TObject);
    procedure PictureOnClick(Sender: TObject);
    procedure PictureOnDblClick(Sender: TObject);
    function  GetVersion: String;
    procedure SetVersion(s: String);
    procedure PathChanged(FolderPIDL: PItemIdList);
    procedure FileChanged(FolderPIDL: PItemIdList; FilePIDL: PItemIdList);
    procedure SelectAll;
    procedure SmartRefresh;
    function  GoUp: Boolean;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure GetChildren(Proc: TGetChildProc; Root: TComponent); override;
    property Picture: TPicture read GetPicture write SetPicture;
  published
    property Path: TFilename read GetPath write SetPath;
    property Enabled: Boolean read JamGetEnabled write JamSetEnabled;
    property ShellLink: TJamShellLink read GetShellLink write SetShellLink;
    property Version: String read GetVersion write SetVersion stored false;
    property Align;
    property Anchors;
    property AutoSize;
    property BevelInner;
    property BevelOuter;
    property BevelWidth;
    property BorderStyle;
    property BorderWidth;
    property Color;
    property Constraints;
    property DragCursor;
    property DragKind;
    property DragMode;
    property ParentColor;
    property ParentShowHint;
    property PopupMenu;
    property ShowHint;
    property Visible;
    property OnClick;
    property OnDblClick;
    property OnDragDrop;
    property OnDragOver;
    property OnEndDock;
    property OnEndDrag;
    property OnMouseDown;
    property OnMouseMove;
    property OnMouseUp;
    property OnStartDock;
    property OnStartDrag;
  end;//TJamThumbnailImage

  TNotificationEvent = (neAssociationChange, neAttributesChange,
    neFileChange, neFileCreate, neFileDelete, neFileRename,
    neDriveAdd, neDriveRemove, neShellDriveAdd, neDriveSpaceChange{9},
    neMediaInsert, neMediaRemove, neFolderCreate, neFolderDelete,
    neFolderRename, neFolderUpdate{15}, neNetShare, neNetUnShare,
    neServerDisconnect, neImageListChange, neUnknown);
  TNotificationEvents = set of TNotificationEvent;

  TJamShellNotifierEvent = procedure(Sender: TObject; Event: TNotificationEvent; path1, path2: String) of Object;
  TJamShellNotifierEventPIDL = procedure(Sender: TObject; Event: TNotificationEvent; pidl1, pidl2: PItemIdList) of Object;

  // This thread is used to do the notifications independent from the main Thread
  // because the Windows Explorer is blocked as long as message is not fully processed
  TJamNotifyThread = class(TThread)
  private
    Sender  : TObject;
    event   : TNotificationEvent;
    path1   : String;
    path2   : String;
    OnChange: TJamShellNotifierEvent;
  protected
    procedure Execute; override;
    procedure DoOnChange;
  public
    constructor Create(aSender: TObject; aevent: TNotificationEvent; const apath1, apath2: String; aOnChange: TJamShellNotifierEvent);
  end;//TJamThumbnailThread


  TJamShellChangeNotifier = class(TComponent)
  private
    fEventFilter: TNotificationEvents;
    fDirectories: TStrings;
    fEnabled    : Boolean;
    fRecursive  : Boolean;
    prev_pidl_1 : PItemIdList;
    PrevEvent   : Integer;
    Handle      : THandle;
    PrevTicks   : DWord;
    fStarted    : Boolean;
    fPIDLNotifyHandle: THandle; // stroed the Notifiy handle of the folder defined by the PIDL property
    fOnChange   : TJamShellNotifierEvent;
    fOnChangePIDL: TJamShellNotifierEventPIDL;
    procedure SetPIDL(const Value: PItemIdList);
    procedure SetDirectories(const Value: TStrings);

  protected
    procedure WndProc(var Message: TMessage);
    procedure SetEventFilter(Value: TNotificationEvents);
    function  GetEnabled: Boolean;
    procedure SetEnabled(Value: Boolean);
    procedure SetDirectory(const Value: string);
    function  GetDirectory: string;
    procedure SetRecursive(Value: Boolean);
    procedure DoOnChange(Sender: TObject; Event: TNotificationEvent; path1, path2: String); virtual;
    function  RegisterPath(const path: TFilename): THandle;
    function  ShellNotifyRegister(pidl: PItemIdList; WatchSubTree: Boolean): THandle;
    procedure ShellNotifyUnregister(NotifyHandle: THandle);
    procedure DirectoriesChanged(Sender: TObject);
    procedure Start;
    procedure Stop;

  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    property  OnChangePIDL: TJamShellNotifierEventPIDL read fOnChangePIDL write fOnChangePIDL; // for internal use
    property  PIDL: PItemIdList write SetPIDL;// for internal use only
    property Directory: String read GetDirectory write SetDirectory stored false;

  published
    property Directories: TStrings read fDirectories write SetDirectories;
    property Enabled: Boolean read GetEnabled write SetEnabled;
    property Recursive: Boolean read fRecursive write SetRecursive;
    property EventFilter: TNotificationEvents read fEventFilter write SetEventFilter;
    property OnChange: TJamShellNotifierEvent read fOnChange write fOnChange;
  end;//TJamShellChangeNotifier


  TJamPathLabel = class(TCustomLabel)
  private
    { Private declarations }
    fPath: String;
  protected
    { Protected declarations }
    function GetPath: String;
    procedure SetPath(aPath: String);
    procedure FormatPathLabel;
    procedure Resize; override;
    function  GetVersion: String;
    procedure SetVersion(s: String);
  public
    { Public declarations }
    constructor Create(AOwner: TComponent); override;
  published
    { Published declarations }
    property Path: string read GetPath write SetPath;
    property Version: String read GetVersion write SetVersion stored false;
    property Align;
    property Alignment;
    property Anchors;
    property AutoSize;
    property BiDiMode;
    property Color;
    property Constraints;
    property DragCursor;
    property DragKind;
    property DragMode;
    property Font;
    property Hint;
    property Layout;
    property ParentBiDiMode;
    property ParentColor;
    property ParentFont;
    property ParentShowHint;
    property ShowAccelChar;
    property ShowHint;
    property Transparent;
    property Visible;
{$ifdef _VCL_6_UP}
    property HelpContext;
    property HelpKeyword;
    property HelpType;
{$endif}
  end;

  TJamPathEdit = class(TCustomPanel)
  private
    { Private declarations }
    fEdit: TEdit;
    fButton: TButton;
    fFolderMode: boolean;
    fDialogTitle: string;
    fOnChange: TNotifyEvent;
    fFileFilter: String;
    function GetPath: string;
    procedure SetPath(aPath: string);
    procedure SetFolderMode(const Value: boolean);
    procedure ButtonClick(Sender: TObject);
    procedure SetDialogTitle(const Value: string);
    function GetIsValidPath: Boolean;
    procedure SetIsValidPath(aValidPath: Boolean);
    procedure EditFieldOnChange(Sender: TObject);
  protected
    { Protected declarations }
    procedure Resize; override;
    procedure SetEnabled(Value: Boolean); override;
    procedure BrowseForFile;
    procedure BrowseForFolder;
    function  GetVersion: String;
    procedure SetVersion(s: String);
  public
    { Public declarations }
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
  published
    { Published declarations }
    property Path: string read GetPath write SetPath;
    property FolderMode: boolean read FFolderMode write SetFolderMode;
    property DialogTitle: string read FDialogTitle write SetDialogTitle;
    property Version: String read GetVersion write SetVersion stored false;
    property IsValidPath: Boolean read GetIsValidPath write SetIsValidPath;
    property OnChange: TNotifyEvent read fOnchange write fOnChange;
    property FileFilter: String read fFileFilter write fFileFilter;
    property Anchors;
    property BevelEdges;
    property BevelInner;
    property BevelKind;
    property BevelOuter;
    property BorderStyle;
    property Enabled;
    property Font;
    property ParentColor;
    property ParentFont;
    property Visible;
  end;

  TJamSearchOptions = class (TPersistent)
  private
    { Private declarations }
    fMaxFileSize: Int64;
    fMinFileSize: Int64;
    fRecursiveSearch: Boolean;
    fCreationDateMax: TDateTime;
    fCreationDateMax_FileTime: TFileTime;
    fCreationDateMin: TDateTime;
    fCreationDateMin_FileTime: TFileTime;
    fAccessDateMax: TDateTime;
    fAccessDateMax_FileTime: TFileTime;
    fAccessDateMin: TDateTime;
    fAccessDateMin_FileTime: TFileTime;
    fLastWriteDateMax: TDateTime;
    fLastWriteDateMax_FileTime: TFileTime;
    fLastWriteDateMin: TDateTime;
    fLastWriteDateMin_FileTime: TFileTime;
    fFilesOnly: Boolean;
    fIncludeHidden: Boolean;
    fFilter: String;
    procedure SetMaxFileSize(const Value: Int64);
    procedure SetMinFileSize(const Value: Int64);
    procedure SetRecursiveSearch(const Value: Boolean);
    procedure SetCreationDateMax(const Value: TDateTime);
    procedure SetCreationDateMin(const Value: TDateTime);
    procedure SetAccessDateMax(const Value: TDateTime);
    procedure SetAccessDateMin(const Value: TDateTime);
    procedure SetLastWriteDateMax(const Value: TDateTime);
    procedure SetLastWriteDateMin(const Value: TDateTime);
    procedure SetFilesOnly(const Value: Boolean);
    procedure SetFilter(const Value: String);
    procedure SetIncludeHidden(const Value: Boolean);
  protected
    { Protected declarations }
  public
    { Public declarations }
    constructor Create(AOwner: TComponent); virtual;
    destructor Destroy; override;
    procedure Assign(Source: TPersistent); override;
    property CreationDateMax_FileTime: TFileTime read fCreationDateMax_FileTime;
    property CreationDateMin_FileTime: TFileTime read fCreationDateMin_FileTime;
    property AccessDateMax_FileTime: TFileTime read fAccessDateMax_FileTime;
    property AccessDateMin_FileTime: TFileTime read fAccessDateMin_FileTime;
    property LastWriteDateMax_FileTime: TFileTime read fLastWriteDateMax_FileTime;
    property LastWriteDateMin_FileTime: TFileTime read fLastWriteDateMin_FileTime;
  published
    { Published declarations }
    property MaxFileSize: Int64 read fMaxFileSize write SetMaxFileSize;
    property MinFileSize: Int64 read fMinFileSize write SetMinFileSize;
    property RecursiveSearch: Boolean read fRecursiveSearch write SetRecursiveSearch default true;
    property AccessDateMax: TDateTime read fAccessDateMax write SetAccessDateMax;
    property AccessDateMin: TDateTime read fAccessDateMin write SetAccessDateMin;
    property CreationDateMax: TDateTime read fCreationDateMax write SetCreationDateMax;
    property CreationDateMin: TDateTime read fCreationDateMin write SetCreationDateMin;
    property LastWriteDateMax: TDateTime read fLastWriteDateMax write SetLastWriteDateMax;
    property LastWriteDateMin: TDateTime read fLastWriteDateMin write SetLastWriteDateMin;
    property FilesOnly: Boolean read FFilesOnly write SetFilesOnly;
    property Filter: String read FFilter write SetFilter;
    property IncludeHidden: Boolean read fIncludeHidden write SetIncludeHidden default true;
  end;

  TJamFileList = class;

  TJamFileSearchThread = class (TThread)
  private
    fSearchOptions: TJamSearchOptions;
    fJamFileList: TJamFileList;
    fInitialPath: TFileName;
    fTempPath: TFileName;
  protected
    procedure Execute; override;
    procedure Search(const Path: TFileName);
    procedure Add;
  public
    constructor Create(aSearchOptions: TJamSearchOptions; aJamFileList: TJamFileList; const aInitialPath: TFileName);
    destructor Destroy; override;
  end;//TJamFileSearchThread

  TOnAddItem = procedure(Item: TListItem; var CanAdd: Boolean) of object;

  TJamFileList = class(TCustomListView)
  private
    { Private declarations }
    fShellBrowser: TShellBrowser;
    fNumColumns: Integer;
    fDetails: Boolean;
    fOnAddItem: TOnAddItem;
    fOnCreateColumns: TNotifyEvent;
    fSearchOptions: TJamSearchOptions;
    fShellContextMenu: Boolean;
    fReverseOrder: Boolean;
    fSortColumn: Integer;
    fUpArrow: TBitmap;
    fDownArrow: TBitmap;
    fSearchThread: TJamFileSearchThread;
    procedure WMRButtonUp(var Message: TWMRButtonUp); message {$ifdef _VCL_5_UP} WM_CONTEXTMENU {$else} WM_RBUTTONUP {$endif};
    procedure SetColumnBitmap(Index: Integer; ReverseOrder: Boolean);
    procedure SetReverseSortOrder(reverse: Boolean);
    procedure SetSortColumn(col: Integer);
    procedure UpdateColumnBitmap;
  protected
    { Protected declarations }
    procedure CreateWnd; override;
    procedure SetDetails(const Value: Boolean);
    procedure SetSearchOptions(const Value: TJamSearchOptions);
    procedure InitColumns;
    //this property is not public or published, because it is not possible to
    //show a context menu for more than one file
    property MultiSelect;
    procedure Delete(Item: TListItem); override;
    procedure ColClick(Column: TListColumn); override;
    procedure Resort;
    procedure TerminateSearchThread;
    procedure ThreadDone(Sender: TObject);
  public
    { Public declarations }
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Add(const Path: TFileName);
    procedure Search(const Path: TFileName);
    procedure Stop;
    procedure Clear; {$ifdef _VCL_6_UP} override; {$endif}
    function  GetFullPath(item: TListItem): String;
    procedure ShowContextMenu(p: TPoint);
    property  SortColumn: Integer read fSortColumn write SetSortColumn;
    property  ReverseSortOrder: Boolean read fReverseOrder write SetReverseSortOrder;
    property  Columns;
    property  Items;
  published
    { Published declarations }
    property Details: Boolean read fDetails write SetDetails default True;
    property SearchOptions: TJamSearchOptions read FSearchOptions write SetSearchOptions;
    property ShellContextMenu: Boolean read fShellContextMenu write fShellContextMenu default true;
    property OnAddItem: TOnAddItem read fOnAddItem write fOnAddItem;
    property OnCreateColumns: TNotifyEvent read fOnCreateColumns write fOnCreateColumns;
    property Align;
    property BorderStyle;
    property Color;
    property Ctl3D;
    property DragMode;
    property DragCursor;
    property Enabled;
    property HideSelection;
    property Hint;
    property ImeMode;
    property ImeName;
    property IconOptions;
    property ParentColor;
    property ParentFont;
    property ParentCtl3D;
    property ParentShowHint;
    property PopupMenu;
    property ReadOnly;
    property RowSelect;
    property ShowHint;
    property ShowColumnHeaders;
    property StateImages;
    property TabOrder;
    property TabStop;
    property ViewStyle default vsReport;
    property Visible;
    property OnChange;
    property OnChanging;
    property OnClick;
    property OnColumnClick;
    property OnCompare;
    property OnDblClick;
    property OnKeyDown;
    property OnKeyPress;
    property OnKeyUp;
    property OnEnter;
    property OnExit;
    property OnMouseDown;
    property OnMouseUp;
    property OnMouseMove;
    property OnDragDrop;
    property OnDragOver;
    property OnStartDrag;
    property OnEndDrag;
    property OnDeletion;
    property OnEdited;
    property Anchors;
    property DragKind;
    property HotTrack;
    property OnCustomDraw;
    property OnCustomDrawItem;
    property OnDrawItem;
    property OnEditing;
    property OnGetImageIndex;
    property OnSelectItem;
    property OnResize;
    property OnStartDock;
    property OnEndDock;
{$ifdef _VCL_6_UP}
    property FullDrag;
    property OnAdvancedCustomDraw;
    property OnAdvancedCustomDrawItem;
    property OnAdvancedCustomDrawSubItem;
    property OnContextPopup;
    property OnColumnDragged;
    property OnInfoTip;
{$endif}
  end;

  TJamFileListItem = class (TObject)
    RelativePIDL       : PItemIdList;
    Path               : String;
    Data               : Pointer;
    //IsParentFolderItem : Boolean;
  end;


  TJamDropEffect = (deNone, deCopy, deMove, deLink);
  //TJamDropEffect = set of TJamDropEffect;
  TJamDragDropEvent = procedure(Sender: TObject; KeyState: TShiftState; MousePos: TPoint; var JamDropEffect: TJamDropEffect) of object;

  TJamDropFiles = class (TComponent, IDropTarget)
  private
    fControl: TWinControl;
    fEnabled: Boolean;
    //variable to safe the current initializing status of the component
    fInitialized: Boolean;
    fDroppedFiles: TStrings;
    fDataObject: IDataObject;
    fOnDrop: TJamDragDropEvent;
    fOnDragOver: TJamDragDropEvent;
    fOnDragEnter: TJamDragDropEvent;
    fOnDragLeave: TNotifyEvent;
    procedure SetControl(const Value: TWinControl);
    procedure SetEnabled(const Value: Boolean);
  protected
    procedure RegisterControlForDragDrop;
    // IDropTarget methods
    function DragEnter(const DataObj: IDataObject; grfKeyState: Longint;
      pt: TPoint; var dwEffect: Longint): HRESULT; StdCall;
    function DragOver(grfKeyState: Longint; pt: TPoint; var dwEffect: Longint): HRESULT; reintroduce; stdcall;
    function DragLeave: HRESULT; StdCall;
    function Drop(const dataObj: IDataObject; grfKeyState: Longint; pt: TPoint;
      var dwEffect: Longint): HRESULT; StdCall;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
  published
    property Control: TWinControl read fControl write SetControl;
    property Enabled: Boolean read fEnabled write SetEnabled;
    property DroppedFiles: TStrings read fDroppedFiles;
    property OnDrop: TJamDragDropEvent read fOnDrop write fOnDrop;
    property OnDragOver: TJamDragDropEvent read fOnDragOver write fOnDragOver;
    property OnDragEnter: TJamDragDropEvent read fOnDragEnter write fOnDragEnter;
    property OnDragLeave: TNotifyEvent read fOnDragLeave write fOnDragLeave;
  end;//TJamDropFiles

procedure Register;


implementation

uses ShellControls, JamDialogs {$ifndef _VCL_6_UP} ,FileCtrl {$endif};

// constant arrays for conversion between DROPEFFECT and TJAmDropEffect types
const JamDropEffect2dwEffect: Array [TJamDropEffect] of Integer = (DROPEFFECT_NONE, DROPEFFECT_COPY, DROPEFFECT_MOVE, DROPEFFECT_LINK);
      dwEffect2JamDropEffect: Array [DROPEFFECT_NONE..DROPEFFECT_LINK] of TJamDropEffect = (deNone, deCopy, deMove, deMove{dummy}, deLink);

procedure Register;
begin
  RegisterComponents('JAM Software', [TJamFolderCombo, TJamThumbNailImage, TJamShellChangeNotifier, TJamPathLabel, TJamPathEdit, TJamFileList, TJamDropFiles]);
end;

// help function to overcome compatibility problems between different Delphi version
function GetOwnerDrawState(itemState: UINT): TOwnerDrawState;
begin
{$ifdef _VCL_5_UP}
  Result := TOwnerDrawState(LongRec(itemState).Lo);
{$else}
  Result := TOwnerDrawState(WordRec(LongRec(itemState).Lo).Lo);
{$endif}
end;// GetOwnerDrawState

// helper function to convert a Delphi TDateTime to a Windows TFileTime
function DateTimeToFileTime(const aDate: TDateTime): TFileTime;
var DosFileTime  : Integer;
begin
  DosFileTime := DateTimeToFileDate(aDate);
  DosDateTimeToFileTime(LongRec(DosFileTime).Hi, LongRec(DosFileTime).Lo, Result);
end;//DateTimeToFileTime


/////////////////////  T J a m F o l d e r C o m b o  /////////////////////////

constructor TJamFolderCombo.Create(AOwner: TComponent);
begin
  Inherited Create(AOwner);
  FShellBrowser := TShellBrowser.Create(Self);
  FImageList    := TJamSystemImageList.Create(Self);
  mIndentPixels := 5;
  //ControlStyle := ControlStyle + [csAcceptsControls];
  Style := csOwnerDrawFixed;
  fIncludeDrives := False;
  fIncludeMyDocuments := False;
  fOldColor := clWindow;
  ControlStyle := ControlStyle + [csAcceptsControls];
end;//Create

destructor TJamFolderCombo.Destroy;
begin
  FShellBrowser.Free;
  FImageList.Free;
  Inherited Destroy;
end;//Destroy

procedure TJamFolderCombo.CreateWnd;
begin
  Inherited;
  Refresh;
  ItemIndex := Items.IndexOf('C:\');
  if ItemIndex<0 then ItemIndex := 1;
  If Assigned(OnChange) then OnChange(Self);
end;//CreateWnd

procedure TJamFolderCombo.DestroyWnd;
begin
  Inherited;
end;//DestroyWnd

procedure TJamFolderCombo.Loaded;
begin
  Inherited;
end;//CreateWnd

function TJamFolderCombo.InsertItem(aIndex: Integer; aCaption: String; aDisplayName: String; aIconNumber: Integer; aIndent: Integer): Integer;
var item: TJamComboItem;
begin
  //if Length(aCaption)<=0 then exit;
  item            := TJamComboItem.Create;
  item.Caption    := aCaption;
  item.DisplayName:= aDisplayName;
  item.IconNumber := aIconNumber;
  item.Indent     := AIndent;
  item.IsDrive    := (Length(aCaption)>0) and (Length(aCaption)<=3) and (aCaption[2]=':');
  if aIndex>Items.Count then aIndex:=Items.Count; // Workaround for Delphi 3 problem under Windows 98
  Result := aIndex;
  if (aIndex>=0) then
    Items.InsertObject(aIndex, aCaption, item)
  else
    Result := Items.AddObject(aCaption, item);
End;//InsertItem

function TJamFolderCombo.AddComboItem(aCaption: String; aDisplayName: String; aIconNumber: Integer; aIndent: Integer): Integer;
begin
  Result := InsertItem(-1, aCaption, aDisplayName, aIconNumber, aIndent);
End;//AddItem

function TJamFolderCombo.AddFolder(Path: String; Indent: Integer): Integer;
var SHFileInfo: TSHFileInfo;
begin
  Result := -1;
  if Items.IndexOf(Path)>=0 then exit;
  SHGetFileInfo(PChar(Path), 0, SHFileInfo, sizeof(SHFileInfo), SHGFI_DISPLAYNAME or SHGFI_SMALLICON or SHGFI_SYSICONINDEX);
  Result := AddComboItem(Path, SHFileInfo.szDisplayName, SHFileInfo.iIcon, Indent);
end;//AddFolder;

procedure TJamFolderCombo.CNDrawItem(var Message: TWMDrawItem);
var
   odsState: TOwnerDrawState;
begin
   with Message.DrawItemStruct^ do
    begin
       odsState := GetOwnerDrawState(itemState);
       Canvas.Handle := hDC;
       Canvas.Font := Font;
       Canvas.Brush := Brush;
       if (Integer(itemID) >= 0) and (odSelected in odsState) then
        begin
      	    Canvas.Brush.Color := clHighlight;
      	    Canvas.Font.Color := clHighlightText
        end;
       if Integer(itemID) >= 0 then
      	    DrawItem(itemID, rcItem, odsState)
       else
    	    Canvas.FillRect(TRect(rcItem));
       Canvas.Handle := 0;
    end;
end;//CNDrawItem

procedure TJamFolderCombo.DrawItem(aIndex: Integer; aRect: TRect; aState: TOwnerDrawState);
var x, y   : Integer;
    item   : TJamComboItem;
    SHFileInfo: TSHFileInfo;
    caption: String;
begin
  {if WindowFromDC(Canvas.Handle) = Handle then indent := 0 else indent := i.Indent;
   Should check odComboBoxEdit (aka. ODS_COMBOBOXEDIT) in aState, but StdCtrls doesn't declare it :(
    This WindowFromDC trick works Ok though. :) }
  item := Items.Objects[aIndex] as TJamComboItem;
  if not Assigned(item) then begin
    caption := Items[aIndex];
    Items.Delete(aIndex);
    SHGetFileInfo(PChar(caption), 0, SHFileInfo, sizeof(SHFileInfo), SHGFI_DISPLAYNAME or SHGFI_SMALLICON or SHGFI_SYSICONINDEX);
    InsertItem(aIndex, caption, SHFileInfo.szDisplayName, SHFileInfo.iIcon, 0);
    exit;
  end;//if
  Canvas.Brush.Color := Self.Color;
  Canvas.FillRect(aRect);

  if Assigned(FImageList) then
  begin
    if (odSelected in aState) then
    begin
      Canvas.Brush.Color := clHighlight;
      FImageList.BlendColor := clHighlight;
      FImageList.DrawingStyle := dsSelected;
    end
    else
      FImageList.DrawingStyle := dsNormal;

    y := (aRect.Top + aRect.Bottom - FImageList.Height) div 2;
    FImageList.Draw( Canvas, aRect.Left + item.Indent*mIndentPixels + 2, y, item.IconNumber )
  end;//if

  if (odSelected in aState) then
    Canvas.Brush.Color := clHighlight;

  if (item.Caption <> '') then
  begin
    If Assigned(FImageList) then x := FImageList.Width+6 else x := 6;
    y := ((aRect.Bottom - aRect.Top) - Canvas.TextHeight(Item.Caption)) div 2;
    if item.IsDrive then
      Canvas.Textout(aRect.Left+x, aRect.Top+y, item.DisplayName)  // Access violation reported here
    else
      Canvas.Textout(aRect.Left+x, aRect.Top+y, item.Caption);
  end;//if
end;//DrawItem

function TJamFolderCombo.GetIncludeDrives: Boolean;
begin
  Result := FIncludeDrives;
end;//GezIncludeDrives

procedure TJamFolderCombo.SetIncludeDrives(aIncludeDrives: Boolean);
begin
  FIncludeDrives := aIncludeDrives;
  Refresh;
end;//SetIncludeDrives

procedure TJamFolderCombo.Refresh;
var i, Index: Integer;
begin
  if not Enabled or (csDesigning in ComponentState) or (csLoading in ComponentState) then exit;

  // Add drives
  FShellBrowser.FileSystemOnly := True;
  FShellBrowser.BrowseSpecialFolder(SF_DRIVES);
  if csLoading in ComponentState then i := 0 else i := Items.Count;
  while FShellBrowser.Next do begin
    Index := Items.IndexOf(FShellBrowser.ObjectName);
    if (Index<0) then begin
      if (Length(FShellBrowser.ObjectName)>1) and (FShellBrowser.ObjectName[2]=':') and fIncludeDrives then begin
        InsertItem(i, FShellBrowser.ObjectName, FShellBrowser.GetShellObjectName, FShellBrowser.IconNumber, 0);
        Inc(i);
      end;//if
    end else
      if not FIncludeDrives then begin
        (Items.Objects[Index] as TJAmComboItem).Free;
        Items.Delete(Items.IndexOf(FShellBrowser.ObjectName));
      end;//if
  end;//while

  // Add Documents folder?
  if fShellBrowser.BrowseSpecialFolder(SF_PERSONAL) then begin
    fShellBrowser.SelectParent;
    if fIncludeMyDocuments then begin
      // add the folder
      Index := InsertItem(0, GetPathFromSpecialFolder(SF_PERSONAL), FShellBrowser.GetShellObjectName, FShellBrowser.IconNumber, 0);
      (Items.Objects[Index] as TJAmComboItem).IsDrive := True;//Otherwise the whole path will be displayed
    end//if
    else begin
      Index := Items.IndexOf(FShellBrowser.ObjectName);
      if Index>0 then begin
        (Items.Objects[Index] as TJAmComboItem).Free;
        Items.Delete(Index);
      end;//if
    end;//else
  end;//if BrowseSpoecialFolder
end;//SetInludeDrives

procedure TJamFolderCombo.SetIncludeMyDocuments(aValue: Boolean);
begin
  fIncludeMyDocuments := aValue;
  Refresh;
end;//SetIncludeMyDocuments

function  TJamFolderCombo.JamGetEnabled: Boolean;
begin
  Result := Inherited Enabled;
end;//JamGetEnabled

procedure TJamFolderCombo.JamSetEnabled(aValue: Boolean);
begin
  if Inherited Enabled = aValue then exit;// Nothing to do
  Inherited Enabled := aValue;
  if aValue then begin
    // Refresh contents
    Refresh;
    Color := fOldColor;
  end//if
  else begin
    fOldColor := Color;
    Color := clBtnFace;
  end;//else
end;//JamSetEnabled

procedure TJamFolderCombo.WMRButtonDown(var Message: TWMRButtonDown);
begin
  Inherited;
  if Assigned(PopupMenu) then exit;
  try
    FShellBrowser.Folder := Text;
    FShellBrowser.SelectParent;
    FShellBrowser.ShowContextMenu(ClientToScreen(Point(Message.XPos,Message.YPos)), nil);
  finally
    Screen.Cursor := crDefault;
  end;
end;//WMRButtonDown

procedure TJamFolderCombo.WMDeleteItem( var aMsg: TWMDeleteItem );
begin
  if aMsg.deleteItemStruct.itemData<>0 then begin
    //TJamComboItem(aMsg.deleteItemStruct.itemData).Free;  //Sometimes crashes with items not generated by itself. Where do they come from?
    aMsg.deleteItemStruct.itemData := 0;
  end;
  Inherited;
end;//WMDeleteItem

function TJamFolderCombo.SelectFolder(aFolder:String): Boolean;
var idx: Integer;
begin
  Result := False;
  if not Enabled then exit;
  idx := Items.IndexOf(aFolder);
  if idx=-1 then idx := AddFolder(aFolder, 0);
  ItemIndex := idx;
  if Assigned(OnChange) then OnChange(Self);
  Result := True;
end;//SelectFolder

function TJamFolderCombo.GetVersion: String;
begin
  Result := ClassName + JAM_COMPONENT_VERSION;
end;//GetVersion

procedure TJamFolderCombo.SetVersion(s: String);
begin
  // empty
end;//SetVersion


//////////////////  J A M T H U M B N A I L T H R E A D ////////////////////////

constructor TJamThumbnailThread.Create(aShellBrowser: TShellBrowser; aBitmap: TBitmap; TerminateProc: TNotifyEvent);
begin
  Inherited Create(True);
  fWidth          := aBitmap.Width;
  fHeight         := aBitmap.Height;
  fBitmap         := aBitmap;
  Inherited OnTerminate := ThreadDone;
  fOnTerminate    := TerminateProc;
  FreeOnTerminate := True;
  fBitmapHandle   := 0;
  fAbsoluteItemIdList := CopyItemIdList(aShellBrowser.AbsoluteItemIdList);
  fShellBrowser   := TShellBrowser.Create(nil);
  Resume;
end;//Create

procedure TJamThumbnailThread.Execute;
begin
  if not (CoInitialize(nil) in [S_OK,S_FALSE]) then exit; // Initialize COM library for this thread
  fShellBrowser.AbsoluteItemIdList := fAbsoluteItemIdList;
  Allocator.Free(fAbsoluteItemIdList);
  // For some reasons we did not yet figure out we need to do a short delay here
  // finaltick := GetTickCount + 2{ms}; while GetTickCount < finaltick do Application.ProcessMessages;
  try
    fBitmapHandle := fShellBrowser.GetThumbnailBitmap(fWidth, fHeight);
  except
    fBitmapHandle := 0;
  end;//try
  CoUninitialize;  // Release COM library
end;//Execute

procedure TJamThumbnailThread.ThreadDone(Sender: TObject);
begin
  if Terminated then exit;
  // Now assign bitmap handle (in context of the main thread)
  fBitmap.Handle := BitmapHandle;
  // call the OnTerminate event handler if supplied
  if Assigned(fOnTerminate) then fOnTerminate(Sender)
end;

{ TJamThumbnailImange }

constructor TJamThumbnailImage.Create(AOwner: TComponent);
begin
  Inherited Create(AOwner);
  Caption := '';
  ControlStyle := ControlStyle - [csSetCaption];
  Width := 64; Height := Width;
  //Color := clWhite;
  DoubleBuffered := True;
  FShellBrowser := TShellBrowser.Create(Self);
  fShellBrowser.Initialize;
  fImage := TImage.Create(Self);
  fImage.Visible := False;
  fImage.Parent := Self;
  fImage.Align := alClient;
  fImage.OnClick := PictureOnClick;
end;//Create

destructor TJamThumbnailImage.Destroy;
begin
  FShellBrowser.Free;
  Inherited Destroy;
end;//Destroy

procedure TJamThumbnailImage.Loaded;
begin
  Inherited;
  GetThumbNailImage;
end;//CreateWnd

procedure TJamThumbnailImage.CreateWnd;
begin
  Inherited;
  if Assigned(FShellLink) then FShellLink.RegisterShellControl(Self);// we need to register here too, because if this control is embedded in a frame, DestroyWnd and CreateWnd may be called more than one time
end;//CreateWnd

procedure TJamThumbnailImage.DestroyWnd;
begin
  if assigned(FShellLink) then
    FShellLink.UnregisterShellControl(Self);
  Inherited;
end;//DestroyWnd

procedure TJamThumbnailImage.GetChildren(Proc: TGetChildProc; Root: TComponent);
begin
end;

function TJamThumbnailImage.GetShellLink: TJamShellLink;
begin
  Result := fShellLink;
end;

procedure TJamThumbnailImage.SetShellLink(newValue: TJamShellLink);
begin
  if FShellLink <> newValue then begin
    if assigned(FShellLink) then
      FShellLink.UnregisterShellControl(Self);
    FShellLink := newValue;
    if assigned(FShellLink) then begin
      FShellLink.RegisterShellControl(Self);
    end;
  end;
end;

function TJamThumbnailImage.GetPicture: TPicture;
begin
  Result := fImage.Picture;
end;//GetPicture

procedure TJamThumbnailImage.SetPicture(aPicture: TPicture);
begin
  fImage.Picture := aPicture;
end;//SetPicture

function TJamThumbnailImage.GetPath: TFilename;
begin
  Result := fShellBrowser.Folder + fShellBrowser.ObjectName;
end;

procedure TJamThumbnailImage.SetPath(const aPath: TFilename);
begin
  if CompareText(aPath, Path)=0 then exit; // same path? Then nothing to do => exit
  if aPath='' then
    fShellBrowser.Folder := ''
  else
    try
      fShellBrowser.Objectname := aPath;
    except
      if csDesigning in ComponentState then
        ShowMessage('Cannot open: '+ aPath);
    end;//try
  GetThumbNailImage;
end;//SetPath

procedure TJamThumbnailImage.JamSetEnabled(aValue: Boolean);
begin
  Inherited Enabled := aValue;
  if aValue then
    GetThumbNailImage
  else
    fImage.Visible := False;
end;//SetEnabled

function  TJamThumbnailImage.JamGetEnabled: Boolean;
begin
  Result := Inherited Enabled;
end;//GetEnabled

procedure TJamThumbnailImage.GetThumbNailImage;
begin
  if not Enabled or (csLoading in ComponentState) then exit;
  if Assigned(fThumbNailThread) then fThumbNailThread.Terminate;
  if fShellBrowser.Folder='' then begin
    // Nothing to do
    fImage.Visible := False;
    exit;
  end;
  // Adjust width and height of the bitmap so that the TJamThumbnailThread will generate the right size
  fImage.Picture.Bitmap.Width := Width;
  fImage.Picture.Bitmap.Height := Height;
  // Create & Run the TJamThumbnailThread, ThumbNailThreadDone will becalled when the thread is finished
  fThumbNailThread := TJamThumbnailThread.Create(fShellBrowser, fImage.Picture.Bitmap, ThumbNailThreadDone);
end;//GetThumbNailImage

procedure TJamThumbnailImage.ThumbNailThreadDone(Sender: TObject);
begin
  // Only show the image if generating the thumbnail image was successful and produced a result
  fImage.Visible := (Sender as TJAmThumbNailThread).BitmapHandle <> 0;
  fThumbNailThread := nil;
end;//ThumbNailThreadDone

procedure TJamThumbnailImage.PictureOnClick(Sender: TObject);
begin
  Click;
end;//PictureOnClick

procedure TJamThumbnailImage.PictureOnDblClick(Sender: TObject);
begin
  DblClick;
end;//PictureOnDblClick

procedure TJamThumbnailImage.FileChanged(FolderPIDL: PItemIdList; FilePIDL: PItemIdList);
begin
  if csDesigning in ComponentState then exit;
  if assigned(FolderPIDL) and Assigned(FilePidl) then begin
    try
      fImage.Visible := True;
      fShellBrowser.FolderIdList := FolderPIDL;
      fShellBrowser.ItemIdList := FilePIDL;
      GetThumbNailImage;
    except
      fImage.Visible := False;
    end;
  end;
end;//PathChanged

procedure TJamThumbnailImage.SelectAll;
begin
  // Nothing to do here for this control
end;//SelectAll

procedure TJamThumbnailImage.SmartRefresh;
begin
  // Nothing to do here, we only perform full refreshes for this control
end;//SmartRefresh

function TJamThumbnailImage.GoUp: Boolean;
begin
  Result := False;// we cannot perform this operation, let other controls do that
end;//GoUp

procedure TJamThumbnailImage.WMSize(var Message: TWMSize);
begin
  inherited;
  // adjust size of iamge
  fImage.Width := Width;
  fImage.Height := Height;
  if Enabled then
    fShellBrowser.GetThumbnailImage(fImage);
end;//WMSize

function TJamThumbnailImage.GetVersion: String;
begin
  Result := ClassName + JAM_COMPONENT_VERSION;
end;//GetVersion

procedure TJamThumbnailImage.SetVersion(s: String);
begin
  // empty
end;//SetVersion

procedure TJamThumbnailImage.PathChanged(FolderPIDL: PItemIdList);
begin
  // Do nothing here, since we show thumbnails of files
end;


///////////////////////  T J a m S h e l l N o t i f i e r ////////////////////

constructor TJamNotifyThread.Create(aSender: TObject; aevent: TNotificationEvent; const apath1, apath2: String; aOnChange: TJamShellNotifierEvent);
begin
  Inherited Create(False);
  sender  := aSender;
  event   := aevent;
  path1   := apath1;
  path2   := apath2;
  OnChange:= aOnChange;
  FreeOnTerminate := True;
end;//Create

procedure TJamNotifyThread.Execute;
begin
  Synchronize(DoOnChange);
end;//Execute

procedure TJamNotifyThread.DoOnChange;
begin
  OnChange(Sender, Event, Path1, Path2);
end;//DoOnChange

const
  SHCNF_ACCEPT_INTERRUPTS = $0001;
  SHCNF_ACCEPT_NON_INTERRUPTS = $0002;
  SHCNF_NO_PROXY = $8000;

constructor TJamShellChangeNotifier.Create(AOwner: TComponent);
begin
  inherited Create( AOwner );
  if not (csDesigning in ComponentState) then Handle := {$ifdef _VCL_6_UP}Classes.{$endif}AllocateHWnd(WndProc)
  else Handle :=0;
  PrevEvent := 0;
  prev_pidl_1 := nil;
  fStarted    := False;
  fPIDLNotifyHandle := 0;
  fDirectories := TStringList.Create;
  With (fDirectories as TStringList) do begin
    {$ifdef _VCL_6_UP}CaseSensitive := False;{$endif}
    Duplicates := dupIgnore;
    OnChange := Self.DirectoriesChanged;
  end;//with

  fEventFilter := [neAssociationChange, neAttributesChange,
    neFileChange, neFileCreate, neFileDelete, neFileRename,
    neDriveAdd, neDriveRemove, neShellDriveAdd, neDriveSpaceChange,
    neMediaInsert, neMediaRemove, neFolderCreate, neFolderDelete,
    neFolderRename, neFolderUpdate, neNetShare, neNetUnShare,
    neServerDisconnect, neImageListChange];
  fRecursive := True;
  fEnabled := Assigned(JamSHChangeNotifyRegister);
end;

destructor TJamShellChangeNotifier.Destroy;
begin
  if not (csDesigning in ComponentState) then Enabled := False;
  if Assigned(prev_pidl_1) then Allocator.Free(prev_pidl_1);
  if Handle<>0 then {$ifdef _VCL_6_UP}Classes.{$endif}DeallocateHWnd( Handle );
  if Assigned(fDirectories) then fDirectories.Free;
  inherited Destroy;
end;

function TJamShellChangeNotifier.GetEnabled: Boolean;
begin
  Result := (fEnabled);
end;

procedure TJamShellChangeNotifier.SetEnabled(Value: Boolean);
begin
  fEnabled := Value;
  if fEnabled then Start else Stop;
end;//SetEnabled

procedure TJamShellChangeNotifier.SetDirectory(const Value: String);
begin
  fDirectories.Add(Value);
end;

procedure TJamShellChangeNotifier.SetDirectories(const Value: TStrings);
begin
  fDirectories.Assign(Value);
end;

function TJamShellChangeNotifier.GetDirectory: string;
begin
  if fDirectories.Count>0 then
    Result := fDirectories.Strings[fDirectories.Count-1]
  else
    Result := '';
end;

procedure TJamShellChangeNotifier.SetRecursive(Value: Boolean);
begin
  if fRecursive <> Value then
  begin
    fRecursive := Value;
    Start;
  end;
end;//SetRecursive

procedure TJamShellChangeNotifier.SetPIDL(const Value: PItemIdList);
begin
  if fPIDLNotifyHandle>0 then ShellNotifyUnregister(fPIDLNotifyHandle);
  fPIDLNotifyHandle := ShellNotifyRegister(Value, Recursive);
end;//SetPIDL

procedure TJamShellChangeNotifier.SetEventFilter(Value: TNotificationEvents);
begin
  if fEventFilter <> Value then
  begin
    fEventFilter := Value;
    Start;
  end;
end;

procedure TJamShellChangeNotifier.DirectoriesChanged(Sender: TObject);
begin
  if not fStarted then exit;
  Stop;
  Start;
end;

function TJamShellChangeNotifier.RegisterPath(const path: TFilename): THandle;
var Pidl: PItemIDList;
begin
  Pidl := GetIdListFromPath(nil, path);
  try
    Result := ShellNotifyRegister(Pidl, Recursive and not (Length(path)=0));
  finally
    Allocator.Free(Pidl);
  end;//try..finally
end;//DoRegister

procedure TJamShellChangeNotifier.Start;
var i: Integer;
begin
  if fStarted then Stop;
  if not Enabled or (csDesigning in ComponentState) then exit;

  if (fDirectories.Count=0) and (fPIDLNotifyHandle=0) then fDirectories.Add('');
  for i:=0 to fDirectories.Count-1 do begin
    fDirectories.Objects[i] := TObject(RegisterPath(fDirectories[i]));
  end;//for i
  fStarted := True;
end;//Start

function TJamShellChangeNotifier.ShellNotifyRegister(pidl: PItemIdList; WatchSubTree: Boolean): THandle;
var
  Option: TNotificationEvent;
  NotifyRecord: NOTIFYREGISTER;
  Flags: DWORD;
const
  NotifyFlags: array[TNotificationEvent] of DWORD = (
    SHCNE_ASSOCCHANGED, SHCNE_ATTRIBUTES, SHCNE_UPDATEITEM,
    SHCNE_CREATE, SHCNE_DELETE, SHCNE_RENAMEITEM, SHCNE_DRIVEADD,
    SHCNE_DRIVEREMOVED, SHCNE_DRIVEADDGUI, SHCNE_FREESPACE,
    SHCNE_MEDIAINSERTED, SHCNE_MEDIAREMOVED, SHCNE_MKDIR,
    SHCNE_RMDIR, SHCNE_RENAMEFOLDER, SHCNE_UPDATEDIR,
    SHCNE_NETSHARE, SHCNE_NETUNSHARE, SHCNE_SERVERDISCONNECT,
    SHCNE_UPDATEIMAGE, SHCNE_ALLEVENTS);
begin
  Result := 0;
  if not Assigned(JamSHChangeNotifyRegister) then begin
    fEnabled := False;
    exit;
  end;
  if (csDesigning in ComponentState) then exit;  //   and not (csLoading in ComponentState)

  NotifyRecord.pidlPath := Pidl;
  NotifyRecord.bWatchSubtree := WatchSubTree;

  Flags := 0;
  for Option := Low(Option) to High(Option) do
    if (Option in fEventFilter) then
      Flags := Flags or NotifyFlags[Option];

  Result := JamSHChangeNotifyRegister(Handle,
    SHCNF_ACCEPT_INTERRUPTS or SHCNF_ACCEPT_NON_INTERRUPTS,
    Flags, JAM_SHELLNOTIFICATION, 1, @NotifyRecord);
end;

procedure TJamShellChangeNotifier.Stop;
var i: Integer;
begin
  if not fStarted then exit;
  fStarted := False;
  for i:=0 to fDirectories.Count-1 do begin
    ShellNotifyUnregister(THandle(fDirectories.Objects[i]));
    fDirectories.Objects[i] := nil;// This produces an OnChange event of the Directories TStringList
  end;//for u
end;//Stop

procedure TJamShellChangeNotifier.ShellNotifyUnregister(NotifyHandle: THandle);
begin
  assert(not (csDesigning in ComponentState));
  if NotifyHandle <> 0 then begin
    JamSHChangeNotifyDeregister(NotifyHandle);
  end;//if
end;

procedure TJamShellChangeNotifier.WndProc(var Message: TMessage);
type
   TPIDLLIST = record
      pidlist : array[1..2] of PITEMIDLIST;
   end;
   PIDARRAY = ^TPIDLLIST;
var
   Path1 : string;
   Path2 : string;
   ptr : PIDARRAY;
   repeated : boolean;
   event : longint;
   event2: TNotificationEvent;

begin
  if Enabled and (Message.Msg= JAM_SHELLNOTIFICATION) then
  begin
      event := Message.LParam and ($7FFFFFFF);
      Ptr := PIDARRAY(Message.WParam);

      case event of
        SHCNE_RENAMEITEM : event2 := neFileRename;
        SHCNE_CREATE : event2 := neFileCreate;
        SHCNE_DELETE : event2 := neFileDelete;
        SHCNE_MKDIR : event2 := neFolderCreate;
        SHCNE_RMDIR : event2 := neFolderDelete;
        SHCNE_MEDIAINSERTED : event2 := neMediaInsert;
        SHCNE_MEDIAREMOVED : event2 := neMediaRemove;
        SHCNE_DRIVEREMOVED : event2 := neDriveRemove;
        SHCNE_DRIVEADD : event2 := neDriveAdd;
        SHCNE_NETSHARE : event2 := neNetShare;
        SHCNE_NETUNSHARE : event2 := neNetUnShare;
        SHCNE_ATTRIBUTES : event2 := neAttributesChange;
        SHCNE_UPDATEDIR : event2 := neFolderUpdate;
        SHCNE_UPDATEITEM : event2 := neFileChange;
        SHCNE_SERVERDISCONNECT : event2 := neServerDisconnect;
        SHCNE_UPDATEIMAGE : event2 := neImageListChange;
        SHCNE_DRIVEADDGUI : event2 := neShellDriveAdd;
        SHCNE_RENAMEFOLDER : event2 := neFolderRename;
        SHCNE_FREESPACE : event2 := neDriveSpaceChange;
        SHCNE_ASSOCCHANGED : event2 := neAssociationChange;
      else
        event2 := neUnknown;
      end;//Case event of

      if not (event2 in [neImageListChange,neAssociationChange]) then begin
        // Check if this is a repeated event
        Repeated := (PrevEvent = event)
          and (Desktop.CompareIDs(0, Ptr^.pidlist[1], prev_pidl_1) = 0)
          and (GetItemIdListDepth(Ptr^.pidlist[1])>0)
          and (GetTickCount - PrevTicks < 2500);
        if Repeated then exit;
        // Convert ItemIdLists to paths
        Path1 := GetPathFromPidl(Ptr^.pidlist[1]);
        //OutputDebugString(PChar('ShellChange: ' + Path1 + '  ('+IntToStr(Ord(event2))+')'));
        Path2 := GetPathFromPidl(Ptr^.pidList[2]);
      end//if
      else if event2 = neImageListChange then begin
        // The event SHCNE_UPDATEIMAGE supplies the index of the image in the
        // system image list instead of an ItemIdList. For Win9x it is supplied
        // the first ItemIdList parameter, for WinNT+ in the second.
        if IsNT then
          Path1 := IntToStr(Integer(Ptr^.pidlist[2]))
        else
          Path1 := IntToStr(Integer(Ptr^.pidlist[1]));
      end;//else if

      PrevEvent := event;
      if Assigned(prev_pidl_1) then Allocator.Free(prev_pidl_1);
      prev_pidl_1 := CopyItemIdList(Ptr^.pidlist[1]);
      PrevTicks := GetTickCount;

      if Assigned(fOnChangePIDL) then fOnChangePIDL(Self, event2, Ptr^.pidlist[1], Ptr^.pidList[2]);
      DoOnChange(Self, event2, Path1, Path2);
      Message.Result := 0;
  end//if SNM_SHELLNOTIFICATION
  else
    Message.Result := DefWindowProc(Handle, Message.Msg, Message.WParam, Message.LParam);
end;

procedure TJamShellChangeNotifier.DoOnChange(Sender: TObject; Event: TNotificationEvent; path1, path2: String);
begin
  // ToDo: Since this event is blocking the process that informed about the change
  // we should maybe use a seperate thread for each notification instead.
  if Assigned(OnChange) then
    TJamNotifyThread.Create(Sender, event, path1, path2, OnChange);
end;//DoOnChange


{ TJamPathLabel }

constructor TJamPathLabel.Create(AOwner: TComponent);
begin
  Inherited Create(aOwner);
  autosize := false;
end;//Create

procedure TJamPathLabel.Resize;
begin
  if assigned (Parent) then
    FormatPathLabel;
  Inherited Resize;
end;

function TJamPathLabel.GetPath: String;
begin
  Result := fPath;
end;

procedure TJamPathLabel.SetPath(aPath: String);
begin
  fPath := aPath;
  Caption := fPath;
  FormatPathLabel;
end;

function TJamPathLabel.GetVersion: String;
begin
  Result := ClassName + JAM_COMPONENT_VERSION;
end;//GetVersion

procedure TJamPathLabel.SetVersion(s: String);
begin
  // empty
end;//SetVersion

procedure TJamPathLabel.FormatPathLabel;
const DotDot = '..\';
var TextWidth, LabelWidth, i : integer;
    wPath, FileName, stringtemp, pathtemp : string;
begin
  TextWidth := Canvas.TextWidth(fPath);
  LabelWidth := Width;

  //query, if the name of the path is longer than the width of the JamPathLabel
  if TextWidth < LabelWidth then begin
    caption := StringReplace(fPath,'&','&&',[rfReplaceAll, rfIgnoreCase]);
    exit;
  end;//if


  //devide the string into filename and path
  //initialisation of variables
  wPath := ExtractFilePath(fPath);
  FileName := ExtractFileName(fPath);
  stringtemp := '';
  pathtemp := '';
  i := 1;

  //at the beginning of every pass of the loop, the length of string is checked
  //and compared with the width of the JamPathLabel
  //the loop adds with every path one character to the string
  While Width > Canvas.TextWidth(stringtemp + pathtemp + wPath[i] + Filename + DotDot) do
  begin
    pathtemp := pathtemp + wPath[i];

    //a folder of the path will only be added, if it is shown completely
    if wPath[i] = '\' then
    begin
      stringtemp := stringtemp + pathtemp;
      pathtemp := '';
    end;//if
    inc(i);
  end;//while

  //release of the result
  Caption := StringReplace(stringtemp + DotDot + FileName,'&','&&',[rfReplaceAll, rfIgnoreCase]);
end;


{ TJamPathEdit }



constructor TJamPathEdit.Create(AOwner: TComponent);
begin
  Inherited Create(Aowner);
  fEdit := TEdit.Create(Self);
  fButton := TButton.Create(Self);

  Self.Height := fEdit.Height;
  fEdit.Align := AlClient;
  fButton.Caption := '...';
  fButton.Align := AlRight;
  fButton.OnClick := ButtonClick;
  Self.BevelOuter := bvNone;
  fButton.Height := fEdit.Height;
  fButton.Width := fEdit.Height;
  fEdit.OnChange := EditFieldOnChange;
  fEdit.Parent := Self;
  fButton.Parent := Self;
  ControlStyle := ControlStyle - [csAcceptsControls];
end;//Create

destructor TJamPathEdit.Destroy;
begin
  fEdit.Free;
  fButton.Free;
  inherited;
end;

function TJamPathEdit.GetPath: string;
begin
  Result := fEdit.Text;
end;//GetPath

procedure TJamPathEdit.SetPath(aPath: string);
begin
  fEdit.Text := aPath;
end;//SetPath

procedure TJamPathEdit.BrowseForFile;
var fOpenDialog: TOpenDialog;
begin
  fOpenDialog := TOpenDialog.Create(Owner);
  try
    fOpenDialog.Filter := fFileFilter;
    fOpenDialog.Title := DialogTitle;
    if not fOpenDialog.Execute then exit;
    Self.Path := fOpenDialog.FileName;
  finally
    fOpenDialog.free;
  end;//try .. finally
end;//BrowseForFile

procedure TJamPathEdit.BrowseForFolder;
begin
  With TJamBrowseForFolder.Create(Owner) do begin
    Options := [bfFileSystemOnly];
    try
      if not Execute then exit;
      Self.Path := Path;
    finally
      Free;
    end;//try
  end;//With
end;//BrowseForFolder

procedure TJamPathEdit.SetFolderMode(const Value: boolean);
begin
  FFolderMode := Value;
end;//SetFolderMode

procedure TJamPathEdit.ButtonClick(Sender: TObject);
begin
  if FolderMode then
   BrowseForFolder
  else
   BrowseForFile;
end;//ButtonClick

procedure TJamPathEdit.Resize;
begin
  inherited;
  fButton.Height := fEdit.Height;
  fButton.Width := fEdit.Height;
end;//Resize

procedure TJamPathEdit.SetIsValidPath(aValidPath: Boolean);
begin

end;

procedure TJamPathEdit.SetEnabled(Value: Boolean);
begin
  fButton.Enabled := Value;
  fEdit.Enabled := Value;
  Inherited;
end;//SetEnabled

procedure TJamPathEdit.SetDialogTitle(const Value: string);
begin
  FDialogTitle := Value;
end;//SetDialogTitle

function TJamPathEdit.GetVersion: String;
begin
  Result := ClassName + JAM_COMPONENT_VERSION;
end;//GetVersion

procedure TJamPathEdit.SetVersion(s: String);
begin
  // empty
end;//SetVersion

function TJamPathEdit.GetIsValidPath: Boolean;
begin
  if Foldermode = true then
    Result := DirectoryExists(fEdit.Text)
  else
    Result := FileExists(fEdit.Text);
end;

procedure TJamPathEdit.EditFieldOnChange(Sender: TObject);
begin
  if assigned(OnChange) then
    OnChange(Sender);
end;

{ TJamFileList }
//##################################### TJamFileList ###########################
var _Reverse: Integer;  // One parameter for the compare function is not enough, so we use this dirty global variable to supply the sort order

function FileListCompareFunc(aItem1, aItem2: TListItem; parameter: Integer): Integer; stdcall;
var h          : HResult;
    ShellFolder: IShellFolder;
    ShellSortColumn: Integer;
begin
  //sort out columns which are not part of the shell
  ShellSortColumn := TJamFileList(aItem1.ListView).SortColumn;
  if (ShellSortColumn <> 1) and (ShellSortColumn < TJamFileList(aItem1.ListView).fNumColumns) then begin
    if (ShellSortColumn > 1) then
      ShellSortColumn := ShellSortColumn - 1;

    // ask the shell about the sort order
    ShellFolder := Desktop;//IShellFolder(parameter);
    h := ShellFolder.CompareIds(ShellSortColumn, TJamFileListItem(aItem1.Data).RelativePIDL, TJamFileListItem(aItem2.Data).RelativePIDL);
    if Succeeded(h) then
      result := SmallInt(HResultCode(h)) * _Reverse
    else
      result := 0;
  end//if
  else begin
    if Assigned((aItem1.ListView as TJamFileList).OnCompare) then // has the user assigned a compare procedure to the TJamFileList?
      (aItem1.ListView as TJamFileList).OnCompare(aItem1.ListView, aItem1, aItem2, ShellSortColumn, Result)
    else
      // do a normal alphanumeric string comapre
      Result := CompareText(aItem1.SubItems[parameter-1], aItem2.SubItems[parameter-1]) * _Reverse;
  end;//else
end;//ShellListCompareFunc

function CreateBitmapFromResource(ResourceName: string): TBitmap;
var
  bmp: TBitmap;
  rec: TRect;
begin
  Result := TBitmap.Create;
  try
    rec := Rect(0, 0, 8, 8);
    bmp := TBitmap.Create;
    try
      bmp.LoadFromResourceName(HInstance, ResourceName);
      Result.Width  := bmp.Width;
      Result.Height := bmp.Height;
      with Result.Canvas do
      begin
        Brush.Color := clBtnface;
        Brush.Style := bsSolid;
        FillRect(Cliprect);
        BrushCopy(rec, bmp, rec, bmp.TransparentColor);
      end;
    finally
      bmp.Free;
    end;//try...finally
  except
    Result.Free;
    raise
  end;//try...except
end;//CreateBitmapFromResource

procedure TJamFileList.Add(const Path: TFileName);
var Item: TListItem;
    i: Integer;
    CanAdd: Boolean;
begin
  Item := Items.Add;
  Item.SubItems.Add(ExtractFilePath(Path));
  try
    fShellBrowser.ObjectName := Path;
    Item.Caption := fShellBrowser.GetShellObjectName;
    Item.ImageIndex := fShellBrowser.SelectedIconNumber;
    if Details then begin
        for i:=1 to Self.fNumColumns-2{do not fill user added colums} do
          Item.SubItems.Add(FShellBrowser.GetColumnText(i, False));
    end;//if
  except
    Item.Caption := ExtractFileName(Path);
    Item.ImageIndex := (SmallImages as TJamSystemImageList).GetIndexFromExtension(ExtractFileExt(Path));
    //fills the detail columns in case that this exceptions occurs and prevents
    //that another exceptions occurs
    while Item.SubItems.Count < fNumColumns do
      Item.SubItems.Add('');
  end;//except
  Item.Data := TJamFileListItem.Create;
  TJamFileListItem(Item.Data).RelativePIDL := fShellBrowser.ItemIdList;
  TJamFileListItem(Item.Data).Path := ExtractFilePath(Path);
  if assigned(OnAddItem) then begin
    CanAdd := true;
    OnAddItem(Item, CanAdd);
    if not CanAdd then
      Item.Delete;
  end;//if
end;

procedure TJamFileList.InitColumns;
var col : TListColumn;
    Title: String;
    w,fAvailableColCount: Integer;
    alg   : TAlignment;
begin
  Columns.BeginUpdate;
  Columns.Clear;
  fAvailableColCount := 0;
  fShellBrowser.Folder := 'C:\';
  Title := fShellBrowser.GetColumnText(fAvailableColCount, True);
  Repeat // while Length(Title)>0 do begin
    alg := FShellBrowser.GetColumnInfo(fAvailableColCount, w);
    if w>0 then begin  // Column is visible by default?
      col := Columns.Add;
      col.Caption := Title;
      col.Alignment := alg;
      col.Width := w;
    end;//if
    if not Details then break;//we don't want more than one column if the Details are turned off
    Inc(fAvailableColCount);
    if fAvailableColCount=1 then begin
      col := Columns.Add;
      col.Caption := strPath;
      col.Alignment := alg;
      col.Width := 150;
    end;//if
    Title := FShellBrowser.GetColumnText(fAvailableColCount, True);
  until Length(Title)<=0;//end;
  fNumColumns := Columns.Count;{this is the number of system columns, save this value in order to not overwrite user added columns}
  if Assigned(OnCreateColumns) then OnCreateColumns(Self);
  Columns.EndUpdate;
end;//InitColumns

constructor TJamFileList.Create(AOwner: TComponent);
begin
  inherited  Create(AOwner);
  fShellBrowser := TShellBrowser.Create(Self);
  fShellBrowser.ShowErrorMessages := False;
  fSearchOptions := TJamSearchOptions.Create(Self);
  SmallImages := TJamSystemImageList.Create(Self);
  MultiSelect := false;
  fDetails := true;
  fSearchThread := nil;
  ViewStyle := vsReport;
  fShellContextMenu := true;
  fUpArrow := CreateBitmapFromResource('TJAMSHELLLIST_LV_ARROWUP');
  fDownArrow := CreateBitmapFromResource('TJAMSHELLLIST_LV_ARROWDOWN');
end;

procedure TJamFileList.CreateWnd;
begin
  inherited;
  InitColumns;
end;

destructor TJamFileList.Destroy;
begin
  TerminateSearchThread;
  if assigned(SmallImages) then SmallImages.Free;
  if assigned(fShellBrowser) then fShellBrowser.Free;
  if assigned(fSearchOptions) then fSearchOptions.Free;
  inherited Destroy;
end;

procedure TJamFileList.SetDetails(const Value: Boolean);
begin
  //if fDetails = Value then exit;
  fDetails := Value;
  InitColumns;
end;

procedure TJamFileList.ShowContextMenu(p: TPoint);
begin
  if not Assigned(Selected) then exit;
  try
    fShellBrowser.ObjectName := GetFullPath(Self.Selected);
    fShellBrowser.ShowContextMenu(p,PopupMenu);
  except
  end;//except
end;

procedure TJamFileList.Search(const Path: TFileName);
begin
  fSearchThread := TJamFileSearchThread.Create(fSearchOptions, Self, EnsureBackSlash(Path));
  fSearchThread.OnTerminate := ThreadDone;
  fSearchThread.Resume;
end;

procedure TJamFileList.Stop;
begin
  TerminateSearchThread;
end;

procedure TJamFileList.TerminateSearchThread;
var lasttick: DWord;
begin
  if not Assigned(fSearchThread) then exit; // No running thread => nothing to do
  fSearchThread.Terminate;  // Let the thread know that it should terminate
  lasttick := GetTickCount;
  while (GetTickCount < lasttick + 2000) do begin // Wait 2000ms for normal termination
    if not Assigned(fSearchThread) then begin
      exit; // thread succeeded, we are finished
    end;//if
    Application.ProcessMessages;
  end;// while
  // the thread did not yet finish
  if Assigned(fSearchThread) then
    TerminateThread(fSearchThread.Handle,0); //remove thread the hard way
end;//TerminateThread

procedure TJamFileList.ThreadDone(Sender: TObject);
begin
  fSearchThread := nil;
end;

procedure TJamFileList.Clear;
begin
  inherited;
  Self.Items.Clear;
end;

procedure TJamFileList.SetSearchOptions(const Value: TJamSearchOptions);
begin
  fSearchOptions := Value;
end;

procedure TJamFileList.Delete(Item: TListItem);
var Data: TJamShellListItem;
begin
  if not Assigned(Item) then exit; // Sometimes delphi supplies us with an Item=0 ...
  // Free memory that is associated with each item
  Data := TJamShellListItem(Item.Data);
  if Assigned(Data) then
    Item.Data := nil;
  Inherited;
  Data.Free;
end;//Delete

function TJamFileList.GetFullPath(item: TListItem): String;
begin
  if not Assigned(item) then begin
    // This is not absolutely correct but will prevent access violations in case
    // of coding errors of the developer.
    Result := '';
    exit;
  end;//if
  Result := EnsureBackSlash(TJamFileListItem(Item.Data).Path)+Item.Caption;
end;//GetFullPath

procedure TJamFileList.WMRButtonUp(var Message: TWMRButtonUp);
var Item   : TListItem;
    Pos,
    AbsPos : TPoint;
    hti: TLVHitTestInfo;
    index: Integer;
begin
  if Message.XPos>=0 then begin
    Inherited MouseUp(mbRight, KeysToShiftState(Word(Message.Keys)), Message.XPos, Message.YPos);
    {$ifdef _VCL_5_UP}
    Pos    := ScreenToClient(Point(Message.XPos,Message.YPos));
    AbsPos := Point(Message.XPos,Message.YPos);
    {$else}
    Pos    := Point(Message.XPos,Message.YPos);
    AbsPos := ClientToScreen(Point(Message.XPos,Message.YPos));
    {$endif}
    // Perform hit test, TCustomListView.GetItemAt doesn't work as expected, se we use the API functions here
    hti.pt := Pos;
    hti.flags := LVHT_ONITEM;
    index := ListView_HitTest(Handle, hti);
    if hti.flags=LVHT_NOWHERE then
      Item := nil
    else
      Item := Items[index];
  end else begin
    // The context menu key was used, No X or Y postion
    Item := Selected;
    if Assigned(Selected) then
      AbsPos := ClientToScreen(Item.DisplayRect(drSelectBounds).BottomRight)
    else
      AbsPos := Point(1,1);
  end;//else
  if Assigned(Item) then begin
    if ShellContextMenu then
      ShowContextMenu(AbsPos)
    else
      Inherited;
  end else // No Item hit
    Inherited;
  Message.Msg := 0;
end;

procedure TJamFileList.SetColumnBitmap(Index: Integer;
  ReverseOrder: Boolean);
var
  hdr: HWND;
  Item: THDItem;
begin
  hdr := Listview_GetHeader(Handle);
  FillChar(Item, sizeof(Item), 0);
  Item.Mask := HDI_FORMAT;
  Header_GetItem(hdr, Index, Item);
  if (Index = FSortColumn) then
  begin
    Item.Mask := Item.Mask or HDI_BITMAP;
    Item.fmt  := Item.fmt  or HDF_BITMAP or HDF_BITMAP_ON_RIGHT;
    if not ReverseOrder then
      Item.hbm := FUpArrow.Handle
    else
      Item.hbm := FDownArrow.Handle;
  end
  else
    Item.fmt := Item.fmt and not(HDF_BITMAP or HDF_BITMAP_ON_RIGHT);
  Header_SetItem(hdr, Index, Item);
end;//SetColumnBitmap

procedure TJamFileList.SetReverseSortOrder(reverse: Boolean);
begin
  if fReverseOrder = reverse then exit;
  fReverseOrder := reverse;
  if fReverseOrder then _Reverse := -1 else _Reverse := 1;
  Resort;
  UpdateColumnBitmap;
end;

procedure TJamFileList.SetSortColumn(col: Integer);
begin
  fReverseOrder := (fSortColumn = col) and not fReverseOrder;
  if fReverseOrder then _Reverse := -1 else _Reverse := 1;
  fSortColumn := col;
  Resort;
  UpdateColumnBitmap;
end;

procedure TJamFileList.UpdateColumnBitmap;
var i : integer;
begin
  if not Assigned(Columns) then exit;
  for i := 0 to Columns.Count - 1 do
    SetColumnBitmap(i, fReverseOrder);
end;

procedure TJamFileList.ColClick(Column: TListColumn);
begin
  SortColumn := Column.Index;
  inherited;
end;

procedure TJamFileList.Resort;
begin
  if fSortColumn>Columns.Count-1 then fSortColumn := 0;// the previous folder may have had more columns than this one
  CustomSort(@FileListCompareFunc, SortColumn);
end;

// This function updates the column bitmap that indicates the sort order and
// should be called after each change on the view style etc.
{procedure TJamFileList.HeaderWndProc(var Message: TMessage);
begin
  try
    with Message do
    begin
      Result := CallWindowProc(FDefHeaderProc, FHeaderHandle, Msg, WParam, LParam);
      case Msg of
        WM_CAPTURECHANGED:
          UpdateColumnBitmap;
        WM_NCDESTROY:
          begin
            FHeaderHandle := 0;
            FDefHeaderProc := nil;
          end;
      end;
    end;
  except
    Application.HandleException(Self);
  end;
end;
}
{ TJamSearchOptions }

procedure TJamSearchOptions.Assign(Source: TPersistent);
begin
  if (Source is TJamSearchOptions) then begin
    with Source as TJamSearchOptions do begin
      Self.CreationDateMax := CreationDateMax;
      Self.CreationDateMin := CreationDateMin;
      Self.AccessDateMax := AccessDateMax;
      Self.AccessDateMin := AccessDateMin;
      Self.LastWriteDateMax := LastWriteDateMax;
      Self.LastWriteDateMin := LastWriteDateMin;
      Self.RecursiveSearch := RecursiveSearch;
      Self.FilesOnly := FilesOnly;
      Self.MaxFileSize := MaxFileSize;
      Self.MinFileSize := MinFileSize;
      Self.Filter := Filter;
      Self.IncludeHidden := IncludeHidden;
    end;//with
  end//if
  else
    inherited;
end;

constructor TJamSearchOptions.Create(AOwner: TComponent);
begin
  Inherited create;
  RecursiveSearch := true;
  IncludeHidden := true;
  fMaxFileSize := -1;
  fMinFileSize := 0;
end;

destructor TJamSearchOptions.Destroy;
begin
  inherited;
end;

procedure TJamSearchOptions.SetAccessDateMax(const Value: TDateTime);
begin
  fAccessDateMax := Value;
  fAccessDateMax_FileTime := DateTimeToFileTime(fAccessDateMax);
end;

procedure TJamSearchOptions.SetAccessDateMin(const Value: TDateTime);
begin
  fAccessDateMin := Value;
  fAccessDateMin_FileTime := DateTimeToFileTime(fAccessDateMin);
end;

procedure TJamSearchOptions.SetCreationDateMax(const Value: TDateTime);
begin
  fCreationDateMax := Value;
  fCreationDateMax_FileTime := DateTimeToFileTime(fCreationDateMax);
end;

procedure TJamSearchOptions.SetCreationDateMin(const Value: TDateTime);
begin
  fCreationDateMin := Value;
  fCreationDateMin_FileTime := DateTimeToFileTime(fCreationDateMin);
end;

procedure TJamSearchOptions.SetFilesOnly(const Value: Boolean);
begin
  fFilesOnly := Value;
end;

procedure TJamSearchOptions.SetFilter(const Value: String);
begin
  if Value='' then
    fFilter := '*'
  else
    fFilter := Value;
  if (pos('*',fFilter)=0) and (pos('?',fFilter)=0) then
    fFilter := '*' + fFilter + '*';
end;

procedure TJamSearchOptions.SetIncludeHidden(const Value: Boolean);
begin
  fIncludeHidden := Value;
end;

procedure TJamSearchOptions.SetLastWriteDateMax(const Value: TDateTime);
begin
  fLastWriteDateMax := Value;
  fLastWriteDateMax_FileTime := DateTimeToFileTime(fLastWriteDateMax);
end;

procedure TJamSearchOptions.SetLastWriteDateMin(const Value: TDateTime);
begin
  fLastWriteDateMin := Value;
  fLastWriteDateMin_FileTime := DateTimeToFileTime(fLastWriteDateMin);
end;

procedure TJamSearchOptions.SetMaxFileSize(const Value: Int64);
begin
  fMaxFileSize := Value;
end;

procedure TJamSearchOptions.SetMinFileSize(const Value: Int64);
begin
  fMinFileSize := Value;
end;

procedure TJamSearchOptions.SetRecursiveSearch(const Value: Boolean);
begin
  fRecursiveSearch := Value;
end;

{ TJamFileSearchThread }

procedure TJamFileSearchThread.Add;
begin
  fJamFileList.Add(fTempPath);
end;

constructor TJamFileSearchThread.Create(aSearchOptions: TJamSearchOptions;
  aJamFileList: TJamFileList; const aInitialPath: TFileName);
begin
  inherited create(true);
  FreeOnTerminate := True;
  fSearchOptions := TJamSearchOptions.Create(nil);
  fSearchOptions.Assign(aSearchOptions);
  fInitialPath := aInitialPath;
  fJamFileList := aJamFileList;
end;

destructor TJamFileSearchThread.destroy;
begin
  fSearchOptions.Free;
  inherited;
end;

procedure TJamFileSearchThread.Execute;
begin
  Search(fInitialPath);
end;

procedure TJamFileSearchThread.Search(const Path: TFileName);
var Win32FindData: TWin32FindData;
    FindHandle: Cardinal;
    Int64FileSize : Int64;
begin
  FindHandle := FindFirstFile(PChar(Path+fSearchOptions.Filter), Win32FindData);
  Repeat
    if FindHandle=INVALID_HANDLE_VALUE then break;//no objects found
    //filters virtual folders . and ..
    if ((Win32FindData.cFileName[0]='.') AND (Win32FindData.cFileName[1] in ['.',#0])) then continue;
    //calculate the size of a file for an Int64 variable
    Int64FileSize := Win32FindData.nFileSizeLow + (Int64(Win32FindData.nFileSizeHigh)) * High(Win32FindData.nFileSizeLow);
    //check if the file is smaller than the minimum limit
    if (Int64FileSize < fSearchOptions.MinFileSize) then continue;
    //if the user assigns -1 to MaxFileSize, there will be no check for the upper file size limit
    if (fSearchOptions.MaxFileSize > -1) then
       //check if the file is larger than the maximum limit
       if (Int64FileSize > fSearchOptions.MaxFileSize) then continue;
    //check if the file is hidden and if the user wants to show the hidden files in the search results
    if (Win32FindData.dwFileAttributes AND FILE_ATTRIBUTE_HIDDEN) <> 0 then
      if not fSearchOptions.IncludeHidden then continue;
    //check the CretionDate if a date is assigned
    if (fSearchOptions.CreationDateMax > 1) AND (CompareFileTime(Win32FindData.ftCreationTime, fSearchOptions.CreationDateMax_FileTime) > 0) then continue;
    if (fSearchOptions.CreationDateMin > 1) AND (CompareFileTime(Win32FindData.ftCreationTime, fSearchOptions.CreationDateMin_FileTime) < 0) then continue;
    //check the AccessDate if a date is assigned
    if (fSearchOptions.AccessDateMax > 1) AND (CompareFileTime(Win32FindData.ftLastAccessTime, fSearchOptions.AccessDateMax_FileTime) > 0) then continue;
    if (fSearchOptions.AccessDateMin > 1) AND (CompareFileTime(Win32FindData.ftLastAccessTime, fSearchOptions.AccessDateMin_FileTime) < 0) then continue;
    //check the LastWriteDate if a date is assigned
    if (fSearchOptions.LastWriteDateMax > 1) AND (CompareFileTime(Win32FindData.ftLastWriteTime, fSearchOptions.LastWriteDateMax_FileTime) > 0) then continue;
    if (fSearchOptions.LastWriteDateMin > 1) AND (CompareFileTime(Win32FindData.ftLastWriteTime, fSearchOptions.LastWriteDateMin_FileTime) < 0) then continue;
    if fSearchOptions.FilesOnly AND ((Win32FindData.dwFileAttributes AND FILE_ATTRIBUTE_DIRECTORY) <> 0) then continue;
    fTempPath := Path+Win32FindData.cFileName;
    Synchronize(Add);
  Until not FindNextFile(FindHandle, Win32FindData);
  Windows.FindClose(FindHandle);

  //folders
  if fSearchOptions.RecursiveSearch then begin
    FindHandle := FindFirstFile(PChar(Path+'*'), Win32FindData);
    if FindHandle=INVALID_HANDLE_VALUE then exit;//no objects found
    Repeat
      //filters virtual folders . and ..
      if ((Win32FindData.cFileName[0]='.') AND (Win32FindData.cFileName[1] in ['.',#0])) then continue;
      //check if it is a directory
      if (Win32FindData.dwFileAttributes AND FILE_ATTRIBUTE_DIRECTORY) <> 0 then Search(Path+Win32FindData.cFileName+'\');
    Until not FindNextFile(FindHandle, Win32FindData);
    Windows.FindClose(FindHandle);
  end;//if Recursive

end;

{ TJamDropFiles }

constructor TJamDropFiles.Create(AOwner: TComponent);
begin
  inherited;
  fDroppedFiles := TStringList.Create;
  fEnabled := false;
  fControl := nil;
  fInitialized := false;
end;

destructor TJamDropFiles.Destroy;
begin
  if assigned(fDroppedFiles) then fDroppedFiles.Free;
  inherited;
end;

function TJamDropFiles.DragEnter(const DataObj: IDataObject; grfKeyState: Integer; pt: TPoint; var dwEffect: Integer): HRESULT;
var DropEffect: TJamDropEffect;
begin
  dwEffect := DROPEFFECT_NONE;
  DropEffect := dwEffect2JamDropEffect[dwEffect];
  // Save reference to IDataObject
  fDataObject := DataObj;
  //Extract file paths from IDataObject
  fDroppedFiles := GetFilenamesFromDataObject(fDataObject);
  if assigned(fOnDragEnter) then fOnDragEnter(Self, KeyDataToShiftState(grfKeyState), pt, DropEffect);
  dwEffect := JamDropEffect2dwEffect[DropEffect];
  Result := S_OK;
end;

function TJamDropFiles.DragLeave: HRESULT;
begin
  // remove reference to IDataObject
  fDataObject := nil;
  if assigned(fOnDragLeave) then fOnDragLeave(Self);
  Result := S_OK;
end;

function TJamDropFiles.DragOver(grfKeyState: Integer; pt: TPoint; var dwEffect: Integer): HRESULT;
var DropEffect: TJamDropEffect;
begin
  dwEffect := DROPEFFECT_COPY;
  DropEffect := dwEffect2JamDropEffect[dwEffect];
  try
    // now trigger delhi event
    if assigned(fOnDragOver) then fOnDragOver(Self, KeyDataToShiftState(grfKeyState), pt, DropEffect);
    dwEffect := JamDropEffect2dwEffect[DropEffect];
  except
    Result := E_UNEXPECTED;
    exit;
  end;
  Result := S_OK;
end;

function TJamDropFiles.Drop(const dataObj: IDataObject; grfKeyState: Integer; pt: TPoint; var dwEffect: Integer): HRESULT;
var DropEffect: TJamDropEffect;
begin
  dwEffect := DROPEFFECT_NONE;
  DropEffect := dwEffect2JamDropEffect[dwEffect];
  try
    // now trigger delhi event
    if assigned(fOnDrop) then fOnDrop(Self, KeyDataToShiftState(grfKeyState), pt, DropEffect);
    dwEffect := JamDropEffect2dwEffect[DropEffect];
  except
    Result := E_UNEXPECTED;
    exit;
  end;
  Result := S_OK;
end;

procedure TJamDropFiles.RegisterControlForDragDrop;
var DropTarget: IDropTarget;
begin
  if not assigned(fControl) then exit;
  DropTarget := Self;
  if csDesigning in ComponentState then exit;
  if fEnabled then begin
    if not (RegisterDragDrop(Self.fControl.Handle, DropTarget) = S_OK) then
      fEnabled := False
    else
      fInitialized := true;
  end else begin
    RevokeDragDrop(Self.fControl.Handle);
    fInitialized := false;
  end;//else
  {if fEnabled then
    Control.DragMode := dmAutomatic
  else
    Control.DragMode := dmManual;}
end;

procedure TJamDropFiles.SetControl(const Value: TWinControl);
begin
  //if assign new control during runtime, revoke old control first before register new one
  if fEnabled and assigned(fControl) then begin
   RevokeDragDrop(Self.fControl.Handle);
   fInitialized := false;
  end;//if
  fControl := Value;
  if not fInitialized then RegisterControlForDragDrop;
end;

procedure TJamDropFiles.SetEnabled(const Value: Boolean);
begin
  fEnabled := Value;
  RegisterControlForDragDrop;
end;


end.
