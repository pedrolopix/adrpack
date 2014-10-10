unit uESPUtils;

{----------------------------------------------------------------------------}
{ RemObjects EWF Server Pack 2.0 - Core Library
{
{ compiler: Delphi 6 and up
{ platform: Win32
{
{ (c)opyright RemObjects Software. All rights reserved.
{
{ Using this code requires a valid license of RemObjects EWF Server Pack 2.0
{ which can be obtained at http://www.remobjects.com.
{----------------------------------------------------------------------------}

{$INCLUDE EWFServerPack.inc}

interface

type
  TBrowserType = (btIE, btOpera, btNetscape);
  TBrowserInfo = record
    Name,
      Directory,
      EXEName: string;
    BrowserType: TBrowserType;
  end;

  TBrowserInfoArray = array of TBrowserInfo;

procedure FindBrowsers(var Browsers: TBrowserInfoArray);

implementation

uses Windows, SysUtils, Classes, Registry;

procedure FindBrowsers(var Browsers: TBrowserInfoArray);
type
  TNetscapeType = record
    VersionName,
      RequiredFirstChars,
      BaseRegKey,
      EXEName: string;
  end;

const
  NetscapeTypes: array[0..2] of TNetscapeType = (
    (VersionName: 'Communicator'; RequiredFirstChars: '4,5'; BaseRegKey: 'SOFTWARE\Netscape\Netscape Navigator'; EXEName: 'Netscape.exe'),
    (VersionName: '6'; RequiredFirstChars: '6'; BaseRegKey: 'SOFTWARE\Netscape\Netscape 6'; EXEName: 'Netscp6.exe'),
    (VersionName: '7'; RequiredFirstChars: '7'; BaseRegKey: 'SOFTWARE\Netscape\Netscape'; EXEName: 'Netscp.exe'));

  procedure GetNetscapeInfo(NetscapeType: TNetscapeType; VersionKey: string; var BrowserInfo: TBrowserInfo);
  begin
    with TRegistry.Create do try
      RootKey := HKEY_LOCAL_MACHINE;
      if not OpenKey(NetscapeType.BaseRegKey + '\' + VersionKey + '\Main', FALSE) then Exit;

      BrowserInfo.Name := 'Netscape ' + NetscapeType.VersionName + ' ' + VersionKey;
      BrowserInfo.EXEName := NetscapeType.EXEName;
      BrowserInfo.Directory := IncludeTrailingBackslash(ReadString('Install Directory'));

      if (NetscapeType.BaseRegKey = NetscapeTypes[0].BaseRegKey) then
        BrowserInfo.Directory := BrowserInfo.Directory + 'Program\'
    finally
      Free;
    end;
  end;

var
  ss: TStringList;
  idx, nsv, i: integer;
begin
  ss := TStringList.Create;

  with TRegistry.Create do try
    RootKey := HKEY_LOCAL_MACHINE;

    // Internet Explorer
    SetLength(Browsers, 1);
    idx := 0;
    if OpenKey('SOFTWARE\Microsoft\Windows\CurrentVersion\App Paths\IEXPLORE.EXE', FALSE) then begin
      Browsers[idx].Name := 'Internet Explorer';
      Browsers[idx].Directory := IncludeTrailingBackslash(ExtractFileDir(ReadString('')));
      Browsers[idx].EXEName := ExtractFileName(ReadString(''));
      Browsers[idx].BrowserType := btIE;
      CloseKey;
    end;

    // Opera
    if OpenKey('SOFTWARE\Microsoft\Windows\CurrentVersion\App Paths\Opera.exe', FALSE) then begin
      SetLength(Browsers, 2);
      idx := 1;
      Browsers[idx].Name := 'Opera';
      Browsers[idx].Directory := IncludeTrailingBackslash(ExtractFileDir(ReadString('')));
      Browsers[idx].EXEName := ExtractFileName(ReadString(''));
      Browsers[idx].BrowserType := btOpera;
      CloseKey;
    end;

    // Netscape Communicator
    for nsv := 0 to High(NetscapeTypes) do begin
      if OpenKey(NetscapeTypes[nsv].BaseRegKey, FALSE) then begin
        ss.Clear;

        GetKeyNames(ss);
        for i := (ss.Count - 1) downto 0 do begin
          if (Pos('Opera', ss[i]) > 0) or
            not (Pos(ss[i][1], NetscapeTypes[nsv].RequiredFirstChars) = 1) then Continue;

          Inc(idx);
          SetLength(Browsers, idx + 1);

          GetNetscapeInfo(NetscapeTypes[nsv], ss[i], Browsers[idx]);
          Browsers[idx].BrowserType := btNetscape;
        end;

        CloseKey;
      end;
    end;

  finally
    Free;
    ss.Free;
  end;
end;

end.

