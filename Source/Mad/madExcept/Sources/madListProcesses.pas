// ***************************************************************
//  madListProcesses.pas      version: 1.1.0  ·  date: 2012-04-05
//  -------------------------------------------------------------
//  madExcept plugin "list of running processes"
//  -------------------------------------------------------------
//  Copyright (C) 1999 - 2012 www.madshi.net, All Rights Reserved
// ***************************************************************

// 2012-04-05 1.1.0 added x64 and unicode support
// 2009-07-21 1.0b  added gdi/user object count
// 2009-02-09 1.0a  Delphi 2009 support
// 2005-07-09 1.0   initial release

unit madListProcesses;

{$I mad.inc}

interface

uses madTypes;

// ***************************************************************

// process list with the following format:
// "processID fileName [sessionID] priority filePath"
function GetProcessList : UnicodeString;

// ***************************************************************

implementation

uses Windows, madExcept, madStrings;

// ***************************************************************
// enumeration of processes/threads/modules in win9x

type
  TProcessEntry32 = record
    size          : dword;
    usage         : dword;
    process       : dword;       // this process (ID)
    defaultHeap   : NativeUInt;  // default heap (ID)
    module        : dword;
    threadCount   : dword;
    parentProcess : dword;       // this process's parent process (ID)
    basePriority  : integer;     // Base priority of process's threads
    flags         : dword;
    exeFile       : array [0..MAX_PATH - 1] of AnsiChar;
  end;

var
  Process32First           : function (snap: THandle; var pe: TProcessEntry32) : bool stdcall = nil;
  Process32Next            : function (snap: THandle; var pe: TProcessEntry32) : bool stdcall = nil;
  CreateToolhelp32Snapshot : function (flags, pid: dword) : THandle stdcall = nil;

// ***************************************************************
// enumeration of processes/threads/modules in winNT

type
  TNtProcessInfo = record
    offset      : dword;
    numThreads  : dword;
    d1          : array [2..13] of dword;
    nameLen     : word;
    nameMaxLen  : word;
    {$ifdef win64}
      dummy       : dword;
    {$endif}
    nameBuf     : PWideChar;
    d2          : dword;
    pid         : NativeUInt;
    parentPid   : NativeUInt;
    handleCount : cardinal;
    sessionId   : cardinal;
  end;

var
  NtQuerySystemInformation : function (infoClass: NativeUInt; buf: pointer; size: dword; retSize: TPCardinal) : dword stdcall = nil;
  GetModuleFileNameEx      : function (process: THandle; module: HMODULE; fileName: PWideChar; size: dword) : dword stdcall = nil;
  GetGuiResources          : function (process: THandle; flags: dword) : dword stdcall = nil;

// ***************************************************************

