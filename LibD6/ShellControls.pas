unit ShellControls;

interface

{$I VER.INC}
{$BOOLEVAL OFF}
{$ifdef _VCL_7_UP}
  {$WARN UNSAFE_TYPE OFF}
  {$WARN UNSAFE_CODE OFF}
  {$WARN UNSAFE_CAST OFF}
  {$WARN SYMBOL_PLATFORM OFF}
  {$WARN UNIT_PLATFORM OFF}
{$endif}

uses
  Windows, Messages, Forms, Classes, Graphics, Controls, ExtCtrls,
  StdCtrls, ShellBrowser, ComCtrls, ShellApi, ShlObj, CommCtrl, ComObj,
  ShellLink, JamSelectionList, ActiveX, Menus, SysUtils, ImgList,
  JamControls, {$ifdef WIN32} Shell_Win32 {$else} Shell_DotNet {$endif}
  {$IFDEF _VCL_7_UP}, Themes{$ENDIF};

{$IFDEF BCB}
  {$ObjExportAll On}
{$ELSE}
  type TOwnerDrawState = StdCtrls.TOwnerDrawState;
{$ENDIF}

// To work around a C++ Builder bug:
{$HPPEMIT 'typedef IDropTarget *_di_IDropTarget;' }

type
  // For use in the shell controls and TJamShellLink
  TJamShellOperation = (sopCopy, sopMove, sopDrag, sopDrop, sopCut, sopPaste, sopDelete, sopRemove, sopAdd, sopRename);
  TJamShellOperations = set of TJamShellOperation;
  TOnOperation = procedure(Sender: TObject; Operation: TJamShellOperations; Files: TStrings; Destination: String) of object;

  // Some option that are used to define if certain elements are visible or not
  TJamShellShowOptions = set of (soShowNethood, soShowRecycleBin, soShowErrorMessages, soShowHidden, soShowFiles, soShowContextMenuOnTop, soColorCompressed, soColorEncrypted, soNoFillOnStartup);

type
  TJamComboItem = class (TObject)
    Caption    : String;
    DisplayName: String;
    Indent     : Integer;
    IconNumber : Integer;
    IsDrive    : Boolean;
    Persistent : Boolean;
    PIDL       : PItemIdList;
  end;

  TJamShellCombo = class(TCustomComboBox, IJamShellControl)
  private
    FInitialized  : Boolean;
    FShellLink    : TJamShellLink;
    FShellBrowser : TShellBrowser;
    FImageList    : TJamSystemImageList;
    fIndentPixels : Integer;
    fEditField    : TEdit;
    FShowFullPath: Boolean;
    fShowContextMenu: Boolean;
    fShowOptions  : TJamShellShowOptions;
    fText: TCaption;
    FNotDrawingInComboboxEdit : Boolean;// odComboBoxEsit is not part of TOwnberDrawTate in VCL4, so we have to introduce this provate variable and get the information directly from the Windows message
    procedure CNDrawItem(var Message: TWMDrawItem); message CN_DRAWITEM;
    procedure WMRButtonDown(var Message: TWMRButtonDown); message WM_CONTEXTMENU;
    procedure SetEditable(const Value: Boolean);
    function GetEditable: Boolean;
    procedure EditFieldKeyPress(Sender: TObject;var Key: Char);
    procedure EditFieldKeyUp(Sender: TObject; var Key: Word;  Shift: TShiftState);
    procedure SetShowFullPath(const Value: Boolean);
    procedure SetText(const Value: TCaption);
    function GetText: TCaption;

  protected
    procedure Loaded; override;
    procedure CreateWnd; override;
    procedure DestroyWnd; override;
    procedure Initialize;
    procedure Notification(AComponent: TComponent; operation: TOperation); override;
    procedure DeleteNonPersistentFolders(fromIndex: Integer);
    procedure Delete(Index: Integer);
    procedure AddPathToCombo(path: string);
    procedure AddIdListToCombo(absIdList: PItemIdList);
    procedure JamSetItemIndex(newValue: Integer);
    function  JamGetItemIndex: Integer;
    procedure SelectPidl(FolderPIDL: PItemIdList);
    procedure Change; override;
    procedure CNCommand(var Message: TWMCommand); message CN_COMMAND;
    procedure AddToComboList(aIndex, aIndent: Integer);
    procedure PathChanged(pidl: PItemIdList);
    procedure FileChanged(FolderPIDL: PItemIdList; FilePIDL: PItemIdList);
    procedure SmartRefresh;
    function  GoUp: Boolean;
    procedure DrawItem(aIndex: Integer; aRect: TRect; aState: TOwnerDrawState); override;
    procedure SetShowOptions(aValue: TJamShellShowOptions);
    function  GetShellLink: TJamShellLink;
    procedure SetShellLink(newValue: TJamShellLink);
    function  GetSelectedFolder: TFilename;
    procedure SetSelectedFolder(const aPath: TFilename);
    procedure SetFileSystemOnly(aValue: Boolean);
    function  GetFileSystemOnly: Boolean;
    function  GetVersion: String;
    procedure SetVersion(const s: String);
    procedure DropDown; override;
    procedure Resize; override;
    procedure AdjustEditFieldSize;

  public
    // Constructor of the JamShellCombo
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Refresh;
    procedure InsertItem(aIndex: Integer; aCaption: String; aDisplayName: String; aIconNumber: Integer; aIndent: Integer; PIDL: Pointer; Persistent: boolean);
    procedure AddShellItem(aCaption: String; aDisplayName: String; aIconNumber: Integer; aIndent: Integer; PIDL: Pointer; Persistent: boolean);
    procedure AddFolder(Path: String; Indent: Integer; Persistent: boolean);
    property  SelectedFolder: TFilename read GetSelectedFolder write SetSelectedFolder;
    property  Font;

  published
    property ItemIndex read JamGetItemIndex write JamSetItemIndex;
    property ShellLink: TJamShellLink read GetShellLink write SetShellLink;
    property FileSystemOnly: Boolean read GetFileSystemOnly write SetFileSystemOnly default False;
    property ShowContextMenu: Boolean read fShowContextMenu write fShowContextMenu;
    property ShowOptions: TJamShellShowOptions read fShowOptions write SetShowOptions;
    // Version information for this component
    property Version: String read GetVersion write SetVersion stored false;
    property Align;
    property Color;
    property Ctl3D;
    property DragMode;
    property DragCursor;
    property DropDownCount;
    property Enabled;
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
    property TabOrder;
    property TabStop;
    property Text: TCaption read GetText write SetText;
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
    property OnKeyUp;
    property OnStartDrag;
    property Editable: Boolean read GetEditable write SetEditable;
    property ShowFullPath: Boolean read FShowFullPath write SetShowFullPath;
    property DragKind;
    property Anchors;
{$ifdef _VCL_6_UP}
    property OnCloseUp;
    property BevelEdges;
    property BevelInner;
    property BevelKind;
    property BevelOuter;
    property Constraints;
    property AutoComplete;
{$endif}
  end;//TJamShellCombo

  TOnAddItem = procedure(Item: TListItem; var CanAdd: Boolean) of object;
  TOnCheckStateChanged = procedure(sender: TObject; ItemIndex: Integer; Path: TFilename; CheckState: TJamSelectionState) of object;
  TOnBeforeShellDropEvent = procedure(sender: TObject; DropTarget: TObject; DroppedFiles: TStrings; var ExecuteDrop: Boolean) of object;

  TJamShellListItem = class (TObject)
    RelativePIDL       : PItemIdList;
    Data               : Pointer;
    Tag                : Integer;
    IsParentFolderItem : Boolean;
    IsCompressed       : Boolean;
    IsEncrypted        : Boolean;
  end;

  TJamShellList = class(TCustomListView, IDropTarget, IDropSource, IJAmShellControl)
  private
    FInitialized     : Boolean;
    fDataObj         : IDataObject;
    fDropTarget      : IDropTarget;
    fDropTarget2     : IDropTarget;
    fDropItem        : TListItem;
    fDragButton      : Integer;
    fDropButton      : Integer;
    fShellBrowser    : TShellBrowser;
    fOnCreateColumns : TNotifyEvent;
    fOnAddItem       : TOnAddItem;
    fOnPopulated     : TNotifyEvent;
    fOnOperation     : TOnOperation;
    FShellLink       : TJamShellLink;
    fAvailableColCount: Integer;  // Number os columns available from shell
    fNumColumns      : Integer;   // Number of system columns actually shown. This value is saveed in order to not overwrite user added columns
    fDetails         : Boolean;
    fShowFolders     : Boolean;
    fShowOptions     : TJamShellShowOptions;
    fSortColumn      : Integer;
    fReverseOrder    : Boolean;
    ColumnWidth      : Array [0..255] of Integer;
    ShellColumnNumber: Array [0..255] of Integer;
    FileSystemFolder : Boolean;
    fContextMenu     : Boolean;
    fOleDragDrop     : Boolean;
    fIgnoreChanges   : Boolean;
    fLargeSystemImageList: TJamSystemImageList;
    fSmallSystemImageList: TJamSystemImageList;
    fSelectedList    : TStringList;
    fShowParentFolder: Boolean;
    fLastAutoScroll  : DWord;
    fUpdateTimer     : TTimer;
    fBackgroundPopupMenu: TPopupMenu;
    fCreateLinkOnDrop: Boolean;
    fThumbNailImages : TImageList;
    fThumbnails      : Boolean;
    fUpArrow, fDownArrow: TBitmap;
    fShellChangeNotifier: TJAmShellChangeNotifier;
    fInitialPath     : TFilename;
    FHeaderInstance  : Pointer; // Used to get messages when the header size changes
    FDefHeaderProc: Pointer;
    FHeaderHandle: HWND;
    fOnCheckStateChanged: TOnCheckStateChanged;
    fOnBeforeShellDrop: TOnBeforeShellDropEvent;
    fCheckBoxes       : Boolean;
    //---------
    procedure WMRButtonUp(var Message: TWMRButtonUp); message {$ifdef _VCL_5_UP} WM_CONTEXTMENU {$else} WM_RBUTTONUP {$endif};
    procedure WMInitMenuPopup(var Message: TMessage); message WM_INITMENUPOPUP;
    procedure WMMeasureItem(var Message: TMessage); message WM_MEASUREITEM;
    procedure WMDrawItem(var Message: TMessage); message WM_DRAWITEM;
    procedure WMCaptureChanged(var Message: TMessage); message WM_CAPTURECHANGED;
    procedure WMParentNotify(var Message: TWMParentNotify); message WM_PARENTNOTIFY;
    procedure HandleRenameEvent(Sender: TObject);
    procedure CNNotify(var Message: TWMNotify); message CN_NOTIFY;
    procedure SetColumnBitmap(Index: Integer; ReverseOrder: Boolean);
    procedure HeaderWndProc(var Message: TMessage);
    procedure UpdateColumnBitmap;
    procedure SetThumbnailHeight(const Value: integer);
    function  GetThumbnailHeight: integer;
    procedure SetThumbnailWidth(const Value: integer);
    function  GetThumbnailWidth: integer;

  protected
    procedure Notification(AComponent: TComponent; operation: TOperation); override;
    procedure CreateWnd; override;
    procedure DestroyWnd; override;
    procedure Loaded; override;
    procedure PathChanged(FolderPIDL: PItemIdList);
    procedure FileChanged(FolderPIDL: PItemIdList; FilePIDL: PItemIdList);
    procedure MouseDown( aButton: TMouseButton;  aShift: TShiftState;  x, y: Integer ); override;
    procedure Change(Item: TListItem; Change: Integer); override;
    procedure CompleteItemDetails(Item: TListItem);
    function  PrepareMultiObjects: Boolean;
    procedure InformPathChanged;
    procedure SetPath(aPath: String);
    function  GetPath: String;
    procedure ThumbNailThreadDone(Sender: TObject);
    procedure AddShellItem(Details: Boolean);
    procedure AddParentFolderItem(Caption: String);
    procedure Delete(Item: TListItem); override;
    procedure SetFileSystemOnly(aValue: Boolean);
    function  GetFileSystemOnly: Boolean;
    procedure SetFolderIdList(IdList: PItemIdList);
    function  GetFolderIdList: PItemIdList;
    function  IndexOfPIDL(pidl: PItemIDList): Integer;
    function  ItemOfPIDL(pidl: PItemIDList): TListItem;
    procedure TimerChange(Sender: TObject);// This method is called by a timer and initiates updating
    procedure ChangeNotification(Sender: TObject; Event: TNotificationEvent; path1, path2: String);//This method is called when a change has occured in the current folder
    function  CanEdit(Item: TListItem): Boolean; override;
    procedure Edit(const Item: TLVItem); override;
    procedure Operation(op: TJamShellOperations; files: TStrings; Destination: String);
    procedure KeyDown( var key: Word;  aShiftState: TShiftState ); override;
    procedure KeyPress( var key: Char ); override;
    procedure InitShellColumns;
    procedure ColClick(Column: TListColumn); override;
    procedure Resort;
    function  GetShellLink: TJamShellLink;
    procedure SetShellLink(newValue: TJamShellLink);
    procedure SetDetails(aDetails: Boolean);
    procedure SetSortColumn(col: Integer);
    procedure SetReverseSortOrder(reverse: Boolean);
    procedure SetShowOptions(aValue: TJamShellShowOptions);
    procedure SetShowFolders(val: Boolean);
    procedure SetThumbnails(aValue: Boolean);
    procedure SetShowParentFolder(val: Boolean);
    procedure SetFilter(const Pattern: String);
    function  GetFilter: String;
    procedure FileChange(Sender: TObject);
    procedure SetSpecialFolder(folder: TJamShellFolder);
    function  GetSpecialFolder: TJamShellfolder;
    procedure SetOleDragDrop(val: Boolean);
    procedure BeginOleDrag(aButton: TMouseButton);
    function  GetSelectedFiles: TStringList;
    function  ShowBackgroundMenu(p: TPoint): Boolean;
    function  GetOnContextMenuSelect: TOnContextMenuSelectEvent;
    procedure SetOnContextMenuSelect(anEvent: TOnContextMenuSelectEvent);
    procedure SelectedListChange(Sender: TObject);
    procedure SelectPIDL(pidl: PITemIdList);
    function  GetViewStyle2: TViewStyle;
    procedure SetViewStyle2(Value: TViewStyle);
    function  GetVersion: String;
    procedure SetVersion(const s: String);
    function  GetDropTarget(item: TListItem): IDropTarget;
    procedure SetCheckBoxes2(Value : boolean);
    {$IFDEF _VCL_5_UP}
    procedure CMHintShow(var Message: TMessage); message CM_HINTSHOW;
    {$ENDIF}
    // IDropTarget methods
    function DragEnter(const DataObj: IDataObject; grfKeyState: Longint;
      pt: TPoint; var dwEffect: Longint): HRESULT; StdCall;
    function DragOver(grfKeyState: Longint; pt: TPoint; var dwEffect: Longint): HRESULT; reintroduce; stdcall;
    function DragLeave: HRESULT; StdCall;
    function Drop(const dataObj: IDataObject; grfKeyState: Longint; pt: TPoint;
      var dwEffect: Longint): HRESULT; StdCall;
    // IDropSource methods
    function QueryContinueDrag(fEscapePressed: Bool;  grfKeyState: Longint): HResult; virtual; stdcall;
    function GiveFeedback(dwEffect: Longint): HResult; virtual; stdcall;
    function IsCustomDrawn(Target: TCustomDrawTarget; Stage: TCustomDrawStage): Boolean; {$ifdef _VCL_6_UP} override; {$endif}
    function CustomDrawItem(Item: TListItem; State: TCustomDrawState;
      Stage: TCustomDrawStage): Boolean; override;

  public
    // Constructor of the JamShellList
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Refresh;
    function  GoUp: Boolean;
    function  CreateDir(Name: TFilename; EditMode: Boolean): Boolean;
    function  InvokeCommandOnSelected(Command: String): Boolean;
    function  InvokeCommandOnFolder(Command: String): Boolean;
    function  ShowContextMenu(p: TPoint): String;
    // Returns the full file system path of the given TListItem
    function  GetFullPath(item: TListItem): String;
    // Returns if the given TListITem is a special folder like the Control Panel
    function IsSpecialObject(item: TListItem): TJAmShellFolder;
    //get selection state of ListItem with index i
    function  GetItemSelectionState(i: Integer): TJamSelectionState;
    function  SelectedFilesSize: Int64;
    // ItemIdList of the current Folder
    property  FolderIdList: PItemIdList read GetFolderIdList write SetFolderIdList;
    property  SortColumn: Integer read fSortColumn write SetSortColumn;
    property  ReverseSortOrder: Boolean read fReverseOrder write SetReverseSortOrder;
    property  SelectedFiles: TStringList read GetSelectedFiles;
    property  Items;
    procedure SmartRefresh;
    property  Font;
    property  Columns;
    property  SmallImages;
    property  LargeImages;
    property  StateImages;
    procedure SelectAll;{$ifdef _VCL_6_UP}override;{$endif}


  published
    property Details: Boolean read fDetails write SetDetails default True;
    property FileSystemOnly: Boolean read GetFileSystemOnly write SetFileSystemOnly default False;
    property Filter: String read GetFilter write SetFilter;
    property Path: String read GetPath write SetPath;
    property SpecialFolder: TJamShellFolder read GetSpecialFolder write SetSpecialFolder;
    property ShellLink: TJamShellLink read GetShellLink write SetShellLink;
    property OleDragDrop: Boolean read fOLEDragDrop write SetOleDragDrop;
    property ShellContextMenu: Boolean read fContextMenu write fContextMenu;
    property BackgroundPopupMenu: TPopupMenu read fBackgroundPopupMenu write fBackgroundPopupMenu;
    property ShowFolders: Boolean read fShowFolders write SetShowFolders default True;
    property ShowParentFolder: Boolean read fShowParentFolder write SetShowParentFolder default False;
    property ShowOptions: TJamShellShowOptions read fShowOptions write SetShowOptions;
    property Thumbnails: Boolean read fThumbnails write SetThumbnails default False;
    property ViewStyle: TViewStyle read GetViewStyle2 write SetViewStyle2;// We need to do this, because under Delphi 4/5 SetViewStyle is private and not protected
    property CreateLinkOnDrop: Boolean read fCreateLinkOnDrop write fCreateLinkOnDrop default False;
    property Checkboxes: Boolean read fCheckBoxes write SetCheckBoxes2 default False; //overwrite checkboxes property
    property ThumbnailHeight: integer read GetThumbnailHeight write SetThumbnailHeight;
    property ThumbnailWidth: integer read GetThumbnailWidth write SetThumbnailWidth;
    property OnAddItem: TOnAddItem read fOnAddItem write fOnAddItem;
    property OnPopulated: TNotifyEvent read fOnPopulated write fOnPopulated;
    property OnCreateColumns: TNotifyEvent read fOnCreateColumns write fOnCreateColumns;
    property OnOperation: TOnOperation read fOnOperation write fOnOperation;
    property OnContextMenuSelect: TOnContextMenuSelectEvent read GetOnContextMenuSelect write SetOnContextMenuSelect;
    property OnCheckStateChanged: TOnCheckStateChanged read fOnCheckStateChanged write fOnCheckStateChanged;
    property OnBeforeShellDrop: TOnBeforeShellDropEvent read fOnBeforeShellDrop write fOnBeforeShellDrop;
    property Version: String read GetVersion write SetVersion stored false;
    //------------------------------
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
    property MultiSelect default True;
    property ParentColor;
    property ParentFont;
    property ParentCtl3D;
    property ParentShowHint;
    property PopupMenu;
    property ReadOnly;
    property RowSelect;
    property ShowHint;
    property ShowColumnHeaders;
    property TabOrder;
    property TabStop;
