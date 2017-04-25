// ***************************************************************
//  madExcept.pas             version: 4.0.17 ·  date: 2017-03-13
//  -------------------------------------------------------------
//  exception handling
//  -------------------------------------------------------------
//  Copyright (C) 1999 - 2017 www.madshi.net, All Rights Reserved
// ***************************************************************

// 2017-03-13 4.0.17  (1) dialogs are now high dpi friendly in win10
//                    (2) added workaround for Wine 64bit bug
//                    (3) added undocumented "HandleMessagesInMainThread" var
// 2016-08-24 4.0.16  (1) speedup when processing "handled exceptions"
//                    (2) fixed: some problems with x64 bpls
// 2016-05-17 4.0.15  (1) added support for Delphi 10.1 Berlin
//                    (2) added undocumented "DontBase64HttpUpload" variable 
//                    (3) added undocumented "HttpUploadCleanEmail" variable 
// 2016-03-16 4.0.14  (1) exception box is now auto sized to show full header
//                    (2) fixed: IDE crashes were reported as "Unknown" class
//                    (3) fixed: weird chars stopped Mantis/BugZilla upload
//                    (4) added undocumented "LastHttpPostReply" variable
//                    (5) added undocumented min "ExceptionBoxWidth/Height"
//                    (6) added "HideLeak(someCallstack)" API
//                    (7) HTTP uploading created incompatible MailFrom field
//                    (8) BugZilla+Mantis texts are cleaned to avoid rejection
//                    (9) exceptbox size now supports weird window frame sizes
// 2015-09-10 4.0.13  (1) added support for RAD Studio 10 Seattle
//                    (2) speeded up handling of "handled"/hidden exceptions
// 2015-04-20 4.0.12  (1) added support for XE8
//                    (2) a couple of small bug fixes
// 2014-09-08 4.0.11  (1) added support for XE7
//                    (2) fixed a couple of small/rare bugs
// 2014-05-05 4.0.10  (1) added support for XE6
//                    (2) email "reply to" address is now automatically set
//                    (3) added "replyTo" parameter to SendSmtpMail
//                    (4) added undocumented SmtpReplyTo/SmtpPort options
//                    (5) added support for Mantis sub projects
//                    (6) limited Mantis OS string len to what Mantis supports
//                    (7) added "HideInitializionLeaks" API
//                    (8) "ExceptClass" for freezes is now reported as EFrozen
//                    (9) added security to internal memory map sections
// 2013-12-03 4.0.9   (1) fixed: protection failed for "TWeird.ThreadName"
//                    (2) fixed: HTTP upload feedback didn't work, anymore
//                    (3) fixed: BCB callstacks weren't always optimal
//                    (4) BCB5 bug workaround to make madExcept work for dlls
//                    (5) added new "HideLeak(TSomeObject, count)" API
//                    (6) renamed "ThisIsNoLeak" API to "HideLeak"
// 2013-10-07 4.0.8.1 (1) fixed bug in TThread handling (introduced in 4.0.8)
//                    (2) fixed BCB callstack bug in try..catch blocks
// 2013-10-01 4.0.8 (1) added support for XE5
//                  (2) added support for madTraceProcess64
//                  (3) added "largest free block" header info
//                  (4) fixed a couple of weird bugs
// 2013-05-13 4.0.7 (1) added support for XE4
//                  (2) fixed: empty bug reports were saved/sent
//                  (3) fixed: class type exceptions were not handled correctly
//                  (4) fixed: leak reporting changed FPU control word
// 2013-03-13 4.0.6 (1) IMEException.ThreadIds/.Callstacks properties added
//                  (2) IMEException.ExceptionRecord property added
//                  (3) added SetDebugMmAlignment API
//                  (4) fixed Mantis automation for latest Mantis version
//                  (5) fixed Armadillo x64 incompatability
//                  (6) improved callback parsing for exception box
//                  (7) fixed: custom RaiseExceptionProc callbacks didn't work
//                  (8) undocumented option "ShowOuterExceptDetails" added
//                  (9) fixed freeze when asking BugReport in epCompleteReport
// 2012-09-05 4.0.5 added support for XE3
// 2012-08-20 4.0.4 (1) fixed: crash when using MESettings with ME disabled
//                  (2) URL redirection is now ignored when checking server
// 2012-07-18 4.0.3 (1) extended/improved leak runtime API once more
//                  (2) added support for Ansi/WideStrAlloc leak checking
//                  (3) x64 stack tracing is now only done when needed
//                  (4) TLS now defaults to port 25 when no user name is set
//                  (5) improved internal CreateThread hooked reliability
//                  (6) added workaround when temp folder isn't available
//                  (7) added undocumented "SmtpTimeout" variable
//                  (8) added patch to fix BCB XE/XE2 RTL bug
//                  (9) fixed: x64 crash when dll+exe share exception object
//                  (a) fixed: possible init crash when using madExcept_.bpl
//                  (b) fixed: exception box had problems with unicode message
//                  (c) fixed: except box couldn't handle missing callstack
//                  (d) fixed: file handle leak in Smtp sending
//                  (e) fixed: Smtp Server sending didn't always work
//                  (f) fixed: http upload redirection didn't work
// 2012-06-12 4.0.2 (1) added eaSend/Save/PrintBugReport3 events
//                  (2) extended leak runtime API
//                  (3) fixed: SMTP mailing sometimes failed
//                  (4) fixed: a couple of bugs
//                  (5) added FireMonkey support (Windows only)
// 2012-05-21 4.0.0 (1) added x64 and unicode support
//                  (2) added SSL and TLS SMTP client mailing
//                  (3) added SSL HTTP uploading
//                  (4) added FogBugz, BugZilla and Mantis reporting
//                  (5) added option to conform to Windows Logo requirements
//                  (6) added resource leak reporting (needs madExcept32.dll)
//                  (7) added debug memory manager (needs madExcept32.dll)
//                  (8) added support for nested exceptions
//                  (9) added new "ImportBugReport" function
//                  (a) lots of smaller improvements
// 2012-04-03 3.0o  (1) added %desktop%
//                  (2) restart application now restores the same working dir
//                  (3) added undocumented "SmtpComputer" and "WasRestarted"
//                  (4) fixed a couple of small bugs
// 2011-10-03 3.0n  (1) fixed: debugger exception in some BDS versions
//                  (2) IMEException.BugReportFile is Unicode now
//                  (3) IMEAttachments "originalFile" parameter is Unicode now
//                  (4) bugreport is autom. saved to %userappdata%, if necessary
//                  (5) fixed: callstack problem when using BCB, ulink + dyn RTL
//                  (6) Delphi XE2 support
// 2011-03-27 3.0m  (1) fixed: "%exceptClass/Msg%" were not always resolved
//                  (2) made IMEException.ExceptMessage writable
//                  (3) fixed: SendShellMail didn't work with Delphi 2009/2010
//                  (4) improved "GetCrashStackTrace" result quality
//                  (5) fixed bug in WM_SYSCOMMAND handling
//                  (6) improved BCB stack tracing quality
//                  (7) improved dll unloading stability
//                  (8) changes to make MS verifying happy for dll projects
//                  (9) private threads are named in the IDE debugger now
// 2010-01-07 3.0l  (1) fixed bug in SendShellMail
//                  (2) all "hidden" callbacks are now always called
//                      "handled" only defines whether mE gets active afterwards
//                  (3) added support for UTF8 resource strings
//                  (4) added %computerName%
// 2009-09-15 3.0k  Delphi/BCB 2010 support added
// 2009-07-21 3.0j  (1) added %exceptClass%
//                  (2) only exe modules hook/protect new threads by default now
//                  (3) added HookThreads/DontHookThreads to overwrite default
//                  (4) undocumented OnExceptBoxDestroy callback added
//                  (5) fixed: in certain situations bug report wasn't saved
// 2009-02-09 3.0i  (1) Delphi 2009 support
//                  (2) fixed hang when madExcept enabled dll got unloaded
//                  (3) HTTP uploading now takes priority over SMTP sending
//                  (4) added IMEException.Show/Send/PrintBugReport
//                  (5) added IMEException.Continue/Restart/CloseApplication
//                  (6) added undocumented option "ProxyServer"
// 2008-03-10 3.0h  (1) added undocumented option "CloseAppExitCode"
//                  (2) BugReportFile path is now also used for manual saving
//                  (3) sometimes attached "bugreport.txt" was not up to date
//                  (4) HTTP upload: MailSubject/Body/Address fields are set now
// 2008-01-19 3.0g  (1) %userappdata% and %commonappdata% added
//                  (2) exception in Delphi 2007 debugger fixed
// 2008-01-14 3.0f  (1) fixed "compiled with" bug report header information
//                  (2) "CMadExceptVersionNumer" constant added for {$ifdef} use
//                  (3) undocumented function "GetThreadCreatorAddr" added
//                  (4) undocumented functions "GetCrash/ThreadStackTrace" added
//                  (5) online check (pinging google) is disabled by default now
//                  (6) improved support for relative file names (attachments)
//                  (7) internal threads got names now, helps during debugging
//                  (8) "date/time" bug report header field is more exact now
//                  (9) character "'" is allowed in email addresses now
//                  (a) old screenshot file is deleted before new one is saved
//                  (b) screenshot file is now deleted after bug report sending
// 2007-05-21 3.0e  (1) Ctrl-C support added to exception box
//                  (2) improved BCB IntraWeb support
// 2007-03-28 3.0d  (1) action events "eaSend/Save/PrintBugReport2" added
//                      these events are fired *after* the assistants were shown
//                  (2) new action event "eaHelp" fires when user presses F1
//                  (3) 2003 SP1 changed internal critical section structure
//                  (4) SMTP to multiple receivers: subject line got cryptical
//                  (5) "save bug report" button now always shows file dialog
//                  (6) default directory for "save" file dialog is desktop now
//                  (7) GetExceptBoxHandle + SetTopmost functions added
//                  (8) "compiled with" field added to bug report header
// 2006-11-28 3.0c  (1) bug in IMEAttachments.Delete fixed
//                  (2) minor change to improve stack overflow catching
//                  (3) some http uploading bugs fixed
//                  (4) "MESettings.Reload" reloads the madExcept settings
//                  (5) %appversion% and %modversion% added
//                  (6) support for C++ Builder 2006 dynamic RTL added
//                  (7) IDE exception catching sometimes used incorrect settings
//                  (8) "save bug report" dialog default extension is now set
//                  (9) little bug in CloseHandleExceptionThread fixed
//                  (a) Registered Owner/Organzation added to bug report header
//                  (b) UPX fix is applied to madExcept enabled BPLs now, too
//                  (c) new parameter "dontCompleteYet" added to NewException
//                  (d) ISAPI logging didn't work
//                  (e) exception box details look better in 256 colors now
//                  (f) some little improvements for madTraceProcess
//                  (g) plugins can now fill the header columns by using "^"
//                  (h) ListThreads now affects NewException(dontCompleteYet)
//                  (i) new options "DontUseProxy", "NoOnlineCheck", "ForceUtf8"
//                  (j) stack trace improvement for AVs on "strange" addresses
//                  (k) official Vista support
//                  (l) line breaks in exception messages confused except box
//                  (m) process list "session id" column was missing
//                  (n) online check is more reliable now
//                  (o) madExcept attemps to go online, if necessary
// 2006-01-30 3.0b  (1) smtp and http password storage error fixed
//                  (2) support for QueueUserWorkItem threads added
//                  (3) plugin crashes are now logged to the bug report
//                  (4) "IException.GetBugReport" could output incomplete report
//                  (5) manually asking bug reports no longer uses extra threads
//                  (6) two different plugin callbacks supported now
//                  (7) uploading bug fixed (IIS is quite sensitive)
//                  (8) always save bug report -> sent report incomplete
//                  (9) slightly improved thread frame logic
//                  (a) exception box now also shows "public%" and "segment%"
// 2005-11-28 3.0a  (1) send assistant: email syntax is verified now
//                  (2) line breaks in except message are not removed, anymore
//                  (3) canContinue can be reset to "true" if it once was "true"
//                  (4) ExceptActionHandler: "handled := true" didn't work
//                  (5) ExceptActionHandler was called for "stDontSync", only
//                  (6) sometimes an outdated bug report was mailed
//                  (7) "%exceptMsg%": exception message is nicer formatted now
//                  (8) memory leak fixed
//                  (9) dll init/final exception -> incomplete bug report
//                  (a) undocumented global variable "ShowBugReportKey" added
//                  (b) HandleContact/ScreenshotForm OnAction handlers exported
//                  (c) http upload redirection support added
//                  (d) some minor http upload bugs fixed
//                  (e) "exception number" added to bug report header
//                  (f) TThread.Synchronize exception catcher didn't like EAbort
//                  (g) thread exception frame more forgiving now
//                  (h) IMEAttachments.Clear added
//                  (i) madTraceProcess always lists all threads now
//                  (j) bcb support for runtime packages improved
//                  (k) undocumented OnExceptBoxCreate callback added
//                  (l) Close/RestartApplication now waits until mailing is done
//                  (m) wide string settings support added (needed for Passolo)
//                  (n) SMTP client password was read out incorrectly
//                  (o) memory status bigger than 2 GB was returned incorrectly
// 2005-07-17 3.0   this is just a list of the most important changes:
//                  (1) redesigned settings dialog
//                  (2) thread safe assistants
//                  (3) exception box variations
//                  (4) exception filters
//                  (5) resizable exception box with tabs
//                  (6) hyper jump functionality
//                  (7) threaded bug report creation
//                  (8) extended runtime package support
//                  (9) bug report plugins
//                  (a) madExcept settings stored in the resource section
//                  (b) settings accessible at runtime through an IInterface
//                  (c) exception information encapsulated in an IInterface
//                  (d) exception interface is descendent of settings interface
//                  (e) duplicate bug report detection
//                  (f) HTTP upload functionality
//                  (g) new attachment options
//                  (h) madExcept configuration dialog
//                  (i) additional exception context information
//                  (j) send & please wait progress boxes
//                  (k) no own settings for some modules
//                  (l) limit screen shot to our own app windows
//                  (m) bug report sending in background thread
//                  (n) auto save only if bug report doesn't get sent
//                  (o) include minimal debug info only
//                  (p) cpu registers & stack dump
//                  (q) support for UPX and Shrinker
//                  (r) out of memory protection
//                  (s) safecall exception handling
//                  (t) list of running processes
//                  (u) new icons, now adjustable
//                  (v) pausing exception catching
//                  (w) "mail bug report" -> "send bug report"
//                  (x) check whether binary file is corrupt (via crc)
// 2005-07-15 2.7h  (1) bugs fixed in "CheckExceptParams.IsCorrectExceptAddr"
//                  (2) MailAddr supports %appname% now, too
//                  (3) OpenThread doesn't need OS loader lock, anymore
//                  (4) NameThread now also shows effect on the debugger (D7+)
//                  (5) InterceptFinalizeUnits improved (ignores AVs)
//                  (6) DeleteBugReportFile failed when screenShot was enabled
//                  (7) possible race condition in InterceptHttpExtensionProc
//                  (8) custom rtl/vcl packages are automatically supported, now
//                  (9) %exceptMsg% -> Unknown exception -> "Unknown"
//                  (a) "invalid import table" warning only shown in debugger
//                  (b) CreateBugReport now always gets stack for own thread
//                  (c) support for InitializePackage overload (2 params) added
//                  (d) ProcessMainThreadId was not always set correctly
//                  (e) "Abort" handling slightly improved
//                  (f) stTrySyncCallAlways didn't work for freezes
//                  (g) user impersonation problems fixed
// 2005-02-05 2.7g  (1) another bug fixed in hidden exception handling
//                  (2) our process' "allocated memory" added to report header
// 2005-01-30 2.7f  (1) "MainThreadId" in a DLL might not be process' main tid
//                  (2) bug fixed in hidden exception catching
//                  (3) exception seconds and ms added to bug report header
//                  (4) removed spaces from CPU name
// 2004-11-15 2.7e  "Unhandled OS exceptions" catching off by default in Delphi
// 2004-11-08 2.7d  (1) mapi mails get sent to "SMTP:" now
//                  (2) improved situation when exceptObject is invalid/wild
//                  (3) mail subject supports %appname% now
//                  (4) pressed "save" button is hidden only if it makes sense
//                  (5) check for invalid ExceptObject improved
//                  (6) now all dns ips reported by the OS are used
//                  (7) some info functions like "GetHardwareList" exported now
//                  (8) GetThreadName exported now
//                  (9) except callback sync parameters changed
//                  (a) except callback "phase" parameter added
//                  (b) directory for bug report file is created (if necessary)
//                  (c) PauseFreezeCheck is now stackable
//                  (d) pause running delphi/bcb threads totally rewritten
//                  (e) "PauseMeEventually" function added
//                  (f) minor changes for delphi 9 support (only win32)
//                  (g) CreateBugReport reports all it can even if crashes occur
//                  (h) madTraceProcess works for other sessions now, too
//                  (i) new BCB patches added to enhance exception catching
//                  (j) "AddMailAttachments" option added (runtime only for now)
//                  (k) "Message-ID" added to SMTP header
// 2004-08-15 2.7c  (1) hardware list optionally added to bug report
//                  (2) CPU info added to bug report header (w2k and newer)
//                  (3) display mode added to bug report header
//                  (4) improved html output (layout, w3 validity, etc)
//                  (5) suspended threads are marked as such in the bug report
//                  (6) bug report contains information about thread priorities
//                  (7) bde version added to bug report header (if bde is used)
//                  (8) stack not accessible: at least except location is shown
//                  (9) fixed a resource leak in SuspendThreadEx
//                  (a) undocumented "HyperJumpCallback" API added (for Viewer)
//                  (b) only Delphi threads are suspended by madExcept now
//                  (c) MX lookup uses the OS' DNS ip address now (-> firewalls)
//                  (d) callback synchronization sometimes failed unexpectedly
//                  (e) MailSubject now supports %exceptMsg%, too
//                  (f) MAPI: some mail clients didn't accept the receiver
//                  (g) undocumented HookSafeCallExceptions function added
//                  (h) exceptBox: pressing ESC when continue impossible: freeze
//                  (i) if "canContinue" is false, madExcept behaves better now
// 2004-04-25 2.7b  HandleException "currentEbp" param can improve trace quality
// 2004-04-18 2.7a  (1) AMD64 NX: LocalAlloc -> VirtualAlloc (HookedCreateThread)
//                  (2) eaClose/RestartApp: setting "handled" didn't work
//                  (3) MAPI mailing: screenShot.png isn't deleted anymore
//                  (4) %LF% (line feed) added for exception message (ExceptMsg)
//                  (5) TExceptActionHandler: bugReport parameter is "var" now
//                  (6) screenShot + crashedThreadId params added to handlers
//                  (7) support for mailing the bug report to multiple receivers
//                  (8) window menu: resize/minimize/maximize/restore removed
//                  (9) ExceptMsg + FrozenMsg max length increased to 255 chars
//                  (a) added "Content-Type" to the smtp multipart text part
//                  (b) SMTP: responses may come in multiple small chunks now
//                  (c) GetTickCount doesn't overrun now, anymore
//                  (d) ISAPI problems with ISAPIThreadPool fixed
//                  (e) rtl/vcl/clx are only hooked, if they're not hooked yet
//                  (f) MAPI availability check is less strict now
// 2004-03-08 2.7   (1) BugReportFile: "%appname%" sometimes didn't work
//                  (2) strange color schemes are better supported now
//                  (3) %LF% (line feed) added for mail success/failure messages
//                  (4) "pause all running threads" off -> messages get handled
//                  (5) "sync" handlers only get called in main thread context
//                  (6) FPU exceptions can be reenabled after each exception
//                  (7) handling of sync/non-sync events improved a bit
//                  (8) program up time added to bug report header
//                  (9) SetFreezeTimeout function added
//                  (a) during synced handlers: ignore main thread exceptions
//                  (b) ignore exceptions of our private except. handling thread
//                  (c) improved support for EAbort
//                  (d) undocumented "ResetFpuMode" option added
//                  (e) CreateBugReport: additional parameter "showProgressBar"
//                  (f) hidden exceptions: no progress bar is shown anymore
//                  (g) MailAsSMTPServer not default anymore
//                  (h) control chars in the exception message made problems
//                  (i) final. exception sometimes resulted in program restart
//                  (j) console exception handling improved
//                  (k) exception box' title bar now always shows a [x] button
//                  (l) screen shot functionality added
//                  (m) SMTP mailing function now fills the date time field
//                  (n) bug in GetTSClientName fixed
//                  (o) automated support for CGI + ISAPI + IntraWeb 5 - 7 added
//                  (p) exceptions in madExcept's finalization are ignored now
//                  (q) AutoMailBugReport function added for silent mail sending
//                  (r) got rid of non ascii chars in bug report
// 2003-11-18 2.6a  (1) timeout added for SMTP functions
//                  (2) runtime option "AddCmdLineToBugRep" added
//                  (3) critical bug in OpenThread fixed
// 2003-11-16 2.6   (1) Armadillo related bug in CreateThread hook fixed
//                  (2) AutoClipboard property added
//                  (3) AutoMail property reintroduced
//                  (4) due to a bug printing was limited to one page only
//                  (5) HandleHiddenException crashed when "exceptObject = nil"
//                  (6) improved thread naming, this also fixes a memory leak
//                  (7) if callback synchronization failed, the program froze
//                  (8) "AutoDelay := 0" made madExcept crash
//                  (9) invalid "ExceptObject" made madExcept crash
//                  (a) process id and command line added to bug report
//                  (b) dynamically loaded bpls: handling of init exceptions
//                  (c) "created by thread" improved when using runtime packages
//                  (d) "DetectConsole" runtime option added
//                  (e) %exceptMsg% was not expanded for console applications
//                  (f) ExceptMsg string size increased to 200 characters
//                  (g) support for exceptObject classes <> SysUtils.Exception
//                  (h) some changes to avoid freezes while handling exceptions
//                  (i) now each event handler can be synchronized or not
//                  (j) ImNotYetFrozen -> ImNotFrozen
//                  (k) AmOnline + SendSmtpMail functions added
//                  (l) SendMapiMail supports an attachment now
//                  (m) a lot of new mailing options added
//                  (n) TThread.Synchronize exceptions get caught now (D6+D7)
//                  (o) exceptions get counted now -> automatic restart/close
//                  (p) Save+Print now refuse to run during DLL initializion
//                  (q) Save+Print+Mail: button flashes to indicate action
//                  (r) Save+Print+Mail: hourglass mouse cursor while busy
//                  (s) Save+Print+Mail: sound indicates success/failure
//                  (t) "SillyExceptions" don't get bug reports (saves time)
//                  (u) SendMapiMail improved (no receiver, user abort, logon)
// 2003-07-26 2.5   (1) disassembling output now added to bug report
//                  (2) available/total physical memory added to bug report
//                  (3) free disk size is now shown for OS and our start drive
//                  (4) TThread hook was not thread safe (ouch), now it is
//                  (5) some bug report specific options added
//                  (6) address for external exceptions was 1 asm instr. too far
//                  (7) madExcept version is shown in the bug report
//                  (8) bug report print functionality
//                  (9) handled/hidden exceptions can now optionally be caught
//                  (a) ImNotYetFrozen resets the freeze check timer
//                  (b) new options SuspendThreads, AutoClose, BugReportFileSize
//                  (c) automatic exception catching for clx projects
//                  (d) the save dialog doesn't freeze anymore
//                  (e) clipboard functionality didn't work reliably in win2k
//                  (f) box main msg var %exceptMsg% added (autowrap enabled)
//                  (g) box auto layout improved, big icon support "meiBigIcon"
//                  (h) box plays windows default error sound
//                  (i) D7 named threads are supported (name is extracted)
//                  (j) some minor changes in order to support Armadillo
//                  (k) option vars are now short strings instead of char arrays
//                  (l) only 1 close button available -> esc + [x] now supported
//                  (m) madExcept threads run on a higher priority now
//                  (n) all button action functions exports added
//                  (o) exception notification now uses pipe instead of window
//                  (p) system up time added to bug report
//                  (q) AutoContinue + AutoDelay options added
//                  (r) terminal server client name added to bug report
//                  (s) OwnerDrawButtons option added
//                  (t) support for FinalBuilder added (in form of a FB action)
// 2002-12-05 2.3a  (1) complain if memory manager changed from init. -> final.
//                  (2) user name added to bug report header
//                  (3) "currentEsp" added to HandleException and CreateBugReport
//                      this should hopefully improve the stack trace quality
//                  (4) avoiding of handled exceptions when running inside of IDE
//                  (5) don't show exception box: continue/close were swapped
//                  (6) except box layout inconsistencies fixed
//                  (7) BugReportFile now also supports the %appname% variable
// 2002-11-14 2.3   (1) several changes to integrate the rewritten madStackTrace
//                  (2) ICriticalSection -> TRTLCriticalSection reduces footprint
//                  (3) CloseCreateThreadHook was not complete
//                  (4) no further unhandled exceptions during exception handling
//                  (5) system hooks are undone during finalization now
//                  (6) apptype console: no GUI box anymore, WriteLn instead
//                  (7) function exported for madTraceProcess tool
//                  (8) Automatically save bug report without path -> start path
//                  (9) unthreaded MAPI mailing again to improve fail detection
// 2002-10-22 2.2b  SaveBugReport no go in 95/98, API structure was too new/long
// 2002-10-18 2.2a  (1) forgot to remove test code from SendShellMail (dumb me)
//                  (2) got rid of LoadImage, it returned a shifted image in NT4
//                  (3) escape eventually destroyed the bug report detail memo
// 2002-10-12 2.2   (1) delphi 7 support
//                  (2) automatic exception catching in TThread works fine now
//                  (3) leak fixes stopped madTraceProcess from working
//                  (4) tweaked the problem "can we continue after an exception?"
//                  (5) the exception box's title bar is now freely adjustable
//                  (6) class name of TThread threads added to bug report
//                  (7) thread creator added to stack trace as bottom stack item
//                  (8) fixed some little leaks
//                  (9) bug report reformatted, module list added
//                  (a) exception box gets much bigger, if the report is shown
//                  (b) sometimes the except box didn't show up in finalization
//                      because Windows destroyed our HandleExceptionWnd window
//                  (c) mailto now uses CreateProcess instead of ShellExecute
//                      as a result the mail body length is not limited anymore
//                  (d) some tricks to avoid freezing when mailing with MAPI
//                  (e) CreateThread is now hooked in all modules/packages
//                  (f) new true color button bitmaps with 8 bit alpha channel
//                  (g) you can now store custom icons for the exception box
// 2002-08-02 2.1d  Init/CloseAntiFreeze exported for use in NT services
// 2002-07-16 2.1c  CloseHandleExceptionThread froze dynamic dlls during unload
// 2002-06-14 2.1b  (1) AntiFreezeCheck is turned off, if window can't be created
//                  (2) little NT4 bug workaround, see TExceptionBox.Create
//                  (3) support for runtime package projects with only rtl (D6+)
//                  (4) resource/memory leaks fixed
//                  (5) instead of entry point patching the initialization order
//                      of the units SysUtils/madTools/madExcept is now changed
//                      this moves some hacks from the binary into the IDE wizard
//                      and more exceptions get caught now during finalization
//                  (6) when a thread closes, its name gets automatically del'ed
// 2002-02-24 2.1a  (1) ShowException exported (needed by madTraceProcess)
//                  (2) bug report suppresses madTraceProcess.dll
//                  (2) mail button is now also available without email address
//                  (3) CreateThread hook was installed too often
// 2002-02-08 2.1   (1) madExcept now also runs 100% fine with runtime packages
//                  (2) "save bug report" button added + auto save option
//                  (3) email address max length increased to 75
//                  (4) email subject max length increased to 50
// 2002-01-22 2.0f  kernel32.OpenThread is now used when available
// 2001-11-13 2.0e  (1) new threads (CreateThread) are now hooked automatically
//                  (2) the new GetThreadList-NT worked on XP, but failed on NT4
// 2001-10-13 2.0d  (1) GetThreadList-NT failed if too many threads were running
//                  (2) if GetThreadList failed, the initialization crashed
// 2001-08-13 2.0c  time calculations corrected (time zones etc)
// 2001-08-09 2.0b  WM_SETFONT font converted to integer to avoid range errors
// 2001-08-03 2.0a  (1) serious bug in NameThread fixed (wrong allocation size)
//                  (2) SendShellMail now supports line breaks (thanks, Raymond!)
//                      so we can totally get rid of the "please press Ctrl+V"
// 2001-07-22 2.0   (1) new exception box with customizable buttons & messages
//                  (2) extended bug report
//                  (3) restart button or even automatic restart possible
//                  (4) callbacks for every exception action
//                  (5) integrated mail functionality (both mapi & ShellExecute)
//                  (6) exception handlers can be synchronized
//                  (7) main thread freeze detection
//                  (8) everything can be configured by the IDE wizard
//                  (9) during exception handling the other threads are paused
// 2001-06-10 1.5a  "InitExceptionHandling" got faster
// 2001-04-30 1.5   (1) minor changes in order to get rid of SysUtils
//                  (2) "InitExceptionHandling" now called in initialization
//                  (3) automatic initialization as early as possible
//                  (4) unhandled runtime errors are finally also caught (!!)
// 2000-11-24 1.4e  bugfix in 1.4d was faulty, refix, now it really works
// 2000-11-13 1.4d  bug with ExceptProcAddr fixed

unit madExcept;

{$I mad.inc} {$W-}

{ $define log}

interface

uses Windows, madStackTrace, madDisAsm, madTypes, madNVAssistant, madNVBitmap, madNVPrgrAlert;

// ***************************************************************

const
  CMadExceptVersionString : PAnsiChar = '4.0.17';
  CMadExceptVersionNumber = $04001100;

// ***************************************************************
// settings interfaces

type
  // forward
  IMEFields      = interface;
  IMEAttachments = interface;

  // types needed by "IMESettings" properties
  TMEButton = (bSendBugReport, bSaveBugReport, bPrintBugReport, bShowBugReport,
               bContinueApplication, bRestartApplication, bCloseApplication);
  TMEDupDef = (ddExceptAddrIdentical, ddCrashStackIdentical, ddAllStacksIdentical);
  TMEShowSetting = (ssFullBox, ssAssistant, ssDetailBox, ssSimpleBox, ssNothing);

  // this interface is the basic settings interface
  // it's used for global settings (per module)
  // also it's part of the "IMEException" exception interface
  IMESettings = interface ['{27DBC590-890F-463E-8D05-32E33584119F}']
    function  Module  : HMODULE;

    // ON EXCEPTION AUTO ACTIONS

    // various actions - automatically save bug report
    function  GetAutoSave : boolean;
    procedure SetAutoSave (value: boolean);
    property  AutoSave : boolean read GetAutoSave write SetAutoSave; // default true
    // various actions - only if bug report doesn't get sent
    function  GetAutoSaveIfNotSent : boolean;
    procedure SetAutoSaveIfNotSent (value: boolean);
    property  AutoSaveIfNotSent : boolean read GetAutoSaveIfNotSent write SetAutoSaveIfNotSent; // default true
    // various actions - automatically send bug report
    function  GetAutoSend : boolean;
    procedure SetAutoSend (value: boolean);
    property  AutoSend : boolean read GetAutoSend write SetAutoSend; // default false
    // various actions - show progress box during auto send
    function  GetAutoSendPrgrBox : boolean;
    procedure SetAutoSendPrgrBox (value: boolean);
    property  AutoSendPrgrBox : boolean read GetAutoSendPrgrBox write SetAutoSendPrgrBox; // default false
    // various actions - copy bug report to clipboard
    function  GetAutoClipboard : boolean;
    procedure SetAutoClipboard (value: boolean);
    property  AutoClipboard : boolean read GetAutoClipboard write SetAutoClipboard; // default false
    // various actions - pause all running delphi/bcb threads
    function  GetSuspendThreads : boolean;
    procedure SetSuspendThreads (value: boolean);
    property  SuspendThreads : boolean read GetSuspendThreads write SetSuspendThreads; // default false

    // if madExcept is busy while no window is visible - show "please wait" box
    function  GetShowPleaseWaitBox : boolean;
    procedure SetShowPleaseWaitBox (value: boolean);
    property  ShowPleaseWaitBox : boolean read GetShowPleaseWaitBox write SetShowPleaseWaitBox; // default true

    // application control - automatically continue application
    function  GetAutoContinue : boolean;
    procedure SetAutoContinue (value: boolean);
    property  AutoContinue : boolean read GetAutoContinue write SetAutoContinue; // default false
    // application control - automatically restart application
    // 0 = off; 1 = at once; xxx = after 10 crashes in xxx seconds
    function  GetAutoRestart : dword;
    procedure SetAutoRestart (value: dword);
    property  AutoRestart : dword read GetAutoRestart write SetAutoRestart; // default 0
    // application control - automatically close application
    // 0 = off; 1 = at once; xxx = after 10 crashes in xxx seconds
    function  GetAutoClose : dword;
    procedure SetAutoClose (value: dword);
    property  AutoClose : dword read GetAutoClose write SetAutoClose; // default 0

    // application control - progress delay  (runtime only option)
    function  GetAutoDelay : dword;
    procedure SetAutoDelay (value: dword);
    property  AutoDelay : dword read GetAutoDelay write SetAutoDelay; // default 60

    // EXCEPTION BOX SETTINGS

    // button configuration - "send bug report" visible
    // default: everything visible except SaveBugReport and PrintBugReport
    function      GetSendBtnVisible : boolean;
    function      GetSaveBtnVisible : boolean;
    function     GetPrintBtnVisible : boolean;
    function      GetShowBtnVisible : boolean;
    function  GetContinueBtnVisible : boolean;
    function   GetRestartBtnVisible : boolean;
    function     GetCloseBtnVisible : boolean;
    procedure     SetSendBtnVisible (value: boolean);
    procedure     SetSaveBtnVisible (value: boolean);
    procedure    SetPrintBtnVisible (value: boolean);
    procedure     SetShowBtnVisible (value: boolean);
    procedure SetContinueBtnVisible (value: boolean);
    procedure  SetRestartBtnVisible (value: boolean);
    procedure    SetCloseBtnVisible (value: boolean);
    property     SendBtnVisible : boolean read     GetSendBtnVisible write     SetSendBtnVisible;
    property     SaveBtnVisible : boolean read     GetSaveBtnVisible write     SetSaveBtnVisible;
    property    PrintBtnVisible : boolean read    GetPrintBtnVisible write    SetPrintBtnVisible;
    property     ShowBtnVisible : boolean read     GetShowBtnVisible write     SetShowBtnVisible;
    property ContinueBtnVisible : boolean read GetContinueBtnVisible write SetContinueBtnVisible;
    property  RestartBtnVisible : boolean read  GetRestartBtnVisible write  SetRestartBtnVisible;
    property    CloseBtnVisible : boolean read    GetCloseBtnVisible write    SetCloseBtnVisible;
    // button configuration - button focus
    function  GetFocusedButton : TMEButton;
    procedure SetFocusedButton (value: TMEButton);
    property  FocusedButton : TMEButton read GetFocusedButton write SetFocusedButton; // default mebSendBugReport
    // button configuration - send assistant
    function  GetSendAssistant : UnicodeString;
    procedure SetSendAssistant (const value: UnicodeString);
    property  SendAssistant : UnicodeString read GetSendAssistant write SetSendAssistant; // default 'SendAssistant'
    // button configuration - save assistant
    function  GetSaveAssistant : UnicodeString;
    procedure SetSaveAssistant (const value: UnicodeString);
    property  SaveAssistant : UnicodeString read GetSaveAssistant write SetSaveAssistant; // default 'SaveAssistant'
    // button configuration - print assistant
    function  GetPrintAssistant : UnicodeString;
    procedure SetPrintAssistant (const value: UnicodeString);
    property  PrintAssistant : UnicodeString read GetPrintAssistant write SetPrintAssistant; // default 'PrintAssistant'

    // various options - automatically show bug report
    function  GetAutoShowBugReport : boolean;
    procedure SetAutoShowBugReport (value: boolean);
    property  AutoShowBugReport : boolean read GetAutoShowBugReport write SetAutoShowBugReport; // default false
    // various options - show standard buttons instead of fading owner draw buttons
    function  GetNoOwnerDrawButtons : boolean;
    procedure SetNoOwnerDrawButtons (value: boolean);
    property  NoOwnerDrawButtons : boolean read GetNoOwnerDrawButtons write SetNoOwnerDrawButtons; // default false

    // EMAIL & UPLOAD SETTINGS

    // send settings - send bug report in background
    function  GetSendInBackground : boolean;
    procedure SetSendInBackground (value: boolean);
    property  SendInBackground : boolean read GetSendInBackground write SetSendInBackground; // default true
    // send settings - mail receiver(s)
    function  GetMailAddr : UnicodeString;
    procedure SetMailAddr (const value: UnicodeString);
    property  MailAddr : UnicodeString read GetMailAddr write SetMailAddr; // default ''

    // send settings - upload to web server - FogBogz
    function  GetUploadToFogBugz : boolean;
    procedure SetUploadToFogBugz (value: boolean);
    property  UploadToFogBugz : boolean read GetUploadToFogBugz write SetUploadToFogBugz; // default false
    // send settings - upload to web server - BugZilla
    function  GetUploadToBugZilla : boolean;
    procedure SetUploadToBugZilla (value: boolean);
    property  UploadToBugZilla : boolean read GetUploadToBugZilla write SetUploadToBugZilla; // default false
    // send settings - upload to web server - Mantis
    function  GetUploadToMantis : boolean;
    procedure SetUploadToMantis (value: boolean);
    property  UploadToMantis : boolean read GetUploadToMantis write SetUploadToMantis; // default false
    // send settings - upload to web server - custom script
    function  GetUploadToCustomScript : boolean;
    procedure SetUploadToCustomScript (value: boolean);
    property  UploadToCustomScript : boolean read GetUploadToCustomScript write SetUploadToCustomScript; // default false
    // send settings - upload to web server - web server
    function  GetHttpServer : AnsiString;
    procedure SetHttpServer (const value: AnsiString);
    property  HttpServer : AnsiString read GetHttpServer write SetHttpServer; // default ''
    // send settings - upload to web server - encrypt
    function  GetHttpSsl : boolean;
    procedure SetHttpSsl (value: boolean);
    property  HttpSsl : boolean read GetHttpSsl write SetHttpSsl; // default false
    // send settings - upload to web server - port
    function  GetHttpPort : dword;
    procedure SetHttpPort (value: dword);
    property  HttpPort : dword read GetHttpPort write SetHttpPort; // default 0 = auto
    // send settings - upload to web server - user name (http auth)
    function  GetHttpAccount : UnicodeString;
    procedure SetHttpAccount (const value: UnicodeString);
    property  HttpAccount : UnicodeString read GetHttpAccount write SetHttpAccount; // default ''
    // send settings - upload to web server - password (http auth)
    function  GetHttpPassword : UnicodeString;
    procedure SetHttpPassword (const value: UnicodeString);
    property  HttpPassword : UnicodeString read GetHttpPassword write SetHttpPassword; // default ''
    // send settings - upload to web server - account (bug tracker)
    function  GetBugTrackerAccount : UnicodeString;
    procedure SetBugTrackerAccount (const value: UnicodeString);
    property  BugTrackerAccount : UnicodeString read GetBugTrackerAccount write SetBugTrackerAccount; // default ''
    // send settings - upload to web server - password (bug tracker)
    function  GetBugTrackerPassword : UnicodeString;
    procedure SetBugTrackerPassword (const value: UnicodeString);
    property  BugTrackerPassword : UnicodeString read GetBugTrackerPassword write SetBugTrackerPassword; // default ''
    // send settings - upload to web server - project (bug tracker)
    function  GetBugTrackerProject : UnicodeString;
    procedure SetBugTrackerProject (const value: UnicodeString);
    property  BugTrackerProject : UnicodeString read GetBugTrackerProject write SetBugTrackerProject; // default ''
    // send settings - upload to web server - area (bug tracker)
    function  GetBugTrackerArea : UnicodeString;
    procedure SetBugTrackerArea (const value: UnicodeString);
    property  BugTrackerArea : UnicodeString read GetBugTrackerArea write SetBugTrackerArea; // default ''
    // send settings - upload to web server - assign to (bug tracker)
    function  GetBugTrackerAssignTo : UnicodeString;
    procedure SetBugTrackerAssignTo (const value: UnicodeString);
    property  BugTrackerAssignTo : UnicodeString read GetBugTrackerAssignTo write SetBugTrackerAssignTo; // default ''

    // send settings - send via SMTP - act as SMTP server
    function  GetMailAsSmtpServer : boolean;
    procedure SetMailAsSmtpServer (value: boolean);
    property  MailAsSmtpServer : boolean read GetMailAsSmtpServer write SetMailAsSmtpServer; // default false
    // send settings - send via SMTP - act as SMTP client
    function  GetMailAsSmtpClient : boolean;
    procedure SetMailAsSmtpClient (value: boolean);
    property  MailAsSmtpClient : boolean read GetMailAsSmtpClient write SetMailAsSmtpClient; // default false
    // send settings - send via SMTP - SMTP server
    function  GetSmtpServer : AnsiString;
    procedure SetSmtpServer (const value: AnsiString);
    property  SmtpServer : AnsiString read GetSmtpServer write SetSmtpServer; // default ''
    // send settings - send via SMTP - SSL
    function  GetSmtpSsl : boolean;
    procedure SetSmtpSsl (value: boolean);
    property  SmtpSsl : boolean read GetSmtpSsl write SetSmtpSsl; // default false
    // send settings - send via SMTP - TLS
    function  GetSmtpTls : boolean;
    procedure SetSmtpTls (value: boolean);
    property  SmtpTls : boolean read GetSmtpTls write SetSmtpTls; // default false
    // send settings - send via SMTP - port
    function  GetSmtpPort : dword;
    procedure SetSmtpPort (value: dword);
    property  SmtpPort : dword read GetSmtpPort write SetSmtpPort; // default 25
    // send settings - send via SMTP - account
    function  GetSmtpAccount : UnicodeString;
    procedure SetSmtpAccount (const value: UnicodeString);
    property  SmtpAccount : UnicodeString read GetSmtpAccount write SetSmtpAccount; // default ''
    // send settings - send via SMTP - password
    function  GetSmtpPassword : UnicodeString;
    procedure SetSmtpPassword (const value: UnicodeString);
    property  SmtpPassword : UnicodeString read GetSmtpPassword write SetSmtpPassword; // default ''

    // send settings - use local mail client - try to contact the mail client via MAPI
    function  GetMailViaMapi : boolean;
    procedure SetMailViaMapi (value: boolean);
    property  MailViaMapi : boolean read GetMailViaMapi write SetMailViaMapi; // default true
    // send settings - use local mail client - try to contact the mail client via mailto
    function  GetMailViaMailto : boolean;
    procedure SetMailViaMailto (value: boolean);
    property  MailViaMailto : boolean read GetMailViaMailto write SetMailViaMailto; // default true

    // runtime only settings - SMTP mail sender
    function  GetMailFrom : UnicodeString;
    procedure SetMailFrom (const value: UnicodeString);
    property  MailFrom : UnicodeString read GetMailFrom write SetMailFrom; // default ''
    // runtime only settings - additional fields for http uploads
    function  GetAdditionalFields : IMEFields;
    property  AdditionalFields : IMEFields read GetAdditionalFields;

    // ATTACHMENTS SETTINGS

    // bug report & screen shot attachments - attach bug report
    function  GetAttachBugReport : boolean;
    procedure SetAttachBugReport (value: boolean);
    property  AttachBugReport : boolean read GetAttachBugReport write SetAttachBugReport; // default true
    // bug report & screen shot attachments - attach bug report file
    function  GetAttachBugReportFile : boolean;
    procedure SetAttachBugReportFile (value: boolean);
    property  AttachBugReportFile : boolean read GetAttachBugReportFile write SetAttachBugReportFile; // default true
    // bug report & screen shot attachments - empty bug report file afterwards
    function  GetDeleteBugReportFile : boolean;
    procedure SetDeleteBugReportFile (value: boolean);
    property  DeleteBugReportFile : boolean read GetDeleteBugReportFile write SetDeleteBugReportFile; // default true
    // file names & zip configuration - bug report send as
    function  GetBugReportSendAs : UnicodeString;
    procedure SetBugReportSendAs (const value: UnicodeString);
    property  BugReportSendAs : UnicodeString read GetBugReportSendAs write SetBugReportSendAs; // default 'bugreport.mbr'
    // file names & zip configuration - bug report zip
    function  GetBugReportZip : UnicodeString;
    procedure SetBugReportZip (const value: UnicodeString);
    property  BugReportZip : UnicodeString read GetBugReportZip write SetBugReportZip; // default ''
    // bug report file & screen shot attachments - attach screen shot
    // 0 = none; 4 = 16 grays; 8 = 256 cols; xx * 1024 = try to keep the size < xx KB
    function  GetScreenShotDepth : integer;
    procedure SetScreenShotDepth (value: integer);
    property  ScreenShotDepth : integer read GetScreenShotDepth write SetScreenShotDepth; // default 8
    // bug report file & screen shot attachments - capture windows of the current application only
    function  GetScreenShotAppOnly : boolean;
    procedure SetScreenShotAppOnly (value: boolean);
    property  ScreenShotAppOnly : boolean read GetScreenShotAppOnly write SetScreenShotAppOnly; // default false
    // file names & zip configuration - screen shot send as
    function  GetScreenShotSendAs : UnicodeString;
    procedure SetScreenShotSendAs (const value: UnicodeString);
    property  ScreenShotSendAs : UnicodeString read GetScreenShotSendAs write SetScreenShotSendAs; // default 'screenshot.png'
    // file names & zip configuration - screen shot zip
    function  GetScreenShotZip : UnicodeString;
    procedure SetScreenShotZip (const value: UnicodeString);
    property  ScreenShotZip : UnicodeString read GetScreenShotZip write SetScreenShotZip; // default ''
    // file names & zip configuration - also attach this
    function  GetAdditionalAttachments : IMEAttachments;
    property  AdditionalAttachments : IMEAttachments read GetAdditionalAttachments;

    // SAVE SETTINGS

    // basic bug report file settings - bug report file
    function  GetBugReportFile : UnicodeString;
    procedure SetBugReportFile (const value: UnicodeString);
    property  BugReportFile : UnicodeString read GetBugReportFile write SetBugReportFile; // default 'bugreport.mbr'
    // basic bug report file settings - append bug reports
    function  GetAppendBugReports : boolean;
    procedure SetAppendBugReports (value: boolean);
    property  AppendBugReports : boolean read GetAppendBugReports write SetAppendBugReports; // default true
    // basic bug report file settings - bug report bug max file size
    function  GetBugReportFileSize : dword;
    procedure SetBugReportFileSize (value: dword);
    property  BugReportFileSize : dword read GetBugReportFileSize write SetBugReportFileSize; // default 100000
    // basic bug report file settings - don't save duplicate exceptions
    function  GetNoDupExcepts : boolean;
    procedure SetNoDupExcepts (value: boolean);
    property  NoDupExcepts : boolean read GetNoDupExcepts write SetNoDupExcepts; // default true
    // basic bug report file settings - don't save duplicate main thread freezings
    function  GetNoDupFreezes : boolean;
    procedure SetNoDupFreezes (value: boolean);
    property  NoDupFreezes : boolean read GetNoDupFreezes write SetNoDupFreezes; // default true

    // "duplicate exceptions" definition
    function  GetDupExceptDef : TMEDupDef;
    procedure SetDupExceptDef (value: TMEDupDef);
    property  DupExceptDef : TMEDupDef read GetDupExceptDef write SetDupExceptDef; // default meddCrashStackIdentical
    // "duplicate main thread freezings" definition
    function  GetDupFreezeDef : TMEDupDef;
    procedure SetDupFreezeDef (value: TMEDupDef);
    property  DupFreezeDef : TMEDupDef read GetDupFreezeDef write SetDupFreezeDef; // default meddAllStacksIdentical

    // BUG REPORT SETTINGS

    // what to you want to be contained in the bug report - callstack of all running threads
    function  GetListThreads : boolean;
    procedure SetListThreads (value: boolean);
    property  ListThreads : boolean read GetListThreads write SetListThreads; // default true
    // what to you want to be contained in the bug report - cpu registers
    function  GetShowCpuRegisters : boolean;
    procedure SetShowCpuRegisters (value: boolean);
    property  ShowCpuRegisters : boolean read GetShowCpuRegisters write SetShowCpuRegisters; // default true
    // what to you want to be contained in the bug report - stack dump
    function  GetShowStackDump : boolean;
    procedure SetShowStackDump (value: boolean);
    property  ShowStackDump : boolean read GetShowStackDump write SetShowStackDump; // default true
    // what to you want to be contained in the bug report - exception location disassembly
    function  GetShowDisAsm : boolean;
    procedure SetShowDisAsm (value: boolean);
    property  ShowDisAsm : boolean read GetShowDisAsm write SetShowDisAsm; // default true

    // callstack options - hide callstack items which have no line number information
    function  GetHideUglyItems : boolean;
    procedure SetHideUglyItems (value: boolean);
    property  HideUglyItems : boolean read GetHideUglyItems write SetHideUglyItems; // default false
    // callstack options - show address offset to the beginning of the procedure
    function  GetShowRelativeAddrs : boolean;
    procedure SetShowRelativeAddrs (value: boolean);
    property  ShowRelativeAddrs : boolean read GetShowRelativeAddrs write SetShowRelativeAddrs; // default true
    // callstack options - show line number offset to the beginning of the procedure
    function  GetShowRelativeLines : boolean;
    procedure SetShowRelativeLines (value: boolean);
    property  ShowRelativeLines : boolean read GetShowRelativeLines write SetShowRelativeLines; // default true

    // disassembly fine tuning - format disassembly output
    function  GetFormatDisassembly : boolean;
    procedure SetFormatDisassembly (value: boolean);
    property  FormatDisassembly : boolean read GetFormatDisassembly write SetFormatDisassembly; // default false
    // disassembly fine tuning - limit number of asm instructions  (above & below exception location)
    function  GetLimitDisassembly : integer;
    procedure SetLimitDisassembly (value: integer);
    property  LimitDisassembly : integer read GetLimitDisassembly write SetLimitDisassembly; // default 5

    // registered plugins
    function  GetPluginEnabled (const plugin: UnicodeString) : boolean;
    procedure SetPluginEnabled (const plugin: UnicodeString; value: boolean);
    property  PluginEnabled [const plugin: UnicodeString] : boolean read GetPluginEnabled write SetPluginEnabled;

    // still supported, but not adjustable in settings GUI, anymore
    function  VersionVar : UnicodeString; // default ''

    // Assistant CREATOR

    // create an instance of the assistant with the specified name
    function  GetAssistant (const name: UnicodeString) : INVAssistant;

    // CUSTOM STRINGS

    // except box - title bar
    function  GetTitleBar : UnicodeString;
    procedure SetTitleBar (const value: UnicodeString);
    property  TitleBar : UnicodeString read GetTitleBar write SetTitleBar; // default '%appname%'
    // except box - exception message
    // default: 'An error occurred in the application.'
    function  GetExceptMsg : UnicodeString;
    procedure SetExceptMsg (const value: UnicodeString);
    property  ExceptMsg : UnicodeString read GetExceptMsg write SetExceptMsg;
    // except box - frozen message
    // default: 'The application seems to be frozen.'
    function  GetFrozenMsg : UnicodeString;
    procedure SetFrozenMsg (const value: UnicodeString);
    property  FrozenMsg : UnicodeString read GetFrozenMsg write SetFrozenMsg;
    // except box - bit fault message
    // default: 'The file "%modname%" seems to be corrupt!'
    function  GetBitFaultMsg : UnicodeString;
    procedure SetBitFaultMsg (const value: UnicodeString);
    property  BitFaultMsg : UnicodeString read GetBitFaultMsg write SetBitFaultMsg;
    // except box - button captions
    // defaults: 'send/save/print/show bug report', 'continue/restart/close application'
    function      GetSendBtnCaption : UnicodeString;
    function      GetSaveBtnCaption : UnicodeString;
    function     GetPrintBtnCaption : UnicodeString;
    function      GetShowBtnCaption : UnicodeString;
    function  GetContinueBtnCaption : UnicodeString;
    function   GetRestartBtnCaption : UnicodeString;
    function     GetCloseBtnCaption : UnicodeString;
    procedure     SetSendBtnCaption (const value: UnicodeString);
    procedure     SetSaveBtnCaption (const value: UnicodeString);
    procedure    SetPrintBtnCaption (const value: UnicodeString);
    procedure     SetShowBtnCaption (const value: UnicodeString);
    procedure SetContinueBtnCaption (const value: UnicodeString);
    procedure  SetRestartBtnCaption (const value: UnicodeString);
    procedure    SetCloseBtnCaption (const value: UnicodeString);
    property     SendBtnCaption : UnicodeString read     GetSendBtnCaption write     SetSendBtnCaption;
    property     SaveBtnCaption : UnicodeString read     GetSaveBtnCaption write     SetSaveBtnCaption;
    property    PrintBtnCaption : UnicodeString read    GetPrintBtnCaption write    SetPrintBtnCaption;
    property     ShowBtnCaption : UnicodeString read     GetShowBtnCaption write     SetShowBtnCaption;
    property ContinueBtnCaption : UnicodeString read GetContinueBtnCaption write SetContinueBtnCaption;
    property  RestartBtnCaption : UnicodeString read  GetRestartBtnCaption write  SetRestartBtnCaption;
    property    CloseBtnCaption : UnicodeString read    GetCloseBtnCaption write    SetCloseBtnCaption;

    // message box - button captions
    // defaults: 'OK/Details'
    function       GetOkBtnCaption : UnicodeString;
    function  GetDetailsBtnCaption : UnicodeString;
    procedure      SetOkBtnCaption (const value: UnicodeString);
    procedure SetDetailsBtnCaption (const value: UnicodeString);
    property          OkBtnCaption : UnicodeString read      GetOkBtnCaption write      SetOkBtnCaption;
    property     DetailsBtnCaption : UnicodeString read GetDetailsBtnCaption write SetDetailsBtnCaption;

    // please wait box - strings
    // defaults: 'Information/Please wait a moment...'
    function  GetPleaseWaitTitle : UnicodeString;
    function  GetPleaseWaitText  : UnicodeString;
    procedure SetPleaseWaitTitle (const value: UnicodeString);
    procedure SetPleaseWaitText  (const value: UnicodeString);
    property     PleaseWaitTitle : UnicodeString read GetPleaseWaitTitle write SetPleaseWaitTitle;
    property     PleaseWaitText  : UnicodeString read GetPleaseWaitText  write SetPleaseWaitText;

    // send - bug tracker title
    // default: '%appname%, %exceptMsg%'
    function  GetBugTrackerTitle : UnicodeString;
    procedure SetBugTrackerTitle (const value: UnicodeString);
    property  BugTrackerTitle : UnicodeString read GetBugTrackerTitle write SetBugTrackerTitle;
    // send - bug tracker description
    // default: 'error details: ' + #$D#$A + '%errorDetails%'
    function  GetBugTrackerDescription : UnicodeString;
    procedure SetBugTrackerDescription (const value: UnicodeString);
    property  BugTrackerDescription : UnicodeString read GetBugTrackerDescription write SetBugTrackerDescription;
    // send - mail subject
    // default: 'bug report'
    function  GetMailSubject : UnicodeString;
    procedure SetMailSubject (const value: UnicodeString);
    property  MailSubject : UnicodeString read GetMailSubject write SetMailSubject;
    // send - mail body
    // default: 'please find the bug report attached'
    function  GetMailBody : UnicodeString;
    procedure SetMailBody (const value: UnicodeString);
    property  MailBody : UnicodeString read GetMailBody write SetMailBody;
    // send - send box title
    // default: 'Sending bug report...'
    function  GetSendBoxTitle : UnicodeString;
    procedure SetSendBoxTitle (const value: UnicodeString);
    property  SendBoxTitle : UnicodeString read GetSendBoxTitle write SetSendBoxTitle;
    // send - prepare attachments
    // default: 'Preparing attachments...'
    function  GetPrepareAttachMsg : UnicodeString;
    procedure SetPrepareAttachMsg (const value: UnicodeString);
    property  PrepareAttachMsg : UnicodeString read GetPrepareAttachMsg write SetPrepareAttachMsg;
    // send - mx lookup
    // default: 'Searching for mail server...'
    function  GetMxLookupMsg : UnicodeString;
    procedure SetMxLookupMsg (const value: UnicodeString);
    property  MxLookupMsg : UnicodeString read GetMxLookupMsg write SetMxLookupMsg;
    // send - server connect
    // default: 'Connecting to server...'
    function  GetConnectMsg : UnicodeString;
    procedure SetConnectMsg (const value: UnicodeString);
    property  ConnectMsg : UnicodeString read GetConnectMsg write SetConnectMsg;
    // send - send mail
    // default: 'Sending mail...'
    function  GetSendMailMsg : UnicodeString;
    procedure SetSendMailMsg (const value: UnicodeString);
    property  SendMailMsg : UnicodeString read GetSendMailMsg write SetSendMailMsg;
    // send - set http fields
    // default: 'Setting fields...'
    function  GetFieldsMsg : UnicodeString;
    procedure SetFieldsMsg (const value: UnicodeString);
    property  FieldsMsg : UnicodeString read GetFieldsMsg write SetFieldsMsg;
    // send - sending attachments
    // default: 'Sending attachments...'
    function  GetSendAttachMsg : UnicodeString;
    procedure SetSendAttachMsg (const value: UnicodeString);
    property  SendAttachMsg : UnicodeString read GetSendAttachMsg write SetSendAttachMsg;
    // send - finalization
    // default: 'Finalizing...'
    function  GetSendFinalizeMsg : UnicodeString;
    procedure SetSendFinalizeMsg (const value: UnicodeString);
    property  SendFinalizeMsg : UnicodeString read GetSendFinalizeMsg write SetSendFinalizeMsg;
    // send - failure message
    // default: 'Sorry, sending the bug report didn''t work.'
    function  GetSendFailureMsg : UnicodeString;
    procedure SetSendFailureMsg (const value: UnicodeString);
    property  SendFailureMsg : UnicodeString read GetSendFailureMsg write SetSendFailureMsg;
  end;

  // this interface adds some more settings, which are only available globally
  IMEModuleSettings = interface (IMESettings) ['{E2196B25-D73A-4F69-B79B-D65539763B31}']
    function  IsValid : boolean;
    function  Enabled : boolean;

    // BASIC SETTINGS

    // general options - link in madExcept settings
    function  LinkInSettings : boolean; // default true
    // general options - link in function names and line numbers
    function  LinkInMapFile : boolean; // default false

    // runtime checks - check whether exe/dll file is corrupt (via crc)
    function  CheckFileCrc : boolean; // default true
    // runtime checks - check for frozen main thread
    function  CheckForFreeze : boolean; // default false
    // runtime checks - freeze timeout (sec)
    function  FreezeTimeout : dword; // default 60

    // windows logo program - conform to "windows logo" requirements
    function  GetWindowsLogo : boolean; // default false
    procedure SetWindowsLogo (value: boolean);
    property  WindowsLogo : boolean read GetWindowsLogo write SetWindowsLogo;

    // active error search - report resource leaks
    function  ReportLeaks : boolean; // default false
    // active error search - instantly crash on buffer overrun
    function  CrashOnOverrun : boolean;
    // active error search - instantly crash on buffer underrun
    function  CrashOnUnderrun : boolean;

    // EXCEPTION FILTER

    // exception class filter - classes
    function  GetFilter1Classes : UnicodeString;
    function  GetFilter2Classes : UnicodeString;
    procedure SetFilter1Classes (const value: UnicodeString);
    procedure SetFilter2Classes (const value: UnicodeString);
    property  Filter1Classes : UnicodeString read GetFilter1Classes write SetFilter1Classes; // default 'EDBEditError'
    property  Filter2Classes : UnicodeString read GetFilter2Classes write SetFilter2Classes; // default ''
    // exception class filter - don't create a bug report
    function  GetFilter1NoBugReport : boolean;
    function  GetFilter2NoBugReport : boolean;
    function  GetGeneralNoBugReport : boolean;
    procedure SetFilter1NoBugReport (value: boolean);
    procedure SetFilter2NoBugReport (value: boolean);
    procedure SetGeneralNoBugReport (value: boolean);
    property  Filter1NoBugReport : boolean read GetFilter1NoBugReport write SetFilter1NoBugReport; // default true
    property  Filter2NoBugReport : boolean read GetFilter2NoBugReport write SetFilter2NoBugReport; // default false
    property  GeneralNoBugReport : boolean read GetGeneralNoBugReport write SetGeneralNoBugReport; // default false
    // exception class filter - don't create a screen shot
    function  GetFilter1NoScreenShot : boolean;
    function  GetFilter2NoScreenShot : boolean;
    function  GetGeneralNoScreenShot : boolean;
    procedure SetFilter1NoScreenShot (value: boolean);
    procedure SetFilter2NoScreenShot (value: boolean);
    procedure SetGeneralNoScreenShot (value: boolean);
    property  Filter1NoScreenShot : boolean read GetFilter1NoScreenShot write SetFilter1NoScreenShot; // default true
    property  Filter2NoScreenShot : boolean read GetFilter2NoScreenShot write SetFilter2NoScreenShot; // default false
    property  GeneralNoScreenShot : boolean read GetGeneralNoScreenShot write SetGeneralNoScreenShot; // default false
    // exception class filter - don't pause the running threads
    function  GetFilter1NoSuspend : boolean;
    function  GetFilter2NoSuspend : boolean;
    function  GetGeneralNoSuspend : boolean;
    procedure SetFilter1NoSuspend (value: boolean);
    procedure SetFilter2NoSuspend (value: boolean);
    procedure SetGeneralNoSuspend (value: boolean);
    property  Filter1NoSuspend : boolean read GetFilter1NoSuspend write SetFilter1NoSuspend; // default true
    property  Filter2NoSuspend : boolean read GetFilter2NoSuspend write SetFilter2NoSuspend; // default false
    property  GeneralNoSuspend : boolean read GetGeneralNoSuspend write SetGeneralNoSuspend; // default false
    // exception class filter - don't call the exception handlers
    function  GetFilter1NoHandlers : boolean;
    function  GetFilter2NoHandlers : boolean;
    function  GetGeneralNoHandlers : boolean;
    procedure SetFilter1NoHandlers (value: boolean);
    procedure SetFilter2NoHandlers (value: boolean);
    procedure SetGeneralNoHandlers (value: boolean);
    property  Filter1NoHandlers : boolean read GetFilter1NoHandlers write SetFilter1NoHandlers; // default true
    property  Filter2NoHandlers : boolean read GetFilter2NoHandlers write SetFilter2NoHandlers; // default false
    property  GeneralNoHandlers : boolean read GetGeneralNoHandlers write SetGeneralNoHandlers; // default false
    // exception class filter - show setting
    function  GetFilter1ShowSetting : TMEShowSetting;
    function  GetFilter2ShowSetting : TMEShowSetting;
    function  GetGeneralShowSetting : TMEShowSetting;
    procedure SetFilter1ShowSetting (value: TMEShowSetting);
    procedure SetFilter2ShowSetting (value: TMEShowSetting);
    procedure SetGeneralShowSetting (value: TMEShowSetting);
    property  Filter1ShowSetting : TMEShowSetting read GetFilter1ShowSetting write SetFilter1ShowSetting; // default ssSimpleBox
    property  Filter2ShowSetting : TMEShowSetting read GetFilter2ShowSetting write SetFilter2ShowSetting; // default ssFullBox
    property  GeneralShowSetting : TMEShowSetting read GetGeneralShowSetting write SetGeneralShowSetting; // default ssFullBox
    // exception class filter - assistant
    function  GetFilter1Assistant : UnicodeString;
    function  GetFilter2Assistant : UnicodeString;
    function  GetGeneralAssistant : UnicodeString;
    procedure SetFilter1Assistant (const value: UnicodeString);
    procedure SetFilter2Assistant (const value: UnicodeString);
    procedure SetGeneralAssistant (const value: UnicodeString);
    property  Filter1Assistant : UnicodeString read GetFilter1Assistant write SetFilter1Assistant; // default ''
    property  Filter2Assistant : UnicodeString read GetFilter2Assistant write SetFilter2Assistant; // default ''
    property  GeneralAssistant : UnicodeString read GetGeneralAssistant write SetGeneralAssistant; // default ''

    // RELOAD - for use in combination with 3rd party translators

    procedure Reload;
  end;

  // used for mail & upload attachments
  IMEAttachments = interface ['{7DE1DA9C-28D7-4527-954F-F951B88BEE41}']
    procedure Lock;
    procedure Unlock;

    function  GetItemCount : integer;
    property  ItemCount : integer read GetItemCount;

    function  GetItem (index: integer;
                       var originalFile   : UnicodeString;
                       var sendAsFileName : UnicodeString;
                       var zipFile        : UnicodeString;
                       var fieldName      : UnicodeString) : boolean;

    procedure Add (const originalFile   : UnicodeString;
                   const sendAsFileName : UnicodeString = '';
                   const zipFile        : UnicodeString = '';
                   const fieldName      : UnicodeString = '');

    function  Delete (const originalFile: UnicodeString) : boolean;
    procedure Clear;

    function  Clone : IMEAttachments;
  end;

  // used for various purposes, e.g. bug report header and bug report sections
  IMEFields = interface ['{AF0EA7A7-2B36-46FD-BF2E-245ABA2740E2}']
    procedure Lock;
    procedure Unlock;

    function  GetItemCount : integer;
    property  ItemCount : integer read GetItemCount;

    function  GetItem (index: integer) : UnicodeString;
    procedure SetItem (index: integer; const value: UnicodeString);
    property  Items   [index: integer] : UnicodeString read GetItem write SetItem;

    function  FindItem (const item: UnicodeString) : integer;

    function  GetContent (const item: UnicodeString) : UnicodeString;
    procedure SetContent (const item, value: UnicodeString);
    property  Contents [const item: UnicodeString] : UnicodeString read GetContent write SetContent; default;

    procedure Add    (                const item, content: UnicodeString);
    procedure Insert (index: integer; const item, content: UnicodeString);
    procedure Delete (index: integer                                    ); overload;
    procedure Delete (                const item         : UnicodeString); overload;

    function  Clone : IMEFields;
  end;

// you can access the settings of any module which is compiled with madExcept
function MESettings                    : IMEModuleSettings; overload;
function MESettings (module : HMODULE) : IMEModuleSettings; overload;
function MESettings (addr   : pointer) : IMEModuleSettings; overload;

// ***************************************************************
// exception interface

type
  // forward
  IMEException = interface;

  // what kind of exception is this?
  TExceptType = (etNormal, etFrozen, etHidden);

  // who initiated madExcept exception handling?
  TExceptSource = (esManual,                         // you called HandleException manually
                   esAntiFreezeCheck,                // the anti freeze check gave alarm
                   esBcbAbnormalProgramTermination,  // BCB: abnormal program termination detected
                   esSysUtilsShowException,          // SysUtils.ShowException was called
                   esApplicationShowException,       // Application.ShowException was called
                   esApplicationHandleException,     // Application.HandleException was called
                   esCGI,                            // TCGIApplication.HandleException was called
                   esISAPI,                          // TISAPIApplication.HandleException was called
                   esHttpExtension,                  // exception inside of our HttpExtensionProc
                   esIntraweb,                       // exception inside of IntraWeb client session
                   esTThreadSynchronize,             // exception inside of TThread.Synchronize
                   esRuntimeError,                   // runtime error detected
                   esInitializePackage,              // init. of dynamically loaded package crashed
                   esExceptProc,                     // System.ExceptProc was called
                   esSystemExceptionHandler,         // System.ExceptionHandler caught exception
                   esHidden,                         // hidden exception was detected
                   esThreadFrame,                    // win32 thread function crashed
                   esTThreadExecute,                 // TThread.Execute crashed
                   esUnhandledFilter);               // unhandled exception filter was called

  // in what phase of exception handling shall this handler get called?
  TExceptPhase = (epNotHandledYet,   // for manually created exception only
                                     // see "NewException"
                  epQuickFiltering,  // called before bugReport/screenShot are created
                                     // main purpose: fast exception filtering
                  epMainPhase,       // you can do everything here, e.g. showing your
                                     // own exception box, filtering, whatever
                  epPostProcessing,  // you can't filter exceptions (= abort exception
                                     // handling) during this phase, anymore
                  epCompleteReport   // gets called when the rendering of the bug
                                     // report is complete
                 );

  // this callback is called when the bug report changes
  TBugReportCallback   = procedure (complete: boolean; const bugReport: UnicodeString; const exceptIntf: IMEException);
  TBugReportCallbackOO = procedure (complete: boolean; const bugReport: UnicodeString; const exceptIntf: IMEException) of object;

  // the one and only exception interface
  IMEException = interface (IMESettings) ['{5EE7E49B-571F-4504-B9E6-1EEF6587C51F}']

    // STATE INFORMATION

    function  GetPhase : TExceptPhase;
    property  Phase : TExceptPhase read GetPhase;

    function  GetCanContinue : boolean;
    procedure SetCanContinue (value: boolean);
    property  CanContinue : boolean read GetCanContinue write SetCanContinue;

    // EXCEPTION INFORMATION

    function  GetExceptType : TExceptType;
    property  ExceptType : TExceptType read GetExceptType;

    function  GetExceptObject : TObject;
    property  ExceptObject : TObject read GetExceptObject;

    function  GetExceptClass : UnicodeString;
    property  ExceptClass : UnicodeString read GetExceptClass;

    function  GetExceptMessage : UnicodeString;
    procedure SetExceptMessage (const value: UnicodeString);
    property  ExceptMessage : UnicodeString read GetExceptMessage write SetExceptMessage;

    function  GetExceptAddr : pointer;
    property  ExceptAddr : pointer read GetExceptAddr;

    function  GetCrashedThreadId : dword;
    property  CrashedThreadId : dword read GetCrashedThreadId;

    function  GetThreadId (index: integer) : dword;
    property  ThreadIds [index: integer] : dword read GetThreadId;

    function  GetCallstack (index: integer) : TStackTrace;
    property  Callstacks [index: integer] : TStackTrace read GetCallstack;

    function  GetCallstackCrc (index: integer) : dword;
    property  CallstackCrc [index: integer] : dword read GetCallstackCrc;

    function  GetContext : PContext;
    property  Context : PContext read GetContext;

    function  GetExceptionRecord : TExceptionRecord;
    procedure SetExceptionRecord (const value: TExceptionRecord);
    property  ExceptionRecord : TExceptionRecord read GetExceptionRecord write SetExceptionRecord;

    function  GetSource : TExceptSource;
    property  Source : TExceptSource read GetSource;

    function  GetRelatedObject : TObject;
    property  RelatedObject : TObject read GetRelatedObject;

    function  GetPackage : HMODULE;
    property  Package : HMODULE read GetPackage;

    function  GetBugReportHeader : IMEFields;
    property  BugReportHeader : IMEFields read GetBugReportHeader;

    function  GetBugReportSections : IMEFields;
    property  BugReportSections : IMEFields read GetBugReportSections;

    function  GetBugReport_ : UnicodeString;
    procedure SetBugReport (const value: UnicodeString);
    function  GetBugReport (mustBeComplete: boolean = true) : UnicodeString;
    property  BugReport : UnicodeString read GetBugReport_ write SetBugReport;

    function  GetScreenShot : INVBitmap;
    procedure SetScreenShot (const value: INVBitmap);
    property  ScreenShot : INVBitmap read GetScreenShot write SetScreenShot;

    // CALLBACKS AND RELATED

    procedure BeginUpdate;
    procedure   EndUpdate;

    procedure   RegisterBugReportCallback (bugReportCallback: TBugReportCallback;   critical: boolean); overload;
    procedure   RegisterBugReportCallback (bugReportCallback: TBugReportCallbackOO; critical: boolean); overload;
    procedure UnregisterBugReportCallback (bugReportCallback: TBugReportCallback  ); overload;
    procedure UnregisterBugReportCallback (bugReportCallback: TBugReportCallbackOO); overload;

    // PRE PHASE SETTINGS - ONLY VALID DURING EXCEPTION HANDLER PRE PHASE

    function  GetCreateBugReport : boolean;
    procedure SetCreateBugReport (value: boolean);
    property  CreateBugReport : boolean read GetCreateBugReport write SetCreateBugReport;

    function  GetCreateScreenShot : boolean;
    procedure SetCreateScreenShot (value: boolean);
    property  CreateScreenShot : boolean read GetCreateScreenShot write SetCreateScreenShot;

    function  GetCallHandlers : boolean;
    procedure SetCallHandlers (value: boolean);
    property  CallHandlers : boolean read GetCallHandlers write SetCallHandlers;

    // manually invoke the handlers for the specified phase
    procedure FireHandlers (phase: TExceptPhase; var handled: boolean);

    // NON-VISIBLE SETTINGS - VALID DURING ALL EXCEPTION HANDLER PHASES

    function  GetAppendScreenShot : boolean;
    procedure SetAppendScreenShot (value: boolean);
    property  AppendScreenShot : boolean read GetAppendScreenShot write SetAppendScreenShot;

    // VISIBLE SETTINGS - VALID DURING ALL EXCEPTION HANDLER PHASES

    function  GetShowSetting : TMEShowSetting;
    procedure SetShowSetting (value: TMEShowSetting);
    property  ShowSetting : TMEShowSetting read GetShowSetting write SetShowSetting;

    function  GetShowAssistant : UnicodeString;
    procedure SetShowAssistant (const value: UnicodeString);
    property  ShowAssistant : UnicodeString read GetShowAssistant write SetShowAssistant;

    // ACTION

    // show the GUI which is configured for this exception
    procedure Show;

    // press a button of the exception form
    // "ShowBugReport" only has any effect if the exception box is actually currently visible
    // the other methods work even if the exception box is not currently visible
    procedure ShowBugReport (parentWindow: HWND = 0);
    procedure SendBugReport (parentWindow: HWND = 0);
    procedure SaveBugReport (parentWindow: HWND = 0);
    procedure PrintBugReport (parentWindow: HWND = 0);
    procedure ContinueApplication (parentWindow: HWND = 0);
    procedure RestartApplication (parentWindow: HWND = 0);
    procedure CloseApplication (parentWindow: HWND = 0);
  end;

// creates a new IMEException interface
// you can e.g. call its "Show" and "BugReport" methods
function NewException (exceptType          : TExceptType       = etFrozen;
                       exceptObject        : TObject           = nil;
                       exceptAddr          : pointer           = nil;
                       canContinue         : boolean           = true;
                       crashedThreadId     : dword             = 0;
                       currentEsp          : NativeUInt        = 0;
                       currentEbp          : NativeUInt        = 0;
                       context             : PContext          = nil;
                       const settings      : IMEModuleSettings = nil;
                       source              : TExceptSource     = esManual;
                       relatedObject       : TObject           = nil;
                       package             : HMODULE           = 0;
                       const preparedStack : AnsiString        = '';
                       dontCompleteYet     : boolean           = false;
                       exceptionRecord     : PExceptionRecord  = nil     ) : IMEException;

// parses a bug report and turns it into an IMEException interface
// many properties won't work properly, e.g. IMEException.ExceptObject
// the main purpose of this function is to "IMEException.Show" the report
function ImportBugReport (const bugReport: UnicodeString) : IMEException;

// do you want to be notified when a madExcept exception box was created/destroyed?
var
  OnExceptBoxCreate  : procedure (exceptBox: HWND; simpleMsgBox: boolean) = nil;
  OnExceptBoxDestroy : procedure = nil;

// get the handle of the madExcept exception box
// returns 0, if the box is not currently visible
function GetExceptBoxHandle : HWND;

// sets or unsets the topmost state of a window
// the return value is the old topmost state
function SetTopmost (window: HWND; topmost: boolean) : boolean;

// ***************************************************************
// callbacks

type
  // type for all handlers
  // shall we try to synchronize the handler?
  // if yes, how shall we behave if synchronization fails?
  TSyncType = (stDontSync, stTrySyncCallOnSuccess, stTrySyncCallAlways);

  // types for RegisterExceptionHandler
  // set "handled" to true, if you have completely handled the exception
  TExceptEvent   = procedure (const exceptIntf: IMEException; var handled: boolean);
  TExceptEventOO = procedure (const exceptIntf: IMEException; var handled: boolean) of object;

// installs custom exception handlers
procedure  RegisterExceptionHandler (exceptHandler: TExceptEvent;   sync: TSyncType; phase: TExceptPhase = epMainPhase); overload;
procedure  RegisterExceptionHandler (exceptHandler: TExceptEventOO; sync: TSyncType; phase: TExceptPhase = epMainPhase); overload;
function UnregisterExceptionHandler (exceptHandler: TExceptEvent  ) : boolean; overload;
function UnregisterExceptionHandler (exceptHandler: TExceptEventOO) : boolean; overload;

type
  // button enumeration for the exception action events
  TExceptAction = (eaSendBugReport,  eaSaveBugReport,  eaPrintBugReport,   // before assistant
                   eaSendBugReport2, eaSaveBugReport2, eaPrintBugReport2,  // after assistant
                   eaSendBugReport3, eaSaveBugReport3, eaPrintBugReport3,  // after sending/saving/printing
                   eaShowBugReport,
                   eaHelp,
                   eaContinueApplication, eaRestartApplication, eaCloseApplication);

  // types for RegisterExceptActionHandler
  // set "handled" to true, if you have done all the sending/saving work
  // this has meaning only, though, if the action is eaSend/Save/PrintBugReport
  // if frozen is set, exceptObject and exceptAddr are both nil
  TExceptActionEvent   = procedure (action: TExceptAction; const exceptIntf: IMEException; var handled: boolean);
  TExceptActionEventOO = procedure (action: TExceptAction; const exceptIntf: IMEException; var handled: boolean) of object;

// these handlers are called whenever action happens as a result of an exception
procedure  RegisterExceptActionHandler (actionHandler: TExceptActionEvent;   sync: TSyncType); overload;
procedure  RegisterExceptActionHandler (actionHandler: TExceptActionEventOO; sync: TSyncType); overload;
function UnregisterExceptActionHandler (actionHandler: TExceptActionEvent  ) : boolean; overload;
function UnregisterExceptActionHandler (actionHandler: TExceptActionEventOO) : boolean; overload;

// exceptions which are handled by a try..except block are normally hidden
// these events make them available to you, nevertheless
procedure  RegisterHiddenExceptionHandler (hiddenHandler: TExceptEvent;   sync: TSyncType); overload;
procedure  RegisterHiddenExceptionHandler (hiddenHandler: TExceptEventOO; sync: TSyncType); overload;
function UnregisterHiddenExceptionHandler (hiddenHandler: TExceptEvent  ) : boolean; overload;
function UnregisterHiddenExceptionHandler (hiddenHandler: TExceptEventOO) : boolean; overload;

// ***************************************************************

// this calls our exception handler, you can e.g. call this from a try..except
procedure HandleException (exceptType    : TExceptType     = etNormal;
                           exceptObject  : TObject         = nil;
                           exceptAddr    : pointer         = nil;
                           canContinue   : boolean         = true;
                           currentEsp    : NativeUInt      = 0;
                           currentEbp    : NativeUInt      = 0;
                           context       : PContext        = nil;
                           source        : TExceptSource   = esManual;
                           relatedObject : TObject         = nil;
                           package       : HMODULE         = 0;
                           showReport    : TPUnicodeString = nil     );

// ***************************************************************

// when using the option "pause running delphi/bcb threads" all threads which
// are supposed to be suspended get suspended by madExcept in the moment when
// they call DispatchMessageA
// if a thread doesn't call DispatchMessageA, but you want it to be suspended
// during exception handling, you have to call "PauseMeEventually" yourself in that
// code location where your thread should ideally be suspended (e.g. main loop)
procedure PauseMeEventually;

// ***************************************************************

// you can pause madExcept's exception catching powers, if you like
// but please don't call this from multiple threads at the same time
// also please don't turn it on and off again all the time
// it should work ok, but it's not fully thread safe, so be careful
// each PauseMadExcept(true) must have its own PauseMadExcept(false)
procedure PauseMadExcept (pause: boolean = true);

// ***************************************************************
// main thread freeze checking

// with this function you can manually pause & resume freeze checking
// you should pause it for code blocks where the main thread is doing time
// consuming tasks without handling messages to avoid a false frozen alarm
// each PauseFreezeCheck(true) must have its own PauseFreezeCheck(false)
procedure PauseFreezeCheck (pause: boolean = true);

// reset the freeze detection timer
procedure ImNotFrozen;

// set a new freeze timeout time (in seconds)
procedure SetFreezeTimeout (newTimeout: dword);

// initializing the anti freeze check manually makes e.g. sense for NT services
// because the worker thread of a NT service is *not* the main thread
procedure  InitAntiFreeze;
procedure CloseAntiFreeze;

// ***************************************************************
// thread names

// to make the bug report more readable, you can name your secondardy threads
procedure NameThread (threadId: dword; const threadName: UnicodeString);

// ask the name of a specific thread (0 = current thread)
// if the thread has no name, "thread %id%" is returned
function GetThreadName (threadId: dword = 0) : UnicodeString;

// ask the code address which created a specific thread (0 = current thread)
function GetThreadCreatorAddr (threadId: dword = 0) : pointer;

// ***************************************************************
// manually getting bug report information

// creates a full bug report including the callstack of all threads
function CreateBugReport (exceptType          : TExceptType       = etFrozen;
                          exceptObject        : TObject           = nil;
                          exceptAddr          : pointer           = nil;
                          callingThreadId     : dword             = 0;
                          currentEsp          : NativeUInt        = 0;
                          currentEbp          : NativeUInt        = 0;
                          context             : PContext          = nil;
                          showPleaseWaitBox   : boolean           = false;
                          const settings      : IMEModuleSettings = nil;
                          source              : TExceptSource     = esManual;
                          relatedObject       : TObject           = nil;
                          package             : HMODULE           = 0;
                          const preparedStack : AnsiString        = '';
                          exceptionRecord     : PExceptionRecord  = nil     ) : UnicodeString;

// some functions which return system information
function IsUserAdmin          : boolean;        // does the current user have admin rights?
function GetTSClientName      : UnicodeString;  // client session name (terminal server)
function GetOsVersionString   : UnicodeString;  // e.g. "Windows XP Service Pack 1 build 2600"
function GetOsLanguageString  : UnicodeString;  // e.g. "English"
function GetSystemUpTime      : UnicodeString;  // e.g. "9 hours 52 minutes"
function GetProgramUpTime     : UnicodeString;  // e.g. "15 seconds"
function GetCpuName           : UnicodeString;  // e.g. "Intel(R) Pentium(R) 4 CPU 2.80GHz"
function GetCpuCount          : integer;        // number of installed CPUs (HT-CPUs count as 2)
function GetMemoryStatus      : UnicodeString;  // e.g. "327/511 MB (free/total)"
function Get9xResourceReport  : UnicodeString;  // e.g. "99/97 (gdi/user)"
function GetDisplayModeString : UnicodeString;  // e.g. "1024x768, 32 bit"
function GetAllocatedMemory   : UnicodeString;  // e.g. "3.52 MB"
function GetLargestFreeBlock  : UnicodeString;  // e.g. "1.46 GB"

// ***************************************************************
// here all the action functionality is exported

// if you have a window, give it in as the parentWindow, otherwise leave it 0
function  SendBugReport (const bugReport: UnicodeString; const screenShot: INVBitmap; parentWindow: HWND = 0; const settings: IMESettings = nil) : TExtBool;
function  SaveBugReport (const bugReport: UnicodeString;                              parentWindow: HWND = 0; const settings: IMESettings = nil) : boolean;
function PrintBugReport (const bugReport: UnicodeString;                              parentWindow: HWND = 0; const settings: IMESettings = nil) : boolean;

procedure RestartApplication (const newCommandLine: UnicodeString = ''; violentTerminate: boolean = true);
procedure CloseApplication;

// this is for secretly saving/sending the bug report (without UI)
function AutoSendBugReport (const bugReport: UnicodeString; const screenShot: INVBitmap; const settings: IMESettings = nil; background: boolean = true) : TExtBool;
function AutoSaveBugReport (const bugReport: UnicodeString;                              const settings: IMESettings = nil) : boolean;

// ***************************************************************
// additional tool functions

// are we online right now? if not, we can try to go online
function AmOnline (tryToGoOnline: boolean = false) : boolean;

// which mx server is responsible for the specified email address?
function MxLookup (email: AnsiString) : AnsiString;

// setup an IMEAttachments interface
// can be used in SendMapiMail, SendSmtpMail and HttpUpload
function NewAttachments : IMEAttachments;

// setup an IMEFields interface
// can be used in HttpUpload
function NewFields : IMEFields;

// madExcept knows three different ways to send a mail
function SendMapiMail  (const rcptTo        : UnicodeString;
                        const subject, body : UnicodeString;
                        const attachments   : IMEAttachments = nil;
                              parentWindow  : HWND           = 0;
                              hidden        : boolean        = false;
                              background    : boolean        = false;
                        const settings      : IMESettings    = nil  ) : TExtBool;
function SendShellMail (const rcptTo        : UnicodeString;
                        const subject, body : UnicodeString         ) : boolean;
function SendSmtpMail  (const mailFrom      : UnicodeString;
                        const rcptTo        : UnicodeString;
                        const replyTo       : UnicodeString;
                        const subject, body : UnicodeString;
                        const attachments   : IMEAttachments = nil;
                        const server        : AnsiString     = '';
                        const authUserName  : UnicodeString  = '';
                        const authPassword  : UnicodeString  = '';
                              port          : dword          = 25;
                              ssl           : boolean        = false;
                              tls           : boolean        = false;
                              parentWindow  : HWND           = 0;
                              hidden        : boolean        = false;
                              background    : boolean        = false;
                        const settings      : IMESettings    = nil  ) : boolean;

// this uploads a bug report to a custom script on a website
function HttpUpload (const httpUrl       : AnsiString;
                           ssl           : boolean;
                           port          : dword;
                     const userName      : UnicodeString;
                     const password      : UnicodeString;
                     const attachments   : IMEAttachments;
                     const fields        : IMEFields      = nil;
                     const mailFrom      : UnicodeString  = '';
                           parentWindow  : HWND           = 0;
                           hidden        : boolean        = false;
                           background    : boolean        = false;
                     const settings      : IMESettings    = nil  ) : boolean;

// these upload a bug report to a bug tracker (FogBugz, BugZilla or Mantis)
function FogBugzUpload (const fogBugzUrl       : AnsiString;
                              ssl              : boolean;
                              port             : dword;
                        const httpAuthUser     : UnicodeString;
                        const httpAuthPassword : UnicodeString;
                        const fogBugzAccount   : UnicodeString;
                        const fogBugzPassword  : UnicodeString;
                        const title            : UnicodeString;
                        const description      : UnicodeString;
                        const project          : UnicodeString;
                        const area             : UnicodeString;
                        const assignTo         : UnicodeString;
                        const version          : UnicodeString;
                        const computerName     : UnicodeString;
                        const contactEMail     : UnicodeString;
                        const crc              : UnicodeString;
                        const attachments      : IMEAttachments;
                        const fields           : IMEFields      = nil;
                              parentWindow     : HWND           = 0;
                              hidden           : boolean        = false;
                              background       : boolean        = false;
                        const settings         : IMESettings    = nil  ) : boolean;
function BugZillaUpload(const bugZillaUrl      : AnsiString;
                              ssl              : boolean;
                              port             : dword;
                        const httpAuthUser     : UnicodeString;
                        const httpAuthPassword : UnicodeString;
                        const bugZillaAccount  : UnicodeString;
                        const bugZillaPassword : UnicodeString;
                        const title            : UnicodeString;
                        const description      : UnicodeString;
                        const project          : UnicodeString;
                        const area             : UnicodeString;
                        const assignTo         : UnicodeString;
                        const version          : UnicodeString;
                        const os               : UnicodeString;
                        const crc              : UnicodeString;
                        const attachments      : IMEAttachments;
                              parentWindow     : HWND           = 0;
                              hidden           : boolean        = false;
                              background       : boolean        = false;
                        const settings         : IMESettings    = nil  ) : boolean;
function MantisUpload  (const mantisUrl        : AnsiString;
                              ssl              : boolean;
                              port             : dword;
                        const httpAuthUser     : UnicodeString;
                        const httpAuthPassword : UnicodeString;
                        const mantisAccount    : UnicodeString;
                        const mantisPassword   : UnicodeString;
                        const title            : UnicodeString;
                        const description      : UnicodeString;
                        const project          : UnicodeString;
                        const area             : UnicodeString;
                        const assignTo         : UnicodeString;
                        const version          : UnicodeString;
                        const os               : UnicodeString;
                        const crc              : UnicodeString;
                        const attachments      : IMEAttachments;
                              parentWindow     : HWND           = 0;
                              hidden           : boolean        = false;
                              background       : boolean        = false;
                        const settings         : IMESettings    = nil  ) : boolean;

// ***************************************************************
// bug report plugins

type
  TBugReportPluginA   = function : AnsiString;
  TBugReportPluginW   = function : UnicodeString;
  TBugReportPluginExA = function (const exceptIntf: IMEException) : AnsiString;
  TBugReportPluginExW = function (const exceptIntf: IMEException) : UnicodeString;

// call this from a the "Register" function of a design time package
// the madExcept wizard will then offer the programmer the possibility to
// enable the plugin in the madExcept settings dialog
// Example:
// RegisterBugReportPlugin('hardware', 'list of installed hardware', GetHardwareList);
procedure RegisterBugReportPlugin (const name        : UnicodeString;
                                   const description : UnicodeString;
                                         proc        : TBugReportPluginA;
                                         ownSection  : boolean = true     ); overload;
procedure RegisterBugReportPlugin (const name        : UnicodeString;
                                   const description : UnicodeString;
                                         proc        : TBugReportPluginW;
                                         ownSection  : boolean = true     ); overload;
procedure RegisterBugReportPlugin (const name        : UnicodeString;
                                   const description : UnicodeString;
                                         proc        : TBugReportPluginExA;
                                         ownSection  : boolean = true     ); overload;
procedure RegisterBugReportPlugin (const name        : UnicodeString;
                                   const description : UnicodeString;
                                         proc        : TBugReportPluginExW;
                                         ownSection  : boolean = true     ); overload;

// please call this in the finalization of your plugin unit
procedure UnregisterBugReportPlugin (const name: UnicodeString);

// ***************************************************************

var
  // id of the process' main thread (filled in "madExcept.initialization")
  // in dlls this can eventually be different to "System.MainThreadId"
  ProcessMainThreadId : dword = 0;

// ***************************************************************

// in dll modules secondary threads are not hooked by default
// in exe modules secondary threads are hooked by default
// these 2 functions allow you to overwrite the default behaviour
procedure HookThreads;
procedure DontHookThreads;

// ***************************************************************

// You can start/stop leak checking at runtime.
// The file "madExcept32.dll" must be available for leak checking to work.
// You can call StartLeakChecking multiple times, from the same thread or
// different threads, but for every StartLeakChecking call you need to call
// StopLeakChecking with matching parameters to turn leak checking off again.
procedure StartLeakChecking (limitedToCurrentThread: boolean = true);
procedure  StopLeakChecking (limitedToCurrentThread: boolean = true);

// By default leaks are reported when the exe closes down, or the dll is
// unloaded. If you want to have a leak report earlier than that, you can
// manually invoke it. Doing so will start the madExceptViewer (if it is
// installed on the PC). The reported leaks are cleared.
procedure ReportLeaksNow (limitedToCurrentThread: boolean = true);

// You can call "GetLeakReport" at any time to get a leak report in string
// form. You can decide if you want the leak report to contain callstacks and
// if you want child leaks to be hidden. The reported leaks are *not* cleared.
function GetLeakReport (limitedToCurrentThread: boolean = true; includeCallstacks: boolean = true; hideChildLeaks: boolean = true) : UnicodeString;

// If you call "GetLeakReport" with "includeCallstacks = false", you can
// request the callstack of a specific leak (identified by the allocation
// number).
function GetLeakCallstack (allocationNumber: int64) : UnicodeString;

// This clears all currently known leaks.
procedure ClearLeaks (limitedToCurrentThread: boolean = true; rememberLeakParents: boolean = true);

// Calling "ShowLeakReport" will open the madExceptViewer (if available).
function ShowLeakReport (const leakReport: UnicodeString) : boolean;

// You can call these functions to hide something from leak detection.
function HideLeak (memory: pointer) : boolean; overload;
function HideLeak (handle: THandle) : boolean; overload;
function ThisIsNoLeak (memory: pointer) : boolean; overload;
function ThisIsNoLeak (handle: THandle) : boolean; overload;

// Call this API to hide expected object leaks.
// If more objects are leaked than expected, all will be shown.
function HideLeak (someClass: TClass; count: integer) : boolean; overload;

// This API allows you to hide leaks based on their callstack.
// e.g. 'MakeObjectInstance|TApplication.Create'
function HideLeak (const callstack: UnicodeString) : boolean; overload;

// This function hides all leaks in unit "initialization" sections.
// It's ok to use this for EXEs, but not recommended for DLLs.
function HideInitializationLeaks : boolean;

// Force leak reporting to save the report to a specific file.
// The report will always be saved and not displayed in the viewer.
procedure SetLeakReportFile (const leakReportFile: UnicodeString);

// Do you want the "Creating leak report..." progress window to be shown?
procedure ShowLeakProgressWindow (show: boolean);

// Do you want the "Well done - no leaks found!" info window to be shown?
procedure ShowNoLeaksWindow (show: boolean);

// Sets the alignment of the debug memory manager (default 4).
procedure SetDebugMmAlignment (alignment: integer = 4);

// ***************************************************************
// undocumented options, accessible at runtime only

var
  AddCmdLineToBugRep         : boolean       = true;   // false: don't add the command line to the bug report
  DetectConsole              : boolean       = true;   // if the app is a console, the bug report is shown there
  CloseAppExitCode           : integer       = 1;      // process exit code for "close application" button press
  ResetFpuMode               : boolean       = false;  // enable FPU exceptions after each exception?
  DumbStackTrace             : boolean       = false;  // use dumb stack tracing (= faster, but more noise)
  HttpUploadTimeout          : integer       = 7;      // web server upload timeout value (default 7 seconds)
  DontUseProxy               : boolean       = false;  // force madExcept to ignore the OS proxy settings
  ProxyServer                : AnsiString    = '';     // use this proxy server instead of OS proxy server
  ProxyBypass                : AnsiString    = '';
  ProxyUserName              : UnicodeString = '';     // you can provide proxy authentication information here
  ProxyPassword              : UnicodeString = '';
  IgnoreSmtpCert             : boolean       = true;   // don't check the smtp server certificate
  NoOnlineCheck              : boolean       = true;   // forces madExcept to think it'd be always online
  ForceUtf8                  : boolean       = false;  // forces UTF8 encoding for subject and mail body
  HiddenAutoMailing          : boolean       = true;   // shall automatic MAPI mailing be done in hidden mode?
  DontReformatExcMsg         : UnicodeString = '';     // class, for which exceptMsg shall not be reformatted
  SmtpMailFrom               : UnicodeString = '';     // "MAIL FROM" value for SMTP, default: exceptIntf.MailFrom
  SmtpReplyTo                : UnicodeString = '';     // "Reply-To" value for SMTP, default: exceptIntf.MailFrom
  SmtpComputerName           : AnsiString    = '';     // custom computer name used for HELO/EHLO
  SmtpTimeout                : integer       = 7;      // SMTP timeout value (in seconds)
  SmtpServerPort             : integer       = 25;     // which port should the "SMTP Server" sending use?
  CustomizeSimpleMsgBox      : boolean       = false;  // shall custom strings be applied to simple message box, too?
  ShowBugReportKey           : integer       = 0;      // press Ctrl+Alt+Shift + xxx to show the bug report, can be e.g. ord('S') or VK_F1
  FollowRedirect             : boolean       = true;   // automatically open web browser when HTTP upload returns redirect request
  LastRedirectURL            : AnsiString    = '';     // always contains the last HTTP upload redirect request
  WasRestarted               : boolean       = false;  // true -> this process was created by madExcept's "restart application" functionality
  DontPrettifyExceptMsg      : boolean       = false;  // by default madExcept makes sure that exception messages and with a "."
  ShowOuterExceptDetails     : boolean       = false;  // by default madExcept shows the disasm, cpu regs and stack dump of the inner most exception
  DontAddDots                : boolean       = false;  // stops madExcept from adding dots to bug report sections (the dots serve parsability)
  LastMantisIssueId          : AnsiString    = '';     // the Mantis issue ID is stored here after creating a new Mantis issue
  EnableRedirection          : boolean       = false;  // should WinHTTP do all HTTP redirection work for us?
  LastHttpErrorNo            : dword         = 0;      // the last Http upload error number is stored here
  LastHttpErrorStr           : UnicodeString = '';     // the last Http upload error string is stored here
  LastHttpPostReply          : AnsiString    = '';     // last reply from the server when doing an HTTP post
  RequireAuthenticSsl        : boolean       = false;  // should SSL/TLS stuff require the certificate to be authentic?
  ExceptionBoxWidth          : integer       = 0;      // exception box min width
  ExceptionBoxHeight         : integer       = 0;      // exception box min height
  DontBase64HttpUpload       : boolean       = true;   // don't use base64 encoding for http uploads
  HttpUploadCleanEmail       : boolean       = true;   // use simple "some@server.com" email address instead of "full name <some@server.com>" for http uploads
  HandleMessagesInMainThread : boolean       = true;   // do we want messages to be handled in the main thread, while waiting for the user to close the exception box? 

// ***************************************************************
// please don't use, for internal purposes only

procedure CheckExceptParams(var exceptObject: TObject; var exceptAddr: pointer; var preparedStack: AnsiString; var context: PContext);
procedure InstallUnhandledExceptionFilter;
procedure FillClipboard(const str: UnicodeString);
function IsTrueUnicodeString(const str: UnicodeString) : boolean;
procedure HandleContactForm(form: INVForm; action: TNVAction; item: INVItem; exceptIntf: IMEException);
procedure HandleScreenshotForm(form: INVForm; action: TNVAction; item: INVItem; exceptIntf: IMEException);
procedure HyperJumpCallstack (const callstackItem: UnicodeString);
function PatchJmp(aim, new_: pointer) : boolean;
function PatchInt(aim: pointer; new_: integer) : boolean;
function PatchPtr(aim: pointer; new_: pointer; buf: pointer = nil) : boolean;
procedure ExpandVars(module: HMODULE; var str: UnicodeString; const exceptClass, exceptMsg, bugReport, errorDetails: UnicodeString);
function FormatExceptMessage(const msg: UnicodeString) : UnicodeString;
function madTraceProcess(mapSize: NativeInt) : integer; stdcall;
function DecryptPassword(const password, account: UnicodeString; const server: AnsiString) : UnicodeString;
function RegReadStr(key: HKEY; const path: UnicodeString; const name: UnicodeString = '') : UnicodeString;
procedure PutAssisIntoBugReport(const assis: INVAssistant; const exc: IMEException);
function Esp : NativeUInt;
function Ebp : NativeUInt;
function GetThreadList : TDACardinal;
function OpenThread(tid, access: dword) : THandle;
function GetThreadInfos(tid: dword; var stackBottom, stackTop, eip, ebp: NativeUInt; var context: TContext; var priority: integer; var suspended: boolean) : boolean;
function GetCrashStackTrace(hideUglyItems       : boolean           = false;
                            showRelativeAddrs   : boolean           = false;
                            showRelativeLines   : boolean           = false;
                            stackTrace          : TPStackTrace      = nil;
                            const progressAlert : IProgressAlert    = nil;
                            dumbTrace           : boolean           = false;
                            pCrc1               : TPCardinal        = nil;
                            pCrc2               : TPCardinal        = nil;
                            pDelphiThread       : TPBoolean         = nil;
                            pMinDebugInfos      : TPDAUnicodeString = nil  ) : UnicodeString;
function GetThreadStackTrace(threadId            : dword             = 0;
                             hideUglyItems       : boolean           = false;
                             showRelativeAddrs   : boolean           = false;
                             showRelativeLines   : boolean           = false;
                             stackTrace          : TPStackTrace      = nil;
                             const progressAlert : IProgressAlert    = nil;
                             dumbTrace           : boolean           = false;
                             pCrc1               : TPCardinal        = nil;
                             pCrc2               : TPCardinal        = nil;
                             pDelphiThread       : TPBoolean         = nil;
                             pMinDebugInfos      : TPDAUnicodeString = nil  ) : UnicodeString;
function IsThreadSuspended(tid: dword; th: THandle) : boolean;
function DefaultBugReportHtml(const bugReport: UnicodeString; const settings: IMESettings) : UnicodeString;
procedure CalibrateCode;
function RegWriteStr(key: HKEY; const path, name, value: UnicodeString) : boolean;
function RegDelVal(key: HKEY; const path: UnicodeString; const name: UnicodeString = '') : boolean;
function BcbHelper_GetIntraWebVersion(TIWServerControllerBase_DoException: pointer) : integer;
function Ping(const host: AnsiString) : boolean;
function PatchAPI(const dll, api: AnsiString; org: pointer; var next: pointer; callback: pointer; forceAllModules: boolean = false) : boolean;
procedure UnpatchAPI(org, next, callback: pointer; forceAllModules: boolean = false);
function CreateExceptionView(parent: HWND; const rect: TRect; out tabs: HWND) : TObject;
procedure UpdateExceptionView(view: TObject; const exc: IMEException);
procedure CloseExceptionView(view: TObject);
function GetAttachments(const attachments: IMEAttachments = nil; parentWindow: HWND = 0; hidden: boolean = false; background: boolean = false; const settings: IMESettings = nil) : TDAUnicodeString;
procedure CheckBugTracker(trackerType: integer; url: AnsiString; ssl: boolean; port: dword; const httpAuthUser, httpAuthPassword, bugTrackerUser, bugTrackerPassword, bugZillaUser: UnicodeString; out authNeeded, authOk, urlOk, logonOk, userOk: boolean; out projects, areas, areaProjects, users, userProjects: TDAUnicodeString);
procedure CheckHttpUpload(const url: AnsiString; ssl: boolean; port: dword; const httpAuthUser, httpAuthPassword: UnicodeString; out authNeeded, authOk, logonOk: boolean);
procedure CheckSmtpClient(const server: AnsiString; ssl, tls: boolean; port: dword; const userName, password: UnicodeString; out serverOk, tlsSupported, tlsNeeded, tlsOk, authNeeded, authOk: boolean; out lastErrorStr: UnicodeString);
function GetSpecialFolderW(folder: integer; wantBackslash: boolean) : UnicodeString;
function RelativeToAbsolute(const filePath: UnicodeString) : UnicodeString;
function ExtractBugReportHeaderField(const bugReport, field: UnicodeString) : UnicodeString;
procedure FinalizeMadExcept;

var Plugins        : array of record
                       name        : UnicodeString;
                       description : UnicodeString;
                       procOldA    : TBugReportPluginA;
                       procOldW    : TBugReportPluginW;
                       procNewA    : TBugReportPluginExA;
                       procNewW    : TBugReportPluginExW;
                       ownSection  : boolean;
                     end;
    CalibrateData  : NativeUInt = 0;
    AmHttpServer   : boolean = false;
    BugReportHtml  : function (const bugReport: UnicodeString; const settings: IMESettings) : UnicodeString = DefaultBugReportHtml;
    DisAsmFunc     : function (func: pointer; var disAsm: AnsiString; exceptAddr: pointer; maxLines: integer; autoDelimiters: boolean) : TFunctionInfo = nil;
    ReportLeaks    : boolean = false;  //  \
    DelphiDebugMm  : boolean = false;  //   > this is initialized by the madExcept wizard
    CrashOnOverrun : boolean = true;   //  /

var
  // these variables are initialized by the IDE wizard
  Forms_TApplication_HandleException              : pointer   = nil;
  Forms_TApplication_ShowException                : pointer   = nil;
  Qforms_TApplication_HandleException             : pointer   = nil;
  Qforms_TApplication_ShowException               : pointer   = nil;
  FMX_TApplication_HandleException                : pointer   = nil;
  FMX_TApplication_ShowException                  : pointer   = nil;
  SysUtils_ShowException                          : pointer   = nil;
  SysUtils_LoadPackage                            : pointer   = nil;
  SysUtils_InitializePackage                      : procedure (module: HMODULE; dummy: pointer) = nil;
  SysUtils_Exception_RaisingException             : pointer   = nil;
  SysUtils_Exception_GetStackTrace                : pointer   = nil;
  SysUtils_Exception_Destroy                      : pointer   = nil;
  SysUtils_AnsiStrAlloc                           : function (size: integer) : pointer = nil;
  SysUtils_WideStrAlloc                           : function (size: integer) : pointer = nil;
  Classes_CheckSynchronize                        : pointer   = nil;
  CGIApp_TCGIApplication_CGIHandleException       : pointer   = nil;
  ISAPIApp_TISAPIApplication_ISAPIHandleException : pointer   = nil;
  HttpExtensionProcNext                           : function (ecb: pointer) : dword stdcall = nil;
  System_InitUnits                                : procedure = nil;
  System_FinalizeUnits                            : procedure = nil;
  System_ExceptionHandler                         : pointer   = nil;
  System_runErrMsg                                : pointer   = nil;
  {$ifndef win64}{$ifdef bcb}
    BcbExceptionHandler                             : pointer   = nil;
    BcbThrowExceptionLDTC                           : pointer   = nil;
    BcbInitExceptBlockLDTC                          : pointer   = nil;
    BcbOrgMalloc                                    : pointer   = nil;
    BcbCallTerminate                                : pointer   = nil;
    BcbPTerminate                                   : TPPointer = nil;
    BcbVclClearEH                                   : pointer   = nil;
  {$endif}{$endif}

// ***************************************************************

implementation

uses Messages, ActiveX, CommCtrl, CommDlg, ShellAPI, SysConst, WinSock,
     madMapFile, madStrings, madTools, madCrypt, madZip;

// ***************************************************************

// needed to find code section (UPX/Shrinker support)
procedure CalibrateCode; begin end;

// ***************************************************************

{$ifdef log}
var indentStr : AnsiString;
procedure   indentLog; begin indentStr := indentStr + '  ' end;
procedure unindentLog; begin Delete(indentStr, 1, 2)       end;

var logSection : PRtlCriticalSection = nil;
procedure log(str: AnsiString);
var fh   : THandle;
    c1   : dword;
    st   : TSystemTime;
    time : AnsiString;
begin
  if logSection = nil then begin
    logSection := pointer(LocalAlloc(LPTR, sizeOf(logSection^)));
    InitializeCriticalSection(logSection^);
  end;
  EnterCriticalSection(logSection^);
  try
    fh := CreateFile('c:\madExcept.txt', GENERIC_READ or GENERIC_WRITE, 0, nil, OPEN_ALWAYS, 0, 0);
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
    end;
  finally LeaveCriticalSection(logSection^) end;
end;
{$endif}

// ***************************************************************

var HInstance : HMODULE = 0;

procedure InitHInstance;
var s1 : AnsiString;
begin
  if SysInit.HInstance = 0 then
    // BCB5 dlls have SysInit.HInstance set to 0, for some weird reason
    FindModuleA(@InitHInstance, madExcept.HInstance, s1)
  else
    madExcept.HInstance := SysInit.HInstance;
end;

// ***************************************************************

var
  StartTime       : int64 = 0;        // at which time got madExcept initialized?
  AmMeBpl         : boolean = false;  // are we madExcept_.bpl or another bpl containing madExcept.pas?
  AmInMeInit      : boolean = false;  // are we in the madExcept initialization section?
  AmInModuleFinal : boolean = false;  // has the module (exe/dll) finalization already started?
  InitCrash       : boolean = false;  // a crash has occurred in exe/dll initialization

var
  ReportFault : function (var ep: TExceptionPointers; mode: dword) : dword; stdcall = nil;

const
  cDelphiException = $0EEDFADE;
  cCppException    = $0EEFFACE;

type
  // internal type to get access to the current ExceptAddr and ExceptObject
  TRaiseFrame = record
    NextRaise       : pointer;
    ExceptAddr      : pointer;
    ExceptObject    : TObject;
    ExceptionRecord : PExceptionRecord;
  end;

type
  // registered exception handler storage
  TDAExceptHandler   = array of record sync: TSyncType; phase: TExceptPhase; handler: TExceptEvent;         end;
  TDAExceptHandlerOO = array of record sync: TSyncType; phase: TExceptPhase; handler: TExceptEventOO;       end;
  TDAActionHandler   = array of record sync: TSyncType; phase: TExceptPhase; handler: TExceptActionEvent;   end;
  TDAActionHandlerOO = array of record sync: TSyncType; phase: TExceptPhase; handler: TExceptActionEventOO; end;

var
  HandlerSection   : PRTLCriticalSection = nil;
  ExceptHandlers   : TDAExceptHandler;
  ExceptHandlersOO : TDAExceptHandlerOO;
  ActionHandlers   : TDAActionHandler;
  ActionHandlersOO : TDAActionHandlerOO;
  HiddenHandlers   : TDAExceptHandler;
  HiddenHandlersOO : TDAExceptHandlerOO;

type
  // process global buffer used by madExcept
  TPThreadName = ^TThreadName;
  TThreadName = packed record
    id          : dword;
    name        : PAnsiChar;
    next        : TPThreadName;
    class_      : PAnsiChar;
    creatorAddr : pointer;
    creatorTid  : dword;
    handle      : THandle;
  end;
  TMadExceptBuf = packed record
    antiFreezeMutex  : NativeUInt;
    threadNamesMutex : NativeUInt;
    threadNamesList  : TPThreadName;
    referenceCount   : integer;
    mapHandle        : NativeUInt;
  end;

var
  madExceptBuf : ^TMadExceptBuf = nil;

{ $ifndef d2009}
  type
    PInnerException = ^TInnerException;
    TInnerException = record
      ExceptClass    : string;
      ExceptMessage  : string;
      ExtException   : boolean;
      BcbTermination : boolean;
      ExceptAddr     : pointer;
      Context        : TContext;
      Inner          : PInnerException;
    end;
    TDAInnerException = array of TInnerException;
{ $endif}

type
  // extended exception access
  IMEExceptionEx = interface ['{0BCABCF1-B70F-4952-B907-A129A9BD19FD}']
    function  CriticalBugReportCallbackExists : boolean;
    function  GetCompleteThreadId : dword;
    procedure SetPhase (value: TExceptPhase);
    function  GetMailWasSent : boolean;
    procedure SetMailWasSent (value: boolean);
    function  GetMailWasSaved : boolean;
    procedure SetMailWasSaved (value: boolean);
    function  FirstCompleteCallback : boolean;
    function  FirstAutoSave : boolean;
    function  PSendThread : TPNativeUInt;
    { $ifndef d2009}
      procedure SetInner (const inner: TDAInnerException);
    { $endif}
  end;

// ***************************************************************
// some thread functions, a lot of undocumented stuff

function GetThreadList : TDACardinal;
// get a list of thread ids (the NT part is undocumented)
type TThreadEntry32 = record
       size          : dword;
       d1            : dword;
       thread        : dword;
       ownerProcess  : dword;
       d2            : array [4..6] of dword;
     end;
     TNtProcessInfo = packed record
       offset      : dword;
       numThreads  : dword;
       d1          : array [0..11] of dword;
       d2          : array [0..2] of pointer;
       pid         : NativeUInt;
       parentPid   : NativeUInt;
       handleCount : dword;
       sessionId   : dword;
       d3          : dword;
       d4          : array [0..11] of pointer;
       d6          : array [0..5] of dword;
       d7          : NativeUInt;
       threads     : array [0..maxInt shr 7 - 1] of packed record
                       startAddr_nt4 : pointer;
                       pid_nt4       : dword;
                       tid_nt4       : dword;
                       d8            : array [44..52] of dword;
                       startAddr_nt5 : pointer;
                       pid_nt5       : NativeUInt;
                       tid_nt5       : NativeUInt;
                       d9            : dword;
                     end;
     end;
var Thread32First             : function (snap: THandle; var te: TThreadEntry32) : bool; stdcall;
    Thread32Next              : function (snap: THandle; var te: TThreadEntry32) : bool; stdcall;
    CreateToolhelp32Snapshot  : function (flags, processId: dword) : THandle; stdcall;
    NtQuerySystemInformation  : function (infoClass: dword; buffer: pointer; bufSize: dword; returnSize: TPCardinal) : dword; stdcall;
    tsh    : THandle;
    c1, c2 : dword;
    te     : TThreadEntry32;
    p1     : pointer;
    npi    : ^TNtProcessInfo;
    i1     : integer;
begin
  result := nil;
  if GetVersion and $80000000 <> 0 then begin
    CreateToolhelp32Snapshot := GetProcAddress(GetModuleHandle(kernel32), 'CreateToolhelp32Snapshot');
    Thread32First            := GetProcAddress(GetModuleHandle(kernel32), 'Thread32First'           );
    Thread32Next             := GetProcAddress(GetModuleHandle(kernel32), 'Thread32Next'            );
    tsh := CreateToolHelp32Snapshot(4, 0);  // TH32CS_SnapThread = 4
    if tsh <> INVALID_HANDLE_VALUE then
      try
        te.size := sizeOf(TThreadEntry32);
        if Thread32First(tsh, te) then
          repeat
            if te.ownerProcess = GetCurrentProcessId then begin
              SetLength(result, Length(result) + 1);
              result[high(result)] := te.thread;
            end;
          until not Thread32Next(tsh, te);
      finally CloseHandle(tsh) end;
  end else begin
    NtQuerySystemInformation := GetProcAddress(GetModuleHandle('ntdll.dll'), 'NtQuerySystemInformation');
    c1 := 0;
    NtQuerySystemInformation(5, nil, 0, @c1);
    p1 := nil;
    try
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
          if npi^.pid = GetCurrentProcessId then
            for i1 := 0 to npi^.numThreads - 1 do begin
              if OS.winNtEnum > osWinNt4 then
                   c1 := npi^.threads[i1].tid_nt5
              else c1 := npi^.threads[i1].tid_nt4;
              SetLength(result, Length(result) + 1);
              result[high(result)] := c1;
            end;
          if npi^.offset = 0 then
            break;
          npi := pointer(NativeUInt(npi) + npi^.offset);
        end;
      end;
    finally LocalFree(HLOCAL(p1)) end;
  end;
end;

var
  OpenThreadProc   : function (access: dword; inheritHandle: bool; threadId: dword) : THandle; stdcall = nil;
  NtOpenThreadProc : function (var hThread: THandle; access: dword; objAttr, clientId: pointer) : dword; stdcall = nil;

// this opens a thread in any OS (completely undocumented!)
function OpenThread(tid, access: dword) : THandle;
type T9xHandleItem = packed record
       access    : dword;
       objAddr   : pointer;
     end;
     T9xHandleTable = packed record
       itemCount : integer;
       items     : array [0..maxInt shr 4 - 1] of T9xHandleItem;
     end;
const CNtObjAttr : array [0..5] of dword = ($18, 0, 0, 0, 0, 0);
var clientId     : array [0..1] of NativeUInt;
    c1, c2, c3   : THandle;
    oldObjAddr   : pointer;
begin
  result := 0;
  try
    if @OpenThreadProc <> nil then begin
      result := OpenThreadProc(access, true, tid);
    end else
      if GetVersion and $80000000 = 0 then begin
        if @NtOpenThreadProc <> nil then begin
          clientId[0] := 0;
          clientId[1] := tid;
          if NtOpenThreadProc(result, access, @CNtObjAttr, @clientId) <> 0 then
            result := 0;
        end;
      end else begin
        c1 := GetCurrentProcess;
        if DuplicateHandle(c1, c1, c1, @c2, 0, false, DUPLICATE_SAME_ACCESS) then
          try
            if Magic95 then c3 := c2
            else            c3 := c2 div 4;
            with T9xHandleTable(TPAPointer(GetCurrentProcessId xor Magic)^[17]^).items[c3] do begin
              oldObjAddr := objAddr;
              objAddr := pointer(tid xor Magic);
            end;
            if not DuplicateHandle(c1, c2, c1, @result, access, false, 0) then
              result := 0;
            T9xHandleTable(TPAPointer(GetCurrentProcessId xor Magic)^[17]^).items[c3].objAddr := oldObjAddr;
          finally CloseHandle(c2) end;
      end;
  except end;
end;

// ***************************************************************
// some general purpose helper functions

function ModuleName(module: HMODULE) : UnicodeString;
var arrCh : array [0..MAX_PATH] of WideChar;
begin
  if GetVersion and $80000000 = 0 then begin
    GetModuleFileNameW(module, arrCh, MAX_PATH);
    result := arrCh;
  end else begin
    GetModuleFileNameA(module, pointer(@arrCh), MAX_PATH);
    result := UnicodeString(AnsiString(PAnsiChar(@arrCh)));
  end;
end;

function KillExt(const str: UnicodeString) : UnicodeString;
var i1 : integer;
begin
  result := str;
  for i1 := Length(result) downto 1 do
    if result[i1] = '.' then begin
      Delete(result, i1, maxInt);
      break;
    end;
end;

function RelativeToAbsolute(const filePath: UnicodeString) : UnicodeString;
var i1, i2, i3 : integer;
begin
  result := filePath;
  if (Length(result) <= 2) or ((result[1] <> '\') and (result[2] <> ':')) then
    result := ExtractFilePathW(ModuleName(0)) + result
  else
    if (Length(result) > 1) and (result[1] = '\') and (result[2] <> '\') then
      result := ExtractFileDriveW(ModuleName(0)) + Copy(result, 2, maxInt);
  ReplaceStrW(result, '\.\', '\', true);
  i1 := Length(result);
  while i1 > 3 do begin
    if (result[i1] = '\') and (result[i1 - 1] = '.') and (result[i1 - 2] = '.') and (result[i1 - 3] = '\') then begin
      i3 := 1;
      for i2 := i1 - 4 downto 3 do
        if result[i2] = '\' then begin
          if (result[i2 + 1] = '.') and (result[i2 + 2] = '.') and (result[i2 + 3] = '\') then
            inc(i3)
          else
            dec(i3);
          if i3 = 0 then begin
            Delete(result, i2, i1 - i2);
            i1 := i2 + 1;
            break;
          end;
        end;
    end;
    dec(i1);
  end;
end;

function GetTempPath : UnicodeString;
const CSIDL_APPDATA = $001a;
var arrCh : array [0..MAX_PATH] of WideChar;
begin
  if GetVersion and $80000000 = 0 then begin
    if windows.GetTempPathW(MAX_PATH, arrCh) > 0 then
      result := arrCh
    else
      result := '';
    if result = '' then
      result := GetSpecialFolderW(CSIDL_APPDATA, false);
    if result <> '' then begin
      CreateDirectoryW(arrCh, nil);
      if result[Length(result)] <> '\' then
        result := result + '\';
      result := result + KillExt(ExtractFileNameW(ModuleName(0))) + '.madExcept';
      CreateDirectoryW(PWideChar(result), nil);
      result := result + '\';
    end;
  end else
    if windows.GetTempPathA(MAX_PATH, pointer(@arrCh)) > 0 then begin
      result := UnicodeString(AnsiString(PAnsiChar(@arrCh)));
      if result <> '' then begin
        CreateDirectoryA(pointer(@arrCh), nil);
        if result[Length(result)] <> '\' then
          result := result + '\';
        result := result + KillExt(ExtractFileNameW(ModuleName(0))) + '.madExcept';
        CreateDirectoryA(PAnsiChar(AnsiString(result)), nil);
        result := result + '\';
      end;
    end else
      result := '';
end;

procedure ClearTempPath;
var tp  : UnicodeString;
    wfd : TWin32FindDataW;
    fh  : THandle;
begin
  tp := GetTempPath;
  if tp <> '' then
    if GetVersion and $80000000 = 0 then begin
      if GetFileAttributesW(PWideChar(tp)) <> INVALID_FILE_ATTRIBUTES then begin
        fh := FindFirstFileW(PWideChar(tp + '*.*'), wfd);
        if fh <> INVALID_HANDLE_VALUE then begin
          repeat
            DeleteFileW(PWideChar(tp + wfd.cFileName));
          until not FindNextFileW(fh, wfd);
          windows.FindClose(fh);
        end;
        RemoveDirectoryW(PWideChar(tp));
      end;
    end else
      if GetFileAttributesA(PAnsiChar(AnsiString(tp))) <> INVALID_FILE_ATTRIBUTES then begin
        fh := FindFirstFileA(PAnsiChar(AnsiString(tp) + '*.*'), PWin32FindDataA(@wfd)^);
        if fh <> INVALID_HANDLE_VALUE then begin
          repeat
            DeleteFileA(PAnsiChar(AnsiString(tp) + PWin32FindDataA(@wfd).cFileName));
          until not FindNextFileA(fh, PWin32FindDataA(@wfd)^);
          windows.FindClose(fh);
        end;
        RemoveDirectoryA(PAnsiChar(AnsiString(tp)));
      end;
end;

function CompName : UnicodeString;
var c1    : dword;
    arrCh : array [0..MAX_PATH] of WideChar;
begin
  c1 := MAX_PATH;
  if GetVersion and $80000000 = 0 then begin
    GetComputerNameW(arrCh, c1);
    result := arrCh;
  end else begin
    GetComputerNameA(pointer(@arrCh), c1);
    result := UnicodeString(AnsiString(PAnsiChar(@arrCh)));
  end;
end;

function RegReadStr(key: HKEY; const path: UnicodeString; const name: UnicodeString = '') : UnicodeString;
var key2   : HKEY;
    c1, c2 : dword;
    p1     : PWideChar;
begin
  result := '';
  if GetVersion and $80000000 = 0 then begin
    if RegOpenKeyExW(key, PWideChar(path), 0, KEY_READ, key2) = ERROR_SUCCESS then begin
      c1 := 0;
      if (RegQueryValueExW(key2, PWideChar(name), nil, nil, nil, @c1) = ERROR_SUCCESS) and (c1 <> 0) then begin
        c1 := c1 * 2;
        p1 := pointer(LocalAlloc(LPTR, c1));
        if RegQueryValueExW(key2, PWideChar(name), nil, @c2, pointer(p1), @c1) = ERROR_SUCCESS then
          result := p1;
        LocalFree(HLOCAL(p1));
      end;
      RegCloseKey(key2);
    end;
  end else
    if RegOpenKeyExA(key, PAnsiChar(AnsiString(path)), 0, KEY_READ, key2) = ERROR_SUCCESS then begin
      c1 := 0;
      if (RegQueryValueExA(key2, PAnsiChar(AnsiString(name)), nil, nil, nil, @c1) = ERROR_SUCCESS) and (c1 <> 0) then begin
        c1 := c1 * 2;
        p1 := pointer(LocalAlloc(LPTR, c1));
        if RegQueryValueExA(key2, PAnsiChar(AnsiString(name)), nil, @c2, pointer(p1), @c1) = ERROR_SUCCESS then
          result := UnicodeString(AnsiString(PAnsiChar(p1)));
        LocalFree(HLOCAL(p1));
      end;
      RegCloseKey(key2);
    end;
end;

function RegWriteStr(key: HKEY; const path, name, value: UnicodeString) : boolean;
var key2 : HKEY;
    c1   : dword;
    s1   : AnsiString;
begin
  result := false;
  if GetVersion and $80000000 = 0 then begin
    if RegCreateKeyExW(key, PWideChar(path), 0, nil, 0, KEY_ALL_ACCESS, nil, key2, @c1) = ERROR_SUCCESS then begin
      result := RegSetValueExW(key2, PWideChar(name), 0, REG_SZ, PWideChar(value), Length(value) * 2 + 2) = ERROR_SUCCESS;
      RegCloseKey(key2);
    end;
  end else
    if RegCreateKeyExA(key, PAnsiChar(AnsiString(path)), 0, nil, 0, KEY_ALL_ACCESS, nil, key2, @c1) = ERROR_SUCCESS then begin
      s1 := AnsiString(value);
      result := RegSetValueExA(key2, PAnsiChar(AnsiString(name)), 0, REG_SZ, PAnsiChar(s1), Length(s1) + 1) = ERROR_SUCCESS;
      RegCloseKey(key2);
    end;
end;

function RegDelVal(key: HKEY; const path: UnicodeString; const name: UnicodeString = '') : boolean;
var key2 : HKEY;
begin
  result := false;
  if GetVersion and $80000000 = 0 then begin
    if RegOpenKeyExW(key, PWideChar(path), 0, KEY_ALL_ACCESS, key2) = ERROR_SUCCESS then begin
      result := RegDeleteValueW(key2, PWideChar(name)) = ERROR_SUCCESS;
      RegCloseKey(key2);
    end;
  end else
    if RegOpenKeyExA(key, PAnsiChar(AnsiString(path)), 0, KEY_ALL_ACCESS, key2) = ERROR_SUCCESS then begin
      result := RegDeleteValueA(key2, PAnsiChar(AnsiString(name))) = ERROR_SUCCESS;
      RegCloseKey(key2);
    end;
end;

function GetSeconds : int64;
var st : TSystemTime;
    ft : TFileTime;
begin
  GetSystemTime(st);
  SystemTimeToFileTime(st, ft);
  result := int64(ft) div 10000000;
end;

procedure InitSecAttr(var sa: TSecurityAttributes; var sd: TSecurityDescriptor);

  function GetProcessSid(processHandle: THandle; var saa: PSidAndAttributes) : boolean;
  var token : THandle;
      size  : dword;
  begin
    result := false;
    if OpenProcessToken(processHandle, TOKEN_QUERY, token) then begin
      size := 0;
      GetTokenInformation(token, TokenUser, nil, 0, size);
      saa := pointer(LocalAlloc(LPTR, size * 2));
      if GetTokenInformation(token, TokenUser, saa, size * 2, size) then
           result := true
      else LocalFree(HLOCAL(saa));
      CloseHandle(token);
    end;
  end;

const
  CEveryoneSia : TSidIdentifierAuthority = (value: (0, 0, 0, 0, 0,  1));
  CSystemSia   : TSidIdentifierAuthority = (value: (0, 0, 0, 0, 0,  5));
type
  TTrustee = record
    multiple : pointer;
    multop   : dword;
    form     : dword;
    type_    : dword;
    sid      : PSid;
  end;
  TExplicitAccess = record
    access  : dword;
    mode    : dword;
    inherit : dword;
    trustee : TTrustee;
  end;
var seia       : function (count: dword; ea: pointer; oldAcl: PAcl; var newAcl: PAcl) : dword; stdcall;
    sid1, sid2 : PSid;
    dacl       : PAcl;
    saa        : PSidAndAttributes;
    ea         : array [0..2] of TExplicitAccess;
begin
  sid1 := nil;
  sid2 := nil;
  saa  := nil;
  dacl := nil;
  seia := GetProcAddress(GetModuleHandleA('advapi32.dll'), 'SetEntriesInAclA');
  if @seia <> nil then begin
    if AllocateAndInitializeSid(CEveryoneSia, 1, 0,  0, 0, 0, 0, 0, 0, 0, sid1) and
       AllocateAndInitializeSid(CSystemSia,   1, 18, 0, 0, 0, 0, 0, 0, 0, sid2) and
       GetProcessSid(GetCurrentProcess, saa) and (saa <> nil) then begin
      ZeroMemory(@ea, sizeOf(ea));
      ea[0].mode          := 1; // GRANT_ACCESS
      ea[0].trustee.form  := 0; // TRUSTEE_IS_SID
      ea[0].trustee.type_ := 1; // TRUSTEE_IS_USER
      ea[0].access        := SECTION_MAP_READ;
      ea[0].trustee.sid   := sid1;
      ea[1].mode          := 1; // GRANT_ACCESS
      ea[1].trustee.form  := 0; // TRUSTEE_IS_SID
      ea[1].trustee.type_ := 1; // TRUSTEE_IS_USER
      ea[1].access        := STANDARD_RIGHTS_ALL or SPECIFIC_RIGHTS_ALL;
      ea[1].trustee.sid   := sid2;
      ea[2].mode          := 1; // GRANT_ACCESS
      ea[2].trustee.form  := 0; // TRUSTEE_IS_SID
      ea[2].trustee.type_ := 1; // TRUSTEE_IS_USER
      ea[2].access        := STANDARD_RIGHTS_ALL or SPECIFIC_RIGHTS_ALL;
      ea[2].trustee.sid   := saa.Sid;
      if seia(3, @ea, nil, dacl) <> 0 then
        dacl := nil;
    end;
  end;
  InitializeSecurityDescriptor(@sd, SECURITY_DESCRIPTOR_REVISION);
  SetSecurityDescriptorDacl(@sd, true, dacl, false);
  if sid1 <> nil then
    FreeSid(sid1);
  if sid2 <> nil then
    FreeSid(sid2);
  if saa <> nil then
    LocalFree(HLOCAL(saa));
  sa.nLength := sizeOf(sa);
  sa.lpSecurityDescriptor := @sd;
  sa.bInheritHandle := false;
end;

function BcbHelper_GetIntraWebVersion(TIWServerControllerBase_DoException: pointer) : integer;
// find out IntraWeb version
// helper function available here, cause BCB doesn't seem to like "ParseFunction"
var fi : TFunctionInfo;
begin
  result := 0;
  fi := ParseFunction(TIWServerControllerBase_DoException);
  if fi.IsValid then
    if dword(pointer(NativeUInt(fi.CodeBegin) + NativeUInt(fi.CodeLen) - 4)^) and $ffffff00 = $0004c200 then begin
      // IntraWeb 7.2.33
      result := 2
    end else
      if byte(pointer(NativeUInt(fi.CodeBegin) + NativeUInt(fi.CodeLen) - 1)^) = $c3 then
        // older IntraWeb versions
        result := 1;
end;

// ***************************************************************
// some module functions

type
  TModule = record
    handle   : HMODULE;
    fileName : UnicodeString;
  end;
  TDAModule = array of TModule;

// returns all modules of the current process
function GetModuleList : TDAModule;
var p1, p2 : pointer;
    mbi    : TMemoryBasicInformation;
    arrCh  : array [0..MAX_PATH] of WideChar;
    i1     : integer;
    b1     : boolean;
    s1     : UnicodeString;
begin
  SetLength(result, 16);
  i1 := 0;
  p1 := nil;
  p2 := nil;
  while VirtualQuery(p1, mbi, sizeOf(mbi)) = sizeOf(mbi) do begin
    if (mbi.State = MEM_COMMIT) and
       (mbi.Protect <> PAGE_NOACCESS) and
       (mbi.AllocationBase <> p2) and
       (mbi.AllocationBase = mbi.BaseAddress) then begin
      if GetVersion and $80000000 = 0 then begin
        b1 := GetModuleFileNameW(HMODULE(mbi.AllocationBase), arrCh, MAX_PATH) > 0;
        if b1 then
          s1 := arrCh;
      end else begin
        b1 := GetModuleFileNameA(HMODULE(mbi.AllocationBase), pointer(@arrCh), MAX_PATH) > 0;
        if b1 then
          s1 := UnicodeString(AnsiString(PAnsiChar(@arrCh)));
      end;
      if b1 then begin
        if i1 = Length(result) then
          SetLength(result, i1 * 2);
        with result[i1] do begin
          handle   := HMODULE(mbi.AllocationBase);
          fileName := ExtractFileNameW(s1);
        end;
        inc(i1);
      end;
    end;
    p2 := mbi.AllocationBase;
    NativeUInt(p1) := NativeUInt(p1) + mbi.RegionSize;
  end;
  SetLength(result, i1);
end;

procedure PatchImportTable(module: HMODULE; old, new: pointer);

  procedure InvalidImportTable;
  var s1 : UnicodeString;
  begin
    if (module = HInstance) and (DebugHook <> 0) then begin
      s1 := ExtractFileNameW(ModuleName(HInstance));
      if GetVersion and $80000000 = 0 then
        MessageBoxW(0, 'The import table is invalid.' + #$D#$A + #$D#$A + 'This way madExcept can''t install the thread hooks.', PWideChar(s1), 0)
      else
        MessageBoxA(0, 'The import table is invalid.' + #$D#$A + #$D#$A + 'This way madExcept can''t install the thread hooks.', PAnsiChar(AnsiString(s1)), 0);
    end;
  end;

var pinh : PImageNtHeaders32;
    pid  : ^TImageImportDirectory;
    p1   : TPPointer;
    c1   : dword;
    eis  : dword;  // end of import section
begin
  pinh := GetImageNtHeaders(module);
  if pinh <> nil then begin
    if pinh.OptionalHeader.Magic = IMAGE_NT_OPTIONAL_HDR64_MAGIC then begin
      with PImageOptionalHeader64(@pinh.OptionalHeader).DataDirectory[IMAGE_DIRECTORY_ENTRY_IMPORT] do begin
        pid := pointer(module + VirtualAddress);
        eis := VirtualAddress + Size;
      end;
    end else
      with pinh.OptionalHeader.DataDirectory[IMAGE_DIRECTORY_ENTRY_IMPORT] do begin
        pid := pointer(module + VirtualAddress);
        eis := VirtualAddress + Size;
      end;
    if pid <> nil then
      while pid.Name_ <> 0 do begin
        if pid.ThunkArray > eis then begin
          InvalidImportTable;
          break;
        end;
        if pid.ThunkArray <> 0 then begin
          p1 := pointer(module + pid.ThunkArray);
          while p1^ <> nil do begin
            if (p1^ = old) and VirtualProtect(p1, sizeOf(pointer), PAGE_EXECUTE_READWRITE, @c1) then begin
              p1^ := new;
              VirtualProtect(p1, sizeOf(pointer), c1, @c1);
            end;
            inc(p1);
          end;
        end;
        inc(pid);
      end;
  end;
end;

procedure PatchImportTables(const modules: TDAModule; old, new: pointer);
var i1 : integer;
begin
  for i1 := 0 to high(modules) do
    if (GetVersion and $80000000 = 0) or (modules[i1].handle < $80000000) then
      PatchImportTable(modules[i1].handle, old, new);
  FlushInstructionCache(GetCurrentProcess, nil, 0);
end;

// ***************************************************************
// some madExcept specific tool functions

function IsTrueUnicodeString(const str: UnicodeString) : boolean;
// Can the string safely be converted to ansi without losing any information?
var i1 : integer;
begin
  result := str <> UnicodeString(AnsiString(PAnsiChar(AnsiString(str))));
  if not result then
    for i1 := 1 to length(str) do
      if word(str[i1]) and $ff00 <> 0 then begin
        result := true;
        break;
      end;
end;

function PackUnicodeString(const str: UnicodeString) : PAnsiChar;
// Older madExcept builds stored ansi strings, only.
// We want to stay compatible in our global data structures to older builds.
// So we store an ansi string, followed by a #0 char and then the unicode string.
// Older madExcept builds (fortunately) stop at the #0 char and so will not be
// confused by the unicode string stored after the #0 char.
var as1        : AnsiString;
    len1, len2 : integer;
begin
  if str <> '' then begin
    as1 := AnsiString(str);
    if IsTrueUnicodeString(str) then begin
      // the string really does contain unicode characters
      len1 := Length(as1) + 1;
      len2 := (Length(str) + 1) * 2;
      result := pointer(LocalAlloc(LPTR, len1 + len2));
      Move(PAnsiChar(as1)^, result^, len1);
      Move(PWideChar(str)^, (result + len1)^, len2);
    end else begin
      // the string seems to be a simple ansi string
      len1 := Length(as1) + 1;
      result := pointer(LocalAlloc(LPTR, len1));
      Move(PAnsiChar(as1)^, result^, len1);
    end;
    HideLeak(pointer(result));
  end else
    result := nil;
end;

function PackAnsiString(const str: AnsiString) : PAnsiChar;
var len : integer;
begin
  if str <> '' then begin
    len := Length(str) + 1;
    result := pointer(LocalAlloc(LPTR, len));
    Move(PAnsiChar(str)^, result^, len);
    HideLeak(pointer(result));
  end else
    result := nil;
end;

function UnpackUnicodeString(localStr: PAnsiChar) : UnicodeString;
// Here we read out a global string.
// Older madExcept builds only store ansi string.
// Newer madExcept builds store an ansi string, followed by a #0 + unicode string.
// We can find out which is which by using the "LocalSize" API.
// If the allocated buffer size is >= 3 times the length of the ansi string,
// obviously there's more data following, which can only be the unicode string.
var as1 : AnsiString;
begin
  if localStr <> '' then begin
    as1 := localStr;
    if LocalSize(HLOCAL(localStr)) > dword(Length(as1) * 3) then
      result := PWideChar(NativeUInt(localStr) + dword(Length(as1)) + 1)
    else
      result := UnicodeString(as1);
  end else
    result := '';
end;

procedure SetThreadInfo(threadId: dword; threadHandle: THandle; threadName, threadClass: UnicodeString; threadCreator: pointer; creatorTid: dword);
var pptn : ^TPThreadName;
    ptn  : TPThreadName;
    new  : boolean;
    th   : THandle;
begin
  if madExceptBuf <> nil then begin
    WaitForSingleObject(madExceptBuf^.threadNamesMutex, INFINITE);
    try
      new := (threadName <> '') or (threadCreator <> nil);
      pptn := @madExceptBuf^.threadNamesList;
      while (pptn^ <> nil) and (pptn^^.id <> threadId) do
        pptn := @pptn^^.next;
      th := 0;
      if pptn^ <> nil then begin
        ptn := pptn^;
        pptn^ := pptn^^.next;
        if new then begin
          if threadName = '' then
            threadName := UnpackUnicodeString(ptn^.name);
          if {$ifdef win64} true {$else} LocalSize(HLOCAL(ptn)) > 12 {$endif} then begin
            if threadClass   = ''  then threadClass   := UnpackUnicodeString(ptn^.class_);
            if threadCreator = nil then threadCreator := ptn^.creatorAddr;
            if creatorTid    = 0   then creatorTid    := ptn^.creatorTid;
          end;
        end;
        if {$ifdef win64} true {$else} LocalSize(HLOCAL(ptn)) > 24 {$endif} then
          th := ptn^.handle;
        if ptn^.name <> nil then
          LocalFree(HLOCAL(ptn^.name));
        if (ptn^.class_ <> nil) and ({$ifdef win64} true {$else} LocalSize(HLOCAL(ptn)) > 12 {$endif}) then
          LocalFree(HLOCAL(ptn^.class_));
        LocalFree(HLOCAL(ptn));
      end;
      if new then begin
        if th = 0 then begin
          if threadHandle = 0 then
            th := OpenThread(threadId, SYNCHRONIZE or $40)
          else
            DuplicateHandle(GetCurrentProcess, threadHandle, GetCurrentProcess, @th, SYNCHRONIZE or $40, false, 0);
          if th <> 0 then
            HideLeak(th);
        end;
        if th <> 0 then begin
          ptn := pointer(LocalAlloc(LPTR, sizeOf(TThreadName)));
          HideLeak(ptn);
          ptn^.id := threadId;
          ptn^.handle := th;
          ptn^.name   := PackUnicodeString(threadName);
          ptn^.class_ := PackUnicodeString(threadClass);
          HideLeak(pointer(ptn^.name));
          HideLeak(pointer(ptn^.class_));
          ptn^.creatorAddr := threadCreator;
          ptn^.creatorTid  := creatorTid;
          ptn^.next := madExceptBuf^.threadNamesList;
          madExceptBuf^.threadNamesList := ptn;
        end;
      end else
        if th <> 0 then
          CloseHandle(th);
      if not AmInMeInit then begin
        // check all threads, remove all which are already terminated
        ptn := madExceptBuf^.threadNamesList;
        while ptn <> nil do begin
          if ({$ifdef win64} true {$else} LocalSize(HLOCAL(ptn)) > 24 {$endif}) and (WaitForSingleObject(ptn^.handle, 0) = WAIT_OBJECT_0) then begin
            SetThreadInfo(ptn^.id, 0, '', '', nil, 0);
            break;
          end;
          ptn := ptn^.next;
        end;
      end;
    finally ReleaseMutex(madExceptBuf^.threadNamesMutex) end;
  end;
end;

type
  TThreadNameInfo = record
    FType     : LongWord;  // has to be 0x1000
    FName     : PAnsiChar; // thread name
    FThreadId : LongWord;  // thread ID ("-1" indicates caller thread)
    FFlags    : LongWord;  // reserved, must be 0
  end;

procedure NameThread(threadId: dword; const threadName: UnicodeString);
{$ifdef d7}
  var tni : TThreadNameInfo;
      as1 : AnsiString;
{$endif}
begin
  SetThreadInfo(threadID, 0, threadName, '', nil, 0);
  {$ifdef d7}
    if (threadName <> '') and (DebugHook <> 0) then begin
      as1 := EncodeUtf8(threadName);
      tni.FType     := $1000;
      tni.FName     := PAnsiChar(as1);
      tni.FThreadID := threadID;
      tni.FFlags    := 0;
      try
        RaiseException($406D1388, 0, sizeOf(TThreadNameInfo) div sizeof(LongWord), @tni);
      except end;
    end;
  {$endif}
end;

function GetThreadInfoStr(tid: dword; forceShow: boolean; var creatorAddr: pointer; var creatorTid: dword) : UnicodeString;
// get/create the name of the specified thread
var ptn : TPThreadName;
begin
  if (madExceptBuf <> nil) and (WaitForSingleObject(madExceptBuf^.threadNamesMutex, 50) = WAIT_OBJECT_0) then begin
    try
      result := '';
      creatorAddr := nil;
      ptn := madExceptBuf^.threadNamesList;
      while (ptn <> nil) and (ptn^.id <> tid) do
        ptn := ptn^.next;
      if ptn <> nil then begin
        result := UnpackUnicodeString(ptn^.name);
        if {$ifdef win64} true {$else} LocalSize(HLOCAL(ptn)) > 12 {$endif} then
          try
            creatorAddr := ptn^.creatorAddr;
            creatorTid  := ptn^.creatorTid;
          except end;
      end;
      if forceShow or ((result <> '-') and (result <> 'madExcept - AntiFreezeThread') and (result <> 'madExcept - HandleExceptionThread') and (result <> 'madExcept - TraceProcessThread')) then begin
        if (result = '') or (result = '-') then begin
          result := 'thread ' + IntToHexExW(tid);
          try
            if (ptn <> nil) and ({$ifdef win64} true {$else} LocalSize(HLOCAL(ptn)) > 12 {$endif}) and (ptn^.class_ <> nil) and (ptn^.class_^ <> #0) then
              result := result + ' (' + UnpackUnicodeString(ptn^.class_) + ')';
          except end;
        end else result := result + ' (' + IntToHexExW(tid) + ')';
      end else result := '';
    finally ReleaseMutex(madExceptBuf^.threadNamesMutex) end;
  end else begin
    result      := 'thread ' + IntToHexExW(tid);
    creatorAddr := nil;
  end;
end;

function GetThreadName(threadId: dword = 0) : UnicodeString;
var addr    : pointer;
    creator : dword;
begin
  if threadId = 0 then
    threadId := GetCurrentThreadId;
  result := GetThreadInfoStr(threadId, true, addr, creator);
end;

function GetThreadCreatorAddr(threadId: dword = 0) : pointer;
var creator : dword;
begin
  if threadId = 0 then
    threadId := GetCurrentThreadId;
  result := nil;
  creator := 0;
  GetThreadInfoStr(threadId, true, result, creator);
end;

// beginning with 2k3sp1 TRtlCriticalVersion.LockCount behaves differently
var CsVersion : integer = -1;
function IsNewCs : boolean;
var cs : TRtlCriticalSection;
begin
  if CsVersion = -1 then begin
    InitializeCriticalSection(cs);
    EnterCriticalSection(cs);
    if cs.LockCount <> 0 then
      CsVersion := 1
    else
      CsVersion := 0;
    LeaveCriticalSection(cs);
    DeleteCriticalSection(cs);
  end;
  result := CsVersion = 1;
end;

function IsProcessBlocked(wait: integer = 0) : boolean;

  function GetTebIndex(index: NativeUInt) : pointer;
  asm
    {$ifdef win64}
      .noframe
      mov rax, gs:[abs $30]
      mov rax, [rax + $60]
      add rax, index
      mov rax, [rax]
    {$else}
      mov ecx, fs:[$30]
      add ecx, index
      mov eax, [ecx]
    {$endif}
  end;

  function IsSectionLocked(section: pointer) : boolean;
  begin
    result := section <> nil;
    if result then
      if IsNewCS then
        result := PRtlCriticalSection(section).LockCount and 1 = 0
      else
        result := PRtlCriticalSection(section).LockCount > -1;
  end;

begin
  if IsLibrary and (AmInModuleFinal or InitCrash) then
    result := true
  else
    repeat
      if GetVersion and $80000000 = 0 then
        result := IsSectionLocked(GetTebIndex({$ifdef win64}$110{$else}$a0{$endif})) or  // loader lock -> initialization
                  IsSectionLocked(GetTebIndex({$ifdef win64} $38{$else}$1c{$endif}))     //    peb lock -> finalization
      else
        result := PInt(GetCurrentProcessId xor Magic + $64)^ <> 0;  // 9x thread section
      if not result then
        break;
      if wait <= 0 then
        break;
      dec(wait, 10);
      Sleep(10);
    until false;
end;

var PreviousIsValidModule     : HMODULE  = 0;
    PreviousIsValidModuleSize : cardinal = 0;
function IsValidObjectEx(obj: TObject; out className: AnsiString; out isNewObjectType: boolean; const baseClass: AnsiString = ''; allowSlowExecution: boolean = false) : boolean;
{$ifndef win64}
  const
    vmtOldSelfPtr = -76;  // Delphi 4 - Delphi 2007
    vmtNewSelfPtr = -88;  // Delphi 2009 and newer
{$endif}

  function IsValidObject2({$ifndef win64} vmtSelfPtr: integer; {$endif} obj: TObject; out className: AnsiString; const baseClass: AnsiString; suggestedModule: HMODULE; suggestedModuleSize: dword) : boolean;

    function InRangeOrZero(value, min, max: NativeUInt) : boolean;
    begin
      result := (value = 0) or ((value >= min) and (value <= max));
    end;

  var module     : HMODULE;
      moduleSize : dword;
      nh         : PImageNtHeaders32;
      codeBegin  : NativeUInt;
      codeEnd    : NativeUInt;
      dataBegin  : NativeUInt;
      c1, c2, c3 : NativeUInt;
      i1         : integer;
      buf        : NativeUInt;
      s1         : AnsiString;
      sh         : PImageSectionHeader;
  begin
    result := false;
    try
      if obj <> nil then begin
        buf := NativeUInt(obj.ClassType) - NativeUInt(-vmtSelfPtr);
        if (buf > suggestedModule) and (buf < suggestedModule + suggestedModuleSize) then
          module := suggestedModule
        else
          if not FindModuleA(pointer(buf), module, s1) then
            module := 0;
        if module <> 0 then begin
          nh := pointer(module + dword(pointer(module + CENEWHDR)^));
          if nh <> nil then begin
            if nh.OptionalHeader.Magic = IMAGE_NT_OPTIONAL_HDR64_MAGIC then begin
              moduleSize := PImageOptionalHeader64(@nh.OptionalHeader).SizeOfImage;
              NativeUInt(sh) := NativeUInt(nh) + sizeOf(TImageNtHeaders64);
            end else begin
              moduleSize := nh.OptionalHeader.SizeOfImage;
              NativeUInt(sh) := NativeUInt(nh) + sizeOf(TImageNtHeaders32);
            end;
            PreviousIsValidModule := module;
            PreviousIsValidModuleSize := moduleSize;
            if sh.Characteristics and IMAGE_SCN_CNT_CODE <> 0 then begin
              codeBegin := module    + sh.VirtualAddress;
              codeEnd   := codeBegin + sh.Misc.VirtualSize - 3;
              inc(sh);
              if sh.Characteristics and IMAGE_SCN_CNT_CODE <> 0 then
                codeEnd := module + sh.VirtualAddress + sh.Misc.VirtualSize - 3;
            end else
              if nh.OptionalHeader.Magic = IMAGE_NT_OPTIONAL_HDR64_MAGIC then begin
                codeBegin := module    + PImageOptionalHeader64(@nh.OptionalHeader).BaseOfCode;
                codeEnd   := codeBegin + PImageOptionalHeader64(@nh.OptionalHeader).SizeOfCode - 3;
              end else begin
                codeBegin := module    + nh.OptionalHeader.BaseOfCode;
                codeEnd   := codeBegin + nh.OptionalHeader.SizeOfCode - 3;
              end;
            if nh.OptionalHeader.Magic = IMAGE_NT_OPTIONAL_HDR64_MAGIC then begin
              dataBegin := codeEnd;
              NativeUInt(sh) := NativeUInt(nh) + sizeOf(TImageNtHeaders64);
              for i1 := 0 to nh.FileHeader.NumberOfSections - 1 do begin
                if (sh.Characteristics and IMAGE_SCN_CNT_INITIALIZED_DATA   <> 0) or
                   (sh.Characteristics and IMAGE_SCN_CNT_UNINITIALIZED_DATA <> 0) then begin
                  dataBegin := module + sh.VirtualAddress;
                  break;
                end;
                inc(sh);
              end;
              c1 := TPNativeUInt(buf)^;
              if c1 >= dataBegin then
                // BCB likes to store its own classes in the data section
                codeEnd := dataBegin + PImageOptionalHeader64(@nh.OptionalHeader).SizeOfInitializedData - 3;
            end else begin
              dataBegin := module + nh.OptionalHeader.BaseOfData;
              c1 := TPNativeUInt(buf)^;
              if c1 >= dataBegin then
                // BCB likes to store its own classes in the data section
                codeEnd := dataBegin + nh.OptionalHeader.SizeOfInitializedData - 3;
            end;
            {$ifdef win64}
              if (c1 = buf + NativeUInt(-vmtSelfPtr)) and
                 InRangeOrZero(TPNativeUInt(c1 - NativeUInt(-vmtClassName   ))^, c1,        codeEnd) and
                 InRangeOrZero(TPNativeUInt(c1 - NativeUInt(-vmtDynamicTable))^, c1,        codeEnd) and
                 InRangeOrZero(TPNativeUInt(c1 - NativeUInt(-vmtMethodTable ))^, c1,        codeEnd) and
                 InRangeOrZero(TPNativeUInt(c1 - NativeUInt(-vmtFieldTable  ))^, c1,        codeEnd) and
                 InRangeOrZero(TPNativeUInt(c1 - NativeUInt(-vmtTypeInfo    ))^, codeBegin, codeEnd) and
                 InRangeOrZero(TPNativeUInt(c1 - NativeUInt(-vmtInitTable   ))^, codeBegin, codeEnd) and
                 InRangeOrZero(TPNativeUInt(c1 - NativeUInt(-vmtAutoTable   ))^, codeBegin, codeEnd) and
                 InRangeOrZero(TPNativeUInt(c1 - NativeUInt(-vmtIntfTable   ))^, codeBegin, codeEnd) then begin
                s1 := ShortString(pointer(TPPointer(c1 - NativeUInt(-vmtClassName))^)^);
                c2 := TPNativeUInt(c1 - NativeUInt(-vmtTypeInfo))^;
                c3 := TPNativeUInt(c1 - NativeUInt(-vmtParent  ))^;
                result := IsValidIdentW(DecodeUtf8(s1), true) and
                          ((c2 = 0) or (ShortString(pointer(c2 + 1)^) = s1)) and
                          ((baseClass = '') or (s1 = baseClass) or ((baseClass = 'Exception') and (s1 = 'MadException')) or IsValidObject2(TObject(c3), className, baseClass, module, moduleSize));
                if result then
                  className := s1;
              end;
            {$else}
              if (c1 = buf + NativeUInt(-vmtSelfPtr)) and
                 InRangeOrZero(TPNativeUInt(c1 - NativeUInt(-vmtSelfPtr - 32))^, c1,        codeEnd) and         // vmtClassName
                 InRangeOrZero(TPNativeUInt(c1 - NativeUInt(-vmtSelfPtr - 28))^, c1,        codeEnd) and         // vmtDynamicTable
                 InRangeOrZero(TPNativeUInt(c1 - NativeUInt(-vmtSelfPtr - 24))^, c1,        codeEnd) and         // vmtMethodTable
                 InRangeOrZero(TPNativeUInt(c1 - NativeUInt(-vmtSelfPtr - 20))^, c1,        codeEnd) and         // vmtFieldTable
                 InRangeOrZero(TPNativeUInt(c1 - NativeUInt(-vmtSelfPtr - 16))^, codeBegin, codeEnd) and         // vmtTypeInfo
                 InRangeOrZero(TPNativeUInt(c1 - NativeUInt(-vmtSelfPtr - 12))^, codeBegin, codeEnd) and         // vmtInitTable
                 InRangeOrZero(TPNativeUInt(c1 - NativeUInt(-vmtSelfPtr -  8))^, codeBegin, codeEnd) and         // vmtAutoTable
                 InRangeOrZero(TPNativeUInt(c1 - NativeUInt(-vmtSelfPtr -  4))^, codeBegin, codeEnd) then begin  // vmtIntfTable
                s1 := ShortString(pointer(TPPointer(c1 - NativeUInt(-vmtSelfPtr - 32))^)^);  // vmtClassName
                c2 := TPNativeUInt(c1 - NativeUInt(-vmtSelfPtr - 16))^;  // vmtTypeInfo
                c3 := TPNativeUInt(c1 - NativeUInt(-vmtSelfPtr - 40))^;  // vmtParent
                result := IsValidIdentW(DecodeUtf8(s1), true) and
                          ((c2 = 0) or (ShortString(pointer(c2 + 1)^) = s1)) and
                          ((baseClass = '') or (s1 = baseClass) or ((baseClass = 'Exception') and (s1 = 'MadException')) or IsValidObject2(vmtSelfPtr, TObject(c3), className, baseClass, module, moduleSize));
                if result then
                  className := s1;
              end;
            {$endif}
          end;
        end;
      end;
    except end;
  end;

begin
  result := false;
  isNewObjectType := false;
  if ((    allowSlowExecution) and (not IsBadReadPtr2(obj, sizeOf(pointer)))) or
     ((not allowSlowExecution) and (not IsBadReadPtr (obj, sizeOf(pointer)))) then begin
    {$ifdef win64}
      result := IsValidObject2(obj, className, baseClass, PreviousIsValidModule, PreviousIsValidModuleSize);
      isNewObjectType := true;
    {$else}
      result := IsValidObject2({$ifdef d2009} vmtNewSelfPtr {$else} vmtOldSelfPtr {$endif}, obj, className, baseClass, PreviousIsValidModule, PreviousIsValidModuleSize);
      if result then
        isNewObjectType := {$ifdef d2009} true {$else} false {$endif}
      else
        if not result then begin
          result := IsValidObject2({$ifdef d2009} vmtOldSelfPtr {$else} vmtNewSelfPtr {$endif}, obj, className, baseClass, PreviousIsValidModule, PreviousIsValidModuleSize);
          isNewObjectType := {$ifdef d2009} false {$else} true {$endif};
        end;
    {$endif}
  end;
end;

function IsValidObject(obj: TObject) : boolean;
var s1 : AnsiString;
    b1 : boolean;
begin
  result := IsValidObjectEx(obj, s1, b1);
end;

function IsClass(obj: TObject; const className: AnsiString) : boolean;
var cn   : AnsiString;
    inot : boolean;
begin
  result := IsValidObjectEx(obj, cn, inot, className);
end;

{$ifdef d2009}
  function IsValidException(exceptObject: TObject) : boolean;
  var i64 : int64;
      c1  : NativeUInt;
  begin
    result := (exceptObject <> nil) and
              IsClass(exceptObject, 'Exception') and
              (exceptObject.InstanceSize >= 28) and
              (MadException(exceptObject).StackInfo <> nil) and
              ReadProcessMemory(GetCurrentProcess, MadException(exceptObject).StackInfo, @i64, 8, c1) and
              (i64 = $6d61644578707434);
  end;
{$endif}

var System_FpuInit : procedure = nil;
procedure _FpuInit;
begin
  if @System_FpuInit <> nil then
    System_FpuInit;
end;

var Last10Exceptions : array [0..9] of int64 = (0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
function CheckAutoBtn(auto: dword) : boolean;
var i64 : int64;
    i1  : integer;
begin
  result := auto <> 0;
  if auto > 1 then begin
    i64 := GetSeconds;
    for i1 := 9 downto 0 do
      if (Last10Exceptions[i1] = 0) or (i64 - Last10Exceptions[i1] > auto) then begin
        result := false;
        break;
      end;
  end;
end;

function SHGetMalloc (var malloc: IMalloc) : HRESULT; stdcall; external shell32;
function SHGetSpecialFolderLocation (owner: HWND; folder: integer; var idl: pointer) : HRESULT; stdcall; external shell32;
function SHGetPathFromIDListA (idl: pointer; path: PAnsiChar) : bool; stdcall; external shell32;
var SHGetPathFromIDListW : function (idl: pointer; path: PWideChar) : bool; stdcall;
const CSIDL_DESKTOPDIRECTORY = $10;

function GetSpecialFolderW(folder: integer; wantBackslash: boolean) : UnicodeString;
var idl    : pointer;
    arrCh  : array [0..MAX_PATH] of WideChar;
    malloc : IMalloc;
begin
  result := '';
  if (SHGetMalloc(malloc) = 0) and (SHGetSpecialFolderLocation(INVALID_HANDLE_VALUE, folder, idl) = 0) then begin
    if @SHGetPathFromIDListW = nil then
      SHGetPathFromIDListW := GetProcAddress(GetModuleHandle(shell32), 'SHGetPathFromIDListW');
    if (@SHGetPathFromIDListW <> nil) and SHGetPathFromIDListW(idl, arrCh) then
      result := arrCh
    else
      if SHGetPathFromIDListA(idl, pointer(@arrCh)) then
        result := UnicodeString(AnsiString(PAnsiChar(@arrCh)));
    malloc.Free(idl);
    if result = '' then
      result := ExtractFilePathW(ModuleName(0));
    if (result <> '') and ((result[Length(result)] = '\') <> wantBackslash) then
      if wantBackslash then
        result := result + '\'
      else
        Delete(result, Length(result), 1);
  end;
end;

procedure ExpandVars(module: HMODULE; var str: UnicodeString; const exceptClass, exceptMsg, bugReport, errorDetails: UnicodeString);
const CSIDL_APPDATA        = $001a;
      CSIDL_COMMON_APPDATA = $0023;

  procedure ReplaceVersion(const modStr: UnicodeString; module: HMODULE);
  var s1 : UnicodeString;
  begin
    if PosTextW('%' + modStr + 'version%', str) > 0 then begin
      s1 := MESettings(module).VersionVar;
      if s1 = '' then begin
        s1 := GetFileVersionStrW(ModuleName(module));
        if s1 = '' then
          s1 := '?';
      end;
      ReplaceTextW(str, '%' + modStr + 'version%', s1);
    end;
  end;

var sysTime    : TSystemTime;
    date, time : UnicodeString;
begin
  ReplaceTextW(str, '%appname%', ExtractFileNameW(ModuleName(0     )));
  ReplaceTextW(str, '%modname%', ExtractFileNameW(ModuleName(module)));
  ReplaceVersion('app', GetModuleHandle(nil));
  ReplaceVersion('mod', module);
  ReplaceTextW(str, '%exceptClass%', exceptClass);
  if exceptMsg = '' then
    ReplaceTextW(str, '%exceptMsg%', 'Unknown')
  else
    ReplaceTextW(str, '%exceptMsg%', exceptMsg);
  ReplaceTextW(str, '%bugReport%', bugReport);
  ReplaceTextW(str, '%LF%', #$D#$A);
  GetLocalTime(sysTime);
  date := IntToStrExW(dword(sysTime.wYear        ), 4) + '-'  +
          IntToStrExW(dword(sysTime.wMonth       ), 2) + '-'  +
          IntToStrExW(dword(sysTime.wDay         ), 2);
  time := IntToStrExW(dword(sysTime.wHour        ), 2) + ':'  +
          IntToStrExW(dword(sysTime.wMinute      ), 2) + ':'  +
          IntToStrExW(dword(sysTime.wSecond      ), 2) + ', ' +
          IntToStrExW(dword(sysTime.wMilliseconds), 1) + 'ms';
  ReplaceTextW(str, '%date%', date);
  ReplaceTextW(str, '%time%', time);
  ReplaceTextW(str, '%datetime%', date + ', ' + time);
  ReplaceTextW(str, '%computerName%', CompName);
  ReplaceTextW(str, '%os%', OS.description);
  ReplaceTextW(str, '%errorDetails%', errorDetails);
  ReplaceTextW(str, '%desktop%', GetSpecialFolderW(CSIDL_DESKTOPDIRECTORY, false));
  if PosTextW('%userappdata%', str) > 0 then
    ReplaceTextW(str, '%userappdata%', GetSpecialFolderW(CSIDL_APPDATA, false));
  if PosTextW('%commonappdata%', str) > 0 then
    ReplaceTextW(str, '%commonappdata%', GetSpecialFolderW(CSIDL_COMMON_APPDATA, false));
end;

function GetExceptClass_(exceptObject: TObject) : UnicodeString;
var cn   : AnsiString;
    inot : boolean;
begin
  if (exceptObject <> nil) and IsValidObjectEx(exceptObject, cn, inot, '') then
    result := DecodeUtf8(cn)
  else
    result := 'Unknown';
end;

function GetExceptMessage_(exceptObject: TObject) : UnicodeString;
var cn   : AnsiString;
    inot : boolean;
begin
  result := '';
  if exceptObject <> nil then
    try
      if not IsValidObjectEx(exceptObject, cn, inot, 'Exception') then begin
        if IsValidObjectEx(exceptObject, cn, inot, '') then
          result := DecodeUtf8(cn);
      end else
        if inot then
          result := PWideChar(pointer(MadException(exceptObject).Message))
        else
          result := UnicodeString(AnsiString(PAnsiChar(pointer(MadException(exceptObject).Message))));
    except end;
  KillCharsW(result, [#0..#31] - [#$D, #$A]);
  TrimStrW(result);
  if result = '' then
    result := 'Unknown';
end;

function FormatExceptMessage(const msg: UnicodeString) : UnicodeString;
begin
  result := msg;
  if not DontPrettifyExceptMsg then begin
    Delete(result, PosNotCharsW(['.', '!'], result, maxInt, 1) + 1, maxInt);
    result := result + '.';
  end;
end;

procedure FillClipboard(const str: UnicodeString);
// fill the clipboard with a specific AnsiString
var mem : HGLOBAL;
    buf : pointer;
begin
  if OpenClipboard(0) then begin
    // w2k needs this, the other OSs don't...  :-(
    EmptyClipboard;
    CloseClipboard;
  end;
  if OpenClipboard(0) then begin
    mem := GlobalAlloc(GMEM_MOVEABLE or GMEM_DDESHARE, Length(str) * 2 + 2);
    buf := GlobalLock(mem);
    if buf <> nil then begin
      Move(PWideChar(str)^, buf^, Length(str) * 2 + 2);
      GlobalUnlock(mem);
      SetClipboardData(CF_UNICODETEXT, mem);
    end;
    CloseClipboard;
  end;
end;

// ***************************************************************
// additional stuff for BCB only

{$ifndef win64}{$ifdef bcb}

const
  // used for validity checking
  CBcbXorCheck : dword = $9BDF9BDF;
var
  // at which TLS offset is the BCB exception list stored?
  BcbExceptTlsOffset : dword = 0;

  // how can we get the BCB TLS root?
  BcbGetTls : function : dword = nil;

  // original BCB functions, stored for hooking
  BcbMallocNext             : function (size: dword) : pointer; cdecl;
  BcbGetExceptionObjectNext : function (var er: TExceptionRecord; d1, d2, d3: dword) : pointer; cdecl;
  BcbRaiseExceptionNext     : procedure (code, flags, argCount: dword; args: TPACardinal); stdcall;
  BcbInitCatchArgPascalNext : procedure (d1, d2: dword; var er: TExceptionRecord; d3, d4, d5: dword); cdecl;

function BcbMallocCallback(size: dword) : pointer; cdecl;
// there's an "allocExceptMem" function in BCB
// which allocates a record for each exception in the internal exception list
// this function patches BCB, so that some more space is allocated
// we leave space so that later the exceptAddr can be stored here
// also we put a first raw stack trace into the record
var pac   : TPACardinal;
    stack : AnsiString;
begin
  stack := PrepareStackTrace(Ebp, 0, 0, nil, nil, true);
  if (NativeUInt(stack) <> 0) and (Length(stack) >= 4) then
    result := BcbMallocNext(size + 12 + dword(TPPreparedStack(stack).itemCount) * sizeOf(TPreparedStackItem))
  else
    result := BcbMallocNext(size + 12);
  if result <> nil then begin
    // allocation succeeded, now let's fill the structure
    // the additional 2 dwords contain the exceptAddr and a "validifier"
    ZeroMemory(result, size);
    NativeUInt(pac) := NativeUInt(result) + size;
    pac[0] := 0;
    pac[1] := pac[0] xor CBcbXorCheck;
    pac[2] := 0;
    if (NativeUInt(stack) <> 0) and (Length(stack) >= 4) then begin
      pac[2] := TPPreparedStack(stack).itemCount;
      if TPPreparedStack(stack).itemCount > 0 then
        Move(TPPreparedStack(stack).items[0], pac[3], TPPreparedStack(stack).itemCount * sizeOf(TPreparedStackItem));
    end;
  end;
end;

function BcbGetExceptionObjectCallback(var er: TExceptionRecord; d1, d2, d3: dword) : pointer; cdecl;
// for OS exceptions (access violation etc) BCB calls "GetExceptionObject"
// which allocates and initializes an exception record for the OS exception
// finally "GetExceptionObject" returns the record
// we are here adding the exception address to our private field in the record
var pac : TPACardinal;
begin
  result := BcbGetExceptionObjectNext(er, d1, d2, d3);
  if result <> nil then
    try
      NativeUInt(pac) := NativeUInt(result) + $52 + dword(pointer(NativeUInt(result) + $10)^);
      if pac[0] = pac[1] xor CBcbXorCheck then begin
        // the record has our private field, so we store the exceptAddr there
        pac[0] := NativeUInt(er.ExceptionAddress);
        pac[1] := pac[0] xor CBcbXorCheck;
      end;
    except end;
end;

procedure BcbRaiseExceptionCallback(code, flags, argCount: dword; args: TPACardinal); stdcall;
// for C++ exceptions (e.g. "throw 777") BCB calls "tossAnException"
// which in turn calls "RaiseException"
// we are again adding the exception address to our private field in the record
var pac : TPACardinal;
begin
  if (code = cCppException) and (argCount = 3) then
    try
      pac := pointer(args[2] + $52 + dword(pointer(args[2] + $10)^));
      if pac[0] = pac[1] xor CBcbXorCheck then begin
        // validity check succeeded, so we store the exceptAddr again
        pac[0] := args[1];
        pac[1] := pac[0] xor CBcbXorCheck;
      end;
    except end;
  BcbRaiseExceptionNext(code, flags, argCount, args);
end;

procedure BcbInitCatchArgPascalCallback(d1, d2: dword; var er: TExceptionRecord; d3, d4, d5: dword); cdecl;
// for Delphi exceptions BCB calls "initCatchArgPascal"
// which allocates and initializes an exception record for the Delphi exception
// also the record gets filled into the internal exception list
// once again we are adding the exception address to the record
var bcbTlsRoot   : dword;
    bcbExceptRec : dword;
    pac          : TPACardinal;
begin
  BcbInitCatchArgPascalNext(d1, d2, er, d3, d4, d5);
  if @BcbGetTls <> nil then
    try
      bcbTlsRoot := BcbGetTls;
      if bcbTlsRoot <> 0 then begin
        // we found the BCB TLS root, now we look for the exception list
        bcbExceptRec := TPCardinal(bcbTlsRoot + BcbExceptTlsOffset)^;
        if bcbExceptRec <> 0 then begin
          // there's an exception record in the list, so we do the usual work
          pac := pointer(bcbExceptRec + $52 + dword(pointer(bcbExceptRec + $10)^));
          if pac[0] = pac[1] xor CBcbXorCheck then begin
            pac[0] := er.ExceptionInformation[0];
            if er.NumberParameters = 8 then
              // for some strange reasons when BCB throws Delphi exceptions
              // the exception address is always 4 too low
              inc(pac[0], 4);
            pac[1] := pac[0] xor CBcbXorCheck;
          end;
        end;
      end;
    except end;
end;

procedure HookHandleAnyException;
asm
  mov edx, [esp]
  add edx, 4
  mov [esp], edx
  mov edx, eax
  mov eax, [esp+4+4]
  mov ecx, [eax].TExceptionRecord.ExceptionCode
  cmp ecx, cCppException
  je @cppException
  // this is the normal solution, no change to Borland default behaviour
  mov ecx, [eax].TExceptionRecord.ExceptionAddress
  jmp @done
 @cppException:
  // cpp exceptions have the exceptAddr stored in ExceptionInformation[1]
  // why does Borland not read this in by default? I don't understand it...
  mov ecx, [eax+$18]  //.TExceptionRecord.ExceptionInformation[1]
 @done:
end;

procedure BcbTerminateCallback;
// BCB exception which are raised outside of any try..whatever blocks
// can end up in a "abnormal program termination"
// we hook that, so that we can show our exception box instead
begin
  HandleException(etNormal, BcbTermination.Create('Abnormal program termination'),
                  nil, false, Esp, Ebp, nil, esBcbAbnormalProgramTermination);
end;

function PatchCall(aim, new_: pointer) : boolean; forward;

procedure HookBcbExceptions(hookPackages: boolean);
// here comes the hard part: we have to disasm some parts of BCB and
// patch the code so that our hook functions (see above) are installed

  function GetHandleAnyExceptionAddr : pointer;
  asm
    mov eax, offset System.@HandleAnyException
    cmp word ptr [eax], $25ff
    jnz @done
    mov eax, [eax + 2]
    mov eax, [eax]
   @done:
  end;

var ci             : TCodeInfo;
    dynamicRtl     : HMODULE;
    allocExceptMem : pointer;
    fi1, fi2       : TFunctionInfo;
    i1, i2         : integer;
    p1             : pointer;
    c1             : dword;
begin
  if (BcbExceptionHandler = nil) or (BcbExceptionHandler = BcbThrowExceptionLDTC) then begin
    // BCB's exception handler was not found
    // probably we're using the "dynamic RTL" (see linker options)
    // so let's try to locate the dynamic RTL functions
    {$ifdef ver185}
      dynamicRtl := GetModuleHandle('cc3280mt.dll');
      if dynamicRtl = 0 then
        dynamicRtl := GetModuleHandle('cc3280.dll');
    {$else}
      {$ifdef ver180}
        dynamicRtl := GetModuleHandle('cc3270mt.dll');
        if dynamicRtl = 0 then
          dynamicRtl := GetModuleHandle('cc3270.dll');
        if dynamicRtl = 0 then
          dynamicRtl := GetModuleHandle('cc3280mt.dll');
        if dynamicRtl = 0 then
          dynamicRtl := GetModuleHandle('cc3280.dll');
      {$else}
        {$ifdef ver200}
          dynamicRtl := GetModuleHandle('cc3290mt.dll');
          if dynamicRtl = 0 then
            dynamicRtl := GetModuleHandle('cc3290.dll');
        {$else}
          {$ifdef ver210}
            dynamicRtl := GetModuleHandle('cc32100mt.dll');
            if dynamicRtl = 0 then
              dynamicRtl := GetModuleHandle('cc32100.dll');
          {$else}
            {$ifdef ver220}
              dynamicRtl := GetModuleHandle('cc32110mt.dll');
              if dynamicRtl = 0 then
                dynamicRtl := GetModuleHandle('cc32110.dll');
            {$else}
              {$ifdef ver230}
                dynamicRtl := GetModuleHandle('cc32120mt.dll');
                if dynamicRtl = 0 then
                  dynamicRtl := GetModuleHandle('cc32120.dll');
              {$else}
                {$ifdef ver240}
                  dynamicRtl := GetModuleHandle('cc32120mt.dll');
                  if dynamicRtl = 0 then
                    dynamicRtl := GetModuleHandle('cc32120.dll');
                {$else}
                  {$ifdef ver250}
                    dynamicRtl := GetModuleHandle('cc32130mt.dll');
                    if dynamicRtl = 0 then
                      dynamicRtl := GetModuleHandle('cc32130.dll');
                  {$else}
                    {$ifdef ver260}
                      dynamicRtl := GetModuleHandle('cc32140mt.dll');
                      if dynamicRtl = 0 then
                        dynamicRtl := GetModuleHandle('cc32140.dll');
                    {$else}
                      {$ifdef ver270}
                        dynamicRtl := GetModuleHandle('cc32150mt.dll');
                        if dynamicRtl = 0 then
                          dynamicRtl := GetModuleHandle('cc32150.dll');
                      {$else}
                        {$ifdef ver280}
                          dynamicRtl := GetModuleHandle('cc32160mt.dll');
                          if dynamicRtl = 0 then
                            dynamicRtl := GetModuleHandle('cc32160.dll');
                        {$else}
                          {$ifdef ver290}
                            dynamicRtl := GetModuleHandle('cc32220mt.dll');
                            if dynamicRtl = 0 then
                              dynamicRtl := GetModuleHandle('cc32220.dll');
                          {$else}
                            {$ifdef ver300}
                              dynamicRtl := GetModuleHandle('cc32230mt.dll');
                              if dynamicRtl = 0 then
                                dynamicRtl := GetModuleHandle('cc32230.dll');
                            {$else}
                              {$ifdef ver310}
                                dynamicRtl := GetModuleHandle('cc32240mt.dll');
                                if dynamicRtl = 0 then
                                  dynamicRtl := GetModuleHandle('cc32240.dll');
                              {$else}
                                {$ifdef ver320}
                                  dynamicRtl := GetModuleHandle('cc32250mt.dll');
                                  if dynamicRtl = 0 then
                                    dynamicRtl := GetModuleHandle('cc32250.dll');
                                {$else}
                                  {$ifdef ver130}
                                    dynamicRtl := GetModuleHandle('cc3250mt.dll');
                                    if dynamicRtl = 0 then
                                      dynamicRtl := GetModuleHandle('cc3250.dll');
                                  {$else}
                                    dynamicRtl := GetModuleHandle('cc3260mt.dll');
                                    if dynamicRtl = 0 then
                                      dynamicRtl := GetModuleHandle('cc3260.dll');
                                  {$endif}
                                {$endif}
                              {$endif}
                            {$endif}
                          {$endif}
                        {$endif}
                      {$endif}
                    {$endif}
                  {$endif}
                {$endif}
              {$endif}
            {$endif}
          {$endif}
        {$endif}
      {$endif}
    {$endif}
    BcbExceptionHandler    := GetProcAddress(dynamicRtl, '____ExceptionHandler'                     );
    BcbThrowExceptionLDTC  := GetProcAddress(dynamicRtl, '@_ThrowExceptionLDTC$qpvt1t1t1uiuiuipuct1');
    BcbOrgMalloc           := GetProcAddress(dynamicRtl, '_malloc'                                  );
    BcbPTerminate          := GetProcAddress(dynamicRtl, '___terminatePTR'                          );
    BcbVclClearEH          := GetProcAddress(dynamicRtl, '___VCL_clear_EH'                          );
  end;
  if (BcbExceptionHandler <> nil) and (BcbThrowExceptionLDTC <> nil) and
     (*(BcbInitExceptBlockLDTC <> nil) and *)(BcbOrgMalloc <> nil) and
     ( (BcbPTerminate <> nil) or (BcbCallTerminate <> nil) ) then begin
    // first tell madDisAsm which address InitExceptBlockLDTC has
    madDisAsm.BcbInitExceptBlockLDTC := BcbInitExceptBlockLDTC;
    // BCB has an exception list stored in TLS
    // we disassemble BCB's except handler to get the TLS index of that list
    ci := ParseCode(BcbExceptionHandler);
    fi1 := ParseFunction(BcbExceptionHandler);
    for i1 := 0 to high(fi1.FarCalls) - 1 do
      if (fi1.FarCalls[i1].Target <> nil) and (fi1.FarCalls[i1].Target = fi1.FarCalls[i1 + 1].Target) then begin
        ci := ParseCode(fi1.FarCalls[i1].CodeAddr2);
        if (ci.Opcode = $8b) and (ci.ModRm in [$80, $88, $90]) then begin
          BcbExceptTlsOffset := TPCardinal(NativeUInt(ci.This) + 2)^;
          BcbGetTls := fi1.FarCalls[i1].Target;
          break;
        end;
      end;
    if @BcbGetTls <> nil then begin
      // ThrowExceptionLDTC does nothing but call "tossAnException"
      fi1 := ParseFunction(BcbThrowExceptionLDTC);
      if Length(fi1.FarCalls) = 1 then begin
        // we found the address of "tossAnException", let's disasm it
        fi1 := ParseFunction(fi1.FarCalls[0].Target);
        p1 := @RaiseException;
        if word(p1^) = $25FF then
          p1 := TPPointer({$ifdef win64} NativeInt(p1) + 6 + {$endif} TPInteger(NativeUInt(p1) + 2)^)^;
        allocExceptMem := nil;
        for i1 := 0 to high(fi1.FarCalls) do
          if fi1.FarCalls[i1].Target = p1 then begin
            // here we hook "tossAnException"'s call to "RaiseException"
            if TPCardinal(NativeUInt(fi1.FarCalls[i1].CodeAddr1) - 4)^ = cCppException then begin
              ci := ParseCode(fi1.FarCalls[i1].CodeAddr1);
              if (ci.TargetSize = 4) and ci.RelTarget then begin
                {$ifdef log}log('hook BCB.tossAnException');{$endif}
                BcbRaiseExceptionNext := ci.Target;
                PatchInt(ci.PTarget, NativeInt(@BcbRaiseExceptionCallback) - NativeInt(ci.Next));
              end;
            end;
          end else begin
            ci := ParseCode(fi1.FarCalls[i1].Target);
            while not (ci.Opcode in [$c2, $c3]) do begin
              if ci.Target = BcbOrgMalloc then begin
                // seems we've found "allocExceptMem"
                allocExceptMem := fi1.FarCalls[i1].Target;
                // now we hook "allocExceptMem"'s call to "___org_malloc"
                if (ci.TargetSize = 4) and ci.RelTarget then begin
                  {$ifdef log}log('hook BCB.allocExceptMem');{$endif}
                  BcbMallocNext := ci.Target;
                  PatchInt(ci.PTarget, NativeInt(@BcbMallocCallback) - NativeInt(ci.Next));
                end;
                break;
              end;
              ci := ParseCode(ci.Next);
            end;
          end;
        if allocExceptMem <> nil then begin
          // let's analyze which functions BCB's ExceptionHandler calls
          // two of those are calling "allocExceptMem", we want to hook both
          fi1 := ParseFunction(BcbExceptionHandler);
          for i1 := 0 to high(fi1.FarCalls) do begin
            fi2 := ParseFunction(fi1.FarCalls[i1].Target);
            for i2 := 0 to high(fi2.FarCalls) do
              if fi2.FarCalls[i2].Target = allocExceptMem then begin
                // looks good, but we don't know yet which of the 2 this is
                ci := ParseCode(fi1.FarCalls[i1].CodeAddr2);
                if (ci.Opcode = $83) and (ci.ModRm = $c4) then
                  case TPAByte(ci.This)[2] of
                    $10 : begin
                            ci := ParseCode(fi1.FarCalls[i1].CodeAddr1);
                            if (ci.TargetSize = 4) and ci.RelTarget then begin
                              // we hook "ExceptionHandler"'s call to "GetExceptionObject"
                              {$ifdef log}log('hook BCB.getExceptionObject');{$endif}
                              BcbGetExceptionObjectNext := ci.Target;
                              PatchInt(ci.PTarget, NativeInt(@BcbGetExceptionObjectCallback) - NativeInt(ci.Next));
                            end;
                            break;
                          end;
                    $18 : begin
                            ci := ParseCode(fi1.FarCalls[i1].CodeAddr1);
                            if (ci.TargetSize = 4) and ci.RelTarget then begin
                              // we hook "ExceptionHandler"'s call to "initCatchArgPascal"
                              {$ifdef log}log('hook BCB.initCatchArgPascal');{$endif}
                              BcbInitCatchArgPascalNext := ci.Target;
                              PatchInt(ci.PTarget, NativeInt(@BcbInitCatchArgPascalCallback) - NativeInt(ci.Next));
                            end;
                            break;
                          end;
                  end;
              end;
          end;
        end;
      end;
    end;
    if hookPackages then begin
      ci := ParseCode(GetHandleAnyExceptionAddr);
      while ci.IsValid and (not (ci.Opcode in [$c2, $c3])) and
            ( (ci.Opcode <> $89) or (TPCardinal(NativeUInt(ci.This) + 1)^ <> $24448bc2) or
                                    (TPCardinal(NativeUInt(ci.This) + 5)^ <> $0c488b04)    ) do
        ci := ParseCode(ci.Next);
      if ci.IsValid and (not (ci.Opcode in [$c2, $c3])) then begin
        p1 := ci.This;
        ci := ParseCode(ci.Next);
        while ci.IsValid and (not (ci.Opcode in [$c2, $c3])) and
              ( (ci.Opcode <> $89) or (TPCardinal(NativeUInt(ci.This) + 1)^ <> $24448bc2) or
                                      (TPCardinal(NativeUInt(ci.This) + 5)^ <> $0c488b04)    ) do
          ci := ParseCode(ci.Next);
        if ci.IsValid and (not (ci.Opcode in [$c2, $c3])) then
          p1 := ci.This;
        if p1 <> nil then
          PatchCall(p1, @HookHandleAnyException);
      end;
    end;
    // now let's hook BCB's "terminate" call (= abnormal program termination)
    if BcbPTerminate <> nil then
      // when using the dynamic RTL we have access to the function pointer
      BcbPTerminate^ := @BcbTerminateCallback
    else
      // else we can only patch the "___call_terminate" function
      PatchJmp(BcbCallTerminate, @BcbTerminateCallback);
    if BcbVclClearEH <> nil then begin
      // fix Delphi XE/XE2 RTL bug
      ci := ParseCode(BcbVclClearEH);
      for i1 := 1 to 5 do
        ci := ParseCode(ci.Next);
      if ci.IsValid and (word(ci.This^) = $33ff) and (byte(pointer(NativeUInt(ci.Next) + 6)^) = $59) then begin
        VirtualProtect(ci.This, NativeUInt(ci.Next) + 7 - NativeUInt(BcbVclClearEH), PAGE_EXECUTE_READWRITE, @c1);
        word(ci.This^) := $038b;
        byte(pointer(NativeUInt(ci.Next) + 6)^) := $90;
        VirtualProtect(ci.This, NativeUInt(ci.Next) + 7 - NativeUInt(BcbVclClearEH), c1, @c1);
      end;
    end;
  end;
  FlushInstructionCache(GetCurrentProcess, nil, 0);
end;

procedure GetBcbExceptInfo(var exceptAddr: pointer; var exceptObject: TObject; var preparedStack: AnsiString);
// finally we can profit from all the bad stuff we've done (see above)
var bcbTlsRoot   : dword;
    bcbExceptRec : dword;
    xdSize       : dword;
    xdArgBuff    : byte;
    xdValue      : TPPointer;
    xdPac        : TPACardinal;
    p1           : TPPreparedStack;
begin
  if @BcbGetTls <> nil then
    try
      bcbTlsRoot := BcbGetTls;
      if bcbTlsRoot <> 0 then begin
        // we found the BCB TLS root, now we look for the exception list
        bcbExceptRec := TPCardinal(bcbTlsRoot + BcbExceptTlsOffset)^;
        if bcbExceptRec <> 0 then begin
          // there's an exception record in the list
          xdSize := TPCardinal(bcbExceptRec + $10)^;
          if exceptObject = nil then
            try
              xdArgBuff := TPByte   (bcbExceptRec + $44)^;
              xdValue   := TPPointer(bcbExceptRec + $52)^;
              if (xdArgBuff > 0) and (xdSize = 4) then begin
                exceptObject := TObject(xdValue);
                if (exceptObject <> nil) and (not IsValidObject(exceptObject)) then
                  exceptObject := nil;
              end;
            except end;
          if (exceptAddr = nil) or (preparedStack = '') then begin
            xdPac := pointer(bcbExceptRec + $52 + xdSize);
            if xdPac[0] = xdPac[1] xor CBcbXorCheck then begin
              exceptAddr := pointer(xdPac[0]);
              if (xdPac[2] > 0) and (preparedStack = '') then begin
                p1 := @xdPac[2];
                if p1.itemCount > 0 then begin
                  SetLength(preparedStack, 4 + p1.itemCount * sizeOf(TPreparedStackItem));
                  Move(p1^, pointer(preparedStack)^, 4 + p1.itemCount * sizeOf(TPreparedStackItem));
                end;
              end;
            end;
          end;
        end;
      end;
    except end;
end;

{$endif}{$endif}

// ***************************************************************
// complete/correct exception base parameters

threadvar
  { $ifndef d2009}
    LastInner         : PInnerException;
  { $endif}
  LastExceptObject    : TObject;
  LastExceptAddr      : pointer;
  LastContext         : TContext;
  LastExceptionRecord : TExceptionRecord;
  LastExceptObject2   : TObject;
  LastExceptAddr2     : pointer;
  LastContext2        : TContext;
  IgnoreException     : boolean;

{$ifdef d2009}
  type
    TExceptionStackInfo = record
      magic            : int64;
      threadId         : dword;
      initialized      : boolean;
      exceptAddr       : pointer;
      context          : TContext;
      preparedStackPtr : pointer;
      preparedStackLen : integer;
      reserved         : int64;
    end;
{$endif}

procedure ClearLastException;

  { $ifndef d2009}
    procedure FreeInnerException(var inner: PInnerException);
    begin
      if inner <> nil then begin
        inner.ExceptClass := '';
        inner.ExceptMessage := '';
        FreeInnerException(inner.Inner);
        LocalFree(HLOCAL(inner));
        inner := nil;
      end;
    end;
  { $endif}

begin
  LastExceptObject := nil;
  LastExceptAddr := nil;
  ZeroMemory(@LastExceptionRecord, sizeOf(LastExceptionRecord));
  { $ifndef d2009}
    FreeInnerException(LastInner);
  { $endif}
end;

procedure CheckExceptParams(var exceptObject: TObject; var exceptAddr: pointer;
                            var preparedStack: AnsiString; var context: PContext);
var p1 : pointer;
    {$ifdef d2009}
      si : ^TExceptionStackInfo;
    {$endif}
begin
  {$ifdef win64}
    try
      if exceptObject = nil then
        exceptObject := System.ExceptObject;
    except end;
    try
      if exceptAddr = nil then
        exceptAddr := System.ExceptAddr;
    except end;
  {$else}
    if (exceptObject = nil) and (RaiseList <> nil) then
      TryRead(@TRaiseFrame(RaiseList^).ExceptObject, @exceptObject, sizeOf(pointer));
    if (exceptAddr = nil) and (RaiseList <> nil) then
      TryRead(@TRaiseFrame(RaiseList^).ExceptAddr, @exceptAddr, sizeOf(pointer));
  {$endif}
  if (exceptObject <> nil) and (not IsValidObject(exceptObject)) then
    exceptObject := nil;
  {$ifdef d2009}
    if IsValidException(exceptObject) then begin
      IgnoreException := true;
      si := MadException(exceptObject).StackInfo;
      if si.initialized then begin
        exceptAddr := si.exceptAddr;
        context := @si.context;
        SetString(preparedStack, PAnsiChar(si.preparedStackPtr), si.preparedStackLen);
      end;
      IgnoreException := false;
    end;
  {$endif}
  {$ifndef win64}{$ifdef bcb}
    if (exceptAddr = nil) or (exceptObject = nil) or (preparedStack = '') then
      GetBcbExceptInfo(exceptAddr, exceptObject, preparedStack);
  {$endif}{$endif}
  if (context = nil) and (exceptObject <> nil) and (LastExceptObject = exceptObject) and (LastExceptAddr = exceptAddr) then begin
    // Delphi doesn't compile "context := @LastContext"
    p1 := @LastContext;
    context := p1;
  end;
end;

procedure CheckExceptAddr(exceptObject: TObject; var exceptAddr: pointer);

  function IsCorrectExceptAddr(const fi: TFunctionInfo; exceptAddr: pointer) : boolean;
  var i1 : integer;
      ci : TCodeInfo;
  begin
    result := false;
    for i1 := 0 to high(fi.FarCalls) do
      if fi.FarCalls[i1].CodeAddr2 = exceptAddr then begin
        result := true;
        exit;
      end;
    for i1 := 0 to high(fi.UnknownTargets) do
      if fi.UnknownTargets[i1].CodeAddr2 = exceptAddr then begin
        result := true;
        exit;
      end;
    for i1 := 0 to high(fi.CodeAreas) do
      if (NativeUInt(exceptAddr) >= NativeUInt(fi.CodeAreas[i1].AreaBegin)    ) and
         (NativeUInt(exceptAddr) <= NativeUInt(fi.CodeAreas[i1].AreaEnd  ) + 1) then begin
        // the item does lie inside of our function's code areas
        // so we check whether the item fits to the code
        ci.Next := fi.CodeAreas[i1].AreaBegin;
        while NativeUInt(ci.Next) < NativeUInt(exceptAddr) do
          ci := ParseCode(ci.Next);
        result := ci.Next = exceptAddr;
        break;
      end;
  end;

var mf : TMapFile;
    fi : TFunctionInfo;
begin
  if (exceptAddr <> nil) and ((exceptObject = nil) or (not IsClass(exceptObject, 'EAbort'))) then
    try
      mf := FindMapFile(exceptAddr);
      if mf.IsValid then begin
        with mf.FindPublic(exceptAddr) do
          if IsValid then begin
            fi := ParseFunction(Address);
            if (not IsCorrectExceptAddr(fi,                    exceptAddr      )) and
               (    IsCorrectExceptAddr(fi, pointer(NativeUInt(exceptAddr) + 4))) then
              // BCB sometimes reports an exception address which is 4 too low
              inc(NativeUInt(exceptAddr), 4);
          end;
      end else
        mf.Free;
    except end;
end;

// ***************************************************************
// settings properties

type
  TPropertyType = (ptString, ptInteger, ptBoolean, ptBinary);
  TMEProperty = packed record
    name  : PAnsiChar;
    typ   : TPropertyType;
    vBool : boolean;
    vInt  : integer;
    vStr  : PAnsiChar;
  end;
  TPMEProperty = ^TMEProperty;
  TAMEProperty = array [0..maxInt shr 5 - 1] of TMEProperty;
  TPAMEProperty = ^TAMEProperty;

const
  CMEProperties : array [0..136] of TMEProperty = (
    (name: 'Enabled';           typ: ptBoolean; vBool : false                                        ),
    (name: 'NoSettings';        typ: ptBoolean; vBool : true                                         ),
    (name: 'CheckFileCrc';      typ: ptBoolean; vBool : true                                         ),
    (name: 'CheckFreeze';       typ: ptBoolean; vBool : false                                        ),
    (name: 'FreezeTimeout';     typ: ptInteger; vInt  : 60                                           ),
    (name: 'WindowsLogo';       typ: ptBoolean; vBool : false                                        ),
    (name: 'ReportLeaks';       typ: ptBoolean; vBool : false                                        ),
    (name: 'CrashOnOverrun';    typ: ptBoolean; vBool : false                                        ),
    (name: 'CrashOnUnderrun';   typ: ptBoolean; vBool : false                                        ),
    (name: 'AutoSave';          typ: ptBoolean; vBool : true                                         ),
    (name: 'AutoSaveIfNotSent'; typ: ptBoolean; vBool : true                                         ),
    (name: 'AutoSend';          typ: ptBoolean; vBool : false                                        ),
    (name: 'AutoSendBox';       typ: ptBoolean; vBool : false                                        ),
    (name: 'AutoClip';          typ: ptBoolean; vBool : true                                         ),
    (name: 'PauseThreads';      typ: ptBoolean; vBool : false                                        ),
    (name: 'PlWaitBox';         typ: ptBoolean; vBool : true                                         ),
    (name: 'AutoContinue';      typ: ptBoolean; vBool : false                                        ),
    (name: 'AutoRestart';       typ: ptInteger; vInt  : 0                                            ),
    (name: 'AutoClose';         typ: ptInteger; vInt  : 0                                            ),
    (name: 'AutoDelay';         typ: ptInteger; vInt  : 60                                           ),
    (name: 'SendBtnVis';        typ: ptBoolean; vBool : true                                         ),
    (name: 'SaveBtnVis';        typ: ptBoolean; vBool : false                                        ),
    (name: 'PrintBtnVis';       typ: ptBoolean; vBool : false                                        ),
    (name: 'ShowBtnVis';        typ: ptBoolean; vBool : true                                         ),
    (name: 'ContinueBtnVis';    typ: ptBoolean; vBool : true                                         ),
    (name: 'RestartBtnVis';     typ: ptBoolean; vBool : true                                         ),
    (name: 'CloseBtnVis';       typ: ptBoolean; vBool : true                                         ),
    (name: 'FocusedBtn';        typ: ptBoolean; vInt  : integer(bSendBugReport)                      ),
    (name: 'SendAssis';         typ: ptString;  vStr  : ''                                           ),
    (name: 'SaveAssis';         typ: ptString;  vStr  : ''                                           ),
    (name: 'PrintAssis';        typ: ptString;  vStr  : ''                                           ),
    (name: 'AutoShowBugRep';    typ: ptBoolean; vBool : false                                        ),
    (name: 'UglyBtns';          typ: ptBoolean; vBool : false                                        ),
    (name: 'SendInBackgr';      typ: ptBoolean; vBool : true                                         ),
    (name: 'UploadViaHttp';     typ: ptBoolean; vBool : false                                        ),
    (name: 'HttpServer';        typ: ptString;  vStr  : ''                                           ),
    (name: 'HttpSsl';           typ: ptBoolean; vBool : false                                        ),
    (name: 'HttpPort';          typ: ptInteger; vInt  : 0                                            ),
    (name: 'HttpAccount';       typ: ptString;  vStr  : ''                                           ),
    (name: 'HttpPassword';      typ: ptString;  vStr  : ''                                           ),
    (name: 'FogBugz';           typ: ptBoolean; vBool : false                                        ),
    (name: 'BugZilla';          typ: ptBoolean; vBool : false                                        ),
    (name: 'Mantis';            typ: ptBoolean; vBool : false                                        ),
    (name: 'BugTrAccount';      typ: ptString;  vStr  : ''                                           ),
    (name: 'BugTrPassword';     typ: ptString;  vStr  : ''                                           ),
    (name: 'BugTrProject';      typ: ptString;  vStr  : ''                                           ),
    (name: 'BugTrArea';         typ: ptString;  vStr  : ''                                           ),
    (name: 'BugTrAssignTo';     typ: ptString;  vStr  : ''                                           ),
    (name: 'MailAsSmtpServer';  typ: ptBoolean; vBool : false                                        ),
    (name: 'MailAsSmtpClient';  typ: ptBoolean; vBool : false                                        ),
    (name: 'SmtpServer';        typ: ptString;  vStr  : ''                                           ),
    (name: 'SmtpSsl';           typ: ptBoolean; vBool : false                                        ),
    (name: 'SmtpTls';           typ: ptBoolean; vBool : false                                        ),
    (name: 'SmtpPort';          typ: ptInteger; vInt  : 0                                            ),
    (name: 'SmtpAccount';       typ: ptString;  vStr  : ''                                           ),
    (name: 'SmtpPassword';      typ: ptString;  vStr  : ''                                           ),
    (name: 'MailViaMapi';       typ: ptBoolean; vBool : true                                         ),
    (name: 'MailViaMailto';     typ: ptBoolean; vBool : true                                         ),
    (name: 'MailAddr';          typ: ptString;  vStr  : ''                                           ),
    (name: 'AttachBugRep';      typ: ptBoolean; vBool : true                                         ),
    (name: 'AttachBugRepFile';  typ: ptBoolean; vBool : true                                         ),
    (name: 'DelBugRepFile';     typ: ptBoolean; vBool : true                                         ),
    (name: 'BugRepSendAs';      typ: ptString;  vStr  : 'bugreport.mbr'                              ),
    (name: 'BugRepZip';         typ: ptString;  vStr  : ''                                           ),
    (name: 'ScrShotDepth';      typ: ptInteger; vInt  : 0                                            ),
    (name: 'ScrShotAppOnly';    typ: ptBoolean; vBool : true                                         ),
    (name: 'ScrShotSendAs';     typ: ptString;  vStr  : 'screenshot.png'                             ),
    (name: 'ScrShotZip';        typ: ptString;  vStr  : ''                                           ),
    (name: 'AddAttachs';        typ: ptString;  vStr  : ''                                           ),
    (name: 'MailFrom';          typ: ptString;  vStr  : ''                                           ),
    (name: 'AddFields';         typ: ptString;  vStr  : ''                                           ),
    (name: 'BugRepFile';        typ: ptString;  vStr  : 'bugreport.mbr'                              ),
    (name: 'AppendBugReps';     typ: ptBoolean; vBool : true                                         ),
    (name: 'BugRepFileSize';    typ: ptInteger; vInt  : 100000                                       ),
    (name: 'NoDupExcepts';      typ: ptBoolean; vBool : true                                         ),
    (name: 'NoDupFreezes';      typ: ptBoolean; vBool : true                                         ),
    (name: 'DupExceptDef';      typ: ptBoolean; vInt  : integer(ddCrashStackIdentical)               ),
    (name: 'DupFreezeDef';      typ: ptBoolean; vInt  : integer(ddAllStacksIdentical)                ),
    (name: 'ListThreads';       typ: ptBoolean; vBool : true                                         ),
    (name: 'CpuRegs';           typ: ptBoolean; vBool : true                                         ),
    (name: 'StackDump';         typ: ptBoolean; vBool : true                                         ),
    (name: 'ShowDisAsm';        typ: ptBoolean; vBool : true                                         ),
    (name: 'HideUglyItems';     typ: ptBoolean; vBool : false                                        ),
    (name: 'ShowRelAddrs';      typ: ptBoolean; vBool : true                                         ),
    (name: 'ShowRelLines';      typ: ptBoolean; vBool : true                                         ),
    (name: 'FormatDisAsm';      typ: ptBoolean; vBool : false                                        ),
    (name: 'LimitDisAsm';       typ: ptInteger; vInt  : 5                                            ),
    (name: 'Plugins';           typ: ptString;  vStr  : 'modules|processes|hardware'                 ),
    (name: 'F1Classes';         typ: ptString;  vStr  : ''                                           ),
    (name: 'F1NoBugRep';        typ: ptBoolean; vBool : false                                        ),
    (name: 'F1NoScrShot';       typ: ptBoolean; vBool : false                                        ),
    (name: 'F1NoHandlers';      typ: ptBoolean; vBool : false                                        ),
    (name: 'F1NoSuspend';       typ: ptBoolean; vBool : false                                        ),
    (name: 'F1ShowCfg';         typ: ptBoolean; vInt  : integer(ssFullBox)                           ),
    (name: 'F1Assis';           typ: ptString;  vStr  : ''                                           ),
    (name: 'F2Classes';         typ: ptString;  vStr  : ''                                           ),
    (name: 'F2NoBugRep';        typ: ptBoolean; vBool : false                                        ),
    (name: 'F2NoScrShot';       typ: ptBoolean; vBool : false                                        ),
    (name: 'F2NoHandlers';      typ: ptBoolean; vBool : false                                        ),
    (name: 'F2NoSuspend';       typ: ptBoolean; vBool : false                                        ),
    (name: 'F2ShowCfg';         typ: ptBoolean; vInt  : integer(ssFullBox)                           ),
    (name: 'F2Assis';           typ: ptString;  vStr  : ''                                           ),
    (name: 'GnNoBugRep';        typ: ptBoolean; vBool : false                                        ),
    (name: 'GnNoScrShot';       typ: ptBoolean; vBool : false                                        ),
    (name: 'GnNoHandlers';      typ: ptBoolean; vBool : false                                        ),
    (name: 'GnNoSuspend';       typ: ptBoolean; vBool : false                                        ),
    (name: 'GnShowCfg';         typ: ptBoolean; vInt  : integer(ssFullBox)                           ),
    (name: 'GnAssis';           typ: ptString;  vStr  : ''                                           ),
    (name: 'TitleBar';          typ: ptString;  vStr  : '%appname%'                                  ),
    (name: 'ExceptMsg';         typ: ptString;  vStr  : 'An error occurred in the application.'      ),
    (name: 'FrozenMsg';         typ: ptString;  vStr  : 'The application seems to be frozen.'        ),
    (name: 'BitFaultMsg';       typ: ptString;  vStr  : 'The file "%modname%" seems to be corrupt!'  ),
    (name: 'SendBtnTxt';        typ: ptString;  vStr  : 'send bug report'                            ),
    (name: 'SaveBtnTxt';        typ: ptString;  vStr  : 'save bug report'                            ),
    (name: 'PrintBtnTxt';       typ: ptString;  vStr  : 'print bug report'                           ),
    (name: 'ShowBtnTxt';        typ: ptString;  vStr  : 'show bug report'                            ),
    (name: 'ContinueBtnTxt';    typ: ptString;  vStr  : 'continue application'                       ),
    (name: 'RestartBtnTxt';     typ: ptString;  vStr  : 'restart application'                        ),
    (name: 'CloseBtnTxt';       typ: ptString;  vStr  : 'close application'                          ),
    (name: 'OkBtnTxt';          typ: ptString;  vStr  : '&OK'                                        ),
    (name: 'DetailsBtnTxt';     typ: ptString;  vStr  : '&Details'                                   ),
    (name: 'PlWaitTitle';       typ: ptString;  vStr  : 'Information'                                ),
    (name: 'PlWaitText';        typ: ptString;  vStr  : 'Please wait a moment...'                    ),
    (name: 'BugTrTitle';        typ: ptString;  vStr  : '%appname%, %exceptMsg%'                     ),
    (name: 'BugTrDescr';        typ: ptString;  vStr  : 'error details: ' + #$D#$A + '%errorDetails%'),
    (name: 'MailSubj';          typ: ptString;  vStr  : 'bug report'                                 ),
    (name: 'MailBody';          typ: ptString;  vStr  : 'please find the bug report attached'        ),
    (name: 'SendBoxTitle';      typ: ptString;  vStr  : 'Sending bug report...'                      ),
    (name: 'PrepAttMsg';        typ: ptString;  vStr  : 'Prepare attachments...'                     ),
    (name: 'MxLookMsg';         typ: ptString;  vStr  : 'Searching for mail server...'               ),
    (name: 'ConnMsg';           typ: ptString;  vStr  : 'Connecting to server...'                    ),
    (name: 'SendMailMsg';       typ: ptString;  vStr  : 'Sending mail...'                            ),
    (name: 'FieldMsg';          typ: ptString;  vStr  : 'Setting fields...'                          ),
    (name: 'SendAttMsg';        typ: ptString;  vStr  : 'Sending attachments...'                     ),
    (name: 'SendFinalMsg';      typ: ptString;  vStr  : 'Finalizing...'                              ),
    (name: 'SendFailMsg';       typ: ptString;  vStr  : 'Sorry, sending the bug report didn''t work.'),
    (name: 'VersionVar';        typ: ptInteger; vInt  : 0                                            ) );

function GetMeSettingsRes(module: HMODULE) : THandle;
begin
  {$ifdef CodeJak}
    result := FindResourceA(module, 'TCODEJAK', pointer(RT_RCDATA));
  {$else}
    result := FindResourceA(module, 'TMADEXCEPT', pointer(RT_RCDATA));
  {$endif}
end;

function AddMEProperty(var propCap, propCount: integer; var props: TPAMEProperty;
                       nameBuf: PAnsiChar; nameLen: integer; typ: TPropertyType;
                       vBool: boolean = false; vInt: integer = 0;
                       const ansiStr: AnsiString = ''; const unicodeStr: UnicodeString = '') : integer;
var p1 : TPAMEProperty;
begin
  if propCount = propCap then begin
    p1 := props;
    propCap := propCap + 20;
    props := pointer(LocalAlloc(LPTR, sizeOf(TMEProperty) * propCap));
    Move(p1^, props^, sizeOf(TMEProperty) * propCount);
    if p1 <> nil then
      LocalFree(HLOCAL(p1));
  end;
  result := propCount;
  props[result].name := pointer(LocalAlloc(LPTR, nameLen + 1));
  Move(nameBuf^, props[result].name^, nameLen);
  HideLeak(pointer(props[result].name));
  props[result].typ   := typ;
  props[result].vBool := vBool;
  props[result].vInt  := vInt;
  if ansiStr <> '' then
    props[result].vStr := PackAnsiString(ansiStr)
  else
    props[result].vStr := PackUnicodeString(unicodeStr);
  inc(propCount);
end;

function ParseMEProperties(module: HMODULE; var propCap, propCount: integer) : TPAMEProperty;
{$ifdef CodeJak}
  const CDfmHeader: PAnsiChar = 'TPF0' + #$8 + 'TCodeJak' + #$9 + 'iBmadExcept';
{$else}
  const CDfmHeader : PAnsiChar = 'TPF0' + #$a + 'TMadExcept' + #$9 + 'madExcept';
{$endif}
var res     : THandle;
    pc1     : PAnsiChar;
    nameLen : integer;
    nameBuf : PAnsiChar;
    ws      : UnicodeString;
    c1      : HMODULE;
    s1      : AnsiString;
begin
  result := nil;
  propCap := 0;
  propCount := 0;
  c1 := FindResourceHInstance(module);
  res := GetMeSettingsRes(c1);
  if res <> 0 then
    module := c1
  else
    // didn't find the madExcept resource in the language dll
    res := GetMeSettingsRes(module);
  if res <> 0 then begin
    res := LoadResource(module, res);
    if res <> 0 then begin
      pc1 := LockResource(res);
      if PosPCharA(pc1, CDfmHeader, Length(CDfmHeader), Length(CDfmHeader)) = 0 then begin
        inc(pc1, Length(CDfmHeader));
        propCap := Length(CMEProperties) + 10;
        result := pointer(LocalAlloc(LPTR, sizeOf(TMEProperty) * propCap));
        HideLeak(result);
        while pc1^ <> #0 do begin
          nameLen := byte(pc1^);
          nameBuf := pc1 + 1;
          if nameLen = 0 then
            break;
          inc(pc1, 1 + byte(pc1^) + 1);
          case (pc1 - 1)^ of
            #$2      : begin
                         AddMEProperty(propCap, propCount, result, nameBuf, nameLen, ptInteger, false, TPShortInt(pc1)^);
                         inc(pc1, 1);
                       end;
            #$3      : begin
                         AddMEProperty(propCap, propCount, result, nameBuf, nameLen, ptInteger, false, TPSmallInt(pc1)^);
                         inc(pc1, 2);
                       end;
            #$4      : begin
                         AddMEProperty(propCap, propCount, result, nameBuf, nameLen, ptInteger, false, TPInteger(pc1)^);
                         inc(pc1, 4);
                       end;
            #$6      : begin
                         SetString(s1, pc1 + 1, TPByte(pc1)^);
                         AddMEProperty(propCap, propCount, result, nameBuf, nameLen, ptString, false, 0, s1);
                         inc(pc1, 1 + TPByte(pc1)^);
                       end;
            #$7      : begin
                         SetString(s1, pc1 + 1, ord(pc1^));
                         ws := DecodeUtf8(s1);
                         AddMEProperty(propCap, propCount, result, nameBuf, nameLen, ptString, false, 0, '', ws);
                         inc(pc1, 1 + ord(pc1^));
                       end;
            #$8, #$9 : AddMEProperty(propCap, propCount, result, nameBuf, nameLen, ptBoolean, (pc1 - 1)^ = #$9);
            #$c      : begin
                         SetString(s1, pc1 + 4, TPInteger(pc1)^);
                         AddMEProperty(propCap, propCount, result, nameBuf, nameLen, ptString, false, 0, s1);
                         inc(pc1, 4 + TPInteger(pc1)^);
                       end;
            #$12     : begin
                         SetLength(ws, TPInteger(pc1)^);
                         inc(pc1, 4);
                         if ws <> '' then
                           Move(pc1^, ws[1], Length(ws) * 2);
                         AddMEProperty(propCap, propCount, result, nameBuf, nameLen, ptString, false, 0, '', ws);
                         inc(pc1, Length(ws) * 2);
                       end;
            #$14     : begin
                         SetString(s1, pc1 + 4, TPInteger(pc1)^);
                         ws := DecodeUtf8(s1);
                         AddMEProperty(propCap, propCount, result, nameBuf, nameLen, ptString, false, 0, '', ws);
                         inc(pc1, 4 + TPInteger(pc1)^);
                       end;
            else       begin
                         {$ifdef CodeJak}
                           MessageBoxA(0, PAnsiChar('Internal error: Invalid settings resource (' + IntToHexExA(dword((pc1 - 1)^)) + ').'), 'CodeJak', 0);
                         {$else}
                           MessageBoxA(0, PAnsiChar('Internal error: Invalid settings resource (' + IntToHexExA(dword((pc1 - 1)^)) + ').'), 'madExcept', 0);
                         {$endif}
                         break;
                       end;
          end;
        end;
      end;
    end;
  end;
end;

function FindMEProperty(count: integer; props: TPAMEProperty; const name: AnsiString) : integer;
var i1 : integer;
begin
  result := -1;
  for i1 := 0 to count - 1 do
    if props[i1].name = name then begin
      result := i1;
      exit;
    end;
end;

// ***************************************************************
// madExcept settings buffer

type
  TPMESettingsModule = ^TMESettingsModule;
  TMESettingsModule = record
    refCount  : integer;
    module    : HMODULE;
    propCap   : integer;
    propCount : integer;
    props     : TPAMEProperty;
    next      : TPMESettingsModule;
  end;
  TPMESettingsBuf = ^TMESettingsBuf;
  TMESettingsBuf = packed record
    refCount  : integer;
    mapHandle : THandle;
    section   : TRTLCriticalSection;
    settings  : TPMESettingsModule;
    reserved  : pointer;
  end;

var
  meSettingsBuf  : ^TPMESettingsBuf = nil;
  mySettings     : IMEModuleSettings = nil;

function EnterSettingsMutex : THandle;
var sa  : TSecurityAttributes;
    sd  : TSecurityDescriptor;
begin
  InitSecAttr(sa, sd);
  {$ifdef CodeJak}
    result := CreateMutexA(@sa, false, PAnsiChar('CodeJakSettingsMtx' + IntToHexExA(GetCurrentProcessId)));
  {$else}
    result := CreateMutexA(@sa, false, PAnsiChar('madExceptSettingsMtx' + IntToHexExA(GetCurrentProcessId)));
  {$endif}
  WaitForSingleObject(result, INFINITE);
end;

procedure LeaveSettingsMutex(mutex: THandle);
begin
  ReleaseMutex(mutex);
  CloseHandle(mutex);
end;

function ReferenceMeSettingsBuf : boolean;
var map    : THandle;
    mtx    : THandle;
    sa     : TSecurityAttributes;
    sd     : TSecurityDescriptor;
    newMap : boolean;
    mesb   : ^TPMESettingsBuf;
begin
  result := false;
  mtx := EnterSettingsMutex;
  try
    if meSettingsBuf = nil then begin
      InitSecAttr(sa, sd);
      map := OpenFileMappingA(FILE_MAP_READ or FILE_MAP_WRITE, false, PAnsiChar('madExceptSettingsBuf2' + IntToHexExA(GetCurrentProcessId)));
      newMap := map = 0;
      if newMap then
        map := CreateFileMappingA(THandle(-1), @sa, PAGE_READWRITE, 0, sizeOf(pointer), PAnsiChar('madExceptSettingsBuf2' + IntToHexExA(GetCurrentProcessId)));
      if map = 0 then begin
        {$ifdef log}log('open settings buffer: error');{$endif}
         mesb := nil;
        {$ifdef CodeJak}
          MessageBoxA(0, 'internal error (opening settings buffer)', 'CodeJak', 0);
        {$else}
          MessageBoxA(0, 'internal error (opening settings buffer)', 'madExcept', 0);
        {$endif}
      end else
        if newMap then begin
          {$ifdef log}log('new settings buffer');{$endif}
          mesb := MapViewOfFile(map, FILE_MAP_ALL_ACCESS, 0, 0, 0);
          mesb^ := VirtualAlloc(nil, sizeOf(TMESettingsBuf), MEM_COMMIT, PAGE_READWRITE);
          ZeroMemory(mesb^, sizeOf(TMESettingsBuf));
          mesb^.mapHandle := map;
          InitializeCriticalSection(mesb^.section);
        end else begin
          {$ifdef log}log('open settings buffer: success');{$endif}
          mesb := MapViewOfFile(map, FILE_MAP_ALL_ACCESS, 0, 0, 0);
          CloseHandle(map);
        end;
      if mesb <> nil then begin
        HideLeak(mesb);
        meSettingsBuf := pointer(mesb);
      end;
    end;
    if meSettingsBuf <> nil then begin
      {$ifdef log}log('increment settings buffer refcount');{$endif}
      inc(meSettingsBuf^.refCount);
      result := true;
    end;
  finally LeaveSettingsMutex(mtx) end;
end;

procedure DereferenceMeSettingsBuf;
var mtx  : THandle;
    map  : THandle;
    mesb : ^TPMESettingsBuf;
begin
  {$ifdef log}log('decrement settings buffer refcount');{$endif}
  mtx := EnterSettingsMutex;
  try
    if meSettingsBuf <> nil then
      if meSettingsBuf^.refCount = 1 then begin
        {$ifdef log}log('free settings buffer');{$endif}
        mesb := pointer(meSettingsBuf);
        meSettingsBuf := nil;
        map := mesb^.mapHandle;
        DeleteCriticalSection(mesb^.section);
        VirtualFree(mesb^, 0, MEM_RELEASE);
        UnmapViewOfFile(mesb);
        CloseHandle(map);
      end else
        dec(meSettingsBuf^.refCount);
  finally LeaveSettingsMutex(mtx) end;
end;

procedure FillProps(module: HMODULE; mes: TPMESettingsModule);

  function GetPropStr(var mes: TPMESettingsModule; const prop: AnsiString) : UnicodeString;
  var i1 : integer;
  begin
    i1 := FindMEProperty(mes^.propCount, mes^.props, prop);
    if i1 <> -1 then
      result := UnpackUnicodeString(mes^.props[i1].vStr)
    else
      result := '';
  end;

  procedure SetPropStr(var mes: TPMESettingsModule; const prop: AnsiString; const value: UnicodeString);
  var i1 : integer;
  begin
    i1 := FindMEProperty(mes^.propCount, mes^.props, prop);
    if mes^.props[i1].vStr <> nil then begin
      LocalFree(HLOCAL(mes^.props[i1].vStr));
      mes^.props[i1].vStr := nil;
    end;
    mes^.props[i1].vStr := PackUnicodeString(value);
  end;

var s1 : UnicodeString;
begin
  mes^.props := ParseMEProperties(module, mes^.propCap, mes^.propCount);
  s1 := GetPropStr(mes, 'SmtpPassword');
  if s1 <> '' then begin
    s1 := DecryptPassword(s1, GetPropStr(mes, 'SmtpAccount'), AnsiString(GetPropStr(mes, 'SmtpServer')));
    SetPropStr(mes, 'SmtpPassword', s1);
  end;
  s1 := GetPropStr(mes, 'HttpPassword');
  if s1 <> '' then begin
    s1 := DecryptPassword(s1, GetPropStr(mes, 'HttpAccount'), AnsiString(GetPropStr(mes, 'HttpServer')));
    SetPropStr(mes, 'HttpPassword', s1);
  end;
  s1 := GetPropStr(mes, 'BugTrPassword');
  if s1 <> '' then begin
    s1 := DecryptPassword(s1, GetPropStr(mes, 'BugTrAccount'), AnsiString(GetPropStr(mes, 'HttpServer')));
    SetPropStr(mes, 'BugTrPassword', s1);
  end;
end;

function ReferenceMeSettingsModule(module: HMODULE) : TPMESettingsModule;
var mes : ^TPMESettingsModule;
begin
  result := nil;
  if (GetMeSettingsRes(module) <> 0) and ReferenceMeSettingsBuf then begin
    EnterCriticalSection(meSettingsBuf^.section);
    try
      mes := @meSettingsBuf^.settings;
      while (mes^ <> nil) and (mes^^.module <> module) do
        mes := @mes^^.next;
      if mes^ = nil then begin
        mes^ := pointer(LocalAlloc(LPTR, sizeOf(mes^^)));
        HideLeak(mes^);
        mes^^.module := module;
        FillProps(module, mes^);
      end;
      inc(mes^^.refCount);
      result := mes^;
    finally LeaveCriticalSection(meSettingsBuf^.section) end;
  end;
end;

procedure UnlistMeSettingsModule(module: HMODULE);
var mes : ^TPMESettingsModule;
begin
  EnterCriticalSection(meSettingsBuf^.section);
  try
    mes := @meSettingsBuf^.settings;
    while (mes^ <> nil) and (mes^^.module <> module) do
      mes := @mes^^.next;
    if mes^ <> nil then
      mes^ := mes^^.next;
  finally LeaveCriticalSection(meSettingsBuf^.section) end;
end;

procedure FreeProps(var settings: TMESettingsModule);
var i1 : integer;
begin
  for i1 := 0 to settings.propCount - 1 do begin
    if settings.props[i1].name <> nil then
      LocalFree(HLOCAL(settings.props[i1].name));
    if settings.props[i1].vStr <> nil then
      LocalFree(HLOCAL(settings.props[i1].vStr));
  end;
  LocalFree(HLOCAL(settings.props));
  settings.props := nil;
end;

procedure DereferenceMeSettingsModule(settings: TPMESettingsModule);
begin
  EnterCriticalSection(meSettingsBuf^.section);
  try
    if settings.refCount = 1 then begin
      UnlistMeSettingsModule(settings.module);
      if settings.props <> nil then
        FreeProps(settings^);
      LocalFree(HLOCAL(settings));
    end else
      dec(settings.refCount);
  finally LeaveCriticalSection(meSettingsBuf^.section) end;
  DereferenceMeSettingsBuf;
end;

procedure RefreshProps(module: HMODULE; settings: TPMESettingsModule);
begin
  EnterCriticalSection(meSettingsBuf^.section);
  try
    if settings.props <> nil then
      FreeProps(settings^);
    FillProps(module, settings);
  finally LeaveCriticalSection(meSettingsBuf^.section) end;
end;

// ***************************************************************
// madExcept settings & exception classes

var
  AmInTraceProcess : boolean = false;

type
  // forward
  TIMESettings = class;
  TIMEException = class;

  // extended settings interface access
  IMESettingsEx = interface ['{8C612485-CD17-4C66-8C62-D6D94D54EA50}']
    function GetPropBool (const name: AnsiString) : boolean;
    function GetPropInt  (const name: AnsiString) : integer;
    function GetPropStr  (const name: AnsiString) : UnicodeString;
    function GetPropDw   (const name: AnsiString) : dword;

    procedure FillFormCache (const assistant: INVAssistant);
    procedure ReadFormCache (const assistant: INVAssistant);

    function GetSelf : TIMESettings;
  end;

  // settings base class
  TIMESettings = class (TInterfacedObject, IMESettings, IMEModuleSettings, IMESettingsEx)
    FValid      : boolean;
    FModule     : HMODULE;
    FSettings   : TPMESettingsModule;
    FVersionVar : UnicodeString;
    FAddAttachs : IMEAttachments;
    FAddFields  : IMEFields;
    FFormCache  : IMEFields;

    constructor Create (module: HMODULE; init: boolean);
    destructor Destroy; override;

    function  IsValid : boolean;
    function  Module : HMODULE;

    function  Enabled : boolean;
    function  LinkInMapFile : boolean;
    function  LinkInSettings : boolean;
    function  CheckFileCrc : boolean;
    function  CheckForFreeze : boolean; // false
    function  FreezeTimeout : dword; // default 60
    function  GetWindowsLogo : boolean; // default false
    procedure SetWindowsLogo (value: boolean);
    function  ReportLeaks : boolean; // default false
    function  CrashOnOverrun : boolean; // default false
    function  CrashOnUnderrun : boolean; // default false
    // ON EXCEPTION AUTO ACTIONS
    function  GetAutoSave : boolean;
    procedure SetAutoSave (value: boolean);
    function  GetAutoSaveIfNotSent : boolean;
    procedure SetAutoSaveIfNotSent (value: boolean);
    function  GetAutoSend : boolean;
    procedure SetAutoSend (value: boolean);
    function  GetAutoSendPrgrBox : boolean;
    procedure SetAutoSendPrgrBox (value: boolean);
    function  GetAutoClipboard : boolean;
    procedure SetAutoClipboard (value: boolean);
    function  GetSuspendThreads : boolean;
    procedure SetSuspendThreads (value: boolean);
    function  GetShowPleaseWaitBox : boolean;
    procedure SetShowPleaseWaitBox (value: boolean);
    function  GetAutoContinue : boolean;
    procedure SetAutoContinue (value: boolean);
    function  GetAutoRestart : dword;
    procedure SetAutoRestart (value: dword);
    function  GetAutoClose : dword;
    procedure SetAutoClose (value: dword);
    function  GetAutoDelay : dword;
    procedure SetAutoDelay (value: dword);
    // EXCEPTION FILTER
    function  GetFilter1Classes : UnicodeString;
    function  GetFilter2Classes : UnicodeString;
    procedure SetFilter1Classes (const value: UnicodeString);
    procedure SetFilter2Classes (const value: UnicodeString);
    function  GetFilter1NoBugReport : boolean;
    function  GetFilter2NoBugReport : boolean;
    function  GetGeneralNoBugReport : boolean;
    procedure SetFilter1NoBugReport (value: boolean);
    procedure SetFilter2NoBugReport (value: boolean);
    procedure SetGeneralNoBugReport (value: boolean);
    function  GetFilter1NoScreenShot : boolean;
    function  GetFilter2NoScreenShot : boolean;
    function  GetGeneralNoScreenShot : boolean;
    procedure SetFilter1NoScreenShot (value: boolean);
    procedure SetFilter2NoScreenShot (value: boolean);
    procedure SetGeneralNoScreenShot (value: boolean);
    function  GetFilter1NoSuspend : boolean;
    function  GetFilter2NoSuspend : boolean;
    function  GetGeneralNoSuspend : boolean;
    procedure SetFilter1NoSuspend (value: boolean);
    procedure SetFilter2NoSuspend (value: boolean);
    procedure SetGeneralNoSuspend (value: boolean);
    function  GetFilter1NoHandlers : boolean;
    function  GetFilter2NoHandlers : boolean;
    function  GetGeneralNoHandlers : boolean;
    procedure SetFilter1NoHandlers (value: boolean);
    procedure SetFilter2NoHandlers (value: boolean);
    procedure SetGeneralNoHandlers (value: boolean);
    function  GetFilter1ShowSetting : TMEShowSetting;
    function  GetFilter2ShowSetting : TMEShowSetting;
    function  GetGeneralShowSetting : TMEShowSetting;
    procedure SetFilter1ShowSetting (value: TMEShowSetting);
    procedure SetFilter2ShowSetting (value: TMEShowSetting);
    procedure SetGeneralShowSetting (value: TMEShowSetting);
    function  GetFilter1Assistant : UnicodeString;
    function  GetFilter2Assistant : UnicodeString;
    function  GetGeneralAssistant : UnicodeString;
    procedure SetFilter1Assistant (const value: UnicodeString);
    procedure SetFilter2Assistant (const value: UnicodeString);
    procedure SetGeneralAssistant (const value: UnicodeString);
    // EXCEPTION BOX SETTINGS
    function      GetSendBtnVisible : boolean;
    function      GetSaveBtnVisible : boolean;
    function     GetPrintBtnVisible : boolean;
    function      GetShowBtnVisible : boolean;
    function  GetContinueBtnVisible : boolean;
    function   GetRestartBtnVisible : boolean;
    function     GetCloseBtnVisible : boolean;
    procedure     SetSendBtnVisible (value: boolean);
    procedure     SetSaveBtnVisible (value: boolean);
    procedure    SetPrintBtnVisible (value: boolean);
    procedure     SetShowBtnVisible (value: boolean);
    procedure SetContinueBtnVisible (value: boolean);
    procedure  SetRestartBtnVisible (value: boolean);
    procedure    SetCloseBtnVisible (value: boolean);
    function  GetFocusedButton : TMEButton;
    procedure SetFocusedButton (value: TMEButton);
    function  GetSendAssistant : UnicodeString;
    procedure SetSendAssistant (const value: UnicodeString);
    function  GetSaveAssistant : UnicodeString;
    procedure SetSaveAssistant (const value: UnicodeString);
    function  GetPrintAssistant : UnicodeString;
    procedure SetPrintAssistant (const value: UnicodeString);
    function  GetAutoShowBugReport : boolean;
    procedure SetAutoShowBugReport (value: boolean);
    function  GetNoOwnerDrawButtons : boolean;
    procedure SetNoOwnerDrawButtons (value: boolean);
    // EMAIL SETTINGS
    function  GetSendInBackground : boolean;
    procedure SetSendInBackground (value: boolean);
    function  GetMailAddr : UnicodeString;
    procedure SetMailAddr (const value: UnicodeString);
    function  GetUploadToFogBugz : boolean;
    procedure SetUploadToFogBugz (value: boolean);
    function  GetUploadToBugZilla : boolean;
    procedure SetUploadToBugZilla (value: boolean);
    function  GetUploadToMantis : boolean;
    procedure SetUploadToMantis (value: boolean);
    function  GetUploadToCustomScript : boolean;
    procedure SetUploadToCustomScript (value: boolean);
    function  GetHttpServer : AnsiString;
    procedure SetHttpServer (const value: AnsiString);
    function  GetHttpSsl : boolean;
    procedure SetHttpSsl (value: boolean);
    function  GetHttpPort : dword;
    procedure SetHttpPort (value: dword);
    function  GetHttpAccount : UnicodeString;
    procedure SetHttpAccount (const value: UnicodeString);
    function  GetHttpPassword : UnicodeString;
    procedure SetHttpPassword (const value: UnicodeString);
    function  GetBugTrackerAccount : UnicodeString;
    procedure SetBugTrackerAccount (const value: UnicodeString);
    function  GetBugTrackerPassword : UnicodeString;
    procedure SetBugTrackerPassword (const value: UnicodeString);
    function  GetBugTrackerProject : UnicodeString;
    procedure SetBugTrackerProject (const value: UnicodeString);
    function  GetBugTrackerArea : UnicodeString;
    procedure SetBugTrackerArea (const value: UnicodeString);
    function  GetBugTrackerAssignTo : UnicodeString;
    procedure SetBugTrackerAssignTo (const value: UnicodeString);
    function  GetMailAsSmtpServer : boolean;
    procedure SetMailAsSmtpServer (value: boolean);
    function  GetMailAsSmtpClient : boolean;
    procedure SetMailAsSmtpClient (value: boolean);
    function  GetSmtpServer : AnsiString;
    procedure SetSmtpServer (const value: AnsiString);
    function  GetSmtpSsl : boolean;
    procedure SetSmtpSsl (value: boolean);
    function  GetSmtpTls : boolean;
    procedure SetSmtpTls (value: boolean);
    function  GetSmtpPort : dword;
    procedure SetSmtpPort (value: dword);
    function  GetSmtpAccount : UnicodeString;
    procedure SetSmtpAccount (const value: UnicodeString);
    function  GetSmtpPassword : UnicodeString;
    procedure SetSmtpPassword (const value: UnicodeString);
    function  GetMailViaMapi : boolean;
    procedure SetMailViaMapi (value: boolean);
    function  GetMailViaMailto : boolean;
    procedure SetMailViaMailto (value: boolean);
    function  GetAttachBugReport : boolean;
    procedure SetAttachBugReport (value: boolean);
    function  GetAttachBugReportFile : boolean;
    procedure SetAttachBugReportFile (value: boolean);
    function  GetDeleteBugReportFile : boolean;
    procedure SetDeleteBugReportFile (value: boolean);
    function  GetBugReportSendAs : UnicodeString;
    procedure SetBugReportSendAs (const value: UnicodeString);
    function  GetBugReportZip : UnicodeString;
    procedure SetBugReportZip (const value: UnicodeString);
    function  GetScreenShotDepth : integer;
    procedure SetScreenShotDepth (value: integer);
    function  GetScreenShotAppOnly : boolean;
    procedure SetScreenShotAppOnly (value: boolean);
    function  GetScreenShotSendAs : UnicodeString;
    procedure SetScreenShotSendAs (const value: UnicodeString);
    function  GetScreenShotZip : UnicodeString;
    procedure SetScreenShotZip (const value: UnicodeString);
    function  GetAdditionalAttachments : IMEAttachments;
    function  GetMailFrom : UnicodeString;
    procedure SetMailFrom (const value: UnicodeString);
    function  GetAdditionalFields : IMEFields;
    // SAVE SETTINGS
    function  GetBugReportFile : UnicodeString;
    procedure SetBugReportFile (const value: UnicodeString);
    function  GetAppendBugReports : boolean;
    procedure SetAppendBugReports (value: boolean);
    function  GetBugReportFileSize : dword;
    procedure SetBugReportFileSize (value: dword);
    function  GetNoDupExcepts : boolean;
    procedure SetNoDupExcepts (value: boolean);
    function  GetNoDupFreezes : boolean;
    procedure SetNoDupFreezes (value: boolean);
    function  GetDupExceptDef : TMEDupDef;
    procedure SetDupExceptDef (value: TMEDupDef);
    function  GetDupFreezeDef : TMEDupDef;
    procedure SetDupFreezeDef (value: TMEDupDef);
    // BUG REPORT SETTINGS
    function  GetListThreads : boolean;
    procedure SetListThreads (value: boolean);
    function  GetShowCpuRegisters : boolean;
    procedure SetShowCpuRegisters (value: boolean);
    function  GetShowStackDump : boolean;
    procedure SetShowStackDump (value: boolean);
    function  GetShowDisAsm : boolean;
    procedure SetShowDisAsm (value: boolean);
    function  GetHideUglyItems : boolean;
    procedure SetHideUglyItems (value: boolean);
    function  GetShowRelativeAddrs : boolean;
    procedure SetShowRelativeAddrs (value: boolean);
    function  GetShowRelativeLines : boolean;
    procedure SetShowRelativeLines (value: boolean);
    function  GetFormatDisassembly : boolean;
    procedure SetFormatDisassembly (value: boolean);
    function  GetLimitDisassembly : integer;
    procedure SetLimitDisassembly (value: integer);
    function  GetPluginEnabled (const plugin: UnicodeString) : boolean;
    procedure SetPluginEnabled (const plugin: UnicodeString; value: boolean);
    function  VersionVar : UnicodeString;
    // Assistant CREATOR
    function  GetAssistant (const name: UnicodeString) : INVAssistant;
    // CUSTOM STRINGS
    function  GetTitleBar : UnicodeString;
    procedure SetTitleBar (const value: UnicodeString);
    function  GetExceptMsg : UnicodeString;
    procedure SetExceptMsg (const value: UnicodeString);
    function  GetFrozenMsg : UnicodeString;
    procedure SetFrozenMsg (const value: UnicodeString);
    function  GetBitFaultMsg : UnicodeString;
    procedure SetBitFaultMsg (const value: UnicodeString);
    function      GetSendBtnCaption : UnicodeString;
    function      GetSaveBtnCaption : UnicodeString;
    function     GetPrintBtnCaption : UnicodeString;
    function      GetShowBtnCaption : UnicodeString;
    function  GetContinueBtnCaption : UnicodeString;
    function   GetRestartBtnCaption : UnicodeString;
    function     GetCloseBtnCaption : UnicodeString;
    procedure     SetSendBtnCaption (const value: UnicodeString);
    procedure     SetSaveBtnCaption (const value: UnicodeString);
    procedure    SetPrintBtnCaption (const value: UnicodeString);
    procedure     SetShowBtnCaption (const value: UnicodeString);
    procedure SetContinueBtnCaption (const value: UnicodeString);
    procedure  SetRestartBtnCaption (const value: UnicodeString);
    procedure    SetCloseBtnCaption (const value: UnicodeString);
    function       GetOkBtnCaption : UnicodeString;
    function  GetDetailsBtnCaption : UnicodeString;
    procedure      SetOkBtnCaption (const value: UnicodeString);
    procedure SetDetailsBtnCaption (const value: UnicodeString);
    function  GetPleaseWaitTitle : UnicodeString;
    function  GetPleaseWaitText  : UnicodeString;
    procedure SetPleaseWaitTitle (const value: UnicodeString);
    procedure SetPleaseWaitText  (const value: UnicodeString);
    function  GetBugTrackerTitle : UnicodeString;
    procedure SetBugTrackerTitle (const value: UnicodeString);
    function  GetBugTrackerDescription : UnicodeString;
    procedure SetBugTrackerDescription (const value: UnicodeString);
    function  GetMailSubject : UnicodeString;
    procedure SetMailSubject (const value: UnicodeString);
    function  GetMailBody : UnicodeString;
    procedure SetMailBody (const value: UnicodeString);
    function  GetSendBoxTitle : UnicodeString;
    procedure SetSendBoxTitle (const value: UnicodeString);
    function  GetPrepareAttachMsg : UnicodeString;
    procedure SetPrepareAttachMsg (const value: UnicodeString);
    function  GetMxLookupMsg : UnicodeString;
    procedure SetMxLookupMsg (const value: UnicodeString);
    function  GetConnectMsg : UnicodeString;
    procedure SetConnectMsg (const value: UnicodeString);
    function  GetSendMailMsg : UnicodeString;
    procedure SetSendMailMsg (const value: UnicodeString);
    function  GetFieldsMsg : UnicodeString;
    procedure SetFieldsMsg (const value: UnicodeString);
    function  GetSendAttachMsg : UnicodeString;
    procedure SetSendAttachMsg (const value: UnicodeString);
    function  GetSendFinalizeMsg : UnicodeString;
    procedure SetSendFinalizeMsg (const value: UnicodeString);
    function  GetSendFailureMsg : UnicodeString;
    procedure SetSendFailureMsg (const value: UnicodeString);

    function  FindProp    (const name: AnsiString; allowDefault, write: boolean; createTyp: TPropertyType) : TPMEProperty; virtual;
    function  GetPropBool (const name: AnsiString) : boolean;
    function  GetPropInt  (const name: AnsiString) : integer;
    function  GetPropStr  (const name: AnsiString) : UnicodeString;
    function  GetPropDw   (const name: AnsiString) : dword;
    function  SetPropBool (const name: AnsiString;       value: boolean      ) : boolean;
    function  SetPropInt  (const name: AnsiString;       value: integer      ) : boolean;
    function  SetPropStr  (const name: AnsiString; const value: UnicodeString) : boolean;
    function  SetPropDw   (const name: AnsiString;       value: dword        ) : boolean;

    procedure Reload;

    procedure FillFormCache (const assistant: INVAssistant);
    procedure ReadFormCache (const assistant: INVAssistant);

    function  GetSelf : TIMESettings;
  end;

  // extended attachments access
  IMEAttachmentsEx = interface ['{1E8B96CB-8314-4C9E-A327-7CDA83A55982}']
    procedure ClearParent;
  end;

  // attachments class
  TIMEAttachments = class (TInterfacedObject, IMEAttachments, IMEAttachmentsEx)
    FParent    : TIMESettings;
    FItemCount : integer;
    FItems     : array of record orgFile, sendAs, zip, field: UnicodeString end;
    FSection   : TRTLCriticalSection;
    procedure Lock;
    procedure Unlock;
    function  GetItemCount : integer;
    function  GetItem (index: integer;
                       var originalFile   : UnicodeString;
                       var sendAsFileName : UnicodeString;
                       var zipFile        : UnicodeString;
                       var fieldName      : UnicodeString) : boolean;
    procedure Add (const originalFile   : UnicodeString;
                   const sendAsFileName : UnicodeString = '';
                   const zipFile        : UnicodeString = '';
                   const fieldName      : UnicodeString = '');
    function  Delete (const originalFile: UnicodeString) : boolean;
    procedure Clear;
    function  Clone : IMEAttachments;
    procedure ClearParent;
    procedure Modified;
    constructor Create;
    destructor Destroy; override;
  end;

  // extended fields access
  IMEFieldsEx = interface ['{D9EED670-C965-403D-92E0-BF11D854911D}']
    procedure ClearExcParent;
    procedure ClearMesParent;
    procedure SetAddIndex(addIndex: integer);
    procedure AcceptData;
  end;

  // fields base class
  TIMEFields = class (TInterfacedObject, IMEFields, IMEFieldsEx)
    FExcParent  : TIMEException;
    FMesParent  : TIMESettings;
    FItemCount  : integer;
    FItems      : array of record item, content: UnicodeString end;
    FAddIndex   : integer;
    FAcceptData : boolean;
    FSection    : TRTLCriticalSection;
    procedure Lock;
    procedure Unlock;
    function  GetItemCount : integer;
    function  GetItem (index: integer) : UnicodeString;
    procedure SetItem (index: integer; const value: UnicodeString);
    function  FindItem (const item: UnicodeString) : integer;
    function  GetContent (const item: UnicodeString) : UnicodeString;
    procedure SetContent (const item, value: UnicodeString);
    procedure Add    (                const item, content: UnicodeString);
    procedure Insert (index: integer; const item, content: UnicodeString);
    procedure Delete (index: integer                                    ); overload;
    procedure Delete (                const item         : UnicodeString); overload;
    function  Clone : IMEFields;
    procedure ClearExcParent;
    procedure ClearMesParent;
    procedure SetAddIndex(addIndex: integer);
    procedure AcceptData;
    procedure Modified;
    constructor Create;
    destructor Destroy; override;
  end;

  // internally needed by "TIMEException" for background stack tracing
  TThreadStack = record
    tid                : dword;
    threadName         : UnicodeString;
    exceptAddr         : pointer;
    exceptThread       : boolean;
    extException       : boolean;
    stackBottom        : NativeUInt;
    stackTop           : NativeUInt;
    creatorAddr        : pointer;
    ebp                : NativeUInt;
    bcbTermination     : boolean;
    preparedStack      : AnsiString;
    callstack          : TStackTrace;
    creatorTid         : dword;
    innerExceptNo      : integer;
    innerExceptClass   : string;
    innerExceptMessage : string;
  end;

  // needed for bug report callback storage
  TDABugReportCallback   = array of record callback: TBugReportCallback;   critical: boolean end;
  TDABugReportCallbackOO = array of record callback: TBugReportCallbackOO; critical: boolean end;

  // exception base class
  TIMEException = class (TIMESettings, IMEException, IMEExceptionEx)
    FModuleSettings        : IMEModuleSettings;
    FSettingsBuf           : TMESettingsModule;
    FPhase                 : TExceptPhase;
    FCanContinue           : boolean;
    FCanContinue2          : boolean;
    FExceptType            : TExceptType;
    FExceptObject          : TObject;
    FExceptAddr            : pointer;
    FCrashedThreadId       : dword;
    FCallstackCrc          : array [0..2] of dword;
    FCurrentEsp            : NativeUInt;
    FCurrentEbp            : NativeUInt;
    FContext               : TContext;
    FPContext              : PContext;
    FExceptionRecord       : TExceptionRecord;
    FSource                : TExceptSource;
    FRelatedObject         : TObject;
    FPackage               : HMODULE;
    FPreparedStack         : AnsiString;
    FBugReportHeader       : IMEFields;
    FBugReportSections     : IMEFields;
    FBugReport             : UnicodeString;
    FComplete              : boolean;
    FScreenShot            : INVBitmap;
    FUpdating              : integer;
    FDirty                 : boolean;
    FBugReportCallbacks    : TDABugReportCallback;
    FBugReportCallbacksOO  : TDABugReportCallbackOO;
    FCreateBugReport       : boolean;
    FCreateScreenShot      : boolean;
    FCallHandlers          : boolean;
    FAppendScreenShot      : boolean;
    FShowSetting           : TMEShowSetting;
    FShowAssis             : UnicodeString;
    FThreadStacks          : array of TThreadStack;
    FSection               : TRTLCriticalSection;
    FCorrectBugReportNo    : int64;
    FCompleteTh            : THandle;
    FCompleteTid           : dword;
    FAbortCompleteThread   : boolean;
    FProgressAlert         : IProgressAlert;
    FMailWasSent           : boolean;
    FMailWasSaved          : boolean;
    FFirstCompleteCallback : integer;
    FFirstAutoSave         : integer;
    FSendThread            : NativeUInt;
    FDontCompleteYet       : boolean;
    FMultiThreadedComplete : boolean;
    FExceptClass           : UnicodeString;
    FExceptMessage         : UnicodeString;
    FTime                  : TSystemTime;
    FTls                   : pointer;
    { $ifndef d2009}
      FInner                 : TDAInnerException;
    { $endif}

    // STATE INFORMATION
    function  GetPhase : TExceptPhase;
    procedure SetPhase (value: TExceptPhase);
    function  GetCanContinue : boolean;
    procedure SetCanContinue (value: boolean);
    // EXCEPTION INFORMATION
    function  GetExceptType : TExceptType;
    function  GetExceptObject : TObject;
    function  GetExceptClass : UnicodeString;
    function  GetExceptMessage : UnicodeString;
    procedure SetExceptMessage (const value: UnicodeString);
    function  GetExceptAddr : pointer;
    function  GetCrashedThreadId : dword;
    function  GetThreadId (index: integer) : dword;
    function  GetCallstack (index: integer) : TStackTrace;
    function  GetCallstackCrc (index: integer) : dword;
    function  GetContext : PContext;
    function  GetExceptionRecord : TExceptionRecord;
    procedure SetExceptionRecord (const value: TExceptionRecord);
    function  GetSource : TExceptSource;
    function  GetRelatedObject : TObject;
    function  GetPackage : HMODULE;
    function  GetBugReportHeader : IMEFields;
    function  GetBugReportSections : IMEFields;
    function  GetBugReport_ : UnicodeString;
    procedure SetBugReport (const value: UnicodeString);
    function  GetBugReport (mustBeComplete: boolean = true) : UnicodeString;
    function  GetScreenShot : INVBitmap;
    procedure SetScreenShot (const value: INVBitmap);
    // CALLBACKS
    procedure BeginUpdate;
    procedure   EndUpdate;
    procedure   RegisterBugReportCallback (bugReportCallback: TBugReportCallback;   critical: boolean); overload;
    procedure   RegisterBugReportCallback (bugReportCallback: TBugReportCallbackOO; critical: boolean); overload;
    procedure UnregisterBugReportCallback (bugReportCallback: TBugReportCallback  ); overload;
    procedure UnregisterBugReportCallback (bugReportCallback: TBugReportCallbackOO); overload;
    // PRE PHASE SETTINGS - ONLY VALID DURING EXCEPTION HANDLER PRE PHASE
    function  GetCreateBugReport : boolean;
    procedure SetCreateBugReport (value: boolean);
    function  GetCreateScreenShot : boolean;
    procedure SetCreateScreenShot (value: boolean);
    function  GetCallHandlers : boolean;
    procedure SetCallHandlers (value: boolean);
    procedure FireHandlers (phase: TExceptPhase; var handled: boolean);
    // NON-VISIBLE SETTINGS - VALID DURING ALL EXCEPTION HANDLER PHASES
    function  GetAppendScreenShot : boolean;
    procedure SetAppendScreenShot (value: boolean);
    // VISIBLE SETTINGS - VALID DURING ALL EXCEPTION HANDLER PHASES
    function  GetShowSetting : TMEShowSetting;
    procedure SetShowSetting (value: TMEShowSetting);
    function  GetShowAssistant : UnicodeString;
    procedure SetShowAssistant (const value: UnicodeString);
    // ACTION
    procedure Show;
    procedure ShowBugReport(parentWindow: HWND = 0);
    procedure SendBugReport(parentWindow: HWND = 0);
    procedure SaveBugReport(parentWindow: HWND = 0);
    procedure PrintBugReport(parentWindow: HWND = 0);
    procedure ContinueApplication(parentWindow: HWND = 0);
    procedure RestartApplication(parentWindow: HWND = 0);
    procedure CloseApplication(parentWindow: HWND = 0);

    // internal
    procedure SetModified;
    procedure FireChangeEvent;
    function  CompleteBugReport : integer; stdcall;
    function  GetCompleteThreadId : dword;
    function  CriticalBugReportCallbackExists : boolean;
    function  FindProp (const name: AnsiString; allowDefault, write: boolean; createTyp: TPropertyType) : TPMEProperty; override;
    function  GetMailWasSent : boolean;
    procedure SetMailWasSent (value: boolean);
    function  GetMailWasSaved : boolean;
    procedure SetMailWasSaved (value: boolean);
    function  FirstCompleteCallback : boolean;
    function  FirstAutoSave : boolean;
    function  PSendThread : TPNativeUInt;
    { $ifndef d2009}
      procedure SetInner (const inner: TDAInnerException);
    { $endif}
    constructor Create (module: HMODULE);
    destructor Destroy; override;
  end;

// ***************************************************************
// synchronize the execution of registered exception handlers

type
  TFireHandlersParams = record
    eventType   : byte;
    action      : TExceptAction;
    exc         : IMEException;
    handled     : boolean;
    callSync    : boolean;  // call event handlers, which want to be synced
    syncFailed  : boolean;  // synchronization failed
  end;

var
  FireHandlersWnd   : HWND = 0;
  FireHandlersMsg   : dword = 0;
  AmSyncingHandlers : boolean = false;

function FireHandlers(var fhp: TFireHandlersParams) : boolean;
var eh   : TDAExceptHandler;
    ehoo : TDAExceptHandlerOO;
    ah   : TDAActionHandler;
    ahoo : TDAActionHandlerOO;
    hh   : TDAExceptHandler;
    hhoo : TDAExceptHandlerOO;
    i1   : integer;
begin
  {$ifdef log}log('FireHandlers');{$endif}
  result := false;
  eh := nil; ehoo := nil;
  ah := nil; ahoo := nil;
  hh := nil; hhoo := nil;
  if GetCurrentThreadId = MainThreadId then
    AmSyncingHandlers := true;
  with fhp do begin
    case eventType of
      0 : begin
            if ExceptHandlers   <> nil then eh   := Copy(ExceptHandlers);
            if ExceptHandlersOO <> nil then ehoo := Copy(ExceptHandlersOO);
            for i1 := 0 to high(ehoo) do begin
              try
                if (exc.Phase = ehoo[i1].phase) and
                   (callSync = (ehoo[i1].sync > stDontSync)) and ((not syncFailed) or (ehoo[i1].sync = stTrySyncCallAlways)) then begin
                  result := true;
                  ehoo[i1].handler(exc, handled);
                end;
              except end;
              if (exc.Phase < epPostProcessing) and handled then break;
            end;
            if not handled then
              for i1 := 0 to high(eh) do begin
                try
                  if (exc.Phase = eh[i1].phase) and
                     (callSync = (eh[i1].sync > stDontSync)) and ((not syncFailed) or (eh[i1].sync = stTrySyncCallAlways)) then begin
                    result := true;
                    eh[i1].handler(exc, handled);
                  end;
                except end;
                if (exc.Phase < epPostProcessing) and handled then break;
              end;
            if exc.Phase >= epPostProcessing then
              handled := false;
          end;
      1 : begin
            if ActionHandlers   <> nil then ah   := Copy(ActionHandlers);
            if ActionHandlersOO <> nil then ahoo := Copy(ActionHandlersOO);
            for i1 := 0 to high(ahoo) do begin
              try
                if (callSync = (ahoo[i1].sync > stDontSync)) and ((not syncFailed) or (ahoo[i1].sync = stTrySyncCallAlways)) then begin
                  result := true;
                  ahoo[i1].handler(action, exc, handled);
                end;
              except end;
              if handled then break;
            end;
            if not handled then
              for i1 := 0 to high(ah) do begin
                try
                  if (callSync = (ah[i1].sync > stDontSync)) and ((not syncFailed) or (ah[i1].sync = stTrySyncCallAlways)) then begin
                    result := true;
                    ah[i1].handler(action, exc, handled);
                  end;
                except end;
                if handled then break;
              end;
          end;
      2 : begin
            if HiddenHandlers   <> nil then hh   := Copy(HiddenHandlers);
            if HiddenHandlersOO <> nil then hhoo := Copy(HiddenHandlersOO);
            for i1 := 0 to high(hhoo) do begin
              try
                if (callSync = (hhoo[i1].sync > stDontSync)) and ((not syncFailed) or (hhoo[i1].sync = stTrySyncCallAlways)) then begin
                  result := true;
                  hhoo[i1].handler(exc, handled);
                end;
              except end;
            end;
            for i1 := 0 to high(hh) do begin
              try
                if (callSync = (hh[i1].sync > stDontSync)) and ((not syncFailed) or (hh[i1].sync = stTrySyncCallAlways)) then begin
                  result := true;
                  hh[i1].handler(exc, handled);
                end;
              except end;
            end;
            if exc.Phase >= epPostProcessing then
              handled := false;
          end;
    end;
  end;
  if GetCurrentThreadId = MainThreadId then
    AmSyncingHandlers := false;
end;

procedure ReceiveFireHandlers(window: HWND; msg: dword; wParam, lParam: NativeInt; var result: NativeInt);
begin
  {$ifdef log}log('ReceiveFireHandlers');{$endif}
  PauseMeEventually;
  if wParam = 0 then
    FireHandlers(TFireHandlersParams(pointer(lParam)^));
  result := 777;
end;

function ResumeMainThread: boolean; forward;
procedure SuspendMainThread; forward;

procedure PutAssisIntoBugReport(const assis: INVAssistant; const exc: IMEException);
var i1, i2 : integer;
    nve    : INVEdit;
    nvc    : INVCheckBox;
begin
  with assis do
    for i1 := 0 to FormCount - 1 do
      with Forms[i1] do
        if ModalResult = nvmOk then
          for i2 := 0 to ItemCount - 1 do
            if Items[i2].QueryInterface(INVEdit, nve) = 0 then begin
              if (nve.OutputName <> '') and (nve.Text <> '') then
                if (nve.OutputType = otOwnSection) and (nve.Lines > 1) then
                     exc.BugReportSections[nve.OutputName] := nve.Text
                else exc.BugReportHeader  [nve.OutputName] := nve.Text;
            end else
              if Items[i2].QueryInterface(INVCheckBox, nvc) = 0 then
                if nvc.OutputName <> '' then
                  if nvc.Checked then
                       exc.BugReportHeader[nvc.OutputName] := 'yes'
                  else exc.BugReportHeader[nvc.OutputName] := 'no';
end;

function CompletePhaseHandlerExists : boolean; forward;

procedure DoFireHandlers(parentWindow: HWND; eventType: byte; action: TExceptAction; const exc: IMEException; var handled: boolean);

  function ContainsSyncHandler(thisType: integer; const handlers: TDAExceptHandler; const handlersOO: TDAExceptHandlerOO) : boolean;
  var i1 : integer;
  begin
    result := false;
    if (thisType = eventType) and (HandlerSection <> nil) then begin
      EnterCriticalSection(HandlerSection^);
      try
        for i1 := 0 to high(handlers) do
          if (handlers[i1].sync > stDontSync) and ((thisType <> 0) or (handlers[i1].phase = exc.Phase)) then begin
            result := true;
            exit;
          end;
        if not result then
          for i1 := 0 to high(handlersOO) do
            if (handlersOO[i1].sync > stDontSync) and ((thisType <> 0) or (handlersOO[i1].phase = exc.Phase)) then begin
              result := true;
              exit;
            end;
      finally LeaveCriticalSection(HandlerSection^) end;
    end;
  end;

var fhp    : TFireHandlersParams;
    c1     : NativeUInt;
    b1, b2 : boolean;
    s1     : UnicodeString;
    assis  : INVAssistant;
    succ   : boolean;
begin
  {$ifdef log}log('DoFireHandlers, eventType: ' + IntToStrExA(dword(eventType)) + ', action: ' + IntToStrExA(ord(action)) + ', handled: ' + booleanToCharA(handled));{$endif}
  if (eventType = 1) and (action in [eaRestartApplication, eaCloseApplication]) and
     ( (exc as IMEExceptionEx).CriticalBugReportCallbackExists or
       ( CompletePhaseHandlerExists and exc.CallHandlers )        ) then
    exc.BugReport;
  if exc.CallHandlers and
     ( ((eventType = 0) and ((ExceptHandlers <> nil) or (ExceptHandlersOO <> nil))) or
       ((eventType = 1) and ((ActionHandlers <> nil) or (ActionHandlersOO <> nil))) or
       ((eventType = 2) and ((HiddenHandlers <> nil) or (HiddenHandlersOO <> nil)))    ) then begin
    fhp.eventType       := eventType;
    fhp.action          := action;
    fhp.exc             := exc;
    fhp.handled         := handled;
    fhp.callSync        := false;
    fhp.syncFailed      := false;
    succ := FireHandlers(fhp);
    if ((not fhp.handled) or (not succ)) and (FireHandlersWnd <> 0) and
       ( ContainsSyncHandler(0,                  ExceptHandlers,                     ExceptHandlersOO)  or
         ContainsSyncHandler(1, TDAExceptHandler(ActionHandlers), TDAExceptHandlerOO(ActionHandlersOO)) or
         ContainsSyncHandler(2, TDAExceptHandler(HiddenHandlers), TDAExceptHandlerOO(HiddenHandlersOO))    ) then begin
      fhp.callSync := true;
      if exc.ExceptType <> etFrozen then begin
        b1 := exc.SuspendThreads and ResumeMainThread;
        if AmHttpServer then // INTRAWEB Hugo
        begin
          b2:= False;
        end
        else
        begin
        b2 := (SendMessageTimeoutA(FireHandlersWnd, FireHandlersMsg, 1, NativeInt(@fhp), SMTO_NORMAL, 1500,       {$ifdef xe2} @ {$endif} c1) <> 0) and (c1 = 777) and
              (SendMessageTimeoutA(FireHandlersWnd, FireHandlersMsg, 0, NativeInt(@fhp), SMTO_NORMAL, maxInt - 1, {$ifdef xe2} @ {$endif} c1) <> 0) and (c1 = 777);
        end;
        if b1 then
          SuspendMainThread;
      end else
        b2 := false;
      if not b2 then begin
        // synchronization didn't work, so we call those handlers, which would
        // like to be synchronized, but nevertheless can live without it
        fhp.syncFailed := true;
        FireHandlers(fhp);
      end;
    end;
    handled := fhp.handled;
  end;
  if (not handled) and (eventType = 1) and (parentWindow <> 0) then begin
    case action of
      eaSendBugReport  : s1 := exc.SendAssistant;
      eaSaveBugReport  : s1 := exc.SaveAssistant;
      eaPrintBugReport : s1 := exc.PrintAssistant;
      else               s1 := '';
    end;
    if s1 <> '' then begin
      assis := exc.GetAssistant(s1);
      if assis <> nil then begin
        b1 := (parentWindow <> 0) and (GetWindowLong(parentWindow, GWL_EXSTYLE) and WS_EX_TOPMOST <> 0);
        if b1 then
          SetWindowPos(parentWindow, HWND_NOTOPMOST, 0, 0, 0, 0, SWP_NOMOVE or SWP_NOSIZE);
        b2 := assis.ShowModal(parentWindow) = nvmOk;
        if b1 then
          SetWindowPos(parentWindow, HWND_TOPMOST, 0, 0, 0, 0, SWP_NOMOVE or SWP_NOSIZE);
        if b2 then
          PutAssisIntoBugReport(assis, exc)
        else
          handled := true;
        (exc as IMESettingsEx).FillFormCache(assis);
      end;
      if not handled then begin
        case action of
          eaSendBugReport  : action := eaSendBugReport2;
          eaSaveBugReport  : action := eaSaveBugReport2;
          eaPrintBugReport : action := eaPrintBugReport2;
        end;
        DoFireHandlers(parentWindow, eventType, action, exc, handled);
      end;
    end;
  end;
  {$ifdef log}log('DoFireHandlers end, handled: ' + booleanToCharA(handled));{$endif}
end;

procedure InitFireHandlers;
begin
  {$ifdef log}log('InitFireHandlers');{$endif}
  FireHandlersMsg := AddMsgHandler(ReceiveFireHandlers);
  FireHandlersWnd := MsgHandlerWindow;
end;

procedure CloseFireHandlers;
begin
  {$ifdef log}log('CloseFireHandlers');{$endif}
  DelMsgHandler(ReceiveFireHandlers);
end;

// ***************************************************************
// functions for "pause running delphi/bcb threads"

var
  SuspendThreadIds : TDACardinal;
  SuspendSection   : PRTLCriticalSection = nil;
  MainThreadSE     : THandle = 0;  // main thread suspend event
  OtherThreadsSE   : THandle = 0;

procedure InitMessageHooks; forward;

procedure SuspendDelphiThreads(suspend: boolean; dontSuspend: dword);
// prepare suspension of all threads which we want to have suspended
// we save them into the "SuspendThreadIds" array
// furthermore we prepare two events (main thread/other threads)
// the array and the events will later be used by "PauseMeEventually"

  function IsDelphiThread(tid: dword) : boolean;
  var ptn     : TPThreadName;
      creator : pointer;
      module  : HMODULE;
      s1      : AnsiString;
  begin
    result := false;
    creator := nil;
    if (madExceptBuf <> nil) and (WaitForSingleObject(madExceptBuf^.threadNamesMutex, 50) = WAIT_OBJECT_0) then begin
      try
        ptn := madExceptBuf^.threadNamesList;
        while (ptn <> nil) and (ptn^.id <> tid) do
          ptn := ptn^.next;
        if (ptn <> nil) and ({$ifdef win64} true {$else} LocalSize(HLOCAL(ptn)) > 12 {$endif}) then
          creator := ptn^.creatorAddr;
      finally ReleaseMutex(madExceptBuf^.threadNamesMutex) end;
    end;
    if (creator <> nil) and FindModuleA(creator, module, s1) and (FindResource(module, 'EXCEPT', 'MAD') <> 0) then
      result := true;
  end;

var i1, i2 : integer;
    tl     : TDACardinal;
begin
  {$ifdef log}log('SuspendAllOtherThreads');{$endif}
  tl := nil;
  if (SuspendSection = nil) and suspend then begin
    New(SuspendSection);
    InitializeCriticalSection(SuspendSection^);
    InitMessageHooks;
  end;
  if SuspendSection <> nil then begin
    EnterCriticalSection(SuspendSection^);
    try
      SuspendThreadIds := nil;
      if suspend then begin
        if MainThreadSE = 0 then
          MainThreadSE := CreateEvent(nil, true, false, nil)
        else
          ResetEvent(MainThreadSE);
        if OtherThreadsSE = 0 then
          OtherThreadsSE := CreateEvent(nil, true, false, nil)
        else
          ResetEvent(OtherThreadsSE);
      end;
    finally LeaveCriticalSection(SuspendSection^) end;
    if suspend then begin
      tl := GetThreadList;
      for i1 := 0 to high(tl) do
        if (tl[i1] <> GetCurrentThreadId) and (tl[i1] <> MainThreadId) and (tl[i1] <> dontSuspend) and IsDelphiThread(tl[i1]) then begin
          EnterCriticalSection(SuspendSection^);
          try
            i2 := Length(SuspendThreadIds);
            SetLength(SuspendThreadIds, i2 + 1);
            SuspendThreadIds[i2] := tl[i1];
          finally LeaveCriticalSection(SuspendSection^) end;
        end;
    end else begin
      if MainThreadSE <> 0 then
        SetEvent(MainThreadSE);
      if OtherThreadsSE <> 0 then
        SetEvent(OtherThreadsSE);
    end;
  end;
  PostMessageA(FireHandlersWnd, FireHandlersMsg, 1, 0);
end;

procedure PauseMeEventually;
// check whether the current thread is supposed to be suspended
// if yes, we wait until the suspension event gets signaled
var b1 : boolean;
    i1 : integer;
    le : dword;
begin
  le := GetLastError;
  if SuspendSection <> nil then
    if GetCurrentThreadId = MainThreadId then begin
      if MainThreadSE <> 0 then
        WaitForSingleObject(MainThreadSE, INFINITE);
    end else
      if OtherThreadsSE <> 0 then begin
        b1 := false;
        EnterCriticalSection(SuspendSection^);
        try
          for i1 := 0 to high(SuspendThreadIds) do
            if SuspendThreadIds[i1] = GetCurrentThreadId then begin
              b1 := true;
              break;
            end;
        finally LeaveCriticalSection(SuspendSection^) end;
        if b1 then
          WaitForSingleObject(OtherThreadsSE, INFINITE);
      end;
  SetLastError(le);
end;

function ResumeMainThread : boolean;
begin
  result := (MainThreadSE <> 0) and (WaitForSingleObject(MainThreadSE, 0) = WAIT_TIMEOUT);
  if result then
    SetEvent(MainThreadSE);
end;

procedure SuspendMainThread;
begin
  if MainThreadSE <> 0 then begin
    ResetEvent(MainThreadSE);
    PostMessageA(FireHandlersWnd, FireHandlersMsg, 1, 0);
  end;
end;

// ***************************************************************
// this section checks for a frozen main thread

var AntiFreezeTid        : dword   = $ffffffff;
    AntiFreezeTh         : THandle = 0;
    AntiFreezeWnd        : HWND    = 0;
    AntiFreezeMsg        : dword   = 0;
    AntiFreezeCnt        : dword   = 0;
    AntiFreezePause      : integer = -1;  // counter for PauseFreezeCheck
    AntiFreezePauseEvent : THandle = 0;   // event   for PauseFreezeCheck
    AntiFreezeStopEvent  : THandle = 0;
    AntiFreezeTls        : pointer = nil;
    FreezeTimeout        : dword   = 60000;

procedure ReceiveAntiFreeze(window: HWND; msg: dword; wParam, lParam: NativeInt; var result: NativeInt);
begin
  {$ifdef log}log('ReceiveAntiFreeze');{$endif}
  if wParam <> 0 then
    PostMessageA(wParam, WM_NULL, 777, 777)
  else
    PostThreadMessageA(AntiFreezeTid, WM_NULL, 777, 777);
  result := 777;
end;

function GetTlsPointer : pointer;
// in dlls sometimes threads don't finish properly but have to be terminated
// we don't want the TLS record (allocated by SysInit) to be leaked
asm
  call SysInit.@GetTls
end;

function AntiFreezeThread(dummy: pointer) : dword; stdcall;
var timeOut : dword;
    msg     : TMsg;
    b1      : boolean;
begin
  {$ifdef log}log('AntiFreezeThread');{$endif}
  result := 0;
  AntiFreezeTls := GetTlsPointer;
  HideLeak(AntiFreezeTls);
  WaitForSingleObject(madExceptBuf^.antiFreezeMutex, INFINITE);
  try
    timeOut := FreezeTimeout div 10;
    while AntiFreezeStopEvent <> 0 do begin
      if AntiFreezePauseEvent <> 0 then
        WaitForSingleObject(AntiFreezePauseEvent, INFINITE);
      PostMessageA(AntiFreezeWnd, AntiFreezeMsg, 0, 0);
      WaitForSingleObject(AntiFreezeStopEvent, timeOut);
      b1 := true;
      while PeekMessage(msg, 0, 0, 0, PM_REMOVE) do
        if (msg.hwnd = 0) and (msg.message = WM_NULL) and (msg.wParam = 777) and (msg.lParam = 777) then
          b1 := false;
      if b1 then begin
        inc(AntiFreezeCnt);
        if AntiFreezeCnt = 10 then begin
          HandleException(etFrozen, nil, nil, true, 0, 0, nil, esAntiFreezeCheck);
          AntiFreezeCnt := 0;
          timeOut := timeOut + timeOut div 2;
        end;
      end else begin
        AntiFreezeCnt := 0;
        timeOut := FreezeTimeout div 10;
      end;
    end;
  finally ReleaseMutex(madExceptBuf^.antiFreezeMutex) end;
end;

procedure InitAntiFreeze;
begin
  {$ifdef log}log('InitAntiFreeze, FreezeTimeout: ' + IntToStrExA(FreezeTimeout));{$endif}
  if AntiFreezeWnd = 0 then begin
    AntiFreezeWnd := MsgHandlerWindow;
    if AntiFreezeWnd <> 0 then begin
      AntiFreezeMsg := AddMsgHandler(ReceiveAntiFreeze);
      {$ifdef log}log('AntiFreezeWnd: ' + IntToStrExA(AntiFreezeWnd) +
                    '; AntiFreezeMsg: ' + IntToStrExA(AntiFreezeMsg));{$endif}
      AntiFreezeStopEvent := CreateEvent(nil, true, false, nil);
      AntiFreezeTh := CreateThread(nil, 0, @AntiFreezeThread, nil, CREATE_SUSPENDED, AntiFreezeTid);
      if AntiFreezeTh <> 0 then begin
        NameThread(AntiFreezeTid, 'madExcept - AntiFreezeThread');
        SetThreadPriority(AntiFreezeTh, THREAD_PRIORITY_HIGHEST);
        ResumeThread(AntiFreezeTh);
      end;
    end;
  end;
end;

procedure CloseAntiFreeze;
var event : THandle;
begin
  {$ifdef log}log('CloseAntiFreeze, was installed: ' + booleanToCharA(AntiFreezeWnd <> 0));{$endif}
  if AntiFreezeWnd <> 0 then begin
    event := AntiFreezeStopEvent;
    AntiFreezeStopEvent := 0;
    SetEvent(event);
    CloseHandle(event);
    if AntiFreezePauseEvent <> 0 then begin
      event := AntiFreezePauseEvent;
      AntiFreezePauseEvent := 0;
      SetEvent(event);
      CloseHandle(event);
    end;
    AntiFreezePause := -1;
    DelMsgHandler(ReceiveAntiFreeze);
    if WaitForSingleObject(AntiFreezeTh, 500) <> WAIT_OBJECT_0 then begin
      TerminateThread(AntiFreezeTh, 0);
      if AntiFreezeTls <> nil then
        LocalFree(HLOCAL(AntiFreezeTls));
    end;
    AntiFreezeTls := nil;
    CloseHandle(AntiFreezeTh);
    SetThreadInfo(AntiFreezeTid, 0, '', '', nil, 0);
    AntiFreezeTh  := 0;
    AntiFreezeTid := 0;
    AntiFreezeWnd := 0;
  end;
end;

procedure PauseFreezeCheck(pause: boolean = true);
begin
  {$ifdef log}log('PauseFreezeCheck, pause: ' + booleanToCharA(pause));{$endif}
  if (AntiFreezeTh <> 0) and (GetCurrentThreadId <> AntiFreezeTid) then
    if pause then begin
      AntiFreezeCnt := 0;
      if InterlockedIncrement(AntiFreezePause) = 0 then
        AntiFreezePauseEvent := CreateEvent(nil, true, false, nil);
    end else begin
      if (InterlockedDecrement(AntiFreezePause) < 0) and (AntiFreezePauseEvent <> 0) then begin
        SetEvent(AntiFreezePauseEvent);
        CloseHandle(AntiFreezePauseEvent);
        AntiFreezePauseEvent := 0;
      end;
      AntiFreezeCnt := 0;
    end;
end;

procedure ImNotFrozen;
begin
  AntiFreezeCnt := 0;
  if (AntiFreezeTid <> 0) and (AntiFreezeTid <> $ffffffff) then
    PostThreadMessage(AntiFreezeTid, WM_NULL, 777, 777);
end;

procedure SetFreezeTimeout(newTimeOut: dword);
begin
  FreezeTimeout := newTimeOut * 1000;
  ImNotFrozen;
end;

// ***************************************************************
// predefined assistant on action handlers

procedure HandleContactForm(form: INVForm; action: TNVAction; item: INVItem; exceptIntf: IMEException);

  function CheckEMailAddress(email: UnicodeString) : boolean;
  const CValidChars : TSChar = ['a'..'z', 'A'..'Z', '0'..'9', '+', '-', '_', ''''];
  var i1, i2 : integer;
      b1     : boolean;
  begin
    result := (email <> '') and (RetTrimStrW(email) = email);
    b1 := false;
    i2 := -1;
    for i1 := 1 to Length(email) do
      if (i1 > 1) and (email[i1] = '@') then
        i2 := i1
      else
        if (i2 <> -1) and (email[i1] = '.') then
          b1 := true;
    result := result and b1 and
              (email[            1] <> '.') and
              (email[length(email)] <> '.') and
              (email[       i2 + 1] <> '.') and
              KillCharsW(email, CValidChars) and
              KillCharW(email, '.') and
              (email = '@');
  end;

var s1, s2 : UnicodeString;
    edit   : INVEdit;
    check  : INVCheckBox;
begin
  case action of
    nvaFormCreate : begin
                      {$ifdef CodeJak}
                        s1 := RegReadStr(HKEY_CURRENT_USER, 'Software\iBiSS\CodeJak\ContactForm', 'RememberName');
                        s2 := RegReadStr(HKEY_CURRENT_USER, 'Software\iBiSS\CodeJak\ContactForm', 'RememberEmail');
                      {$else}
                        s1 := RegReadStr(HKEY_CURRENT_USER, 'Software\madshi\ContactForm', 'RememberName');
                        s2 := RegReadStr(HKEY_CURRENT_USER, 'Software\madshi\ContactForm', 'RememberEmail');
                      {$endif}
                      if (s1 <> '') or (s2 <> '') then begin
                        edit := form.nvEdit('NameEdit');
                        if edit <> nil then
                          edit.Text := s1;
                        edit := form.nvEdit('EmailEdit');
                        if edit <> nil then
                          edit.Text := s2;
                        check := form.nvCheckBox('MemCheck');
                        if check <> nil then
                          check.Checked := true;
                        if form.ContinueButton.Enabled then
                          form.ActiveControl := form.ContinueButton.Name;
                      end;
                    end;
    nvaFormClose  : if form.ModalResult = nvmOk then begin
                      check := form.nvCheckBox('MemCheck');
                      if check <> nil then
                        if check.Checked then begin
                          edit := Form.nvEdit('NameEdit');
                          if edit <> nil then
                            {$ifdef CodeJak}
                              RegWriteStr(HKEY_CURRENT_USER, 'Software\iBiSS\CodeJak\ContactForm', 'RememberName', edit.Text);
                            {$else}
                              RegWriteStr(HKEY_CURRENT_USER, 'Software\madshi\ContactForm', 'RememberName', edit.Text);
                            {$endif}
                          edit := Form.nvEdit('EmailEdit');
                          if edit <> nil then
                            {$ifdef CodeJak}
                              RegWriteStr(HKEY_CURRENT_USER, 'Software\iBiSS\CodeJak\ContactForm', 'RememberEmail', edit.Text);
                            {$else}
                              RegWriteStr(HKEY_CURRENT_USER, 'Software\madshi\ContactForm', 'RememberEmail', edit.Text);
                            {$endif}
                        end else begin
                          {$ifdef CodeJak}
                            RegDelVal(HKEY_CURRENT_USER, 'Software\iBiSS\CodeJak\ContactForm', 'RememberName');
                            RegDelVal(HKEY_CURRENT_USER, 'Software\iBiSS\CodeJak\ContactForm', 'RememberEmail');
                          {$else}
                            RegDelVal(HKEY_CURRENT_USER, 'Software\madshi\ContactForm', 'RememberName');
                            RegDelVal(HKEY_CURRENT_USER, 'Software\madshi\ContactForm', 'RememberEmail');
                          {$endif}
                        end;
                      if exceptIntf <> nil then begin
                        edit := Form.nvEdit('NameEdit');
                        if edit <> nil then
                             s1 := edit.Text
                        else s1 := '';
                        edit := Form.nvEdit('EmailEdit');
                        if edit <> nil then
                             s2 := edit.Text
                        else s2 := '';
                        if s2 <> '' then
                        if s1 <> '' then
                          exceptIntf.MailFrom := s1 + ' ' + '<' + s2 + '>'
                        else
                          exceptIntf.MailFrom := s2;
                      end;
                    end;
    nvaItemEvent  : if (item <> nil) and (item.Name = 'EmailEdit') then begin
                      edit := item as INVEdit;
                      edit.Valid := CheckEMailAddress(edit.Text);
                    end;
  end;
end;

var ShellExecuteExW : function (lpExecInfo: PShellExecuteInfoW) : bool; stdcall = nil;
procedure HandleScreenshotForm(form: INVForm; action: TNVAction; item: INVItem; exceptIntf: IMEException);
type
  TScreenShotEditRec = record
    time   : dword;    // screenShot.bmp file time
    editor : THandle;  // bitmap editor process handle
  end;

  function GetFileTime(const file_: UnicodeString) : dword;
  var wfd        : TWin32FindDataW;
      fh         : THandle;
      date, time : word;
  begin
    if GetVersion and $80000000 = 0 then
      fh := FindFirstFileW(PWideChar(file_), wfd)
    else
      fh := FindFirstFileA(PAnsiChar(AnsiString(file_)), TWin32FindDataA(pointer(@wfd)^));
    if fh <> INVALID_HANDLE_VALUE then begin
      windows.FindClose(fh);
      FileTimeToDosDateTime(wfd.ftLastWriteTime, date, time);
      result := dword(date) shl 16 + dword(time);
    end else
      result := 0;
  end;

  function GetScreenShotFile(var file_: UnicodeString) : boolean;
  begin
    file_ := GetTempPath;
    result := file_ <> '';
    if result then
      file_ := file_ + 'screenShot.bmp';
  end;

var us1   : UnicodeString;
    as1   : AnsiString;
    img   : INVImage;
    check : INVCheckBox;
    bmp   : INVBitmap;
    sei   : TShellExecuteInfo;
    ser   : ^TScreenShotEditRec;
begin
  if exceptIntf <> nil then
    case action of
      nvaFormCreate : begin
                        img := form.nvImage('ScrShotImg');
                        if img <> nil then
                          img.Bitmap := exceptIntf.ScreenShot;
                        check := form.nvCheckBox('AttachCheck');
                        if check <> nil then
                          check.Checked := exceptIntf.AppendScreenShot;
                      end;
      nvaItemEvent  : if GetScreenShotFile(us1) then begin
                        ser := form.Data;
                        if item = nil then begin
                          // Timer.OnTimer
                          if (ser <> nil) and (ser.time <> GetFileTime(us1)) then begin
                            img := form.nvImage('ScrShotImg');
                            if img <> nil then begin
                              bmp := LoadBitmap(us1);
                              if bmp <> nil then begin
                                ser.time := GetFileTime(us1);
                                exceptIntf.ScreenShot := bmp;
                                img.Bitmap := exceptIntf.ScreenShot;
                              end;
                            end;
                          end;
                        end else
                          if  (item.QueryInterface(INVImage, img) = 0) and (img.Bitmap <> nil) then begin
                            // ScrShotImg.OnClick
                            if (ser = nil) and
                               (exceptIntf.ScreenShot <> nil) and
                               exceptIntf.ScreenShot.SaveBmp(us1) then begin
                              // first OnClick event, screen shotting available
                              New(ser);
                              ser.editor := 0;
                              ser.time := GetFileTime(us1);
                              form.Data := ser;
                            end;
                            if ser <> nil then begin
                              if (ser.editor <> 0) and (WaitForSingleObject(ser.editor, 0) = WAIT_OBJECT_0) then begin
                                CloseHandle(ser.editor);
                                ser.editor := 0;
                              end;
                              if ser.editor = 0 then begin
                                ZeroMemory(@sei, sizeOf(sei));
                                sei.cbSize := sizeOf(sei);
                                sei.fMask := SEE_MASK_NOCLOSEPROCESS;
                                sei.nShow := SW_SHOWMAXIMIZED;
                                if GetVersion and $80000000 = 0 then begin
                                  PWideChar(sei.lpVerb) := 'edit';
                                  PWideChar(sei.lpFile) := PWideChar(us1);
                                  if @ShellExecuteExW = nil then
                                    ShellExecuteExW := GetProcAddress(GetModuleHandle(shell32), 'ShellExecuteExW');
                                  if (@ShellExecuteExW <> nil) and ShellExecuteExW(pointer(@sei)) then
                                    ser.editor := sei.hProcess
                                  else
                                    windows.beep(60, 60);
                                end else begin
                                  as1 := AnsiString(us1);
                                  PAnsiChar(sei.lpVerb) := 'edit';
                                  PAnsiChar(sei.lpFile) := PAnsiChar(as1);
                                  if ShellExecuteExA(@sei) then
                                    ser.editor := sei.hProcess
                                  else
                                    windows.beep(60, 60);
                                end;
                              end;
                            end;
                          end;
                      end;
      nvaFormClose  : begin
                        ser := form.Data;
                        if ser <> nil then begin
                          form.Data := nil;
                          if ser.editor <> 0 then
                            CloseHandle(ser.editor);
                          Dispose(ser);
                          if GetScreenShotFile(us1) then
                            if GetVersion and $80000000 = 0 then
                              DeleteFileW(PWideChar(us1))
                            else
                              DeleteFileA(PAnsiChar(AnsiString(us1)));
                        end;
                        check := form.nvCheckBox('AttachCheck');
                        if check <> nil then
                          exceptIntf.AppendScreenShot := check.Checked;
                      end;
    end;
end;

// ***************************************************************
// settings class implementation

function TIMESettings.IsValid                  : boolean;        begin result :=                             FValid                end;
function TIMESettings.Module                   : HMODULE;        begin result :=                             FModule               end;
function TIMESettings.Enabled                  : boolean;        begin result :=                GetPropBool ('Enabled'          )  end;
function TIMESettings.LinkInMapFile            : boolean;        begin result :=                GetPropStr  ('MinDebugInfo'     ) = '' end;
function TIMESettings.LinkInSettings           : boolean;        begin result :=            not GetPropBool ('NoSettings'       )  end;
function TIMESettings.CheckFileCrc             : boolean;        begin result :=                GetPropBool ('CheckFileCrc'     )  end;
function TIMESettings.CheckForFreeze           : boolean;        begin result :=                GetPropBool ('CheckFreeze'      )  end;
function TIMESettings.FreezeTimeout            : dword;          begin result :=                GetPropDw   ('FreezeTimeout'    )  end;
function TIMESettings.GetWindowsLogo           : boolean;        begin result :=                GetPropBool ('WindowsLogo'      )  end;
function TIMESettings.ReportLeaks              : boolean;        begin result :=                GetPropBool ('ReportLeaks'      )  end;
function TIMESettings.CrashOnOverrun           : boolean;        begin result :=                GetPropBool ('CrashOnBuffer'    ) and (not GetPropBool('CrashOnUnderrun')) end;
function TIMESettings.CrashOnUnderrun          : boolean;        begin result :=                GetPropBool ('CrashOnBuffer'    ) and (    GetPropBool('CrashOnUnderrun')) end;
function TIMESettings.GetAutoSave              : boolean;        begin result :=                GetPropBool ('AutoSave'         )  end;
function TIMESettings.GetAutoSaveIfNotSent     : boolean;        begin result :=                GetPropBool ('AutoSaveIfNotSent')  end;
function TIMESettings.GetAutoSend              : boolean;        begin result :=                GetPropBool ('AutoSend'         )  end;
function TIMESettings.GetAutoSendPrgrBox       : boolean;        begin result :=                GetPropBool ('AutoSendBox'      )  end;
function TIMESettings.GetAutoClipboard         : boolean;        begin result :=                GetPropBool ('AutoClip'         )  end;
function TIMESettings.GetSuspendThreads        : boolean;        begin result :=                GetPropBool ('PauseThreads'     )  end;
function TIMESettings.GetShowPleaseWaitBox     : boolean;        begin result :=                GetPropBool ('PlWaitBox'        )  end;
function TIMESettings.GetAutoContinue          : boolean;        begin result :=                GetPropBool ('AutoContinue'     )  end;
function TIMESettings.GetAutoRestart           : dword;          begin result :=                GetPropDw   ('AutoRestart'      )  end;
function TIMESettings.GetAutoClose             : dword;          begin result :=                GetPropDw   ('AutoClose'        )  end;
function TIMESettings.GetAutoDelay             : dword;          begin result :=                GetPropDw   ('AutoDelay'        )  end;
function TIMESettings.GetFilter1Classes        : UnicodeString;  begin result :=                GetPropStr  ('F1Classes'        )  end;
function TIMESettings.GetFilter2Classes        : UnicodeString;  begin result :=                GetPropStr  ('F2Classes'        )  end;
function TIMESettings.GetFilter1NoBugReport    : boolean;        begin result :=                GetPropBool ('F1NoBugRep'       )  end;
function TIMESettings.GetFilter2NoBugReport    : boolean;        begin result :=                GetPropBool ('F2NoBugRep'       )  end;
function TIMESettings.GetGeneralNoBugReport    : boolean;        begin result :=                GetPropBool ('GnNoBugRep'       )  end;
function TIMESettings.GetFilter1NoScreenShot   : boolean;        begin result :=                GetPropBool ('F1NoScrShot'      )  end;
function TIMESettings.GetFilter2NoScreenShot   : boolean;        begin result :=                GetPropBool ('F2NoScrShot'      )  end;
function TIMESettings.GetGeneralNoScreenShot   : boolean;        begin result :=                GetPropBool ('GnNoScrShot'      )  end;
function TIMESettings.GetFilter1NoSuspend      : boolean;        begin result :=                GetPropBool ('F1NoSuspend'      )  end;
function TIMESettings.GetFilter2NoSuspend      : boolean;        begin result :=                GetPropBool ('F2NoSuspend'      )  end;
function TIMESettings.GetGeneralNoSuspend      : boolean;        begin result :=                GetPropBool ('GnNoSuspend'      )  end;
function TIMESettings.GetFilter1NoHandlers     : boolean;        begin result :=                GetPropBool ('F1NoHandlers'     )  end;
function TIMESettings.GetFilter2NoHandlers     : boolean;        begin result :=                GetPropBool ('F2NoHandlers'     )  end;
function TIMESettings.GetGeneralNoHandlers     : boolean;        begin result :=                GetPropBool ('GnNoHandlers'     )  end;
function TIMESettings.GetFilter1ShowSetting    : TMEShowSetting; begin result := TMEShowSetting(GetPropDw   ('F1ShowCfg'        )) end;
function TIMESettings.GetFilter2ShowSetting    : TMEShowSetting; begin result := TMEShowSetting(GetPropDw   ('F2ShowCfg'        )) end;
function TIMESettings.GetGeneralShowSetting    : TMEShowSetting; begin result := TMEShowSetting(GetPropDw   ('GnShowCfg'        )) end;
function TIMESettings.GetFilter1Assistant      : UnicodeString;  begin result :=                GetPropStr  ('F1Assis'          )  end;
function TIMESettings.GetFilter2Assistant      : UnicodeString;  begin result :=                GetPropStr  ('F2Assis'          )  end;
function TIMESettings.GetGeneralAssistant      : UnicodeString;  begin result :=                GetPropStr  ('GnAssis'          )  end;
function TIMESettings.GetSendBtnVisible        : boolean;        begin result :=                GetPropBool ('SendBtnVis'       )  end;
function TIMESettings.GetSaveBtnVisible        : boolean;        begin result :=                GetPropBool ('SaveBtnVis'       )  end;
function TIMESettings.GetPrintBtnVisible       : boolean;        begin result :=                GetPropBool ('PrintBtnVis'      )  end;
function TIMESettings.GetShowBtnVisible        : boolean;        begin result :=                GetPropBool ('ShowBtnVis'       )  end;
function TIMESettings.GetContinueBtnVisible    : boolean;        begin result :=                GetPropBool ('ContinueBtnVis'   )  end;
function TIMESettings.GetRestartBtnVisible     : boolean;        begin result :=                GetPropBool ('RestartBtnVis'    )  end;
function TIMESettings.GetCloseBtnVisible       : boolean;        begin result :=                GetPropBool ('CloseBtnVis'      )  end;
function TIMESettings.GetFocusedButton         : TMEButton;      begin result :=      TMEButton(GetPropDw   ('FocusedBtn'       )) end;
function TIMESettings.GetSendAssistant         : UnicodeString;  begin result :=                GetPropStr  ('SendAssis'        )  end;
function TIMESettings.GetSaveAssistant         : UnicodeString;  begin result :=                GetPropStr  ('SaveAssis'        )  end;
function TIMESettings.GetPrintAssistant        : UnicodeString;  begin result :=                GetPropStr  ('PrintAssis'       )  end;
function TIMESettings.GetAutoShowBugReport     : boolean;        begin result :=                GetPropBool ('AutoShowBugRep'   )  end;
function TIMESettings.GetNoOwnerDrawButtons    : boolean;        begin result :=                GetPropBool ('UglyBtns'         )  end;
function TIMESettings.GetSendInBackground      : boolean;        begin result :=                GetPropBool ('SendInBackgr'     )  end;
function TIMESettings.GetMailAddr              : UnicodeString;  begin result :=                GetPropStr  ('MailAddr'         )  end;
function TIMESettings.GetUploadToFogBugz       : boolean;        begin result :=                GetPropBool ('FogBugz'          )  end;
function TIMESettings.GetUploadToBugZilla      : boolean;        begin result :=                GetPropBool ('BugZilla'         )  end;
function TIMESettings.GetUploadToMantis        : boolean;        begin result :=                GetPropBool ('Mantis'           )  end;
function TIMESettings.GetUploadToCustomScript  : boolean;        begin result :=                GetPropBool ('UploadViaHttp'    )  end;
function TIMESettings.GetHttpServer            : AnsiString;     begin result :=     AnsiString(GetPropStr  ('HttpServer'       )) end;
function TIMESettings.GetHttpSsl               : boolean;        begin result :=                GetPropBool ('HttpSsl'          )  end;
function TIMESettings.GetHttpPort              : dword;          begin result :=                GetPropDw   ('HttpPort'         )  end;
function TIMESettings.GetHttpAccount           : UnicodeString;  begin result :=                GetPropStr  ('HttpAccount'      )  end;
function TIMESettings.GetHttpPassword          : UnicodeString;  begin result :=                GetPropStr  ('HttpPassword'     )  end;
function TIMESettings.GetBugTrackerAccount     : UnicodeString;  begin result :=                GetPropStr  ('BugTrAccount'     )  end;
function TIMESettings.GetBugTrackerPassword    : UnicodeString;  begin result :=                GetPropStr  ('BugTrPassword'    )  end;
function TIMESettings.GetBugTrackerProject     : UnicodeString;  begin result :=                GetPropStr  ('BugTrProject'     )  end;
function TIMESettings.GetBugTrackerArea        : UnicodeString;  begin result :=                GetPropStr  ('BugTrArea'        )  end;
function TIMESettings.GetBugTrackerAssignTo    : UnicodeString;  begin result :=                GetPropStr  ('BugTrAssignTo'    )  end;
function TIMESettings.GetMailAsSmtpServer      : boolean;        begin result :=                GetPropBool ('MailAsSmtpServer' )  end;
function TIMESettings.GetMailAsSmtpClient      : boolean;        begin result :=                GetPropBool ('MailAsSmtpClient' )  end;
function TIMESettings.GetSmtpServer            : AnsiString;     begin result :=     AnsiString(GetPropStr  ('SmtpServer'       )) end;
function TIMESettings.GetSmtpSsl               : boolean;        begin result :=                GetPropBool ('SmtpSsl'          )  end;
function TIMESettings.GetSmtpTls               : boolean;        begin result :=                GetPropBool ('SmtpTls'          )  end;
function TIMESettings.GetSmtpPort              : dword;          begin result :=                GetPropDw   ('SmtpPort'         )  end;
function TIMESettings.GetSmtpAccount           : UnicodeString;  begin result :=                GetPropStr  ('SmtpAccount'      )  end;
function TIMESettings.GetSmtpPassword          : UnicodeString;  begin result :=                GetPropStr  ('SmtpPassword'     )  end;
function TIMESettings.GetMailViaMapi           : boolean;        begin result :=                GetPropBool ('MailViaMapi'      )  end;
function TIMESettings.GetMailViaMailto         : boolean;        begin result :=                GetPropBool ('MailViaMailto'    )  end;
function TIMESettings.GetAttachBugReport       : boolean;        begin result :=                GetPropBool ('AttachBugRep'     )  end;
function TIMESettings.GetAttachBugReportFile   : boolean;        begin result :=                GetPropBool ('AttachBugRepFile' )  end;
function TIMESettings.GetDeleteBugReportFile   : boolean;        begin result :=                GetPropBool ('DelBugRepFile'    )  end;
function TIMESettings.GetBugReportSendAs       : UnicodeString;  begin result :=                GetPropStr  ('BugRepSendAs'     )  end;
function TIMESettings.GetBugReportZip          : UnicodeString;  begin result :=                GetPropStr  ('BugRepZip'        )  end;
function TIMESettings.GetScreenShotDepth       : integer;        begin result :=                GetPropInt  ('ScrShotDepth'     )  end;
function TIMESettings.GetScreenShotAppOnly     : boolean;        begin result :=                GetPropBool ('ScrShotAppOnly'   )  end;
function TIMESettings.GetScreenShotSendAs      : UnicodeString;  begin result :=                GetPropStr  ('ScrShotSendAs'    )  end;
function TIMESettings.GetScreenShotZip         : UnicodeString;  begin result :=                GetPropStr  ('ScrShotZip'       )  end;
function TIMESettings.GetMailFrom              : UnicodeString;  begin result :=                GetPropStr  ('MailFrom'         )  end;
function TIMESettings.GetAppendBugReports      : boolean;        begin result :=                GetPropBool ('AppendBugReps'    )  end;
function TIMESettings.GetBugReportFileSize     : dword;          begin result :=                GetPropDw   ('BugRepFileSize'   )  end;
function TIMESettings.GetNoDupExcepts          : boolean;        begin result :=                GetPropBool ('NoDupExcepts'     )  end;
function TIMESettings.GetNoDupFreezes          : boolean;        begin result :=                GetPropBool ('NoDupFreezes'     )  end;
function TIMESettings.GetDupExceptDef          : TMEDupDef;      begin result :=      TMEDupDef(GetPropDw   ('DupExceptDef'     )) end;
function TIMESettings.GetDupFreezeDef          : TMEDupDef;      begin result :=      TMEDupDef(GetPropDw   ('DupFreezeDef'     )) end;
function TIMESettings.GetListThreads           : boolean;        begin result :=                GetPropBool ('ListThreads'      )  end;
function TIMESettings.GetShowCpuRegisters      : boolean;        begin result :=                GetPropBool ('CpuRegs'          )  end;
function TIMESettings.GetShowStackDump         : boolean;        begin result :=                GetPropBool ('StackDump'        )  end;
function TIMESettings.GetShowDisAsm            : boolean;        begin result :=                GetPropBool ('ShowDisAsm'       )  end;
function TIMESettings.GetHideUglyItems         : boolean;        begin result :=                GetPropBool ('HideUglyItems'    )  end;
function TIMESettings.GetShowRelativeAddrs     : boolean;        begin result :=                GetPropBool ('ShowRelAddrs'     )  end;
function TIMESettings.GetShowRelativeLines     : boolean;        begin result :=                GetPropBool ('ShowRelLines'     )  end;
function TIMESettings.GetFormatDisassembly     : boolean;        begin result :=                GetPropBool ('FormatDisAsm'     )  end;
function TIMESettings.GetLimitDisassembly      : integer;        begin result :=                GetPropInt  ('LimitDisAsm'      )  end;
function TIMESettings.VersionVar               : UnicodeString;  begin result :=                             FVersionVar           end;
function TIMESettings.GetTitleBar              : UnicodeString;  begin result :=                GetPropStr  ('TitleBar'         )  end;
function TIMESettings.GetExceptMsg             : UnicodeString;  begin result :=                GetPropStr  ('ExceptMsg'        )  end;
function TIMESettings.GetFrozenMsg             : UnicodeString;  begin result :=                GetPropStr  ('FrozenMsg'        )  end;
function TIMESettings.GetBitFaultMsg           : UnicodeString;  begin result :=                GetPropStr  ('BitFaultMsg'      )  end;
function TIMESettings.GetSendBtnCaption        : UnicodeString;  begin result :=                GetPropStr  ('SendBtnTxt'       )  end;
function TIMESettings.GetSaveBtnCaption        : UnicodeString;  begin result :=                GetPropStr  ('SaveBtnTxt'       )  end;
function TIMESettings.GetPrintBtnCaption       : UnicodeString;  begin result :=                GetPropStr  ('PrintBtnTxt'      )  end;
function TIMESettings.GetShowBtnCaption        : UnicodeString;  begin result :=                GetPropStr  ('ShowBtnTxt'       )  end;
function TIMESettings.GetContinueBtnCaption    : UnicodeString;  begin result :=                GetPropStr  ('ContinueBtnTxt'   )  end;
function TIMESettings.GetRestartBtnCaption     : UnicodeString;  begin result :=                GetPropStr  ('RestartBtnTxt'    )  end;
function TIMESettings.GetCloseBtnCaption       : UnicodeString;  begin result :=                GetPropStr  ('CloseBtnTxt'      )  end;
function TIMESettings.GetOkBtnCaption          : UnicodeString;  begin result :=                GetPropStr  ('OkBtnTxt'         )  end;
function TIMESettings.GetDetailsBtnCaption     : UnicodeString;  begin result :=                GetPropStr  ('DetailsBtnTxt'    )  end;
function TIMESettings.GetPleaseWaitTitle       : UnicodeString;  begin result :=                GetPropStr  ('PlWaitTitle'      )  end;
function TIMESettings.GetPleaseWaitText        : UnicodeString;  begin result :=                GetPropStr  ('PlWaitText'       )  end;
function TIMESettings.GetBugTrackerTitle       : UnicodeString;  begin result :=                GetPropStr  ('BugTrTitle'       )  end;
function TIMESettings.GetBugTrackerDescription : UnicodeString;  begin result :=                GetPropStr  ('BugTrDescr'       )  end;
function TIMESettings.GetMailSubject           : UnicodeString;  begin result :=                GetPropStr  ('MailSubj'         )  end;
function TIMESettings.GetMailBody              : UnicodeString;  begin result :=                GetPropStr  ('MailBody'         )  end;
function TIMESettings.GetSendBoxTitle          : UnicodeString;  begin result :=                GetPropStr  ('SendBoxTitle'     )  end;
function TIMESettings.GetPrepareAttachMSg      : UnicodeString;  begin result :=                GetPropStr  ('PrepAttMsg'       )  end;
function TIMESettings.GetMxLookupMsg           : UnicodeString;  begin result :=                GetPropStr  ('MxLookMsg'        )  end;
function TIMESettings.GetConnectMsg            : UnicodeString;  begin result :=                GetPropStr  ('ConnMsg'          )  end;
function TIMESettings.GetSendMailMsg           : UnicodeString;  begin result :=                GetPropStr  ('SendMailMsg'      )  end;
function TIMESettings.GetFieldsMsg             : UnicodeString;  begin result :=                GetPropStr  ('FieldMsg'         )  end;
function TIMESettings.GetSendAttachMsg         : UnicodeString;  begin result :=                GetPropStr  ('SendAttMsg'       )  end;
function TIMESettings.GetSendFinalizeMsg       : UnicodeString;  begin result :=                GetPropStr  ('SendFinalMsg'     )  end;
function TIMESettings.GetSendFailureMsg        : UnicodeString;  begin result :=                GetPropStr  ('SendFailMsg'      )  end;

function TIMESettings.GetBugReportFile : UnicodeString;
begin
  result := GetPropStr('BugRepFile');
end;

function TIMESettings.GetAdditionalAttachments : IMEAttachments;
var s1, s2 : UnicodeString;
    i1     : integer;
    mea    : TIMEAttachments;
begin
  if FAddAttachs = nil then begin
    mea := TIMEAttachments.Create;
    FAddAttachs := mea;
    s1 := GetPropStr('AddAttachs');
    for i1 := 1 to SubStrCountW(s1) do begin
      s2 := SubStrW(s1, i1);
      FAddAttachs.Add(SubStrW(s2, 1, '>'), SubStrW(s2, 2, '>'), SubStrW(s2, 3, '>'), SubStrW(s2, 4, '>'));
    end;
    mea.FParent := self;
  end;
  result := FAddAttachs;
end;

function TIMESettings.GetAdditionalFields : IMEFields;
var s1, s2 : UnicodeString;
    i1     : integer;
    mef    : TIMEFields;
begin
  if FAddFields = nil then begin
    mef := TIMEFields.Create;
    mef.AcceptData;
    FAddFields := mef;
    s1 := GetPropStr('AddFields');
    for i1 := 1 to SubStrCountW(s1) do begin
      s2 := SubStrW(s1, i1);
      FAddFields[SubStrW(s2, 1, '=')] := SubStrW(s2, 2, '=');
    end;
    mef.FMesParent := self;
  end;
  result := FAddFields;
end;

function TIMESettings.GetPluginEnabled(const plugin: UnicodeString) : boolean;
begin
  result := SubTextExistsW(GetPropStr('Plugins'), plugin);
end;

procedure TIMESettings.SetPluginEnabled(const plugin: UnicodeString; value: boolean);
var s1 : UnicodeString;
begin
  s1 := GetPropStr('Plugins');
  if SubTextExistsW(s1, plugin) <> value then
    if value then begin
      if s1 = '' then
           SetPropStr('Plugins', plugin)
      else SetPropStr('Plugins', s1 + '|' + plugin);
    end else begin
      s1 := '|' + s1 + '|';
      ReplaceTextW(s1, '|' + plugin + '|', '|', true);
      Delete(s1, Length(s1), 1);
      Delete(s1, 1, 1);
      SetPropStr('Plugins', s1);
    end;
end;

procedure TIMESettings.SetWindowsLogo            (      value: boolean       ); begin  SetPropBool ('WindowsLogo',                    value ) end;
procedure TIMESettings.SetAutoSave               (      value: boolean       ); begin  SetPropBool ('AutoSave',                       value ) end;
procedure TIMESettings.SetAutoSaveIfNotSent      (      value: boolean       ); begin  SetPropBool ('AutoSaveIfNotSent',              value ) end;
procedure TIMESettings.SetAutoSend               (      value: boolean       ); begin  SetPropBool ('AutoSend',                       value ) end;
procedure TIMESettings.SetAutoSendPrgrBox        (      value: boolean       ); begin  SetPropBool ('AutoSendBox',                    value ) end;
procedure TIMESettings.SetAutoClipboard          (      value: boolean       ); begin  SetPropBool ('AutoClip',                       value ) end;
procedure TIMESettings.SetSuspendThreads         (      value: boolean       ); begin  SetPropBool ('PauseThreads',                   value ) end;
procedure TIMESettings.SetShowPleaseWaitBox      (      value: boolean       ); begin  SetPropBool ('PlWaitBox',                      value ) end;
procedure TIMESettings.SetAutoContinue           (      value: boolean       ); begin  SetPropBool ('AutoContinue',                   value ) end;
procedure TIMESettings.SetAutoRestart            (      value: dword         ); begin  SetPropDw   ('AutoRestart',                    value ) end;
procedure TIMESettings.SetAutoClose              (      value: dword         ); begin  SetPropDw   ('AutoClose',                      value ) end;
procedure TIMESettings.SetAutoDelay              (      value: dword         ); begin  SetPropDw   ('AutoDelay',                      value ) end;
procedure TIMESettings.SetFilter1Classes         (const value: UnicodeString ); begin  SetPropStr  ('F1Classes',                      value ) end;
procedure TIMESettings.SetFilter2Classes         (const value: UnicodeString ); begin  SetPropStr  ('F2Classes',                      value ) end;
procedure TIMESettings.SetFilter1NoBugReport     (      value: boolean       ); begin  SetPropBool ('F1NoBugRep',                     value ) end;
procedure TIMESettings.SetFilter2NoBugReport     (      value: boolean       ); begin  SetPropBool ('F2NoBugRep',                     value ) end;
procedure TIMESettings.SetGeneralNoBugReport     (      value: boolean       ); begin  SetPropBool ('GnNoBugRep',                     value ) end;
procedure TIMESettings.SetFilter1NoScreenShot    (      value: boolean       ); begin  SetPropBool ('F1NoScrShot',                    value ) end;
procedure TIMESettings.SetFilter2NoScreenShot    (      value: boolean       ); begin  SetPropBool ('F2NoScrShot',                    value ) end;
procedure TIMESettings.SetGeneralNoScreenShot    (      value: boolean       ); begin  SetPropBool ('GnNoScrShot',                    value ) end;
procedure TIMESettings.SetFilter1NoSuspend       (      value: boolean       ); begin  SetPropBool ('F1NoSuspend',                    value ) end;
procedure TIMESettings.SetFilter2NoSuspend       (      value: boolean       ); begin  SetPropBool ('F2NoSuspend',                    value ) end;
procedure TIMESettings.SetGeneralNoSuspend       (      value: boolean       ); begin  SetPropBool ('GnNoSuspend',                    value ) end;
procedure TIMESettings.SetFilter1NoHandlers      (      value: boolean       ); begin  SetPropBool ('F1NoHandlers',                   value ) end;
procedure TIMESettings.SetFilter2NoHandlers      (      value: boolean       ); begin  SetPropBool ('F2NoHandlers',                   value ) end;
procedure TIMESettings.SetGeneralNoHandlers      (      value: boolean       ); begin  SetPropBool ('GnNoHandlers',                   value ) end;
procedure TIMESettings.SetFilter1ShowSetting     (      value: TMEShowSetting); begin  SetPropDw   ('F1ShowCfg',                dword(value)) end;
procedure TIMESettings.SetFilter2ShowSetting     (      value: TMEShowSetting); begin  SetPropDw   ('F2ShowCfg',                dword(value)) end;
procedure TIMESettings.SetGeneralShowSetting     (      value: TMEShowSetting); begin  SetPropDw   ('GnShowCfg',                dword(value)) end;
procedure TIMESettings.SetFilter1Assistant       (const value: UnicodeString ); begin  SetPropStr  ('F1Assis',                        value ) end;
procedure TIMESettings.SetFilter2Assistant       (const value: UnicodeString ); begin  SetPropStr  ('F2Assis',                        value ) end;
procedure TIMESettings.SetGeneralAssistant       (const value: UnicodeString ); begin  SetPropStr  ('GnAssis',                        value ) end;
procedure TIMESettings.SetSendBtnVisible         (      value: boolean       ); begin  SetPropBool ('SendBtnVis',                     value ) end;
procedure TIMESettings.SetSaveBtnVisible         (      value: boolean       ); begin  SetPropBool ('SaveBtnVis',                     value ) end;
procedure TIMESettings.SetPrintBtnVisible        (      value: boolean       ); begin  SetPropBool ('PrintBtnVis',                    value ) end;
procedure TIMESettings.SetShowBtnVisible         (      value: boolean       ); begin  SetPropBool ('ShowBtnVis',                     value ) end;
procedure TIMESettings.SetContinueBtnVisible     (      value: boolean       ); begin  SetPropBool ('ContinueBtnVis',                 value ) end;
procedure TIMESettings.SetRestartBtnVisible      (      value: boolean       ); begin  SetPropBool ('RestartBtnVis',                  value ) end;
procedure TIMESettings.SetCloseBtnVisible        (      value: boolean       ); begin  SetPropBool ('CloseBtnVis',                    value ) end;
procedure TIMESettings.SetFocusedButton          (      value: TMEButton     ); begin  SetPropDw   ('FocusedBtn',               dword(value)) end;
procedure TIMESettings.SetSendAssistant          (const value: UnicodeString ); begin  SetPropStr  ('SendAssis',                      value ) end;
procedure TIMESettings.SetSaveAssistant          (const value: UnicodeString ); begin  SetPropStr  ('SaveAssis',                      value ) end;
procedure TIMESettings.SetPrintAssistant         (const value: UnicodeString ); begin  SetPropStr  ('PrintAssis',                     value ) end;
procedure TIMESettings.SetAutoShowBugReport      (      value: boolean       ); begin  SetPropBool ('AutoShowBugRep',                 value ) end;
procedure TIMESettings.SetNoOwnerDrawButtons     (      value: boolean       ); begin  SetPropBool ('UglyBtns',                       value ) end;
procedure TIMESettings.SetSendInBackground       (      value: boolean       ); begin  SetPropBool ('SendInBackgr',                   value ) end;
procedure TIMESettings.SetMailAddr               (const value: UnicodeString ); begin  SetPropStr  ('MailAddr',                       value ) end;
procedure TIMESettings.SetUploadToFogBugz        (      value: boolean       ); begin  SetPropBool ('FogBugz',                        value ) end;
procedure TIMESettings.SetUploadToBugZilla       (      value: boolean       ); begin  SetPropBool ('BugZilla',                       value ) end;
procedure TIMESettings.SetUploadToMantis         (      value: boolean       ); begin  SetPropBool ('Mantis',                         value ) end;
procedure TIMESettings.SetUploadToCustomScript   (      value: boolean       ); begin  SetPropBool ('UploadViaHttp',                  value ) end;
procedure TIMESettings.SetHttpServer             (const value: AnsiString    ); begin  SetPropStr  ('HttpServer',       UnicodeString(value)) end;
procedure TIMESettings.SetHttpSsl                (      value: boolean       ); begin  SetPropBool ('HttpSsl',                        value ) end;
procedure TIMESettings.SetHttpPort               (      value: dword         ); begin  SetPropDw   ('HttpPort',                       value ) end;
procedure TIMESettings.SetHttpAccount            (const value: UnicodeString ); begin  SetPropStr  ('HttpAccount',                    value ) end;
procedure TIMESettings.SetHttpPassword           (const value: UnicodeString ); begin  SetPropStr  ('HttpPassword',                   value ) end;
procedure TIMESettings.SetBugTrackerAccount      (const value: UnicodeString ); begin  SetPropStr  ('BugTrAccount',                   value ) end;
procedure TIMESettings.SetBugTrackerPassword     (const value: UnicodeString ); begin  SetPropStr  ('BugTrPassword',                  value ) end;
procedure TIMESettings.SetBugTrackerProject      (const value: UnicodeString ); begin  SetPropStr  ('BugTrProject',                   value ) end;
procedure TIMESettings.SetBugTrackerArea         (const value: UnicodeString ); begin  SetPropStr  ('BugTrArea',                      value ) end;
procedure TIMESettings.SetBugTrackerAssignTo     (const value: UnicodeString ); begin  SetPropStr  ('BugTrAssignTo',                  value ) end;
procedure TIMESettings.SetMailAsSmtpServer       (      value: boolean       ); begin  SetPropBool ('MailAsSmtpServer',               value ) end;
procedure TIMESettings.SetMailAsSmtpClient       (      value: boolean       ); begin  SetPropBool ('MailAsSmtpClient',               value ) end;
procedure TIMESettings.SetSmtpServer             (const value: AnsiString    ); begin  SetPropStr  ('SmtpServer',       UnicodeString(value)) end;
procedure TIMESettings.SetSmtpSsl                (      value: boolean       ); begin  SetPropBool ('SmtpSsl',                        value ) end;
procedure TIMESettings.SetSmtpTls                (      value: boolean       ); begin  SetPropBool ('SmtpTls',                        value ) end;
procedure TIMESettings.SetSmtpPort               (      value: dword         ); begin  SetPropDw   ('SmtpPort',                       value ) end;
procedure TIMESettings.SetSmtpAccount            (const value: UnicodeString ); begin  SetPropStr  ('SmtpAccount',                    value ) end;
procedure TIMESettings.SetSmtpPassword           (const value: UnicodeString ); begin  SetPropStr  ('SmtpPassword',                   value ) end;
procedure TIMESettings.SetMailViaMapi            (      value: boolean       ); begin  SetPropBool ('MailViaMapi',                    value ) end;
procedure TIMESettings.SetMailViaMailto          (      value: boolean       ); begin  SetPropBool ('MailViaMailto',                  value ) end;
procedure TIMESettings.SetAttachBugReport        (      value: boolean       ); begin  SetPropBool ('AttachBugRep',                   value ) end;
procedure TIMESettings.SetAttachBugReportFile    (      value: boolean       ); begin  SetPropBool ('AttachBugRepFile',               value ) end;
procedure TIMESettings.SetDeleteBugReportFile    (      value: boolean       ); begin  SetPropBool ('DelBugRepFile',                  value ) end;
procedure TIMESettings.SetBugReportSendAs        (const value: UnicodeString ); begin  SetPropStr  ('BugRepSendAs',                   value ) end;
procedure TIMESettings.SetBugReportZip           (const value: UnicodeString ); begin  SetPropStr  ('BugRepZip',                      value ) end;
procedure TIMESettings.SetScreenShotDepth        (      value: integer       ); begin  SetPropInt  ('ScrShotDepth',                   value ) end;
procedure TIMESettings.SetScreenShotAppOnly      (      value: boolean       ); begin  SetPropBool ('ScrShotAppOnly',                 value ) end;
procedure TIMESettings.SetScreenShotSendAs       (const value: UnicodeString ); begin  SetPropStr  ('ScrShotSendAs',                  value ) end;
procedure TIMESettings.SetScreenShotZip          (const value: UnicodeString ); begin  SetPropStr  ('ScrShotZip',                     value ) end;
procedure TIMESettings.SetMailFrom               (const value: UnicodeString ); begin  SetPropStr  ('MailFrom',                       value ) end;
procedure TIMESettings.SetBugReportFile          (const value: UnicodeString ); begin  SetPropStr  ('BugRepFile',                     value ) end;
procedure TIMESettings.SetAppendBugReports       (      value: boolean       ); begin  SetPropBool ('AppendBugReps',                  value ) end;
procedure TIMESettings.SetBugReportFileSize      (      value: dword         ); begin  SetPropDw   ('BugRepFileSize',                 value ) end;
procedure TIMESettings.SetNoDupExcepts           (      value: boolean       ); begin  SetPropBool ('NoDupExcepts',                   value ) end;
procedure TIMESettings.SetNoDupFreezes           (      value: boolean       ); begin  SetPropBool ('NoDupFreezes',                   value ) end;
procedure TIMESettings.SetDupExceptDef           (      value: TMEDupDef     ); begin  SetPropDw   ('DupExceptDef',             dword(value)) end;
procedure TIMESettings.SetDupFreezeDef           (      value: TMEDupDef     ); begin  SetPropDw   ('DupFreezeDef',             dword(value)) end;
procedure TIMESettings.SetListThreads            (      value: boolean       ); begin  SetPropBool ('ListThreads',                    value ) end;
procedure TIMESettings.SetShowCpuRegisters       (      value: boolean       ); begin  SetPropBool ('CpuRegs',                        value ) end;
procedure TIMESettings.SetShowStackDump          (      value: boolean       ); begin  SetPropBool ('StackDump',                      value ) end;
procedure TIMESettings.SetShowDisAsm             (      value: boolean       ); begin  SetPropBool ('ShowDisAsm',                     value ) end;
procedure TIMESettings.SetHideUglyItems          (      value: boolean       ); begin  SetPropBool ('HideUglyItems',                  value ) end;
procedure TIMESettings.SetShowRelativeAddrs      (      value: boolean       ); begin  SetPropBool ('ShowRelAddrs',                   value ) end;
procedure TIMESettings.SetShowRelativeLines      (      value: boolean       ); begin  SetPropBool ('ShowRelLines',                   value ) end;
procedure TIMESettings.SetFormatDisassembly      (      value: boolean       ); begin  SetPropBool ('FormatDisAsm',                   value ) end;
procedure TIMESettings.SetLimitDisassembly       (      value: integer       ); begin  SetPropInt  ('LimitDisAsm',                    value ) end;
procedure TIMESettings.SetTitleBar               (const value: UnicodeString ); begin  SetPropStr  ('TitleBar',                       value ) end;
procedure TIMESettings.SetExceptMsg              (const value: UnicodeString ); begin  SetPropStr  ('ExceptMsg',                      value ) end;
procedure TIMESettings.SetFrozenMsg              (const value: UnicodeString ); begin  SetPropStr  ('FrozenMsg',                      value ) end;
procedure TIMESettings.SetBitFaultMsg            (const value: UnicodeString ); begin  SetPropStr  ('BitFaultMsg',                    value ) end;
procedure TIMESettings.SetSendBtnCaption         (const value: UnicodeString ); begin  SetPropStr  ('SendBtnTxt',                     value ) end;
procedure TIMESettings.SetSaveBtnCaption         (const value: UnicodeString ); begin  SetPropStr  ('SaveBtnTxt',                     value ) end;
procedure TIMESettings.SetPrintBtnCaption        (const value: UnicodeString ); begin  SetPropStr  ('PrintBtnTxt',                    value ) end;
procedure TIMESettings.SetShowBtnCaption         (const value: UnicodeString ); begin  SetPropStr  ('ShowBtnTxt',                     value ) end;
procedure TIMESettings.SetContinueBtnCaption     (const value: UnicodeString ); begin  SetPropStr  ('ContinueBtnTxt',                 value ) end;
procedure TIMESettings.SetRestartBtnCaption      (const value: UnicodeString ); begin  SetPropStr  ('RestartBtnTxt',                  value ) end;
procedure TIMESettings.SetCloseBtnCaption        (const value: UnicodeString ); begin  SetPropStr  ('CloseBtnTxt',                    value ) end;
procedure TIMESettings.SetOkBtnCaption           (const value: UnicodeString ); begin  SetPropStr  ('OkBtnTxt',                       value ) end;
procedure TIMESettings.SetDetailsBtnCaption      (const value: UnicodeString ); begin  SetPropStr  ('DetailsBtnTxt',                  value ) end;
procedure TIMESettings.SetPleaseWaitTitle        (const value: UnicodeString ); begin  SetPropStr  ('PlWaitTitle',                    value ) end;
procedure TIMESettings.SetPleaseWaitText         (const value: UnicodeString ); begin  SetPropStr  ('PlWaitText',                     value ) end;
procedure TIMESettings.SetBugTrackerTitle        (const value: UnicodeString ); begin  SetPropStr  ('BugTrTitle',                     value ) end;
procedure TIMESettings.SetBugTrackerDescription  (const value: UnicodeString ); begin  SetPropStr  ('BugTrDescr',                     value ) end;
procedure TIMESettings.SetMailSubject            (const value: UnicodeString ); begin  SetPropStr  ('MailSubj',                       value ) end;
procedure TIMESettings.SetMailBody               (const value: UnicodeString ); begin  SetPropStr  ('MailBody',                       value ) end;
procedure TIMESettings.SetSendBoxTitle           (const value: UnicodeString ); begin  SetPropStr  ('SendBoxTitle',                   value ) end;
procedure TIMESettings.SetPrepareAttachMsg       (const value: UnicodeString ); begin  SetPropStr  ('PrepAttMsg',                     value ) end;
procedure TIMESettings.SetMxLookupMsg            (const value: UnicodeString ); begin  SetPropStr  ('MxLookMsg',                      value ) end;
procedure TIMESettings.SetConnectMsg             (const value: UnicodeString ); begin  SetPropStr  ('ConnMsg',                        value ) end;
procedure TIMESettings.SetSendMailMsg            (const value: UnicodeString ); begin  SetPropStr  ('SendMailMsg',                    value ) end;
procedure TIMESettings.SetFieldsMsg              (const value: UnicodeString ); begin  SetPropStr  ('FieldMsg',                       value ) end;
procedure TIMESettings.SetSendAttachMsg          (const value: UnicodeString ); begin  SetPropStr  ('SendAttMsg',                     value ) end;
procedure TIMESettings.SetSendFinalizeMsg        (const value: UnicodeString ); begin  SetPropStr  ('SendFinalMsg',                   value ) end;
procedure TIMESettings.SetSendFailureMsg         (const value: UnicodeString ); begin  SetPropStr  ('SendFailMsg',                    value ) end;

function TIMESettings.GetAssistant(const name: UnicodeString) : INVAssistant;
var s1    : UnicodeString;
    i1    : integer;
    forms : TDAUnicodeString;
begin
  result := nil;
  i1 := 1;
  repeat
    s1 := GetPropStr('Assistant' + IntToStrExA(i1));
    inc(i1);
  until (s1 = '') or IsTextEqualW(SubStrW(s1, 1), name);
  if s1 <> '' then begin
    if ( ( (self is TIMEException) and (not TIMEException(Self).FCreateScreenShot) ) or
         ( (self is TIMESettings ) and (GetScreenShotDepth = 0                   ) )    ) and
       SubTextExistsW(s1, 'ScrShotForm') then begin
      // auto hide screen shot form, if screen shotting is disabled
      s1 := '|' +  s1 + '|';
      ReplaceTextW(s1, '|ScrShotForm|', '|');
      FormatSubStrsW(s1);
    end;
    SetLength(forms, SubStrCountW(s1) - 2);
    for i1 := 0 to high(forms) do
      forms[i1] := SubStrW(s1, i1 + 3);
    if self is TIMEException then
         result := LoadAssistant(FModule, SubStrW(s1, 2), forms, IMEException(TIMEException(Self)))
    else result := LoadAssistant(FModule, SubStrW(s1, 2), forms, nil);
  end;
  if result <> nil then
    ReadFormCache(result);
end;

function TIMESettings.FindProp(const name: AnsiString; allowDefault, write: boolean; createTyp: TPropertyType) : TPMEProperty;
var i1 : integer;
begin
  if FSettings <> nil then begin
    i1 := FindMEProperty(FSettings.propCount, FSettings.props, name);
    if (i1 = -1) and write then
      i1 := AddMEProperty(FSettings.propCap, FSettings.propCount, FSettings.props, PAnsiChar(name), length(name), createTyp);
  end else
    i1 := -1;
  if i1 = -1 then begin
    if allowDefault then
      i1 := FindMEProperty(Length(CMEProperties), @CMEProperties, name);
    if i1 = -1 then
      result := nil
    else
      result := @CMEProperties[i1];
  end else
    result := @FSettings.props[i1];
end;

function TIMESettings.GetPropBool(const name: AnsiString) : boolean;
var b1   : boolean;
    prop : TPMEProperty;
begin
  b1 := (mySettings = nil) or (mySettings.Module = FModule);
  prop := FindProp(name, b1, false, ptBoolean);
  if prop <> nil then
    result := prop.vBool
  else
    if b1 then
      result := false
    else
      result := (mySettings as IMESettingsEx).GetPropBool(name);
end;

function TIMESettings.GetPropInt(const name: AnsiString) : integer;
var b1   : boolean;
    prop : TPMEProperty;
begin
  b1 := (mySettings = nil) or (mySettings.Module = FModule);
  prop := FindProp(name, b1, false, ptBoolean);
  if prop <> nil then
    result := prop.vInt
  else
    if b1 then
      result := 0
    else
      result := (mySettings as IMESettingsEx).GetPropInt(name);
end;

function TIMESettings.GetPropStr(const name: AnsiString) : UnicodeString;
var b1   : boolean;
    prop : TPMEProperty;
    s1   : UnicodeString;
begin
  b1 := (mySettings = nil) or (mySettings.Module = FModule);
  prop := FindProp(name, b1, false, ptBoolean);
  if prop <> nil then begin
    if (NativeUInt(prop) >= NativeUInt(@CMEProperties)) and
       (NativeUInt(prop) <  NativeUInt(@CMEProperties) + sizeOf(CMEProperties)) then
      result := UnicodeString(AnsiString(prop.vStr))
    else
      result := UnpackUnicodeString(prop.vStr);
  end else
    if b1 then
      result := ''
    else
      result := (mySettings as IMESettingsEx).GetPropStr(name);
  if name <> 'FrozenMsg' then
    if self is TIMEException then begin
      if TIMEException(self).FBugReportSections <> nil then
        s1 := TIMEException(self).FBugReportSections['Error Details']
      else
        s1 := '%errorDetails%';
      ExpandVars(FModule, result, TIMEException(self).GetExceptClass, TIMEException(self).GetExceptMessage, '%bugReport%', s1);
    end else
      ExpandVars(FModule, result, '%exceptClass%', '%exceptMsg%', '%bugReport%', '%errorDetails%');
end;

function TIMESettings.GetPropDw(const name: AnsiString) : dword;
begin
  result := dword(GetPropInt(name));
end;

function TIMESettings.SetPropBool(const name: AnsiString; value: boolean) : boolean;
var prop : TPMEProperty;
begin
  if FValid then begin
    prop := FindProp(name, false, true, ptBoolean);
    result := (prop <> nil) and (prop.typ = ptBoolean);
    if result then
      prop.vBool := value;
  end else
    result := false;
end;

function TIMESettings.SetPropInt(const name: AnsiString; value: integer) : boolean;
var prop : TPMEProperty;
begin
  if FValid then begin
    prop := FindProp(name, false, true, ptInteger);
    result := (prop <> nil) and (prop.typ = ptInteger);
    if result then
      prop.vInt := value;
  end else
    result := false;
end;

function TIMESettings.SetPropStr(const name: AnsiString; const value: UnicodeString) : boolean;
var prop : TPMEProperty;
begin
  if FValid then begin
    prop := FindProp(name, false, true, ptString);
    result := (prop <> nil) and (prop.typ = ptString);
    if result then begin
      if prop.vStr <> nil then begin
        LocalFree(HLOCAL(prop.vStr));
        prop.vStr := nil;
      end;
      if value <> '' then
        prop^.vStr := PackUnicodeString(value);
    end;
  end else
    result := false;
end;

function TIMESettings.SetPropDw(const name: AnsiString; value: dword) : boolean;
begin
  result := SetPropInt(name, integer(value));
end;

procedure TIMESettings.Reload;
begin
  RefreshProps(FModule, FSettings);
end;

procedure TIMESettings.FillFormCache(const assistant: INVAssistant);
var i1, i2 : integer;
    edit   : INVEdit;
    check  : INVCheckBox;
begin
  if FFormCache = nil then begin
    FFormCache := TIMEFields.Create;
    (FFormCache as IMEFieldsEx).AcceptData;
  end;
  for i1 := 0 to assistant.FormCount - 1 do
    with assistant.Forms[i1] do
      if ModalResult = nvmOk then
        for i2 := 0 to ItemCount - 1 do
          if Items[i2].QueryInterface(INVEdit, edit) = 0 then
            FFormCache[edit.Name] := edit.Text
          else
            if Items[i2].QueryInterface(INVCheckBox, check) = 0 then
              FFormCache[check.Name] := booleanToCharW(check.Checked);
end;

procedure TIMESettings.ReadFormCache(const assistant: INVAssistant);
var i1, i2 : integer;
    edit   : INVEdit;
    check  : INVCheckBox;
    b1, b2 : boolean;
begin
  if FFormCache <> nil then
    for i1 := 0 to assistant.FormCount - 1 do
      with assistant.Forms[i1] do begin
        b1 := false;
        b2 := true;
        for i2 := 0 to ItemCount - 1 do
          if Items[i2].QueryInterface(INVEdit, edit) = 0 then begin
            if FFormCache.FindItem(edit.Name) <> -1 then begin
              b1 := true;
              edit.Text := FFormCache[edit.Name];
            end else
              b2 := false;
          end else
            if Items[i2].QueryInterface(INVCheckBox, check) = 0 then
              if FFormCache.FindItem(check.Name) <> -1 then begin
                b1 := true;
                check.Checked := FFormCache[check.Name] = '+';
              end else
                b2 := false;
        if b1 and b2 and ContinueButton.Enabled then
          ActiveControl := ContinueButton.Name;
      end;
end;

function TIMESettings.GetSelf : TIMESettings;
begin
  result := self;
end;

constructor TIMESettings.Create(module: HMODULE; init: boolean);
var c1 : dword;
begin
  inherited Create;
  HideLeak(Self);
  if init then begin
    FSettings := ReferenceMeSettingsModule(module);
    FValid := FSettings <> nil;
    if FValid then begin
      FModule := module;
      c1 := GetPropDw('VersionVar');
      if c1 <> 0 then
        try
          FVersionVar := UnicodeString(AnsiString(PAnsiChar(TPPointer(module + c1)^)));
        except end;
    end;
  end;
end;

destructor TIMESettings.Destroy;
begin
  if FAddAttachs <> nil then
    (FAddAttachs as IMEAttachmentsEx).ClearParent;
  if FAddFields <> nil then
    (FAddFields as IMEFieldsEx).ClearMesParent;
  if FSettings <> nil then
    DereferenceMeSettingsModule(FSettings);
  inherited;
end;

function FindMeSettings : IMEModuleSettings;
var mbi    : TMemoryBasicInformation;
    mes    : IMEModuleSettings;
    p1, p2 : pointer;
    c1     : HMODULE;
    arrCh  : array [0..4] of AnsiChar;
begin
  result := nil;
  if GetMeSettingsRes(HInstance) <> 0 then
    result := TIMESettings.Create(HInstance, true);
  if (result = nil) or (not result.LinkInSettings) then begin
    c1 := GetModuleHandle('madExceptIde_.bpl');
    if (c1 <> 0) and (GetMeSettingsRes(c1) <> 0) then
      result := TIMESettings.Create(c1, true);
  end;
  p1 := nil;
  p2 := nil;
  while ((result = nil) or (not result.LinkInSettings)) and (VirtualQuery(p1, mbi, sizeOf(mbi)) = sizeOf(mbi)) do begin
    if (mbi.State = MEM_COMMIT) and
       (mbi.Protect <> PAGE_NOACCESS) and
       (mbi.AllocationBase <> p2) and
       (mbi.AllocationBase = mbi.BaseAddress) and
       (GetModuleFileNameA(HMODULE(mbi.AllocationBase), arrCh, 4) > 0) and
       (GetMeSettingsRes(HMODULE(mbi.AllocationBase)) <> 0) then begin
      mes := TIMESettings.Create(HMODULE(mbi.AllocationBase), true);
      if (result = nil) or mes.LinkInSettings then
        result := mes;
    end;
    p2 := mbi.AllocationBase;
    NativeUInt(p1) := NativeUInt(p1) + mbi.RegionSize;
  end;
end;

function MESettings(module: HMODULE) : IMEModuleSettings;
var mes : IMEModuleSettings;
begin
  if module = 0 then
    module := GetModuleHandle(nil);
  result := TIMESettings.Create(module, true);
  if (      result.IsValid  and (not result.LinkInSettings)) or          // -> madExcept enabled, but no own settings
     ( (not result.IsValid) and                    AmMeBpl ) then begin  // -> this is a bpl containing madExcept.pas
    mes := FindMeSettings;
    if (mes <> nil) and mes.IsValid and mes.LinkInSettings then
      result := mes;
  end;
end;

function MESettings(addr: pointer) : IMEModuleSettings;
var mbi   : TMemoryBasicInformation;
    mes   : IMEModuleSettings;
    arrCh : array [0..4] of AnsiChar;
begin
  result := nil;
  if (VirtualQuery(addr, mbi, sizeOf(mbi)) = sizeOf(mbi)) and
     (mbi.State = MEM_COMMIT) and
     (mbi.Protect <> PAGE_NOACCESS) and
     (mbi.AllocationBase <> nil) and
     (HMODULE(mbi.AllocationBase) <> HInstance) and
     (GetModuleFileNameA(HMODULE(mbi.AllocationBase), arrCh, 4) > 0) and
     (GetMeSettingsRes(HMODULE(mbi.AllocationBase)) <> 0) then
    result := TIMESettings.Create(HMODULE(mbi.AllocationBase), true);
  if (result = nil) or (result.IsValid and (not result.LinkInSettings)) then begin
    mes := FindMeSettings;
    if (result = nil) or (mes.IsValid and mes.LinkInSettings) then
      result := mes;
  end;
  if result = nil then
    result := TIMESettings.Create(HInstance, true);
end;

{$ifdef xe2}

  function MESettings : IMEModuleSettings;
  begin
    result := MESettings(ReturnAddress);
  end;

{$else}

  {$W+}

  function MESettings : IMEModuleSettings;
  var ebp_ : dword;
  begin
    asm
      mov ebp_, ebp
    end;
    result := MESettings(TPPointer(ebp_ + 4)^);
  end;

  function MESettingsEx(level: integer) : IMEModuleSettings;
  var ebp_ : dword;
      i1   : integer;
  begin
    asm
      mov ebp_, ebp
    end;
    for i1 := 1 to level do
      ebp_ := TPNativeUInt(ebp_)^;
    result := MESettings(TPPointer(ebp_ + 4)^);
  end;

  {$W-}

{$endif}

// ***************************************************************
// fields class implementation

procedure TIMEFields.Lock;
begin
  if FExcParent <> nil then
    FExcParent.BeginUpdate;
  EnterCriticalSection(FSection);
end;

procedure TIMEFields.Unlock;
begin
  LeaveCriticalSection(FSection);
  if FExcParent <> nil then
    FExcParent.EndUpdate;
end;

function TIMEFields.GetItemCount : integer;
begin
  result := FItemCount;
end;

function TIMEFields.GetItem(index: integer) : UnicodeString;
begin
  Lock;
  try
    if (index >= 0) and (index < FItemCount) then
         result := FItems[index].item
    else result := '';
  finally Unlock end;
end;

procedure TIMEFields.SetItem(index: integer; const value: UnicodeString);
begin
  Lock;
  try
    if (index >= 0) and (index < FItemCount) and (FItems[index].item <> value) then begin
      FItems[index].item := value;
      Modified;
    end;
  finally Unlock end;
end;

function TIMEFields.FindItem(const item: UnicodeString) : integer;
var i1 : integer;
begin
  result := -1;
  Lock;
  try
    for i1 := 0 to FItemCount - 1 do
      if IsTextEqualW(FItems[i1].item, item) then begin
        result := i1;
        break;
      end;
  finally Unlock end;
end;

function TIMEFields.GetContent(const item: UnicodeString) : UnicodeString;
var index : integer;
begin
  result := '';
  Lock;
  try
    index := FindItem(item);
    if index >= 0 then
      result := FItems[index].content;
  finally Unlock end;
end;

procedure TIMEFields.SetContent(const item, value: UnicodeString);
var index : integer;
    s1    : UnicodeString;
begin
  if FAcceptData then begin
    s1 := RetTrimStrW(value);
    if s1 <> '' then begin
      Lock;
      try
        index := FindItem(item);
        if index >= 0 then begin
          if (FItems[index].content <> s1) or (FItems[index].item <> item) then begin
            FItems[index].item    := item;
            FItems[index].content := s1;
            Modified;
          end;
        end else
          if FAddIndex > 0 then
               Insert(FAddIndex,  item, s1)
          else Insert(FItemCount, item, s1);
      finally Unlock end;
    end else
      Delete(item);
  end;
end;

procedure TIMEFields.Add(const item, content: UnicodeString);
begin
  SetContent(item, content);
end;

procedure TIMEFields.Insert(index: integer; const item, content: UnicodeString);
var i1 : integer;
    s1 : UnicodeString;
begin
  s1 := RetTrimStrW(content);
  if (s1 <> '') and FAcceptData then begin
    Lock;
    try
      if index < 0 then
        index := 0
      else
        if index > FItemCount then
          index := FItemCount;
      i1 := FindItem(item);
      if i1 > 0 then begin
        if (i1 = index) and (FItems[i1].content = s1) then
          exit;
        Delete(i1);
        if i1 < index then
          dec(index);
      end;
      if Length(FItems) = FItemCount then
        if FItemCount = 0 then
             SetLength(FItems, 16)
        else SetLength(FItems, FItemCount * 3 div 2);
      for i1 := FItemCount - 1 downto index do
        FItems[i1 + 1] := FItems[i1];
      FItems[index].item    := item;
      FItems[index].content := s1;
      inc(FItemCount);
      if (FAddIndex > 0) and (index <= FAddIndex) then
        inc(FAddIndex);
      Modified;
    finally Unlock end;
  end;
end;

procedure TIMEFields.Delete(index: integer);
var i1 : integer;
begin
  Lock;
  try
    if (index >= 0) and (index < FItemCount) then begin
      for i1 := index to FItemCount - 2 do
        FItems[i1] := FItems[i1 + 1];
      dec(FItemCount);
      if (FAddIndex > 0) and (index < FAddIndex) then
        dec(FAddIndex);
      Modified;
    end;
  finally Unlock end;
end;

procedure TIMEFields.Delete(const item: UnicodeString);
begin
  Delete(FindItem(item));
end;

function TIMEFields.Clone : IMEFields;
var i1 : integer;
begin
  result := TIMEFields.Create;
  (result as IMEFieldsEx).AcceptData;
  Lock;
  try
    for i1 := 0 to FItemCount - 1 do
      result.Add(FItems[i1].item, FItems[i1].content);
  finally Unlock end;
end;

procedure TIMEFields.ClearExcParent;
begin
  FExcParent := nil;
end;

procedure TIMEFields.ClearMesParent;
begin
  FMesParent := nil;
end;

procedure TIMEFields.Modified;
var s1  : UnicodeString;
    i1  : integer;
    mes : TIMESettings;
begin
  if FMesParent <> nil then begin
    s1 := '';
    Lock;
    try
      for i1 := 0 to FItemCount - 1 do
        s1 := s1 + '|' + FItems[i1].item + '=' + FItems[i1].content;
    finally Unlock end;
    System.Delete(s1, 1, 1);
    mes := FMesParent;
    if mes <> nil then
      // not really thread safe, but better bad protection than none
      mes.SetPropStr('AddFields', s1);
  end;
  if FExcParent <> nil then
    FExcParent.SetModified;
end;

procedure TIMEFields.SetAddIndex(addIndex: integer);
begin
  FAddIndex := addIndex;
end;

procedure TIMEFields.AcceptData;
begin
  FAcceptData := true;
end;

constructor TIMEFields.Create;
begin
  inherited;
  InitializeCriticalSection(FSection);
end;

destructor TIMEFields.Destroy;
begin
  DeleteCriticalSection(FSection);
  inherited;
end;

function NewFields : IMEFields;
var fields : TIMEFields;
begin
  fields := TIMEFields.Create;
  fields.AcceptData;
  result := fields;
end;

// ***************************************************************
// attachments class implementation

procedure TIMEAttachments.Lock;
begin
  EnterCriticalSection(FSection);
end;

procedure TIMEAttachments.Unlock;
begin
  LeaveCriticalSection(FSection);
end;

function TIMEAttachments.GetItemCount : integer;
begin
  result := FItemCount;
end;

function TIMEAttachments.GetItem(index: integer;
                                 var originalFile   : UnicodeString;
                                 var sendAsFileName : UnicodeString;
                                 var zipFile        : UnicodeString;
                                 var fieldName      : UnicodeString) : boolean;
begin
  Lock;
  try
    result := (index >= 0) and (index < FItemCount);
    if result then begin
      originalFile   := FItems[index].orgFile;
      sendAsFileName := FItems[index].sendAs;
      zipFile        := FItems[index].zip;
      fieldName      := FItems[index].field;
    end;
  finally Unlock end;
end;

procedure TIMEAttachments.Add(const originalFile   : UnicodeString;
                              const sendAsFileName : UnicodeString = '';
                              const zipFile        : UnicodeString = '';
                              const fieldName      : UnicodeString = '');
var s1, s2 : UnicodeString;
begin
  if originalFile <> '' then begin
    if sendAsFileName <> '' then
      s1 := sendAsFileName
    else
      s1 := ExtractFileNameW(originalFile);
    if fieldName <> '' then
      s2 := fieldName
    else begin
      s2 := s1;
      System.Delete(s2, PosStrW('.', s2, maxInt, 1), maxInt);
    end;
    Lock;
    try
      if Length(FItems) = FItemCount then
        if FItemCount = 0 then
             SetLength(FItems, 16)
        else SetLength(FItems, FItemCount * 3 div 2);
      FItems[FItemCount].orgFile := originalFile;
      FItems[FItemCount].sendAs  := s1;
      FItems[FItemCount].zip     := zipFile;
      FItems[FItemCount].field   := s2;
      inc(FItemCount);
    finally Unlock end;
    Modified;
  end;
end;

function TIMEAttachments.Delete(const originalFile: UnicodeString) : boolean;
var i1, i2 : integer;
begin
  result := false;
  Lock;
  try
    for i1 := 0 to FItemCount - 1 do
      if IsTextEqualW(FItems[i1].orgFile, originalFile) then begin
        for i2 := i1 to FItemCount - 2 do
          FItems[i2] := FItems[i2 + 1];
        Finalize(FItems[FItemCount - 1]);
        dec(FItemCount);
        result := true;
        break;
      end;
  finally Unlock end;
  if result then
    Modified;
end;

procedure TIMEAttachments.Clear;
var b1 : boolean;
begin
  Lock;
  try
    b1 := FItemCount > 0;
    if b1 then begin
      FItems := nil;
      FItemCount := 0;
    end;
  finally Unlock end;
  if b1 then
    Modified;
end;

function TIMEAttachments.Clone : IMEAttachments;
var i1 : integer;
begin
  result := TIMEAttachments.Create;
  Lock;
  try
    for i1 := 0 to FItemCount - 1 do
      result.Add(FItems[i1].orgFile, FItems[i1].sendAs, FItems[i1].field);
  finally Unlock end;
end;

procedure TIMEAttachments.ClearParent;
begin
  FParent := nil;
end;

procedure TIMEAttachments.Modified;
var s1  : UnicodeString;
    i1  : integer;
    mes : TIMESettings;
begin
  if FParent <> nil then begin
    s1 := '';
    Lock;
    try
      for i1 := 0 to FItemCount - 1 do
        s1 := s1 + '|' + FItems[i1].orgFile + '>' + FItems[i1].sendAs + '>' + FItems[i1].zip + '>' + FItems[i1].field;
    finally Unlock end;
    System.Delete(s1, 1, 1);
    mes := FParent;
    if mes <> nil then
      // not really thread safe, but better bad protection than none
      mes.SetPropStr('AddAttachs', s1);
  end;
end;

constructor TIMEAttachments.Create;
begin
  inherited;
  InitializeCriticalSection(FSection);
end;

destructor TIMEAttachments.Destroy;
begin
  DeleteCriticalSection(FSection);
  inherited;
end;

function NewAttachments : IMEAttachments;
begin
  result := TIMEAttachments.Create;
end;

// ***************************************************************
// (mostly) exported madExcept tool functions

function MailAddrCount(var mail: UnicodeString) : integer;
begin
  ReplaceStrW(mail, ';', ',');
  FormatSubStrsW(mail, ',');
  result := SubStrCountW(mail, ',');
end;

function FormatMailAddr(mail: UnicodeString; allowFullName: boolean) : AnsiString;
var i1   : integer;
    name : UnicodeString;
begin
  i1 := PosStrW('<', mail);
  if i1 = 0 then
    result := '<' + AnsiString(mail) + '>'
  else
    if allowFullName then begin
      name := Copy(mail, 1, i1 - 1);
      mail := Copy(mail, i1, maxInt);
      while (name <> '') and (name[Length(name)] = ' ') do
        SetLength(name, Length(name) - 1);
      if (name <> '') and (ForceUtf8 or IsTrueUnicodeString(name)) then
        result := '=?UTF-8?B?' + Encode(EncodeUtf8(name)) + '?= ' + AnsiString(mail)
      else
        result := AnsiString(name + ' ' + mail);
    end else
      result := AnsiString(Copy(mail, i1, maxInt));
end;

function PrepareAttachments(const settings: IMESettings; const attach: IMEAttachments; var files, sendAs, fields: TDAUnicodeString;
                            parentWindow: HWND; hidden, background: boolean) : IProgressAlert;
var zipHis, toZip, zipAs : TDAUnicodeString;
    i1, i2, i3           : integer;
    b1                   : boolean;
    s1, s2, s3, s4       : UnicodeString;
begin
  result := NewProgressAlert(settings.SendBoxTitle, settings.Module, 'MEISEND32');
  result.AddArea(100, settings.PrepareAttachMsg);
  if settings.MailAsSmtpServer or settings.MailAsSmtpClient or settings.UploadToCustomScript or settings.UploadToFogBugz or settings.UploadToBugZilla or settings.UploadToMantis then begin
    if settings.MailAsSmtpServer then
      result.AddArea(100, settings.MxLookupMsg);
    result.AddArea(100, settings.ConnectMsg);
    if settings.MailAsSmtpServer or settings.MailAsSmtpClient then
      result.AddArea(100, settings.SendMailMsg);
    if (attach <> nil) and (attach.ItemCount > 0) then
      result.AddArea(100, settings.SendAttachMsg);
    result.AddArea(100, settings.SendFinalizeMsg);
  end;
  if (not hidden) or settings.AutoSendPrgrBox then begin
    if background then
      parentWindow := 0;
    result.Show(parentWindow, not background);  
  end;
  files  := nil;
  sendAs := nil;
  fields := nil;
  zipHis := nil;
  toZip  := nil;
  zipAs  := nil;
  if attach <> nil then
    for i1 := 0 to attach.ItemCount - 1 do begin
      attach.GetItem(i1, s1, s2, s3, s4);
      s1 := RelativeToAbsolute(s1);
      if ((GetVersion and $80000000 =  0) and (GetFileAttributesW(PWideChar(           s1 )) <> INVALID_FILE_ATTRIBUTES)) or
         ((GetVersion and $80000000 <> 0) and (GetFileAttributesA(PAnsiChar(AnsiString(s1))) <> INVALID_FILE_ATTRIBUTES)) then begin
        b1 := s3 <> '';
        if b1 then begin
          for i2 := 0 to high(zipHis) do
            if IsTextEqualW(zipHis[i2], s3) then begin
              b1 := false;
              break;
            end;
          if b1 then begin
            SetLength(zipHis, Length(zipHis) + 1);
            zipHis[high(zipHis)] := s3;
            toZip := nil;
            zipAs := nil;
            i3 := 0;
            for i2 := i1 to attach.ItemCount - 1 do begin
              attach.GetItem(i2, s1, s2, s3, s4);
              s1 := RelativeToAbsolute(s1);
              if IsTextEqualW(s3, zipHis[high(zipHis)]) then begin
                SetLength(toZip, i3 + 1);
                SetLength(zipAs, i3 + 1);
                toZip[i3] := s1;
                zipAs[i3] := s2;
                inc(i3);
              end;
            end;
            attach.GetItem(i1, s1, s2, s3, s4);
            s1 := GetTempPath;
            if (s1 <> '') and Zip(s1 + s3, toZip, zipAs) then begin
              i2 := Length(files);
              SetLength(files,  i2 + 1);
              SetLength(sendAs, i2 + 1);
              SetLength(fields, i2 + 1);
              files [i2] := s1 + s3;
              sendAs[i2] := s3;
              fields[i2] := s3;
            end;
          end;
        end else begin
          i2 := Length(files);
          SetLength(files,  i2 + 1);
          SetLength(sendAs, i2 + 1);
          SetLength(fields, i2 + 1);
          files [i2] := s1;
          sendAs[i2] := s2;
          fields[i2] := s4;
        end;
      end;
    end;
end;

var PingCount : word = 0;
function Ping(const host: AnsiString) : boolean;
const DEFAULT_TTL       = 30;
      ICMP_ECHO_REPLY   =  0;
      ICMP_ECHO_REQUEST =  8;
      IP_TTLWS1         =  7;
      IP_TTLWS2         =  4;
type
  TIcmpHeader = packed record
    packetType       : byte;
    typeSubCode      : byte;
    checksum         : word;
    uniqueIdentifier : word;
    sequenceNumber   : word;
    dummyData        : array [0..5] of dword;
  end;
  TIpHeader = packed record
    headerLen_Version : byte;
    typeOfService     : byte;
    totalLenInDwords  : word;
    uniqueIdentifier  : word;
    flags             : word;
    timeToLive        : byte;
    protocol          : byte;
    checksum          : word;
    sourceAddress     : longint;
    destAddress       : longint;
    dummyData         : array [0..255] of dword;
  end;

var wsadata : TWSAData;
    sock    : TSocket;
    addr    : TSockAddrIn;
    sendBuf : ^TIcmpHeader;
    recvBuf : ^TIpHeader;
    he      : PHostEnt;
    i1, i2  : integer;
    c1      : dword;
    fds     : TFDSet;
    tv      : TTimeVal;
begin
  result := false;
  if WSAStartup($201, wsadata) = 0 then begin
    sock := socket(AF_INET, SOCK_RAW, IPPROTO_ICMP);
    if sock <> INVALID_SOCKET then begin
      i1 := DEFAULT_TTL;
      i2 := setsockopt(sock, IPPROTO_IP, IP_TTLWS1, @i1, sizeOf(i1));
      if i2 = SOCKET_ERROR then
        // one of my customers reported that the above code fails for him
        // it seems that BCB++ is linking with WinSock2 sometimes instead of with WinSock1
        // and IP_TTL is differently defined in WinSock1 <> WinSock2
        // so if the WinSock1 compatible call fails, we simply try WinSock2, too
        i2 := setsockopt(sock, IPPROTO_IP, IP_TTLWS2, @i1, sizeOf(i1));
      if i2 <> SOCKET_ERROR then begin
        ZeroMemory(@addr, sizeOf(addr));
        i1 := integer(inet_addr(PAnsiChar(host)));
        if i1 <> integer(INADDR_NONE) then begin
          addr.sin_addr.s_addr := i1;
          addr.sin_family      := AF_INET;
        end else begin
          he := gethostbyname(PAnsiChar(host));
          if he <> nil then begin
            addr.sin_addr.s_addr := TPInteger(he^.h_addr_list^)^;
            addr.sin_family      := AF_INET;
          end;
        end;
        if addr.sin_addr.s_addr <> 0 then begin
          New(sendBuf);
          New(recvBuf);
          ZeroMemory(recvBuf, sizeOf(recvBuf^));
          if PingCount = high(word) then
               PingCount := 0
          else inc(PingCount);
          with sendBuf^ do begin
            packetType       := ICMP_ECHO_REQUEST;
            typeSubCode      := 0;
            checksum         := 0;
            uniqueIdentifier := word(GetCurrentProcessId);
            sequenceNumber   := PingCount;
            for i1 := 0 to high(dummyData) do
              dummyData[i1] := $deadbeef;
            c1 := 0;
            for i1 := 1 to sizeOf(sendBuf^) div 2 do
              inc(c1, TPAWord(sendBuf)^[i1 - 1]);
            c1 := c1 shr 16 + word(c1);
            c1 := $ffff - word(c1);
            checksum := c1;
          end;
          if sendto(sock, sendBuf^, sizeOf(sendBuf^), 0, addr, sizeOf(addr)) <> SOCKET_ERROR then begin
            while true do begin
              fds.fd_count := 1;
              fds.fd_array[0] := sock;
              tv.tv_sec := 1;
              tv.tv_usec := 0;
              if select(0, @fds, nil, nil, @tv) <= 0 then
                break;
              i1 := recvfrom(sock, recvBuf^, sizeOf(recvBuf^), 0, TSockAddrIn(nil^), integer(nil^));
              if (i1 = SOCKET_ERROR) or (i1 < (recvBuf^.headerLen_Version and $f) * 4 + sizeOf(TIcmpHeader)) then
                break;
              with TIcmpHeader(pointer(NativeUInt(recvBuf) + (recvBuf^.headerLen_Version and $f) * 4)^) do
                if (packetType       = ICMP_ECHO_REPLY          ) and
                   (uniqueIdentifier = word(GetCurrentProcessId)) and
                   (sequenceNumber   = PingCount                ) then begin
                  result := true;
                  break;
                end;
            end;
          end;
          Dispose(recvBuf);
          Dispose(sendBuf);
        end;
      end;
    end;
  end;
  WSACleanup;
end;

function AmOnline(tryToGoOnline: boolean = false) : boolean;

  function GoOnline : boolean;
  var iac : function (flags: dword) : dword; stdcall;
      dll : HMODULE;
  begin
    if not IsProcessBlocked(250) then begin
      dll := LoadLibrary('wininet.dll');
      iac := GetProcAddress(dll, 'InternetAttemptConnect');
      result := (iac(0) = 0) and AmOnline;
      FreeLibrary(dll);
    end else
      result := false;
  end;

begin
  result := NoOnlineCheck or Ping('www.google.com') or (tryToGoOnline and GoOnline);
end;

function SendMapiMailEx(rcptTo: UnicodeString; const subject, body: UnicodeString; const attachFiles, attachSendAs: TDAUnicodeString; parentWindow: HWND; hidden: boolean) : TExtBool;
// send a mail via Mapi

  procedure SplitEMailAddr(email: UnicodeString; var name, address: AnsiString);
  var i1, i2 : integer;
  begin
    i1 := PosStrW('<', email);
    if i1 > 0 then begin
      i2 := PosStrW('>', email, i1 + 1);
      if i2 > 0 then
        Delete(email, i2, maxInt);
      name    := AnsiString(Copy(email, 1, i1 - 1));
      address := AnsiString(Copy(email, i1 + 1, maxInt));
    end else begin
      name    := AnsiString(email);
      address := AnsiString(email);
    end;
    address := 'SMTP:' + address;
  end;

type
  TMapiReceiver = packed record
    d1        : dword;
    class_    : dword;
    name      : PAnsiChar;
    address   : PAnsiChar;
    entrySize : dword;
    {$ifdef win64}
      d2        : dword;
    {$endif}
    entry     : pointer;
  end;
  TMapiAttach = packed record
    d1        : dword;
    flags     : dword;
    position  : dword;  // must be -1
    {$ifdef win64}
      d2        : dword;
    {$endif}
    pathName  : PAnsiChar;
    fileName  : PAnsiChar;
    fileType  : pointer;
  end;
  TMapiMail = packed record
    d1         : NativeUInt;
    subject    : PAnsiChar;
    body       : PAnsiChar;
    msgType    : PAnsiChar;
    dateRecv   : PAnsiChar;
    msgId      : PAnsiChar;
    flags      : dword;
    {$ifdef win64}
      d2         : dword;
    {$endif}
    originator : pointer;
    noOfRec    : dword;
    {$ifdef win64}
      d3         : dword;
    {$endif}
    receiver   : ^TMapiReceiver;
    attachCnt  : dword;
    {$ifdef win64}
      d4         : dword;
    {$endif}
    attachs    : ^TMapiAttach;
  end;
var //key      : HKEY;
    //len      : dword;
    //buf      : array [0..8] of AnsiChar;
    mail     : TMapiMail;
    rec1     : array of array [0..1] of AnsiString;
    rec2     : array of TMapiReceiver;
    att      : array of TMapiAttach;
    flags    : dword;
    sendproc : function (session: THandle; parentWindow: HWND; var msg: TMapiMail; flags, reserved: dword) : dword; stdcall;
    b1, b2   : boolean;
    i1       : integer;
    af, asa  : array of AnsiString;
    sbj, bdy : AnsiString;
begin
  result := no;
  if not IsProcessBlocked(250) then begin
//    len := sizeOf(buf);
//    if RegOpenKeyExA(HKEY_LOCAL_MACHINE, 'Software\Microsoft\Windows Messaging Subsystem', 0, KEY_READ, key) = 0 then begin
//      if (RegQueryValueEx(key, 'MAPI', nil, nil, @buf, @len) = 0) and (buf[0] = '1') and (buf[1] = #0) then begin
        sendproc := GetProcAddress(LoadLibrary('mapi32.dll'), 'MAPISendMail');
        if @sendproc <> nil then begin
          ZeroMemory(@mail, sizeOf(mail));
          rec2 := nil;
          SetLength(rec1, MailAddrCount(rcptTo));
          SetLength(rec2, length(rec1));
          for i1 := 0 to high(rec1) do begin
            SplitEMailAddr(SubStrW(rcptTo, i1 + 1, ','), rec1[i1][0], rec1[i1][1]);
            rec2[i1].class_  := 1;  // MAPI_TO = 1
            rec2[i1].name    := PAnsiChar(rec1[i1][0]);
            rec2[i1].address := PAnsiChar(rec1[i1][1]);
          end;
          sbj := AnsiString(subject);
          bdy := AnsiString(body);
          mail.subject  := PAnsiChar(sbj);
          mail.body     := PAnsiChar(bdy);
          mail.noOfRec  := length (rec2);
          mail.receiver := pointer(rec2);
          att := nil;
          if attachFiles <> nil then begin
            SetLength(att, length(attachFiles));
            SetLength(af,  length(attachFiles));
            SetLength(asa, length(attachFiles));
            for i1 := 0 to high(att) do begin
              af [i1] := AnsiString(attachFiles [i1]);
              asa[i1] := AnsiString(attachSendAs[i1]);
              if UnicodeString(af[i1]) <> attachFiles[i1] then
                af[i1] := AnsiString(GetShortFileNameW(attachFiles[i1]));
              att[i1].position := dword(-1);
              att[i1].pathName := PAnsiChar(af [i1]);
              att[i1].fileName := PAnsiChar(asa[i1]);
            end;
          end;
          mail.attachCnt := length (att);
          mail.attachs   := pointer(att);
          if hidden and (rcptTo <> '') then
               flags := 0
          else flags := $9;  // MAPI_DIALOG = 8; MAPI_LOGON_UI = 1;
          b1 := (parentWindow <> 0) and (GetWindowLong(parentWindow, GWL_EXSTYLE) and WS_EX_TOPMOST <> 0);
          if b1 then
            SetWindowPos(parentWindow, HWND_NOTOPMOST, 0, 0, 0, 0, SWP_NOMOVE or SWP_NOSIZE);
          b2 := ResumeMainThread;
          case sendProc(0, parentWindow, mail, flags, 0) of
            0 : result := yes;    // sending succeeded
            1 : result := other;  // user aborted mailing
          end;
          if b2 then
            SuspendMainThread;
          if b1 then
            SetWindowPos(parentWindow, HWND_TOPMOST, 0, 0, 0, 0, SWP_NOMOVE or SWP_NOSIZE);
        end;
//      end;
//      RegCloseKey(key);
//    end;
  end;
end;

function GetAttachments(const attachments: IMEAttachments = nil;
                        parentWindow: HWND = 0; hidden: boolean = false; background: boolean = false;
                        const settings: IMESettings = nil) : TDAUnicodeString;
var attachFiles                : TDAUnicodeString;
    attachSendAs, attachFields : TDAUnicodeString;
    stngs                      : IMESettings;
begin
  if settings <> nil then
    stngs := settings
  else
    stngs := {$ifdef xe2} MESettings(ReturnAddress); {$else} MESettingsEx(1); {$endif}
  attachSendAs := nil;
  attachFields := nil;
  PrepareAttachments(stngs, attachments, attachFiles, attachSendAs, attachFields, parentWindow, hidden, background).Close;
  result := attachFiles;
end;

function SendMapiMail(const rcptTo, subject, body: UnicodeString; const attachments: IMEAttachments = nil;
                      parentWindow: HWND = 0; hidden: boolean = false; background: boolean = false;
                      const settings: IMESettings = nil) : TExtBool;
var attachFiles                : TDAUnicodeString;
    attachSendAs, attachFields : TDAUnicodeString;
    stngs                      : IMESettings;
begin
  if settings <> nil then
    stngs := settings
  else
    stngs := {$ifdef xe2} MESettings(ReturnAddress); {$else} MESettingsEx(1); {$endif}
  attachSendAs := nil;
  attachFields := nil;
  PrepareAttachments(stngs, attachments, attachFiles, attachSendAs, attachFields, parentWindow, hidden, background).Close;
  result := SendMapiMailEx(rcptTo, subject, body, attachFiles, attachSendAs, parentWindow, hidden);
end;

const CEncodeSmtp   : TSChar = [#0..#255] - ['a'..'z', 'A'..'Z', '0'..'9'];
      CEncodeMailto : TSChar = [#0..#255] - ['a'..'z', 'A'..'Z', '0'..'9', '.', '@'];
function EncodeStr(const str: AnsiString; encodeChars: TSChar; encodeChar: AnsiChar) : AnsiString;

  function FourBitToHex(fourBit: integer) : AnsiChar;
  begin
    if fourBit < $a then
         result := AnsiChar(ord('0') - $0 + fourBit)
    else result := AnsiChar(ord('A') - $a + fourBit);
  end;

var i1, i2 : integer;
begin
  i2 := Length(str);
  for i1 := length(str) downto 1 do
    if str[i1] in encodeChars then
      inc(i2, 2);
  SetLength(result, i2);
  i2 := 1;
  for i1 := 1 to Length(str) do
    if str[i1] in encodeChars then begin
      result[i2    ] := encodeChar;
      result[i2 + 1] := FourBitToHex(ord(str[i1]) shr  4);
      result[i2 + 2] := FourBitToHex(ord(str[i1]) and $F);
      inc(i2, 3);
    end else begin
      result[i2] := str[i1];
      inc(i2);
    end;
end;

function SendShellMail(const rcptTo, subject, body: UnicodeString) : boolean;
// send a mail via CreateProcess('mailto:')
const CMaxCmdLine = 32 * 1024 - 2;
var s1, s2 : UnicodeString;
    arrCh  : array [0..MAX_PATH] of WideChar;
    si     : TStartupInfo;
    pi     : TProcessInformation;
    rcpt   : UnicodeString;
begin
  result := false;
  s1 := RegReadStr(HKEY_CLASSES_ROOT, 'mailto\shell\open\command');
  if s1 <> '' then begin
    if GetVersion and $80000000 = 0 then begin
      ExpandEnvironmentStringsW(PWideChar(s1), arrCh, MAX_PATH);
      s1 := arrCh;
    end else begin
      ExpandEnvironmentStringsA(PAnsiChar(AnsiString(s1)), pointer(@arrCh), MAX_PATH);
      s1 := UnicodeString(AnsiString(PAnsiChar(@arrCh)));
    end;
    if s1 <> '' then begin
      rcpt := rcptTo;
      MailAddrCount(rcpt);
      if PosTextW('OUTLOOK', s1) > 0 then
        ReplaceStrW(rcpt, ',', ';');
      s2 := 'mailto:'   + UnicodeString(EncodeStr(EncodeUtf8(rcpt   ), CEncodeMailto, '%')) +
            '?subject=' + UnicodeString(EncodeStr(EncodeUtf8(subject), CEncodeMailto, '%')) +
            '&body='    + UnicodeString(EncodeStr(EncodeUtf8(body   ), CEncodeMailto, '%'));
      if not ReplaceStrW(s1, '%1', s2) then
        if s1[Length(s1)] <> ' ' then
             s1 := s1 + ' ' + s2
        else s1 := s1       + s2;
      // the max supported parameter length for CreateProcess in win9x is
      // unlimited, however in NT based systems it is 32kb
      if (GetVersion and $80000000 = 0) and (length(s1) > CMaxCmdLine) then
        if      s1[CMaxCmdLine    ] = '%' then SetLength(s1, CMaxCmdLine - 1)
        else if s1[CMaxCmdLine - 1] = '%' then SetLength(s1, CMaxCmdLine - 2)
        else                                   SetLength(s1, CMaxCmdLine    );
      ZeroMemory(@si, sizeOf(si));
      si.cb := sizeOf(si);
      if GetVersion and $80000000 = 0 then
        result := CreateProcessW(nil, PWideChar(s1), nil, nil, false, 0, nil, nil, {$ifdef d2005} PStartupInfoW(@si)^ {$else} si {$endif}, pi)
      else
        result := CreateProcessA(nil, PAnsiChar(AnsiString(s1)), nil, nil, false, 0, nil, nil, {$ifdef d2005} PStartupInfoA(@si)^ {$else} si {$endif}, pi);
      if result then begin
        if pi.hThread  <> 0 then CloseHandle(pi.hThread );
        if pi.hProcess <> 0 then CloseHandle(pi.hProcess);
      end;
    end;
  end;
end;

function MxLookup(email: AnsiString) : AnsiString;

  function GetDnsIps : TDAAnsiString;
  type
    TDns = packed record
      next   : pointer;
      ipAddr : array [0..15] of AnsiChar;
      ipMask : array [0..15] of AnsiChar;
      ctxt   : dword;
    end;
    TFixedInfo = packed record
      hostName      : array [1..132] of AnsiChar;
      domainName    : array [1..132] of AnsiChar;
      currentDns    : ^TDns;
      dnsList       : TDns;
      nodeType      : dword;
      scopeId       : array [1..260] of AnsiChar;
      enableRouting : dword;
      enableProxy   : dword;
      enableDns     : dword;
    end;
  var dll : HMODULE;
      gnp : function (buf: pointer; var len: integer) : dword; stdcall;
      len : integer;
      buf : ^TFixedInfo;
      us1 : UnicodeString;
      as1 : AnsiString;
      ch1 : AnsiChar;
      i1  : integer;
      dns : ^TDns;
  begin
    result := nil;
    if OS.Enum in [osWin95, osWin95osr2, osWinNTOld, osWinNT4] then begin
      if GetVersion and $80000000 = 0 then
        us1 := 'Tcpip\Parameters'
      else
        us1 := 'VxD\MSTCP';
      us1 := 'System\CurrentControlSet\Services\' + us1;
      as1 := AnsiString(RegReadStr(HKEY_LOCAL_MACHINE, us1, 'DhcpNameServer'));
      if as1 = '' then
        as1 := AnsiString(RegReadStr(HKEY_LOCAL_MACHINE, us1, 'NameServer'));
      if as1 <> '' then begin
        if {$ifdef d6} PosStrA {$else} PosStr {$endif}(',', as1) > 0 then
             ch1 := ','
        else ch1 := ' ';
        SetLength(result, SubStrCountA(as1, ch1));
        for i1 := 0 to high(result) do
          result[i1] := AnsiString({$ifdef d6} SubStrA {$else} SubStr {$endif} (as1, i1 + 1, ch1));
      end;
    end else begin
      dll := LoadLibrary('IpHlpApi.dll');
      if dll <> 0 then begin
        gnp := GetProcAddress(dll, 'GetNetworkParams');
        if @gnp <> nil then begin
          len := 0;
          gnp(nil, len);
          if len <> 0 then begin
            len := len shl 1;
            GetMem(buf, len);
            if gnp(buf, len) = 0 then begin
              if buf^.currentDns <> nil then begin
                SetLength(result, 1);
                result[0] := buf^.currentDns^.ipAddr;
              end;
              dns := @buf^.dnsList;
              repeat
                as1 := dns.ipAddr;
                if (as1 <> '') and ((result = nil) or (as1 <> result[0])) then begin
                  SetLength(result, Length(result) + 1);
                  result[high(result)] := as1;
                end;
                dns := dns^.Next;
              until dns = nil;
            end;
            FreeMem(buf);
          end;
        end;
        FreeLibrary(dll);
      end;
    end;
  end;

  procedure nslookup(const email: AnsiString; const querys: array of AnsiString; type_: byte; var as1, as2: TDAAnsiString);
  var buf : array [0..511] of byte;

    function GetLabel(var pos: integer; len: integer) : AnsiString;
    var i1 : integer;
    begin
      result := '';
      while pos < len do
        if buf[pos] and $c0 = $c0 then begin
          i1 := (buf[pos + 1] + buf[pos] shl 8) and $3fff;
          result := result + '.' + GetLabel(i1, len);
          inc(pos, 2);
          break;
        end else
          if buf[pos] > 0 then begin
            result := result + '.' + PShortString(@buf[pos])^;
            inc(pos, buf[pos] + 1);
          end else begin
            inc(pos);
            break;
          end;
      Delete(result, 1, 1);
    end;

    function GetServers(len: integer; var pos: integer) : TDAAnsiString;
    var i1, i2 : integer;
    begin
      SetLength(result, len);
      for i1 := 0 to high(result) do begin
        GetLabel(pos, maxInt);
        if type_ = 15 then
             i2 := pos + 12
        else i2 := pos + 10;
        inc(pos, buf[pos + 9] + buf[pos + 8] shl 8 + 10);
        result[i1] := GetLabel(i2, pos);
      end;
    end;

    function StrToSAddr(const str: AnsiString) : integer;
    var phe : PHostEnt;
    begin
      result := integer(inet_addr(PAnsiChar(str)));
      if result = integer(INADDR_NONE) then begin
        phe := gethostbyname(PAnsiChar(str));
        if phe <> nil then
          result := TPInteger(phe^.h_addr_list^)^;
      end;
    end;

  var sock   : TSocket;
      sin    : TSockAddrIn;
      addr   : integer;
      pos    : integer;
      i1, i2 : integer;
      s1     : AnsiString;
      count  : integer;
      fds    : TFDSet;
      tv     : TTimeVal;
  begin
    as1 := nil;
    as2 := nil;
    sock := socket(AF_INET, SOCK_DGRAM, IPPROTO_UDP);
    if sock <> INVALID_SOCKET then begin
      sin.sin_family      := AF_INET;
      sin.sin_addr.s_addr := INADDR_ANY;
      sin.sin_port        := 0;
      if bind(sock, sin, sizeOf(sin)) <> SOCKET_ERROR then begin
        ZeroMemory(@buf, sizeOf(buf));
        buf[1] := 1;
        buf[2] := 1;  // recursive lookup allowed
        buf[5] := 1;
        s1 := '.' + email;
        i1 := 1;
        while true do begin
          i2 := PosStrA('.', s1, i1 + 1);
          if (i2 > 0) and (i2 < Length(s1)) then begin
            byte(s1[i1]) := i2 - i1 - 1;
            i1 := i2;
          end else begin
            byte(s1[i1]) := Length(s1) - i1;
            break;
          end;
        end;
        Move(s1[1], buf[12], Length(s1));
        pos := 12 + Length(s1);
        buf[pos + 2] := type_;
        buf[pos + 4] := 1;
        inc(pos, 5);
        count := 0;
        for i1 := 0 to high(querys) do
          if querys[i1] <> '' then begin
            addr := StrToSAddr(querys[i1]);
            if addr <> integer(INADDR_NONE) then begin
              sin.sin_family      := AF_INET;
              sin.sin_port        := htons(53);
              sin.sin_addr.s_addr := addr;
              if sendto(sock, buf, pos, 0, sin, sizeOf(sin)) <> SOCKET_ERROR then
                inc(count);
            end;
          end;
        fds.fd_count := 1;
        fds.fd_array[0] := sock;
        tv.tv_sec := 5;
        tv.tv_usec := 0;
        while (count > 0) and (select(0, @fds, nil, nil, @tv) > 0) and
              (recvfrom(sock, buf, 512, 0, TSockAddrIn(nil^), integer(nil^)) <> SOCKET_ERROR) do begin
          if buf[4] and $0f = 0 then begin
            as1 := GetServers(TPWord(@buf[7])^, pos);
            if type_ = 2 then
              as2 := GetServers(TPWord(@buf[9])^, pos);
            if (as1 <> nil) or (as2 <> nil) then
              break;
          end;
          dec(count);
        end;
      end;
      closesocket(sock);
    end;
  end;

var wd            : TWsaData;
    as1, as2, as3 : TDAAnsiString;
    subEmail      : AnsiString;
    i1, i2        : integer;
    dnsIps        : TDAAnsiString;
{ $define oneServerOnly}
begin
  result := '';
  dnsIps := nil;
  Delete(email, 1, PosStrA('@', email));
  if email[Length(email)] = '>' then
    Delete(email, Length(email), 1);
  subEmail := email;
  i2 := 0;
  for i1 := Length(subEmail) downto 1 do
    if subEmail[i1] = '.' then
      if i2 = 2 then begin
        Delete(subEmail, 1, i1);
        break;
      end else
        inc(i2);
	if WSAStartup($101, wd) = 0 then begin
    dnsIps := GetDnsIps;
    if dnsIps <> nil then begin
      {$ifdef oneServerOnly}
        nslookup(email, [dnsIps[0]], 15, as2, as3);  // mx
      {$else}
        nslookup(email, dnsIps, 15, as2, as3);  // mx
      {$endif}
      if as2 <> nil then
        result := as2[0];
      if (result = '') and (email <> subEmail) then begin
        {$ifdef oneServerOnly}
          nslookup(subEmail, [dnsIps[0]], 15, as2, as3);  // mx
        {$else}
          nslookup(subEmail, dnsIps, 15, as2, as3);  // mx
        {$endif}
        if as2 <> nil then
          result := as2[0];
      end;
    end else begin
      nslookup(subEmail, ['A.ROOT-SERVERS.NET', 'K.ROOT-SERVERS.NET'], 2, as1, as2);  // nameserver
      if as2 <> nil then begin
        {$ifdef oneServerOnly}
          nslookup(subEmail, [as2[0]], 2, as1, as3);  // nameserver
        {$else}
          nslookup(subEmail, as2, 2, as1, as3);  // nameserver
        {$endif}
        for i1 := 1 to 10 do
          if (as1 = nil) and (as3 <> nil) then begin
            {$ifdef oneServerOnly}
              nslookup(subEmail, [as3[0]], 2, as1, as2); // nameserver
            {$else}
              nslookup(subEmail, as3, 2, as1, as2); // nameserver
            {$endif}
            as3 := as2;
          end else
            break;
        if (as1 = nil) and (as2 <> nil) then
          as1 := as2;
        {$ifdef oneServerOnly}
          for i1 := high(as1) downto 0 do begin
            nslookup(email, [as1[i1]], 15, as2, as3);  // mx
            if as2 <> nil then begin
              result := as2[0];
              break;
            end;
          end;
          if (result = '') and (email <> subEmail) then
            for i1 := 0 to high(as1) do begin
              nslookup(subEmail, [as1[i1]], 15, as2, as3);  // mx
              if as2 <> nil then begin
                result := as2[0];
                break;
              end;
            end;
        {$else}
          nslookup(email, as1, 15, as2, as3);  // mx
          if as2 <> nil then
            result := as2[0];
          if (result = '') and (email <> subEmail) then begin
            nslookup(subEmail, as1, 15, as2, as3);  // mx
            if as2 <> nil then
              result := as2[0];
          end;
        {$endif}
      end;
    end;
    WSACleanup;
  end;
end;

const CBoundary : PAnsiChar = 'www.madshi.net_multipart_boundary';

function OpenAttachFiles(const pa: IProgressAlert; const settings: IMESettings; const files: TDAUnicodeString; out fileHandles: TDANativeUInt; out fileSizes: TDACardinal; out validFileCount: integer; mailing, mxLookup: boolean) : boolean;
var i1 : integer;
begin
  pa.ClearAreas;
  pa.AddArea(500, settings.PrepareAttachMsg);
  if mxLookup then
    pa.AddArea(500, settings.MxLookupMsg);
  if mailing then begin
    pa.AddArea(500, settings.ConnectMsg);
    pa.AddArea(100, settings.SendMailMsg);
  end else
    pa.AddArea(5000, settings.ConnectMsg);
  SetLength(fileHandles, Length(files));
  SetLength(fileSizes, Length(files));
  validFileCount := 0;
  for i1 := 0 to high(files) do begin
    if GetVersion and $80000000 = 0 then
      fileHandles[i1] := CreateFileW(PWideChar(files[i1]), GENERIC_READ, FILE_SHARE_READ or FILE_SHARE_WRITE, nil, OPEN_EXISTING, 0, 0)
    else
      fileHandles[i1] := CreateFileA(PAnsiChar(AnsiString(files[i1])), GENERIC_READ, FILE_SHARE_READ or FILE_SHARE_WRITE, nil, OPEN_EXISTING, 0, 0);
    if fileHandles[i1] <> INVALID_HANDLE_VALUE then begin
      inc(validFileCount);
      fileSizes[i1] := Windows.GetFileSize(fileHandles[i1], nil);
      pa.AddArea(fileSizes[i1] div 16, settings.SendAttachMsg);
    end else
      fileHandles[i1] := INVALID_HANDLE_VALUE;
  end;
  result := (validFileCount > 0) or (files = nil);
  pa.AddArea(1000, settings.SendFinalizeMsg);
  pa.AreaDone;
end;

procedure CloseAttachFiles(const fileHandles: TDANativeUInt);
var i1 : integer;
begin
  for i1 := 0 to high(fileHandles) do
    if fileHandles[i1] <> INVALID_HANDLE_VALUE then
      CloseHandle(fileHandles[i1]);
end;

function GetMimeType(const fileName: UnicodeString) : UnicodeString;
var ext : UnicodeString;
begin
  ext := ExtractFileExtW(fileName);
  if      IsTextEqualW(ext, '.txt') or IsTextEqualW(ext, '.mbr' ) or IsTextEqualW(ext, '.ini') then result := 'text/plain'
  else if IsTextEqualW(ext, '.jpg') or IsTextEqualW(ext, '.jpeg')                              then result := 'image/jpeg'
  else if IsTextEqualW(ext, '.png')                                                            then result := 'image/png'
  else if IsTextEqualW(ext, '.zip')                                                            then result := 'application/zip'
  else                                                                                              result := 'application/octet-stream';
end;

type
  {$minenumsize 4}
    TSecBufferType = (sbtEmpty, sbtData, sbtToken, sbtPkgParams, sbtMissing, sbtExtra, sbtTrailer, sbtHeader,
                      sbtNegotiationInfo, sbtPadding, sbtStream, sbtMechList, sbtMechListSignature, sbtTarget, sbtChannelBindings,
                      sbtPassResponse, sbtTargetHost, sbtAlert);
  {$minenumsize 1}

  SecHandle = record
    dwLower : NativeUInt;
    dwUpper : NativeUInt;
  end;
  TimeStamp = record
    LowPart : dword;
    HighPart : integer;
  end;
  SecBuffer = record
    cbBuffer   : dword;
    BufferType : TSecBufferType;
    pvBuffer   : pointer;
  end;
  PSecBuffer = ^SecBuffer;
  SecBufferDesc = record
    ulVersion : dword;
    cBuffers  : dword;
    pBuffers  : PSecBuffer;
  end;
  SecPkgContext_StreamSizes = record
    cbHeader         : dword;
    cbTrailer        : dword;
    cbMaximumMessage : dword;
    cbBuffers        : dword;
    cbBlockSize      : dword;
  end;
  SCHANNEL_CRED = record
    dwVersion               : dword;
    cCreds                  : dword;
    paCred                  : pointer;
    hRootStore              : THandle;
    cMappers                : dword;
    aphMappers              : pointer;
    cSupportedAlgs          : dword;
    palgSupportedAlgs       : pointer;
    grbitEnabledProtocols   : dword;
    dwMinimumCipherStrength : dword;
    dwMaximumCipherStrength : dword;
    dwSessionLifespan       : dword;
    dwFlags                 : dword;
    dwCredFormat            : dword;
  end;
  SECURITY_FUNCTION_TABLE = record
    dwVersion                   : dword;
    EnumerateSecurityPackages   : pointer;
    QueryCredentialsAttributes  : pointer;
    AcquireCredentialsHandle    : function (principal, package: PWideChar; credentialUse: dword; logonId, authData, getKeyFn, getKeyArgument: pointer; out credential: SecHandle; out ptsExpiry: TimeStamp) : integer; stdcall;
    FreeCredentialsHandle       : function (credential: pointer) : integer; stdcall;
    Reserved2                   : pointer;
    InitializeSecurityContext   : function (credential, context: pointer; targetName: PWideChar; contextReq, reserved, targetDataRep: dword; input: pointer; reserved2: dword; newContext, output, contextAttr, expiry: pointer) : integer; stdcall;
    AcceptSecurityContext       : pointer;
    CompleteAuthToken           : pointer;
    DeleteSecurityContext       : function (context: pointer) : integer; stdcall;
    ApplyControlToken           : function (context: pointer; var input: SecBufferDesc) : integer; stdcall;
    QueryContextAttributes      : function (context: pointer; attribute: dword; buffer: pointer) : integer; stdcall;
    ImpersonateSecurityContext  : pointer;
    RevertSecurityContext       : pointer;
    MakeSignature               : pointer;
    VerifySignature             : pointer;
    FreeContextBuffer           : function (contextBuffer: pointer) : integer; stdcall;
    QuerySecurityPackageInfo    : pointer;
    Reserved3                   : pointer;
    Reserved4                   : pointer;
    ExportSecurityContext       : pointer;
    ImportSecurityContext       : pointer;
    AddCredentials              : pointer;
    Reserved8                   : pointer;
    QuerySecurityContextToken   : pointer;
    EncryptMessage              : function (context: pointer; qop: dword; msg: pointer; msgSeqNo: dword) : integer; stdcall;
    DecryptMessage              : function (context, msg: pointer; msgSeqNo: dword; qop: PULONG) : integer; stdcall;
    SetContextAttributes        : pointer;
  end;

type
  TSmtp = class
    FServer : UnicodeString;
    FSSPI : ^SECURITY_FUNCTION_TABLE;
    FSchannelCred : SCHANNEL_CRED;
    FCreds : SecHandle;
    FCredsValid : boolean;
    FSocket : TSocket;
    FContext : SecHandle;
    FContextValid : boolean;
    FSizes : SecPkgContext_StreamSizes;
    FBufSize : dword;
    FBuf : PAnsiChar;
    FExtraData : SecBuffer;
    FServerOk : boolean;
    FSslOk : boolean;
    FTlsSupported : boolean;
    FTlsNeeded : boolean;
    FTlsOk : boolean;
    FAuthNeeded : boolean;
    FAuthOk : boolean;
    FFinalNeeded : boolean;
    FFinalDone : boolean;
    FQuitDone : boolean;
    FLastErrorStr : UnicodeString;
  private
    procedure InitSecBuffers(out secBufDesc: SecBufferDesc; out secBufs: array of SecBuffer; const bufs: array of pointer; const sizes: array of dword; const types: array of TSecBufferType);
    function InitializeSecurityContext(contextIn, contextOut: pointer; serverName: PWideChar; flags: dword; inBuf: pointer) : integer;
    function ClientHandshakeLoop(doRead: bool) : boolean;
    function StartSsl : boolean;
    function Receive(const wantedReply: AnsiString; out reply: AnsiString) : boolean;
    function Send(const command: AnsiString) : boolean;
    function SendReceive(const command, wantedReply: AnsiString; out reply: AnsiString) : boolean;
  public
    constructor Create (const server: AnsiString; port: word; ssl, tls: boolean; const userName, password: UnicodeString);
    destructor Destroy; override;
    function SendMail(const mailFrom, rcptTo, replyTo, subject, body: UnicodeString) : boolean;
    function SendFile(fileHandle: THandle; fileSize: dword; const fileName: UnicodeString; const pa: IProgressAlert) : boolean;
    function Finalize : boolean;
  end;

constructor TSmtp.Create(const server: AnsiString; port: word; ssl, tls: boolean; const userName, password: UnicodeString);
var addr   : integer;
    sin    : sockaddr_in;
    he     : PHostEnt;
    reply  : AnsiString;
    reply2 : AnsiString;
    i1     : integer;
    cn     : AnsiString;
    wd     : TWSAData;
    fds    : TFDSet;
    tv     : TTimeVal;
begin
  inherited Create;
  WSAStartup($101, wd);
  FServer := UnicodeString(server);
  FSocket := socket(AF_INET, SOCK_STREAM, 0);
  if FSocket <> INVALID_SOCKET then begin
    addr := integer(inet_addr(PAnsiChar(server)));
    if addr = integer(INADDR_NONE) then begin
      he := gethostbyname(PAnsiChar(server));
      if he <> nil then
        addr := TPInteger(he^.h_addr_list^)^;
    end;
    if addr <> integer(INADDR_NONE) then begin
      if port = 0 then
        if ssl then
          port := 465
        else
          if tls and ((username <> '') or (password <> '')) then
            port := 587
          else
            port := 25;
      sin.sin_family := AF_INET;
      sin.sin_port := htons(port);
      sin.sin_addr.s_addr := addr;
      FBufSize := $10000;
      FBuf := VirtualAlloc(nil, FBufSize, MEM_COMMIT, PAGE_READWRITE);
      i1 := 1;
      ioctlsocket(FSocket, FIONBIO, i1);
      connect(FSocket, sin, sizeOf(sin));
      fds.fd_count := 1;
      fds.fd_array[0] := FSocket;
      tv.tv_sec := SmtpTimeout;
      tv.tv_usec := 0;
      if select(0, nil, @fds, nil, @tv) > 0 then begin
        i1 := 0;
        ioctlsocket(FSocket, FIONBIO, i1);
        if (not ssl) or StartSsl then begin
          if SmtpComputerName <> '' then
            cn := SmtpComputerName
          else
            cn := AnsiString(CompName);
          if Receive('220', reply) and (SendReceive('EHLO ' + cn, '250', reply) or SendReceive('HELO ' + cn, '250', reply)) then begin
            FServerOk := true;
            FTlsSupported := (not ssl) and ((PosTextA('250-STARTTLS' + #$D#$A, reply) <> 0) or (PosTextA('250 STARTTLS' + #$D#$A, reply) <> 0));
            FTlsNeeded := FTlsSupported and (tls or ((userName <> '') and (PosTextA('250-AUTH', reply) = 0) and (PosTextA('250 AUTH', reply) = 0)));
            if (not FTlsNeeded) or (SendReceive('STARTTLS', '220', reply) and StartSsl and (SendReceive('EHLO ' + cn, '250', reply) or SendReceive('HELO ' + cn, '250', reply2))) then begin
              FTlsOk := true;
              FAuthOk := true;
              ReplaceStrA(reply, '-', ' ');
              ReplaceStrA(reply, '=', ' ');
              i1 := PosTextA(#$D#$A + '250 AUTH', reply);
              if i1 > 0 then begin
                Delete(reply, 1, i1 + 1);
                i1 := PosStrA(#$D#$A, reply);
                if i1 > 0 then
                  Delete(reply, i1, maxInt);
                if PosTextA(' LOGIN ', reply + ' ') > 0 then begin
                  FAuthNeeded := true;
                  FAuthOk := ((userName = '') and (password = '')) or
                             ( SendReceive('AUTH LOGIN', '334', reply) and
                               SendReceive(Encode(EncodeUtf8(userName)), '334', reply) and
                               SendReceive(Encode(EncodeUtf8(password)), '235', reply)     );
                  if not FAuthOk then
                    FLastErrorStr := 'Authentication failed (' + UnicodeString(RetTrimStrA(SubStrA(reply, 1, #$a))) + ')';
                end;
              end;
            end else
              if not FSslOk then
                FLastErrorStr := 'TLS failed'
              else
                FLastErrorStr := '2nd HELO failed (' + UnicodeString(RetTrimStrA(SubStrA(reply, 1, #$a))) + ')';
          end else
            FLastErrorStr := 'HELO failed (' + UnicodeString(RetTrimStrA(SubStrA(reply, 1, #$a))) + ')';
        end else
          FLastErrorStr := 'SSL failed';
      end else
        FLastErrorStr := 'No connection to server';
    end else
      FLastErrorStr := 'Server not found (' + ErrorCodeToStrW(WSAGetLastError) + ')';
  end;
end;

function TSmtp.StartSsl : boolean;
var dll : HMODULE;
    isi : function : pointer; stdcall;
    ts  : TimeStamp;
begin
  result := false;
  if byte(GetVersion) = 4 then
    dll := LoadLibrary('security.dll')
  else
    dll := LoadLibrary('secur32.dll');
  isi := GetProcAddress(dll, 'InitSecurityInterfaceW');
  if @isi <> nil then
    FSSPI := isi;
  if FSSPI <> nil then begin
    FSchannelCred.dwVersion := 4;  // SCHANNEL_CRED_VERSION
    FSchannelCred.dwFlags := 16;  // SCH_CRED_NO_DEFAULT_CREDS
    FCredsValid := FSSPI.AcquireCredentialsHandle(nil, 'Microsoft Unified Security Protocol Provider', 2, nil, @FSchannelCred, nil, nil, FCreds, ts) = 0;
    if FCredsValid then begin
      if (InitializeSecurityContext(nil, @FContext, PWideChar(FServer), 0, nil) = $00090312) and
         ClientHandshakeLoop(true) and
         (FSSPI.QueryContextAttributes(@FContext, 4, @FSizes) = 0) then begin  // SECPKG_ATTR_STREAM_SIZES = 4
        result := true;
        FSslOk := true;
        if FBuf <> nil then
          VirtualFree(FBuf, 0, MEM_RELEASE);
        FBufSize := FSizes.cbHeader + FSizes.cbMaximumMessage + FSizes.cbTrailer;
        FBuf := VirtualAlloc(nil, FBufSize, MEM_COMMIT, PAGE_READWRITE);
      end;
    end;
  end;
end;

destructor TSmtp.Destroy;
var typ     : dword;
    bufDesc : SecBufferDesc;
    bufs    : array [0..0] of SecBuffer;
    reply   : AnsiString;
begin
  if FFinalNeeded and (not FFinalDone) then
    SendReceive(#$D#$A + '.', '250', reply);
  if FServerOk and (not FQuitDone) then begin
    SendReceive('RSET', '250', reply);
    SendReceive('QUIT', '221', reply);
  end;
  if FServerOk and (FSSPI <> nil) then begin
    typ := 1;  // SCHANNEL_SHUTDOWN
    InitSecBuffers(bufDesc, bufs, [@typ], [4], [sbtToken]);
    if FSSPI.ApplyControlToken(@FContext, bufDesc) = 0 then
      InitializeSecurityContext(@FContext, nil, nil, 0, nil);
  end;
  if FContextValid then
    FSSPI.DeleteSecurityContext(@FContext);
  if FCredsValid then
    FSSPI.FreeCredentialsHandle(@FCreds);
  if FSocket <> INVALID_SOCKET then
    closesocket(FSocket);
  if FExtraData.pvBuffer <> nil then
    LocalFree(HLOCAL(FExtraData.pvBuffer));
  if FBuf <> nil then
    VirtualFree(FBuf, 0, MEM_RELEASE);
  WSACleanup;
  inherited Destroy;
end;

procedure TSmtp.InitSecBuffers(out secBufDesc: SecBufferDesc; out secBufs: array of SecBuffer; const bufs: array of pointer; const sizes: array of dword; const types: array of TSecBufferType);
var i1 : integer;
begin
  for i1 := 0 to high(bufs) do begin
    secBufs[i1].pvBuffer := bufs[i1];
    secBufs[i1].cbBuffer := sizes[i1];
    secBufs[i1].BufferType := types[i1];
  end;
  secBufDesc.ulVersion := 0;  // SECBUFFER_VERSION
  secBufDesc.cBuffers := Length(bufs);
  secBufDesc.pBuffers := @secBufs;
end;

function TSmtp.InitializeSecurityContext(contextIn, contextOut: pointer; serverName: PWideChar; flags: dword; inBuf: pointer) : integer;
var bufDesc : SecBufferDesc;
    bufs    : array [0..1] of SecBuffer;
begin
  flags := flags or $c11c;  // ISC_REQ_SEQUENCE_DETECT or ISC_REQ_REPLAY_DETECT or ISC_REQ_CONFIDENTIALITY or ISC_RET_EXTENDED_ERROR or ISC_REQ_ALLOCATE_MEMORY or ISC_REQ_STREAM;
  if IgnoreSmtpCert then
    flags := flags or $80000;  // ISC_REQ_MANUAL_CRED_VALIDATION 
  InitSecBuffers(bufDesc, bufs, [nil, nil], [0, 0], [sbtToken, sbtAlert]);
  result := FSSPI.InitializeSecurityContext(@FCreds, contextIn, serverName, flags, 0, 0, inBuf, 0, contextOut, @bufDesc, @flags, nil);
  if (SUCCEEDED(result) or (result = integer($80090318))) and (contextOut <> nil) then  // SEC_E_INCOMPLETE_MESSAGE
    FContextValid := true;
  if (bufs[0].pvBuffer <> nil) and (bufs[0].cbBuffer <> 0) then begin
    if WinSock.send(FSocket, bufs[0].pvBuffer^, bufs[0].cbBuffer, 0) <= 0 then
      result := integer($80090304);  // SEC_E_INTERNAL_ERROR
    FSSPI.FreeContextBuffer(bufs[0].pvBuffer);
  end;
  if (bufs[1].pvBuffer <> nil) and (bufs[1].cbBuffer <> 0) then
    FSSPI.FreeContextBuffer(bufs[1].pvBuffer);
end;

function TSmtp.ClientHandshakeLoop(doRead: bool) : boolean;
var bufPos    : dword;
    len       : integer;
    inBufDesc : SecBufferDesc;
    inBufs    : array [0..1] of SecBuffer;
    inFlags   : dword;
    status    : dword;
    fds       : TFDSet;
    tv        : TTimeVal;
begin
  result := false;
  bufPos := 0;
  inFlags := 0;
  while true do begin
    if doRead then begin
      fds.fd_count := 1;
      fds.fd_array[0] := FSocket;
      tv.tv_sec := SmtpTimeout;
      tv.tv_usec := 0;
      if select(0, @fds, nil, nil, @tv) <= 0 then
        break;
      len := recv(FSocket, (FBuf + bufPos)^, FBufSize - bufPos, 0);
      if len <= 0 then
        break;
      inc(bufPos, len);
    end;
    doRead := bufPos = 0;
    InitSecBuffers(inBufDesc, inBufs, [FBuf, nil], [bufPos, 0], [sbtToken, sbtEmpty]);
    status := InitializeSecurityContext(@FContext, nil, nil, inFlags, @inBufDesc);
    case dword(status) of
      $00000000:  // SEC_E_OK
        begin
          if inBufs[1].BufferType = sbtExtra then begin
            FExtraData.pvBuffer := pointer(LocalAlloc(LPTR, inBufs[1].cbBuffer));
            Move((FBuf + bufPos - inBufs[1].cbBuffer)^, FExtraData.pvBuffer^, inBufs[1].cbBuffer);
            FExtraData.cbBuffer   := inBufs[1].cbBuffer;
            FExtraData.BufferType := sbtToken;
          end;
          result := true;
          break;
        end;
      $00090312:  // SEC_I_CONTINUE_NEEDED
        if inBufs[1].BufferType = sbtExtra then begin
          Move((FBuf + bufPos - inBufs[1].cbBuffer)^, FBuf^, inBufs[1].cbBuffer);
          bufPos := inBufs[1].cbBuffer;
        end else
          bufPos := 0;
      $00090320:  // SEC_I_INCOMPLETE_CREDENTIALS:
        begin
          inFlags := inFlags or $80;  // ISC_REQ_USE_SUPPLIED_CREDS;
          doRead := false;
        end;
      $80090318:  // SEC_E_INCOMPLETE_MESSAGE
        doRead := true;
      else
        break;
    end;
  end;
end;

function TSmtp.Send(const command: AnsiString) : boolean;
var bufDesc : SecBufferDesc;
    bufs    : array [0..3] of SecBuffer;
    buf     : PAnsiChar;
    size    : dword;
    maxSize : dword;
    c1      : dword;
begin
  result := true;
  buf := PAnsiChar(command);
  size := Length(command);
  maxSize := 1024;
  if (FSSPI <> nil) and (maxSize > FSizes.cbMaximumMessage) then
    maxSize := FSizes.cbMaximumMessage;
  while result and (size > 0) do begin
    if size > maxSize then
      c1 := maxSize
    else
      c1 := size;
    if FSSPI <> nil then begin
      Move(buf^, (FBuf + FSizes.cbHeader)^, c1);
      InitSecBuffers(bufDesc, bufs, [FBuf, FBuf + FSizes.cbHeader, FBuf + FSizes.cbHeader + c1, nil], [FSizes.cbHeader, c1, FSizes.cbTrailer, 0], [sbtHeader, sbtData, sbtTrailer, sbtEmpty]);
      result := (FSSPI.EncryptMessage(@FContext, 0, @bufDesc, 0) = 0) and
                (WinSock.send(FSocket, FBuf^, bufs[0].cbBuffer + bufs[1].cbBuffer + bufs[2].cbBuffer, 0) > 0);
    end else
      result := WinSock.send(FSocket, buf^, c1, 0) > 0;
    inc(buf, c1);
    dec(size, c1);
  end;
end;

function TSmtp.SendReceive(const command, wantedReply: AnsiString; out reply: AnsiString) : boolean;
begin
  result := Send(command + #$D#$A) and Receive(wantedReply, reply);
end;

function TSmtp.Receive(const wantedReply: AnsiString; out reply: AnsiString) : boolean;

  function IsReplyComplete(out success: boolean) : boolean;
  var i1 : integer;
  begin
    result := false;
    if (Length(reply) > 2) and (reply[Length(reply) - 1] = #$D) and (reply[Length(reply)] = #$A) then begin
      i1 := PosStrA(#$D#$A, reply, Length(reply) - 2, 1);
      if i1 = 0 then
        i1 := -1;
      if reply[i1 + 5] = ' ' then begin
        result := true;
        success := PosStrIs1A(wantedReply, reply);
      end;
    end;
  end;

var bufPos   : dword;
    len      : integer;
    buffers  : array [0..3] of SecBuffer;
    msg      : SecBufferDesc;
    i1       : integer;
    doRead   : boolean;
    s1       : AnsiString;
    fds      : TFDSet;
    tv       : TTimeVal;
begin
  result := false;
  reply := '';
  bufPos := 0;
  doRead := true;
  while true do begin
    if (FExtraData.pvBuffer <> nil) and (FExtraData.cbBuffer <> 0) then begin
      doRead := false;
      bufPos := FExtraData.cbBuffer;
      Move(FExtraData.pvBuffer^, FBuf^, FExtraData.cbBuffer);
      LocalFree(HLOCAL(FExtraData.pvBuffer));
      FExtraData.pvBuffer := nil;
      FExtraData.cbBuffer := 0;
    end else
      if doRead then begin
        doRead := false;
        fds.fd_count := 1;
        fds.fd_array[0] := FSocket;
        tv.tv_sec := SmtpTimeout;
        tv.tv_usec := 0;
        if select(0, @fds, nil, nil, @tv) <= 0 then 
          break;
        len := recv(FSocket, (FBuf + bufPos)^, FBufSize - bufPos, 0);
        if len <= 0 then begin
          result := (len = 0) and (bufPos = 0);
          break;
        end;
        inc(bufPos, len);
      end;
    if FSSPI <> nil then begin
      InitSecBuffers(msg, buffers, [FBuf, nil, nil, nil], [bufPos, 0, 0, 0], [sbtData, sbtEmpty, sbtEmpty, sbtEmpty]);
      case dword(FSSPI.DecryptMessage(@FContext, @msg, 0, nil)) of
        $00000000:  // SEC_E_OK
          begin
            for i1 := 0 to 3 do
              if (buffers[i1].BufferType = sbtData) and (buffers[i1].cbBuffer > 0) then begin
                SetString(s1, PAnsiChar(buffers[i1].pvBuffer), buffers[i1].cbBuffer);
                reply := reply + s1;
              end;
            if IsReplyComplete(result) then
              break;
            bufPos := 0;
            doRead := true;
            for i1 := 0 to 3 do
              if buffers[i1].BufferType = sbtExtra then begin
                // move any "extra" data to the input buffer
                Move(buffers[i1].pvBuffer^, FBuf^, buffers[i1].cbBuffer);
                bufPos := buffers[i1].cbBuffer;
                break;
              end;
          end;
        $80090318:  // SEC_E_INCOMPLETE_MESSAGE
          doRead := true;
        $00090321:  // SEC_I_RENEGOTIATE
          if not ClientHandshakeLoop(false) then
            break;
        $00090317:  // SEC_I_CONTEXT_EXPIRED:
          begin
            result := true;
            break;
          end;
        else
          break;
      end;
    end else begin
      SetString(s1, FBuf, bufPos);
      reply := reply + s1;
      bufPos := 0;
      doRead := true;
      if IsReplyComplete(result) then
        break;
    end;
  end;
end;

function TSmtp.SendMail(const mailFrom, rcptTo, replyTo, subject, body: UnicodeString) : boolean;

  function GetDateTimeStr : AnsiString;
  const CMonths : array [1..12] of PAnsiChar = ('Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec');
  var st : TSystemTime;
  begin
    GetSystemTime(st);
    with st do
      result := IntToStrExA(dword(wDay)) + ' ' + CMonths[wMonth] + ' ' +
                IntToStrExA(dword(wYear)) + ' ' + IntToStrExA(dword(wHour), 2) + ':' +
                IntToStrExA(dword(wMinute), 2) + ':' + IntToStrExA(dword(wSecond), 2) + ' UT';
  end;

  function GetMessageId : AnsiString;
  var st : TSystemTime;
      ft : TFileTime;
  begin
    GetSystemTime(st);
    SystemTimeToFileTime(st, ft);
    result := IntToHexExA(int64(ft), 16) + '@madExcept>';
    result[1] := '<';
  end;

var reply    : AnsiString;
    i1       : integer;
    b1       : boolean;
    rcptTo2  : UnicodeString;
    replyTo2 : UnicodeString;
    subjectA : AnsiString;
    bodyA    : AnsiString;
    charset  : AnsiString;
    encoding : AnsiString;
begin
  result := false;
  if FAuthOk and SendReceive('MAIL FROM:' + FormatMailAddr(mailFrom, false), '250', reply) then begin
    b1 := false;
    rcptTo2 := rcptTo;
    for i1 := 1 to MailAddrCount(rcptTo2) do
      if SendReceive('RCPT TO:' + FormatMailAddr(SubStrW(rcptTo2, i1, ','), false), '250', reply) then
        b1 := true;
    if b1 and SendReceive('DATA', '354', reply) then begin
      FFinalNeeded := true;
      if ForceUtf8 or IsTrueUnicodeString(subject) then
        subjectA := '=?UTF-8?B?' + Encode(EncodeUtf8(subject)) + '?='
      else
        subjectA := '=?ISO-8859-1?Q?' + EncodeStr(AnsiString(subject), CEncodeSmtp, '=') + '?=';
      if ForceUtf8 or IsTrueUnicodeString(body) then begin
        charset := 'utf-8';
        encoding := 'base64';
        bodyA := Encode(EncodeUtf8(body));
      end else begin
        charset := 'iso-8859-1';
        encoding := '8bit';
        bodyA := AnsiString(body);
      end;
      ReplaceStrA(bodyA, #$D#$A + '.' + #$D#$A, #$D#$A + '. ' + #$D#$A);
      if replyTo = '' then
        replyTo2 := mailFrom
      else
        replyTo2 := replyTo;
      result := Send('To: '         + FormatMailAddr(SubStrW(rcptTo2, 1, ','), true) + #$D#$A +
                     'From: '       + FormatMailAddr(mailFrom, true) + #$D#$A +
                     'Reply-To: '   + FormatMailAddr(replyTo2, true) + #$D#$A +
                     'Subject: '    + subjectA + #$D#$A +
                     'Date: '       + GetDateTimeStr + #$D#$A +
                     'Message-ID: ' + GetMessageId + #$D#$A +
                     'MIME-Version: 1.0' + #$D#$A +
                     'Content-Type: multipart/mixed; boundary="' + AnsiString(CBoundary) + '"' + #$D#$A +
                     #$D#$A +
                     'This is a multi-part message in MIME format.' + #$D#$A +
                     #$D#$A +
                     '--' + AnsiString(CBoundary) + #$D#$A +
                     'Content-Type: text/plain; charset="' + charset + '"' + #$D#$A +
                     'Content-Transfer-Encoding: ' + encoding + #$D#$A +
                     #$D#$A +
                     bodyA + #$D#$A);
    end;
  end;
end;

function TSmtp.SendFile(fileHandle: THandle; fileSize: dword; const fileName: UnicodeString; const pa: IProgressAlert) : boolean;
var c1, c2, c3 : dword;
    arrCh      : array [0..512] of AnsiChar;
    fileNameA  : AnsiString;
begin
  SetFilePointer(fileHandle, 0, nil, FILE_BEGIN);
  result := FFinalNeeded;
  if result then begin
    if ForceUtf8 or IsTrueUnicodeString(fileName) then
      fileNameA := '=?UTF-8?B?' + Encode(EncodeUtf8(fileName)) + '?='
    else
      fileNameA := AnsiString(fileName);
    Send('--' + AnsiString(CBoundary) + #$D#$A +
         'Content-Type: ' + AnsiString(GetMimeType(fileName)) + '; name="' + fileNameA + '"' + #$D#$A +
         'Content-Transfer-Encoding: base64' + #$D#$A +
         'Content-Disposition: attachment; filename="' + fileNameA + '"' + #$D#$A + #$D#$A);
    c1 := fileSize;
    while c1 > 0 do begin
      if c1 > 255 then
        c2 := 255
      else
        c2 := c1;
      if (not ReadFile(fileHandle, arrCh, c2, c3, nil)) or (c2 <> c3) then begin
        Send(#$D#$A);
        result := false;
        break;
      end;
      Send(Encode(@arrCh[0], c2) + #$D#$A);
      dec(c1, c2);
      if pa <> nil then
        pa.Position := (fileSize - c1) * 1000 div fileSize;
    end;
  end;
  pa.AreaDone;
end;

function TSmtp.Finalize : boolean;
var reply : AnsiString;
begin
  if FFinalNeeded and (not FFinalDone) then begin
    FFinalDone := true;
    result := Send('--' + AnsiString(CBoundary) + '--' + #$D#$A);
    result := SendReceive(#$D#$A + '.', '250', reply) and result;
  end else
    result := true;
  if FServerOk and (not FQuitDone) then begin
    FQuitDone := true;
    result := SendReceive('QUIT', '221', reply) and result;
  end;
end;

procedure CheckSmtpClient(const server: AnsiString; ssl, tls: boolean; port: dword; const userName, password: UnicodeString; out serverOk, tlsSupported, tlsNeeded, tlsOk, authNeeded, authOk: boolean; out lastErrorStr: UnicodeString);
begin
  with TSmtp.Create(server, port, ssl, tls, userName, password) do begin
    serverOk := FServerOk;
    tlsSupported := FTlsSupported;
    tlsNeeded := FTlsNeeded;
    tlsOk := FTlsOk;
    authNeeded := FAuthNeeded;
    authOk := FAuthOk;
    lastErrorStr := FLastErrorStr;
    Free;
  end;
end;

function SmtpOrUpload(      mailFrom, rcptTo, replyTo : UnicodeString;
                            subject,  body            : UnicodeString;
                      const attachFiles               : TDAUnicodeString;
                      const attachSendAs              : TDAUnicodeString;
                      const attachFields              : TDAUnicodeString;
                      const fields                    : IMEFields;
                            server                    : AnsiString;
                      const authUserName              : UnicodeString;
                      const authPassword              : UnicodeString;
                            port                      : dword;
                            ssl, tls                  : boolean;
                      const progressAlert             : IProgressAlert;
                      const settings                  : IMESettings   ) : boolean;

  function MailIt(const rcptTo: UnicodeString; const fileHandles: TDANativeUInt; const fileSizes: TDACardinal) : boolean;
  var i1 : integer;
  begin
    if server = '' then begin
      server := MxLookup(AnsiString(rcptTo));
      progressAlert.AreaDone;
    end;
    with TSmtp.Create(server, port, ssl, tls, authUserName, authPassword) do begin
      progressAlert.AreaDone;
      if SmtpMailFrom <> '' then
        mailFrom := SmtpMailFrom
      else
        if mailFrom = '' then
          mailFrom := rcptTo;
      if SmtpReplyTo <> '' then
        replyTo := SmtpReplyTo;
      result := SendMail(mailFrom, rcptTo, replyTo, subject, body);
      progressAlert.AreaDone;
      if result then
        for i1 := 0 to high(fileHandles) do
          if (fileHandles[i1] <> INVALID_HANDLE_VALUE) and (not SendFile(fileHandles[i1], fileSizes[i1], attachSendAs[i1], progressAlert)) then begin
            result := false;
            break;
          end;
      result := result and Finalize;
      Free;
    end;
  end;

var i1, i2      : integer;
    fileHandles : TDANativeUInt;
    fileSizes   : TDACardinal;
begin
  result := false;
  if OpenAttachFiles(progressAlert, settings, attachFiles, fileHandles, fileSizes, i1, true, server = '') then begin
    if server = '' then begin
      for i1 := 2 to MailAddrCount(rcptTo) do begin
        progressAlert.AddArea(500, settings.MxLookupMsg);
        progressAlert.AddArea(5000, settings.ConnectMsg);
        progressAlert.AddArea(100, settings.SendMailMsg);
        for i2 := 0 to high(fileHandles) do
          if fileHandles[i2] <> INVALID_HANDLE_VALUE then
            progressAlert.AddArea(fileSizes[i2] div 16, settings.SendAttachMsg);
        progressAlert.AddArea(1000, settings.SendFinalizeMsg);
      end;
      for i1 := 1 to MailAddrCount(rcptTo) do begin
        result := MailIt(SubStrW(rcptTo, i1, ','), fileHandles, fileSizes) or result;
        progressAlert.CurrentArea := i1 * 5 + 1;
      end;
    end else
      result := MailIt(rcptTo, fileHandles, fileSizes);
    progressAlert.Close;
    CloseAttachFiles(fileHandles);
  end;
end;

function SendSmtpMail(const mailFrom, rcptTo, replyTo : UnicodeString;
                      const subject,  body            : UnicodeString;
                      const attachments               : IMEAttachments = nil;
                      const server                    : AnsiString     = '';
                      const authUserName              : UnicodeString  = '';
                      const authPassword              : UnicodeString  = '';
                            port                      : dword          = 25;
                            ssl                       : boolean        = false;
                            tls                       : boolean        = false;
                            parentWindow              : HWND           = 0;
                            hidden                    : boolean        = false;
                            background                : boolean        = false;
                      const settings                  : IMESettings    = nil  ) : boolean;
var attachFiles                : TDAUnicodeString;
    attachSendAs, attachFields : TDAUnicodeString;
    pa                         : IProgressAlert;
    stngs                      : IMESettings;
begin
  if settings <> nil then
    stngs := settings
  else
    stngs := {$ifdef xe2} MESettings(ReturnAddress); {$else} MESettingsEx(1); {$endif}
  attachSendAs := nil;
  attachFields := nil;
  pa := PrepareAttachments(stngs, attachments, attachFiles, attachSendAs, attachFields, parentWindow, hidden, background);
  result := SmtpOrUpload(mailFrom, rcptTo, replyTo, subject, body, attachFiles, attachSendAs, attachFields, nil, server, authUserName, authPassword, port, ssl, tls, pa, stngs);
end;

function DecryptPassword(const password, account: UnicodeString; const server: AnsiString) : UnicodeString;
var as1 : AnsiString;
begin
  as1 := DecodeA(AnsiString(password));
  if server <> '' then
    Decrypt(as1, server, $12345678);
  if account <> '' then
    Decrypt(as1, EncodeUtf8(account), $77777777);
  result := DecodeUtf8(as1);
end;

type
  TWinHttpProxyInfo = record
    dwAccessType    : dword;
    lpszProxy       : PWideChar;
    lpszProxyBypass : PWideChar;
  end;

type  
  TWinHttp = class
  private
    FServer             : AnsiString;
    FUrl                : AnsiString;
    FSslFlags           : dword;
    FPort               : dword;
    FIgnoreRedirect     : boolean;
    FBugTrackerUser     : UnicodeString;
    FBugTrackerPassword : UnicodeString;
    FHttpAuthUser       : UnicodeString;
    FHttpAuthPassword   : UnicodeString;
    FProxyUser          : UnicodeString;
    FProxyPassword      : UnicodeString;
    FSession            : THandle;
    FConnect            : THandle;
    FRequest            : THandle;
    FLastErrorNo        : dword;
    FLastErrorStr       : UnicodeString;
    FProxyDone          : boolean;
    FProxyInfo          : TWinHttpProxyInfo;
    FPA                 : IProgressAlert;
    FSettings           : IMESettings;
    FRetrySend          : boolean;
    FServerAuthDone     : boolean;
    FServerAuthScheme   : dword;
    FProxyAuthDone      : boolean;
    FProxyAuthScheme    : dword;
    FScript             : AnsiString;
    FServerOk           : boolean;
    FLogonOk            : boolean;
    FAuthRequested      : boolean;
    FAuthAccepted       : boolean;
    FVersion            : UnicodeString;
    FProjects           : TDAUnicodeString;
    FProjectIds         : TDAUnicodeString;
    FAreas              : TDAUnicodeString;
    FAreaProjects       : TDAUnicodeString;
    FCategories         : TDAUnicodeString;
    FPriorities         : TDAUnicodeString;
    FPriorityIds        : TDAUnicodeString;
    FSeverities         : TDAUnicodeString;
    FSeverityIds        : TDAUnicodeString;
    FOss                : TDAUnicodeString;
    FPlatforms          : TDAUnicodeString;
    FVersions           : TDAUnicodeString;
    FVersionProjects    : TDAUnicodeString;
    FUsers              : TDAUnicodeString;
    FUserIds            : TDAUnicodeString;
    FUserProjects       : TDAUnicodeString;
    FSendingFile        : boolean;
  public
    constructor Create(const url: AnsiString; ssl: boolean; port: word; ignoreRedirect: boolean; const httpAuthUser, httpAuthPassword, bugTrackerUser, bugTrackerPassword: UnicodeString; const proxyServer, proxyBypass: AnsiString; const proxyUser, proxyPassword: UnicodeString; const settings: IMESettings; const pa: IProgressAlert);
    destructor Destroy; override;

    // low level connection functions
    function Connect : boolean;
    function OpenRequest(const url, verb: AnsiString) : boolean;
    function AddHeaderData(const headerData: AnsiString) : boolean;
    function SendRequest(sendData: AnsiString = ''; sizeOfAttachments: dword = 0) : boolean;
    function AutoConfigProxy : boolean;
    function SendData(const data: AnsiString) : boolean;
    function ReceiveResponse(out reply: AnsiString) : boolean;

    // various helper functions
    procedure SetLastErrorNo;
    procedure SetLastErrorStr(const str: UnicodeString);
    procedure SetProgress(progress: integer);
    function ExtractXml(const data, elements: AnsiString; extractIndex: integer = 0; const nameElement: AnsiString = 'name'; const name: AnsiString = ''; resolveName: boolean = false; names: TPDAUnicodeString = nil) : AnsiString;
    function CheckListValue(var value: UnicodeString; const list, ids: TDAUnicodeString) : boolean;
    function CheckDoubleListValue(var value1: UnicodeString; const list1: TDAUnicodeString; const value2: UnicodeString; const list2, ids: TDAUnicodeString) : boolean;

    // attachment files
    function SendFile(fileHandle: THandle; fileSize: dword; base64: boolean) : boolean;

    // http get / post
    function Get(const url: AnsiString) : AnsiString;
    function InternalPost(const url: AnsiString; const mailFrom: UnicodeString; const fileHandles: TDANativeUInt; const fileSizes: TDACardinal; const fileSendAs, fileFields: TDAUnicodeString; const fields: IMEFields; out reply: AnsiString; cleanEmail, maybeBlockBase64: boolean) : boolean;
    function Post(const mailFrom: UnicodeString; const fields: IMEFields; const attachFiles, attachSendAs, attachFields: TDAUnicodeString) : boolean;

    // FogBugz
    function InitFogBugz : boolean;
    function FogBugzCall(const command: AnsiString; out reply: AnsiString; const paramNames: array of AnsiString; const params: array of UnicodeString) : boolean;
    function UploadBugToFogBugz(title, description, project, area, assignTo, version, computer, email, crc: UnicodeString; const fields: IMEFields; const attachFiles, attachSendAs, attachFields: TDAUnicodeString) : boolean;

    // BugZilla
    function InitBugZilla : boolean;
    function EncodeBugZillaParams(const paramNames, paramTypes: array of AnsiString; const paramValues: array of UnicodeString; const paramArrays: array of boolean) : AnsiString;
    function StartBugZillaCall(const command: AnsiString; logon: boolean; const params: AnsiString; fileSize : integer; out sendData: AnsiString; out extraDataSize: integer) : boolean;
    function FinishBugZillaCall(out reply: AnsiString) : boolean;
    function BugZillaCall(const command: AnsiString; out reply: AnsiString; logon: boolean; const params: AnsiString = '') : boolean;
    function VerifyBugZillaUser(const user: UnicodeString) : boolean;
    function UploadBugToBugZilla(title, description, project, area, assignTo, version, os, crc: UnicodeString; const attachFiles, attachSendAs, attachFields: TDAUnicodeString) : boolean;

    // Mantis
    function InitMantis : boolean;
    function StartMantisCall(const command: AnsiString; logon: boolean; const paramsNs1, paramsNs2: AnsiString; fileSize: integer; out sendData: AnsiString; out extraDataSize: integer) : boolean;
    function FinishMantisCall(out reply: AnsiString) : boolean;
    function MantisCall(const command: AnsiString; out reply: AnsiString; logon: boolean; const paramsNs1: AnsiString = ''; const paramsNs2: AnsiString = '') : boolean;
    function UploadBugToMantis(title, description, project, area, assignTo, version, os, crc: UnicodeString; const attachFiles, attachSendAs, attachFields: TDAUnicodeString) : boolean;
                                                                                  // FogBugz  BugZilla  Mantis
    property Version          : UnicodeString    read FVersion;                   //    +        +        +
    property Projects         : TDAUnicodeString read FProjects;                  //    +        +        +
    property Areas            : TDAUnicodeString read FAreas;                     //    +        +        +
    property AreaProjects     : TDAUnicodeString read FAreaProjects;              //    +        +        +
    property Categories       : TDAUnicodeString read FCategories;                //    +
    property Priorities       : TDAUnicodeString read FPriorities;                //    +        +        +
    property Severities       : TDAUnicodeString read FSeverities;                //             +        +
    property Oss              : TDAUnicodeString read FOss;                       //             +
    property Platforms        : TDAUnicodeString read FPlatforms;                 //             +
    property Versions         : TDAUnicodeString read FVersions;                  //             +        +
    property VersionProjects  : TDAUnicodeString read FVersionProjects;           //             +        +
    property Users            : TDAUnicodeString read FUsers;                     //    +                 +
    property UserProjects     : TDAUnicodeString read FUserProjects;              //                      +

    property LastErrorNo  : dword         read FLastErrorNo;
    property LastErrorStr : UnicodeString read FLastErrorStr;
  end;

var
  WinHttpOpen                           : function (userAgent: PWideChar; accessType: dword; proxyName, proxyBypass: PWideChar; flags: dword) : THandle; stdcall;
  WinHttpConnect                        : function (session: THandle; serverName: PWideChar; serverPort: word; reserved: dword) : THandle; stdcall;
  WinHttpOpenRequest                    : function (connect: THandle; verb, objectName, version, referrer: PWideChar; acceptTypes: pointer; flags: dword) : THandle; stdcall;
  WinHttpAddRequestHeaders              : function (request: THandle; headers: PWideChar; headersLen, modifiers: dword) : bool; stdcall;
  WinHttpSendRequest                    : function (internet: THandle; headers: PWideChar; headersLen: dword; optional: pointer; optionalLen, totalLen: dword; context: NativeUInt) : bool; stdcall;
  WinHttpGetIEProxyConfigForCurrentUser : function (proxyConfig: pointer) : bool; stdcall;
  WinHttpGetProxyForUrl                 : function (session: THandle; url: PWideChar; autoProxyOptions, proxyInfo: pointer) : bool; stdcall;
  WinHttpSetOption                      : function (internet: THandle; option: dword; buf: pointer; bufLen: dword) : bool; stdcall;
  WinHttpWriteData                      : function (internet: THandle; buf: pointer; writeLen: dword; out written: dword) : bool; stdcall;
  WinHttpReceiveResponse                : function (request: THandle; reserved: pointer) : bool; stdcall;
  WinHttpQueryHeaders                   : function (request: THandle; infoLevel: dword; name: PWideChar; buf: pointer; var bufLen: dword; index: pointer) : bool; stdcall;
  WinHttpQueryAuthSchemes               : function (request: THandle; out supportedSchemes, firstScheme, authTarget: dword) : bool; stdcall;
  WinHttpSetCredentials                 : function (request: THandle; authTargets, authScheme: dword; userName, password: PWideChar; authParams: pointer) : bool; stdcall;
  WinHttpQueryDataAvailable             : function (request: THandle; out bytesAvailable: dword) : bool; stdcall;
  WinHttpReadData                       : function (request: THandle; buf: pointer; readLen: dword; out read: dword) : bool; stdcall;
  WinHttpCloseHandle                    : function (internet: THandle) : bool; stdcall;

constructor TWinHttp.Create(const url: AnsiString; ssl: boolean; port: word; ignoreRedirect: boolean; const httpAuthUser, httpAuthPassword, bugTrackerUser, bugTrackerPassword: UnicodeString; const proxyServer, proxyBypass: AnsiString; const proxyUser, proxyPassword: UnicodeString; const settings: IMESettings; const pa: IProgressAlert);

  function AnsiToGlobalUnicode(const ansi: AnsiString) : pointer;
  var us1 : UnicodeString;
  begin
    if ansi <> '' then begin
      us1 := UnicodeString(ansi);
      result := pointer(GlobalAlloc(LPTR, Length(us1) * 2));
      Move(us1[1], result^, Length(us1) * 2);
    end else
      result := nil;
  end;

const WINHTTP_FLAG_SECURE             = $00800000;
      WINHTTP_ACCESS_TYPE_NAMED_PROXY = 3;
var dll : HMODULE;
    i1  : integer;
begin
  inherited Create;
  FServer := url;
  i1 := PosStrA('://', FServer);
  if i1 > 0 then
    Delete(FServer, 1, i1 + 2);
  i1 := PosStrA('/', FServer);
  if i1 > 0 then begin
    FUrl := Copy(FServer, i1, maxInt);
    Delete(FServer, i1, maxInt);
  end;
  if ssl then
    FSslFlags := WINHTTP_FLAG_SECURE;
  FPort := port;
  FIgnoreRedirect := ignoreRedirect;
  FHttpAuthUser := httpAuthUser;
  FHttpAuthPassword := httpAuthPassword;
  FBugTrackerUser := bugTrackerUser;
  FBugTrackerPassword := bugTrackerPassword;
  FProxyUser := proxyUser;
  FProxyPassword := proxyPassword;
  FSettings := settings;
  FPA := pa;
  if FPA = nil then begin
    FPA := NewProgressAlert('');
    FPA.AddArea(1000);
  end;
  if @WinHttpOpen = nil then begin
    dll := LoadLibrary('winhttp.dll');
    WinHttpOpen                           := GetProcAddress(dll, 'WinHttpOpen'                          );
    WinHttpConnect                        := GetProcAddress(dll, 'WinHttpConnect'                       );
    WinHttpOpenRequest                    := GetProcAddress(dll, 'WinHttpOpenRequest'                   );
    WinHttpAddRequestHeaders              := GetProcAddress(dll, 'WinHttpAddRequestHeaders'             );
    WinHttpSendRequest                    := GetProcAddress(dll, 'WinHttpSendRequest'                   );
    WinHttpGetIEProxyConfigForCurrentUser := GetProcAddress(dll, 'WinHttpGetIEProxyConfigForCurrentUser');
    WinHttpGetProxyForUrl                 := GetProcAddress(dll, 'WinHttpGetProxyForUrl'                );
    WinHttpSetOption                      := GetProcAddress(dll, 'WinHttpSetOption'                     );
    WinHttpWriteData                      := GetProcAddress(dll, 'WinHttpWriteData'                     );
    WinHttpReceiveResponse                := GetProcAddress(dll, 'WinHttpReceiveResponse'               );
    WinHttpQueryHeaders                   := GetProcAddress(dll, 'WinHttpQueryHeaders'                  );
    WinHttpQueryAuthSchemes               := GetProcAddress(dll, 'WinHttpQueryAuthSchemes'              );
    WinHttpSetCredentials                 := GetProcAddress(dll, 'WinHttpSetCredentials'                );
    WinHttpQueryDataAvailable             := GetProcAddress(dll, 'WinHttpQueryDataAvailable'            );
    WinHttpReadData                       := GetProcAddress(dll, 'WinHttpReadData'                      );
    WinHttpCloseHandle                    := GetProcAddress(dll, 'WinHttpCloseHandle'                   );
  end;
  FProxyInfo.dwAccessType := WINHTTP_ACCESS_TYPE_NAMED_PROXY;
  FProxyInfo.lpszProxy := AnsiToGlobalUnicode(proxyServer);
  FProxyInfo.lpszProxyBypass := AnsiToGlobalUnicode(proxyBypass);
end;

destructor TWinHttp.Destroy;
begin
  if FRequest                   <> 0   then WinHttpCloseHandle(FRequest);
  if FConnect                   <> 0   then WinHttpCloseHandle(FConnect);
  if FSession                   <> 0   then WinHttpCloseHandle(FSession);
  if FProxyInfo.lpszProxy       <> nil then GlobalFree(HGLOBAL(FProxyInfo.lpszProxy));
  if FProxyInfo.lpszProxyBypass <> nil then GlobalFree(HGLOBAL(FProxyInfo.lpszProxyBypass));
  if FPA                        <> nil then FPA.Close;
  inherited Destroy;
end;

// low level connection functions

function TWinHttp.Connect : boolean;
const WINHTTP_ACCESS_TYPE_DEFAULT_PROXY = 0;
begin
  if FSession = 0 then begin
    if @WinHttpOpen <> nil then
      FSession := WinHttpOpen('madExcept/4.0', WINHTTP_ACCESS_TYPE_DEFAULT_PROXY, nil, nil, 0);
    if FSession <> 0 then
      FConnect := WinHttpConnect(FSession, PWideChar(UnicodeString(FServer)), FPort, 0);
    result := FConnect <> 0;
    if not result then
      SetLastErrorNo;
  end else
    result := true;
end;

function TWinHttp.OpenRequest(const url, verb: AnsiString) : boolean;
const SECURITY_FLAG_IGNORE_UNKNOWN_CA        = $00000100;
      SECURITY_FLAG_IGNORE_CERT_DATE_INVALID = $00002000;
      SECURITY_FLAG_IGNORE_CERT_CN_INVALID   = $00001000;
      WINHTTP_OPTION_SECURITY_FLAGS          = 31;
      WINHTTP_OPTION_PROXY                   = 38;
      WINHTTP_OPTION_DISABLE_FEATURE         = 63;
      WINHTTP_DISABLE_REDIRECTS              = 2;
      WINHTTP_AUTH_TARGET_SERVER             = $00000000;
var flags : dword;
begin
  if Connect then begin
    if FRequest <> 0 then
      WinHttpCloseHandle(FRequest);
    FRequest := WinHttpOpenRequest(FConnect, PWideChar(UnicodeString(verb)), PWideChar(UnicodeString(url)), nil, nil, nil, FSslFlags);
    result := FRequest <> 0;
    if not RequireAuthenticSsl then begin
      flags := SECURITY_FLAG_IGNORE_CERT_CN_INVALID or SECURITY_FLAG_IGNORE_CERT_DATE_INVALID or SECURITY_FLAG_IGNORE_UNKNOWN_CA;
      WinHttpSetOption(FRequest, WINHTTP_OPTION_SECURITY_FLAGS, @flags, sizeOf(flags));
    end;
    if not EnableRedirection then begin
      flags := WINHTTP_DISABLE_REDIRECTS;
      WinHttpSetOption(FRequest, WINHTTP_OPTION_DISABLE_FEATURE, @flags, sizeOf(flags));
    end;
    if result and (FProxyInfo.lpszProxy <> nil) then
      WinHttpSetOption(FRequest, WINHTTP_OPTION_PROXY, @FProxyInfo, sizeof(FProxyInfo));
    if FServerAuthScheme <> 0 then
      FRetrySend := WinHttpSetCredentials(FRequest, WINHTTP_AUTH_TARGET_SERVER, FServerAuthScheme, PWideChar(FHttpAuthUser), PWideChar(FHttpAuthPassword), nil);
    if not result then
      SetLastErrorNo;
  end else
    result := false;
end;

function TWinHttp.AddHeaderData(const headerData: AnsiString) : boolean;
const WINHTTP_ADDREQ_FLAG_ADD = $20000000;
begin
  result := WinHttpAddRequestHeaders(FRequest, PWideChar(UnicodeString(headerData)), dword(-1), WINHTTP_ADDREQ_FLAG_ADD);
  if not result then
    SetLastErrorNo;
end;

function TWinHttp.SendRequest(sendData: AnsiString = ''; sizeOfAttachments: dword = 0) : boolean;
const WINHTTP_AUTH_TARGET_PROXY    = $00000001;
      ERROR_WINHTTP_SECURE_FAILURE = 12175;
var len : dword;
begin
  FRetrySend := false;
  if FProxyAuthScheme <> 0 then
    FRetrySend := WinHttpSetCredentials(FRequest, WINHTTP_AUTH_TARGET_PROXY, FProxyAuthScheme, PWideChar(FProxyUser), PWideChar(FProxyPassword), nil);
  result := WinHttpSendRequest(FRequest, nil, 0, nil, 0, dword(Length(sendData)) + sizeOfAttachments, 0);
  if (not result) and (GetLastError <> ERROR_WINHTTP_SECURE_FAILURE) and (not FProxyDone) and (FProxyInfo.lpszProxy = nil) then begin
    FProxyDone := true;
    if AutoConfigProxy then
      result := WinHttpSendRequest(FRequest, nil, 0, nil, 0, dword(Length(sendData)) + sizeOfAttachments, 0);
  end;
  if result and (sendData <> '') then
    result := WinHttpWriteData(FRequest, pointer(sendData), Length(sendData), len);
  if not result then
    SetLastErrorNo;
end;

function TWinHttp.AutoConfigProxy : boolean;
const WINHTTP_OPTION_PROXY            = 38;
      WINHTTP_AUTOPROXY_AUTO_DETECT   = $00000001;
      WINHTTP_AUTOPROXY_CONFIG_URL    = $00000002;
      WINHTTP_AUTO_DETECT_TYPE_DHCP   = $00000001;
      WINHTTP_AUTO_DETECT_TYPE_DNS_A  = $00000002;
      WINHTTP_OPTION_USERNAME         = $1000;
      WINHTTP_OPTION_PASSWORD         = $1001;
      WINHTTP_OPTION_PROXY_USERNAME   = $1002;
      WINHTTP_OPTION_PROXY_PASSWORD   = $1003;
type
  TWinHttpCurrentUserIeProxyConfig = record
    fAutoDetect       : bool;
    lpszAutoConfigUrl : PWideChar;
    lpszProxy         : PWideChar;
    lpszProxyBypass   : PWideChar;
  end;
  TWinHttpAutoProxyOptions = record
    dwFlags                : dword;
    dwAutoDetectFlags      : dword;
    lpszAutoConfigUrl      : PWideChar;
    lpvReserved            : pointer;
    dwReserved             : dword;
    fAutoLogonIfChallenged : bool;
  end;
var proxyConfig : TWinHttpCurrentUserIeProxyConfig;
    autoProxy   : TWinHttpAutoProxyOptions;
    s1          : UnicodeString;
begin
  ZeroMemory(@proxyConfig, sizeOf(proxyConfig));
  ZeroMemory(@autoProxy, sizeOf(autoProxy));
  if WinHttpGetIEProxyConfigForCurrentUser(@proxyConfig) and (proxyConfig.lpszProxy <> nil) then begin
    FProxyInfo.lpszProxy := proxyConfig.lpszProxy;
    FProxyInfo.lpszProxyBypass := proxyConfig.lpszProxyBypass;
  end else begin
    autoProxy.dwFlags := WINHTTP_AUTOPROXY_AUTO_DETECT;
    if proxyConfig.lpszAutoConfigUrl <> nil then
      autoProxy.dwFlags := autoProxy.dwFlags or WINHTTP_AUTOPROXY_CONFIG_URL;
    autoProxy.dwAutoDetectFlags := WINHTTP_AUTO_DETECT_TYPE_DHCP or WINHTTP_AUTO_DETECT_TYPE_DNS_A;
    autoProxy.lpszAutoConfigUrl := proxyConfig.lpszAutoConfigUrl;
    autoProxy.fAutoLogonIfChallenged := true;
    if FSslFlags <> 0 then
      s1 := 'https://'
    else
      s1 := 'http://';
    try
      WinHttpGetProxyForUrl(FSession, PWideChar(s1 + UnicodeString(FServer + FUrl)), @autoProxy, @FProxyInfo);
    except end;
  end;
  if proxyConfig.lpszAutoConfigUrl <> nil then
    GlobalFree(HGLOBAL(proxyConfig.lpszAutoConfigUrl));
  result := FProxyInfo.lpszProxy <> nil;
  if result then
    WinHttpSetOption(FRequest, WINHTTP_OPTION_PROXY, @FProxyInfo, sizeof(FProxyInfo));
end;

function TWinHttp.SendData(const data: AnsiString) : boolean;
var len : dword;
begin
  result := WinHttpWriteData(FRequest, pointer(data), Length(data), len);
  if not result then
    SetLastErrorNo;
end;

function TWinHttp.ReceiveResponse(out reply: AnsiString) : boolean;

  function ChooseAuthScheme(supportedSchemes: dword) : dword;
  const WINHTTP_AUTH_SCHEME_BASIC       = $00000001;
        WINHTTP_AUTH_SCHEME_NTLM        = $00000002;
        WINHTTP_AUTH_SCHEME_PASSPORT    = $00000004;
        WINHTTP_AUTH_SCHEME_DIGEST      = $00000008;    
        WINHTTP_AUTH_SCHEME_NEGOTIATE   = $00000010;
  begin
    if      supportedSchemes and WINHTTP_AUTH_SCHEME_NEGOTIATE <> 0 then result := WINHTTP_AUTH_SCHEME_NEGOTIATE
    else if supportedSchemes and WINHTTP_AUTH_SCHEME_NTLM      <> 0 then result := WINHTTP_AUTH_SCHEME_NTLM
    else if supportedSchemes and WINHTTP_AUTH_SCHEME_PASSPORT  <> 0 then result := WINHTTP_AUTH_SCHEME_PASSPORT
    else if supportedSchemes and WINHTTP_AUTH_SCHEME_DIGEST    <> 0 then result := WINHTTP_AUTH_SCHEME_DIGEST
    else if supportedSchemes and WINHTTP_AUTH_SCHEME_BASIC     <> 0 then result := WINHTTP_AUTH_SCHEME_BASIC
    else                                                                 result := 0;
  end;

const WINHTTP_QUERY_STATUS_CODE    = 19;
      WINHTTP_QUERY_LOCATION       = 33;
      WINHTTP_QUERY_FLAG_NUMBER    = $20000000;
      ERROR_WINHTTP_RESEND_REQUEST = 12032;
      WINHTTP_AUTH_TARGET_SERVER   = $00000000;
var len         : dword;
    status      : dword;
    supSchemes  : dword;
    firstScheme : dword;
    authTarget  : dword;
    buf         : AnsiString;
begin
  reply := '';
  result := false;
  if WinHttpReceiveResponse(FRequest, nil) then begin
    len := 4;
    if WinHttpQueryHeaders(FRequest, WINHTTP_QUERY_STATUS_CODE or WINHTTP_QUERY_FLAG_NUMBER, nil, @status, len, nil) then
      case status of
        200 : begin
                FAuthAccepted := FAuthRequested;
                result := true;
              end;
        301..303 : begin
                len := 0;
                if (not WinHttpQueryHeaders(FRequest, WINHTTP_QUERY_LOCATION, nil, nil, len, nil)) and (len > 0) and (GetLastError = ERROR_INSUFFICIENT_BUFFER) then begin
                  SetLength(buf, len);
                  if WinHttpQueryHeaders(FRequest, WINHTTP_QUERY_LOCATION, nil, pointer(buf), len, nil) then begin
                    LastRedirectURL := AnsiString(UnicodeString(PWideChar(pointer(buf))));
                    if FollowRedirect and (not FIgnoreRedirect) then
                      ShellExecuteA(0, nil, PAnsiChar(LastRedirectURL), nil, nil, SW_SHOWNORMAL);
                    FAuthAccepted := FAuthRequested;
                    result := true;
                  end;
                end;
              end;
        401 : begin
                // server authentication
                if FAuthRequested then
                  FAuthAccepted := false
                else
                  FAuthRequested := true;
                if (not FServerAuthDone) and (FHttpAuthUser <> '') and WinHttpQueryAuthSchemes(FRequest, supSchemes, firstScheme, authTarget) then begin
                  FServerAuthDone := true;
                  FServerAuthScheme := ChooseAuthScheme(supSchemes);
                  if FServerAuthScheme <> 0 then
                    FRetrySend := WinHttpSetCredentials(FRequest, WINHTTP_AUTH_TARGET_SERVER, FServerAuthScheme, PWideChar(FHttpAuthUser), PWideChar(FHttpAuthPassword), nil);
                end;
              end;
        407 : if (not FProxyAuthDone) and (FProxyUser <> '') and WinHttpQueryAuthSchemes(FRequest, supSchemes, firstScheme, authTarget) then begin
                // proxy authentication
                FProxyAuthDone := true;
                FProxyAuthScheme := ChooseAuthScheme(supSchemes);
                FRetrySend := FProxyAuthScheme <> 0;
              end;
      end;
    if result then begin
      while WinHttpQueryDataAvailable(FRequest, len) and (len > 0) do begin
        SetLength(buf, len);
        if (not WinHttpReadData(FRequest, pointer(buf), len, len)) or (len <> dword(Length(buf))) then
          break;
        reply := reply + buf;
      end;
      // XML defines the following 5 special chars
      ReplaceTextA(reply, '&quot;', '"');
      ReplaceTextA(reply, '&amp;',  '&');
      ReplaceTextA(reply, '&apos;', '''');
      ReplaceTextA(reply, '&lt;',   '<');
      ReplaceTextA(reply, '&gt;',   '>');
    end;
  end else begin
    FRetrySend := (FServerAuthScheme = 0) and (FProxyAuthScheme = 0) and (GetLastError = ERROR_WINHTTP_RESEND_REQUEST);
    SetLastErrorNo;
  end;
end;

// various helper functions

procedure TWinHttp.SetLastErrorNo;
begin
  FLastErrorNo := GetLastError;
  if FLastErrorNo = 0 then
    FLastErrorStr := ''
  else
    FLastErrorStr := ErrorCodeToStrW(FLastErrorNo);
  LastHttpErrorNo := FLastErrorNo;
  LastHttpErrorStr := FLastErrorStr;
end;

procedure TWinHttp.SetLastErrorStr(const str: UnicodeString);
begin
  if str = '' then
    FLastErrorNo := 0
  else
    FLastErrorNo := dword(-1);
  FLastErrorStr := str;
  LastHttpErrorNo := FLastErrorNo;
  LastHttpErrorStr := FLastErrorStr;
end;

procedure TWinHttp.SetProgress(progress: integer);
begin
  if FPA <> nil then
    FPA.Position := progress;
end;

function TWinHttp.ExtractXml(const data, elements: AnsiString; extractIndex: integer = 0; const nameElement: AnsiString = 'name'; const name: AnsiString = ''; resolveName: boolean = false; names: TPDAUnicodeString = nil) : AnsiString;

  function ExtractXml2(const data, elements, name: AnsiString; resolveName: boolean; names: TPDAUnicodeString; count, index, extractIndex: integer; startPos, endPos: integer; var output: AnsiString) : boolean;

    function ExtractResult(startPos, endPos: integer) : AnsiString;
    begin
      startPos := PosStrA('>', data, startPos - 1) + 1;
      result := Copy(data, startPos, endPos - startPos);
      TrimStrA(result);
      if PosStrIs1A('<![CDATA[', result) then
        result := Copy(result, 10, Length(result) - 12);
    end;

  var level   : integer;
      pos     : integer;
      start   : integer;
      i1, i2  : integer;
      element : AnsiString;
      name_   : AnsiString;
  begin
    result := false;
    if extractIndex = 0 then
      extractIndex := count;
    level := 0;
    start := startPos;
    pos := startPos - 1;
    element := {$ifdef d6} SubStrA {$else} SubStr {$endif} (elements, index);
    Delete(element, 1, 1);
    while true do begin
      i1 := pos + Length(elements) + 1;
      if i1 > endPos then
        break;
      pos := {$ifdef d6} PosTextA {$else} PosText {$endif} (element, data, pos + 2, endPos);
      if pos = 0 then
        break;
      if data[pos - 1] = '<' then begin
        inc(level);
        if level = 1 then
          start := pos;
      end else
        if (pos > 2) and (data[pos - 1] = '/') and (data[pos - 2] = '<') then begin
          if level = 1 then
            if index < count then begin
              result := ExtractXml2(data, elements, name, resolveName, names, count, index + 1, extractIndex, start, pos, output);
              if result then begin
                if index = extractIndex then
                  output := ExtractResult(start + Length(element), pos - 2);
                if (names = nil) or (index < count - 1) then
                  break;
              end;
            end else
              if (name <> '') or (names <> nil) then begin
                i1 := {$ifdef d6} PosTextA {$else} PosText {$endif} ('<' + nameElement, data, start, pos);
                if (i1 > 0) or (nameElement = '') then begin
                  i2 := {$ifdef d6} PosTextA {$else} PosText {$endif} ('</' + nameElement, data, i1 + Length(nameElement) + 2, pos);
                  if (i2 > 0) or (nameElement = '') then begin
                    if nameElement = '' then
                      name_ := ExtractResult(start, pos - 2)
                    else
                      name_ := ExtractResult(i1 + Length(nameElement) + 2, i2);
                    if ((not resolveName) or (IsTextEqualA(name_, nameElement) and ExtractXml2(data, '<string>', '', false, nil, 1, 1, 1, i2 + Length(nameElement) + 3, pos, name_))) then
                      if (name <> '') and {$ifdef d6} IsTextEqualA {$else} IsTextEqual {$endif}(name, name_) then begin
                        if index = extractIndex then
                          output := ExtractResult(start + Length(element), pos - 2);
                        result := true;
                        break;
                      end else
                        if names <> nil then begin
                          result := true;
                          SetLength(names^, Length(names^) + 1);
                          names^[high(names^)] := DecodeUtf8(name_);
                        end;
                  end;
                end;
              end else begin
                result := true;
                output := ExtractResult(start + Length(element), pos - 2);
                break;
              end;
          dec(level);
        end;
    end;
  end;

begin
  if names <> nil then
    names^ := nil;
  if not ExtractXml2(data, elements, name, resolveName, names, SubStrCountA(elements), 1, extractIndex, 1, maxInt, result) then
    result := '';
end;

function TWinHttp.CheckListValue(var value: UnicodeString; const list, ids: TDAUnicodeString) : boolean;
var i1 : integer;
begin
  result := false;
  for i1 := 0 to high(list) do
    if IsTextEqualW(value, list[i1]) then begin
      result := true;
      if ids <> nil then
        value := ids[i1]
      else
        value := list[i1];
      break;
    end;
  if (not result) and (list <> nil) then
    if ids <> nil then
      value := ids[0]
    else
      value := list[0];
end;

function TWinHttp.CheckDoubleListValue(var value1: UnicodeString; const list1: TDAUnicodeString; const value2: UnicodeString; const list2, ids: TDAUnicodeString) : boolean;
var i1 : integer;
begin
  result := false;
  for i1 := 0 to high(list1) do
    if IsTextEqualW(value1, list1[i1]) and IsTextEqualW(value2, list2[i1]) then begin
      result := true;
      if ids <> nil then
        value1 := ids[i1]
      else
        value1 := list1[i1];
      break;
    end;
  if not result then
    for i1 := 0 to high(list1) do
      if IsTextEqualW(value2, list2[i1]) then begin
        if ids <> nil then
          value1 := ids[i1]
        else
          value1 := list1[i1];
        break;
      end;
end;

// attachment files

function TWinHttp.SendFile(fileHandle: THandle; fileSize: dword; base64: boolean) : boolean;
var blockSize : dword;
    c1, c2    : dword;
    buf       : AnsiString;
begin
  result := true;
  SetFilePointer(fileHandle, 0, nil, FILE_BEGIN);
  c1 := fileSize;
  if base64 then
    blockSize := 1536
  else
    blockSize := 2048;
  SetLength(buf, blockSize);
  while c1 > 0 do begin
    if c1 < blockSize then
      SetLength(buf, c1);
    if (not ReadFile(fileHandle, pointer(buf)^, Length(buf), c2, nil)) or (c2 <> dword(Length(buf))) then begin
      result := false;
      break;
    end;
    if base64 then
      result := SendData(Encode(buf))
    else
      result := SendData(buf);
    if not result then
      break;
    dec(c1, c2);
    SetProgress((fileSize - c1) * 1000 div fileSize);
  end;
end;

// http get / post

function TWinHttp.Get(const url: AnsiString) : AnsiString;
begin
  result := '';
  if OpenRequest(url, 'GET') then
    while SendRequest and (not ReceiveResponse(result)) and FRetrySend do
      ;
end;

function TWinHttp.InternalPost(const url: AnsiString; const mailFrom: UnicodeString; const fileHandles: TDANativeUInt; const fileSizes: TDACardinal; const fileSendAs, fileFields: TDAUnicodeString; const fields: IMEFields; out reply: AnsiString; cleanEmail, maybeBlockBase64: boolean) : boolean;

  function UnicodeToAnsi(const unicode: UnicodeString) : AnsiString;
  begin
    if ForceUtf8 or IsTrueUnicodeString(unicode) then
      result := '=?UTF-8?B?' + Encode(EncodeUtf8(unicode)) + '?='
    else
      result := AnsiString(unicode);
  end;

  procedure ClearEmail(const fields: IMEFields; const item: UnicodeString);
  var s1 : UnicodeString;
  begin
    s1 := fields[item];
    if s1 <> '' then begin
      s1 := UnicodeString(FormatMailAddr(s1, false));
      KillCharsW(s1, ['<', '>']);
      fields[item] := s1;
    end;
  end;

var size       : dword;
    attFiles   : TDAAnsiString;
    attFields  : TDAAnsiString;
    i1         : integer;
    as1        : AnsiString;
    data       : AnsiString;
    charset    : AnsiString;
    encoding   : AnsiString;
    area, pos  : integer;
begin
  result := false;
  reply := '';
  if fields <> nil then begin
    if cleanEmail and HttpUploadCleanEmail then begin
      ClearEmail(fields, 'MailFrom');
      ClearEmail(fields, 'MailAddr');
    end;
    for i1 := 0 to fields.ItemCount - 1 do begin
      if ForceUtf8 or IsTrueUnicodeString(fields[fields.Items[i1]]) then begin
        charset := 'utf-8';
        encoding := 'base64';
        as1 := EncodeUtf8(fields[fields.Items[i1]]);
        if not (maybeBlockBase64 and DontBase64HttpUpload) then
          as1 := Encode(as1);
      end else begin
        charset := 'iso-8859-1';
        encoding := '8bit';
        as1 := AnsiString(fields[fields.Items[i1]]);
      end;
      data := data + #$D#$A +
              '--' + AnsiString(CBoundary) + #$D#$A +
              'Content-Disposition: form-data; name="' + UnicodeToAnsi(fields.Items[i1]) + '"' + #$D#$A +
              'Content-Type: text/plain; charset="' + charset + '"' + #$D#$A;
      if not (maybeBlockBase64 and DontBase64HttpUpload) then
        data := data + 'Content-Transfer-Encoding: ' + encoding + #$D#$A;
      data := data + #$D#$A + as1;
    end;
  end;
  size := 0;
  if fileHandles <> nil then begin
    SetLength(attFiles, Length(fileHandles));
    SetLength(attFields, Length(fileHandles));
    for i1 := 0 to high(fileHandles) do
      if fileHandles[i1] <> INVALID_HANDLE_VALUE then begin
        attFiles[i1] := UnicodeToAnsi(fileSendAs[i1]);
        attFields[i1] := UnicodeToAnsi(fileFields[i1]);
        size := size + fileSizes[i1] + 102 + dword(Length(AnsiString(CBoundary)) + Length(attFiles[i1]) + Length(attFields[i1]));
      end;
  end;
  size := size + 4 + dword(Length(AnsiString(CBoundary))) + 4;
  if OpenRequest(url, 'POST') then begin
    AddHeaderData('Content-Type: multipart/form-data; boundary=' + AnsiString(CBoundary));
    if mailFrom <> '' then
      AddHeaderData('From: ' + FormatMailAddr(mailFrom, false));
    area := FPA.CurrentArea;
    pos := FPA.Position;
    repeat
      FPA.CurrentArea := area;
      FPA.Position := pos;
      result := SendRequest(data, size);
      if result then
        for i1 := 0 to high(fileHandles) do
          if fileHandles[i1] <> INVALID_HANDLE_VALUE then begin
            result := SendData(#$D#$A + '--' + AnsiString(CBoundary) + #$D#$A +
                               'Content-Disposition: form-data; name="' + attFields[i1] + '"; filename="' + attFiles[i1] + '"' + #$D#$A +
                               'Content-Type: application/octet-stream' + #$D#$A + #$D#$A) and
                      SendFile(fileHandles[i1], fileSizes[i1], false);
            FPA.AreaDone;
            if not result then
              break;
          end;
      result := result and SendData(#$D#$A + '--' + AnsiString(CBoundary) + '--' + #$D#$A);
      if result then begin
        if ReceiveResponse(reply) then
          break;
        result := FRetrySend;
      end;
    until not result;
  end;
end;

function TWinHttp.Post(const mailFrom: UnicodeString; const fields: IMEFields; const attachFiles, attachSendAs, attachFields: TDAUnicodeString) : boolean;
var fileCount   : integer;
    fileHandles : TDANativeUInt;
    fileSizes   : TDACardinal;
    s1          : AnsiString;
begin
  result := false;
  if OpenAttachFiles(FPA, FSettings, attachFiles, fileHandles, fileSizes, fileCount, false, false) then begin
    FPA.AreaDone;
    result := InternalPost(FUrl, mailFrom, fileHandles, fileSizes, attachSendAs, attachFields, fields, s1, true, true);
    LastHttpPostReply := s1;
    CloseAttachFiles(fileHandles);
  end;
end;

// FogBugz

function TWinHttp.InitFogBugz : boolean;
var s1, s2 : AnsiString;
    token  : UnicodeString;
begin
  if not FServerOk then begin
    s1 := Get(FUrl + '/api.xml');
    if s1 <> '' then begin
      s2 := ExtractXml(s1, '<minversion>');
      FServerOk := StrToIntExA(false, PAnsiChar(s2), Length(s2)) <= 8;
      FVersion := DecodeUtf8(ExtractXml(s1, '<version>'));
      FScript := ExtractXml(s1, '<url>');
      Delete(FScript, Length(FScript), 1);
      if FServerOk and (FScript <> '') then begin
        SetProgress(111);
        FScript := '/' + FScript;
        if FogBugzCall('logon', s1, ['email', 'password'], [FBugTrackerUser, FBugTrackerPassword]) then begin
          SetProgress(222);
          token := DecodeUtf8(ExtractXml(s1, '<token>'));
          FLogonOk := token <> '';
          if FLogonOk and FogBugzCall('listProjects', s1, ['fWrite', 'token'], ['1', token]) then begin
            SetProgress(333);
            ExtractXml(s1, '<project>', 1, 'sProject', '', false, @FProjects);
            if (FProjects <> nil) and FogBugzCall('listAreas', s1, ['fWrite', 'token'], ['1', token]) then begin
              SetProgress(444);
              ExtractXml(s1, '<area>', 1, 'sArea', '', false, @FAreas);
              ExtractXml(s1, '<area>', 1, 'sProject', '', false, @FAreaProjects);
              if FogBugzCall('listCategories', s1, ['token'], [token]) then
                ExtractXml(s1, '<category>', 1, 'sCategory', '', false, @FCategories);
              SetProgress(555);
              if FogBugzCall('listPriorities', s1, ['token'], [token]) then
                ExtractXml(s1, '<priority>', 1, 'sPriority', '', false, @FPriorities);
              SetProgress(666);
              if FogBugzCall('listPeople', s1, ['token'], [token]) then
                ExtractXml(s1, '<person>', 1, 'sFullName', '', false, @FUsers);
              SetProgress(777);
            end;
            FogBugzCall('logoff', s1, ['token'], [token]);
            SetProgress(888);
          end;
        end;
      end;
    end;
  end;
  result := FServerOk and FLogonOk;
end;

function TWinHttp.FogBugzCall(const command: AnsiString; out reply: AnsiString; const paramNames: array of AnsiString; const params: array of UnicodeString) : boolean;
var s1 : AnsiString;
    i1 : integer;
begin
  s1 := FUrl + FScript + '?cmd=' + command;
  for i1 := 0 to high(paramNames) do
    s1 := s1 + '&' + paramNames[i1] + '=' + EncodeStr(EncodeUtf8(params[i1]), CEncodeSmtp, '%');
  reply := Get(s1);
  if reply <> '' then begin
    SetLastErrorStr(DecodeUtf8(ExtractXml(reply, '<error')));
    if FLastErrorStr = '' then
      reply := ExtractXml(reply, '<response>')
    else
      reply := '';
  end;
  result := reply <> '';
end;

function TWinHttp.UploadBugToFogBugz(title, description, project, area, assignTo, version, computer, email, crc: UnicodeString; const fields: IMEFields; const attachFiles, attachSendAs, attachFields: TDAUnicodeString) : boolean;

  procedure AddFields(const fieldNames, fieldValues: array of UnicodeString);
  var i1 : integer;
  begin
    for i1 := 0 to high(fieldNames) do
      fields[fieldNames[i1]] := fieldValues[i1];
  end;

var fileCount   : integer;
    fileHandles : TDANativeUInt;
    fileSizes   : TDACardinal;
    s1          : AnsiString;
    token       : UnicodeString;
    category    : UnicodeString;
    i1, i2      : integer;
    fieldNames  : TDAUnicodeString;
begin
  result := false;
  if OpenAttachFiles(FPA, FSettings, attachFiles, fileHandles, fileSizes, fileCount, false, false) then begin
    if InitFogBugz then begin
      if FogBugzCall('logon', s1, ['email', 'password'], [FBugTrackerUser, FBugTrackerPassword]) then begin
        token := DecodeUtf8(ExtractXml(s1, '<token>'));
        if token <> '' then begin
          SetLength(fieldNames, Length(fileHandles));
          i2 := 0;
          for i1 := 0 to high(fileHandles) do
            if fileHandles[i1] <> INVALID_HANDLE_VALUE then begin
              inc(i2);
              fieldNames[i1] := 'File' + IntToStrExW(i2);
            end;
          FPA.AreaDone;
          category := 'bug';
          if CheckListValue(project, FProjects, nil) then begin
            if not CheckDoubleListValue(area, FAreas, project, FAreaProjects, nil) then begin
              area := 'not spam';
              if not CheckDoubleListValue(area, FAreas, project, FAreaProjects, nil) then
                area := '';
            end;
          end else begin
            project := '';
            area := '';
          end;
          CheckListValue(category, FCategories, nil);
          if not CheckListValue(assignTo, FUsers, nil) then
            assignTo := '';
          AddFields(['cmd', 'token', 'sTitle', 'sEvent', 'sProject', 'sArea', 'sCategory', 'sPersonAssignedTo', 'sVersion', 'sComputer', 'sCustomerEmail', 'ixMailbox', 'sScoutDescription', 'nFileCount'          ],
                    ['new',  token,    title, description, project,    area,    category,            assignTo,    version,    computer,            email,     email,      crc,               IntToStrExW(fileCount)]);
          result := InternalPost(FUrl + FScript, '', fileHandles, fileSizes, attachSendAs, fieldNames, fields, s1, false, false) and (PosTextA('<case ixBug=', s1) > 0);
          FogBugzCall('logoff', s1, ['token'], [token]);
        end;
      end;
    end;
    CloseAttachFiles(fileHandles);
  end;
end;

// BugZilla

function TWinHttp.InitBugZilla : boolean;

  procedure FillDoubleLists(const data: AnsiString; const project: UnicodeString; const element: AnsiString; var list1, list2: TDAUnicodeString);
  var strs : TDAUnicodeString;
      i1   : integer;
  begin
    ExtractXml(ExtractXml(ExtractXml(data, '<struct>|<struct>|<member>', 2, 'name', EncodeUtf8(project), true), '<member>', 1, 'name', element), '<member>', 1, 'name', '', true, @strs);
    for i1 := 0 to high(strs) do begin
      SetLength(list1, Length(list1) + 1); list1[high(list1)] := strs[i1];
      SetLength(list2, Length(list2) + 1); list2[high(list2)] := project;
    end;
  end;

  function FillList(const data, element: AnsiString; var list: TDAUnicodeString) : boolean;
  begin
    ExtractXml(ExtractXml(ExtractXml(data, '<struct>|<array>|<value>|<member>', 3, 'name', element, true), '<member>', 1, 'name', 'values'), '<array>|<member>', 2, 'name', '', true, @list);
    result := list <> nil;
  end;

var s1 : AnsiString;
    i1 : integer;
begin
  if not FServerOk then begin
    FScript := '/xmlrpc.cgi';
    if BugZillaCall('Bugzilla.version', s1, false) then begin
      FVersion := DecodeUtf8(ExtractXml(ExtractXml(s1, '<member>', 1, 'name', 'version'), '<string>'));
      FServerOk := FVersion <> '';
      if FServerOk then begin
        SetProgress(167);
        FLogonOk := (FBugTrackerUser <> '') and (FBugTrackerPassword <> '') and BugZillaCall('Bugzilla.version', s1, true);
        SetProgress(333);
        if FLogonOk and BugZillaCall('Product.get_enterable_products', s1, false) then begin
          SetProgress(500);
          if BugZillaCall('Product.get', s1, false, ExtractXml(s1, '<struct>')) then begin
            SetProgress(667);
            ExtractXml(s1, '<struct>|<struct>|<member>', 3, 'name', '', true, @FProjects);
            if FProjects <> nil then begin
              FAreas := nil;
              FAreaProjects := nil;
              FVersions := nil;
              FVersionProjects := nil;
              for i1 := 0 to high(FProjects) do begin
                FillDoubleLists(s1, FProjects[i1], 'components', FAreas, FAreaProjects);
                FillDoubleLists(s1, FProjects[i1], 'versions', FVersions, FVersionProjects);
              end;
              if BugZillaCall('Bug.fields', s1, false) then begin
                FillList(s1, 'priority', FPriorities);
                if not FillList(s1, 'bug_severity', FSeverities) then
                  FillList(s1, 'severity', FSeverities);
                FillList(s1, 'op_sys', FOss);
                if not FillList(s1, 'rep_platform', FPlatforms) then
                  FillList(s1, 'platform', FPlatforms);
              end;
              SetProgress(833);
            end;
          end;
        end;
      end;
    end;
  end;
  result := FServerOk and FLogonOk;
end;

function TWinHttp.EncodeBugZillaParams(const paramNames, paramTypes: array of AnsiString; const paramValues: array of UnicodeString; const paramArrays: array of boolean) : AnsiString;
var i1 : integer;
begin
  result := '';
  for i1 := 0 to high(paramNames) do
    if paramValues[i1] <> '' then begin
      result := result + '<member><name>' + paramNames[i1] + '</name><value>';
      if paramArrays[i1] then
        result := result + '<array><data><value>';
      result := result + '<' + paramTypes[i1] + '>' + EncodeUtf8(paramValues[i1]) + '</' + paramTypes[i1] + '>';
      if paramArrays[i1] then
        result := result + '</value></data></array>';
      result := result + '</value></member>';
    end;
end;

function TWinHttp.StartBugZillaCall(const command: AnsiString; logon: boolean; const params: AnsiString; fileSize: integer; out sendData: AnsiString; out extraDataSize: integer) : boolean;
begin
  result := false;
  sendData := '<?xml version="1.0" encoding="UTF-8"?><methodCall><methodName>' + command + '</methodName><params><param><value><struct>';
  if logon then
    sendData := sendData + EncodeBugZillaParams(['Bugzilla_login', 'Bugzilla_password'], ['string', 'string'], [FBugTrackerUser, FBugTrackerPassword], [false, false]);
  sendData := sendData + params;
  if OpenRequest(FUrl + FScript, 'POST') then begin
    AddHeaderData('Content-Type: text/xml');
    FSendingFile := fileSize > 0;
    if FSendingFile then begin
      sendData := sendData + '<member><name>data</name><value><base64>';
      extraDataSize := ((fileSize + 2) div 3) * 4 + 73;
    end else
      extraDataSize := 47;
    result := SendRequest(sendData, extraDataSize);
  end;
end;

function TWinHttp.FinishBugZillaCall(out reply: AnsiString) : boolean;
var s1 : AnsiString;
begin
  result := false;
  if FSendingFile then
    s1 := '</base64></value></member>'
  else
    s1 := '';
  if SendData(s1 + '</struct></value></param></params></methodCall>') and ReceiveResponse(reply) and (reply <> '') then begin
    s1 := reply;
    reply := ExtractXml(s1, '<methodResponse>|<params>|<value>');
    if reply <> '' then
      result := true
    else
      SetLastErrorStr(DecodeUtf8(ExtractXml(ExtractXml(s1, '<fault>|<member>', 2, 'name', 'faultString'), '<string>')));
  end;
end;

function TWinHttp.BugZillaCall(const command: AnsiString; out reply: AnsiString; logon: boolean; const params: AnsiString = '') : boolean;
var sendData      : AnsiString;
    extraDataSize : integer;
begin
  result := false;
  if StartBugZillaCall(command, logon, params, 0, sendData, extraDataSize) then 
    repeat
      result := FinishBugZillaCall(reply);
    until result or (not FRetrySend) or (not SendRequest(sendData, extraDataSize));
end;

function TWinHttp.VerifyBugZillaUser(const user: UnicodeString) : boolean;
var s1 : AnsiString;
begin
  result := BugZillaCall('User.get', s1, true, EncodeBugZillaParams(['names'], ['string'], [user], [true])) and
            (ExtractXml(s1, '<array>|<value>') <> '');
end;

function TWinHttp.UploadBugToBugZilla(title, description, project, area, assignTo, version, os, crc: UnicodeString; const attachFiles, attachSendAs, attachFields: TDAUnicodeString) : boolean;
var s1, s2        : AnsiString;
    id            : AnsiString;
    i1            : integer;
    fileHandles   : TDANativeUInt;
    fileSizes     : TDACardinal;
    priority      : UnicodeString;
    severity      : UnicodeString;
    platform      : UnicodeString;
    sendData      : AnsiString;
    extraDataSize : integer;
    area_, pos    : integer;
begin
  result := false;
  if OpenAttachFiles(FPA, FSettings, attachFiles, fileHandles, fileSizes, i1, false, false) then begin
    if InitBugZilla then begin
      priority := 'P2';
      severity := 'normal';
      platform := 'PC';
      CheckListValue(project, FProjects, nil);
      CheckDoubleListValue(area, FAreas, project, FAreaProjects, nil);
      CheckDoubleListValue(version, FVersions, project, FVersionProjects, nil);
      if not CheckListValue(os, FOss, nil) then begin
        os := 'other';
        CheckListValue(os, FOss, nil);
      end;
      CheckListValue(priority, FPriorities, nil);
      CheckListValue(severity, FSeverities, nil);
      CheckListValue(platform, FPlatforms,  nil);
      KillCharsW(crc, [',', ' ']);
      s2 := EncodeBugZillaParams(['product', 'component', 'summary', 'version', 'description', 'op_sys', 'alias',  'priority', 'severity', 'platform', 'assigned_to'],
                                 ['string',  'string',    'string',  'string',  'string',      'string', 'string', 'string',   'string',   'string',   'string'     ],
                                 [ project,   area,        title,     version,   description,   os,       crc,      priority,   severity,   platform,   assignTo    ],
                                 [ false,     false,       false,     false,     false,         false,    false,    false,      false,      false,      false       ]);
      if BugZillaCall('Bug.create', s1, true, s2) then begin
        FPA.AreaDone;
        id := ExtractXml(ExtractXml(s1, '<member>', 1, 'name', 'id'), '<int>');
        if id <> '' then begin
          result := true;
          for i1 := 0 to high(attachFiles) do
            if (fileHandles[i1] <> INVALID_HANDLE_VALUE) and (fileSizes[i1] > 0) then begin
              s2 := EncodeBugZillaParams(['exclude_fields', 'ids',              'file_name',       'summary',        'content_type'               ],
                                         ['string',         'int',              'string',          'string',         'string'                     ],
                                         ['data',            UnicodeString(id),  attachSendAs[i1], attachSendAs[i1], GetMimeType(attachSendAs[i1])],
                                         [ true,             true,               false,            false,            false                        ]);
              if StartBugZillaCall('Bug.add_attachment', true, s2, fileSizes[i1], sendData, extraDataSize) then begin
                area_ := FPA.CurrentArea;
                pos := FPA.Position;
                repeat
                  FPA.CurrentArea := area_;
                  FPA.Position := pos;
                  result := SendFile(fileHandles[i1], fileSizes[i1], true) and FinishBugZillaCall(s1);
                until result or (not FRetrySend) or (not SendRequest(sendData, extraDataSize));
              end;
              FPA.AreaDone;
              if not result then
                break;
            end;
        end;
      end;
    end;
    CloseAttachFiles(fileHandleS);
  end;
end;

// Mantis

function TWinHttp.InitMantis : boolean;

  procedure FillMultiLists(triple: boolean; const strs1, strs2: TDAUnicodeString; const project: UnicodeString; var list1, list2, list3: TDAUnicodeString);
  var i1 : integer;
  begin
    for i1 := 0 to high(strs1) do begin
      SetLength(list1, Length(list1) + 1); list1[high(list1)] := strs1[i1];
      if triple then
        SetLength(list2, Length(list2) + 1); list2[high(list2)] := strs2[i1];
      SetLength(list3, Length(list3) + 1); list3[high(list3)] := project;
    end;
  end;

  procedure ExtractProjects(s1: AnsiString; var projects, projectIds: TDAUnicodeString);

    procedure InternalExtractProjects(s1: AnsiString; var projects, projectIds: TDAUnicodeString);
    var strs1, strs2, strs3 : TDAUnicodeString;
        count               : integer;
        i1, i2              : integer;
    begin
      projects := nil;
      projectIds := nil;
      s1 := '<item>' + s1 + '</item>';
      ExtractXml(s1, '<item', 1, 'name', '', false, @strs1);
      ExtractXml(s1, '<item', 1, 'id',   '', false, @strs2);
      if (Length(strs1) = 1) and (Length(strs2) = 1) then begin
        ExtractXml(s1, '<subprojects|<item', 1, '', '', false, @strs3);
        if strs3 <> nil then begin
          SetLength(projects, 32);
          SetLength(projectIds, 32);
          projects[0] := strs1[0];
          projectIds[0] := strs2[0];
          count := 1;
          for i1 := 0 to high(strs3) do begin
            InternalExtractProjects(AnsiString(strs3[i1]), strs1, strs2);
            for i2 := 0 to high(strs1) do begin
              if count = Length(projects) then begin
                SetLength(projects, count + 32);
                SetLength(projectIds, count + 32);
              end;
              projects[count] := projects[0] + '/' + strs1[i2];
              projectIds[count] := strs2[i2];
              inc(count);
            end;
          end;
          SetLength(projects, count);
          SetLength(projectIds, count);
        end else begin
          projects := strs1;
          projectIds := strs2;
        end;
      end;
    end;

  var strs1, strs2, strs3 : TDAUnicodeString;
      count               : integer;
      i1, i2              : integer;
  begin
    projects := nil;
    projectIds := nil;
    ExtractXml(s1, '<item', 1, '', '', false, @strs3);
    if strs3 <> nil then begin
      SetLength(projects, 32);
      SetLength(projectIds, 32);
      count := 0;
      for i1 := 0 to high(strs3) do begin
        InternalExtractProjects(AnsiString(strs3[i1]), strs1, strs2);
        for i2 := 0 to high(strs1) do begin
          if count = Length(projects) then begin
            SetLength(projects, count + 32);
            SetLength(projectIds, count + 32);
          end;
          projects[count] := strs1[i2];
          projectIds[count] := strs2[i2];
          inc(count);
        end;
      end;
      SetLength(projects, count);
      SetLength(projectIds, count);
    end;
  end;

var s1    : AnsiString;
    i1    : integer;
    strs1 : TDAUnicodeString;
    strs2 : TDAUnicodeString;
    devId : AnsiString;
begin
  if not FServerOk then begin
    FScript := '/api/soap/mantisconnect.php';
    if MantisCall('mc_version', s1, false) then begin
      FVersion := DecodeUtf8(ExtractXml(s1, '<return'));
      FServerOk := FVersion <> '';
      if FServerOk then begin
        SetProgress(50);
        if MantisCall('mc_projects_get_user_accessible', s1, true) then begin
          SetProgress(100);
          FLogonOk := true;
          ExtractProjects(s1, FProjects, FProjectIDs);
          devId := '';
          if MantisCall('mc_enum_access_levels', s1, true) then begin
            ExtractXml(s1, '<item', 1, 'name', '', false, @strs1);
            ExtractXml(s1, '<item', 1, 'id', '', false, @strs2);
            for i1 := 0 to high(strs1) do
              if IsTextEqualW(strs1[i1], 'developer') then begin
                devId := '<access xsi:type="xsd:integer">' + AnsiString(strs2[i1]) + '</access>';
                break;
              end;
          end;
          SetProgress(150);
          for i1 := 0 to high(FProjectIds) do begin
            if MantisCall('mc_project_get_categories', s1, true, '<project_id xsi:type="xsd:integer">' + AnsiString(FProjectIds[i1]) + '</project_id>') then begin
              ExtractXml(s1, '<return|<item', 2, '', '', false, @strs1);
              FillMultiLists(false, strs1, strs1, FProjects[i1], FAreas, FAreas, FAreaProjects);
            end;
            SetProgress(150 + (i1 * 3 + 1) * (700 div Length(FProjectIds) div 3));
            if MantisCall('mc_project_get_versions', s1, true, '<project_id xsi:type="xsd:integer">' + AnsiString(FProjectIds[i1]) + '</project_id>') then begin
              ExtractXml(s1, '<item', 1, 'name', '', false, @strs1);
              FillMultiLists(false, strs1, strs1, FProjects[i1], FVersions, FVersions, FVersionProjects);
            end;
            SetProgress(150 + (i1 * 3 + 2) * (700 div Length(FProjectIds) div 3));
            if MantisCall('mc_project_get_users', s1, true, '<project_id xsi:type="xsd:integer">' + AnsiString(FProjectIds[i1]) + '</project_id>' + devId) then begin
              ExtractXml(s1, '<item', 1, 'name', '', false, @strs1);
              ExtractXml(s1, '<item', 1, 'id', '', false, @strs2);
              FillMultiLists(true, strs1, strs2, FProjects[i1], FUsers, FUserIds, FUserProjects);
            end;
            SetProgress(150 + (i1 * 3 + 3) * (700 div Length(FProjectIds) div 3));
          end;
          if MantisCall('mc_enum_priorities', s1, true) then begin
            ExtractXml(s1, '<item', 1, 'name', '', false, @FPriorities);
            ExtractXml(s1, '<item', 1, 'id', '', false, @FPriorityIds);
          end;
          SetProgress(900);
          if MantisCall('mc_enum_severities', s1, true) then begin
            ExtractXml(s1, '<item', 1, 'name', '', false, @FSeverities);
            ExtractXml(s1, '<item', 1, 'id', '', false, @FSeverityIds);
          end;
          SetProgress(950);
        end;
      end;
    end;
  end;
  result := FServerOk and FLogonOk;
end;

function TWinHttp.StartMantisCall(const command: AnsiString; logon: boolean; const paramsNs1, paramsNs2: AnsiString; fileSize: integer; out sendData: AnsiString; out extraDataSize: integer) : boolean;
begin
  result := false;
  sendData := '<?xml version="1.0" encoding="UTF-8"?><SOAP-ENV:Envelope xmlns:SOAP-ENV="http://schemas.xmlsoap.org/soap/envelope/"><SOAP-ENV:Body><ns1:' + command + ' xmlns:ns1="ns1">';
  if logon then
    sendData := sendData + '<username xsi:type="xsd:string">' + EncodeUtf8(FBugTrackerUser) + '</username><password xsi:type="xsd:string">' + EncodeUtf8(FBugTrackerPassword) + '</password>';
  sendData := sendData + paramsNs1;
  if OpenRequest(FUrl + FScript + '/' + command, 'POST') then begin
    AddHeaderData('Content-Type: text/xml');
    FSendingFile := fileSize > 0;
    if FSendingFile then begin
      sendData := sendData + '<content xsi:type="xsd:base64Binary">';
      extraDataSize := ((fileSize + 2) div 3) * 4 + 76;
    end else begin
      sendData := sendData + '</ns1:' + command + '>' + paramsNs2;
      extraDataSize := 36;
    end;
    result := SendRequest(sendData, extraDataSize);
  end;
end;

function TWinHttp.FinishMantisCall(out reply: AnsiString) : boolean;
var s1 : AnsiString;
begin
  result := false;
  if FSendingFile then
    s1 := '</content></ns1:mc_issue_attachment_add>'
  else
    s1 := '';
  if SendData(s1 + '</SOAP-ENV:Body></SOAP-ENV:Envelope>') and ReceiveResponse(reply) and (reply <> '') then
    if ExtractXml(reply, '<return') <> '' then
      result := true
    else begin
      SetLastErrorStr(DecodeUtf8(ExtractXml(reply, '<faultstring')));
      reply := '';
    end;
end;

function TWinHttp.MantisCall(const command: AnsiString; out reply: AnsiString; logon: boolean; const paramsNs1: AnsiString = ''; const paramsNs2: AnsiString = '') : boolean;
var sendData      : AnsiString;
    extraDataSize : integer;
begin
  result := false;
  if StartMantisCall(command, logon, paramsNs1, paramsNs2, 0, sendData, extraDataSize) then
    repeat
      result := FinishMantisCall(reply);
    until result or (not FRetrySend) or (not SendRequest(sendData, extraDataSize));
end;

function TWinHttp.UploadBugToMantis(title, description, project, area, assignTo, version, os, crc: UnicodeString; const attachFiles, attachSendAs, attachFields: TDAUnicodeString) : boolean;
var s1, s2        : AnsiString;
    id            : AnsiString;
    i1            : integer;
    fileHandles   : TDANativeUInt;
    fileSizes     : TDACardinal;
    priority      : UnicodeString;
    severity      : UnicodeString;
    sendData      : AnsiString;
    extraDataSize : integer;
    area_, pos    : integer;
begin
  result := false;
  if OpenAttachFiles(FPA, FSettings, attachFiles, fileHandles, fileSizes, i1, false, false) then begin
    if InitMantis then begin
      priority := 'normal';
      severity := 'crash';
      KillCharsW(description, ['&', '>', '<', '"']);      
      if (version  <> '') and (not CheckDoubleListValue(version,  FVersions,   project, FVersionProjects, nil         )) then version  := '';
      if (assignTo <> '') and (not CheckDoubleListValue(assignTo, FUsers,      project, FUserProjects,    FUserIds    )) then assignTo := '';
      if                      (not       CheckListValue(priority, FPriorities,                            FPriorityIds)) then priority := '';
      if                      (not       CheckListValue(severity, FSeverities,                            FSeverityIds)) then severity := '';
      CheckDoubleListValue(area, FAreas, project, FAreaProjects, nil);
      CheckListValue(project, FProjects, FProjectIds);
      s2 := '<ns2:IssueData id="1" xsi:type="ns2:IssueData" xmlns:ns2="ns2"><project href="#2"/>';
      if version  <> '' then s2 := s2 + '<version xsi:type="xsd:string">' + EncodeUtf8(version) + '</version>';
      if assignTo <> '' then s2 := s2 + '<handler href="#3"/>';
      if priority <> '' then s2 := s2 + '<priority href="#4"/>';
      if severity <> '' then s2 := s2 + '<severity href="#5"/>';
      // Mantis doesn't like OS strings which are too long, so we make it's not longer than 31 chars, just to be safe
      i1 := PosText('build', os);
      if i1 > 1 then
        Delete(os, i1 - 1, maxInt);
      if Length(os) > 31 then
        SetLength(os, 31);
      s2 := s2 + '<summary '     + 'xsi:type="xsd:string">' + EncodeUtf8(title      ) + '</summary>'     +
                 '<category '    + 'xsi:type="xsd:string">' + EncodeUtf8(area       ) + '</category>'    +
                 '<os '          + 'xsi:type="xsd:string">' + EncodeUtf8(os         ) + '</os>'          +
                 '<description ' + 'xsi:type="xsd:string">' + EncodeUtf8(description) + '</description>' +
                 '</ns2:IssueData>' +
                 '<ns2:project id="2" xsi:type="ns2:ObjectRef"><id xsi:type="xsd:long">' + EncodeUtf8(project) + '</id></ns2:project>';
      if assignTo <> '' then s2 := s2 + '<ns2:handler '  + 'id="3" xsi:type="ns2:AccountData">' + '<id xsi:type="xsd:long">' + EncodeUtf8(assignTo) + '</id></ns2:handler>';
      if priority <> '' then s2 := s2 + '<ns2:priority ' + 'id="4" xsi:type="ns2:ObjectRef">'   + '<id xsi:type="xsd:long">' + EncodeUtf8(priority) + '</id></ns2:priority>';
      if severity <> '' then s2 := s2 + '<ns2:severity ' + 'id="5" xsi:type="ns2:ObjectRef">'   + '<id xsi:type="xsd:long">' + EncodeUtf8(severity) + '</id></ns2:severity>';
      if MantisCall('mc_issue_add', s1, true, '<issue href="#1"/>', s2) then begin
        FPA.AreaDone;
        id := ExtractXml(s1, '<return');
        if id <> '' then begin
          result := true;
          LastMantisIssueId := id;
          for i1 := 0 to high(attachFiles) do
            if (fileHandles[i1] <> INVALID_HANDLE_VALUE) and (fileSizes[i1] > 0) then begin
              s2 := '<issue_id xsi:type="xsd:long">' + id + '</issue_id>' +
                    '<name xsi:type="xsd:string">' + EncodeUtf8(attachSendAs[i1]) + '</name>' +
                    '<file_type xsi:type="xsd:string">' + AnsiString(GetMimeType(attachSendAs[i1])) + '</file_type>';
              if StartMantisCall('mc_issue_attachment_add', true, s2, '', fileSizes[i1], sendData, extraDataSize) then begin
                area_ := FPA.CurrentArea;
                pos := FPA.Position;
                repeat
                  FPA.CurrentArea := area_;
                  FPA.Position := pos;
                  result := SendFile(fileHandles[i1], fileSizes[i1], true) and FinishMantisCall(s1);
                until result or (not FRetrySend) or (not SendRequest(sendData, extraDataSize));
              end;
              FPA.AreaDone;
              if not result then
                break;
            end;
        end;
      end;
    end;
    CloseAttachFiles(fileHandles);
  end;
end;

function HttpUpload(const httpUrl       : AnsiString;
                          ssl           : boolean;
                          port          : dword;
                    const userName      : UnicodeString;
                    const password      : UnicodeString;
                    const attachments   : IMEAttachments;
                    const fields        : IMEFields      = nil;
                    const mailFrom      : UnicodeString  = '';
                          parentWindow  : HWND           = 0;
                          hidden        : boolean        = false;
                          background    : boolean        = false;
                    const settings      : IMESettings    = nil  ) : boolean;
var attachFiles                : TDAUnicodeString;
    attachSendAs, attachFields : TDAUnicodeString;
    pa                         : IProgressAlert;
    stngs                      : IMESettings;
begin
  if settings <> nil then
    stngs := settings
  else
    stngs := {$ifdef xe2} MESettings(ReturnAddress); {$else} MESettingsEx(1); {$endif}
  attachSendAs := nil;
  attachFields := nil;
  pa := PrepareAttachments(stngs, attachments, attachFiles, attachSendAs, attachFields, parentwindow, hidden, background);
  with TWinHttp.Create(httpUrl, ssl, port, false, userName, password, '', '', proxyServer, proxyBypass, proxyUserName, proxyPassword, stngs, pa) do begin
    result := Post(mailFrom, fields, attachFiles, attachSendAs, attachFields);
    Free;
  end;
end;

function FogBugzUpload(const fogBugzUrl       : AnsiString;
                             ssl              : boolean;
                             port             : dword;
                       const httpAuthUser     : UnicodeString;
                       const httpAuthPassword : UnicodeString;
                       const fogBugzAccount   : UnicodeString;
                       const fogBugzPassword  : UnicodeString;
                       const title            : UnicodeString;
                       const description      : UnicodeString;
                       const project          : UnicodeString;
                       const area             : UnicodeString;
                       const assignTo         : UnicodeString;
                       const version          : UnicodeString;
                       const computerName     : UnicodeString;
                       const contactEMail     : UnicodeString;
                       const crc              : UnicodeString;
                       const attachments      : IMEAttachments;
                       const fields           : IMEFields      = nil;
                             parentWindow     : HWND           = 0;
                             hidden           : boolean        = false;
                             background       : boolean        = false;
                       const settings         : IMESettings    = nil  ) : boolean;
var attachFiles                : TDAUnicodeString;
    attachSendAs, attachFields : TDAUnicodeString;
    pa                         : IProgressAlert;
    stngs                      : IMESettings;
    url                        : AnsiString;
begin
  if settings <> nil then
    stngs := settings
  else
    stngs := {$ifdef xe2} MESettings(ReturnAddress); {$else} MESettingsEx(1); {$endif}
  attachSendAs := nil;
  attachFields := nil;
  pa := PrepareAttachments(stngs, attachments, attachFiles, attachSendAs, attachFields, parentwindow, hidden, background);
  url := fogBugzUrl;
  if (url <> '') and (url[Length(url)] = '/') then
    Delete(url, Length(url), 1);
  with TWinHttp.Create(url, ssl, port, false, httpAuthUser, httpAuthPassword, fogBugzAccount, fogBugzPassword, proxyServer, proxyBypass, proxyUserName, proxyPassword, stngs, pa) do begin
    result := UploadBugToFogBugz(title, description, project, area, assignTo, version, computerName, contactEMail, crc, fields, attachFiles, attachSendAs, attachFields);
    Free;
  end;
end;

function BugZillaUpload(const bugZillaUrl      : AnsiString;
                              ssl              : boolean;
                              port             : dword;
                        const httpAuthUser     : UnicodeString;
                        const httpAuthPassword : UnicodeString;
                        const bugZillaAccount  : UnicodeString;
                        const bugZillaPassword : UnicodeString;
                        const title            : UnicodeString;
                        const description      : UnicodeString;
                        const project          : UnicodeString;
                        const area             : UnicodeString;
                        const assignTo         : UnicodeString;
                        const version          : UnicodeString;
                        const os               : UnicodeString;
                        const crc              : UnicodeString;
                        const attachments      : IMEAttachments;
                              parentWindow     : HWND           = 0;
                              hidden           : boolean        = false;
                              background       : boolean        = false;
                        const settings         : IMESettings    = nil  ) : boolean;
var attachFiles                : TDAUnicodeString;
    attachSendAs, attachFields : TDAUnicodeString;
    pa                         : IProgressAlert;
    stngs                      : IMESettings;
    url                        : AnsiString;
begin
  if settings <> nil then
    stngs := settings
  else
    stngs := {$ifdef xe2} MESettings(ReturnAddress); {$else} MESettingsEx(1); {$endif}
  attachSendAs := nil;
  attachFields := nil;
  pa := PrepareAttachments(stngs, attachments, attachFiles, attachSendAs, attachFields, parentwindow, hidden, background);
  url := bugZillaUrl;
  if (url <> '') and (url[Length(url)] = '/') then
    Delete(url, Length(url), 1);
  with TWinHttp.Create(url, ssl, port, false, httpAuthUser, httpAuthPassword, bugZillaAccount, bugZillaPassword, proxyServer, proxyBypass, proxyUserName, proxyPassword, stngs, pa) do begin
    result := UploadBugToBugZilla(title, description, project, area, assignTo, version, os, crc, attachFiles, attachSendAs, attachFields);
    Free;
  end;
end;

function MantisUpload(const mantisUrl        : AnsiString;
                            ssl              : boolean;
                            port             : dword;
                      const httpAuthUser     : UnicodeString;
                      const httpAuthPassword : UnicodeString;
                      const mantisAccount    : UnicodeString;
                      const mantisPassword   : UnicodeString;
                      const title            : UnicodeString;
                      const description      : UnicodeString;
                      const project          : UnicodeString;
                      const area             : UnicodeString;
                      const assignTo         : UnicodeString;
                      const version          : UnicodeString;
                      const os               : UnicodeString;
                      const crc              : UnicodeString;
                      const attachments      : IMEAttachments;
                            parentWindow     : HWND           = 0;
                            hidden           : boolean        = false;
                            background       : boolean        = false;
                      const settings         : IMESettings    = nil  ) : boolean;
var attachFiles                : TDAUnicodeString;
    attachSendAs, attachFields : TDAUnicodeString;
    pa                         : IProgressAlert;
    stngs                      : IMESettings;
    url                        : AnsiString;
begin
  if settings <> nil then
    stngs := settings
  else
    stngs := {$ifdef xe2} MESettings(ReturnAddress); {$else} MESettingsEx(1); {$endif}
  attachSendAs := nil;
  attachFields := nil;
  pa := PrepareAttachments(stngs, attachments, attachFiles, attachSendAs, attachFields, parentwindow, hidden, background);
  url := mantisUrl;
  if (url <> '') and (url[Length(url)] = '/') then
    Delete(url, Length(url), 1);
  with TWinHttp.Create(url, ssl, port, false, httpAuthUser, httpAuthPassword, mantisAccount, mantisPassword, proxyServer, proxyBypass, proxyUserName, proxyPassword, stngs, pa) do begin
    result := UploadBugToMantis(title, description, project, area, assignTo, version, os, crc, attachFiles, attachSendAs, attachFields);
    Free;
  end;
end;

procedure CheckBugTracker(trackerType: integer; url: AnsiString; ssl: boolean; port: dword; const httpAuthUser, httpAuthPassword, bugTrackerUser, bugTrackerPassword, bugZillaUser: UnicodeString; out authNeeded, authOk, urlOk, logonOk, userOk: boolean; out projects, areas, areaProjects, users, userProjects: TDAUnicodeString);
var bt : TWinHttp;
begin
  userOk := false;
  if (url <> '') and (url[Length(url)] = '/') then
    Delete(url, Length(url), 1);
  bt := TWinHttp.Create(url, ssl, port, true, httpAuthUser, httpAuthPassword, bugTrackerUser, bugTrackerPassword, proxyServer, proxyBypass, proxyUserName, proxyPassword, MESettings, nil);
  case trackerType of
    0 : logonOk := bt.InitFogBugz;
    1 : begin
          logonOk := bt.InitBugZilla;
          if bugZillaUser <> '' then
            userOk := bt.VerifyBugZillaUser(bugZillaUser);
        end;
    2 : logonOk := bt.InitMantis;
  end;
  authNeeded := bt.FAuthRequested;
  authOk := bt.FAuthAccepted;
  urlOk := bt.FServerOk;
  projects := bt.FProjects;
  areas := bt.FAreas;
  areaProjects := bt.FAreaProjects;
  users := bt.FUsers;
  userProjects := bt.FUserProjects;
  bt.Free;
end;

procedure CheckHttpUpload(const url: AnsiString; ssl: boolean; port: dword; const httpAuthUser, httpAuthPassword: UnicodeString; out authNeeded, authOk, logonOk: boolean);
var bt : TWinHttp;
begin
  bt := TWinHttp.Create(url, ssl, port, true, httpAuthUser, httpAuthPassword, '', '', proxyServer, proxyBypass, proxyUserName, proxyPassword, MESettings, nil);
  logonOk := bt.Post('', NewFields, nil, nil, nil);
  authNeeded := bt.FAuthRequested;
  authOk := bt.FAuthAccepted;
  bt.Free;
end;

// ***************************************************************
// action functions

function ExtractBugReportHeaderField(const bugReport, field: UnicodeString) : UnicodeString;
var i1, i2 : integer;
begin
  result := '';
  i1 := PosStrW(#$D#$A + field, bugReport);
  if i1 > 0 then begin
    i2 := PosStrW(#$D#$A, bugReport, i1 + 2 + Length(field));
    if i2 = 0 then
      i2 := maxInt;
    result := Copy(bugReport, i1 + 2 + Length(field), i2 - i1 - 2 - Length(field));
    i1 := PosStrW(':', result);
    Delete(result, 1, i1);
    TrimStrW(result);
  end;
end;

function ExtractBugReportSection(const bugReport, section: UnicodeString) : UnicodeString;
var i1, i2 : integer;
begin
  result := '';
  i1 := PosStrW(#$D#$A + #$D#$A + section + ':', bugReport);
  if i1 > 0 then begin
    i2 := PosStrW(#$D#$A + #$D#$A, bugReport, i1 + 5 + Length(section));
    if i2 = 0 then
      i2 := maxInt;
    result := Copy(bugReport, i1 + 5 + Length(section), i2 - i1 - 5 - Length(section));
  end;
end;

// save the bug report to a file, eventually show a "save as" dialog
function SaveBugReportEx(const bugReportFile: Unicodestring; bugReport: UnicodeString;
                         parentWindow: HWND; noDialog: boolean;
                         const settings: IMESettings) : boolean;

  function ForceDir(path: UnicodeString) : boolean;
  begin
    path := ExtractFilePathW(path);
    if path <> '' then begin
      if path[Length(path)] = '\' then
        Delete(path, Length(path), 1);
      if GetVersion and $80000000 = 0 then
        result := (GetFileAttributesW(PWideChar(path)) <> INVALID_FILE_ATTRIBUTES) or (ForceDir(path) and CreateDirectoryW(PWideChar(path), nil))
      else
        result := (GetFileAttributesA(PAnsiChar(AnsiString(path))) <> INVALID_FILE_ATTRIBUTES) or (ForceDir(path) and CreateDirectoryA(PAnsiChar(AnsiString(path)), nil));
    end else
      result := false;
  end;

  procedure AddHeaderInfo(var bugReport: UnicodeString; const item, afterItem, content: UnicodeString);
  var i1, i2, i3 : integer;
  begin
    i1 := PosStrW(#$D#$A + afterItem, bugReport);
    if i1 > 0 then begin
      i2 := PosStrW(#$D#$A, bugReport, i1 + 2 + Length(item));
      if i2 > 0 then begin
        i3 := PosStrW(':', bugReport, i1 + 2 + Length(item), i2);
        if i3 > 0 then
          Insert(#$D#$A + FillStrW(item, - i3 + i1 + 2) + ': ' + content, bugReport, i2);
      end;
    end;
  end;

  function CompareHeaderInfo(const br1, br2, item: UnicodeString) : boolean;
  begin
    result := ExtractBugReportHeaderField(br1, item) = ExtractBugReportHeaderField(br2, item);
  end;

type
  TOpenFileName = packed record
    lStructSize       : dword;
    {$ifdef win64}
      d1                : dword;
    {$endif}
    hWndOwner         : HWND;
    hInstance         : HINST;
    lpstrFilter       : pointer;
    lpstrCustomFilter : pointer;
    nMaxCustFilter    : dword;
    nFilterIndex      : dword;
    lpstrFile         : pointer;
    nMaxFile          : dword;
    {$ifdef win64}
      d2                : dword;
    {$endif}
    lpstrFileTitle    : pointer;
    nMaxFileTitle     : dword;
    {$ifdef win64}
      d3                : dword;
    {$endif}
    lpstrInitialDir   : pointer;
    lpstrTitle        : pointer;
    Flags             : dword;
    nFileOffset       : word;
    nFileExtension    : word;
    lpstrDefExt       : pointer;
    lCustData         : LPARAM;
    lpfnHook          : function (wnd: HWND; msg: UINT; wParam: WPARAM; lParam: LPARAM) : NativeUInt stdcall;
    lpTemplateName    : pointer;
  end;
var fh            : THandle;
    c1            : dword;
    ofn           : TOpenFileName;
    as1, as2, as3 : AnsiString;
    us1, us2, us3 : UnicodeString;
    i1, i2, i3    : integer;
    map           : THandle;
    buf           : PAnsiChar;
    def           : TMEDupDef;
    b1            : boolean;
    exc           : IMEExceptionEx;
begin
  result := false;
  if bugReport = '' then
    exit;
  if bugReportFile = '' then begin
    us1 := settings.BugReportFile;
    if not noDialog then begin
      if IsProcessBlocked(250) then begin
        MessageBeep(0);
        exit;
      end;
      if PosStrW('\', us1) > 0 then begin
        us1 := RelativeToAbsolute(us1);
        us2 := ExtractFilePathW(us1);
      end else
        us2 := GetSpecialFolderW(CSIDL_DESKTOPDIRECTORY, true);
      us1 := ExtractFileNameW(us1);
      us1 := us1 + #0;
      SetLength(us1, MAX_PATH + 1);
      us3 := settings.SaveBtnCaption;
      ZeroMemory(@ofn, sizeOf(ofn));
      ofn.lStructSize     := sizeOf(ofn);
      ofn.hWndOwner       := parentWindow;
      ofn.nFilterIndex    := 1;
      ofn.nMaxFile        := MAX_PATH;
      ofn.Flags           := OFN_NOREADONLYRETURN or OFN_HIDEREADONLY;
      if GetVersion and $80000000 = 0 then begin
        ofn.lpstrFile       := PWideChar(us1);
        ofn.lpstrInitialDir := PWideChar(us2);
        ofn.lpstrTitle      := PWideChar(us3);
        PWideChar(ofn.lpstrFilter) := '*.txt' + #0 + '*.txt' + #0;
        PWideChar(ofn.lpstrDefExt) := '.txt';
        if not GetSaveFileNameW(POpenFileNameW(@ofn)^) then
          exit;
        us1 := PWideChar(ofn.lpstrFile);
      end else begin
        as1 := AnsiString(us1);
        as2 := AnsiString(us2);
        as3 := AnsiString(us3);
        ofn.lpstrFile       := PAnsiChar(as1);
        ofn.lpstrInitialDir := PAnsiChar(as2);
        ofn.lpstrTitle      := PAnsiChar(as3);
        PAnsiChar(ofn.lpstrFilter) := '*.txt' + #0 + '*.txt' + #0;
        PAnsiChar(ofn.lpstrDefExt) := '.txt';
        if not GetSaveFileNameA(POpenFileNameA(@ofn)^) then
          exit;
        us1 := UnicodeString(AnsiString(PAnsiChar(ofn.lpstrFile)));
      end;
    end else
      us1 := RelativeToAbsolute(us1);
  end else
    us1 := bugReportFile;
  ForceDir(us1);
  if GetVersion and $80000000 = 0 then
    fh := CreateFileW(PWideChar(us1), GENERIC_READ or GENERIC_WRITE, 0, nil, OPEN_ALWAYS, 0, 0)
  else
    fh := CreateFileA(PAnsiChar(AnsiString(us1)), GENERIC_READ or GENERIC_WRITE, 0, nil, OPEN_ALWAYS, 0, 0);
  if (fh = INVALID_HANDLE_VALUE) and (PosStrW('\', settings.BugReportFile) = 0) then begin
    us1 := '%userappdata%\' + KillExt(ExtractFileNameW(ModuleName(0))) + '\' + settings.BugReportFile;
    ExpandVars(0, us1, '%exceptClass%', '%exceptMsg%', '%bugReport%', '%errorDetails%');
    ForceDir(us1);
    if GetVersion and $80000000 = 0 then
      fh := CreateFileW(PWideChar(us1), GENERIC_READ or GENERIC_WRITE, 0, nil, OPEN_ALWAYS, 0, 0)
    else
      fh := CreateFileA(PAnsiChar(AnsiString(us1)), GENERIC_READ or GENERIC_WRITE, 0, nil, OPEN_ALWAYS, 0, 0);
  end;
  if fh <> INVALID_HANDLE_VALUE then begin
    if settings.AppendBugReports then begin
      c1 := GetFileSize(fh, nil);
      us1 := '';
      if c1 > 0 then begin
        us1 := ExtractBugReportHeaderField(bugReport, 'callstack crc');
        if Length(us1) = 31 then begin
          if ExtractBugReportHeaderField(bugReport, 'exception class') <> '' then begin
            b1  := settings.NoDupExcepts;
            def := settings.DupExceptDef;
          end else begin
            b1  := settings.NoDupFreezes;
            def := settings.DupFreezeDef;
          end;
          if not b1 then
            us1 := ''
          else
            case def of
              ddExceptAddrIdentical : SetLength(us1, 9);
              ddCrashStackIdentical : SetLength(us1, 20);
            end;
        end else
          us1 := '';
      end;
      b1 := (settings.BugReportFileSize > 0) and (c1 > settings.BugReportFileSize);
      if b1 or (us1 <> '') then begin
        map := CreateFileMapping(fh, nil, PAGE_READWRITE, 0, 0, nil);
        if map <> 0 then begin
          buf := MapViewOfFile(map, FILE_MAP_ALL_ACCESS, 0, 0, 0);
          if buf <> nil then begin
            if us1 <> '' then begin
              as1 := EncodeUtf8(us1);
              i1 := c1;
              repeat
                i1 := {$ifdef d6} PosPCharA {$else} PosPChar {$endif} (PAnsiChar(': ' + as1), buf, Length(as1) + 2, c1, false, i1 - 1, 0);
                if i1 >= 0 then begin
                  i2 := {$ifdef d6} PosPCharA {$else} PosPChar {$endif} (#$D#$A + 'date/time', buf, 11, c1, false, i1, 0);
                  if i2 < 0 then
                    i2 := {$ifdef d6} PosPCharA {$else} PosPChar {$endif} ('date/time', buf, 9, c1, false, 0, 0)
                  else
                    inc(i2, 2);
                  if i2 >= 0 then begin
                    i3 := {$ifdef d6} PosPCharA {$else} PosPChar {$endif} (#$D#$A + 'date/time', buf, 11, c1, false, i1, maxInt);
                    if i3 < 0 then
                      i3 := c1
                    else
                      inc(i3, 2);
                    SetString(as2, PAnsiChar(buf) + i2, i3 - i2);
                    us2 := DecodeUtf8(as2);
                    if CompareHeaderInfo(us2, bugReport, 'executable'     ) and
                       CompareHeaderInfo(us2, bugReport, 'current module' ) and
                       CompareHeaderInfo(us2, bugReport, 'exception class') and
                       CompareHeaderInfo(us2, bugReport, 'version'        ) and
                       ( (ExtractBugReportHeaderField(us2, 'version') <> '') or
                         ( CompareHeaderInfo(us2, bugReport,  'exec. date/time') and
                           CompareHeaderInfo(us2, bugReport, 'module date/time')     ) ) then begin
                      us1 := ExtractBugReportHeaderField(us2, 'count');
                      if us1 <> '' then
                        i1 := StrToIntExW(false, PWideChar(us1), Length(us1))
                      else
                        i1 := 1;
                      AddHeaderInfo(bugReport, 'count', 'callstack crc', IntToStrExW(i1 + 1));
                      if dword(i3) < c1 then
                        Move((buf + i3)^, (buf + i2)^, c1 - dword(i3));
                      c1 := c1 - dword(i3 - i2);
                      break;
                    end;
                  end;
                end;
              until i1 = -1;
            end;
            if b1 then begin
              SetFilePointer(fh, 0, nil, FILE_BEGIN);
              i1 := 0;
              repeat
                i1 := {$ifdef d6} PosPCharA {$else} PosPChar {$endif} (#$D#$A + 'date/time', buf, 11, c1, false, i1 + 1);
              until (i1 = -1) or (c1 - dword(i1) < settings.BugReportFileSize - settings.BugReportFileSize div 4);
              if i1 <> -1 then begin
                inc(i1, 2);
                c1 := c1 - dword(i1);
                Move((buf + i1)^, buf^, c1);
              end;
            end;
            UnmapViewOfFile(buf);
          end;
          CloseHandle(map);
        end;
      end;
      SetFilePointer(fh, c1, nil, FILE_BEGIN);
    end;
    bugReport := bugReport + #$D#$A + #$D#$A;
    as1 := EncodeUtf8(bugReport);
    result := WriteFile(fh, pointer(as1)^, length(as1), c1, nil);
    SetEndOfFile(fh);
    CloseHandle(fh);
    if (bugReportFile = '') and noDialog and (settings.QueryInterface(IMEExceptionEx, exc) = 0) then
      exc.SetMailWasSaved(true);
  end;
end;

function SaveBugReport(const bugReport: UnicodeString; parentWindow: HWND; const settings: IMESettings) : boolean;
var stngs : IMESettings;
begin
  if settings <> nil then
    stngs := settings
  else
    stngs := {$ifdef xe2} MESettings(ReturnAddress); {$else} MESettingsEx(1); {$endif}
  result := SaveBugReportEx('', bugReport, parentWindow, false, stngs);
end;

function AutoSaveBugReport(const bugReport: UnicodeString; const settings: IMESettings) : boolean;
var stngs : IMESettings;
begin
  if settings <> nil then
    stngs := settings
  else
    stngs := {$ifdef xe2} MESettings(ReturnAddress); {$else} MESettingsEx(1); {$endif}
  result := SaveBugReportEx('', bugReport, 0, true, stngs);
end;

function SendBugReportEx(const bugReport: UnicodeString; const screenShot: INVBitmap;
                         parentWindow: HWND; hidden, background: boolean;
                         const settings: IMESettings; inThread: boolean; pth: TPNativeUInt = nil) : TExtBool; forward;

type
  TSendBugReportExRec = record
    bugReport  : UnicodeString;
    screenShot : INVBitmap;
    hidden     : boolean;
    settings   : IMESettings;
  end;
function SendBugReportExThread(var params: TSendBugReportExRec) : integer; stdcall;
begin
  result := 0;
  with params do
    SendBugReportEx(bugReport, screenShot, 0, hidden, true, settings, true);
  Finalize(params);
  LocalFree(HLOCAL(@params));
end;

function SendBugReportEx(const bugReport: UnicodeString; const screenShot: INVBitmap;
                         parentWindow: HWND; hidden, background: boolean;
                         const settings: IMESettings; inThread: boolean; pth: TPNativeUInt = nil) : TExtBool;
var s1, s2, s3, s4 : UnicodeString;
    brf            : UnicodeString;
    dbrf           : boolean;
    ssf            : UnicodeString;
    i1             : integer;
    subject        : UnicodeString;
    body           : UnicodeString;
    mailFrom       : UnicodeString;
    rcptTo         : UnicodeString;
    pf             : TPngFormat;
    fields         : IMEFields;
    exc            : IMEExceptionEx;
    attach         : IMEAttachments;
    das1           : TDAUnicodeString;
    das2, das3     : TDAUnicodeString;
    pa             : IProgressAlert;
    params         : ^TSendBugReportExRec;
    th             : THandle;
    tid            : dword;
    dosave         : boolean;
    b1             : boolean;
    tempFile       : UnicodeString;
    url            : AnsiString;
begin
  das1 := nil;
  das2 := nil;
  das3 := nil;
  if pth <> nil then
    pth^ := 0;
  if bugReport = '' then begin
    result := no;
    exit;
  end;
  if background and (not inThread) and (not IsProcessBlocked(250)) then begin
    if parentWindow <> 0 then
      SetWindowPos(parentWindow, HWND_NOTOPMOST, 0, 0, 0, 0, SWP_NOMOVE or SWP_NOSIZE);
    params := pointer(LocalAlloc(LPTR, sizeOf(TSendBugReportExRec)));
    params.bugReport  := bugReport;
    params.screenShot := screenShot;
    params.hidden     := hidden;
    params.settings   := settings;
    th := CreateThread(nil, 0, @SendBugReportExThread, params, 0, tid);
    if th <> 0 then begin
      result := yes;
      if pth <> nil then
        pth^ := th
      else
        CloseHandle(th);
      exit;
    end;
    Finalize(params^);
    LocalFree(HLOCAL(params));
  end;
  subject := settings.MailSubject;
  body    := settings.MailBody;
  rcptTo  := settings.MailAddr;
  if (settings.MailFrom = '') and (settings.MailAddr <> '') then begin
    mailFrom := settings.MailAddr;
    if MailAddrCount(mailFrom) > 1 then
      mailFrom := SubStrW(mailFrom, 1, ',');
    mailFrom := 'madExcept ' + UnicodeString(FormatMailAddr(mailFrom, false));
  end else
    mailFrom := settings.MailFrom;
  s1 := ExtractBugReportHeaderField(bugReport, 'exception class');
  s2 := ExtractBugReportHeaderField(bugReport, 'exception message');
  s3 := ExtractBugReportSection(bugReport, 'error details');
  ExpandVars(settings.Module, subject, s1, s2, bugReport, s3);
  ExpandVars(settings.Module, body,    s1, s2, bugReport, s3);
  attach := NewAttachments;
  dbrf := false;
  brf := '';
  ssf := '';
  if settings.MailAsSmtpServer or settings.MailAsSmtpClient or settings.UploadToCustomScript or settings.UploadToFogBugz or settings.UploadToBugZilla or settings.UploadToMantis or settings.MailViaMapi then begin
    if settings.AttachBugReport then begin
      brf := RelativeToAbsolute(settings.BugReportFile);
      if ( ((GetVersion and $80000000 =  0) and (GetFileAttributesW(PWideChar(           brf )) = INVALID_FILE_ATTRIBUTES)) or
           ((GetVersion and $80000000 <> 0) and (GetFileAttributesA(PAnsiChar(AnsiString(brf))) = INVALID_FILE_ATTRIBUTES))    ) and
         (PosStrW('\', settings.BugReportFile) = 0) then begin
        brf := '%userappdata%\' + KillExt(ExtractFileNameW(ModuleName(0))) + '\' + settings.BugReportFile;
        ExpandVars(0, brf, '%exceptClass%', '%exceptMsg%', '%bugReport%', '%errorDetails%');
      end;
      tempFile := GetTempPath;
      if tempFile <> '' then begin
        tempFile := tempFile + ExtractFileNameW(brf);
        dosave := (not settings.AttachBugReportFile) or (settings.QueryInterface(IMEExceptionEx, exc) <> 0) or (not exc.GetMailWasSaved);
        if settings.AttachBugReportFile and
           ( ((GetVersion and $80000000 =  0) and CopyFileW(PWideChar(           brf ), PWideChar(           tempFile ), false)) or
             ((GetVersion and $80000000 <> 0) and CopyFileA(PAnsiChar(AnsiString(brf)), PAnsiChar(AnsiString(tempFile)), false))    ) then
          dbrf := settings.DeleteBugReportFile
        else begin
          if GetVersion and $80000000 = 0 then
            DeleteFileW(PWideChar(tempFile))
          else
            DeleteFileA(PAnsiChar(AnsiString(tempFile)));
          dosave := true;
        end;
        if dosave then begin
          b1 := (settings.QueryInterface(IMEExceptionEx, exc) = 0) and (not exc.GetMailWasSaved);
          if not SaveBugReportEx(tempFile, bugReport, 0, true, settings) then begin
            tempFile := GetTempPath + IntToStrExW(GetTickCount) + ExtractFileNameW(brf);
            if not SaveBugReportEx(tempFile, bugReport, 0, true, settings) then 
              if GetVersion and $80000000 = 0 then
                DeleteFileW(PWideChar(tempFile))
              else
                DeleteFileA(PAnsiChar(AnsiString(tempFile)));
          end;
          if b1 then
            exc.SetMailWasSaved(false);
        end;
        if ((GetVersion and $80000000 =  0) and (GetFileAttributesW(PWideChar(           tempFile )) <> INVALID_FILE_ATTRIBUTES)) or
           ((GetVersion and $80000000 <> 0) and (GetFileAttributesA(PAnsiChar(AnsiString(tempFile))) <> INVALID_FILE_ATTRIBUTES)) then
          attach.Add(tempFile, settings.BugReportSendAs, settings.BugReportZip, 'BugReport')
        else
          dbrf := false;
      end;
    end;
    if screenShot <> nil then begin
      ssf := GetTempPath;
      if ssf <> '' then begin
        ssf := ssf + 'screenShot.png';
        case settings.ScreenShotDepth of
          4          : pf := pf16Grays;
          50  * 1024 : pf := pf50kb;
          100 * 1024 : pf := pf100kb;
          200 * 1024 : pf := pf200kb;
          300 * 1024 : pf := pf300kb;
          else         pf := pf256Colors;
        end;
        if GetVersion and $80000000 = 0 then
          DeleteFileW(PWideChar(ssf))
        else
          DeleteFileA(PAnsiChar(AnsiString(ssf)));
        if screenShot.SavePng(ssf, pf) then
          attach.Add(ssf, settings.ScreenShotSendAs, settings.ScreenShotZip, 'ScreenShot');
      end;
    end;
    for i1 := 0 to settings.AdditionalAttachments.ItemCount - 1 do begin
      settings.AdditionalAttachments.GetItem(i1, s1, s2, s3, s4);
      attach.Add(s1, s2, s3, s4);
    end;
    pa := PrepareAttachments(settings, attach, das1, das2, das3, parentWindow, hidden, inThread);
  end else
    pa := nil;
  fields := settings.AdditionalFields.Clone;
  if mailFrom <> '' then
    fields['MailFrom'] := mailFrom;
  if subject <> '' then
    fields['MailSubject'] := subject;
  if body <> '' then
    fields['MailBody'] := body;
  if rcptTo <> '' then
    fields['MailAddr'] := rcptTo;
  result := no;
  if (settings.UploadToFogBugz or settings.UploadToBugZilla or settings.UploadToMantis or settings.UploadToCustomScript) and
     (settings.HttpServer <> '') and AmOnline(not hidden) then begin
    url := settings.HttpServer;
    if (not settings.UploadToCustomScript) and (url <> '') and (url[Length(url)] = '/') then
      Delete(url, Length(url), 1);
    with TWinHttp.Create(url, settings.HttpSsl, settings.HttpPort, false, settings.HttpAccount, settings.HttpPassword, settings.BugTrackerAccount, settings.BugTrackerPassword, proxyServer, proxyBypass, proxyUserName, proxyPassword, settings, pa) do begin
      s1 := ExtractBugReportHeaderField(bugReport, 'computer name'   );
      s2 := ExtractBugReportHeaderField(bugReport, 'operating system');
      s3 := ExtractBugReportHeaderField(bugReport, 'version'         );
      s4 := ExtractBugReportHeaderField(bugReport, 'callstack crc'   );
      if settings.UploadToFogBugz then
        boolean(result) := UploadBugToFogBugz(settings.BugTrackerTitle, settings.BugTrackerDescription, settings.BugTrackerProject, settings.BugTrackerArea, settings.BugTrackerAssignTo, s3, s1, mailFrom, s4, fields, das1, das2, das3)
      else
        if settings.UploadToBugZilla then begin
          KillCharsW(s4, [',', ' ']);
          FormatSubStrsW(s4, ',');
          s4 := SubStrW(s4, 2, ',');
          Delete(s4, 1, 1);
          if s4 = '00000000' then
            s4 := s1;
          boolean(result) := UploadBugToBugZilla(settings.BugTrackerTitle, settings.BugTrackerDescription, settings.BugTrackerProject, settings.BugTrackerArea, settings.BugTrackerAssignTo, s3, s2, s4, das1, das2, das3);
        end else
          if settings.UploadToMantis then
            boolean(result) := UploadBugToMantis(settings.BugTrackerTitle, settings.BugTrackerDescription, settings.BugTrackerProject, settings.BugTrackerArea, settings.BugTrackerAssignTo, s3, s2, s4, das1, das2, das3)
          else
            boolean(result) := Post(mailFrom, fields, das1, das2, das3);
      Free;
    end;
  end;
  if result = no then begin
    if settings.MailAsSmtpServer then
      boolean(result) := (rcptTo <> '') and AmOnline(not hidden) and
                         SmtpOrUpload(mailFrom, rcptTo, mailFrom, subject, body, das1, das2, das3, nil, '', '', '', SmtpServerPort, false, false, pa, settings)
    else
      if settings.MailAsSmtpClient then
        boolean(result) := (rcptTo <> '') and (settings.SmtpServer <> '') and AmOnline(not hidden) and
                           SmtpOrUpload(mailFrom, rcptTo, mailFrom, subject, body, das1, das2, das3, nil,
                                        settings.SmtpServer, settings.SmtpAccount, settings.SmtpPassword, settings.SmtpPort, settings.SmtpSsl, settings.SmtpTls, pa, settings);
  end;
  if pa <> nil then
    pa.Close;
  if (ssf <> '') and ((result <> no) or (not settings.MailViaMapi)) then
    if GetVersion and $80000000 = 0 then
      DeleteFileW(PWideChar(ssf))
    else
      DeleteFileA(PAnsiChar(AnsiString(ssf)));
  if result = no then begin
    if settings.MailViaMapi then
      result := SendMapiMailEx(rcptTo, subject, body, das1, das2, parentWindow, hidden);
    if (result = no) and settings.MailViaMailto and (not hidden) then begin
      dbrf := false;  // don't delete the bug report file, because SendShellMail can't send attachments
      if parentWindow <> 0 then
        SetWindowPos(parentWindow, HWND_NOTOPMOST, 0, 0, 0, 0, SWP_NOMOVE or SWP_NOSIZE);
      if das1 <> nil then
        body := bugReport;
      boolean(result) := SendShellMail(rcptTo, subject, body);
    end;
    if (result = no) and (not hidden) then
      if GetVersion and $80000000 = 0 then
        MessageBoxW(parentWindow, PWideChar(settings.SendFailureMsg), nil, MB_ICONERROR)
      else
        MessageBoxA(parentWindow, PAnsiChar(AnsiString(settings.SendFailureMsg)), nil, MB_ICONERROR);
  end;
  if result = yes then begin
    if settings.QueryInterface(IMEExceptionEx, exc) = 0 then
      exc.SetMailWasSent(true);
    if dbrf and (brf <> '') and settings.DeleteBugReportFile then
      if GetVersion and $80000000 = 0 then begin
        SetFileAttributesW(PWideChar(brf), 0);
        DeleteFileW(PWideChar(brf));
      end else begin
        SetFileAttributesA(PAnsiChar(AnsiString(brf)), 0);
        DeleteFileA(PAnsiChar(AnsiString(brf)));
      end;
  end;
end;

function SendBugReport(const bugReport: UnicodeString; const screenShot: INVBitmap; parentWindow: HWND; const settings: IMESettings) : TExtBool;
var stngs : IMESettings;
begin
  if settings <> nil then
    stngs := settings
  else
    stngs := {$ifdef xe2} MESettings(ReturnAddress); {$else} MESettingsEx(1); {$endif}
  result := SendBugReportEx(bugReport, screenShot, parentWindow, false, stngs.SendInBackground, stngs, false);
end;

function AutoSendBugReport(const bugReport: UnicodeString; const screenShot: INVBitmap; const settings: IMESettings; background: boolean) : TExtBool;
var stngs : IMESettings;
begin
  if settings <> nil then
    stngs := settings
  else
    stngs := {$ifdef xe2} MESettings(ReturnAddress); {$else} MESettingsEx(1); {$endif}
  result := SendBugReportEx(bugReport, screenShot, 0, HiddenAutoMailing, background, stngs, false);
end;

function PrintBugReport(const bugReport: UnicodeString; parentWindow: HWND; const settings: IMESettings) : boolean;
var pd       : TPrintDlg;
    doc      : TDocInfoA;
    us1, us2 : UnicodeString;
    as1      : AnsiString;
    sxm, sym : integer;
    sxp, syp : integer;
    ix1, iy1 : integer;
    iy       : integer;
    i1       : integer;
    tm       : TTextMetric;
    newFont  : HFONT;
    oldFont  : HFONT;
    r1       : TRect;
    stngs    : IMESettings;
begin
  result := false;
  if settings <> nil then
    stngs := settings
  else
    stngs := {$ifdef xe2} MESettings(ReturnAddress); {$else} MESettingsEx(1); {$endif}
  if IsProcessBlocked(250) then begin
    MessageBeep(0);
    exit;
  end;
  ZeroMemory(@pd, sizeOf(pd));
  pd.lStructSize := sizeOf(pd);
  pd.hWndOwner := parentWindow;
  pd.Flags := PD_RETURNDC or PD_HIDEPRINTTOFILE or PD_NOPAGENUMS or PD_NOSELECTION or PD_NOWARNING or PD_NONETWORKBUTTON or PD_USEDEVMODECOPIESANDCOLLATE;
  if PrintDlg(pd) then begin
    SetMapMode(pd.hDC, MM_TEXT);
    syp := GetDeviceCaps(pd.hDC, VERTRES);   // device units
    sym := GetDeviceCaps(pd.hDC, VERTSIZE);  // mm
    iy1 := (10 * syp + sym div 2) div sym - GetDeviceCaps(pd.hDC, PHYSICALOFFSETY);
    syp := syp - iy1 * 2;
    sxp := GetDeviceCaps(pd.hDC, HORZRES);   // device units
    sxm := GetDeviceCaps(pd.hDC, HORZSIZE);  // mm
    ix1 := (20 * sxp + sxm div 2) div sxm - GetDeviceCaps(pd.hDC, PHYSICALOFFSETX);
    sxp := sxp - ix1 - ((10 * sxp + sxm div 2) div sxm - GetDeviceCaps(pd.hDC, PHYSICALOFFSETX));
    newFont := CreateFontA(-(8 * GetDeviceCaps(pd.hDC, LOGPIXELSY) div 72), 0, 0, 0, 400, 0, 0, 0, DEFAULT_CHARSET,
                           OUT_DEFAULT_PRECIS, CLIP_DEFAULT_PRECIS, DEFAULT_QUALITY,
                           DEFAULT_PITCH or FF_DONTCARE, 'Courier New');
    if newFont <> 0 then
      oldFont := SelectObject(pd.hDC, newFont)
    else
      oldFont := 0;
    GetTextMetrics(pd.hDC, tm);
    ZeroMemory(@doc, sizeOf(doc));
    doc.cbSize := sizeOf(doc);
    us1 := stngs.PrintBtnCaption;
    as1 := AnsiString(us1);
    if GetVersion and $80000000 = 0 then
      PWideChar(doc.lpszDocName) := PWideChar(us1)
    else
      PAnsiChar(doc.lpszDocName) := PAnsiChar(as1);
    if ((GetVersion and $80000000 =  0) and (StartDocW(pd.hDC, PDocInfoW(@doc)^) > 0)) or
       ((GetVersion and $80000000 <> 0) and (StartDocA(pd.hDC, PDocInfoA(@doc)^) > 0)) then begin
      if StartPage(pd.hDC) > 0 then begin
        us1 := bugReport;
        iy := iy1;
        while us1 <> '' do begin
          i1 := PosStrW(#$D#$A, us1);
          if i1 > 0 then begin
            us2 := Copy(us1, 1, i1 - 1);
            Delete(us1, 1, i1 + 1);
          end else begin
            us2 := us1;
            us1 := '';
          end;
          r1.Left   := 0;
          r1.Top    := 0;
          r1.Right  := sxp;
          r1.Bottom := syp;
          if us2 = '' then
            us2 := ' ';
          if GetVersion and $80000000 = 0 then
            DrawTextW(pd.hDC, PWideChar(us2), Length(us2), r1, DT_CALCRECT or DT_WORDBREAK or DT_EXTERNALLEADING)
          else
            DrawTextA(pd.hDC, PAnsiChar(AnsiString(us2)), Length(AnsiString(us2)), r1, DT_CALCRECT or DT_WORDBREAK or DT_EXTERNALLEADING);
          if iy + r1.Bottom > syp then begin
            iy := iy1;
            EndPage(pd.hDC);
            StartPage(pd.hDC);
          end;
          OffsetRect(r1, ix1, iy);
          if GetVersion and $80000000 = 0 then
            DrawTextW(pd.hDC, PWideChar(us2), Length(us2), r1, DT_WORDBREAK or DT_EXTERNALLEADING)
          else
            DrawTextA(pd.hDC, PAnsiChar(AnsiString(us2)), Length(AnsiString(us2)), r1, DT_WORDBREAK or DT_EXTERNALLEADING);
          iy := r1.Bottom;
        end;
        EndPage(pd.hDC);
      end;
      EndDoc(pd.hDC);
    end;
    if oldFont <> 0 then
      SelectObject(pd.hDC, oldFont);
    if newFont <> 0 then
      DeleteObject(newFont);
    DeleteDC(pd.hDC);
    result := true;
  end;
end;

// restart ourself with the same command line
procedure RestartApplication(const newCommandLine: UnicodeString = ''; violentTerminate: boolean = true);
var sa     : TSecurityAttributes;
    sd     : TSecurityDescriptor;
    si     : {$ifdef d2005} TStartupInfoA {$else} TStartupInfo {$endif};
    pi     : TProcessInformation;
    map    : THandle;
    buf    : TPANativeUInt;
    b1     : boolean;
    clw    : UnicodeString;
    cla    : AnsiString;
    arrCh  : array [0..MAX_PATH] of WideChar;
begin
  ZeroMemory(@si, sizeOf(si));
  si.cb := sizeOf(si);
  if GetVersion and $80000000 = 0 then begin
    if newCommandLine = '' then
      clw := UnicodeString(GetCommandLineW)
    else
      clw := newCommandLine;
    GetCurrentDirectoryW(MAX_PATH, arrCh);
    {$ifdef d2005}
      b1 := CreateProcessW(nil, PWideChar(clw), nil, nil, false, CREATE_SUSPENDED, nil, arrCh, TStartupInfoW(pointer(@si)^), pi);
    {$else}
      b1 := CreateProcessW(nil, PWideChar(clw), nil, nil, false, CREATE_SUSPENDED, nil, arrCh, si, pi);
    {$endif}
  end else begin
    if newCommandLine = '' then
      cla := AnsiString(GetCommandLineA)
    else
      cla := AnsiString(newCommandLine);
    GetCurrentDirectoryA(MAX_PATH, pointer(@arrCh));
    b1 := CreateProcessA(nil, PAnsiChar(cla), nil, nil, false, CREATE_SUSPENDED, nil, pointer(@arrCh), si, pi);
  end;
  if b1 then begin
    InitSecAttr(sa, sd);
    map := CreateFileMappingA(THandle(-1), @sa, PAGE_READWRITE, 0, 2 * sizeOf(THandle) + sizeOf(Last10Exceptions), PAnsiChar('madExceptRestart' + IntToHexExA(pi.dwProcessId)));
    buf := MapViewOfFile(map, FILE_MAP_ALL_ACCESS, 0, 0, 0);
    if buf <> nil then begin
      buf^[0] := GetCurrentProcessId;
      DuplicateHandle(GetCurrentProcess, map, pi.hProcess, @buf^[1], 0, false, DUPLICATE_SAME_ACCESS);
      Move(Last10Exceptions, buf^[2], sizeOf(Last10Exceptions));
    end;
    ResumeThread(pi.hThread);
  end;
  if violentTerminate then
    TerminateProcess(GetCurrentProcess, 2)
  else
    Halt(2);
end;

procedure CloseApplication;
begin
  TerminateProcess(GetCurrentProcess, CloseAppExitCode);
end;

// ***************************************************************
// exception dialog stuff

const
  // width of the exception box when the bug report is visible
  CFullWidth = 88 * 7 + 48;

type
  // types for our exception box list view
  TColumn = record
    caption   : UnicodeString;
    format    : dword;  // LVCFMT_LEFT / LVCFMT_RIGHT / LVCFMT_CENTER
    upperCase : boolean;
  end;
  TColumns = array of TColumn;
  TItem = record
    captions   : UnicodeString;
    forceColor : dword;
    title      : boolean;
  end;
  TItems = array of TItem;

  // this is the class for our sweet little exception box
  TExceptionBox = class
    FDialogWndProc                  : pointer;
    FEditWndProc                    : pointer;
    FPrevEditWndProc                : pointer;
    FTmpDC                          : HDC;
    FTmpBmp                         : HBITMAP;
    FFont1, FFont2, FFont3          : HFONT;
    FTmpWidth                       : integer;
    FTmpBits                        : TPCardinal;
    FOldBmp                         : HBITMAP;
    FOldFont                        : HFONT;
    FMainWnd, FTabs, FEdit          : HWND;
    FSend, FSave, FPrint, FDetails  : HWND;
    FClose, FRestart, FContinue     : HWND;
    FTimerBtn                       : HWND;
    FLastFocusTime                  : dword;
    FDefaultMsgBox                  : boolean;
    FReshow                         : boolean;
    FBtnHeight                      : integer;
    FTime                           : dword;
    FTimer                          : NativeUInt;
    FOldX                           : integer;
    FIcoWnd                         : HWND;
    FExc                            : IMEException;
    FMinWidth                       : integer;
    FMinHeight                      : integer;
    FSizingDone                     : boolean;
    FColumns                        : TColumns;
    FItems                          : TItems;
    FImageList                      : HIMAGELIST;
    FListViewWndProc                : pointer;
    FOldListViewWndProc             : pointer;
    FCurrentTab                     : integer;
    FCurrentTabContent              : UnicodeString;
    FShuttingDown                   : boolean;
    {$ifdef noncommercial}
      FNCLabelX, FNCLabelY, FNCLabelW : integer;
      FNCLabelIn                      : boolean;
    {$endif}
    constructor Create (const exc: IMEException; defaultMsgBox, detailsBtn, makeSound: boolean); overload;
    constructor Create (parent: HWND; const rect: TRect); overload;
    destructor Destroy; override;
    procedure UpdateException  (const exc: IMEException);
    function  GetTextWidth     (add: integer; const str: UnicodeString; vis: boolean; lastW: TPInteger = nil) : integer;
    function  DrawGraphic      (dc: HDC; offset: dword; module: HMODULE; window: HWND; backColor, size: dword; bits: TPCardinal) : boolean;
    procedure DrawButton       (textColor, backColor, decColor: dword; window: HWND; dc: HDC;
                                newX: integer = -1; pr: PRect = nil; pushed: boolean = false; focused: boolean = false);
    procedure FlashButton      (f1, b1, d1, f2, b2, d2: dword; window: HWND; dc: HDC);
    function  DialogWndMethod  (window: HWND; msg: dword; wParam, lParam: NativeInt) : NativeInt; stdcall;
    function  EditWndMethod    (window: HWND; msg: dword; wParam, lParam: NativeInt) : NativeInt; stdcall;
    function  ListViewWndProc  (window: HWND; msg: dword; wParam, lParam: NativeInt) : NativeInt; stdcall;
    procedure BugReportChanged (complete: boolean; const bugReport: UnicodeString; const exceptIntf: IMEException);
    procedure CloseMainWnd;
    procedure DoDetails;
    procedure CheckTabs;
    procedure CheckCurrentTab;
    property  Handle : HWND read FMainWnd;
  end;

// helper function for the exception box layout calculation
function TExceptionBox.GetTextWidth(add: integer; const str: UnicodeString; vis: boolean; lastW: TPInteger = nil) : integer;
var size : TSize;
begin
  result := 0;
  if vis and
     ( ((GetVersion and $80000000 =  0) and GetTextExtentPoint32W(FTmpDC, PWideChar(str), Length(str), size)) or
       ((GetVersion and $80000000 <> 0) and GetTextExtentPoint32A(FTmpDC, PAnsiChar(AnsiString(str)), Length(AnsiString(str)), size)) ) then
      result := size.cx + add;
  if (lastW <> nil) and (result > lastW^) then
    lastW^ := result;
end;

function CheckColDec(col, dif: dword) : boolean;
// shall we make our exception box buttons lighter or darker than the window?
var i1 : integer;
begin
  i1 := 0;
  if col and $0000ff + dif and $0000ff > $0000100 then inc(i1);
  if col and $00ff00 + dif and $00ff00 > $0010000 then inc(i1);
  if col and $ff0000 + dif and $ff0000 > $1000000 then inc(i1);
  result := i1 <= 1;
end;

procedure DecCol(var col: dword; dif: dword; dec: boolean);
// calculate a ligher (dec = true) or darker (dec = false) color
var b1, b2, b3 : byte;
    d1, d2, d3 : byte;
begin
  b1 := byte(col       ); d1 := byte(dif       );
  b2 := byte(col shr  8); d2 := byte(dif shr  8);
  b3 := byte(col shr 16); d3 := byte(dif shr 16);
  if dec then begin
    if dword(b1) + dword(d1) > $ff then b1 := $ff else b1 := b1 + d1;
    if dword(b2) + dword(d2) > $ff then b2 := $ff else b2 := b2 + d2;
    if dword(b3) + dword(d3) > $ff then b3 := $ff else b3 := b3 + d3;
  end else begin
    if b1 < d1 then b1 := 0 else b1 := b1 - d1;
    if b2 < d2 then b2 := 0 else b2 := b2 - d2;
    if b3 < d3 then b3 := 0 else b3 := b3 - d3;
  end;
  col := b3 shl 16 + b2 shl 8 + b1;
end;

function TExceptionBox.DrawGraphic(dc: HDC; offset: dword; module: HMODULE; window: HWND; backColor, size: dword; bits: TPCardinal) : boolean;
const CRes : array [0..8] of PAnsiChar = ('send', 'save', 'print', 'show', 'continue', 'restart', 'close', 'cantContinue', 'big');
var graphic  : HBITMAP;   // icon or bitmap handle
    bdc      : HDC;       // bitmap dc
    obh      : HBITMAP;   // old bitmap handle
    i1       : integer;
    alpha    : dword;
    name     : AnsiString;
    c1, c2   : THandle;
    p1       : pointer;
    bi       : TBitmapInfo;
    pbih     : PBitmapInfoHeader;
    buf      : TDACardinal;
begin
  buf := nil;
  name := AnsiString('mei') + CRes[GetWindowLong(window, GWL_USERDATA)];
  result := false;
  c1 := FindResourceA(module, PAnsiChar(name), pointer(RT_BITMAP));
  if (c1 <> 0) and (SizeOfResource(module, c1) = sizeOf(pbih^) + size * size * 4) then begin
    c2 := LoadResource(module, c1);
    if c2 <> 0 then begin
      SetLength(buf, size * size);
      pbih := LockResource(c2);
      Move(pbih^, bi, sizeOf(pbih^));
      inc(pbih);
      Move(pbih^, buf[0], size * size * 4);
      backColor := (backColor and $0000FF) shl 16 +    // swap rgb to bgr
                   (backColor and $00FF00)        +
                   (backColor and $FF0000) shr 16;
      if bits <> nil then
        inc(bits, integer(offset) * FTmpWidth + integer(offset));
      for i1 := 0 to size * size - 1 do begin
        alpha := buf[i1] shr 24 + 1;
        if bits <> nil then begin
          if (i1 > 0) and (dword(i1) mod size = 0) then
            inc(bits, FTmpWidth - integer(size));
          backColor := bits^;
          inc(bits);
        end;
        buf[i1] := ( (      alpha  * (buf[i1]   and $00FF00FF) +
                     (256 - alpha) * (backColor and $00FF00FF)   ) shr 8) and $00FF00FF +
                   ( (      alpha  * (buf[i1]   and $0000FF00) +
                     (256 - alpha) * (backColor and $0000FF00)   ) shr 8) and $0000FF00;
      end;
      bdc := CreateCompatibleDC(0);
      if bdc <> 0 then begin
        p1 := nil;
        graphic := CreateDIBSection(bdc, bi, DIB_RGB_COLORS, p1, 0, 0);
        if (graphic <> 0) and (p1 <> nil) then begin
          GdiFlush;
          Move(buf[0], p1^, size * size * 4);
          GdiFlush;
          obh := SelectObject(bdc, graphic);
          BitBlt(dc, offset, offset, size, size, bdc, 0, 0, SRCCOPY);
          SelectObject(bdc, obh);
          DeleteObject(graphic);
          result := true;
        end;
        DeleteDC(bdc);
      end;
    end;
  end;
end;

// draw an exception box button in the specified colors
procedure TExceptionBox.DrawButton(textColor, backColor, decColor: dword; window: HWND; dc: HDC; newX: integer = -1; pr: PRect = nil; pushed: boolean = false; focused: boolean = false);

  procedure DrawLine(x, h, col, offset: integer);
  var pen, oldPen : HPEN;
  begin
    pen := CreatePen(PS_SOLID, 1, col);
    oldPen := SelectObject(FTmpDC, pen);
    if MoveToEx(FTmpDC, x, offset * 2, nil) then
      LineTo(FTmpDC, x, h - offset * 2);
    SelectObject(FTmpDC, oldPen);
    DeleteObject(pen);
  end;

var r1, r2 : TRect;
    brush  : HBRUSH;
    arrCh  : array [0..100] of WideChar;
    s1     : UnicodeString;
    ix     : integer;
    i1     : integer;
    b1     : boolean;
    offset : integer;
    col1, col2, col3, col4, col5 : integer;
begin
  if (decColor <> 0) and (GetDeviceCaps(FTmpDC, BitsPixel) >= 15) then begin
    b1 := CheckColDec(backColor, decColor);
    if IsWindowEnabled(window) then
      DecCol(backColor, decColor, b1)
    else
      DecCol(backColor, decColor div 2, b1);
  end;
  if pr <> nil then
    r1 := pr^
  else
    GetClientRect(window, r1);
  if FExc.NoOwnerDrawButtons then begin
    offset := 2;
    if pushed then
      DrawFrameControl(FTmpDC, r1, DFC_BUTTON, DFCS_BUTTONPUSH or DFCS_PUSHED)
    else
      DrawFrameControl(FTmpDC, r1, DFC_BUTTON, DFCS_BUTTONPUSH);
    col1 := GetSysColor(COLOR_3DDKSHADOW);
  end else begin
    offset := 0;
    brush := CreateSolidBrush(backColor);
    FillRect(FTmpDC, r1, brush);
    DeleteObject(brush);
    col1 := GetSysColor(COLOR_BTNFACE);
  end;
  if (window = FTimerBtn) and (FTime <> 0) then begin
    if newX <> -1 then
      FOldX := newX;
    ix := FOldX;
    DrawLine(ix, r1.Bottom, col1, offset);
    if GetDeviceCaps(FTmpDC, BitsPixel) >= 15 then begin
      col2 := col1      and $00FF00; col1 := col1      and $FF00FF;
      col4 := backColor and $00FF00; col3 := backColor and $FF00FF;
      for i1 := 0 to 3 do begin
        col5 := ((((4 - i1) * col1 + i1 * col3) shr 2) and $FF00FF) +
                ((((4 - i1) * col2 + i1 * col4) shr 2) and $00FF00);
        DrawLine(ix + i1, r1.Bottom, col5, offset);
        DrawLine(ix - i1, r1.Bottom, col5, offset);
      end;
    end;
  end;
  if FExc.NoOwnerDrawButtons and focused then begin
    r2 := r1;
    InflateRect(r2, -3, -3);
    DrawFocusRect(FTmpDC, r2);
  end;
  DrawGraphic(FTmpDC, 3 + offset, FExc.Module, window, backColor, 16, FTmpBits);
  if GetVersion and $80000000 = 0 then begin
    GetWindowTextW(window, arrCh, 100);
    s1 := arrCh;
  end else begin
    GetWindowTextA(window, pointer(@arrCh), 100);
    s1 := UnicodeString(AnsiString(PAnsiChar(@arrCh)));
  end;
  ix := (r1.Right - r1.Left - GetTextWidth(0, s1, true) - 27 - 8) div 2;
  if not IsWindowEnabled(window) then begin
    SetTextColor(FTmpDC, $FFFFFF);
    if GetVersion and $80000000 = 0 then
      TextOutW(FTmpDC, 28 + ix, 5 + offset, PWideChar(s1), Length(s1))
    else
      TextOutA(FTmpDC, 28 + ix, 5 + offset, PAnsiChar(AnsiString(s1)), Length(AnsiString(s1)));
    SetTextColor(FTmpDC, GetSysColor(COLOR_3DDKSHADOW));
  end else
    SetTextColor(FTmpDC, textColor);
  if GetVersion and $80000000 = 0 then
    TextOutW(FTmpDC, 27 + ix, 4 + offset, PWideChar(s1), Length(s1))
  else
    TextOutA(FTmpDC, 27 + ix, 4 + offset, PAnsiChar(AnsiString(s1)), Length(AnsiString(s1)));
  BitBlt(dc, 0, 0, r1.Right, r1.Bottom, FTmpDC, 0, 0, SRCCOPY);
end;

// alpha blend an exception box button
procedure TExceptionBox.FlashButton(f1, b1, d1, f2, b2, d2: dword; window: HWND; dc: HDC);
var b11, b12, b21, b22 : integer;
    f11, f12, f21, f22 : integer;
    i1                 : integer;
    r1                 : TRect;
begin
  GetClientRect(window, r1);
  if GetDeviceCaps(FTmpDC, BitsPixel) >= 15 then
    if d1 <> 0 then
      DecCol(b1, d1, CheckColDec(b1, d1))
    else
      DecCol(b2, d2, CheckColDec(b2, d2));
  b11 := b1 and $FF00FF; b12 := b1 and $00FF00;
  b21 := b2 and $FF00FF; b22 := b2 and $00FF00;
  f11 := f1 and $FF00FF; f12 := f1 and $00FF00;
  f21 := f2 and $FF00FF; f22 := f2 and $00FF00;
  for i1 := 7 downto 0 do begin
    if i1 <> 7 then Sleep(10);
    DrawButton(((f11 * i1 + f21 * (8 - i1)) shr 3) and $FF00FF + ((f12 * i1 + f22 * (8 - i1)) shr 3) and $00FF00,
               ((b11 * i1 + b21 * (8 - i1)) shr 3) and $FF00FF + ((b12 * i1 + b22 * (8 - i1)) shr 3) and $00FF00,
               0, window, dc, -1, @r1);
  end;
  FLastFocusTime := GetTickCount;
end;

procedure CheckAutoStuff(const exceptIntf: IMEException; waitForAutoSend: boolean); forward;

procedure TExceptionBox.CloseMainWnd;
begin
  FShuttingDown := true;
  CheckCurrentTab;
  if FDialogWndProc <> nil then
    DestroyWindow(FMainWnd)
  else
    DestroyWindow(FTabs);
  if @OnExceptBoxDestroy <> nil then
    OnExceptBoxDestroy;
end;

procedure TExceptionBox.DoDetails;
var b1 : boolean;
begin
  {$ifdef log}log('show bug report');{$endif}
  b1 := false;
  DoFireHandlers(FMainWnd, 1, eaShowBugReport, FExc, b1);
  FReshow := true;
  CloseMainWnd;
end;

// the window proc of our exception box
function TExceptionBox.DialogWndMethod(window: HWND; msg: dword; wParam, lParam: NativeInt) : NativeInt; stdcall;

  {$ifdef noncommercial}
    procedure DrawLineEx(dc: HDC; x1, x2, y, col1, col2: integer);
    var pen, oldPen : HPEN;
        r, g, b     : integer;
        i1, i2, i3  : integer;
    begin
      MoveToEx(dc, x1, y, nil);
      r := (col2 and $ff0000) shr 16 - (col1 and $ff0000) shr 16;
      g := (col2 and $00ff00) shr  8 - (col1 and $00ff00) shr  8;
      b := (col2 and $0000ff) shr  0 - (col1 and $0000ff) shr  0;
      i2 := 0;
      i3 := x2 - x1 + 1;
      for i1 := x1 to x2 do begin
        pen := CreatePen(PS_SOLID, 1, col1 + (r * i2) div i3 shl 16 + (g * i2) div i3 shl 8 + (b * i2) div i3);
        inc(i2);
        oldPen := SelectObject(dc, pen);
        LineTo(dc, i1, y);
        SelectObject(dc, oldPen);
        DeleteObject(pen);
      end;
    end;

    function GetClientCursorPos : TPoint;
    begin
      GetCursorPos(result);
      ScreenToClient(window, result);
    end;

    function CheckNcLabel(ppos: PPoint = nil) : boolean;
    var pos : TPoint;
    begin
      if ppos <> nil then
        pos := ppos^
      else
        pos := GetClientCursorPos;
      result := (pos.X > FNCLabelX) and (pos.X < FNCLabelX + FNCLabelW) and
                (pos.Y > FNCLabelY) and (pos.Y < FNCLabelY + 10       );
    end;
  {$endif}

  function DefWindowProcX(window: HWND; msg: dword; wParam, lParam: NativeInt) : NativeInt;
  begin
    if IsWindowUnicode(window) then
      result := DefWindowProcW(window, msg, wParam, lParam)
    else
      result := DefWindowProcA(window, msg, wParam, lParam);
  end;

var dc     : HDC;
    wnd    : HWND;
    r1     : TRect;
    wp     : TWindowPlacement;
    i1, i2 : integer;
    {$ifdef noncommercial}
      ps     : TPaintStruct;
      c1     : HFONT;
      s1     : AnsiString;
      size   : TSize;
      p1     : TPoint;
    {$endif}
begin
  try
    if (msg = WM_SYSCOMMAND) and (wParam and $FFF0 = SC_CLOSE) then
      msg := WM_CLOSE;
    case msg of
      WM_CLOSE             : begin
                               result := 0;
                               case FExc.FocusedButton of
                                 bContinueApplication : FExc.ContinueApplication(FMainWnd);
                                 bRestartApplication  : FExc.RestartApplication(FMainWnd);
                                 bCloseApplication    : FExc.CloseApplication(FMainWnd);
                                 else if     (FContinue <> 0) and FExc.CanContinue then FExc.ContinueApplication(FMainWnd)
                                      else if FClose    <> 0                       then FExc.CloseApplication(FMainWnd)
                                      else if FRestart  <> 0                       then FExc.RestartApplication(FMainWnd)
                                      else if FDefaultMsgBox                       then FExc.CloseApplication(FMainWnd);
                               end;
                               if @OnExceptBoxDestroy <> nil then
                                 OnExceptBoxDestroy;
                             end;
      {$ifdef noncommercial}
        WM_SETCURSOR         : begin
                                 if CheckNcLabel then begin
                                   SetCursor(LoadCursor(0,IDC_HAND));
                                   result := 1;
                                 end else
                                   result := DefWindowProcX(window, msg, wParam, lParam);
                               end;
        WM_PAINT             : begin
                                 BeginPaint(window, ps);
                                 GetClientRect(window, r1);
                                 DrawLineEx(ps.hdc, 0, r1.Right - 6, FNCLabelY + 5, GetSysColor(COLOR_BTNFACE), GetSysColor(COLOR_3DDKSHADOW));
                                 c1 := SelectObject(ps.hdc, FFont3);
                                 {$ifdef CodeJak}
                                   s1 := DecryptStr(#$75#$16#$3A#$31#$30#$1F#$34#$3E#$75#$25#$3A#$22#$30#$27#$30#$31#$75#$37#$2C#$75#$38#$34#$31#$10#$2D#$36#$30#$25#$21#$75#$E2#$75#$3B#$3A#$3B#$78#$36#$3A#$38#$38#$30#$27#$36#$3C#$34#$39#$75#$30#$31#$3C#$21#$3C#$3A#$3B#$75);
                                 {$else}
                                   s1 := DecryptStr(#$75#$38#$34#$31#$10#$2D#$36#$30#$25#$21#$75#$61#$75#$E2#$75#$3B#$3A#$3B#$78#$36#$3A#$38#$38#$30#$27#$36#$3C#$34#$39#$75#$30#$31#$3C#$21#$3C#$3A#$3B#$75);
                                 {$endif}
                                 GetTextExtentPoint32A(ps.hdc, PAnsiChar(s1), Length(s1), size);
                                 FNCLabelW := size.cx;
                                 FNCLabelX := r1.Right - FNCLabelW - 15;
                                 FNCLabelIn := CheckNcLabel;
                                 if FNCLabelIn then
                                      SetTextColor(ps.hdc, $900080)
                                 else SetTextColor(ps.hdc, GetSysColor(COLOR_3DDKSHADOW));
                                 SetBkColor(ps.hdc, GetSysColor(COLOR_BTNFACE));
                                 TextOutA(ps.hdc, FNCLabelX, FNCLabelY, PAnsiChar(s1), Length(s1));
                                 SelectObject(ps.hdc, c1);
                                 EndPaint(window, ps);
                                 result := 0;
                               end;
        WM_MOUSEMOVE         : begin
                                 result := DefWindowProcX(window, msg, wParam, lParam);
                                 if FNCLabelIn <> CheckNcLabel then begin
                                   FNCLabelIn := not FNCLabelIn;
                                   r1.Left := FNCLabelX;
                                   r1.Top  := FNCLabelY;
                                   r1.Right := FNCLabelX + FNCLabelW;
                                   r1.Bottom := FNCLabelY + 10;
                                   InvalidateRect(window, @r1, false);
                                 end;
                               end;
        WM_LBUTTONDOWN       : begin
                                 result := DefWindowProcX(window, msg, wParam, lParam);
                                 p1.X := word(lParam);
                                 p1.Y := dword(lParam) shr 16;
                                 if CheckNcLabel(@p1) then
                                   ShellExecute(0, nil, 'http://madExcept.com', nil, nil, SW_SHOWNORMAL);
                               end;
      {$endif}
      WM_NULL              : begin
                               if (wParam = 777) and (lParam = 777) then
                                 CloseMainWnd;
                               result := 0;
                             end;
      WM_NOTIFY            : begin
                               if PNmHdr(lParam)^.code = TCN_SELCHANGE then
                                 CheckCurrentTab;
                               result := DefWindowProcX(window, msg, wParam, lParam);
                             end;
      WM_USER + 777        : begin
                               if FTabs <> 0 then begin
                                 CheckTabs;
                                 CheckCurrentTab;
                               end;
                               result := 0;
                             end;
      WM_USER + 778        : begin
                               DoDetails;
                               result := 0;
                             end;
      WM_USER + 779        : begin
                               CloseMainWnd;
                               result := 0;
                             end;
      WM_COMMAND           : begin
                               result := DefWindowProcX(window, msg, wParam, lParam);
                               wnd := HWND(lParam);
                               if (wnd = 0) and (wParam = 1) then
                                 wnd := GetFocus;
                               if (wnd <> 0) and ((wnd = FSend) or (wnd = FSave) or (wnd = FPrint) or (wnd = FDetails) or
                                                  (wnd = FContinue) or (wnd = FRestart) or (wnd = FClose)) then begin
                                 if FTime <> 0 then begin
                                   KillTimer(FMainWnd, FTimer);
                                   FTime := 0;
                                   InvalidateRect(FRestart, nil, false);
                                 end;
                                 if (not FDefaultMsgBox) and (not FExc.NoOwnerDrawButtons) then
                                   if (wnd = FDetails) or (TickDif(FLastFocusTime) > 200) then begin
                                     dc := GetWindowDC(wnd);
                                     if wnd <> FDetails then begin
                                       FlashButton($FFFFFF, GetSysColor(COLOR_3DDKSHADOW), $000000,
                                                   $000000, GetSysColor(COLOR_BTNFACE   ), $101010, wnd, dc);
                                       Sleep(10);
                                       FlashButton($000000, GetSysColor(COLOR_BTNFACE   ), $101010,
                                                   $FFFFFF, GetSysColor(COLOR_3DDKSHADOW), $000000, wnd, dc);
                                     end else
                                       FlashButton($FFFFFF,                    GetSysColor(COLOR_3DDKSHADOW), 0,
                                                   GetSysColor(COLOR_BTNFACE), GetSysColor(COLOR_BTNFACE   ), 0, wnd, dc);
                                     ReleaseDC(wnd, dc);
                                   end;
                                 if wnd = FDetails then
                                   DoDetails
                                 else if (wnd = FClose) or ((wnd = FContinue) and (not FExc.CanContinue)) then
                                   FExc.CloseApplication(FMainWnd)
                                 else if wnd = FRestart then
                                   FExc.RestartApplication(FMainWnd)
                                 else if wnd = FContinue then
                                   FExc.ContinueApplication(FMainWnd)
                                 else if wnd = FSend then
                                   FExc.SendBugReport(FMainWnd)
                                 else if wnd = FSave then
                                   FExc.SaveBugReport(FMainWnd)
                                 else if wnd = FPrint then
                                   FExc.PrintBugReport(FMainWnd);
                               end;
                             end;
      WM_TIMER             : begin
                               GetClientRect(FTimerBtn, r1);
                               if FExc.AutoDelay <> 0 then begin
                                 if FExc.NoOwnerDrawButtons then
                                      i1 := 5 + (dword(r1.Right - 11) * TickDif(FTime) + FExc.AutoDelay * 500) div (FExc.AutoDelay * 1000)
                                 else i1 := 0 + (dword(r1.Right -  0) * TickDif(FTime) + FExc.AutoDelay * 500) div (FExc.AutoDelay * 1000);
                                 if i1 <> FOldX then begin
                                   if (      FExc.NoOwnerDrawButtons  and (i1 > r1.Right - 6) ) or
                                      ( (not FExc.NoOwnerDrawButtons) and (i1 > r1.Right - 0) ) then
                                     PostMessageA(window, WM_COMMAND, 0, FTimerBtn);
                                   dc := GetWindowDC(FTimerBtn);
                                   if FExc.NoOwnerDrawButtons then
                                        DrawButton($000000, GetSysColor(COLOR_BTNFACE   ), $101010, FTimerBtn, dc, i1, @r1, false, true )
                                   else DrawButton($FFFFFF, GetSysColor(COLOR_3DDKSHADOW), $000000, FTimerBtn, dc, i1, @r1, false, false);
                                   ReleaseDC(FTimerBtn, dc);
                                 end;
                               end;
                               result := 0;
                             end;
      WM_DRAWITEM          : with PDrawItemStruct(lParam)^ do begin
                               if hwndItem <> FIcoWnd then begin
                                 if (itemAction and ODA_FOCUS <> 0) and (FTime <> 0) then begin
                                   KillTimer(FMainWnd, FTimer);
                                   FTime := 0;
                                 end;
                                 if FExc.NoOwnerDrawButtons then
                                   DrawButton($000000, GetSysColor(COLOR_BTNFACE), $101010, hwndItem, hDC, -1, nil,
                                              itemState and ODS_SELECTED <> 0, itemState and ODS_FOCUS <> 0)
                                 else
                                   if itemState and ODS_FOCUS <> 0 then begin
                                     if itemAction and ODA_FOCUS <> 0 then
                                         FlashButton($000000, GetSysColor(COLOR_BTNFACE   ), $101010,
                                                     $FFFFFF, GetSysColor(COLOR_3DDKSHADOW), $000000, hwndItem, hDC)
                                     else DrawButton($FFFFFF, GetSysColor(COLOR_3DDKSHADOW), $000000, hwndItem, hDC);
                                   end else
                                     if itemAction and ODA_FOCUS <> 0 then
                                         FlashButton($FFFFFF, GetSysColor(COLOR_3DDKSHADOW), $000000,
                                                     $000000, GetSysColor(COLOR_BTNFACE   ), $101010, hwndItem, hDC)
                                     else DrawButton($000000, GetSysColor(COLOR_BTNFACE   ), $101010, hwndItem, hDC);
                               end else
                                 DrawGraphic(hDC, 0, FExc.Module, FIcoWnd, GetSysColor(COLOR_BTNFACE), 32, nil);
                               result := 1;
                             end;
      WM_GETMINMAXINFO     : begin
                               PMinMaxInfo(lParam)^.ptMinTrackSize.X := FMinWidth;
                               PMinMaxInfo(lParam)^.ptMinTrackSize.Y := FMinHeight;
                               result := 0;
                             end;
      WM_WINDOWPOSCHANGING : begin
                               result := DefWindowProcX(window, msg, wParam, lParam);
                               if FSizingDone and
                                  (PWindowPos(lParam)^.flags and SWP_NOSIZE     = 0) and
                                  (PWindowPos(lParam)^.flags and SWP_SHOWWINDOW = 0) and
                                  (PWindowPos(lParam)^.flags and SWP_HIDEWINDOW = 0) then begin
                                 GetWindowRect(window, r1);
                                 if (PWindowPos(lParam)^.cy >= FMinHeight) and (r1.Bottom - r1.Top >= FMinHeight) then begin
                                   i1 := PWindowPos(lParam)^.cx - (r1.Right  - r1.Left);
                                   i2 := PWindowPos(lParam)^.cy - (r1.Bottom - r1.Top );
                                   if (i1 <> 0) or (i2 <> 0) then begin
                                     with wp, rcNormalPosition do begin
                                       length := sizeOf(wp);
                                       if GetWindowPlacement(FContinue, @wp) then
                                         SetWindowPos(FContinue, 0, Left + i1, Top, 0, 0, SWP_NOSIZE);
                                       if GetWindowPlacement(FRestart, @wp) then
                                         SetWindowPos(FRestart, 0, Left + i1, Top, 0, 0, SWP_NOSIZE);
                                       if GetWindowPlacement(FClose, @wp) then
                                         SetWindowPos(FClose, 0, Left + i1, Top, 0, 0, SWP_NOSIZE);
                                       if GetWindowPlacement(FTabs, @wp) then
                                         SetWindowPos(FTabs, 0, 0, 0, Right - Left + i1, Bottom - Top + i2, SWP_NOMOVE);
                                       if GetWindowPlacement(FEdit, @wp) then
                                         SetWindowPos(FEdit, 0, 0, 0, Right - Left + i1, Bottom - Top + i2, SWP_NOMOVE);
                                     end;
                                     {$ifdef noncommercial}
                                       GetClientRect(window, r1);
                                       r1.Top := FNCLabelY;
                                       r1.Bottom := FNCLabelY + 10;
                                       InvalidateRect(window, @r1, false);
                                     {$endif}
                                   end;
                                 end;
                               end; 
                             end;
      else                   result := DefWindowProcX(window, msg, wParam, lParam);
    end;
  except
    // in x64 our MethodToProcedure hack breaks the OS unwind functionality
    // so we catch exceptions manually, just to be safe
    HandleException;
    result := 0;
  end;
end;

function TExceptionBox.EditWndMethod(window: HWND; msg: dword; wParam, lParam: NativeInt) : NativeInt; stdcall;
begin
  if (msg = WM_KEYDOWN) and (wParam = ord('C')) and (GetKeyState(VK_CONTROL) and $80 = $80) and (FExc <> nil) then begin
    if FExc.AutoShowBugReport then
      FillClipboard(FExc.GetBugReport(false))
    else
      FillClipboard(FExc.ExceptMessage);
    result := 0;
  end else
    if IsWindowUnicode(window) then
      result := CallWindowProcW(FPrevEditWndProc, window, msg, wParam, lParam)
    else
      result := CallWindowProcA(FPrevEditWndProc, window, msg, wParam, lParam);
end;

procedure TExceptionBox.BugReportChanged(complete: boolean; const bugReport: UnicodeString; const exceptIntf: IMEException);
begin
  PostMessageA(FMainWnd, WM_USER + 777, 1357, 2468);
end;

function TExceptionBox.ListViewWndProc(window: HWND; msg: dword; wParam, lParam: NativeInt) : NativeInt; stdcall;
var lvi      : TLvItemA;
    brush    : HBRUSH;
    r1       : TRect;
    i1, i2   : integer;
    ix       : integer;
    c1       : dword;
    ofnt     : HFONT;
    s1       : UnicodeString;
    arrCh    : array [0..MAX_PATH] of WideChar;
    tm       : TTextMetric;
    font     : HFONT;
//    dc1, dc2 : HDC;
//    bmp      : HBITMAP;
//    rect     : TRect;
begin
  try
(*
// unfortunately doesn't seem to work with mstsc, for whatever weird reason  :-(
    if (GetVersion and $80000000 = 0) and (byte(GetVersion) > 4) then begin
      // tab control double buffering, works only in w2k and newer
      if msg = WM_ERASEBKGND then begin
        result := 0;
        exit;
      end;
      if msg = WM_PAINT then begin
        ValidateRect(window, nil);
        dc1 := GetDC(window);
        dc2 := CreateCompatibleDC(dc1);
        GetClientRect(window, rect);
        bmp := SelectObject(dc2, CreateBitmap(rect.right, rect.bottom, 1, 32, nil));
        CallWindowProc(FOldListViewWndProc, window, WM_ERASEBKGND,  NativeInt(dc2), 0);
        CallWindowProc(FOldListViewWndProc, window, WM_PRINTCLIENT, NativeInt(dc2), PRF_CLIENT);
        BitBlt(dc1, 0, 0, rect.right, rect.bottom, dc2, 0, 0, SRCCOPY);
        DeleteObject(SelectObject(dc2, bmp));
        DeleteDC(dc2);
        ReleaseDC(window, dc1);
        result := 0;
        exit;
      end;
    end; *)
    if msg = WM_CTLCOLORSTATIC then begin
      result := GetStockObject(WHITE_BRUSH);
      exit;
    end;
    if (msg = WM_KEYDOWN) and (wParam = ord('C')) and (GetKeyState(VK_CONTROL) and $80 = $80) and (FExc <> nil) then
      if FExc.AutoShowBugReport then
        FillClipboard(FExc.GetBugReport(false))
      else
        FillClipboard(FExc.ExceptMessage);
    result := 0;
    if msg <> WM_DRAWITEM then
      result := CallWindowProc(FOldListViewWndProc, window, msg, wParam, lParam)
    else
      with PDrawItemStruct(lParam)^ do
        if itemID < dword(Length(FItems)) then begin
          ZeroMemory(@lvi, sizeOf(lvi));
          lvi.mask       := LVIF_STATE;
          lvi.iItem      := itemID;
          lvi.iSubitem   := 0;
          lvi.stateMask  := LVIS_SELECTED or LVIS_FOCUSED;
          if (FItems[itemID].forceColor = $ffffff) or (SendMessageA(hwndItem, LVM_GETITEMA, 0, NativeInt(@lvi)) <> 0) then begin
            ix := rcItem.Left;
            for i1 := 0 to high(FColumns) do begin
              i2 := SendMessageA(hwndItem, LVM_GETCOLUMNWIDTH, i1, 0);
              if FItems[itemID].forceColor <> 0 then
                c1 := FItems[itemID].forceColor
              else
                if odd(i1) or (Length(FColumns) = 1) then
                  c1 := $ffffff
                else
                  if i1 mod 4 = 0 then
                    c1 := $fff8f0
                  else
                    c1 := $f4f4ff;
              if GetDeviceCaps(hDC, BitsPixel) < 15 then begin
                case c1 of
                  $ffffff : if lvi.state and LVIS_SELECTED <> 0 then
                                 c1 := $c0c0c0
                            else c1 := $ffffff;
                  $d0d0ff : if lvi.state and LVIS_SELECTED <> 0 then
                                 c1 := $000080
                            else c1 := $0000ff;
                  $fff8f0 : if lvi.state and LVIS_SELECTED <> 0 then
                                 c1 := $008080
                            else c1 := $c0ffff;
                  $f4f4ff : if lvi.state and LVIS_SELECTED <> 0 then
                                 c1 := $808000
                            else c1 := $ffff80;
                end;
              end else
                if lvi.state and LVIS_SELECTED <> 0 then
                  c1 := c1 - $101010;
              brush := CreateSolidBrush(c1);
              r1 := rcItem;
              r1.Left := ix;
              r1.Right := ix + i2;
              FillRect(hDC, r1, brush);
              DeleteObject(brush);
              ix := ix + i2;
            end;
            if lvi.state and LVIS_SELECTED(*FOCUSED*) <> 0 then begin
              if GetDeviceCaps(hDC, BitsPixel) < 15 then
                c1 := $808080
              else
                c1 := $b0b0b0;
              brush := CreateSolidBrush(c1);
              FrameRect(hDC, rcItem, brush);
              DeleteObject(brush);
            end;
            if (lvi.state and LVIS_SELECTED = 0) and (*(lvi.state and LVIS_FOCUSED = 0) and*)
               ( (itemID = dword(high(FItems))) or (not FItems[itemID + 1].title) ) then begin
              if GetDeviceCaps(hDC, BitsPixel) < 15 then
                c1 := $ffffff
              else
                c1 := $e0e0e0;
              brush := CreateSolidBrush(c1);
              r1 := rcItem;
              r1.Top := r1.Bottom - 1;
              FrameRect(hDC, r1, brush);
              DeleteObject(brush);
            end;
            ix := rcItem.Left;
            for i1 := 0 to high(FColumns) do begin
              if i1 > 0 then
                i2 := ix
              else
                i2 := ix + 2;
              ix := ix + SendMessageA(hwndItem, LVM_GETCOLUMNWIDTH, i1, 0);
              r1 := rcItem;
              r1.Left  := i2 + 4;
              r1.Right := ix - 4;
              r1.Top   := r1.Top + 2;
              lvi.mask       := LVIF_TEXT;
              lvi.iItem      := itemID;
              lvi.iSubitem   := i1;
              ZeroMemory(@arrCh, sizeOf(arrCh));
              if GetVersion and $80000000 = 0 then
                PWideChar(lvi.pszText) := arrCh
              else
                PAnsiChar(lvi.pszText) := pointer(@arrCh);
              lvi.cchTextMax := MAX_PATH;
              if ((GetVersion and $80000000 =  0) and (SendMessageW(hwndItem, LVM_GETITEMTEXTW, itemID, NativeInt(@lvi)) <> 0)) or
                 ((GetVersion and $80000000 <> 0) and (SendMessageA(hwndItem, LVM_GETITEMTEXTA, itemID, NativeInt(@lvi)) <> 0)) then begin
                if GetVersion and $80000000 = 0 then
                  s1 := arrCh
                else
                  s1 := UnicodeString(AnsiString(PAnsiChar(@arrCh)));
                if s1 = '>>' then begin
                  s1 := RetDeleteW(FItems[itemID].captions, 1, 3);
                  font := 0;
                  if FItems[itemID].title then begin
                    if lvi.state and LVIS_SELECTED(*FOCUSED*) = 0 then
                      brush := CreateSolidBrush($c0c0c0)
                    else
                      brush := CreateSolidBrush($a0a0a0);
                    r1 := rcItem;
                    r1.Top := r1.Bottom - 2;
                    FrameRect(hDC, r1, brush);
                    DeleteObject(brush);
                    if (GetTextFaceA(hDC, MAX_PATH, pointer(@arrCh)) > 0) and GetTextMetrics(hDC, tm) then
                      font := CreateFontA(tm.tmHeight, 0, 0, 0, 700, 0, 0, 0, DEFAULT_CHARSET,
                                          OUT_DEFAULT_PRECIS, CLIP_DEFAULT_PRECIS, DEFAULT_QUALITY,
                                          DEFAULT_PITCH or FF_DONTCARE, pointer(@arrCh));
                  end else
                    SetTextColor(hDC, $606060);
                  r1 := rcItem;
                  r1.Left  := r1.Left + 6;
                  r1.Top   := r1.Top  + 2;
                  r1.Right := r1.Right - 4;
                  if font <> 0 then
                    ofnt := SelectObject(hDC, font)
                  else
                    ofnt := 0;
                  if GetVersion and $80000000 = 0 then
                    DrawTextW(hDC, PWideChar(s1), Length(s1), r1, DT_END_ELLIPSIS or DT_SINGLELINE)
                  else
                    DrawTextA(hDC, PAnsiChar(AnsiString(s1)), Length(AnsiString(s1)), r1, DT_END_ELLIPSIS or DT_SINGLELINE);
                  if font <> 0 then begin
                    SelectObject(hDC, ofnt);
                    DeleteObject(font);
                  end;
                  SetTextColor(hDC, $000000);
                end else begin
                  if FColumns[i1].format and LVCFMT_RIGHT <> 0 then
                    c1 := DT_RIGHT
                  else
                    if FColumns[i1].format and LVCFMT_CENTER <> 0 then
                      c1 := DT_CENTER
                    else
                      c1 := 0;
                  if (Length(s1) > 2) and (word(s1[1]) and $ff00 = 0) and (AnsiChar(s1[1]) in ['a'..'z', 'A'..'Z']) and (s1[2] = ':') and (s1[3] = '\') then
                       c1 := c1 or DT_PATH_ELLIPSIS
                  else c1 := c1 or DT_END_ELLIPSIS;
                  if GetVersion and $80000000 = 0 then
                    DrawTextW(hDC, PWideChar(s1), Length(s1), r1, c1 or DT_SINGLELINE)
                  else
                    DrawTextA(hDC, PAnsiChar(AnsiString(s1)), Length(AnsiString(s1)), r1, c1 or DT_SINGLELINE);
                end;
              end;
            end;
          end;
        end;
    if (FCurrentTab = 1) and (msg = WM_NOTIFY) and (PNmHdr(lParam)^.code = NM_DBLCLK) then begin
      i1 := SendMessageA(FEdit, LVM_GETNEXTITEM, -1, LVNI_SELECTED);
      if (i1 > 0) and (i1 < Length(FItems)) then begin
        s1 := FItems[i1].captions;
        if (s1 <> '') and (s1 <> '>') then begin
          ReplaceStrW(s1, #9, ' ');
          SetWindowPos(FMainWnd, HWND_NOTOPMOST, 0, 0, 0, 0, SWP_NOMOVE or SWP_NOSIZE);
          HyperJumpCallstack(s1);
        end;
      end;
    end;
  except
    // in x64 our MethodToProcedure hack breaks the OS unwind functionality
    // so we catch exceptions manually, just to be safe
    HandleException;
    result := 0;
  end;
end;

procedure TExceptionBox.CheckCurrentTab;

  type
    TDALine = array of record
      start : integer;
      len   : integer;
    end;

  function FindLines(const str: UnicodeString) : TDALine;
  var i1, i2 : integer;
  begin
    SetLength(result, SubStrCountW(str, #$D));
    if result <> nil then begin
      i2 := 0;
      result[i2].start := 1;
      for i1 := 1 to Length(str) do
        if str[i1] = #$D then begin
          if (str[result[i2].start] = '>') and (str[result[i2].start + 1] = '>') then
               // lines beginning with ">>" get a special treatment
               result[i2].len := -1
          else result[i2].len := i1 - result[i2].start;
          inc(i2);
          result[i2].start := i1 + 2;
        end;
      if (str[result[i2].start] = '>') and (str[result[i2].start + 1] = '>') then
           result[i2].len := -1
      else result[i2].len := Length(str) + 1 - result[i2].start;
      SetLength(result, i2 + 1);
    end;
  end;

  function FindColumns(var str: UnicodeString; lines: TDALine = nil; ignoreSingleLines: boolean = true) : TDAInteger;
  var i1, i2, i3 : integer;
      lineCnt    : integer;  // number of lines (excluding ">> bla" lines)
      index      : integer;  // index of longest line
      b1         : boolean;  // is there a seperator in column "i1" in all lines?
      ch1        : WideChar;
  begin
    result := nil;
    if lines = nil then
      lines := FindLines(str);
    if lines <> nil then begin
      index := 0;
      lineCnt := ord(lines[0].len > 0);
      for i1 := 1 to high(lines) do begin
        if lines[i1].len > 0 then
          inc(lineCnt);
        if lines[i1].len > lines[index].len then
          index := i1;
      end;
      for i1 := 1 to lines[index].len - 2 do begin
        // loop through all columns
        ch1 := str[lines[index].start + i1];
        b1 := ((ch1 = ' ') or (ch1 = '=') or (ch1 = '|')) or ((ch1 = ':') and (str[lines[index].start + i1 + 1] = ' '));
        i3 := 0;
        if b1 then
          for i2 := 0 to high(lines) do
            if (i2 <> index) and (i1 < lines[i2].len) then
              if str[lines[i2].start + i1] <> ch1 then begin
                // "i1" evidently is no seperation column
                b1 := false;
                break;
              end else
                if (ch1 <> ' ') or ( (i1 + 1 < lines[i2].len) and (str[lines[i2].start + i1 + 1] <> ' ') ) then
                  // found a line with a valid column seperator
                  inc(i3);
        if b1 and ((not ignoreSingleLines) or (lineCnt = 1) or (i3 > 1)) then begin
          for i2 := 0 to high(lines) do
            if i1 < lines[i2].len then
              str[lines[i2].start + i1] := ' ';
          if (result = nil) or (result[high(result)] <> i1) then
            SetLength(result, Length(result) + 1);
          result[high(result)] := i1 + 1;
        end;
      end;
    end;
  end;

  procedure PrepareListView_Columns(const str: UnicodeString);
  var i1 : integer;
  begin
    SetLength(FColumns, SubStrCountW(str));
    for i1 := 0 to high(FColumns) do
      with FColumns[i1] do begin
        caption := SubStrW(str, i1 + 1);
        if (caption <> '') and (caption[1] = '^') then begin
          upperCase := true;
          Delete(caption, 1, 1);
        end;
        if (caption <> '') and (caption[1] = ' ') then begin
          format := LVCFMT_RIGHT;
          Delete(caption, 1, 1);
        end;
      end;
  end;

  procedure PrepareListView_Items(const str: UnicodeString; const ai: array of integer);

    procedure TrimStr9(var str: UnicodeString);
    var c1, c2 : dword;
    begin
      c1 := PosNotCharsW([#0..#8, #10..#32], str);
      if c1 <> 0 then begin
        c2 := PosNotCharsW([#0..#8, #10..#32], str, maxInt, 1);
        KeepW(str, c1, c2 - c1 + 1);
      end else
        str := '';
    end;

  var i1, i2 : integer;
      s1     : UnicodeString;
  begin
    SetLength(FItems, SubStrCountW(str, #$D));
    for i1 := 0 to high(FItems) do begin
      s1 := SubStrW(str, i1 + 1, #$D);
      TrimStr9(s1);
      for i2 := 0 to high(ai) do
        if (i2 < high(FColumns)) and (Length(s1) > ai[i2]) then
          s1[ai[i2]] := #9;
      FItems[i1].captions := s1;
    end;
  end;

  procedure PrepareListView_Header(s1: UnicodeString; var mono, showColumnHeaders: boolean; var seperator: AnsiChar);
  begin
    PrepareListView_Columns('description|value');
    PrepareListView_Items(s1, [maxInt]);
  end;

  procedure PrepareListView_CpuRegs(s1: UnicodeString; var mono, showColumnHeaders: boolean; var seperator: AnsiChar);
  begin
    mono := true;
    PrepareListView_Columns('reg.|content');
    PrepareListView_Items(s1, FindColumns(s1));
  end;

  procedure PrepareListView_StackDump(s1: UnicodeString; var mono, showColumnHeaders: boolean; var seperator: AnsiChar);
  begin
    mono := true;
    PrepareListView_Columns('address|data - hexadecimal|data - chars');
    PrepareListView_Items(s1, [10, 61]);
  end;

  procedure PrepareListView_Modules(s1: UnicodeString; var mono, showColumnHeaders: boolean; var seperator: AnsiChar);
  begin
    PrepareListView_Columns('^handle|file name| version|path');
    PrepareListView_Items(s1, FindColumns(s1));
  end;

  procedure PrepareListView_Processes(s1: UnicodeString; var mono, showColumnHeaders: boolean; var seperator: AnsiChar);
  var columns : TDAInteger;
  begin
    columns := FindColumns(s1);
    case length(columns) of
      3 : PrepareListView_Columns('^id|file name|priority|path');
      4 : PrepareListView_Columns('^id|file name|session|priority|path');
      5 : PrepareListView_Columns('^id|file name|gdi objects|user objects|priority|path');
      6 : PrepareListView_Columns('^id|file name|session|gdi objects|user objects|priority|path');
    end;
    PrepareListView_Items(s1, columns);
  end;

  procedure PrepareListView_DisAsm(s1: UnicodeString; var mono, showColumnHeaders: boolean; var seperator: AnsiChar);
  var lines  : TDALine;
      ai     : TDAInteger;
      index  : integer;
      i1, i2 : integer;
      s2     : UnicodeString;
  begin
    mono  := true;
    lines := FindLines(s1);
    ai    := nil;
    index := 0;
    s2    := '';
    for i1 := 0 to high(lines) do
      if lines[i1].len > 0 then begin
        if lines[i1].len > 25 then
             i2 := 25
        else i2 := lines[i1].len - 1;
        index := PosStrW('>', s1, lines[i1].start, lines[i1].start + i2);
        if index > 0 then begin
          index := index + 1 - lines[i1].start;
          if index > 10 then begin
            SetLength(ai, 2);
            ai[1] := index - 1;
            s2 := 'line|';
          end else
            SetLength(ai, 1);
          ai[0] := 9;
          break;
        end;
      end;
    PrepareListView_Columns('address|' + s2 + 'asm code|comments');
    ReplaceStrW(s1, '; --', '# --');
    ReplaceStrW(s1, ';', #9 + ';');
    ReplaceStrW(s1, '# --', '; --');
    SetLength(FItems, SubStrCountW(s1, #$D));
    for i1 := 0 to high(FItems) do begin
      s2 := SubStrW(s1, i1 + 1, #$D);
      TrimStrW(s2);
      for i2 := 0 to high(ai) do
        if Length(s2) > ai[i2] then
          s2[ai[i2]] := #9;
      if (index > 0) and (length(s2) > index) and ((s2[index] = ' ') or (s2[index] = '>')) then begin
        if s2[index] = '>' then
          FItems[i1].forceColor := $d0d0ff;
        s2[index] := char($a0);
      end;
      if PosStrW('; --', s2) > 0 then
        Delete(s2, PosStrW('; --', s2) + 2, 28);
      FItems[i1].captions := s2;
    end;
  end;

  procedure PrepareListView_Thread(s1: UnicodeString; var mono, showColumnHeaders: boolean; var seperator: AnsiChar);

    type
      TPiece = record
        str        : UnicodeString;
        cols       : TDAInteger;
        moduleCol  : integer;
        relAddrCol : integer;
        unitCol    : integer;
        lineCol    : integer;
        relLineCol : integer;
        funcCol    : integer;
      end;
      TDAPiece = array of TPiece;

    function CutInPieces(var pieces: TDAPiece) : boolean;
    // step 1: divide the whole string into good pieces
    // because if multiple callstacks are contained, they may differ in format
    var lines  : TDALine;
        b1     : boolean;
        i1, i2 : integer;
    begin
      lines := FindLines(s1);
      result := lines <> nil;
      if result then begin
        pieces := nil;
        i2 := 0;
        b1 := lines[high(lines)].len > 0;
        for i1 := high(lines) - 1 downto 0 do
          if (lines[i1].len > 0) <> b1 then begin
            if (not b1) and (Copy(s1, lines[i1 + 1].start, 10) <> '>> created') then begin
              SetLength(pieces, i2 + 1);
              pieces[i2].str := Copy(s1, lines[i1 + 1].start, maxInt);
              inc(i2);
              Delete(s1, lines[i1 + 1].start - 2, maxInt);
            end;
            b1 := not b1;
          end;
        SetLength(pieces, i2 + 1);
        pieces[i2].str := s1;
      end;
    end;

    procedure AnalyzePiece(var pi: TPiece);
    // step 2: try to find out how the columns of this piece are structured
    var lines      : TDALine;
        b1, b2     : boolean;
        i1, i2, i4 : integer;
    begin
      with pi do begin
        lines := FindLines(pi.str);
        cols := FindColumns(str, lines, false);
        moduleCol  := 1;
        relAddrCol := -1;
        unitCol    := -1;
        lineCol    := -1;
        relLineCol := -1;
        funcCol    := -1;
        b1 := Length(cols) > 1;
        if b1 then begin
          // try to find relative address column
          for i1 := 0 to high(lines) do
            if lines[i1].len > cols[1] - 2 then begin
              b1 := str[lines[i1].start + cols[0]] = '+';
              if b1 then
                for i2 := lines[i1].start + cols[0] + 1 to lines[i1].start + cols[1] - 2 do
                  if (word(str[i2]) and $ff00 <> 0) or (not (AnsiChar(str[i2]) in ['0'..'9', 'a'..'f', 'A'..'F'])) then begin
                    b1 := false;
                    break;
                  end;
              if not b1 then
                break;
            end;
          if b1 then begin
            // the relative address column can only be the 2nd one
            relAddrCol := 1;
            inc(moduleCol);
          end;
        end;
        if moduleCol > length(cols) then
          moduleCol := -1;
        if Length(cols) >= 3 + ord(relAddrCol <> -1) then
          // is there a line number column?
          for i4 := 2 + ord(ord(relAddrCol <> -1)) to Length(cols) - 1 do begin
            b1 := true;
            for i1 := 0 to high(lines) do
              if (lines[i1].len > cols[i4]) and
                 ( (i4 = high(cols)) or (lines[i1].len > cols[i4 + 1] - 2) ) then begin
                b2 := false;
                if i4 = high(cols) then
                     i2 := lines[i1].len
                else i2 := cols[i4 + 1];
                for i2 := lines[i1].start + cols[i4] to lines[i1].start + i2 - 2 do
                  if (str[i2] >= '0') and (str[i2] <= '9') then
                    b2 := true
                  else
                    if (str[i2] <> ' ') or b2 then begin
                      b1 := false;
                      break;
                    end;
                if not b1 then
                  break;
              end;
            if b1 then begin
              lineCol := i4 + 1;
              unitCol := i4;
              if Length(cols) - lineCol >= 2 then begin
                relLineCol := i4 + 2;
                funcCol := i4 + 3;
              end else
                if Length(cols) - lineCol = 1 then
                  funcCol := i4 + 2;
              break;
            end;
          end;
        if (lineCol = -1) and (Length(cols) > 1 + ord(relAddrCol <> -1)) then
          // no line column is available
          // so we search the 1st column which contains valid identifiers only
          // this will become our "unit" column then
          for i4 := 1 + ord(relAddrCol <> -1) to Length(cols) - 1 do begin
            b1 := true;
            for i1 := 0 to high(lines) do
              if (lines[i1].len > cols[i4]) and
                 ( (i4 = high(cols)) or (lines[i1].len > cols[i4 + 1] - 2) ) then begin
                if i4 = high(cols) then
                     i2 := lines[i1].len
                else i2 := cols[i4 + 1];
                s1 := Copy(str, lines[i1].start + cols[i4], i2 - cols[i4]);
                TrimStrW(s1);
                s1 := LowStrW(s1);
                KillStrW(s1, '.obj');
                KillCharsW(s1, ['.', ':']);
                if (s1 <> '') and (not (IsValidIdentW(s1) or PosTextIs1W('public%', s1) or PosTextIs1W('segment%', s1))) then begin
                  b1 := false;
                  break;
                end;
              end;
            if b1 then begin
              if Length(cols) - i4 = 2 then begin
                unitCol := i4 + 1;
                funcCol := i4 + 2;
              end else
                funcCol := i4 + 1;
              break;
            end;
          end;
        if (unitCol = -1) and (funcCol = -1) and (Length(cols) in [2, 3]) then
          // last way out: if there are 2 or 3 columns, we just guess which is which
          if Length(cols) = 3 then begin
            unitCol := 2;
            funcCol := 3;
          end else
            funcCol := 2;
      end;
    end;

    function ColumnExists(var pieces: TDAPiece; offset: pointer; var result2: boolean) : boolean;
    // returns whether a specific column integer is set
    var i1 : integer;
        c1 : NativeUInt;
    begin
      result := false;
      result2 := false;
      c1 := NativeUInt(offset) - NativeUInt(@pieces[0]);
      for i1 := 0 to high(pieces) do
        if integer(pointer(NativeUInt(@pieces[i1]) + c1)^) <> -1 then begin
          result := true;
          result2 := true;
          break;
        end;
    end;

    procedure AddColumnStr(doAdd: boolean; var s1: UnicodeString; const s2: UnicodeString; const cols: TDAInteger; col1, col2: integer);
    // extract the specified column from the line string "s2" and add it to "s1"
    var i1 : integer;
    begin
      if doAdd then
        if col1 <> -1 then begin
          if col1 < length(cols) then
               i1 := cols[col1] - cols[col2]
          else i1 := maxInt;
          s1 := s1 + #9 + Copy(s2, cols[col2], i1);
        end else
          s1 := s1 + #9;
    end;

  var i1, i2, i3, i4 : integer;
      s2             : UnicodeString;
      pieces         : TDAPiece;
      moduleColumn   : boolean;
      relAddrColumn  : boolean;
      unitColumn     : boolean;
      lineColumn     : boolean;
      relLineColumn  : boolean;
      funcColumn     : boolean;
      b1             : boolean;
  begin
    if CutInPieces(pieces) then begin
      for i3 := high(pieces) downto 0 do
        AnalyzePiece(pieces[i3]);
      // step 3: set up the overall column structure
      s1 := '^address';
      if ColumnExists(pieces, @pieces[0].relAddrCol, relAddrColumn) then s1 := s1 + '|^ rel.';
      if ColumnExists(pieces, @pieces[0]. moduleCol,  moduleColumn) then s1 := s1 + '|module';
      if ColumnExists(pieces, @pieces[0].   unitCol,    unitColumn) then s1 := s1 + '|unit';
      if ColumnExists(pieces, @pieces[0].   lineCol,    lineColumn) then s1 := s1 + '| line';
      if ColumnExists(pieces, @pieces[0].relLineCol, relLineColumn) then s1 := s1 + '| rel.';
      if ColumnExists(pieces, @pieces[0].   funcCol,    funcColumn) then s1 := s1 + '|function';
      PrepareListView_Columns(s1);
      // step 4: build up the lines one by one
      b1 := not PosStrIs1W('>> internal error', pieces[high(pieces)].str);
      for i3 := high(pieces) downto 0 do
        with pieces[i3] do begin
          i2 := Length(FItems);
          SetLength(FItems, i2 + SubStrCountW(str, #$D));
          for i1 := i2 to high(FItems) do begin
            s2 := SubStrW(str, i1 + 1 - i2, #$D);
            TrimStrW(s2);
            if (s2 = '') or ((Length(s2) > 1) and (s2[1] = '>') and (s2[2] = '>')) then begin
              // a line beginning with ">>" gets special treatment
              FItems[i1].forceColor := $ffffff;
              FItems[i1].title := b1;
              b1 := s2 = '';
            end else begin
              b1 := false;
              if cols <> nil then begin
                // we have a typical callstack line here
                // we build up the final line for our list view
                // by extracting all the columns which are available
                // and by leaving the other columns empty 
                s1 := s2;
                Delete(s2, cols[0], maxInt);
                if unitCol <> -1 then
                     i4 := unitCol - 1
                else i4 := moduleCol;
                AddColumnStr(relAddrColumn, s2, s1, cols, relAddrCol, relAddrCol - 1);
                AddColumnStr( moduleColumn, s2, s1, cols,         i4,  moduleCol - 1);
                AddColumnStr(   unitColumn, s2, s1, cols,    unitCol,    unitCol - 1);
                AddColumnStr(   lineColumn, s2, s1, cols,    lineCol,    lineCol - 1);
                AddColumnStr(relLineColumn, s2, s1, cols, relLineCol, relLineCol - 1);
                AddColumnStr(   funcColumn, s2, s1, cols,    funcCol,    funcCol - 1);
              end;
            end;
            FItems[i1].captions := s2;
          end;
        end;
    end;
  end;

  procedure PrepareListView_AutoFormat(s1: UnicodeString; var mono, showColumnHeaders: boolean; var seperator: AnsiChar);
  var i1, i2, i3, i4 : integer;
      lines          : TDALine;
      ai             : TDAInteger;
  begin
    ai := nil;
    lines := FindLines(s1);
    i2 := 0;  // number of lines with >  80 chars
    i3 := 0;  // number of lines with <= 80 chars
    mono := true;
    for i1 := 0 to high(lines) do begin
      if lines[i1].len > 80 then
        inc(i2)
      else
        inc(i3);
      if mono then
        for i4 := lines[i1].start to lines[i1].start + lines[i1].len - 1 do
          if s1[i4] <> ' ' then begin
            // mono is set to true, if all lines begin with "+" or "-"
            mono := (s1[i4] = '+') or (s1[i4] = '-') or ((i1 = 0) and (i4 = 1) and (s1[i4] = '!'));
            break;
          end;
    end;                                                
    if ((i2 + i3 > 1) and (i2 * 5 < i3)) or ((s1 <> '') and (s1[1] = '^')) then begin
      // we have lots more lines with <= 80 chars than lines with > 80 chars
      // so we use a ListView component to show this information
      showColumnHeaders := s1[1] = '^';
      if mono then begin
        ai := nil;
        SetLength(FColumns, 1);
        for i1 := 0 to high(lines) do
          if s1[lines[i1].start] = ' ' then
            s1[lines[i1].start] := char($a0);
      end else begin
        if PosStrW(#9, s1) > 0 then begin
          ai := nil;
          i4 := 1;
          for i1 := 0 to high(lines) do begin
            i3 := 1;
            for i2 := lines[i1].start to lines[i1].start + lines[i1].len - 1 do
              if s1[i2] = #9 then
                inc(i3);
            if i3 > i4 then
              i4 := i3;
          end;
          SetLength(FColumns, i4);
        end else begin
          ai := FindColumns(s1, lines);
          SetLength(FColumns, Length(ai) + 1);
        end;
      end;
      PrepareListView_Items(s1, ai);
      if showColumnHeaders then begin
        s1 := Copy(FItems[0].captions, 2, maxInt);
        for i1 := 1 to SubStrCountW(s1, #9) do
          if i1 <= Length(FColumns) then
            with FColumns[i1 - 1] do begin
              caption := SubStrW(s1, i1, #9);
              if (caption <> '') and (caption[1] = '^') then begin
                upperCase := true;
                Delete(caption, 1, 1);
              end;
              if (caption <> '') and (caption[1] = ' ') then begin
                format := LVCFMT_RIGHT;
                Delete(caption, 1, 1);
              end;
            end;
        for i1 := 0 to high(FItems) - 1 do
          FItems[i1] := FItems[i1 + 1];
        SetLength(FItems, Length(FItems) - 1);
      end;
      if mono then begin
        for i1 := 0 to high(FItems) do
          if (FItems[i1].captions <> '') and (FItems[i1].captions[1] = '+') then
            FItems[i1].forceColor := $fff8f0
          else
            if (FItems[i1].captions <> '') and (FItems[i1].captions[1] = '!') then
              FItems[i1].forceColor := $f4f4ff;
        if (FItems <> nil) and (FItems[0].captions <> '') and (FItems[0].captions[1] = '!') then
          Delete(FItems[0].captions, 1, 1);
      end;
    end;
  end;

  function GetTabClientRect : TRect;
  begin
    GetClientRect(FTabs, result);
    SendMessageA(FTabs, TCM_ADJUSTRECT, 0, NativeInt(@result));
    dec(result.Left);
    inc(result.Top, 2);
    InflateRect(result, -3, -3);
    result.Right  := result.Right  - result.Left;
    result.Bottom := result.Bottom - result.Top;
  end;

  function CreateListView(mono, showColumnHeaders: boolean; seperator: AnsiChar) : HWND;
  var lvc        : TLvColumnA;
      lvi        : TLvItemA;
      i1, i2, i3 : integer;
      s1, s2     : UnicodeString;
      b1         : boolean;
      c1         : dword;
      fnt        : HFONT;
      r1         : TRect;
      as1        : AnsiString;
  begin
    InitCommonControls;
    r1 := GetTabClientRect;
    if showColumnHeaders then
         c1 := 0
    else c1 := LVS_NOCOLUMNHEADER;
    result := CreateWindowA(WC_LISTVIEW, nil,
                            c1 or WS_CHILD or WS_VSCROLL or WS_HSCROLL or WS_BORDER or WS_CLIPCHILDREN or WS_CLIPSIBLINGS or
                            LVS_REPORT or LVS_NOSORTHEADER or LVS_SINGLESEL or LVS_OWNERDRAWFIXED,
                            r1.Left, r1.Top, r1.Right, r1.Bottom, FTabs, 0, HInstance, nil);
    if mono then
         fnt := FFont2
    else fnt := FFont1;
    SendMessageA(result, WM_SETFONT, NativeInt(fnt), 0);
    SendMessageA(result, LVM_SETIMAGELIST, LVSIL_SMALL, FImageList);
    ZeroMemory(@lvc, sizeOf(lvc));
    for i1 := 0 to high(FColumns) do begin
      lvc.mask    := LVCF_FMT or LVCF_TEXT or LVCF_WIDTH;
      lvc.fmt     := FColumns[i1].format;
      lvc.cx      := -1;
      if GetVersion and $80000000 = 0 then begin
        PWideChar(lvc.pszText) := PWideChar(FColumns[i1].caption);
        SendMessageW(result, LVM_INSERTCOLUMNW, i1, NativeInt(@lvc));
      end else begin
        as1 := AnsiString(FColumns[i1].caption);
        lvc.pszText := PAnsiChar(as1);
        SendMessageA(result, LVM_INSERTCOLUMNA, i1, NativeInt(@lvc));
      end;
    end;
    for i1 := 0 to high(FItems) do begin
      lvi.mask  := LVIF_TEXT;
      lvi.iItem := i1;
      s1 := FItems[i1].captions;
      for i2 := 0 to high(FColumns) do begin
        if (Length(s1) > 1) and (s1[1] = '>') and (s1[2] = '>') then
          Delete(s1, 3, maxInt);
        b1 := true;
        if i2 < high(FColumns) then
          for i3 := 1 to Length(s1) do
            if (word(s1[i3]) and $ff00 = 0) and (AnsiChar(s1[i3]) = seperator) then begin
              s2 := Copy(s1, 1, i3 - 1);
              b1 := false;
              break;
            end;
        if b1 then
          s2 := s1;
        Delete(s1, 1, Length(s2) + 1);
        TrimStrW(s2);
        ReplaceStrW(s2, '&', '&&');
        if FColumns[i2].upperCase then
          s2 := UpStrW(s2);
        lvi.iSubitem := i2;
        if GetVersion and $80000000 = 0 then begin
          PWideChar(lvi.pszText) := PWideChar(s2);
          if i2 = 0 then
            SendMessageW(result, LVM_INSERTITEMW, 0, NativeInt(@lvi))
          else
            SendMessageW(result, LVM_SETITEMW, 0, NativeInt(@lvi));
        end else begin
          as1 := AnsiString(s2);
          lvi.pszText := PAnsiChar(as1);
          if i2 = 0 then
            SendMessageA(result, LVM_INSERTITEMA, 0, NativeInt(@lvi))
          else
            SendMessageA(result, LVM_SETITEMA, 0, NativeInt(@lvi));
        end;
      end;
    end;
    for i1 := 0 to high(FColumns) do
      SendMessageA(result, LVM_SETCOLUMNWIDTH, i1, -1);
    ShowWindow(result, SW_SHOW);
  end;

var tab    : integer;
    b1, b2 : boolean;
    i1, i2 : integer;
    sep    : AnsiChar;
    s1, s2 : UnicodeString;
    r1     : TRect;
begin
  if FShuttingDown then
    tab := -1
  else
    tab := SendMessageA(FTabs, TCM_GETCURSEL, 0, 0);
  if FExc.BugReportHeader.Items[0] = 'allocation number' then
    inc(tab);
  b1 := false;
  b2 := true;
  sep := #9;
  if tab >= 0 then
    if tab > 0 then begin
      if FExc.BugReportSections.ItemCount > 1 then begin
        for i2 := 1 to FExc.BugReportSections.ItemCount - 1 do
          if PosStrW('$', FExc.BugReportSections.Items[i2]) = 0 then
            break;
      end else
        i2 := 1;
      if (tab = 1) and (FExc.BugReportSections.Items[0] <> 'memory dump') then begin
        s2 := '';
        for i1 := 0 to i2 - 1 do
          s2 := s2 + #$D#$A + #$D#$A +
                '>> ' + FExc.BugReportSections.Items[i1] + #$D#$A +
                        FExc.BugReportSections[FExc.BugReportSections.Items[i1]];
        Delete(s2, 1, 4);
      end else begin
        i1 := tab + i2 - 2;
        s1 := FExc.BugReportSections.Items[i1];
        s2 := FExc.BugReportSections[s1];
      end;
    end else begin
      s2 := '';
      for i1 := 0 to FExc.BugReportHeader.ItemCount - 1 do begin
        s1 := FExc.BugReportHeader.Items[i1];
        s2 := s2 + #$D#$A + s1 + #9 + FExc.BugReportHeader.Contents[s1];
      end;
      Delete(s2, 1, 2);
    end;
  if (tab <> FCurrentTab) or (s2 <> FCurrentTabContent) then begin
    if FEdit <> 0 then begin
      SendMessageA(FEdit, LVM_SETIMAGELIST, LVSIL_SMALL, 0);
      DestroyWindow(FEdit);
      FEdit := 0;
    end;
    FColumns := nil;
    FItems := nil;
    if tab >= 0 then begin
      if      PosTextIs1W('>> will be',  s2) then PrepareListView_AutoFormat(s2, b1, b2, sep)
      else if PosTextIs1W('>> internal', s2) then PrepareListView_Thread    (s2, b1, b2, sep)
      else if tab = 0                        then PrepareListView_Header    (s2, b1, b2, sep)
      else if s1 = 'memory dump'             then PrepareListView_StackDump (s2, b1, b2, sep)
      else if tab = 1                        then PrepareListView_Thread    (s2, b1, b2, sep)
      else if s1 = 'modules'                 then PrepareListView_Modules   (s2, b1, b2, sep)
      else if s1 = 'cpu registers'           then PrepareListView_CpuRegs   (s2, b1, b2, sep)
      else if s1 = 'stack dump'              then PrepareListView_StackDump (s2, b1, b2, sep)
      else if s1 = 'processes'               then PrepareListView_Processes (s2, b1, b2, sep)
      else if s1 = 'disassembling'           then PrepareListView_DisAsm    (s2, b1, b2, sep)
      else                                        PrepareListView_AutoFormat(s2, b1, b2, sep);
      if (FColumns = nil) or (FItems = nil) then begin
        r1 := GetTabClientRect;
        if GetVersion and $80000000 = 0 then
          FEdit := CreateWindowW('Edit', PWideChar(s2), WS_VISIBLE or WS_CHILD or WS_CLIPCHILDREN or WS_CLIPSIBLINGS or WS_VSCROLL or WS_BORDER or ES_READONLY or ES_MULTILINE or ES_WANTRETURN, r1.Left, r1.Top, r1.Right, r1.Bottom, FTabs, 0, HInstance, nil)
        else
          FEdit := CreateWindowA('Edit', PAnsiChar(AnsiString(s2)), WS_VISIBLE or WS_CHILD or WS_CLIPCHILDREN or WS_CLIPSIBLINGS or WS_VSCROLL or WS_BORDER or ES_READONLY or ES_MULTILINE or ES_WANTRETURN, r1.Left, r1.Top, r1.Right, r1.Bottom, FTabs, 0, HInstance, nil);
        if b1 then
          SendMessageA(FEdit, WM_SETFONT, NativeInt(FFont2), 0)
        else
          SendMessageA(FEdit, WM_SETFONT, NativeInt(FFont1), 0);
      end else begin
        FEdit := CreateListView(b1, b2, sep);
        SendMessage(FEdit, LVM_SETEXTENDEDLISTVIEWSTYLE, $10000, $10000);
      end;
      if FEditWndProc = nil then
        FEditWndProc := MethodToProcedure(self, @TExceptionBox.EditWndMethod);
      if GetVersion and $80000000 = 0 then
        FPrevEditWndProc := pointer({$ifdef win64}SetWindowLongPtrW{$else}SetWindowLongW{$endif}(FEdit, GWL_WNDPROC, NativeInt(FEditWndProc)))
      else
        FPrevEditWndProc := pointer(SetWindowLongA(FEdit, GWL_WNDPROC, NativeInt(FEditWndProc)));
    end;
    FCurrentTab := tab;
    FCurrentTabContent := s2;
  end;
end;

procedure TExceptionBox.CheckTabs;
var tci    : TTcItemA;
    i1     : integer;
    b1, b2 : boolean;
    s1     : UnicodeString;
    as1    : AnsiString;
    tabs1  : UnicodeString;
    tabs2  : UnicodeString;
    arrCh  : array [0..MAX_PATH] of WideChar;
begin
  if FExc.BugReportHeader.Items[0] = 'allocation number' then begin
    if (FExc.BugReportSections.ItemCount > 0) and (FExc.BugReportSections.Items[0] = 'memory dump') then
      tabs1 := 'memory dump'
    else
      tabs1 := 'call stack';
  end else
    tabs1 := 'general|call stack';
  if (FExc.BugReportSections.ItemCount > 1) and (PosStrW('$', FExc.BugReportSections.Items[1]) > 0) then
    tabs1 := tabs1 + 's';
  b1 := true;
  for i1 := 1 to FExc.BugReportSections.ItemCount - 1 do begin
    s1 := FExc.BugReportSections.Items[i1];
    if (not b1) or (PosStrW('$', s1) = 0) then begin
      b1 := false;
      if      s1 = 'cpu registers' then s1 := 'cpu regs'
      else if s1 = 'disassembling' then s1 := 'disasm';
      tabs1 := tabs1 + '|' + s1;
    end;
  end;
  b1 := false;
  ZeroMemory(@tci, sizeOf(tci));
  tci.mask := TCIF_TEXT;
  if GetVersion and $80000000 = 0 then
    PWideChar(tci.pszText) := arrCh
  else
    PAnsiChar(tci.pszText) := pointer(@arrCh);
  tabs2 := '';
  for i1 := SendMessageA(FTabs, TCM_GETITEMCOUNT, 0, 0) - 1 downto 0 do begin
    tci.cchTextMax := MAX_PATH;
    if GetVersion and $80000000 = 0 then begin
      b2 := SendMessageW(FTabs, TCM_GETITEMW, i1, NativeInt(@tci)) <> 0;
      if b2 then
        s1 := arrCh;
    end else begin
      b2 := SendMessageA(FTabs, TCM_GETITEMA, i1, NativeInt(@tci)) <> 0;
      if b2 then
        s1 := UnicodeString(AnsiString(PAnsiChar(@arrCh)));
    end;
    if (not b2) or (not SubStrExistsW(tabs1, s1)) then begin
      SendMessageA(FTabs, TCM_DELETEITEM, i1, 0);
      b1 := true;
    end else
      tabs2 := tabs2 + '|' + s1;
  end;
  for i1 := 1 to SubStrCountW(tabs1) do begin
    s1 := SubStrW(tabs1, i1);
    if not SubStrExistsW(tabs2, s1) then begin
      if GetVersion and $80000000 = 0 then begin
        PWideChar(tci.pszText) := PWideChar(s1);
        SendMessageW(FTabs, TCM_INSERTITEMW, i1 - 1, NativeInt(@tci));
      end else begin
        as1 := AnsiString(s1);
        tci.pszText := PAnsiChar(as1);
        SendMessageA(FTabs, TCM_INSERTITEMA, i1 - 1, NativeInt(@tci));
      end;
      b1 := true;
    end;
  end;
  if b1 then
    InvalidateRect(FTabs, nil, false);
end;

constructor TExceptionBox.Create(const exc: IMEException; defaultMsgBox, detailsBtn, makeSound: boolean);
const CRatio = 135;
var doFocus : boolean;
    view2   : boolean;
    lastW   : integer;

  function CreateWindow_(const class_, text: UnicodeString; style: dword; ix, iy, iw, ih: dword; parent: HWND) : HWND;
  begin
    if GetVersion and $80000000 = 0 then
      result := CreateWindowW(PWideChar(class_), PWideChar(text), WS_VISIBLE or WS_CHILD or style, ix, iy, iw, ih, parent, 0, HInstance, nil)
    else
      result := CreateWindowA(PAnsiChar(AnsiString(class_)), PAnsiChar(AnsiString(text)), WS_VISIBLE or WS_CHILD or style, ix, iy, iw, ih, parent, 0, HInstance, nil);
    SendMessageA(result, WM_SETFONT, NativeInt(FFont1), 0);
  end;

  function CreateButton(const caption: UnicodeString; vis: boolean; image: integer; var ix: integer; iy, ii, iw: integer) : HWND;
  var style : dword;
  begin
    if vis then begin
      if image >= 4 then
        if view2 then
             iw := lastW
        else ii := 1;
      style := WS_TABSTOP;
      if not FDefaultMsgBox then
        style := style or BS_OWNERDRAW;
      if ((image = ord(FExc.FocusedButton)) or ((image = 4) and FDefaultMsgBox)) and doFocus then
        style := style or BS_DEFPUSHBUTTON;
      result := CreateWindow_('Button', caption, style, ix, iy + (FBtnHeight + 4) * ii, iw - 4, FBtnHeight, FMainWnd);
      if (not view2) or (image < 4) then
        inc(ix, iw);
      SetWindowLongA(result, GWL_USERDATA, image);
      if ((image = ord(FExc.FocusedButton)) or ((image = 4) and FDefaultMsgBox)) and doFocus then begin
        SetFocus(result);
        doFocus := false;
      end;
    end else
      result := 0;
  end;

var wndClass : TWndClass;
    i1       : integer;
    iw, ih   : integer;
    ix, iy   : integer;
    bw       : integer;  // buttonwidth
    fw       : integer;  // fullwidth
    errorTxt : UnicodeString;
    s1       : UnicodeString;
    c1       : dword;
    m1       : HMENU;
    rect     : TRect;
    bi       : TBitmapInfo;
    sendW, saveW, printW, detailsW, continueW, restartW, closeW : integer;
    sendV, saveV, printV, detailsV, continueV, restartV, closeV : boolean;
                          detailsC, continueC                   : UnicodeString;
begin
  {$ifdef log}log('TExceptionBox.Create'); indentLog;{$endif}
  inherited Create;
  FExc := exc;
  FDefaultMsgBox := defaultMsgBox;
  FCurrentTab := -1;
  FImageList := ImageList_Create(16, 16, ILC_COLOR32 or ILC_MASK, 1, 1);
  if (not defaultMsgBox) and FExc.AutoShowBugReport then
    FExc.ShowBtnVisible := false;
  if      CheckAutoBtn(FExc.AutoClose  ) and FExc.  CloseBtnVisible          then FExc.FocusedButton :=    bCloseApplication
  else if CheckAutoBtn(FExc.AutoRestart) and FExc.RestartBtnVisible          then FExc.FocusedButton :=  bRestartApplication
  else if FExc.AutoContinue and FExc.ContinueBtnVisible and FExc.CanContinue then FExc.FocusedButton := bContinueApplication;
  s1 := FExc.ExceptMessage;
  if not IsClass(FExc.ExceptObject, EncodeUtf8(DontReformatExcMsg)) then
    for i1 := length(s1) - 10 downto 20 do
      if (s1[i1] = '.') and (s1[i1 + 1] = ' ') then begin
        s1[i1 + 1] := #$D;
        Insert(#$A, s1, i1 + 2);
      end;
  if defaultMsgBox then begin
    if FExc.ExceptType = etFrozen then begin
      errorTxt := FExc.FrozenMsg;
      ExpandVars(FExc.Module, errorTxt, FExc.ExceptClass, s1, '', '');
    end else
      if CustomizeSimpleMsgBox then begin
        errorTxt := FExc.ExceptMsg;
        ExpandVars(FExc.Module, errorTxt, FExc.ExceptClass, s1, '', '');
      end else
        errorTxt := s1;
    if CustomizeSimpleMsgBox then
      s1 := FExc.TitleBar
    else
      s1 := KillExt(ExtractFileNameW(ModuleName(0)));
  end else begin
    if FExc.ExceptType = etFrozen then
         errorTxt := FExc.FrozenMsg
    else errorTxt := FExc.ExceptMsg;
    ExpandVars(FExc.Module, errorTxt, FExc.ExceptClass, s1, '', '');
    s1 := FExc.TitleBar;
  end;
  ZeroMemory(@wndClass, sizeOf(wndClass));
  with wndClass do begin
    style         := CS_CLASSDC or CS_PARENTDC;
    hInstance     := madExcept.HInstance;
    hbrBackground := COLOR_BTNFACE + 1;
    hCursor       := LoadCursor(0, IDC_ARROW);
    if GetVersion and $80000000 = 0 then begin
      lpfnWndProc := @DefWindowProcW;
      PWideChar(lpszClassname) := 'madExceptWndClass';
      RegisterClassW(PWndClassW(@wndClass)^);
    end else begin
      lpfnWndProc := @DefWindowProcA;
      PAnsiChar(lpszClassname) := 'madExceptWndClass';
      RegisterClassA(PWndClassA(@wndClass)^);
    end;
  end;
  if (not defaultMsgBox) and FExc.AutoShowBugReport then
       c1 := WS_SIZEBOX or WS_MAXIMIZEBOX or WS_MINIMIZEBOX
  else c1 := 0;
  // in NT4 you sometimes have to give exactly the same *pointer*
  // which you used in RegisterClass, the same *string* sometimes fails
  if GetVersion and $80000000 = 0 then
    FMainWnd := CreateWindowExW(WS_EX_DLGMODALFRAME or WS_EX_TOPMOST, PWideChar(wndClass.lpszClassname), PWideChar(s1), WS_CAPTION or WS_SYSMENU or WS_CLIPCHILDREN or WS_CLIPSIBLINGS or c1, 0, 0, 100, 100, 0, 0, HInstance, nil)
  else
    FMainWnd := CreateWindowExA(WS_EX_DLGMODALFRAME or WS_EX_TOPMOST, PAnsiChar(wndClass.lpszClassname), PAnsiChar(AnsiString(s1)), WS_CAPTION or WS_SYSMENU or WS_CLIPCHILDREN or WS_CLIPSIBLINGS or c1, 0, 0, 100, 100, 0, 0, HInstance, nil);
  FDialogWndProc := MethodToProcedure(self, @TExceptionBox.DialogWndMethod);
  if GetVersion and $80000000 = 0 then
    {$ifdef win64}SetWindowLongPtrW{$else}SetWindowLongW{$endif}(FMainWnd, GWL_WNDPROC, NativeInt(FDialogWndProc))
  else
    SetWindowLongA(FMainWnd, GWL_WNDPROC, NativeInt(FDialogWndProc));
  if defaultMsgBox or (not FExc.AutoShowBugReport) then begin
    m1 := GetSystemMenu(FMainWnd, false);
    RemoveMenu(m1, SC_MINIMIZE, MF_BYCOMMAND);
    RemoveMenu(m1, SC_MAXIMIZE, MF_BYCOMMAND);
    RemoveMenu(m1, SC_RESTORE,  MF_BYCOMMAND);
    RemoveMenu(m1, SC_SIZE,     MF_BYCOMMAND);
  end;
  FFont1 := CreateFont(-11, 0, 0, 0, 400, 0, 0, 0, DEFAULT_CHARSET, OUT_DEFAULT_PRECIS, CLIP_DEFAULT_PRECIS, DEFAULT_QUALITY, DEFAULT_PITCH or FF_DONTCARE, 'Tahoma');
  if FFont1 = 0 then
    FFont1 := CreateFont(-12, 0, 0, 0, 400, 0, 0, 0, DEFAULT_CHARSET, OUT_DEFAULT_PRECIS, CLIP_DEFAULT_PRECIS, DEFAULT_QUALITY, DEFAULT_PITCH or FF_DONTCARE, 'MS Sans Serif');
  FFont2 := CreateFont(-11, 0, 0, 0, 400, 0, 0, 0, DEFAULT_CHARSET, OUT_DEFAULT_PRECIS, CLIP_DEFAULT_PRECIS, DEFAULT_QUALITY, DEFAULT_PITCH or FF_DONTCARE, 'Courier New');
  FFont3 := CreateFont(-8, 0, 0, 0, 400, 0, 0, 0, DEFAULT_CHARSET, OUT_DEFAULT_PRECIS, CLIP_DEFAULT_PRECIS, DEFAULT_QUALITY, DEFAULT_PITCH or FF_DONTCARE, 'Small Fonts');
  FTmpDC := CreateCompatibleDC(0);
  FOldFont := SelectObject(FTmpDC, FFont1);
  SetBkMode(FTmpDC, TRANSPARENT);
  lastW     := 0;
  sendV     :=  FExc.SendBtnVisible     and (not defaultMsgBox);
  saveV     :=  FExc.SaveBtnVisible     and (not defaultMsgBox);
  printV    :=  FExc.PrintBtnVisible    and (not defaultMsgBox);
  detailsV  := (FExc.ShowBtnVisible     and (not defaultMsgBox)) or (defaultMsgBox and detailsBtn);
  continueV :=  FExc.ContinueBtnVisible                          or  defaultMsgBox;
  restartV  :=  FExc.RestartBtnVisible  and (not defaultMsgBox);
  closeV    :=  FExc.CloseBtnVisible    and (not defaultMsgBox);
  if defaultMsgBox then begin
    FBtnHeight := 23;
    continueC := FExc.OkBtnCaption;
    detailsC := FExc.DetailsBtnCaption;
  end else begin
    if FExc.NoOwnerDrawButtons then
         FBtnHeight := 26
    else FBtnHeight := 22;
    continueC := FExc.ContinueBtnCaption;
    detailsC := FExc.ShowBtnCaption;
  end;
  sendW     := GetTextWidth(4 + 27 + 8, FExc.   SendBtnCaption,     sendV);
  saveW     := GetTextWidth(4 + 27 + 8, FExc.   SaveBtnCaption,     saveV);
  printW    := GetTextWidth(4 + 27 + 8, FExc.  PrintBtnCaption,    printV);
  detailsW  := GetTextWidth(4 + 27 + 8,               detailsC,  detailsV);
  continueW := GetTextWidth(4 + 27 + 8,              continueC, continueV, @lastW);
  restartW  := GetTextWidth(4 + 27 + 8, FExc.RestartBtnCaption,  restartV, @lastW);
  closeW    := GetTextWidth(4 + 27 + 8, FExc.  CloseBtnCaption,    closeV, @lastW);
  if defaultMsgBox then begin
    if continueW < 75 then continueW := 79;
    if  detailsW < 75 then  detailsW := 79;
  end;
  if lastW > sendW then i1 := lastW
  else                  i1 := sendW;
  if detailsW > i1 then i1 := detailsW;
  if saveW    > i1 then i1 := saveW;
  if printW   > i1 then i1 := printW;
  ZeroMemory(@bi, sizeOf(bi));
  FTmpWidth := i1 - 4;
  bi.bmiHeader.biSize     := sizeOf(bi.bmiHeader);
  bi.bmiHeader.biWidth    := FTmpWidth;
  bi.bmiHeader.biHeight   := FBtnHeight;
  bi.bmiHeader.biPlanes   := 1;
  bi.bmiHeader.biBitCount := 32;
  FTmpBmp := CreateDIBSection(FTmpDC, bi, DIB_RGB_COLORS, pointer(FTmpBits), 0, 0);
  FOldBmp := SelectObject(FTmpDC, FTmpBmp);
  doFocus := true;
  ih := ord(continueV) + ord(restartV) + ord(closeV);
  view2 := (ih > 1) and ( sendV or saveV or printV or detailsV );
  if ih = 1 then
    ih := 2;
  if defaultMsgBox then begin
    bw := 12 + continueW + 14;
    if detailsBtn then
      bw := bw + 2 + detailsW;
    iw := 11 + 11 - 2;
  end else
    if view2 then begin
      bw := 6 + sendW + saveW + printW + detailsW + lastW + 2;
      iw := 11 + 11 + 10 + lastW + 2;
    end else begin
      bw := 6 + sendW + saveW + printW + detailsW + continueW + restartW + closeW + 2;
      iw := 11 + 11 - 2;
    end;
  if FindResourceA(FExc.Module, 'MEIBIG', PAnsiChar(RT_BITMAP)) <> 0 then begin
    inc(iw, 32 + 8);
    FIcoWnd := CreateWindow_('Button', '', BS_OWNERDRAW or WS_DISABLED, 9, 10, 32, 32, FMainWnd);
    SetWindowLongA(FIcoWnd, GWL_USERDATA, 8);
  end else
    FIcoWnd := 0;
  fw := bw;
  if CFullWidth > fw then
    fw := CFullWidth;
  if ExceptionBoxWidth > fw then
    fw := ExceptionBoxWidth;
  SetRect(rect, 0, 0, fw - iw, 0);
  if GetVersion and $80000000 = 0 then
    DrawTextW(FTmpDC, PWideChar(errorTxt), -1, rect, DT_CALCRECT or DT_WORDBREAK)
  else
    DrawTextA(FTmpDC, PAnsiChar(AnsiString(errorTxt)), -1, rect, DT_CALCRECT or DT_WORDBREAK);
  if rect.Right + iw > bw then
       iw := rect.Right + iw
  else iw := bw;
  fw := CFullWidth;
  if ExceptionBoxWidth > fw then
    fw := ExceptionBoxWidth;
  if fw > GetSystemMetrics(SM_CXSCREEN) - GetSystemMetrics(SM_CYCAPTION) * 5 then
    fw := GetSystemMetrics(SM_CXSCREEN) - GetSystemMetrics(SM_CYCAPTION) * 5;
  if (not defaultMsgBox) and FExc.AutoShowBugReport and (fw > iw) then
    iw := fw;
  if (FIcoWnd <> 0) and (rect.Bottom < 26) then
       iy := 5 + 26
  else iy := 5 + rect.Bottom;
  if ih = 3 then
    if view2 then begin
      dec(iy, FBtnHeight + 4);
      if iy < 7 then
        iy := 7;
    end else
      ih := 2;
  if defaultMsgBox then begin
    if detailsBtn then
      ix := (iw - continueW + 4 - detailsW + 4 - 6) div 2
    else
      ix := (iw - continueW + 4) div 2;
    FContinue := CreateButton(continueC, continueV, 4, ix, iy, 1, continueW);
    inc(ix, 2);
    FDetails  := CreateButton( detailsC,  detailsV, 3, ix, iy, 1, detailsW);
    ih := iy + (FBtnHeight + 4) * 2 + 7;
  end else begin
    ix := 6;
    FSend     := CreateButton(FExc. SendBtnCaption,    sendV, 0, ix, iy, ih - 1,    sendW);
    FSave     := CreateButton(FExc. SaveBtnCaption,    saveV, 1, ix, iy, ih - 1,    saveW);
    FPrint    := CreateButton(FExc.PrintBtnCaption,   printV, 2, ix, iy, ih - 1,   printW);
    FDetails  := CreateButton(            detailsC, detailsV, 3, ix, iy, ih - 1, detailsW);
    if view2 then
         ix := iw - lastW - 2
    else ix := iw - continueW - restartW - closeW - 2;
    FContinue := CreateButton(             continueC, continueV, 4, ix, iy, 0,   continueW);
    FRestart  := CreateButton(FExc.RestartBtnCaption,  restartV, 5, ix, iy, ord(FExc.ContinueBtnVisible), restartW);
    FClose    := CreateButton(FExc.  CloseBtnCaption,    closeV, 6, ix, iy, ih - 1, closeW);
    ih := iy + (FBtnHeight + 4) * ih + 2;
  end;
  if continueV and (not FExc.CanContinue) and (restartV or closeV) then begin
    EnableWindow(FContinue, false);
    SetWindowLongA(FContinue, GWL_USERDATA, 7);
  end;
  rect.Left := 11;
  rect.Top  := 12;
  if FIcoWnd <> 0 then begin
    rect.Left := 11 + 32 + 8;
    if rect.Bottom < 26 then
      rect.Top := 12 + (26 - rect.Bottom) div 2;
  end;
  CreateWindow_('Static', errorTxt, SS_LEFT, rect.Left, rect.Top, rect.Right, rect.Bottom, FMainWnd);
  {$ifdef noncommercial}
    if (not defaultMsgBox) or detailsBtn then begin
      FNCLabelY := ih - 2;
      if (not defaultMsgBox) and FExc.AutoShowBugReport then
           inc(ih, 9)
      else inc(ih, 11);
    end;
  {$endif}
  iy := ih;
  if (not defaultMsgBox) and FExc.AutoShowBugReport then
    if ExceptionBoxHeight > CFullWidth then
      inc(ih, ExceptionBoxHeight * 100 div CRatio)
    else
      inc(ih, CFullWidth         * 100 div CRatio);
  if ih > GetSystemMetrics(SM_CYSCREEN) - GetSystemMetrics(SM_CYCAPTION) * 5 then
    ih := GetSystemMetrics(SM_CYSCREEN) - GetSystemMetrics(SM_CYCAPTION) * 5;
  if (not defaultMsgBox) and FExc.AutoShowBugReport then begin
    FTabs := CreateWindow_(WC_TABCONTROL, '', WS_CLIPCHILDREN or WS_CLIPSIBLINGS, 5, iy + 2, iw - 9, ih - iy - 6, FMainWnd);
    FListViewWndProc := MethodToProcedure(self, @TExceptionBox.ListViewWndProc);
    if GetVersion and $80000000 = 0 then
      FOldListViewWndProc := pointer({$ifdef win64}SetWindowLongPtrW{$else}SetWindowLongW{$endif}(FTabs, GWL_WNDPROC, NativeInt(FListViewWndProc)))
    else
      FOldListViewWndProc := pointer(SetWindowLongA(FTabs, GWL_WNDPROC, NativeInt(FListViewWndProc)));
    CheckTabs;
    CheckCurrentTab;
    if GetClientRect(FEdit, rect) then begin
      c1 := dword(SendMessage(FEdit, LVM_APPROXIMATEVIEWRECT, FExc.BugReportHeader.ItemCount, -1));
      if (c1 shr 16 > dword(rect.Bottom - rect.Top)) and (c1 shr 16 < dword(rect.Bottom - rect.Top) * 2) then begin
        c1 := c1 shr 16 - dword(rect.Bottom);
        ih := ih + integer(c1);
        if GetWindowRect(FTabs, rect) then
          SetWindowPos(FTabs, 0, rect.Left, rect.Top, rect.Right - rect.Left, dword(rect.Bottom - rect.Top) + c1, SWP_NOACTIVATE or SWP_NOMOVE or SWP_NOZORDER);
        if GetWindowRect(FEdit, rect) then
          SetWindowPos(FEdit, 0, rect.Left, rect.Top, rect.Right - rect.Left, dword(rect.Bottom - rect.Top) + c1, SWP_NOACTIVATE or SWP_NOMOVE or SWP_NOZORDER);
      end;
    end; 
  end;
  SetWindowPos(FMainWnd, 0, (GetSystemMetrics(SM_CXSCREEN) - iw) div 2, (GetSystemMetrics(SM_CYSCREEN) - ih) div 2, iw, ih, SWP_NOZORDER);
  GetClientRect(FMainWnd, rect);
  iw := iw + iw - (rect.Right - rect.Left);
  ih := ih + ih - (rect.Bottom - rect.Top);
  SetWindowPos(FMainWnd, 0, (GetSystemMetrics(SM_CXSCREEN) - iw) div 2, (GetSystemMetrics(SM_CYSCREEN) - ih) div 2, iw, ih, SWP_NOZORDER);
  GetWindowRect(FMainWnd, rect);
  FMinWidth  := rect.Right  - rect.Left;
  FMinHeight := rect.Bottom - rect.Top;
  FSizingDone := true;
  if not defaultMsgBox then
    if      CheckAutoBtn(FExc.AutoClose  ) and closeV                         then FTimerBtn := FClose
    else if CheckAutoBtn(FExc.AutoRestart) and restartV                       then FTimerBtn := FRestart
    else if FExc.AutoContinue              and continueV and FExc.CanContinue then FTimerBtn := FContinue;
  if FTimerBtn <> 0 then begin
    FTime  := GetTickCount;
    FTimer := SetTimer(FMainWnd, 777, 10, nil);
  end;
  if @OnExceptBoxCreate <> nil then
    OnExceptBoxCreate(FMainWnd, defaultMsgBox);
  if makeSound then
    MessageBeep(MB_ICONHAND);
  ShowWindow(FMainWnd, SW_SHOWNORMAL);
  if IsIconic(FMainWnd) then
    ShowWindow(FMainWnd, SW_RESTORE);
  BringWindowToTop(FMainWnd);
  SetForegroundWindow(FMainWnd);
  if FExc.ExceptType = etFrozen then
    PostMessageA(AntiFreezeWnd, AntiFreezeMsg, FMainWnd, 0);
  FExc.RegisterBugReportCallback(BugReportChanged, false);
end;

constructor TExceptionBox.Create(parent: HWND; const rect: TRect);

  function CreateWindow_(const class_, text: UnicodeString; style: dword; ix, iy, iw, ih: dword; parent: HWND) : HWND;
  begin
    if GetVersion and $80000000 = 0 then
      result := CreateWindowExW(WS_EX_CONTROLPARENT, PWideChar(class_), PWideChar(text), WS_VISIBLE or WS_CHILD or TCS_FOCUSONBUTTONDOWN or style, ix, iy, iw, ih, parent, 0, HInstance, nil)
    else
      result := CreateWindowExA(WS_EX_CONTROLPARENT, PAnsiChar(AnsiString(class_)), PAnsiChar(AnsiString(text)), WS_VISIBLE or WS_CHILD or TCS_FOCUSONBUTTONDOWN or style, ix, iy, iw, ih, parent, 0, HInstance, nil);
    SendMessageA(result, WM_SETFONT, NativeInt(FFont1), 0);
  end;

begin
  inherited Create;
  FMainWnd := parent;
  FImageList := ImageList_Create(16, 16, ILC_COLOR32 or ILC_MASK, 1, 1);
  FFont1 := CreateFont(-11, 0, 0, 0, 400, 0, 0, 0, DEFAULT_CHARSET, OUT_DEFAULT_PRECIS, CLIP_DEFAULT_PRECIS, DEFAULT_QUALITY, DEFAULT_PITCH or FF_DONTCARE, 'Tahoma');
  if FFont1 = 0 then
    FFont1 := CreateFont(-12, 0, 0, 0, 400, 0, 0, 0, DEFAULT_CHARSET, OUT_DEFAULT_PRECIS, CLIP_DEFAULT_PRECIS, DEFAULT_QUALITY, DEFAULT_PITCH or FF_DONTCARE, 'MS Sans Serif');
  FFont2 := CreateFont(-11, 0, 0, 0, 400, 0, 0, 0, DEFAULT_CHARSET, OUT_DEFAULT_PRECIS, CLIP_DEFAULT_PRECIS, DEFAULT_QUALITY, DEFAULT_PITCH or FF_DONTCARE, 'Courier New');
  FFont3 := CreateFont(-8, 0, 0, 0, 400, 0, 0, 0, DEFAULT_CHARSET, OUT_DEFAULT_PRECIS, CLIP_DEFAULT_PRECIS, DEFAULT_QUALITY, DEFAULT_PITCH or FF_DONTCARE, 'Small Fonts');
  FTabs := CreateWindow_(WC_TABCONTROL, '', WS_CLIPCHILDREN or WS_CLIPSIBLINGS, rect.left, rect.top, rect.right - rect.left + 2, rect.bottom - rect.top + 2, FMainWnd);
  FListViewWndProc := MethodToProcedure(self, @TExceptionBox.ListViewWndProc);
  if GetVersion and $80000000 = 0 then
    FOldListViewWndProc := pointer({$ifdef win64}SetWindowLongPtrW{$else}SetWindowLongW{$endif}(FTabs, GWL_WNDPROC, NativeInt(FListViewWndProc)))
  else
    FOldListViewWndProc := pointer(SetWindowLongA(FTabs, GWL_WNDPROC, NativeInt(FListViewWndProc)));
end;

destructor TExceptionBox.Destroy;
begin
  {$ifdef log}unindentLog; log('TExceptionBox.Destroy');{$endif}
  if FImageList <> 0 then
    ImageList_Destroy(FImageList);
  FExc.UnregisterBugReportCallback(BugReportChanged);
  if FDialogWndProc <> nil then
    VirtualFree(FDialogWndProc, 0, MEM_RELEASE);
  if FEditWndProc <> nil then
    VirtualFree(FEditWndProc, 0, MEM_RELEASE);
  if FListViewWndProc <> nil then
    VirtualFree(FListViewWndProc, 0, MEM_RELEASE);
  if FOldBmp <> 0 then
    SelectObject(FTmpDC, FOldBmp);
  if FOldFont <> 0 then
    SelectObject(FTmpDC, FOldFont);
  if FTmpDC <> 0 then
    DeleteDC(FTmpDC);
  if FTmpBmp <> 0 then
    DeleteObject(FTmpBmp);
  if FFont1 <> 0 then
    DeleteObject(FFont1);
  if FFont2 <> 0 then
    DeleteObject(FFont2);
  if FFont3 <> 0 then
    DeleteObject(FFont3);
  inherited;
end;

procedure TExceptionBox.UpdateException(const exc: IMEException);
var oldTab : integer;
begin
  FExc := exc;
  CheckTabs;
  oldTab := FCurrentTab;
  CheckCurrentTab;
  if FCurrentTab = -1 then begin
    if FExc.BugReportHeader.Items[0] <> 'allocation number' then begin
      SendMessageA(FTabs, TCM_SETCURSEL, oldTab, 0);
      while (SendMessageA(FTabs, TCM_GETCURSEL, 0, 0) = -1) and (oldTab > 0) do begin
        dec(oldTab);
        SendMessageA(FTabs, TCM_SETCURSEL, oldTab, 0);
      end;
    end else
      SendMessageA(FTabs, TCM_SETCURSEL, 0, 0);
    CheckCurrentTab;
  end;
end;

function CreateExceptionView(parent: HWND; const rect: TRect; out tabs: HWND) : TObject;
begin
  result := TExceptionBox.Create(parent, rect);
  tabs := TExceptionBox(result).FTabs;
end;

procedure CloseExceptionView(view: TObject);
begin
  TExceptionBox(view).CloseMainWnd;
  TExceptionBox(view).Free;
end;

procedure UpdateExceptionView(view: TObject; const exc: IMEException);
begin
  TExceptionBox(view).UpdateException(exc);
end;

function DefaultBugReportHtml(const bugReport: UnicodeString; const settings: IMESettings) : UnicodeString;
var s1 : UnicodeString;
begin
  result := '<html><head><title>' + settings.TitleBar + '</title></head><body>' + #$D#$A +
            '<table border="0" width="100%" height="100%">' + #$D#$A +
            '<tr><td colspan=4 style="height:2pt;"></td></tr>' + #$D#$A +
            '<tr><td colspan=4 valign="top">' +
            '<p style="font-family:Tahoma,''MS Sans Serif'';font-size:13pt;margin-left:4px;">';
  s1 := settings.ExceptMsg;
  ReplaceTextW(s1, '%LF%', '<br>' + #$D#$A);
  ExpandVars(settings.Module, s1, ExtractBugReportHeaderField(bugReport, 'exception class'), ExtractBugReportHeaderField(bugReport, 'exception message'), bugReport, ExtractBugReportSection(bugReport, 'error details'));
  result := result + s1 + '</p></td></tr>' + #$D#$A +
            '<tr><td colspan=4 style="height:8pt;"></td></tr>' + #$D#$A +
            '<tr><td><button onClick="history.back();" style="height:19.5pt;">&nbsp;';
  if settings.ContinueBtnVisible then
       s1 := settings.ContinueBtnCaption
  else s1 := 'continue application';
  result := result + s1 + '&nbsp;</button></td>' + #$D#$A +
            '<td><p>&nbsp;&nbsp;</p></td>' + #$D#$A +
            '<td>';
  if (not settings.AutoShowBugReport) and settings.ShowBtnVisible then
    s1 := '<button onClick="document.getElementById(''bugReport'').style.' +
          'visibility=''visible'';this.style.visibility=''hidden'';" ' +
          'style="height:19.5pt;">&nbsp;' + settings.ShowBtnCaption + '&nbsp;</button>'
  else
    s1 := '&nbsp;';
  result := result + s1 + '</td>' + #$D#$A +
            '<td width="100%"></td></tr>' + #$D#$A +
            '<tr><td colspan=4 style="height:8pt;"></td></tr>' + #$D#$A +
            '<tr><td colspan=4 height="100%">' + #$D#$A +
            '<textarea id="bugReport" readonly cols="80" rows="20" style="width:100%;height:100%;';
  if not settings.AutoShowBugReport then
    result := result + 'visibility:hidden;';
  result := result + '">' + #$D#$A +
            bugReport + '</textarea></td></tr></table></body></html>';
end;

procedure ShowException(exceptIntf: IMEException);

  procedure ShowExceptBox(showSetting: TMEShowSetting; makeSound: boolean = true);
  type TCheckSynchronize = function (timeout: integer = 0) : boolean;
  var eb  : TExceptionBox;
      msg : TMsg;
      b1  : boolean;
  begin
    eb := TExceptionBox.Create(exceptIntf, showSetting <> ssFullBox, showSetting = ssDetailBox, makeSound);
    while IsWindow(eb.Handle) and (dword(integer(GetMessage(msg, 0, 0, 0)) + 1) > 1) do begin
      if (msg.message = WM_KEYDOWN) and (msg.wParam = VK_ESCAPE) then begin
        msg.hwnd    := eb.Handle;
        msg.message := WM_CLOSE;
        msg.wParam  := 0;
        msg.lParam  := 0;
      end else
        if (msg.message = WM_KEYDOWN) and (msg.wParam = VK_F1) then begin
          b1 := false;
          DoFireHandlers(eb.FMainWnd, 1, eaHelp, eb.FExc, b1);
        end else
          if (msg.message = WM_KEYDOWN) and (integer(msg.wParam) = ShowBugReportKey) and
             (GetKeyState(VK_SHIFT  ) and $80 = $80) and
             (GetKeyState(VK_CONTROL) and $80 = $80) and
             (GetKeyState(VK_MENU   ) and $80 = $80) and
             (showSetting in [ssDetailBox, ssFullBox]) and
             (not exceptIntf.AutoShowBugReport) then begin
            eb.DoDetails;
          end else
            if (msg.message = WM_KEYDOWN) and (msg.wParam = ord('C')) and (GetKeyState(VK_CONTROL) and $80 = $80) then begin
              msg.wParam := WM_NULL;
              if exceptIntf.AutoShowBugReport then
                FillClipboard(exceptIntf.GetBugReport(false))
              else
                FillClipboard(exceptIntf.ExceptMessage);
            end;
      if (msg.message = WM_NULL) and (GetCurrentThreadId = MainThreadId) and (Classes_CheckSynchronize <> nil) then
        TCheckSynchronize(Classes_CheckSynchronize);
      if (msg.hwnd = eb.FEdit) or (not IsDialogMessage(eb.Handle, msg)) then begin
        TranslateMessage(msg);
        DispatchMessage(msg);
      end;
    end;
    b1 := (showSetting in [ssDetailBox, ssFullBox]) and eb.FReshow;
    eb.Free;
    if b1 then begin
      exceptIntf.AutoShowBugReport := true;
      exceptIntf.AutoContinue      := false;
      exceptIntf.AutoRestart       := 0;
      exceptIntf.AutoClose         := 0;
      ShowExceptBox(ssFullBox, false);
    end;
  end;

var s1    : UnicodeString;
    assis : INVAssistant;
begin
  {$ifdef log}log('ShowException, frozen: ' + booleanToCharA(exceptIntf.ExceptType = etFrozen) + ', exceptObject: ' + IntToHexExA(NativeUInt(exceptIntf.ExceptObject)) + ', exceptAddr: ' + IntToHexExA(NativeUInt(exceptIntf.ExceptAddr)) + ', canContinue: ' + booleanToCharA(exceptIntf.CanContinue));{$endif}
  if DetectConsole and IsConsole then begin
    if CGIApp_TCGIApplication_CGIHandleException = nil then begin
      if exceptIntf.ExceptType = etFrozen then
           s1 := exceptIntf.FrozenMsg
      else s1 := exceptIntf.ExceptMsg;
      ExpandVars(exceptIntf.Module, s1, exceptIntf.ExceptClass, exceptIntf.ExceptMessage, '', '');
      {$ifdef d6}
        if GetVersion and $80000000 = 0 then
          WriteLn(s1)
        else
      {$endif}
        WriteLn(AnsiString(s1));
      if exceptIntf.AutoShowBugReport or exceptIntf.ShowBtnVisible then begin
        exceptIntf.ShowPleaseWaitBox := false;
        WriteLn;
        s1 := exceptIntf.GetBugReport(true);
        {$ifdef d6}
          if GetVersion and $80000000 = 0 then
            WriteLn(s1)
          else
        {$endif}
          WriteLn(AnsiString(s1));
      end;
    end else begin
      s1 := 'Content-Type: text/html' + #$D#$A + #$D#$A + BugReportHtml(exceptIntf.GetBugReport(true), exceptIntf);
      {$ifdef d6}
        if GetVersion and $80000000 = 0 then
          WriteLn(s1)
        else
      {$endif}
        WriteLn(AnsiString(s1));
    end;
  end else
    case exceptIntf.ShowSetting of
      ssFullBox   : ShowExceptBox(ssFullBox);
      ssAssistant : begin
                      assis := exceptIntf.GetAssistant(exceptIntf.ShowAssistant);
                      if assis <> nil then begin
                        if assis.ShowModal = nvmOk then
                          PutAssisIntoBugReport(assis, exceptIntf);
                        (exceptIntf as IMESettingsEx).FillFormCache(assis);
                      end else
                        ShowExceptBox(ssFullBox);
                    end;
      ssDetailBox : ShowExceptBox(ssDetailBox);
      ssSimpleBox : ShowExceptBox(ssSimpleBox);
    end;
end;

// ***************************************************************
// move exceptions to (and then handle them in) a seperate thread

type
  THandleExceptionParams = record
    event            : THandle;
    callingThreadId  : dword;
    exceptType       : TExceptType;
    exceptObject     : TObject;
    exceptAddr       : pointer;
    canContinue      : boolean;
    currentEsp       : NativeUInt;
    currentEbp       : NativeUInt;
    context          : PContext;
    exceptionRecord  : TExceptionRecord;
    showReport       : TPUnicodeString;
    source           : TExceptSource;
    relatedObject    : TObject;
    package          : HMODULE;
    preparedStackPtr : pointer;
    preparedStackLen : integer;
    { $ifndef d2009}
      inner            : PInnerException;
    { $endif}
  end;

var
  HandleExceptionTid : dword = $FFFFFFFF;
  HandleExceptionTh  : THandle = 0;
  HandleExceptionRP  : THandle = 0;  //  read pipe
  HandleExceptionWP  : THandle = 0;  // write pipe
  HandleExceptionTls : pointer = nil;

threadvar
  // bug report cache for ISAPI dlls
  isapiBugReport  : UnicodeString;
  isapiExceptAddr : pointer;

procedure CheckAutoSave(const exceptIntf: IMEException; final: boolean);
var b1 : boolean;
begin
  if exceptIntf.AutoSave and
     ( (not exceptIntf.AutoSaveIfNotSent) or
       (final and (not (exceptIntf as IMEExceptionEx).GetMailWasSent) ) ) and
     (exceptIntf as IMEExceptionEx).FirstAutoSave and
     (exceptIntf.BugReport <> '') then begin
    b1 := false;
    DoFireHandlers(0, 1, eaSaveBugReport, exceptIntf, b1);
    if not b1 then begin
      SaveBugReportEx('', exceptIntf.BugReport, 0, true, exceptIntf);
      DoFireHandlers(0, 1, eaSaveBugReport3, exceptIntf, b1);
    end;
  end;
end;

procedure DoExceptionAutoStuff(complete: boolean; const bugReport: UnicodeString; const exceptIntf: IMEException);
var b1 : boolean;
    ss : INVBitmap;
begin
  if complete and (exceptIntf as IMEExceptionEx).FirstCompleteCallback then begin
//    CheckAutoSave(exceptIntf, false);
    if exceptIntf.AutoSend and (bugReport <> '') then begin
      b1 := false;
      DoFireHandlers(0, 1, eaSendBugReport, exceptIntf, b1);
      if not b1 then begin
        if exceptIntf.AppendScreenShot then
             ss := exceptIntf.ScreenShot
        else ss := nil;
        with exceptIntf as IMEExceptionEx do
          if PSendThread^ <> 0 then
            CloseHandle(PSendThread^);
        SendBugReportEx(bugReport, ss, 0, HiddenAutoMailing, true, exceptIntf, false, (exceptIntf as IMEExceptionEx).PSendThread);
        DoFireHandlers(0, 1, eaSendBugReport3, exceptIntf, b1);
      end;
    end;
    if exceptIntf.AutoClipboard then begin
      if bugReport <> '' then
        FillClipboard(bugReport);
    end else
      exceptIntf.UnregisterBugReportCallback(DoExceptionAutoStuff);
  end;
end;

procedure CheckAutoStuff(const exceptIntf: IMEException; waitForAutoSend: boolean);
begin
  if (exceptIntf as IMEExceptionEx).CriticalBugReportCallbackExists or (CompletePhaseHandlerExists and exceptIntf.CallHandlers) then
    exceptIntf.BugReport;
  CheckAutoSave(exceptIntf, true);
  if waitForAutoSend then
    with exceptIntf as IMEExceptionEx do
      if PSendThread^ <> 0 then begin
        WaitForSingleObject(PSendThread^, INFINITE);
        CloseHandle(PSendThread^);
        PSendThread^ := 0;
      end;
end;

procedure ReceiveHandleException(var hep: THandleExceptionParams);
var handled  : boolean;
    b1       : boolean;
    tl1, tl2 : TDACardinal;
    exc      : IMEException;
    ps       : AnsiString;
    { $ifndef d2009}
      inner_   : TDAInnerException;
    { $endif}
begin
  {$ifdef log}log('ReceiveHandleException');{$endif}
  tl1 := nil;
  tl2 := nil;
  try
    with hep do begin
      {$ifdef log}log('  frozen: ' + booleanToCharA(exceptType = etFrozen) + ', exceptObject: ' + IntToHexExA(NativeUInt(exceptObject)) + ', exceptAddr: ' + IntToHexExA(NativeUInt(exceptAddr)) + ', canContinue: ' + booleanToCharA(canContinue));{$endif}
      ClearTempPath;
      CheckExceptAddr(exceptObject, exceptAddr);
      if preparedStackPtr <> nil then
        SetString(ps, PAnsiChar(preparedStackPtr), preparedStackLen);
      { $ifndef d2009}
        inner_ := nil;
        while inner <> nil do begin
          SetLength(inner_, Length(inner_) + 1);
          inner_[high(inner_)] := inner^;
          inner := inner^.Inner;
        end;
      { $endif}
      exc := NewException(exceptType, exceptObject, exceptAddr, canContinue,
                          callingThreadId, currentEsp, currentEbp, context,
                          MESettings(exceptAddr), source, relatedObject, package, ps, false, @hep.exceptionRecord);
      (exc as IMEExceptionEx).SetPhase(epQuickFiltering);
      { $ifndef d2009}
        (exc as IMEExceptionEx).SetInner(inner_);
      { $endif}
      if exceptType = etHidden then begin
        handled := true;
        DoFireHandlers(0, 2, eaSendBugReport, exc, handled);
      end else begin
        handled := false;
        Move(Last10Exceptions[0], Last10Exceptions[1], 9 * 8);
        Last10Exceptions[0] := GetSeconds;
      end;
      if not handled then
        DoFireHandlers(0, 0, eaSendBugReport, exc, handled);
      (exc as IMEExceptionEx).SetPhase(epMainPhase);
      if not handled then begin
        if (exc.ExceptType <> etFrozen) and exc.SuspendThreads and ((HInstance = GetModuleHandle(nil)) or AmMeBpl) then
          // only the application should suspend the running threads
          // if e.g. an ISAPI dll would suspend the whole process -> bad!
          // the madExcept bpl may suspend, too, though
          SuspendDelphiThreads(true, (exc as IMEExceptionEx).GetCompleteThreadID);
        try
          if not handled then begin
            if exc.CreateScreenShot then
              exc.ScreenShot;
            if exc.CreateBugReport then
              exc.GetBugReport(false);
            DoFireHandlers(0, 0, eaSendBugReport, exc, handled);
          end;
          (exc as IMEExceptionEx).SetPhase(epPostProcessing);
          if not handled then
            DoFireHandlers(0, 0, eaSendBugReport, exc, handled);
          if (not handled) or (not exc.CanContinue) then begin
            if not handled then begin
              if exc.AutoSave or exc.AutoSend or exc.AutoClipboard then
                exc.RegisterBugReportCallback(DoExceptionAutoStuff, true);
              if AmHttpServer or (DetectConsole and IsConsole) then begin
                if exc.ShowSetting <> ssNothing then
                  if not AmHttpServer then
                    exc.Show
                  else
                    if showReport <> nil then
                      showReport^ := exc.GetBugReport(true);
              end else
                exc.Show;
            end;
            if (not exc.CanContinue) or (exc.ShowSetting = ssNothing) or AmHttpServer or (DetectConsole and IsConsole) then
              if CheckAutoBtn(exc.AutoClose) or ((not exc.CanContinue) and (not CheckAutoBtn(exc.AutoRestart))) then begin
                b1 := false;
                DoFireHandlers(0, 1, eaCloseApplication, exc, b1);
                CheckAutoStuff(exc, true);
                CloseApplication;
              end else
                if CheckAutoBtn(exc.AutoRestart) then begin
                  b1 := false;
                  DoFireHandlers(0, 1, eaRestartApplication, exc, b1);
                  CheckAutoStuff(exc, true);
                  RestartApplication;
                end else begin
                  b1 := false;
                  DoFireHandlers(0, 1, eaContinueApplication, exc, b1);
                end;
            if not handled then
              CheckAutoStuff(exc, false);
          end;
          AntiFreezeCnt := 0;
        finally
          if (exc.ExceptType <> etFrozen) and exc.SuspendThreads and ((HInstance = GetModuleHandle(nil)) or AmMeBpl) then
            SuspendDelphiThreads(false, 0);
        end;
      end;
    end;
  except end;
end;

function HandleExceptionThread(dummy: pointer) : dword; stdcall;
var hep   : THandleExceptionParams;
    c1    : dword;
    stdac : function (dpiContext: THandle) : THandle; stdcall;
begin
  {$ifdef log}log('HandleExceptionThread');{$endif}
  result := 0;
  HandleExceptionTls := GetTlsPointer;
  HideLeak(HandleExceptionTls);
  stdac := GetProcAddress(GetModuleHandle('user32.dll'), 'SetThreadDpiAwarenessContext');
  if @stdac <> nil then
    stdac(THandle(-1));
  while ReadFile(HandleExceptionRP, hep, sizeOf(hep), c1, nil) and (hep.event <> 0) do
    if c1 = sizeOf(hep) then begin
      ReceiveHandleException(hep);
      SetEvent(hep.event);
      PostThreadMessage(hep.callingThreadId, WM_NULL, 0, 0);
    end;
end;

procedure InitHandleExceptionThread;
begin
  {$ifdef log}log('InitHandleExceptionThread');{$endif}
  if CreatePipe(HandleExceptionRP, HandleExceptionWP, nil, 0) then begin
    HandleExceptionTh := CreateThread(nil, 0, @HandleExceptionThread, nil, 0, HandleExceptionTid);
    if HandleExceptionTh <> 0 then begin
      NameThread(HandleExceptionTid, 'madExcept - HandleExceptionThread');
      SetThreadPriority(HandleExceptionTh, THREAD_PRIORITY_HIGHEST);
    end;
  end;
end;

procedure CloseHandleExceptionThread;
var hep : THandleExceptionParams;
    c1  : dword;
begin
  {$ifdef log}log('CloseHandleExceptionThread');{$endif}
  if HandleExceptionTid <> $FFFFFFFF then begin
    ResumeThread(HandleExceptionTh);  // just in case...
    if not IsProcessBlocked then begin
      ZeroMemory(@hep, sizeOf(hep));
      WriteFile(HandleExceptionWP, hep, sizeOf(hep), c1, nil);
      CloseHandle(HandleExceptionWP);
      WaitForSingleObject(HandleExceptionTh, 500);
    end else
      CloseHandle(HandleExceptionWP);
    CloseHandle(HandleExceptionRP);
    if WaitForSingleObject(HandleExceptionTh, 50) <> WAIT_OBJECT_0 then begin
      TerminateThread(HandleExceptionTh, 0);
      if HandleExceptionTls <> nil then
        LocalFree(HLOCAL(HandleExceptionTls));
    end;
    HandleExceptionTls := nil;
    CloseHandle(HandleExceptionTh);
    SetThreadInfo(HandleExceptionTid, 0, '', '', nil, 0);
    HandleExceptionTid := $FFFFFFFF;
  end;
end;

// ***************************************************************
// exported functions

var
  OutOfMemoryInsurance : array [boolean] of array [1..4] of pointer;
  OutOfMemoryInsuranceSection : TRTLCriticalSection;
  OutOfMemoryInsuranceAllocated : boolean = false;

procedure AllocOutOfMemoryInsurance;
var c1 : dword;
begin
  EnterCriticalSection(OutOfMemoryInsuranceSection);
  try
    if not OutOfMemoryInsuranceAllocated then begin
      for c1 := low(OutOfMemoryInsurance[false]) to high(OutOfMemoryInsurance[false]) do begin
        OutOfMemoryInsurance[false, c1] := VirtualAlloc(nil, 4096 * 1024, MEM_RESERVE, PAGE_NOACCESS);
        OutOfMemoryInsurance[true,  c1] := VirtualAlloc(nil,  512 * 1024, MEM_COMMIT,  PAGE_NOACCESS);
      end;
      OutOfMemoryInsuranceAllocated := true;
    end;
  finally LeaveCriticalSection(OutOfMemoryInsuranceSection) end;
end;

procedure FreeOutOfMemoryInsurance;
var b1 : boolean;
    c1 : dword;
begin
  EnterCriticalSection(OutOfMemoryInsuranceSection);
  try
    if OutOfMemoryInsuranceAllocated then begin
      for b1 := low(boolean) to high(boolean) do
        for c1 := low(OutOfMemoryInsurance[b1]) to high(OutOfMemoryInsurance[b1]) do
          if OutOfMemoryInsurance[b1, c1] <> nil then begin
            VirtualFree(OutOfMemoryInsurance[b1, c1], 0, MEM_RELEASE);
            OutOfMemoryInsurance[b1, c1] := nil;
          end;
      OutOfMemoryInsuranceAllocated := false;
    end;
  finally LeaveCriticalSection(OutOfMemoryInsuranceSection) end;
end;

type
  EExternal = class (MadException)
  public
    ExceptionRecord : PExceptionRecord;
  end;
  EExternalException = class (EExternal)
    constructor Create(const msg: string);
  end;

constructor EExternalException.Create(const msg: string);
begin
  Message := msg;
end;

procedure HandleException(exceptType    : TExceptType     = etNormal;
                          exceptObject  : TObject         = nil;
                          exceptAddr    : pointer         = nil;
                          canContinue   : boolean         = true;
                          currentEsp    : NativeUInt      = 0;
                          currentEbp    : NativeUInt      = 0;
                          context       : PContext        = nil;
                          source        : TExceptSource   = esManual;
                          relatedObject : TObject         = nil;
                          package       : HMODULE         = 0;
                          showReport    : TPUnicodeString = nil     );
type TCheckSynchronize = function (timeout: integer = 0) : boolean;
var hep           : THandleExceptionParams;
    c1            : dword;
    msg           : TMsg;
    preparedStack : AnsiString;
    ep            : TExceptionPointers;
    className     : AnsiString;
    isNewObj      : boolean;
begin
  {$ifdef log}log('HandleException, frozen: ' + booleanToCharA(exceptType = etFrozen) + ', exceptObject: ' + IntToHexExA(NativeUInt(exceptObject)) + ', exceptAddr: ' + IntToHexExA(NativeUInt(exceptAddr)) + ', canContinue: ' + booleanToCharA(canContinue));{$endif}
  try
    if GetCurrentThreadId = HandleExceptionTid then
      // we ignore exceptions of our private exception handling thread
      exit;
    if AmSyncingHandlers and (GetCurrentThreadId = MainThreadId) then
      // this exception occurred in the main thread
      // but the main thread is currently executing an exception handler
      // so in order to avoid conflicts, we ignore this exception
      exit;
    FreeOutOfMemoryInsurance;
    preparedStack := '';
    CheckExceptParams(exceptObject, exceptAddr, preparedStack, context);
    if (exceptObject <> nil) and IsValidObjectEx(exceptObject, className, isNewObj, 'EAbort') then begin
      if exceptObject = LastExceptObject then
        ClearLastException;
      if not canContinue then
        CloseApplication;
      exit;
    end;
    if currentEsp = 0 then currentEsp := Esp;
    if currentEbp = 0 then currentEbp := Ebp;
    {$ifdef win64}
      if (context <> nil) and (NativeUInt(exceptAddr) >= context.Rip) and (NativeUInt(exceptAddr) - context.Rip <= 4) then begin
        currentEsp := context.Rsp;
        currentEbp := context.Rbp;
      end;
    {$else}
      if (context <> nil) and (NativeUInt(exceptAddr) >= context.Eip) and (NativeUInt(exceptAddr) - context.Eip <= 4) then begin
        currentEsp := context.Esp;
        currentEbp := context.Ebp;
      end;
    {$endif}
    if (exceptObject <> nil) and (@ReportFault <> nil) and IsClass(exceptObject, 'EAccessViolation') and MESettings(exceptAddr).WindowsLogo then begin
      ep.ExceptionRecord := pointer(EExternalException(exceptObject).ExceptionRecord);
      ep.ContextRecord := @context;
      ReportFault(ep, 0);
      canContinue := false;
    end;
    hep.callingThreadId := GetCurrentThreadId;
    hep.exceptType      := exceptType;
    hep.exceptObject    := exceptObject;
    hep.exceptAddr      := exceptAddr;
    hep.canContinue     := canContinue;
    hep.currentEsp      := currentEsp;
    hep.currentEbp      := currentEbp;
    hep.context         := context;
    hep.exceptionRecord := LastExceptionRecord;
    hep.showReport      := showReport;
    hep.source          := source;
    hep.relatedObject   := relatedObject;
    hep.package         := package;
    if preparedStack <> '' then begin
      hep.preparedStackPtr := pointer(preparedStack);
      hep.preparedStackLen := Length(preparedStack);
    end else begin
      hep.preparedStackPtr := nil;
      hep.preparedStackLen := 0;
    end;
    { $ifndef d2009}
      if exceptObject = LastExceptObject then
        hep.inner := LastInner
      else
        hep.inner := nil;
    { $endif}
    if IsProcessBlocked(250) then
         hep.event := 0
    else hep.event := CreateEvent(nil, true, false, nil);
    PauseFreezeCheck(true);
    try
      if hep.event <> 0 then begin
        if WriteFile(HandleExceptionWP, hep, sizeOf(hep), c1, nil) and (c1 = sizeOf(hep)) then
          if (GetCurrentThreadId = MainThreadId) and HandleMessagesInMainThread then begin
            while WaitForSingleObject(hep.event, 0) = WAIT_TIMEOUT do
              if dword(integer(GetMessage(msg, 0, 0, 0)) + 1) > 1 then begin
                if (msg.message = WM_NULL) and (Classes_CheckSynchronize <> nil) then
                  TCheckSynchronize(Classes_CheckSynchronize);
                TranslateMessage(msg);
                DispatchMessage(msg);
              end else begin
                PostQuitMessage(msg.wParam);
                break;
              end;
          end else
            WaitForSingleObject(hep.event, INFINITE);
        CloseHandle(hep.event);
      end else
        ReceiveHandleException(hep);
    finally PauseFreezeCheck(false) end;
    ClearLastException;
    if ResetFpuMode then
      _FpuInit;
    if ((HiddenHandlers <> nil) or (HiddenHandlersOO <> nil)) and (exceptObject <> nil) then
      // the hidden handler is not supposed to see exceptions we've already handled
      if IsClass(exceptObject, 'Exception') then
        MadException(exceptObject).Message := #0;
    AllocOutOfMemoryInsurance;
  except end;
end;

procedure RegisterHandler(var list: TDAExceptHandler; handler: pointer; sync: TSyncType; phase: TExceptPhase);
var i1, i2 : integer;
begin
  if HandlerSection = nil then begin
    New(HandlerSection);
    InitializeCriticalSection(HandlerSection^);
  end;
  EnterCriticalSection(HandlerSection^);
  try
    i2 := Length(list);
    for i1 := 0 to i2 - 1 do
      if @list[i1].handler = handler then begin
        list[i1].sync  := sync;
        list[i1].phase := phase;
        exit;
      end;
    SetLength(list, i2 + 1);
    @list[i2].handler := handler;
    list[i2].sync  := sync;
    list[i2].phase := phase;
  finally LeaveCriticalSection(HandlerSection^) end;
end;

procedure RegisterHandlerOO(var list: TDAExceptHandlerOO; handler: TMethod; sync: TSyncType; phase: TExceptPhase);
var i1, i2 : integer;
begin
  if HandlerSection = nil then begin
    New(HandlerSection);
    InitializeCriticalSection(HandlerSection^);
  end;
  EnterCriticalSection(HandlerSection^);
  try
    i2 := Length(list);
    for i1 := 0 to i2 - 1 do
      if (TMethod(list[i1].handler).code = handler.code) and (TMethod(list[i1].handler).data = handler.data) then begin
        list[i1].sync  := sync;
        list[i1].phase := phase;
        exit;
      end;
    SetLength(list, i2 + 1);
    TMethod(list[i2].handler) := handler;
    list[i2].sync  := sync;
    list[i2].phase := phase;
  finally LeaveCriticalSection(HandlerSection^) end;
end;

function UnregisterHandler(var list: TDAExceptHandler; handler: pointer) : boolean;
var i1, i2 : integer;
begin
  result := false;
  if HandlerSection <> nil then begin
    EnterCriticalSection(HandlerSection^);
    try
      i1 := high(list);
      for i2 := i1 downto 0 do
        if @list[i2].handler = handler then begin
          list[i2] := list[i1];
          dec(i1);
          result := true;
        end;
      SetLength(list, i1 + 1);
    finally LeaveCriticalSection(HandlerSection^) end;
  end;
end;

function UnregisterHandlerOO(var list: TDAExceptHandlerOO; handler: TMethod) : boolean;
var i1, i2 : integer;
begin
  result := false;
  if HandlerSection <> nil then begin
    EnterCriticalSection(HandlerSection^);
    try
      i1 := high(list);
      for i2 := i1 downto 0 do
        if (TMethod(list[i2].handler).code = handler.code) and (TMethod(list[i2].handler).data = handler.data) then begin
          list[i2] := list[i1];
          dec(i1);
          result := true;
        end;
      SetLength(list, i1 + 1);
    finally LeaveCriticalSection(HandlerSection^) end;
  end;
end;

procedure RegisterExceptionHandler(exceptHandler: TExceptEvent; sync: TSyncType; phase: TExceptPhase);
begin
  {$ifdef log}log('RegisterExceptionHandler, exceptHandler: ' + IntToHexExA(NativeUInt(@exceptHandler)));{$endif}
  RegisterHandler(ExceptHandlers, @exceptHandler, sync, phase);
end;

procedure RegisterExceptionHandler(exceptHandler: TExceptEventOO; sync: TSyncType; phase: TExceptPhase);
begin
  {$ifdef log}log('RegisterExceptionHandlerOO, exceptHandler.code: ' + IntToHexExA(NativeUInt(TMethod(exceptHandler).code)) + ', exceptHandler.self: ' + IntToHexExA(NativeUInt(TMethod(exceptHandler).data)));{$endif}
  RegisterHandlerOO(ExceptHandlersOO, TMethod(exceptHandler), sync, phase);
end;

function UnregisterExceptionHandler(exceptHandler: TExceptEvent) : boolean;
begin
  {$ifdef log}log('UnregisterExceptionHandler, exceptHandler: ' + IntToHexExA(NativeUInt(@exceptHandler)));{$endif}
  result := UnregisterHandler(ExceptHandlers, @exceptHandler);
end;

function UnregisterExceptionHandler(exceptHandler: TExceptEventOO) : boolean;
begin
  {$ifdef log}log('UnregisterExceptionHandlerOO, exceptHandler.code: ' + IntToHexExA(NativeUInt(TMethod(exceptHandler).code)) + ', exceptHandler.self: ' + IntToHexExA(NativeUInt(TMethod(exceptHandler).data)));{$endif}
  result := UnregisterHandlerOO(ExceptHandlersOO, TMethod(exceptHandler));
end;

procedure RegisterExceptActionHandler(actionHandler: TExceptActionEvent; sync: TSyncType);
begin
  {$ifdef log}log('RegisterExceptActionHandler, actionHandler: ' + IntToHexExA(NativeUInt(@actionHandler)));{$endif}
  RegisterHandler(TDAExceptHandler(ActionHandlers), @actionHandler, sync, epMainPhase);
end;

procedure RegisterExceptActionHandler(actionHandler: TExceptActionEventOO; sync: TSyncType);
begin
  {$ifdef log}log('RegisterExceptActionHandlerOO, actionHandler.code: ' + IntToHexExA(NativeUInt(TMethod(actionHandler).code)) + ', actionHandler.self: ' + IntToHexExA(NativeUInt(TMethod(actionHandler).data)));{$endif}
  RegisterHandlerOO(TDAExceptHandlerOO(ActionHandlersOO), TMethod(actionHandler), sync, epMainPhase);
end;

function UnregisterExceptActionHandler(actionHandler: TExceptActionEvent) : boolean;
begin
  {$ifdef log}log('UnregisterExceptActionHandler, actionHandler: ' + IntToHexExA(NativeUInt(@actionHandler)));{$endif}
  result := UnregisterHandler(TDAExceptHandler(ActionHandlers), @actionHandler);
end;

function UnregisterExceptActionHandler(actionHandler: TExceptActionEventOO) : boolean;
begin
  {$ifdef log}log('UnregisterExceptActionHandlerOO, actionHandler.code: ' + IntToHexExA(NativeUInt(TMethod(actionHandler).code)) + ', actionHandler.self: ' + IntToHexExA(NativeUInt(TMethod(actionHandler).data)));{$endif}
  result := UnregisterHandlerOO(TDAExceptHandlerOO(ActionHandlersOO), TMethod(actionHandler));
end;

procedure RegisterHiddenExceptionHandler(hiddenHandler: TExceptEvent; sync: TSyncType);
begin
  {$ifdef log}log('RegisterHiddenExceptionHandler, hiddenHandler: ' + IntToHexExA(NativeUInt(@hiddenHandler)));{$endif}
  RegisterHandler(TDAExceptHandler(HiddenHandlers), @hiddenHandler, sync, epQuickFiltering);
end;

procedure RegisterHiddenExceptionHandler(hiddenHandler: TExceptEventOO; sync: TSyncType);
begin
  {$ifdef log}log('RegisterHiddenExceptionHandlerOO, hiddenHandler.code: ' + IntToHexExA(NativeUInt(TMethod(hiddenHandler).code)) + ', hiddenHandler.self: ' + IntToHexExA(NativeUInt(TMethod(hiddenHandler).data)));{$endif}
  RegisterHandlerOO(TDAExceptHandlerOO(HiddenHandlersOO), TMethod(hiddenHandler), sync, epQuickFiltering);
end;

function UnregisterHiddenExceptionHandler(hiddenHandler: TExceptEvent) : boolean;
begin
  {$ifdef log}log('UnregisterHiddenExceptionHandler, hiddenHandler: ' + IntToHexExA(NativeUInt(@hiddenHandler)));{$endif}
  result := UnregisterHandler(TDAExceptHandler(HiddenHandlers), @hiddenHandler);
end;

function UnregisterHiddenExceptionHandler(hiddenHandler: TExceptEventOO) : boolean;
begin
  {$ifdef log}log('UnregisterHiddenExceptionHandlerOO, hiddenHandler.code: ' + IntToHexExA(NativeUInt(TMethod(hiddenHandler).code)) + ', hiddenHandler.self: ' + IntToHexExA(NativeUInt(TMethod(hiddenHandler).data)));{$endif}
  result := UnregisterHandlerOO(TDAExceptHandlerOO(HiddenHandlersOO), TMethod(hiddenHandler));
end;

function CompletePhaseHandlerExists : boolean;
var i1 : integer;
begin
  result := false;
  if HandlerSection <> nil then begin
    EnterCriticalSection(HandlerSection^);
    try
      for i1 := 0 to high(ExceptHandlers) do
        if ExceptHandlers[i1].phase = epCompleteReport then begin
          result := true;
          break;
        end;
      if not result then
        for i1 := 0 to high(ExceptHandlersOO) do
          if ExceptHandlersOO[i1].phase = epCompleteReport then begin
            result := true;
            break;
          end;
    finally LeaveCriticalSection(HandlerSection^) end;
  end;
end;

// ***************************************************************
// madExcept bug report plugins

procedure RegisterBugReportPlugin(const name, description: UnicodeString; proc: TBugReportPluginA; ownSection: boolean); overload;
var i1 : integer;
begin
  i1 := Length(Plugins);
  SetLength(Plugins, i1 + 1);
  Plugins[i1].name        := name;
  Plugins[i1].description := description;
  Plugins[i1].procOldA    := proc;
  Plugins[i1].ownSection  := ownSection;
end;

procedure RegisterBugReportPlugin(const name, description: UnicodeString; proc: TBugReportPluginW; ownSection: boolean); overload;
var i1 : integer;
begin
  i1 := Length(Plugins);
  SetLength(Plugins, i1 + 1);
  Plugins[i1].name        := name;
  Plugins[i1].description := description;
  Plugins[i1].procOldW    := proc;
  Plugins[i1].ownSection  := ownSection;
end;

procedure RegisterBugReportPlugin(const name, description: UnicodeString; proc: TBugReportPluginExA; ownSection: boolean); overload;
var i1 : integer;
begin
  i1 := Length(Plugins);
  SetLength(Plugins, i1 + 1);
  Plugins[i1].name        := name;
  Plugins[i1].description := description;
  Plugins[i1].procNewA    := proc;
  Plugins[i1].ownSection  := ownSection;
end;

procedure RegisterBugReportPlugin(const name, description: UnicodeString; proc: TBugReportPluginExW; ownSection: boolean); overload;
var i1 : integer;
begin
  i1 := Length(Plugins);
  SetLength(Plugins, i1 + 1);
  Plugins[i1].name        := name;
  Plugins[i1].description := description;
  Plugins[i1].procNewW    := proc;
  Plugins[i1].ownSection  := ownSection;
end;

procedure UnregisterBugReportPlugin(const name: UnicodeString);
var i1, i2 : integer;
begin
  for i1 := 0 to high(Plugins) do
    if Plugins[i1].name = name then begin
      for i2 := i1 to high(Plugins) - 1 do
        Plugins[i2] := Plugins[i2 + 1];
      SetLength(Plugins, Length(Plugins) - 1);
      break;
    end;
end;

// ***************************************************************

function CreateBugReport(exceptType          : TExceptType       = etFrozen;
                         exceptObject        : TObject           = nil;
                         exceptAddr          : pointer           = nil;
                         callingThreadId     : dword             = 0;
                         currentEsp          : NativeUInt        = 0;
                         currentEbp          : NativeUInt        = 0;
                         context             : PContext          = nil;
                         showPleaseWaitBox   : boolean           = false;
                         const settings      : IMEModuleSettings = nil;
                         source              : TExceptSource     = esManual;
                         relatedObject       : TObject           = nil;
                         package             : HMODULE           = 0;
                         const preparedStack : AnsiString        = '';
                         exceptionRecord     : PExceptionRecord  = nil     ) : UnicodeString;
var exc   : IMEException;
    stngs : IMEModuleSettings;
begin
  if settings <> nil then
    stngs := settings
  else
    stngs := {$ifdef xe2} MESettings(ReturnAddress); {$else} MESettingsEx(1); {$endif}
  exc := NewException(exceptType, exceptObject, exceptAddr, true, callingThreadId, currentEsp, currentEbp, context, stngs, source, relatedObject, package, preparedStack, false, exceptionRecord);
  exc.ShowPleaseWaitBox := showPleaseWaitBox;
  result := exc.GetBugReport;
end;

function IsUserAdmin : boolean;
const CAdminSia : TSidIdentifierAuthority = (value: (0, 0, 0, 0, 0, 5));
var sid : PSid;
    ctm : function (token: THandle; sid: pointer; var isMember: bool) : bool; stdcall;
    b1  : bool;
begin
  result := false;
  ctm := GetProcAddress(LoadLibrary('advapi32.dll'), 'CheckTokenMembership');
  if (@ctm <> nil) and AllocateAndInitializeSid(CAdminSia, 2, $20, $220, 0, 0, 0, 0, 0, 0, sid) then begin
    result := ctm(0, sid, b1) and b1;
    FreeSid(sid);
  end;
end;

function GetTSClientName : UnicodeString;
const SM_REMOTESESSION = $1000;
var dll : HMODULE;
    buf : pointer;
    len : dword;
    qsi : function (server: THandle; session, infoClass: dword; var buf: pointer; var len: dword) : bool; stdcall;
    fm  : procedure (buf: pointer); stdcall;
begin
  result := '';
  try
    if (GetVersion and $80000000 = 0) and (GetSystemMetrics(SM_REMOTESESSION) <> 0) then begin
      dll := LoadLibrary('wtsapi32.dll');
      qsi := GetProcAddress(dll, 'WTSQuerySessionInformationW');
      fm  := GetProcAddress(dll, 'WTSFreeMemory');
      if (@qsi <> nil) and (@fm <> nil) then begin
        if qsi(0, dword(-1), 10, buf, len) and (len > 1) then begin
          SetString(result, PWideChar(buf), len div 2 - 1);
          result := PWideChar(result);
          fm(buf);
        end;
      end;
    end;
  except end;
end;

function TimeToStr(seconds: int64) : UnicodeString;
var c1, c2 : dword;
    s1, s2 : UnicodeString;
begin
  result := '';
  if seconds < 0 then
    seconds := 0;
  c1 := seconds div (60 * 60 * 24);
  c2 := (seconds div (60 * 60)) mod 24;
  s1 := 'day';
  s2 := 'hour';
  if c1 = 0 then begin
    c1 := c2;
    c2 := (seconds div 60) mod 60;
    s1 := s2;
    s2 := 'minute';
    if c1 = 0 then begin
      c1 := c2;
      c2 := seconds mod 60;
      s1 := s2;
      s2 := 'second';
    end;
  end;
  case c1 of
    0  : ;
    1  : result := '1'             + ' ' + s1 + ' ';
    else result := IntToStrExW(c1) + ' ' + s1 + 's ';
  end;
  case c2 of
    0  : ;
    1  : result := result + '1'             + ' ' + s2 + ' ';
    else result := result + IntToStrExW(c2) + ' ' + s2 + 's ';
  end;
end;

function GetOsVersionString : UnicodeString;
begin
  result := OS.description + ' build ' + IntToStrExW(OS.build);
end;

function GetOsLanguageString : UnicodeString;

(*  function GetKernel32Language : AnsiString;
  var lang  : ^word;
      arrCh : array [0..MAX_PATH] of AnsiChar;
      s1    : AnsiString;
      c1    : dword;
  begin
    s1 := ResToStr(GetModuleHandleA(kernel32), PAnsiChar(RT_VERSION), PAnsiChar(1));
    if (s1 <> '') and
       VerQueryValue(pointer(s1), '\VarFileInfo\Translation', pointer(lang), c1) and
       (GetLocaleInfo(lang^, LOCALE_SENGLANGUAGE, arrCh, MAX_PATH) > 0) then
         result := arrCh
    else result := '';
  end; *)

var arrCh : array [0..MAX_PATH] of WideChar;
begin
  result := '';
  if GetVersion and $80000000 = 0 then begin
    if GetLocaleInfoW(LOCALE_SYSTEM_DEFAULT, LOCALE_SENGLANGUAGE, arrCh, MAX_PATH) > 0 then
      result := arrCh;
  end else
    if GetLocaleInfoA(LOCALE_SYSTEM_DEFAULT, LOCALE_SENGLANGUAGE, pointer(@arrCh), MAX_PATH) > 0 then
      result := UnicodeString(AnsiString(PAnsiChar(@arrCh)));
end;

function GetSystemUpTime : UnicodeString;
var i64, i65 : int64;
begin
  if QueryPerformanceCounter(i64) and QueryPerformanceFrequency(i65) then begin
    i64 := i64 div i65;
    result := TimeToStr(i64);
  end else
    result := '';
end;

function GetProgramUpTime : UnicodeString;
var i64, i65 : int64;
begin
  if (StartTime <> 0) and QueryPerformanceCounter(i64) and QueryPerformanceFrequency(i65) then begin
    i64 := i64 div (i65 div 1000) - StartTime;
    result := TimeToStr(i64 div 1000);
    if result = '' then
      result := IntToStrExW(i64) + ' milliseconds';
  end;
end;

function GetCpuName : UnicodeString;
begin
  result := RegReadStr(HKEY_LOCAL_MACHINE, 'hardware\description\system\centralProcessor\0', 'ProcessorNameString');
  ReplaceStrW(result, '  ', ' ', true);
  TrimStrW(result);
end;

function GetCpuCount : integer;
var i1 : integer;
begin
  result := 16;
  for i1 := 1 to 15 do
    if RegReadStr(HKEY_LOCAL_MACHINE, 'hardware\description\system\centralProcessor\' + IntToStrExW(i1), 'ProcessorNameString') = '' then begin
      result := i1;
      break;
    end;
end;

function GetMemoryStatus : UnicodeString;
type
  TMemoryStatusEx = record
    dwLength                : dword;
    dwMemoryLoad            : dword;
    ullTotalPhys            : int64;
    ullAvailPhys            : int64;
    ullTotalPageFile        : int64;
    ullAvailPageFile        : int64;
    ullTotalVirtual         : int64;
    ullAvailVirtual         : int64;
    ullAvailExtendedVirtual : int64;
  end;
var gmse : function (var mse: TMemoryStatusEx) : bool; stdcall;
    ms   : TMemoryStatus;
    mse  : TMemoryStatusEx;
begin
  gmse := GetProcAddress(GetModuleHandle(kernel32), 'GlobalMemoryStatusEx');
  if @gmse <> nil then begin
    mse.dwLength := sizeOf(mse);
    gmse(mse);
  end else begin
    ms.dwLength := sizeOf(ms);
    GlobalMemoryStatus(ms);
    mse.ullAvailPhys := ms.dwAvailPhys;
    mse.ullTotalPhys := ms.dwTotalPhys;
  end;
  result := IntToStrExW((mse.ullAvailPhys + $80000) div $100000) + '/' +
            IntToStrExW((mse.ullTotalPhys + $80000) div $100000) + ' MB (free/total)';
end;

function Get9xResourceReport : UnicodeString;
begin
  {$ifdef win64}
    result := '';
  {$else}
    result := IntToStrExW(dword(GetFreeSystemResources(1)), 2) + '/' +
              IntToStrExW(dword(GetFreeSystemResources(2)), 2) + ' (gdi/user)';
  {$endif}
end;

function GetDisplayModeString : UnicodeString;
var c1 : HDC;
begin
  result := IntToStrExW(GetSystemMetrics(SM_CXScreen)) + 'x' + IntToStrExW(GetSystemMetrics(SM_CYScreen));
  c1 := GetDC(0);
  result := result + ', ' + IntToStrExW(GetDeviceCaps(c1, BitsPixel) * GetDeviceCaps(c1, Planes)) + ' bit';
  ReleaseDC(0, c1);
end;

procedure GetProcessMemInfo(var committed, largestFreeBlock: NativeUInt);
var currentPos     : pointer;
    mbi            : TMemoryBasicInformation;
    freeBlockBegin : NativeUInt;
    lastAllocBase  : pointer;
    noModule       : boolean;
    dummy          : dword;
begin
  committed := 0;
  largestFreeBlock := 0;
  currentPos := nil;
  freeBlockBegin := 0;
  lastAllocBase := nil;
  noModule := false;
  while VirtualQuery(currentPos, mbi, sizeOf(mbi)) = sizeOf(mbi) do begin
    if mbi.State = MEM_FREE then
      freeBlockBegin := NativeUInt(currentPos)
    else
      if freeBlockBegin > 0 then begin
        if NativeUInt(currentPos) - freeBlockBegin > largestFreeBlock then
          largestFreeBlock := NativeUInt(currentPos) - freeBlockBegin;
        freeBlockBegin := 0;
      end;
    if mbi.State = MEM_COMMIT then begin
      if mbi.AllocationBase <> lastAllocBase then begin
        lastAllocBase := mbi.AllocationBase;
        noModule := GetModuleFileNameA(NativeUInt(lastAllocBase), @dummy, 3) = 0;
      end;
      if noModule then
        inc(committed, mbi.RegionSize);
    end else
      lastAllocBase := nil;
    NativeUInt(currentPos) := NativeUInt(currentPos) + mbi.RegionSize;
  end;
  if freeBlockBegin > 0 then
    if NativeUInt(currentPos) - freeBlockBegin > largestFreeBlock then
      largestFreeBlock := NativeUInt(currentPos) - freeBlockBegin;
end;

function GetAllocatedMemory : UnicodeString;
var c1, c2 : NativeUInt;
begin
  GetProcessMemInfo(c1, c2);
  result := SizeToStrW(c1);
end;

function GetLargestFreeBlock : UnicodeString;
var c1, c2 : NativeUInt;
begin
  GetProcessMemInfo(c1, c2);
  result := SizeToStrW(c2);
end;

// ***************************************************************

var
  PatchSection : TRtlCriticalSection;

var
  // stores all hooks, so we can cleanly unhook at finalization
  PatchList : array of record
    mem      : pointer;
    old, new : AnsiString;
    buf      : pointer;
  end;

function AddPatch(mem: pointer; var new; len: integer; buf: pointer) : boolean;
// hook the memory location and (if successful) add the hook to our list
var s1, s2 : AnsiString;
    c1     : dword;
    i1     : integer;
begin
  result := false;
  s1 := '';
  EnterCriticalSection(PatchSection);
  try
    SetString(s1, PAnsiChar( mem), len);
    SetString(s2, PAnsiChar(@new), len);
    if (Length(s1) = len) and (Length(s2) = len) and (s1 <> s2) and VirtualProtect(mem, len, PAGE_EXECUTE_READWRITE, @c1) then begin
      Move(new, mem^, len);
      VirtualProtect(mem, len, c1, @c1);
      i1 := Length(PatchList);
      SetLength(PatchList, i1 + 1);
      PatchList[i1].mem := mem;
      PatchList[i1].old := s1;
      PatchList[i1].new := s2;
      PatchList[i1].buf := buf;
      {$ifdef log}log('  Patch ' + IntToHexExA(NativeUInt(mem)) + ' succeeded');{$endif}
      result := true;
    end;
  except end;
  LeaveCriticalSection(PatchSection);
end;

procedure UndoPatches;
var i1 : integer;
    s1 : AnsiString;
    c1 : dword;
begin
  EnterCriticalSection(PatchSection);
  for i1 := 0 to high(PatchList) do
    with PatchList[i1] do
      try
        if not IsBadReadPtr2(mem, Length(new)) then begin
          SetString(s1, PAnsiChar(mem), Length(new));
          if (s1 = new) and VirtualProtect(mem, Length(old), PAGE_EXECUTE_READWRITE, @c1) then begin
            Move(pointer(old)^, pointer(mem)^, Length(old));
            VirtualProtect(mem, Length(old), c1, @c1);
          end;
        end;
      except end;
  LeaveCriticalSection(PatchSection);
  FlushInstructionCache(GetCurrentProcess, nil, 0);
end;

procedure RedoPatches;
var i1 : integer;
    s1 : AnsiString;
    c1 : dword;
begin
  EnterCriticalSection(PatchSection);
  for i1 := 0 to high(PatchList) do
    with PatchList[i1] do
      try
        if not IsBadReadPtr2(mem, Length(old)) then begin
          SetString(s1, PAnsiChar(mem), Length(old));
          if (s1 = old) and VirtualProtect(mem, Length(new), PAGE_EXECUTE_READWRITE, @c1) then begin
            Move(pointer(new)^, pointer(mem)^, Length(new));
            VirtualProtect(mem, Length(new), c1, @c1);
          end;
        end;
      except end;
  LeaveCriticalSection(PatchSection);
  FlushInstructionCache(GetCurrentProcess, nil, 0);
end;

procedure FreePatches;
var i1 : integer;
begin
  UndoPatches;
  EnterCriticalSection(PatchSection);
  for i1 := 0 to high(PatchList) do
    if PatchList[i1].buf <> nil then
      VirtualFree(PatchList[i1].buf, 0, MEM_RELEASE);
  PatchList := nil;
  LeaveCriticalSection(PatchSection);
end;

function PatchJmp(aim, new_: pointer) : boolean;
// overwrite the code at address "aim" with a "jmp new" assembler instruction
var jmp : packed record
            opcode   : byte;     // $E9
            distance : integer;  // distance - 5
          end;
begin
  if word(aim^) = $25ff then
    aim := TPPointer({$ifdef win64} NativeInt(aim) + 6 + {$endif} TPInteger(NativeUInt(aim) + 2)^)^;
  jmp.opcode := $E9;
  jmp.distance := NativeInt(new_) - NativeInt(aim) - 5;
  result := AddPatch(aim, jmp, sizeOf(jmp), nil);
end;

{$ifndef win64}{$ifdef bcb}
  function PatchCall(aim, new_: pointer) : boolean;
  // overwrite the code at address "aim" with a "call new" assembler instruction
  var call : packed record
               opcode   : byte;     // $E8
               distance : integer;  // distance - 5
             end;
  begin
    call.opcode := $E8;
    call.distance := NativeInt(new_) - NativeInt(aim) - 5;
    result := AddPatch(aim, call, sizeOf(call), nil);
  end;
{$endif}{$endif}

function PatchInt(aim: pointer; new_: integer) : boolean;
// overwrite the address which is stored at address "aim" with the "new" address
begin
  result := AddPatch(aim, new_, 4, nil);
end;

function PatchPtr(aim: pointer; new_: pointer; buf: pointer = nil) : boolean;
// overwrite the address which is stored at address "aim" with the "new" address
begin
  result := AddPatch(aim, new_, sizeOf(pointer), buf);
end;

// ***************************************************************

var MadExceptPause : integer = -1;
procedure PauseMadExcept(pause: boolean = true);
begin
  {$ifdef log}log('PauseMadExcept, pause: ' + booleanToCharA(pause));{$endif}
  if (MySettings <> nil) and MySettings.Enabled then
    if pause then begin
      if InterlockedIncrement(MadExceptPause) = 0 then begin
        PauseFreezeCheck;
        UndoPatches;
      end;
    end else
      if InterlockedDecrement(MadExceptPause) < 0 then begin
        PauseFreezeCheck(false);
        RedoPatches;
      end;
end;

// ***************************************************************
// exception class implementation

function TIMEException.GetPhase             : TExceptPhase;      begin result := FPhase;            end;
function TIMEException.GetCanContinue       : boolean;           begin result := FCanContinue;      end;
function TIMEException.GetExceptType        : TExceptType;       begin result := FExceptType;       end;
function TIMEException.GetExceptObject      : TObject;           begin result := FExceptObject;     end;
function TIMEException.GetExceptAddr        : pointer;           begin result := FExceptAddr;       end;
function TIMEException.GetCrashedThreadId   : dword;             begin result := FCrashedThreadId;  end;
function TIMEException.GetSource            : TExceptSource;     begin result := FSource;           end;
function TIMEException.GetRelatedObject     : TObject;           begin result := FRelatedObject;    end;
function TIMEException.GetPackage           : HMODULE;           begin result := FPackage;          end;
function TIMEException.GetBugReport_        : UnicodeString;     begin result := GetBugReport;      end;
function TIMEException.GetCreateBugReport   : boolean;           begin result := FCreateBugReport;  end;
function TIMEException.GetCreateScreenShot  : boolean;           begin result := FCreateScreenShot; end;
function TIMEException.GetCallHandlers      : boolean;           begin result := FCallHandlers;     end;
function TIMEException.GetAppendScreenShot  : boolean;           begin result := FAppendScreenShot; end;
function TIMEException.GetShowSetting       : TMEShowSetting;    begin result := FShowSetting;      end;
function TIMEException.GetShowAssistant     : UnicodeString;     begin result := FShowAssis;        end;

function TIMEException.GetThreadId(index: integer) : dword;
begin
  if index < Length(FThreadStacks) then
    result := FThreadStacks[index].tid
  else
    result := 0;
end;

function  TIMEException.GetCallstack(index: integer) : TStackTrace;
begin
  if index < Length(FThreadStacks) then
    result := FThreadStacks[index].callstack
  else
    result := nil;
end;

function TIMEException.GetExceptClass : UnicodeString;
begin
  if FExceptClass = '' then
    if FExceptType = etFrozen then
      FExceptClass := 'EFrozen'
    else
      FExceptClass := GetExceptClass_(FExceptObject);
  result := FExceptClass;
end;

function TIMEException.GetExceptMessage : UnicodeString;
begin
  if FExceptMessage = '' then
    if FExceptType = etFrozen then
      FExceptMessage := GetFrozenMsg
    else
      FExceptMessage := FormatExceptMessage(GetExceptMessage_(FExceptObject));
  result := FExceptMessage;
end;

procedure TIMEException.SetExceptMessage(const value: UnicodeString);
begin
  FExceptMessage := value;
end;

function TIMEException.GetCallstackCrc(index: integer) : dword;
begin
  if (index >= 0) and (index <= high(FCallstackCrc)) then
       result := FCallstackCrc[index]
  else result := 0;
end;

function TIMEException.GetContext : PContext;
begin
  if FPContext <> nil then
       result := @FContext
  else result := nil;
end;

function TIMEException.GetExceptionRecord : TExceptionRecord;
begin
  result := FExceptionRecord;
end;

procedure TIMEException.SetExceptionRecord(const value: TExceptionRecord);
begin
  FExceptionRecord := value;
end;

procedure TIMEException.SetPhase(value: TExceptPhase);
begin
  if (value = epPostProcessing) and FComplete then
       FPhase := epCompleteReport
  else FPhase := value;
end;

procedure TIMEException.SetCanContinue(value: boolean);
begin
  if not value then
    FCanContinue := false
  else
    if FCanContinue2 then
      FCanContinue := true;
end;

procedure TIMEException.SetCreateBugReport  (value: boolean);             begin FCreateBugReport  := value; end;
procedure TIMEException.SetCreateScreenShot (value: boolean);             begin FCreateScreenShot := value; end;
procedure TIMEException.SetCallHandlers     (value: boolean);             begin FCallHandlers     := value; end;
procedure TIMEException.SetAppendScreenShot (value: boolean);             begin FAppendScreenShot := value; end;
procedure TIMEException.SetShowSetting      (value: TMEShowSetting);      begin FShowSetting      := value; end;
procedure TIMEException.SetShowAssistant    (const value: UnicodeString); begin FShowAssis        := value; end;

procedure TIMEException.FireHandlers(phase: TExceptPhase; var handled: boolean);
begin
  SetPhase(phase);
  DoFireHandlers(0, 0, eaSendBugReport, IMEException(self), handled);
end;

var exceptionNumber : int64 = 0;
function TIMEException.GetBugReportHeader : IMEFields;
var GetDiskFreeSpaceEx : function (dir: PAnsiChar; var available, diskSize, free: int64) : bool; stdcall;
    itms   : array of record name, content: UnicodeString end;
    itmCnt : integer;

  function GetDiskStr(const drive: AnsiString) : UnicodeString;
  var i64, i65, i66  : int64;
      c1, c2, c3, c4 : dword;
  begin
    if drive <> '\' then begin
      if @GetDiskFreeSpaceEx <> nil then
        GetDiskFreeSpaceEx(PAnsiChar(drive + ':\'), i66, i65, i64)
      else
        if GetDiskFreeSpaceA(PAnsiChar(drive + ':\'), c1, c2, c3, c4) then
          i64 := int64(c1) * int64(c2) * int64(c3);
      result := '(' + UnicodeString(UpStrA(drive)) + ':) ' + SizeToStrW(i64);
    end;
  end;

  procedure AddItem(const name, content: UnicodeString);
  begin
    if itmCnt = Length(itms) then
      if itmCnt = 0 then
           SetLength(itms, 64)
      else SetLength(itms, itmCnt * 3 div 2);
    itms[itmCnt].name    := name;
    itms[itmCnt].content := content;
    inc(itmCnt);
  end;

var s1, s2 : UnicodeString;
    arrCh  : array [0..MAX_PATH] of WideChar;
    len    : dword;
    wfd    : TWin32FindDataW;
    time   : TSystemTime;
    fh     : THandle;
    m1     : HMODULE;
    i1, i2 : integer;
    bri    : TIMEFields;
begin
  if FBugReportHeader = nil then begin
    bri := TIMEFields.Create;
    bri.FExcParent := Self;
    FBugReportHeader := bri;
  end;
  result := FBugReportHeader;
  if FCreateBugReport and (FBugReportHeader.ItemCount = 0) then
    with FBugReportHeader do begin
      (FBugReportHeader as IMEFieldsEx).AcceptData;
      itmCnt := 0;
      try
        AddItem('date/time', IntToStrExW(dword(FTime.wYear        ), 4) + '-'  +
                             IntToStrExW(dword(FTime.wMonth       ), 2) + '-'  +
                             IntToStrExW(dword(FTime.wDay         ), 2) + ', ' +
                             IntToStrExW(dword(FTime.wHour        ), 2) + ':'  +
                             IntToStrExW(dword(FTime.wMinute      ), 2) + ':'  +
                             IntToStrExW(dword(FTime.wSecond      ), 2) + ', ' +
                             IntToStrExW(dword(FTime.wMilliseconds), 1) + 'ms');
      except end;
      try
        AddItem('computer name', CompName);
      except end;
      try
        AddItem('wts client name', GetTSClientName);
      except end;
      try
        len := MAX_PATH;
        if GetVersion and $80000000 = 0 then begin
          GetUserNameW(arrCh, len);
          s1 := arrCh;
        end else begin
          GetUserNameA(pointer(@arrCh), len);
          s1 := UnicodeString(AnsiString(pointer(@arrCh)));
        end;
        if IsUserAdmin then
          s1 := s1 + '  <admin>';
        AddItem('user name', s1);
      except end;
      try
        if GetVersion and $80000000 = 0 then
             s1 := ' NT'
        else s1 := '';
        s2 := RegReadStr(HKEY_LOCAL_MACHINE, 'Software\Microsoft\Windows' + s1 + '\CurrentVersion', 'RegisteredOrganization');
        s1 := RegReadStr(HKEY_LOCAL_MACHINE, 'Software\Microsoft\Windows' + s1 + '\CurrentVersion', 'RegisteredOwner');
        if s2 <> '' then
          s1 := s1 + ' / ' + s2;
        AddItem('registered owner', s1);
      except end;
      try
        AddItem('operating system', GetOsVersionString);
      except end;
      try
        AddItem('system language', GetOsLanguageString);
      except end;
      try
        AddItem('system up time', GetSystemUpTime);
      except end;
      try
        AddItem('program up time', GetProgramUpTime);
      except end;
      try
        s1 := GetCpuName;
        if s1 <> '' then begin
          i1 := GetCpuCount;
          if i1 = 1 then
               AddItem('processor',  s1)
          else AddItem('processors', IntToStrExW(i1) + 'x ' + s1);
        end;
      except end;
      try
        AddItem('physical memory', GetMemoryStatus);
      except end;
      if GetVersion and $80000000 <> 0 then
        try
          AddItem('system resources', Get9xResourceReport);
        except end;
      try
        GetDiskFreeSpaceEx := GetProcAddress(GetModuleHandle(kernel32), 'GetDiskFreeSpaceExA');
        GetWindowsDirectoryA(pointer(@arrCh), MAX_PATH);
        s1 := ModuleName(0);
        if UpCharA(AnsiChar(s1[1])) <> UpCharA(PAnsiChar(@arrCh)^) then
             AddItem('free disk space', GetDiskStr(PAnsiChar(@arrCh)^) + ' ' + GetDiskStr(AnsiChar(s1[1])))
        else AddItem('free disk space', GetDiskStr(PAnsiChar(@arrCh)^));
      except end;
      try
        AddItem('display mode', GetDisplayModeString);
      except end;
      try
        AddItem('process id', IntToHexExW(GetCurrentProcessId));
      except end;
      try
        AddItem('allocated memory', GetAllocatedMemory);
      except end;
      try
        AddItem('largest free block', GetLargestFreeBlock);
      except end;
      try
        if AddCmdLineToBugRep and (ParamCount > 0) then
          if GetVersion and $80000000 = 0 then
            AddItem('command line', GetCommandLineW)
          else
            AddItem('command line', UnicodeString(AnsiString(GetCommandLineA)));
      except end;
      try
        AddItem('executable', ExtractFileNameW(ModuleName(0)));
      except end;
      try
        if HInstance <> GetModuleHandle(nil) then
          AddItem('current module', ExtractFileNameW(ModuleName(HInstance)));
      except end;
      try
        if AmMeBpl then
             s1 := ModuleName(0)
        else s1 := ModuleName(HInstance);
        if GetVersion and $80000000 = 0 then
          fh := FindFirstFileW(PWideChar(s1), wfd)
        else
          fh := FindFirstFileA(PAnsiChar(AnsiString(s1)), PWin32FindDataA(@wfd)^);
        if fh <> INVALID_HANDLE_VALUE then begin
          windows.FindClose(fh);
          try
            FileTimeToLocalFileTime(wfd.ftLastWriteTime, wfd.ftLastWriteTime);
            FileTimeToSystemTime(wfd.ftLastWriteTime, time);
            if AmMeBpl or (HInstance = GetModuleHandle(nil)) then
                 s2 := 'exec.'
            else s2 := 'module';
            AddItem(s2 + ' date/time', IntToStrExW(dword(time.wYear  ), 4) + '-' +
                                       IntToStrExW(dword(time.wMonth ), 2) + '-' +
                                       IntToStrExW(dword(time.wDay   ), 2) + ' ' +
                                       IntToStrExW(dword(time.wHour  ), 2) + ':' +
                                       IntToStrExW(dword(time.wMinute), 2) + #$D#$A);
          except end;
          if VersionVar = '' then begin
            s1 := GetFileVersionStr(s1);
            if s1 <> '' then
              AddItem('version', s1);
          end else
            AddItem('version', VersionVar);
        end;
      except end;
      try
        m1 := GetModuleHandle('idapi32.dll');
        if m1 <> 0 then begin
          s1 := GetFileVersionStrW(ModuleName(m1));
          if s1 <> '' then
            AddItem('bde version', s1);
        end;
      except end;
      try
        {$ifdef ver120}
          AddItem('compiled with', 'Delphi 4');
        {$else}
          {$ifdef ver130}
            {$ifdef bcb}
              try
                if GetImageNtHeaders(HInstance).OptionalHeader.MajorLinkerVersion <> 2 then
                  AddItem('compiled with', 'BCB5')
                else
                  AddItem('compiled with', 'Delphi 5');
              except
                AddItem('compiled with', 'Delphi 5');
              end;
            {$else}
              AddItem('compiled with', 'Delphi 5');
            {$endif}
          {$else}
            {$ifdef ver140}
              {$ifdef bcb}
                try
                  if GetImageNtHeaders(HInstance).OptionalHeader.MajorLinkerVersion <> 2 then
                    AddItem('compiled with', 'BCB6')
                  else
                    AddItem('compiled with', 'Delphi 6');
                except
                  AddItem('compiled with', 'Delphi 6');
                end;
              {$else}
                AddItem('compiled with', 'Delphi 6');
              {$endif}
            {$else}
              {$ifdef ver150}
                AddItem('compiled with', 'Delphi 7');
              {$else}
                {$ifdef ver170}
                  AddItem('compiled with', 'Delphi 2005');
                {$else}
                  {$ifdef ver185}
                    {$ifdef bcb}
                      try
                        if GetImageNtHeaders(HInstance).OptionalHeader.MajorLinkerVersion <> 2 then
                          AddItem('compiled with', 'BCB 2007')
                        else
                          AddItem('compiled with', 'Delphi 2007');
                      except
                        AddItem('compiled with', 'Delphi 2007');
                      end;
                    {$else}
                      AddItem('compiled with', 'Delphi 2007');
                    {$endif}
                  {$else}
                    {$ifdef ver180}
                      {$ifdef bcb}
                        try
                          if GetImageNtHeaders(HInstance).OptionalHeader.MajorLinkerVersion <> 2 then
                            AddItem('compiled with', 'BCB 2006/07')
                          else
                            AddItem('compiled with', 'Delphi 2006/07');
                        except
                          AddItem('compiled with', 'Delphi 2006/07');
                        end;
                      {$else}
                        AddItem('compiled with', 'Delphi 2006/07');
                      {$endif}
                    {$else}
                      {$ifdef ver200}
                        {$ifdef bcb}
                          try
                            if GetImageNtHeaders(HInstance).OptionalHeader.MajorLinkerVersion <> 2 then
                              AddItem('compiled with', 'BCB 2009')
                            else
                              AddItem('compiled with', 'Delphi 2009');
                          except
                            AddItem('compiled with', 'Delphi 2009');
                          end;
                        {$else}
                          AddItem('compiled with', 'Delphi 2009');
                        {$endif}
                      {$else}
                        {$ifdef ver210}
                          {$ifdef bcb}
                            try
                              if GetImageNtHeaders(HInstance).OptionalHeader.MajorLinkerVersion <> 2 then
                                AddItem('compiled with', 'BCB 2010')
                              else
                                AddItem('compiled with', 'Delphi 2010');
                            except
                              AddItem('compiled with', 'Delphi 2010');
                            end;
                          {$else}
                            AddItem('compiled with', 'Delphi 2010');
                          {$endif}
                        {$else}
                          {$ifdef ver220}
                            {$ifdef bcb}
                              try
                                if GetImageNtHeaders(HInstance).OptionalHeader.MajorLinkerVersion <> 2 then
                                  AddItem('compiled with', 'BCB XE')
                                else
                                  AddItem('compiled with', 'Delphi XE');
                              except
                                AddItem('compiled with', 'Delphi XE');
                              end;
                            {$else}
                              AddItem('compiled with', 'Delphi XE');
                            {$endif}
                          {$else}
                            {$ifdef ver230}
                              {$ifdef bcb}
                                try
                                  if GetImageNtHeaders(HInstance).OptionalHeader.MajorLinkerVersion <> 2 then
                                    AddItem('compiled with', 'BCB XE2')
                                  else
                                    AddItem('compiled with', 'Delphi XE2');
                                except
                                  AddItem('compiled with', 'Delphi XE2');
                                end;
                              {$else}
                                AddItem('compiled with', 'Delphi XE2');
                              {$endif}
                            {$else}
                              {$ifdef ver240}
                                {$ifdef bcb}
                                  try
                                    if GetImageNtHeaders(HInstance).OptionalHeader.MajorLinkerVersion <> 2 then
                                      AddItem('compiled with', 'BCB XE3')
                                    else
                                      AddItem('compiled with', 'Delphi XE3');
                                  except
                                    AddItem('compiled with', 'Delphi XE3');
                                  end;
                                {$else}
                                  AddItem('compiled with', 'Delphi XE3');
                                {$endif}
                              {$else}
                                {$ifdef ver250}
                                  {$ifdef bcb}
                                    try
                                      if GetImageNtHeaders(HInstance).OptionalHeader.MajorLinkerVersion <> 2 then
                                        AddItem('compiled with', 'BCB XE4')
                                      else
                                        AddItem('compiled with', 'Delphi XE4');
                                    except
                                      AddItem('compiled with', 'Delphi XE4');
                                    end;
                                  {$else}
                                    AddItem('compiled with', 'Delphi XE4');
                                  {$endif}
                                {$else}
                                  {$ifdef ver260}
                                    {$ifdef bcb}
                                      try
                                        if GetImageNtHeaders(HInstance).OptionalHeader.MajorLinkerVersion <> 2 then
                                          AddItem('compiled with', 'BCB XE5')
                                        else
                                          AddItem('compiled with', 'Delphi XE5');
                                      except
                                        AddItem('compiled with', 'Delphi XE5');
                                      end;
                                    {$else}
                                      AddItem('compiled with', 'Delphi XE5');
                                    {$endif}
                                  {$else}
                                    {$ifdef ver270}
                                      {$ifdef bcb}
                                        try
                                          if GetImageNtHeaders(HInstance).OptionalHeader.MajorLinkerVersion <> 2 then
                                            AddItem('compiled with', 'BCB XE6')
                                          else
                                            AddItem('compiled with', 'Delphi XE6');
                                        except
                                          AddItem('compiled with', 'Delphi XE6');
                                        end;
                                      {$else}
                                        AddItem('compiled with', 'Delphi XE6');
                                      {$endif}
                                    {$else}
                                      {$ifdef ver280}
                                        {$ifdef bcb}
                                          try
                                            if GetImageNtHeaders(HInstance).OptionalHeader.MajorLinkerVersion <> 2 then
                                              AddItem('compiled with', 'BCB XE7')
                                            else
                                              AddItem('compiled with', 'Delphi XE7');
                                          except
                                            AddItem('compiled with', 'Delphi XE7');
                                          end;
                                        {$else}
                                          AddItem('compiled with', 'Delphi XE7');
                                        {$endif}
                                      {$else}
                                        {$ifdef ver290}
                                          {$ifdef bcb}
                                            try
                                              if GetImageNtHeaders(HInstance).OptionalHeader.MajorLinkerVersion <> 2 then
                                                AddItem('compiled with', 'BCB XE8')
                                              else
                                                AddItem('compiled with', 'Delphi XE8');
                                            except
                                              AddItem('compiled with', 'Delphi XE8');
                                            end;
                                          {$else}
                                            AddItem('compiled with', 'Delphi XE8');
                                          {$endif}
                                        {$else}
                                          {$ifdef ver300}
                                            {$ifdef bcb}
                                              try
                                                if GetImageNtHeaders(HInstance).OptionalHeader.MajorLinkerVersion <> 2 then
                                                  AddItem('compiled with', 'BCB 10 Seattle')
                                                else
                                                  AddItem('compiled with', 'Delphi 10 Seattle');
                                              except
                                                AddItem('compiled with', 'Delphi 10 Seattle');
                                              end;
                                            {$else}
                                              AddItem('compiled with', 'Delphi 10 Seattle');
                                            {$endif}
                                          {$else}
                                            {$ifdef ver310}
                                              {$ifdef bcb}
                                                try
                                                  if GetImageNtHeaders(HInstance).OptionalHeader.MajorLinkerVersion <> 2 then
                                                    AddItem('compiled with', 'BCB 10.1 Berlin')
                                                  else
                                                    AddItem('compiled with', 'Delphi 10.1 Berlin');
                                                except
                                                  AddItem('compiled with', 'Delphi 10.1 Berlin');
                                                end;
                                              {$else}
                                                AddItem('compiled with', 'Delphi 10.1 Berlin');
                                              {$endif}
                                            {$else}
                                              {$ifdef ver320}
                                                {$ifdef bcb}
                                                  try
                                                    if GetImageNtHeaders(HInstance).OptionalHeader.MajorLinkerVersion <> 2 then
                                                      AddItem('compiled with', 'BCB 10.2 Tokyo')
                                                    else
                                                      AddItem('compiled with', 'Delphi 10.2 Tokyo');
                                                  except
                                                    AddItem('compiled with', 'Delphi 10.2 Tokyo');
                                                  end;
                                                {$else}
                                                  AddItem('compiled with', 'Delphi 10.2 Tokyo');
                                                {$endif}
                                              {$else}
                                                s1 := ' compiler version ' + IntToStrExW(Trunc(CompilerVersion * 10));
                                                System.Insert('.', s1, Length(s1));
                                                {$ifdef bcb}
                                                  try
                                                    if GetImageNtHeaders(HInstance).OptionalHeader.MajorLinkerVersion <> 2 then
                                                      AddItem('compiled with', 'BCB' + s1)
                                                    else
                                                      AddItem('compiled with', 'Delphi' + s1);
                                                  except
                                                    AddItem('compiled with', 'Delphi' + s1);
                                                  end;
                                                {$else}
                                                  AddItem('compiled with', 'Delphi' + s1);
                                                {$endif}
                                              {$endif}
                                            {$endif}
                                          {$endif}
                                        {$endif}
                                      {$endif}
                                    {$endif}
                                  {$endif}
                                {$endif}
                              {$endif}
                            {$endif}
                          {$endif}
                        {$endif}
                      {$endif}
                    {$endif}
                  {$endif}
                {$endif}
              {$endif}
            {$endif}
          {$endif}
        {$endif}
        {$ifdef CodeJak}
          AddItem('CodeJak version', UnicodeString(AnsiString(ciBJakVersionString)));
        {$else}
          AddItem('madExcept version', UnicodeString(AnsiString(CMadExceptVersionString)));
        {$endif}
      except end;
      s2 := GetPropStr('Plugins');
      for i1 := 1 to SubStrCountW(s2) do
        try
          s1 := SubStrW(s2, i1);
          for i2 := 0 to high(Plugins) do
            if IsTextEqualW(Plugins[i2].name, s1) then begin
              if not Plugins[i2].ownSection then
                if @Plugins[i2].procOldA <> nil then
                  AddItem(Plugins[i2].name, UnicodeString(Plugins[i2].procOldA))
                else
                  if @Plugins[i2].procOldW <> nil then
                    AddItem(Plugins[i2].name, Plugins[i2].procOldW)
                  else
                    if @Plugins[i2].procNewA <> nil then
                      AddItem(Plugins[i2].name, UnicodeString(Plugins[i2].procNewA(self)))
                    else
                      AddItem(Plugins[i2].name, Plugins[i2].procNewW(self));
              break;
            end;
        except end;
      i2 := itmCnt - 1;
      try
        AddItem('callstack crc', 'will be calculated soon');
      except end;
      try
        inc(exceptionNumber);
        AddItem('exception number', IntToStrExW(exceptionNumber));
      except end;
      try
        if FExceptType <> etFrozen then begin
          s1 := GetExceptMessage;
          s2 := GetExceptClass;
          AddItem('exception class', s2);
          if s1 <> s2 then begin
            s1 := FormatExceptMessage(s1);
            ReplaceStrW(s1, #$D, ' ');
            ReplaceStrW(s1, #$A, ' ');
            ReplaceStrW(s1, '  ', ' ', true);
            AddItem('exception message', s1);
          end;
        end else
          AddItem('exception message', GetFrozenMsg);
      except end;
      Lock;
      try
        for i1 := 0 to itmCnt - 1 do
          Contents[itms[i1].name] := itms[i1].content;
        (FBugReportHeader as IMEFieldsEx).SetAddIndex(i2);
      except end;
      Unlock;
    end;
end;

function TIMEException.CompleteBugReport : integer; stdcall;
var mdis : TDAUnicodeString;

  procedure UpdateSection(const oldSection, newSection, content: UnicodeString);
  var i1 : integer;
  begin
    if not FAbortCompleteThread then begin
      BeginUpdate;
      FBugReportSections[oldSection] := content;
      if (content <> '') and (newSection <> '') then begin
        i1 := FBugReportSections.FindItem(oldSection);
        FBugReportSections.Items[i1] := newSection;
      end;
      EndUpdate;
    end;
  end;

  function GetThreadReport(index: integer; var crc1, crc2: dword; var delphiThread: boolean;
                           ea: TPPointer = nil; ef: TPPointer = nil; efa: TPPointer = nil) : UnicodeString;
  var i1       : integer;
      eip      : NativeUInt;
      ctxt     : TContext;
      pctxt    : PContext;
      priority : integer;
      supended : boolean;
      mi       : TMemoryBasicInformation;
  begin
    try
      with FThreadStacks[index] do begin
        crc1 := 0;
        crc2 := 0;
        delphiThread := false;
        GetThreadInfos(tid, stackBottom, stackTop, eip, ebp, ctxt, priority, supended);
        if (FExceptType <> etFrozen) and (index = 0) and (FPContext <> nil) then begin
          ctxt := FContext;
          eip := {$ifdef win64}ctxt.Rip{$else}ctxt.Eip{$endif};
          ebp := {$ifdef win64}ctxt.Rbp{$else}ctxt.Ebp{$endif};
          stackBottom := {$ifdef win64}ctxt.rsp{$else}ctxt.esp{$endif};
          if VirtualQuery(pointer({$ifdef win64}ctxt.rsp{$else}ctxt.esp{$endif}), mi, sizeOf(mi)) = sizeOf(mi) then
            stackTop := NativeUInt(mi.BaseAddress) + mi.RegionSize;
        end;
        pctxt := @ctxt;
        {$ifdef win64}
          if ((FExceptType = etFrozen) or (index > 0)) and (tid = GetCurrentThreadId) then
            pctxt := nil;
        {$endif}
        result := StackTrace(GetHideUglyItems, GetShowRelativeAddrs, GetShowRelativeLines, @callstack, pctxt,
                             exceptAddr, exceptThread, extException, stackBottom, stackTop,
                             creatorAddr, ea, ef, efa, FProgressAlert, ebp,
                             DumbStackTrace, bcbTermination, preparedStack, @FAbortCompleteThread,
                             @crc1, @crc2, @delphiThread, @mdis, (not exceptThread) and (exceptAddr = nil));
        FProgressAlert.AreaDone;
        if innerExceptNo > 0 then
          result := '>> ' + innerExceptClass + ', ' + innerExceptMessage + #$D#$A + result;
        if (creatorAddr <> nil) and (not FAbortCompleteThread) and (result <> '') and (result[1] <> '>') then
          for i1 := Length(result) downto 1 do
            if result[i1] = #$D then begin
              Insert(#$D#$A + '>> created by ' +
                     GetThreadInfoStr(creatorTid, true, creatorAddr, creatorTid) + ' at:',
                     result, i1);
              break;
            end;
      end;
    except
      result := InternalError('GetThreadReport', GetShowRelativeAddrs, GetShowRelativeLines);
    end;
  end;

  function GetOdbcDriverList : UnicodeString;
  var key1       : HKEY;
      s1, s2, s3 : UnicodeString;
      c1, c2     : dword;
      p1         : pointer;
  begin
    result := '';
    try
      if RegOpenKeyExA(HKEY_LOCAL_MACHINE, 'Software\ODBC\ODBCINST.INI', 0, KEY_READ, key1) = 0 then begin
        if ((GetVersion and $80000000 =  0) and (RegQueryInfoKeyW(key1, nil, nil, nil, @c1, @c2, nil, nil, nil, nil, nil, nil) = 0)) or
           ((GetVersion and $80000000 <> 0) and (RegQueryInfoKeyA(key1, nil, nil, nil, @c1, @c2, nil, nil, nil, nil, nil, nil) = 0)) then begin
          c2 := c2 * 3 + 2;
          p1 := pointer(LocalAlloc(LPTR, c2));
          for c1 := c1 - 1 downto 0 do
            if ((GetVersion and $80000000 =  0) and (RegEnumKeyW(key1, c1, p1, c2) = 0)) or
               ((GetVersion and $80000000 <> 0) and (RegEnumKeyA(key1, c1, p1, c2) = 0)) then begin
              if GetVersion and $80000000 = 0 then
                s3 := PWideChar(p1)
              else
                s3 := UnicodeString(AnsiString(PAnsiChar(p1)));
              s1 := RegReadStr(key1, s3, 'Driver');
              s2 := RegReadStr(key1, s3, 'DriverODBCVer');
              if (s1 <> '') and (s2 <> '') then
                result := result + #$D#$A + '- ' + FillStrW(ExtractFileNameW(s1), 12) + ' ' + s2 + ' ' + s3;
            end else
              break;
          LocalFree(HLOCAL(p1));
        end;
        RegCloseKey(key1);
      end;
    except
      result := InternalError('GetOdbcDriverList', GetShowRelativeAddrs, GetShowRelativeLines);
    end;
  end;

  function GetCpuRegisters(const context: TContext) : UnicodeString;
  begin
    try
      {$ifdef win64}
        result := 'rax = ' + RetDeleteW(IntToHexExW(context.Rax, 16), 1, 1) + #$D#$A +
                  'rbx = ' + RetDeleteW(IntToHexExW(context.Rbx, 16), 1, 1) + #$D#$A +
                  'rcx = ' + RetDeleteW(IntToHexExW(context.Rcx, 16), 1, 1) + #$D#$A +
                  'rdx = ' + RetDeleteW(IntToHexExW(context.Rdx, 16), 1, 1) + #$D#$A +
                  'rsi = ' + RetDeleteW(IntToHexExW(context.Rsi, 16), 1, 1) + #$D#$A +
                  'rdi = ' + RetDeleteW(IntToHexExW(context.Rdi, 16), 1, 1) + #$D#$A +
                  'rip = ' + RetDeleteW(IntToHexExW(context.Rip, 16), 1, 1) + #$D#$A +
                  'rsp = ' + RetDeleteW(IntToHexExW(context.Rsp, 16), 1, 1) + #$D#$A +
                  'rbp = ' + RetDeleteW(IntToHexExW(context.Rbp, 16), 1, 1) + #$D#$A +
                  'r8  = ' + RetDeleteW(IntToHexExW(context.R8,  16), 1, 1) + #$D#$A +
                  'r9  = ' + RetDeleteW(IntToHexExW(context.R9,  16), 1, 1) + #$D#$A +
                  'r10 = ' + RetDeleteW(IntToHexExW(context.R10, 16), 1, 1) + #$D#$A +
                  'r11 = ' + RetDeleteW(IntToHexExW(context.R11, 16), 1, 1) + #$D#$A +
                  'r12 = ' + RetDeleteW(IntToHexExW(context.R12, 16), 1, 1) + #$D#$A +
                  'r13 = ' + RetDeleteW(IntToHexExW(context.R13, 16), 1, 1) + #$D#$A +
                  'r14 = ' + RetDeleteW(IntToHexExW(context.R14, 16), 1, 1) + #$D#$A +
                  'r15 = ' + RetDeleteW(IntToHexExW(context.R15, 16), 1, 1) + #$D#$A;
      {$else}
        result := 'eax = ' + RetDeleteW(IntToHexExW(context.Eax, 8), 1, 1) + #$D#$A +
                  'ebx = ' + RetDeleteW(IntToHexExW(context.Ebx, 8), 1, 1) + #$D#$A +
                  'ecx = ' + RetDeleteW(IntToHexExW(context.Ecx, 8), 1, 1) + #$D#$A +
                  'edx = ' + RetDeleteW(IntToHexExW(context.Edx, 8), 1, 1) + #$D#$A +
                  'esi = ' + RetDeleteW(IntToHexExW(context.Esi, 8), 1, 1) + #$D#$A +
                  'edi = ' + RetDeleteW(IntToHexExW(context.Edi, 8), 1, 1) + #$D#$A +
                  'eip = ' + RetDeleteW(IntToHexExW(context.Eip, 8), 1, 1) + #$D#$A +
                  'esp = ' + RetDeleteW(IntToHexExW(context.Esp, 8), 1, 1) + #$D#$A +
                  'ebp = ' + RetDeleteW(IntToHexExW(context.Ebp, 8), 1, 1);
      {$endif}
    except
      result := InternalError('GetCpuRegisters', GetShowRelativeAddrs, GetShowRelativeLines);
    end;
  end;

  function GetStackDump(const context: TContext) : UnicodeString;
  var esp      : TPAByte;
      i1, i2   : integer;
      mbi      : TMemoryBasicInformation;
      stackTop : NativeUInt;
  begin
    try
      result := '';
      NativeUInt(esp) := {$ifdef win64} context.Rsp {$else} context.Esp {$endif};
      if VirtualQuery(esp, mbi, sizeOf(mbi)) = sizeOf(mbi) then
           stackTop := NativeUInt(mbi.BaseAddress) + mbi.RegionSize
      else stackTop := $ffffffff;
      for i1 := 0 to 19 do begin
        result := result + #$D#$A + RetDeleteW(IntToHexExW(NativeUInt(esp), 8), 1, 1) + '  ';
        for i2 := 0 to 15 do
          if NativeUInt(@esp[i2]) >= stackTop then begin
            if i2 = 8 then
              result := result + '  ';
            result := result + '   ';
          end else begin
            if i2 = 8 then
              result := result + '- ';
            result := result + RetDeleteW(IntToHexExW(NativeUInt(esp[i2]), 2), 1, 1) + ' ';
          end;
        result := result + ' ';
        for i2 := 0 to 15 do begin
          if NativeUInt(@esp[i2]) >= stackTop then
            break;
          if esp[i2] in [$20..$7e] then
               result := result + WideChar(esp[i2])
          else result := result + '.';
        end;
        inc(NativeUInt(esp), 16);
        if NativeUInt(esp) >= stackTop then
          break;
      end;
      Delete(result, 1, 2);
    except
      result := InternalError('GetStackDump', GetShowRelativeAddrs, GetShowRelativeLines);
    end;
  end;

  function GetCleartextDisAsm(func, exceptAddr: pointer) : UnicodeString;
  var as1 : AnsiString;
  begin
    try
      if (func <> nil) and DisAsmFunc(func, as1, exceptAddr, GetLimitDisassembly, GetFormatDisassembly).IsValid then
        result := UnicodeString(as1)
      else
        result := '';
    except
      result := InternalError('GetCleartextDisAsm', GetShowRelativeAddrs, GetShowRelativeLines);
    end;
  end;

var i1, i2  : integer;
    ef, efa : pointer;
    b1      : boolean;
    exts    : UnicodeString;
    s1      : UnicodeString;
    c1, c2  : dword;
begin
  result := 0;
  FTls := GetTlsPointer;
  HideLeak(FTls);
  mdis := nil;
  {$ifdef log}
    log('TIMEException.CompleteBugReport begin');
    IndentLog;
    try
  {$endif}
  try
    if not GetListThreads then
      for i1 := 1 to high(FThreadStacks) do
        if FThreadStacks[i1].tid <> FThreadStacks[0].tid then begin
          SetLength(FThreadStacks, i1);
          break;
        end;
    if FAbortCompleteThread then
      exit;
    ef := nil;
    {$ifdef log}log('TIMEException.CompleteBugReport counting done');{$endif}
    if FThreadStacks <> nil then begin
      s1 := GetThreadReport(0, FCallstackCrc[0], FCallstackCrc[1], b1, @FExceptAddr, @ef, @efa);
      {$ifdef log}log('TIMEException.CompleteBugReport crashing thread calculated');{$endif}
      FCallstackCrc[2] := FCallstackCrc[1];
      UpdateSection(FThreadStacks[0].threadName, '', s1);
      {$ifdef log}log('TIMEException.CompleteBugReport crashing thread done');{$endif}
    end;
    if FAbortCompleteThread then
      exit;
    if ShowOuterExceptDetails or (FInner = nil) then begin
      if GetShowCpuRegisters and (FPContext <> nil) then
        UpdateSection('cpu registers', '', GetCpuRegisters(FContext));
      if GetShowStackDump and (FPContext <> nil) then
        UpdateSection('stack dump', '', GetStackDump(FContext));
      if GetShowDisAsm and (@DisAsmFunc <> nil) then
        UpdateSection('disassembling', '', GetCleartextDisAsm(ef, efa));
    end else begin
      if GetShowCpuRegisters then
        UpdateSection('cpu registers', '', GetCpuRegisters(FInner[high(FInner)].Context));
      if GetShowStackDump then
        UpdateSection('stack dump', '', GetStackDump(FInner[high(FInner)].Context));
    end;
    {$ifdef log}log('TIMEException.CompleteBugReport default sections done');{$endif}
    if FAbortCompleteThread then
      exit;
//    if ListOdbcDrivers then
//      UpdateSection('odbc drivers', '', GetOdbcDriverList);
//    if FAbortCompleteThread then
//      exit;
    exts := GetPropStr('Plugins');
    for i1 := 1 to SubStrCountW(exts) do
      try
        if FAbortCompleteThread then
          exit;
        s1 := SubStrW(exts, i1);
        for i2 := 0 to high(Plugins) do
          if IsTextEqualW(Plugins[i2].name, s1) then begin
            if Plugins[i2].ownSection then begin
              try
                if @Plugins[i2].procOldA <> nil then
                  s1 := UnicodeString(Plugins[i2].procOldA)
                else
                  if @Plugins[i2].procOldW <> nil then
                    s1 := Plugins[i2].procOldW
                  else
                    if @Plugins[i2].procNewA <> nil then
                      s1 := UnicodeString(Plugins[i2].procNewA(self))
                    else
                      s1 := Plugins[i2].procNewW(self);
              except
                s1 := InternalError('plugin', GetShowRelativeAddrs, GetShowRelativeLines);
              end;
              UpdateSection(Plugins[i2].name, '', s1);
            end;
            break;
          end;
      except end;
    {$ifdef log}log('TIMEException.CompleteBugReport plugins done');{$endif}
    for i1 := 1 to high(FThreadStacks) do begin
      if FAbortCompleteThread then
        exit;
      {$ifdef log}log('TIMEException.CompleteBugReport calculating thread "' + AnsiString(FThreadStacks[i1].threadName) + '"');{$endif}
      s1 := GetThreadReport(i1, c1, c2, b1, nil, @ef, @efa);
      {$ifdef log}log('TIMEException.CompleteBugReport thread "' + AnsiString(FThreadStacks[i1].threadName) + '" calculated');{$endif}
      if b1 then
        FCallstackCrc[2] := UpdateCrc32(FCallstackCrc[2], c2, 4);
      UpdateSection(FThreadStacks[i1].threadName, '', s1);
      {$ifdef log}log('TIMEException.CompleteBugReport thread "' + AnsiString(FThreadStacks[i1].threadName) + '" done');{$endif}
      if GetShowDisAsm and (@DisAsmFunc <> nil) and (not ShowOuterExceptDetails) and (FThreadStacks[i1].innerExceptNo > 0) and (FThreadStacks[i1].innerExceptNo = Length(FInner)) then
        UpdateSection('disassembling', '', GetCleartextDisAsm(ef, efa));
    end;
    BeginUpdate;
    GetBugReportHeader['callstack crc'] := IntToHexExW(FCallstackCrc[0], 8) + ', ' +
                                           IntToHexExW(FCallstackCrc[1], 8) + ', ' +
                                           IntToHexExW(FCallstackCrc[2], 8);
    for i1 := 0 to high(mdis) do begin
      s1 := SubStrW(mdis[i1], 1);
      GetBugReportHeader[s1 + '.mad'] := SubStrW(mdis[i1], 2);
    end;
    FComplete := true;
    EndUpdate;
    {$ifdef log}log('TIMEException.CompleteBugReport calculation done');{$endif}
  finally FProgressAlert.Close end;
  {$ifdef log}log('TIMEException.CompleteBugReport progress alert closed');{$endif}
  if (FRefCount > 0) and (FPhase = epPostProcessing) then begin
    FPhase := epCompleteReport;
    b1 := false;
    DoFireHandlers(0, 0, eaSendBugReport, self, b1);
  end;
  {$ifdef log}
    finally
      UnindentLog;
      log('TIMEException.CompleteBugReport done.');
    end;
  {$endif}
end;

function TIMEException.GetCompleteThreadId : dword;
begin
  result := FCompleteTid;
end;

function IsThreadSuspended(tid: dword; th: THandle) : boolean;
var i1 : integer;
begin
  result := false;
  if tid <> GetCurrentThreadId then begin
    i1 := integer(SuspendThread(th));
    if i1 <> -1 then begin
      ResumeThread(th);
      result := i1 > 0;
    end;
  end;
end;

// collect some important informations about the specified thread
function GetThreadInfos(tid: dword; var stackBottom, stackTop, eip, ebp: NativeUInt; var context: TContext;
                        var priority: integer; var suspended: boolean) : boolean;
var th   : THandle;
    ctxt : PContext;
    mi   : TMemoryBasicInformation;
begin
  result := false;
  if tid <> GetCurrentThreadId then begin
    th := OpenThread(tid, $4a);  // THREAD_GET_CONTEXT = 8; THREAD_SUSPEND_RESUME = 2; THREAD_QUERY_INFORMATION = $40;
    if th = 0 then
      th := OpenThread(tid, $8);
  end else
    if not DuplicateHandle(GetCurrentProcess, GetCurrentThread, GetCurrentProcess, @th, 0, false, DUPLICATE_SAME_ACCESS) then
      th := 0;
  if th <> 0 then begin
    ctxt := VirtualAlloc(nil, sizeOf(TContext), MEM_COMMIT, PAGE_READWRITE);
    ctxt.ContextFlags := CONTEXT_FULL;
    if GetThreadContext(th, ctxt^) and (VirtualQuery(pointer({$ifdef win64}ctxt.rsp{$else}ctxt.esp{$endif}), mi, sizeOf(mi)) = sizeOf(mi)) then begin
      context     := ctxt^;
      stackBottom := {$ifdef win64}ctxt.rsp{$else}ctxt.esp{$endif};
      stackTop    := NativeUInt(mi.BaseAddress) + mi.RegionSize;
      eip         := {$ifdef win64}ctxt.rip{$else}ctxt.eip{$endif};
      ebp         := {$ifdef win64}ctxt.rbp{$else}ctxt.ebp{$endif};
      result      := true;
    end;
    VirtualFree(ctxt, 0, MEM_RELEASE);
    priority := GetThreadPriority(th);
    if priority = maxInt then
      priority := 0;
    suspended := IsThreadSuspended(tid, th);
    CloseHandle(th);
  end;
end;

function GetCrashStackTrace(hideUglyItems       : boolean           = false;
                            showRelativeAddrs   : boolean           = false;
                            showRelativeLines   : boolean           = false;
                            stackTrace          : TPStackTrace      = nil;
                            const progressAlert : IProgressAlert    = nil;
                            dumbTrace           : boolean           = false;
                            pCrc1               : TPCardinal        = nil;
                            pCrc2               : TPCardinal        = nil;
                            pDelphiThread       : TPBoolean         = nil;
                            pMinDebugInfos      : TPDAUnicodeString = nil  ) : UnicodeString;
var sb, st     : NativeUInt;
    eip, ebp_  : NativeUInt;
    priority   : integer;
    suspended  : boolean;
    eo         : TObject;
    ea1        : pointer;
    pctxt      : PContext;
    ctxt       : TContext;
    ps         : AnsiString;
begin
  if GetThreadInfos(GetCurrentThreadId, sb, st, eip, ebp_, ctxt, priority, suspended) then begin
    eo := nil;
    ea1 := nil;
    ps := '';
    pctxt := nil;
    CheckExceptParams(eo, ea1, ps, pctxt);
    CheckExceptAddr(eo, ea1);
    if pctxt <> nil then
      ctxt := pctxt^;
    sb   := {$ifdef win64}ctxt.rsp{$else}ctxt.esp{$endif};
    ebp_ := {$ifdef win64}ctxt.rbp{$else}ctxt.ebp{$endif};
    {$ifndef win64}
      if ps = '' then
        ps := PrepareStackTrace(ebp_, st, sb, pctxt, nil, true);
    {$endif}
    result := madStackTrace.StackTrace(hideUglyItems, showRelativeAddrs, showRelativeLines, stackTrace, @ctxt,
                                       ea1, true, IsClass(eo, 'EExternal'), sb, st, nil, nil, nil, nil,
                                       progressAlert, ebp_, dumbTrace, IsClass(eo, 'BcbTermination'), ps,
                                       nil, pCrc1, pCrc2, pDelphiThread, pMinDebugInfos, false);
  end else
    result := '';
end;

function GetThreadStackTrace(threadId            : dword             = 0;
                             hideUglyItems       : boolean           = false;
                             showRelativeAddrs   : boolean           = false;
                             showRelativeLines   : boolean           = false;
                             stackTrace          : TPStackTrace      = nil;
                             const progressAlert : IProgressAlert    = nil;
                             dumbTrace           : boolean           = false;
                             pCrc1               : TPCardinal        = nil;
                             pCrc2               : TPCardinal        = nil;
                             pDelphiThread       : TPBoolean         = nil;
                             pMinDebugInfos      : TPDAUnicodeString = nil  ) : UnicodeString;
var sb, st    : NativeUInt;
    eip, ebp_ : NativeUInt;
    priority  : integer;
    suspended : boolean;
    ca        : TPAPointer;
    ctxt      : TContext;
    pctxt     : PContext;
begin
  {$ifdef win64}
    ca := nil;
  {$else}
    asm
      mov ca, ebp
    end;
  {$endif}
  if threadId = 0 then
    threadId := GetCurrentThreadId;
  if GetThreadInfos(threadId, sb, st, eip, ebp_, ctxt, priority, suspended) then begin
    pctxt := @ctxt;
    if threadId = GetCurrentThreadId then
      {$ifdef win64}
        pctxt := nil;
      {$else}
        ca := ca[1];
      {$endif}
    result := madStackTrace.StackTrace(hideUglyItems, showRelativeAddrs, showRelativeLines, stackTrace, pctxt,
                                       ca, false, false, sb, st, nil, nil, nil, nil,
                                       progressAlert, ebp_, dumbTrace, false, '',
                                       nil, pCrc1, pCrc2, pDelphiThread, pMinDebugInfos, ca = nil);
  end else
    result := '';
end;

function TIMEException.GetBugReportSections : IMEFields;
var itms   : array of record name, content: UnicodeString end;
    itmCnt : integer;

  procedure AddItem(const name, content: UnicodeString);
  begin
    if itmCnt = Length(itms) then
      if itmCnt = 0 then
           SetLength(itms, 64)
      else SetLength(itms, itmCnt * 3 div 2);
    itms[itmCnt].name    := name;
    itms[itmCnt].content := content;
    inc(itmCnt);
  end;

  procedure PrepareThreadReport;

    // do a stack trace of the specified thread and return the result as a string
    procedure GetThreadStack(tid: dword; extException, bcbTermination, exceptThread, forceShow: boolean;
                             exceptAddr: pointer; const pa: IProgressAlert; const preparedStack: AnsiString; context: PContext;
                             innerExceptNo: integer = 0; const innerExceptClass: string = ''; const innerExceptMessage: string = '');
    var s1, s2           : UnicodeString;
        creatorAddr      : pointer;
        creatorTid       : dword;
        i1               : integer;
        sb, st, eip, ebp : NativeUInt;
        b1               : boolean;
        ctxt             : TContext;
    begin
      try
        s1 := GetThreadInfoStr(tid, forceShow, creatorAddr, creatorTid);
      except s1 := '' end;
      if s1 <> '' then begin
        if innerExceptNo > 0 then
          s1 := s1 + ', inner exception level ' + IntToStrExW(innerExceptNo);
        s1 := s1 + ':';
        try
          if innerExceptNo > 0 then
            s2 := '>> ' + innerExceptClass + ', ' + innerExceptMessage + #$D#$A
          else
            s2 := '';
          s2 := s2 + '>> stack not accessible';
          if exceptThread then
            s2 := s2 + ', exception location: ' + #$D#$A +
                  StackAddrToStr(exceptAddr, GetShowRelativeAddrs, GetShowRelativeLines);
          if GetThreadInfos(tid, sb, st, eip, ebp, ctxt, i1, b1) then begin
            if b1 then
              s1 := s1 + ' <suspended>';
            if i1 <> 0 then
              s1 := s1 + ' <priority:' + IntToStrExW(i1) + '>';
            if not exceptThread then
              exceptAddr := nil  //pointer(eip);
            else
              if context <> nil then begin
                sb  := {$ifdef win64}FContext.Rsp{$else}FContext.Esp{$endif};
                ebp := {$ifdef win64}FContext.Rbp{$else}FContext.Ebp{$endif};
              end else begin
                if FCurrentEsp <> 0 then
                  sb := FCurrentEsp;
                if FCurrentEbp <> 0 then
                  ebp := FCurrentEbp;
              end;
            FProgressAlert.AddArea((st - sb) * 100, GetPleaseWaitText);
            i1 := Length(FThreadStacks);
            SetLength(FThreadStacks, i1 + 1);
            FThreadStacks[i1].tid                := tid;
            FThreadStacks[i1].threadName         := s1;
            FThreadStacks[i1].exceptAddr         := exceptAddr;
            FThreadStacks[i1].exceptThread       := exceptThread;
            FThreadStacks[i1].extException       := extException;
            FThreadStacks[i1].stackBottom        := sb;
            FThreadStacks[i1].stackTop           := st;
            FThreadStacks[i1].creatorAddr        := creatorAddr;
            FThreadStacks[i1].ebp                := ebp;
            FThreadStacks[i1].bcbTermination     := bcbTermination;
            FThreadStacks[i1].preparedStack      := preparedStack;
            FThreadStacks[i1].callstack          := nil;
            FThreadStacks[i1].creatorTid         := creatorTid;
            FThreadStacks[i1].innerExceptNo      := innerExceptNo;
            FThreadStacks[i1].innerExceptClass   := innerExceptClass;
            FThreadStacks[i1].innerExceptMessage := innerExceptMessage;
            s2 := StackAddrToStr(exceptAddr, GetShowRelativeAddrs, GetShowRelativeLines) + #$D#$A + '>> stack ';
            s2 := s2 + 'will be calculated soon';
            AddItem(s1, s2);
          end else
            AddItem(s1, s2);
        except
          AddItem(s1, InternalError('GetThreadStack', GetShowRelativeAddrs, GetShowRelativeLines));
        end;
      end;
    end;

  var tl : TDACardinal;
      i1 : integer;
(*      {$ifdef d2009}
        eo : MadException;
        si : ^TExceptionStackInfo;
      {$endif} *)
  begin
    tl := nil;
    try
      if GetListThreads then
        tl := GetThreadList;
      if FExceptType <> etFrozen then begin
        GetThreadStack(FCrashedThreadId, IsClass(FExceptObject, 'EExternal'), IsClass(FExceptObject, 'BcbTermination'), true, true, FExceptAddr, nil, FPreparedStack, FPContext);
(*        {$ifdef d2009}
          if IsValidException(FExceptObject) then begin
            eo := MadException(FExceptObject);
            i1 := 0;
            while eo.InnerException <> nil do begin
              eo := eo.InnerException;
              if IsValidException(eo) then begin
                si := MadException(eo).StackInfo;
                if si.initialized then begin
                  inc(i1);
                  GetThreadStack(FCrashedThreadId, IsClass(eo, 'EExternal'), IsClass(eo, 'BcbTermination'), true, true, si.exceptAddr, nil, si.preparedStack, @si.context, i1, GetExceptClass_(eo), GetExceptMessage_(eo));
                end;
              end;
            end;
          end;
        {$else} *)
          for i1 := 0 to high(FInner) do
            GetThreadStack(FCrashedThreadId, FInner[i1].ExtException, FInner[i1].BcbTermination, true, true, FInner[i1].ExceptAddr, nil, '', @FInner[i1].Context, i1 + 1, FInner[i1].ExceptClass, FInner[i1].ExceptMessage);
        { $endif}
        if FCrashedThreadId <> ProcessMainThreadId then
          GetThreadStack(ProcessMainThreadId, false, false, false, false, nil, nil, '', nil);
      end else
        GetThreadStack(ProcessMainThreadId, false, false, false, false, nil, nil, '', nil);
      for i1 := 0 to high(tl) do
        if ((FExceptType = etFrozen) or (tl[i1] <> FCrashedThreadId)) and (tl[i1] <> ProcessMainThreadId) and
           ( ((tl[i1] <> AntiFreezeTid) and (tl[i1] <> HandleExceptionTid)) or AmInTraceProcess) then
          GetThreadStack(tl[i1], false, false, false, false, nil, nil, '', nil);
    except end;
  end;

var bri    : TIMEFields;
    s1     : UnicodeString;
    exts   : UnicodeString;
    i1, i2 : integer;
begin
  if FBugReportSections = nil then begin
    bri := TIMEFields.Create;
    bri.FExcParent := Self;
    FBugReportSections := bri;
  end;
  result := FBugReportSections;
  if FCreateBugReport and (FBugReportSections.ItemCount = 0) then
    with FBugReportSections do begin
      (FBugReportSections as IMEFieldsEx).AcceptData;
      itmCnt := 0;
      PrepareThreadReport;
//      if ListOdbcDrivers then
//        AddItem('odbc drivers', '>> will be calculated soon');
      exts := GetPropStr('Plugins');
      for i1 := 1 to SubStrCountW(exts) do
        try
          s1 := SubStrW(exts, i1);
          for i2 := 0 to high(Plugins) do
            if IsTextEqualW(Plugins[i2].name, s1) then begin
              if Plugins[i2].ownSection then
                AddItem(Plugins[i2].name, '>> will be calculated soon');
              break;
            end;
        except end;
      if GetShowCpuRegisters and (FPContext <> nil) then
        AddItem('cpu registers', '>> will be calculated soon');
      if GetShowStackDump and (FPContext <> nil) then
        AddItem('stack dump', '>> will be calculated soon');
      if GetShowDisAsm and (@DisAsmFunc <> nil) then
        AddItem('disassembling', '>> will be calculated soon');
      Lock;
      try
        for i1 := 0 to itmCnt - 1 do
          Contents[itms[i1].name] := itms[i1].content;
      except end;
      Unlock;
      if not FDontCompleteYet then begin
        if (FMultiThreadedComplete or (GetCurrentThreadID = HandleExceptionTid)) and (not IsProcessBlocked(250)) then
          FCompleteTh := CreateThread(nil, 0, @TIMEException.CompleteBugReport, Self, 0, FCompleteTid);
        if FCompleteTh = 0 then begin
          if GetShowPleaseWaitBox then
            FProgressAlert.Show;
          CompleteBugReport;
        end else
          SetThreadPriority(FCompleteTh, THREAD_PRIORITY_ABOVE_NORMAL);
      end;
    end;
end;

procedure TIMEException.SetBugReport(const value: UnicodeString);
begin
  FBugReport := value;
  FireChangeEvent;
end;

function TIMEException.GetBugReport(mustBeComplete: boolean = true) : UnicodeString;
var i1, i2, i3 : integer;
    s1, s2, s3 : UnicodeString;
    currentNo  : int64;
begin
  EnterCriticalSection(FSection);
  try
    currentNo := FCorrectBugReportNo;
    result := FBugReport;
  finally LeaveCriticalSection(FSection) end;
  if FCreateBugReport and ((result = '') or (mustBeComplete and (not FComplete))) then begin
    result := '';
    GetBugReportHeader;
    GetBugReportSections;
    if not FComplete then
      if mustBeComplete and FDontCompleteYet then begin
        if GetShowPleaseWaitBox then
          FProgressAlert.Show;
        CompleteBugReport;
      end else
        if mustBeComplete and (FCompleteTh <> 0) and (not IsProcessBlocked(250)) then
          if GetShowPleaseWaitBox and FProgressAlert.Show then begin
            SetThreadPriority(FCompleteTh, THREAD_PRIORITY_HIGHEST);
            while WaitForSingleObject(FCompleteTh, 50) = WAIT_TIMEOUT do
              FProgressAlert.ProcessMessages;
            FProgressAlert.Close;
            FProgressAlert.ProcessMessages;
          end else
            WaitForSingleObject(FCompleteTh, INFINITE);
    with GetBugReportHeader do begin
      Lock;
      try
        i2 := 0;
        for i1 := 0 to ItemCount - 1 do begin
          i3 := Length(Items[i1]);
          if i3 > i2 then
            i2 := i3;
        end;
        inc(i2);
        for i1 := 0 to ItemCount - 1 do begin
          s1 := Items[i1];
          if i1 > 0 then
            result := result + #$D#$A;
          result := result + FillStrW(s1, -i2) + ': ';
          s2 := Contents[s1];
          ReplaceStrW(s2, #$D#$A, ' ');
          ReplaceStrW(s2, #$D, ' ');
          ReplaceStrW(s2, #$A, ' ');
          ReplaceStrW(s2, '  ', ' ', true);
          result := result + s2;
        end;
      finally Unlock end;
    end;
    with GetBugReportSections do begin
      Lock;
      try
        for i1 := 0 to ItemCount - 1 do begin
          s1 := Items[i1];
          if PosStrW(':', s1) = 0 then
               s2 := s1 + ':'
          else s2 := s1;
          result := result + #$D#$A + #$D#$A + s2;
          s2 := Contents[s1];
          i2 := 1;
          repeat
            i3 := PosCharsW([#$D, #$A], s2, i2);
            if i3 > 0 then begin
              s3 := Copy(s2, i2, i3 - i2);
              if (s2[i3] = #$D) and (i3 < Length(s2)) and (s2[i3 + 1] = #$A) then
                inc(i3);
              i2 := i3 + 1;
            end else
              s3 := Copy(s2, i2, maxInt);
            s3 := '.' + s3;
            TrimStrW(s3);
            system.Delete(s3, 1, 1);
            if (s3 = '') and (not DontAddDots) then
              s3 := '.';
            result := result + #$D#$A + s3;
          until i3 = 0;
        end;
      finally Unlock end;
    end;
    EnterCriticalSection(FSection);
    try
      if currentNo = FCorrectBugReportNo then
        FBugReport := result;
    finally LeaveCriticalSection(FSection) end;
  end;
end;

function TIMEException.GetScreenShot : INVBitmap;
begin
  if (FScreenShot = nil) and FCreateScreenShot then begin
    FScreenShot := ScreenShot(GetScreenShotAppOnly);
    if FScreenShot = nil then
      FCreateScreenShot := false;
  end;
  result := FScreenShot;
end;

procedure TIMEException.SetScreenShot(const value: INVBitmap);
begin
  FScreenShot := value;
end;

procedure TIMEException.BeginUpdate;
begin
  InterlockedIncrement(FUpdating);
end;

procedure TIMEException.EndUpdate;
begin
  if (InterlockedDecrement(FUpdating) = 0) and FDirty then
    SetModified;
end;

procedure TIMEException.RegisterBugReportCallback(bugReportCallback: TBugReportCallback; critical: boolean);
var i1, i2 : integer;
    b1     : boolean;
begin
  if HandlerSection = nil then begin
    New(HandlerSection);
    InitializeCriticalSection(HandlerSection^);
  end;
  EnterCriticalSection(HandlerSection^);
  try
    b1 := true;
    i2 := Length(FBugReportCallbacks);
    for i1 := 0 to i2 - 1 do
      if @FBugReportCallbacks[i1].callback = @bugReportCallback then begin
        FBugReportCallbacks[i1].critical := critical;
        b1 := false;
        break;
      end;
    if b1 then begin
      SetLength(FBugReportCallbacks, i2 + 1);
      FBugReportCallbacks[i2].callback := bugReportCallback;
      FBugReportCallbacks[i2].critical := critical;
    end;
  finally LeaveCriticalSection(HandlerSection^) end;
  if b1 then begin
    FMultiThreadedComplete := true;
    bugReportCallback(FComplete, GetBugReport(false), self);
  end;
end;

procedure TIMEException.RegisterBugReportCallback(bugReportCallback: TBugReportCallbackOO; critical: boolean);
var i1, i2 : integer;
    b1     : boolean;
begin
  if HandlerSection = nil then begin
    New(HandlerSection);
    InitializeCriticalSection(HandlerSection^);
  end;
  EnterCriticalSection(HandlerSection^);
  try
    b1 := true;
    i2 := Length(FBugReportCallbacksOO);
    for i1 := 0 to i2 - 1 do
      if (TMethod(FBugReportCallbacksOO[i1].callback).code = TMethod(bugReportCallback).code) and
         (TMethod(FBugReportCallbacksOO[i1].callback).data = TMethod(bugReportCallback).data) then begin
        FBugReportCallbacksOO[i1].critical := critical;
        b1 := false;
        break;
      end;
    if b1 then begin
      SetLength(FBugReportCallbacksOO, i2 + 1);
      FBugReportCallbacksOO[i2].callback := bugReportCallback;
      FBugReportCallbacksOO[i2].critical := critical;
    end;
  finally LeaveCriticalSection(HandlerSection^) end;
  if b1 then begin
    FMultiThreadedComplete := true;
    bugReportCallback(FComplete, GetBugReport(false), self);
  end;
end;

procedure TIMEException.UnregisterBugReportCallback(bugReportCallback: TBugReportCallback);
var i1 : integer;
begin
  if HandlerSection <> nil then begin
    EnterCriticalSection(HandlerSection^);
    try
      for i1 := 0 to high(FBugReportCallbacks) do
        if @FBugReportCallbacks[i1].callback = @bugReportCallback then begin
          Move(TPAPointer(FBugReportCallbacks)^[i1 + 1], TPAPointer(FBugReportCallbacks)[i1], (high(FBugReportCallbacks) - i1) * sizeOf(FBugReportCallbacks[0]));
          SetLength(FBugReportCallbacks, Length(FBugReportCallbacks) - 1);
          break;
        end;
    finally LeaveCriticalSection(HandlerSection^) end;
  end;
end;

procedure TIMEException.UnregisterBugReportCallback(bugReportCallback: TBugReportCallbackOO);
var i1 : integer;
begin
  if HandlerSection <> nil then begin
    EnterCriticalSection(HandlerSection^);
    try
      for i1 := 0 to high(FBugReportCallbacksOO) do
        if (TMethod(FBugReportCallbacksOO[i1].callback).code = TMethod(bugReportCallback).code) and
           (TMethod(FBugReportCallbacksOO[i1].callback).data = TMethod(bugReportCallback).data) then begin
          Move(TPAInt64(FBugReportCallbacksOO)^[i1 + 1], TPAInt64(FBugReportCallbacksOO)[i1], (high(FBugReportCallbacksOO) - i1) * sizeOf(FBugReportCallbacksOO[0]));
          SetLength(FBugReportCallbacksOO, Length(FBugReportCallbacksOO) - 1);
          break;
        end;
    finally LeaveCriticalSection(HandlerSection^) end;
  end;
end;

function TIMEException.CriticalBugReportCallbackExists : boolean;
var i1 : integer;
begin
  result := false;
  if HandlerSection <> nil then begin
    EnterCriticalSection(HandlerSection^);
    try
      for i1 := 0 to high(FBugReportCallbacks) do
        if FBugReportCallbacks[i1].critical then begin
          result := true;
          break;
        end;
      if not result then
        for i1 := 0 to high(FBugReportCallbacksOO) do
          if FBugReportCallbacksOO[i1].critical then begin
            result := true;
            break;
          end;
    finally LeaveCriticalSection(HandlerSection^) end;
  end;
end;

procedure TIMEException.SetModified;
begin
  if FUpdating = 0 then begin
    FDirty := false;
    EnterCriticalSection(FSection);
    try
      inc(FCorrectBugReportNo);
      FBugReport := '';
    finally LeaveCriticalSection(FSection) end;
    FireChangeEvent;
  end else
    FDirty := true;
end;

procedure TIMEException.FireChangeEvent;
var i1    : integer;
    brc   : TDABugReportCallback;
    brcOO : TDABugReportCallbackOO;
    br    : UnicodeString;
begin
  brc := nil;
  brcOO := nil;
  if HandlerSection <> nil then begin
    EnterCriticalSection(HandlerSection^);
    try
      brc   := FBugReportCallbacks;
      brcOO := FBugReportCallbacksOO;
    finally LeaveCriticalSection(HandlerSection^) end;
  end;
  if (brc <> nil) or (brcOO <> nil) then begin
    br := GetBugReport(false);
    for i1 := 0 to high(brc) do
      brc[i1].callback(FComplete, br, self);
    for i1 := 0 to high(brcOO) do
      brcOO[i1].callback(FComplete, br, self);
  end;
end;

procedure TIMEException.Show;
begin
  ShowException(Self);
end;

procedure TIMEException.ShowBugReport(parentWindow: HWND = 0);
begin
  if parentWindow = 0 then
    parentWindow := GetExceptBoxHandle;
  if parentWindow <> 0 then
    PostMessage(parentWindow, WM_USER + 778, 0, 0);
end;

procedure TIMEException.SendBugReport(parentWindow: HWND = 0);
var b1 : boolean;
    ss : INVBitmap;
begin
  {$ifdef log}log('send bug report');{$endif}
  b1 := false;
  if parentWindow = 0 then
    parentWindow := GetExceptBoxHandle;
  DoFireHandlers(parentWindow, 1, eaSendBugReport, IMEException(self), b1);
  if not b1 then begin
    if GetAppendScreenShot then
         ss := GetScreenShot
    else ss := nil;
    if PSendThread^ <> 0 then
      CloseHandle(PSendThread^);
    SendBugReportEx(GetBugReport(true), ss, parentWindow, false, GetSendInBackground, IMESettings(self), false, PSendThread);
    DoFireHandlers(parentWindow, 1, eaSendBugReport3, IMEException(self), b1);
  end;
  SetCursor(LoadCursor(0, IDC_ARROW));
end;

procedure TIMEException.SaveBugReport(parentWindow: HWND = 0);
var b1 : boolean;
begin
  {$ifdef log}log('save bug report');{$endif}
  b1 := false;
  if parentWindow = 0 then
    parentWindow := GetExceptBoxHandle;
  DoFireHandlers(parentWindow, 1, eaSaveBugReport, IMEException(self), b1);
  if not b1 then begin
    SaveBugReportEx('', GetBugReport(true), parentWindow, false, IMESettings(self));
    DoFireHandlers(parentWindow, 1, eaSaveBugReport3, IMEException(self), b1);
  end;
  SetCursor(LoadCursor(0, IDC_ARROW));
end;

procedure TIMEException.PrintBugReport(parentWindow: HWND = 0);
var b1 : boolean;
begin
  {$ifdef log}log('print bug report');{$endif}
  b1 := false;
  if parentWindow = 0 then
    parentWindow := GetExceptBoxHandle;
  DoFireHandlers(parentWindow, 1, eaPrintBugReport, IMEException(self), b1);
  if not b1 then begin
    madExcept.PrintBugReport(GetBugReport(true), parentWindow);
    DoFireHandlers(parentWindow, 1, eaPrintBugReport3, IMEException(self), b1);
  end;
  SetCursor(LoadCursor(0, IDC_ARROW));
end;

procedure TIMEException.ContinueApplication(parentWindow: HWND = 0);
var b1 : boolean;
begin
  {$ifdef log}log('continue application');{$endif}
  b1 := false;
  if parentWindow = 0 then
    parentWindow := GetExceptBoxHandle;
  DoFireHandlers(parentWindow, 1, eaContinueApplication, IMEException(self), b1);
  if parentWindow <> 0 then
    SendMessage(parentWindow, WM_USER + 779, 0, 0);
end;

procedure TIMEException.RestartApplication(parentWindow: HWND = 0);
var b1 : boolean;
begin
  {$ifdef log}log('restart application');{$endif}
  b1 := false;
  if parentWindow = 0 then
    parentWindow := GetExceptBoxHandle;
  DoFireHandlers(parentWindow, 1, eaRestartApplication, IMEException(self), b1);
  if not b1 then begin
    if parentWindow <> 0 then
      SendMessage(parentWindow, WM_USER + 779, 0, 0);
    CheckAutoStuff(IMEException(self), true);
    madExcept.RestartApplication;
  end;
end;

procedure TIMEException.CloseApplication(parentWindow: HWND = 0);
var b1 : boolean;
begin
  {$ifdef log}log('close application');{$endif}
  b1 := false;
  if parentWindow = 0 then
    parentWindow := GetExceptBoxHandle;
  DoFireHandlers(parentWindow, 1, eaCloseApplication, IMEException(self), b1);
  if not b1 then begin
    if parentWindow <> 0 then
      SendMessage(parentWindow, WM_USER + 779, 0, 0);
    CheckAutoStuff(IMEException(self), true);
    madExcept.CloseApplication;
  end;
end;

function TIMEException.FindProp(const name: AnsiString; allowDefault, write: boolean; createTyp: TPropertyType) : TPMEProperty;
// "FindProp" was originally implemented in TIMESettings (parent class of ours)
// however, we need to override this method to realize custom settings for exceptions
var i1 : integer;
begin
  // read access:
  // search through custom settings stored for this exception only
  // the list of custom settings is usually empty
  // it gets filled only if you call "IMEException.SomeSetting := SomeValue"
  // write access:
  // the settings is stored to the private settings list of our exception
  result := inherited FindProp(name, false, write, createTyp);
  if (result = nil) and (not write) then
    // the setting is not specifically set for this exception
    // so we search the global settings, where we should usually find it
    with (FModuleSettings as IMESettingsEx).GetSelf do
      if FSettings <> nil then begin
        i1 := FindMEProperty(FSettings.propCount, FSettings.props, name);
        if i1 <> -1 then
          result := @FSettings.props[i1];
      end;
  if (result = nil) and (not write) then
    // we still didn't find the wanted setting
    // so we search through the default settings this time
    result := inherited FindProp(name, true, false, createTyp);
end;

function TIMEException.GetMailWasSent : boolean;
begin
  result := FMailWasSent;
end;

procedure TIMEException.SetMailWasSent(value: boolean);
begin
  FMailWasSent := value;
end;

function TIMEException.GetMailWasSaved : boolean;
begin
  result := FMailWasSaved;
end;

procedure TIMEException.SetMailWasSaved(value: boolean);
begin
  FMailWasSaved := value;
end;

function TIMEException.FirstCompleteCallback : boolean;
begin
  result := InterlockedIncrement(FFirstCompleteCallback) = 0;
end;

function TIMEException.FirstAutoSave : boolean;
begin
  result := InterlockedIncrement(FFirstAutoSave) = 0;
end;

function TIMEException.PSendThread : TPNativeUInt;
begin
  result := @FSendThread;
end;

{ $ifndef d2009}
  procedure TIMEException.SetInner(const inner: TDAInnerException);
  begin
    FInner := inner;
  end;
{ $endif}  

constructor TIMEException.Create(module: HMODULE);
begin
  inherited Create(module, false);
  FValid := true;
  GetLocalTime(FTime);
  FCanContinue := true;
  FCanContinue2 := true;
  FModule := module;
  FFirstCompleteCallback := -1;
  FFirstAutoSave := -1;
  InitializeCriticalSection(FSection);
end;

destructor TIMEException.Destroy;
begin
  {$ifdef log}log('TIMEException.Destroying...');{$endif}
  FAbortCompleteThread := true;
  if FCompleteTh <> 0 then begin
    if IsProcessBlocked(250) then begin
      TerminateThread(FCompleteTh, 0);
      if FTls <> nil then
        LocalFree(HLOCAL(FTls));
    end else
      WaitForSingleObject(FCompleteTh, INFINITE);
    CloseHandle(FCompleteTh);
    FCompleteTh := 0;
    FCompleteTid := 0;
  end;
  if FBugReportHeader <> nil then
    (FBugReportHeader as IMEFieldsEx).ClearExcParent;
  if FBugReportSections <> nil then
    (FBugReportSections as IMEFieldsEx).ClearExcParent;
  DeleteCriticalSection(FSection);
  FSettings := nil;
  FreeProps(FSettingsBuf);
  if FSendThread <> 0 then begin
    CloseHandle(FSendThread);
    FSendThread := 0;
  end;
  {$ifdef log}log('TIMEException.Destroyed.');{$endif}
  inherited;
end;

function GetExceptBoxHandle_EnumWindowsProc(window: HWND; var resultWindow: HWND) : bool; stdcall;
var pid   : dword;
    arrCh : array [0.. MAX_PATH] of AnsiChar;
begin
  result := true;
  GetWindowThreadProcessId(window, @pid);
  if pid = GetCurrentProcessId then begin
    GetClassNameA(window, arrCh, MAX_PATH);
    if arrch = 'madExceptWndClass' then begin
      resultWindow := window;
      result := false;
    end;
  end;
end;

function GetExceptBoxHandle : HWND;
begin
  result := 0;
  EnumWindows(@GetExceptBoxHandle_EnumWindowsProc, NativeInt(@result));
end;

function SetTopmost(window: HWND; topmost: boolean) : boolean;
begin
  if window <> 0 then begin
    result := GetWindowLong(window, GWL_EXSTYLE) and WS_EX_TOPMOST <> 0;
    if result <> topmost then
      if topmost then
        SetWindowPos(window, HWND_TOPMOST,   0, 0, 0, 0, SWP_NOMOVE or SWP_NOSIZE)
      else
        SetWindowPos(window, HWND_NOTOPMOST, 0, 0, 0, 0, SWP_NOMOVE or SWP_NOSIZE);
  end else
    result := false;
end;

function ImportBugReport(const bugReport: UnicodeString) : IMEException;
var Self       : TIMEException;
    stngs      : IMEModuleSettings;
    s1, s2, s3 : UnicodeString;
    i1, i2     : integer;
    bri        : TIMEFields;
    first      : boolean;
begin
  stngs := {$ifdef xe2} MESettings(ReturnAddress); {$else} MESettingsEx(1); {$endif}
  Self := TIMEException.Create(stngs.Module);
  result := Self;
  with Self do begin
    ZeroMemory(@FSettingsBuf, sizeOf(FSettingsBuf));
    FCreateBugReport := true;
    FComplete        := true;
    FSettings        := @FSettingsBuf;
    FVersionVar      := stngs.VersionVar;
    FModuleSettings  := stngs;
    FExceptType      := etNormal;
    FExceptObject    := nil;
    FExceptAddr      := nil;
    FCanContinue     := true;
    FCanContinue2    := true;
    FDontCompleteYet := true;
    SetShowPleaseWaitBox(false);
    bri := TIMEFields.Create;
    bri.FExcParent := Self;
    FBugReportHeader := bri;
    (FBugReportHeader as IMEFieldsEx).AcceptData;
    bri := TIMEFields.Create;
    bri.FExcParent := Self;
    FBugReportSections := bri;
    (FBugReportSections as IMEFieldsEx).AcceptData;
    s1 := RetTrimStrW(bugReport);
    SetLength(s2, Length(s1) * 2);
    i2 := 0;
    for i1 := 1 to Length(s1) do begin
      if (s1[i1] = #$A) and (s1[i1 - 1] <> #$D) then begin
        inc(i2);
        s2[i2] := #$D;
      end;
      inc(i2);
      s2[i2] := s1[i1];
    end;
    SetLength(s2, i2);
    s1 := s2;
    first := true;
    while s1 <> '' do begin
      s2 := s1;
      i1 := PosStrW(#$D#$A#$D#$A, s1);
      if i1 > 0 then begin
        Delete(s1, 1, i1 + 3);
        SetLength(s2, i1 - 1);
        TrimStrW(s1);
        TrimStrW(s2);
      end else
        s1 := '';
      if s2 <> '' then
        if first then begin
          for i1 := 1 to SubStrCountW(s2, #$D) do begin
            s3 := RetTrimStrW(SubStrW(s2, i1, #$D));
            i2 := PosStrW(':', s3);
            if i2 > 0 then
              FBugReportHeader.Contents[RetTrimStrW(Copy(s3, 1, i2 - 1))] := RetTrimStrW(Copy(s3, i2 + 1, maxInt));
          end;
          FExceptClass := FBugReportHeader['exception class'];
          FExceptMessage := FBugReportHeader['exception message'];
          first := false;
        end else begin
          s3 := s2;
          i1 := PosStrW(#$D#$A, s2);
          if i1 > 0 then begin
            Delete(s2, 1, i1 + 1);
            SetLength(s3, i1 - 1);
            ReplaceStrW(s2, #$D#$A + '.' + #$D#$A, #$D#$A#$D#$A);
            TrimStrW(s2);
            TrimStrW(s3);
            FBugReportSections.Contents[Copy(s3, 1, Length(s3) - 1)] := s2;
          end;
        end;
    end;
    FComplete := true;
  end;
  Self.FBugReport := bugReport;
end;

function NewException(exceptType          : TExceptType       = etFrozen;
                      exceptObject        : TObject           = nil;
                      exceptAddr          : pointer           = nil;
                      canContinue         : boolean           = true;
                      crashedThreadId     : dword             = 0;
                      currentEsp          : NativeUInt        = 0;
                      currentEbp          : NativeUInt        = 0;
                      context             : PContext          = nil;
                      const settings      : IMEModuleSettings = nil;
                      source              : TExceptSource     = esManual;
                      relatedObject       : TObject           = nil;
                      package             : HMODULE           = 0;
                      const preparedStack : AnsiString        = '';
                      dontCompleteYet     : boolean           = false;
                      exceptionRecord     : PExceptionRecord  = nil     ) : IMEException;

  procedure CheckFilters(Self: TIMEException;
                         const classes      : array of UnicodeString;
                         const noBugReport  : array of boolean;
                         const noScreenShot : array of boolean;
                         const noSuspend    : array of boolean;
                         const noHandlers   : array of boolean;
                         const showSetting  : array of TMEShowSetting;
                         const assistant    : array of UnicodeString);

    function FindClass(exceptObject: TObject; classes: UnicodeString) : boolean;
    var i1 : integer;
    begin
      result := false;
      FormatSubStrsW(classes, ',');
      for i1 := 1 to SubStrCountW(classes, ',') do
        if IsClass(exceptObject, EncodeUtf8(SubStrW(classes, i1, ','))) then begin
          result := true;
          break;
        end;
    end;

  var i1 : integer;
  begin
    for i1 := 0 to high(classes) do
      if FindClass(exceptObject, classes[i1]) then
        break;
    with Self do
      begin
        FCreateBugReport  := not noBugReport[i1];
        FCreateScreenShot := (not noScreenShot[i1]) and (GetScreenShotDepth > 0);
        SetSuspendThreads ((not noSuspend[i1]) and GetSuspendThreads);
        FCallHandlers     := not noHandlers[i1];
        FShowSetting      := showSetting[i1];
        FShowAssis        := assistant[i1];
      end;
  end;

var Self  : TIMEException;
    stngs : IMEModuleSettings;
    ps    : AnsiString;
begin
  if settings <> nil then
    stngs := settings
  else
    stngs := {$ifdef xe2} MESettings(ReturnAddress); {$else} MESettingsEx(1); {$endif}
  Self := TIMEException.Create(stngs.Module);
  result := Self;
  with Self do begin
    ZeroMemory(@FSettingsBuf, sizeOf(FSettingsBuf));
    FSettings := @FSettingsBuf;
    FVersionVar := stngs.VersionVar;
    ps := preparedStack;
    CheckExceptParams(exceptObject, exceptAddr, ps, context);
    CheckExceptAddr(exceptObject, exceptAddr);
    FModuleSettings  := stngs;
    FExceptType      := exceptType;
    FExceptObject    := exceptObject;
    FExceptAddr      := exceptAddr;
    FCanContinue     := canContinue;
    FCanContinue2    := canContinue;
    if crashedThreadId <> 0 then
         FCrashedThreadId := crashedThreadId
    else FCrashedThreadId := GetCurrentThreadId;
    if currentEsp <> 0 then
         FCurrentEsp := currentEsp
    else FCurrentEsp := Esp;
    if currentEbp <> 0 then
         FCurrentEbp := currentEbp
    else FCurrentEbp := Ebp;
    FPContext        := context;
    if FPContext <> nil then
      FContext         := FPContext^;
    if exceptionRecord <> nil then
      FExceptionRecord := exceptionRecord^
    else
      ZeroMemory(@FExceptionRecord, sizeOf(FExceptionRecord));
    FSource          := source;
    FRelatedObject   := relatedObject;
    FPackage         := package;
    FPreparedStack   := ps;
    FProgressAlert   := NewProgressAlert(GetPleaseWaitTitle, FModule, 'MEIPLWAIT');
    if AmHttpServer then
      SetShowPleaseWaitBox(false);
    with FModuleSettings do
      CheckFilters(Self,
                   [Filter1Classes,      Filter2Classes],
                   [Filter1NoBugReport,  Filter2NoBugReport,  GeneralNoBugReport ],
                   [Filter1NoScreenShot, Filter2NoScreenShot, GeneralNoScreenShot],
                   [Filter1NoSuspend,    Filter2NoSuspend,    GeneralNoSuspend   ],
                   [Filter1NoHandlers,   Filter2NoHandlers,   GeneralNoHandlers  ],
                   [Filter1ShowSetting,  Filter2ShowSetting,  GeneralShowSetting ],
                   [Filter1Assistant,    Filter2Assistant,    GeneralAssistant   ]);
    FAppendScreenShot := FCreateScreenShot;
    FDontCompleteYet := dontCompleteYet;
    if FDontCompleteYet then begin
      GetBugReportHeader;
      GetBugReportSections;
    end;
  end;
end;

// ***************************************************************
// intercepting of Delphis normal exception handling

{$ifdef d2009}
  procedure OnExceptionCleanupStack(Self: TObject);
  begin
    if (LastExceptObject = Self) or IsValidException(Self) then begin
      TExceptionStackInfo(MadException(Self).StackInfo^).magic := 0;
      if TExceptionStackInfo(MadException(Self).StackInfo^).preparedStackPtr <> nil then begin
        LocalFree(HLOCAL(TExceptionStackInfo(MadException(Self).StackInfo^).preparedStackPtr));
        TExceptionStackInfo(MadException(Self).StackInfo^).preparedStackPtr := nil;
      end;
      LocalFree(HLOCAL(MadException(Self).StackInfo));
      MadException(Self).StackInfo := nil;
    end;
    if LastExceptObject = Self then
      ClearLastException;
  end;

  function HookExceptionRaisingException(Self: MadException; P: PExceptionRecord) : MadException;
  begin
    if Self.InstanceSize >= 28 then begin
//      if (ExceptObject <> nil) and IsValidObject(ExceptObject) and ((TObject(ExceptObject) is ExceptionClass) or (TObject(ExceptObject) is MadException)) then
//        Self.InnerException := AcquireExceptionObject;
      if Self.StackInfo = nil then begin
        Self.StackInfo := pointer(LocalAlloc(LPTR, sizeOf(TExceptionStackInfo)));
        TExceptionStackInfo(Self.StackInfo^).magic := $6d61644578707434;  // "madExpt4"
        TExceptionStackInfo(Self.StackInfo^).threadId := GetCurrentThreadId;
      end;
    end;
    LastExceptionRecord := P^;
    result := Self;
  end;

  {$ifdef win64}
    procedure HookExceptionGetStackTrace(Self: MadException; var result: UnicodeString);
  {$else}
    function HookExceptionGetStackTrace(Self: MadException) : UnicodeString;
  {$endif}
  var si : ^TExceptionStackInfo;
      mi : TMemoryBasicInformation;
      st : NativeUInt;
      ps : AnsiString;
  begin
    if IsValidException(Self) and TExceptionStackInfo(Self.StackInfo^).initialized then begin
      si := Self.StackInfo;
      if (si.context.{$ifdef win64}rsp{$else}esp{$endif} <> 0) and (VirtualQuery(pointer(si.context.{$ifdef win64}rsp{$else}esp{$endif}), mi, sizeOf(mi)) = sizeOf(mi)) then
        st := NativeUInt(mi.BaseAddress) + mi.RegionSize
      else
        st := si.context.{$ifdef win64}rsp{$else}esp{$endif};
      {$ifdef win64}
        SetString(ps, PAnsiChar(si.preparedStackPtr), si.preparedStackLen);
      {$else}
        ps := PrepareStackTrace(si.context.ebp, st, si.context.esp, @si.context, nil, true);
      {$endif}
      result := StackTrace(false, false, false, nil, @si.context, si.exceptAddr, true, false, si.context.{$ifdef win64}rsp{$else}esp{$endif}, st, nil, nil, nil, nil, nil, si.context.{$ifdef win64}rbp{$else}ebp{$endif}, false, false, ps);
    end else
      result := '';
  end;
{$endif}

procedure SetLastException(exceptObject: TObject; exceptAddr: pointer; exceptRecord: PExceptionRecord; var context: TContext);
{$ifdef d2009}
  var stackInfo : ^TExceptionStackInfo;
{$endif}
{ $ifndef d2009}
  var inner : PInnerException;
{ $endif}
{$ifdef win64}
  var as1 : AnsiString;
{$endif}
begin
  if IgnoreException then
    exit;
  { $ifndef d2009}
    if (LastExceptObject <> nil) and (LastExceptObject <> exceptObject) and IsValidObject(LastExceptObject) then begin
      inner := pointer(LocalAlloc(LPTR, sizeOf(TInnerException)));
      inner.ExceptClass := GetExceptClass_(LastExceptObject);
      inner.ExceptMessage := GetExceptMessage_(LastExceptObject);
      inner.ExtException := IsClass(LastExceptObject, 'EExternal');
      inner.BcbTermination := IsClass(LastExceptObject, 'BcbTermination');
      inner.ExceptAddr := LastExceptAddr;
      inner.Context := LastContext;
      inner.Inner := LastInner;
      LastInner := inner;
    end;
  { $endif}
  if exceptRecord <> nil then
    LastExceptionRecord := exceptRecord^
  else
    ZeroMemory(@LastExceptionRecord, sizeOf(LastExceptionRecord));
  LastExceptObject := exceptObject;
  LastExceptAddr   := exceptAddr;
  LastContext      := context;
  {$ifdef d2009}
    if IsValidException(LastExceptObject) then begin
      IgnoreException := true;
      stackInfo := MadException(LastExceptObject).StackInfo;
      if not stackInfo.initialized then begin
        stackInfo.initialized := true;
        stackInfo.exceptAddr := exceptAddr;
        stackInfo.context := context;
        {$ifdef win64}
          as1 := PrepareStackTrace(0, 0, 0, @context, nil, true);
          if as1 <> '' then begin
            stackInfo.preparedStackLen := Length(as1);
            stackInfo.preparedStackPtr := pointer(LocalAlloc(LPTR, Length(as1)));
            Move(as1[1], stackInfo.preparedStackPtr^, Length(as1));
          end else begin
            stackInfo.preparedStackLen := 0;
            stackInfo.preparedStackPtr := nil;
          end;
        {$endif}
      end;
      IgnoreException := false;
    end;
  {$endif}
end;

{$ifdef win64}

  function DelphiExceptionHandlerNext(ExceptionRecord: PExceptionRecord; EstablisherFrame: NativeUInt; ContextRecord: PContext; DispatcherContext: Pointer) : LongInt;
  asm
    .noframe
    push rbp
    push rbx
    sub rsp, $100
    mov rax, $1234567890abcdef
    jmp rax
  end;

  function DelphiExceptionHandlerCallback(ExceptionRecord: PExceptionRecord; EstablisherFrame: NativeUInt; ContextRecord: PContext; DispatcherContext: Pointer) : LongInt;
  begin
    if ExceptionRecord.ExceptionCode = cDelphiException then
      SetLastException(ExceptionRecord.ExceptObject, ExceptionRecord.ExceptAddr, ExceptionRecord, ContextRecord^);
    result := DelphiExceptionHandlerNext(ExceptionRecord, EstablisherFrame, ContextRecord, DispatcherContext);
  end;

  procedure StoreLastExcept(P: PExceptionRecord; ExceptObject: TObject; Context: PContext);
  begin
    SetLastException(ExceptObject, P.ExceptionAddress, P, Context^);
  end;

  var MyExceptObjProc64_Context : NativeInt = 0;
      PExceptObjProc2 : pointer = nil;
  function MyExceptObjProc64(P: PExceptionRecord) : pointer;
  asm
    .pushnv r12
    .params 4
    mov r12, rcx
    mov rax, PExceptObjProc2
    call [rax]
    mov rcx, r12
    mov r12, rax
    mov r8, [rbp + $30]
    mov rax, [MyExceptObjProc64_Context]
    mov r8, [r8 + rax]
    mov rdx, r12
    call StoreLastExcept
    mov rax, r12
  end;
  var PMyExceptObjProc64 : pointer = @MyExceptObjProc64;

{$else}

  var
    // access to ExceptObjProc at compile time is not possible in a package
    // we have to access it at runtime
    PExceptObjProc : pointer = nil; // @ExceptObjProc;

  function MyExceptObjProc(er: PExceptionRecord; esp: dword) : TObject;
  type TExceptObjProc = function (er: PExceptionRecord) : TObject;
  begin
    if er.ExceptionCode = $406D1388 then begin
      result := EExternalException.Create('');
      EExternalException(result).ExceptionRecord := er;
    end else
      if ExceptObjProc <> nil then
        result := TExceptObjProc(ExceptObjProc)(er)
      else
        result := MadException.Create('Unknown exception.');
    SetLastException(result, er.ExceptionAddress, er, PContext(TPNativeUInt(esp + 4 + $c)^)^);
  end;

  procedure MyExceptObjProc1;
  asm
    mov edx, esp
    jmp MyExceptObjProc
  end;

  procedure MyExceptObjProc2;
  asm
    mov edx, esp
    add edx, 4*4
    jmp MyExceptObjProc
  end;

  var PMyExceptObjProc1  : pointer = @MyExceptObjProc1;
      PMyExceptObjProc2  : pointer = @MyExceptObjProc2;

  procedure SetLastExceptionHelper;
  var exceptRecord : TExceptionRecord;
  begin
    ZeroMemory(@exceptRecord, sizeOf(exceptRecord));
    exceptRecord.ExceptionCode := cDelphiException;
    exceptRecord.ExceptionFlags := 3;
    exceptRecord.ExceptionAddress := pointer(LastContext2.Eip);
    exceptRecord.NumberParameters := 7;
    exceptRecord.ExceptionInformation[0] := NativeUInt(LastExceptAddr2);
    exceptRecord.ExceptionInformation[1] := NativeUInt(LastExceptObject2);
    exceptRecord.ExceptionInformation[2] := LastContext2.Ebx;
    exceptRecord.ExceptionInformation[3] := LastContext2.Esi;
    exceptRecord.ExceptionInformation[4] := LastContext2.Edi;
    exceptRecord.ExceptionInformation[5] := LastContext2.Ebp;
    exceptRecord.ExceptionInformation[6] := LastContext2.Esp;
    SetLastException(LastExceptObject2, LastExceptAddr2, @exceptRecord, LastContext2);
  end;

  // doing "jmp RaiseExceptionProc" crashes, don't ask me why
  // we fix this by this seemingly superfluous RaiseExceptionProc2 construct
  {$ifdef d6}
    var RaiseExceptionProc2 : pointer = nil;
  {$endif}
  procedure MyRaiseExceptProc;
  asm
    push edx
    push ecx
    push eax
    call System.@GetTls
    pop ecx
    mov dword ptr [eax+LastExceptObject2], ecx
    mov dword ptr [eax+LastContext2+176], ecx
    pop ecx
    pop edx
    push ecx
    mov ecx, [esp + 4]
    mov dword ptr [eax+LastExceptAddr2], ecx
    pop ecx
    mov dword ptr [eax+LastContext2+156], edi
    mov dword ptr [eax+LastContext2+160], esi
    mov dword ptr [eax+LastContext2+164], ebx
    mov dword ptr [eax+LastContext2+168], edx
    mov dword ptr [eax+LastContext2+172], ecx
    mov dword ptr [eax+LastContext2+180], ebp
    push ecx
    mov ecx, [esp + 4]
    mov dword ptr [eax+LastContext2+184], ecx
    pop ecx
    mov dword ptr [eax+LastContext2+196], esp
    pushad
    call SetLastExceptionHelper
    popad
    {$ifdef d6}
      jmp RaiseExceptionProc2
    {$else}
      jmp RaiseException
    {$endif}
  end;

  {$ifdef d6}
    var
      PMyRaiseExceptProc : pointer = @MyRaiseExceptProc;
  {$endif}

  type
    // ISAPI specific type
    TExtensionControlBlock = packed record
      size, version, connID, statusCode          : dword;
      logData                                    : array [0..79] of AnsiChar;
      method, queryStr, pathInfo, pathTranslated : PAnsiChar;
      totalBytes, available                      : dword;
      data, contentType                          : pointer;
      GetServerVariable     : pointer;
      WriteClient           : function (connID: dword; buf: pointer; var len: dword; reserved: dword) : bool; stdcall;
      ReadClient            : pointer;
      ServerSupportFunction : function (hConn, request: dword; buf, size, dataType: PAnsiChar) : bool; stdcall;
    end;

  const
    // ISAPI specific constants
    HSE_REQ_SEND_RESPONSE_HEADER    = 3;
    HSE_REQ_DONE_WITH_SESSION       = 4;
    HSE_REQ_SEND_RESPONSE_HEADER_EX = 1016;

  type
    TIsapiRequest = record
      ServerSupportFunctionNext : function (hConn, request: dword; buf, size, dataType: PAnsiChar) : bool; stdcall;
      ResponseHeaderSent        : boolean;
      ECB                       : ^TExtensionControlBlock;
    end;

  var
    IRSection : PRTLCriticalSection = nil;
    IRList    : array of TIsapiRequest;
    IRCount   : integer = 0;

  function RemoveIR(var ecb: TExtensionControlBlock; index: integer) : boolean;
  var b1 : boolean;
      i1 : integer;
  begin
    result := false;
    EnterCriticalSection(IRSection^);
    try
      // let's remove this isapi request from our internal list again
      // has the index stayed the same? that would save us looping = performance
      b1 := (index < IRCount) and (IRList[index].ECB = @ecb);
      if b1 then
        i1 := index
      else
        // no, the index changed, <sigh>, so we need to loop to find the new index
        for i1 := 0 to IRCount - 1 do
          if IRList[i1].ECB = @ecb then begin
            b1 := true;
            break;
          end;
      if b1 then begin
        // we found the isapi request in the internal list
        // now let's store whether somebody already sent the response header
        result := IRList[i1].ResponseHeaderSent;
        // and finally clean up the list
        dec(IRCount);
        IRList[i1] := IRList[IRCount];
        IRList[IRCount].ServerSupportFunctionNext := nil;
        IRList[IRCount].ResponseHeaderSent        := false;
        IRList[IRCount].ECB                       := nil;
      end;
    finally LeaveCriticalSection(IRSection^) end;
    // we don't need the copied ECB, anymore
    Dispose(@ecb);
  end;

  function InterceptServerSupportFunction(hConn, request: dword; buf, size, dataType: PAnsiChar) : bool; stdcall;
  // intercept the ISAPI function "ServerSupportFunction"
  var i1   : integer;
      ecb  : ^TExtensionControlBlock;
      ssfn : function (hConn, request: dword; buf, size, dataType: PAnsiChar) : bool; stdcall;
      c1   : dword;
      s1   : UnicodeString;
  begin
    ecb := nil;
    ssfn := nil;
    EnterCriticalSection(IRSection^);
    try
      // first let's find out which address the original "ServerSupportFunction" has
      // in order to do that we need to loop through the internal list of isapi requests
      for i1 := 0 to IRCount - 1 do
        if IRList[i1].ECB^.connID = hConn then begin
          ecb  := pointer(IRList[i1].ECB);
          ssfn := IRList[i1].ServerSupportFunctionNext;
          break;
        end;
    finally LeaveCriticalSection(IRSection^) end;
    if (ecb <> nil) and (isapiBugReport <> '') then begin
      ssfn(ecb.ConnID, HSE_REQ_SEND_RESPONSE_HEADER, nil, nil,
           'Content-Type: text/html' + #$D#$A + #$D#$A);
      s1 := BugReportHtml(isapiBugReport, MESettings(isapiExceptAddr));
      c1 := length(s1);
      isapiBugReport := '';
      isapiExceptAddr := nil;
      ecb.WriteClient(ecb.ConnID, PAnsiChar(AnsiString(s1)), c1, 0);
    end;
    // now call the original "ServerSupportFunction" (if we found the address)
    result := (@ssfn <> nil) and ssfn(hConn, request, buf, size, dataType);
    if result and
       (request = HSE_REQ_SEND_RESPONSE_HEADER   ) or
       (request = HSE_REQ_SEND_RESPONSE_HEADER_EX) then begin
      // we don't want to send the response header twice
      // so if somebody already called it, we won't do it again later...
      EnterCriticalSection(IRSection^);
      try
        if (i1 < IRCount) and (IRList[i1].ECB^.connID = hConn) then
          // has the index of our isapi request in the internal list stayed the same?
          // most of the time this will be true, so we save the looping
          IRList[i1].ResponseHeaderSent := true
        else
          // the index has changed, must be because of multiple threads
          // well, no problem, we can deal with that, but it costs a bit of performance
          for i1 := 0 to IRCount - 1 do
            if IRList[i1].ECB^.connID = hConn then begin
              IRList[i1].ResponseHeaderSent := true;
              break;
            end;
      finally LeaveCriticalSection(IRSection^) end;
    end;
    if (ecb <> nil) and (request = HSE_REQ_DONE_WITH_SESSION) then
      RemoveIR(ecb^, i1);
  end;

  function InterceptHttpExtensionProc(var ecb: TExtensionControlBlock) : dword; stdcall;
  // intercept exported HttpExtensionProc (for ISAPI dlls)
  const HSE_STATUS_PENDING = 3;
        HSE_STATUS_ERROR   = 4;
  var c1   : dword;
      size : NativeUInt;
      ecb2 : ^TExtensionControlBlock;
      i1   : integer;
      b1   : boolean;
      s1   : UnicodeString;
      exceptObject  : TObject;
      exceptAddr    : pointer;
      preparedStack : AnsiString;
      context       : PContext;
  begin
    // we want to intercept all calls to the "ServerSupportFunction"
    // so we copy the ECB and store our hook function into the copied instance
    New(ecb2);
    ecb2^ := ecb;
    ecb2^.ServerSupportFunction := InterceptServerSupportFunction;
    EnterCriticalSection(IRSection^);
    try
      // now we store this isapi request into our internal list
      if IRCount = Length(IRList) then
        if IRCount = 0 then
             SetLength(IRList, 64)
        else SetLength(IRList, IRCount * 2);
      i1 := IRCount;
      inc(IRCount);
      IRList[i1].ServerSupportFunctionNext := ecb.ServerSupportFunction;
      IRList[i1].ResponseHeaderSent        := false;
      IRList[i1].ECB                       := pointer(ecb2);
    finally LeaveCriticalSection(IRSection^) end;
    // now we call the original HttpExtensionProc function
    isapiBugReport  := '';
    isapiExceptAddr := nil;
    exceptAddr      := nil;
    exceptObject    := nil;
    preparedStack   := '';
    context         := nil;
    s1 := '';
    try
      result := HttpExtensionProcNext(ecb2);
      s1 := isapiBugReport;
      exceptAddr := isapiExceptAddr;
    except
      result := HSE_STATUS_ERROR;
      CheckExceptParams(exceptObject, exceptAddr, preparedStack, context);
      CheckExceptAddr(exceptObject, exceptAddr);
      HandleException(etNormal, exceptObject, exceptAddr, true, Esp, Ebp, context, esHttpExtension, nil, 0, @s1);
    end;
    isapiBugReport := '';
    isapiExceptAddr := nil;
    if result <> HSE_STATUS_PENDING then begin
      ReadProcessMemory(GetCurrentProcess, ecb2, @ecb, sizeOf(ecb), size);
      b1 := RemoveIR(ecb2^, i1);
    end else
      b1 := false;
    if (result = HSE_STATUS_ERROR) and (s1 <> '') then begin
      if not b1 then
        // we send the response header only if it wasn't sent yet
        ecb.ServerSupportFunction(ecb.ConnID, HSE_REQ_SEND_RESPONSE_HEADER, nil, nil,
                                  'Content-Type: text/html' + #$D#$A + #$D#$A);
      s1 := BugReportHtml(s1, MESettings(exceptAddr));
      c1 := length(s1);
      ecb.WriteClient(ecb.ConnID, PAnsiChar(AnsiString(s1)), c1, 0);
    end;
  end;

{$endif}

function Esp : NativeUInt;
// return the current esp value (stack bottom)
asm
  {$ifdef win64}
    .noframe
    mov rax, rsp
    sub rax, 4
  {$else}
    mov eax, esp
    sub eax, 4
  {$endif}
end;

function Ebp : NativeUInt;
// return the current ebp value (stack frame chain pointer)
asm
  {$ifdef win64}
    .noframe
    mov rax, rbp
  {$else}
    mov eax, ebp
  {$endif}
end;

// intercept SysUtils.ShowException
procedure InterceptSShowExcept(exceptObject: TObject; exceptAddr: pointer);
begin
  {$ifdef log}log('InterceptSShowExcept');{$endif}
  HandleException(etNormal, exceptObject, exceptAddr, true, Esp, Ebp, nil, esSysUtilsShowException);
end;

// intercept Application.ShowException
procedure InterceptAShowExcept(self: TObject; E: MadException);
begin
  {$ifdef log}log('InterceptAShowExcept');{$endif}
  HandleException(etNormal, E, nil, true, Esp, Ebp, nil, esApplicationShowException);
end;

// intercept Application.HandleException
procedure InterceptAHandleExcept(self, Sender: TObject);
begin
  {$ifdef log}log('InterceptAHandleExcept');{$endif}
  if GetCapture <> 0 then
    SendMessageA(GetCapture, WM_CANCELMODE, 0, 0);
  HandleException(etNormal, nil, nil, true, Esp, Ebp, nil, esApplicationHandleException, Sender);
end;

// intercept TCGIApplication.CGIHandleException
procedure InterceptCGIHandleException(self, Sender: TObject);
begin
  {$ifdef log}log('InterceptCGIHandleException');{$endif}
  HandleException(etNormal, nil, nil, true, Esp, Ebp, nil, esCGI, Sender);
end;

// intercept TISAPIApplication.ISAPIHandleException
procedure InterceptISAPIHandleException(self, Sender: TObject);
var exceptObject  : TObject;
    exceptAddr    : pointer;
    preparedStack : AnsiString;
    context       : PContext;
begin
  {$ifdef log}log('InterceptISAPIHandleException');{$endif}
  exceptObject  := nil;
  exceptAddr    := nil;
  preparedStack := '';
  context       := nil;
  CheckExceptParams(exceptObject, exceptAddr, preparedStack, context);
  CheckExceptAddr(exceptObject, exceptAddr);
  HandleException(etNormal, exceptObject, exceptAddr, true, Esp, Ebp, context, esISAPI, Sender, 0, @isapiBugReport);
  isapiExceptAddr := exceptAddr;
end;

{$ifdef d6}
  // intercept TThread.Synchronize's exception catching
  function InterceptSynchronize : TObject;
  begin
    if (exceptObject = nil) or (not IsClass(exceptObject, 'EAbort')) then begin
      HandleException(etNormal, nil, nil, true, Esp, Ebp, nil, esTThreadSynchronize);
      result := nil;
    end else
      result := AcquireExceptionObject;
  end;

  // intercept runtime errors in D6
  procedure InterceptWriteErrorMessage;
  var exc : MadException;
  begin
    {$ifdef log}log('InterceptWriteErrorMessage');{$endif}
    if System_runErrMsg <> nil then
         exc := MadException.Create(string(AnsiString(PAnsiChar(System_runErrMsg))))
    else exc := MadException.Create('Runtime error');
    HandleException(etNormal, exc, ErrorAddr, false, Esp, Ebp, nil, esRuntimeError);
    exc.Free;
  end;
{$else}
  // intercept runtime errors in D4-D5, part I
  procedure InterceptHalt0WriteLn(dummy: integer; error: PAnsiChar);
  var exc : MadException;
  begin
    {$ifdef log}log('InterceptHalt0WriteLn, error: "' + error + '", ErrorAddr: ' + IntToHexExA(NativeUInt(ErrorAddr)));{$endif}
    exc := MadException.Create(error);
    HandleException(etNormal, exc, ErrorAddr, false, Esp, Ebp, nil, esRuntimeError);
    exc.Free;
  end;

  // intercept runtime errors in D4-D5, part II
  function InterceptHalt0MessageBox(dummy1: dword; error, dummy2: PAnsiChar; dummy3: dword) : integer; stdcall;
  var exc : MadException;
  begin
    {$ifdef log}log('InterceptHalt0MessageBox, error: "' + error + '", ErrorAddr: ' + IntToHexExA(NativeUInt(ErrorAddr)));{$endif}
    result := 0;
    exc := MadException.Create(error);
    HandleException(etNormal, exc, ErrorAddr, false, Esp, Ebp, nil, esRuntimeError);
    exc.Free;
  end;
{$endif}

procedure InterceptInitializePackage(module: HMODULE; dummy: pointer);
// support for 2nd parameter added
begin
  {$ifdef log}log('InterceptInitializePackage, module: ' + IntToHexExA(module));{$endif}
  try
    SysUtils_InitializePackage(module, dummy);
  except HandleException(etNormal, nil, nil, true, Esp, Ebp, nil, esInitializePackage, nil, module) end;
end;

{$ifdef win64}

  procedure InterceptFinalizeUnits;
  begin
    try
      System_FinalizeUnits;
    except
      HandleException(etNormal, nil, nil, false, 0, 0, nil, esRuntimeError);
    end;
  end;

  //var FinalizeUnitsCount : integer = 0;
  procedure InterceptHalt0FinalizeUnits;
  begin
    //inc(FinalizeUnitsCount);
    //if (not IsLibrary) or (FinalizeUnitsCount > 1) then
    //  AmInModuleFinal := true;
    InterceptFinalizeUnits;
  end;

  procedure InitUnitsCrash;
  begin
    InitCrash := true;
    HandleException(etNormal, nil, nil, false, 0, 0, nil, esRuntimeError);
  end;

  procedure FinalizeUnitsCrash;
  begin
    HandleException(etNormal, nil, nil, false, 0, 0, nil, esRuntimeError);
  end;

  procedure InterceptUnhandledException;
  begin
    HandleException(etNormal, nil, nil, GetCurrentThreadId <> ProcessMainThreadId, 0, 0, nil, esRuntimeError);
    ExitThread(0);
  end;

  // intercept "System._DoneExcept"'s call to exceptObject.Free
  procedure InterceptFreeExceptObject(exceptObject: TObject);
  begin
    {$ifdef log}log('HandleHiddenException');{$endif}
    if (GetCurrentThreadId <> HandleExceptionTid) and
       ((HiddenHandlers <> nil) or (HiddenHandlersOO <> nil)) and
       (exceptObject <> nil) and IsValidObject(exceptObject) and (MadException(exceptObject).Message <> #0) then
      HandleException(etHidden, exceptObject, System.ExceptAddr, true, 0, 0, nil, esHidden);
    ClearLastException;
    exceptObject.Free;
  end;

{$else}

  // intercept finalization of units, if an error occurred during initialiation
  procedure InterceptFinalizeUnits;

    function RealStuff : boolean;

      procedure Log1;
      begin
        {$ifdef win64}
          {$ifdef log}log('InterceptFinalizeUnits, ExceptObject: ' + IntToHexExA(NativeUInt(System.ExceptObject)));{$endif}
        {$else}
          {$ifdef log}log('InterceptFinalizeUnits, RaiseList: ' + IntToHexExA(NativeUInt(RaiseList)));{$endif}
        {$endif}
      end;

    begin
      // we have to be careful with allocations in this function
      // because after System_FinalizeUnits the allocator doesn't work anymore
      // so if Delphi tries to free some of our local strings variables at the end
      // of this function, this will result in a crash
      // so we have to do everything which can result in allocations in local funcs
      Log1;
      result := (GetCurrentThreadId <> MainThreadId) or ({$ifdef win64}System.ExceptObject{$else}RaiseList{$endif} = nil);
    end;

  asm
    // System.Halt0 calls FinalizeUnits even for DLL_THREAD_DETACH events
    // the TLS is already freed at that moment, so accessing "RaiseList" may AV
    // using try..except may not work at this time, either
    // so we're using a low level asm try..except block

    // first: set up the exception handler
    lea eax, @except
    push eax
    mov eax, fs:[0]
    push eax
    mov fs:[0], esp

    // now do the real work
    call RealStuff

    // if we reach this, there was no exception
    jmp @cleanup

   @except:
    // ouch, RaiseList evidently crashed
    // let's simply ignore the exception and continue at @failure
    mov eax, [esp+$c]
    lea ecx, @failure
    mov [eax+$b8], ecx
    mov ecx, [esp+$8]
    mov [eax+$c4], ecx
    mov eax, 0
    ret

   @failure:
    // there was an exception, so we will call System_FinalizeUnits later
    mov eax, 1

   @cleanup:
    // final cleanup: remove the exception handler again
    mov ecx, [esp]
    mov fs:[0], ecx
    add esp, 8

    // if eax then System_FinalizeUnits;
    cmp eax, 0
    jz @quit
    call System_FinalizeUnits

   @quit:
  end;

  //var FinalizeUnitsCount : integer = 0;
  procedure InterceptHalt0FinalizeUnits;
  begin
    //inc(FinalizeUnitsCount);
    //if (not IsLibrary) or (FinalizeUnitsCount > 1) then
    //  AmInModuleFinal := true;
    InterceptFinalizeUnits;
  end;

  procedure InitUnitsCrash;
  begin
    InitCrash := true;
    InterceptFinalizeUnits;
  end;

  procedure FinalizeUnitsCrash;
  begin
    InterceptFinalizeUnits;
  end;

  // intercept the using of ExceptProc
  procedure InterceptExceptProc(exceptObject: TObject; exceptRecord: PExceptionRecord; esp: dword);
  var exceptAddr : pointer;
  begin
    {$ifdef log}log('InterceptExceptProc, exceptObject: ' + IntToHexExA(NativeUInt(exceptObject)));{$endif}
    if exceptRecord.ExceptionCode = cDelphiException then
      exceptAddr := exceptRecord.ExceptAddr
    else
      exceptAddr := exceptRecord.ExceptionAddress;
    // these kind of exception can normally not be continued
    // however, if they occur inside of a thread, we can kill only that thread
    SetLastException(exceptObject, exceptAddr, exceptRecord, PContext(TPPointer(esp + $c)^)^);
    HandleException(etNormal, exceptObject, exceptAddr, GetCurrentThreadId <> ProcessMainThreadId, esp, 0, TPPointer(esp + $c)^, esExceptProc);
    // evidently the exception occurred inside of a thread and
    // the program shall continue to run, so we kill the current thread
    SetThreadInfo(GetCurrentThreadId, 0, '', '', nil, 0);
    ExitThread(0);
  end;

  // get full exception descriptions even without SysUtils
  procedure MapToRunError(P: PExceptionRecord); stdcall;

    function CreateAVStr : AnsiString;

      procedure Replace1Str(sub, str: AnsiString);
      var i1 : integer;
      begin
        i1 := PosStrA(sub, result);
        Delete(result, i1, 2);
        Insert(str, result, i1);
      end;

    var mi    : TMemoryBasicInformation;
        arrCh : array [0..MAX_PATH] of AnsiChar;
    begin
      with P^ do begin
        VirtualQuery(ExceptionAddress, mi, sizeOf(mi));
        if (mi.State = MEM_COMMIT) and (mi.Protect <> PAGE_NOACCESS) and (GetModuleFileNameA(HMODULE(mi.AllocationBase), arrCh, MAX_PATH) <> 0) then begin
          result := AnsiString(SModuleAccessViolation);
          Replace1Str('%s', AnsiString(ExtractFileNameW(UnicodeString(AnsiString(arrCh)))));
        end else
          {$ifdef d7}
            result := 'Access Violation';
          {$else}
            result := SAccessViolation;
          {$endif}
        Replace1Str('%p', IntToHexExA(NativeUInt(ExceptionAddress)));
        if ExceptionInformation[0] = 0 then
             Replace1Str('%s', AnsiString( SReadAccess))
        else Replace1Str('%s', AnsiString(SWriteAccess));
        Replace1Str('%p', IntToHexExA(ExceptionInformation[1]));
      end;
    end;

  var s1   : AnsiString;
      exc  : MadException;
      ebp_ : NativeUInt;
  begin
    asm
      mov ebp_, ebp
    end;
    case P.ExceptionCode of
      $C0000094                       : s1 := AnsiString(SDivByZero);
      $C000008C                       : s1 := AnsiString(SRangeError);
      $C0000095                       : s1 := AnsiString(SIntOverflow);
      $C000008F, $C0000090, $C0000092 : s1 := AnsiString(SInvalidOp);
      $C000008E                       : s1 := AnsiString(SZeroDivide);
      $C0000091                       : s1 := AnsiString(SOverflow);
      $C0000093, $C000008D            : s1 := AnsiString(SUnderflow);
      $C0000005                       : s1 := CreateAVStr;
      $C0000096                       : s1 := AnsiString(SPrivilege);
      $C000013A                       : s1 := AnsiString(SControlC);
      $C00000FD                       : s1 := AnsiString(SStackOverflow);
      else                              s1 := AnsiString(SExternalException);
    end;
    exc := MadException.Create(string(s1));
    SetLastException(exc, P.ExceptionAddress, P, PContext(ebp_ + 4 + $c)^);
    HandleException(etNormal, exc, P.ExceptionAddress, false, 0, 0, TPPointer(ebp_ + 4 + $c)^, esSystemExceptionHandler);
    exc.Free;
  end;

//  {$ifndef d6}
    // needed by our InterceptExceptionHandler
    procedure RtlUnwind; stdcall; external kernel32 name 'RtlUnwind';
//  {$endif}

  // intercept Delphi's main exception handling procedure
  procedure InterceptExceptionHandler;
  asm
          {$ifdef log}
            MOV     EAX, 0
            CALL    log
          {$endif}

          MOV     EAX,[ESP+4]

          TEST    [EAX].TExceptionRecord.ExceptionFlags,6
          JNE     @@exit

          MOV     EAX,[ESP+4]
          CLD
          CALL    _FpuInit
          MOV     EDX,[ESP+8]

          PUSH    0
          PUSH    EAX
          PUSH    offset @@returnAddress
          PUSH    EDX
//          {$ifdef d6}
//            CALL    RtlUnwindProc
//          {$else}
            CALL    RtlUnwind
//          {$endif}

  @@returnAddress:
          MOV     EBX,[ESP+4]
          CMP     [EBX].TExceptionRecord.ExceptionCode,cDelphiException
          MOV     EDX,EBX       //.TExceptionRecord address
          MOV     EAX,[EBX+$18] //.TExceptionRecord.ExceptObject
          JE      @@DelphiException2

          MOV     EDX,PExceptObjProc
          MOV     EDX,[EDX]
          TEST    EDX,EDX
          JE      MapToRunError
          MOV     EAX,EBX
          CALL    EDX
          TEST    EAX,EAX
          JE      MapToRunError
          MOV     EDX,EBX       //.TExceptionRecord address

  @@DelphiException2:
          MOV     ECX,ESP
          CALL    InterceptExceptProc

  @@exit:
          XOR     EAX,EAX
  end;

  procedure InterceptHandleAutoException;
  asm
          { ->    [ESP+ 4] excPtr: PExceptionRecord       }
          {       [ESP+ 8] errPtr: PExcFrame              }
          {       [ESP+12] ctxPtr: Pointer                }
          {       [ESP+16] dspPtr: Pointer                }
          { <-    EAX return value - always one           }

          MOV     EAX,[ESP+4]
          TEST    [EAX].TExceptionRecord.ExceptionFlags,6
          JNE     @@exit

          CLD
          CALL    _FpuInit

          OR      [EAX].TExceptionRecord.ExceptionFlags,2

          PUSH    ESI
          PUSH    EDI
          PUSH    EBP

          MOV     EDX,[ESP+8+3*4]

          PUSH    0
          PUSH    EAX
          PUSH    offset @@returnAddress
          PUSH    EDX
//          {$ifdef d6}
//            CALL    RtlUnwindProc
//          {$else}
            CALL    RtlUnwind
//          {$endif}

  @@returnAddress:
          POP     EBP
          POP     EDI
          POP     ESI
          MOV     EAX,[ESP+4]
          MOV     EBX,8000FFFFH
          CMP     [EAX].TExceptionRecord.ExceptionCode,cDelphiException
          JE      @@DelphiException

          MOV     EDX,PExceptObjProc
          MOV     EDX,[EDX]
          TEST    EDX,EDX
          JE      MapToRunError
          MOV     EAX,[ESP+4]
          CALL    EDX
          TEST    EAX,EAX
          JE      MapToRunError
          MOV     EDX,EAX
          MOV     EAX,[ESP+4]
          MOV     [EAX+$18],EDX
          MOV     EDX,[EAX].TExceptionRecord.ExceptionAddress
          MOV     [EAX+$14],EDX

  @@DelphiException:
          MOV     EDX,[EAX+$18] //.TExceptionRecord.ExceptObject
          MOV     ECX,[EAX+$14] //.TExceptionRecord.ExceptAddr
          MOV     EAX,[ESP+8]
          MOV     EAX,[EAX+$0c] //.TExcFrame.SelfOfMethod
          TEST    EAX,EAX
          JZ      @@freeException
          MOV     EBX,[EAX]
          CALL    [EBX].vmtSafeCallException.Pointer
          MOV     EBX,EAX
  @@freeException:
          MOV     EAX,[ESP+4]
          MOV     EAX,[EAX+$18] //.TExceptionRecord.ExceptObject
          CALL    TObject.Free
  @@done:
          XOR     EAX,EAX
          MOV     ESP,[ESP+8]
          POP     ECX
          MOV     FS:[EAX],ECX
          POP     EDX
          POP     EBP
          ADD     EDX,5
          POP     ECX
          JMP     EDX
  @@exit:
          MOV     EAX,1
  end;

  procedure HandleHiddenException(exceptObject: TObject; RaiseList: pointer);
  var ea : pointer;
  begin
    {$ifdef log}log('HandleHiddenException');{$endif}
    if exceptObject <> nil then begin
      try
        if (exceptObject.ClassName = 'EExternalException') and (EExternalException(exceptObject).ExceptionRecord <> nil) then
          with EExternalException(exceptObject).ExceptionRecord^, TThreadNameInfo(pointer(@ExceptionInformation)^) do
            if (ExceptionCode = $406D1388) and (FType = $1000) and (FFlags = 0) then begin
              if FThreadId = $ffffffff then
                   SetThreadInfo(GetCurrentThreadId, 0, UnicodeString(DecodeUtf8(FName)), '', nil, 0)
              else SetThreadInfo(FThreadId,          0, UnicodeString(DecodeUtf8(FName)), '', nil, 0);
              ClearLastException;
              exit;
            end;
      except end;
      if (GetCurrentThreadId <> HandleExceptionTid) and
         ((HiddenHandlers <> nil) or (HiddenHandlersOO <> nil)) and (RaiseList <> nil) and
         (MadException(exceptObject).Message <> #0) and
         IsValidObject(exceptObject) then begin
        ea := nil;
        TryRead(@TRaiseFrame(RaiseList^).ExceptAddr, @ea, sizeOf(pointer));
        HandleException(etHidden, exceptObject, ea, true, Esp, Ebp, nil, esHidden);
      end;
    end;
    ClearLastException;
  end;

  // intercept "System._DoneExcept"'s call to exceptObject.Free
  procedure InterceptFreeExceptObject;
  asm
    pushad
    pushfd
    call HandleHiddenException
    popfd
    popad
    call TObject.Free
  end;

{$endif}

procedure InterceptClassDestroy(Self: TObject);
begin
  if LastExceptObject = Self then
    ClearLastException;
  Self.FreeInstance;
end;

// ***************************************************************
// general API hooking stuff

function PatchAPI(const dll, api: AnsiString; org: pointer; var next: pointer; callback: pointer; forceAllModules: boolean = false) : boolean;
var p1 : pointer;
    c1 : dword;
begin
  if next = nil then begin
    next := GetImageProcAddress(GetModuleHandleA(PAnsiChar(dll)), api);
    if (org <> nil) and (TPWord(org)^ = $25ff) then
      p1 := TPPointer({$ifdef win64} NativeInt(org) + 6 + {$endif} TPInteger(NativeUInt(org) + 2)^)^
    else
      p1 := nil;
    // only the application module may hook all modules
    // dlls/packages may not, because they might come and go
    // however, the madExcept bpl may hook all modules, too
    if forceAllModules or (HInstance = GetModuleHandle(nil)) or AmMeBpl then
         PatchImportTables(GetModuleList, next, callback)
    else PatchImportTable (HInstance,     next, callback);
    result := (p1 <> nil) and (p1 = TPPointer({$ifdef win64} NativeInt(org) + 6 + {$endif} TPInteger(NativeUInt(org) + 2)^)^);
    if result then begin
      // the import table patching didn't change our own API import
      // this can happen with exe compressors/protectors
      // so we patch our own API import, additionally
      p1 := TPPointer({$ifdef win64} NativeInt(org) + 6 + {$endif} TPInteger(NativeUInt(org) + 2)^);
      if VirtualProtect(p1, sizeOf(pointer), PAGE_EXECUTE_READWRITE, @c1) then begin
        pointer(p1^) := callback;
        VirtualProtect(p1, sizeOf(pointer), c1, @c1);
      end;
    end;
  end else
    result := false;
end;

procedure UnpatchAPI(org, next, callback: pointer; forceAllModules: boolean = false);
var p1 : pointer;
    c1 : dword;
begin
  if next <> nil then begin
    if (org <> nil) and (TPWord(org)^ = $25ff) then
      p1 := TPPointer({$ifdef win64} NativeInt(org) + 6 + {$endif} TPInteger(NativeUInt(org) + 2)^)^
    else
      p1 := nil;
    if forceAllModules or (HInstance = GetModuleHandle(nil)) or AmMeBpl then
         PatchImportTables(GetModuleList, callback, next)
    else PatchImportTable (HInstance,     callback, next);
    if (p1 <> nil) and (p1 = TPPointer({$ifdef win64} NativeInt(org) + 6 + {$endif} TPInteger(NativeUInt(org) + 2)^)^) then begin
      p1 := TPPointer({$ifdef win64} NativeInt(org) + 6 + {$endif} TPInteger(NativeUInt(org) + 2)^);
      if VirtualProtect(p1, sizeOf(pointer), PAGE_EXECUTE_READWRITE, @c1) then begin
        pointer(p1^) := next;
        VirtualProtect(p1, sizeOf(pointer), c1, @c1);
      end;
    end;
  end;
end;

// ***************************************************************
// intercepting of CreateThread & TThread

type
  // needed to transport parameters to our ThreadExceptFrame
  TThreadInfo = record
    threadProc : pointer;
    param      : pointer;
  end;
  TPThreadInfo = ^TThreadInfo;

  // needed to intercept TThread.Execute
  TThreadInterceptor = packed record
    {$ifdef win64}
      movRdx  : word;     // $48 $ba
      execute : pointer;
      movRax  : word;     // $48 $b8
      frame   : pointer;
      jmp     : dword;    // $48 $ff $e0
    {$else}
      movEdx  : byte;     // $ba
      execute : pointer;
      movEcx  : byte;     // $b9
      frame   : pointer;
      jmp     : word;     // $ff d1
    {$endif}
  end;
  TPThreadInterceptor = ^TThreadInterceptor;

{$ifndef win64}
  function CallThreadProcSafe(threadProc, param: pointer) : dword; stdcall;
  // protect the stack, just in case the thread function is incorrect
  asm
    push ebx
    mov ebx, esp
    mov eax, [ebp+$c]
    push eax
    mov eax, [ebp+$8]
    call eax
    // if everything is alright, we should have "esp = ebp" here
    cmp ebx, esp
    jz @done

    // something is wrong with either esp or ebp !!
    ja @ebxBigger

    // ebx < esp
    // e.g. stdcall thread function with more than 1 parameters
    push eax
    mov eax, ebx
    mov ebx, esp
    add ebx, 4
    sub ebx, eax
    pop eax
    cmp ebx, 12    // we accept ebx only if "esp - ebx <= 12" and
    ja @done
    test ebx, 3    // we accept ebx only if "ebx and $3 = 0"
    jnz @done
    sub esp, ebx
    jmp @done

    // ebx > esp
    // e.g. delphi thread function, "stdcall" forgotten
   @ebxBigger:
    sub ebx, esp
    cmp ebx, 4     // we accept ebx only if "ebx - esp = 4"
    jnz @done
    add esp, ebx

   @done:
    pop ebx
  end;
{$endif}

function ThreadExceptFrame(ti: TPThreadInfo) : dword; stdcall;
// our frame around each and every new thread
type TThreadProc = function (param: pointer) : dword; stdcall;
var threadProc : pointer;
    param      : pointer;
begin
  try
    threadProc := ti^.threadProc;
    param      := ti^.param;
    Dispose(ti);
    try
      {$ifdef win64}
        result := TThreadProc(threadProc)(param);
      {$else}
        result := CallThreadProcSafe(threadProc, param);
      {$endif}
    except
      result := dword(-1);
      if MadExceptPause >= 0 then
        raise;
      HandleException(etNormal, nil, nil, true, Esp, Ebp, nil, esThreadFrame);
    end;
  finally SetThreadInfo(GetCurrentThreadId, 0, '', '', nil, 0) end;
end;

procedure HookedTThreadExecute(self, execute: pointer);
// intercept TThread.Execute
type TThreadExecute = procedure (self: pointer);
begin
  try
    try
      TThreadExecute(execute)(self);
    except
      if MadExceptPause >= 0 then
        raise;
      HandleException(etNormal, nil, nil, true, Esp, Ebp, nil, esTThreadExecute, self);
    end;
  finally SetThreadInfo(GetCurrentThreadId, 0, '', '', nil, 0) end;
end;

var
  Armadillo : boolean = false;
  BeginThread_Begin : NativeUInt = 0;
  BeginThread_End   : NativeUInt = 0;
procedure HandleCreateThreadHook(ebpFrameSkip: integer; threadProc, param: pointer;
                                 var ti: TPThreadInfo; var class_: UnicodeString; var threadCreator: pointer);
// handle CreateThread hook events
var tti        : ^TThreadInterceptor;
    creator    : TPAPointer;
    mutex      : THandle;
    p1         : pointer;
    sa         : TSecurityAttributes;
    sd         : TSecurityDescriptor;
    methodIdx  : integer;
    newObj     : boolean;
    classA     : AnsiString;
    {$ifndef win64}
      i1         : integer;
      ci         : TCodeInfo;
    {$endif}
begin
  {$ifdef win64}
    creator := nil;
  {$else}
    asm
      mov creator, ebp
    end;
  {$endif}
  try
    {$ifndef win64}
      for i1 := 1 to ebpFrameSkip do
        creator := creator^[0];
      if Armadillo then
        try
          if TPAPointer(creator^[0])^[1] <> nil then
            creator := creator^[0];
        except end;
      if (NativeUInt(creator^[1]) > BeginThread_Begin) and (NativeUInt(creator^[1]) <= BeginThread_End) then
        creator := creator^[0];
    {$endif}
    class_ := '';
    if (param <> nil) and 
       TryRead(@TPThreadInfo(param)^.param, @p1, sizeOf(p1)) and
       IsValidObjectEx(TObject(p1), classA, newObj, 'TThread', true) then begin
      // we have a TThread here!
      // first we ask the class name of the TThread
      class_ := UnicodeString(classA);
      {$ifndef win64}
        // the creator would now fire in TThread.Create, let's go up one level:
        creator := creator^[0];
      {$endif}
      {$ifdef win64}
        methodIdx := 2;
      {$else}
        // In XE2 and newer the Execute method is at index 2. Older versions had
        // it at index 1. In addition to this difference objects have a different
        // layout since Delphi 2009. So we need to figure out which index to use.
        {$ifdef xe2}
          if newObj and (TPAPointer(TPPointer(TPThreadInfo(param)^.param)^)^[2] <> nil) then
            // We're in XE2 (or newer) and the TThread has the new object type.
            // So the Execute method index is likely 2, and it looks to be valid.
            // There's a very small chance that method index 1 is really the
            // correct one, but that should be a rare case indeed.
            methodIdx := 2
          else
            // We're in XE2, but either the object is from pre-D2009, or the
            // method index 2 is "nil". In either case method index 1 must be
            // correct.
            methodIdx := 1;
        {$else}
          {$ifndef d2009}
            if newObj and (TPAPointer(TPPointer(TPThreadInfo(param)^.param)^)^[2] <> nil) then
              // We're in an old Delphi version, but the TThread object has the
              // new type. So we can only guess whether the right method index
              // is 1 or 2. It seems 2 could be valid, so we use that.
              methodIdx := 2
            else
              // We're in an old Delphi version, and either the object is from
              // pre-D2009, or the method index 2 is "nil". In either case method
              // index 1 must be correct.
              methodIdx := 1;
          {$else}
            // We're somewhere in between D2009 and XE. The correct method index
            // is likely 1, although we don't know for sure...
            methodIdx := 1;
          {$endif}
        {$endif}
        ci := ParseCode(TPPointer(param)^);
        for i1 := 1 to 50 do begin
          if not ci.IsValid then
            break;
          if ci.Call and (dword(ci.This^) and $ffffff = $0452ff) then begin
            // disassembler says that the method index is 1
            methodIdx := 1;
            break;
          end else
            if ci.Call and (dword(ci.This^) and $ffffff = $0852ff) then begin
              // disassembler says that the method index is 1
              methodIdx := 2;
              break;
            end;
          ci := ParseCode(ci.Next);
        end;
      {$endif}
      // did we already hook this TThread class?
      tti := TPAPointer(TPPointer(TPThreadInfo(param)^.param)^)^[methodIdx];
      if (tti <> nil) and (tti^.frame <> @HookedTThreadExecute) then begin
        // it's not hooked, let's enter a mutex to make this thread safe
        InitSecAttr(sa, sd);
        mutex := CreateMutexA(@sa, false, PAnsiChar('HookTThread' + IntToHexExA(GetCurrentProcessId)));
        if mutex <> 0 then
          try
            WaitForSingleObject(mutex, INFINITE);
            try
              // let's check again to avoid double hooking
              if tti^.frame <> @HookedTThreadExecute then begin
                // no, we really didn't hook it yet, so we do it now!
                // we replace the "Execute" function pointer with a bit of asm code
                // which jumps to our "HookedTThreadExecute" interceptor
                tti := VirtualAlloc(nil, sizeOf(tti^), MEM_COMMIT, PAGE_EXECUTE_READWRITE);
                {$ifdef win64}
                  tti^.movRdx := $ba48;
                  tti^.movRax := $b848;
                  tti^.jmp    := $00e0ff48;
                {$else}
                  tti^.movEdx := $ba;
                  tti^.movEcx := $b9;
                  tti^.jmp    := $e1ff;
                {$endif}
                tti^.execute := TPAPointer(TPPointer(TPThreadInfo(param)^.param)^)^[methodIdx];
                tti^.frame := @HookedTThreadExecute;
                p1 := @TPAPointer(TPPointer(TPThreadInfo(param)^.param)^)^[methodIdx];
                PatchPtr(p1, tti, tti);
                FlushInstructionCache(GetCurrentProcess, nil, 0);
              end;
            finally ReleaseMutex(mutex) end;
          finally CloseHandle(mutex) end;
      end;
    end;
  except end;
  {$ifdef win64}
    threadCreator := nil;
  {$else}
    threadCreator := creator^[1];
  {$endif}
  New(ti);
  ti^.threadProc := threadProc;
  ti^.param      := param;
  SetLastError(0);
end;

{$W+}

var NextCreateThread : function (threadAttr, stackSize, threadProc, param, creationFlags, threadId: pointer) : THandle stdcall = nil;
function HookedCreateThread(threadAttr, stackSize, threadProc, param, creationFlags, threadId: pointer) : THandle; stdcall;
// intercept CreateThread calls hooked through IAT patching
var ti            : TPThreadInfo;
    threadCreator : pointer;
    class_        : UnicodeString;
    tid           : dword;
begin
  HandleCreateThreadHook(1, threadProc, param, ti, class_, threadCreator);
  result := NextCreateThread(threadAttr, stackSize, @ThreadExceptFrame, ti, creationFlags, @tid);
  if threadId <> nil then
    dword(threadId^) := tid;
  if result <> 0 then
    SetThreadInfo(tid, result, '', class_, threadCreator, GetCurrentThreadId);
  {$ifdef log}log('Hook new thread id (1) ' + IntToHexExA(tid));{$endif}
end;

var CreateRemoteThreadNext : function (process: THandle; threadAttr: pointer; stackSize: dword; threadProc, param: pointer; creationFlags: dword; var threadId: dword) : THandle; stdcall;
function HookedCreateRemoteThread(process: THandle; threadAttr: pointer; stackSize: dword; threadProc, param: pointer; creationFlags: dword; var threadId: dword) : THandle; stdcall;
// intercept CreateThread calls hooked through CreateThread code manipulation
var ti            : TPThreadInfo;
    threadCreator : pointer;
    class_        : UnicodeString;
    tid           : dword;
begin
  HandleCreateThreadHook(2, threadProc, param, ti, class_, threadCreator);
  result := CreateRemoteThreadNext(process, threadAttr, stackSize, @ThreadExceptFrame, ti, creationFlags, tid);
  if @threadId <> nil then
    dword(threadId) := tid;
  if result <> 0 then
    SetThreadInfo(tid, result, '', class_, threadCreator, GetCurrentThreadId);
  {$ifdef log}log('Hook new thread id (2) ' + IntToHexExA(tid));{$endif}
end;

var CreateRemoteThreadExNext : function (process: THandle; threadAttr: pointer; stackSize: dword; threadProc, param: pointer; creationFlags: dword; attribList: pointer; var threadId: dword) : THandle; stdcall;
function HookedCreateRemoteThreadEx(process: THandle; threadAttr: pointer; stackSize: dword; threadProc, param: pointer; creationFlags: dword; attribList: pointer; var threadId: dword) : THandle; stdcall;
var ti            : TPThreadInfo;
    threadCreator : pointer;
    class_        : UnicodeString;
    tid           : dword;
begin
  HandleCreateThreadHook(2, threadProc, param, ti, class_, threadCreator);
  result := CreateRemoteThreadExNext(process, threadAttr, stackSize, @ThreadExceptFrame, ti, creationFlags, attribList, tid);
  if @threadId <> nil then
    dword(threadId) := tid;
  if result <> 0 then
    SetThreadInfo(tid, result, '', class_, threadCreator, GetCurrentThreadId);
  {$ifdef log}log('Hook new thread id (2) ' + IntToHexExA(tid));{$endif}
end;

{$W-}

function UserWorkItemExceptFrame(ti: TPThreadInfo) : dword; stdcall;
// our frame around each and every new user work item
type TThreadProc = function (param: pointer) : dword; stdcall;
var threadProc : pointer;
    param      : pointer;
begin
  try
    threadProc := ti^.threadProc;
    param      := ti^.param;
    Dispose(ti);
    try
      {$ifdef win64}
        result := TThreadProc(threadProc)(param);
      {$else}
        result := CallThreadProcSafe(threadProc, param);
      {$endif}
    except
      result := dword(-1);
      if MadExceptPause >= 0 then
        raise;
      HandleException(etNormal, nil, nil, true, Esp, Ebp, nil, esThreadFrame);
    end;
  finally end;
end;

var NextQueueUserWorkItem : function (threadProc, context: pointer; flags: dword) : bool; stdcall = nil;
function HookedQueueUserWorkItem(threadProc, context: pointer; flags: dword) : bool; stdcall;
// intercept QueueUserWorkItem calls hooked through IAT patching
var ti : TPThreadInfo;
begin
  New(ti);
  ti^.threadProc := threadProc;
  ti^.param      := context;
  result := NextQueueUserWorkItem(@UserWorkItemExceptFrame, ti, flags);
  {$ifdef log}log('Hook queue user work item');{$endif}
end;

function PatchCall2(api, old, new: pointer; out nextHook: pointer; out relPos: TPInteger; out relRestore: integer; out absPos: TPPointer; out absRestore: pointer) : boolean;
// if "api" internally calls "old", we detour this call instruction to "new"
// this is an unusual kind of API hooking, but *very* effective!
var fi : TFunctionInfo;
    i1 : integer;
    c1 : dword;
begin
  result := false;
  relPos := nil;
  absPos := nil;
  relRestore := 0;
  absRestore := nil;
  fi := ParseFunction(api);
  if fi.IsValid then
    for i1 := 0 to high(fi.FarCalls) do
      with fi.FarCalls[i1] do
        if Target = old then begin
          if TPByte(fi.FarCalls[i1].CodeAddr1)^ = $e8 then begin
            if VirtualProtect(PTarget, 4, PAGE_EXECUTE_READWRITE, @c1) then begin
              relPos := PTarget;
              relRestore := relPos^;
              integer(PTarget^) := integer(NativeInt(new) - NativeInt(CodeAddr2));
              VirtualProtect(PTarget, 4, c1, @c1);
              nextHook := Target;
              result := true;
            end;
          end else
            if TPWord(fi.FarCalls[i1].CodeAddr1)^ = $15ff then begin
              if VirtualProtect(PPTarget^, sizeOf(pointer), PAGE_EXECUTE_READWRITE, @c1) then begin
                absPos := PPTarget^;
                absRestore := absPos^;
                pointer(PPTarget^^) := new;
                VirtualProtect(PPTarget^, sizeOf(pointer), c1, @c1);
                nextHook := Target;
                result := true;
              end;
            end;
          break;
        end;
end;

var
  ThreadsHooked                    : boolean = false;
  CreateRemoteThreadHookRelPos     : TPInteger = nil;
  CreateRemoteThreadHookRelRestore : integer = 0;
  CreateRemoteThreadHookAbsPos     : TPPointer = nil;
  CreateRemoteThreadHookAbsRestore : pointer = nil;

procedure InitCreateThreadHook(const settings: IMESettings);
var kdll : HMODULE;
    crt  : pointer;
    b1   : boolean;
    nh   : PImageNtHeaders;
begin
  {$ifdef log}log('InitCreateThreadHook: +');{$endif}
  // we can check for Armadillo by looking at the linker fields in the header
  nh := PImageNtHeaders(GetImageNtHeaders(settings.Module));
  Armadillo := (nh <> nil) and
               (AnsiChar(nh.OptionalHeader.MajorLinkerVersion) = 'S') and
               (AnsiChar(nh.OptionalHeader.MinorLinkerVersion) = 'R');
  b1 := true;
  if GetVersion and $80000000 = 0 then begin
    kdll := GetModuleHandle('kernelbase.dll');
    if kdll = 0 then
      kdll := GetModuleHandle(kernel32);
    crt := GetProcAddress(kdll, 'CreateRemoteThreadEx');
    if crt = nil then begin
      crt := GetProcAddress(kdll, 'CreateRemoteThread');
      if PatchCall2(GetProcAddress(GetModuleHandle(kernel32), 'CreateThread'), crt, @HookedCreateRemoteThread, @CreateRemoteThreadNext, CreateRemoteThreadHookRelPos, CreateRemoteThreadHookRelRestore, CreateRemoteThreadHookAbsPos, CreateRemoteThreadHookAbsRestore) then
        b1 := false;
    end else
      if PatchCall2(GetProcAddress(GetModuleHandle(kernel32), 'CreateThread'), crt, @HookedCreateRemoteThreadEx, @CreateRemoteThreadExNext, CreateRemoteThreadHookRelPos, CreateRemoteThreadHookRelRestore, CreateRemoteThreadHookAbsPos, CreateRemoteThreadHookAbsRestore) then
        b1 := false;
  end;
  if b1 then
    PatchAPI(kernel32, 'CreateThread', @CreateThread, @NextCreateThread, @HookedCreateThread);
  PatchAPI(kernel32, 'QueueUserWorkItem', nil, @NextQueueUserWorkItem, @HookedQueueUserWorkItem);
  FlushInstructionCache(GetCurrentProcess, nil, 0);
  ThreadsHooked := true;
end;

procedure CloseCreateThreadHook;
var c1 : dword;
begin
  {$ifdef log}log('CloseCreateThreadHook');{$endif}
  ThreadsHooked := false;
  if CreateRemoteThreadHookRelPos <> nil then begin
    if VirtualProtect(CreateRemoteThreadHookRelPos, 4, PAGE_EXECUTE_READWRITE, @c1) then begin
      CreateRemoteThreadHookRelPos^ := CreateRemoteThreadHookRelRestore;
      VirtualProtect(CreateRemoteThreadHookRelPos, 4, c1, @c1);
    end;
  end else
    if CreateRemoteThreadHookAbsPos <> nil then begin
      if VirtualProtect(CreateRemoteThreadHookAbsPos, sizeOf(pointer), PAGE_EXECUTE_READWRITE, @c1) then begin
        CreateRemoteThreadHookAbsPos^ := CreateRemoteThreadHookAbsRestore;
        VirtualProtect(CreateRemoteThreadHookAbsPos, sizeOf(pointer), c1, @c1);
      end;
    end else
      UnpatchAPI(@CreateThread, @NextCreateThread, @HookedCreateThread);
  UnpatchAPI(nil, @NextQueueUserWorkItem, @HookedQueueUserWorkItem);
  FlushInstructionCache(GetCurrentProcess, nil, 0);
end;

procedure HookThreads;
begin
  if not ThreadsHooked then
    InitCreateThreadHook(MESettings(HInstance));
end;

procedure DontHookThreads;
begin
  if ThreadsHooked then
    CloseCreateThreadHook;
end;

// ***************************************************************
// intercepting of GetMessage and PeekMessage

var
  NextGetMessageA  : function (var msg: TMsg; wnd: HWND; filterMin, filterMax           : dword) : bool stdcall = nil;
  NextPeekMessageA : function (var msg: TMsg; wnd: HWND; filterMin, filterMax, removeMsg: dword) : bool stdcall = nil;
  NextGetMessageW  : function (var msg: TMsg; wnd: HWND; filterMin, filterMax           : dword) : bool stdcall = nil;
  NextPeekMessageW : function (var msg: TMsg; wnd: HWND; filterMin, filterMax, removeMsg: dword) : bool stdcall = nil;

function GetMessageCallbackA(var msg: TMsg; wnd: HWND; filterMin, filterMax: dword) : bool; stdcall;
begin
  PauseMeEventually;
  result := NextGetMessageA(msg, wnd, filterMin, filterMax);
end;

function PeekMessageCallbackA(var msg: TMsg; wnd: HWND; filterMin, filterMax, removeMsg: dword) : bool; stdcall;
begin
  PauseMeEventually;
  result := NextPeekMessageA(msg, wnd, filterMin, filterMax, removeMsg);
end;

function GetMessageCallbackW(var msg: TMsg; wnd: HWND; filterMin, filterMax: dword) : bool; stdcall;
begin
  PauseMeEventually;
  result := NextGetMessageW(msg, wnd, filterMin, filterMax);
end;

function PeekMessageCallbackW(var msg: TMsg; wnd: HWND; filterMin, filterMax, removeMsg: dword) : bool; stdcall;
begin
  PauseMeEventually;
  result := NextPeekMessageW(msg, wnd, filterMin, filterMax, removeMsg);
end;

procedure InitMessageHooks;
begin
  {$ifdef log}log('InitMessageHooks: +');{$endif}
  PatchAPI(user32,  'GetMessageA', @ GetMessageA, @ NextGetMessageA, @ GetMessageCallbackA);
  PatchAPI(user32, 'PeekMessageA', @PeekMessageA, @NextPeekMessageA, @PeekMessageCallbackA);
  PatchAPI(user32,  'GetMessageW', @ GetMessageW, @ NextGetMessageW, @ GetMessageCallbackW);
  PatchAPI(user32, 'PeekMessageW', @PeekMessageW, @NextPeekMessageW, @PeekMessageCallbackW);
  FlushInstructionCache(GetCurrentProcess, nil, 0);
end;

procedure CloseMessageHooks;
begin
  {$ifdef log}log('CloseMessageHooks, was installed: ' + booleanToCharA(@NextGetMessageA <> nil));{$endif}
  UnpatchAPI(@ GetMessageA, @ NextGetMessageA, @ GetMessageCallbackA);
  UnpatchAPI(@PeekMessageA, @NextPeekMessageA, @PeekMessageCallbackA);
  UnpatchAPI(@ GetMessageW, @ NextGetMessageW, @ GetMessageCallbackW);
  UnpatchAPI(@PeekMessageW, @NextPeekMessageW, @PeekMessageCallbackW);
  FlushInstructionCache(GetCurrentProcess, nil, 0);
end;

// ***************************************************************
// specials

function madTraceProcess(mapSize: NativeInt) : integer; stdcall;
// thread function for the tool madTraceProcess

  function GetBugReport : UnicodeString;
  var exc : IMEException;
  begin
    exc := NewException(etFrozen, nil, nil, true, 0, 0, 0, nil, MESettings, esManual, nil, 0, '');
    exc.ShowPleaseWaitBox := false;
    exc.ListThreads := true;
    result := exc.GetBugReport;
  end;

var us1 : UnicodeString;
    as1 : AnsiString;
    map : THandle;
    buf : pointer;
begin
  result := 0;
  NameThread(GetCurrentThreadId, 'madExcept - TraceProcessThread');
  AmInTraceProcess := true;
  us1 := GetBugReport;
  as1 := EncodeUtf8(us1);
  AmInTraceProcess := false;
  if as1 <> '' then
    if mapSize > 0 then begin
      if GetVersion and $80000000 = 0 then
           map := OpenFileMapping(FILE_MAP_ALL_ACCESS, false, 'Global\madTraceProcessMap')
      else map := 0;
      if map = 0 then
        map := OpenFileMapping(FILE_MAP_ALL_ACCESS, false, 'madTraceProcessMap');
      if map <> 0 then begin
        buf := MapViewOfFile(map, FILE_MAP_ALL_ACCESS, 0, 0, 0);
        if buf <> nil then begin
          if Length(as1) >= mapSize then
            SetLength(as1, mapSize - 1);
          Move(pointer(as1)^, buf^, Length(as1) + 1);
          UnmapViewOfFile(buf);
        end;
        CloseHandle(map);
      end;
    end else
      FillClipboard(us1);
  NameThread(GetCurrentThreadId, '');
end;

{$ifdef win64}
  var madTraceProcessMap : THandle = 0;
{$else}
  exports madTraceProcess;
{$endif}

type THyperJumpEnumWindowRec = record windowName, callstackItem: AnsiString end;
function HyperJumpCallstack_EnumWindowProc(window: HWND; var ewr: THyperJumpEnumWindowRec) : bool; stdcall;
var arrCh : array [0..MAX_PATH] of AnsiChar;
    c1    : NativeUInt;
begin
  arrCh[0] := #0;
  GetClassNameA(window, arrCh, MAX_PATH);
  result := not PosStrIs1A(ewr.windowName, arrCh);
  if not result then
    {$ifdef CodeJak}
      SendMessageTimeoutA(window, RegisterWindowMessage('iBCodeJakCommand'),
                          NativeInt(GetCurrentProcessId), NativeInt(ewr.callstackItem), SMTO_ABORTIFHUNG, 1000, {$ifdef xe2} @ {$endif} c1);
    {$else}
      SendMessageTimeoutA(window, RegisterWindowMessage('madExceptIdeJumpCommand'),
                          NativeInt(GetCurrentProcessId), NativeInt(ewr.callstackItem), SMTO_ABORTIFHUNG, 1000, {$ifdef xe2} @ {$endif} c1);
    {$endif}
end;

procedure HyperJumpCallstack(const callstackItem: UnicodeString);
var ewr    : THyperJumpEnumWindowRec;
    window : HWND;
begin
  window := FindWindowA('TAppBuilder', nil);
  if window <> 0 then begin
    {$ifdef CodeJak}
      ewr.windowName := 'iBMsgHandlerWindow' + IntToHexExA(GetWindowThreadProcessId(window, nil));
      ewr.callstackItem := 'JUMPCALLSTACK;' + EncodeUtf8(callstackItem);
    {$else}
      ewr.windowName := 'madToolsMsgHandlerWindow' + IntToHexExA(GetWindowThreadProcessId(window, nil));
      ewr.callstackItem := EncodeUtf8(callstackItem);
    {$endif}
    ewr.callstackItem := ewr.callstackItem + #0;
    if Length(ewr.callstackItem) < MAX_PATH then
      SetLength(ewr.callstackItem, MAX_PATH);
    EnumWindows(@HyperJumpCallstack_EnumWindowProc, NativeInt(@ewr));
  end;
end;

// ***************************************************************
// unhandled exception filter stuff

var OldExceptionFilter : pointer = pointer(-1);

function NewExceptionFilter(var xp: TExceptionPointers) : integer; stdcall;
// this is meant for BCB mainly, but shouldn't harm to Delphi, either
const cCppException : dword = $0EEFFACE;
var exceptAddr, exceptObject : pointer;
begin
  exceptAddr   := nil;
  exceptObject := nil;
  try
    if (xp.ExceptionRecord.ExceptionCode = cCppException) and
       (xp.ExceptionRecord.NumberParameters = 3) then begin
      exceptAddr   := pointer(xp.ExceptionRecord.ExceptionInformation[1]);
      exceptObject := MadException.Create('Unhandled C++ exception');
    end else
      if xp.ExceptionRecord.ExceptionCode = cDelphiException then begin
        exceptAddr   := pointer(xp.ExceptionRecord.ExceptionInformation[0]);
        exceptObject := pointer(xp.ExceptionRecord.ExceptionInformation[1]);
        if xp.ExceptionRecord.NumberParameters = 8 then
          // raised by BCB -> exceptAddr is 4 too low
          inc(NativeUInt(exceptAddr), 4);
      end else begin
        exceptAddr   := xp.ExceptionRecord.ExceptionAddress;
        exceptObject := MadException.Create('Unhandled OS exception');
      end;
  except end;
  HandleException(etNormal, exceptObject, exceptAddr, GetCurrentThreadId = MainThreadId,
                  NativeUInt({$ifdef win64}xp.ContextRecord.Rsp{$else}xp.ContextRecord.Esp{$endif}),
                  NativeUInt({$ifdef win64}xp.ContextRecord.Rbp{$else}xp.ContextRecord.Ebp{$endif}),
                  xp.ContextRecord, esUnhandledFilter);
  result := -1;
end;

procedure InstallUnhandledExceptionFilter;
begin
  OldExceptionFilter := SetUnhandledExceptionFilter(@NewExceptionFilter);
end;

procedure UninstallUnhandledExceptionFilter;
begin
  if OldExceptionFilter <> pointer(-1) then begin
    SetUnhandledExceptionFilter(OldExceptionFilter);
    OldExceptionFilter := pointer(-1);
  end;
end;

// ***************************************************************
// leak hiding

var
  ExceptDllInitDone         : boolean = false;
  GetApiVersionProc         : function : integer = nil;
  StartLeakCheckingProc     : procedure (module: HMODULE; limitedToCurrentThread: boolean; mm, mmex: pointer; version: integer) = nil;
  StopLeakCheckingProc      : procedure (module: HMODULE; limitedToCurrentThread: boolean) = nil;
  CalibrateLeakCheckingProc : procedure (module: HMODULE; dynArr1, dynArr2, ansiStr, unicodeStr, ansiStrAlloc, unicodeStrAlloc: pointer) = nil;
  ReportLeaksNowProc        : procedure (module: HMODULE; limitedToCurrentThread: boolean) = nil;
  GetLeakReportProc         : function  (module: HMODULE; limitedToCurrentThread, includeCallstacks, hideChildLeaks: boolean) : WideString = nil;
  GetLeakCallstackProc      : function  (allocationNumber: int64) : WideString = nil;
  ClearLeaksProc            : procedure (module: HMODULE; limitedToCurrentThread, rememberLeakParents: boolean) = nil;
  ShowLeakReportProc        : function  (module: HMODULE; const leakReport: WideString) : boolean;
  UnloadLeakModuleProc      : procedure (module: HMODULE) = nil;
  HideLeakPtrProc           : function  (value: pointer) : boolean = nil;
  HideLeakObjProc           : function  (module: HMODULE; someClass: TClass; count: integer) : boolean = nil;
  HideLeakCallstackProc     : function  (module: HMODULE; const callstack: WideString) : boolean;
  HideInitLeaksProc         : function  (module: HMODULE) : boolean = nil;
  SetLeakOptionProc         : function  (option: dword; value: pointer) : boolean = nil;
  StartDebugMmProc          : procedure (module: HMODULE; mm, mmex: pointer; heap: boolean; delphiAlign, heapAlign: integer; overrun: boolean) = nil;
  SetDebugMmAlignmentProc   : procedure (delphiAlign, heapAlign: integer) = nil;

const
  LeakOption_SetLeakReportFile  = 1;  // param = PWideChar; default = nil
  LeakOption_ShowProgressWindow = 2;  // param = boolean;   default = true
  LeakOption_ShowNoLeaksWindow  = 3;  // param = boolean;   default = true

procedure InitExceptDll;
var dll : HMODULE;
    s1  : UnicodeString;
    {$ifdef d6}
      fpu : word;
    {$endif}
begin
  if not ExceptDllInitDone then begin
    {$ifdef d6}
      fpu := Get8087CW;
    {$endif}
    dll := LoadLibrary('madExcept32.dll');
    if dll = 0 then
      dll := LoadLibraryW(PWideChar(ExtractFilePathW(ModuleName(HInstance)) + 'madExcept32.dll'));
    if dll = 0 then
      dll := LoadLibrary('c:\sources\madshi\madExcept32.dll');
    if dll = 0 then begin
      {$ifdef CodeJak}
        s1 := RegReadStr(HKEY_LOCAL_MACHINE, 'Software\iBiSS\CodeJak');
        if s1 = '' then
          s1 := RegReadStr(HKEY_CURRENT_USER, 'Software\iBiSS\CodeJak');
      {$else}
        s1 := RegReadStr(HKEY_LOCAL_MACHINE, 'Software\madshi\madCollection');
        if s1 = '' then
          s1 := RegReadStr(HKEY_CURRENT_USER, 'Software\madshi\madCollection');
      {$endif}
      dll := LoadLibraryW(PWideChar(s1 + '\madExcept\Dlls\madExcept32.dll'));
    end;
    {$ifdef d6}
      Set8087CW(fpu);
    {$endif}
    if (dll <> 0) and (dll <> HInstance) then begin
      GetApiVersionProc         := GetProcAddress(dll, 'GetApiVersion'          );
      if (@GetApiVersionProc <> nil) and (GetApiVersionProc = 2) then begin
        StartLeakCheckingProc     := GetProcAddress(dll, 'StartLeakChecking'      );
        StopLeakCheckingProc      := GetProcAddress(dll, 'StopLeakChecking'       );
        CalibrateLeakCheckingProc := GetProcAddress(dll, 'CalibrateLeakChecking'  );
        ReportLeaksNowProc        := GetProcAddress(dll, 'ReportLeaksNow'         );
        GetLeakReportProc         := GetProcAddress(dll, 'GetLeakReport'          );
        GetLeakCallstackProc      := GetProcAddress(dll, 'GetLeakCallstack'       );
        ClearLeaksProc            := GetProcAddress(dll, 'ClearLeaks'             );
        ShowLeakReportProc        := GetProcAddress(dll, 'ShowLeakReport'         );
        UnloadLeakModuleProc      := GetProcAddress(dll, 'UnloadLeakModule'       );
        HideLeakPtrProc           := GetProcAddress(dll, 'HideLeakPtr'            );
        if @HideLeakPtrProc = nil then
          HideLeakPtrProc           := GetProcAddress(dll, 'ThisIsNoLeak'           );
        HideLeakObjProc           := GetProcAddress(dll, 'HideLeakObj'            );
        HideLeakCallstackProc     := GetProcAddress(dll, 'HideLeakCallstack'      );
        HideInitLeaksProc         := GetProcAddress(dll, 'HideInitializationLeaks');
        SetLeakOptionProc         := GetProcAddress(dll, 'SetLeakOption'          );
        StartDebugMmProc          := GetProcAddress(dll, 'StartDebugMm'           );
        SetDebugMmAlignmentProc   := GetProcAddress(dll, 'SetDebugMmAlignment'    );
      end else
        if @GetApiVersionProc <> nil then
          MessageBox(0, 'madExcept32.dll has the wrong version.', 'Error...', MB_ICONERROR);
    end;
    ExceptDllInitDone := true;
  end;
end;

procedure StartLeakChecking_(module: HMODULE; limitedToCurrentThread: boolean = true);
var mm       : TMemoryManager;
    {$ifdef d2006}
      mmex     : TMemoryManagerEx;
    {$endif}
    ver      : integer;
    da1, da2 : array of integer;
    as1      : AnsiString;
    us1      : UnicodeString;
    pa1      : PAnsiChar;
    pw1      : PWideChar;
begin
  da1 := nil;
  da2 := nil;
  InitExceptDll;
  if @StartLeakCheckingProc <> nil then begin
    GetMemoryManager(mm);
    {$ifdef d2006}
      GetMemoryManager(mmex);
    {$endif}
    {$ifdef ver120}ver := 120;{$else}
    {$ifdef ver130}ver := 130;{$else}
    {$ifdef ver140}ver := 140;{$else}
    {$ifdef ver150}ver := 150;{$else}
    {$ifdef ver170}ver := 170;{$else}
    {$ifdef ver180}ver := 180;{$else}
    {$ifdef ver185}ver := 185;{$else}
    {$ifdef ver200}ver := 200;{$else}
    {$ifdef ver210}ver := 210;{$else}
    {$ifdef ver220}ver := 220;{$else}
    {$ifdef ver230}ver := 230;{$else}
    {$ifdef ver240}ver := 240;{$else}
    {$ifdef ver250}ver := 250;{$else}
    {$ifdef ver260}ver := 260;{$else}
    {$ifdef ver270}ver := 270;{$else}
    {$ifdef ver280}ver := 280;{$else}
    {$ifdef ver290}ver := 290;{$else}
    {$ifdef ver300}ver := 300;{$else}
    {$ifdef ver310}ver := 310;{$else}
    {$ifdef ver320}ver := 320;{$else}
                   ver := 330;{$endif}{$endif}{$endif}{$endif}{$endif}{$endif}{$endif}{$endif}{$endif}{$endif}{$endif}{$endif}{$endif}{$endif}{$endif}{$endif}{$endif}{$endif}{$endif}{$endif}
    StartLeakCheckingProc(module, limitedToCurrentThread, @mm, {$ifdef d2006} @mmex {$else} nil {$endif}, ver);
    if @CalibrateLeakCheckingProc <> nil then begin
      as1 := '';
      us1 := '';
      SetLength(da1, 4);
      da2 := Copy(da1, 2, 2);
      SetLength(as1, 4);
      SetLength(us1, 4);
      if @SysUtils_AnsiStrAlloc <> nil then
        pa1 := SysUtils_AnsiStrAlloc(1)
      else
        pa1 := nil;
      if @SysUtils_WideStrAlloc <> nil then
        pw1 := SysUtils_WideStrAlloc(1)
      else
        pw1 := nil;
      CalibrateLeakCheckingProc(module, pointer(da1), pointer(da2), pointer(as1), pointer(us1), pa1, pw1);
      if pa1 <> nil then
        FreeMem(pointer(NativeUInt(pa1) - 4));
      if pw1 <> nil then
        FreeMem(pointer(NativeUInt(pw1) - 4));
    end;
  end;
end;

procedure StartLeakChecking(limitedToCurrentThread: boolean = true);
{$ifndef win64}
var ebp_ : NativeUInt;
    mbi  : TMemoryBasicInformation;
{$endif}
begin
{$ifndef win64}
  asm
    mov ebp_, ebp
  end;
  if VirtualQuery(pointer(TPNativeUInt(ebp_ + 4)^), mbi, sizeOf(mbi)) = sizeOf(mbi) then
    StartLeakChecking_(HMODULE(mbi.AllocationBase), limitedToCurrentThread);
{$endif}
end;

procedure StopLeakChecking(limitedToCurrentThread: boolean = true);
{$ifndef win64}
var ebp_ : NativeUInt;
    mbi  : TMemoryBasicInformation;
{$endif}
begin
{$ifndef win64}
  asm
    mov ebp_, ebp
  end;
  if (@StopLeakCheckingProc <> nil) and (VirtualQuery(pointer(TPNativeUInt(ebp_ + 4)^), mbi, sizeOf(mbi)) = sizeOf(mbi)) then
    StopLeakCheckingProc(HMODULE(mbi.AllocationBase), limitedToCurrentThread);
{$endif}
end;

procedure ReportLeaksNow(limitedToCurrentThread: boolean = true);
{$ifndef win64}
var ebp_ : NativeUInt;
    mbi  : TMemoryBasicInformation;
{$endif}
begin
{$ifndef win64}
  asm
    mov ebp_, ebp
  end;
  if (@ReportLeaksNowProc <> nil) and (VirtualQuery(pointer(TPNativeUInt(ebp_ + 4)^), mbi, sizeOf(mbi)) = sizeOf(mbi)) then
    ReportLeaksNowProc(HMODULE(mbi.AllocationBase), limitedToCurrentThread);
{$endif}
end;

function GetLeakReport(limitedToCurrentThread: boolean = true; includeCallstacks: boolean = true; hideChildLeaks: boolean = true) : UnicodeString;
{$ifndef win64}
var ebp_ : NativeUInt;
    mbi  : TMemoryBasicInformation;
{$endif}
begin
{$ifndef win64}
  asm
    mov ebp_, ebp
  end;
  if (@GetLeakReportProc <> nil) and (VirtualQuery(pointer(TPNativeUInt(ebp_ + 4)^), mbi, sizeOf(mbi)) = sizeOf(mbi)) then
    result := UnicodeString(GetLeakReportProc(HMODULE(mbi.AllocationBase), limitedToCurrentThread, includeCallstacks, hideChildLeaks))
  else
{$endif}
    result := '';
end;

function GetLeakCallstack(allocationNumber: int64) : UnicodeString;
begin
  if @GetLeakCallstackProc <> nil then
    result := UnicodeString(GetLeakCallstackProc(allocationNumber))
  else
    result := '';
end;

procedure ClearLeaks(limitedToCurrentThread: boolean = true; rememberLeakParents: boolean = true);
{$ifndef win64}
var ebp_ : NativeUInt;
    mbi  : TMemoryBasicInformation;
{$endif}
begin
{$ifndef win64}
  asm
    mov ebp_, ebp
  end;
  if (@ClearLeaksProc <> nil) and (VirtualQuery(pointer(TPNativeUInt(ebp_ + 4)^), mbi, sizeOf(mbi)) = sizeOf(mbi)) then
    ClearLeaksProc(HMODULE(mbi.AllocationBase), limitedToCurrentThread, rememberLeakParents);
{$endif}
end;

function ShowLeakReport(const leakReport: UnicodeString) : boolean;
{$ifndef win64}
var ebp_ : NativeUInt;
    mbi  : TMemoryBasicInformation;
{$endif}
begin
{$ifndef win64}
  asm
    mov ebp_, ebp
  end;
  if (@ShowLeakReportProc <> nil) and (VirtualQuery(pointer(TPNativeUInt(ebp_ + 4)^), mbi, sizeOf(mbi)) = sizeOf(mbi)) then
    result := ShowLeakReportProc(HMODULE(mbi.AllocationBase), leakReport)
  else
{$endif}
    result := false;
end;

procedure UnloadLeakModule(module: HMODULE);
begin
  if @UnloadLeakModuleProc <> nil then
    UnloadLeakModuleProc(module);
end;

function HideLeak(memory: pointer) : boolean; overload;
begin
  result := (@HideLeakPtrProc <> nil) and HideLeakPtrProc(memory);
end;

function HideLeak(handle: THandle) : boolean; overload;
begin
  result := (@HideLeakPtrProc <> nil) and HideLeakPtrProc(pointer(handle));
end;

function HideLeak(const callstack: UnicodeString) : boolean; overload;
{$ifndef win64}
var ebp_ : NativeUInt;
    mbi  : TMemoryBasicInformation;
{$endif}
begin
{$ifndef win64}
  asm
    mov ebp_, ebp
  end;
  result := (@HideLeakCallstackProc <> nil) and (VirtualQuery(pointer(TPNativeUInt(ebp_ + 4)^), mbi, sizeOf(mbi)) = sizeOf(mbi)) and
            HideLeakCallstackProc(HMODULE(mbi.AllocationBase), callstack);
{$else}
  result := false;
{$endif}
end;

function ThisIsNoLeak(memory: pointer) : boolean; overload;
begin
  result := HideLeak(memory);
end;

function ThisIsNoLeak(handle: THandle) : boolean; overload;
begin
  result := HideLeak(handle);
end;

function HideLeak(someClass: TClass; count: integer) : boolean; overload;
{$ifndef win64}
var ebp_ : NativeUInt;
    mbi  : TMemoryBasicInformation;
{$endif}
begin
{$ifndef win64}
  asm
    mov ebp_, ebp
  end;
  if (@HideLeakObjProc <> nil) and (VirtualQuery(pointer(TPNativeUInt(ebp_ + 4)^), mbi, sizeOf(mbi)) = sizeOf(mbi)) then
    result := HideLeakObjProc(HMODULE(mbi.AllocationBase), someClass, count)
  else
{$endif}
    result := false;
end;

function HideInitializationLeaks : boolean;
{$ifndef win64}
var ebp_ : NativeUInt;
    mbi  : TMemoryBasicInformation;
{$endif}
begin
{$ifndef win64}
  asm
    mov ebp_, ebp
  end;
  if (@HideInitLeaksProc <> nil) and (VirtualQuery(pointer(TPNativeUInt(ebp_ + 4)^), mbi, sizeOf(mbi)) = sizeOf(mbi)) then
    result := HideInitLeaksProc(HMODULE(mbi.AllocationBase))
  else
{$endif}
    result := false;
end;

procedure SetLeakReportFile(const leakReportFile: UnicodeString);
begin
  if @SetLeakOptionProc <> nil then
    SetLeakOptionProc(LeakOption_SetLeakReportFile, PWideChar(leakReportFile));
end;

procedure ShowLeakProgressWindow(show: boolean);
begin
  if @SetLeakOptionProc <> nil then
    SetLeakOptionProc(LeakOption_ShowProgressWindow, pointer(show));
end;

procedure ShowNoLeaksWindow(show: boolean);
begin
  if @SetLeakOptionProc <> nil then
    SetLeakOptionProc(LeakOption_ShowNoLeaksWindow, pointer(show));
end;

var DelphiAlignment : integer = 4;

procedure StartDebugMm(module: HMODULE; overrun: boolean);
var mm   : TMemoryManager;
    {$ifdef d2006}
      mmex : TMemoryManagerEx;
    {$endif}
begin
  InitExceptDll;
  if @StartDebugMmProc <> nil then begin
    GetMemoryManager(mm);
    {$ifdef d2006}
      GetMemoryManager(mmex);
    {$endif}
    StartDebugMmProc(module, @mm, {$ifdef d2006} @mmex {$else} nil {$endif}, false, DelphiAlignment, 8, overrun);
  end;
end;

procedure SetDebugMmAlignment(alignment: integer = 4);
begin
  InitExceptDll;
  DelphiAlignment := alignment;
  if @SetDebugMmAlignmentProc <> nil then
    SetDebugMmAlignmentProc(alignment, 8);
end;

// ***************************************************************
// initialization / finalization

procedure CheckRestart;
var map : THandle;
    buf : TPANativeInt;
    c1  : THandle;
begin
  {$ifdef log}log('CheckRestart');{$endif}
  map := OpenFileMappingA(FILE_MAP_READ, false, PAnsiChar('madExceptRestart' + IntToHexExA(GetCurrentProcessId)));
  if map <> 0 then begin
    {$ifdef log}log('restart!');{$endif}
    WasRestarted := true;
    buf := MapViewOfFile(map, FILE_MAP_READ, 0, 0, 0);
    if buf <> nil then begin
      CloseHandle(buf[1]);
      c1 := OpenProcess(SYNCHRONIZE, false, buf[0]);
      if c1 <> 0 then begin
        {$ifdef log}log('wait for process id ' + IntToHexExA(buf[0]));{$endif}
        WaitForSingleObject(c1, INFINITE);
        CloseHandle(c1);
      end;
      Move(buf[2], Last10Exceptions, sizeOf(Last10Exceptions));
      UnmapViewOfFile(buf);
    end;
    CloseHandle(map);
  end;
end;

procedure HandleExceptionHelper;
begin
  HandleException(etNormal);
end;

procedure AddPtr(var ptr: pointer; add: NativeUInt);
begin
  if ptr <> nil then NativeUInt(ptr) := NativeUInt(ptr) + add;
end;

procedure Init;
type TProcedure = procedure;

  function System_DoneExcept : pointer;
  asm
    {$ifdef win64}
      .noframe
      mov rax, offset System.@DoneExcept
      cmp word ptr [rax], $25ff
      jnz @done
      xor ecx, ecx
      mov ecx, [rax + 2]
      add rax, rcx
      add rax, 6
      mov rax, [rax]
     @done:
    {$else}
      mov eax, offset System.@DoneExcept
      cmp word ptr [eax], $25ff
      jnz @done
      mov eax, [eax + 2]
      mov eax, [eax]
     @done:
    {$endif}
  end;

  function System_Halt0 : pointer;
  asm
    {$ifdef win64}
      .noframe
      mov rax, offset System.@Halt0
      cmp word ptr [rax], $25ff
      jnz @done
      xor ecx, ecx
      mov ecx, [rax + 2]
      add rax, rcx
      add rax, 6
      mov rax, [rax]
     @done:
    {$else}
      mov eax, offset System.@Halt0
      cmp word ptr [eax], $25ff
      jnz @done
      mov eax, [eax + 2]
      mov eax, [eax]
     @done:
    {$endif}
  end;

  function System_ClassDestroy : pointer;
  asm
    {$ifdef win64}
      .noframe
      mov rax, offset System.@ClassDestroy
      cmp word ptr [rax], $25ff
      jnz @done
      xor ecx, ecx
      mov ecx, [rax + 2]
      add rax, rcx
      add rax, 6
      mov rax, [rax]
     @done:
    {$else}
      mov eax, offset System.@ClassDestroy
      cmp word ptr [eax], $25ff
      jnz @done
      mov eax, [eax + 2]
      mov eax, [eax]
     @done:
    {$endif}
  end;

  {$ifdef win64}

    function System_DelphiExceptionHandler : pointer;
    asm
      .noframe
      mov rax, offset System.@DelphiExceptionHandler
      cmp word ptr [rax], $25ff
      jnz @done
      xor ecx, ecx
      mov ecx, [rax + 2]
      add rax, rcx
      add rax, 6
      mov rax, [rax]
     @done:
    end;

    function System_UnhandledException : pointer;
    asm
      .noframe
      mov rax, offset System.@UnhandledException
      cmp word ptr [rax], $25ff
      jnz @done
      xor ecx, ecx
      mov ecx, [rax + 2]
      add rax, rcx
      add rax, 6
      mov rax, [rax]
     @done:
    end;

  {$else}

    function System_Write0CString : pointer;
    asm
      mov eax, offset System.@Write0CString
      cmp word ptr [eax], $25ff
      jnz @done
      mov eax, [eax + 2]
      mov eax, [eax]
     @done:
    end;

    function System_HandleAutoException : pointer;
    asm
      mov eax, offset System.@HandleAutoException
      cmp word ptr [eax], $25ff
      jnz @done
      mov eax, [eax + 2]
      mov eax, [eax]
     @done:
    end;

    function System_HandleAnyException : pointer;
    asm
      mov eax, offset System.@HandleAnyException
      cmp word ptr [eax], $25ff
      jnz @done
      mov eax, [eax + 2]
      mov eax, [eax]
     @done:
    end;

    function System_HandleOnException : pointer;
    asm
      mov eax, offset System.@HandleOnException
      cmp word ptr [eax], $25ff
      jnz @done
      mov eax, [eax + 2]
      mov eax, [eax]
     @done:
    end;

    function System_RaiseExcept : pointer;
    asm
      mov eax, offset System.@RaiseExcept
      cmp word ptr [eax], $25ff
      jnz @done
      mov eax, [eax + 2]
      mov eax, [eax]
     @done:
    end;

  {$endif}

  function CheckFileCrc(module: HMODULE) : boolean;

    function CalcCheckSum(buf: pointer; size, checkSum: dword) : dword;
    var i1 : integer;
    begin
      result := checkSum;
      for i1 := 0 to size div 2 - 1 do begin
        result := result + word(buf^);
        if result and $ffff0000 <> 0 then
          result := result and $ffff + result shr 16;
        inc(NativeUInt(buf), 2);
      end;
      if odd(size) then begin
        result := result + byte(buf^);
        result := result and $ffff + result shr 16;
      end;
      result := word(result and $ffff + result shr 16);
    end;

  var arrCh   : array [0..MAX_PATH] of WideChar;
      fh, map : THandle;
      buf     : pointer;
      nh      : PImageNtHeaders32;
      size    : dword;
      pchksm  : ^dword;
  begin
    result := false;
    if GetVersion and $80000000 = 0 then begin
      GetModuleFileNameW(module, arrCh, MAX_PATH);
      fh := CreateFileW(arrCh, GENERIC_READ, FILE_SHARE_READ or FILE_SHARE_WRITE, nil, OPEN_EXISTING, 0, 0);
    end else begin
      GetModuleFileNameA(module, pointer(@arrCh), MAX_PATH);
      fh := CreateFileA(pointer(@arrCh), GENERIC_READ, FILE_SHARE_READ or FILE_SHARE_WRITE, nil, OPEN_EXISTING, 0, 0);
    end;
    if fh <> INVALID_HANDLE_VALUE then begin
      map := CreateFileMapping(fh, nil, PAGE_READONLY, 0, 0, nil);
      if map <> 0 then begin
        buf := MapViewOfFile(map, FILE_MAP_READ, 0, 0, 0);
        if buf <> nil then begin
          nh := GetImageNtHeaders(HMODULE(buf));
          if nh <> nil then begin
            if nh.OptionalHeader.Magic = IMAGE_NT_OPTIONAL_HDR64_MAGIC then
              pchksm := @PImageOptionalHeader64(@nh.OptionalHeader).CheckSum
            else
              pchksm := @nh.OptionalHeader.CheckSum;
            if pchksm^ <> 0 then begin
              size := GetFileSize(fh, nil);
              if CalcCheckSum(pointer(NativeUInt(pchksm) + 4), size - (NativeUInt(pchksm) - NativeUInt(buf)) - 4,
                              CalcCheckSum(buf, NativeUInt(pchksm) - NativeUInt(buf), 0)) + size <> pchksm^ then
                result := true;
            end;
          end;
          UnmapViewOfFile(buf);
        end;
        CloseHandle(map);
      end;
      CloseHandle(fh);
    end;
    if result then begin
      if GetVersion and $80000000 = 0 then
        MessageBoxW(0, PWideChar(mySettings.BitFaultMsg), nil, MB_ICONERROR)
      else
        MessageBoxA(0, PAnsiChar(AnsiString(mySettings.BitFaultMsg)), nil, MB_ICONERROR);
      if HInstance <> GetModuleHandle(nil) then begin
        mySettings := nil;
        raise MadException.Create(string(mySettings.BitFaultMsg));
      end else
        ExitProcess(0);
    end;
  end;

  function FindBpl(suggestion: HMODULE; const name: AnsiString; version: integer; const api: AnsiString) : HMODULE;
  var modules : TDAModule;
      i1      : integer;
  begin
    modules := nil;
    if (suggestion = 0) or (GetProcAddress(suggestion, PAnsiChar(api)) = nil) then begin
      suggestion := GetModuleHandleA(PAnsiChar(name + IntToStrExA(version) + '.bpl'));
      if (suggestion = 0) or (GetProcAddress(suggestion, PAnsiChar(api)) = nil) then begin
        result := 0;
        modules := GetModuleList;
        for i1 := 0 to high(modules) do
          if IsTextEqualW(CopyR(modules[i1].fileName, 4), '.bpl') and (GetProcAddress(modules[i1].handle, PAnsiChar(api)) <> nil) then begin
            result := modules[i1].handle;
            break;
          end;
      end else
        result := suggestion;
    end else
      result := suggestion;
  end;

  procedure CalibrateModule(module: HMODULE);
  var s1   : AnsiString;
      nh   : PImageNtHeaders32;
      nh64 : PImageNtHeaders64;
      c1   : dword;
  begin
    s1 := ResToStr(module, 'MAD', 'CALIBRATE');
    if (Length(s1) = 20) and ((module = HInstance) = (TPACardinal(s1)^[0] and $80000000 = 0)) then begin
      nh := GetImageNtHeaders(module);
      if nh.OptionalHeader.Magic = IMAGE_NT_OPTIONAL_HDR64_MAGIC then begin
        nh64 := pointer(nh);
        VirtualProtect(@nh64.OptionalHeader, sizeOf(nh64.OptionalHeader), PAGE_EXECUTE_READWRITE, @c1);
        if module = HInstance then
          nh64.OptionalHeader.BaseOfCode := NativeUInt(@CalibrateCode) - TPACardinal(s1)^[0] - module
        else
          nh64.OptionalHeader.BaseOfCode := TPACardinal(s1)^[0] and $7fffffff;
        nh64.OptionalHeader.SizeOfCode := TPACardinal(s1)^[2];
        nh64.OptionalHeader.SizeOfInitializedData := TPACardinal(s1)^[3];
        nh64.OptionalHeader.SizeOfUninitializedData := TPACardinal(s1)^[4];
        VirtualProtect(@nh64.OptionalHeader, sizeOf(nh64.OptionalHeader), c1, @c1);
      end else begin
        VirtualProtect(@nh.OptionalHeader, sizeOf(nh.OptionalHeader), PAGE_EXECUTE_READWRITE, @c1);
        if module = HInstance then begin
          nh.OptionalHeader.BaseOfCode := NativeUInt(@CalibrateCode) - TPACardinal(s1)^[0] - module;
          nh.OptionalHeader.BaseOfData := NativeUInt(@CalibrateData) - TPACardinal(s1)^[1] - module;
        end else begin
          nh.OptionalHeader.BaseOfCode := TPACardinal(s1)^[0] and $7fffffff;
          nh.OptionalHeader.BaseOfData := TPACardinal(s1)^[1] and $7fffffff;
        end;
        nh.OptionalHeader.SizeOfCode := TPACardinal(s1)^[2];
        nh.OptionalHeader.SizeOfInitializedData := TPACardinal(s1)^[3];
        nh.OptionalHeader.SizeOfUninitializedData := TPACardinal(s1)^[4];
        VirtualProtect(@nh.OptionalHeader, sizeOf(nh.OptionalHeader), c1, @c1);
      end;
      FlushInstructionCache(GetCurrentProcess, nil, 0);
    end;
  end;

  procedure CalibrateModules;
  var exe : HMODULE;
      ml  : TDAModule;
      i1  : integer;
  begin
    exe := GetModuleHandle(nil);
    CalibrateModule(exe);
    if exe <> HInstance then
      CalibrateModule(HInstance);
    ml := GetModuleList;
    for i1 := 0 to high(ml) do
      if (ml[i1].handle <> exe) and (ml[i1].handle <> HInstance) and IsTextEqualW(CopyR(ml[i1].fileName, 4), '.bpl') then
        CalibrateModule(ml[i1].handle);
  end;

  procedure FindActiveErrorSearchBpls;
  var p1, p2  : pointer;
      mbi     : TMemoryBasicInformation;
      c1, c2  : THandle;
      pc1     : PAnsiChar;
      arrCh   : array [0..MAX_PATH] of WideChar;
      coreIde : AnsiString;
  begin
    {$ifdef ver120}
      coreIde := 'coride40.bpl';
    {$else}
      {$ifdef ver130}
        coreIde := 'coride50.bpl';
      {$else}
        {$ifdef ver140}
          coreIde := 'coreide60.bpl';
        {$else}
          {$ifdef ver150}
            coreIde := 'coreide70.bpl';
          {$else}
            {$ifdef ver170}
              coreIde := 'coreide90.bpl';
            {$else}
              {$ifdef ver180}
                coreIde := 'coreide100.bpl';
              {$else}
                {$ifdef ver200}
                  coreIde := 'coreide120.bpl';
                {$else}
                  {$ifdef ver210}
                    coreIde := 'coreide140.bpl';
                  {$else}
                    {$ifdef ver220}
                      coreIde := 'coreide150.bpl';
                    {$else}
                      {$ifdef ver230}
                        coreIde := 'coreide160.bpl';
                      {$else}
                        {$ifdef ver240}
                          coreIde := 'coreide170.bpl';
                        {$else}
                          {$ifdef ver250}
                            coreIde := 'coreide180.bpl';
                          {$else}
                            {$ifdef ver260}
                              coreIde := 'coreide190.bpl';
                              {$ifdef ver270}
                                coreIde := 'coreide200.bpl';
                              {$else}
                                {$ifdef ver280}
                                  coreIde := 'coreide210.bpl';
                                {$else}
                                  {$ifdef ver290}
                                    coreIde := 'coreide220.bpl';
                                  {$else}
                                    {$ifdef ver290}
                                      coreIde := 'coreide230.bpl';
                                    {$else}
                                      coreIde := 'coreide240.bpl';
                                    {$endif}
                                  {$endif}
                                {$endif}
                              {$endif}
                            {$endif}
                          {$endif}
                        {$endif}
                      {$endif}
                    {$endif}
                  {$endif}
                {$endif}
              {$endif}
            {$endif}
          {$endif}
        {$endif}
      {$endif}
    {$endif}
    if GetModuleHandleA(PAnsiChar(coreide)) = 0 then
      // we don't do active error search stuff inside of the IDE
      try
        p1 := nil;
        p2 := nil;
        while VirtualQuery(p1, mbi, sizeOf(mbi)) = sizeOf(mbi) do begin
          if (mbi.State = MEM_COMMIT) and
             (mbi.Protect <> PAGE_NOACCESS) and
             (mbi.AllocationBase <> p2) and
             (mbi.AllocationBase = mbi.BaseAddress) and
             (GetModuleFileNameW(HMODULE(mbi.AllocationBase), arrCh, MAX_PATH) > 0) then begin
            c1 := GetMeSettingsRes(HMODULE(mbi.AllocationBase));
            if c1 <> 0 then begin
              c2 := LoadResource(HMODULE(mbi.AllocationBase), c1);
              if c2 <> 0 then begin
                pc1 := LockResource(c2);
                if pc1 <> nil then begin
                  if {$ifdef d6} PosPCharA {$else} PosPChar {$endif}('CrashOnBuffer' + #9, pc1, 14, SizeOfResource(HMODULE(mbi.AllocationBase), c1) - 16) >= 0 then
                    StartDebugMm(HMODULE(mbi.AllocationBase), {$ifdef d6} PosPCharA {$else} PosPChar {$endif}('CrashOnUnderrun' + #9, pc1, 16, SizeOfResource(HMODULE(mbi.AllocationBase), c1) - 16) = -1);
                  if {$ifdef d6} PosPCharA {$else} PosPChar {$endif}('ReportLeaks' + #9, pc1, 12, SizeOfResource(HMODULE(mbi.AllocationBase), c1) - 16) >= 0 then
                    StartLeakChecking_(HMODULE(mbi.AllocationBase), false);
                end;
              end;
            end;
          end;
          p2 := mbi.AllocationBase;
          NativeUInt(p1) := NativeUInt(p1) + mbi.RegionSize;
        end;
      except
      end;
  end;

var ci, ci2      : TCodeInfo;
    b1           : boolean;
    p1           : pointer;
    fi           : TFunctionInfo;
    {$ifdef win64}
    i1           : integer;
    c1           : dword;
    {$endif}
    {$ifndef d6}
      b2           : boolean;
      MessageBox   : pointer;
    {$endif}
    map          : THandle;
    tl           : TDACardinal;
    vcl, rtl     : HMODULE;
    clx, fmx     : HMODULE;
    hookPackages : boolean;
    s1           : AnsiString;
    ptn          : TPThreadName;
    i64, i65     : int64;
    sa           : TSecurityAttributes;
    sd           : TSecurityDescriptor;
    {$ifdef xe3}
      ver          : integer;
    {$endif}
begin
  {$ifdef log}
    log('Init, executable: ' + AnsiString(ModuleName(0)) + ', current module: ' + AnsiString(ModuleName(HInstance)));
    indentLog;
  {$endif}
  tl := nil;
  if QueryPerformanceCounter(i64) and QueryPerformanceFrequency(i65) then
    StartTime := i64 div (i65 div 1000);
  AmMeBpl := GetProcAddress(HInstance, {$ifdef win64} '_ZN9Madexcept14initializationEv' {$else} '@Madexcept@initialization$qqrv' {$endif}) <> nil;
  {$ifndef win64}
    if AmMeBpl then
      FindActiveErrorSearchBpls;
  {$endif}
  if byte(GetVersion) >= 6 then
    ReportFault := GetProcAddress(LoadLibraryA('FaultRep.dll'), 'ReportFault');
  madTools.HideLeak_ := HideLeak;
  madNVAssistant.HandleContactFormProc    := @HandleContactForm;
  madNVAssistant.HandleScreenshotFormProc := @HandleScreenshotForm;
  madNVAssistant.HandleExceptionHelper    := @HandleExceptionHelper;
  OpenThreadProc := GetProcAddress(GetModuleHandle(kernel32), 'OpenThread');
  NtOpenThreadProc := GetProcAddress(GetModuleHandle('ntdll.dll'), 'NtOpenThread');
  mySettings := MESettings(HInstance);
  if mySettings.IsValid and mySettings.Enabled and mySettings.CheckFileCrc then begin
    CheckFileCrc(HInstance);
    if mySettings.Module <> HInstance then
      CheckFileCrc(mySettings.Module);
  end;
  CalibrateModules;
  InitializeCriticalSection(PatchSection);
  InitializeCriticalSection(OutOfMemoryInsuranceSection);
  if mySettings.IsValid then begin
    InitSecAttr(sa, sd);
    {$ifdef win64}
      SetLastError(0);
      map := CreateFileMappingA(THandle(-1), @sa, PAGE_READWRITE, 0, sizeOf(pointer), PAnsiChar('madTraceProcess' + IntToHexEx(GetCurrentProcessId)));
      if map <> 0 then
        if GetLastError = ERROR_ALREADY_EXISTS then
          CloseHandle(map)
        else begin
          p1 := MapViewOfFile(map, FILE_MAP_ALL_ACCESS, 0, 0, 0);
          if p1 <> nil then begin
            pointer(p1^) := @madTraceProcess;
            UnmapViewOfFile(p1);
          end;
          madTraceProcessMap := map;
        end;
    {$endif}
    map := CreateFileMappingA(THandle(-1), @sa, PAGE_READWRITE, 0, sizeOf(TMadExceptBuf),
                              PAnsiChar('madExceptThreadNameBuf' + IntToHexExA(GetCurrentProcessId)));
    if GetLastError = 0 then begin
      {$ifdef log}log('new thread name buffer');{$endif}
      madExceptBuf := MapViewOfFile(map, FILE_MAP_ALL_ACCESS, 0, 0, 0);
      madExceptBuf^.referenceCount   := 1;
      madExceptBuf^.antiFreezeMutex  := CreateMutex(nil, false, nil);
      madExceptBuf^.threadNamesMutex := CreateMutex(nil, false, nil);
      madExceptBuf^.threadNamesList  := nil;
      madExceptBuf^.mapHandle        := map;
      tl := GetThreadList;
      if tl <> nil then begin
        ProcessMainThreadId := tl[0];
        SetThreadInfo(tl[0], 0, 'main thread', '', nil, 0);
      end else
        ProcessMainThreadId := MainThreadId;
    end else
      if map <> 0 then begin
        madExceptBuf := MapViewOfFile(map, FILE_MAP_ALL_ACCESS, 0, 0, 0);
        CloseHandle(map);
        InterlockedIncrement(madExceptBuf.referenceCount);
        {$ifdef log}log('open thread name buffer');{$endif}
      end else begin
        {$ifdef log}log('thread name buffer map failure!');{$endif}
        {$ifdef CodeJak}
          MessageBoxA(0, 'internal error (opening global buffer)', 'CodeJak', 0);
        {$else}
          MessageBoxA(0, 'internal error (opening global buffer)', 'madExcept', 0);
        {$endif}
        ExitProcess(0);
      end;
    if madExceptBuf = nil then begin
      {$ifdef log}log('internal error!');{$endif}
      {$ifdef CodeJak}
        MessageBoxA(0, 'internal error. please notify bug@madshi.net', 'CodeJak', 0);
      {$else}
        MessageBoxA(0, 'internal error. please notify bug@madshi.net', 'madExcept', 0);
      {$endif}
      ExitProcess(0);
    end;
    if ProcessMainThreadId = 0 then begin
      WaitForSingleObject(madExceptBuf^.threadNamesMutex, INFINITE);
      try
        ptn := madExceptBuf^.threadNamesList;
        while ptn <> nil do begin
          ProcessMainThreadId := ptn^.id;
          ptn := ptn^.next;
        end;
      finally ReleaseMutex(madExceptBuf^.threadNamesMutex) end;
      if ProcessMainThreadId = 0 then
        ProcessMainThreadId := MainThreadId;
    end;
    {$ifdef log}log('current module valid, base address: ' + IntToHexExA(HInstance));{$endif}
    // when dealing with runtime packages, only the application module
    // should hook into the packages, because the dlls might come and go
    // alternatively we may also hook, when we are the madExcept bpl
    hookPackages := (HInstance = GetModuleHandle(nil)) or AmMeBpl;
    if mySettings.Enabled then begin
      {$ifdef log}log('System_InitUnits: ' + IntToHexExA(NativeUInt(@System_InitUnits)));{$endif}
      AddPtr(Forms_TApplication_HandleException,              HInstance);
      AddPtr(Forms_TApplication_ShowException,                HInstance);
      AddPtr(Qforms_TApplication_HandleException,             HInstance);
      AddPtr(Qforms_TApplication_ShowException,               HInstance);
      AddPtr(FMX_TApplication_HandleException,                HInstance);
      AddPtr(FMX_TApplication_ShowException,                  HInstance);
      AddPtr(SysUtils_ShowException,                          HInstance);
      AddPtr(SysUtils_LoadPackage,                            HInstance);
      AddPtr(@SysUtils_InitializePackage,                     HInstance);
      AddPtr(SysUtils_Exception_RaisingException,             HInstance);
      AddPtr(SysUtils_Exception_GetStackTrace,                HInstance);
      AddPtr(SysUtils_Exception_Destroy,                      HInstance);
      AddPtr(Classes_CheckSynchronize,                        HInstance);
      AddPtr(CGIApp_TCGIApplication_CGIHandleException,       HInstance);
      AddPtr(ISAPIApp_TISAPIApplication_ISAPIHandleException, HInstance);
      AddPtr(@HttpExtensionProcNext,                          HInstance);
      AddPtr(@System_InitUnits,                               HInstance);
      AddPtr(@System_FinalizeUnits,                           HInstance);
      AddPtr(System_ExceptionHandler,                         HInstance);
      AddPtr(System_runErrMsg,                                HInstance);
      {$ifndef win64}{$ifdef bcb}
        AddPtr(BcbExceptionHandler,                             HInstance);
        AddPtr(BcbThrowExceptionLDTC,                           HInstance);
        AddPtr(BcbInitExceptBlockLDTC,                          HInstance);
        AddPtr(BcbOrgMalloc,                                    HInstance);
        AddPtr(BcbCallTerminate,                                HInstance);
        AddPtr(BcbVclClearEH,                                   HInstance);
      {$endif}{$endif}
      if ((@System_InitUnits                   = nil) or         // rtlxxx.bpl?
          (Forms_TApplication_HandleException  = nil) or         // vclxxx.bpl?
          (Qforms_TApplication_HandleException = nil) or         // visualclxxx.bpl?
          (FMX_TApplication_HandleException    = nil)    ) and   // fmxxxx.bpl?
         hookPackages then begin
        p1 := @FreeMemory;
        if word(p1^) = $25ff then begin
          p1 := TPPointer({$ifdef win64} NativeInt(p1) + 6 + {$endif} TPInteger(NativeUInt(p1) + 2)^)^;
          FindModuleA(p1, rtl, s1);
          if rtl = HInstance then
            rtl := 0;
        end;
        {$ifdef ver120}
          vcl := FindBpl(rtl, 'vcl', 40, '@Forms@TApplication@HandleException$qqrp14System@TObject');
          if rtl = 0 then
            rtl := FindBpl(vcl, 'rtl', 40, '@System@FreeMem$qpv');
          clx := 0;
          fmx := 0;
        {$else}
          {$ifdef ver130}
            vcl := FindBpl(rtl, 'vcl', 50, '@Forms@TApplication@HandleException$qqrp14System@TObject');
            if rtl = 0 then
              rtl := FindBpl(vcl, 'rtl', 50, '@System@FreeMem$qpv');
            clx := 0;
            fmx := 0;
          {$else}
            {$ifdef ver140}
              vcl := FindBpl(rtl, 'vcl', 60, '@Forms@TApplication@HandleException$qqrp14System@TObject');
              if rtl = 0 then
                rtl := FindBpl(vcl, 'rtl', 60, '@System@FreeMem$qpv');
              clx := FindBpl(0, 'vclx', 60, '@Qforms@TApplication@HandleException$qqrp14System@TObject');
              fmx := 0;
            {$else}
              {$ifdef ver150}
                vcl := FindBpl(rtl, 'vcl', 70, '@Forms@TApplication@HandleException$qqrp14System@TObject');
                if rtl = 0 then
                  rtl := FindBpl(vcl, 'rtl', 70, '@System@FreeMem$qpv');
                clx := FindBpl(0, 'vclx', 70, '@Qforms@TApplication@HandleException$qqrp14System@TObject');
                fmx := 0;
              {$else}
                {$ifdef ver170}
                  vcl := FindBpl(rtl, 'vcl', 90, '@Forms@TApplication@HandleException$qqrp14System@TObject');
                  if rtl = 0 then
                    rtl := FindBpl(vcl, 'rtl', 90, '@System@FreeMem$qpv');
                  clx := FindBpl(0, 'vclx', 90, '@Qforms@TApplication@HandleException$qqrp14System@TObject');
                  fmx := 0;
                {$else}
                  {$ifdef ver180}
                    vcl := FindBpl(rtl, 'vcl', 100, '@Forms@TApplication@HandleException$qqrp14System@TObject');
                    if rtl = 0 then
                      rtl := FindBpl(vcl, 'rtl', 100, '@System@FreeMem$qpv');
                    clx := FindBpl(0, 'vclx', 100, '@Qforms@TApplication@HandleException$qqrp14System@TObject');
                    fmx := 0;
                  {$else}
                    {$ifdef ver200}
                      vcl := FindBpl(rtl, 'vcl', 120, '@Forms@TApplication@HandleException$qqrp14System@TObject');
                      if rtl = 0 then
                        rtl := FindBpl(vcl, 'rtl', 120, '@System@FreeMem$qpv');
                      clx := FindBpl(0, 'vclx', 120, '@Qforms@TApplication@HandleException$qqrp14System@TObject');
                      fmx := 0;
                    {$else}
                      {$ifdef ver210}
                        vcl := FindBpl(rtl, 'vcl', 140, '@Forms@TApplication@HandleException$qqrp14System@TObject');
                        if rtl = 0 then
                          rtl := FindBpl(vcl, 'rtl', 140, '@System@FreeMem$qpv');
                        clx := FindBpl(0, 'vclx', 140, '@Qforms@TApplication@HandleException$qqrp14System@TObject');
                        fmx := 0;
                      {$else}
                        {$ifdef ver220}
                          vcl := FindBpl(rtl, 'vcl', 150, '@Forms@TApplication@HandleException$qqrp14System@TObject');
                          if rtl = 0 then
                            rtl := FindBpl(vcl, 'rtl', 150, '@System@FreeMem$qpv');
                          clx := FindBpl(0, 'vclx', 150, '@Qforms@TApplication@HandleException$qqrp14System@TObject');
                          fmx := 0;
                        {$else}
                          {$ifdef ver230}
                            {$ifdef win64}
                              vcl := FindBpl(rtl, 'vcl', 160, '@Vcl@Forms@TApplication@HandleException$qqrrp14System@TObject');
                            {$else}
                              vcl := FindBpl(rtl, 'vcl', 160, '@Vcl@Forms@TApplication@HandleException$qqrp14System@TObject');
                            {$endif}
                            if rtl = 0 then
                              rtl := FindBpl(vcl, 'rtl', 160, '@System@FreeMemory$qpv');
                            {$ifdef win64}
                              clx := FindBpl(0, 'vclx', 160, '@Qforms@TApplication@HandleException$qqrrp14System@TObject');
                            {$else}
                              clx := FindBpl(0, 'vclx', 160, '@Qforms@TApplication@HandleException$qqrp14System@TObject');
                            {$endif}
                            {$ifdef win64}
                              fmx := FindBpl(0, 'fmx', 160, '@Fmx@Forms@TApplication@HandleException$qqrrp14System@TObject');
                            {$else}
                              fmx := FindBpl(0, 'fmx', 160, '@Fmx@Forms@TApplication@HandleException$qqrp14System@TObject');
                            {$endif}
                          {$else}
                            {$ifdef xe3}
                              {$ifdef ver240}ver := 240;{$else}
                              {$ifdef ver250}ver := 250;{$else}
                              {$ifdef ver260}ver := 260;{$else}
                              {$ifdef ver270}ver := 270;{$else}
                              {$ifdef ver280}ver := 280;{$else}
                              {$ifdef ver290}ver := 290;{$else}
                              {$ifdef ver300}ver := 300;{$else}
                              {$ifdef ver310}ver := 310;{$else}
                              {$ifdef ver320}ver := 320;{$else}
                                             ver := 330;{$endif}{$endif}{$endif}{$endif}{$endif}{$endif}{$endif}{$endif}{$endif}
                              {$ifdef win64}
                                vcl := FindBpl(rtl, 'vcl', ver, '_ZN3Vcl5Forms12TApplication15HandleExceptionEPN6System7TObjectE');
                              {$else}
                                vcl := FindBpl(rtl, 'vcl', ver, '@Vcl@Forms@TApplication@HandleException$qqrp14System@TObject');
                              {$endif}
                              if rtl = 0 then
                                {$ifdef win64}
                                  rtl := FindBpl(vcl, 'rtl', ver, '_ZN6System10FreeMemoryEPv');
                                {$else}
                                  rtl := FindBpl(vcl, 'rtl', ver, '@System@FreeMemory$qpv');
                                {$endif}
                              {$ifdef win64}
                                clx := FindBpl(0, 'vclx', ver, '@Qforms@TApplication@HandleException$qqrrp14System@TObject');
                              {$else}
                                clx := FindBpl(0, 'vclx', ver, '@Qforms@TApplication@HandleException$qqrp14System@TObject');
                              {$endif}
                              {$ifdef win64}
                                fmx := FindBpl(0, 'fmx', ver, '_ZN3Fmx5Forms12TApplication15HandleExceptionEPN6System7TObjectE');
                              {$else}
                                fmx := FindBpl(0, 'fmx', ver, '@Fmx@Forms@TApplication@HandleException$qqrp14System@TObject');
                              {$endif}
                            {$endif}
                          {$endif}
                        {$endif}
                      {$endif}
                    {$endif}
                  {$endif}
                {$endif}
              {$endif}
            {$endif}
          {$endif}
        {$endif}
        {$ifdef log}log('vcl: ' + IntToHexExA(vcl) + ', rtl: ' + IntToHexExA(rtl) +  ', clx: ' + IntToHexExA(clx) + ', fmx: ' + IntToHexExA(fmx) + ', ProcessModule: ' + IntToHexExA(GetModuleHandle(nil)));{$endif}
        if (@System_InitUnits = nil) and (rtl <> 0) then begin
          {$ifdef ver230}
            {$ifdef win64}
              SysUtils_ShowException := GetProcAddress(rtl, '@System@Sysutils@ShowException$qqrrp14System@TObjectrpv');
            {$else}
              SysUtils_ShowException := GetProcAddress(rtl, '@System@Sysutils@ShowException$qqrp14System@TObjectpv');
            {$endif}
          {$else}
            {$ifdef xe3}
              {$ifdef win64}
                SysUtils_ShowException := GetProcAddress(rtl, '_ZN6System8Sysutils13ShowExceptionEPNS_7TObjectEPv');
              {$else}
                SysUtils_ShowException := GetProcAddress(rtl, '@System@Sysutils@ShowException$qqrp14System@TObjectpv');
              {$endif}
            {$else}
              SysUtils_ShowException := GetProcAddress(rtl, '@Sysutils@ShowException$qqrp14System@TObjectpv');
            {$endif}
          {$endif}
          // is the RTL already hooked?
          if (SysUtils_ShowException <> nil) and (byte(SysUtils_ShowException^) <> $E9) then begin
            // no, it's not hooked yet
            {$ifdef ver230}
              {$ifdef win64}
                SysUtils_LoadPackage := GetProcAddress(rtl, '@System@Sysutils@LoadPackage$qqrrx20System@UnicodeString');
              {$else}
                SysUtils_LoadPackage := GetProcAddress(rtl, '@System@Sysutils@LoadPackage$qqrx20System@UnicodeString');
              {$endif}
              SysUtils_InitializePackage := GetProcAddress(rtl, '@System@Sysutils@InitializePackage$qqrui');
              {$ifdef win64}
                SysUtils_Exception_RaisingException := GetProcAddress(rtl, '@System@Sysutils@Exception@RaisingException$qqrrp23System@TExceptionRecord');
              {$else}
                SysUtils_Exception_RaisingException := GetProcAddress(rtl, '@System@Sysutils@Exception@RaisingException$qqrp23System@TExceptionRecord');
              {$endif}
              SysUtils_Exception_GetStackTrace := GetProcAddress(rtl, '@System@Sysutils@Exception@GetStackTrace$qqrv');
              SysUtils_Exception_Destroy := GetProcAddress(rtl, '@System@Sysutils@Exception@$bdtr$qqrv');
              SysUtils_AnsiStrAlloc := GetProcAddress(rtl, '@System@Sysutils@AnsiStrAlloc$qqrui');
              SysUtils_WideStrAlloc := GetProcAddress(rtl, '@System@Sysutils@WideStrAlloc$qqrui');
              Classes_CheckSynchronize := GetProcAddress(rtl, '@System@Classes@CheckSynchronize$qqri');
              {$ifdef win64}
                ci := ParseCode(GetProcAddress(rtl, '@System@@StartExe$qqrrp23System@PackageInfoTablerp17System@TLibModule'));
              {$else}
                ci := ParseCode(GetProcAddress(rtl, '@System@@StartExe$qqrp23System@PackageInfoTablep17System@TLibModule'));
              {$endif}
            {$else}
              {$ifdef xe3}
                {$ifdef win64}
                  SysUtils_LoadPackage := GetProcAddress(rtl, '_ZN6System8Sysutils11LoadPackageENS_13UnicodeStringE');
                  SysUtils_InitializePackage := GetProcAddress(rtl, '_ZN6System8Sysutils17InitializePackageEy');
                  SysUtils_Exception_RaisingException := GetProcAddress(rtl, '_ZN6System8Sysutils9Exception16RaisingExceptionEPNS_16TExceptionRecordE');
                  SysUtils_Exception_GetStackTrace := GetProcAddress(rtl, '_ZN6System8Sysutils9Exception13GetStackTraceEv');
                  SysUtils_Exception_Destroy := GetProcAddress(rtl, '_ZN6System8Sysutils9ExceptionD0Ev');
                  SysUtils_AnsiStrAlloc := GetProcAddress(rtl, '_ZN6System8Sysutils12AnsiStrAllocEj');
                  SysUtils_WideStrAlloc := GetProcAddress(rtl, '_ZN6System8Sysutils12WideStrAllocEj');
                  Classes_CheckSynchronize := GetProcAddress(rtl, '_ZN6System7Classes16CheckSynchronizeEi');
                  ci := ParseCode(GetProcAddress(rtl, '_ZN6System9_StartExeEPNS_16PackageInfoTableEPNS_10TLibModuleE'));
                {$else}
                  SysUtils_LoadPackage := GetProcAddress(rtl, '@System@Sysutils@LoadPackage$qqrx20System@UnicodeString');
                  SysUtils_InitializePackage := GetProcAddress(rtl, '@System@Sysutils@InitializePackage$qqrui');
                  SysUtils_Exception_RaisingException := GetProcAddress(rtl, '@System@Sysutils@Exception@RaisingException$qqrp23System@TExceptionRecord');
                  SysUtils_Exception_GetStackTrace := GetProcAddress(rtl, '@System@Sysutils@Exception@GetStackTrace$qqrv');
                  SysUtils_Exception_Destroy := GetProcAddress(rtl, '@System@Sysutils@Exception@$bdtr$qqrv');
                  SysUtils_AnsiStrAlloc := GetProcAddress(rtl, '@System@Sysutils@AnsiStrAlloc$qqrui');
                  SysUtils_WideStrAlloc := GetProcAddress(rtl, '@System@Sysutils@WideStrAlloc$qqrui');
                  Classes_CheckSynchronize := GetProcAddress(rtl, '@System@Classes@CheckSynchronize$qqri');
                  ci := ParseCode(GetProcAddress(rtl, '@System@@StartExe$qqrp23System@PackageInfoTablep17System@TLibModule'));
                {$endif}
              {$else}
                SysUtils_LoadPackage := GetProcAddress(rtl, '@Sysutils@LoadPackage$qqrx17System@AnsiString');
                {$ifdef ver120}
                  SysUtils_InitializePackage := GetProcAddress(rtl, '@Sysutils@InitializePackage$qqri');
                {$else}
                  SysUtils_InitializePackage := GetProcAddress(rtl, '@Sysutils@InitializePackage$qqrui');
                {$endif}
                {$ifdef xe}
                  SysUtils_Exception_RaisingException := GetProcAddress(rtl, '@Sysutils@Exception@RaisingException$qqrp23System@TExceptionRecord');
                {$else}
                  SysUtils_Exception_RaisingException := GetProcAddress(rtl, '@Sysutils@Exception@RaisingException$qqrp25Sysutils@TExceptionRecord');
                {$endif}
                SysUtils_Exception_GetStackTrace := GetProcAddress(rtl, '@Sysutils@Exception@GetStackTrace$qqrv');
                SysUtils_Exception_Destroy := GetProcAddress(rtl, '@Sysutils@Exception@$bdtr$qqrv');
                {$ifdef d2009}
                  SysUtils_AnsiStrAlloc := GetProcAddress(rtl, '@Sysutils@AnsiStrAlloc$qqrui');
                  SysUtils_WideStrAlloc := GetProcAddress(rtl, '@Sysutils@WideStrAlloc$qqrui');
                {$else}
                  SysUtils_AnsiStrAlloc := GetProcAddress(rtl, '@Sysutils@StrAlloc$qqrui');
                {$endif}
                {$ifdef d6}
                  {$ifdef d7}
                    Classes_CheckSynchronize := GetProcAddress(rtl, '@Classes@CheckSynchronize$qqri');
                  {$else}
                    Classes_CheckSynchronize := GetProcAddress(rtl, '@Classes@CheckSynchronize$qqrv');
                  {$endif}
                {$endif}
                {$ifdef d6}
                  ci := ParseCode(GetProcAddress(rtl, '@System@@StartExe$qqrp23System@PackageInfoTablep17System@TLibModule'));
                {$else}
                  ci := ParseCode(GetProcAddress(rtl, '@System@@StartExe$qqrv'));
                {$endif}
              {$endif}
            {$endif}
            b1 := {$ifdef win64} false {$else} true {$endif};
            while ci.IsValid and (ci.Opcode <> $C3) do begin
              if (ci.Target <> nil) and ci.RelTarget and (ci.TargetSize = 4) then
                if b1 then begin
                  b1 := false;
                  ci2 := ParseCode(ci.Target);
                  while ci2.IsValid and (ci2.Opcode <> $C3) do begin
                    if (ci2.Opcode = $C7) and (ci2.ModRm = $40) and
                       (TPByte(NativeUInt(ci2.Next) - 5)^ = $04) then begin  // mov dword ptr [eax+$04], xxxx
                      System_ExceptionHandler := TPPointer(NativeUInt(ci2.Next) - 4)^;
                      break;
                    end;
                    ci2 := ParseCode(ci2.Next);
                  end;
                end else begin
                  System_InitUnits := ci.Target;
                  ci := ParseCode(@System_InitUnits);
                  while ci.IsValid and (ci.Opcode <> $C3) do begin
                    if (ci.Target <> nil) and (ci.Opcode = $E8) and ci.RelTarget and (ci.TargetSize = 4) then begin
                      System_FinalizeUnits := ci.Target;
                      break;
                    end;
                    ci := ParseCode(ci.Next);
                  end;
                  break;
                end;
              ci := ParseCode(ci.Next);
            end;
          end else begin
            // the RTL is already hooked, so we don't do it again
            hookPackages := false;
            SysUtils_ShowException := nil;
          end;
        end;
        if hookPackages then begin
          if (Forms_TApplication_HandleException = nil) and (vcl <> 0) then begin
            {$ifdef ver230}
              {$ifdef win64}
                Forms_TApplication_HandleException := GetProcAddress(vcl, '@Vcl@Forms@TApplication@HandleException$qqrrp14System@TObject');
                Forms_TApplication_ShowException   := GetProcAddress(vcl, '@Vcl@Forms@TApplication@ShowException$qqrrp25System@Sysutils@Exception');
              {$else}
                Forms_TApplication_HandleException := GetProcAddress(vcl, '@Vcl@Forms@TApplication@HandleException$qqrp14System@TObject');
                Forms_TApplication_ShowException   := GetProcAddress(vcl, '@Vcl@Forms@TApplication@ShowException$qqrp25System@Sysutils@Exception');
              {$endif}
            {$else}
              {$ifdef xe3}
                {$ifdef win64}
                  Forms_TApplication_HandleException := GetProcAddress(vcl, '_ZN3Vcl5Forms12TApplication15HandleExceptionEPN6System7TObjectE');
                  Forms_TApplication_ShowException   := GetProcAddress(vcl, '_ZN3Vcl5Forms12TApplication13ShowExceptionEPN6System8Sysutils9ExceptionE');
                {$else}
                  Forms_TApplication_HandleException := GetProcAddress(vcl, '@Vcl@Forms@TApplication@HandleException$qqrp14System@TObject');
                  Forms_TApplication_ShowException   := GetProcAddress(vcl, '@Vcl@Forms@TApplication@ShowException$qqrp25System@Sysutils@Exception');
                {$endif}
              {$else}
                Forms_TApplication_HandleException := GetProcAddress(vcl, '@Forms@TApplication@HandleException$qqrp14System@TObject');
                Forms_TApplication_ShowException   := GetProcAddress(vcl, '@Forms@TApplication@ShowException$qqrp18Sysutils@Exception');
              {$endif}
            {$endif}
          end;
          if (Qforms_TApplication_HandleException = nil) and (clx <> 0) then begin
            {$ifdef win64}
              Qforms_TApplication_HandleException := GetProcAddress(clx, '@Qforms@TApplication@HandleException$qqrrp14System@TObject');
              Qforms_TApplication_ShowException   := GetProcAddress(clx, '@Qforms@TApplication@ShowException$qqrrp18Sysutils@Exception');
            {$else}
              Qforms_TApplication_HandleException := GetProcAddress(clx, '@Qforms@TApplication@HandleException$qqrp14System@TObject');
              Qforms_TApplication_ShowException   := GetProcAddress(clx, '@Qforms@TApplication@ShowException$qqrp18Sysutils@Exception');
            {$endif}
          end;
          if (FMX_TApplication_HandleException = nil) and (fmx <> 0) then begin
            {$ifdef win64}
              {$ifdef ver230}
                FMX_TApplication_HandleException := GetProcAddress(fmx, '@Fmx@Forms@TApplication@HandleException$qqrrp14System@TObject');
                FMX_TApplication_ShowException   := GetProcAddress(fmx, '@Fmx@Forms@TApplication@ShowException$qqrrp25System@Sysutils@Exception');
              {$else}
                FMX_TApplication_HandleException := GetProcAddress(fmx, '_ZN3Fmx5Forms12TApplication15HandleExceptionEPN6System7TObjectE');
                FMX_TApplication_ShowException   := GetProcAddress(fmx, '_ZN3Fmx5Forms12TApplication13ShowExceptionEPN6System8Sysutils9ExceptionE');
              {$endif}
            {$else}
              FMX_TApplication_HandleException := GetProcAddress(fmx, '@Fmx@Forms@TApplication@HandleException$qqrp14System@TObject');
              FMX_TApplication_ShowException   := GetProcAddress(fmx, '@Fmx@Forms@TApplication@ShowException$qqrp25System@Sysutils@Exception');
            {$endif}
          end;
        end;
      end;
      {$ifdef log}
        log('Forms_TApplication_HandleException: '              + IntToHexExA(NativeUInt(Forms_TApplication_HandleException             )));
        log('Forms_TApplication_ShowException: '                + IntToHexExA(NativeUInt(Forms_TApplication_ShowException               )));
        log('Qforms_TApplication_HandleException: '             + IntToHexExA(NativeUInt(Qforms_TApplication_HandleException            )));
        log('Qforms_TApplication_ShowException: '               + IntToHexExA(NativeUInt(Qforms_TApplication_ShowException              )));
        log('FMX_TApplication_HandleException: '                + IntToHexExA(NativeUInt(FMX_TApplication_HandleException               )));
        log('FMX_TApplication_ShowException: '                  + IntToHexExA(NativeUInt(FMX_TApplication_ShowException                 )));
        log('SysUtils_ShowException: '                          + IntToHexExA(NativeUInt(SysUtils_ShowException                         )));
        log('SysUtils_LoadPackage: '                            + IntToHexExA(NativeUInt(SysUtils_LoadPackage                           )));
        log('SysUtils_InitializePackage: '                      + IntToHexExA(NativeUInt(@SysUtils_InitializePackage                    )));
        log('SysUtils_Exception_GetStackTrace: '                + IntToHexExA(NativeUInt(SysUtils_Exception_GetStackTrace               )));
        log('SysUtils_Exception_Destroy: '                      + IntToHexExA(NativeUInt(SysUtils_Exception_Destroy                     )));
        log('SysUtils_AnsiStrAlloc: '                           + IntToHexExA(NativeUInt(@SysUtils_AnsiStrAlloc                         )));
        log('SysUtils_WideStrAlloc: '                           + IntToHexExA(NativeUInt(@SysUtils_WideStrAlloc                         )));
        log('Classes_CheckSynchronize: '                        + IntToHexExA(NativeUInt(Classes_CheckSynchronize                       )));
        log('CGIApp_TCGIApplication_CGIHandleException: '       + IntToHexExA(NativeUInt(CGIApp_TCGIApplication_CGIHandleException      )));
        log('ISAPIApp_TISAPIApplication_ISAPIHandleException: ' + IntToHexExA(NativeUInt(ISAPIApp_TISAPIApplication_ISAPIHandleException)));
        log('HttpExtensionProcNext: '                           + IntToHexExA(NativeUInt(@HttpExtensionProcNext                         )));
        log('@System_InitUnits: '                               + IntToHexExA(NativeUInt(@System_InitUnits                              )));
        log('@System_FinalizeUnits: '                           + IntToHexExA(NativeUInt(@System_FinalizeUnits                          )));
        log('System_ExceptionHandler: '                         + IntToHexExA(NativeUInt(System_ExceptionHandler                        )));
        log('System_runErrMsg: '                                + IntToHexExA(NativeUInt(System_runErrMsg                               )));
        {$ifndef win64}{$ifdef bcb}
          log('BcbExceptionHandler: '                             + IntToHexExA(NativeUInt(BcbExceptionHandler                            )));
          log('BcbThrowExceptionLDTC: '                           + IntToHexExA(NativeUInt(BcbThrowExceptionLDTC                          )));
          log('BcbInitExceptBlockLDTC: '                          + IntToHexExA(NativeUInt(BcbInitExceptBlockLDTC                         )));
          log('BcbOrgMalloc: '                                    + IntToHexExA(NativeUInt(BcbOrgMalloc                                   )));
          log('BcbCallTerminate: '                                + IntToHexExA(NativeUInt(BcbCallTerminate                               )));
          log('BcbVclClearEH: '                                   + IntToHexExA(NativeUInt(BcbVclClearEH                                  )));
        {$endif}{$endif}
      {$endif}
      {$ifdef log}log('hook system exception procedures');{$endif}
      {$ifndef win64}
        PExceptObjProc := @ExceptObjProc;
        if System_ExceptionHandler <> nil then
          PatchJmp(System_ExceptionHandler, @InterceptExceptionHandler);
      {$endif}
      if Forms_TApplication_HandleException <> nil then
        PatchJmp(Forms_TApplication_HandleException, @InterceptAHandleExcept);
      if Forms_TApplication_ShowException <> nil then
        PatchJmp(Forms_TApplication_ShowException, @InterceptAShowExcept);
      if Qforms_TApplication_HandleException <> nil then
        PatchJmp(Qforms_TApplication_HandleException, @InterceptAHandleExcept);
      if Qforms_TApplication_ShowException <> nil then
        PatchJmp(Qforms_TApplication_ShowException, @InterceptAShowExcept);
      if FMX_TApplication_HandleException <> nil then
        PatchJmp(FMX_TApplication_HandleException, @InterceptAHandleExcept);
      if FMX_TApplication_ShowException <> nil then
        PatchJmp(FMX_TApplication_ShowException, @InterceptAShowExcept);
      if SysUtils_ShowException <> nil then
        PatchJmp(SysUtils_ShowException, @InterceptSShowExcept);
      if CGIApp_TCGIApplication_CGIHandleException <> nil then
        PatchJmp(CGIApp_TCGIApplication_CGIHandleException, @InterceptCGIHandleException);
      if ISAPIApp_TISAPIApplication_ISAPIHandleException <> nil then
        PatchJmp(ISAPIApp_TISAPIApplication_ISAPIHandleException, @InterceptISAPIHandleException);
      {$ifdef win64}
        PatchJmp(System_UnhandledException, @InterceptUnhandledException);
      {$else}
        if @HttpExtensionProcNext <> nil then begin
          AmHttpServer := true;
          New(IRSection);
          InitializeCriticalSection(IRSection^);
        end;
      {$endif}
      if (SysUtils_LoadPackage <> nil) and (@SysUtils_InitializePackage <> nil) then begin
        fi := ParseFunction(SysUtils_LoadPackage);
        if length(fi.FarCalls) = 1 then
          SysUtils_LoadPackage := fi.FarCalls[0].Target;
        fi := ParseFunction(@SysUtils_InitializePackage);
        if length(fi.FarCalls) = 1 then
          SysUtils_InitializePackage := fi.FarCalls[0].Target;
        ci := ParseCode(SysUtils_LoadPackage);
        while not (ci.Opcode in [$C2, $C3]) do begin
          if (ci.Target <> nil) and (ci.Target = @SysUtils_InitializePackage) then begin
            if (ci.TargetSize = 4) and ci.RelTarget then begin
              {$ifdef log}log('hook SysUtils.LoadPackage''s call to InitializePackage');{$endif}
              PatchInt(ci.PTarget, NativeInt(@InterceptInitializePackage) - NativeInt(ci.Next));
            end;
            break;
          end;
          ci := ParseCode(ci.Next);
        end;
      end;
      {$ifdef d6}
        if Classes_CheckSynchronize <> nil then begin
          p1 := @AcquireExceptionObject;
          if word(p1^) = $25ff then
            p1 := TPPointer({$ifdef win64} NativeInt(p1) + 6 + {$endif} TPInteger(NativeUInt(p1) + 2)^)^;
          ci := ParseCode(Classes_CheckSynchronize);
          while not (ci.Opcode in [$C2, $C3]) do begin
            if (ci.Target <> nil) and (ci.Target = p1) then begin
              if (ci.TargetSize = 4) and ci.RelTarget then begin
                {$ifdef log}log('hook Classes.CheckSynchronize''s call to AcquireExceptionObject');{$endif}
                PatchInt(ci.PTarget, NativeInt(@InterceptSynchronize) - NativeInt(ci.Next));
              end;
              break;
            end;
            ci := ParseCode(ci.Next);
          end;
        end;
      {$endif}
      {$ifdef d6}
        ci := ParseCode(System_Halt0);
        b1 := false;
        while not (ci.Opcode in [$C2, $C3]) do begin
          if ci.RelTarget and (ci.TargetSize = 4) and (ci.Target <> nil) then
            if b1 then begin
              {$ifdef log}log('hook System.Halt0''s call to WriteErrorMessage');{$endif}
              PatchInt(ci.PTarget, NativeInt(@InterceptWriteErrorMessage) - NativeInt(ci.Next));
              break;
            end else
              b1 := true;
          ci := ParseCode(ci.Next);
        end;
      {$else}
        MessageBox := SolveW9xDebugMode(ParseCode(@MessageBoxA).Target);
        b1 := false;
        b2 := false;
        ci := ParseCode(System_Halt0);
        while not (ci.Opcode in [$C2, $C3]) do begin
          if ci.Target <> nil then
            if (ci.Target = System_Write0CString) and (not b1) then begin
              if (ci.TargetSize = 4) and ci.RelTarget then begin
                {$ifdef log}log('hook System.Halt0''s call to WriteLn');{$endif}
                PatchInt(ci.PTarget, NativeInt(@InterceptHalt0WriteLn) - NativeInt(ci.Next));
              end;
              if b2 then break;
              b1 := true;
            end else
              if not b2 then begin
                p1 := ParseCode(ci.Target).Target;
                if p1 <> nil then begin
                  if (GetVersion and $80000000 <> 0) and (NativeUInt(p1) > $80000000) and (TPByte(p1)^ = $68) then  // w9x debug mode?
                    p1 := TPPointer(NativeUInt(p1) + 1)^;
                  if p1 = MessageBox then begin
                    if (ci.TargetSize = 4) and ci.RelTarget then begin
                      {$ifdef log}log('hook System.Halt0''s call to MessageBox');{$endif}
                      PatchInt(ci.PTarget, NativeInt(@InterceptHalt0MessageBox) - NativeInt(ci.Next));
                    end;
                    if b1 then break;
                    b2 := true;
                  end;
                end;
              end;
          ci := ParseCode(ci.Next);
        end;
      {$endif}
      ci := ParseCode(System_Halt0);
      while not (ci.Opcode in [$C2, $C3]) do begin
        if (ci.Target <> nil) and (ci.Target = @System_FinalizeUnits) then begin
          if (ci.TargetSize = 4) and ci.RelTarget then begin
            {$ifdef log}log('hook System.Halt0''s call to FinalizeUnits');{$endif}
            PatchInt(ci.PTarget, NativeInt(@InterceptHalt0FinalizeUnits) - NativeInt(ci.Next));
          end;
          break;
        end;
        ci := ParseCode(ci.Next);
      end;
      if (@System_InitUnits <> nil) and (@System_FinalizeUnits <> nil) then begin
        ci := ParseCode(@System_InitUnits);
        while not (ci.Opcode in [$C2, $C3]) do begin
          if ci.Target = @System_FinalizeUnits then begin
            if (ci.TargetSize = 4) and ci.RelTarget then begin
              {$ifdef log}log('hook System.InitUnits'' call to FinalizeUnits');{$endif}
              PatchInt(ci.PTarget, NativeInt(@InitUnitsCrash) - NativeInt(ci.Next));
            end;
            break;
          end;
          ci := ParseCode(ci.Next);
        end;
      end;
      if @System_FinalizeUnits <> nil then begin
        ci := ParseCode(@System_FinalizeUnits);
        while not (ci.Opcode in [$C2, $C3]) do begin
          if ci.Target = @System_FinalizeUnits then begin
            if (ci.TargetSize = 4) and ci.RelTarget then begin
              {$ifdef log}log('hook System.FinalizeUnits'' call to FinalizeUnits');{$endif}
              PatchInt(ci.PTarget, NativeInt(@FinalizeUnitsCrash) - NativeInt(ci.Next));
            end;
            break;
          end;
          ci := ParseCode(ci.Next);
        end;
      end;
      {$ifdef win64}
        ci := ParseCode(System_DelphiExceptionHandler);
        if ci.Opcode = $55 then begin
          ci := ParseCode(ci.Next);
          if ci.Opcode = $53 then begin
            ci := ParseCode(ci.Next);
            if (TPByte(ci.This)^ = $48) and (ci.Opcode = $81) and (ci.ModRm = $ec) and
               (TPCardinal(System_DelphiExceptionHandler)^ = TPCardinal(@DelphiExceptionHandlerNext)^) and
               (TPAByte(System_DelphiExceptionHandler)[4] = TPAByte(@DelphiExceptionHandlerNext)[4]) then begin
              i1 := PosPCharA(#$ef#$cd#$ab#$90#$78#$56#$34#$12, @DelphiExceptionHandlerNext, 8, 32);
              if (i1 > 0) and VirtualProtect(@DelphiExceptionHandlerNext, 32, PAGE_EXECUTE_READWRITE, c1) then begin
                TPCardinal(NativeUInt(@DelphiExceptionHandlerNext) + 5)^ := TPCardinal(NativeUInt(ci.This) + 3)^;
                TPPointer(NativeUInt(@DelphiExceptionHandlerNext) + i1)^ := ci.Next;
                VirtualProtect(@DelphiExceptionHandlerNext, 32, c1, c1);
                PatchJmp(System_DelphiExceptionHandler, @DelphiExceptionHandlerCallback);
              end;
            end;
          end;
        end;
        PExceptObjProc2 := @ExceptObjProc;
        ci := ParseCode(System_DelphiExceptionHandler);
        while ci.IsValid and
              ((ci.Opcode <> $ff) or (ci.ModRm <> $15) or (pointer(NativeUInt(ci.Next) + TPInteger(NativeUInt(ci.This) + 2)^) <> @ExceptObjProc)) and
              (not (ci.Opcode in [$c2, $c3])) do begin
          if (MyExceptObjProc64_Context = 0) and (ci.Opcode = $89) and (ci.ModRm = $85) then
            MyExceptObjProc64_Context := TPCardinal(NativeUInt(ci.This) + 3)^;
          ci := ParseCode(ci.Next);
        end;
        if ci.Opcode = $ff then begin
          {$ifdef log}log('hook System.DelphiExceptionHandler''s call to ExceptObjProc');{$endif}
          ci := ParseCode(ci.This);
          PatchInt(pointer(NativeUInt(ci.This) + 2), NativeInt(@PMyExceptObjProc64) - NativeInt(ci.Next));
        end;
      {$else}
        ci := ParseCode(System_HandleAnyException);
        while ci.IsValid and
              ((ci.Opcode <> $8b) or (ci.ModRm <> $15) or (TPPointer(NativeUInt(ci.This) + 2)^ <> @ExceptObjProc)) and
              (not (ci.Opcode in [$c2, $c3])) do
          ci := ParseCode(ci.Next);
        if ci.Opcode = $8b then begin
          {$ifdef log}log('hook System.HandleAnyException''s call to ExceptObjProc');{$endif}
          PatchInt(pointer(NativeUInt(ci.This) + 2), NativeInt(@PMyExceptObjProc1));
        end;
        ci := ParseCode(System_HandleOnException);
        while ci.IsValid and
              ((ci.Opcode <> $ff) or (ci.ModRm <> $15) or (TPPointer(NativeUInt(ci.This) + 2)^ <> @ExceptObjProc)) and
              (not (ci.Opcode in [$c2, $c3])) do
          ci := ParseCode(ci.Next);
        if ci.Opcode = $ff then begin
          {$ifdef log}log('hook System.HandleOnException''s call to ExceptObjProc');{$endif}
          PatchInt(pointer(NativeUInt(ci.This) + 2), NativeInt(@PMyExceptObjProc2));
        end;
        {$ifdef d6}
          RaiseExceptionProc2 := RaiseExceptionProc;
        {$endif}
        ci := ParseCode(System_RaiseExcept);
        {$ifdef d6}
          while ci.IsValid and
                ((ci.Opcode <> $ff) or (ci.ModRm <> $25)) and
                (not (ci.Opcode in [$c2, $c3])) do
            ci := ParseCode(ci.Next);
          if ci.Opcode = $ff then begin
            {$ifdef log}log('hook System.RaiseExcept''s call to RaiseExceptionProc');{$endif}
            PatchInt(pointer(NativeUInt(ci.This) + 2), NativeInt(@PMyRaiseExceptProc));
          end;
        {$else}
          while ci.IsValid and (ci.Opcode <> $e9) and (not (ci.Opcode in [$c2, $c3])) do
            ci := ParseCode(ci.Next);
          if ci.Opcode = $e9 then begin
            {$ifdef log}log('hook System.RaiseExcept''s call to RaiseException');{$endif}
            PatchInt(pointer(NativeUInt(ci.This) + 1), integer(NativeUInt(@MyRaiseExceptProc) - NativeUInt(ci.Next)));
          end;
        {$endif}
        p1 := System_HandleAutoException;
        ci := ParseCode(p1);
        while ci.IsValid and (not ci.Call) do
          ci := ParseCode(ci.Next);
        System_FpuInit := ci.Target;
        PatchJmp(p1, @InterceptHandleAutoException);
      {$endif}
      ci := ParseCode(@TObject.Free);
      if ci.Target <> nil then
           p1 := ci.Target
      else p1 := @TObject.Free;
      ci := ParseCode(System_DoneExcept);
      while not (ci.Opcode in [$C2, $C3]) do begin
        if ci.Target = p1 then begin
          if (ci.TargetSize = 4) and ci.RelTarget then begin
            {$ifdef log}log('hook System.DoneExcept''s call to TObject.Free');{$endif}
            PatchInt(ci.PTarget, NativeInt(@InterceptFreeExceptObject) - NativeInt(ci.Next));
          end;
          break;
        end;
        ci := ParseCode(ci.Next);
      end;
      PatchJmp(System_ClassDestroy, @InterceptClassDestroy);
      {$ifdef d2009}
        if (SysUtils_Exception_RaisingException <> nil) and (SysUtils_Exception_Destroy <> nil) then begin
          PatchJmp(SysUtils_Exception_RaisingException, @HookExceptionRaisingException);
          PatchJmp(SysUtils_Exception_Destroy,          @MadException.Destroy         );
          if SysUtils_Exception_GetStackTrace <> nil then
            PatchJmp(SysUtils_Exception_GetStackTrace,    @HookExceptionGetStackTrace   );
          MadException.CleanUpStackInfoProc := OnExceptionCleanupStack;
        end;
      {$endif}
      FlushInstructionCache(GetCurrentProcess, nil, 0);
      InitHandleExceptionThread;
      InitFireHandlers;
      p1 := @BeginThread;
      if word(p1^) = $25ff then
        p1 := TPPointer({$ifdef win64} NativeInt(p1) + 6 + {$endif} TPInteger(NativeUInt(p1) + 2)^)^;
      BeginThread_Begin := NativeUInt(p1);
      fi := ParseFunction(p1);
      if fi.IsValid then
        BeginThread_End := NativeUInt(fi.CodeBegin) + NativeUInt(fi.CodeLen);
      if (HInstance = GetModuleHandle(nil)) or AmMeBpl then
        InitCreateThreadHook(mySettings);
      {$ifndef win64}{$ifdef bcb}
        HookBcbExceptions(hookPackages);
      {$endif}{$endif}
      if mySettings.CheckForFreeze then begin
        FreezeTimeout := mySettings.FreezeTimeout;
        InitAntiFreeze;
      end;
      AllocOutOfMemoryInsurance;
    end;
    {$ifndef win64}
      if @InterceptHttpExtensionProc = nil then ;
    {$endif}
  end else begin
    // madExcept is not enabled, but let's at least initialize a bit
    tl := GetThreadList;
    if tl <> nil then
         ProcessMainThreadId := tl[0]
    else ProcessMainThreadId := MainThreadId;
    mySettings := nil;
  end;
  {$ifdef log}unindentLog;{$endif}
end;

procedure FinalizeMadExcept;
begin
  if meSettingsBuf <> nil then 
    CloseHandleExceptionThread;
end;

procedure Close;
var section : PRTLCriticalSection;
    c1      : THandle;
begin
  {$ifdef log}
    if madExceptBuf <> nil then
         log('Close, module: ' + AnsiString(ModuleName(HInstance)) + ', ' + 'refCount: ' + IntToStrExA(madExceptBuf.referenceCount))
    else log('Close, module: ' + AnsiString(ModuleName(HInstance)));
    indentLog;
  {$endif}
  if meSettingsBuf <> nil then begin
    UninstallUnhandledExceptionFilter;
    try
      FreePatches;
    except end;
    CloseAntiFreeze;
    CloseMessageHooks;
    CloseCreateThreadHook;
    CloseFireHandlers;
    CloseHandleExceptionThread;
    if madExceptBuf <> nil then begin
      if InterlockedDecrement(madExceptBuf.referenceCount) = 0 then begin
        SetThreadInfo(GetCurrentThreadId, 0, '', '', nil, 0);
        CloseHandle(madExceptBuf.mapHandle       );
        CloseHandle(madExceptBuf.antiFreezeMutex );
        CloseHandle(madExceptBuf.threadNamesMutex);
      end;
      UnmapViewOfFile(madExceptBuf);
      madExceptBuf := nil;
    end;
    if MainThreadSE <> 0 then begin
      c1 := MainThreadSE;
      MainThreadSE := 0;
      SetEvent(c1);
      CloseHandle(c1);
    end;
    if OtherThreadsSE <> 0 then begin
      c1 := OtherThreadsSE;
      OtherThreadsSE := 0;
      SetEvent(c1);
      CloseHandle(c1);
    end;
    if SuspendSection <> nil then begin
      section := SuspendSection;
      SuspendSection := nil;
      DeleteCriticalSection(section^);
      Dispose(section);
    end;
    FreeOutOfMemoryInsurance;
  end;
  if HandlerSection <> nil then begin
    section := HandlerSection;
    HandlerSection := nil;
    DeleteCriticalSection(section^);
    Dispose(section);
  end;
  {$ifndef win64}
    if IRSection <> nil then begin
      section := IRSection;
      IRSection := nil;
      DeleteCriticalSection(section^);
      Dispose(section);
    end;
  {$endif}
  if meSettingsBuf <> nil then
    UnlistMeSettingsModule(HInstance);
  {$ifdef win64}
    if madTraceProcessMap <> 0 then begin
      CloseHandle(madTraceProcessMap);
      madTraceProcessMap := 0;
    end;
  {$endif}
  DeleteCriticalSection(OutOfMemoryInsuranceSection);
  DeleteCriticalSection(PatchSection);
  {$ifdef log}unindentLog;{$endif}
end;

// ***************************************************************

initialization
  IsMultiThread := true;
  InitHInstance;
  AddPtr(@SysUtils_AnsiStrAlloc, HInstance);
  AddPtr(@SysUtils_WideStrAlloc, HInstance);
  {$ifndef win64}
    if DelphiDebugMm then
      StartDebugMm(HInstance, CrashOnOverrun);
    if ReportLeaks then
      StartLeakChecking_(HInstance, false);
  {$endif}
  {$ifdef log}
    log('initialization');
    indentLog;
    meLog_ := log;
    meIndentLog_ := IndentLog;
    meUnindentLog_ := UnindentLog;
  {$endif}
  InitTryExceptFinally;
  if GetProcAddress(HInstance, 'GetLeakReport') = nil then
    CheckRestart;
  ClearTempPath;
  AmInMeInit := true;
    Init;
  AmInMeInit := false;
  {$ifdef log}unindentLog;{$endif}
finalization
  {$ifdef log}log('finalization'); indentLog;{$endif}
  try
    Close;
    {$ifndef win64}
      if AmMeBpl then
        UnloadLeakModule(GetModuleHandle(nil))
      else
        UnloadLeakModule(HInstance);
    {$endif}
  except end;
  {$ifdef log}unindentLog;{$endif}
end.
