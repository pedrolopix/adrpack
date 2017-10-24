unit JAMDialogs;

interface

{$I VER.INC}
{$IFDEF _VCL_6_UP}
  {$WARN UNIT_PLATFORM OFF}
{$ENDIF}
{$ifdef _VCL_7_UP}
  {$WARN UNSAFE_TYPE OFF}
  {$WARN UNSAFE_CODE OFF}
  {$WARN UNSAFE_CAST OFF}
{$endif}
{$IFDEF CLR}
  {$UNSAFECODE ON}
{$ENDIF}

uses
  SysUtils, WinTypes, WinProcs, Messages, Classes, Graphics, Controls, Forms,
  ShellBrowser, Dialogs, ShlObj, ShellAPI, CommDlg,
  {$ifdef WIN32} Shell_Win32 {$else} Shell_DotNet {$endif};

////////////////////////////TJamNetConnectionDialog////////////////////////////

type
  TJamConnectionFlag = (
    cdPersist, cdReadOnlyPath, cdUseMRU
  );

  TJamConnectionFlags = set of TJamConnectionFlag;

  TJamNetConnectionDialog = class(TCommonDialog)
  private
    { Private declarations }
    fRemotePath: string;
    fOptions: TJamConnectionFlags;
    fConnectedDriveLetter: string;
    procedure SetOptions(const Value: TJamConnectionFlags);
    procedure SetRemotePath(const Value: string);
  protected
    { Protected declarations }
  public
    { Public declarations }
    constructor Create(aOwner: TComponent); override;
    function Execute: Boolean; override;
    property ConnectedDriveLetter: string read fConnectedDriveLetter;
  published
    { Published declarations }
    property RemotePath: string read fRemotePath write SetRemotePath;
    property Options: TJamConnectionFlags read fOptions write SetOptions;
  end;

////////////////////////////TJamNetDisConnectDialog////////////////////////////

type
  TJamNetDisconnectDialog = class(TCommonDialog)
  private
    { Private declarations }
  protected
    { Protected declarations }
  public
    { Public declarations }
    function Execute: Boolean; override;
  published
    { Published declarations }
  end;

/////////////////////////TJamBrowseForFolder////////////////////////////////////

  type
    TJamBrowseForFolder = class;

    TJamBrowseFlag = (
      bfNewDialogStyle, bfFileSystemOnly, bfBrowseIncludeFiles, bfEditBox
    );

    TJamBrowseFlags = set of TJamBrowseFlag;

    TJamBrowseForFolder = class(TCommonDialog)
    private
      { Private declarations }
      fPath: string;
      fTitle: string;
      fOptions: TJamBrowseFlags;
      fRootedAtFileSystemFolder: String;
      fRootedAt: TJamShellFolder;
      fDialogHandle: HWnd;
      fSpecialFolder: TJamShellFolder;
      fDialogTop: Integer;
      fDialogLeft: Integer;
      procedure SetOptions(const Value: TJamBrowseFlags);
    protected
      { Protected declarations }
      function GetPath: string;
      procedure SetTitle(const Value: string);
      function GetDialogLeft: Integer;
      procedure SetDialogLeft(const Value: Integer);
      function GetDialogTop: Integer;
      procedure SetDialogTop(const Value: Integer);
    public
      { Public declarations }
      constructor Create(aOwner: TComponent); override;
      function Execute: Boolean; override;
      procedure AdjustPosition;
      procedure SetRootedAtFileSystemFolder(aRootedPath: String);
      procedure SetSelectionPath(const Hwnd : HWND; const Path : String);
      property DialogHandle: HWnd read fDialogHandle write fDialogHandle;
      property SpecialFolder: TJamShellFolder read fSpecialFolder;
    published
      { Published declarations }
      property Title: string read fTitle write SetTitle;
      property Options: TJamBrowseFlags read fOptions write SetOptions;
      property RootedAtFileSystemFolder: String read fRootedAtFileSystemFolder write SetRootedAtFileSystemFolder;
      property RootedAt: TJamShellFolder read fRootedAt write fRootedAt;
      property Path: string read GetPath write fPath;
      property DialogLeft: Integer read GetDialogLeft write SetDialogLeft;
      property DialogTop: Integer read GetDialogTop write SetDialogTop;
    end;