//    property ViewStyle default vsReport;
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
    property HotTrackStyles;
    property OnAdvancedCustomDraw;
    property OnAdvancedCustomDrawItem;
    property OnAdvancedCustomDrawSubItem;
    property OnContextPopup;
    property OnColumnDragged;
    property OnInfoTip;
{$endif}
  end;//TJamShellList

  TJamShellTreeItem = class (TObject)
    RelativePIDL       : Pointer;
    AbsolutePIDL       : Pointer;
    Tag                : Integer;
    Data               : Pointer;
    ParentShellFolder  : IShellFolder;
    IsFolder           : Boolean;
    ShellFolder        : IShellFolder; //used for root node only
    IsCompressed       : Boolean;
    IsEncrypted        : Boolean;
  end;

  TOnAddNode = procedure(Node: TTreeNode; Path: String; var CanAdd: Boolean) of object;
  TOnUpdatedFolder = procedure(Sender: TObject; Node: TTreeNode) of object;
  TTVEditCanceled = procedure(Sender: TObject; Node: TTreeNode) of object;

  TGotoFolderIdAction = (gaSelect, gaRefresh, gaRefreshParent, gaDelete);

  TJamShellTree = class(TCustomTreeView, IDropTarget, IDropSource, IJamShellControl)
  private
    fInitialized  : Boolean;
    fAllowExpand  : Boolean;
    fShellBrowser : TShellBrowser;
    fShellLink    : TJamShellLink;
    fRootedAt     : TJamShellFolder;
    fOnAddFolder  : TOnAddNode;
    fOnUpdatedFolder : TOnUpdatedFolder;
    fOnOperation  : TOnOperation;
    fIsExpanding  : Boolean;
    fRootedAtFileSystemFolder: String;
    fOleDragDrop     : Boolean;
    fDataObj         : IDataObject;
    fContextMenu     : Boolean;
    fShowOptions     : TJamShellShowOptions;
    fDropTarget2     : IDropTarget;
    fDropItem        : TTreeNode;
    fDragNode        : TTreeNode;
    fDragButton      : Integer;
    fDropButton      : Integer;
    fOldDragEffect   : LongInt;
    fLastAutoScroll  : Dword;
    fAutoExpand      : Dword;
    fCreateLinkOnDrop: Boolean;
    fMultipleRoots   : Boolean;
    fInitialPath     : TFilename;
    fInitialFolder   : TJAmShellFolder;
    fExpandOnSelected: Boolean;
    fHistory         : TPidlHistory;
    fIsMoving        : Boolean;
    fCheckBoxes      : Boolean;
    fOnCheckStateChanged: TOnCheckStateChanged;
    fShellChangeNotifier: TJAmShellChangeNotifier;
    fOnBeforeShellDrop: TOnBeforeShellDropEvent;
    fOnEditCanceled : TTVEditCanceled;
    procedure WMRButtonUp(var Message: TWMRButtonUp); message {$ifdef _VCL_5_UP} WM_CONTEXTMENU {$else} WM_RBUTTONUP {$endif};
    procedure WMLButtonDown(var Message: TWMRButtonUp); message WM_LBUTTONDOWN;
    procedure WMInitMenuPopup(var Message: TMessage); message WM_INITMENUPOPUP;
    procedure WMMeasureItem(var Message: TMessage); message WM_MEASUREITEM;
    procedure WMDrawItem(var Message: TMessage); message WM_DRAWITEM;
    procedure CNNotify(var Message: TWMNotify); message CN_NOTIFY;
    procedure CompleteItemDetails(Node: TTreeNode);
    function AddItem(Parent: TTreeNode): TTreeNode;
    procedure HandleRenameEvent(Sender: TObject);
    function GetSelectedItemIdList: PITemIdList;
    procedure SetSelectedItemIdList(const Value: PITemIdList);
    //set parent nodes recursively
    procedure SetParentNodeSelectionState(const node : TTreeNode);
    //set child nodes
    procedure SetChildNodeSelectionState(const node : TTreeNode);
    //-----

  protected
    procedure Notification(AComponent: TComponent; operation: TOperation); override;
    procedure CreateWnd; override;
    procedure Loaded; override;
    procedure DestroyWnd; override;
    procedure TimerChange(Sender: TObject);
    function  CanExpand(aNode: TTreeNode): Boolean; override;
    procedure Expand(aNode: TTreeNode); override;
    procedure MouseDown(aButton: TMouseButton;  aShift: TShiftState;  x, y: Integer); override;
    procedure Delete(aNode: TTreeNode); override;
    function  GetShellLink: TJamShellLink;
    procedure SetShellLink(newValue: TJamShellLink);
    procedure SetRootedAt(Root: TJamShellFolder);
    function  CanChange(Node: TTreeNode): Boolean; override;
    procedure Change(Node: TTreeNode); override;
    procedure PathChanged(FolderPIDL: PItemIdList);
    procedure FileChanged(FolderPIDL: PItemIdList; FilePIDL: PItemIdList);
    procedure SelectAll;
    procedure InformPathChanged(Node: TTreeNode);
    function  GotoFolderIdList(const ItemIdList: PItemIdList; Action: TGotoFolderIdAction = gaSelect): Boolean;
    function  GetRootNode(const node: TTreeNode): TTreeNode;
    function  GetSelectedFolder: String;
    procedure SetSelectedFolder(aPath: String);
    function  CanEdit(Node: TTreeNode): Boolean; override;
    procedure Edit(const Item: TTVItem); override;
    procedure Operation(op: TJamShellOperations; Folders: TStrings; Destination: String);
    procedure KeyDown( var key: Word;  aShiftState: TShiftState ); override;
    procedure KeyPress( var key: Char ); override;
    procedure SetSpecialFolder(folder: TJamShellFolder);
    function  GetSpecialFolder: TJamShellfolder;
    procedure SetRootedAtFileSystemFolder(aPath: String);
    procedure SetShowOptions(aValue: TJamShellShowOptions);
    procedure SetFileSystemOnly(aValue: Boolean);
    function  GetFileSystemOnly: Boolean;
    function  GetOnContextMenuSelect: TOnContextMenuSelectEvent;
    procedure SetOnContextMenuSelect(anEvent: TOnContextMenuSelectEvent);
    procedure SetFilter(Pattern: String);
    function  GetFilter: String;
    function  GetVersion: String;
    procedure SetMultipleRoots(aValue: Boolean);
    procedure SetVersion(s: String);                         
    procedure SetOleDragDrop(val: Boolean);
    procedure BeginOleDrag(aButton: TMouseButton);
    procedure ChangeNotification(Sender: TObject; Event: TNotificationEvent; pidl1, pidl2: PItemIdList);
    procedure SetCheckBoxes(value : Boolean);
    // IDropTarget methods
    function DragEnter(const DataObj: IDataObject; grfKeyState: Longint;
      pt: TPoint; var dwEffect: Longint): HRESULT; StdCall;
    function DragOver(grfKeyState: Longint; pt: TPoint; var dwEffect: Longint): HRESULT; reintroduce; StdCall;
    function DragLeave: HRESULT; StdCall;
    function Drop(const dataObj: IDataObject; grfKeyState: Longint; pt: TPoint;
      var dwEffect: Longint): HRESULT; StdCall;
    // IDropSource methods
    function QueryContinueDrag(fEscapePressed: Bool;  grfKeyState: Longint): HResult; virtual; stdcall;
    function GiveFeedback(dwEffect: Longint): HResult; virtual; stdcall;
    function IsCustomDrawn(Target: TCustomDrawTarget; Stage: TCustomDrawStage): Boolean; {$ifdef _VCL_6_UP} override; {$endif}
    function CustomDrawItem(Node: TTreeNode; State: TCustomDrawState;
      Stage: TCustomDrawStage {$ifdef _VCL_5_UP} ; var PaintImages: Boolean {$endif} ): Boolean; override;

  public
    // Constructor of the JamShellTree
    constructor Create(AOwner: TComponent); override;
    destructor  Destroy; override;
    function  InvokeCommandOnSelected(Command: String): Boolean;
    function  GoUp: Boolean;
    procedure Refresh;
    procedure SmartRefresh;
    function  GetFullPath(node: TTreeNode): String;
    procedure CreateDir(path: String; foldername: String; editmode: Boolean);
    procedure RefreshNode(Node: TTreeNode; Recursive: Boolean);
    function  ShowContextMenu(p: TPoint): String;
    property  SelectedItemIdList: PITemIdList read GetSelectedItemIdList write SetSelectedItemIdList;
    property  MultipleRoots: Boolean read fMultipleRoots write fMultipleRoots default False;
    property  Items;
    property  Images;
    property  StateImages;
    property  Font;
    property  ChangeDelay;
    procedure Move(Delta: integer);
    function  IsMovePossible(Delta: integer): Boolean;
    function  GetItemSelectionState(index : Integer): TJamSelectionState; //get state of the item

  published
    // Published properties and events
    property ShellLink: TJamShellLink read GetShellLink write SetShellLink;
    property RootedAt: TJamShellFolder read fRootedAt write SetRootedAt;
    property RootedAtFileSystemFolder: String read fRootedAtFileSystemFolder write SetRootedAtFileSystemFolder;
    property SelectedFolder: String read GetSelectedFolder write SetSelectedFolder;
    property SpecialFolder: TJamShellFolder read GetSpecialFolder write SetSpecialFolder;
    property OleDragDrop: Boolean read fOLEDragDrop write SetOleDragDrop;
    property ShellContextMenu: Boolean read fContextMenu write fContextMenu;
    property ShowOptions: TJamShellShowOptions read fShowOptions write SetShowOptions;
    property FileSystemOnly: Boolean read GetFileSystemOnly write SetFileSystemOnly default False;
    property ExpandOnSelected: Boolean read fExpandOnSelected write fExpandOnSelected default False;
    property Filter: String read GetFilter write SetFilter;
    property CheckBoxes : boolean read FCheckBoxes write SetCheckBoxes default False;
    property CreateLinkOnDrop: Boolean read fCreateLinkOnDrop write fCreateLinkOnDrop default False;
    property Version: String read GetVersion write SetVersion stored false;
    property OnAddFolder: TOnAddNode read fOnAddFolder write fOnAddFolder;
    property OnUpdatedFolder: TOnUpdatedFolder read fOnUpdatedFolder write fOnUpdatedFolder;
    property OnOperation: TOnOperation read fOnOperation write fOnOperation;
    property OnContextMenuSelect: TOnContextMenuSelectEvent read GetOnContextMenuSelect write SetOnContextMenuSelect;
    property OnCheckStateChanged: TOnCheckStateChanged read fOnCheckStateChanged write fOnCheckStateChanged;
    property OnBeforeShellDrop: TOnBeforeShellDropEvent read fOnBeforeShellDrop write fOnBeforeShellDrop;
    property OnEditCanceled : TTVEditCanceled read fOnEditCanceled write fOnEditCanceled;
    property ShowButtons;
    property BorderStyle;
    property DragCursor;
    property DoubleBuffered;
    property ShowLines;
    property ShowRoot default False;
    property ReadOnly;
    property DragMode;
    property HideSelection;
    property Indent;
    property OnEditing;
    property OnEdited;
    property OnExpanding;
    property OnExpanded;
    property OnCollapsing;
    property OnCompare;
    property OnCollapsed;
    property OnChanging;
    property OnChange;
    property OnDeletion;
    property OnGetImageIndex;
    property OnGetSelectedIndex;
    property Align;
    property Enabled;
    property Color;
    property ParentColor default False;
    property ParentCtl3D;
    property Ctl3D;
    property TabOrder;
    property TabStop default True;
    property Visible;
    property OnClick;
    property OnEnter;
    property OnExit;
    property OnDragDrop;
    property OnDragOver;
    property OnStartDrag;
    property OnEndDrag;
    property OnMouseDown;
    property OnMouseMove;
    property OnMouseUp;
    property OnDblClick;
    property OnKeyDown;
    property OnKeyPress;
    property OnKeyUp;
    property PopupMenu;
    property ParentFont;
    property ParentShowHint;
    property ShowHint;
    property DragKind;
    property Anchors;
    property HotTrack;
    property RightClickSelect;
    property OnStartDock;
    property OnEndDock;
    property OnCustomDraw;
    property OnCustomDrawItem;
  end;//TJamShellTree

  TJamSelectionStateImageList = class(TCustomImageList)
  protected
    function GetCheckBoxBitmap(Checked, Hot, Greyed : boolean; BgColor : TColor): TBitmap;
  public
    constructor Create(aOwner: TComponent); override;
  end;

procedure Register;

var AUTOSCROLL_DELAY_MS    : DWord   = 100;
    AUTOSCROLL_THRESHOLD_X : Integer = 25;
    AUTOSCROLL_THRESHOLD_Y : Integer = 20;
    AUTOEXPAND_DELAY_MS    : DWord   = 2000;


implementation

uses ShellStrings, Dialogs, ClipBrd, Math
{$ifndef _VCL_6_UP} ,FileCtrl {$endif};

const DRAGFLAGS = SFGAO_CANCOPY or SFGAO_CANMOVE or SFGAO_CANLINK;

procedure Register;
begin
  RegisterComponents('JAM Software', [TJamShellCombo,TJamShellList,TJamShellTree]);
end;

function GetOwnerDrawState(itemState: UINT): TOwnerDrawState;
begin
{$ifdef _VCL_5_UP}
  Result := TOwnerDrawState(LongRec(itemState).Lo);
{$else}
  Result := TOwnerDrawState(WordRec(LongRec(itemState).Lo).Lo);
{$endif}
end;

procedure CheckAutoScroll(control: TWinControl; pt: TPoint);

  procedure PerformScroll(code, direction: Integer );
  const _scrollbars: array[SB_HORZ .. SB_VERT] of Integer = (WM_HSCROLL, WM_VSCROLL);
  var info: TScrollInfo;
  begin
    ZeroMemory(@info, Sizeof(info));
    info.cbSize := Sizeof(TScrollInfo);
    info.fMask := SIF_ALL;
    Windows.GetScrollInfo(control.Handle, code, info);
    if (info.nMax - info.nMin - Integer(info.nPage)) > 0 then
      control.Perform(_scrollbars[code], direction, 0 );
  end;//PerformScroll

begin
  if (pt.x < AUTOSCROLL_THRESHOLD_X) then
    PerformScroll(SB_HORZ, SB_LINEUP)
  else if (pt.x > control.ClientRect.right - AUTOSCROLL_THRESHOLD_X) then
    PerformScroll(SB_HORZ, SB_LINEDOWN);
  if (pt.y < AUTOSCROLL_THRESHOLD_Y) then
    PerformScroll(SB_VERT, SB_LINEUP )
  else if (pt.y > control.ClientRect.bottom - AUTOSCROLL_THRESHOLD_Y) then
    PerformScroll(SB_VERT, SB_LINEDOWN);
end;//CheckAutoScroll

//loads a bitmap from a resource and makes it transparent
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

// Returns True, if this object should be visible according the ShowOption, False otherwise
function ShowObjectAccordingShowOptions(ShellBrowser: TShellBrowser; const ShowOptions: TJamShellShowOptions): Boolean;
begin
  Result := False;
  if not (soShowHidden in ShowOptions) and ShellBrowser.IsHidden then exit;
  if not (soShowNethood in ShowOptions) and (ShellBrowser.IsSpecialObject in [SF_NETWORK,SF_NETHOOD]) then exit;
  if not (soShowRecycleBin in ShowOptions) and ((ShellBrowser.IsSpecialObject in [SF_BITBUCKET]) or ( (CompareText(Copy(ShellBrowser.Objectname,1,6), 'RECYCL')=0) and ShellBrowser.IsHidden) ) then exit;
  if not (soShowFiles in ShowOptions) and not ShellBrowser.IsFolder then exit;
  Result := True;
end;//ShowNodeAccordingShowOptions

{ TJamShellCombo }

procedure TJamShellCombo.PathChanged(pidl: PItemIdList);
begin
  SelectPidl(pidl);
end;//JamPathChanged

procedure TJamShellCombo.FileChanged(FolderPIDL: PItemIdList; FilePIDL: PItemIdList);
begin
  // Nothing to do here since this control only shows folders
end;//FileChanged

procedure TJamShellCombo.SmartRefresh;
begin
  // Nothing to do here, we can only perform a full refresh
end;

function TJamShellCombo.GoUp: Boolean;
begin
  Result := False; // we do not handle this kind of operation, let the other controls do that 
end;//GoUp

procedure TJamShellCombo.SelectPidl(FolderPIDL: PItemIdList);
var hr: HResult;
    i: integer;
    pszPath: array[0..MAX_PATH] of char;
