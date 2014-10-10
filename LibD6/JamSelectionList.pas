////////////////////////////////////////////////////////////////////////////////
//@unit JamSelectionList                                                      //
//      defines base selectionlist type, filesystem selectionlist type, ftp   //
//      selectionlist type                                                    //
//                                                                            //
//@classes TJamBaseSelectionList, TJamSelectionList, TJamFTPSelectionList,    //
//         TJamZIPSelectionList                                               //
//         TJamStack                                                          //
//@enum    TJamSelectionState                                                 //
//@author  Johannes Taeuber JAM Software                                      //
////////////////////////////////////////////////////////////////////////////////
unit JamSelectionList;

interface

{$I VER.INC}
{$ifdef _VCL_7_UP}
  {$WARN UNSAFE_TYPE OFF}
  {$WARN UNSAFE_CODE OFF}
  {$WARN UNSAFE_CAST OFF}
  {$WARN SYMBOL_PLATFORM OFF}
  {$WARN UNIT_PLATFORM OFF}
{$endif}

uses
  Windows, ShlObj, Messages, Classes, Controls, SysUtils, Dialogs,
  {$ifdef WIN32} Shell_Win32 {$else} Shell_DotNet {$endif};

type
  TJamStack = class(TList)
  private
    fCurrentPath: String;
  public
    property  CurrentPath: String read fCurrentPath;
    function  Pop: THandle;
    function  Top: THandle;
    procedure Push(Handle: THandle; Path: String);
  end;

  TJamFolderSizeThread = class(TThread)
  private
     fTag      : Longint;
     fRootPath : TFilename;
     fSize     : Int64;
     fFileCount: Integer;
  protected
    procedure Execute; override;
    procedure ScanFolder(const path: TFilename);
  public
    constructor Create(const RootPath: TFilename; TerminateProc: TNotifyEvent);
    property Tag: Longint read fTag write fTag;
    property Path: TFilename read fRootPath;
    property Size: Int64 read fSize;
    property FileCount: Integer read fFileCount;
  end;

  TJamSelectionState = (ssUnused,ssNone,ssChecked,ssUnChecked,ssGrayed);// we need ssUnused since state image index 0 cannot be used in TreeViews

  TJamBaseSelectionList = class(TComponent) // base class
  protected
    List       : TStringList; // List which contains file and folder paths
    FSize  : Int64; //Size of files contained
    FFileCount : Integer; // Count of files

    function GetCount : Integer;
    function GetListItem(index : Integer) : TFileName;
    function GetPaths: TStrings;//get a list of all selected items
    procedure SetPaths(slFilesList : TStrings); virtual; //set a list of items as selected
  public
    constructor Create(aOwner: TComponent); override;
    destructor  Destroy; override;

    procedure Assign(OtherList : TPersistent);override;

    function  CompletePathSelected(sFQPath : TFileName) : TFileName; virtual; abstract;
    // Returns true, if all subitems of the given path are already part of the list of selected
    function  IsPathSelected(sFQPath : TFileName;var bIsSubItemOf : boolean) : TJamSelectionState; virtual; abstract;
    //check if item is in the selection
    procedure AddPathToSelection(sFQPath : TFileName); virtual; abstract;
    //add ItemIdList to selection list
    procedure RemovePathFromSelection(sFQPath : TFileName); virtual; abstract;
    //remove ITemIdList from selection list
    procedure SaveToIniFile(sFileName : TFileName; section : String = '_sectionlist');
    //save selection list to file
    procedure LoadFromIniFile(sFileName : TFileName; section : String = '_sectionlist');
    //load selection list from file
    procedure Clear; virtual;// clears list of paths

    procedure ShowSelectedPaths;//show selected paths in a dialog for testing

    property Size      : Int64   read FSize;
    property FileCount : Integer read FFileCount;
    property Count     : Integer read GetCount;
    property Path[i : Integer] : TFileName read GetListItem; default;
  published
    property Paths : TStrings read GetPaths write SetPaths;
  end;

  TJamSelectionList = class(TJamBaseSelectionList)
  private
    //begin FindNext variable
    FFHandle: THandle;
    fFolderHandle: THandle;
    fFindNextListIndex: Integer;
    fStackList : TJamStack;
    fi: Integer;//loop variable for Next method
    fSelectedFilesCounter: Integer;//count variable for Next() method
    fIsUpdating: Boolean;// Is the list currently updated (BeginUpdate() was called)?
    fOnChange: TNotifyEvent;
    //end FindNext variable

  protected
    function FormatSelectionPath(var sFQPath : TFileName) : boolean;virtual;
    function IsItemFullSelected(const s: TFileName) : boolean;virtual;// retuens True if an item is in the selection list directly, or if one of its parent folders is in the selection list
    function IsItemSelected(const s : TFileName;var bIsSubItemOf : boolean) : TJamSelectionState;virtual;//checks if file/folder is
    procedure RemoveSubFolders(sFQPath : TFileName);virtual;//remove all subfolders of the path;
    function AddAllExclude(Folder : TFileName; const ExFolder : TFileName) : TFileName;virtual; //add all folders excluding ExFolder
    function CompleteChildPathSelected(sFQPath : TFileName) : boolean;virtual; // checks if a folder path is completley selected
    function CompletePathSelectedExclude(Folder : TFileName; const ExFolder: TFileName): TFileName;virtual;
    procedure DeleteEntry(const i: Integer);
    procedure Changed(Sender: TObject);
    function DifferentDrivesSelected : boolean; //checks if the list contains files from different drives
    procedure OnCompletedFolderSizeThread(Sender : TObject);//called when folder sizing is finished

  public
    constructor Create(aOwner: TComponent); override;
    destructor  Destroy; override;
    procedure Assign(OtherList : TPersistent); override;

    function  CompletePIDLSelected(PIDL : PItemIdList) : PItemIdList;//check if item is in the list
    function  CompletePathSelected(sFQPath : TFileName) : TFileName; override;// Returns true, if all subitems of the given path are already part of the list of selected

    function  IsPIDLSelected(PIDL : PItemIdList;var bIsSubItemOf : boolean) : TJamSelectionState; //check if item is in the selection
    function  IsPathSelected(sFQPath : TFileName;var bIsSubItemOf : boolean) : TJamSelectionState; override; //check if item is in the selection
    procedure AddPIDLToSelection(PIDL : PItemIdList); //add item to selection list
                                                      //via itemIdList
    procedure AddPathToSelection(sFQPath : TFileName); override;//add ItemIdList to selection list
    procedure RemovePIDLFromSelection(PIDL : PItemIdList); //remove item from selection list via ItemIdList
    procedure RemovePathFromSelection(sFQPath : TFileName); override; //remove ITemIdList from selection list
    procedure BeginUpdate;
    procedure EndUpdate;
    procedure Clear; override;

    function  FindNext: TFileName;

    property DifferentDrives : boolean read DifferentDrivesSelected;
  published
    property OnChange: TNotifyEvent read fOnChange write fOnChange;
  end;


