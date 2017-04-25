// ***************************************************************
//  madPluginMan.dpr          version:  1.0e  ·  date: 2012-09-05
//  -------------------------------------------------------------
//  madExcept plugin manager - automated plugin installer
//  -------------------------------------------------------------
//  Copyright (C) 1999 - 2012 www.madshi.net, All Rights Reserved
// ***************************************************************

// 2012-09-05 1.0e Delphi XE3
// 2011-10-03 1.0d (1) fixed Delphi 2007 support
//                 (2) Delphi XE2
// 2011-03-27 1.0c support for Delphi 2009 + 2010 + XE added
// 2008-01-14 1.0b support for Delphi 2007 added
// 2006-01-30 1.0a limited supported for BCB added
// 2005-07-17 1.0  initial release

program madPluginMan;

// dontTouchUses

uses madExcept, madLinkDisAsm, Windows, SysUtils, madStrings, madTypes;

{$R madExcept.res}

var root, root32, root64 : UnicodeString;

function CreateDpk(version, imageBase: dword; fileName, descr: AnsiString) : AnsiString;
begin
  result := 'package ' + fileName + IntToStrExA(version) + '0;' + #$D#$A + #$D#$A +
            '{$ALIGN ON}'            + #$D#$A +
            '{$ASSERTIONS ON}'       + #$D#$A +
            '{$BOOLEVAL OFF}'        + #$D#$A +
            '{$DEBUGINFO ON}'        + #$D#$A +
            '{$EXTENDEDSYNTAX ON}'   + #$D#$A +
            '{$IMPORTEDDATA ON}'     + #$D#$A +
            '{$IOCHECKS ON}'         + #$D#$A +
            '{$LOCALSYMBOLS ON}'     + #$D#$A +
            '{$LONGSTRINGS ON}'      + #$D#$A +
            '{$OPENSTRINGS ON}'      + #$D#$A +
            '{$OPTIMIZATION ON}'     + #$D#$A +
            '{$OVERFLOWCHECKS OFF}'  + #$D#$A +
            '{$RANGECHECKS OFF}'     + #$D#$A +
            '{$REFERENCEINFO ON}'    + #$D#$A +
            '{$SAFEDIVIDE OFF}'      + #$D#$A +
            '{$STACKFRAMES OFF}'     + #$D#$A +
            '{$TYPEDADDRESS OFF}'    + #$D#$A +
            '{$VARSTRINGCHECKS ON}'  + #$D#$A +
            '{$WRITEABLECONST ON}'   + #$D#$A +
            '{$MINENUMSIZE 1}'       + #$D#$A +
            '{$IMAGEBASE ' + IntToHexExA(imageBase) + '}' + #$D#$A +
            '{$DESCRIPTION ''' + fileName + ' - ' + descr + '''}' + #$D#$A +
            '{$DESIGNONLY}'          + #$D#$A +
            '{$IMPLICITBUILD OFF}'   + #$D#$A + #$D#$A +
            'requires'               + #$D#$A +
            '  madExcept_;'          + #$D#$A + #$D#$A +
            'contains'               + #$D#$A +
            '  ' + fileName + ' in ''' + fileName + '.pas'';' + #$D#$A + #$D#$A +
            'end.';
end;