begin
  if not Assigned(FolderPidl) then exit;
  Initialize;//The Initialze method will tkae care not to execute the same code twice, so we can simply call it here for the case that it has not yet been called
  // We want to see if it is a file system folder, so try to get the path for this ItemIdList
  if SHGetPathFromIDList(FolderPIDL, pszPath) then
    hr := Desktop.CompareIDs(0, DesktopIdList, FolderPIDL) // Compare new folder IdList with the Desktop
  else
    hr := ERROR_FILE_NOT_FOUND;
  if (StrLen(pszPath) > 0) and (hr <> 0) {it's not the desktop folder} and (pszPath[1]<>'\'){exclude network folders} then begin
    // it's a file system, path, add it as new item to the combo box
    AddPathToCombo(pszPath);
  end else begin
    DeleteNonPersistentFolders(-1);
    // If it's not a file system path then run through items to find the right one.
    for i := 0 to Items.Count - 1 do begin    // Iterate
      hr := Desktop.CompareIDs(0, (Items.Objects[i] as TJamComboItem).PIDL, FolderPIDL);
      if hr=0 then begin
        ItemIndex := i;
        Change;
        exit;
      end;//if
    end;// for
    // The folder is not included so far, so add it now
    AddIdListToCombo(FolderPIDL);
  end;//else
  Change;
end;//SelectPidl


procedure TJamShellCombo.SetShowOptions(aValue: TJamShellShowOptions);
begin
  if aValue=fShowOptions then exit;
  fShowOptions := aValue - [soShowFiles];// soShowFiles can currently not be turned on in this combo box
  fShellBrowser.ShowErrorMessages := (soShowErrorMessages in fShowOptions);
  if not (soNoFillOnStartup in ShowOptions) or fInitialized or (csDesigning in ComponentState) then
    Refresh;
end;//SetShowOptions

function TJamShellCombo.GetShellLink: TJamShellLink;
begin
  Result := fShellLink;
end;

procedure TJamShellCombo.SetShellLink(newValue: TJamShellLink);
begin
  if FShellLink <> newValue then begin
    if assigned(FShellLink) then
      FShellLink.UnregisterShellControl(Self);
    FShellLink := newValue;
    if assigned(FShellLink) then begin
      FShellLink.RegisterShellControl(Self);
    end;
  end;
end;//SetShellLink

function TJamShellCombo.GetSelectedFolder: TFilename;
begin
  if ItemIndex>=0 then
    Result := GetPathFromPidl((Items.Objects[ItemIndex] as TJamComboItem).Pidl)
  else Result := '';
end;//GetSelectedFolder

procedure TJamShellCombo.SetSelectedFolder(const aPath: TFilename);
var pidl: PItemIdList;
begin
  pidl := GetIdListFromPath(nil, aPath);
  SelectPidl(pidl);
  Allocator.Free(pidl);
end;//SetSelectedFolder

procedure TJamShellCombo.SetFileSystemOnly(aValue: Boolean);
begin
  fShellBrowser.FileSystemOnly := aValue;
  Refresh;
end;//SetFileSystemOnly

function TJamShellCombo.GetFileSystemOnly: Boolean;
begin
  Result := fShellBrowser.FileSystemOnly;
end;//GetFileSystemOnly

constructor TJamShellCombo.Create(AOwner: TComponent);
begin
  Inherited Create(AOwner);
  fInitialized := False;
  fShowContextMenu := True;
  fShowOptions := [soShowNethood, soShowErrorMessages, soShowRecycleBin];
  FShellBrowser := TShellBrowser.Create(Self);
  fShellBrowser.FileSystemOnly := False;
  FImageList    := TJamSystemImageList.Create(Self);
  fIndentPixels := 10;
  //ControlStyle := ControlStyle + [csAcceptsControls];
  Style := csOwnerDrawFixed;
  //Create Editfield
  fEditField := TEdit.Create(Self);
  fEditField.Parent := Self;
  fEditField.Left   := 24;
  fEditField.Top    := 3;
  AdjustEditFieldSize;
  fEditField.Anchors := [akLeft,akTop,akBottom];
  fEditField.BorderStyle := bsNone;
  {$ifdef _VCL_6_UP}
  fEditField.BevelKind   := bkNone;
  {$endif}
  fEditField.OnKeyPress  := EditFieldKeyPress;
  fEditField.OnKeyUp     := EditFieldKeyUp;
end;//Create

destructor TJamShellCombo.Destroy;
begin
  // free subcomponents
  FShellBrowser.Free;
  FImageList.Free;
  fEditField.Free;
  Inherited Destroy;
end;//Destroy

procedure TJamShellCombo.InsertItem(aIndex: Integer; aCaption: String; aDisplayName: String; aIconNumber: Integer; aIndent: Integer; PIDL: Pointer; Persistent: boolean);
var item: TJamComboItem;
begin
  if Length(aCaption)<= 0 then begin
    aCaption := aDisplayName;
    if Length(aCaption)<= 0 then
      exit;
  end;
  item            := TJamComboItem.Create;
  item.Caption    := aCaption;
  item.DisplayName:= aDisplayName;
  item.IconNumber := aIconNumber;
  item.Indent     := AIndent;
  item.IsDrive    := (Length(aCaption) in [2..3]) and (aCaption[2]=':');
  item.PIDL       := PIDL;
  item.Persistent := Persistent;
  if aIndex>Items.Count then aIndex:=Items.Count; // Workaround for Delphi 3 problem under Windows 98
  if (aIndex>=0) then
    Items.InsertObject(aIndex, aCaption, item)
  else
    Items.AddObject(aCaption, item);
End;//InsertItem

procedure TJamShellCombo.AddShellItem(aCaption: String; aDisplayName: String; aIconNumber: Integer; aIndent: Integer; PIDL: Pointer; Persistent: boolean);
begin
  InsertItem(-1, aCaption, aDisplayName, aIconNumber, aIndent, PIDL, Persistent);
End;//AddShellItem

procedure TJamShellCombo.AddFolder(Path: String; Indent: Integer; Persistent: boolean);
var SHFileInfo: TSHFileInfo;
begin
  if Items.IndexOf(Path)>=0 then exit;
  SHGetFileInfo(PChar(Path), 0, SHFileInfo, sizeof(SHFileInfo), SHGFI_DISPLAYNAME or SHGFI_SMALLICON or SHGFI_SYSICONINDEX);
  AddShellItem(Path, SHFileInfo.szDisplayName, SHFileInfo.iIcon, Indent, nil, Persistent);
end;//AddFolder;

// Fills the items of the current folder of fShellBrowser into the combo box
// at Postiton aIndex with Indent aIndent
procedure TJamShellCombo.AddToComboList(aIndex, aIndent: Integer);
var Top: Integer;
begin
  Top := aIndex;
  while FShellBrowser.Next do
    if FShellBrowser.IsFolder then begin // Is it a folder?
      if ShowObjectAccordingShowOptions(fShellBrowser, ShowOptions) then begin // Already inserted?
        if (Length(FShellBrowser.ObjectName)=3) and (FShellBrowser.ObjectName[2]=':') { If it's a drive } then begin
          InsertItem(Top, FShellBrowser.ObjectName, FShellBrowser.GetShellObjectName, FShellBrowser.IconNumber, aIndent, CopyItemIdList(fShellBrowser.AbsoluteItemIdList), True);
          inc(Top);
        end else
          InsertItem(aIndex, FShellBrowser.ObjectName, FShellBrowser.GetShellObjectName, FShellBrowser.IconNumber, aIndent, CopyItemIdList(fShellBrowser.AbsoluteItemIdList), True);
        Inc(aIndex);
      end;//if Items
    end;// With FShell...
end;

// Adds a normal file system path to disk with all its parent directories and
// their correct indent
procedure TJamShellCombo.AddPathToCombo(path: string);

  function FindRoot(DriveName: string; var aIndent: Integer): Integer;
  var
    i: Integer;
  begin
    result := -1;
    for i := 0 to Items.Count - 1 do begin    // Iterate
      with TJamComboItem(items.Objects[i]) do begin
        if TJamComboItem(items.Objects[i]).Caption = DriveName then begin
          aIndent := Indent;
          result := i;
          break;
        end;//if
      end;//with
    end;// for
  end;//FindRoot

  function AddDirectoriesToCombo(path: string; aIndex, aIndent: Integer): Integer;
  var
    localIconNumber, P: Integer;
    localDir: string;
  begin
    result := aIndex;
    if Length(path) = 0 then
      exit;
    p := Pos('\', path);
    if p = 0 then begin
      path := path + '\';
      p := Length(path);
    end;
    localDir := Copy(path, 1, p - 1);
    //if Length(localDir) > 1 then localDir := UpperCase(copy(localDir, 1, 1)) + Lowercase(Copy(localDir, 2, MAX_PATH)); ;
    FShellBrowser.ObjectName := localDir;
    localIconNumber := FShellBrowser.IconNumber;
    FShellBrowser.BrowseObject;
    InsertItem(aIndex, localDir, localDir, localIconNumber, aIndent + 1, FShellBrowser.FolderIdList, false);
    result := AddDirectoriesToCombo(Copy(path, p + 1, MAX_PATH), aIndex +1, aIndent + 1);
  end;//AddDirectoriesToCombo

var
  localIndex: Integer;
  localIndent: Integer;
begin
  DeleteNonPersistentFolders(-1);
  localIndex := FindRoot(copy(path, 1, 3), localIndent);
  if localIndex <> -1 then begin
    FShellBrowser.FolderIdList := TJAMComboItem(Items.Objects[localIndex]).PIDL;
    localIndex := AddDirectoriesToCombo(copy(path, 4, MAX_PATH), localIndex + 1, localIndent + 1);
    inherited ItemIndex := localIndex - 1;
    fShellBrowser.SelectParent;
    (Items.Objects[ItemIndex] as TJamComboItem).IconNumber := fShellBrowser.SelectedIconNumber;
    Invalidate;
  end;//if
end;//AddPathToCombo

procedure TJamShellCombo.AddIdListToCombo(absIdList: PItemIdList);
var rel_pidl   : PItemIdList;
    in_pidl    : PItemIDList;
    ParentIndex: Integer;
    j          : Integer;
    old_cb     : Integer;
    new_indent : Integer;
begin
  DeleteNonPersistentFolders(-1);
  ParentIndex := 0;
  If not Assigned(absIdList) or (Items.Count=0) then exit;
  in_pidl := absIdList;
  rel_pidl := in_pidl;

  while in_pidl^.mkid.cb <> 0 do begin // Find parent
    Inc(longint(in_pidl), in_pidl^.mkid.cb);
    old_cb := in_pidl.mkid.cb;
    in_pidl.mkid.cb := 0;
    for j:=0 to Items.Count-1 do
      if Desktop.CompareIds(0, absIdList, TJamComboItem(items.Objects[j]).PIDL)=0 then begin
        ParentIndex := j;
        rel_pidl := in_pidl;
        break;
      end;//if
    in_pidl.mkid.cb := old_cb;
  end;//while
  FShellBrowser.FolderIdList := TJAMComboItem(Items.Objects[ParentIndex]).PIDL;

  while rel_pidl^.mkid.cb <> 0 do begin
    in_pidl := rel_pidl;
    Inc(longint(in_pidl), in_pidl^.mkid.cb);
    old_cb := in_pidl.mkid.cb;
    in_pidl.mkid.cb := 0;
    FShellBrowser.ItemIdList := rel_pidl;
    in_pidl.mkid.cb := old_cb;
    new_indent := TJAMComboItem(Items.Objects[ParentIndex]).Indent + 1;
    With FShellBrowser do
      InsertItem(ParentIndex+1, GetShellObjectName, GetShellObjectName, IconNumber, new_indent, CopyItemIdList(FShellBrowser.AbsoluteItemIdList), false);
    Inc(ParentIndex);
    rel_pidl := in_pidl;
    FShellBrowser.BrowseObject;
  end;//while

  inherited ItemIndex := ParentIndex;
end;//AddIdListToCombo

procedure TJamShellCombo.Delete(Index: Integer);
var Data: TJamComboItem;
begin
  if (Index<0) or (Index>=Items.Count) then exit;
  Data := Items.Objects[Index] as TJamComboItem;
  if Assigned(Data) then begin
    Allocator.Free(Data.PIDL);
    Data.Free;
  end;//if
  items.Delete(Index);
end;//Delete


procedure TJamShellCombo.CNDrawItem(var Message: TWMDrawItem);
var
   odsState: TOwnerDrawState;
begin
   with Message.DrawItemStruct^ do
    begin
       FNotDrawingInComboboxEdit := ItemState and ODS_COMBOBOXEDIT = 0;// odComboBoxEsit is not part of TOwnberDrawTate in VCL4, so we have to introduce this provate variable and get the information directly from the Windows message
       odsState := GetOwnerDrawState(itemState);
       Canvas.Handle := hDC;
       Canvas.Font := Font;
       Canvas.Brush := Brush;
       if (Integer(itemID) >= 0) and (odSelected in odsState) then
        begin
      	    Canvas.Brush.Color := clHighlight;
      	    Canvas.Font.Color := clHighlightText
        end;
       if Integer(itemID) >= 0 then     //TOwnerDrawState
      	 DrawItem(itemID, rcItem, odsState)
       else
         Canvas.FillRect(TRect(rcItem));
       Canvas.Handle := 0;
    end;
end;//CNDrawItem

procedure TJamShellCombo.DrawItem(aIndex: Integer; aRect: TRect; aState: TOwnerDrawState);
var x, y   : Integer;
    item   : TJamComboItem;
    SHFileInfo: TSHFileInfo;
    caption: String;
begin
  item := Items.Objects[aIndex] as TJamComboItem;
  if not Assigned(item) then begin
    caption := Items[aIndex];
    Items.Delete(aIndex);
    SHGetFileInfo(PChar(caption), 0, SHFileInfo, sizeof(SHFileInfo), SHGFI_DISPLAYNAME or SHGFI_SMALLICON or SHGFI_SYSICONINDEX);
    InsertItem(aIndex, caption, SHFileInfo.szDisplayName, SHFileInfo.iIcon, 0, nil, True);
    exit;
  end;//if
  Canvas.Brush.Color := Self.Color;
  Canvas.FillRect(aRect);

  if Assigned(FImageList) then
  begin
    if (odSelected in aState) then
    begin
      Canvas.Brush.Color := clHighlight;
      if FNotDrawingInComboboxEdit then begin
        FImageList.BlendColor := clHighlight;
        FImageList.DrawingStyle := dsSelected;
      end//if
      else begin
        FImageList.BlendColor := clNone;
        FImageList.DrawingStyle := dsNormal;
      end;
    end
    else
      FImageList.DrawingStyle := dsTransparent;

    y := (aRect.Top + aRect.Bottom - FImageList.Height) div 2;
    if FNotDrawingInComboboxEdit then
      FImageList.Draw( Canvas, aRect.Left + item.Indent * fIndentPixels + 2, y, item.IconNumber )
    else
      FImageList.Draw( Canvas, aRect.Left + 2, y, item.IconNumber )
  end;//if

  if (odSelected in aState) then
    Canvas.Brush.Color := clHighlight;

  if (item.Caption <> '') then
  begin
    x := 6;
    If Assigned(FImageList) then
      x := x + FImageList.Width;
    if FNotDrawingInComboboxEdit then
      x := x + item.Indent * fIndentPixels;
    y := ((aRect.Bottom - aRect.Top) - Canvas.TextHeight(Item.Caption)) div 2;

    if FNotDrawingInComboboxEdit then begin
//      if item.IsDrive then
        Canvas.Textout(aRect.Left+x, aRect.Top+y, item.DisplayName)
//      else begin
//        Canvas.Textout(aRect.Left+x, aRect.Top+y, item.Caption);
//      end;//else
    end//if FNotDrawingInComboboxEdit
    else if not Editable then begin
      if ShowFullPath then begin
        if Length(SelectedFolder)>0 then
          Canvas.Textout(aRect.Left+x, aRect.Top+y, SelectedFolder)
        else
          Canvas.Textout(aRect.Left+x, aRect.Top+y, item.Caption)
      end
      else begin
        Canvas.Textout(aRect.Left+x, aRect.Top+y, item.DisplayName);
      end;//else if not Editable
    end//if item.Caption
    else begin
      fEditField.Invalidate;// Repaint the edit field
    end;
  end;//if (item.Caption<>
end;//DrawItem

procedure TJamShellCombo.WMRButtonDown(var Message: TWMRButtonDown);
var old_cursor: TCursor;
begin
  Inherited;
  if Assigned(PopupMenu) or not ShowContextMenu or (ItemIndex<0) then exit;
  old_cursor := Screen.Cursor;
  try
    FShellBrowser.FolderIdList := (Items.Objects[ItemIndex] as TJamComboItem).Pidl;
    FShellBrowser.SelectPArent;
    FShellBrowser.ShowContextMenuOnTop := soShowContextMenuOnTop in ShowOptions;
    FShellBrowser.ShowContextMenu(Point(Message.XPos,Message.YPos), nil);
  finally
    Screen.Cursor := old_cursor;
  end;
end;//WMRButtonDown

procedure TJamShellCombo.CreateWnd;
begin
  Inherited;
  if Assigned(FShellLink) then FShellLink.RegisterShellControl(Self);
  Initialize;
end;//CreateWnd

procedure TJamShellCombo.Initialize;
var  LogFont : TLOGFONT;
     h       : THandle;
begin
  // We moved this code out of CreateWnd, becuase Delohi 5 first calls CreateWnd
  // and then sets the property values, which leads to wrong results.
  if fInitialized then begin
    if Items.Count=0 then Refresh;
    exit;
  end;
  {$ifdef _VCL_6_UP}
  EnableAutoComplete(fEditField, AutoComplete, False);
  {$endif}
  // Get Icon Font
  if SystemParametersInfo(SPI_GETICONTITLELOGFONT, sizeof(LogFont), @LogFont, 0) then
  begin
    h := CreateFontIndirect(LogFont);
    Font.Handle := h;
  end;//if

  Items.Clear;
  AdjustEditFieldSize;
  fShellBrowser.Initialize;
  FShellBrowser.FolderIdList := DeskTopIdList;
  if csDesigning in ComponentState then exit;
  if not (soNoFillOnStartup in ShowOptions) {and not}or (csDesigning in ComponentState) then
    Refresh;
  fInitialized := True;
end;//Initialize

procedure TJamShellCombo.Refresh;
var Desktopname       : String;
    SelectedItemIdList: PITemIdList;
    OldEnabledValue   : Boolean;
begin
  //initialize value
  OldEnabledValue := true;
  // Save currently selected path, if any
  if (Items.Count>0) and (ItemIndex>=0) then
    SelectedITemIdList := CopyItemIdList((Items.Objects[ItemIndex] as TJamComboItem).Pidl)
  else
    SelectedItemIdList := nil;
  Items.Clear;
  // Initialize Combo Box items with persistent folders
  DesktopName := fShellBrowser.GetDesktopName;
  InsertItem(0, DesktopName, DesktopName, FShellBrowser.GetDesktopIconIndex, 0, DesktopIDList, True);
  FShellBrowser.BrowseSpecialFolder(SF_DESKTOP);
  AddToComboList(1,1);
  if Items.Count > 1 then
    with Items.Objects[1] as TJamComboItem do begin
      FShellBrowser.BrowseSpecialFolder(SF_DRIVES);
      AddToComboList(2,2);
    end// with
  else
    exit;//Something went wrong when adding the Desktop folder, we shouldn't continue
  if Assigned(SelectedItemIdList) then begin
    if Assigned(fShellLink) then begin
      OldEnabledValue := FShellLink.Enabled;
      FShellLink.Enabled := False;
    end;
    try
      SelectPidl(SelectedItemIdList);
    except
      ItemIndex := 0;
    end;//try..except
    if Assigned(fShellLink) then FShellLink.Enabled := OldEnabledValue;
    Allocator.Free(SelectedItemIdList);
  end//if
  else
    ItemIndex := 1;
  fEditField.Invalidate;
end;//Refresh

procedure TJamShellCombo.Loaded;
begin
  Inherited;
  Change;
end;//Loaded

procedure TJamShellCombo.DestroyWnd;
var i: Integer;
begin
  // Delete all items in order to free associated TJamComboItems
  for i:=Items.Count-1 to 0 do Self.Delete(i);
  Inherited;
end;//DestroyWnd

procedure TJamShellCombo.CNCommand(var Message: TWMCommand);
begin
  inherited;
end;//CNCommand

procedure TJamShellCombo.Change;
begin
  Inherited;
  if ItemIndex < 0 then exit;
  DeleteNonPersistentFolders(ItemIndex);
  if fShowFullPath then begin
    fEditField.Text := SelectedFolder;
    if Length(fEditField.Text)=0 then // a shell folder like "My Computer" has been selected, which has not a valid file system path
      fEditField.Text := Self.Text;
    Text := fEditField.Text;
  end//if
  else
    fEditField.Text := inherited Text;
  fEditField.Invalidate;
  if Assigned(FShellLink) and not (csLoading in ComponentState){ and not (soNoFillOnStartup in ShowOptions)} then
    FShellLink.PathChanged(Self, (Items.Objects[ItemIndex] as TJamComboItem).PIDL);
end;

procedure TJamShellCombo.JamSetItemIndex(newValue: Integer);
begin
  if (newValue <> inherited ItemIndex) and (newValue >= 0) then begin
    inherited ItemIndex := newValue;
    Change;
    if Assigned(FShellLink) and not (csLoading in ComponentState) then
      if inherited ItemIndex <> -1 then
        FShellLink.PathChanged(Self, (Items.Objects[newValue]as TJamComboItem).PIDL)
      else
        FShellLink.PathChanged(Self, nil);
  end;
end;

function TJamShellCombo.JamGetItemIndex: Integer;
begin
  result := inherited ItemIndex;
end;

procedure TJamShellCombo.DeleteNonPersistentFolders(fromIndex: Integer);
var
  i: integer;
begin
  for i := Items.Count - 1 downto FromIndex + 1 do begin    // Iterate
    with TJamComboItem(items.Objects[i]) do begin
      if not persistent then
        Self.Delete(i);
    end;    // with
  end;    // for
end;

procedure TJamShellCombo.Notification(AComponent: TComponent; operation: TOperation);
begin
  inherited Notification(AComponent, operation);
  if operation = opRemove then
  begin
    if AComponent = FShellLink then
      FShellLink := nil;
  end;
end;

function TJamShellCombo.GetVersion: String;
begin
  Result := ClassName + JAM_COMPONENT_VERSION;
end;//GetVersion

procedure TJamShellCombo.SetVersion(const s: String);
begin
  // empty
end;//SetVersion

procedure TJamShellCombo.SetEditable(const Value: Boolean);
begin
  fEditField.Visible := Value;
end;

function TJamShellCombo.GetEditable: Boolean;
begin
  Result := fEditField.Visible;
end;

procedure TJamShellCombo.EditFieldKeyPress(Sender: TObject; var Key: Char);
begin
  if Key=#13 then begin
    Self.SelectedFolder := fEditField.Text;
    Key := #0;
  end;//if
  if Assigned(OnKeyPress) and (Key<>#0) then OnKeyPress(Self,Key);
end;

procedure TJamShellCombo.EditFieldKeyUp(Sender: TObject; var Key: Word;  Shift: TShiftState);
begin
  if Key=vk_Return then begin
    Self.SelectedFolder := fEditField.Text;
    Key := 0;
  end;
  if Assigned(OnKeyUp) then OnKeyUp(Self, Key, Shift);
end;//EditFieldKeyUp

procedure TJamShellCombo.SetText(const Value: TCaption);
begin
  fText := Value;
  fEditField.Text := fText;
end;

function TJamShellCombo.GetText: TCaption;
begin
  if Self.Editable then begin
    if Length(fEditField.Text)>0 then begin
      Result := fEditField.Text;
    end else begin
      Result := inherited Text;
    end
  end else
    Result := inherited Text;
end;// GetText

procedure TJamShellCombo.DropDown;
begin
  if fEditField.Focused then
    Self.SetFocus;
  //fEditField.Text := fText;
  inherited;
end;

procedure TJamShellCombo.SetShowFullPath(const Value: Boolean);
begin
  FShowFullPath := Value;
end;

procedure TJamShellCombo.Resize;
begin
  Inherited;
  AdjustEditFieldSize;
end;

procedure TJamShellCombo.AdjustEditFieldSize;
begin
  fEditField.Width  := Self.Width-45;//adjust the size of the included edit control
  fEditField.Height := Min(Self.Height-fEditField.Top-1, fEditField.Height);
end;//AdjustEditFieldSize


{ TJamShellList }

var _Reverse: Integer;  // One parameter for the compare function is not enough, so we use this dirty global variable to supply the sort order

function ShellListCompareFunc(aItem1, aItem2: TListItem; parameter: Integer): Integer; stdcall;
var h          : HResult;
    ShellFolder: IShellFolder;
begin
  if TJamShellListItem(aItem1.Data).IsPArentFolderItem then begin
    // the parent folder item should be listed on top
    Result := -1;
    exit;
  end;//if
  if TJamShellListItem(aItem2.Data).IsPArentFolderItem then begin
    // the parent folder item should be listed on top
    Result := 1;
    exit;
  end;//if
  if parameter>32 then begin // Was an IShellBrowser interface passed?
    // ask the shell about the sort order
    ShellFolder := IShellFolder(parameter);
    h := ShellFolder.CompareIds(TJamShellList(aItem1.ListView).SortColumn, TJamShellListItem(aItem1.Data).RelativePIDL, TJamShellListItem(aItem2.Data).RelativePIDL);
    if Succeeded(h) then
      result := SmallInt(HResultCode(h)) * _Reverse
    else
      result := 0;
  end//if
  else begin
    // do a normal alphanumeric string comapre
    Result := CompareText(aItem1.SubItems[parameter-1], aItem2.SubItems[parameter-1]) * _Reverse;
  end;//else
end;//ShellListCompareFunc


constructor TJamShellList.Create(AOwner: TComponent);
begin
  Inherited Create(AOwner);
  fInitialized := False;
  fShellBrowser := TShellBrowser.Create(Self);
  fShellBrowser.ShowErrorMessages := False;
  fSmallSystemImageList := TJamSystemImageList.Create(Self);
  SmallImages := fSmallSystemImageList;
  fLargeSystemImageList := TJamSystemImageList.Create(Self);
  fLargeSystemImageList.Size := si_large;
  LargeImages := fLargeSystemImageList;
  fThumbNailImages := TImageList.Create(Self);
  fThumbNailImages.Masked := False;
  fThumbnailImages.Width := 100;
  fThumbnailImages.Height := 100;
  fThumbnails := False;
  fShellBrowser.FileSystemOnly := False;
  fDetails := True;
  fShowFolders := True;
  fSortColumn := 0;
  ViewStyle := vsReport;
  MultiSelect := True;
  AllocBy := 32;
  fDropTarget := nil;
  fShowParentFolder := False;
  fShowOptions := [soShowNethood, soShowRecycleBin, soShowErrorMessages, soShowFiles];
  fOleDragDrop := True;
  fIgnoreChanges := False;
  fContextMenu := True;
  fSelectedList := nil;
  fCreateLinkOnDrop := False;
  fCheckBoxes := False;
  fInitialPath := '';
  IconOptions.AutoArrange := True;
  fUpArrow := CreateBitmapFromResource('TJAMSHELLLIST_LV_ARROWUP');
  fDownArrow := CreateBitmapFromResource('TJAMSHELLLIST_LV_ARROWDOWN');
  FHeaderInstance := MakeObjectInstance(HeaderWndProc);
  fUpdateTimer := TTimer.Create(Self);
  fUpdateTimer.Enabled := False;
  fUpdateTimer.OnTimer := TimerChange;
  fUpdateTimer.Interval := 200;
  fShellChangeNotifier := TJamShellChangeNotifier.Create(Self);
  fShellChangeNotifier.Enabled := False;
  fShellChangeNotifier.EventFilter := [neFileChange, neFileCreate, neFileDelete, neFileRename, neDriveAdd, neDriveRemove, neShellDriveAdd, neMediaInsert, neMediaRemove, neFolderCreate, neFolderDelete, neFolderRename, neFolderUpdate, neNetShare, neNetUnshare];
  fShellChangeNotifier.OnChange := ChangeNotification;
  fShellChangeNotifier.Recursive := False;
end;//Create

destructor TJamShellList.Destroy;
begin
  fShellBrowser.Free;
  fSmallSystemImageList.Free;
  LargeImages.Free;
  fSelectedList.Free;
  fUpdateTimer.Free;
  fShellChangeNotifier.Free;
  inherited Destroy;
end;//Destroy

procedure TJamShellList.CreateWnd;
var  LogFont : TLOGFONT;
     h       : THandle;
begin
  Inherited;
  if fInitialized then begin
    if Assigned(FShellLink) then FShellLink.RegisterShellControl(Self);// we need to register here too, because if this control is embedded in a frame, DestroyWnd and CreateWnd may be called more than one time
    Loaded;
    Refresh;
    exit;
  end;

  // Get icon font
  if SystemParametersInfo(SPI_GETICONTITLELOGFONT, sizeof(LogFont), @LogFont, 0) then
  begin
    h := CreateFontIndirect(LogFont);
    Font.Handle := h;
  end;//if
  fShellBrowser.Initialize;
  if csDesigning in ComponentState then Refresh;
  fInitialized := True;
end;//CreateWnd

procedure TJamShellList.Loaded;
begin
  Inherited;
  if (Items.Count<=0) and (not (soNoFillOnStartup in ShowOptions) or (csDesigning in ComponentState)) then begin
    if Length(fInitialPAth)>0 then
      Path := fInitialPath
    else
      Refresh;
    InformPathChanged;
  end;//if
end;//Loaded

procedure TJamShellList.DestroyWnd;
begin
  if assigned(FShellLink) then
    FShellLink.UnregisterShellControl(Self);
  Inherited;
end;//DestroyWnd

procedure TJamShellList.InformPathChanged;
var folder_pidl: PItemIdList;
begin
  if not Assigned(FShellLink) or (csLoading in ComponentState) then exit;
  folder_pidl := fShellBrowser.FolderIdList;
  FShellLink.PathChanged(Self, folder_pidl);
  Allocator.Free(folder_pidl);
end;//InformPathchanged

procedure TJamShellList.SetPath(aPath: String);
begin
  if (csLoading in ComponentState) then begin
    fInitialPath := aPath;
    exit;
  end;//if
  fShellBrowser.Folder := aPath;
  InformPathChanged;
  Refresh;
end;//SetPath

function TJamShellList.GetPath: String;
begin
  if csLoading in ComponentState then begin
    Result := fInitialPath;
    exit;
  end;//if
  Result := fShellBrowser.Folder;
end;//GetPath

// This methof is called by a TJamThumbnailThread after the creation of a thumbnail
// bitmap and replaces the rpevious blank image in the Thumbnail IamgeList with
// the newly created thumbnial bitmap
procedure TJamShellList.ThumbNailThreadDone(Sender: TObject);
var NewBitmap: TBitmap;
    index : Integer;
begin
  NewBitmap := TBitmap.Create;
  With Sender as TJamThumbnailThread do begin
    if BitmapHandle<>0 then begin
      With NewBitmap do begin
        Handle := BitmapHandle;
        Canvas.Brush.Color := clWindow;// This will use the correct background in case of a resize
        // Resize thumbnail if for some reason the width or height does not match.
        if (Height<>FThumbnailImages.Height) then Height := FThumbnailImages.Height;
        if (Width <>FThumbnailImages.Width)  then Width  := FThumbnailImages.Width;
        // Draw surrounding rectangle in light gray
        Canvas.Pen.Color := clSilver;
        Canvas.Brush.Style := bsClear;
        Canvas.Rectangle(0,0,Width,Height);
      end;//with
      index := Tag;
      if (Tag2 = integer(fShellBrowser.ShellFolder)) and (index<fThumbnailImages.Count) then begin// test if we are still in the same folder
        fThumbnailImages.Replace(index, NewBitmap, nil);
      end;//if
    end;//if
  end;//With
end;//ThumbNailThreadDone

// This function updates the column bitmap that indicates the sort order and
// should be called after each change on the view style etc.
procedure TJamShellList.HeaderWndProc(var Message: TMessage);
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

procedure TJamShellList.UpdateColumnBitmap;
var i : integer;
begin
  if not Assigned(Columns) then exit;
  for i := 0 to Columns.Count - 1 do
    SetColumnBitmap(i, fReverseOrder);
end;

procedure TJamShellList.SetSortColumn(col: Integer);
begin
  fReverseOrder := (fSortColumn = col) and not fReverseOrder;
  if fReverseOrder then _Reverse := -1 else _Reverse := 1;
  fSortColumn := col;
  Resort;
  UpdateColumnBitmap;
end;//SetSortColumn

procedure TJamShellList.SetReverseSortOrder(reverse: Boolean);
begin
  if fReverseOrder = reverse then exit;
  fReverseOrder := reverse;
  if fReverseOrder then _Reverse := -1 else _Reverse := 1;
  Resort;
  UpdateColumnBitmap;
end;//SetReverseSortOrder

procedure TJamShellList.SetFileSystemOnly(aValue: Boolean);
begin
  fShellBrowser.FileSystemOnly := aValue;
  Refresh;
end;

function  TJamShellList.GetFileSystemOnly: Boolean;
begin
  Result := fShellBrowser.FileSystemOnly
end;//GetFileSystemOnly

procedure TJamShellList.WMRButtonUp(var Message: TWMRButtonUp);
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
    if Assigned(BackgroundPopupMenu) then
      ShowBackgroundMenu(AbsPos)
    else
      Inherited;
  Message.Msg := 0;
end;//WMRButtonUp


procedure TJamShellList.Change(Item: TListItem; Change: Integer);
var folder_pidl: PItemIdList;
begin
  if not fIgnoreChanges then begin
    if ((Change AND (LVIF_STATE or LVIF_TEXT)) >0) then begin
      if Assigned(fSelectedList) then
        try
          fIgnoreChanges := True;
          fSelectedList.Clear; // Clear list of selected obejcts id the state of one TListItem changes
        finally
          fIgnoreChanges := False;
        end;

      if Assigned(fShellLink) and Assigned(Item) and Item.Selected and (SelCount=1) and Assigned(Item.Data) and not (csLoading in ComponentState) and not TJamShellListItem(Item.Data).IsParentFolderItem then
      begin
        folder_pidl := fShellBrowser.FolderIdList;
        fShellLink.FileChanged(Self, folder_pidl, TJamShellListItem(Item.Data).RelativePIDL);
        Allocator.Free(folder_pidl);
      end;//if
    end;//if LVIF_STATE
  end;//if not fIgnoreChanges
  Inherited;
end;//Change

function TJamShellList.GetSelectedFiles: TStringList;
var i: Integer;
    s: String;
begin
  if not Assigned(fSelectedList) then
    fSelectedList := TStringList.Create;
  Result := fSelectedList;
  fSelectedList.OnChange := nil; // We don't want the OnChange event fired while _we_ change the list
  if fSelectedList.Count=0 then begin
    for i:=0 to Items.Count-1 do
      if Items[i].Selected and not TJamShellListItem(Items[i].Data).IsParentFolderItem then begin
        fShellBrowser.ItemIdList := TJamShellListItem(Items[i].Data).RelativePidl;
        s := fShellBrowser.ObjectName;
        if Length(s)=0 then s := fShellBrowser.GetShellObjectName;
        fSelectedList.Add(s);
      end;//if
  end;//if
  fSelectedList.OnChange := SelectedListChange;
end;//GetSelectecFiles

procedure TJamShellList.SelectedListChange(Sender: TObject);
var i: Integer;
begin
  if fIgnoreChanges then exit;
  if fSelectedList.Count<=0 then begin
    // Nothing is selected
    Selected := nil;
    exit;
  end;//if
  fIgnoreChanges := True;
  Selected := nil;
  try
    for i:=0 to fSelectedList.Count-1 do begin
      fShellBrowser.Objectname := fSelectedList.Strings[i];
      SelectPIDL(fShellBrowser.ItemIdList);
    end;//for i
  finally
    fIgnoreChanges := False;
  end;//try
end;//SelectedListChange

procedure TJamShellList.SelectPIDL(pidl: PITemIdList);
var n: Integer;
begin
  n := IndexOfPIDL(pidl);
  if n>=0 then with Items[n] do begin
    Selected := True;
    Focused := True;
    MakeVisible(False);
    SetFocus;
  end;//with/if
end;

procedure TJamShellList.SetViewStyle2(Value: TViewStyle);
begin
  Inherited ViewStyle := Value;
  if not (csLoading in ComponentState) then
    UpdateColumnBitmap;
  if Value <> vsIcon then
    Thumbnails := False;
end;//SetViewStyle

function TJamShellList.GetViewStyle2: TViewStyle;
begin
  Result := Inherited ViewStyle;
end;//GetViewStyle2

function TJamShellList.GetFullPath(item: TListItem): String;
begin
  if not Assigned(item) or not Assigned(item.Data) then begin
    // This is not absolutely correct but will prevent access violations in case
    // of coding errors of the developer.
    Result := '';
    exit;
  end;//if
  fShellBrowser.ItemIdList := TJamShellListItem(Item.Data).RelativePidl;
  if fShellBrowser.ObjectName<>'' then
    Result := fShellBrowser.Folder + fShellBrowser.ObjectName;
end;//GetFullPath

function TJamShellList.IsSpecialObject(item: TListItem): TJamShellFolder;
begin
  if not Assigned(item) then begin
    // This is not absolutely correct but will prevent access violations in case
    // of coding errors of the developer.
    Result := SF_UNKNOWN;
    exit;
  end;//if
  fShellBrowser.ItemIdList := TJamShellListItem(Item.Data).RelativePidl;
  Result := fShellBrowser.IsSpecialObject;
end;//IsSpecialObject

function TJamShellList.ShowContextMenu(p: TPoint): String;
var i: Integer;
    Files_clip: TStrings;
    Files_del: TStrings;
    op: TJamShellOperations;
begin
  if not PrepareMultiObjects then exit;;
  if ReadOnly then
    fShellBrowser.OnRename := nil
  else
    fShellBrowser.OnRename := HandleRenameEvent;
  // Save file names for OnOperation event
  Files_clip := GetFilenamesFromHandle(Clipboard.GetAsHandle(CF_HDROP));
  Files_del := TStringList.Create;
  for i:=0 to SelectedFiles.Count-1 do
    if not TJamShellListItem(Selected.Data).IsParentFolderItem  then
      Files_del.Add(Path+SelectedFiles[i]);

  fShellBrowser.ReadOnly := Self.ReadOnly;
  fShellBrowser.ShowContextMenuOnTop := soShowContextMenuOnTop in ShowOptions;
  //  if Assigned(PopupMenu) then PopupMenu.Autopopup := False; // This line can e bad, if the user wants to use the popupmenu for anything else and relies on the AutoPopup property to be true. All seems to work fine without this line too.
  Result := fShellBrowser.ShowContextMenu(p, PopupMenu);
  if (CompareText(Result, 'delete')=0) then
    Operation([sopDelete,sopRemove], Files_del, '')
  else begin
    Files_del.Free;
  end;
  if (CompareText(Result, 'undelete')=0) then
    FileChange(Self);
  if (CompareText(Result, 'paste')=0) then begin
    op := [sopPaste,sopAdd];
    if Assigned(Files_clip) and ((Files_clip.Count>0) and not FileExists(Files_clip[0])) then
      op := op + [sopMove]
    else
      op := op + [sopCopy];
    Operation(op, Files_clip, Path+Selected.Caption);
  end else
    Files_clip.Free;
  if CompareText(Result, 'cut')=0 then begin
    for i:=0 to Items.Count-1 do
      if Items[i].Selected then
        Items[i].Cut := True;
  end;//if 'cut'
end;//ShowContextMenu

function  TJamShellList.GetOnContextMenuSelect: TOnContextMenuSelectEvent;
begin
  Result := fShellBrowser.OnContextMenuSelect;
end;//GetOnContextMenuSelect

procedure TJamShellList.SetOnContextMenuSelect(anEvent: TOnContextMenuSelectEvent);
begin
  fShellBrowser.OnContextMenuSelect := anEvent;
end;//SetOnContextMenuSelect

function TJamShellList.ShowBackgroundMenu(p: TPoint): Boolean;
{var shellview: IShellView;
    lpcm     : IContextMenu;
    Menu     : TPopupMenu;
    idcmd    : WORD;
    hr       : HResult;}
begin
  Result := False;
  { does not work yet
  hr := fShellBrowser.ShellFolder.CreateViewObject(Handle, IID_IShellView, Pointer(shellview));
  if SUCCEEDED(hr) then begin
    hr := shellview.GetItemObject(SVGIO_BACKGROUND, IID_IContextMenu, Pointer(lpcm));
    if SUCCEEDED(hr) then begin
      Menu := TPopUpMenu.Create(Self);
      if Assigned(Menu) then begin
        hr := lpcm.QueryContextMenu(Menu.Handle, 0, 1, $7fff, CMF_EXPLORE);
        if Succeeded(hr) then begin
           idCmd := WORD(TrackPopupMenu(Menu.Handle, TPM_LEFTALIGN or TPM_RETURNCMD or TPM_RIGHTBUTTON, 200, 200, 0, TWinControl(Owner).Handle, nil));
        end;
      end;
    end;
  end;//if}
  if Assigned(BackgroundPopupMenu) then begin
    BackgroundPopupMenu.Popup(p.X, p.Y);
    Result := True;
  end;
end;

procedure TJamShellList.MouseDown( aButton: TMouseButton;  aShift: TShiftState;  x, y: Integer );
var tmp   : Integer;
    ListItem : TListItem;
    Rect  : TRect;
    pidl  : PItemIdList;
    dummy : Boolean;
    OldCursor: TCursor;
    selection_state: TJamSelectionState;
begin
  Inherited;
  if (aButton = mbLeft) and (ssDouble in aShift) and (not Assigned(OnDblClick) or not Assigned(Owner)) then begin
    if csLoading in ComponentState then begin
      tmp := Selected.Index;
      Loaded; //Works around a strange Delphi bug when BorderStyle = bsNone
      if (tmp>=0) and (tmp<Items.Count) then Items[tmp].Selected := True;
    end;
    InvokeCommandOnSelected('default');
  end;
  // add item to selection
  if Assigned(fShellLink) and CheckBoxes and (aButton = mbLeft) and not (ssDouble in aShift) then begin
    //get item at the coordinates
    ListItem := GetItemAt(x,y);
    if ListItem = nil then exit;
    //check if click is in the state image
    Rect := ListItem.DisplayRect(drIcon);
    // With large icons, the value seems to be slightly incorrect, se wo adjust it here
    if ViewStyle = vsIcon then Rect.TopLeft.X := Rect.TopLeft.X + 6;
    // Now let's test if the click happened in the checkbox area
    if (x < Rect.TopLeft.X {+ StateImages.Width}) and (y >= Rect.BottomRight.Y - StateImages.Height) then begin
      OldCursor     := Screen.Cursor;
      pidl := ConcatItemIdLists(FolderIdList, TJamShellListItem(ListItem.Data).RelativePidl);
      Screen.Cursor := crHourglass;
      try
        selection_state := GetItemSelectionState(ListItem.Index);
        if selection_state=ssNone then exit; // cannot be checked => nothing to do
        try
          fShellLink.SelectionList.BeginUpdate;
          // If the item is checked, remove the item from the list of selected paths
          if selection_state = ssChecked then
            fShellLink.SelectionList.RemovePIDLFromSelection(pidl)
          else if selection_state in [ssUnchecked,ssGrayed] then begin
            fShellLink.SelectionList.AddPIDLToSelection(pidl);
            fShellLink.SelectionList.AddPIDLToSelection(fShellLink.SelectionList.CompletePIDLSelected(pidl));
          end;
        finally
          fShellLink.SelectionList.EndUpdate; // Refresh checkboxes
        end;//try..finally
        ListItem.StateIndex := Ord(fShellLink.SelectionList.IsPIDLSelected(pidl,dummy));
        if Assigned(OnCheckStateChanged) then OnCheckStateChanged(self, ListItem.Index, GetFullPath(ListItem), fShellLink.SelectionList.IsPIDLSelected(pidl, dummy));
      finally
        //restore normal mouse cursor
        Screen.Cursor := OldCursor;
        Allocator.Free(pidl);
      end;//try..finally
      // call event that notifies about a chnanged checkbox
    end;
  end;//if
end;//MouseDown

procedure TJamShellList.SetDetails(aDetails: Boolean);
begin
  if FDetails = ADetails then exit;
  fDetails := ADetails;
  Refresh;
end;//SetDetails

// Set method for the ShowHidden property
{procedure TJamShellList.SetShowHidden(val: Boolean);
begin
  if val=fShowHidden then exit;
  fShowHidden := val;
  Refresh;
end;//SetShowHidden}

// Set method for the ShowFolders property
procedure TJamShellList.SetShowFolders(val: Boolean);
begin
  if val=fShowFolders then exit;
  fShowFolders := val;
  Refresh;
end;//SetShowFolders

procedure TJamShellList.SetShowParentFolder(val: Boolean);
begin
  if val=fShowParentFolder then exit;
  fShowParentFolder := val;
  Refresh;
end;//SetShowParentFolder

procedure TJamShellList.SetShowOptions(aValue: TJamShellShowOptions);
begin
  if aValue=fShowOptions then exit;
  fShowOptions := aValue;
  fShellBrowser.ShowErrorMessages := (soShowErrorMessages in fShowOptions);
  if not (soNoFillOnStartup in ShowOptions) or fInitialized or (csDesigning in ComponentState) then
    Refresh;
end;//SetShowOptions

procedure TJamShellList.SetThumbnails(aValue: Boolean);
begin
  if aValue = fThumbnails then exit;
  fThumbnails := aValue;
  if fThumbnails then begin
    LargeImages := fThumbnailImages;
    ViewStyle   := vsIcon;
  end//if
  else
    LargeImages := fLargeSystemImageList;
  Refresh;
end;

procedure TJamShellList.AddShellItem(Details: Boolean);
var i          : Integer;
    Item       : TListItem;
    CanAdd     : Boolean;
begin
  // First check if we need to add this item according to the property settings
  if not ShowFolders and fShellBrowser.IsFolder then exit;
  if not ShowObjectAccordingShowOptions(fShellBrowser, ShowOptions) then exit;

  // Perpare the TListItem and add it
  Item := Items.Add;
  Item.Caption := fShellBrowser.GetShellObjectName;// fill in the Caption now, since some searches rely on it. Subitems and icons get filled in later
  Item.Data       := TJamShellListItem.Create;
  TJamShellListItem(Item.Data).RelativePIDL := fShellBrowser.ItemIdList;
  TJamShellListItem(Item.Data).Tag := 1;  // for SmartRefresh
  TJamShellListItem(Item.Data).IsParentFolderItem := False;  // this is the ".." parent folder item

  // handle the OnAddItem event
  If Assigned(OnAddItem) then begin
    CanAdd := True;
    if Details then
      for i:=1 to Self.fNumColumns-1{do not fill user added colums} do
        Item.SubItems.Add(FShellBrowser.GetColumnText(i, False));
    OnAddItem(Item, CanAdd);
    if not CanAdd then begin
      Item.Delete;
      exit;
    end;
  end;//if
end;//AddItem

procedure TJamShellList.AddParentFolderItem(Caption: String);
var Item       : TListItem;
//    i          : Integer;
//    CanAdd     : Boolean;
begin
  if Assigned(ShellLink) and not ShellLink.ShowParentFolderItem then exit;//Do not show the parent folder item if another controls indicates (via TJamShellLink) not to do so
  if Self.SpecialFolder = SF_DESKTOP then exit;//Do not show the parent folder item if the current folder is the root of the shell namespace
  if Length(Caption)=0 then Caption := ' .. ';
  Item := Items.Add;
  Item.Caption      := Caption;
  Item.ImageIndex   := fSmallSystemImageList.GetFolderIconNumber;
  Item.Data         := TJamShellListItem.Create;
  Item.StateIndex   := Ord(ssNone);
  Item.OverlayIndex := -1;
  TJamShellListItem(Item.Data).RelativePIDL := nil;
  TJamShellListItem(Item.Data).Tag := 1;  // for SmartRefresh
  TJamShellListItem(Item.Data).IsParentFolderItem := True;  // this is the ".." parent folder item

  //OnAddItem event, in order to remain compatible with existing applications, we do not ask the user about this special item
{  If Assigned(OnAddItem) then begin
    CanAdd := True;
    if Details then
      for i:=1 to fColCount-1 do
        ;//Item.SubItems.Add(FShellBrowser.GetColumnText(i, False));
    OnAddItem(Item, CanAdd);
    if not CanAdd then begin
      Item.Delete;
      exit;
    end;
  end;//if}
end;//AddParenFolderItem

// Initializes the columns by querying information from the shell
procedure TJamShellList.InitShellColumns;

  procedure StoreColumnWidths;
  var i: Integer;
  begin
    for i:=0 to Columns.Count-1 do begin
      ColumnWidth[i]:=Columns[i].Width;
      if i>=High(ColumnWidth) then exit;
    end;//for
  end;//StoreColumnsWidthS

var col : TListColumn;
    Title: String;
    w   : Integer;
    alg   : TAlignment;
begin
  Columns.BeginUpdate;
  if FileSystemFolder then StoreColumnWidths;
  FileSystemFolder := Length(fShellBrowser.Folder)>0;
  Columns.Clear;
  fAvailableColCount := 0;
  Title := fShellBrowser.GetColumnText(fAvailableColCount, True);
  Repeat // while Length(Title)>0 do begin
    alg := FShellBrowser.GetColumnInfo(fAvailableColCount, w);
    if w>0 then begin  // Column is visible by default?
      col := Columns.Add;
      col.Caption := Title;
      col.Alignment := alg;
      if FileSystemFolder and (col.Index<High(ColumnWidth)) and (ColumnWidth[col.Index]>0) then
        col.Width := ColumnWidth[col.Index]
      else
        col.Width := w;
      ShellColumnNumber[col.Index] := fAvailableColCount;
    end;//if
    if not Details then break;//we don't want more than one column if the Details are turned off
    Inc(fAvailableColCount);
    Title := FShellBrowser.GetColumnText(fAvailableColCount, True);
  until Length(Title)<=0;//end;
  Columns.EndUpdate;
  fNumColumns := Columns.Count;{this is the number of system columns, save this value in order to not overwrite user added columns}
end;//InitShellColumns


// Fills a given ListView with data of the current folder
procedure TJamShellList.Refresh;
var old_cursor: TCursor;
begin
  if (csLoading in ComponentState) or not Enabled then exit;
  old_cursor := Screen.Cursor;
  Screen.Cursor := crHourGlass;
  Items.BeginUpdate;
  Items.Clear; // Clear list
  fThumbnailImages.Clear;
  InitShellColumns;
  if Assigned(OnCreateColumns) then OnCreateColumns(Self);

  While fShellBrowser.Next do begin // Enumerate Files
    AddShellItem(Details);
  end;//while

  if ShowParentFolder then // Show then parent folder item ".."?
    AddParentFolderItem('');

  if fReverseOrder then _Reverse := -1 else _Reverse := 1;
  Resort;
  UpdateColumnBitmap;
  Items.EndUpdate;
  if Assigned(OnPopulated) then OnPopulated(Self);
  fShellChangeNotifier.PIDL := Self.FolderIdList;
  fShellChangeNotifier.Enabled := True;
  Screen.Cursor := old_cursor;
end;//Refresh

procedure TJamShellList.Resort;
begin
  if fSortColumn>Columns.Count-1 then fSortColumn := 0;// the previous folder may have had more columns than this one
  if (SortColumn<fNumColumns) and not Assigned(OnCompare) then // is the column to be sorted a shell column?
    CustomSort(@ShellListCompareFunc, Integer(fShellBrowser.ShellFolder))
  else
    CustomSort(@ShellListCompareFunc, SortColumn);
end;

procedure TJamShellList.CNNotify(var Message: TWMNotify);
var Item: TListItem;
begin
  case Message.NMHdr.code of
  LVN_GETDISPINFO: begin
    with PLVDispInfo(Pointer(Message.NMHdr))^.item do begin
      if (mask and LVIF_PARAM) <> 0 then
        Item := TListItem(lParam)
      else
        Item := Items[IItem];

       if ((mask and LVIF_IMAGE) <> 0) and (iSubItem=0) and Assigned(Item.Data) then begin
         CompleteItemDetails(Item);
         mask := mask or LVIF_DI_SETITEM;//invariant icon, do not ask again
       end;//if (iSubItem=0)...
       Inherited;
    end;//with PLVDispInfo...
  end;//LVN_GETDISPINFO (case)

  LVN_BEGINDRAG: begin
    if OleDragDrop and Assigned(Selected) then
      BeginOleDrag(mbLeft);
  end;//LVN_BEGINDRAG

  LVN_BEGINRDRAG: begin
    if OleDragDrop and Assigned(Selected) then
      BeginOleDrag(mbRight);
  end;//LVN_BEGINRDRAG

  else//case
    Inherited;
  end;//case
end;//CNNotify


procedure TJamShellList.CompleteItemDetails(Item: TListItem);
var i         : Integer;
    thumbnail : TBitmap;
    pidl      : PItemIdList;
    bIsSubFolder : boolean;
    OldErrorMode: UINT;
begin
  // Prepare the TShellbrowser component
  FShellBrowser.ItemIdList := TJamShellListItem(Item.Data).RelativePidl;
  //Fill item and subitems
  if Assigned(Item) and Assigned(Item.Data) and Details and (not TJamShellListItem(Item.Data).IsParentFolderItem) then begin
    for i:=1 to Columns.Count-1 do begin
      item.Subitems.Add(FShellBrowser.GetColumnText(ShellColumnNumber[i], False))
    end;//for i
  end;//if

  //  I C O N
  if (ViewStyle = vsIcon) and Thumbnails then begin
    // Get T H U M B N A I L
    thumbnail := TBitmap.Create;
    thumbnail.Width  := fThumbnailImages.Width;
    thumbnail.Height := fThumbnailImages.Height;
    thumbnail.Canvas.Pen.Color := clSilver;
    thumbnail.Canvas.Brush.Style := bsClear;
    thumbnail.Canvas.Rectangle(0,0,thumbnail.Width,thumbnail.Height);
    thumbnail.Canvas.Rectangle(0,0,thumbnail.Width,thumbnail.Height);
    // draw the standard icon
    ImageList_Draw(fLargeSystemImageList.Handle, fShellBrowser.IconNumber,
      thumbnail.Canvas.Handle, (thumbnail.Width-fLargeSystemImageList.Width) div 2,
      (thumbnail.Height-fLargeSystemImageList.Height) div 2, ILD_NORMAL);//or ILD_TRANSPARENT
    Item.ImageIndex := fThumbnailImages.Add(thumbnail, nil);
    if Item.ImageIndex>=0 then begin
      With TJamThumbnailThread.Create(fShellBrowser, thumbnail, ThumbNailThreadDone) do begin
        Tag  := Item.ImageIndex; // After the thread finishes, we will replace this image index with the thumbnail image
        Tag2 := Integer(fShellBrowser.ShellFolder); // We can use this value to check, if after termination of the thread we are still in the same folder;
      end;//With
    end;//ifiImage>=0
  end//if (ViewStyle = vsIcon) and Thumbnails...
  else begin// get normal image number from system image list
    if not TJamShellListItem(Item.Data).IsParentFolderItem then// We have already set an image for this in AddPArentfolderItem()
       Item.ImageIndex := FShellBrowser.IconNumber
     else
       Item.ImageIndex := item.ImageIndex;
  end;//else

  // Checkboxes: Set selection icon of current item
  if Assigned(fShellLink) and CheckBoxes then begin
    pidl := ConcatItemIdLists(FolderIdList, TJamShellListItem(Item.Data).RelativePidl);
    item.StateIndex := Ord(fShellLink.SelectionList.IsPIDLSelected(pidl,bIsSubFolder));
    Allocator.Free(pidl);
  end;//if

  // Get Overlay Icon, Show Ghosted?
  OldErrorMode := SetErrorMode(SEM_FAILCRITICALERRORS);//  This prevents ugly error messages under Windows 2000
  Item.OverlayIndex := fShellBrowser.GetOverlayIndex;
  if (fShellBrowser.GetAttributes(SFGAO_HIDDEN or SFGAO_GHOSTED) and (SFGAO_HIDDEN or SFGAO_GHOSTED)) <> 0 then
    Item.Cut := True;
  TJamShellListItem(Item.Data).IsCompressed := (soColorCompressed in ShowOptions) and ((fShellBrowser.GetAttributes(SFGAO_COMPRESSED) and SFGAO_COMPRESSED) <> 0);
  TJamShellListItem(Item.Data).IsEncrypted  := (soColorEncrypted in ShowOptions) and ((fShellBrowser.GetAttributes(SFGAO_ENCRYPTED) and SFGAO_ENCRYPTED) <> 0);
  SetErrorMode(OldErrorMode);
end;//CompleteItemDetails

// Returns index of object based on its ItemIDList or -1 if object is not present
// The passed ItemIDList is freed afterwards
function TJamShellList.IndexOfPIDL(pidl: PItemIDList): Integer;
var item: TListItem;
begin
  Result := -1;
  if Items.Count > 0 then item := Items[0]
  else item := nil;
  while Assigned(item) do begin
    With TJamShellListItem(item.Data) do begin
      if Assigned(RelativePIDL) and (fShellBrowser.ShellFolder.CompareIDs(0, pidl, RelativePIDL) = 0) then
      begin
        Result := item.Index;
        break;
      end;//if
    end;//with
    item := Self.GetNextItem(item, sdAll, []);
  end;//while
  Allocator.Free(pidl);
end;//IndexOf

function TJamShellList.ItemOfPIDL(pidl: PItemIDList): TListItem;
var index: Integer;
begin
  Result := nil;
  index := IndexOfPIDL(pidl);
  if index>=0 then
    Result := Items[index]
end;//ItemOfPIDL

procedure TJamShellList.SmartRefresh;
var i      : Integer;
    item   : TListItem;
    cutfiles: TStrings;
    pidl   : PItemIdList;
    bIsSubFolder : boolean;
    temp: TFilename;

    // Returns the first TListItem which caption matchs the given string
    // The TCustomListView.FindCaption made problems and seemed to have some side effects
    function MyFindCaption(const aCaption: String): TListItem;
    begin
      if Items.Count<=0 then begin
        Result := nil;
        exit;
      end;//if
      Result := Items[0];
      while Assigned(Result) do begin
        if (CompareText(aCaption, Result.Caption)=0) and //Caption identical?
           (TJamShellListItem(Result.Data).Tag = 0) // Not yet marked as "present"?
        then break;
        Result := GetNextItem(Result, sdAll, []);
      end;//while
    end;

begin
  if (csLoading in ComponentState) or not Enabled then exit;
  if Items.Count>300 then begin Refresh; exit; end;//This is faster
  cutfiles := TStringList.Create;
  for i:=0 to Items.Count-1 do begin// Set all Tags to "not present"
    if not TJamShellListItem(Items[i].Data).IsParentFolderItem then
      TJamShellListItem(Items[i].Data).Tag := 0;
  end;

  While fShellBrowser.Next do begin // Enumerate folder again
    temp := fShellBrowser.GetShellObjectName;
    if Length(temp)>0 then
      item := MyFindCaption(temp)
    else
      item := nil;
    //fShellBrowser.ObjectName := temp; // This line is a workaround for a strange effect: Calling FindCaption changes the ObjectName property of fShellBrowser
    {pidl := fShellBrowser.ItemIDList;
    item := ItemOfPIDL(pidl); // This is slow
    Allocator.Free(pidl);}
    if Assigned(item) then // Set tag to "is present"
      TJamShellListItem(item.Data).Tag := 1
    else begin
      AddShellItem(Details);
    end;
  end;//while

  i:=0;
  while i<Items.Count do begin
    if TJamShellListItem(Items[i].Data).IsParentFolderItem then begin
     Inc(i);
     continue;
    end;//if

   //set StateImages
   if fCheckBoxes and Assigned(fShellLink) then begin
        pidl := ConcatItemIdLists(FolderIdList, TJamShellListItem(Items[i].Data).RelativePidl);
        Items[i].StateIndex := Ord(fShellLink.SelectionList.IsPIDLSelected(pidl,bIsSubFolder));
        Allocator.Free(pidl);
    end;

    if TJamShellListItem(Items[i].Data).Tag = 0 then begin
      if Items[i].Cut then cutfiles.Add(Path+Items[i].Caption);
      Items[i].Delete;
    end else
      Inc(i);
  end;//while
  if cutfiles.Count>0 then
    Operation([sopCut,sopRemove], cutfiles, '') //cutfiles will be freed inside Operation
  else
    cutfiles.Free;
end;//SmartRefresh

procedure TJamShellList.TimerChange(Sender: TObject);
begin
  fUpdateTimer.Enabled := False;
  if (SpecialFolder = SF_FILESYSTEMFOLDER) and (not DirectoryExists(Path)) then
    SpecialFolder := SF_DRIVES
  else
    SmartRefresh;
end;//TimerChange

procedure TJamShellList.ChangeNotification(Sender: TObject; Event: TNotificationEvent; path1, path2: String);
begin
  if Event in [neNetShare,neNetUnShare] then begin
    // perform a complete refresh now if a share has been created or deleted, in order to get the correct overlay icons
    fUpdateTimer.Enabled := False;
    Refresh;
  end//if
  else begin
    // perform a timer update later
    fUpdateTimer.Enabled := False;
    fUpdateTimer.Enabled := True;
  end;//else
end;//ChangeNotification

procedure TJamShellList.Delete(Item: TListItem);
var Data: TJamShellListItem;
begin
  if not Assigned(Item) then exit; // Sometimes delphi supplies us with an Item=0 ...
  // Free memory that is associated with each item
  Data := TJamShellListItem(Item.Data);
  if Assigned(Data) then begin
    if Assigned(Data.RelativePIDL) then
      Allocator.Free(Data.RelativePIDL);
    Item.Data := nil;
  end;//if
  Inherited;
  Data.Free;
end;//Delete

procedure TJamShellList.ColClick(Column: TListColumn);
begin
  SortColumn := Column.Index;
  Inherited;
end;//ColClick

function TJamShellList.GoUp: Boolean;
begin
  fShellBrowser.SelectParent;
  Refresh;
  InformPathChanged;
  Result := True;
end;//Refresh

function TJamShellList.CreateDir(Name: TFilename; EditMode: Boolean): Boolean;
var item: TListItem;
begin
  if Length(Name)<=0 then name := strNewFolder;
  Result := SysUtils.CreateDir(Path+Name);
  SHChangeNotify(SHCNE_MKDIR, SHCNF_PATH, PChar(Path+Name), nil);
  if EditMode then begin
    SmartRefresh;
    item := FindCaption(0, Name, False, True, False);
    if Assigned(item) then begin
      item.Selected := True;
      item.EditCaption;
    end;
  end;
end;//CreateDir

function TJamShellList.InvokeCommandOnSelected(Command: String): Boolean;
var i     : Integer;
    Files : TStrings;
    LinkTarget: String;
    op: TJamShellOperations;
    folder_pidl: PItemIdList;
begin
  if SelCount=0 then begin
    Result := False;
    exit;
  end;
  if (SelCount=1) and TJamShellListItem(Selected.Data).IsParentFolderItem then begin
    if UpperCase(Command)='DEFAULT' then begin
      GoUp;
    end;//if UpperCase
    Result := True;
    exit;
  end;//if
  if ReadOnly then
    fShellBrowser.OnRename := nil
  else
    fShellBrowser.OnRename := HandleRenameEvent;

  // Save file names for OnOperation event
  Files := nil;
  if (CompareText(command, 'paste')=0) then begin
    Files := GetFilenamesFromHandle(Clipboard.GetAsHandle(CF_HDROP))
  end else
    if (CompareText(command, 'delete')=0) then begin
      Files := TStringList.Create;
      for i:=0 to SelectedFiles.Count-1 do
        Files.Add(Path+SelectedFiles[i]);
    end;//if

  // different code for one and multiple selected objects
  if SelCount=1 then begin
    fShellBrowser.ItemIdList := TJamShellListItem(Selected.Data).RelativePIDL;
    if (CompareText(Command, 'default')=0) or (CompareText(Command, 'open')=0) then
    begin // Browse into folder
      LinkTarget := fShellBrowser.IsLinkToFolder;
      if fShellBrowser.IsFolder then begin
        fShellBrowser.BrowseObject;
        if assigned(FShellLink) then begin
          folder_pidl := fShellBrowser.FolderIdList;
          FShellLink.PathChanged(Self, folder_pidl);
          Allocator.Free(folder_pidl);
        end;//if
        Refresh;
        Result := True;
      end//if
      else if (Length(LinkTarget)>0) and DirectoryExists(LinkTarget) then begin
        fShellBrowser.Folder := LinkTarget;
        Refresh;
        if assigned(FShellLink) then begin
          folder_pidl := fShellBrowser.FolderIdList;
          FShellLink.PathChanged(Self, folder_pidl);
          Allocator.Free(folder_pidl);
        end;//if
        Result := True;
      end// else if
      else
        Result := fShellBrowser.InvokeContextMenuCommand(Command);
    end//if default/open
    else
      Result := fShellBrowser.InvokeContextMenuCommand(Command);
  end//if SelCount=1
  else begin
    PrepareMultiObjects;
    Result := fShellBrowser.InvokeContextMenuCommand(Command);
  end;//else
  if Result and (CompareText(command, 'delete')=0) then begin
    Operation([sopDelete,sopRemove], Files, '');
    FileChange(Self);
  end;//if 'delete'
  if Result and (CompareText(command, 'paste')=0) then begin
    op := [sopPaste,sopAdd];
    if Assigned(files) and ((files.Count>0) and not FileExists(files[0])) then
      op := op + [sopMove]
    else
      op := op + [sopCopy];
    Operation(op, Files, Path);
  end;//if 'paste'
  if Result and (CompareText(command, 'cut')=0) then begin
    for i:=0 to Items.Count-1 do
      if Items[i].Selected then
        Items[i].Cut := True;
  end;//if 'cut'
end;//InvokeCommandOnSelected


function TJamShellList.InvokeCommandOnFolder(Command: String): Boolean;
var Files: TStrings;
    op: TJamShellOperations;
    parent_shellbrowser: TShellBrowser;
begin
  Files := nil;
  // Save pasted files for later
  if (CompareText(command, 'paste')=0) then begin
    Files := GetFilenamesFromHandle(Clipboard.GetAsHandle(CF_HDROP));
  end;//if

  // Create a new TShellBrowser component for the parent folder
  parent_shellBrowser := TShellBrowser.Create(self);
  try
    parent_shellbrowser.FolderIdList := fshellbrowser.FolderIdList;
    parent_shellbrowser.SelectParent;
    Result := parent_shellbrowser.InvokeContextMenuCommand(command);
  finally
    parent_shellbrowser.Free;
  end;//try..finally

  // notify via the OnOperation event
  if Result and (CompareText(command, 'paste')=0) and Assigned(Files) then begin
    op := [sopPaste,sopAdd];
    if ((files.Count>0) and not FileExists(files[0])) then op := op + [sopMove]
    else op := op + [sopCopy];
    Operation(op, Files, Path);
  end;//if
  FileChange(Self);
end;//InvokeCommandOnFolder


function TJamShellList.PrepareMultiObjects: Boolean;
var i: Integer;
begin
  Result := False;
  if not Assigned(Selected) then exit;
  for i:=0 to SelectedFiles.Count-1 do begin
    fShellBrowser.MultiObjects.Add(SelectedFiles[i]);
    Result := True;
  end;//for
end;//PrepareMultiObjects

procedure TJamShellList.KeyDown( var key: Word;  aShiftState: TShiftState );
//var Files: TStrings;
begin
  Inherited;
  if not IsEditing then
    case key of
      vk_F2:     if Assigned(Selected) then InvokeCommandOnSelected('rename');
      vk_F5:     begin Refresh;   if Assigned(fShellLink) then fShellLink.Refresh(Self) end;
      vk_F10:    if (ssShift in aShiftState) and ShellContextMenu and Assigned(Selected) then
                   ShowContextMenu(ClientToScreen(Selected.DisplayRect(drSelectBounds).BottomRight));
      vk_Delete: if not ReadOnly then InvokeCommandOnSelected('delete');
      vk_Return: if(ssAlt in aShiftState) then begin
                   InvokeCommandOnSelected('properties');
                   key := 0;
                 end//if
                 else begin
                   InvokeCommandOnSelected('default');
                   key := 0;
                 end;
      Word('C'): if (ssCtrl in aShiftState) then begin
                   InvokeCommandOnSelected('copy');
                   key := 0;
                 end;//if
      Word('X'): if not ReadOnly and (ssCtrl in aShiftState) then begin
                   InvokeCommandOnSelected('cut');
                   key := 0;
                 end;
      Word('V'): if not ReadOnly and (ssCtrl in aShiftState) then begin
                   InvokeCommandOnFolder('paste');
                   key := 0;
                 end;
      Word('A'): if (ssCtrl in aShiftState) then begin
                   SelectAll;
                   key := 0;
                 end;
    end;//case

end;//KeyDown

procedure TJamShellList.KeyPress( var key: Char );
begin
  if not IsEditing then
    case key of
      #8:  begin
             GoUp;
             key := #0;
           end;
    end;
  inherited;
end;//KeyPress

procedure TJamShellList.SetFolderIdList(IdList: PItemIdList);
begin
  fShellBrowser.FolderIdList := IdList;
  if assigned(fShellLink) then
    fShellLink.PathChanged(Self, CopyItemIdList(fShellBrowser.FolderIdList));
  Refresh;
end;//SetFolderIdList

function  TJamShellList.GetFolderIdList: PItemIdList;
begin
  Result := fShellBrowser.FolderIdList;
end;//GetFolderIdList

function TJamShellList.CanEdit(Item: TListItem): Boolean;
begin
  Result := Inherited CanEdit(Item);
  fShellBrowser.ItemIdList := TJamShellListItem(Item.Data).RelativePidl;
  Result := Result and fShellBrowser.CanRename;
end;

procedure TJamShellList.Edit(const Item: TLVItem);
  function GetItem(Value: TLVItem): TListItem;
  begin
    with Value do
      if (mask and LVIF_PARAM) <> 0 then Result := TListItem(lParam)
      else Result := Items[IItem];
  end;

var
  S: Tfilename;
  EditItem: TListItem;
  Files: TStringList;
begin
  with Item do
  begin
    EditItem := GetItem(Item);
    if EditItem <> nil then begin
      fShellBrowser.ItemIdList := TJamShellListItem(EditItem.Data).RelativePIDL;
      Inherited;
      if not Assigned(pszText) then exit;
      S := EditItem.Caption;

      Files := TStringList.Create;
      Files.Add(GetFullPath(EditItem));
      fShellBrowser.RenameObject(S);
      EditItem.Caption := S;//pszText; //fShellBrowser.GetShellObjectName;
      Allocator.Free(TJamShellListItem(EditItem.Data).RelativePIDL);
      TJamShellListItem(EditItem.Data).RelativePIDL := fShellBrowser.ItemIdList;
      Change(EditItem, LVIF_TEXT);
      Operation([sopRename], Files, GetFullPath(EditItem));
      if ViewStyle=vsIcon then Refresh;
    end;
  end;
end;//Edit

procedure TJamShellList.Operation(op: TJamShellOperations; Files: TStrings; Destination: String);
begin
  if sopDelete in op then begin
    Items.BeginUpdate;
    while Assigned(Selected) do
      Selected.Delete;
    Items.EndUpdate;
  end;//if
  if Assigned(Files) and (Files.Count>0) and Assigned(OnOperation) then
    OnOperation(Self, op, Files, Destination);
  if Assigned(Files) then
    Files.Free;
  if (([sopMove, sopDelete, sopRemove, sopRename] * op) <> []) and Assigned(ShellLink) then
    ShellLink.SmartRefresh(Self);
end;//Operation

function TJamShellList.GetShellLink: TJamShellLink;
begin
  Result := fShellLink;
end;

procedure TJamShellList.SetShellLink(newValue: TJamShellLink);
begin
  if FShellLink <> newValue then begin
    if assigned(FShellLink) then
      FShellLink.UnregisterShellControl(Self);
    FShellLink := newValue;
    if assigned(FShellLink) then
      FShellLink.RegisterShellControl(Self);
  end;
end;

procedure TJamShellList.SetOleDragDrop(val: Boolean);
var DropTarget: IDropTarget;
begin
  fOleDragDrop := val;
  DropTarget := Self;
  if csDesigning in ComponentState then exit;
  if fOleDragDrop then begin
    if not (RegisterDragDrop(Self.Handle, DropTarget) = S_OK) then
      fOleDragDrop := False;
  end else begin
    RevokeDragDrop(Self.Handle);
  end;//else
end;//SetOleDragDrop

procedure TJamShellList.PathChanged(FolderPIDL: PItemIdList);
begin
  if assigned(FolderPIDL) then begin
    try
      fShellBrowser.FolderIdList := FolderPIDL;
      Refresh;
    except
      Items.Clear;
    end;
  end;
end;//PathChanged

procedure TJamShellList.FileChanged(FolderPIDL: PItemIdList; FilePIDL: PItemIdList);
begin
  PathChanged(FolderPIDL);
  SelectPidl(FilePidl);
end;//FileChanged

procedure TJamShellList.FileChange(Sender: TObject);
begin
  fUpdateTimer.Enabled := False;
  fUpdateTimer.Enabled := True;
end;//FileChange

procedure TJamShellList.Notification(AComponent: TComponent; operation: TOperation);
begin
  inherited Notification(AComponent, operation);
  if operation = opRemove then
  begin
    if AComponent = FShellLink then
      FShellLink := nil;
    if aComponent = fBackgroundPopupMenu then
      fBackgroundPopupMenu := nil;
  end;
end;//Notification

procedure TJamShellList.WMInitMenuPopup(var Message: TMessage);
begin
  Inherited;
  fShellBrowser.HandlePopupMessages(Message);
end;

procedure TJamShellList.WMMeasureItem(var Message: TMessage);
begin
  Inherited;
  fShellBrowser.HandlePopupMessages(Message);
end;

procedure TJamShellList.WMDrawItem(var Message: TMessage);
begin
  Inherited;
  fShellBrowser.HandlePopupMessages(Message);
end;

procedure TJamShellList.WMParentNotify(var Message: TWMParentNotify);
begin
  inherited;
  with Message do
    if (Event = WM_CREATE) and (FHeaderHandle = 0) then
    begin
      FHeaderHandle := ChildWnd;
      FDefHeaderProc := Pointer(GetWindowLong(FHeaderHandle, GWL_WNDPROC));
      SetWindowLong(FHeaderHandle, GWL_WNDPROC, LongInt(FHeaderInstance));
    end;
end;

procedure TJamShellList.WMCaptureChanged(var Message: TMessage);
begin
  UpdateColumnBitmap;
end;//CaptureChanged

procedure TJamShellList.SetFilter(const Pattern: String);
begin
  fShellBrowser.Filter := Pattern;
  Refresh;
end;//SetFilter

function  TJamShellList.GetFilter: String;
begin
  Result := fShellBrowser.Filter;
end;//GetFilter

procedure TJamShellList.HandleRenameEvent;
begin
  if Assigned(Selected) then Selected.EditCaption;
end;

function TJamShellList.GetSpecialFolder: TJamShellfolder;
begin
  Result := fShellBrowser.IsSpecialFolder;
  if (Result=SF_DRIVES) and (Length(Path)>0) then Result := SF_FILESYSTEMFOLDER;
end;//GetSpecialFolder

procedure TJamShellList.SetSpecialFolder(folder: TJamShellFolder);
var folder_pidl: PItemIdList;
begin
  if folder<>SF_FILESYSTEMFOLDER then begin
    fShellBrowser.BrowseSpecialFolder(folder);
    fInitialPath := '';
  end;
  Refresh;
  if assigned(FShellLink) and not (csLoading in ComponentState) then begin
    folder_pidl := fShellBrowser.FolderIdList;
    FShellLink.PathChanged(Self, folder_pidl);
    Allocator.Free(folder_pidl);
  end;//if
end;//SetSpecialFolder

function TJamShellList.GetVersion: String;
begin
  Result := ClassName + JAM_COMPONENT_VERSION;
end;//GetVersion

procedure TJamShellList.SetVersion(const s: String);
begin
  // empty
end;//SetVersion

//------------
function TJamShellList.GetItemSelectionState(i : Integer) : TJamSelectionState;
var StateIndex: Integer;
    ListItem : TListItem;
begin
  ListItem := Items[i];
  StateIndex := ListItem.StateIndex;
  Result := TJamSelectionState(StateIndex);
end;//GetItemSelectionState

function TJamShellList.SelectedFilesSize: Int64;
var i: Integer;
begin
  Result := 0;
  for i:=0 to Items.Count-1 do begin
    if Items[i].Selected and not TJamShellListItem(Items[i].Data).IsParentFolderItem then begin
      fShellBrowser.ItemIdList := TJamShellListItem(Items[i].Data).RelativePidl;
      Result := Result + fShellBrowser.GetFileSize;
    end;//if
  end;//for
end;

procedure TJamShellList.SetCheckBoxes2(Value : Boolean);
begin
  fCheckBoxes := Value;
  //Load selection state images
  if fCheckboxes then begin
    if not Assigned(StateImages) {and not (csDesigning in ComponentState)} then begin
      StateImages := TJamSelectionStateImageList.Create(Self)
    end
  end//if
  else if StateImages is TJamSelectionStateImageList then begin// do not override user defined state images
    StateImages.Free;
    StateImages := nil;
  end;//else
  if Checkboxes and not Assigned(ShellLink) and (csDesigning in ComponentState) and not (csLoading in Componentstate) then
    ShowMessage('You must now assign a TJAmShellLink to the ShellLink property of this components for the checkboxes to work!');
  //repaint view
  Refresh;
end;//SetCheckBoxes2

//-----------

procedure TJamShellList.BeginOleDrag(aButton: TMouseButton);
var pidls   : Array [0..60000] of PItemIdList;
    attr    : Array [0..60000] of UINT;
    fDropSource: IDropSource;
    fDataObject: IDataObject;
    effect, effect2: LongInt;
    i, counter: Integer;
    hr: HResult;
    op: TJamShellOperations;
begin
  counter := 0;
  // Collect all PItemIdLists of the selected ITems
  for i:=0 to Items.Count-1 do
    if Items[i].Selected and Assigned(Items[i].Data) and not TJAmShellListItem(Items[i].Data).IsParentFolderItem then begin
      pidls[counter] := TJamShellListItem(Items[i].Data).RelativePIDL;
      attr[counter]  := DRAGFLAGS;
      Inc(counter);
    end;//if
  if counter=0 then exit;
  // Get Drag Drop Attributes of these items
  fShellBrowser.ShellFolder.GetAttributesOf(counter, pidls[0], attr[0]);
  effect := DRAGFLAGS;
  for i:=0 to counter-1 do
    effect := effect and attr[i];
  // Store initially pressed mouse button
  case aButton of
    mbLeft  : fDragButton := MK_LBUTTON;
    mbRight : fDragButton := MK_RBUTTON;
    mbMiddle: fDragButton := MK_MBUTTON;
  end;

  try // Get IDataObject
    hr := fShellBrowser.ShellFolder.GetUIObjectOf(Self.Handle, counter, pidls[0], IID_IDataObject, nil, Pointer(fDataObject));
    if (hr<>NOERROR) then exit;
    DoDragDrop(fDataObject, Self, effect, effect2);
  finally
    if effect2<>DROPEFFECT_NONE then begin
      op := [sopDrag];
      if effect2=DROPEFFECT_COPY then op := op + [sopCopy];
      if effect2=DROPEFFECT_MOVE then op := op + [sopMove,sopRemove];
      Operation(op, GetFilenamesFromDataObject(fDataObject), '');
    end;
    fDropSource := nil;
    fDragButton := 0;
  end;
end;

function TJamShellList.GetDropTarget(item: TListItem): IDropTarget;
var hr: HResult;
    pidl : PItemIdList;
    tempShellBrowser : TShellBrowser;
begin
  if not Assigned(item) then begin
    // Get drop target for listed folder
    fShellBrowser.SelectParent;
    pidl := fShellBrowser.ItemIdList;
    hr := fShellBrowser.ShellFolder.GetUIObjectOf(Self.Handle, 1, pidl, IID_IDropTarget, nil, Pointer(Result));
    Allocator.Free(pidl);
    fShellBrowser.BrowseObject;
  end//if

  else if TJamShellListItem(Item.Data).IsParentFolderItem then begin
    // Duplicate our ShellBrowser
    tempShellBrowser := TShellBrowser.Create(Self);
    try
      tempShellBrowser.FolderIdList := fShellBrowser.FolderIdList;
      // Go up two directories
      tempShellBrowser.SelectParent;
      tempShellBrowser.SelectParent;
      // Get the drop target of the current folder's parent folder
      pidl := tempShellBrowser.ItemIdList;
      try
        hr := tempShellBrowser.ShellFolder.GetUIObjectOf(Self.Handle, 1, pidl, IID_IDropTarget, nil, Pointer(Result));
        //cleanup
      finally
        Allocator.Free(pidl);
      end;//try..finally
    finally
      tempShellBrowser.Free;
    end;//try..finally
  end//else if

  else begin
    // Get drop target for supplied TListItem
    hr := fShellBrowser.ShellFolder.GetUIObjectOf(Self.Handle, 1, TJamShellListItem(item.Data).RelativePIDL, IID_IDropTarget, nil, Pointer(Result));
  end;//else
  if hr <> NO_ERROR then Result := nil;
end;//GetDropTarget

// IDropTarget methods
function TJamShellList.DragEnter(const DataObj: IDataObject; grfKeyState: Longint;
    pt: TPoint; var dwEffect: Longint): HRESULT; StdCall;
begin
  //Result := DataObj.QueryGetData(HDropFormatEtc); // Files dropped?
  //if not (Result=S_OK) then exit;
  // Save DataObject
  fDataObj := DataObj;
  // Get IDropTarget for listed folder
  fDropTarget := GetDropTarget(nil);
  if Assigned(fDropTarget) then
    Result := fDropTarget.DragEnter(fDataObj, grfKeyState, pt, dwEffect)
  else begin
    Result := S_OK;
    dwEffect := DROPEFFECT_NONE;
  end;//else
  fLastAutoScroll := GetTickCount;
end;//DragEnter

function TJamShellList.DragOver(grfKeyState: Longint; pt: TPoint; var dwEffect: Longint): HRESULT;
var NewDropItem : TListItem;
begin
  if ReadOnly then begin
    dwEffect :=  DROPEFFECT_NONE;
    Result := S_OK;
    exit;
  end;//if
  pt := ScreenToClient(pt);
  NewDropItem := GetItemAt(pt.X, pt.Y);
  fDropButton := grfKeyState and (MK_LBUTTON or MK_RBUTTON or MK_MBUTTON);
  if fCreateLinkOnDrop then grfKEyState := grfKeyState or $20{MK_ALT};
  if NewDropItem<>fDropItem then begin
    if Assigned(fDropItem) then fDropItem.DropTarget := False;
    fDropTarget2 := nil;
    fDropItem := NewDropItem;
    if Assigned(fDropItem) then begin
      fDropTarget2 := GetDropTarget(fDropItem);
      if not Assigned(fDropTarget2) or (fDropTarget2.DragEnter(fDataObj, grfKeyState, pt, dwEffect) <> S_OK) then
        fDropItem := nil
      else
        fDropItem.DropTarget := True;
    end;
    Update;
  end;

  //Auto scroll
  if Windows.GetTickCount > (fLastAutoScroll + AUTOSCROLL_DELAY_MS) then begin
    CheckAutoScroll(Self, pt);
    fLastAutoScroll := GetTickCount;
  end;//if

  if Assigned(fDropTarget2) then
    Result := fDropTarget2.DragOver(grfKeyState, pt, dwEffect)
  else if Assigned(fDropTarget) then begin
    if (fDragButton>0) and (grfKeyState and MK_RBUTTON=0) then begin // Currently Dragging?
      Result := S_OK;
      dwEffect :=  DROPEFFECT_NONE;
    end else
      Result := fDropTarget.DragOver(grfKeyState, pt, dwEffect)
  end else begin
    Result := S_OK;
    dwEffect :=  DROPEFFECT_NONE;
  end;//else

end;//DragOver

function TJamShellList.DragLeave: HRESULT;
begin
  if Assigned(fDropItem) then fDropItem.DropTarget := False;
  fDataObj     := nil;
  fDropTarget  := nil;
  fDropTarget2 := nil;
  fDropItem    := nil;
  fDropButton  := 0;
  Result       := S_OK;
end;//DragLeave

function TJamShellList.Drop(const dataObj: IDataObject; grfKeyState: Longint; pt: TPoint; var dwEffect: Longint): HRESULT;
var op: TJamShellOperations;
    files: TStrings;
    ExecuteDrop: Boolean;
begin
  Result := E_UNEXPECTED;
  if fCreateLinkOnDrop then grfKeyState := grfKeyState or $20{MK_ALT};
  files := GetFilenamesFromDataObject(dataobj);
  ExecuteDrop := True;
  if Assigned(fDropTarget2) then begin// Drop on a certain item
    if Assigned(OnBeforeShellDrop) then OnBeforeShellDrop(self, fDropItem, files, ExecuteDrop);
    if ExecuteDrop then
      Result := fDropTarget2.Drop(dataObj, grfKeyState, pt, dwEffect)
  end
  else if Assigned(fDropTarget) then begin // Drop on background
    if Assigned(OnBeforeShellDrop) then OnBeforeShellDrop(self, Self, files, ExecuteDrop);
    if ExecuteDrop then
      Result := fDropTarget.Drop(dataObj, grfKeyState, pt, dwEffect)
  end;

  if Succeeded(Result) and ExecuteDrop then begin
    op := [sopDrop];
    if (dwEffect<>DROPEFFECT_NONE) then begin
      // Generate OnOperation event
      if dwEffect=DROPEFFECT_MOVE then op := op + [sopMove];
      if dwEffect=DROPEFFECT_COPY then op := op + [sopCopy];
      if Assigned(fDropTarget2) then // Drop on a certain item
        Operation(op, GetFilenamesFromDataObject(dataobj), Path+fDropItem.Caption)
      else // Drop on background
        Operation(op, GetFilenamesFromDataObject(dataobj), Path);
    end else if IsNT and ExecuteDrop then begin
      // dwEffect might be DROPEFFECT_NONE undert NT+ although the file(s) have been moved. See: http://support.microsoft.com/support/kb/articles/Q182/2/19.ASP?LN=EN-US&SD=g
      // Workaround for this problem
      if Assigned(files) and ((files.Count>0) and not FileExists(files[0])) then begin
        // OK, the file has really benn moved
        dwEffect:=DROPEFFECT_MOVE;
        op := op + [sopMove];
        if Assigned(fDropTarget2) then // Drop on a certain item
          Operation(op, files, Path+fDropItem.Caption)
        else // Drop on background
          Operation(op, files, Path);
      end;//if files.Count>0
    end//if IsNT (Workaround)
    else
      if Assigned(files) then files.Free;
  end;//if Succeeded
  // Clean up
  DragLeave;
end;

// IDropSource methods
function TJamShellList.QueryContinueDrag(fEscapePressed: Bool;  grfKeyState: Longint): HResult;
const BUTTONS = (MK_LBUTTON or MK_MBUTTON or MK_RBUTTON);
begin
  if fEscapePressed or (( (fDragButton xor BUTTONS) and grfKeyState) <> 0) then
    result := DRAGDROP_S_CANCEL
  else if (grfKeyState and fDragButton) = 0 then
    result := DRAGDROP_S_DROP
  else
    result := S_OK;
end;

function TJamShellList.GiveFeedback(dwEffect: Longint): HResult;
begin
  result := DRAGDROP_S_USEDEFAULTCURSORS;
end;

function TJamShellList.IsCustomDrawn(Target: TCustomDrawTarget;
  Stage: TCustomDrawStage): Boolean;
begin
  if (Target=dtItem) and (Stage=cdPrePaint) then
    Result := true
  else
    Result := inherited IsCustomDrawn(Target, Stage);
end;

function TJamShellList.CustomDrawItem(Item: TListItem;
  State: TCustomDrawState; Stage: TCustomDrawStage): Boolean;
begin
  if  Assigned(Item) and Assigned(Item.Data) then begin
    try
      if (soColorCompressed in fShowOptions) and TJamShellListItem(Item.Data).IsCompressed then begin
        Canvas.Font.Color := clBlue;
      end;//if
      if (soColorEncrypted in fShowOptions) and TJamShellListItem(Item.Data).IsEncrypted then begin
        Canvas.Font.Color := clGreen;
      end;//if
    except end;
  end;//if
  Result := inherited CustomDrawItem(Item, State, Stage);
end;

procedure TJamShellList.SetColumnBitmap(Index: Integer; ReverseOrder: Boolean);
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

procedure TJamShellList.SetThumbnailHeight(const Value: integer);
begin
  fThumbNailImages.Height := Value;
end;

function TJamShellList.GetThumbnailHeight: integer;
begin
  Result := fThumbNailImages.Height;
end;

procedure TJamShellList.SetThumbnailWidth(const Value: integer);
begin
  fThumbNailImages.Width := Value;
end;

function TJamShellList.GetThumbnailWidth: integer;
begin
  Result := fThumbNailImages.Width;
end;

procedure TJamShellList.SelectAll;
{$ifndef _VCL_6_UP}
var i: Integer;
begin
  Items.BeginUpdate;
  for i:=0 to Items.Count-1 do
    if not TJAmShellListItem(Items[i].Data).IsParentFolderItem then
      Items[i].Selected := True;
  Items.EndUpdate;
{$ELSE}
begin
  Inherited;
{$endif}
  SetFocus;
end;//SelectAll

{$IFDEF _VCL_5_UP}
procedure TJamShellList.CMHintShow(var Message: TMessage);
var Item: TListItem;
    ItemRect: TRect;
    InfoTip: string;
begin
  with TCMHintShow(Message) do begin
    Item := GetItemAt(HintInfo.CursorPos.X, HintInfo.CursorPos.Y);
    if Assigned(Item) and Assigned(Item.Data) and ShowHint and (not TJamShellListItem(Item.Data).IsParentFolderItem) then begin
      fShellBrowser.ItemIdList := TJamShellListItem(Item.Data).RelativePidl;
      InfoTip := fShellBrowser.GetInfoTip;
      DoInfoTip(Item, InfoTip);
      ItemRect := Item.DisplayRect(drBounds);
      ItemRect.TopLeft := ClientToScreen(ItemRect.TopLeft);
      ItemRect.BottomRight := ClientToScreen(ItemRect.BottomRight);
      with HintInfo^ do begin
        HintInfo.CursorRect := ItemRect;
        HintInfo.HintStr := InfoTip;
        HintPos.Y := CursorRect.Top + GetSystemMetrics(SM_CYCURSOR);
        HintPos.X := CursorRect.Left + GetSystemMetrics(SM_CXCURSOR);
        HintInfo.HintMaxWidth := ClientWidth;
        Message.Result := 0;
      end;//with
    end;//if
  end;//with
end;
{$ENDIF}

{ TJamShellTree }

function ShellTreeCompareFunc(aNode1, aNode2: TTreeNode; ishf: IShellFolder): Integer; stdcall;
var h: HResult;
begin
  h := ishf.CompareIds( 0, TJamShellTreeItem(aNode1.Data).RelativePIDL, TJamShellTreeItem(aNode2.Data).RelativePIDL);
  if Succeeded(h) then
    result := SmallInt(HResultCode(h))
  else
    result := 0;
end;//ShellTreeCompareFunc

constructor TJamShellTree.Create(AOwner: TComponent);
begin
  Inherited Create(AOwner);
  fInitialized := False;
  fAllowExpand := not (csDesigning in ComponentState);
  fShellBrowser := TShellBrowser.Create(Self);
  Images := TJamSystemImageList.Create(Self);
  fShellBrowser.FileSystemOnly := False;
  ChangeDelay := 100;
  fShellLink := nil;
  Width := 200;
  Height := 300;
  HideSelection := False;
  fRootedAt := SF_DESKTOP;
  fOleDragDrop := True;
  fContextMenu := True;
  //fShowHidden := True;
  fShowOptions := [soShowNethood, soShowRecycleBin, soShowErrorMessages];
  fMultipleRoots := False;
  ShowRoot := False;
  fInitialPath := '';
  fInitialFolder := SF_DRIVES;
  ExpandOnSelected := False;
  fHistory := TPidlHistory.Create;
  fIsMoving := false;
  fCheckBoxes := false;
  RightClickSelect := True;
  DoubleBuffered := True;
  // create the shell change notifier
  fShellChangeNotifier := TJamShellChangeNotifier.Create(Self);
  fShellChangeNotifier.EventFilter := [neDriveAdd, neDriveRemove, neShellDriveAdd, neMediaInsert, neMediaRemove, neFolderCreate, neFolderDelete, neFolderRename, neFolderUpdate, neNetShare, neNetUnshare];
  fShellChangeNotifier.OnChangePIDL := ChangeNotification;
  fShellChangeNotifier.Recursive := False;
end;//Create

destructor TJamShellTree.Destroy;
begin
  fShellBrowser.Free;
  Images.Free;
  fHistory.Free;
  fShellChangeNotifier.Free;
  inherited Destroy;
end;//Destroy

procedure TJamShellTree.CreateWnd;
var  LogFont : TLOGFONT;
     h       : THandle;
begin
  Inherited;

  if fInitialized then begin
    // Delphi recreates the control after drag & dock operations or after
    // a change of the BorderStyle property. The recreated control will have a
    // different handle and the folowing code needs to be executed.
    if Assigned(FShellLink) then FShellLink.RegisterShellControl(Self);// we need to register here too, because if this control is embedded in a frame, DestroyWnd and CreateWnd may be called more than one time
    if Items.Count>0 then RefreshNode(Items[0], True);
    OleDragDrop := OleDragDrop;
    exit;
  end;

  // Get icon font
  if SystemParametersInfo(SPI_GETICONTITLELOGFONT, sizeof(LogFont), @LogFont, 0) then
  begin
    h := CreateFontIndirect(LogFont);
    Font.Handle := h;
  end;//if

  fShellBrowser.Initialize;
  fInitialized := True;

  if csDesigning in ComponentState then begin
    //if Items.Count=0 then RootedAt := RootedAt; //Populate Tree
    Refresh;
  end;//if
end;//CreateWnd

procedure TJamShellTree.Loaded;
var dummy   : Boolean;
begin
  Inherited;
  //if OleDragDrop=True then OleDragDrop := True; // Workaround: if BorderStye=bsNone Delphi recreates the control and the new handle isn't registered for Drag&Drop any more
  if not (soNoFillOnStartup in ShowOptions) or (csDesigning in ComponentState) then begin
    if Length(fInitialPath)>0 then
      SelectedFolder := fInitialPath
    else if fInitialFolder<>SF_UNKNOWN then
      SpecialFolder := fInitialFolder;
    // distribute selected folders among connected shell controls
    InformPathChanged(Selected);
  end;

  if (Items.Count>0) then begin
    if not (soNoFillOnStartup in ShowOptions) or (csDesigning in ComponentState) then
      Items[0].Expand(False);
    //Show selection state image. We need to do this here, because in CreasteWnd or SetRootedAt the ShellLink property may not be set.
    if Assigned(fShellLink) and CheckBoxes then
      Items[0].StateIndex := Ord(fShellLink.SelectionList.IsPIDLSelected(TJamShellTreeItem(Items[0].Data).AbsolutePIDL,dummy));
  end;//if
end;//Loaded

procedure TJamShellTree.DestroyWnd;
begin
  if assigned(FShellLink) then
    FShellLink.UnregisterShellControl(Self);
  Inherited;
end;//DestroyWnd

procedure TJamShellTree.SetCheckBoxes(value: Boolean);
begin
  fCheckBoxes := value;
  if fCheckboxes then begin
    if not Assigned(StateImages) {and not (csDesigning in ComponentState)} then begin
      StateImages := TJamSelectionStateImageList.Create(Self)
    end
  end//if
  else if StateImages is TJamSelectionStateImageList then begin// do not override user defined state images
    StateImages.Free;
    StateImages := nil;
  end;//else

  if Checkboxes and not Assigned(ShellLink) and (csDesigning in ComponentState) and not (csLoading in Componentstate) then
    ShowMessage('You must now assign a TJAmShellLink to the ShellLink property of this components for the checkboxes to work!');
  //refresh nodes
  if Items.Count>0 then RefreshNode(Items[0],true);
end;//SetCheckBoxes

function TJamShellTree.CanExpand(aNode: TTreeNode): Boolean;
begin                                                         // We want to allow expqnding the first level always, extremely useful if the initially selected folder is e.g. "My Documents"
  Result := (Inherited CanExpand(aNode)) and (fAllowExpand or (aNode.Level=0) and not (csLoading in ComponentState));
  fIsExpanding := True;
  if Result then Expand(aNode);
end;//CanExpand

procedure TJamShellTree.Expand(aNode: TTreeNode);
var old_cursor: TCursor;
begin
  // For some reasons that we do not yet have figured out yet, the VCL sometimes
  // calls Expand 2 times for each expand. fIsExpanding should prevent that
  if aNode.Count>0 then begin //Alredy filled?
    if not fIsExpanding then
      //RefreshNode(aNode, False) // extremely slows down a second expand
    else
      fIsExpanding := False;
  end else begin
    old_cursor := Screen.Cursor;
    Screen.Cursor := crHourglass;
    Items.BeginUpdate;
    fShellBrowser.FolderIdList := TJamShellTreeItem(aNode.Data).AbsolutePIDL;
    // fill branch
    While fShellBrowser.Next do begin
      if not (soShowFiles in fShowOptions) and not fShellBrowser.IsFolder then continue;
      AddItem(aNode);
    end;//while
    aNode.CustomSort(@ShellTreeCompareFunc, Integer(fShellBrowser.ShellFolder));
    aNode.HasChildren := aNode.Count>0;
    Items.EndUpdate;
    if aNode.Level>0 then
      Self.fShellChangeNotifier.Directories.Add(fShellBrowser.Folder);
    Screen.Cursor := old_cursor;
  end;//else
  Inherited;
end;//ExpandNode

procedure TJamShellTree.CompleteItemDetails(Node: TTreeNode);
var pidl : PItemIdList;
    bIsSubFolder : boolean;
    OldErrorMode: UINT;
begin
  Node.ImageIndex := fShellBrowser.IconNumber;
  Node.SelectedIndex := fShellBrowser.SelectedIconNumber;
  if (soShowFiles in fShowOptions) then
    Node.HasChildren := fShellBrowser.IsFolder
  else
    Node.HasChildren := fShellBrowser.HasSubFolders;

  OldErrorMode := SetErrorMode(SEM_FAILCRITICALERRORS);//  This prevents ugly error messages under Windows 2000
  if (fShellBrowser.GetAttributes(SFGAO_HIDDEN or SFGAO_GHOSTED) and (SFGAO_HIDDEN or SFGAO_GHOSTED)) > 0 then
    Node.Cut := True;
  TJamShellTreeItem(Node.Data).IsCompressed := ((fShellBrowser.GetAttributes(SFGAO_COMPRESSED) and SFGAO_COMPRESSED) <> 0);
  TJamShellTreeItem(Node.Data).IsEncrypted  := ((fShellBrowser.GetAttributes(SFGAO_ENCRYPTED) and SFGAO_ENCRYPTED) <> 0);
  SetErrorMode(OldErrorMode);

  //Show selection state image
  if Assigned(fShellLink) and CheckBoxes then begin
    pidl := TJamShellTreeItem(Node.Data).AbsolutePIDL;
    Node.StateIndex := Ord(fShellLink.SelectionList.IsPIDLSelected(pidl,bIsSubFolder));
  end;

  // trigger event
  if Assigned(OnUpdatedFolder) then
    OnUpdatedFolder(Self, Node);
end;//CompleteItemDetails

function TJamShellTree.AddItem(Parent: TTreeNode): TTreeNode;
var NewNode: TTreeNode;
    CanAdd : Boolean;
begin
  Result := nil;
  // First check if we need to add this item according to the property settings
  if not ShowObjectAccordingShowOptions(fShellBrowser, ShowOptions) then exit;
  // Perpare the TTreeNode and add it
  NewNode := Items.AddChild(Parent, fShellBrowser.GetShellObjectName);
  NewNode.Data := TJamShellTreeItem.Create;
  With TJamShellTreeItem(NewNode.Data) do begin
    RelativePIDL := fShellBrowser.ItemIDList;
    AbsolutePIDL := CopyItemIdList(fShellBrowser.AbsoluteItemIdList);
    Tag := 1; // Necessary for RefreshNode
    ParentShellFolder := fShellBrowser.ShellFolder;
    ShellFolder  := nil;//used for root node only
    IsFolder := fShellBrowser.IsFolder;
  end;
  CompleteItemDetails(NewNode);

  // Call the OnAddItem event and see if this node should be added or not
  if Assigned(OnAddFolder) then begin
    CanAdd := True;
    OnAddFolder(NewNode, GetFullPath(NewNode), CanAdd);
    if not CanAdd then begin NewNode.Delete; exit; end;
  end;//if

  Result := NewNode;
end;

procedure TJamShellTree.Delete(ANode: TTreeNode);
var TheData: TJamShellTreeItem;
begin
  TheData := TJamShellTreeItem(aNode.Data);
  // There is a bug in the VCL of Delphi 3: When the BorderStyle property is
  // changed or the window is reparented or docked, the VCL
  // recreates the control and the Delete method is called for each node,
  // although they don't get deleted. Then the shell information in the Data
  // property is lost. If you intend to change the BorderStyle property in
  // Delphi 3 at runtime, you should comment out the following lines
  // BTW, Delphi 6 has a protected property CreateWndRestoreswhich which is True
  // when the control is recreated
  if {$ifdef _VCL_6_UP} (not CreateWndRestores or Application.Terminated{CreateWndRestores is True if application terminates}) and {$endif} Assigned(TheData) then With TheData do begin
    if RelativePIDL<>DesktopIdList then
      Allocator.Free(RelativePIDL);
    if AbsolutePIDL<>DesktopIdList then
      Allocator.Free(AbsolutePIDL);
    ParentShellfolder := nil; // free memory
    ShellFolder := nil;
    Free;
  end;//with, if
  aNode.Data := nil;
  Inherited;
end;

procedure TJamShellTree.MouseDown( aButton: TMouseButton;  aShift: TShiftState;  x, y: Integer );
var tmp : Integer;
    node: TTreeNode;
begin
  node := GetNodeAt(x,y); // Let's see if a node was hit
  Inherited;

  if (aButton = mbLeft) and (ssDouble in aShift) and (not Assigned(OnDblClick) or not Assigned(Owner)) and Assigned(node) and Assigned(node.Data) then begin
      if csLoading in ComponentState then begin
        tmp := node.Index;
        Loaded; //Works around a strange Delphi bug when BorderStyle = bsNone
        if (tmp>=0) and (tmp<Items.Count) then Items[tmp].Selected := True;
      end;
      fShellBrowser.AbsoluteItemIdList := TJamShellTreeItem(node.Data).AbsolutePIDL;
      if (soShowFiles in fShowOptions) and not fShellBrowser.IsFolder then
        InvokeCommandOnSelected('default');//Execute the default action if the user clicked on a file
  end;//if
end;//MouseDown

function TJamShellTree.GetShellLink: TJamShellLink;
begin
  Result := fShellLink;
end;

procedure TJamShellTree.SetShellLink(newValue: TJamShellLink);
begin
  if FShellLink <> newValue then
  begin
    if assigned(FShellLink) then
      FShellLink.UnregisterShellControl(Self);
    FShellLink := newValue;
    if assigned(FShellLink) then begin
      FShellLink.RegisterShellControl(Self);
    end;
  end;
end;//SeJAMShellLink

procedure TJamShellTree.Notification(AComponent: TComponent; operation: TOperation);
begin
  inherited Notification(AComponent, operation);
  if operation = opRemove then
  begin
    if AComponent = FShellLink then
      FShellLink := nil;
  end;
end;//Notification

function TJamShellTree.GetFullPath(node: TTreeNode): String;
begin
  Result := '';
  if not Assigned(node) or not Assigned(node.Data) then exit;
  if (Node.Level=0) and (RootedAt=SF_DESKTOP) and (csDesigning in ComponentState) then exit; //Do not return the path to the Desktop folder if it is selected in the Tree as root node as this will produce problems with the SelectedFolder property
  Result := GetPathFromPIDL(TJamShellTreeItem(node.data).AbsolutePIDL);
end;

function TJAmShellTree.CanChange(Node: TTreeNode): Boolean;
begin
  Result := inherited CanChange(Node);
  if Result and (soShowErrorMEssages in ShowOptions) and Assigned(Node) then begin
    try
      fShellBrowser.AbsoluteItemIdList := TJamShellTreeItem(Node.Data).AbsolutePIDL;
      if not fShellBrowser.IsFolder then exit;
      // If its a folder, brwose into it in order to see if it's valid
      Result := fShellBrowser.BrowseObject {and fShellBrowser.Next will not work correctly with empty folders};
    except
      Result := False;
    end;//try..except
  end;//if
end;

procedure TJamShellTree.Change(Node: TTreeNode);
begin
  if not fIsMoving and assigned(Selected) then
    fHistory.Add(SelectedItemIDList);
  Inherited;
  InformPathChanged(Node);
  if ExpandOnSelected then Node.Expand(False);
  ChangeDelay := 100;
end;//Change

procedure TJamShellTree.Move(Delta: integer);
begin
  fIsMoving := true;
  ChangeDelay := 0;
  if Delta > 0 then
    fHistory.MoveForward(Delta)
  else
    fHistory.MoveBack(abs(Delta));
  SelectedItemIDList := fHistory.CurrentItemIDList;
  fIsMoving := false;
end;//MoveForward

function TJamShellTree.IsMovePossible(Delta: integer): Boolean;
begin
  if Delta > 0 then begin
                                //end of list?
    if (fHistory.Count-(fHistory.Position+1) >= Delta) then
      Result := true
    else
      Result := false;
  end else begin 
    if (fHistory.Position >= abs(Delta)) then
      Result := true
    else
      Result := false;
  end;//if delta
end;

function TJamShellTree.GetItemSelectionState(index : Integer) : TJamSelectionState;
var StateIndex: Integer;
    TreeNode : TTreeNode;
begin
  TreeNode := Items[index];
  StateIndex := TreeNode.StateIndex;
  Result := TJamSelectionState(StateIndex);
end;//GetItemSelectionState

procedure TJamShellTree.TimerChange(Sender: TObject);
begin
  InformPathChanged(Selected);
end;//TimerChange

procedure TJamShellTree.InformPathChanged(Node: TTreeNode);
begin
  if not Assigned(ShellLink) or not Assigned(Node) or not Assigned(Node.Data) then exit;
  ShellLink.ShowParentFolderItem := Node.Level>0;
  if Assigned(Node) and Assigned(Node.Data) and not (csLoading in ComponentState) then begin
    if (soShowFiles in fShowOptions) and not TJamShellTreeItem(Node.Data).IsFolder then
      fShellLink.FileChanged(Self, TJamShellTreeItem(Node.Parent.Data).AbsolutePIDL, TJamShellTreeItem(Node.Data).RelativePIDL)
    else
      fShellLink.PathChanged(Self, TJamShellTreeItem(Node.Data).AbsolutePIDL);
  end;
end;//InformPAthChanged

function TJamShellTree.InvokeCommandOnSelected(Command: String): Boolean;
var Files: TStrings;
    op: TJamShellOperations;
begin
  Result := False;
  if not Assigned(Selected) then exit;
  if ReadOnly then
    fShellBrowser.OnRename := nil
  else
    fShellBrowser.OnRename := HandleRenameEvent;
  // Save file names for OnOperation event
  if (CompareText(command, 'paste')=0) then
    Files := GetFilenamesFromHandle(Clipboard.GetAsHandle(CF_HDROP))
  else begin
    Files := TStringList.Create;
    Files.Add(SelectedFolder);
  end;//else

  if Assigned(Selected.Data) then begin
    fShellBrowser.AbsoluteItemIdList := TJamShellTreeItem(Selected.Data).AbsolutePIDL;
    Result := fShellBrowser.InvokeContextMenuCommand(Command);
  end//if
  else Result := True;

  if Result and (CompareText(command, 'delete')=0) then begin
    ChangeDelay := 0;
    //Selected.Delete; this is now done automatically by ChangeNotification
    Operation([sopDelete,sopRemove], Files, '');
    Files := nil;
  end;//if 'delete'
  if Result and (CompareText(command, 'paste')=0) then begin
    Application.ProcessMessages;
    SmartRefresh;
    op := [sopPaste,sopAdd];
    if Assigned(files) then begin
      if (files.Count>0) and not FileExists(files[0]) then op := op + [sopMove]
      else op := op + [sopCopy];
    end;//if Assigned(files)
    Operation(op, Files, SelectedFolder);
    Files := nil;
  end;//if 'paste'
  if Result and (CompareText(command, 'cut')=0) then
    Selected.Cut := True;
  Files.Free;
end;

procedure TJamShellTree.WMRButtonUp(var Message: TWMRButtonUp);
var p: TPoint;
begin
  if not Assigned(Selected) or not ShellContextMenu then begin
    Inherited;
    exit;
  end;
{$ifdef _VCL_5_UP}
  if Message.XPos>0 then
    p := Point(Message.XPos,Message.YPos)
  else p := ClientToScreen(Selected.DisplayRect(True).BottomRight); // The context menu keyboard key was used
{$else}
  p := ClientToScreen(Point(Message.XPos,Message.YPos));
{$endif}
  ShowContextMenu(p);
end;//WMRButtonUp

procedure TJamShellTree.CreateDir(path: String; foldername: String; editmode: Boolean);
var i: Integer;
    n: TTreeNode;
begin
  if Length(path)=0 then begin
    exit;
  end;//if
  path := EnsureBackslash(path);
  if Length(foldername)=0 then foldername := strNewFolder;
  ForceDirectories(path+foldername);
  SHChangeNotify(SHCNE_MKDIR, SHCNF_PATH, PChar(path+foldername), nil);
  SelectedFolder := path;
  Selected.Expand(False);
  RefreshNode(Selected, False);
  for i:=0 to Selected.Count-1 do begin
    n := Selected.Item[i];
    if CompareText(n.Text, foldername) = 0 then begin
      if EditMode then
        n.EditText;
      break;
    end;//if CompareText
  end;//for
end;//CreateDir


function TJamShellTree.ShowContextMenu(p: TPoint): String;
var DropFiles: TStrings;
    DelFiles : TStrings;
    op: TJamShellOperations;
begin
  if not Assigned(Selected) or not Assigned(Selected.Data) then exit;
  if Assigned(Selected.Parent) and Assigned(Selected.Parent.Data) then begin
    fShellBrowser.FolderIdList := TJamShellTreeItem(Selected.Parent.Data).AbsolutePIDL;
    fShellBrowser.ItemIdList   := TJamShellTreeItem(Selected.Data).RelativePIDL;
  end else begin
    // For topmost object, e.g. desktop
    fShellBrowser.FolderIdList := TJamShellTreeItem(Selected.Data).AbsolutePIDL;
    fShellBrowser.SelectParent;
  end;//else
  if ReadOnly then
    fShellBrowser.OnRename := nil
  else
    fShellBrowser.OnRename := HandleRenameEvent;
  // Save file names for OnOperation event
  DropFiles := GetFilenamesFromHandle(Clipboard.GetAsHandle(CF_HDROP));
  DelFiles := TStringList.Create;
  DelFiles.Add(SelectedFolder); // Save for OnOperation Event
  fShellBrowser.ReadOnly := Self.ReadOnly;
  fShellBrowser.ShowContextMenuOnTop := soShowContextMenuOnTop in ShowOptions;

  //  if Assigned(PopupMenu) then PopupMenu.Autopopup := False; // This line can e bad, if the user wants to use the popupmenu for anything else and relies on the AutoPopup property to be true. All seems to work fine without this line too.
  Result := fShellBrowser.ShowContextMenu(p, PopupMenu);
  if CompareText(Result, 'delete')=0 then begin
    ChangeDelay := 0;
    //Selected.Delete; node is deleted automatically by ChangeNotification
    Operation([sopDelete,sopRemove], DelFiles, '');
    DelFiles := nil;
  end;
  if CompareText(Result, 'cut')=0 then
    Selected.Cut := True
  else if CompareText(Result, 'paste')=0 then begin
    Application.ProcessMessages;
    SmartRefresh;
    op := [sopPaste,sopAdd];
    if Assigned(DropFiles) and ((DropFiles.Count>0) and not FileExists(DropFiles[0])) then
      op := op + [sopMove]
    else
      op := op + [sopCopy];
    Operation(op, DropFiles, SelectedFolder);
    DropFiles := nil;
  end;
  if Assigned(DropFiles) then DropFiles.Free;
  if Assigned(DelFiles) then DelFiles.Free;
end;//ShowContextMenu

function  TJamShellTree.GetOnContextMenuSelect: TOnContextMenuSelectEvent;
begin
  Result := fShellBrowser.OnContextMenuSelect;
end;//GetOnContextMenuSelect

procedure TJamShellTree.SetOnContextMenuSelect(anEvent: TOnContextMenuSelectEvent);
begin
  fShellBrowser.OnContextMenuSelect := anEvent;
end;//SetOnContextMenuSelect

procedure TJamShellTree.WMLButtonDown(var Message: TWMRButtonUp);
var node: TTreeNode;
    Rect: TRect;
    pidl: PItemIdList;
    old_cursor: TCursor;
    dummy: Boolean;
    selection_state: TJamSelectionState;// current checkbox state of clicked item
    ScrollInfo: TScrollInfo;
begin
  // add item to selection
  node := GetNodeAt(Message.XPos,Message.YPos); // Let's see if a node was hit
  if Assigned(fShellLink) and Assigned(node) and CheckBoxes then begin
    Rect := node.DisplayRect(false);
    ScrollInfo.fMask := SIF_POS;
    if not GetScrollInfo(Self.Handle, SB_HORZ, ScrollInfo) then
      ScrollInfo.nPos := 0;
    //check if click is in the state image
    if (Message.XPos  + ScrollInfo.nPos >= Rect.TopLeft.X + (Indent * (node.Level + Ord(ShowRoot))))
    and (Message.XPos + ScrollInfo.nPos < Rect.TopLeft.X + StateImages.Width + (Indent * (node.Level + Ord(ShowRoot))))
    and (Message.YPos < Rect.TopLeft.Y + StateImages.Height)
    then begin
      //set hourglass
      old_cursor := Screen.Cursor;
      Screen.Cursor := crHourglass;
      try
        pidl := TJamShellTreeItem(node.Data).AbsolutePIDL;
        selection_state := GetItemSelectionState(node.AbsoluteIndex);
        if selection_state=ssNone then exit; // Cannot be checked, nothing to do
        try
          fShellLink.SelectionList.BeginUpdate;
          if selection_state = ssChecked then
            fShellLink.SelectionList.RemovePIDLFromSelection(pidl)
          else if selection_state in [ssUnchecked,ssGrayed] then begin
            fShellLink.SelectionList.AddPIDLToSelection(pidl);
            fShellLink.SelectionList.AddPIDLToSelection(fShellLink.SelectionList.CompletePIDLSelected(pidl));
          end;
          //Set state images
          SetParentNodeSelectionState(node);
          SetChildNodeSelectionState(node);
        finally
          fShellLink.SelectionList.EndUpdate; // refreshes the checkboxes
        end;
        // call event that notifies about a chnaged checkbox
        if Assigned(OnCheckStateChanged) then OnCheckStateChanged(self, node.AbsoluteIndex, GetFullPath(node), fShellLink.SelectionList.IsPIDLSelected(pidl, dummy));
        Message.Msg := 0;// this message has been processed
      finally
        //set back old mouse cursor
        Screen.Cursor := old_cursor;
      end;
    end;
  end;//if

  Inherited;
end;//WMLButtonDown

procedure TJamShellTree.WMInitMenuPopup(var Message: TMessage);
begin
  Inherited;
  fShellBrowser.HandlePopupMessages(Message);
end;

procedure TJamShellTree.WMMeasureItem(var Message: TMessage);
begin
  Inherited;
  fShellBrowser.HandlePopupMessages(Message);
end;

procedure TJamShellTree.WMDrawItem(var Message: TMessage);
begin
  Inherited;
  fShellBrowser.HandlePopupMessages(Message);
end;

function TJamShellTree.GoUp: Boolean;
var node: TTreeNode;
begin
  Result := False;
  if Assigned(Selected) then
    if Assigned(Selected.Parent) then begin
      node := Selected.Parent;
      node.Selected := True;
      InformPathChanged(node);
      Result := True;
    end;//if
end;//GoUp

procedure TJamShellTree.SetRootedAt(Root: TJamShellFolder);
var rootnode: TTreeNode;
    old_cursor: TCursor;
begin
  fRootedAt := Root;

  old_cursor := Screen.Cursor;
  try
    Screen.Cursor := crHourGlass;
    Items.BeginUpdate;
    Selected := nil;
    if not MultipleRoots then Items.Clear;
    rootnode := Items.Add(nil, '');
    rootnode.Data := TJamShellTreeItem.Create;
    if Root=SF_DESKTOP then begin
      With TJamShellTreeItem(rootnode.Data) do begin
        RelativePIDL := DesktopIdList;
        AbsolutePIDL := DesktopIdList;
        IsFolder     := True;
        ShellFolder  := Desktop;
        ParentShellFolder := Desktop;
      end;//with
      rootnode.ImageIndex := fShellBrowser.GetDesktopIconIndex;
      rootnode.SelectedIndex := fShellBrowser.GetDesktopIconIndex;
      rootnode.Text := fShellBrowser.GetDesktopName;
      rootnode.HasChildren := True;
    end else begin
      if Root=SF_FILESYSTEMFOLDER then
        fShellBrowser.Folder := fRootedAtFileSystemFolder
      else
        fShellBrowser.BrowseSpecialFolder(Root);
      With TJamShellTreeItem(rootnode.Data) do begin
        RelativePIDL := fShellBrowser.FolderIdList;
        AbsolutePIDL := fShellBrowser.FolderIdList;
        IsFolder     := True;
        ShellFolder  := fShellBrowser.ShellFolder;
        fShellBrowser.SelectParent;
        ParentShellFolder := fShellBrowser.ShellFolder;
      end;//with
      rootnode.ImageIndex := fShellBrowser.IconNumber;
      rootnode.SelectedIndex := fShellBrowser.SelectedIconNumber;
      rootnode.Text := fShellBrowser.GetShellObjectName;
      rootnode.HasChildren := fShellBrowser.HasSubFolders or (soShowFiles in fShowOptions);
    end;//else
    if not (csLoading in ComponentState) then begin
      rootnode.Expand(False);
      rootnode.Selected := True;
    end;//if
    fShellChangeNotifier.PIDL := fShellBrowser.FolderIdList;

    if Root<>SF_FILESYSTEMFOLDER then RootedAtFileSystemFolder := '';

  finally
    Items.EndUpdate;
    Screen.Cursor := old_cursor;
  end;//try
end;

procedure TJamShellTree.PathChanged(FolderPIDL: PItemIdList);
var hr      : HResult;
begin
  if assigned(FolderPIDL) then begin
    hr := Desktop.CompareIDs(0, DesktopIdList, FolderPIDL);
    if hr=0 then begin
      // We need to do this, because otherwise the TJAmShellTree will point to C:\Documents and Settings\username\Desktop
      SpecialFolder := SF_DESKTOP;
      exit;
    end;
    GotoFolderIdList(FolderPidl);
  end;//if
end;//PathChanged

procedure TJamShellTree.FileChanged(FolderPIDL: PItemIdList; FilePIDL: PItemIdList);
begin
  PathChanged(FolderPIDL);
end;//FileChanged

// Gets called, if the private fShellChangeNotifier reports a change event
procedure TJamShellTree.ChangeNotification(Sender: TObject; Event: TNotificationEvent; pidl1, pidl2: PItemIdList);
begin
  if csLoading in ComponentState then exit;
  if Event in [neFileDelete, neFolderDelete, neDriveRemove] then
    GotoFolderIdList(pidl1, gaDelete)
  else if Event in [neFolderUpdate,neFolderCreate,neFileCreate,neNetShare,neNetUnshare] then
    // Remove comments around neFolderUpdate if you want to receive really all updates
    GotoFolderIdList(pidl1, gaRefresh)
  else if Event in [neFolderRename] then begin
    GotoFolderIdList(pidl1, gaRefreshParent);
    GotoFolderIdList(pidl2, gaRefreshParent);
  end
  else
    GotoFolderIdList(pidl1, gaRefreshParent);
end;//ChangeNotification

// if RefreshOnly is True, no expanding will take place and the final node will not be selected
function TJamShellTree.GotoFolderIdList(const ItemIdList: PItemIdList; Action: TGotoFolderIdAction = gaSelect): Boolean;
var node      : TTreeNode;
    rootnode  : TTreeNode;
    i         : Integer;
    oldvalue  : Boolean;
    old_cursor: TCursor;
    Match     : Boolean;
    part_pidl : PItemIdList;
    pidl_size : Integer;
    start_idlist_depth : Integer;
begin
  Result := False;
  if not Assigned(ItemIdList) then exit;
  Match := False; node := nil; // Do some initializations
  old_cursor := Screen.Cursor;
  Screen.Cursor := crHourGlass;
  Items.BeginUpdate;
  oldvalue := fAllowExpand; // Save old value
  fAllowExpand := not (Action = gaRefresh); // Allow Expanding also in designing mode if it not a refresh only
  rootnode := Items.GetFirstNode;         // Select root folder
  while Assigned(rootnode) do begin
    node := rootnode;
    Match := False;
    // Is the root node the one we are looking for?
    if Desktop.CompareIds(0, ItemIdList, TJamShellTreeItem(node.data).AbsolutePIDL)=0 then break;
    start_idlist_depth := GetItemIdListDepth(TJamShellTreeItem(node.Data).AbsolutePIDL);// If the root is not the Desktop,
    part_pidl := GetItemIdListPart(ItemIdList, Node.Level+start_idlist_depth);
    pidl_size := GetItemIdListDepth(ItemIdList);

    //OutputDebugString(PChar(GetPathFromPidl(part_pidl)));
    while Assigned(node) and (node.Level+start_idlist_depth < pidl_size) do begin
      if Action=gaSelect then begin // expand only if folder should get selected
        node.HasChildren := True;
        node.Expand(False);
      end//if
      else begin
        if not node.Expanded and node.HasChildren then begin
          node.DeleteChildren;
          Node.HasChildren := True;
        end;
      end;//else

      Match := False;
      for i:=0 to node.Count-1 do begin
        // Let the shell compare both ItemIdLists and see if they are equal
        if TJamShellTreeItem(node[i].data).ParentShellFolder.CompareIds(0, part_pidl, TJamShellTreeItem(node[i].data).RelativePIDL)=0 then begin
          Allocator.Free(part_pidl);
          node := node[i];
          part_pidl := GetItemIdListPart(ItemIdList, node.Level+start_idlist_depth);
          Match := True;
          break;
        end;
      end;//for i
      if not Match then break;
    end;//while

    if Match then
      break
    else begin
      //We did not reach the given folder but only one of its parents
      if Action in [gaDelete,gaRefreshParent] then Action := gaRefresh;// don't delete but refresh the parent folder we reached
      if IsNetworkPidl(ItemIdList) then begin
        // Hidden shares like \\Server\C$ will not be found that way and have to be added manually
        // Make the folder the active folder in our ShellBrowser object
        fShellBrowser.AbsoluteItemIDList := ItemIdList;
        fShellBrowser.FolderIDList := TJamShellTreeItem(node.data).AbsolutePIDL;
        fShellBrowser.ItemIDList := part_pidl;
        // Add the new node manually
        node := AddItem(node);
        Match := True;
        break;
      end;
    end;//else
    Allocator.Free(part_pidl);
    rootnode := rootnode.GetNextSibling;
  end;//while

  fAllowExpand := oldvalue;  // restore old value of fAllowExpand
  if Assigned(node) then begin
    case Action of
      gaRefresh      : RefreshNode(node, False);
      gaRefreshParent: if Assigned(Node.parent) then Refreshnode(node.Parent, false);
      gaDelete       : begin
        if Node.Selected then ChangeDelay := 0;
        node.Delete;
      end;//gaDelete
      gaSelect       : begin
        ChangeDelay := 0;
        node.Selected := True;
        node.MakeVisible;
      end;//gaSelect
    end;//case
  end;//if Assigned(node)
  Items.EndUpdate;
  Screen.Cursor := old_cursor;
  Result := Match;
end;//GotoFolderIdList

function TJamShellTree.GetRootNode(const node: TTreeNode): TTreeNode;
begin
  Result := nil;
  if not Assigned(node) then exit;
  Result := node;
  while Assigned(Result.Parent) do
    Result := Result.Parent;
end;//GetRootNode;

function TJamShellTree.GetSelectedFolder: String;
begin
  if csLoading in ComponentState then begin
    Result := fInitialPath;
    exit;
  end;
  Result := '';
  if not Assigned(Selected) or not Assigned(Selected.Data) then exit;
  Result := GetFullPath(Selected);
  if (Length(Result)=0) and not (csDesigning in ComponentState) and (SpecialFolder<>SF_FILESYSTEMFOLDER)  then
    Result := ShellBrowser.GetPathFromSpecialFolder(SpecialFolder);
end;//GetSelectedFolder

procedure TJamShellTree.SetSelectedFolder(aPath: String);
var tmp          : array[0..MAX_PATH] of WideChar;
    ulEaten,
    ulAttribs    : ULONG;
    hr           : HResult;
    pidl         : PItemIdList;
    rootnode     : TTreeNode;
    Success      : Boolean;
begin
  // Do not update and expand the tree during initialization
  if (csLoading in ComponentState) then begin
    if fInitialFolder in [SF_DRIVES,SF_UNKNOWN,SF_FILESYSTEMFOLDER] then begin
      fInitialPath := aPath;
      fInitialFolder := SF_FILESYSTEMFOLDER;
    end;//if SF_DRIVES
    exit;
  end;//if csLoading

  // Empty string? => Select "My Computer" and exit
  if Length(aPath)=0 then begin
    if RootedAt=SF_DESKTOP then begin
      SpecialFolder := SF_DRIVES;
    end else
      Items[0].Selected := True;
    exit;
  end;

  // iterate through the root node and see if one of their ShellFolders is able to browse the given path
  rootnode := Items.GetFirstNode;
  if not Assigned(rootnode) then exit;
  // Convert the path to Unicode as ParseDisplayName() only accepts Unicode strings
  StringToWideChar(apath, tmp, High(tmp));
  repeat
    ulAttribs := 0;
    try
      hr := Desktop.ParseDisplayName(Handle, nil, @tmp[0], ulEaten, pidl, ulAttribs);
      Success := Assigned(pidl) and GotoFolderIdList(pidl);
    finally
      if Assigned(pidl) then Allocator.Free(pidl);
    end;//try..finally
    rootnode := rootnode.getNextSibling;
  until Success or not Assigned(rootnode);

  // final step: Go to resulting PItemIdList or raise exception in case of error
  if not Succeeded(hr) and not (csLoading in ComponentState) and (soShowErrorMessages in ShowOptions) then begin
    ShowMessage(GetErrorMessageText(hr)+': ' + aPath);
  end;//if
end;//SetSelectedFolder

procedure TJamShellTree.Edit(const Item: TTVItem);
  function GetItem(Value: TTVItem): TTreeNode;
  begin
    with Value do
      if (mask and TVIF_PARAM) <> 0 then Result := TTreeNode(lParam)
      else Result := Items.GetNode(hItem);
  end;
var
  S: TFilename;
  EditItem: TTreeNode;
  Files: TStrings;
  WasExpanded : Boolean;
begin
  with Item do
  begin
    EditItem := GetItem(Item);
    if not Assigned(Item.pszText) then begin
      if Assigned(OnEditCanceled) then OnEditCanceled(Self, EditItem);
      exit;
    end;//if
    if Assigned(EditItem) and Assigned(EditItem.Data) then begin
      Inherited;
      S := EditItem.Text;
      Files := TStringList.Create;
      Files.Add(GetFullPath(EditItem));
      fShellBrowser.AbsoluteItemIdList := TJamShellTreeItem(EditItem.data).AbsolutePIDL;
      fShellBrowser.RenameObject(S);
      EditItem.Text := fShellBrowser.GetShellObjectName;
      With TJamShellTreeItem(EditItem.Data) do begin
        // Update ItemIdList of the renamed folder
        Allocator.Free(RelativePIDL);
        Allocator.Free(AbsolutePIDL);
        RelativePIDL := fShellBrowser.ItemIDList;
        AbsolutePIDL := ConcatItemIdLists(fShellBrowser.FolderIdList, RelativePIDL);
        // The itemIdLists of the subfolders are invalid too, we need to refresh them
        WasExpanded := EditItem.Expanded;
        EditItem.DeleteChildren;
        RefreshNode(EditItem, True);
        Operation([sopRename], Files, GetFullPath(EditItem));
        EditItem.Expanded := WasExpanded;
        // update linkeded components if present
        if assigned(fShellLink) and Assigned(AbsolutePIDL) then
          fShellLink.PathChanged(Self, AbsolutePIDL);
      end;//with
    end//if
  end;//with
end;//Edit

function TJamShellTree.CanEdit(Node: TTreeNode): Boolean;
begin
  Result := Inherited CanEdit(Node);
  if not Result or not Assigned(Node.Data) then exit;
  fShellBrowser.AbsoluteItemIdList := TJamShellTreeItem(Node.data).AbsolutePIDL;
  Result := fShellBrowser.CanRename;
end;

procedure TJamShellTree.Operation(op: TJamShellOperations; Folders: TStrings; Destination: String);
begin
  if Assigned(OnOperation) and Assigned(Folders) and (Folders.Count>0) then
    OnOperation(Self, op, Folders, Destination);
  Folders.Free;
end;//Operation

procedure TJamShellTree.KeyDown( var key: Word;  aShiftState: TShiftState );
var Files: TStrings;
begin
  if not IsEditing then
    case key of
      vk_F2:     if Assigned(Selected) then InvokeCommandOnSelected('rename');
      vk_F5:     begin Refresh; if Assigned(fShellLink) then fShellLink.Refresh(Self) end;
      vk_F10:    if (ssShift in aShiftState) and ShellContextMenu and Assigned(Selected) then
                   ShowContextMenu(ClientToScreen(Selected.DisplayRect(True).BottomRight));
      vk_Delete: if not ReadOnly then InvokeCommandOnSelected('delete');
      vk_Return: if(ssAlt in aShiftState) then begin
                   InvokeCommandOnSelected('properties');
                   key := 0;
                 end;//if
      Word('C'): if (ssCtrl in aShiftState) then begin
                   InvokeCommandOnSelected('copy');
                   key := 0;
                 end;
      Word('X'): if not ReadOnly and (ssCtrl in aShiftState) then begin
                   InvokeCommandOnSelected('cut');
                   key := 0;
                 end;
      Word('V'): if not ReadOnly and (ssCtrl in aShiftState) then begin
                   Files := GetFilenamesFromHandle(Clipboard.GetAsHandle(CF_HDROP));
                   InvokeCommandOnSelected('paste');
                   Operation([sopPaste,sopAdd], Files, GetFullPath(Selected));
                   key := 0;
                 end;
      Word('A'): if (ssCtrl in aShiftState) then begin
                   if Assigned(fShellLink) then fShellLink.SelectAll(Self);
                   key := 0;
                 end;
    end;// case

  ChangeDelay := 600;
  Inherited;
end;//KeyDown

procedure TJamShellTree.KeyPress( var key: Char );
begin
  if key in [#3,#22,#24] {is generated when the user presses Ctrl+C/X/V and produces a beep} then key := #0;
  ChangeDelay := 600;
  inherited;
end;//KeyPress

procedure TJamShellTree.Refresh;
var OldCursor: TCursor;
begin
  OldCursor := Screen.Cursor;
  Screen.Cursor := crHourGlass;
  try
    Application.ProcessMessages; // First finish all operations
    Items.BeginUpdate;
    try
      if Items.Count<=0 then
        RootedAt := RootedAt;//create root node if necessary
      if Items.Count>0 then
        RefreshNode(Items[0], True);
    finally
      Items.EndUpdate;
    end;//try..finally
  finally
    Screen.Cursor := OldCursor;
  end;//try.finnlly
end;//Refresh

procedure TJamShellTree.SmartRefresh;
var node: TTreeNode;
    i   : Integer;
begin
  if not Assigned(Selected) {or (not Selected.Expanded and (Selected.Count=0))} then exit;
  Application.ProcessMessages; // First finish all operations
  Items.BeginUpdate;
  try
    node := Selected;
    if Assigned(node) and (Length(node.Text)<=0) and Assigned(node.Parent) then
      node := node.Parent;
    RefreshNode(node, True);

    i:=0; // Search for Nodes marked as 'Cut' and check if they are still there
    while i<Items.Count do begin
      if Items[i].Cut then
        RefreshNode(Items[i].Parent, True);
      Inc(i);
    end;
    if CheckBoxes and Assigned(fShellLink) then
      SetParentNodeSelectionState(node);
  finally
    Items.EndUpdate;
  end;
end;//SmartRefresh

procedure TJamShellTree.RefreshNode(Node: TTreeNode; Recursive: Boolean);

  function IndexOf(const Text: String): Integer; // very slow!!
  var n: TTreeNode;
  begin
    Result := -1;
    n := Node.GetFirstChild;
    while Assigned(n) do begin
      if Text=n.Text then begin
        Result := n.Index;
        exit;
      end;//if
      n := n.GetNextChild(n);
    end;//while
  end;//IndexOf

var i      : Integer;
    index  : Integer;
    changes: Boolean;
//    dummy  : Boolean;
    newsubnode,
    subnode: TTreeNode;
begin
  if csLoading in ComponentState then exit;
  Changes := False;
  if (not Assigned(Node)) or (not TJamShellTreeItem(Node.data).IsFolder) then exit;
  for i:=0 to Node.Count-1 do // Set all Tags to "not present"
    TJamShellTreeItem(Node.Item[i].Data).Tag := 0;

  fShellBrowser.AbsoluteItemIdList :=  TJamShellTreeItem(Node.Data).AbsolutePIDL;
  CompleteItemDetails(Node);
  if Node.Count=0 then exit;
  fShellBrowser.BrowseObject;
  if not Node.Expanded then begin
    Node.DeleteChildren;
    Node.HasChildren := True;
    exit;
  end;//if

  While fShellBrowser.Next do begin // Enumerate folder again
    if not ShowObjectAccordingShowOptions(fShellBrowser, ShowOptions) then continue;

    index := IndexOf(fShellBrowser.GetShellObjectName);
    if index>=0 then begin// Set tag to "is present"
      TJamShellTreeItem(Node.Item[index].Data).Tag := 1;
      Node.Item[Index].HasChildren := ((soShowFiles in fShowOptions) and fShellBrowser.IsFolder) or fShellBrowser.HasSubFolders;
    end else begin
      if not Self.IsEditing then AddItem(Node);// Adding a node while the user edits a name will terminate the edit mode
      Changes := True;
    end;
  end;//while

  subnode := Node.getFirstChild;
  while Assigned(subnode) do begin
    newsubnode := subnode.getNextSibling;
    if TJamShellTreeItem(subnode.Data).Tag = 0 then begin
      subnode.Delete;
    end else begin
      if Recursive then begin
    //    if subnode.Expanded then
          RefreshNode(subnode, Recursive)
{        else if subnode.Count>0 then begin
          subnode.DeleteChildren;
          subnode.HasChildren := True;
        end;//Expanded}
      end;//if Recursive
      //set StateImages (checkboxes), Ovelay icons, etc.
{      fShellBrowser.ItemIdList := TJamShellTreeItem(subnode.Data).RelativePIDL;
      if (fShellBrowser.GetAttributes(SFGAO_HIDDEN or SFGAO_GHOSTED) and (SFGAO_HIDDEN or SFGAO_GHOSTED)) > 0 then
        subnode.Cut := True;
      subnode.OverlayIndex := fShellBrowser.GetOverlayIndex;
      if CheckBoxes and Assigned(fShellLink) then begin
        subnode.StateIndex := Ord(fShellLink.SelectionList.IsPIDLSelected(TJamShellTreeItem(subnode.Data).AbsolutePIDL, dummy));
      end;}
    end;//else
    // next node
    subnode := newsubnode;
  end;//while

  if Changes then begin
    Node.CustomSort(@ShellTreeCompareFunc, Integer(fShellBrowser.ShellFolder));
  end;
end;//RefreshNode

procedure TJamShellTree.HandleRenameEvent;
begin
  if Assigned(Selected) then Selected.EditText;
end;//HandleRenameEvent

function TJamShellTree.GetSelectedItemIdList: PITemIdList;
begin
  if Assigned(Selected) and Assigned(Selected.Data) then
    Result := CopyItemIdList(TJAmShellTreeItem(Selected.Data).AbsolutePIDL)
  else
    Result := nil;
end;

procedure TJamShellTree.SetSelectedItemIdList(const Value: PITemIdList);
begin
  GotoFolderIdList(Value);
end;


//sets the state images according to state in the TJamSelectionlist
procedure TJamShellTree.SetParentNodeSelectionState(const node : TTreeNode);
var pidl : PItemIdList;
    bIsSubFolder : boolean;
begin
  //if parent folder does not exist, we are finished
  if not Assigned(node.Parent) then exit;
  pidl := TJamShellTreeItem(node.Data).AbsolutePIDL;
  node.StateIndex := Ord(fShellLink.SelectionList.IsPIDLSelected(pidl,bIsSubFolder));
  SetParentNodeSelectionState(node.Parent);
end;

procedure TJamShellTree.SetChildNodeSelectionState(const node : TTreeNode);
var pidl : PItemIdList;
    bIsSubFolder : boolean;
    tmp : TTreeNode;
begin
  pidl := TJamShellTreeItem(node.Data).AbsolutePIDL;
  node.StateIndex := Ord(fShellLink.SelectionList.IsPIDLSelected(pidl,bIsSubFolder));
  //childs?expanded?
  tmp := node.getFirstChild;
  if not Assigned(tmp) or not node.Expanded then exit;
  repeat
    SetChildNodeSelectionState(tmp);
    tmp := node.GetNextChild(tmp);
  until not Assigned(tmp);
end;


function TJamShellTree.GetSpecialFolder: TJamShellfolder;
begin
  if csLoading in ComponentState then begin
    Result := fInitialFolder;
    exit;
  end;//if
  Result := SF_UNKNOWN;
  if not Assigned(Selected) or not Assigned(Selected.Data) then exit;
  fShellBrowser.FolderIdList := TJamShellTreeItem(Selected.Data).AbsolutePIDL;
  Result := fShellBrowser.IsSpecialFolder;
  //if (Result=SF_DRIVES) and (Length(SelectedFolder)>0) then Result := SF_FILESYSTEMFOLDER;
end;//GetSpecialFolder

procedure TJamShellTree.SetSpecialFolder(folder: TJamShellFolder);
var pidl: PItemIdList;
begin
  if (csLoading in ComponentState) then begin
    fInitialFolder := folder;
    if not (folder in [SF_FILESYSTEMFOLDER,SF_UNKNOWN]) then
      fInitialPath := '';
    exit;
  end;//if
  if folder=SF_FILESYSTEMFOLDER then begin
    exit;
  end;//if
  fShellBrowser.BrowseSpecialFolder(folder);
  pidl := fShellBrowser.FolderIdList;
  GotoFolderIdList(pidl);
  Allocator.Free(pidl);
end;//SetSpecialFolder

procedure TJamShellTree.SetRootedAtFileSystemFolder(aPath: String);
begin
  fRootedAtFileSystemFolder := aPath;
  if not DirectoryExists(aPath) then exit;
  RootedAt := SF_FILESYSTEMFOLDER;
end;//SetRootedAtFileSystemFolder

procedure TJamShellTree.CNNotify(var Message: TWMNotify);

  function GetNodeFromItem(const Item: TTVItem): TTreeNode;
  begin
    with Item do
      if (state and TVIF_PARAM) <> 0 then Result := Pointer(lParam)
      else Result := Items.GetNode(hItem);
  end;

begin
  case Message.NMHdr.code of
  TVN_BEGINDRAG, TVN_BEGINRDRAG:
    if OleDragDrop then begin
      with PNMTreeView(Pointer(Message.NMHdr))^ do
         fDragNode := GetNodeFromItem(ItemNew);
      if Assigned(fDragNode) and Assigned(fDragNode.Parent) then
        if Message.NMHdr.code = TVN_BEGINDRAG then
          BeginOleDrag(mbLeft)
        else
          BeginOleDrag(mbRight);
        fDragNode := nil;
    end else
      inherited;
  else
    inherited;
  end;//case
end;//CNNotify

function TJamShellTree.GetVersion: String;
begin
  Result := ClassName + JAM_COMPONENT_VERSION;
end;//GetVersion

procedure TJamShellTree.SetVersion(s: String);
begin
  // empty
end;//SetVersion

procedure TJamShellTree.SetShowOptions(aValue: TJamShellShowOptions);
begin
  if aValue=fShowOptions then exit;
  fShowOptions := aValue;
  fShellBrowser.ShowErrorMessages := (soShowErrorMessages in fShowOptions);
  if soShowFiles in ShowOptions then begin
    fShellChangeNotifier.EventFilter := fShellChangeNotifier.EventFilter + [neFileCreate, neFileDelete, neFileRename]
  end;//if soShowFiles
  Refresh;
end;//SetShowOptions

procedure TJamShellTree.SetFileSystemOnly(aValue: Boolean);
begin
  fShellBrowser.FileSystemOnly := aValue;
  Refresh;
end;//SetFileSystemOnly

function TJamShellTree.GetFileSystemOnly: Boolean;
begin
  Result := fShellBrowser.FileSystemOnly;
end;//GetFileSystemOnly

procedure TJamShellTree.SetFilter(Pattern: String);
begin
  fShellBrowser.Filter := Pattern;
  Refresh;
end;//SetFilter

function  TJamShellTree.GetFilter: String;
begin
  Result := fShellBrowser.Filter;
end;//GetFilter

procedure TJamShellTree.SetMultipleRoots(aValue: Boolean);
var rootnode:  TTreeNode;
    to_delete: TTreeNode;
begin
  fMultipleRoots := aValue; // Save Value
  rootnode := Items.GetFirstNode;
  if not Assigned(rootnode) then exit;
  // delete all root nodes except the first
  rootnode := rootnode.GetNextSibling;
  while Assigned(rootnode) do begin
    to_delete := rootnode;
    rootnode := rootnode.GetNextSibling;
    to_delete.Delete;
  end;//while
end;//SetMultipleRoots

procedure TJamShellTree.SetOleDragDrop(val: Boolean);
begin
  fOleDragDrop := val;
  if csDesigning in ComponentState then exit;
  if fOleDragDrop then begin
    if not (RegisterDragDrop(Self.Handle, Self) = S_OK) then
      fOleDragDrop := False;
  end else begin
    RevokeDragDrop(Self.Handle);
  end;//else
  if fOleDragDrop then DragMode := dmAutomatic
  else DragMode := dmManual;
end;//SetOleDragDrop

procedure TJamShellTree.BeginOleDrag(aButton: TMouseButton);
var pidl    : PItemIdList;
    attr    : Cardinal;
    fDropSource: IDropSource;
    fDataObject: IDataObject;
    hr: HResult;
    effect: Integer;
    ToRefreshNode: TTreeNode;
    op: TJamShellOperations;
begin
  fShellBrowser.AbsoluteItemIdList := TJamShellTreeItem(fDragNode.Data).AbsolutePIDL;
  attr := fShellBrowser.GetAttributes(DRAGFLAGS) and DRAGFLAGS;
  effect := attr;
  // Store initially pressed mouse button
  case aButton of
    mbLeft  : fDragButton := MK_LBUTTON;
    mbRight : fDragButton := MK_RBUTTON;
    mbMiddle: fDragButton := MK_MBUTTON;
  end;
  pidl := TJamShellTreeItem(fDragNode.Data).RelativePIDL;

  if Assigned(fDragNode.Parent) then
    ToRefreshNode := fDragNode.Parent
  else
    ToRefreshNode := fDragNode;

  try // Get IDataObject
    hr := fShellBrowser.ShellFolder.GetUIObjectOf(Self.Handle, 1, pidl, IID_IDataObject, nil, Pointer(fDataObject));
    if (hr<>NOERROR) then exit;
    DoDragDrop(fDataObject, Self, effect, effect);
  finally
    fDropSource := nil;
    fDragButton := 0;
    Application.ProcessMessages;
    RefreshNode(ToRefreshNode, True); //Refresh;
    if effect<>DROPEFFECT_NONE then begin
      op := [sopDrag];
      if effect=DROPEFFECT_COPY then op := op + [sopCopy];
      if effect=DROPEFFECT_MOVE then op := op + [sopMove,sopRemove];
      Operation(op, GetFilenamesFromDataObject(fDataObject), '');
    end;
  end;
end;

// IDropTarget methods
function TJamShellTree.DragEnter(const DataObj: IDataObject; grfKeyState: Longint;
    pt: TPoint; var dwEffect: Longint): HRESULT; StdCall;
begin
  Result := S_OK;
  //Result := DataObj.QueryGetData(HDropFormatEtc); // Files dropped?
  //if not (Result=S_OK) then exit;
  dwEffect := DROPEFFECT_NONE;//DRAGFLAGS;//GetDefaultDropEffect(grfKeyState);
  // Save DataObject
  fDataObj := DataObj;
  fOldDragEffect := dwEffect;
  fLastAutoScroll := GetTickCount;
end;//DragEnter

function TJamShellTree.DragOver(grfKeyState: Longint; pt: TPoint; var dwEffect: Longint): HRESULT;
var NewDropItem : TTreeNode;
    hr: HResult;
    pidl: PItemIdList;
begin
  if ReadOnly then begin
    dwEffect :=  DROPEFFECT_NONE;
    Result := S_OK;
    exit;
  end;//if
  if fCreateLinkOnDrop then grfKEyState := grfKeyState or $20{MK_ALT};
  pt := ScreenToClient(pt);
  NewDropItem := GetNodeAt(pt.X, pt.Y);
  fDropButton := grfKeyState and (MK_LBUTTON or MK_RBUTTON or MK_MBUTTON);
  if NewDropItem<>fDropItem then begin
    Items.BeginUpdate;
    if Assigned(fDropItem) then fDropItem.DropTarget := False;
    if Assigned(fDropTarget2) then fDropTarget2.DragLeave;
    fDropTarget2 := nil;
    fDropItem := NewDropItem;
    if Assigned(fDropItem) then begin
      fShellBrowser.AbsoluteItemIdList := TJamShellTreeItem(fDropItem.Data).AbsolutePIDL;
      pidl := fShellBrowser.ItemIdList;
      hr := fShellBrowser.ShellFolder.GetUIObjectOf(Self.Handle, 1, pidl, IID_IDropTarget, nil, Pointer(fDropTarget2));
      //dwEffect := DRAGFLAGS;//GetDefaultDropEffect(grfKeyState);
      if not Succeeded(hr) or (fDropTarget2.DragEnter(fDataObj, grfKeyState, pt, dwEffect) <> S_OK)
      then
        dwEffect := DROPEFFECT_NONE;
      fDropItem.DropTarget := True;
      Allocator.Free(pidl);
      fAutoExpand := GetTickCount;// for AutoExpand
    end;
    Items.EndUpdate;
  end;

  //Auto Scroll
  if Windows.GetTickCount > (fLastAutoScroll + AUTOSCROLL_DELAY_MS) then begin
    CheckAutoScroll(Self, pt);
    fLastAutoScroll := GetTickCount;
  end;//if
  // AutoExpand
  if GetTickCount > (fAutoExpand + AUTOEXPAND_DELAY_MS) then
    if Assigned(fDropItem) then
      fDropItem.Expand(False);

  if Assigned(fDropTarget2) then
    Result := fDropTarget2.DragOver(grfKeyState, pt, dwEffect)
  else
    Result := E_FAIL;

  // The following lines cover a bug: The cursor doesn't change although the
  // returned dwEffect does. Returning E_FAIL one time will cause an update
  // of the cursor;
  if fOldDragEffect<>dwEffect then begin
    fOldDragEffect := dwEffect;
    Result := E_FAIL;
  end;
end;//DragOver

function TJamShellTree.DragLeave: HRESULT;
begin
  if Assigned(fDropItem) then fDropItem.DropTarget := False;
  fDataObj := nil;
  if Assigned(fDropTarget2) then fDropTarget2.DragLeave;
  fDropTarget2 := nil;
  fDropItem := nil;
  fDropButton := 0;
  Result := S_OK;
end;//DragLeave

function TJamShellTree.Drop(const dataObj: IDataObject; grfKeyState: Longint;
  pt: TPoint; var dwEffect: Longint): HRESULT;
var op: TJamshellOperations;
    files: TStrings;
    ExecuteDrop: Boolean;
begin
  if fCreateLinkOnDrop then grfKEyState := grfKeyState or $20{MK_ALT};
  op := [sopDrop];
  files := GetFilenamesFromDataObject(dataobj);
  ExecuteDrop := True;
  if Assigned(fDropTarget2) then
    if Assigned(OnBeforeShellDrop) then OnBeforeShellDrop(self, fDropItem, files, ExecuteDrop);
    if ExecuteDrop then
      Result := fDropTarget2.Drop(dataObj, grfKeyState, pt, dwEffect)
  else
    Result := E_UNEXPECTED;
  Application.ProcessMessages;
  if Succeeded(Result) then begin
    if (dwEffect<>DROPEFFECT_NONE) then begin
      // Generate OnOperation event
      op := [sopDrop];
      if dwEffect=DROPEFFECT_MOVE then op := op + [sopMove];
      if dwEffect=DROPEFFECT_COPY then op := op + [sopCopy];
      Operation(op, GetFilenamesFromDataObject(dataObj), GetFullPath(fDropItem));
    end else if IsNT then begin
      // dwEffect might be DROPEFFECT_NONE undert NT+ although the file(s) have been moved. See: http://support.microsoft.com/support/kb/articles/Q182/2/19.ASP?LN=EN-US&SD=g
      // Workaround for this problem
      if Assigned(files) and ((files.Count>0) and not FileExists(files[0])) then begin
        // OK, the file has really benn moved
        dwEffect:=DROPEFFECT_MOVE;
        op := op + [sopMove];
        Operation(op, GetFilenamesFromDataObject(dataObj), GetFullPath(fDropItem));
      end;//if files.Count>0
    end//if
    else
      if Assigned(files) then files.Free;
  end;//if Succeeded
  if Assigned(fDropItem) and (fDropItem.Count>0) then RefreshNode(fDropItem, True); //Refresh;
  DragLeave;
end;

// IDropSource methods
function TJamShellTree.QueryContinueDrag(fEscapePressed: Bool;  grfKeyState: Longint): HResult;
const BUTTONS = (MK_LBUTTON or MK_MBUTTON or MK_RBUTTON);
begin
  if fEscapePressed or (( (fDragButton xor BUTTONS) and grfKeyState) <> 0) then
    result := DRAGDROP_S_CANCEL
  else if (grfKeyState and fDragButton) = 0 then
    result := DRAGDROP_S_DROP
  else
    result := S_OK;
end;

function TJamShellTree.GiveFeedback(dwEffect: Longint): HResult;
begin
  result := DRAGDROP_S_USEDEFAULTCURSORS;
end;

function TJamShellTree.IsCustomDrawn(Target: TCustomDrawTarget;
  Stage: TCustomDrawStage): Boolean;
begin
  if (Target=dtItem) and (Stage=cdPrePaint) then
    Result := true
  else
    Result := inherited IsCustomDrawn(Target, Stage);
end;

function TJamShellTree.CustomDrawItem(Node: TTreeNode;
  State: TCustomDrawState; Stage: TCustomDrawStage {$ifdef _VCL_5_UP} ;
  var PaintImages: Boolean {$endif} ): Boolean;
begin
  if Assigned(Node) and Assigned(Node.Data) then begin
    if (soColorCompressed in fShowOptions) and TJamShellTreeItem(Node.Data).IsCompressed then begin
      Canvas.Font.Color := clBlue;
    end;//if
    if (soColorEncrypted in fShowOptions) and TJamShellTreeItem(Node.Data).IsEncrypted then begin
      Canvas.Font.Color := clGreen;
    end;//if
  end;//if
  Result := inherited CustomDrawItem(Node, State, Stage {$ifdef _VCL_5_UP} , PaintImages {$endif} );
end;

procedure TJamShellTree.SelectAll;
begin
  // Currently no functionality
end;

{ TJamSelectionStateImageList }

constructor TJamSelectionStateImageList.Create(aOwner: TComponent);
var BitmapContainer: TBitmap;
begin
  Inherited Create(aOwner);
  //This is a dummy image that we need, because TreeViews cannot have a state image with index 0
  BitmapContainer := GetCheckBoxBitmap(false, false, false, clWhite);
  Self.Add(BitmapContainer, nil);
  // Now we add the other checkbox images
  BitmapContainer := GetCheckBoxBitmap(false, false, true, clWhite);
  Self.Add(BitmapContainer, nil);
  BitmapContainer.Free;
  BitmapContainer := GetCheckBoxBitmap(true, false, false, clWhite);
  Self.Add(BitmapContainer, nil);
  BitmapContainer.Free;
  BitmapContainer := GetCheckBoxBitmap(false, false, false, clWhite);
  Self.Add(BitmapContainer, nil);
  BitmapContainer.Free;
  BitmapContainer := GetCheckBoxBitmap(true, false, true, clWhite);
  Self.Add(BitmapContainer, nil);
  BitmapContainer.Free;
end;

function TJamSelectionStateImageList.GetCheckBoxBitmap(Checked, Hot,
  Greyed: boolean; BgColor: TColor): TBitmap;

const
  CtrlState : array[boolean] of integer = (DFCS_BUTTONCHECK,
    DFCS_BUTTONCHECK or DFCS_CHECKED);

  CtrlStateGreyed : array[boolean] of integer = (DFCS_INACTIVE,
    DFCS_CHECKED or DFCS_INACTIVE);
var
  CBRect : TRect;
  {$IFDEF _VCL_7_UP}
  Details : TThemedElementDetails;
  x, y : integer;
  {$ENDIF}
  ChkBmp : TBitmap;
  ThemeOK : boolean;
begin
  Result := TBitmap.Create;
  ChkBmp := TBitmap.Create;
  try
    ThemeOK := False;
    with Result do
    begin
      Width := 16;
      Height := 16;
      with Canvas do
      begin
        Brush.Color := BgColor;
        FillRect(ClipRect);
        ChkBmp.Assign(Result);
        CBRect := ClipRect;
        CBRect.Top := 1;
        CBRect.Left := 1;
        {$IFDEF _VCL_7_UP}
        if ThemeServices.ThemesAvailable then
        begin
          // ab WinXP
          if Checked = True then
          begin
            if Hot then
              Details := ThemeServices.GetElementDetails(tbCheckBoxCheckedHot)
            else if Greyed then
                Details := ThemeServices.GetElementDetails(tbCheckBoxCheckedDisabled)
              else
                Details := ThemeServices.GetElementDetails(tbCheckBoxCheckedNormal);
          end
          else
          begin
            if Hot then
              Details := ThemeServices.GetElementDetails(tbCheckBoxUncheckedHot)
            else if Greyed then
                Details := ThemeServices.GetElementDetails(tbCheckBoxUncheckedDisabled)
              else
                Details := ThemeServices.GetElementDetails(tbCheckBoxUncheckedNormal);
          end;
          ThemeServices.DrawElement(Handle, Details, CBRect);
          // Prüfen, ob es tatsächlich geklappt hat (Win2003 liefert leere Images!)
          for x := 15 downto 0 do
            for y := 15 downto 0 do
              if ChkBmp.Canvas.Pixels[x, y] <> Pixels[x, y] then
              begin
                ThemeOK := True;
                break;
              end;
        end;
        {$ENDIF}
        if ThemeOK = False then
        begin
          //alles vor WinXP
          CBRect.Left := ClipRect.Left + 2;
          CBRect.Right := ClipRect.Right - 1;
          CBRect.Top := ClipRect.Top + 2;
          CBRect.Bottom := ClipRect.Bottom - 1;
          if Greyed then
            DrawFrameControl(Handle, CBRect, DFC_BUTTON, CtrlStateGreyed[Checked])
          else
            DrawFrameControl(Handle, CBRect, DFC_BUTTON, CtrlState[Checked]);
        end;
      end;
    end;
  finally
    ChkBmp.Free;
  end;
end;

initialization

OleInitialize(nil);
_Reverse := 1;

finalization

OleUninitialize;

end.

