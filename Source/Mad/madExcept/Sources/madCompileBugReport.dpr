// ***************************************************************
//  madCompileBugReport.dpr   version: 1.1.1  ·  date: 2013-12-03
//  -------------------------------------------------------------
//  bug report compiler, see "include minimal debug info" option
//  -------------------------------------------------------------
//  Copyright (C) 1999 - 2013 www.madshi.net, All Rights Reserved
// ***************************************************************

// 2013-12-03 1.1.1 fixed column alignment problems
// 2012-04-05 1.1.0 added x64 and unicode support
// 2009-02-11 1.0c  (1) Delphi 2009 support
//                  (2) fixed problem when mad and map file both existed
// 2008-03-03 1.0b  sometimes the right mad file was not found
// 2006-01-30 1.0a  line numbers were sometimes incorrect
// 2005-10-09 1.0   initial release                   

program madCompileBugReport;

{$apptype console}
{$I mad.inc}

// dontTouchUses  <- this tells madExcept to not touch the uses clause

uses madExcept, madLinkDisAsm, madListHardware, madListProcesses,
     madListModules, madMapFile, madTypes, madTools,
     Windows, SysUtils, Classes, madStrings;

{$R madExcept.res}

function ReadClipboard : UnicodeString;
var mem : HGLOBAL;
begin
  if OpenClipboard(0) then begin
    mem := GetClipboardData(CF_UNICODETEXT);
    result := PWideChar(GlobalLock(mem));
    GlobalUnlock(mem);
    CloseClipboard;
  end;
end;

function SaveStrToFile(const filename: UnicodeString; const str: AnsiString) : boolean;
var fh : THandle;
    c1 : dword;
begin
  fh := CreateFileW(PWideChar(filename), GENERIC_READ or GENERIC_WRITE, 0, nil, CREATE_ALWAYS, FILE_FLAG_SEQUENTIAL_SCAN, 0);
  if fh <> INVALID_HANDLE_VALUE then begin
    result := (str = '') or (WriteFile(fh, pointer(str)^, length(str), c1, nil) and (c1 = dword(Length(str))));
    CloseHandle(fh);
  end else
    result := false;
end;

function LoadStrFromFile(const filename: UnicodeString) : AnsiString;
var fh : THandle;
    c1 : dword;
begin
  result := '';
  fh := CreateFileW(PWideChar(filename), GENERIC_READ, FILE_SHARE_READ, nil, OPEN_EXISTING, FILE_FLAG_SEQUENTIAL_SCAN, 0);
  if fh <> INVALID_HANDLE_VALUE then begin
    SetLength(result, GetFileSize(fh, nil));
    if (result <> '') and (not (ReadFile(fh, pointer(result)^, Length(result), c1, nil) and (c1 = dword(Length(result))))) then
      result := '';
    CloseHandle(fh);
  end;
end;

var
  madFiles : array of record
    madFile : UnicodeString;
    mapFile : TMapFile;
  end;

function FindMadFile(madFile, madSign, madFolder: UnicodeString) : boolean;
var wfd             : TWin32FindDataW;
    sh, fh          : THandle;
    size, date, crc : dword;
    c1, c2          : dword;
    i1              : integer;
    madFile2        : UnicodeString;
