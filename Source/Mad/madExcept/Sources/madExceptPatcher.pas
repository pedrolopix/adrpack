// ***************************************************************
//  madExceptPatcher.pas      version: 1.2.5  ·  date: 2014-05-05
//  -------------------------------------------------------------
//  patch dlls/exes to enable full madExcept support
//  -------------------------------------------------------------
//  Copyright (C) 1999 - 2014 www.madshi.net, All Rights Reserved
// ***************************************************************

// 2014-05-05 1.2.5 added compiler warning about incomplete BCB map infos
// 2013-05-13 1.2.4 fixed: patching inside IDE could fail if RAM was low
// 2012-09-05 1.2.3 fixed: reading custom icons from me3 mes files failed
// 2012-07-03 1.2.2 (1) added support for Ansi/WideStrAlloc leak checking
//                  (2) fixed icon related crash
// 2012-06-12 1.2.1 (1) added support for FireMonkey
//                  (2) fixed Utf8 related problem
// 2012-05-21 1.2.0 (1) added x64 and unicode support
//                  (2) added support for pdb files
//                  (3) added support for new madExcept 4 options
// 2011-10-03 1.1f  Delphi XE2 support
// 2011-03-27 1.1e  if binary is in use, patching is retried multiple times
// 2009-02-09 1.1d  Delphi 2009 support
// 2008-01-14 1.1c  fixed big memory leak during patching
// 2006-05-26 1.1b  (1) undocumented MES file option "MadExcept2Only" added
//                  (2) minDebugInfo + hideUglyItems don't like each other
//                  (3) UPX fix modification for BPLs
// 2005-11-28 1.1a  (1) "show please wait box" setting was incorrectly stored
//                  (2) "AbortBtn" renamed to "CancelBtn"
//                  (3) "include min. debug info" forces "show addr offset" on
//                  (4) superfluous "icon" logging removed
//                  (5) settings are now stored even if madExcept is not enabled
//                  (6) "mes" file redirection implemented (mes content = path)
// 2005-07-17 1.1   lots of changes for madExcept 3.0
// 2005-07-17 1.0g  (1) stupid me, dbisamm -> dbisammm
//                  (2) "unit init order" option no longer limited to 260 chars
//                  (3) defaults for FastMM3, RecyclerMM, SmartHeapMM added
//                  (4) changed several default settings
//                  (5) locating "_memcpy" failed sometimes (bcb support)
//                  (6) unit init order patching removed completely
// 2005-01-30 1.0f  dbisam mem manager added to unit init order patching option
// 2004-10-22 1.0e  extended support for several kind of BCB exceptions
// 2004-08-15 1.0d  (1) support for "ListHardware" option added
//                  (2) memory leak: loaded map file was not freed again
//                  (3) unit init order patching: support for NexusMM2 added
// 2004-03-28 1.0c  (1) BCB: unit init order patching made problems again (argh)
//                  (2) "try/except" added when searching for exported functions
//                  (3) ExceptMsg + FrozenMsg max length increased to 255 chars
// 2004-03-07 1.0b  (1) BCB unit init order patching warning removed
//                  (2) showRelativeLines option added
//                  (3) MailAsSMTPServer not default anymore
//                  (4) ScreenShot support added
//                  (5) unit init order patching supports package units now
//                  (6) unit init order patching can be disabled now
//                  (7) automated support for CGI and ISAPI added
//                  (8) "dontExportUglyItems" define added, disabled by default
// 2003-11-16 1.0a  (1) order of patching changed: resources come last
//                  (2) NexusDB memory manager support added to default options
//                  (3) unit init order patching is skipped for BCB binary files
//                  (4) dynamically loaded bpls: handling of init exceptions
//                  (5) ExceptMsg string size increased to 200 characters
//                  (6) bug in init order patching fixed
//                  (7) support for TThread.Synchronize exception catching
//                  (8) madExcept "Synchronize" option removed
//                  (9) autoMail + autoClip + autoContinue options added
//                  (a) showRelativeAddrs option added
//                  (b) a whole bunch of new mailing options added
// 2003-06-09 1.0   needed by madExceptWizard, *Patch and *FinalBuilder

unit madExceptPatcher;

{$I mad.inc}

{$define bcb}  // always compile with BCB support for now

interface

uses Windows, SysUtils, madExcept, madTypes;

// ***************************************************************

// when defined *and* when the option "hideUglyItems" is selected by the user
// public names of VCL/RTL functions are killed from the map file info stream
{ $define dontExportUglyItems}

// ***************************************************************

type
  TProject = record
    FPrj                : IUnknown;
    FCurrentFileName    : UnicodeString;
    FModified           : boolean;
    FSaveNotifierIndex  : integer;
    FLastBinary         : UnicodeString;
    FLastBinaryTime     : int64;
    FLastBinarySize     : dword;
    FLastSettingsFile   : UnicodeString;
    MadExcept2Only      : boolean;
    MesVersion          : dword;
    // SETTINGS
    Enabled             : boolean;
    // BASIC SETTINGS
    LinkInCode          : boolean;
    MinDebugInfoOnly    : boolean;
    NoOwnSettings       : boolean;
    CheckFileCrc        : boolean;  // default true
    CheckForFreeze      : boolean;  // default false
    FreezeTimeout       : dword;    // default 60
    WindowsLogo         : boolean;  // default false
    ReportLeaks         : boolean;  // default false
    CrashOnBuffer       : boolean;  // default false
    CrashOnUnderrun     : boolean;  // default false
    // ON EXCEPTION AUTO ACTIONS
    AutoSave            : boolean;
    AutoSaveIfNotSent   : boolean;
    AutoSend            : boolean;
    AutoSendPrgrBox     : boolean;
    AutoClipboard       : boolean;
    SuspendThreads      : boolean;
    ShowPleaseWaitBox   : boolean;
    AutoContinue        : boolean;
    AutoRestart         : dword;
    AutoClose           : dword;
    AutoDelay           : dword;
    // EXCEPTION FILTER
    Filter1Classes      : UnicodeString;
    Filter2Classes      : UnicodeString;
    Filter1NoBugReport  : boolean;
    Filter2NoBugReport  : boolean;
    GeneralNoBugReport  : boolean;
    Filter1NoScreenShot : boolean;
    Filter2NoScreenShot : boolean;
    GeneralNoScreenShot : boolean;
    Filter1NoSuspend    : boolean;
    Filter2NoSuspend    : boolean;
    GeneralNoSuspend    : boolean;
    Filter1NoHandlers   : boolean;
    Filter2NoHandlers   : boolean;
    GeneralNoHandlers   : boolean;
    Filter1ShowSetting  : TMEShowSetting;
    Filter2ShowSetting  : TMEShowSetting;
    GeneralShowSetting  : TMEShowSetting;
    Filter1Assis        : UnicodeString;
    Filter2Assis        : UnicodeString;
    GeneralAssis        : UnicodeString;
    // EXCEPTION BOX SETTINGS
    SendBtnVisible      : boolean;
    SaveBtnVisible      : boolean;
    PrintBtnVisible     : boolean;
    ShowBtnVisible      : boolean;
    ContinueBtnVisible  : boolean;
    RestartBtnVisible   : boolean;
    CloseBtnVisible     : boolean;
    SendBtnIcon         : UnicodeString;
    SaveBtnIcon         : UnicodeString;
    PrintBtnIcon        : UnicodeString;
    ShowBtnIcon         : UnicodeString;
    ContinueBtnIcon     : UnicodeString;
    CantContinueBtnIcon : UnicodeString;
    RestartBtnIcon      : UnicodeString;
    CloseBtnIcon        : UnicodeString;
    BigIcon             : UnicodeString;
    Send32Icon          : UnicodeString;
    PleaseWaitIcon      : UnicodeString;
    FocusedButton       : TMEButton;
    SendAssistant       : UnicodeString;
    SaveAssistant       : UnicodeString;
    PrintAssistant      : UnicodeString;
    AutoShowBugReport   : boolean;
    NoOwnerDrawButtons  : boolean;
    // SEND SETTINGS
    SendInBackground    : boolean;
    SendHelper          : dword;
    UploadViaHttp       : boolean;
    HttpServer          : AnsiString;
    HttpSsl             : boolean;
    HttpPort            : dword;
    HttpAccount         : UnicodeString;
    HttpPassword        : UnicodeString;
    UploadToFogBugz     : boolean;
    UploadToBugZilla    : boolean;
    UploadToMantis      : boolean;
    BugTrackerAccount   : UnicodeString;
    BugTrackerPassword  : UnicodeString;
    BugTrackerProject   : UnicodeString;
    BugTrackerArea      : UnicodeString;
    BugTrackerAssignTo  : UnicodeString;
    MailAsSmtpServer    : boolean;
    MailAsSmtpClient    : boolean;
    SmtpServer          : AnsiString;
    SmtpSsl             : boolean;
    SmtpTls             : boolean;
    SmtpPort            : dword;
    SmtpAccount         : UnicodeString;
    SmtpPassword        : UnicodeString;
    MailViaMapi         : boolean;
    MailViaMailto       : boolean;
    MailAddr            : UnicodeString;
    AttachBugReport     : boolean;
    AttachBugReportFile : boolean;
    DeleteBugReportFile : boolean;
    BugReportSendAs     : UnicodeString;
    BugReportZip        : UnicodeString;
    ScreenShotDepth     : integer;
    ScreenShotAppOnly   : boolean;
    ScreenShotSendAs    : UnicodeString;
    ScreenShotZip       : UnicodeString;
    AdditionalAttachs   : UnicodeString;
    MailFrom            : UnicodeString;
    // SAVE SETTINGS
    BugReportFile       : UnicodeString;
    AppendBugReports    : boolean;
    BugReportFileSize   : dword;
    NoDupExcepts        : boolean;
    NoDupFreezes        : boolean;
    DupExceptDef        : TMEDupDef;
    DupFreezeDef        : TMEDupDef;
    // BUG REPORT SETTINGS
    ListThreads         : boolean;
    ShowCpuRegisters    : boolean;
    ShowStackDump       : boolean;
    ShowDisAsm          : boolean;
    HideUglyItems       : boolean;
    ShowRelativeAddrs   : boolean;
    ShowRelativeLines   : boolean;
    FormatDisassembly   : boolean;
    LimitDisassembly    : integer;
    EnabledPlugins      : UnicodeString;
    VersionVar          : UnicodeString;
    // ASSISTANT CREATOR
    Assistants          : TDAUnicodeString;
    Forms               : TDAAnsiString;
    // CUSTOM STRINGS
    TitleBar            : UnicodeString;
    ExceptMsg           : UnicodeString;
    FrozenMsg           : UnicodeString;
    BitFaultMsg         : UnicodeString;
    SendBtnCaption      : UnicodeString;
    SaveBtnCaption      : UnicodeString;
    PrintBtnCaption     : UnicodeString;
    ShowBtnCaption      : UnicodeString;
    ContinueBtnCaption  : UnicodeString;
    RestartBtnCaption   : UnicodeString;
    CloseBtnCaption     : UnicodeString;
    OkBtnCaption        : UnicodeString;
    DetailsBtnCaption   : UnicodeString;
    PleaseWaitTitle     : UnicodeString;
    PleaseWaitText      : UnicodeString;
    BugTrackerTitle     : UnicodeString;
    BugTrackerDescr     : UnicodeString;
    MailSubject         : UnicodeString;
    MailBody            : UnicodeString;
    SendBoxTitle        : UnicodeString;
    PrepareAttachMsg    : UnicodeString;
    MxLookupMsg         : UnicodeString;
    ConnectMsg          : UnicodeString;
    SendMailMsg         : UnicodeString;
    FieldsMsg           : UnicodeString;
    SendAttachMsg       : UnicodeString;
    SendFinalizeMsg     : UnicodeString;
    SendFailureMsg      : UnicodeString;
  end;

procedure   indentLog;
procedure unindentLog;
procedure log (str: AnsiString);

procedure SetDefaultSettings  (var project: TProject);
procedure LoadSettingsFromIni (fileName: UnicodeString; var project: TProject);
function  SaveSettingsToIni   (fileName: UnicodeString; const project: TProject) : boolean;
function  LoadDefaultSettings (var project: TProject) : boolean;
procedure SaveDefaultSettings (const project: TProject);

function GetProcInfo (proc: pointer; var unitName, procName: UnicodeString) : boolean;

function PatchBinary (var project: TProject; const binary, root: UnicodeString; map: UnicodeString;
                      compileSucceeded: boolean; var infos: UnicodeString;
                      mayStartTool, checkIncompleteRtl, restoreFileTime: boolean) : integer;

// ***************************************************************

implementation

uses madMapFile, madStrings, madDisAsm, madTools, madRes, madCrypt;

// ***************************************************************

var indentStr : AnsiString;
procedure   indentLog; begin indentStr := indentStr + '  ' end;
procedure unindentLog; begin Delete(indentStr, 1, 2)       end;

var logFileExists : boolean = false;
    logFilePath   : UnicodeString = '';
    logFileCheck  : dword = 0;
procedure log(str: AnsiString);
const CSIDL_DESKTOPDIRECTORY = $0010;
      CSIDL_PERSONAL         = $0005;
var fh   : THandle;
    c1   : dword;
    st   : TSystemTime;
    time : AnsiString;
