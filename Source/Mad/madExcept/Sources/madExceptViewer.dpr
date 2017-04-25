// ***************************************************************
//  madExceptViewer.dpr       version: 1.0.0  ·  date: 2012-05-21
//  -------------------------------------------------------------
//  viewer project
//  -------------------------------------------------------------
//  Copyright (C) 2012 - 2012 www.madshi.net, All Rights Reserved
// ***************************************************************

// 2012-05-21 1.0.0 initial version

program madExceptViewer;

// dontTouchUses

uses
  madExcept,
  madLinkDisAsm,
  madListHardware,
  madListProcesses,
  madListModules,
  SysUtils,
  Windows,
  Forms,
  madTypes,
  madStrings,
  madTools,
  madMapFile,
  madNVPrgrAlert,
  madViewerGui in 'madViewerGui.pas' {ViewerForm};

{$R comctl6.res}
{$R madExcept.res}
{$R madExceptViewer_.res}

var files     : array of UnicodeString;
    i1        : integer;
    prgrAlert : IProgressAlert;
    c1        : dword;
begin
  if IsTextEqualW(ParamStr(1), 'noleaksfound') then begin
    prgrAlert := NewProgressAlert(ParamStr(2), HInstance, 'LEAK');
    prgrAlert.AddArea(5000, 'Well done - no leaks found!');
    prgrAlert.Show(0, false);
    c1 := GetTickCount;
    while GetTickCount - c1 < 5000 do begin
      prgrAlert.ProcessMessages;
      Sleep(1);
    end;
  end else begin
    Application.Initialize;
    if (ParamCount = 3) and IsTextEqualW(ParamStr(1), 'mapfile') then
      ShowMapFile(ParamStr(2), ParamStr(3))
    else
      if ParamCount > 0 then begin
        SetLength(files, ParamCount);
        for i1 := 0 to high(files) do begin
          files[i1] := ParamStr(i1 + 1);
          KillCharsW(files[i1], ['"']);
        end;
        if not ShowBugReportFiles(files) then
          ShowClipboard;
      end else
        ShowClipboard;
    Application.Run;
  end;
end.