begin
  result := false;
  madFile2 := madFile;
  DeleteRW(madFile2, Length(ExtractFileExtW(madFile2)));
  size := dword(StrToIntDef(RetTrimStrW(SubStrW(madSign, 1, ',')), -777));
  date := dword(StrToIntDef(RetTrimStrW(SubStrW(madSign, 2, ',')), -777));
  crc  := dword(StrToIntDef(RetTrimStrW(SubStrW(madSign, 3, ',')), -777));
  if (size <> dword(-777)) and (date <> dword(-777)) and (crc <> dword(-777)) then
    for i1 := SubStrCountW(madFolder) downto 1 do begin
      sh := FindFirstFileW(PWideChar(SubStrW(madFolder, i1) + '\*.mad'), wfd);
      if sh <> INVALID_HANDLE_VALUE then
        try
          repeat
            if (wfd.dwFileAttributes and FILE_ATTRIBUTE_DIRECTORY = 0) and (wfd.nFileSizeLow = size) and (wfd.nFileSizeHigh = 0) and
               FileMatchW(wfd.cFileName, '*' + madFile2 + '*.mad') then begin
              fh := CreateFileW(PWideChar(SubStrW(madFolder, i1) + '\' + wfd.cFileName), GENERIC_READ, FILE_SHARE_READ, nil, OPEN_EXISTING, 0, 0);
              if fh <> INVALID_HANDLE_VALUE then begin
                if (SetFilePointer(fh, dword(Length(CMapFileStreamDescriptor)) + 8, nil, FILE_BEGIN) > 0) and
                   ReadFile(fh, c2, 4, c1, nil) and (c1 = 4) and (c2 = date) and
                   ReadFile(fh, c2, 4, c1, nil) and (c1 = 4) and (c2 = crc ) then begin
                  SetLength(madFiles, Length(madFiles) + 1);
                  madFiles[high(madFiles)].madFile := madFile;
                  madFiles[high(madFiles)].mapFile := LoadMapFile(SubStrW(madFolder, i1) + '\' + wfd.cFileName, true);
                  WriteLn('File "' + {$ifndef d6} AnsiString( {$endif} SubStrW(madFolder, i1) + '\' + wfd.cFileName {$ifndef d6} ) {$endif} + '" accepted.');
                  result := true;
                end;
                CloseHandle(fh);
              end;
            end;
          until result or (not FindNextFileW(sh, wfd));
        finally Windows.FindClose(sh) end;
      if result then
        break;
    end;
  if not result then
    WriteLn('Didn''t find file "' + {$ifdef d6} madFile2 {$else} AnsiString(madFile2) {$endif} + '.mad".');
end;

function AnalyzeLineNumbers(sl: TStringList; line: integer) : integer;
var i1 : integer;
    s1 : AnsiString;
begin
  result := 0;
  for i1 := line downto 0 do
    if sl[i1] = '' then begin
      line := i1 + 2;
      break;
    end;
  for i1 := line to sl.Count - 1 do
    if sl[i1] <> '' then begin
      s1 := AnsiString(sl[i1]);
      FormatSubStrsA(s1, ' ');
      s1 := SubStrA(s1, SubStrCountA(s1, ' ') - 1, ' ');
      if StrToIntDef(s1, -777) <> -777 then begin
        if s1[1] = '+' then
          result := 2
        else
          result := 1;
        break;
      end;
    end else
      break;
end;

procedure FormatColumns(sl: TStringList);

  procedure FormatColumns_(start, stop: integer);
  var i1, i2, i3, i4 : integer;
      s1, s2         : AnsiString;
      columns        : array of integer;
      ln             : integer;
  begin
    if (start <= stop) and
       (PosStrIs1A('thread $', AnsiString(sl[start - 1])) or (PosStrA(' ($', AnsiString(sl[start - 1])) > 1)) and
       (StrToIntDef('$' + Copy(sl[start], 1, 8), -777) <> -777) and
       (sl[start][9] = ' ') then begin
      ln := AnalyzeLineNumbers(sl, start);
      columns := nil;
      for i1 := start to stop do begin
        s1 := AnsiString(sl[i1]);
        if s1[1] <> '>' then begin
          FormatSubStrsA(s1, ' ');
          i2 := SubStrCountA(s1, ' ');
          if i2 > Length(columns) then
            SetLength(columns, i2);
        end;
      end;
      for i1 := start to stop do begin
        s1 := AnsiString(sl[i1]);
        if s1[1] <> '>' then begin
          FormatSubStrsA(s1, ' ');
          i2 := SubStrCountA(s1, ' ');
          for i3 := 1 to i2 - 1 do begin
            i4 := Length(SubStrA(s1, i3, ' '));
            if i4 > columns[i3 - 1] then
              columns[i3 - 1] := i4;
          end;
          i4 := Length(SubStrA(s1, i2, ' '));
          if i4 > columns[high(columns)] then
            columns[high(columns)] := i4;
        end;
      end;
      for i1 := start to stop do begin
        s1 := AnsiString(sl[i1]);
        if s1[1] <> '>' then begin
          FormatSubStrsA(s1, ' ');
          i2 := SubStrCountA(s1, ' ');
          s2 := '';
          for i3 := 1 to i2 - 1 do
            if (ln > 0) and (i3 >= Length(columns) - ln) then
              s2 := s2 + FillStr(SubStrA(s1, i3, ' '), + columns[i3 - 1]) + ' '
            else
              s2 := s2 + FillStr(SubStrA(s1, i3, ' '), - columns[i3 - 1]) + ' ';
          for i3 := i2 to high(columns) do
            s2 := s2 + FillStr('', - columns[i3 - 1]) + ' ';
          s2 := s2 + SubStrA(s1, i2, ' ');
          sl[i1] := string(s2);
        end;
      end;
    end;
  end;

var i1, i2 : integer;
begin
  i2 := 0;
  for i1 := 0 to sl.Count - 1 do
    if sl[i1] = '' then begin
      if i2 > 0 then
        FormatColumns_(i2, i1 - 1);
      i2 := i1 + 2;
    end;
end;

procedure HandleBugReport(var brc: AnsiString; madFolder: UnicodeString);
var sl : TStringList;
    i1, i2, i3, i4, i5, i6 : integer;
    s1, s2, s3 : AnsiString;
    b1, b2 : boolean;
    old : AnsiString;
begin
  madFiles := nil;

  if not (PosTextIs1A('date/time', brc) or PosTextIs1A(#$ef#$bb#$bf'date/time', brc)) then
    exit;

  i1 := PosStrA(#$D, brc);
  if i1 = 0 then
    i1 := maxInt;
  s1 := Copy(brc, 1, i1 - 1);
  i1 := PosStrA(':', s1);
  if i1 > 0 then
    Delete(s1, 1, i1);
  TrimStrA(s1);
  WriteLn('Found exception "' + s1 + '".');

  old := brc;

  sl := TStringList.Create;
  sl.Text := string(brc);

  b1 := false;
  b2 := true;
  i1 := 0;
  while i1 < sl.Count do begin
    if sl[i1] <> '' then begin
      s1 := AnsiString(RetTrimStrW(SubStrW(sl[i1], 1, ':')));
      if IsTextEqualW(ExtractFileExtW(DecodeUtf8(s1)), '.mad') then begin
        b2 := false;
        DeleteRA(s1, 4);
        if FindMadFile(DecodeUtf8(s1), RetTrimStrW(SubStrW(sl[i1], 2, ':')), madFolder) then begin
          b1 := true;
          sl.Delete(i1);
          dec(i1);
        end;
      end;
    end else
      break;
    inc(i1);
  end;
  if b2 then begin
    WriteLn('The bug report is already complete.');
    exit;
  end;
  if not b1 then begin
    WriteLn('Didn''t find any of the needed "mad" files, so gave up.');
    exit;
  end;

  b2 := true;
  for i1 := 0 to sl.Count - 1 do begin
    s1 := AnsiString(sl[i1]);
    if s1 = 'disassembling:' then
      b2 := false;
    i6 := 0;
    while true do begin
      i6 := PosTextA('segment%', s1, i6 + 1);
      if i6 = 0 then
        break;
      i3 := -1;
      i4 := maxInt;
      for i2 := 0 to high(madFiles) do begin
        if b2 then
          // callstack: exe/dll is located before the segment/public
          i5 := PosTextA(EncodeUtf8(madFiles[i2].madFile), s1, 1, i6)
        else
          // disassembling: exe/dll is located after the segment/public
          i5 := PosTextA(EncodeUtf8(madFiles[i2].madFile), s1, i6 + 10, maxInt);
        if (i5 > 0) and (i5 < i4) then begin
          i3 := i2;
          i4 := i5;
        end;
      end;
      if i3 >= 0 then begin
        s2 := RetTrimStrA(SubStrA(SubStrA(Copy(s1, i6, maxInt), 1, ' '), 1, '.'));
        Delete(s2, 1, 8);
        s3 := EncodeUtf8(madFiles[i3].mapFile.FindSegment(StrToIntDef(string(s2), -777)).Unit_);
        if s3 <> '' then begin
          Delete(s1, i6, 8 + Length(s2));
          Insert(s3, s1, i6);
        end;
      end;
    end;
    sl[i1] := string(s1);
  end;

  b2 := true;
  for i1 := 0 to sl.Count - 1 do begin
    s1 := AnsiString(sl[i1]);
    if s1 = 'disassembling:' then
      b2 := false;
    i6 := 0;
    while true do begin
      i6 := PosTextA('public%',  s1, i6 + 1);
      if i6 = 0 then
        break;
      i3 := -1;
      i4 := maxInt;
      for i2 := 0 to high(madFiles) do begin
        if b2 then
          // callstack: exe/dll is located before the segment/public
          i5 := PosTextA(EncodeUtf8(madFiles[i2].madFile), s1, 1, i6)
        else
          // disassembling: exe/dll is located after the segment/public
          i5 := PosTextA(EncodeUtf8(madFiles[i2].madFile), s1, i6 + 10, maxInt);
        if (i5 > 0) and (i5 < i4) then begin
          i3 := i2;
          i4 := i5;
        end;
      end;
      if i3 >= 0 then begin
        s2 := RetTrimStrA(SubStrA(SubStrA(Copy(s1, i6, maxInt), 1, ' '), 1, '.'));
        Delete(s2, 1, 7);
        if (s2 <> '') and (s2[length(s2)] = ':') then
          DeleteR(s2, 1);
        s3 := EncodeUtf8(madFiles[i3].mapFile.FindPublic(StrToIntDef(string(s2), -777)).Name);
        if s3 <> '' then
          if b2 then begin
            i4 := integer(madFiles[i3].mapFile.FindPublic(StrToIntDef(string(s2), -777)).Address);
            i5 := StrToIntDef(string('$' + Copy(SubStrA(s1, 2, ' '), 2, maxInt)), -777);
            if i5 <> -777 then begin
              i5 := madFiles[i3].mapFile.FindLine(pointer(i4 + i5));
              i4 := i5 - madFiles[i3].mapFile.FindLine(pointer(i4));
            end else
              i5 := 0;
            if i5 <> 0 then
              if AnalyzeLineNumbers(sl, i1) <> 1 then
                s3 := IntToStrExA(i5) + ' +' + IntToStrExA(i4) + ' ' + s3
              else
                s3 := IntToStrExA(i5) + ' ' + s3;
            Delete(s1, i6, 7 + Length(s2));
            Insert(s3, s1, i6);
          end else begin
            Delete(s1, i6, 7 + Length(s2));
            Insert(s3, s1, i6);
          end;
        for i3 := Length(s1) downto 1 do
          if s1[i3] <> ' ' then begin
            Delete(s1, i3 + 1, maxInt);
            break;
          end;
      end;
    end;
    sl[i1] := string(s1);
  end;

  FormatColumns(sl);

  brc := AnsiString(sl.Text);

  if brc <> old then
       WriteLn('The exception was updated.')
  else WriteLn('Didn''t find anything to do.');
end;

function HandleBugReports(brc: AnsiString; madFolder: UnicodeString) : AnsiString;
var i1 : integer;
    s1 : AnsiString;
begin
  result := '';
  repeat
    i1 := PosTextA(#$A + 'date/time', brc, maxInt, 1);
    if i1 > 0 then begin
      inc(i1);
      s1 := Copy(brc, i1, maxInt);
      Delete(brc, i1, maxInt);
      HandleBugReport(s1, madFolder);
      result := s1 + result;
    end else begin
      HandleBugReport(brc, madFolder);
      result := brc + result;
      break;
    end;
  until brc = '';
end;

var i1 : integer;
    s1 : UnicodeString;
    bugReport, madFolder : UnicodeString;
    arrCh : array [0..MAX_PATH] of WideChar;
    brc, brc2 : AnsiString;
begin
  GetCurrentDirectoryW(MAX_PATH, arrCh);

  bugReport := '';
  madFolder := ExtractFilePathW(ParamStr(0)) + '|' + arrCh;
  for i1 := 1 to ParamCount do begin
    s1 := ParamStr(i1);
    KillCharW(s1, '"');
    if GetFileAttributesW(PWideChar(s1)) <> INVALID_FILE_ATTRIBUTES then begin
      if GetFileAttributesW(PWideChar(s1)) and FILE_ATTRIBUTE_DIRECTORY = 0 then
        bugReport := s1
      else
        madFolder := madFolder + '|' + s1;
    end else begin
      WriteLn('file/directory "' + {$ifdef d6} s1 {$else} AnsiString(s1) {$endif} + '" not found');
      Halt(0);
    end;
  end;

  if bugReport <> '' then
       brc := LoadStrFromFile(bugReport)
  else brc := EncodeUtf8(ReadClipboard);

  if (bugReport = '') and (PosTextA('date/time', brc) = 0) then begin
    WriteLn('bug report compiler, see "include minimal debug info, only" option');
    WriteLn;
    WriteLn('madCompileBugReport [BugReportFile] [MadFolder1] [MadFolderX]');
    WriteLn;
    WriteLn('  BugReportFile : "bugReport.txt" file');
    WriteLn('  MadFolder     : folder, where "mad" files are stored');
    WriteLn;
    WriteLn('The folder from which madCompileBugReport was started and');
    WriteLn('the "current" folder are always searched for "mad" files, too.');
    WriteLn;
    WriteLn('If no bug report file is specified, the clipboard is "compiled".');
    WriteLn;
    WriteLn('Example:');
    WriteLn('madCompileBugReport "c:\bugReport.txt" "c:\ReleaseBuildMadFiles"');
    Halt(0);
  end else
    if PosTextA('date/time', brc) = 0 then begin
      WriteLn('The file "' + string(ExtractFileNameW(bugReport)) + '" doesn''t seem to contain a valid bug report.');
      Halt(0);
    end else
      if bugReport = '' then
        WriteLn('Bug report(s) imported from clipboard.')
      else
        WriteLn('Bug report file "' + {$ifdef d6} bugReport {$else} AnsiString(bugReport) {$endif} + '" loaded.');

  brc2 := HandleBugReports(brc, madFolder);

  if brc2 <> brc then
    if bugReport <> '' then begin
      SaveStrToFile(bugReport, brc2);
      WriteLn('Bug report file "' + {$ifdef d6} bugReport {$else} AnsiString(bugReport) {$endif} + '" saved.');
    end else begin
      FillClipboard(DecodeUtf8(brc2));
      WriteLn('Bug report(s) copied to clipboard.');
    end;
end.