begin
  if (logFileCheck = 0) or (GetTickCount < logFileCheck) or (GetTickCount - logFileCheck > 3000) then begin
    logFilePath := 'c:\';
    logFileExists := GetFileAttributesW('c:\madExceptWizard.txt') <> INVALID_FILE_ATTRIBUTES;
    if not logFileExists then begin
      logFilePath := GetSpecialFolderW(CSIDL_PERSONAL, true);
      logFileExists := GetFileAttributesW(PWideChar(logFilePath + 'madExceptWizard.txt')) <> INVALID_FILE_ATTRIBUTES;
      if not logFileExists then begin
        logFilePath := GetSpecialFolderW(CSIDL_DESKTOPDIRECTORY, true);
        logFileExists := GetFileAttributesW(PWideChar(logFilePath + 'madExceptWizard.txt')) <> INVALID_FILE_ATTRIBUTES;
      end;
    end;
    logFileCheck := GetTickCount;
  end;
  if logFileExists then begin
    fh := CreateFileW(PWideChar(logFilePath + 'madExceptWizard.txt'), GENERIC_READ or GENERIC_WRITE, 0, nil, OPEN_EXISTING, 0, 0);
    if fh <> INVALID_HANDLE_VALUE then begin
      SetFilePointer(fh, 0, nil, FILE_END);
      GetLocalTime(st);
      time := IntToStrExA(dword(st.wHour),         2) + ':' +
              IntToStrExA(dword(st.wMinute),       2) + ':' +
              IntToStrExA(dword(st.wSecond),       2) + '-' +
              IntToStrExA(dword(st.wMilliseconds), 3) + ' ';
      ReplaceStrA(str, #$D#$A, #$D#$A + time + indentStr);
      if str = '' then str := time + indentStr + 'InterceptExceptionHandler' + #$D#$A
      else             str := time + indentStr + str                         + #$D#$A;
      WriteFile(fh, pointer(str)^, length(str), c1, nil);
      CloseHandle(fh);
    end else
      logFileExists := false;
  end;
end;

// ***************************************************************

function LoadStrFromFile(file_: UnicodeString) : AnsiString;
var fh : THandle;
    c1 : dword;
begin
  fh := CreateFileW(PWideChar(file_), GENERIC_READ, FILE_SHARE_READ or FILE_SHARE_WRITE, nil, OPEN_EXISTING, 0, 0);
  if fh <> INVALID_HANDLE_VALUE then begin
    SetLength(result, GetFileSize(fh, nil));
    if (result <> '') and (not ReadFile(fh, pointer(result)^, Length(result), c1, nil)) and (c1 = dword(Length(result))) then
      result := '';
    CloseHandle(fh);
  end else
    result := '';
end;

procedure SetDefaultSettings(var project: TProject);
begin
  with project do begin
    MadExcept2Only      := false;
    MesVersion          := 3;
    Enabled             := false;
    LinkInCode          := true;
    MinDebugInfoOnly    := false;
    NoOwnSettings       := false;
    CheckFileCrc        := true;
    CheckForFreeze      := false;
    FreezeTimeout       := 60000;
    ReportLeaks         := false;
    WindowsLogo         := false;
    CrashOnBuffer       := false;
    CrashOnUnderrun     := false;
    AutoSave            := true;
    AutoSaveIfNotSent   := true;
    AutoSend            := false;
    AutoSendPrgrBox     := false;
    AutoClipboard       := false;
    SuspendThreads      := false;
    ShowPleaseWaitBox   := true;
    AutoContinue        := false;
    AutoRestart         := 0;
    AutoClose           := 0;
    SendBtnVisible      := true;
    SaveBtnVisible      := false;
    PrintBtnVisible     := false;
    ShowBtnVisible      := true;
    ContinueBtnVisible  := true;
    RestartBtnVisible   := true;
    CloseBtnVisible     := true;
    SendBtnIcon         := '';
    SaveBtnIcon         := '';
    PrintBtnIcon        := '';
    ShowBtnIcon         := '';
    ContinueBtnIcon     := '';
    CantContinueBtnIcon := '';
    RestartBtnIcon      := '';
    CloseBtnIcon        := '';
    FocusedButton       := bSendBugReport;
    SendAssistant       := 'SendAssistant';
    SaveAssistant       := 'SaveAssistant';
    PrintAssistant      := 'PrintAssistant';
    AutoShowBugReport   := false;
    NoOwnerDrawButtons  := false;
    BigIcon             := '';
    Send32Icon          := '';
    PleaseWaitIcon      := '';
    SendInBackground    := true;
    SendHelper          := 0;    
    UploadViaHttp       := false;
    HttpServer          := '';
    HttpSsl             := false;
    HttpPort            := 0;
    HttpAccount         := '';
    HttpPassword        := '';
    UploadToFogBugz     := false;
    UploadToBugZilla    := false;
    UploadToMantis      := false;
    BugTrackerAccount   := '';
    BugTrackerPassword  := '';
    BugTrackerProject   := '';
    BugTrackerArea      := '';
    BugTrackerAssignTo  := '';
    MailAsSmtpServer    := false;
    MailAsSmtpClient    := false;
    SmtpServer          := '';
    SmtpSsl             := false;
    SmtpTls             := false;
    SmtpPort            := 0;
    SmtpAccount         := '';
    SmtpPassword        := '';
    MailViaMapi         := true;
    MailViaMailto       := true;
    MailAddr            := '';
    AttachBugReport     := true;
    AttachBugReportFile := true;
    DeleteBugReportFile := true;
    BugReportSendAs     := 'bugreport.txt';
    BugReportZip        := '';
    ScreenShotDepth     := 8;
    ScreenShotAppOnly   := false;
    ScreenShotSendAs    := 'screenshot.png';
    ScreenShotZip       := '';
    AdditionalAttachs   := '';
    BugReportFile       := 'bugreport.txt';
    AppendBugReports    := true;
    BugReportFileSize   := 100000;
    NoDupExcepts        := true;
    NoDupFreezes        := true;
    DupExceptDef        := ddCrashStackIdentical;
    DupFreezeDef        := ddAllStacksIdentical;
    ListThreads         := true;
    ShowCpuRegisters    := true;
    ShowStackDump       := true;
    ShowDisAsm          := true;
    HideUglyItems       := false;
    ShowRelativeAddrs   := true;
    ShowRelativeLines   := true;
    FormatDisassembly   := false;
    LimitDisassembly    := 5;
    EnabledPlugins      := 'modules|processes|hardware';
    Filter1Classes      := 'EDBEditError';
    Filter1NoBugReport  := true;
    Filter1NoScreenshot := true;
    Filter1NoSuspend    := true;
    Filter1NoHandlers   := true;
    Filter1ShowSetting  := ssSimpleBox;
    Filter1Assis        := '';
    Filter2Classes      := '';
    Filter2NoBugReport  := false;
    Filter2NoScreenshot := false;
    Filter2NoSuspend    := false;
    Filter2NoHandlers   := false;
    Filter2ShowSetting  := ssFullBox;
    Filter2Assis        := '';
    GeneralNoBugReport  := false;
    GeneralNoScreenshot := false;
    GeneralNoSuspend    := false;
    GeneralNoHandlers   := false;
    GeneralShowSetting  := ssFullBox;
    GeneralAssis        := '';
    TitleBar            := '%appname%';
    ExceptMsg           := 'An error occurred in the application.';
    FrozenMsg           := 'The application seems to be frozen.';
    BitFaultMsg         := 'The file "%modname%" seems to be corrupt!';
    SendBtnCaption      := 'send bug report';
    SaveBtnCaption      := 'save bug report';
    PrintBtnCaption     := 'print bug report';
    ShowBtnCaption      := 'show bug report';
    ContinueBtnCaption  := 'continue application';
    RestartBtnCaption   := 'restart application';
    CloseBtnCaption     := 'close application';
    OkBtnCaption        := '&OK';
    DetailsBtnCaption   := '&Details';
    PleaseWaitTitle     := 'Information';
    PleaseWaitText      := 'Please wait a moment...';
    BugTrackerTitle     := '%appname%, %exceptMsg%';
    BugTrackerDescr     := 'error details: ' + #$D#$A + '%errorDetails%';
    MailSubject         := 'bug report';
    MailBody            := 'please find the bug report attached';
    SendBoxTitle        := 'Sending bug report...';
    PrepareAttachMsg    := 'Preparing attachments...';
    MxLookupMsg         := 'Searching for mail server...';
    ConnectMsg          := 'Connecting to server...';
    SendMailMsg         := 'Sending mail...';
    FieldsMsg           := 'Setting fields...';
    SendAttachMsg       := 'Sending attachments...';
    SendFinalizeMsg     := 'Finalizing...';
    SendFailureMsg      := 'Sorry, sending the bug report didn''t work.';
    VersionVar          := '';
    SetLength(Forms, 3);
    {$ifdef CodeJak}
      Forms[0] := 'TPF0' + #$0e + 'TCJContactForm' + #$0b + 'ContactForm' +
                           #$07 + 'Message'        + #$0c + #$13#$00#$00#$00 + 'Contact Information' +
                           #$08 + 'OnAction'       + #$0c + #$1d#$00#$00#$00 + 'iBmadExcept.HandleContactForm' +
    {$else}
      Forms[0] := 'TPF0' + #$0e + 'TMEContactForm' + #$0b + 'ContactForm' +
                           #$07 + 'Message'        + #$0c + #$13#$00#$00#$00 + 'Contact Information' +
                           #$08 + 'OnAction'       + #$0c + #$1b#$00#$00#$00 + 'madExcept.HandleContactForm' +
    {$endif}
                         #$00 + #$09 + 'INVButton'   + #$0b + 'ContinueBtn' +
                                #$00 +
                         #$00 + #$09 + 'INVButton'   + #$07 + 'SkipBtn' +
                                #$07 + 'Enabled'     + #$08 +
                                #$00 +
                         #$00 + #$09 + 'INVButton'   + #$09 + 'CancelBtn' +
                                #$00 +
                         #$00 + #$08 + 'INVLabel'    + #$06 + 'Label1' +
                                #$07 + 'Caption'     + #$0c + #$0a#$00#$00#$00 + 'your name:' +
                                #$00 +
                         #$00 + #$07 + 'INVEdit'     + #$08 + 'NameEdit' +
                                #$08 + 'Optional'    + #$09 +
                                #$0a + 'OutputName'  + #$0c + #$0c#$00#$00#$00 + 'contact name' +
                                #$00 +
                         #$00 + #$08 + 'INVLabel'    + #$06 + 'Label2' +
                                #$07 + 'Caption'     + #$0c + #$0b#$00#$00#$00 + 'your email:' +
                                #$00 +
                         #$00 + #$07 + 'INVEdit'     + #$09 + 'EmailEdit' +
                                #$0a + 'OutputName'  + #$0c + #$0d#$00#$00#$00 + 'contact email' +
                                #$00 +
                         #$00 + #$0b + 'INVCheckBox' + #$08 + 'MemCheck' +
                                #$07 + 'Caption'     + #$0c + #$0b#$00#$00#$00 + 'remember me' +
                                #$00 +
                         #$00 +
                #$00;
    {$ifdef CodeJak}
      Forms[1] := 'TPF0' + #$0e + 'TCJDetailsForm' + #$0b + 'DetailsForm' +
    {$else}
      Forms[1] := 'TPF0' + #$0e + 'TMEDetailsForm' + #$0b + 'DetailsForm' +
    {$endif}
                         #$07 + 'Message'        + #$0c + #$0d#$00#$00#$00 + 'Error Details' +
                         #$00 + #$09 + 'INVButton'   + #$0b + 'ContinueBtn' +
                                #$00 +
                         #$00 + #$09 + 'INVButton'   + #$07 + 'SkipBtn' +
                                #$00 +
                         #$00 + #$09 + 'INVButton'   + #$09 + 'CancelBtn' +
                                #$00 +
                         #$00 + #$08 + 'INVLabel'   + #$06 + 'Label1' +
                                #$07 + 'Caption'    + #$0C + #$2c#$00#$00#$00 + 'what were you doing when the error occurred?' +
                                #$00 +
                         #$00 + #$07 + 'INVEdit'    + #$0b + 'DetailsMemo' +
                                #$05 + 'Lines'      + #$04 + #$09#$00#$00#$00 +
                                #$0a + 'OutputName' + #$0c + #$0d#$00#$00#$00 + 'error details' +
                                #$0a + 'OutputType' + #$07 + #$0d +             'nvoOwnSection' +
                                #$00 +
                         #$00 +
                #$00;
    {$ifdef CodeJak}
      Forms[2] := 'TPF0' + #$0E + 'TCJScrShotForm' + #$0b + 'ScrShotForm' +
                           #$0D + 'ActiveControl'  + #$07 + #$0b             + 'ContinueBtn' +
                           #$05 + 'Timer'          + #$04 + #$fa#$00#$00#$00 +
                           #$07 + 'Message'        + #$0c + #$18#$00#$00#$00 + 'Screenshot Configuration' +
                           #$08 + 'OnAction'       + #$0c + #$20#$00#$00#$00 + 'iBmadExcept.HandleScreenshotForm' +
    {$else}
      Forms[2] := 'TPF0' + #$0e + 'TMEScrShotForm' + #$0b + 'ScrShotForm' +
                           #$0d + 'ActiveControl'  + #$07 + #$0b             + 'ContinueBtn' +
                           #$05 + 'Timer'          + #$04 + #$fa#$00#$00#$00 +
                           #$07 + 'Message'        + #$0c + #$18#$00#$00#$00 + 'Screenshot Configuration' +
                           #$08 + 'OnAction'       + #$0c + #$1e#$00#$00#$00 + 'madExcept.HandleScreenshotForm' +
    {$endif}
                         #$00 + #$09 + 'INVButton'   + #$0b + 'ContinueBtn' +
                                #$00 +
                         #$00 + #$09 + 'INVButton'   + #$07 + 'SkipBtn' +
                                #$07 + 'Enabled'     + #$08 +
                                #$00 +
                         #$00 + #$09 + 'INVButton'   + #$09 + 'CancelBtn' +
                                #$00 +
                         #$00 + #$0b + 'INVCheckBox' + #$0b + 'AttachCheck' +
                                #$07 + 'Checked'     + #$09 +
                                #$07 + 'Caption'     + #$0c + #$25#$00#$00#$00 + 'attach a screenshot to the bug report' +
                                #$00 +
                         #$00 + #$08 + 'INVImage'    + #$0a + 'ScrShotImg' +
                                #$06 + 'Border'      + #$09 +
                                #$09 + 'Clickable'   + #$09 +
                                #$00 +
                         #$00 + #$08 + 'INVLabel'    + #$06 + 'Label1' +
                                #$07 + 'Caption'     + #$0C + #$15#$00#$00#$00 + '(click to edit image)' +
                                #$00 +
                         #$00 +
                #$00;
    UniqueString(Forms[0]);
    UniqueString(Forms[1]);
    UniqueString(Forms[2]);
    SetLength(Assistants, 3);
    Assistants[0] := 'SendAssistant|Send Assistant|ContactForm|DetailsForm|ScrShotForm';
    Assistants[1] := 'SaveAssistant|Save Assistant|ContactForm|DetailsForm';
    Assistants[2] := 'PrintAssistant|Print Assistant|ContactForm|DetailsForm';
    {$ifdef d6}
      UniqueString(Assistants[0]);
      UniqueString(Assistants[1]);
      UniqueString(Assistants[2]);
    {$endif}
  end;
  log('SetDefaultSettings');
end;

function EncodeStr(const str: AnsiString) : AnsiString;

  function FourBitToHex(fourBit: integer) : AnsiChar;
  begin
    if fourBit < $a then
         result := AnsiChar(ord('0') - $0 + fourBit)
    else result := AnsiChar(ord('a') - $a + fourBit);
  end;

var i1, i2 : integer;
    trim1, trim2 : integer;
begin
  i2 := Length(str);
  trim1 := 0;
  for i1 := 1 to length(str) do
    if str[i1] = ' ' then
      trim1 := i1
    else
      break;
  trim2 := length(str) + 1;
  for i1 := length(str) downto i1 do
    if str[i1] = ' ' then
      trim2 := i1
    else
      break;
  for i1 := 1 to length(str) do
    if (i1 <= trim1) or (i1 >= trim2) or (not (str[i1] in [' '..'$', '&'..'~'])) then
      inc(i2, 2);
  SetLength(result, i2);
  i2 := 1;
  for i1 := 1 to Length(str) do
    if (i1 <= trim1) or (i1 >= trim2) or (not (str[i1] in [' '..'$', '&'..'~'])) then begin
      result[i2    ] := '%';
      result[i2 + 1] := FourBitToHex(ord(str[i1]) shr  4);
      result[i2 + 2] := FourBitToHex(ord(str[i1]) and $F);
      inc(i2, 3);
    end else begin
      result[i2] := str[i1];
      inc(i2);
    end;
end;

function DecodeStr(const str: AnsiString) : AnsiString;
var pc1, pc2 : PAnsiChar;
    ch1      : AnsiChar;
begin
  result := str;
  if result <> '' then begin
    UniqueString(result);
    pc1 := PAnsiChar(str);
    pc2 := PAnsiChar(result);
    while true do begin
      ch1 := pc1^;
      if (ch1 = '%') and ((pc1 + 1)^ in ['0'..'9', 'a'..'f', 'A'..'F']) and
                         ((pc1 + 2)^ in ['0'..'9', 'a'..'f', 'A'..'F']) then begin
        byte(pc2^) := {$ifdef d6} StrToIntExA {$else} StrToIntEx {$endif} (true, pc1 + 1, 2);
        inc(pc1, 3);
        inc(pc2);
      end else begin
        pc2^ := ch1;
        inc(pc1);
        inc(pc2);
      end;
      if ch1 = #0 then
        break;
    end;
    SetLength(result, pc2 - PAnsiChar(result) - 1);
  end;
end;

procedure LoadSettingsFromIni(fileName: UnicodeString; var project: TProject);

  function IniGetDword(const fileName, section, key: AnsiString; var value: dword) : boolean;
  var arrCh : array [0..MAX_PATH] of AnsiChar;
  begin
    result := false;
    if (GetPrivateProfileStringA(PAnsiChar(section), PAnsiChar(key), '´', arrCh, MAX_PATH, PAnsiChar(fileName)) <> 1) or
       (arrCh[0] <> '´') then begin
      result := true;
      value := StrToIntDef(string(AnsiString(arrCh)), value);
      log('[' + section + ']\' + key + ' = ' + IntToStrExA(value));
    end;
  end;

  function IniGetBoolean(const fileName, section, key: AnsiString; var value: boolean) : boolean;
  var arrCh : array [0..MAX_PATH] of AnsiChar;
  begin
    result := false;
    if (GetPrivateProfileStringA(PAnsiChar(section), PAnsiChar(key), '´', arrCh, MAX_PATH, PAnsiChar(fileName)) <> 1) or
       (arrCh[0] <> '´') then begin
      result := true;
      value := StrToIntDef(string(AnsiString(arrCh)), ord(value)) <> 0;
      log('[' + section + ']\' + key + ' = ' + booleanToCharA(value));
    end;
  end;

  function IniGetStrA(const fileName, section, key: AnsiString; var value: AnsiString) : boolean;
  var pc : PAnsiChar;
  begin
    GetMem(pc, 32 * 1024);
    if (GetPrivateProfileStringA(PAnsiChar(section), PAnsiChar(key), '´', pc, 32 * 1024, PAnsiChar(fileName)) <> 1) or
       (pc[0] <> '´') then begin
      result := true;
      value := DecodeStr(pc);
      log('[' + section + ']\' + key + ' = "' + value + '"');
    end else
      result := false;
    FreeMem(pc);
  end;

  function IniGetStrW(const fileName, section, key: AnsiString; var value: UnicodeString; minSize: integer = 0) : boolean;
  var s1 : AnsiString;
  begin
    result := IniGetStrA(fileName, section, key, s1);
    if result then begin
      if project.MesVersion > 3 then
        value := DecodeUtf8(s1)
      else
        if (minSize > 0) and (Length(s1) > minSize - 8) then begin
          SetLength(value, Length(s1) div 2);
          if value <> '' then
            Move(s1[1], value[1], Length(value) * 2);
        end else
          value := UnicodeString(s1);
      minSize := minSize div 2;
      if (Length(value) < minSize) and (minSize - Length(value) < 8) then
        while Length(value) < minSize do
          value := value + #0;
    end;
  end;

var arrCh : array [0..MAX_PATH] of WideChar;
    c1    : dword;
    b1    : boolean;
    s1    : UnicodeString;
    as1   : AnsiString;
    i1    : integer;
    fn    : AnsiString;
begin
  log('LoadSettingsFromIni(' + AnsiString(fileName) + '):'); indentLog;
  {$ifdef CodeJak}
    s1 := RegReadStr(HKEY_LOCAL_MACHINE, 'Software\iBiSS\CodeJak\madExcept', 'centralMesFile');
  {$else}
    s1 := RegReadStr(HKEY_LOCAL_MACHINE, 'Software\madshi\madExcept', 'centralMesFile');
  {$endif}
  if s1 <> '' then begin
    if ExpandEnvironmentStringsW(PWideChar(s1), arrCh, MAX_PATH) > 0 then
      s1 := arrCh;
    s1 := RelativeToAbsolute(s1);
    if GetFileAttributesW(PWideChar(s1)) <> INVALID_FILE_ATTRIBUTES then begin
      log('Central MES file "' + AnsiString(s1) + '" shall be used!');
      DeleteRW(s1, Length(ExtractFileExtW(s1)));
      fileName := s1;
    end else
      log('Central MES file "' + AnsiString(s1) + '" not found!');
  end;
  {$ifdef CodeJak}
    s1 := RegReadStr(HKEY_CURRENT_USER, 'Software\iBiSS\CodeJak\madExcept', 'centralMesFile');
  {$else}
    s1 := RegReadStr(HKEY_CURRENT_USER, 'Software\madshi\madExcept', 'centralMesFile');
  {$endif}
  if s1 <> '' then begin
    if ExpandEnvironmentStringsW(PWideChar(s1), arrCh, MAX_PATH) > 0 then
      s1 := arrCh;
    s1 := RelativeToAbsolute(s1);
    if GetFileAttributesW(PWideChar(s1)) <> INVALID_FILE_ATTRIBUTES then begin
      log('Central MES file "' + AnsiString(s1) + '" shall be used!');
      DeleteRW(s1, Length(ExtractFileExtW(s1)));
      fileName := s1;
    end else
      log('Central MES file "' + AnsiString(s1) + '" not found!');
  end;
  if fileName <> '' then
    with project do begin
      if ExpandEnvironmentStringsW(PWideChar(fileName), arrCh, MAX_PATH) > 0 then
        fileName := arrCh;
      fileName := RelativeToAbsolute(fileName);
      fn := AnsiString(GetShortFileNameW(fileName + '.amf'));
      if (GetPrivateProfileStringA('AppendMapFile', 'Enabled', '´', pointer(@arrCh), MAX_PATH, PAnsiChar(fn)) <> 1) or
         (PAnsiChar(@arrCh)^ <> '´') then begin
        FModified  := true;
        Enabled    := StrToIntDef(string(AnsiString(PAnsiChar(@arrCh))), ord(Enabled)) <> 0;
        LinkInCode := Enabled;
        if Enabled then begin
          MinDebugInfoOnly   := false;
          NoOwnSettings      := false;
          GeneralShowSetting := ssFullBox;
        end;
        log(AnsiString(fileName) + '.amf converted, AppendMapFile = ' + booleanToCharA(Enabled));
      end;
      {$ifdef CodeJak}
        fileName := fileName + '.cjs';
      {$else}
        fileName := fileName + '.mes';
      {$endif}
      s1 := UnicodeString(LoadStrFromFile(fileName));
      if (s1 <> '') and (Length(s1) < MAX_PATH) and (PosStrW(#$D#$A, s1) = 0) then begin
        if (Length(s1) = 1) or
           ( ((s1[2] <> ':')                  ) and
             ((s1[1] <> '\') or (s1[2] <> '\'))     ) then
          if s1[1] = '\' then
            s1 := ExtractFileDriveW(fileName) + s1
          else
            s1 := ExtractFilePathW(fileName) + s1;
        s1 := RelativeToAbsolute(s1);
        if GetFileAttributesW(PWideChar(s1)) <> INVALID_FILE_ATTRIBUTES then begin
          log('MES file redirection to "' + AnsiString(s1) + '"');
          fileName := s1;
        end;
      end;
      FLastSettingsFile := fileName;
      fn := AnsiString(GetShortFileNameW(fileName));
      IniGetBoolean(fn, 'GeneralSettings', 'MadExcept2Only',                   MadExcept2Only       );
      if not IniGetDword  (fn, 'GeneralSettings', 'MesVersion',                       MesVersion           ) then
        MesVersion := 3;
      IniGetBoolean(fn, 'GeneralSettings', 'HandleExceptions',                 Enabled              );
      if IniGetBoolean(fn, 'GeneralSettings', 'LinkInCode',                       LinkInCode           ) then
        MesVersion := 4;
      b1 := not MinDebugInfoOnly;
      IniGetBoolean(fn, 'GeneralSettings', 'AppendMapFileToBinary',            b1                   );
      MinDebugInfoOnly := not b1;
      IniGetBoolean(fn, 'GeneralSettings', 'NoOwnMadExceptSettings',           NoOwnSettings        );
      IniGetBoolean(fn, 'GeneralSettings', 'CheckFileCrc',                     CheckFileCrc         );
      IniGetBoolean(fn, 'GeneralSettings', 'CheckForFrozenMainThread',         CheckForFreeze       );
      IniGetDword  (fn, 'GeneralSettings', 'FreezeTimeout',                    FreezeTimeout        );
      IniGetBoolean(fn, 'GeneralSettings', 'ReportLeaks',                      ReportLeaks          );
      IniGetBoolean(fn, 'GeneralSettings', 'WindowsLogo',                      WindowsLogo          );
      IniGetBoolean(fn, 'GeneralSettings', 'CrashOnBuffer',                    CrashOnBuffer        );
      IniGetBoolean(fn, 'GeneralSettings', 'CrashOnUnderrun',                  CrashOnUnderrun      );
      IniGetBoolean(fn, 'GeneralSettings', 'AutomaticallySaveBugReport',       AutoSave             );
      IniGetBoolean(fn, 'GeneralSettings', 'AutoSaveBugReportIfNotSent',       AutoSaveIfNotSent    );
      IniGetBoolean(fn, 'GeneralSettings', 'AutomaticallyMailBugReport',       AutoSend             );
      IniGetBoolean(fn, 'GeneralSettings', 'AutoMailProgressBox',              AutoSendPrgrBox      );
      IniGetBoolean(fn, 'GeneralSettings', 'CopyBugReportToClipboard',         AutoClipboard        );
      IniGetBoolean(fn, 'GeneralSettings', 'SuspendAllRunningThreads',         SuspendThreads       );
      IniGetBoolean(fn, 'GeneralSettings', 'ShowPleaseWaitBox',                ShowPleaseWaitBox    );
      IniGetStrW   (fn, 'GeneralSettings', 'PleaseWaitIcon',                   PleaseWaitIcon,      40 + 32 * 32 * 4);
      IniGetBoolean(fn, 'GeneralSettings', 'AutomaticallyContinueApplication', AutoContinue         );
      IniGetDword  (fn, 'GeneralSettings', 'AutomaticallyRestartApplication',  AutoRestart          );
      IniGetDword  (fn, 'GeneralSettings', 'AutomaticallyCloseApplication',    AutoClose            );
      IniGetBoolean(fn, 'ExceptionBox',    'ShowButtonMailBugReport',          SendBtnVisible       );
      IniGetBoolean(fn, 'ExceptionBox',    'ShowButtonSaveBugReport',          SaveBtnVisible       );
      IniGetBoolean(fn, 'ExceptionBox',    'ShowButtonPrintBugReport',         PrintBtnVisible      );
      IniGetBoolean(fn, 'ExceptionBox',    'ShowButtonShowBugReport',          ShowBtnVisible       );
      IniGetBoolean(fn, 'ExceptionBox',    'ShowButtonContinueApplication',    ContinueBtnVisible   );
      IniGetBoolean(fn, 'ExceptionBox',    'ShowButtonRestartApplication',     RestartBtnVisible    );
      IniGetBoolean(fn, 'ExceptionBox',    'ShowButtonCloseApplication',       CloseBtnVisible      );
      IniGetStrW   (fn, 'ExceptionBox',    'IconButtonSendBugReport',          SendBtnIcon,         40 + 16 * 16 * 4);
      IniGetStrW   (fn, 'ExceptionBox',    'IconButtonSaveBugReport',          SaveBtnIcon,         40 + 16 * 16 * 4);
      IniGetStrW   (fn, 'ExceptionBox',    'IconButtonPrintBugReport',         PrintBtnIcon,        40 + 16 * 16 * 4);
      IniGetStrW   (fn, 'ExceptionBox',    'IconButtonShowBugReport',          ShowBtnIcon,         40 + 16 * 16 * 4);
      IniGetStrW   (fn, 'ExceptionBox',    'IconButtonContinueApplication',    ContinueBtnIcon,     40 + 16 * 16 * 4);
      IniGetStrW   (fn, 'ExceptionBox',    'IconButtonCantContinueApplication',CantContinueBtnIcon, 40 + 16 * 16 * 4);
      IniGetStrW   (fn, 'ExceptionBox',    'IconButtonRestartApplication',     RestartBtnIcon,      40 + 16 * 16 * 4);
      IniGetStrW   (fn, 'ExceptionBox',    'IconButtonCloseApplication',       CloseBtnIcon,        40 + 16 * 16 * 4);
      c1 := ord(FocusedButton);
      IniGetDword  (fn, 'ExceptionBox',    'FocusedButton',                    c1                   );
      FocusedButton := TMEButton(c1);
      if not IniGetStrW   (fn, 'ExceptionBox',    'SendAssistant',                    SendAssistant        ) then
             IniGetStrW   (fn, 'ExceptionBox',    'SendAssistent',                    SendAssistant        );
      if not IniGetStrW   (fn, 'ExceptionBox',    'SaveAssistant',                    SaveAssistant        ) then
             IniGetStrW   (fn, 'ExceptionBox',    'SaveAssistent',                    SaveAssistant        );
      if not IniGetStrW   (fn, 'ExceptionBox',    'PrintAssistant',                   PrintAssistant       ) then
             IniGetStrW   (fn, 'ExceptionBox',    'PrintAssistent',                   PrintAssistant       );
      IniGetBoolean(fn, 'ExceptionBox',    'AutomaticallyShowBugReport',       AutoShowBugReport    );
      IniGetBoolean(fn, 'ExceptionBox',    'NoOwnerDrawButtons',               NoOwnerDrawButtons   );
      IniGetStrW   (fn, 'ExceptionBox',    'BigExceptionIcon',                 BigIcon,             40 + 32 * 32 * 4);
      IniGetBoolean(fn, 'GeneralSettings', 'SendInBackground',                 SendInBackground     );
      IniGetDword  (fn, 'GeneralSettings', 'SendHelper',                       SendHelper           );
      IniGetStrW   (fn, 'GeneralSettings', 'Send32Icon',                       Send32Icon,          40 + 32 * 32 * 4);
      IniGetBoolean(fn, 'GeneralSettings', 'UploadViaHttp',                    UploadViaHttp        );
      IniGetStrA   (fn, 'GeneralSettings', 'HttpServer',                       HttpServer           );
      IniGetBoolean(fn, 'GeneralSettings', 'HttpSsl',                          HttpSsl              );
      IniGetDword  (fn, 'GeneralSettings', 'HttpPort',                         HttpPort             );
      if (HttpSsl and (HttpPort = 443)) or ((not HttpSsl) and (HttpPort = 80)) then
        HttpPort := 0;
      IniGetStrW   (fn, 'GeneralSettings', 'HttpAccount',                      HttpAccount          );
      IniGetStrW   (fn, 'GeneralSettings', 'HttpPassword',                     HttpPassword         );
      IniGetBoolean(fn, 'GeneralSettings', 'UploadToFogBugz',                  UploadToFogBugz      );
      IniGetBoolean(fn, 'GeneralSettings', 'UploadToBugZilla',                 UploadToBugZilla     );
      IniGetBoolean(fn, 'GeneralSettings', 'UploadToMantis',                   UploadToMantis       );
      IniGetStrW   (fn, 'GeneralSettings', 'BugTrackerAccount',                BugTrackerAccount    );
      IniGetStrW   (fn, 'GeneralSettings', 'BugTrackerPassword',               BugTrackerPassword   );
      IniGetStrW   (fn, 'GeneralSettings', 'BugTrackerProject',                BugTrackerProject    );
      IniGetStrW   (fn, 'GeneralSettings', 'BugTrackerArea',                   BugTrackerArea       );
      IniGetStrW   (fn, 'GeneralSettings', 'BugTrackerAssignTo',               BugTrackerAssignTo   );
      IniGetBoolean(fn, 'GeneralSettings', 'MailAsSmtpServer',                 MailAsSmtpServer     );
      IniGetBoolean(fn, 'GeneralSettings', 'MailAsSmtpClient',                 MailAsSmtpClient     );
      IniGetStrA   (fn, 'GeneralSettings', 'SmtpServer',                       SmtpServer           );
      IniGetBoolean(fn, 'GeneralSettings', 'SmtpSsl',                          SmtpSsl              );
      IniGetBoolean(fn, 'GeneralSettings', 'SmtpTls',                          SmtpTls              );
      IniGetDword  (fn, 'GeneralSettings', 'SmtpPort',                         SmtpPort             );
      if (SmtpSsl and (SmtpPort = 465)) or (SmtpTls and (SmtpPort = 587)) or ((not SmtpSsl) and (not SmtpTls) and (SmtpPort = 25)) then
        SmtpPort := 0;
      IniGetStrW   (fn, 'GeneralSettings', 'SmtpAccount',                      SmtpAccount          );
      IniGetStrW   (fn, 'GeneralSettings', 'SmtpPassword',                     SmtpPassword         );
      IniGetBoolean(fn, 'GeneralSettings', 'MailViaMapi',                      MailViaMapi          );
      IniGetBoolean(fn, 'GeneralSettings', 'MailViaMailto',                    MailViaMailto        );
      IniGetStrW   (fn, 'GeneralSettings', 'MailAddress',                      MailAddr             );
      IniGetBoolean(fn, 'GeneralSettings', 'AttachBugReport',                  AttachBugReport      );
      IniGetBoolean(fn, 'GeneralSettings', 'AttachBugReportFile',              AttachBugReportFile  );
      IniGetBoolean(fn, 'GeneralSettings', 'DeleteBugReportFile',              DeleteBugReportFile  );
      IniGetStrW   (fn, 'GeneralSettings', 'BugReportSendAs',                  BugReportSendAs      );
      IniGetStrW   (fn, 'GeneralSettings', 'BugReportZip',                     BugReportZip         );
      IniGetDword  (fn, 'GeneralSettings', 'ScreenShotDepth',                  dword(ScreenShotDepth));
      IniGetBoolean(fn, 'GeneralSettings', 'ScreenShotAppOnly',                ScreenShotAppOnly    );
      IniGetStrW   (fn, 'GeneralSettings', 'ScreenShotSendAs',                 ScreenShotSendAs     );
      IniGetStrW   (fn, 'GeneralSettings', 'ScreenShotZip',                    ScreenShotZip        );
      IniGetStrW   (fn, 'GeneralSettings', 'AdditionalAttachments',            AdditionalAttachs    );
      IniGetStrW   (fn, 'GeneralSettings', 'BugReportFile',                    BugReportFile        );
      IniGetBoolean(fn, 'GeneralSettings', 'AppendBugReports',                 AppendBugReports     );
      c1 := BugReportFileSize;
      BugReportFileSize := high(dword);
      IniGetDword  (fn, 'GeneralSettings', 'BugReportFileSize',                BugReportFileSize    );
      b1 := BugReportFileSize = high(dword);
      if b1 then begin
        BugReportFileSize := c1;
        if ord(FocusedButton) >= 2 then
          FocusedButton := TMEButton(ord(FocusedButton) + 1);
      end;
      IniGetBoolean(fn, 'GeneralSettings', 'DontSaveDuplicateExceptions',      NoDupExcepts         );
      IniGetBoolean(fn, 'GeneralSettings', 'DontSaveDuplicateFreezings',       NoDupFreezes         );
      c1 := dword(DupExceptDef);
      IniGetDword  (fn, 'GeneralSettings', 'DuplicateExceptionDefinition',     c1                   );
      DupExceptDef := TMEDupDef(c1);
      c1 := dword(DupFreezeDef);
      IniGetDword  (fn, 'GeneralSettings', 'DuplicateFreezeDefinition',        c1                   );
      DupFreezeDef := TMEDupDef(c1);
      IniGetBoolean(fn, 'BugReport',       'ListThreads',                      ListThreads          );
      IniGetBoolean(fn, 'BugReport',       'ShowCpuRegisters',                 ShowCpuRegisters     );
      IniGetBoolean(fn, 'BugReport',       'ShowStackDump',                    ShowStackDump        );
      IniGetBoolean(fn, 'BugReport',       'Disassembly',                      ShowDisAsm           );
      IniGetBoolean(fn, 'BugReport',       'HideUglyItems',                    HideUglyItems        );
      IniGetBoolean(fn, 'BugReport',       'ShowRelativeAddrs',                ShowRelativeAddrs    );
      IniGetBoolean(fn, 'BugReport',       'ShowRelativeLines',                ShowRelativeLines    );
      IniGetBoolean(fn, 'BugReport',       'FormatDisassembly',                FormatDisassembly    );
      IniGetDword  (fn, 'BugReport',       'LimitDisassembly',                 dword(LimitDisassembly));
      IniGetStrW   (fn, 'BugReport',       'EnabledPlugins',                   EnabledPlugins       );
      if IniGetBoolean(fn, 'BugReport',       'ListModules',                      b1                   ) and b1 and
         (not SubTextExistsW(EnabledPlugins, 'modules')) then
        if EnabledPlugins = '' then
             EnabledPlugins := 'modules'
        else EnabledPlugins := EnabledPlugins + '|modules';
      if IniGetBoolean(fn, 'BugReport',       'ListHardware',                     b1                   ) and b1 and
         (not SubTextExistsW(EnabledPlugins, 'hardware')) then
        if EnabledPlugins = '' then
             EnabledPlugins := 'hardware'
        else EnabledPlugins := EnabledPlugins + '|hardware';
      IniGetStrW   (fn, 'Filters',         'Filter1ExceptionClasses',          Filter1Classes       );
      IniGetBoolean(fn, 'Filters',         'Filter1DontCreateBugReport',       Filter1NoBugReport   );
      IniGetBoolean(fn, 'Filters',         'Filter1DontCreateScreenshot',      Filter1NoScreenshot  );
      IniGetBoolean(fn, 'Filters',         'Filter1DontSuspendThreads',        Filter1NoSuspend     );
      IniGetBoolean(fn, 'Filters',         'Filter1DontCallHandlers',          Filter1NoHandlers    );
      c1 := ord(Filter1ShowSetting);
      IniGetDword  (fn, 'Filters',         'Filter1ShowBox',                   c1                   );
      Filter1ShowSetting := TMEShowSetting(c1);
      IniGetStrW   (fn, 'Filters',         'Filter1Assis',                     Filter1Assis         );
      IniGetStrW   (fn, 'Filters',         'Filter2ExceptionClasses',          Filter2Classes       );
      IniGetBoolean(fn, 'Filters',         'Filter2DontCreateBugReport',       Filter2NoBugReport   );
      IniGetBoolean(fn, 'Filters',         'Filter2DontCreateScreenshot',      Filter2NoScreenshot  );
      IniGetBoolean(fn, 'Filters',         'Filter2DontSuspendThreads',        Filter2NoSuspend     );
      IniGetBoolean(fn, 'Filters',         'Filter2DontCallHandlers',          Filter2NoHandlers    );
      c1 := ord(Filter2ShowSetting);
      IniGetDword  (fn, 'Filters',         'Filter2ShowBox',                   c1                   );
      Filter2ShowSetting := TMEShowSetting(c1);
      IniGetStrW   (fn, 'Filters',         'Filter2Assis',                     Filter2Assis         );
      IniGetBoolean(fn, 'Filters',         'GeneralDontCreateBugReport',       GeneralNoBugReport   );
      IniGetBoolean(fn, 'Filters',         'GeneralDontCreateScreenshot',      GeneralNoScreenshot  );
      IniGetBoolean(fn, 'Filters',         'GeneralDontSuspendThreads',        GeneralNoSuspend     );
      IniGetBoolean(fn, 'Filters',         'GeneralDontCallHandlers',          GeneralNoHandlers    );
      if IniGetBoolean(fn, 'GeneralSettings', 'ShowExceptionBox',                 b1                  ) then
        if b1 then
             GeneralShowSetting := ssFullBox
        else GeneralShowSetting := ssNothing;
      c1 := ord(GeneralShowSetting);
      IniGetDword  (fn, 'Filters',         'GeneralShowBox',                   c1                   );
      GeneralShowSetting := TMEShowSetting(c1);
      IniGetStrW   (fn, 'Filters',         'GeneralAssis',                     GeneralAssis         );
      if IniGetStrW(fn, 'Assistants', 'Assistant1', s1) then begin
        Assistants := nil;
        i1 := 0;
        while true do begin
          s1 := '';
          IniGetStrW   (fn, 'Assistants',      'Assistant' + IntToStrExA(i1 + 1),  s1                   );
          if s1 = '' then
            break;
          SetLength(Assistants, i1 + 1);
          Assistants[i1] := s1;
          inc(i1);
        end;
      end else
        if IniGetStrW(fn, 'Assistents', 'Assistent1', s1) then begin
          Assistants := nil;
          i1 := 0;
          while true do begin
            s1 := '';
            IniGetStrW   (fn, 'Assistents',      'Assistent' + IntToStrExA(i1 + 1),  s1                   );
            if s1 = '' then
              break;
            SetLength(Assistants, i1 + 1);
            Assistants[i1] := s1;
            inc(i1);
          end;
        end;
      if IniGetStrA(fn, 'Assistants', 'Forms1', as1) then begin
        Forms := nil;
        i1 := 0;
        while true do begin
          as1 := '';
          IniGetStrA   (fn, 'Assistants',      'Forms' + IntToStrExA(i1 + 1),      as1                  );
          if as1 = '' then
            break;
          SetLength(Forms, i1 + 1);
          Forms[i1] := as1;
          inc(i1);
        end;
      end else
        if IniGetStrA(fn, 'Assistents', 'Forms1', as1) then begin
          Forms := nil;
          i1 := 0;
          while true do begin
            as1 := '';
            IniGetStrA   (fn, 'Assistents',      'Forms' + IntToStrExA(i1 + 1),      as1                  );
            if as1 = '' then
              break;
            SetLength(Forms, i1 + 1);
            Forms[i1] := as1;
            inc(i1);
          end;
        end;
      IniGetStrW   (fn, 'ExceptionBox',    'TitleBar',                         TitleBar             );
      IniGetStrW   (fn, 'ExceptionBox',    'ExceptionMessage',                 ExceptMsg            );
      IniGetStrW   (fn, 'ExceptionBox',    'FrozenMessage',                    FrozenMsg            );
      IniGetStrW   (fn, 'ExceptionBox',    'BitFaultMsg',                      BitFaultMsg          );
      IniGetStrW   (fn, 'ExceptionBox',    'MailBugReportText',                SendBtnCaption       );
      IniGetStrW   (fn, 'ExceptionBox',    'SaveBugReportText',                SaveBtnCaption       );
      IniGetStrW   (fn, 'ExceptionBox',    'PrintBugReportText',               PrintBtnCaption      );
      IniGetStrW   (fn, 'ExceptionBox',    'ShowBugReportText',                ShowBtnCaption       );
      IniGetStrW   (fn, 'ExceptionBox',    'ContinueApplicationText',          ContinueBtnCaption   );
      IniGetStrW   (fn, 'ExceptionBox',    'RestartApplicationText',           RestartBtnCaption    );
      IniGetStrW   (fn, 'ExceptionBox',    'CloseApplicationText',             CloseBtnCaption      );
      IniGetStrW   (fn, 'GeneralSettings', 'OkBtnText',                        OkBtnCaption         );
      IniGetStrW   (fn, 'GeneralSettings', 'DetailsBtnText',                   DetailsBtnCaption    );
      IniGetStrW   (fn, 'GeneralSettings', 'PleaseWaitTitle',                  PleaseWaitTitle      );
      IniGetStrW   (fn, 'GeneralSettings', 'PleaseWaitText',                   PleaseWaitText       );
      IniGetStrW   (fn, 'GeneralSettings', 'BugTrackerTitle',                  BugTrackerTitle      );
      IniGetStrW   (fn, 'GeneralSettings', 'BugTrackerDescr',                  BugTrackerDescr      );
      IniGetStrW   (fn, 'GeneralSettings', 'MailSubject',                      MailSubject          );
      IniGetStrW   (fn, 'GeneralSettings', 'MailBody',                         MailBody             );
      IniGetStrW   (fn, 'GeneralSettings', 'SendBoxTitle',                     SendBoxTitle         );
      IniGetStrW   (fn, 'GeneralSettings', 'PrepareAttachMsg',                 PrepareAttachMsg     );
      IniGetStrW   (fn, 'GeneralSettings', 'MxLookupMsg',                      MxLookupMsg          );
      IniGetStrW   (fn, 'GeneralSettings', 'ConnectMsg',                       ConnectMsg           );
      IniGetStrW   (fn, 'GeneralSettings', 'SendMailMsg',                      SendMailMsg          );
      IniGetStrW   (fn, 'GeneralSettings', 'FieldsMsg',                        FieldsMsg            );
      IniGetStrW   (fn, 'GeneralSettings', 'SendAttachMsg',                    SendAttachMsg        );
      IniGetStrW   (fn, 'GeneralSettings', 'SendFinalizeMsg',                  SendFinalizeMsg      );
      IniGetStrW   (fn, 'GeneralSettings', 'MailFailureMsg',                   SendFailureMsg       );
      IniGetStrW   (fn, 'GeneralSettings', 'VersionVariable',                  VersionVar           );
    end;
  if project.MinDebugInfoOnly then begin
    project.ShowRelativeAddrs := true;
    project.HideUglyItems     := false;
  end;
  unindentLog;
end;

function SaveSettingsToIni(fileName: UnicodeString; const project: TProject) : boolean;

  procedure IniSetDword(const fileName, section, key: AnsiString; value: dword);
  begin
    WritePrivateProfileStringA(PAnsiChar(section), PAnsiChar(key), PAnsiChar(IntToStrExA(value)), PAnsiChar(fileName));
    log('[' + section + ']\' + key + ' := ' + IntToStrExA(value));
  end;

  procedure IniSetBoolean(const fileName, section, key: AnsiString; value: boolean);
  begin
    WritePrivateProfileStringA(PAnsiChar(section), PAnsiChar(key), PAnsiChar(IntToStrExA(ord(value))), PAnsiChar(fileName));
    log('[' + section + ']\' + key + ' := ' + booleanToCharA(value));
  end;

  procedure IniSetStrA(const fileName, section, key: AnsiString; value: AnsiString);
  begin
    if value <> '' then
      value := EncodeStr(value);
    WritePrivateProfileStringA(PAnsiChar(section), PAnsiChar(key), PAnsiChar(value), PAnsiChar(fileName));
    log('[' + section + ']\' + key + ' := "' + value + '"');
  end;

  procedure IniSetStrW(const fileName, section, key: AnsiString; const value: UnicodeString);
  begin
    if value <> '' then
      IniSetStrA(fileName, section, key, EncodeUtf8(value))
    else
      IniSetStrA(fileName, section, key, '');
  end;

  procedure IniGetStr(const fileName, section, key: AnsiString; var value: AnsiString);
  var pc : PAnsiChar;
  begin
    GetMem(pc, 32 * 1024);
    if (GetPrivateProfileStringA(PAnsiChar(section), PAnsiChar(key), '´', pc, 32 * 1024, PAnsiChar(fileName)) <> 1) or
       (pc[0] <> '´') then
      value := pc
    else
      value := '';
    FreeMem(pc);
  end;

  function IniDelVal(const fileName, section, key: AnsiString) : boolean;
  var s1 : AnsiString;
  begin
    IniGetStr(fileName, section, key, s1);
    result := (s1 <> '') and WritePrivateProfileStringA(PAnsiChar(section), PAnsiChar(key), nil, PAnsiChar(fileName));
    log('del [' + section + ']\' + key + ' -> ' + booleanToCharA(result));
  end;

  procedure IniDelSection(const fileName, section: AnsiString);
  begin
    WritePrivateProfileStringA(PAnsiChar(section), nil, nil, PAnsiChar(fileName));
    log('del [' + section + ']\*');
  end;

var arrCh : array [0..MAX_PATH] of WideChar;
    i1    : integer;
    s1    : UnicodeString;
    fn    : AnsiString;
    fh    : THandle;
begin
  result := true;
  log('SaveSettingsToIni(' + AnsiString(fileName) + '):'); indentLog;
  if (fileName <> '') and (not project.MadExcept2Only) then
    with project do begin
      if ExpandEnvironmentStringsW(PWideChar(fileName), arrCh, MAX_PATH) > 0 then
        fileName := arrCh;
      fileName := RelativeToAbsolute(fileName);
      SetFileAttributesW(PWideChar(fileName + '.amf'), 0);
      DeleteFileW(PWideChar(fileName + '.amf'));
      {$ifdef CodeJak}
        fileName := fileName + '.cjs';
      {$else}
        fileName := fileName + '.mes';
      {$endif}
      s1 := UnicodeString(LoadStrFromFile(fileName));
      if (s1 <> '') and (Length(s1) < MAX_PATH) and (PosStrW(#$D#$A, s1) = 0) then begin
        if (Length(s1) = 1) or
           ( ((s1[2] <> ':')                  ) and
             ((s1[1] <> '\') or (s1[2] <> '\'))     ) then
          if s1[1] = '\' then
                 s1 := ExtractFileDriveW(fileName) + s1
          else   s1 := ExtractFilePathW (fileName) + s1;
        if GetFileAttributesW(PWideChar(s1)) <> INVALID_FILE_ATTRIBUTES then begin
          log('MES file redirection to "' + AnsiString(s1) + '"');
          fileName := s1;
        end;
      end;
      if GetFileAttributesW(PWideChar(fileName)) <> INVALID_FILE_ATTRIBUTES then begin
        fh := CreateFileW(PWideChar(fileName), GENERIC_READ or GENERIC_WRITE, FILE_SHARE_READ or FILE_SHARE_WRITE, nil, OPEN_EXISTING, FILE_ATTRIBUTE_NORMAL, 0);
        result := fh <> INVALID_HANDLE_VALUE;
        if result then
          CloseHandle(fh);
      end;
      fn := AnsiString(GetShortFileNameW(fileName));
      IniSetDword  (fn, 'GeneralSettings', 'MesVersion',                       4                    );
      IniSetBoolean(fn, 'GeneralSettings', 'HandleExceptions',                 Enabled              );
      IniSetBoolean(fn, 'GeneralSettings', 'LinkInCode',                       LinkInCode           );
      IniSetBoolean(fn, 'GeneralSettings', 'AppendMapFileToBinary',            not MinDebugInfoOnly );
      IniSetBoolean(fn, 'GeneralSettings', 'NoOwnMadExceptSettings',           NoOwnSettings        );
      IniSetBoolean(fn, 'GeneralSettings', 'CheckFileCrc',                     CheckFileCrc         );
      IniSetBoolean(fn, 'GeneralSettings', 'CheckForFrozenMainThread',         CheckForFreeze       );
      IniSetDword  (fn, 'GeneralSettings', 'FreezeTimeout',                    FreezeTimeout        );
      IniSetBoolean(fn, 'GeneralSettings', 'ReportLeaks',                      ReportLeaks          );
      IniSetBoolean(fn, 'GeneralSettings', 'WindowsLogo',                      WindowsLogo          );
      IniSetBoolean(fn, 'GeneralSettings', 'CrashOnBuffer',                    CrashOnBuffer        );
      IniSetBoolean(fn, 'GeneralSettings', 'CrashOnUnderrun',                  CrashOnUnderrun      );
      IniSetBoolean(fn, 'GeneralSettings', 'AutomaticallySaveBugReport',       AutoSave             );
      IniSetBoolean(fn, 'GeneralSettings', 'AutoSaveBugReportIfNotSent',       AutoSaveIfNotSent    );
      IniSetBoolean(fn, 'GeneralSettings', 'AutomaticallyMailBugReport',       AutoSend             );
      IniSetBoolean(fn, 'GeneralSettings', 'AutoMailProgressBox',              AutoSendPrgrBox      );
      IniSetBoolean(fn, 'GeneralSettings', 'CopyBugReportToClipboard',         AutoClipboard        );
      IniSetBoolean(fn, 'GeneralSettings', 'SuspendAllRunningThreads',         SuspendThreads       );
      IniSetBoolean(fn, 'GeneralSettings', 'ShowPleaseWaitBox',                ShowPleaseWaitBox    );
      IniSetStrW   (fn, 'GeneralSettings', 'PleaseWaitIcon',                   PleaseWaitIcon       );
      IniSetBoolean(fn, 'GeneralSettings', 'AutomaticallyContinueApplication', AutoContinue         );
      IniSetDword  (fn, 'GeneralSettings', 'AutomaticallyRestartApplication',  AutoRestart          );
      IniSetDword  (fn, 'GeneralSettings', 'AutomaticallyCloseApplication',    AutoClose            );
      IniSetBoolean(fn, 'ExceptionBox',    'ShowButtonMailBugReport',          SendBtnVisible       );
      IniSetBoolean(fn, 'ExceptionBox',    'ShowButtonSaveBugReport',          SaveBtnVisible       );
      IniSetBoolean(fn, 'ExceptionBox',    'ShowButtonPrintBugReport',         PrintBtnVisible      );
      IniSetBoolean(fn, 'ExceptionBox',    'ShowButtonShowBugReport',          ShowBtnVisible       );
      IniSetBoolean(fn, 'ExceptionBox',    'ShowButtonContinueApplication',    ContinueBtnVisible   );
      IniSetBoolean(fn, 'ExceptionBox',    'ShowButtonRestartApplication',     RestartBtnVisible    );
      IniSetBoolean(fn, 'ExceptionBox',    'ShowButtonCloseApplication',       CloseBtnVisible      );
      IniSetStrW   (fn, 'ExceptionBox',    'IconButtonSendBugReport',          SendBtnIcon          );
      IniSetStrW   (fn, 'ExceptionBox',    'IconButtonSaveBugReport',          SaveBtnIcon          );
      IniSetStrW   (fn, 'ExceptionBox',    'IconButtonPrintBugReport',         PrintBtnIcon         );
      IniSetStrW   (fn, 'ExceptionBox',    'IconButtonShowBugReport',          ShowBtnIcon          );
      IniSetStrW   (fn, 'ExceptionBox',    'IconButtonContinueApplication',    ContinueBtnIcon      );
      IniSetStrW   (fn, 'ExceptionBox',    'IconButtonCantContinueApplication',CantContinueBtnIcon  );
      IniSetStrW   (fn, 'ExceptionBox',    'IconButtonRestartApplication',     RestartBtnIcon       );
      IniSetStrW   (fn, 'ExceptionBox',    'IconButtonCloseApplication',       CloseBtnIcon         );
      IniSetDword  (fn, 'ExceptionBox',    'FocusedButton',                    dword(FocusedButton) );
      IniSetStrW   (fn, 'ExceptionBox',    'SendAssistant',                    SendAssistant        );
      IniSetStrW   (fn, 'ExceptionBox',    'SaveAssistant',                    SaveAssistant        );
      IniSetStrW   (fn, 'ExceptionBox',    'PrintAssistant',                   PrintAssistant       );
      IniDelVal    (fn, 'ExceptionBox',    'SendAssistent');
      IniDelVal    (fn, 'ExceptionBox',    'SaveAssistent');
      IniDelVal    (fn, 'ExceptionBox',    'PrintAssistent');
      IniSetBoolean(fn, 'ExceptionBox',    'AutomaticallyShowBugReport',       AutoShowBugReport    );
      IniSetBoolean(fn, 'ExceptionBox',    'NoOwnerDrawButtons',               NoOwnerDrawButtons   );
      IniSetStrW   (fn, 'ExceptionBox',    'BigExceptionIcon',                 BigIcon              );
      IniSetBoolean(fn, 'GeneralSettings', 'SendInBackground',                 SendInBackground     );
      IniSetDword  (fn, 'GeneralSettings', 'SendHelper',                       SendHelper           );
      IniSetStrW   (fn, 'GeneralSettings', 'Send32Icon',                       Send32Icon           );
      IniSetBoolean(fn, 'GeneralSettings', 'UploadViaHttp',                    UploadViaHttp        );
      IniSetStrA   (fn, 'GeneralSettings', 'HttpServer',                       HttpServer           );
      IniSetBoolean(fn, 'GeneralSettings', 'HttpSsl',                          HttpSsl              );
      IniSetDword  (fn, 'GeneralSettings', 'HttpPort',                         HttpPort             );
      IniSetStrW   (fn, 'GeneralSettings', 'HttpAccount',                      HttpAccount          );
      IniSetStrW   (fn, 'GeneralSettings', 'HttpPassword',                     HttpPassword         );
      IniSetBoolean(fn, 'GeneralSettings', 'UploadToFogBugz',                  UploadToFogBugz      );
      IniSetBoolean(fn, 'GeneralSettings', 'UploadToBugZilla',                 UploadToBugZilla     );
      IniSetBoolean(fn, 'GeneralSettings', 'UploadToMantis',                   UploadToMantis       );
      IniSetStrW   (fn, 'GeneralSettings', 'BugTrackerAccount',                BugTrackerAccount    );
      IniSetStrW   (fn, 'GeneralSettings', 'BugTrackerPassword',               BugTrackerPassword   );
      IniSetStrW   (fn, 'GeneralSettings', 'BugTrackerProject',                BugTrackerProject    );
      IniSetStrW   (fn, 'GeneralSettings', 'BugTrackerArea',                   BugTrackerArea       );
      IniSetStrW   (fn, 'GeneralSettings', 'BugTrackerAssignTo',               BugTrackerAssignTo   );
      IniSetBoolean(fn, 'GeneralSettings', 'MailAsSmtpServer',                 MailAsSmtpServer     );
      IniSetBoolean(fn, 'GeneralSettings', 'MailAsSmtpClient',                 MailAsSmtpClient     );
      IniSetStrA   (fn, 'GeneralSettings', 'SmtpServer',                       SmtpServer           );
      IniSetBoolean(fn, 'GeneralSettings', 'SmtpSsl',                          SmtpSsl              );
      IniSetBoolean(fn, 'GeneralSettings', 'SmtpTls',                          SmtpTls              );
      IniSetDword  (fn, 'GeneralSettings', 'SmtpPort',                         SmtpPort             );
      IniSetStrW   (fn, 'GeneralSettings', 'SmtpAccount',                      SmtpAccount          );
      IniSetStrW   (fn, 'GeneralSettings', 'SmtpPassword',                     SmtpPassword         );
      IniSetBoolean(fn, 'GeneralSettings', 'MailViaMapi',                      MailViaMapi          );
      IniSetBoolean(fn, 'GeneralSettings', 'MailViaMailto',                    MailViaMailto        );
      IniSetStrW   (fn, 'GeneralSettings', 'MailAddress',                      MailAddr             );
      IniSetStrW   (fn, 'GeneralSettings', 'BugReportFile',                    BugReportFile        );
      IniSetBoolean(fn, 'GeneralSettings', 'AttachBugReport',                  AttachBugReport      );
      IniSetBoolean(fn, 'GeneralSettings', 'AttachBugReportFile',              AttachBugReportFile  );
      IniSetBoolean(fn, 'GeneralSettings', 'DeleteBugReportFile',              DeleteBugReportFile  );
      IniSetStrW   (fn, 'GeneralSettings', 'BugReportSendAs',                  BugReportSendAs      );
      IniSetStrW   (fn, 'GeneralSettings', 'BugReportZip',                     BugReportZip         );
      IniSetDword  (fn, 'GeneralSettings', 'ScreenShotDepth',                  dword(ScreenShotDepth));
      IniSetBoolean(fn, 'GeneralSettings', 'ScreenShotAppOnly',                ScreenShotAppOnly    );
      IniSetStrW   (fn, 'GeneralSettings', 'ScreenShotSendAs',                 ScreenShotSendAs     );
      IniSetStrW   (fn, 'GeneralSettings', 'ScreenShotZip',                    ScreenShotZip        );
      IniSetStrW   (fn, 'GeneralSettings', 'AdditionalAttachments',            AdditionalAttachs    );
      IniSetBoolean(fn, 'GeneralSettings', 'AppendBugReports',                 AppendBugReports     );
      IniSetDword  (fn, 'GeneralSettings', 'BugReportFileSize',                BugReportFileSize    );
      IniSetBoolean(fn, 'GeneralSettings', 'DontSaveDuplicateExceptions',      NoDupExcepts         );
      IniSetBoolean(fn, 'GeneralSettings', 'DontSaveDuplicateFreezings',       NoDupFreezes         );
      IniSetDword  (fn, 'GeneralSettings', 'DuplicateExceptionDefinition',     dword(DupExceptDef)  );
      IniSetDword  (fn, 'GeneralSettings', 'DuplicateFreezeDefinition',        dword(DupFreezeDef)  );
      IniSetBoolean(fn, 'BugReport',       'ListThreads',                      ListThreads          );
      IniSetBoolean(fn, 'BugReport',       'ListModules',                      SubTextExistsW(EnabledPlugins, 'modules' ));
      IniSetBoolean(fn, 'BugReport',       'ListHardware',                     SubTextExistsW(EnabledPlugins, 'hardware'));
      IniSetBoolean(fn, 'BugReport',       'ShowCpuRegisters',                 ShowCpuRegisters     );
      IniSetBoolean(fn, 'BugReport',       'ShowStackDump',                    ShowStackDump        );
      IniSetBoolean(fn, 'BugReport',       'Disassembly',                      ShowDisAsm           );
      IniSetBoolean(fn, 'BugReport',       'HideUglyItems',                    HideUglyItems        );
      IniSetBoolean(fn, 'BugReport',       'ShowRelativeAddrs',                ShowRelativeAddrs    );
      IniSetBoolean(fn, 'BugReport',       'ShowRelativeLines',                ShowRelativeLines    );
      IniSetBoolean(fn, 'BugReport',       'FormatDisassembly',                FormatDisassembly    );
      IniSetDword  (fn, 'BugReport',       'LimitDisassembly',                 dword(LimitDisassembly));
      IniSetStrW   (fn, 'BugReport',       'EnabledPlugins',                   EnabledPlugins       );
      IniSetStrW   (fn, 'Filters',         'Filter1ExceptionClasses',          Filter1Classes       );
      IniSetBoolean(fn, 'Filters',         'Filter1DontCreateBugReport',       Filter1NoBugReport   );
      IniSetBoolean(fn, 'Filters',         'Filter1DontCreateScreenshot',      Filter1NoScreenshot  );
      IniSetBoolean(fn, 'Filters',         'Filter1DontSuspendThreads',        Filter1NoSuspend     );
      IniSetBoolean(fn, 'Filters',         'Filter1DontCallHandlers',          Filter1NoHandlers    );
      IniSetDword  (fn, 'Filters',         'Filter1ShowBox',                   dword(Filter1ShowSetting));
      IniSetStrW   (fn, 'Filters',         'Filter1Assis',                     Filter1Assis         );
      IniSetStrW   (fn, 'Filters',         'Filter2ExceptionClasses',          Filter2Classes       );
      IniSetBoolean(fn, 'Filters',         'Filter2DontCreateBugReport',       Filter2NoBugReport   );
      IniSetBoolean(fn, 'Filters',         'Filter2DontCreateScreenshot',      Filter2NoScreenshot  );
      IniSetBoolean(fn, 'Filters',         'Filter2DontSuspendThreads',        Filter2NoSuspend     );
      IniSetBoolean(fn, 'Filters',         'Filter2DontCallHandlers',          Filter2NoHandlers    );
      IniSetDword  (fn, 'Filters',         'Filter2ShowBox',                   dword(Filter2ShowSetting));
      IniSetStrW   (fn, 'Filters',         'Filter2Assis',                     Filter2Assis         );
      IniSetBoolean(fn, 'Filters',         'GeneralDontCreateBugReport',       GeneralNoBugReport   );
      IniSetBoolean(fn, 'Filters',         'GeneralDontCreateScreenshot',      GeneralNoScreenshot  );
      IniSetBoolean(fn, 'Filters',         'GeneralDontSuspendThreads',        GeneralNoSuspend     );
      IniSetBoolean(fn, 'Filters',         'GeneralDontCallHandlers',          GeneralNoHandlers    );
      IniSetDword  (fn, 'Filters',         'GeneralShowBox',                   dword(GeneralShowSetting));
      IniSetBoolean(fn, 'GeneralSettings', 'ShowExceptionBox',                 GeneralShowSetting <> ssNothing);
      IniSetStrW   (fn, 'Filters',         'GeneralAssis',                     GeneralAssis         );
      for i1 := 0 to high(Assistants) do
        IniSetStrW   (fn, 'Assistants',      'Assistant' + IntToStrExA(i1 + 1),  Assistants[i1]       );
      for i1 := Length(Assistants) to maxInt - 1 do
        if not IniDelVal(fn, 'Assistants', 'Assistant' + IntToStrExA(i1 + 1)) then
          break;
      if Assistants = nil then
        IniSetStrW   (fn, 'Assistants',      'Assistant1',                       ''                   );
      for i1 := 0 to high(Forms) do
        IniSetStrA   (fn, 'Assistants',      'Forms' + IntToStrExA(i1 + 1),      Forms[i1]            );
      for i1 := Length(Forms) to maxInt - 1 do
        if not IniDelVal(fn, 'Assistants', 'Forms' + IntToStrExA(i1 + 1)) then
          break;
      if Forms = nil then
        IniSetStrA   (fn, 'Assistants',      'Forms1',                           ''                   );
      IniDelSection(fn, 'Assistents');
      IniSetStrW   (fn, 'ExceptionBox',    'TitleBar',                         TitleBar             );
      IniSetStrW   (fn, 'ExceptionBox',    'ExceptionMessage',                 ExceptMsg            );
      IniSetStrW   (fn, 'ExceptionBox',    'FrozenMessage',                    FrozenMsg            );
      IniSetStrW   (fn, 'ExceptionBox',    'BitFaultMsg',                      BitFaultMsg          );
      IniSetStrW   (fn, 'ExceptionBox',    'MailBugReportText',                SendBtnCaption       );
      IniSetStrW   (fn, 'ExceptionBox',    'SaveBugReportText',                SaveBtnCaption       );
      IniSetStrW   (fn, 'ExceptionBox',    'PrintBugReportText',               PrintBtnCaption      );
      IniSetStrW   (fn, 'ExceptionBox',    'ShowBugReportText',                ShowBtnCaption       );
      IniSetStrW   (fn, 'ExceptionBox',    'ContinueApplicationText',          ContinueBtnCaption   );
      IniSetStrW   (fn, 'ExceptionBox',    'RestartApplicationText',           RestartBtnCaption    );
      IniSetStrW   (fn, 'ExceptionBox',    'CloseApplicationText',             CloseBtnCaption      );
      IniSetStrW   (fn, 'GeneralSettings', 'OkBtnText',                        OkBtnCaption         );
      IniSetStrW   (fn, 'GeneralSettings', 'DetailsBtnText',                   DetailsBtnCaption    );
      IniSetStrW   (fn, 'GeneralSettings', 'PleaseWaitTitle',                  PleaseWaitTitle      );
      IniSetStrW   (fn, 'GeneralSettings', 'PleaseWaitText',                   PleaseWaitText       );
      IniSetStrW   (fn, 'GeneralSettings', 'BugTrackerTitle',                  BugTrackerTitle      );
      IniSetStrW   (fn, 'GeneralSettings', 'BugTrackerDescr',                  BugTrackerDescr      );
      IniSetStrW   (fn, 'GeneralSettings', 'MailSubject',                      MailSubject          );
      IniSetStrW   (fn, 'GeneralSettings', 'MailBody',                         MailBody             );
      IniSetStrW   (fn, 'GeneralSettings', 'SendBoxTitle',                     SendBoxTitle         );
      IniSetStrW   (fn, 'GeneralSettings', 'PrepareAttachMsg',                 PrepareAttachMsg     );
      IniSetStrW   (fn, 'GeneralSettings', 'MxLookupMsg',                      MxLookupMsg          );
      IniSetStrW   (fn, 'GeneralSettings', 'ConnectMsg',                       ConnectMsg           );
      IniSetStrW   (fn, 'GeneralSettings', 'SendMailMsg',                      SendMailMsg          );
      IniSetStrW   (fn, 'GeneralSettings', 'FieldsMsg',                        FieldsMsg            );
      IniSetStrW   (fn, 'GeneralSettings', 'SendAttachMsg',                    SendAttachMsg        );
      IniSetStrW   (fn, 'GeneralSettings', 'SendFinalizeMsg',                  SendFinalizeMsg      );
      IniSetStrW   (fn, 'GeneralSettings', 'MailFailureMsg',                   SendFailureMsg       );
      IniSetStrW   (fn, 'GeneralSettings', 'VersionVariable',                  VersionVar           );
      WritePrivateProfileStringA(nil, nil, nil, PAnsiChar(fn));
    end;
  unindentLog;
end;

function LoadDefaultSettings(var project: TProject) : boolean;
var hk : HKEY;

  function RegGetBinary(len: dword; const name: UnicodeString; var value) : boolean;
  begin
    result := RegQueryValueExW(hk, PWideChar(name), nil, nil, nil, nil) = 0;
    if result then begin
      result := RegQueryValueExW(hk, PWideChar(name), nil, nil, @value, @len) = 0;
      if result then
        if len = 1 then log(AnsiString(name) + ' = ' + booleanToCharA(boolean(value)))
        else            log(AnsiString(name) + ' = ' + IntToStrExA   (integer(value)));
    end;
  end;

  function RegGetDword(const name: UnicodeString; var value: dword) : boolean;
  begin
    result := RegGetBinary(4, name, value);
  end;

  function RegGetBoolean(const name: UnicodeString; var value: boolean) : boolean;
  begin
    result := RegGetBinary(1, name, value);
  end;

  function RegGetStrW(const name: UnicodeString; var value: UnicodeString) : boolean;
  var c1, c2 : dword;
      p1     : PWideChar;
  begin
    result := false;
    c1 := 0;
    if (RegQueryValueExW(hk, PWideChar(name), nil, nil, nil, @c1) = ERROR_SUCCESS) and (c1 <> 0) then begin
      c1 := c1 * 2;
      p1 := pointer(LocalAlloc(LPTR, c1));
      if RegQueryValueExW(hk, PWideChar(name), nil, @c2, pointer(p1), @c1) = ERROR_SUCCESS then begin
        value := p1;
        result := true;
        log(AnsiString(name) + ' = "' + AnsiString(value) + '"');
      end;
      LocalFree(HLOCAL(p1));
    end;
  end;

  function RegGetStrA(const name: UnicodeString; var value: AnsiString) : boolean;
  var s1 : UnicodeString;
  begin
    result := RegGetStrW(name, s1);
    if result then
      value := AnsiString(s1);
  end;
  
  function RegGetBinStr(const name: UnicodeString; var value: AnsiString) : boolean;
  var len : dword;
  begin
    result := false;
    len := 0;
    if RegQueryValueExW(hk, PWideChar(name), nil, nil, nil, @len) = ERROR_SUCCESS then begin
      SetLength(value, len);
      result := RegQueryValueExW(hk, PWideChar(name), nil, nil, pointer(value), @len) = ERROR_SUCCESS;
    end;
  end;

var c1  : dword;
    b1  : boolean;
    i1  : integer;
    as1 : AnsiString;
    us1 : UnicodeString;
begin
  SetDefaultSettings(project);
  log('LoadDefaultSettings:'); indentLog;
  {$ifdef CodeJak}
    result := RegOpenKeyEx(HKEY_CURRENT_USER, 'Software\iBiSS\CodeJak\madExcept', 0, KEY_QUERY_VALUE, hk) = 0;
  {$else}
    result := RegOpenKeyEx(HKEY_CURRENT_USER, 'Software\madshi\madExcept', 0, KEY_QUERY_VALUE, hk) = 0;
  {$endif}
  if result then
    try
      with project do begin
        result := RegGetBoolean('HandleExceptions',                 Enabled              );
        if result then begin
          RegGetBoolean('LinkInCode',                       LinkInCode           );
          b1 := not minDebugInfoOnly;
          RegGetBoolean('AppendMapFileToBinary',            b1                   );
          minDebugInfoOnly := not b1;
          RegGetBoolean('NoOwnMadExceptSettings',           NoOwnSettings        );
          RegGetBoolean('CheckFileCrc',                     CheckFileCrc         );
          RegGetBoolean('CheckForFrozenMainThread',         CheckForFreeze       );
          RegGetDword  ('FreezeTimeout',                    FreezeTimeout        );
          RegGetBoolean('ReportLeaks',                      ReportLeaks          );
          RegGetBoolean('WindowsLogo',                      WindowsLogo          );
          RegGetBoolean('CrashOnBuffer',                    CrashOnBuffer        );
          RegGetBoolean('CrashOnUnderrun',                  CrashOnUnderrun      );
          RegGetBoolean('AutomaticallySaveBugReport',       AutoSave             );
          RegGetBoolean('AutoSaveBugReportIfNotSent',       AutoSaveIfNotSent    );
          RegGetBoolean('AutomaticallyMailBugReport',       AutoSend             );
          RegGetBoolean('AutoMailProgressBox',              AutoSendPrgrBox      );
          RegGetBoolean('CopyBugReportToClipboard',         AutoClipboard        );
          RegGetBoolean('SuspendAllRunningThreads',         SuspendThreads       );
          RegGetBoolean('ShowPleaseWaitBox',                ShowPleaseWaitBox    );
          RegGetStrW   ('PleaseWaitIcon',                   PleaseWaitIcon       );
          RegGetBoolean('AutomaticallyContinueApplication', AutoContinue         );
          RegGetDword  ('AutomaticallyRestartApplication',  AutoRestart          );
          RegGetDword  ('AutomaticallyCloseApplication',    AutoClose            );
          RegGetBoolean('ShowButtonMailBugReport',          SendBtnVisible       );
          RegGetBoolean('ShowButtonSaveBugReport',          SaveBtnVisible       );
          RegGetBoolean('ShowButtonPrintBugReport',         PrintBtnVisible      );
          RegGetBoolean('ShowButtonShowBugReport',          ShowBtnVisible       );
          RegGetBoolean('ShowButtonContinueApplication',    ContinueBtnVisible   );
          RegGetBoolean('ShowButtonRestartApplication',     RestartBtnVisible    );
          RegGetBoolean('ShowButtonCloseApplication',       CloseBtnVisible      );
          RegGetStrW   ('IconButtonSendBugReport',          SendBtnIcon          );
          RegGetStrW   ('IconButtonSaveBugReport',          SaveBtnIcon          );
          RegGetStrW   ('IconButtonPrintBugReport',         PrintBtnIcon         );
          RegGetStrW   ('IconButtonShowBugReport',          ShowBtnIcon          );
          RegGetStrW   ('IconButtonContinueApplication',    ContinueBtnIcon      );
          RegGetStrW   ('IconButtonCantContinueApplication',CantContinueBtnIcon  );
          RegGetStrW   ('IconButtonRestartApplication',     RestartBtnIcon       );
          RegGetStrW   ('IconButtonCloseApplication',       CloseBtnIcon         );
          c1 := dword(FocusedButton);
          RegGetDword  ('FocusedButton',                    c1                   );
          FocusedButton := TMEButton(c1);
          if not RegGetStrW   ('SendAssistant',                    SendAssistant        ) then
                 RegGetStrW   ('SendAssistent',                    SendAssistant        );
          if not RegGetStrW   ('SaveAssistant',                    SaveAssistant        ) then
                 RegGetStrW   ('SaveAssistent',                    SaveAssistant        );
          if not RegGetStrW   ('PrintAssistant',                   PrintAssistant       ) then
                 RegGetStrW   ('PrintAssistent',                   PrintAssistant       );
          RegGetBoolean('AutomaticallyShowBugReport',       AutoShowBugReport    );
          RegGetBoolean('NoOwnerDrawButtons',               NoOwnerDrawButtons   );
          RegGetStrW   ('BigExceptionIcon',                 BigIcon              );
          RegGetBoolean('SendInBackground',                 SendInBackground     );
          RegGetDword  ('SendHelper',                       SendHelper           );
          RegGetStrW   ('Send32Icon',                       Send32Icon           );
          RegGetBoolean('UploadViaHttp',                    UploadViaHttp        );
          RegGetStrA   ('HttpServer',                       HttpServer           );
          RegGetBoolean('HttpSsl',                          HttpSsl              );
          RegGetDword  ('HttpPort',                         HttpPort             );
          if (HttpSsl and (HttpPort = 443)) or ((not HttpSsl) and (HttpPort = 80)) then
            HttpPort := 0;
          RegGetStrW   ('HttpAccount',                      HttpAccount          );
          RegGetStrW   ('HttpPassword',                     HttpPassword         );
          RegGetBoolean('UploadToFogBugz',                  UploadToFogBugz      );
          RegGetBoolean('UploadToBugZilla',                 UploadToBugZilla     );
          RegGetBoolean('UploadToMantis',                   UploadToMantis       );
          RegGetStrW   ('BugTrackerAccount',                BugTrackerAccount    );
          RegGetStrW   ('BugTrackerPassword',               BugTrackerPassword   );
          RegGetStrW   ('BugTrackerProject',                BugTrackerProject    );
          RegGetStrW   ('BugTrackerArea',                   BugTrackerArea       );
          RegGetStrW   ('BugTrackerAssignTo',               BugTrackerAssignTo   );
          RegGetBoolean('MailAsSmtpServer',                 MailAsSmtpServer     );
          RegGetBoolean('MailAsSmtpClient',                 MailAsSmtpClient     );
          RegGetStrA   ('SmtpServer',                       SmtpServer           );
          RegGetBoolean('SmtpSsl',                          SmtpSsl              );
          RegGetBoolean('SmtpTls',                          SmtpTls              );
          RegGetDword  ('SmtpPort',                         SmtpPort             );
          if (SmtpSsl and (SmtpPort = 465)) or (SmtpTls and (SmtpPort = 587)) or ((not SmtpSsl) and (not SmtpTls) and (SmtpPort = 25)) then
            SmtpPort := 0;
          RegGetStrW   ('SmtpAccount',                      SmtpAccount          );
          RegGetStrW   ('SmtpPassword',                     SmtpPassword         );
          RegGetBoolean('MailViaMapi',                      MailViaMapi          );
          RegGetBoolean('MailViaMailto',                    MailViaMailto        );
          RegGetStrW   ('MailAddress',                      MailAddr             );
          RegGetBoolean('AttachBugReport',                  AttachBugReport      );
          RegGetBoolean('AttachBugReportFile',              AttachBugReportFile  );
          RegGetBoolean('DeleteBugReportFile',              DeleteBugReportFile  );
          RegGetStrW   ('BugReportSendAs',                  BugReportSendAs      );
          RegGetStrW   ('BugReportZip',                     BugReportZip         );
          RegGetDword  ('ScreenShotDepth',                  dword(ScreenShotDepth));
          RegGetBoolean('ScreenShotAppOnly',                ScreenShotAppOnly    );
          RegGetStrW   ('ScreenShotSendAs',                 ScreenShotSendAs     );
          RegGetStrW   ('ScreenShotZip',                    ScreenShotZip        );
          RegGetStrW   ('AdditionalAttachments',            AdditionalAttachs    );
          RegGetStrW   ('BugReportFile',                    BugReportFile        );
          RegGetBoolean('AppendBugReports',                 AppendBugReports     );
          c1 := BugReportFileSize;
          BugReportFileSize := high(dword);
          RegGetDword  ('BugReportFileSize',                BugReportFileSize    );
          b1 := BugReportFileSize = high(dword);
          if b1 then begin
            BugReportFileSize := c1;
            if ord(FocusedButton) >= 2 then
              FocusedButton := TMEButton(ord(FocusedButton) + 1);
          end;
          RegGetBoolean('DontSaveDuplicateExceptions',      NoDupExcepts         );
          RegGetBoolean('DontSaveDuplicateFreezings',       NoDupFreezes         );
          c1 := dword(DupExceptDef);
          RegGetDword  ('DuplicateExceptionDefinition',     c1                   );
          DupExceptDef := TMEDupDef(c1);
          c1 := dword(DupFreezeDef);
          RegGetDword  ('DuplicateFreezeDefinition',        c1                   );
          DupFreezeDef := TMEDupDef(c1);
          RegGetBoolean('ListThreads',                      ListThreads          );
          RegGetBoolean('ShowCpuRegisters',                 ShowCpuRegisters     );
          RegGetBoolean('ShowStackDump',                    ShowStackDump        );
          RegGetBoolean('Disassembly',                      ShowDisAsm           );
          RegGetBoolean('HideUglyItems',                    HideUglyItems        );
          RegGetBoolean('ShowRelativeAddrs',                ShowRelativeAddrs    );
          RegGetBoolean('ShowRelativeLines',                ShowRelativeLines    );
          RegGetBoolean('FormatDisassembly',                FormatDisassembly    );
          RegGetDword  ('LimitDisassembly',                 dword(LimitDisassembly));
          RegGetStrW   ('EnabledPlugins',                   EnabledPlugins       );
          if RegGetBoolean('ListModules',                      b1                   ) and b1 and
             (not SubTextExistsW(EnabledPlugins, 'modules')) then
            if EnabledPlugins = '' then
                 EnabledPlugins := 'modules'
            else EnabledPlugins := EnabledPlugins + '|modules';
          if RegGetBoolean('ListHardware',                     b1                   ) and b1 and
             (not SubTextExistsW(EnabledPlugins, 'hardware')) then
            if EnabledPlugins = '' then
                 EnabledPlugins := 'hardware'
            else EnabledPlugins := EnabledPlugins + '|hardware';
          RegGetStrW   ('Filter1ExceptionClasses',          Filter1Classes       );
          RegGetBoolean('Filter1DontCreateBugReport',       Filter1NoBugReport   );
          RegGetBoolean('Filter1DontCreateScreenshot',      Filter1NoScreenshot  );
          RegGetBoolean('Filter1DontSuspendThreads',        Filter1NoSuspend     );
          RegGetBoolean('Filter1DontCallHandlers',          Filter1NoHandlers    );
          c1 := ord(Filter1ShowSetting);
          RegGetDword  ('Filter1ShowBox',                   c1                   );
          Filter1ShowSetting := TMEShowSetting(c1);
          RegGetStrW   ('Filter1Assis',                     Filter1Assis         );
          RegGetStrW   ('Filter2ExceptionClasses',          Filter2Classes       );
          RegGetBoolean('Filter2DontCreateBugReport',       Filter2NoBugReport   );
          RegGetBoolean('Filter2DontCreateScreenshot',      Filter2NoScreenshot  );
          RegGetBoolean('Filter2DontSuspendThreads',        Filter2NoSuspend     );
          RegGetBoolean('Filter2DontCallHandlers',          Filter2NoHandlers    );
          c1 := ord(Filter2ShowSetting);
          RegGetDword  ('Filter2ShowBox',                   c1                   );
          Filter2ShowSetting := TMEShowSetting(c1);
          RegGetStrW   ('Filter2Assis',                     Filter2Assis         );
          RegGetBoolean('GeneralDontCreateBugReport',       GeneralNoBugReport   );
          RegGetBoolean('GeneralDontCreateScreenshot',      GeneralNoScreenshot  );
          RegGetBoolean('GeneralDontSuspendThreads',        GeneralNoSuspend     );
          RegGetBoolean('GeneralDontCallHandlers',          GeneralNoHandlers    );
          if RegGetBoolean('ShowExceptionBox',                 b1                   ) then
            if b1 then
                 GeneralShowSetting := ssFullBox
            else GeneralShowSetting := ssNothing;
          c1 := ord(GeneralShowSetting);
          RegGetDword  ('GeneralShowBox',                   c1                   );
          GeneralShowSetting := TMEShowSetting(c1);
          RegGetStrW   ('GeneralAssis',                     GeneralAssis         );
          if RegGetStrW('Assistant1', us1) then begin
            Assistants := nil;
            i1 := 0;
            while true do begin
              us1 := '';
              RegGetStrW   ('Assistant' + IntToStrExW(i1 + 1),  us1                  );
              if us1 = '' then
                break;
              SetLength(Assistants, i1 + 1);
              Assistants[i1] := us1;
              inc(i1);
            end;
          end else
            if RegGetStrW('Assistent1', us1) then begin
              Assistants := nil;
              i1 := 0;
              while true do begin
                us1 := '';
                RegGetStrW   ('Assistent' + IntToStrExW(i1 + 1),  us1                  );
                if us1 = '' then
                  break;
                SetLength(Assistants, i1 + 1);
                Assistants[i1] := us1;
                inc(i1);
              end;
            end;
          if RegGetBinStr('Forms1', as1) then begin
            Forms := nil;
            i1 := 0;
            while true do begin
              as1 := '';
              RegGetBinStr ('Forms' + IntToStrExW(i1 + 1),      as1                  );
              if as1 = '' then
                break;
              SetLength(Forms, i1 + 1);
              Forms[i1] := as1;
              inc(i1);
            end;
          end;
          RegGetStrW   ('TitleBar',                         TitleBar             );
          RegGetStrW   ('ExceptionMessage',                 ExceptMsg            );
          RegGetStrW   ('FrozenMessage',                    FrozenMsg            );
          RegGetStrW   ('BitFaultMsg',                      BitFaultMsg          );
          RegGetStrW   ('MailBugReportText',                SendBtnCaption       );
          RegGetStrW   ('SaveBugReportText',                SaveBtnCaption       );
          RegGetStrW   ('PrintBugReportText',               PrintBtnCaption      );
          RegGetStrW   ('ShowBugReportText',                ShowBtnCaption       );
          RegGetStrW   ('ContinueApplicationText',          ContinueBtnCaption   );
          RegGetStrW   ('RestartApplicationText',           RestartBtnCaption    );
          RegGetStrW   ('CloseApplicationText',             CloseBtnCaption      );
          RegGetStrW   ('OkBtnText',                        OkBtnCaption         );
          RegGetStrW   ('DetailsBtnText',                   DetailsBtnCaption    );
          RegGetStrW   ('PleaseWaitTitle',                  PleaseWaitTitle      );
          RegGetStrW   ('PleaseWaitText',                   PleaseWaitText       );
          RegGetStrW   ('BugTrackerTitle',                  BugTrackerTitle      );
          RegGetStrW   ('BugTrackerDescr',                  BugTrackerDescr      );
          RegGetStrW   ('MailSubject',                      MailSubject          );
          RegGetStrW   ('MailBody',                         MailBody             );
          RegGetStrW   ('SendBoxTitle',                     SendBoxTitle         );
          RegGetStrW   ('PrepareAttachMsg',                 PrepareAttachMsg     );
          RegGetStrW   ('MxLookupMsg',                      MxLookupMsg          );
          RegGetStrW   ('ConnectMsg',                       ConnectMsg           );
          RegGetStrW   ('SendMailMsg',                      SendMailMsg          );
          RegGetStrW   ('FieldsMsg',                        FieldsMsg            );
          RegGetStrW   ('SendAttachMsg',                    SendAttachMsg        );
          RegGetStrW   ('SendFinalizeMsg',                  SendFinalizeMsg      );
          RegGetStrW   ('MailFailureMsg',                   SendFailureMsg       );
          RegGetStrW   ('VersionVariable',                  VersionVar           );
        end;
      end;
    finally RegCloseKey(hk) end;
  if project.MinDebugInfoOnly then begin
    project.ShowRelativeAddrs := true;
    project.HideUglyItems     := false;
  end;
  unindentLog;
end;

procedure SaveDefaultSettings(const project: TProject);
var hk : HKEY;

  procedure RegSetBin(len: dword; const name: UnicodeString; const value);
  var typ : dword;
  begin
    if len <> 4 then typ := REG_BINARY
    else             typ := REG_DWORD;
    RegSetValueExW(hk, PWideChar(name), 0, typ, @value, len);
    case len of
      1  : log(AnsiString(name) + ' := ' + booleanToCharA(boolean(value)));
      4  : log(AnsiString(name) + ' := ' + IntToStrExA(integer(value)));
      else log(AnsiString(name) + ' := <' + IntToStrExA(len) + ' bytes of binary data>');
    end;
  end;

  procedure RegSetDword(const name: UnicodeString; const value: dword);
  begin
    RegSetBin(4, name, value);
  end;

  procedure RegSetBoolean(const name: UnicodeString; const value: boolean);
  begin
    RegSetBin(1, name, value);
  end;

  procedure RegSetStrW(const name, value: UnicodeString);
  begin
    RegSetValueExW(hk, PWideChar(name), 0, REG_SZ, PWideChar(value), Length(value) * 2 + 2);
    log(AnsiString(name) + ' := "' + AnsiString(value) + '"');
  end;

  procedure RegSetStrA(const name: UnicodeString; const value: AnsiString);
  begin
    RegSetStrW(name, UnicodeString(value));
  end;

  function RegDelVal(const name: UnicodeString) : boolean;
  begin
    result := RegDeleteValueW(hk, PWideChar(name)) = 0;
    log('del ' + AnsiString(name) + ' -> ' + booleanToCharA(result));
  end;

var c1 : dword;
    i1 : integer;
begin
  log('SaveDefaultSettings'); indentLog;
  {$ifdef CodeJak}
    c1 := RegCreateKeyEx(HKEY_CURRENT_USER, 'Software\iBiSS\CodeJak\madExcept', 0, nil, 0, KEY_ALL_ACCESS, nil, hk, @c1);
  {$else}
    c1 := RegCreateKeyEx(HKEY_CURRENT_USER, 'Software\madshi\madExcept', 0, nil, 0, KEY_ALL_ACCESS, nil, hk, @c1);
  {$endif}
  if c1 = 0 then
    try
      with project do begin
        RegSetBoolean('HandleExceptions',                 Enabled              );
        RegSetBoolean('LinkInCode',                       LinkInCode           );
        RegSetBoolean('AppendMapFileToBinary',            not MinDebugInfoOnly );
        RegSetBoolean('NoOwnMadExceptSettings',           NoOwnSettings        );
        RegSetBoolean('CheckFileCrc',                     CheckFileCrc         );
        RegSetBoolean('CheckForFrozenMainThread',         CheckForFreeze       );
        RegSetDword  ('FreezeTimeout',                    FreezeTimeout        );
        RegSetBoolean('ReportLeaks',                      ReportLeaks          );
        RegSetBoolean('WindowsLogo',                      WindowsLogo          );
        RegSetBoolean('CrashOnBuffer',                    CrashOnBuffer        );
        RegSetBoolean('CrashOnUnderrun',                  CrashOnUnderrun      );
        RegSetBoolean('AutomaticallySaveBugReport',       AutoSave             );
        RegSetBoolean('AutoSaveBugReportIfNotSent',       AutoSaveIfNotSent    );
        RegSetBoolean('AutomaticallyMailBugReport',       AutoSend             );
        RegSetBoolean('AutoMailProgressBox',              AutoSendPrgrBox      );
        RegSetBoolean('CopyBugReportToClipboard',         AutoClipboard        );
        RegSetBoolean('SuspendAllRunningThreads',         SuspendThreads       );
        RegSetBoolean('ShowPleaseWaitBox',                ShowPleaseWaitBox    );
        RegSetStrW   ('PleaseWaitIcon',                   PleaseWaitIcon       );
        RegSetBoolean('AutomaticallyContinueApplication', AutoContinue         );
        RegSetDword  ('AutomaticallyRestartApplication',  AutoRestart          );
        RegSetDword  ('AutomaticallyCloseApplication',    AutoClose            );
        RegSetBoolean('ShowButtonMailBugReport',          SendBtnVisible       );
        RegSetBoolean('ShowButtonSaveBugReport',          SaveBtnVisible       );
        RegSetBoolean('ShowButtonPrintBugReport',         PrintBtnVisible      );
        RegSetBoolean('ShowButtonShowBugReport',          ShowBtnVisible       );
        RegSetBoolean('ShowButtonContinueApplication',    ContinueBtnVisible   );
        RegSetBoolean('ShowButtonRestartApplication',     RestartBtnVisible    );
        RegSetBoolean('ShowButtonCloseApplication',       CloseBtnVisible      );
        RegSetStrW   ('IconButtonSendBugReport',          SendBtnIcon          );
        RegSetStrW   ('IconButtonSaveBugReport',          SaveBtnIcon          );
        RegSetStrW   ('IconButtonPrintBugReport',         PrintBtnIcon         );
        RegSetStrW   ('IconButtonShowBugReport',          ShowBtnIcon          );
        RegSetStrW   ('IconButtonContinueApplication',    ContinueBtnIcon      );
        RegSetStrW   ('IconButtonCantContinueApplication',CantContinueBtnIcon  );
        RegSetStrW   ('IconButtonRestartApplication',     RestartBtnIcon       );
        RegSetStrW   ('IconButtonCloseApplication',       CloseBtnIcon         );
        RegSetDword  ('FocusedButton',                    dword(FocusedButton) );
        RegSetStrW   ('SendAssistant',                    SendAssistant        );
        RegSetStrW   ('SaveAssistant',                    SaveAssistant        );
        RegSetStrW   ('PrintAssistant',                   PrintAssistant       );
        RegDelVal    ('SendAssistent');
        RegDelVal    ('SaveAssistent');
        RegDelVal    ('PrintAssistent');
        RegSetBoolean('AutomaticallyShowBugReport',       AutoShowBugReport    );
        RegSetBoolean('NoOwnerDrawButtons',               NoOwnerDrawButtons   );
        RegSetStrW   ('BigExceptionIcon',                 BigIcon              );
        RegSetBoolean('SendInBackground',                 SendInBackground     );
        RegSetDword  ('SendHelper',                       SendHelper           );
        RegSetStrW   ('Send32Icon',                       Send32Icon           );
        RegSetBoolean('UploadViaHttp',                    UploadViaHttp        );
        RegSetStrA   ('HttpServer',                       HttpServer           );
        RegSetBoolean('HttpSsl',                          HttpSsl              );
        RegSetDword  ('HttpPort',                         HttpPort             );
        RegSetStrW   ('HttpAccount',                      HttpAccount          );
        RegSetStrW   ('HttpPassword',                     HttpPassword         );
        RegSetBoolean('UploadToFogBugz',                  UploadToFogBugz      );
        RegSetBoolean('UploadToBugZilla',                 UploadToBugZilla     );
        RegSetBoolean('UploadToMantis',                   UploadToMantis       );
        RegSetStrW   ('BugTrackerAccount',                BugTrackerAccount    );
        RegSetStrW   ('BugTrackerPassword',               BugTrackerPassword   );
        RegSetStrW   ('BugTrackerProject',                BugTrackerProject    );
        RegSetStrW   ('BugTrackerArea',                   BugTrackerArea       );
        RegSetStrW   ('BugTrackerAssignTo',               BugTrackerAssignTo   );
        RegSetBoolean('MailAsSmtpServer',                 MailAsSmtpServer     );
        RegSetBoolean('MailAsSmtpClient',                 MailAsSmtpClient     );
        RegSetStrA   ('SmtpServer',                       SmtpServer           );
        RegSetBoolean('SmtpSsl',                          SmtpSsl              );
        RegSetBoolean('SmtpTls',                          SmtpTls              );
        RegSetDword  ('SmtpPort',                         SmtpPort             );
        RegSetStrW   ('SmtpAccount',                      SmtpAccount          );
        RegSetStrW   ('SmtpPassword',                     SmtpPassword         );
        RegSetBoolean('MailViaMapi',                      MailViaMapi          );
        RegSetBoolean('MailViaMailto',                    MailViaMailto        );
        RegSetStrW   ('MailAddress',                      MailAddr             );
        RegSetBoolean('AttachBugReport',                  AttachBugReport      );
        RegSetBoolean('AttachBugReportFile',              AttachBugReportFile  );
        RegSetBoolean('DeleteBugReportFile',              DeleteBugReportFile  );
        RegSetStrW   ('BugReportSendAs',                  BugReportSendAs      );
        RegSetStrW   ('BugReportZip',                     BugReportZip         );
        RegSetDword  ('ScreenShotDepth',                  dword(ScreenShotDepth));
        RegSetBoolean('ScreenShotAppOnly',                ScreenShotAppOnly    );
        RegSetStrW   ('ScreenShotSendAs',                 ScreenShotSendAs     );
        RegSetStrW   ('ScreenShotZip',                    ScreenShotZip        );
        RegSetStrW   ('AdditionalAttachments',            AdditionalAttachs    );
        RegSetStrW   ('BugReportFile',                    BugReportFile        );
        RegSetBoolean('AppendBugReports',                 AppendBugReports     );
        RegSetDword  ('BugReportFileSize',                BugReportFileSize    );
        RegSetBoolean('DontSaveDuplicateExceptions',      NoDupExcepts         );
        RegSetBoolean('DontSaveDuplicateFreezings',       NoDupFreezes         );
        RegSetDword  ('DuplicateExceptionDefinition',     dword(DupExceptDef)  );
        RegSetDword  ('DuplicateFreezeDefinition',        dword(DupFreezeDef)  );
        RegSetBoolean('ListThreads',                      ListThreads          );
        RegSetBoolean('ListModules',                      SubTextExistsW(EnabledPlugins, 'modules' ));
        RegSetBoolean('ListHardware',                     SubTextExistsW(EnabledPlugins, 'hardware'));
        RegSetBoolean('ShowCpuRegisters',                 ShowCpuRegisters     );
        RegSetBoolean('ShowStackDump',                    ShowStackDump        );
        RegSetBoolean('Disassembly',                      ShowDisAsm           );
        RegSetBoolean('HideUglyItems',                    HideUglyItems        );
        RegSetBoolean('ShowRelativeAddrs',                ShowRelativeAddrs    );
        RegSetBoolean('ShowRelativeLines',                ShowRelativeLines    );
        RegSetBoolean('FormatDisassembly',                FormatDisassembly    );
        RegSetDword  ('LimitDisassembly',                 dword(LimitDisassembly));
        RegSetStrW   ('EnabledPlugins',                   EnabledPlugins       );
        RegSetStrW   ('Filter1ExceptionClasses',          Filter1Classes       );
        RegSetBoolean('Filter1DontCreateBugReport',       Filter1NoBugReport   );
        RegSetBoolean('Filter1DontCreateScreenshot',      Filter1NoScreenshot  );
        RegSetBoolean('Filter1DontSuspendThreads',        Filter1NoSuspend     );
        RegSetBoolean('Filter1DontCallHandlers',          Filter1NoHandlers    );
        RegSetDword  ('Filter1ShowBox',                   dword(Filter1ShowSetting));
        RegSetStrW   ('Filter1Assis',                     Filter1Assis         );
        RegSetStrW   ('Filter2ExceptionClasses',          Filter2Classes       );
        RegSetBoolean('Filter2DontCreateBugReport',       Filter2NoBugReport   );
        RegSetBoolean('Filter2DontCreateScreenshot',      Filter2NoScreenshot  );
        RegSetBoolean('Filter2DontSuspendThreads',        Filter2NoSuspend     );
        RegSetBoolean('Filter2DontCallHandlers',          Filter2NoHandlers    );
        RegSetDword  ('Filter2ShowBox',                   dword(Filter2ShowSetting));
        RegSetStrW   ('Filter2Assis',                     Filter2Assis         );
        RegSetBoolean('GeneralDontCreateBugReport',       GeneralNoBugReport   );
        RegSetBoolean('GeneralDontCreateScreenshot',      GeneralNoScreenshot  );
        RegSetBoolean('GeneralDontSuspendThreads',        GeneralNoSuspend     );
        RegSetBoolean('GeneralDontCallHandlers',          GeneralNoHandlers    );
        RegSetDword  ('GeneralShowBox',                   dword(GeneralShowSetting));
        RegSetBoolean('ShowExceptionBox',                 GeneralShowSetting <> ssNothing);
        RegSetStrW   ('GeneralAssis',                     GeneralAssis         );
        for i1 := 0 to high(Assistants) do
          RegSetStrW   ('Assistant' + IntToStrExW(i1 + 1),  Assistants[i1]       );
        for i1 := Length(Assistants) to maxInt - 1 do
          if not RegDelVal('Assistant' + IntToStrExW(i1 + 1)) then
            break;
        if Assistants = nil then
          RegSetStrW   ('Assistant1',                       ''                   );
        for i1 := 1 to maxInt do
          if not RegDelVal('Assistent' + IntToStrExW(i1)) then
            break;
        for i1 := 0 to high(Forms) do
          RegSetBin    (Length(Forms[i1]), 'Forms' + IntToStrExW(i1 + 1), Forms[i1][1]);
        for i1 := Length(Forms) to maxInt - 1 do
          if not RegDelVal('Forms' + IntToStrExW(i1 + 1)) then
            break;
        RegSetStrW   ('TitleBar',                         TitleBar             );
        RegSetStrW   ('ExceptionMessage',                 ExceptMsg            );
        RegSetStrW   ('FrozenMessage',                    FrozenMsg            );
        RegSetStrW   ('BitFaultMsg',                      BitFaultMsg          );
        RegSetStrW   ('MailBugReportText',                SendBtnCaption       );
        RegSetStrW   ('SaveBugReportText',                SaveBtnCaption       );
        RegSetStrW   ('PrintBugReportText',               PrintBtnCaption      );
        RegSetStrW   ('ShowBugReportText',                ShowBtnCaption       );
        RegSetStrW   ('ContinueApplicationText',          ContinueBtnCaption   );
        RegSetStrW   ('RestartApplicationText',           RestartBtnCaption    );
        RegSetStrW   ('CloseApplicationText',             CloseBtnCaption      );
        RegSetStrW   ('OkBtnText',                        OkBtnCaption         );
        RegSetStrW   ('DetailsBtnText',                   DetailsBtnCaption    );
        RegSetStrW   ('PleaseWaitTitle',                  PleaseWaitTitle      );
        RegSetStrW   ('PleaseWaitText',                   PleaseWaitText       );
        RegSetStrW   ('BugTrackerTitle',                  BugTrackerTitle      );
        RegSetStrW   ('BugTrackerDescr',                  BugTrackerDescr      );
        RegSetStrW   ('MailSubject',                      MailSubject          );
        RegSetStrW   ('MailBody',                         MailBody             );
        RegSetStrW   ('SendBoxTitle',                     SendBoxTitle         );
        RegSetStrW   ('PrepareAttachMsg',                 PrepareAttachMsg     );
        RegSetStrW   ('MxLookupMsg',                      MxLookupMsg          );
        RegSetStrW   ('ConnectMsg',                       ConnectMsg           );
        RegSetStrW   ('SendMailMsg',                      SendMailMsg          );
        RegSetStrW   ('FieldsMsg',                        FieldsMsg            );
        RegSetStrW   ('SendAttachMsg',                    SendAttachMsg        );
        RegSetStrW   ('SendFinalizeMsg',                  SendFinalizeMsg      );
        RegSetStrW   ('MailFailureMsg',                   SendFailureMsg       );
        RegSetStrW   ('VersionVariable',                  VersionVar           );
      end;
    finally RegCloseKey(hk) end;
  unindentLog;
end;

// ***************************************************************

function GetProcInfo(proc: pointer; var unitName, procName: UnicodeString) : boolean;
var i1     : integer;
    module : HMODULE;
    s1     : UnicodeString;
    c1, c2 : THandle;
    pc1    : PAnsiChar;
    as1    : AnsiString;
begin
  result := false;
  if FindModuleW(proc, module, s1) then begin
    s1 := GetImageProcNameW(module, proc, true);
    unitName := SubStrW(s1, 1, '.');
    procName := SubStrW(s1, 2, '.');
    result := (unitName <> '') and (procName <> '');
    if result then begin
      c1 := FindResource(module, 'PACKAGEINFO', RT_RCDATA);
      if c1 <> 0 then begin
        c2 := LoadResource(module, c1);
        if c2 <> 0 then begin
          pc1 := LockResource(c2);
          i1 := PosPChar(PAnsiChar(AnsiString(unitName)), pc1, Length(AnsiString(unitName)), SizeOfResource(module, c1), true);
          if i1 >= 0 then begin
            SetLength(as1, Length(AnsiString(unitName)));
            Move(pc1[i1], as1[1], Length(as1));
            unitName := UnicodeString(as1);
          end;
          UnlockResource(c2);
          FreeResource(c2);
        end;
      end;
    end;
  end;
end;

// ***************************************************************

function PatchBinary(var project: TProject; const binary, root: UnicodeString; map: UnicodeString;
                     compileSucceeded: boolean; var infos: UnicodeString;
                     mayStartTool, checkIncompleteRtl, restoreFileTime: boolean) : integer;

  procedure info(const info: UnicodeString);
  begin
    log('Info: ' + AnsiString(info));
    infos := infos + '|i' + info;
  end;

  procedure warning(const warning: UnicodeString);
  begin
    log('Warning: ' + AnsiString(warning));
    infos := infos + '|w' + warning;
  end;

  function VirtualToRaw(nh: PImageNtHeaders32; virt: dword) : dword;
  type TImageSectionHeaderArray = packed array [0..9999] of TImageSectionHeader;
  var i1  : integer;
      ish : ^TImageSectionHeaderArray;
  begin
    result := virt;
    if nh.OptionalHeader.Magic = IMAGE_NT_OPTIONAL_HDR64_MAGIC then
         NativeUInt(ish) := NativeUInt(@nh.OptionalHeader) + sizeOf(TImageOptionalHeader64)
    else NativeUInt(ish) := NativeUInt(@nh.OptionalHeader) + sizeOf(TImageOptionalHeader32);
    for i1 := 0 to nh.FileHeader.NumberOfSections - 1 do
      if (virt >= ish[i1].VirtualAddress) and
         ((i1 = nh.FileHeader.NumberOfSections - 1) or (virt < ish[i1 + 1].VirtualAddress)) then begin
        result := virt - ish[i1].VirtualAddress + ish[i1].PointerToRawData;
        break;
      end;
  end;

  function VirtualFindModule(nh: PImageNtHeaders32; buf: pointer; module: AnsiString) : boolean;
  var id  : ^TImageImportDirectory;
      eis : dword;  // end of import section
  begin
    result := false;
    if nh <> nil then begin
      if nh.OptionalHeader.Magic = IMAGE_NT_OPTIONAL_HDR64_MAGIC then begin
        with PImageOptionalHeader64(@nh.OptionalHeader).DataDirectory[IMAGE_DIRECTORY_ENTRY_IMPORT] do begin
          id := pointer(NativeUInt(buf) + VirtualToRaw(nh, VirtualAddress));
          eis := VirtualAddress + Size;
        end;
      end else
        with nh.OptionalHeader.DataDirectory[IMAGE_DIRECTORY_ENTRY_IMPORT] do begin
          id := pointer(NativeUInt(buf) + VirtualToRaw(nh, VirtualAddress));
          eis := VirtualAddress + Size;
        end;
      if id <> nil then
        while id.Name_ <> 0 do begin
          if id.ThunkArray > eis then
            break;
          if StrMatchA(PAnsiChar(NativeUInt(buf) + VirtualToRaw(nh, id.Name_)), module) then begin
            result := true;
            break;
          end;
          inc(id);
        end;
    end;
  end;

  function VirtualGetImportEntry(nh: PImageNtHeaders32; buf: pointer; const module, proc: AnsiString) : dword;
  var pimp : ^TImageImportDirectory;
      pc1  : PAnsiChar;
      pdw  : ^dword;
      c1   : dword;
  begin
    result := 0;
    if nh.OptionalHeader.Magic = IMAGE_NT_OPTIONAL_HDR64_MAGIC then
         NativeUInt(pimp) := NativeUInt(buf) + PImageOptionalHeader64(@nh.OptionalHeader).DataDirectory[IMAGE_DIRECTORY_ENTRY_IMPORT].VirtualAddress
    else NativeUInt(pimp) := NativeUInt(buf) +                         nh.OptionalHeader .DataDirectory[IMAGE_DIRECTORY_ENTRY_IMPORT].VirtualAddress;
    while (pimp <> nil) and (pimp^.Name_ <> 0) do begin
      NativeUInt(pc1) := NativeUInt(pimp) + VirtualToRaw(nh, pimp.Name_);
      if ((module = '') or IsTextEqualA(pc1, module)) and (pimp.ThunkArray <> 0) then begin
        NativeUInt(pdw) := NativeUInt(buf) + VirtualToRaw(nh, pimp.ThunkArray);
        c1 := 0;
        while pdw^ <> 0 do begin
          if pdw^ and $80000000 = 0 then begin
            NativeUInt(pc1) := NativeUInt(buf) + VirtualToRaw(nh, pdw^) + 2;
            if IsTextEqualA(pc1, proc) then begin
              result := pimp^.ThunkArray + c1 * 4;
              exit;
            end;
          end;
          inc(pdw);
          inc(c1);
        end;
      end;
      inc(pimp);
    end;
  end;

  procedure logMapEntry(var address; const name: AnsiString);
  begin
    if NativeUInt(address) <> 0 then
         log(name + ': ' + IntToHexExA(NativeUInt(address), 8))
    else log(name + ' not found');
  end;

  function AdjustIcon(const root, name_: UnicodeString; handle, size: dword; icon: UnicodeString) : boolean;

    function GetResIcon(const bmp: UnicodeString) : AnsiString;
    var c1, c2 : THandle;
    begin
      result := '';
      c1 := FindResourceW(HInstance, PWideChar(UpStrW(bmp)), pointer(RT_BITMAP));
      if (c1 <> 0) and (SizeOfResource(HInstance, c1) = 40 + size * size * 4) then begin
        c2 := LoadResource(HInstance, c1);
        if c2 <> 0 then begin
          SetString(result, PAnsiChar(LockResource(c2)), 40 + size * size * 4);
          UnlockResource(c2);
          FreeResource(c2);
        end;
      end;
    end;

  var name    : UnicodeString;
      icofile : UnicodeString;
      bmpfile : UnicodeString;
      s1      : AnsiString;
      b1      : boolean;
      i1      : integer;
      pbih    : PBitmapInfoHeader;
  begin
    name    := 'MEI' + UpStrW(name_);
    icofile := root + name + '.ICO';
    bmpfile := root + name + '.BMP';
    result := (GetFileAttributesW(PWideChar(icofile)) <> INVALID_FILE_ATTRIBUTES) or
              (GetFileAttributesW(PWideChar(bmpfile)) <> INVALID_FILE_ATTRIBUTES) or
              (icon <> '-');
    if result and (handle > 0) then begin
      if icon <> '-' then begin
        if icon = '' then
          icon := name_ + '1';
        if dword(Length(icon)) * 2 < 40 + size * size * 4 - 2 then begin
          s1 := GetResIcon(icon);
          if s1 <> '' then
            //info('resource "mei' + name_ + '" set to default icon "' + s1 + '"')
          else
            warning('Default icon "' + icon + '" not found.');
        end else begin
          SetString(s1, PAnsiChar(pointer(icon)), 40 + size * size * 4);
          //info('resource "mei' + name_ + '" set to custom icon');
        end;
        if icon <> '' then
          UpdateResourceW(handle, PWideChar(RT_BITMAP), PWideChar(name), 0, pointer(s1), 40 + size * size * 4);
      end else
        if GetFileAttributesW(PWideChar(icofile)) <> INVALID_FILE_ATTRIBUTES then begin
          s1 := LoadStrFromFile(icofile);
          if s1 <> '' then begin
            b1 := false;
            with TPIcoHeader(s1)^ do
              for i1 := 0 to itemCount - 1 do
                with items[i1] do
                  if (width = size) and ((height = size) or (height = size * 2)) then begin
                    b1 := true;
                    if (bitCount = 32) and (imageSize > size * size * 4) and (imageSize < size * size * 2 * 4) then begin
                      pbih := pointer(NativeUInt(s1) + items[i1].offset);
                      pbih^.biHeight    := size;
                      pbih^.biSizeImage := size * size * 4;
                      UpdateResourceW(handle, PWideChar(RT_BITMAP), PWideChar(name), 0, pbih, 40 + size * size * 4);
                      //info('resource "mei' + name_ + '" replaced with 32 bit bitmap from ico file');
                      exit;
                    end;
                  end;
            if b1 then begin
              UpdateResourceW(handle, PWideChar(RT_BITMAP), PWideChar(name), 0, nil, 0);
              LoadIconGroupResourceW(handle, PWideChar(name), 0, PWideChar(icofile));
              //info('resource "mei' + name_ + '" replaced with ico file');
            end else
              warning('The file "mei' + name_ + '.ico" doesn''t contain a ' + IntToStrExW(size) + 'x' + IntToStrExW(size) + ' sized image.');
          end else begin
            UpdateResourceW(handle, PWideChar(RT_BITMAP), PWideChar(name), 0, nil, 0);
            //info('resource "mei' + name_ + '" deleted');
          end;
        end else begin
          s1 := LoadStrFromFile(bmpfile);
          if s1 <> '' then begin
            pbih := pointer(NativeUInt(s1) + sizeOf(TBitmapFileHeader));
            if (pbih^.biWidth = integer(size)) and (pbih^.biHeight = integer(size)) then begin
              if pbih^.biBitCount = 32 then begin
                LoadBitmapResourceW(handle, PWideChar(name), 0, PWideChar(bmpfile));
                //info('resource "mei' + name_ + '" replaced with bmp file');
              end else
                warning('The bmp file "mei' + name_ + '" doesn''t have the required color format (32 bits per pixel).');
            end else
              warning('The bmp file "mei' + name_ + '.bmp" doesn''t have the required size (' + IntToStrExW(size) + 'x' + IntToStrExW(size) + ').');
          end else begin
            UpdateResourceW(handle, PWideChar(RT_BITMAP), PWideChar(name), 0, nil, 0);
            //info('resource "mei' + name_ + '" deleted');
          end;
        end;
    end;
  end;

  function FindExport(module: HMODULE; nh: PImageNtHeaders32; proc: AnsiString) : NativeUInt;
  var ed : PImageExportDirectory;
      i1 : integer;
      c1 : dword;
  begin
    result := 0;
    try
      if nh.OptionalHeader.Magic = IMAGE_NT_OPTIONAL_HDR64_MAGIC then
           NativeUInt(ed) := module + VirtualToRaw(nh, PImageOptionalHeader64(@nh.OptionalHeader).DataDirectory[IMAGE_DIRECTORY_ENTRY_EXPORT].VirtualAddress)
      else NativeUInt(ed) := module + VirtualToRaw(nh, nh.OptionalHeader.DataDirectory[IMAGE_DIRECTORY_ENTRY_EXPORT].VirtualAddress);
      if ed <> pointer(module) then
        with ed^ do
          for i1 := 0 to NumberOfNames - 1 do
            if proc = PAnsiChar(module + VirtualToRaw(nh, TPACardinal(module + VirtualToRaw(nh, AddressOfNames))^[i1])) then begin
              c1 := TPAWord(module + VirtualToRaw(nh, AddressOfNameOrdinals))[i1];
              result := module + VirtualToRaw(nh, AddressOfFunctions) + c1 * 4;
              break;
            end;
    except result := 0 end;
  end;

{  function Align(value, align: dword) : dword;
  begin
    result := ((value + align - 1) div align) * align;
  end; }

  function CreateMadExceptDfm(const mapFile: TMapFile; var error: integer; versionVarPtr: dword; const maxDebugInfo: AnsiString) : AnsiString;

    procedure AddDword(const name: AnsiString; value: dword);
    begin
      result := result + AnsiChar(Length(name)) + name + #$4 + #0#0#0#0;
      TPCardinal(NativeUInt(result) + NativeUInt(Length(result)) - 4)^ := value;
    end;

    procedure AddBoolean(const name: AnsiString; value: boolean);
    begin
      result := result + AnsiChar(Length(name)) + name + AnsiChar(8 + ord(value));
    end;

    procedure AddStrA(const name, value: AnsiString);
    begin
      result := result + AnsiChar(Length(name)) + name;
      result := result + #$c + #0#0#0#0 + value;
      TPInteger(NativeUInt(result) + NativeUInt(Length(result) - Length(value)) - 4)^ := Length(value);
    end;

    procedure AddStrW(const name: AnsiString; const value: UnicodeString);
    var as1 : AnsiString;
    begin
      if IsTrueUnicodeString(value) then begin
        SetLength(as1, Length(value) * 2);
        Move(value[1], as1[1], Length(as1));
        result := result + AnsiChar(Length(name)) + name;
        result := result + #$12 + #0#0#0#0 + as1;
        TPInteger(NativeUInt(result) + NativeUInt(Length(result) - Length(as1)) - 4)^ := Length(value);
      end else
        AddStrA(name, AnsiString(value));
    end;

    procedure AddDADword(const name: AnsiString; const value: TDACardinal);
    begin
      result := result + AnsiChar(Length(name)) + name + #$a + #0#0#0#0;
      TPInteger(NativeUInt(result) + NativeUInt(Length(result)) - 4)^ := Length(value) * 4;
      SetLength(result, Length(result) + Length(value) * 4);
      Move(value[0], (PAnsiChar(result) + Length(result) - Length(value) * 4)^, Length(value) * 4);
    end;

  var i1 : integer;
  begin
    {$ifdef CodeJak}
      result := 'TPF0' + #$8 + 'TCodeJak' + #$9 + 'iBmadExcept';
    {$else}
      result := 'TPF0' + #$a + 'TMadExcept' + #$9 + 'madExcept';
    {$endif}
    with project do begin
      AddBoolean('Enabled', Enabled and LinkInCode);
      if MinDebugInfoOnly then
        AddStrA('MinDebugInfo', maxDebugInfo);
      AddBoolean('NoSettings', NoOwnSettings);
      if not NoOwnSettings then begin
        AddBoolean('CheckFileCrc',      CheckFileCrc         );
        AddBoolean('CheckFreeze',       CheckForFreeze       );
        AddDword  ('FreezeTimeout',     FreezeTimeout        );
        AddBoolean('ReportLeaks',       ReportLeaks          );
        AddBoolean('WindowsLogo',       WindowsLogo          );
        AddBoolean('CrashOnBuffer',     CrashOnBuffer        );
        AddBoolean('CrashOnUnderrun',   CrashOnUnderrun      );
        AddBoolean('AutoSave',          AutoSave             );
        AddBoolean('AutoSaveIfNotSent', AutoSaveIfNotSent    );
        AddBoolean('AutoSend',          AutoSend             );
        AddBoolean('AutoSendBox',       AutoSendPrgrBox      );
        AddBoolean('AutoClip',          AutoClipboard        );
        AddBoolean('PauseThreads',      SuspendThreads       );
        AddBoolean('PlWaitBox',         ShowPleaseWaitBox    );
        AddBoolean('AutoContinue',      AutoContinue         );
        AddDword  ('AutoRestart',       AutoRestart          );
        AddDword  ('AutoClose',         AutoClose            );
        AddBoolean('SendBtnVis',        SendBtnVisible       );
        AddBoolean('SaveBtnVis',        SaveBtnVisible       );
        AddBoolean('PrintBtnVis',       PrintBtnVisible      );
        AddBoolean('ShowBtnVis',        ShowBtnVisible       );
        AddBoolean('ContinueBtnVis',    ContinueBtnVisible   );
        AddBoolean('RestartBtnVis',     RestartBtnVisible    );
        AddBoolean('CloseBtnVis',       CloseBtnVisible      );
        AddDword  ('FocusedBtn',        dword(FocusedButton) );
        AddStrW   ('SendAssis',         SendAssistant        );
        AddStrW   ('SaveAssis',         SaveAssistant        );
        AddStrW   ('PrintAssis',        PrintAssistant       );
        AddBoolean('AutoShowBugRep',    AutoShowBugReport    );
        AddBoolean('UglyBtns',          NoOwnerDrawButtons   );
        AddBoolean('SendInBackgr',      SendInBackground     );
        AddBoolean('UploadViaHttp',     UploadViaHttp        );
        AddStrA   ('HttpServer',        HttpServer           );
        AddBoolean('HttpSsl',           HttpSsl              );
        if HttpPort <> 0 then
          AddDword  ('HttpPort',          HttpPort             )
        else
          if HttpSsl then
            AddDword  ('HttpPort',          443                  )
          else
            AddDword  ('HttpPort',          80                   );
        AddStrW   ('HttpAccount',       HttpAccount          );
        AddStrW   ('HttpPassword',      HttpPassword         );
        AddBoolean('FogBugz',           UploadToFogBugz      );
        AddBoolean('BugZilla',          UploadToBugZilla     );
        AddBoolean('Mantis',            UploadToMantis       );
        AddStrW   ('BugTrAccount',      BugTrackerAccount    );
        AddStrW   ('BugTrPassword',     BugTrackerPassword   );
        AddStrW   ('BugTrProject',      BugTrackerProject    );
        AddStrW   ('BugTrArea',         BugTrackerArea       );
        AddStrW   ('BugTrAssignTo',     BugTrackerAssignTo   );
        AddBoolean('MailAsSmtpServer',  MailAsSmtpServer     );
        AddBoolean('MailAsSmtpClient',  MailAsSmtpClient     );
        AddStrA   ('SmtpServer',        SmtpServer           );
        AddBoolean('SmtpSsl',           SmtpSsl              );
        AddBoolean('SmtpTls',           SmtpTls              );
        if SmtpPort <> 0 then
          AddDword  ('SmtpPort',          SmtpPort             )
        else
          if SmtpSsl then
            AddDword  ('SmtpPort',          465                  )
          else
            if SmtpTls then
              AddDword  ('SmtpPort',          587                  )
            else
              AddDword  ('SmtpPort',          25                   );
        AddDword  ('SmtpPort',          SmtpPort             );
        AddStrW   ('SmtpAccount',       SmtpAccount          );
        AddStrW   ('SmtpPassword',      SmtpPassword         );
        AddBoolean('MailViaMapi',       MailViaMapi          );
        AddBoolean('MailViaMailto',     MailViaMailto        );
        AddStrW   ('MailAddr',          MailAddr             );
        AddBoolean('AttachBugRep',      AttachBugReport      );
        AddBoolean('AttachBugRepFile',  AttachBugReportFile  );
        AddBoolean('DelBugRepFile',     DeleteBugReportFile  );
        AddStrW   ('BugRepSendAs',      BugReportSendAs      );
        AddStrW   ('BugRepZip',         BugReportZip         );
        AddDword  ('ScrShotDepth',      dword(ScreenShotDepth));
        AddBoolean('ScrShotAppOnly',    ScreenShotAppOnly    );
        AddStrW   ('ScrShotSendAs',     ScreenShotSendAs     );
        AddStrW   ('ScrShotZip',        ScreenShotZip        );
        AddStrW   ('AddAttachs',        AdditionalAttachs    );
        AddStrW   ('BugRepFile',        BugReportFile        );
        AddBoolean('AppendBugReps',     AppendBugReports     );
        AddDword  ('BugRepFileSize',    BugReportFileSize    );
        AddBoolean('NoDupExcepts',      NoDupExcepts         );
        AddBoolean('NoDupFreezes',      NoDupFreezes         );
        AddDword  ('DupExceptDef',      dword(DupExceptDef)  );
        AddDword  ('DupFreezeDef',      dword(DupFreezeDef)  );
        AddBoolean('ListThreads',       ListThreads          );
        AddBoolean('CpuRegs',           ShowCpuRegisters     );
        AddBoolean('StackDump',         ShowStackDump        );
        AddBoolean('ShowDisAsm',        ShowDisAsm           );
        AddBoolean('HideUglyItems',     HideUglyItems        );
        AddBoolean('ShowRelAddrs',      ShowRelativeAddrs    );
        AddBoolean('ShowRelLines',      ShowRelativeLines    );
        AddBoolean('FormatDisAsm',      FormatDisassembly    );
        AddDword  ('LimitDisAsm',       dword(LimitDisassembly));
        AddStrW   ('Plugins',           EnabledPlugins       );
        AddStrW   ('F1Classes',         Filter1Classes       );
        AddBoolean('F1NoBugRep',        Filter1NoBugReport   );
        AddBoolean('F1NoScrShot',       Filter1NoScreenshot  );
        AddBoolean('F1NoHandlers',      Filter1NoHandlers    );
        AddBoolean('F1NoSuspend',       Filter1NoSuspend     );
        AddDword  ('F1ShowCfg',         dword(Filter1ShowSetting));
        AddStrW   ('F1Assis',           Filter1Assis         );
        AddStrW   ('F2Classes',         Filter2Classes       );
        AddBoolean('F2NoBugRep',        Filter2NoBugReport   );
        AddBoolean('F2NoScrShot',       Filter2NoScreenshot  );
        AddBoolean('F2NoHandlers',      Filter2NoHandlers    );
        AddBoolean('F2NoSuspend',       Filter2NoSuspend     );
        AddDword  ('F2ShowCfg',         dword(Filter2ShowSetting));
        AddStrW   ('F2Assis',           Filter2Assis         );
        AddBoolean('GnNoBugRep',        GeneralNoBugReport   );
        AddBoolean('GnNoScrShot',       GeneralNoScreenshot  );
        AddBoolean('GnNoHandlers',      GeneralNoHandlers    );
        AddBoolean('GnNoSuspend',       GeneralNoSuspend     );
        AddDword  ('GnShowCfg',         dword(GeneralShowSetting));
        AddStrW   ('GnAssis',           GeneralAssis         );
        for i1 := 0 to high(Assistants) do
          AddStrW   ('Assistant' + IntToStrExA(i1 + 1),  Assistants[i1]       );
        AddStrW   ('TitleBar',          TitleBar             );
        AddStrW   ('ExceptMsg',         ExceptMsg            );
        AddStrW   ('FrozenMsg',         FrozenMsg            );
        AddStrW   ('BitFaultMsg',       BitFaultMsg          );
        AddStrW   ('SendBtnTxt',        SendBtnCaption       );
        AddStrW   ('SaveBtnTxt',        SaveBtnCaption       );
        AddStrW   ('PrintBtnTxt',       PrintBtnCaption      );
        AddStrW   ('ShowBtnTxt',        ShowBtnCaption       );
        AddStrW   ('ContinueBtnTxt',    ContinueBtnCaption   );
        AddStrW   ('RestartBtnTxt',     RestartBtnCaption    );
        AddStrW   ('CloseBtnTxt',       CloseBtnCaption      );
        AddStrW   ('OkBtnTxt',          OkBtnCaption         );
        AddStrW   ('DetailsBtnTxt',     DetailsBtnCaption    );
        AddStrW   ('PlWaitTitle',       PleaseWaitTitle      );
        AddStrW   ('PlWaitText',        PleaseWaitText       );
        AddStrW   ('BugTrTitle',        BugTrackerTitle      );
        AddStrW   ('BugTrDescr',        BugTrackerDescr      );
        AddStrW   ('MailSubj',          MailSubject          );
        AddStrW   ('MailBody',          MailBody             );
        AddStrW   ('SendBoxTitle',      SendBoxTitle         );
        AddStrW   ('PrepAttMsg',        PrepareAttachMsg     );
        AddStrW   ('MxLookMsg',         MxLookupMsg          );
        AddStrW   ('ConnMsg',           ConnectMsg           );
        AddStrW   ('SendMailMsg',       SendMailMsg          );
        AddStrW   ('FieldMsg',          FieldsMsg            );
        AddStrW   ('SendAttMsg',        SendAttachMsg        );
        AddStrW   ('SendFinalMsg',      SendFinalizeMsg      );
        AddStrW   ('SendFailMsg',       SendFailureMsg       );
        if versionVarPtr <> 0 then
          AddDword  ('VersionVar',        versionVarPtr        );
      end;
      result := result + #0#0;
    end;
  end;

  function PatchFuncs(nh: PImageNtHeaders32; buf: pointer; mapFile: TMapFile; boc, bod: NativeUInt; var rtlIncomplete: boolean) : boolean;
  type TMapInfo = record
                    code  : boolean;
                    var_  : AnsiString;
                    ns    : AnsiString;
                    unit_ : AnsiString;
                    func  : AnsiString;
                  end;
  const CMapInfos : array [0.. {$ifdef bcb}27{$else}20{$endif}] of TMapInfo = (
    {$ifdef bcb}
      (code: true;  var_: 'BcbInitExceptBlockLDTC';                          ns: '';        unit_: '';              func: '__InitExceptBlockLDTC'                 ),
      (code: true;  var_: 'BcbExceptionHandler';                             ns: '';        unit_: '';              func: '____ExceptionHandler'                  ),
      (code: true;  var_: 'BcbThrowExceptionLDTC';                           ns: '';        unit_: '';              func: '_ThrowExceptionLDTC'                   ),
      (code: true;  var_: 'BcbOrgMalloc';                                    ns: '';        unit_: '';              func: '___org_malloc'                         ),
      (code: true;  var_: 'BcbMemcpy';                                       ns: '';        unit_: '';              func: '_memcpy|memcpy'                        ),
      (code: true;  var_: 'BcbCallTerminate';                                ns: '';        unit_: '';              func: '___call_terminate'                     ),
      (code: true;  var_: 'BcbVclClearEH';                                   ns: '';        unit_: '';              func: '___VCL_clear_EH'                       ),
    {$endif}
    (code: true;  var_: 'Forms_TApplication_HandleException';              ns: 'Vcl';     unit_: 'Forms';         func: 'TApplication.HandleException'          ),
    (code: true;  var_: 'Forms_TApplication_ShowException';                ns: 'Vcl';     unit_: 'Forms';         func: 'TApplication.ShowException'            ),
    (code: true;  var_: 'Qforms_TApplication_HandleException';             ns: '';        unit_: 'Qforms';        func: 'TApplication.HandleException'          ),
    (code: true;  var_: 'Qforms_TApplication_ShowException';               ns: '';        unit_: 'Qforms';        func: 'TApplication.ShowException'            ),
    (code: true;  var_: 'FMX_TApplication_HandleException';                ns: 'FMX';     unit_: 'Forms';         func: 'TApplication.HandleException'          ),
    (code: true;  var_: 'FMX_TApplication_ShowException';                  ns: 'FMX';     unit_: 'Forms';         func: 'TApplication.ShowException'            ),
    (code: true;  var_: 'SysUtils_ShowException';                          ns: 'System';  unit_: 'SysUtils';      func: 'ShowException'                         ),
    (code: true;  var_: 'SysUtils_LoadPackage';                            ns: 'System';  unit_: 'SysUtils';      func: 'LoadPackage'                           ),
    (code: true;  var_: 'SysUtils_InitializePackage';                      ns: 'System';  unit_: 'SysUtils';      func: 'InitializePackage'                     ),
    (code: true;  var_: 'SysUtils_Exception_RaisingException';             ns: 'System';  unit_: 'SysUtils';      func: 'Exception.RaisingException'            ),
    (code: true;  var_: 'SysUtils_Exception_GetStackTrace';                ns: 'System';  unit_: 'SysUtils';      func: 'Exception.GetStackTrace'               ),
    (code: true;  var_: 'SysUtils_Exception_Destroy';                      ns: 'System';  unit_: 'SysUtils';      func: 'Exception.Destroy'                     ),
    (code: true;  var_: 'SysUtils_AnsiStrAlloc';                           ns: 'System';  unit_: 'SysUtils';      func: 'AnsiStrAlloc|StrAlloc'                 ),
    (code: true;  var_: 'SysUtils_WideStrAlloc';                           ns: 'System';  unit_: 'SysUtils';      func: 'WideStrAlloc'                          ),
    (code: true;  var_: 'Classes_CheckSynchronize';                        ns: 'System';  unit_: 'Classes';       func: 'CheckSynchronize'                      ),
    (code: true;  var_: 'CGIApp_TCGIApplication_CGIHandleException';       ns: 'Web';     unit_: 'CGIApp';        func: 'TCGIApplication.CGIHandleException'    ),
    (code: true;  var_: 'ISAPIApp_TISAPIApplication_ISAPIHandleException'; ns: 'Web.Win'; unit_: 'ISAPIApp';      func: 'TISAPIApplication.ISAPIHandleException'),
    (code: true;  var_: 'System_InitUnits';                                ns: '';        unit_: 'System';        func: 'InitUnits'                             ),
    (code: true;  var_: 'System_FinalizeUnits';                            ns: '';        unit_: 'System';        func: 'FinalizeUnits|FInitUnits'              ),
    (code: true;  var_: 'System_ExceptionHandler';                         ns: '';        unit_: 'System';        func: '@ExceptionHandler'                     ),
    (code: false; var_: 'System_runErrMsg';                                ns: '';        unit_: 'System';        func: 'runErrMsg'                             ));
  var i1, i2   : integer;
      c1, c2   : NativeUInt;
  begin
    result := false;
    rtlIncomplete := false;
    with project, mapFile do
      for i1 := 0 to high(CMapInfos) do
        with CMapInfos[i1] do begin
          {$ifdef CodeJak}
            c1 := NativeUInt(FindPublic(false, cMadPublicName, UnicodeString(var_)));
            logMapEntry(c1, 'iBmadExcept.' + var_);
          {$else}
            c1 := NativeUInt(FindPublic(false, 'madExcept', UnicodeString(var_)));
            logMapEntry(c1, 'madExcept.' + var_);
          {$endif}
          for i2 := 1 to {$ifdef d6} SubStrCountA {$else} SubStrCount {$endif} (func) do begin
            c2 := NativeUInt(FindPublic(code, UnicodeString(unit_), UnicodeString({$ifdef d6} SubStrA {$else} SubStr {$endif} (func, i2))));
            if c2 <> 0 then
              break;
          end;
          if (c2 = 0) and (ns <> '') then begin
            for i2 := 1 to {$ifdef d6} SubStrCountA {$else} SubStrCount {$endif} (func) do begin
              c2 := NativeUInt(FindPublic(code, UnicodeString(ns + '.' + unit_), UnicodeString({$ifdef d6} SubStrA {$else} SubStr {$endif} (func, i2))));
              if c2 <> 0 then
                break;
            end;
            if c2 = 0 then
              c2 := NativeUInt(FindPublic(code, UnicodeString(ns), UnicodeString(unit_ + '.' + {$ifdef d6} SubStrA {$else} SubStr {$endif} (func, i2))));
            logMapEntry(c2, ns + '.' + unit_ + '.' + func);
          end else
            logMapEntry(c2, unit_ + '.' + func);
          if (c1 <> 0) and (c2 <> 0) then begin
            if code then
                 TPNativeUInt(NativeUInt(buf) + VirtualToRaw(nh, c1 + bod))^ := c2 + boc
            else TPNativeUInt(NativeUInt(buf) + VirtualToRaw(nh, c1 + bod))^ := c2 + bod;
            result := true;
          end else
            if (var_ = 'System_FinalizeUnits') and (not VirtualFindModule(nh, buf, '*.bpl')) then
              rtlIncomplete := true;
        end;
  end;

var madFile                   : UnicodeString;
    ico                       : UnicodeString;
    s1, s2, s3, s4            : AnsiString;
    fh, mp                    : THandle;
    res                       : THandle;
    c1, c2                    : dword;
    cutFile                   : dword;
    wfd                       : TWin32FindDataW;
    buf                       : pointer;
    nh                        : PImageNtHeaders32;
    HttpExtensionProc         : TPCardinal;
    HttpExtensionProcCallback : NativeUInt;
    HttpExtensionProcNext     : NativeUInt;
    versionVarPtr             : dword;
    b1                        : boolean;
    mapFile                   : TMapFile;
    i1, i2                    : integer;
    boc, bod, soc, soid, soud : NativeUInt;
    psh                       : PImageSectionHeader;
    cmd                       : UnicodeString;
    arrCh                     : array [0..MAX_PATH] of WideChar;
    si                        : TStartupInfo;
    pi                        : TProcessInformation;
    rtlIncomplete             : boolean;
    ft                        : TFileTime;
begin
  result := 0;
  log('PatchBinary, compileSucceeded: ' + {$ifdef d6} booleanToCharA {$else} booleanToChar {$endif} (compileSucceeded) + ', binary: "' + AnsiString(binary) + '", root: "' + AnsiString(root) + '"'); indentLog;
  infos := '';
  boc := 0;
  bod := 0;
  soc := 0;
  soid := 0;
  soud := 0;
  versionVarPtr := 0;
  try
    if map = '' then
      map := binary;
    with project do begin
      for i1 := 1 to 10 do begin
        fh := CreateFileW(PWideChar(binary), GENERIC_READ or GENERIC_WRITE, FILE_SHARE_READ, nil, OPEN_EXISTING, FILE_ATTRIBUTE_NORMAL, 0);
        if (fh <> INVALID_HANDLE_VALUE) or (not (GetLastError in [5, 32])) then
          break;
        Sleep(200);
      end;
      if fh <> INVALID_HANDLE_VALUE then begin
        log('binary successfully opened');
        if mayStartTool then begin
          CloseHandle(fh);
          GetModuleFileNameW(HInstance, arrCh, MAX_PATH);
          cmd := ExtractFilePathW(arrCh);
          cmd := Copy(cmd, 1, Length(cmd) - 1);
          if IsTextEqualW(ExtractFileNameW(cmd), 'win32') then begin
            cmd := ExtractFilePathW(cmd);
            cmd := Copy(cmd, 1, Length(cmd) - 1);
          end;
          cmd := ExtractFilePathW(cmd);
          if FileExists(cmd + 'tools\madExceptPatch.exe') then
            cmd := ExpandFileName(cmd + 'tools\madExceptPatch.exe')
          else
            cmd := 'madExceptPatch.exe';
          cmd := '"' + cmd +  '" "' + binary + '"';
          if ((GetVersion and $80000000 =  0) and (GetFileAttributesW(PWideChar(           FLastSettingsFile )) <> dword(-1))) or
             ((GetVersion and $80000000 <> 0) and (GetFileAttributesA(PAnsiChar(AnsiString(FLastSettingsFile))) <> dword(-1))) then
            cmd := cmd+ ' "' + FLastSettingsFile + '"';
          if map <> binary then
            cmd := cmd + ' "' + map + '"';
          if not checkIncompleteRtl then
            cmd := cmd + ' /dontCheckRtl';
          if restoreFileTime then
            cmd := cmd + ' /restoreFileTime';
          ZeroMemory(@si, sizeOf(si));
          si.cb := sizeOf(si);
          si.dwFlags := STARTF_USESHOWWINDOW;
          si.wShowWindow := SW_HIDE;
          if CreateProcessW(nil, PWideChar(cmd), nil, nil, false, 0, nil, nil, {$ifdef d2005} PStartupInfoW(@si)^ {$else} si {$endif}, pi) then begin
            WaitForSingleObject(pi.hProcess, 60000);
            if GetExitCodeProcess(pi.hProcess, c1) and (c1 = 0) then begin
              fh := FindFirstFileW(PWideChar(binary), wfd);
              if fh <> INVALID_HANDLE_VALUE then begin
                Windows.FindClose(fh);
                FLastBinaryTime := int64(wfd.ftLastWriteTime);
                FLastBinarySize :=       wfd.nFileSizeLow;
              end;
            end else
              if c1 = 888 then begin
                if checkIncompleteRtl then begin
                  warning('Due to incomplete debug information madExcept may not work correctly.');
                  warning('This is probably a consequence of BCB bug QC# 104255.');
                  warning('Workaround: Copy "rtl/vcl.lib" from the BCB "debug" folder to "release".');
                end;
              end else
                warning('Mapping binary file failed (' + IntToStrExW(c1) + ').');
            CloseHandle(pi.hThread);
            CloseHandle(pi.hProcess);
          end else
            warning('Starting external madExceptPatch tool failed.');
        end else begin
          if IsTextEqualW(ExtractFileExtW(map), '.pdb') then
            mapFile := LoadMapFileEx(binary, false)
          else
            mapFile := LoadMapFileEx(map, false);
          with mapFile do
            try
              if IsValid then begin
                log('map file successfully loaded/parsed');
                cutFile := 0;
                GetFileTime(fh, nil, nil, @ft);
                mp := CreateFileMapping(fh, nil, PAGE_READWRITE, 0, 0, nil);
                if mp <> 0 then begin
                  buf := MapViewOfFile(mp, FILE_MAP_ALL_ACCESS, 0, 0, 0);
                  if buf <> nil then begin
                    log('binary opened as memory mapped file');
                    nh := GetImageNtHeaders(HMODULE(buf));
                    if nh <> nil then begin
                      if nh.OptionalHeader.Magic = IMAGE_NT_OPTIONAL_HDR64_MAGIC then
                        NativeUInt(psh) := NativeUInt(buf) + sizeOf(TImageNtHeaders64)
                      else
                        NativeUInt(psh) := NativeUInt(buf) + sizeOf(TImageNtHeaders32);
                      if psh.Characteristics and IMAGE_SCN_CNT_CODE <> 0 then begin
                        boc := psh.VirtualAddress;
                        soc := psh.SizeOfRawData;
                        inc(psh);
                        if psh.Characteristics and IMAGE_SCN_CNT_CODE <> 0 then
                          soc := psh.VirtualAddress + psh.SizeOfRawData - boc;
                      end else
                        if nh.OptionalHeader.Magic = IMAGE_NT_OPTIONAL_HDR64_MAGIC then begin
                          boc := PImageOptionalHeader64(@nh.OptionalHeader).BaseOfCode;
                          soc := PImageOptionalHeader64(@nh.OptionalHeader).SizeOfCode;
                        end else begin
                          boc := nh.OptionalHeader.BaseOfCode;
                          soc := nh.OptionalHeader.SizeOfCode;
                        end;
                      if nh.OptionalHeader.Magic = IMAGE_NT_OPTIONAL_HDR64_MAGIC then begin
                        bod := boc + soc;
                        NativeUInt(psh) := NativeUInt(nh) + sizeOf(TImageNtHeaders64);
                        for i1 := 0 to nh.FileHeader.NumberOfSections - 1 do begin
                          if (psh.Characteristics and IMAGE_SCN_CNT_INITIALIZED_DATA   <> 0) or
                             (psh.Characteristics and IMAGE_SCN_CNT_UNINITIALIZED_DATA <> 0) then begin
                            bod := psh.VirtualAddress;
                            break;
                          end;
                          inc(psh);
                        end;
                      end else
                        bod := nh.OptionalHeader.BaseOfData;
                      soid := nh.OptionalHeader.SizeOfInitializedData;
                      soud := nh.OptionalHeader.SizeOfUninitializedData;
    //                          if Enabled then begin
                        log('patch binary');
                        b1 := false;
                        HttpExtensionProc         := pointer(FindExport(HMODULE(buf), nh, 'HttpExtensionProc'));
                        HttpExtensionProcCallback := NativeUInt(FindPublic(true,  'madExcept', 'InterceptHttpExtensionProc'));
                        HttpExtensionProcNext     := NativeUInt(FindPublic(false, 'madExcept', 'HttpExtensionProcNext'     ));
                        if (HttpExtensionProc <> nil) and (HttpExtensionProcCallback <> 0) and (HttpExtensionProcNext <> 0) then begin
                          TPInteger(NativeUInt(buf) + VirtualToRaw(nh, HttpExtensionProcNext + bod))^ := HttpExtensionProc^;
                          HttpExtensionProc^ := HttpExtensionProcCallback + boc;
                          b1 := true;
                        end;
                        if versionVar <> '' then
                          if SubStrCountW(versionVar, '.') = 2 then begin
                            versionVarPtr := NativeUInt(FindPublic(false, SubStrW(versionVar, 1, '.'), SubStrW(versionVar, 2, '.')));
                            if versionVarPtr <> 0 then begin
                              versionVarPtr := versionVarPtr + bod;
                            end else
                              if Enabled then begin
                                warning('The specified version variable was not found!');
                                result := 6;
                              end;
                          end else
                            if Enabled then begin
                              warning('The format of the version variable is incorrect!');
                              result := 6;
                            end;
                        if PatchFuncs(nh, buf, mapFile, boc, bod, rtlIncomplete) then
                          b1 := true;
                        {$ifdef CodeJak}
                          c1 := NativeUInt(FindPublic(false, cMadPublicName, 'ReportLeaks'));
                          logMapEntry(c1, 'iBmadExcept.ReportLeaks');
                        {$else}
                          c1 := NativeUInt(FindPublic(false, 'madExcept', 'ReportLeaks'));
                          logMapEntry(c1, 'madExcept.ReportLeaks');
                        {$endif}
                        if c1 <> 0 then begin
                          TPBoolean(NativeUInt(buf) + VirtualToRaw(nh, c1 + bod))^ := ReportLeaks;
                          b1 := true;
                        end;
                        {$ifdef CodeJak}
                          c1 := NativeUInt(FindPublic(false, cMadPublicName, 'DelphiDebugMm'));
                          logMapEntry(c1, 'iBmadExcept.DelphiDebugMm');
                        {$else}
                          c1 := NativeUInt(FindPublic(false, 'madExcept', 'DelphiDebugMm'));
                          logMapEntry(c1, 'madExcept.DelphiDebugMm');
                        {$endif}
                        if c1 <> 0 then begin
                          TPBoolean(NativeUInt(buf) + VirtualToRaw(nh, c1 + bod))^ := CrashOnBuffer;
                          b1 := true;
                        end;
                        {$ifdef CodeJak}
                          c1 := NativeUInt(FindPublic(false, cMadPublicName, 'CrashOnOverrun'));
                          logMapEntry(c1, 'iBmadExcept.CrashOnOverrun');
                        {$else}
                          c1 := NativeUInt(FindPublic(false, 'madExcept', 'CrashOnOverrun'));
                          logMapEntry(c1, 'madExcept.CrashOnOverrun');
                        {$endif}
                        if c1 <> 0 then begin
                          TPBoolean(NativeUInt(buf) + VirtualToRaw(nh, c1 + bod))^ := not CrashOnUnderrun;
                          b1 := true;
                        end;
                        if b1 then begin
                          info('Binary patched.');
                          if rtlIncomplete and checkIncompleteRtl then begin
                            warning('Due to incomplete debug information madExcept may not work correctly.');
                            warning('This is probably a consequence of BCB bug QC# 104255.');
                            warning('Workaround: Copy "rtl/vcl.lib" from the BCB "debug" folder to "release".');
                            result := 888;
                          end;
                        end;
    //                          end;
                      // remove the debug section
                      // I thought I need it for BCB, but I don't
                      // anyway, nice code, don't wanna kill it
                      // perhaps I need it later again
                      (*
                        if (OldTD32Info = 0) and (FPrj.ProjectOptions.Values['DebugInfo'] <> 0) then begin
                          NativeUInt(psh) := NativeUInt(nh) + sizeOf(nh^);
                          inc(psh, integer(nh^.FileHeader.NumberOfSections) - 1);
                          if (psh^.VirtualAddress <> 0) and
                             (psh^.VirtualAddress = nh^.OptionalHeader.DataDirectory[IMAGE_DIRECTORY_ENTRY_DEBUG].VirtualAddress) then begin
                            cutFile := psh^.PointerToRawData;
                            dec(nh^.OptionalHeader.SizeOfInitializedData, psh^.SizeOfRawData);
                            dec(nh^.OptionalHeader.SizeOfImage,           Align(psh^.Misc.VirtualSize, nh^.OptionalHeader.SectionAlignment));
                            ZeroMemory(psh, sizeOf(psh^.Name));
                            psh^.SizeOfRawData    := 0;
                            psh^.Misc.VirtualSize := 0;
                            with nh^.OptionalHeader.DataDirectory[IMAGE_DIRECTORY_ENTRY_DEBUG] do begin
                              VirtualAddress := 0;
                              Size           := 0;
                            end;
                            dec(nh^.FileHeader.NumberOfSections);
                          end;
                        end;
                      *)
                    end;
                    UnmapViewOfFile(buf);
                  end else
                    warning('Mapping binary file failed.');
                  CloseHandle(mp);
                end;
                if fh <> 0 then begin
                  if cutFile > 0 then begin
                    SetFilePointer(fh, cutFile, nil, FILE_BEGIN);
                    SetEndOfFile(fh);
                    SetFilePointer(fh, 0, nil, FILE_BEGIN);
                  end;
                  ico := ExtractFilePathW(root);
                  if restoreFileTime then
                    res := BeginUpdateResourceExW(fh, @ft, false)
                  else
                    res := BeginUpdateResourceExW(fh, nil, false);
                  log('append map file to binary');
                  if GetResourceW(res, 'MAD', 'EXCEPT', 0, buf, c1) then begin
                    info('map file is already appended');
                    EndUpdateResourceW(res, true);
                    exit;
                  end;
                  log('map file is not yet appended');
                  s1 := Export(true, MinDebugInfoOnly, {$ifdef dontExportUglyItems} hideUglyItems {$else} false {$endif} );
                  log('append map file now');
                  UpdateResourceW(res, 'MAD', 'EXCEPT', 0, pointer(s1), Length(s1));
                  if boc <> 0 then begin
                    SetLength(s1, 20);
                    {$ifdef CodeJak}
                      TPACardinal(s1)^[0] := NativeUInt(FindPublic(true, CMadPublicName, 'CalibrateCode'));
                      TPACardinal(s1)^[1] := NativeUInt(FindPublic(false, CMadPublicName, 'CalibrateData'));
                    {$else}
                      TPACardinal(s1)^[0] := NativeUInt(FindPublic(true,  'madExcept', 'CalibrateCode'));
                      TPACardinal(s1)^[1] := NativeUInt(FindPublic(false, 'madExcept', 'CalibrateData'));
                    {$endif}
                    TPACardinal(s1)^[2] := soc;
                    TPACardinal(s1)^[3] := soid;
                    TPACardinal(s1)^[4] := soud;
                    if TPACardinal(s1)^[0] = 0 then
                      TPACardinal(s1)^[0] := boc or $80000000;
                    if TPACardinal(s1)^[1] = 0 then
                      TPACardinal(s1)^[1] := bod or $80000000;
                    UpdateResourceW(res, 'MAD', 'CALIBRATE', 0, pointer(s1), Length(s1));
                  end;
                  info('map file appended');
                  madFile := binary;
                  Delete(madFile, PosStrW('.', madFile, maxInt, 1), maxInt);
                  madFile := madFile + '.mad';
                  SetFileAttributesW(PWideChar(madFile), 0);
                  s2 := '';
                  if MinDebugInfoOnly then begin
                    log('create "mad" file');
                    fh := CreateFileW(PWideChar(madFile), GENERIC_READ or GENERIC_WRITE, 0, nil, CREATE_ALWAYS, 0, 0);
                    if fh <> INVALID_HANDLE_VALUE then begin
                      s1 := Export(true, false, {$ifdef dontExportUglyItems} hideUglyItems {$else} false {$endif} );
                      if WriteFile(fh, pointer(s1)^, Length(s1), c2, nil) and (c2 = dword(Length(s1))) then begin
                        s2 := {$ifdef d6} IntToHexExA {$else} IntToHexEx {$endif} (Length(s1), 8) + ', ' +
                              {$ifdef d6} IntToHexExA {$else} IntToHexEx {$endif} (TPInteger(NativeUInt(s1) + dword(Length(CMapFileStreamDescriptor)) + 08)^, 8) + ', ' +
                              {$ifdef d6} IntToHexExA {$else} IntToHexEx {$endif} (TPInteger(NativeUInt(s1) + dword(Length(CMapFileStreamDescriptor)) + 12)^, 8);
                        info('map file compressed into "mad" file');
                      end else
                        warning('Error writing "mad" file.');
                      CloseHandle(fh);
                    end else warning('Error creating "mad" file.');
                  end else
                    DeleteFileW(PWideChar(madFile));
      //            if Enabled then begin
                    s1 := CreateMadExceptDfm(mapFile, result, versionVarPtr, s2);
                    {$ifdef CodeJak}
                      UpdateResourceW(res, PWideChar(RT_RCDATA), 'TCODEJAK', 0, pointer(s1), Length(s1));
                    {$else}
                      UpdateResourceW(res, PWideChar(RT_RCDATA), 'TMADEXCEPT', 0, pointer(s1), Length(s1));
                    {$endif}
                    if not NoOwnSettings then begin
                      AdjustIcon(ico, 'Send',         res, 16,         SendBtnIcon);
                      AdjustIcon(ico, 'Save',         res, 16,         SaveBtnIcon);
                      AdjustIcon(ico, 'Print',        res, 16,        PrintBtnIcon);
                      AdjustIcon(ico, 'Show',         res, 16,         ShowBtnIcon);
                      AdjustIcon(ico, 'Continue',     res, 16,     ContinueBtnIcon);
                      AdjustIcon(ico, 'Restart',      res, 16,      RestartBtnIcon);
                      AdjustIcon(ico, 'Close',        res, 16,        CloseBtnIcon);
                      AdjustIcon(ico, 'CantContinue', res, 16, CantContinueBtnIcon);
                      AdjustIcon(ico, 'Big',          res, 32,             BigIcon);
                      AdjustIcon(ico, 'Send32',       res, 32,          Send32Icon);
                      AdjustIcon(ico, 'PlWait',       res, 32,      PleaseWaitIcon);
                      for i1 := 0 to high(Forms) do
                        if {$ifdef d6} PosStrIs1A {$else} PosStrIs1 {$endif} ('TPF0', Forms[i1]) then begin
                          SetString(s1, PAnsiChar(Forms[i1]) + 5, ord(Forms[i1, 5]));
                          s2 := Forms[i1];
                          i2 := {$ifdef d6} PosStrA {$else} PosStr {$endif} (#8 + 'OnAction' + #$c, s2);
                          if i2 > 0 then begin
                            inc(i2, 10);
                            SetString(s3, PAnsiChar(s2) + i2 + 3, TPInteger(@s2[i2])^);
                            if s3 <> '' then begin
                              s4 := {$ifdef d6} SubStrA {$else} SubStr {$endif} (s3, 2, '.');
                              if s4 = '' then begin
                                s4 := s3;
                                s3 := '';
                              end else
                                s3 := {$ifdef d6} SubStrA {$else} SubStr {$endif} (s3, 1, '.');
                              {$ifdef CodeJak}
                                if (not IsTextEqualA(s3, 'iBmadExcept')) or
                              {$else}
                                if (not IsTextEqualA(s3, 'madExcept')) or
                              {$endif}
                                 ( (not IsTextEqualA(s4, 'HandleContactForm'   )) and
                                   (not IsTextEqualA(s4, 'HandleScreenshotForm'))     ) then
                                if FindPublic(true, UnicodeString(s3), UnicodeString(s4)) = nil then
                                  warning(UnicodeString(s1) + '.OnAction handler "' + UnicodeString(s3) + '.' + UnicodeString(s4) + '" not found. Maybe the smart linker removed it?');
                            end;
                          end;
    (*                      if GetResourceW(res, PWideChar(RT_RCDATA), PWideChar(UpStrW(UnicodeString(s1))), 0, p1, c1) then
                            warning('Duplicate resource "' + UnicodeString(s1) + '".')
                          else *)
                            UpdateResourceW(res, PWideChar(RT_RCDATA), PWideChar(UpStrW(UnicodeString(s1))), 0, pointer(s2), Length(s2));
                        end else
                          warning('Invalid madExcept form data.');
                    end;
      //            end;
                  EndUpdateResourceW(res, false);
                end;
                fh := FindFirstFileW(PWideChar(binary), wfd);
                if fh <> INVALID_HANDLE_VALUE then begin
                  Windows.FindClose(fh);
                  FLastBinaryTime := int64(wfd.ftLastWriteTime);
                  FLastBinarySize :=       wfd.nFileSizeLow;
                end;
              end else
                if Enabled then begin
                  if compileSucceeded then
                    warning('No map file found!');
                  result := 9;
                end;
            finally Free end;
        end;
      end else
        if Enabled then begin
          c1 := GetLastError;
          log('can''t open the binary, error: "' + ErrorCodeToStrA(c1) + '"');
          if compileSucceeded then
            if c1 in [5, 32] then
                 warning('The binary couldn''t be patched, because it''s currently in use.')
            else warning('The binary couldn''t be patched ("' + ErrorCodeToStrW(c1) + '").');
          result := 8;
        end;
    end;
    Delete(infos, 1, 1);
    log('PatchBinary done');
  finally unindentLog end;
end;

// ***************************************************************

begin
  if @PatchBinary <> nil then ;
end.
