// ***************************************************************
//  madViewerGui.pas          version: 1.0.2  ·  date: 2013-01-10
//  -------------------------------------------------------------
//  viewer main form
//  -------------------------------------------------------------
//  Copyright (C) 2012 - 2013 www.madshi.net, All Rights Reserved
// ***************************************************************

// 2013-01-10 1.0.2 "Ctrl+C" now copies the selected bug report to clipboard
// 2012-07-03 1.0.1 (1) fixed UTF8 bug when loading madExcept 3 bug reports
//                  (2) improved performance when loading very big reports
//                  (3) added "DontSaveNewLeakReport" registry tweak
// 2012-05-21 1.0.0 initial version

unit madViewerGui;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics,
  Controls, Forms, Dialogs, ExtCtrls, ComCtrls, madExcept, madStrings,
  ImgList, CommCtrl, madTypes, madCodeHook, madTools, ShellAPI, CommDlg,
  Vcl.Menus;

type
  TViewerForm = class(TForm)
    ExcList: TListView;
    Splitter1: TSplitter;
    DetailsPanel: TPanel;
    DeselectTimer: TTimer;
    ClipboardTimer: TTimer;
    procedure ExcListColumnClick(Sender: TObject; Column: TListColumn);
    procedure FormDestroy(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure ExcListChange(Sender: TObject; Item: TListItem; Change: TItemChange);
    procedure DeselectTimerTimer(Sender: TObject);
    procedure ClipboardTimerTimer(Sender: TObject);
    procedure ExcListKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
    FLeakMode : boolean;
    FExceptions : array of IMEException;
    FSortedColumn : integer;
    FSortDown : boolean;
    FPerformNext : function (control: TControl; msg: dword; wParam, lParam: NativeInt) : LRESULT;
    FView : TObject;
    FTabs : HWND;
    FDetailsWndProc : pointer;
    FOldDetailsWndProc : pointer;
    FModified : boolean;
    FClipboard : boolean;
    FMultiFiles : boolean;
    FBugReportFile : UnicodeString;
    FMapFile : boolean;
    procedure Init(const title, bugReportContents: UnicodeString);
    function Save : integer;
    function CompareExceptions(const exc1, exc2: IMEException) : integer;
    function GetColumnText(const exc: IMEException; column: integer; forSorting: boolean) : UnicodeString;
    function GetColumnMinWidth(column: integer) : integer;
    function PerformCallback(control: TControl; msg: dword; wParam, lParam: NativeInt) : LRESULT;
    function DetailsWndMethod(window: HWND; msg: dword; wParam, lParam: NativeInt) : NativeInt; stdcall;
    procedure WMDropFiles(var Message: TMessage); message WM_DROPFILES;
  public
    { Public declarations }
  end;

function ShowBugReportFiles(const bugReportFiles: array of UnicodeString) : boolean;
procedure ShowClipboard;
procedure ShowMapFile(const mapFileName, fileName: UnicodeString);

implementation

{$R *.dfm}

var ViewerForm: TViewerForm;

var CommCtrlVersion : integer = 0;
function IsCommCtrlVersion6 : boolean;
type TDllVersionInfo = packed record cbSize, dwMajorVersion, dwMinorVersion, dwBuildNumber, dwPlatformID : dword end;
var dll : HMODULE;
    dgv : function (var dvi: TDllVersionInfo) : HRESULT; stdcall;
    dvi : TDllVersionInfo;
begin
  if CommCtrlVersion = 0 then begin
    CommCtrlVersion := 5;
    dll := LoadLibrary('comctl32.dll');
    if dll <> 0 then begin
      dgv := GetProcAddress(dll, 'DllGetVersion');
      if @dgv <> nil then begin
        ZeroMemory(@dvi, sizeOf(dvi));
        dvi.cbSize := sizeOf(dvi);
        if SUCCEEDED(dgv(dvi)) then
          CommCtrlVersion := dvi.dwMajorVersion;
      end;
      FreeLibrary(dll);
    end;
  end;
  result := CommCtrlVersion >= 6;
end;

procedure ListView_SetHeaderSortImage(listView: HWND; columnIndex: integer; isAscending: bool);
var header      : HWND;
    columnCount : integer;
    i1          : integer;
    hi          : THDItemW;
    bitmap      : UnicodeString;
begin
  header := ListView_GetHeader(listView);
  columnCount := Header_GetItemCount(header);
  for i1 := 0 to columnCount - 1 do begin
    ZeroMemory(@hi, sizeOf(hi));
    if IsCommCtrlVersion6 then
      hi.mask := HDI_FORMAT
    else
      hi.mask := HDI_FORMAT or HDI_BITMAP;
    SendMessage(header, HDM_GETITEMW, i1, NativeInt(@hi));
    if IsCommCtrlVersion6 then begin
      hi.fmt := hi.fmt and (not $600);
      if i1 = columnIndex then
        if isAscending then
          hi.fmt := hi.fmt or $400
        else
          hi.fmt := hi.fmt or $200;
    end else
      if i1 = columnIndex then begin
        if isAscending then
          bitmap := 'UP'
        else
          bitmap := 'DOWN';
        if hi.hbm <> 0 then
          DeleteObject(hi.hbm);
        hi.fmt := hi.fmt or HDF_BITMAP or HDF_BITMAP_ON_RIGHT;
        hi.hbm := LoadImageW(GetModuleHandle(nil), PWideChar(bitmap), IMAGE_BITMAP, 0, 0, LR_LOADMAP3DCOLORS);
      end else begin
        if hi.hbm <> 0 then
          DeleteObject(hi.hbm);
        hi.mask := hi.mask and (not HDI_BITMAP);
        hi.fmt := hi.fmt and (not (HDF_BITMAP or HDF_BITMAP_ON_RIGHT));
      end;
    SendMessage(header, HDM_SETITEMW, i1, NativeInt(@hi));
  end;
end;

function TViewerForm.GetColumnText(const exc: IMEException; column: integer; forSorting: boolean) : UnicodeString;
begin
  result := '';
  if FLeakMode then begin
    case column of
      0 : if forSorting then
            result := exc.BugReportHeader['allocation number']
          else
            result := exc.BugReportHeader['program up time'];
      1 : result := exc.BugReportHeader['type'];
      2 : begin
            result := exc.BugReportHeader['address'];
            if result = '' then
              result := exc.BugReportHeader['handle'];
          end;
      3 : result := exc.BugReportHeader['size'];
      4 : result := exc.BugReportHeader['access rights'];
      5 : result := exc.BugReportHeader['reference counter'];
      6 : if exc.BugReportHeader['type'] = 'Thread Handle' then begin
            if exc.BugReportHeader['threadId'] <> '' then
              result := 'threadId: ' + exc.BugReportHeader['threadId'] + '; processId: ' + exc.BugReportHeader['processId'] + '; "' + exc.BugReportHeader['process exe'] + '"';
          end else
            if exc.BugReportHeader['type'] = 'Process Handle' then begin
              if exc.BugReportHeader['processId'] <> '' then
                result := 'processId: ' + exc.BugReportHeader['processId'] + '; "' + exc.BugReportHeader['process exe'] + '"';
            end else
              if exc.BugReportHeader['type'] = 'DynamicArray' then begin
                if exc.BugReportHeader['item count'] <> '' then
                  result := 'itemCount: ' + exc.BugReportHeader['item count'] + '; itemSize: ' + exc.BugReportHeader['item size'];
              end else
                if exc.BugReportHeader['type'] = 'Menu Handle' then begin
                  if exc.BugReportHeader['item count'] <> '' then
                    result := 'itemCount: ' + exc.BugReportHeader['item count'];
                end else
                  if exc.BugReportHeader['type'] = 'ImageList Handle' then begin
                    if exc.BugReportHeader['item count'] <> '' then
                      result := 'itemCount: ' + exc.BugReportHeader['item count'] + '; iconSize: ' + exc.BugReportHeader['icon size'];
                  end else
                    if exc.BugReportHeader['type'] = 'Font Handle' then begin
                      result := '"' + exc.BugReportHeader['face'] + '"';
                      if exc.BugReportHeader['height'] <> '' then
                        result := result + ', height: ' + exc.BugReportHeader['height'];
                      if exc.BugReportHeader['width'] <> '' then
                        result := result + ', width: ' + exc.BugReportHeader['width'];
                      if exc.BugReportHeader['weight'] <> '' then
                        result := result + ', ' + exc.BugReportHeader['weight'];
                      if exc.BugReportHeader['style'] <> '' then
                        result := result + ', ' + exc.BugReportHeader['style'];
                    end else
                      if exc.BugReportHeader['type'] = 'Brush Handle' then begin
                        result := exc.BugReportHeader['style'];
                        if exc.BugReportHeader['hatch'] <> '' then
                          result := result + ', ' + exc.BugReportHeader['hatch'];
                        if exc.BugReportHeader['color'] <> '' then
                          result := result + ', color: ' + exc.BugReportHeader['color'];
                      end else
                        if exc.BugReportHeader['type'] = 'Pen Handle' then begin
                          if exc.BugReportHeader['style'] <> '' then
                            result := exc.BugReportHeader['style'] + ', width: ' + exc.BugReportHeader['width'] + ', color: ' + exc.BugReportHeader['color'];
                        end else
                          if (exc.BugReportHeader['type'] = 'Bitmap Handle') or (exc.BugReportHeader['type'] = 'Icon Handle') or (exc.BugReportHeader['type'] = 'Cursor Handle') then begin
                            if exc.BugReportHeader['dimensions'] <> '' then begin
                              result := exc.BugReportHeader['dimensions'] + ' pixels';
                              if exc.BugReportHeader['planes'] <> '' then
                                result := result + ', ' + exc.BugReportHeader['planes'] + ' planes';
                              result := result + ', ' + exc.BugReportHeader['bitdepth'] + ' bpp';
                            end;
                          end else
                            if exc.BugReportHeader['type'] = 'DC Handle' then begin
                              if exc.BugReportHeader['window handle'] <> '' then
                                result := 'window: ' + exc.BugReportHeader['window handle'] + ', class: "' + exc.BugReportHeader['window class'] + '"';
                            end else
                              if exc.BugReportHeader['type'] = 'Region Handle' then begin
                                result := exc.BugReportHeader['complexity'];
                                if exc.BugReportHeader['bounding rect'] <> '' then
                                  result := result + ', rect: ' + exc.BugReportHeader['bounding rect'];
                              end else
                                if exc.BugReportHeader['type'] = 'Palette Handle' then begin
                                  if exc.BugReportHeader['palette entries'] <> '' then
                                    result := exc.BugReportHeader['palette entries'] + ' palette entries';
                                end else
                                  if exc.BugReportHeader['type'] = 'Accelerator Handle' then begin
                                    if exc.BugReportHeader['accelerator entries'] <> '' then
                                      result := exc.BugReportHeader['accelerator entries'] + ' accelerator entries';
                                  end else
                                    if exc.BugReportHeader['type'] = 'Window Handle' then begin
                                      result := '';
                                      if exc.BugReportHeader['class name'] <> '' then
                                        result := result + ', class: "' + exc.BugReportHeader['class name'] + '"';
                                      if (exc.BugReportHeader['visible'] = '+') and (exc.BugReportHeader['rect'] <> '') then
                                        result := result + ', rect: ' + exc.BugReportHeader['rect'];
                                      if exc.BugReportHeader['text'] <> '' then
                                        result := result + ', text: "' + exc.BugReportHeader['text'] + '"';
                                      Delete(result, 1, 2);
                                    end else
                                      if exc.BugReportHeader['type'] = 'MetaFile Handle' then
                                        result := exc.BugReportHeader['description']
                                      else
                                        if exc.BugReportHeader['type'] = 'Hook Handle' then
                                          result := exc.BugReportHeader['hook type']
                                        else
                                          if exc.BugReportHeader['type'] = 'ColorSpace Handle' then begin
                                            if exc.BugReportHeader['file'] <> '' then
                                              result := ', "' + exc.BugReportHeader['file'] + '"';
                                            if exc.BugReportHeader['color space type'] <> '' then
                                              result := result + ', ' + exc.BugReportHeader['color space type'];
                                            if exc.BugReportHeader['intent'] <> '' then
                                              result := result + ', ' + exc.BugReportHeader['intent'];
                                            Delete(result, 1, 2);
                                          end else
                                            if exc.BugReportHeader['contents'] <> '' then
                                              result := '"' + exc.BugReportHeader['contents'] + '"'
                                            else
                                              if exc.BugReportHeader['name'] <> '' then
                                                result := '"' + Exc.BugReportHeader['name'] + '"'
                                              else
                                                if exc.BugReportHeader['message'] <> '' then
                                                  result := '"' + exc.BugReportHeader['message'] + '"'
                                                else
                                                  if (exc.BugReportHeader['type'] = 'AnsiString') and (exc.BugReportHeader['string length'] <> '') then
                                                    result := exc.BugReportHeader['string length'] + ' bytes (binary data)';
    end;
  end else
    case column of
      0 : result := exc.BugReportHeader['date/time'];
      1 : if exc.BugReportHeader['exception class'] <> '' then
            result := 'crash'
          else
            result := 'freeze';
      2 : result := exc.BugReportHeader['executable'];
      3 : result := exc.BugReportHeader['current module'];
      4 : if exc.BugReportHeader['exception class'] <> '' then
            result := exc.BugReportHeader['exception class']
          else
            result := './.';
      5 : result := exc.BugReportHeader['exception message'];
    end;
  ReplaceStrW(result, '&', '&&');
end;

function TViewerForm.GetColumnMinWidth(column: integer) : integer;
begin
  if FLeakMode then begin
    case column of
      0 :  result := 70;
      1 :  result := 140;
      2 :  result := 80;
      3 :  result := 60;
      4 :  result := 80;
      5 :  result := 85;
      6 :  result := 200;
      else result := 70;
    end;
  end else
    case column of
      0 :  result := 100;
      1 :  result := 70;
      2 :  result := 100;
      3 :  result := 80;
      4 :  result := 120;
      5 :  result := 200;
      else result := 70;
    end;
end;

function TViewerForm.CompareExceptions(const exc1, exc2: IMEException) : integer;
var i1       : integer;
    s1, s2   : UnicodeString;
    i64, i65 : int64;
begin
  s1 := GetColumnText(exc1, FSortedColumn, true);
  s2 := GetColumnText(exc2, FSortedColumn, true);
  i64 := StrToInt64Def(s1, -777);
  i65 := StrToInt64Def(s2, -777);
  if (i64 = -777) or (i65 = -777) then begin
    result := CompareTextW(s1, s2);
    if result = 0 then
      for i1 := 0 to ExcList.Columns.Count - 1 do
        if i1 <> FSortedColumn then begin
          result := CompareTextW(GetColumnText(exc1, i1, true), GetColumnText(exc2, i1, true));
          if result <> 0 then
            break;
        end;
  end else
    if i64 < i65 then
      result := -1
    else
      if i64 > i65 then
        result := +1
      else
        result := 0;
end;

procedure TViewerForm.ExcListColumnClick(Sender: TObject; Column: TListColumn);

  procedure InternalQuickSort(l, r: integer);
  var i1, i2, i3 : integer;
      e1         : IMEException;
  begin
    repeat
      i1 := l;
      i2 := r;
      i3 := (l + r) shr 1;
      repeat
        if FSortDown then begin
          while CompareExceptions(FExceptions[i1], FExceptions[i3]) < 0 do inc(i1);
          while CompareExceptions(FExceptions[i2], FExceptions[i3]) > 0 do dec(i2);
        end else begin
          while CompareExceptions(FExceptions[i3], FExceptions[i1]) < 0 do inc(i1);
          while CompareExceptions(FExceptions[i3], FExceptions[i2]) > 0 do dec(i2);
        end;
        if i1 <= i2 then begin
          e1 := FExceptions[i1];
          FExceptions[i1] := FExceptions[i2];
          FExceptions[i2] := e1;
          if      i3 = i1 then i3 := i2
          else if i3 = i2 then i3 := i1;
          inc(i1);
          dec(i2);
        end;
      until i1 > i2;
      if l < i2 then InternalQuickSort(l, i2);
      l := i1;
    until i1 >= r;
  end;

var index : integer;
    exc   : IMEException;
    i1    : integer;
begin
  if Column = nil then
    index := 0
  else
    index := Column.Index;
  if FSortedColumn = index then
    FSortDown := not FSortDown
  else
    FSortDown := false;
  FSortedColumn := index;
  ListView_SetHeaderSortImage(ExcList.Handle, index, not FSortDown);
  if (ExcList.Selected <> nil) and (ExcList.Selected.Index >= 0) and (ExcList.Selected.Index < Length(FExceptions)) then
    exc := FExceptions[ExcList.Selected.Index]
  else
    exc := nil;
  if FExceptions <> nil then
    InternalQuickSort(0, high(FExceptions));
  SendMessage(ExcList.Handle, LVM_DELETEALLITEMS, 0, 0);
  SendMessage(ExcList.Handle, LVM_SETITEMCOUNT, Length(FExceptions), 0);
  if exc <> nil then
    for i1 := 0 to high(FExceptions) do
      if FExceptions[i1] = exc then begin
        with ExcList.Items[i1] do begin
          MakeVisible(false);
          Focused := true;
          Selected := true;
        end;
        break;
      end;
end;

procedure TViewerForm.ExcListKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
var index, i1 : integer;
begin
  if (Key = VK_DELETE) and (ExcList.Selected <> nil) then begin
    index := ExcList.Selected.Index;
    for i1 := index to Length(FExceptions) - 2 do
      FExceptions[i1] := FExceptions[i1 + 1];
    SetLength(FExceptions, Length(FExceptions) - 1);
    SendMessage(ExcList.Handle, LVM_DELETEITEM, index, 0);
    if index = Length(FExceptions) then
      dec(index);
    if index >= 0 then begin
      with ExcList.Items[index] do begin
        MakeVisible(false);
        Focused := true;
        Selected := true;
      end;
      if (not FClipboard) and (not FMapFile) and (not FModified) then begin
        FModified := true;
        Caption := Caption + '  <modified>';
      end;
    end else
      Init('madExceptViewer', '');
  end else
    if (Key = ord('C')) and (ssCtrl in Shift) then
      FillClipboard(FExceptions[ExcList.Selected.Index].GetBugReport(false));
end;

function GlobalPerformCallback(control: TControl; msg: dword; wParam, lParam: NativeInt) : LRESULT;
begin
  result := ViewerForm.PerformCallback(control, msg, wParam, lParam);
end;

function TViewerForm.PerformCallback(control: TControl; msg: dword; wParam, lParam: NativeInt) : LRESULT;
var di : PLVDispInfoW;
    s1 : UnicodeString;
begin
  if (msg = CN_NOTIFY) and (PNMHDR(lParam).hwndFrom = ExcList.Handle) and ((PNMHDR(lParam).code = LVN_GETDISPINFOA) or (PNMHDR(lParam).code = LVN_GETDISPINFOW)) then begin
    // there's a bug in the VCL <sigh>
    // we work around it by manually replying to LVN_GETDISPINFO
    di := pointer(lParam);
    if di.item.mask and LVIF_TEXT <> 0 then begin
      if (di.item.iItem >= 0) and (di.item.iItem < Length(FExceptions)) then
        s1 := GetColumnText(FExceptions[di.item.iItem], di.item.iSubItem, false) + '  '
      else
        s1 := '';
      if di.hdr.code = LVN_GETDISPINFOW then
        StrPLCopy(PWideChar(di.item.pszText), s1, di.item.cchTextMax - 1)
      else
        StrPLCopy(PAnsiChar(di.item.pszText), AnsiString(s1), di.item.cchTextMax - 1);
    end;
    di.item.iImage := -1;
    di.item.iIndent := 0;
    result := 0;
  end else
    result := FPerformNext(control, msg, wParam, lParam);
end;

function TViewerForm.DetailsWndMethod(window: HWND; msg: dword; wParam, lParam: NativeInt) : NativeInt; stdcall;
var r1, r2 : TRect;
    ix, iy : integer;
begin
  if (msg = WM_NOTIFY) and (PNmHdr(lParam)^.code = TCN_SELCHANGE) and
     (ExcList.Selected <> nil) and (ExcList.Selected.Index >= 0) and (ExcList.Selected.Index < Length(FExceptions)) then begin
    if FView = nil then
      FView := CreateExceptionView(DetailsPanel.Handle, DetailsPanel.ClientRect, FTabs);
    UpdateExceptionView(FView, FExceptions[ExcList.Selected.Index]);
  end;
  result := CallWindowProc(FOldDetailsWndProc, window, msg, wParam, lParam);
  if (msg = WM_WINDOWPOSCHANGED) and (window = DetailsPanel.Handle) then begin
    if (PWindowPos(lParam)^.flags and SWP_NOSIZE     = 0) and
       (PWindowPos(lParam)^.flags and SWP_SHOWWINDOW = 0) and
       (PWindowPos(lParam)^.flags and SWP_HIDEWINDOW = 0) then begin
      Windows.GetWindowRect(FTabs, r1);
      Windows.GetWindowRect(GetWindow(FTabs, GW_CHILD), r2);
      ix := DetailsPanel.Width  + 2 - (r1.Right  - r1.Left);
      iy := DetailsPanel.Height + 2 - (r1.Bottom - r1.Top );
      SetWindowPos(GetWindow(FTabs, GW_CHILD), 0, 0, 0, r2.Right - r2.Left + ix, r2.Bottom - r2.Top + iy, SWP_NOMOVE);
      SetWindowPos(FTabs, 0, 0, 0, DetailsPanel.Width + 2, DetailsPanel.Height + 2, SWP_NOMOVE);
    end;
  end;
end;

procedure TViewerForm.FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if (Key = ord('S')) and (GetKeyState(VK_CONTROL) and $8000 <> 0) then
    Save;
end;

procedure TViewerForm.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = char(VK_ESCAPE) then
    Close;
end;

procedure TViewerForm.ExcListChange(Sender: TObject; Item: TListItem; Change: TItemChange);
begin
  if Change = ctState then
    if (ExcList.Selected <> nil) and (ExcList.Selected.Index >= 0) and (ExcList.Selected.Index < Length(FExceptions)) then begin
      if FView = nil then
        FView := CreateExceptionView(DetailsPanel.Handle, DetailsPanel.ClientRect, FTabs);
      UpdateExceptionView(FView, FExceptions[ExcList.Selected.Index]);
    end else
      DeselectTimer.Enabled := true;
end;

procedure TViewerForm.DeselectTimerTimer(Sender: TObject);
begin
  DeselectTimer.Enabled := false;
  if (FView <> nil) and ((ExcList.Selected = nil) or (ExcList.Selected.Index < 0) or (ExcList.Selected.Index > high(FExceptions))) then begin
    CloseExceptionView(FView);
    FView := nil;
    FTabs := 0;
  end;
end;

function TViewerForm.Save : integer;
const CSIDL_DESKTOPDIRECTORY = $10;
var fh       : THandle;
    as1      : AnsiString;
    i1       : integer;
    c1       : dword;
    ofn      : TOpenFileNameW;
    us1, us2 : UnicodeString;
begin
  if FMultiFiles or FClipboard or FMapFile or (FBugReportFile = '') then begin
    us1 := FBugReportFile;
    us1 := us1 + #0;
    SetLength(us1, MAX_PATH + 1);
    us2 := GetSpecialFolderW(CSIDL_DESKTOPDIRECTORY, true);
    ZeroMemory(@ofn, sizeOf(ofn));
    ofn.lStructSize     := sizeOf(ofn);
    ofn.hWndOwner       := Handle;
    ofn.nFilterIndex    := 1;
    ofn.nMaxFile        := MAX_PATH;
    ofn.Flags           := OFN_NOREADONLYRETURN or OFN_HIDEREADONLY or OFN_OVERWRITEPROMPT or OFN_PATHMUSTEXIST;
    ofn.lpstrFile       := PWideChar(us1);
    ofn.lpstrInitialDir := PWideChar(us2);
    if FLeakMode then
      ofn.lpstrTitle := 'save leak report file...'
    else
      ofn.lpstrTitle := 'save bug report file...';
    PWideChar(ofn.lpstrFilter) := '*.mbr' + #0 + '*.mbr' + #0;
    PWideChar(ofn.lpstrDefExt) := '.mbr';
    if GetSaveFileNameW(ofn) then begin
      FBugReportFile := PWideChar(ofn.lpstrFile);
      FMultiFiles := false;
      FClipboard := false;
      FMapFile := false;
    end;
  end;
  if (not FMultiFiles) and (not FClipboard) and (not FMapFile) and (FBugReportFile <> '') then begin
    as1 := '';
    for i1 := 0 to high(FExceptions) do
      as1 := as1 + EncodeUtf8(FExceptions[i1].BugReport) + #$D#$A + #$D#$A;
    Delete(as1, Length(as1) - 1, 2);
    if as1 <> '' then begin
      fh := CreateFileW(PWideChar(FBugReportFile), GENERIC_WRITE, 0, nil, CREATE_ALWAYS, 0, 0);
      if fh <> INVALID_HANDLE_VALUE then begin
        WriteFile(fh, as1[1], Length(as1), c1, nil);
        CloseHandle(fh);
      end;
    end;
    Caption := ExtractFileNameW(FBugReportFile) + ' in ' + Copy(ExtractFilePathW(FBugReportFile), 1, Length(ExtractFilePathW(FBugReportFile)) - 1);
    FModified := false;
    result := IDYES;
  end else
    result := IDCANCEL;
end;

procedure TViewerForm.FormCloseQuery(Sender: TObject; var CanClose: Boolean);

  function RegReadDword(key: HKEY; const path: AnsiString; const name: AnsiString = '') : dword;
  var key2 : HKEY;
      len  : integer;
  begin
    result := 0;
    if RegOpenKeyExA(key, PAnsiChar(path), 0, KEY_READ, key2) = ERROR_SUCCESS then begin
      len := 4;
      if RegQueryValueExA(key2, PAnsiChar(name), nil, nil, @result, @len) <> ERROR_SUCCESS then
        result := 0;
      RegCloseKey(key2);
    end;
  end;

var result : integer;
begin
  if FModified or FClipboard or (FMapFile and (RegReadDword(HKEY_CURRENT_USER, 'Software\madshi\madExceptViewer', 'DontSaveNewLeakReport') <> 1)) then begin
    if FLeakMode then begin
      if FMultiFiles then
        result := MessageBoxW(Handle, 'Do you want to save the leak reports?', 'Question...', MB_ICONQUESTION or MB_YESNOCANCEL)
      else
        result := MessageBoxW(Handle, 'Do you want to save the leak report?', 'Question...', MB_ICONQUESTION or MB_YESNOCANCEL);
    end else
      if FMultiFiles then
        result := MessageBoxW(Handle, 'Do you want to save the bug reports?', 'Question...', MB_ICONQUESTION or MB_YESNOCANCEL)
      else
        result := MessageBoxW(Handle, 'Do you want to save the bug report?', 'Question...', MB_ICONQUESTION or MB_YESNOCANCEL);
    if result = IDYES then
      result := Save;
    CanClose := result <> IDCANCEL;
  end else
    CanClose := true;
end;

procedure TViewerForm.FormDestroy(Sender: TObject);
begin
  DragAcceptFiles(Handle, false);
  UnhookCode(@FPerformNext);
  {$ifdef win64}SetWindowLongPtrW{$else}SetWindowLongW{$endif}(DetailsPanel.Handle, GWL_WNDPROC, NativeInt(FOldDetailsWndProc));
  VirtualFree(FDetailsWndProc, 0, MEM_RELEASE);
  if FView <> nil then begin
    CloseExceptionView(FView);
    FView := nil;
    FTabs := 0;
  end;
end;

procedure TViewerForm.Init(const title, bugReportContents: UnicodeString);

  procedure SetColumns(const captions: array of UnicodeString);
  var i1 : integer;
  begin
    ExcList.Columns.Clear;
    for i1 := 0 to high(captions) do
      with ExcList.Columns.Add do begin
        if captions[i1][1] = '>' then begin
          Caption := Copy(captions[i1], 2, maxInt);
          Alignment := taRightJustify;
        end else
          Caption := captions[i1];
        Width := GetColumnMinWidth(i1);
      end;
  end;

var s1, s2   : UnicodeString;
    i1, i2   : integer;
    perform  : function (Msg: Cardinal; WParam: WPARAM; LParam: LPARAM) : LRESULT of object;
    r1, r2   : TRect;
    ix, iy   : integer;
    mixed    : boolean;
    win      : HWND;
    pos      : integer;
    lastLeak : boolean;
begin
  FModified := false;
  FClipboard := false;
  FMultiFiles := false;
  FBugReportFile := '';
  FMapFile := false;
  Caption := title;
  ix := 780;
  iy := 540;
  if GetSystemMetrics(SM_CXFULLSCREEN) div 3 * 2 > ix then
    ix := GetSystemMetrics(SM_CXFULLSCREEN) div 3 * 2;
  if GetSystemMetrics(SM_CYFULLSCREEN) div 4 * 3 > iy then
    iy := GetSystemMetrics(SM_CYFULLSCREEN) div 4 * 3;
  if FDetailsWndProc = nil then begin
    perform := self.Perform;
    HookCode(TMethod(perform).code, @GlobalPerformCallback, @FPerformNext);
    FDetailsWndProc := MethodToProcedure(self, @TViewerForm.DetailsWndMethod);
    FOldDetailsWndProc := pointer({$ifdef win64}SetWindowLongPtrW{$else}SetWindowLongW{$endif}(DetailsPanel.Handle, GWL_WNDPROC, NativeInt(FDetailsWndProc)));
  end;
  FExceptions := nil;
  FSortedColumn := -1;
  s1 := bugReportContents;
  TrimStrW(s1);
  mixed := false;
  i1 := PosStrW('date/time', s1);
  i2 := PosStrW('allocation number', s1);
  if (i1 > 0) or (i2 > 0) then begin
    if FLeakMode <> ((i2 > 0) and ((i1 = 0) or (i2 < i1))) then begin
      FLeakMode := not FLeakMode;
      DeselectTimerTimer(nil);
    end;
    if FLeakMode then
      i1 := i2;
    if i1 > 1 then
      Delete(s1, 1, i1 - 1);
    pos := 1;
    lastLeak := FLeakMode;
    while s1 <> '' do begin
      if lastLeak then begin
        i2 := PosStrW(#$D#$A + #$D#$A + 'allocation number', s1, pos, maxInt);
        if i2 > 0 then
          i1 := PosStrW(#$D#$A + #$D#$A + 'date/time', s1, pos, i2)
        else
          i1 := PosStrW(#$D#$A + #$D#$A + 'date/time', s1, pos, maxInt);
      end else begin
        i1 := PosStrW(#$D#$A + #$D#$A + 'date/time', s1, pos, maxInt);
        if i1 > 0 then
          i2 := PosStrW(#$D#$A + #$D#$A + 'allocation number', s1, pos, i1)
        else
          i2 := PosStrW(#$D#$A + #$D#$A + 'allocation number', s1, pos, maxInt);
      end;
      lastLeak := (i2 > 0) and ((i1 = 0) or (i2 < i1));
      if lastLeak then
        i1 := i2;
      if i1 > 0 then begin
        s2 := Copy(s1, pos, i1 - pos);
        pos := i1 + 4;
      end else begin
        s2 := Copy(s1, pos, maxInt);
        s1 := '';
      end;
      TrimStrW(s2);
      if s2 <> '' then
        if (PosTextIs1W('date/time',         s2) and (not FLeakMode)) or
           (PosTextIs1W('allocation number', s2) and      FLeakMode ) then begin
          SetLength(FExceptions, Length(FExceptions) + 1);
          FExceptions[high(FExceptions)] := ImportBugReport(s2);
          FExceptions[high(FExceptions)].AutoShowBugReport := true;
        end else
          mixed := true;
    end;
    if mixed then begin
      if Visible then
        win := Handle
      else
        win := 0;
      if FLeakMode then
        s1 := 'Only the leak reports are shown now.'
      else
        s1 := 'Only the bug/freeze reports are shown now.';
      MessageBox(win, PWideChar('Please don''t mix bug/freeze reports and leak reports.' + #$D#$A + #$D#$A + s1), 'Information', MB_ICONINFORMATION);
    end;
    ListView_SetHeaderSortImage(ExcList.Handle, 0, false);
    if FLeakMode then
      SetColumns(['>time', 'type', '>value', '>size', '>access', '>refCount', 'properties'])
    else
      SetColumns(['date/time', 'type', 'executable', 'module', 'exception class', 'exception message']);
    SendMessage(ExcList.Handle, LVM_DELETEALLITEMS, 0, 0);
    SendMessage(ExcList.Handle, LVM_SETITEMCOUNT, Length(FExceptions), 0);
    ExcListColumnClick(nil, nil);
    for i1 := 0 to ExcList.Columns.Count - 1 do begin
      SendMessageW(ExcList.Handle, LVM_SETCOLUMNWIDTH, i1, LVSCW_AUTOSIZE);
      i2 := SendMessageW(ExcList.Handle, LVM_GETCOLUMNWIDTH, i1, 0) + 10;
      if GetColumnMinWidth(i1) > i2 then
        i2 := GetColumnMinWidth(i1);
      SendMessageW(ExcList.Handle, LVM_SETCOLUMNWIDTH, i1, i2);
    end;
    if FLeakMode or (Length(FExceptions) > 1) then begin
      ListView_GetItemRect(ExcList.Handle, 0, r1, LVIR_BOUNDS);
      if Length(FExceptions) > 1 then
        ListView_GetItemRect(ExcList.Handle, 1, r2, LVIR_BOUNDS)
      else
        r2.Bottom := r1.Bottom * 2 - r1.Top;
      i1 := Length(FExceptions);
      if i1 > 12 then
        i1 := 12;
      ExcList.Height := r1.Top + (r2.Bottom - r1.Top) div 2 * (i1 + 1) + GetSystemMetrics(SM_CYHSCROLL) + 2;
      if (r1.Right + 80 < GetSystemMetrics(SM_CXFULLSCREEN)) and (r1.Right + 80 > ix) then
        ix := r1.Right + 80;
    end;
  end else begin
    if FView <> nil then begin
      CloseExceptionView(FView);
      FView := nil;
      FTabs := 0;
    end;
    SendMessage(ExcList.Handle, LVM_DELETEALLITEMS, 0, 0);
    FExceptions := nil;
    FLeakMode := false;
  end;
  Splitter1.Visible := FLeakMode or (Length(FExceptions) > 1);
  ExcList.Visible := FLeakMode or (Length(FExceptions) > 1);
  if FExceptions = nil then begin
    DetailsPanel.Caption := 'drop a bug report file here...';
    Width := 400;
    Height := 200;
    if not Visible then begin
      Left := GetSystemMetrics(SM_CXFULLSCREEN) div 6;
      Top := GetSystemMetrics(SM_CYFULLSCREEN) div 8;
    end;
    ClipboardTimer.Enabled := true;
  end else begin
    ClipboardTimer.Enabled := false;
    DetailsPanel.Caption := '';
    Width := ix;
    Height := iy;
    if not Visible then begin
      Left := (GetSystemMetrics(SM_CXFULLSCREEN) - Width) div 2;
      Top := (GetSystemMetrics(SM_CYFULLSCREEN) - Height) div 2;
    end;
    with ExcList.Items[0] do begin
      MakeVisible(false);
      Focused := true;
      Selected := true;
    end;
    if Visible then
      if ExcList.Visible then
        ExcList.SetFocus
      else
        if FTabs <> 0 then
          Windows.SetFocus(FTabs);
  end;
  DragAcceptFiles(Handle, true);
end;

function ReadBugReportFiles(const bugReportFiles: array of UnicodeString; out title: UnicodeString; out bugReportContents: UnicodeString; out bugReportFile: UnicodeString; out count: integer) : boolean;
var s1   : AnsiString;
    fh   : THandle;
    c1   : dword;
    i1   : integer;
    path : UnicodeString;
begin
  title := '';
  bugReportContents := '';
  bugReportFile := '';
  count := 0;
  for i1 := 0 to high(bugReportFiles) do begin
    fh := CreateFileW(PWideChar(bugReportFiles[i1]), GENERIC_READ, FILE_SHARE_READ, nil, OPEN_EXISTING, 0, 0);
    c1 := 0;
    if fh <> INVALID_HANDLE_VALUE then begin
      if (GetFileSize(fh, @c1) < 50 * 1024 * 1024) and (c1 = 0) then begin
        SetLength(s1, GetFileSize(fh, nil));
        if (s1 <> '') and ReadFile(fh, s1[1], Length(s1), c1, nil) and ((PosStrA('date/time', s1) > 0) or (PosStrA('allocation number', s1) > 0)) then begin
          inc(count);
          title := bugReportFiles[i1];
          bugReportFile := bugReportFiles[i1];
          if count = 1 then
            path := ExtractFilePathW(bugReportFiles[i1])
          else
            if not IsTextEqualW(path, ExtractFilePathW(bugReportFiles[i1])) then
              path := '';
          if PosStrA('madExcept version : 3', s1) > 0 then
            bugReportContents := bugReportContents + #$D#$A + #$D#$A + UnicodeString(s1)
          else
            bugReportContents := bugReportContents + #$D#$A + #$D#$A + DecodeUtf8(s1);
        end;
      end;
      CloseHandle(fh);
    end;
  end;
  if count > 1 then begin
    title := IntToStr(count) + ' bug report files';
    if path <> '' then
      title := title + ' in ' + Copy(path, 1, Length(path) - 1);
    bugReportFile := '';
  end else
    if path <> '' then
      title := ExtractFileNameW(title) + ' in ' + Copy(path, 1, Length(path) - 1);
  result := bugReportContents <> '';
end;

function ShowBugReportFiles(const bugReportFiles: array of UnicodeString) : boolean;
var title         : UnicodeString;
    bugReports    : UnicodeString;
    bugReportFile : UnicodeString;
    count         : integer;
begin
  result := ReadBugReportFiles(bugReportFiles, title, bugReports, bugReportFile, count);
  if result then begin
    Application.CreateForm(TViewerForm, ViewerForm);
    ViewerForm.Init(title, bugReports);
    ViewerForm.FMultiFiles := count > 1;
    ViewerForm.FBugReportFile := bugReportFile;
  end;
end;

function ReadClipboard(out bugReportContents: UnicodeString) : boolean;
var mem : HGLOBAL;
    buf : pointer;
begin
  bugReportContents := '';
  if OpenClipboard(0) then begin
    mem := GetClipboardData(CF_UNICODETEXT);
    if (mem <> 0) and (GlobalSize(mem) > 1) and (GlobalSize(mem) < 50 * 1024 * 1024) then begin
      buf := GlobalLock(mem);
      if buf <> nil then begin
        SetLength(bugReportContents, GlobalSize(mem) div 2);
        Move(buf^, bugReportContents[1], Length(bugReportContents) * 2);
        GlobalUnlock(mem);
        CloseClipboard;
        TrimStrW(bugReportContents);
        if PosStrW('madExcept version : 3', bugReportContents) = 0 then
          bugReportContents := DecodeUtf8(AnsiString(bugReportContents));
      end;
    end;
    CloseClipboard;
  end;
  result := (PosStrW('date/time', bugReportContents) > 0) or (PosStrW('allocation number', bugReportContents) > 0);
end;

procedure ShowClipboard;
var bugReportContents : UnicodeString;
begin
  Application.CreateForm(TViewerForm, ViewerForm);
  if ReadClipboard(bugReportContents) then begin
    ViewerForm.Init('bug report in <Clipboard>', bugReportContents);
    ViewerForm.FClipboard := true;
    if ViewerForm.FLeakMode then
      ViewerForm.Caption := 'leak report in <Clipboard>';
  end else
    ViewerForm.Init('madExcept Viewer', '');
end;

procedure ShowMapFile(const mapFileName, fileName: UnicodeString);
var mf1, mf2 : THandle;
    buf      : PAnsiChar;
    b1       : boolean;
    st       : TSystemTime;
begin
  b1 := true;
  Application.CreateForm(TViewerForm, ViewerForm);
  mf1 := OpenFileMappingW(FILE_MAP_READ, false, PWideChar(mapFileName));
  if mf1 <> 0 then begin
    buf := MapViewOfFile(mf1, FILE_MAP_READ, 0, 0, 0);
    if buf <> nil then begin
      mf2 := dword(pointer(buf)^);
      UnmapViewOfFile(buf);
      buf := MapViewOfFile(mf2, FILE_MAP_READ, 0, 0, 0);
      if buf <> nil then begin
        b1 := false;
        GetLocalTime(st);
        ViewerForm.Init(fileName + ' - ' +
                        IntToStrExW(dword(st.wYear)) + '-' + IntToStrExW(dword(st.wMonth), 2) + '-' + IntToStrExW(dword(st.wDay), 2) + ' - ' +
                        IntToStrExW(dword(st.wHour), 2) + '.' + IntToStrExW(dword(st.wMinute), 2) + '.' + IntToStrExW(dword(st.wSecond), 2) + ' - leak report',
                        DecodeUtf8(buf));
        if not ViewerForm.FLeakMode then
          ViewerForm.Caption := fileName + ' - bug report';
        ViewerForm.FBugReportFile := ViewerForm.Caption;
        ViewerForm.Caption := ViewerForm.Caption + '  <not saved yet>';
        ViewerForm.FMapFile := true;
        UnmapViewOfFile(buf);
      end;
      CloseHandle(mf2);
    end;
    CloseHandle(mf1);
  end;
  if b1 then
    ViewerForm.Init('madExcept Viewer', '');
end;

procedure TViewerForm.WMDropFiles(var Message: TMessage);
var arrCh         : array [0..MAX_PATH] of WideChar;
    i1            : integer;
    files         : array of UnicodeString;
    title         : UnicodeString;
    bugReports    : UnicodeString;
    bugReportFile : UnicodeString;
    count         : integer;
begin
  SetLength(files, DragQueryFileW(Message.wParam, NativeUInt(-1), nil, 0));
  for i1 := 0 to high(files) do
    if integer(DragQueryFileW(Message.wParam, i1, arrCh, MAX_PATH)) > 0 then
      files[i1] := arrCh;
  DragFinish(Message.wParam);
  Message.Result := 0;
  ReplyMessage(0);
  if ReadBugReportFiles(files, title, bugReports, bugReportFile, count) then begin
    Init(title, bugReports);
    FMultiFiles := count > 1;
    FBugReportFile := bugReportFile;
  end;
  SetForegroundWindow(Handle);
end;

procedure TViewerForm.ClipboardTimerTimer(Sender: TObject);
var bugReportContents : UnicodeString;
begin
  if ReadClipboard(bugReportContents) then begin
    ClipboardTimer.Enabled := false;
    Init('bug report in <Clipboard>', bugReportContents);
    FClipboard := true;
    if FLeakMode then
      Caption := 'leak report in <Clipboard>';
  end;
end;

end.