implementation

uses ShellLink, ShellBrowser, IniFiles{$ifndef _VCL_6_UP}, FileCtrl{$endif};

{######################## TJamBaseSelectionList ################################}

constructor TJamBaseSelectionList.Create(aOwner : TComponent);
begin
  inherited;
  List := TStringList.Create;
  fSize := 0;
  fFileCount := 0;
end;

destructor TJamBaseSelectionList.Destroy;
begin
  List.Destroy;
  inherited;
end;

procedure TJamBaseSelectionList.Assign(OtherList : TPersistent);
begin
  if (OtherList is TJamBaseSelectionList) then begin
    with (OtherList as TJamBaseSelectionList) do begin
      Self.SetPaths(List);
    end;
  end
  else
    inherited Assign(OtherList);
end;

procedure TJamBaseSelectionList.SaveToIniFile(sFileName : TFileName; section : String = '_sectionlist');
var IniFile : TIniFile;
    i : Integer;
begin
  IniFile := TIniFile.Create(sFileName);
  try
    IniFile.EraseSection(section);
  except
  end;
  for i := 0 to List.Count - 1 do begin
    IniFile.WriteString(section,List.Strings[i],'');
  end;
  IniFile.Free;
end;

procedure TJamBaseSelectionList.LoadFromIniFile(sFileName : TFileName; section : String = '_sectionlist');
var IniFile : TIniFile;
    tmpList : TStringList;
begin
  tmpList := TStringList.Create;
  IniFile := TIniFile.Create(sFileName);
  Clear;
  try
    IniFile.ReadSection(section, tmpList);
    SetPaths(tmpList);
  finally
    tmpList.Free;
    IniFile.Free;
  end;//try..finally
end;

procedure TJamBaseSelectionList.Clear;
begin
  Paths.Clear; // clear the list
end;

procedure TJamBaseSelectionList.ShowSelectedPaths;
var tmp : String;
    i   : Integer;
begin
   tmp := '';
   for i := 0 to List.Count - 1 do begin
     tmp := Concat(tmp,List.Strings[i],';',#13);
   end;
   tmp := Concat(tmp,#13,#13,'Count : ', IntToStr(List.Count));
   ShowMessage(tmp);
end;

procedure TJamBaseSelectionList.SetPaths(slFilesList : TStrings);
var i : Integer;
begin
  for i := 0 to slFilesList.Count - 1 do begin
      AddPathToSelection(slFilesList.Strings[i]);
  end;
end;

function TJamBaseSelectionList.GetCount;
begin
  Result := List.Count;
end;

function TJamBaseSelectionList.GetListItem(index : Integer):TFileName;
begin
  Result := List.Strings[index];
end;

function TJamBaseSelectionList.GetPaths : TStrings;
begin
  Result := List;
end;

{########################## TJamSelectionList ##################################}

constructor TJamSelectionList.Create(aOwner: TComponent);
begin
  inherited;
  List.OnChange := Self.Changed;
  fStackList := TJamStack.Create;
  FFHandle := INVALID_HANDLE_VALUE;
  fFolderHandle := INVALID_HANDLE_VALUE;
  fFindNextListIndex := 0;
  fIsUpdating := False;
  fi := 0;
  fSelectedFilesCounter := 0;
end;

destructor TJamSelectionList.Destroy;
begin
  fStackList.Destroy;
  inherited;
end;

procedure TJamSelectionList.Assign(OtherList : TPersistent);
begin
  //copy all properties
  if not (OtherList is TJamSelectionList) then
    //ToDo : Call Assign method of TPersistent
  else
    inherited Assign(OtherList);
end;

function TJamSelectionList.CompletePIDLSelected(PIDL : PItemIdList) : PItemIdList;
begin
  Result := GetIdListFromPath(nil,CompletePathSelected(GetPathFromPidl(PIDL)));
end;

function TJamSelectionList.CompletePathSelected(sFQPath : TFileName) : TFileName;
begin
  Result := CompletePathSelectedExclude(ExtractFilePath(sFQPath), sFQPath);
end;

function TJamSelectionList.CompletePathSelectedExclude(Folder : TFileName; const ExFolder: TFileName) : TFileName;
var handle : THandle;
    findData : WIN32_FIND_DATA;
    sPath : TFileName;
    Selected : boolean;
begin
  //the function requires folder pathes without ending backslashes
  if(Copy(Folder,Length(Folder),1) = '\') then
      Folder := Copy(Folder, 1 ,Length(Folder) -1);
  // initialize variables
  Result := '';
  Selected := true;

  handle := FindFirstFile(PChar(Folder+'\*'),findData);
  if handle = INVALID_HANDLE_VALUE then exit;
  try
    repeat
      if {(findData.dwFileAttributes and FILE_ATTRIBUTE_DIRECTORY =0) or }(String(findData.cFileName)='.') or (String(findData.cFileName)='..') then continue;
      sPath := Folder + '\' + findData.cFileName;
      if CompareText(sPath, ExFolder) <> 0 then begin
         Selected := Selected and CompleteChildPathSelected(sPath);
         if not Selected then begin
           Result := ExFolder;
           exit;
         end;
      end;
    until not FindNextFile(handle,findData);
  finally
    Windows.FindClose(handle);
  end;//try..finally

  if not Selected or (Folder = ExFolder) then begin
    Result := EnsureBackSlash(ExFolder);
    exit;
  end;

  //recursion
  Result := CompletePathSelectedExclude(ExtractFilePath(Folder),Folder);
end;

function TJamSelectionList.CompleteChildPathSelected(sFQPath : TFileName) : boolean;
var findData : WIN32_FIND_DATA;
    handle : THandle;
    sPath : TFileName;
    isDir : boolean;
begin
  // default
  Result := false;
  //empty Path?
  if sFQPath = '' then exit;
  //the function requires folder pathes without ending backslashes
  if(Copy(sFQPath,Length(sFQPath),1) = '\') then
      sFQPath := Copy(sFQPath, 1 ,Length(sFQPath) -1);

  //Check if path itself is in selectionlist
  if (List.IndexOf(sFQPath) > -1) or (List.IndexOf(sFQPath+'\*') > -1) then
    Result := true
  else begin
    handle := FindFirstFile(PChar(sFQPath+'\*'),findData);
    if handle = INVALID_HANDLE_VALUE then exit;
    try
      repeat
        if(String(findData.cFileName) = '.') or (String(findData.cFileName) = '..') then
          Continue;
        //get complete path
        sPath := sFQPath + '\' + findData.cFileName;
        //directory?
        isDir := (findData.dwFileAttributes and FILE_ATTRIBUTE_DIRECTORY) = FILE_ATTRIBUTE_DIRECTORY;

        if isDir then begin
          Result := List.IndexOf(sPath + '\*') > -1;
          //recursion
          if not Result then
              Result := CompleteChildPathSelected(sPath);
        end
        else
          Result := List.IndexOf(sPath) > -1;

        //abortion
        if not Result then begin
           break;
        end;
      until not FindNextFile(handle,findData);
    finally
      Windows.FindClose(handle);
    end;//try..finally
  end;
end;

function TJamSelectionList.IsPIDLSelected(PIDL : PItemIdList;var bIsSubItemOf : boolean): TJamSelectionState;
begin
  Result := IsPathSelected(GetPathFromPidl(PIDL),bIsSubItemOf);
end;

// Returns True, if a path is slected accroding to the path in this list. bIsSubItem is True, if the given path is a subfolder of a selected path
function TJamSelectionList.IsPathSelected(sFQPath : TFilename;var bIsSubItemOf : boolean) : TJamSelectionState;
var bIsValid : boolean;
begin
  //test if this is a valid drive
  bIsValid := IsDriveReady(StringReplace(sFQPath, '*', '', [])); // Remove the trailing wildcard as IsDrive doesn't like it
  if bIsValid then
    bIsValid := FormatSelectionPath(sFQPath);
  if not bIsValid then begin
    Result := ssNone;
    exit;
  end;

  //check if path is in the list
  Result := IsItemSelected(sFQPath,bIsSubItemOf)
end;

function TJamSelectionList.IsItemSelected(const s : TFileName; var bIsSubItemOf : boolean) : TJamSelectionState;
var i : Integer;
    comp_string: TFilename;
    tmp : TFileName;
begin
  // Check if the given path is in the list
  bIsSubItemOf := false;
  if List.IndexOf(s) > -1 then
    Result := ssChecked
  //check if folder/file is a subitem of a selected one
  else if IsItemFullSelected(s) then begin
    Result := ssChecked;
    bIsSubItemOf := true;
  end
  else begin //check if folder is a parent folder of a selected one
    Result := ssUnChecked;
    if Length(s)=0 then exit;
    if s[Length(s)]='*' then
      //cut '*' while comparing
      comp_string := UpperCase(Copy(s,1,Length(s)-1))
    else
      comp_string := UpperCase(EnsureBackslash(s));
    for i := 0 to List.Count-1 do begin
      tmp := UpperCase(List.Strings[i]);
      if Pos(comp_string,tmp) > 0 then begin
        Result := ssGrayed;
        break;
      end;
    end;
  end;
end;

function TJamSelectionList.IsItemFullSelected(const s: TFileName) : boolean;
var Path : String;
begin
  // check recursive if
  if List.IndexOf(s) > -1 then
    Result := true
  else begin
         //cut '\*' before recursion if it is a foldername
         if (Copy(s,Length(s),1)='*') then
             Path := EnsureBackSlash(ExtractFileDir(Copy(s,1,Length(s)-2)))+'*'
         else
             //get the dir of the file
             Path := EnsureBackSlash(ExtractFileDir(s))+'*';

         if (CompareText(Path,s) <> 0){stops recursion} and IsItemFullSelected(Path) then
           Result := true
         else
           Result := False;
       end;
end;

function TJamSelectionList.DifferentDrivesSelected : boolean;
var i : Integer;
    sDrive : String;
begin
    Result := False;

    if(List.Count > 1) then sDrive := Copy(List.Strings[0],0,2);

    for i := 1 to List.Count-1 do begin
        //Check if drive is the same
        if not (sDrive = Copy(List.Strings[i],0,2)) then begin
            Result := true;
            break;
        end;
    end;
end;

procedure TJamSelectionList.OnCompletedFolderSizeThread(Sender : TObject);
var t : TJamFolderSizeThread;
begin              
  t := TJamFolderSizeThread(Sender);
  // Tag should is 1 if values should be added, and -1 if the should be substracted
  Inc(FSize , t.Tag * t.Size);
  Inc(FFileCount, t.Tag * t.fFileCount);
end;

function TJamSelectionList.FormatSelectionPath(var sFQPath : TFileName) : boolean;
var bIsFile,
    bIsFolder : boolean;
begin
  Result := False;
  if (Length(sFQPath)=0) or (sFQPath='.') or (sFQPAth='..') then exit;

  if(Copy(sFQPath,Length(sFQPath),1) = '*') then
    sFQPath := Copy(sFQPath,1,Length(sFQPath)-1);

  bIsFolder := false;
  //check if it is a file
  bIsFile := FileExists(sFQPath);
  //check if it is a folder
  if not bIsFile then
    bIsFolder := DirectoryExists(sFQPath);
  //format
  if bIsFolder then begin
    sFQPath := EnsureBackSlash(sFQPath) +'*';
  end;

  //If Result is false it is not a valid selection item
  Result := bIsFile Or bIsFolder;
end;


procedure TJamSelectionList.AddPathToSelection(sFQPath : TFileName);
var state : TJamSelectionState;
    bIsSubFolder : boolean;
    t : TJamFolderSizeThread;
begin
  // Format the given path, exit if this fails
  if not FormatSelectionPath(sFQPath) then exit;
  //Check list with sFQPath
  state := IsPathSelected(sFQPath,bIsSubFolder);

  //folder/file already selected
  if (state = ssChecked) then exit; //ToDo: throw Exception?

  //sFQPath is a parent folder of a folder in the list
  if (state = ssGrayed) then begin
     //Eliminate all subfolder of sFQPAth from the list
     RemoveSubFolders(sFQPath);
  end;

  if sFQPath[Length(sFQPAth)]='*' then begin // is this a folder?
    //start thread that counts number of files and size
    t := TJamFolderSizeThread.Create(Copy(sFQPath,1,Length(sFQPath)-2), OnCompletedFolderSizeThread);
    // Tag is 1 if values should be added, and -1 if the should be substracted
    t.Tag := 1;
  end//if
  else begin
    // it's just a file
    Inc(FSize , GetFileSize(sFQPath));
    Inc(FFileCount, 1);
  end;//else

  //folder/file not in list, add it
  List.Add(sFQPath);
end;

procedure TJamSelectionList.AddPIDLToSelection(PIDL : PItemIdList);
begin
  AddPathToSelection(GetPathFromPidl(PIDL));
end;

// Adds all folders of a given path excpet the folder passed in ExFolder
function TJamSelectionList.AddAllExclude(Folder : TFileName; const ExFolder : TFileName) : TFileName;
var handle : THandle;
    findData : WIN32_FIND_DATA;
    sPath : TFileName;
begin
  //the function requires folder pathes without ending backslashes
  if(Copy(Folder,Length(Folder),1) = '\') then
      Folder := Copy(Folder, 1 ,Length(Folder) -1);

  //if both paths are equal, we have nothing to do
  if CompareText(Folder,ExFolder)=0 then exit;

  handle := FindFirstFile(PChar(Folder+'\*'),findData);
  if handle = INVALID_HANDLE_VALUE then exit; //Nothing to do

  repeat
    if(String(findData.cFileName) = '.') or (String(findData.cFileName) = '..') then
      Continue;

    sPath := Folder + '\' + findData.cFileName;

    if UpperCase(sPath) <> UpperCase(ExFolder) then begin
      if ((findData.dwFileAttributes and FILE_ATTRIBUTE_DIRECTORY) = FILE_ATTRIBUTE_DIRECTORY) then
         sPath := sPath + '\*';
      List.Add(sPath);
    end;
  until not FindNextFile(handle,findData);

  Windows.FindClose(handle);

  sPath := Folder;
  FormatSelectionPath(sPath);
  //finished, all subfolder have been added
  if List.IndexOf(sPath) >= 0 then begin
    Result := sPath;
    exit;
  end;
  //recursion
  Result := AddAllExclude(ExtractFilePath(Folder),Folder);
end;


procedure TJamSelectionList.RemovePathFromSelection(sFQPath : TFileName);
var state : TJamSelectionState;
    sPath : TFileName;
    bIsSubItemOf : Boolean;
begin
  state := IsPathSelected(sFQPath, bIsSubItemOf);
  if state = ssUnchecked then exit;

  if state = ssChecked then begin
    if bIsSubItemOf then begin
      sPath := AddAllExclude(ExtractFilePath(sFQPath),sFQPath);
      FormatSelectionPath(sPath);
      DeleteEntry(List.IndexOf(sPath));
    end//if bIsSubItemOf
    else begin
      FormatSelectionPath(sFQPath);
      DeleteEntry(List.IndexOf(sFQPath));
    end;//else
  end;//if state=ssChecked

  if state = ssGrayed then begin
    RemoveSubFolders(sFQPath);
  end;
end;

procedure TJamSelectionList.RemoveSubFolders(sFQPath : TFileName);
var i : integer;
    tmp : TFileName;
begin
  // nothing to do if string is empty
  if Length(sFQPath)=0 then exit;
  // remove trailing '*'
  if sFQPAth[Length(sFQPath)]='*' then sFQPath := Copy(sFQPAth, 1, Length(sFQPath)-1);
  // delete all items with the same prefix
  for i := List.Count - 1 downto 0 do begin
    tmp := UpperCase(List.Strings[i]);
    if Pos(UpperCase(EnsureBackslash(sFQPath)),tmp) > 0 then DeleteEntry(i);
  end;//for
end;

procedure TJamSelectionList.DeleteEntry(const i: Integer);
var tmp: TFilename;
begin
  tmp := List[i];// get path of entry
  tmp := Copy(tmp,1,Length(tmp)-1);// remove trailing '*'
  // calculate size
  With TJamFolderSizeThread.Create(tmp,OnCompletedFolderSizeThread) do begin
    Tag := -1;// subtract
  end;//with
  List.Delete(i);
end;

procedure TJamSelectionList.RemovePIDLFromSelection(PIDL : PItemIdList);
begin
  RemovePathFromSelection(GetPathFromPidl(PIDL));
end;

procedure TJamSelectionList.BeginUpdate;
begin
  fIsUpdating := True;
end;//BeginUpdate

procedure TJamSelectionList.EndUpdate;
begin
  fIsUpdating := False;
  Changed(Self);
end;//dUpdate

procedure TJamSelectionList.Clear;
begin
  Paths.Clear;
  fSize := 0;
  fFileCount := 0;
end;//Clear

function TJamSelectionList.FindNext: TFileName;
var Win32FindData: TWin32FindData;

  function GetNextFile: TFileName;
  begin
    Result := '';
    if (FFHandle = INVALID_HANDLE_VALUE) then begin
      if (fStackList.Count=0) then exit;
      FFHandle := FindFirstFile(PChar(fStackList.CurrentPath+'*'), Win32FindData);
      if (FFHandle = INVALID_HANDLE_VALUE) then exit;
    end//if FFHandle = INVALID_HANDLE_VALUE
    else begin
      if not FindNextFile(FFHandle,Win32FindData) then begin
        Windows.FindClose(FFHandle);
        FFHandle := INVALID_HANDLE_VALUE;
        exit;
      end;// if not FindNextFile
    end;//else
    Repeat
      //filters virtual folders . and ..
      if ((Win32FindData.cFileName[0]='.') AND (Win32FindData.cFileName[1] in ['.',#0])) then continue;
      //check if it is a directory
      if (Win32FindData.dwFileAttributes AND FILE_ATTRIBUTE_DIRECTORY) <> 0 then Continue;
      Result := fStackList.CurrentPath + Win32FindData.cFileName;
      exit;
    Until not FindNextFile(FFHandle,Win32FindData);
    Windows.FindClose(FFHandle);
    FFHandle := INVALID_HANDLE_VALUE;
  end;//function FindNextFile

  function GetNextFolder: TFileName;
  begin
    Result:='';
    //check, if we got to change to the next folder
    if (fStackList.Count=0) then begin
      while (fi<Self.Paths.Count) do begin                                          //strip off the trailing '*'
        fStackList.Push(FindFirstFile(PChar(Self.Paths.Strings[fi]), Win32FindData), copy(Self.Paths.Strings[fi],1,length(Self.Paths.Strings[fi])-1) );
        Inc(fi);
        if not (fStackList.Top = INVALID_HANDLE_VALUE) then break;
      end;//while
      exit;
    end// if StackList.Count=0
    else begin
      //if there is no file remaining, the handle will be closed
      if not FindNextFile(fStackList.Top,Win32FindData) then begin
        Windows.FindClose(fStackList.Pop);
        // continue one level above
        Result := GetNextFolder;
        exit;
      end;//if not FindNextFile
    end;//else
    Repeat
      if ((Win32FindData.cFileName[0]='.') AND (Win32FindData.cFileName[1] in ['.',#0])) then continue;
      if (Win32FindData.dwFileAttributes AND FILE_ATTRIBUTE_DIRECTORY) <> 0 then Continue;
      Result := Win32FindData.cFileName;
      fStackList.Push(FindFirstFile(PChar(fStackList.CurrentPath+Result+'\*'), Win32FindData), Result);
      exit;
    Until not FindNextFile(fStackList.Top,Win32FindData);
    Windows.FindClose(fStackList.Pop);
    // continue one level above
    Result := GetNextFolder;
  end;//GetNextFolder

begin
  if (fi>Self.Paths.Count-1) and (fStackList.Count=0) then fi:=0;
  if (fSelectedFilesCounter < Self.Paths.Count) then begin
    Result := Self.Paths.Strings[fSelectedFilesCounter];
    While (Result[length(Result)]='*') do begin
      Inc(fSelectedFilesCounter, 1);
      if (fSelectedFilesCounter >= Self.Paths.Count) then begin
        Result:='';
        break;
      end;//if
      Result := Self.Paths.Strings[fSelectedFilesCounter];
    end;//while
    Inc(fSelectedFilesCounter, 1);
    if not (Result='') then exit;
  end;
  Result := GetNextFile;
  if not (Result='') then
    exit //if not exit at this position, FindClose would close the handle
  else begin
    //if there is no new file in the present folder, we change to the next
    Repeat
      GetNextFolder;
      Result := GetNextFile;
    until (Length(Result)>0) or (fStackList.Count=0);
  end;//if
end;//FindNext

procedure TJamSelectionList.Changed(Sender: TObject);
begin
  // reset variables for Next() method if list of selected paths has changed
  fi:=0;
  fSelectedFilesCounter:=0;
  if Assigned(OnChange) then OnChange(Self);
  if (Owner is TJAmShellLink) and not fIsUpdating then
    (Owner as TJamShellLink).SmartRefresh(nil);
end;//Changed

{####################### TJamFolderSizeThread ##################################}

constructor TJamFolderSizeThread.Create(const RootPath: TFilename; TerminateProc: TNotifyEvent);
begin
  Inherited Create(False);
  fRootPath := RootPath;
  fSize     := 0;
  fFileCount:= 0;
  OnTerminate := TerminateProc;
  FreeOnTerminate := True;
  Priority := tpHigher;
end;

procedure TJamFolderSizeThread.Execute;
var F: TWin32FindData;
    h: THandle;
begin
  if DirectoryExists(fRootPath) then
    fRootPath := EnsureBackslash(fRootPAth)
  else begin
    if FileExists(fRootPath) then begin
      h := FindFirstFile(PChar(fRootPath), f);
      if h <> INVALID_HANDLE_VALUE then begin
        Inc(fSize, f.nFileSizeLow + f.nFileSizeHigh*High(f.nFileSizeLow));
        Inc(fFileCount);
        Windows.FindClose(h);
      end;//if h <> ...
    end;//if FileExists
    exit;
  end;//else
  ScanFolder(fRootPath);
end;

procedure TJamFolderSizeThread.ScanFolder(const path: TFilename);
var F: TWin32FindData;
    h: THandle;
begin
  h := FindFirstFile(PChar(path+'*'),F);
  if h = INVALID_HANDLE_VALUE then exit;
  try
    repeat
      if (F.dwFileAttributes and FILE_ATTRIBUTE_DIRECTORY) <> 0 then begin
        if (F.cFileName[0]='.') and (F.cFileName[1] in ['.',#0]) then continue;
        ScanFolder(path + F.cFileName + '\')
      end//if
      else begin
        Inc(fSize, f.nFileSizeLow + f.nFileSizeHigh*High(f.nFileSizeLow));
        Inc(fFileCount);
       end;//else
    until not FindNextFile(h,F);
  finally
    Windows.FindClose(h);
  end;//try
end;

{########################### TJamStack #########################################}

function TJamStack.Pop: THandle;

 function StripLastFolder(const Path: TFileName): TFileName;
 var i: integer;
 begin
   for i:=Length(Path)-1 downto 1 do begin
     if Path[i]='\' then break;
   end; //for
   Result := copy(Path,1,i);
 end;

begin
  fCurrentPath := StripLastFolder(fCurrentPath);
  Result := Self.Top;
  if Count>0 then
    Self.Delete(Count-1);
  if count=0 then
    fCurrentPath := '';
end;

procedure TJamStack.Push(Handle: THandle; Path: String);
begin
  if (Handle=INVALID_HANDLE_VALUE) then exit;
  fCurrentPath := EnsureBackslash(fCurrentPath + Path);
  inherited Add(Pointer(Handle));
end;

function TJamStack.Top: THandle;
begin
  if Count=0 then
    Result := 0
  else
    Result := HWND(inherited Last);
end;

end.
