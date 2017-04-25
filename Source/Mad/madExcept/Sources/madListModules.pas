// ***************************************************************
//  madListModules.pas        version: 1.1.0  ·  date: 2012-04-05
//  -------------------------------------------------------------
//  madExcept plugin "list of loaded modules (in our process)"
//  -------------------------------------------------------------
//  Copyright (C) 1999 - 2012 www.madshi.net, All Rights Reserved
// ***************************************************************

// 2012-04-05 1.1.0 added x64 and unicode support
// 2009-02-09 1.0a  Delphi 2009 support
// 2005-07-09 1.0   initial release

unit madListModules;

{$I mad.inc}

interface

uses madTypes;

// ***************************************************************

// module list of the current process
function GetModuleList : UnicodeString;

// ***************************************************************

implementation

uses Windows, madExcept, madStrings, madTools;

// ***************************************************************

function GetModuleList : UnicodeString;
var ml         : array of record
                   handle   : HMODULE;
                   fileName : UnicodeString;
                   filePath : UnicodeString;
                   version  : UnicodeString;
                 end;
    i1, i2, i3 : integer;
    s2, s3     : UnicodeString;
    p1, p2     : pointer;
    mbi        : TMemoryBasicInformation;
    arrCh      : array [0..MAX_PATH] of WideChar;
    fp         : UnicodeString;
    b1         : boolean;
begin
  result := '';
  p1 := nil;
  p2 := nil;
  i1 := 0;
  ml := nil;
  SetLength(ml, 32);
  while VirtualQuery(p1, mbi, sizeOf(mbi)) = sizeOf(mbi) do begin
    if (mbi.State = MEM_COMMIT) and
       (mbi.AllocationBase <> p2) and (mbi.AllocationBase = mbi.BaseAddress) then begin
      if GetVersion and $80000000 = 0 then begin
        b1 := GetModuleFileNameW(HMODULE(mbi.AllocationBase), arrCh, MAX_PATH) > 0;
        if b1 then
          fp := GetLongFileNameW(arrCh);
      end else begin
        b1 := GetModuleFileNameA(HMODULE(mbi.AllocationBase), pointer(@arrCh), MAX_PATH) > 0;
        if b1 then
          fp := UnicodeString(GetLongFileNameA(AnsiString(PAnsiChar(@arrCh))));
      end;
      if b1 then begin
        if i1 = Length(ml) then
          SetLength(ml, i1 * 2);
        with ml[i1] do begin
          handle := HMODULE(mbi.AllocationBase);
          version := GetFileVersionStrW(fp);
          fileName := fp;
          filePath := fp;
          for i2 := Length(fileName) downto 1 do
            if fileName[i2] = '\' then begin
              Delete(fileName, 1, i2);
              break;
            end;
          Delete(filePath, Length(filePath) - Length(fileName), maxInt);
        end;
        inc(i1);
      end;
    end;
    p2 := mbi.AllocationBase;
    NativeUInt(p1) := NativeUInt(p1) + NativeUInt(mbi.RegionSize);
  end;
  SetLength(ml, i1);
  i2 := 0;
  i3 := 0;
  for i1 := 0 to high(ml) do
    with ml[i1] do begin
      if Length(fileName) + 1 > i2 then
        i2 := Length(fileName) + 1;
      if Length(version) + 1 > i3 then
        i3 := Length(version) + 1;
    end;
  SetLength(s2, i2);
  SetLength(s3, i3);
  for i1 := 0 to high(ml) do
    with ml[i1] do begin
      Move(PWideChar(fileName)^, PWideChar(s2)^, Length(fileName) * sizeOf(WideChar));
      for i2 := Length(fileName) + 1 to Length(s2) do
        s2[i2] := ' ';
      Move(PWideChar(version)^, PWideChar(s3)^, Length(version) * sizeOf(WideChar));
      for i2 := Length(version) + 1 to Length(s3) do
        s3[i2] := ' ';
      result := result + #$D#$A + Copy(IntToHexExW(ml[i1].handle, 8), 2, 8) + ' ' + s2 + s3 + ml[i1].filePath;
    end;
  Delete(result, 1, 2);
end;

// ***************************************************************

initialization
  RegisterBugReportPlugin('modules', 'list of loaded modules', GetModuleList);
finalization
  UnregisterBugReportPlugin('modules');
end.