/////////////////////////////TJamShellOperation//////////////////////////////////

  type
    TJamOperationType = (otCopy, otDelete, otMove, otRename);

    TJamShowOption  = (soAllowUndo, soFilesOnly, soNoConfirmation, soNoConfirmMkDir, soNoErrorUI, soRenameCollision, soSilent, soSimpleProgress);

    TJamShowOptions = set of TJamShowOption;

    TJamFileOperation = class(TComponent)
    private
      fDestination: String;
      fSourceFiles: TStrings;
      fOperation: TJamOperationType;
      fOptions: TJamShowOptions;
      fOperationAborted: Boolean;
      fTitle: String;
      procedure SetSourceFiles(Value: TStrings);
    protected
    public
      constructor Create(AOwner: TComponent); override;
      destructor Destroy; override;
      function Execute: Boolean;
      property OperationAborted: Boolean read fOperationAborted write fOperationAborted;
    published
      property Destination: String read fDestination write fDestination;
      property SourceFiles: TStrings read fSourceFiles write SetSourceFiles;
      property Operation : TJamOperationType read fOperation write fOperation default otCopy;
      property Options: TJamShowOptions read fOptions write fOptions;
      property Title: String read fTitle write fTitle;
    end;//TJamFileOperation


procedure Register;

implementation

uses ComCtrls {$ifdef WIN32}, ShellControls, FileCtrl{$endif};

procedure Register;
begin
  RegisterComponents('JAM Software', [TJamNetConnectionDialog,TJamNetDisconnectDialog,TJamBrowseForFolder,TJamFileOperation]);
end;

function FindOwnerHWND(Comp: TComponent): THandle;
begin
  If Assigned(Comp.Owner) and (Comp.Owner is TForm) {$ifdef _VCL_5_UP} or (Comp.Owner is TFrame) {$endif} then
    Result := TWinControl(Comp.Owner).Handle
  else If Assigned(Comp.Owner) and (Comp.Owner is TWinControl) then
    Result := FindOwnerHWND(Comp.Owner)
  else
    Result := GetOwningWindowHandle;
end;//FindOwnerHWND

{ TJamNetConnectionDialog }
//////////////////////////TJamNetConnectionDialog///////////////////////////////

constructor TJamNetConnectionDialog.Create(aOwner: TComponent);
begin
  Inherited Create(aOwner);
  fOptions := [cdPersist,cdUseMRU];
  fConnectedDriveLetter := '';
  fRemotePath := '';
end;//Create

procedure TJamNetConnectionDialog.SetRemotePath(const Value: string);
begin
  fRemotePath := Value;
  if (length(fRemotePath) = 0) and (cdReadOnlyPath in fOptions) then begin
    fOptions := fOptions - [cdReadOnlyPath];
    if csDesigning in ComponentState then
      MessageDlg('Please enter directory in property RemotePath!', mtWarning, [mbOK], 0);
  end;
end;


procedure TJamNetConnectionDialog.SetOptions(
  const Value: TJamConnectionFlags);
begin
  fOptions := Value;
  if cdUseMRU in fOptions then begin
    if (cdReadOnlyPath in fOptions) then
      fOptions := fOptions - [cdReadOnlyPath]
  end
  else
    if length(fRemotePath) = 0 then begin
      if (csDesigning in ComponentState) and (cdReadOnlyPath in fOptions) then
        MessageDlg('Please enter directory in property RemotePath!', mtWarning, [mbOK], 0);
        fOptions := fOptions - [cdReadOnlyPath];
    end;
end;

function TJamNetConnectionDialog.Execute: Boolean;{$ifdef CLR}unsafe;{$endif}
var Success: DWord;
    ConnectionInfo: TConnectDlgStruct;
    NetResource: TNetResource;
begin
  With ConnectionInfo Do Begin
    cbStructure := SizeOf(ConnectionInfo);
    hwndOwner := FindOwnerHWND(Self);
    lpConnRes := IntPtr(@NetResource);
    dwFlags   := 0;
    if cdPersist in fOptions then dwFlags := dwFlags or CONNDLG_PERSIST;
    if cdReadOnlyPath in fOptions then dwFlags := dwFlags or CONNDLG_RO_PATH;
    if cdUseMRU in fOptions then dwFlags := dwFlags or CONNDLG_USE_MRU;
    dwDevNum  := 0;
  End;//with..do
  With NetResource Do Begin
    dwScope       := 0;
    dwtype        := RESOURCETYPE_DISK;
    dwDisplayType := 0;
    dwUsage       := 0;
    lpLocalName   := nil;
    lpRemoteName  := PChar(fRemotePath);
    lpComment     := nil;
    lpProvider    := nil;
  end;//with..do
  DoShow;
  try
    Success := WNetConnectionDialog1(ConnectionInfo);
    // This call produces a range error when the dialog box is cancelled, so we put it in a try except block
  except
    Success := S_FALSE;
  end;
  Result := Success = NO_ERROR;
  if Result then
    fConnectedDriveLetter := chr(ConnectionInfo.dwDevNum + 64)+':'
  else
    fConnectedDriveLetter := '';
  DoClose;
end;