procedure RemoveComments(var content: AnsiString);
var i1, i2 : integer;
begin
  i1 := 1;
  while i1 < Length(content) do begin
    case content[i1] of
      '/' : if content[i1 + 1] = '/' then begin
              i2 := PosStrA(#$D#$A, content, i1 + 2);
              if i2 = 0 then
                i2 := maxInt;
              Delete(content, i1, i2 - i1);
            end else
              inc(i1);
      '{' : begin
              i2 := PosStrA('}', content, i1 + 1, maxInt);
              if i2 = 0 then
                i2 := maxInt;
              Delete(content, i1, i2 - i1 + 1);
            end;
      '(' : if content[i1 + 1] = '*' then begin
              i2 := PosStrA('*)', content, i1 + 2);
              if i2 = 0 then
                i2 := maxInt;
              Delete(content, i1, i2 - i1 + 2);
            end else
              inc(i1);
      '''': begin
              repeat
                inc(i1);
              until (i1 = Length(content)) or (content[i1] = '''');
              inc(i1);
            end;
      else  inc(i1);
    end;
  end;
end;

procedure FormatString(var str: AnsiString);
var s1     : AnsiString;
    b1     : boolean;
    i1, i2 : integer;
begin
  s1 := str;
  str := '';
  b1 := false;
  i2 := 0;
  for i1 := 1 to Length(s1) do
    if s1[i1] = '''' then begin
      b1 := not b1;
      if b1 then
        i2 := i1 + 1
      else
        str := str + Copy(s1, i2, i1 - i2);
    end;
end;

function CompileDelphi(version: integer; bcb, x64: boolean; fileName, descr: AnsiString) : AnsiString;

  function VersionToDir(version: integer; forceDelphi: boolean) : AnsiString;
  begin
    case version of
      9  : result := 'Delphi2005';
      10 : result := 'BDS4';
      11 : result := 'BDS4';
      12 : result := 'BDS6';
      14 : result := 'BDS7';
      15 : result := 'BDS8';
      16 : if x64 then
             result := 'BDS9\win64'
           else
             result := 'BDS9\win32';
      17 : if x64 then
             result := 'BDS10\win64'
           else
             result := 'BDS10\win32';
      18 : if x64 then
             result := 'BDS11\win64'
           else
             result := 'BDS11\win32';
      19 : if x64 then
             result := 'BDS12\win64'
           else
             result := 'BDS12\win32';
      20 : if x64 then
             result := 'BDS14\win64'
           else
             result := 'BDS14\win32';
      21 : if x64 then
             result := 'BDS15\win64'
           else
             result := 'BDS15\win32';
      22 : if x64 then
             result := 'BDS16\win64'
           else
             result := 'BDS16\win32';
      23 : if x64 then
             result := 'BDS17\win64'
           else
             result := 'BDS17\win32';
      24 : if x64 then
             result := 'BDS18\win64'
           else
             result := 'BDS18\win32';
      25 : if x64 then
             result := 'BDS19\win64'
           else
             result := 'BDS19\win32';
      else if bcb and (not forceDelphi) then
                result := 'BCB'     + IntToStrExA(version)
           else result := 'Delphi ' + IntToStrExA(version);
    end;
  end;

  function VersionToName(version: integer) : AnsiString;
  begin
    case version of
      9  : result := 'Delphi2005';
      10 : if bcb then
                result := 'BCB 2006'
           else result := 'Delphi 2006';
      11 : if bcb then
                result := 'BCB 2007'
           else result := 'Delphi 2007';
      12 : if bcb then
                result := 'BCB 2009'
           else result := 'Delphi 2009';
      14 : if bcb then
                result := 'BCB 2010'
           else result := 'Delphi 2010';
      15 : if bcb then
                result := 'BCB XE'
           else result := 'Delphi XE';
      16 : if bcb then
             result := 'BCB XE2'
           else
             if x64 then
               result := 'Delphi XE2 x64'
             else
               result := 'Delphi XE2 x86';
      17 : if bcb then
             result := 'BCB XE3'
           else
             if x64 then
               result := 'Delphi XE3 x64'
             else
               result := 'Delphi XE3 x86';
      18 : if bcb then
             result := 'BCB XE4'
           else
             if x64 then
               result := 'Delphi XE4 x64'
             else
               result := 'Delphi XE4 x86';
      19 : if bcb then
             result := 'BCB XE5'
           else
             if x64 then
               result := 'Delphi XE5 x64'
             else
               result := 'Delphi XE5 x86';
      20 : if bcb then
             result := 'BCB XE6'
           else
             if x64 then
               result := 'Delphi XE6 x64'
             else
               result := 'Delphi XE6 x86';
      21 : if bcb then
             result := 'BCB XE7'
           else
             if x64 then
               result := 'Delphi XE7 x64'
             else
               result := 'Delphi XE7 x86';
      22 : if bcb then
             result := 'BCB XE8'
           else
             if x64 then
               result := 'Delphi XE8 x64'
             else
               result := 'Delphi XE8 x86';
      23 : if bcb then
             result := 'BCB 10 Seattle'
           else
             if x64 then
               result := 'Delphi 10 Seattle x64'
             else
               result := 'Delphi 10 Seattle x86';
      24 : if bcb then
             result := 'BCB 10.1 Berlin'
           else
             if x64 then
               result := 'Delphi 10.1 Berlin x64'
             else
               result := 'Delphi 10.1 Berlin x86';
      25 : if bcb then
             result := 'BCB 10.2 Tokyo'
           else
             if x64 then
               result := 'Delphi 10.2 Tokyo x64'
             else
               result := 'Delphi 10.2 Tokyo x86';
      else if bcb then
                result := 'BCB '    + IntToStrExA(version)
           else result := 'Delphi ' + IntToStrExA(version);
    end;
  end;

var us1, us2 : UnicodeString;
    as1      : AnsiString;
    fh       : THandle;
    c1       : dword;
    b1       : boolean;
    si       : TStartupInfo;
    pi       : TProcessInformation;
    arrCh    : array [0..MAX_PATH] of WideChar;
begin
  result := '';
  b1 := false;
  if version > 19 then begin
    us1 := 'Embarcadero';
    us2 := 'BDS';
    c1 := version - 6;
  end else
    if version > 14 then begin
      us1 := 'Embarcadero';
      us2 := 'BDS';
      c1 := version - 7;
    end else
      if version = 14 then begin
        us1 := 'CodeGear';
        us2 := 'BDS';
        c1 := version - 7;
      end else
        if version = 12 then begin
          us1 := 'CodeGear';
          us2 := 'BDS';
          c1 := version - 6;
        end else
          if version > 7 then begin
            us1 := 'Borland';
            us2 := 'BDS';
            c1 := version - 6;
          end else
            if bcb then begin
              us1 := 'Borland';
              us2 := 'C++Builder';
              c1 := version;
            end else begin
              us1 := 'Borland';
              us2 := 'Delphi';
              c1 := version;
            end;
  us1 := RegReadStr(HKEY_LOCAL_MACHINE, 'Software\' + us1 + '\' + us2 + '\' + IntToStrExW(c1) + '.0', 'RootDir');
  if us1 <> '' then begin
    if us1[Length(us1)] <> '\' then
      us1 := us1 + '\';
    if x64 then
      us1 := us1 + 'Bin\dcc64.exe'
    else
      us1 := us1 + 'Bin\dcc32.exe';
    if x64 then
      fh := CreateFileW(PWideChar(root64 + '\' + UnicodeString(fileName) + IntToStrExW(version) + '0.dpk'), GENERIC_WRITE, 0, nil, CREATE_ALWAYS, 0, 0)
    else
      fh := CreateFileW(PWideChar(root32 + '\' + UnicodeString(fileName) + IntToStrExW(version) + '0.dpk'), GENERIC_WRITE, 0, nil, CREATE_ALWAYS, 0, 0);
    if fh <> INVALID_HANDLE_VALUE then begin
      as1 := CreateDpk(version, $5f000000 + dword(Random($100)) shl 16, fileName, descr);
      b1 := WriteFile(fh, pchar(as1)^, Length(as1), c1, nil) and (c1 = dword(Length(as1)));
      CloseHandle(fh);
      if b1 then begin
        ZeroMemory(@si, sizeOf(si));
        si.cb := sizeOf(si);
        si.dwFlags := STARTF_USESHOWWINDOW;
        si.wShowWindow := SW_HIDE;
        us1 := '"' + us1 + '"';
        us1 := us1 + ' -e. -n. -o. -r. -b -q';
        if version >= 16 then
          us1 := us1 + ' -NSSystem;System.Win;WinAPI;Vcl;Vcl.Imaging;Data';        
        if bcb then
          us1 := us1 + ' -jphne';
        GetModuleFileNameW(HInstance, arrCh, MAX_PATH);
        us2 := '"' + ExtractFilePathW(RetDeleteRW(ExtractFilePathW(arrCh), 1)) + UnicodeString(VersionToDir(version, false)) + '"';
        us1 := us1 + ' -u' + us2 + ';';
        ReplaceTextW(us2, 'madExcept', 'madDisAsm');
        us1 := us1 + us2 + ';';
        ReplaceTextW(us2, 'madDisAsm', 'madBasic');
        us1 := us1 + us2;
        if bcb and (version <= 7) then begin
          GetModuleFileNameW(HInstance, arrCh, MAX_PATH);
          us2 := '"' + ExtractFilePathW(RetDeleteRW(ExtractFilePathW(arrCh), 1)) + UnicodeString(VersionToDir(version, true)) + '"';
          us1 := us1 + ' -u' + us2 + ';';
          ReplaceTextW(us2, 'madExcept', 'madDisAsm');
          us1 := us1 + us2 + ';';
          ReplaceTextW(us2, 'madDisAsm', 'madBasic');
          us1 := us1 + us2;
        end;
        us1 := us1 + ' "' + UnicodeString(fileName) + IntToStrExW(version) + '0.dpk"';
        if x64 then
          b1 := CreateProcessW(nil, PWideChar(us1), nil, nil, false, 0, nil, PWideChar(root64), si, pi)
        else
          b1 := CreateProcessW(nil, PWideChar(us1), nil, nil, false, 0, nil, PWideChar(root32), si, pi);
        if b1 then begin
          CloseHandle(pi.hThread);
          WaitForSingleObject(pi.hProcess, INFINITE);
          b1 := GetExitCodeProcess(pi.hProcess, c1) and (c1 = 0);
          CloseHandle(pi.hProcess);
        end;
      end;
    end;
    if b1 then
         result := 'plugin installation into ' + VersionToName(version) + ' succeeded...' + #$D#$A
    else result := 'plugin installation into ' + VersionToName(version) + ' failed...'    + #$D#$A;
  end;
end;

var filePath   : UnicodeString;
    fileName   : UnicodeString;
    fileExt    : UnicodeString;
    content    : AnsiString;
    name       : AnsiString;
    descr      : AnsiString;
    s1         : UnicodeString;
    as1        : AnsiString;
    fh         : THandle;
    c1         : dword;
    i1, i2, i3 : integer;
    b1         : boolean;
begin
  Randomize;
  root := RegReadStr(HKEY_CURRENT_USER, 'Software\madshi\madExcept', 'plugin root');
  if root <> '' then begin
    if ParamCount = 1 then begin
      s1 := ParamStr(1);
      KillCharW(s1, '"');
      fh := CreateFileW(PWideChar(s1), GENERIC_READ, FILE_SHARE_READ, nil, OPEN_EXISTING, 0, 0);
      if fh <> INVALID_HANDLE_VALUE then begin
        SetLength(content, GetFileSize(fh, nil));
        if (not ReadFile(fh, pointer(content)^, Length(content), c1, nil)) or (c1 <> dword(Length(content))) then
          content := '';
        CloseHandle(fh);
        if content <> '' then begin
          RemoveComments(content);
          i1 := PosTextA('RegisterBugReportPlugin', content);
          if i1 > 0 then begin
            i1 := PosStrA('(', content, i1, maxInt);
            if i1 > 0 then begin
              b1 := false;
              i3 := 0;
              for i2 := i1 + 1 to Length(content) do
                case content[i2] of
                  '''' : begin
                           b1 := not b1;
                           if i3 = 0 then
                             i3 := i2;
                         end;
                  ','  : if (i3 > 0) and (not b1) then begin
                           descr := Copy(content, i3, i2 - i3);
                           if name = '' then begin
                             name := descr;
                             descr := '';
                             i3 := 0;
                           end else
                             break;
                         end;
                end;
              if (name <> '') and (descr <> '') then begin
                FormatString(name);
                FormatString(descr);
                filePath := ExtractFilePathW(s1);
                fileName := ExtractFileNameW(s1);
                fileExt  := ExtractFileExtW(fileName);
                DeleteRW(fileName, Length(fileExt));
                CreateDirectoryW(PWideChar(root), nil);
                root32 := root + '\win32';
                root64 := root + '\win64';
                CreateDirectoryW(PWideChar(root32), nil);
                CreateDirectoryW(PWideChar(root64), nil);
                if ( IsTextEqualW(filePath, root32 + '\' + fileName) or
                     CopyFileW(PWideChar(s1), PWideChar(root32 + '\' + fileName + '.pas'), false) ) and
                   ( IsTextEqualW(filePath, root64 + '\' + fileName) or
                     CopyFileW(PWideChar(s1), PWideChar(root64 + '\' + fileName + '.pas'), false) ) then begin
                  as1 := CompileDelphi( 4, false, false, fileName, descr) +
                         CompileDelphi( 5, true,  false, fileName, descr) +
                         CompileDelphi( 5, false, false, fileName, descr) +
                         CompileDelphi( 6, true,  false, fileName, descr) +
                         CompileDelphi( 6, false, false, fileName, descr) +
                         CompileDelphi( 7, false, false, fileName, descr) +
                         CompileDelphi( 9, false, false, fileName, descr) +
                         CompileDelphi(10, true,  false, fileName, descr) +
                         CompileDelphi(10, false, false, fileName, descr) +
                         CompileDelphi(11, true,  false, fileName, descr) +
                         CompileDelphi(11, false, false, fileName, descr) +
                         CompileDelphi(12, true,  false, fileName, descr) +
                         CompileDelphi(12, false, false, fileName, descr) +
                         CompileDelphi(14, true,  false, fileName, descr) +
                         CompileDelphi(14, false, false, fileName, descr) +
                         CompileDelphi(15, true,  false, fileName, descr) +
                         CompileDelphi(15, false, false, fileName, descr) +
                         CompileDelphi(16, true,  false, fileName, descr) +
                         CompileDelphi(16, false, false, fileName, descr) +
                         CompileDelphi(16, false, true,  fileName, descr) +
                         CompileDelphi(17, true,  false, fileName, descr) +
                         CompileDelphi(17, false, false, fileName, descr) +
                         CompileDelphi(17, false, true,  fileName, descr) +
                         CompileDelphi(18, true,  false, fileName, descr) +
                         CompileDelphi(18, false, false, fileName, descr) +
                         CompileDelphi(18, false, true,  fileName, descr) +
                         CompileDelphi(19, true,  false, fileName, descr) +
                         CompileDelphi(19, false, false, fileName, descr) +
                         CompileDelphi(19, false, true,  fileName, descr) +
                         CompileDelphi(20, true,  false, fileName, descr) +
                         CompileDelphi(20, false, false, fileName, descr) +
                         CompileDelphi(20, false, true,  fileName, descr) +
                         CompileDelphi(21, true,  false, fileName, descr) +
                         CompileDelphi(21, false, false, fileName, descr) +
                         CompileDelphi(21, false, true,  fileName, descr) +
                         CompileDelphi(22, true,  false, fileName, descr) +
                         CompileDelphi(22, false, false, fileName, descr) +
                         CompileDelphi(22, false, true,  fileName, descr) +
                         CompileDelphi(23, true,  false, fileName, descr) +
                         CompileDelphi(23, false, false, fileName, descr) +
                         CompileDelphi(23, false, true,  fileName, descr) +
                         CompileDelphi(24, true,  false, fileName, descr) +
                         CompileDelphi(24, false, false, fileName, descr) +
                         CompileDelphi(24, false, true,  fileName, descr) +
                         CompileDelphi(25, true,  false, fileName, descr) +
                         CompileDelphi(25, false, false, fileName, descr) +
                         CompileDelphi(25, false, true,  fileName, descr);
                  PostMessageA(HWND_BROADCAST, RegisterWindowMessageA('madExceptIdeCheckPlugins'), 0, 0);
                  MessageBoxA(0, PAnsiChar(as1), 'madExcept Plugin Manager', MB_OK);
                end else MessageBox(0, 'Copying the plugin to the plugin root directory failed.', 'madExcept Plugin Manager', MB_ICONERROR);
              end else MessageBox(0, 'The specified plugin has an incorrect format.', 'madExcept Plugin Manager', MB_ICONERROR);
            end else MessageBox(0, 'The specified plugin has an incorrect format.', 'madExcept Plugin Manager', MB_ICONERROR);
          end else MessageBox(0, 'The specified plugin has an incorrect format.', 'madExcept Plugin Manager', MB_ICONERROR);
        end else MessageBox(0, 'The specified plugin could not be read.', 'madExcept Plugin Manager', MB_ICONERROR);
      end else MessageBox(0, 'Please just double click on one plugin at a time.', 'madExcept Plugin Manager', MB_ICONERROR);
    end else MessageBox(0, 'Please just double click on one plugin at a time.', 'madExcept Plugin Manager', MB_ICONERROR);
  end else MessageBox(0, 'Plugin root directory not found.', 'madExcept Plugin Manager', MB_ICONERROR);
end.