function GetProcessList : UnicodeString;
var count  : integer;
    items  : array of record
               fileName    : UnicodeString;
               path        : UnicodeString;
               pid         : dword;
               sid         : dword;
               priority    : integer;
               gdiobjects  : integer;
               userobjects : integer;
             end;

  procedure AddItem(const exeFile: UnicodeString; pid, sid: dword);
  var i1 : integer;
      ph : THandle;
  begin
    if Length(items) = count then
      if count = 0 then
           SetLength(items, 64       )
      else SetLength(items, count * 2);
    items[count].pid         := pid;
    items[count].sid         := sid;
    items[count].fileName    := exeFile;
    items[count].path        := '';
    items[count].priority    := -1;
    items[count].gdiobjects  := 0;
    items[count].userobjects := 0;
    for i1 := Length(exeFile) downto 1 do
      if exeFile[i1] = '\' then begin
        items[count].path     := Copy(exeFile, 1, i1 - 1);
        items[count].fileName := Copy(exeFile, i1 + 1, maxInt);
        break;
      end;
    if pid <> 0 then begin
      ph := OpenProcess(PROCESS_QUERY_INFORMATION, false, pid);
      if ph <> 0 then begin
        items[count].priority := integer(GetPriorityClass(ph));
        if @GetGuiResources <> nil then begin
          items[count].gdiobjects  := GetGuiResources(ph, 0);
          items[count].userobjects := GetGuiResources(ph, 1);
        end;
        CloseHandle(ph);
      end;
    end;
    inc(count);
  end;

  procedure EnumProcesses9x;
  var c1 : cardinal;
      pe : TProcessEntry32;
  begin
    if @CreateToolhelp32Snapshot = nil then begin
      c1 := GetModuleHandle(kernel32);
      CreateToolhelp32Snapshot := GetProcAddress(c1, 'CreateToolhelp32Snapshot');
      Process32First           := GetProcAddress(c1, 'Process32First');
      Process32Next            := GetProcAddress(c1, 'Process32Next');
    end;
    c1 := CreateToolHelp32Snapshot(2, 0);
    if c1 <> INVALID_HANDLE_VALUE then begin
      pe.size := sizeOf(TProcessEntry32);
      if Process32First(c1, pe) then
        repeat
          AddItem(UnicodeString(pe.exeFile), pe.process, 0);
        until not Process32Next(c1, pe);
      CloseHandle(c1);
    end;
  end;

  procedure EnumProcessesNt;
  var c1, c2 : cardinal;
      p1     : pointer;
      npi    : ^TNtProcessInfo;
      s1     : UnicodeString;
      ph     : THandle;
      arrCh  : array [0..MAX_PATH] of WideChar;
  begin
    if @NtQuerySystemInformation = nil then
      NtQuerySystemInformation := GetProcAddress(GetModuleHandleW('ntdll.dll'), 'NtQuerySystemInformation');
    if @GetModuleFileNameEx = nil then
      GetModuleFileNameEx := GetProcAddress(LoadLibraryW('psapi.dll'), 'GetModuleFileNameExW');
    if @GetGuiResources = nil then
      GetGuiResources := GetProcAddress(GetModuleHandleW('user32.dll'), 'GetGuiResources');
    c1 := 0;
    NtQuerySystemInformation(5, nil, 0, @c1);
    p1 := nil;
    if c1 = 0 then begin
      c1 := $10000;
      repeat
        c1 := c1 * 2;
        LocalFree(HLOCAL(p1));
        p1 := pointer(LocalAlloc(LPTR, c1));
        c2 := NtQuerySystemInformation(5, p1, c1, nil);
      until (c2 = 0) or (c1 = $400000);
    end else begin
      c1 := c1 * 2;
      p1 := pointer(LocalAlloc(LPTR, c1));
      c2 := NtQuerySystemInformation(5, p1, c1, nil);
    end;
    if c2 = 0 then begin
      npi := p1;
      while true do begin
        if npi^.nameLen > 0 then begin
          s1 := npi^.nameBuf;
          if @GetModuleFileNameEx <> nil then begin
            ph := OpenProcess(PROCESS_QUERY_INFORMATION or PROCESS_VM_READ, false, npi^.pid);
            if ph <> 0 then begin
              if GetModuleFileNameEx(ph, 0, arrCh, MAX_PATH) > 0 then begin
                s1 := arrCh;
                if PosTextIs1W('\SystemRoot\System32\', s1) then begin
                  GetSystemDirectoryW(arrCh, MAX_PATH);
                  s1 := arrCh + Copy(s1, 21, maxInt);
                end else
                  if PosStrIs1W('\??\', s1) then
                    Delete(s1, 1, 4);
              end;
              CloseHandle(ph);
            end;
          end;
          AddItem(s1, npi^.pid, npi^.sessionId);
        end else
          AddItem('Idle', npi^.pid, npi^.sessionId);
        if npi^.offset = 0 then
          break;
        NativeUInt(npi) := NativeUInt(npi) + npi^.offset;
      end;
    end;
    LocalFree(HLOCAL(p1));
  end;

  function PriorityClassToStr(priority: integer) : UnicodeString;
  const ABOVE_NORMAL_PRIORITY_CLASS = $00008000;
        BELOW_NORMAL_PRIORITY_CLASS = $00004000;
  begin
    case priority of
      IDLE_PRIORITY_CLASS         : result := 'idle';
      BELOW_NORMAL_PRIORITY_CLASS : result := 'below normal';
      NORMAL_PRIORITY_CLASS       : result := 'normal';
      ABOVE_NORMAL_PRIORITY_CLASS : result := 'above normal';
      HIGH_PRIORITY_CLASS         : result := 'high';
      REALTIME_PRIORITY_CLASS     : result := 'realtime';
      -1, 0                       : result := '';
      else                          result := IntToHexExW(priority);
    end;
  end;

var pidLen, sidLen, priorityLen, fileNameLen, gdiLen, userLen : integer;
    i1 : integer;
    s1 : UnicodeString;
begin
  result := '';
  count := 0;
  items := nil;
  if GetVersion and $80000000 = 0 then
    EnumProcessesNt
  else
    EnumProcesses9x;
  pidLen := 0;
  sidLen := 0;
  priorityLen := 0;
  fileNameLen := 0;
  gdiLen := 0;
  userLen := 0;
  for i1 := 0 to count - 1 do
    with items[i1] do begin
      if sid <> 0 then begin
        s1 := IntToStrExW(sid);
        if Length(s1) > sidLen then
          sidLen := Length(s1);
      end;
      s1 := IntToHexExW(pid);
      if Length(s1) > pidLen then
        pidLen := Length(s1);
      s1 := PriorityClassToStr(priority);
      if Length(s1) > priorityLen then
        priorityLen := Length(s1);
      s1 := IntToStrExW(gdiobjects);
      if Length(s1) > gdiLen then
        gdiLen := Length(s1);
      s1 := IntToStrExW(userobjects);
      if Length(s1) > userLen then
        userLen := Length(S1);
      if Length(fileName) > fileNameLen then
        fileNameLen := Length(fileName);
    end;
  for i1 := 0 to count - 1 do
    with items[i1] do begin
      result := result + #$D#$A + RetDeleteW(IntToHexExW(pid, pidLen - 1), 1, 1) + ' ' + FillStrW(fileName, -fileNameLen - 1, ' ');
      if sidLen > 0 then
        result := result + IntToStrExW(sid, -sidLen - 1, WideChar(' '));
      if (gdiLen > 0) or (userLen > 0) then
        result := result + IntToStrExW(gdiobjects,  - gdiLen - 1, WideChar(' ')) + IntToStrExW(userobjects, -userLen - 1, WideChar(' '));
      result := result + FillStrW(PriorityClassToStr(priority), -priorityLen - 1, WideChar(' ')) + path;
    end;
  Delete(result, 1, 2);
end;

// ***************************************************************

initialization
  RegisterBugReportPlugin('processes', 'list of running processes', GetProcessList);
finalization
  UnregisterBugReportPlugin('processes');
end.