{ TJamNetDisconnectDialog }
//////////////////////////TJamNetDisconnectDialog///////////////////////////////

function TJamNetDisconnectDialog.Execute: Boolean;
var hr: HResult;
    h: THandle;
begin
  DoShow;
  h := FindOwnerHWND(Self);
  hr := WNetDisconnectDialog(h, RESOURCETYPE_DISK);
  Result := hr = NOERROR;
  DoClose;
end;

{ TJamBrowseForFolder }
//////////////////////////TJamBrowseForFolder///////////////////////////////////

constructor TJamBrowseForFolder.Create(aOwner: TComponent);
begin
  Inherited Create(aOwner);
  fOptions := [bfNewDialogStyle];
  fDialogLeft := -1;
  fDialogTop := -1;
  fRootedAt := SF_Desktop;
end;//Create

procedure CenterWindow(HWindow: HWND);
var Rect0: TRect;
begin
  GetWindowRect(HWindow,Rect0);
  SetWindowPos(HWindow,0,
    (Screen.Width div 2) - ((Rect0.Right-Rect0.Left) div 2),
    (Screen.Height div 2) - ((Rect0.Bottom - Rect0.Top) div 2),
    0,0,SWP_NOACTIVATE or SWP_NOSIZE or SWP_NOZORDER);
end;

procedure TJamBrowseForFolder.SetSelectionPath(const Hwnd : HWND; const Path : String);
var ItemIDList : PItemIDList;
begin
  ItemIDList := GetIdListFromPath(nil, Path);
  SendMessage(Hwnd,BFFM_SETSELECTION,Ord(FALSE),Longint(ItemIDList));
end;

procedure TJamBrowseForFolder.AdjustPosition;
begin
  if fDialogHandle <> 0 then begin
    if (fDialogLeft>0) and (fDialogTop>0) then
      SetWindowPos(fDialogHandle, 0, fDialogLeft, fDialogTop, 0, 0,
        SWP_NOACTIVATE or SWP_NOSIZE or SWP_NOZORDER)
    else
      CenterWindow(fDialogHandle);
  end;//if
end;

function TJamBrowseForFolder.GetDialogLeft: Integer;
var
  Rect: TRect;
begin
  Result := fDialogLeft;
  if (DialogHandle <> 0) and not (csDesigning in ComponentState) then
  begin
    GetWindowRect(DialogHandle, Rect);
    Result := Rect.Left;
  end;
end;

procedure TJamBrowseForFolder.SetDialogLeft(const Value: Integer);
begin
  fDialogLeft := Value;
  AdjustPosition;
end;

function TJamBrowseForFolder.GetDialogTop: Integer;
var
  Rect: TRect;
begin
  Result := fDialogTop;
  if (DialogHandle <> 0) and not (csDesigning in ComponentState) then
  begin
    GetWindowRect(DialogHandle, Rect);
    Result := Rect.Top;
  end;
end;

procedure TJamBrowseForFolder.SetDialogTop(const Value: Integer);
begin
  fDialogTop := Value;
  AdjustPosition;
end;

procedure BrowseCallbackProc(HWindow: HWND; uMsg: Integer; lParameter: LPARAM;
	lpJamBrowseForFolder: TJamBrowseForFolder);{$ifdef WIN32}stdcall;{$endif}
begin
  case uMsg of
    BFFM_INITIALIZED:
      begin
	lpJamBrowseForFolder.DialogHandle:=HWindow;
        //adjust the dialog window to the selected position
        lpJamBrowseForFolder.AdjustPosition;
        lpJamBrowseForFolder.SetSelectionPath(HWindow,lpJamBrowseForFolder.fPath);
      end;//BFFM_INITIALIZED
  end;//case
end;

function TJamBrowseForFolder.Execute: Boolean;{$ifdef CLR}unsafe;{$endif}
var IdList: PItemIdList;
    BrowseInfo: TBrowseInfo;
    DisplayName: Array [0..MAX_PATH] of Char;
begin
  IdList := nil;
  try
    With BrowseInfo Do Begin
      hWndOwner := FindOwnerHWND(Self);
      if DirectoryExists(fRootedAtFileSystemFolder) then
        pidlRoot := GetIdListFromPath(nil,fRootedAtFileSystemFolder)
      else
        pidlroot := GetIdListFromSpecialFolder(fRootedAt);
      pszDisplayName := IntPtr(@DisplayName);
      lpszTitle := PChar(fTitle);
      ulFlags   := 0;
      if bfFileSystemOnly in fOptions then ulFlags := ulFlags or BIF_RETURNONLYFSDIRS;
      if bfNewDialogStyle in fOptions then ulFlags := ulFlags or BIF_NEWDIALOGSTYLE;
      if bfBrowseIncludeFiles in fOptions then ulFlags := ulFlags or BIF_BROWSEINCLUDEFILES;
      if bfEditBox in fOptions then ulFlags := ulFlags or BIF_EDITBOX;
      lpfn      := {$ifdef WIN32}@BrowseCallbackProc{$else}nil{$endif};
      lparam    := {$ifdef WIN32}Longint(Self){$else}0{$endif};
    End;
    DoShow;
    IDList := SHBrowseForFolder(BrowseInfo);
    Result := Assigned(IdList);
    fPath := GetPathFromPidl(IdList);
    fSpecialFolder := TestForSpecialFolder(IDList);
    if not (fPath='') then exit;
    //if a virtual folder is selected, its name will be delivered
    {$ifdef CLR}
      fPath := IntPtr(BrowseInfo.pszDisplayName).ToString;
    {$else}
      fPath := BrowseInfo.pszDisplayName;
    {$endif}
  finally
    if assigned(IDList) then Allocator.Free(IDList);
    if assigned(BrowseInfo.pidlroot) then Allocator.Free(BrowseInfo.pidlroot);
    DialogHandle := 0;
    DoClose;
  end;//try..finally
end;//BrowseForFolder

function TJamBrowseForFolder.GetPath: string;
begin
  Result := fPath;
end;//GetPath

{procedure TJamBrowseForFolder.SetPath(aPath: string);
begin
  fPath := aPath;
end;//SetPath}

procedure TJamBrowseForFolder.SetTitle(const Value: string);
begin
  FTitle := Value;
end;//SetMsg

procedure TJamBrowseForFolder.SetRootedAtFileSystemFolder(aRootedPath: String);
begin
  if (csDesigning in ComponentState) and (not DirectoryExists(aRootedPath)) then
   ShowMessage('File not exists!');
  fRootedAtFileSystemFolder := aRootedPath;
  RootedAt := SF_FILESYSTEMFOLDER;
end;//SetRootedAtFileSystemFolder

procedure TJamBrowseForFolder.SetOptions(const Value: TJamBrowseFlags);
begin
  fOptions := Value;
  if (bfNewDialogStyle in fOptions) then
    Exclude(fOptions, bfFileSystemOnly);
  if (bfFileSystemOnly in fOptions) then
    Exclude(fOptions, bfNewDialogStyle);
end;//SetOptions

{ TJamFileOperation }
/////////////////////////////TJamFileOperation//////////////////////////////////

constructor TJamFileOperation.Create(AOwner: TComponent);
begin
  Inherited Create(aOwner);
  fDestination := '';
  fSourceFiles := TStringList.Create;
  fOptions := [];
end;

function TJamFileOperation.Execute: Boolean;
const _Operations: Array [TJamOperationType] of Cardinal = (FO_COPY, FO_DELETE, FO_MOVE, FO_RENAME);
var SHFileOpStruct: TSHFileOpStruct;
    i: integer;
    files: String;
begin
  //format source file string
  files := '';
  for i:=0 to fSourceFiles.Count-1 do begin
    files := files + fSourceFiles.Strings[i] + #0;
  end;
  files := files + #0;

  with SHFileOpStruct do begin
    Wnd    := FindOwnerHWND(Self); //Application.Handle
    wFunc  := _Operations[Operation];
    pFrom  := PChar(files);
    pTo    := PChar(fDestination);
    fFlags := 0;
    if soAllowUndo in fOptions then fFlags := fFlags or FOF_ALLOWUNDO;
    if soFilesOnly in fOptions then fFlags := fFlags or FOF_FILESONLY;
    if soNoConfirmation in fOptions then fFlags := fFlags or FOF_NOCONFIRMATION;
    if soNoConfirmMkDir in fOptions then fFlags := fFlags or FOF_NOCONFIRMMKDIR;
    if soNoErrorUI in fOptions then fFlags := fFlags or FOF_NOERRORUI;
    if soRenameCollision in fOptions then fFlags := fFlags or FOF_RENAMEONCOLLISION;
    if soSilent in fOptions then fFlags := fFlags or FOF_SILENT;
    if soSimpleProgress in fOptions then fFlags := fFlags or FOF_SIMPLEPROGRESS;
    hNameMappings     := nil;
    lpszProgressTitle := PChar(fTitle);
  end;//with
  if (SHFileOperation(SHFileOpStruct)=1) then
    Result := true
  else
    Result := false;
  fOperationAborted := SHFileOpStruct.fAnyOperationsAborted;
end;

destructor TJamFileOperation.Destroy;
begin
  fSourceFiles.Free;
  inherited;
end;

procedure TJamFileOperation.SetSourceFiles(Value: TStrings);
begin
  fSourceFiles.Assign(Value);
end;

end.


