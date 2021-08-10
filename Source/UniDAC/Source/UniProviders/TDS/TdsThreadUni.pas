//////////////////////////////////////////////////
//  SecureBridge Components
//  Copyright © 2007-2020 Devart. All right reserved.
//////////////////////////////////////////////////
{$I Tds.inc}
unit TdsThreadUni;
interface
uses
{$IFDEF MSWINDOWS}
Windows,Messages,
{$ENDIF}
Classes,SysUtils,SyncObjs,
{$IFDEF VER17P}
Types,
{$ENDIF}
CRTypes,CRFunctions,
{$IFNDEF UNIDACPRO}
TdsSSLConsts,TdsUtils;
{$ELSE}
TdsSSLConstsUni,TdsUtilsUni;
{$ENDIF}
type
{$IFDEF MSWINDOWS}
O0CC0CO0Q0=class(TComponent)
private
OOCC0CO0Q0:Cardinal;
OQCC0CO0Q0:HWND;
OCCC0CO0Q0:TNotifyEvent;
O0000CO0Q0:Boolean;
procedure OO000CO0Q0;
procedure OQ000CO0Q0(OC000CO0Q0:Boolean);
procedure O0O00CO0Q0(OOO00CO0Q0:Cardinal);
procedure OQO00CO0Q0(OCO00CO0Q0:TNotifyEvent);
protected
procedure O0Q00CO0Q0;dynamic;
public
constructor Create(OQQ00CO0Q0:TComponent);override;
destructor Destroy;override;
published
property OQC00CO0Q0:Boolean read O0000CO0Q0 write OQ000CO0Q0 default True;
property OCC00CO0Q0:Cardinal read OOCC0CO0Q0 write O0O00CO0Q0 default 1000;
property O00O0CO0Q0:TNotifyEvent read OCCC0CO0Q0 write OQO00CO0Q0;
end;
{$ENDIF}
OO0O0CO0Q0=class(TThread)
private
OQ0O0CO0Q0:TEvent;
OC0O0CO0Q0:Cardinal;
O0OO0CO0Q0:TNotifyEvent;
OOOO0CO0Q0:Boolean;
procedure OQOO0CO0Q0(OC000CO0Q0:Boolean);
procedure OCOO0CO0Q0(OOO00CO0Q0:Cardinal);
procedure O0QO0CO0Q0(OCO00CO0Q0:TNotifyEvent);
procedure OOQO0CO0Q0;
protected
procedure Execute;override;
public
constructor Create(OQQ00CO0Q0:TComponent);
destructor Destroy;override;
property OOCO0CO0Q0:Boolean read OOOO0CO0Q0 write OQOO0CO0Q0 default True;
property OQCO0CO0Q0:Cardinal read OC0O0CO0Q0 write OCOO0CO0Q0 default 1000;
property OCCO0CO0Q0:TNotifyEvent read O0OO0CO0Q0 write O0QO0CO0Q0;
end;
O00QCCO0Q0=class
private
{$IFDEF MSWINDOWS}
OO0QCCO0Q0:O0CC0CO0Q0;
{$ENDIF}
OQ0QCCO0Q0:OO0O0CO0Q0;
function OC0QCCO0Q0:Boolean;
procedure O0OQCCO0Q0(OC000CO0Q0:Boolean);
function OOOQCCO0Q0:Cardinal;
procedure OQOQCCO0Q0(OOO00CO0Q0:Cardinal);
function OCOQCCO0Q0:TNotifyEvent;
procedure O0QQCCO0Q0(OCO00CO0Q0:TNotifyEvent);
public
constructor Create(OQQ00CO0Q0:TComponent);
destructor Destroy;override;
property OCQQCCO0Q0:Boolean read OC0QCCO0Q0 write O0OQCCO0Q0;
property O0CQCCO0Q0:Cardinal read OOOQCCO0Q0 write OQOQCCO0Q0;
property OOCQCCO0Q0:TNotifyEvent read OCOQCCO0Q0 write O0QQCCO0Q0;
end;
OQCQCCO0Q0=class
private
{$IFDEF MSWINDOWS}
OCCQCCO0Q0:O0CC0CO0Q0;
{$ENDIF}
O00CCCO0Q0:TThread;
OO0CCCO0Q0:boolean;
OQ0CCCO0Q0:TCriticalSection;
OC0CCCO0Q0:TEvent;
O0OCCCO0Q0:TEvent;
OOOCCCO0Q0:array of TMethod;
OQOCCCO0Q0:TMethod;
OCOCCCO0Q0:TThreadID;
O0QCCCO0Q0:integer;
protected
procedure OOQCCCO0Q0;
procedure OCQCCCO0Q0(O0CCCCO0Q0:boolean);
procedure OOCCCCO0Q0(OQCCCCO0Q0:TObject);
public
constructor Create;
destructor Destroy;override;
procedure OC00CCO0Q0(O0O0CCO0Q0:TThreadMethod);
procedure OQO0CCO0Q0(OCO0CCO0Q0:TThreadMethod);
end;
OOQ0CCO0Q0=class
protected
OQQ0CCO0Q0:O0QQO0QOQ0;
procedure OCQ0CCO0Q0;virtual;abstract;
procedure O0C0CCO0Q0;overload;
public
destructor Destroy;override;
procedure O0C0CCO0Q0(OQC0CCO0Q0:O0QQO0QOQ0);overload;
end;
procedure OCC0CCO0Q0;
procedure O00OCCO0Q0(O0O0CCO0Q0:TThreadMethod);
procedure OO0OCCO0Q0(OCO0CCO0Q0:TThreadMethod);
var
OQ0OCCO0Q0:boolean;
implementation
type
OC0OCCO0Q0=class(TThread)
private
{$IFDEF AUTOREFCOUNT}[weak]{$ENDIF}
O0OOCCO0Q0:OQCQCCO0Q0;
protected
procedure Execute;override;
public
constructor Create(OQQ00CO0Q0:OQCQCCO0Q0);
destructor Destroy;override;
end;
var
O0QOCCO0Q0:TCRThreadList;
OOQOCCO0Q0:OQCQCCO0Q0;
OQQOCCO0Q0:TCriticalSection;
constructor O00QCCO0Q0.Create(OQQ00CO0Q0:TComponent);
begin
inherited Create;
{$IFDEF MSWINDOWS}
if not IsConsole then
OO0QCCO0Q0:=O0CC0CO0Q0.Create(OQQ00CO0Q0)
else
{$ENDIF}
OQ0QCCO0Q0:=OO0O0CO0Q0.Create(OQQ00CO0Q0);
end;
destructor O00QCCO0Q0.Destroy;
begin
{$IFDEF MSWINDOWS}
OO0QCCO0Q0.Free;
{$ENDIF}
OQ0QCCO0Q0.Free;
inherited;
end;
function O00QCCO0Q0.OC0QCCO0Q0:Boolean;
begin
{$IFDEF MSWINDOWS}
if OO0QCCO0Q0<>nil then
Result:=OO0QCCO0Q0.OQC00CO0Q0
else
{$ENDIF}
Result:=OQ0QCCO0Q0.OOCO0CO0Q0;
end;
procedure O00QCCO0Q0.O0OQCCO0Q0(OC000CO0Q0:Boolean);
begin
{$IFDEF MSWINDOWS}
if OO0QCCO0Q0<>nil then
OO0QCCO0Q0.OQC00CO0Q0:=OC000CO0Q0
else
{$ENDIF}
OQ0QCCO0Q0.OOCO0CO0Q0:=OC000CO0Q0;
end;
function O00QCCO0Q0.OOOQCCO0Q0:Cardinal;
begin
{$IFDEF MSWINDOWS}
if OO0QCCO0Q0<>nil then
Result:=OO0QCCO0Q0.OCC00CO0Q0
else
{$ENDIF}
Result:=OQ0QCCO0Q0.OQCO0CO0Q0;
end;
procedure O00QCCO0Q0.OQOQCCO0Q0(OOO00CO0Q0:Cardinal);
begin
{$IFDEF MSWINDOWS}
if OO0QCCO0Q0<>nil then
OO0QCCO0Q0.OCC00CO0Q0:=OOO00CO0Q0
else
{$ENDIF}
OQ0QCCO0Q0.OQCO0CO0Q0:=OOO00CO0Q0;
end;
function O00QCCO0Q0.OCOQCCO0Q0:TNotifyEvent;
begin
{$IFDEF MSWINDOWS}
if OO0QCCO0Q0<>nil then
Result:=OO0QCCO0Q0.O00O0CO0Q0
else
{$ENDIF}
Result:=OQ0QCCO0Q0.OCCO0CO0Q0;
end;
procedure O00QCCO0Q0.O0QQCCO0Q0(OCO00CO0Q0:TNotifyEvent);
begin
{$IFDEF MSWINDOWS}
if OO0QCCO0Q0<>nil then
OO0QCCO0Q0.O00O0CO0Q0:=OCO00CO0Q0
else
{$ENDIF}
OQ0QCCO0Q0.OCCO0CO0Q0:=OCO00CO0Q0;
end;
constructor OO0O0CO0Q0.Create(OQQ00CO0Q0:TComponent);
begin
OQ0O0CO0Q0:=CreateEvent;
OOOO0CO0Q0:=True;
OC0O0CO0Q0:=1000;
inherited Create(False);
end;
destructor OO0O0CO0Q0.Destroy;
begin
Terminate;
OOOO0CO0Q0:=False;
OQ0O0CO0Q0.SetEvent;
inherited;
OQ0O0CO0Q0.Free;
end;
procedure OO0O0CO0Q0.OOQO0CO0Q0;
begin
if(OC0O0CO0Q0>0)and OOOO0CO0Q0 and Assigned(O0OO0CO0Q0)then
OQ0O0CO0Q0.SetEvent;
end;
procedure OO0O0CO0Q0.OQOO0CO0Q0(OC000CO0Q0:Boolean);
begin
if OC000CO0Q0<>OOOO0CO0Q0 then begin
OOOO0CO0Q0:=OC000CO0Q0;
OOQO0CO0Q0;
end;
end;
procedure OO0O0CO0Q0.OCOO0CO0Q0(OOO00CO0Q0:Cardinal);
begin
if OOO00CO0Q0<>OC0O0CO0Q0 then begin
OC0O0CO0Q0:=OOO00CO0Q0;
OOQO0CO0Q0;
end;
end;
procedure OO0O0CO0Q0.O0QO0CO0Q0(OCO00CO0Q0:TNotifyEvent);
begin
if @OCO00CO0Q0<>@O0OO0CO0Q0 then begin
O0OO0CO0Q0:=OCO00CO0Q0;
OOQO0CO0Q0;
end;
end;
procedure OO0O0CO0Q0.Execute;
begin
try
while not Terminated do begin
if(OC0O0CO0Q0=0)or not OOOO0CO0Q0 or not Assigned(O0OO0CO0Q0)then
OQ0O0CO0Q0.WaitFor(INFINITE)
else begin
case OQ0O0CO0Q0.WaitFor(OC0O0CO0Q0)of
wrTimeout:
if OOOO0CO0Q0 and Assigned(O0OO0CO0Q0)then
O0OO0CO0Q0(Self);
end;
end;
OQ0O0CO0Q0.ResetEvent;
end;
except
on E:Exception do
if Assigned(ApplicationHandleException)then
ApplicationHandleException(E)
else
ShowException(E,ExceptAddr);
end;
end;
{$IFDEF MSWINDOWS}
function OCQOCCO0Q0(O0COCCO0Q0:HWND;OOCOCCO0Q0:UINT;OQCOCCO0Q0:WPARAM;
OCCOCCO0Q0:LPARAM):LRESULT;stdcall;
var
O00QQCO0Q0:O0CC0CO0Q0;
begin
if OOCOCCO0Q0=WM_TIMER then begin
Result:=1;
{$IFDEF CPU64}
O00QQCO0Q0:=O0CC0CO0Q0(GetWindowLongPtr(O0COCCO0Q0,GWL_USERDATA));
{$ELSE}
O00QQCO0Q0:=O0CC0CO0Q0(GetWindowLong(O0COCCO0Q0,GWL_USERDATA));
{$ENDIF}
try
O00QQCO0Q0.O0Q00CO0Q0;
except
ApplicationHandleException(O00QQCO0Q0);
end;
end
else
Result:=DefWindowProc(O0COCCO0Q0,OOCOCCO0Q0,OQCOCCO0Q0,OCCOCCO0Q0);
end;
var
OO0QQCO0Q0:TWndClass=(
style:0;
lpfnWndProc:@OCQOCCO0Q0;
cbClsExtra:0;
cbWndExtra:0;
hInstance:0;
hIcon:0;
hCursor:0;
hbrBackground:0;
lpszMenuName:nil;
lpszClassName:'CRTimerWindowClass');
constructor O0CC0CO0Q0.Create(OQQ00CO0Q0:TComponent);
var
OCQ00CO0Q0:TWndClass;
O0C00CO0Q0:Boolean;
begin
inherited Create(OQQ00CO0Q0);
O0000CO0Q0:=True;
OOCC0CO0Q0:=1000;
OO0QQCO0Q0.hInstance:=HInstance;
O0C00CO0Q0:=GetClassInfo(HInstance,OO0QQCO0Q0.lpszClassName,
OCQ00CO0Q0);
if not O0C00CO0Q0 or({$IFDEF FPC}@{$ENDIF}OCQ00CO0Q0.lpfnWndProc<>@OCQOCCO0Q0)then
begin
if O0C00CO0Q0 then
Windows.UnregisterClass(OO0QQCO0Q0.lpszClassName,HInstance);
Windows.RegisterClass(OO0QQCO0Q0);
end;
OQCC0CO0Q0:=CreateWindowEx(WS_EX_TOOLWINDOW,OO0QQCO0Q0.lpszClassName,
'',WS_POPUP,0,0,0,0,0,0,HInstance,nil);
{$IFDEF CPU64}
SetWindowLongPtr(OQCC0CO0Q0,GWL_USERDATA,NativeInt(Pointer(Self)));
{$ELSE}
SetWindowLong(OQCC0CO0Q0,GWL_USERDATA,Integer(Pointer(Self)));
{$ENDIF}
end;
destructor O0CC0CO0Q0.Destroy;
begin
O0000CO0Q0:=False;
OO000CO0Q0;
DestroyWindow(OQCC0CO0Q0);
inherited;
end;
procedure O0CC0CO0Q0.OO000CO0Q0;
begin
KillTimer(OQCC0CO0Q0,1);
if(OOCC0CO0Q0<>0)and O0000CO0Q0 and Assigned(OCCC0CO0Q0)then
if SetTimer(OQCC0CO0Q0,1,OOCC0CO0Q0,nil)=0 then
raise EOutOfResources.Create(SNoTimers+#13#10+SysErrorMessage(GetLastError));
end;
procedure O0CC0CO0Q0.OQ000CO0Q0(OC000CO0Q0:Boolean);
begin
if OC000CO0Q0<>O0000CO0Q0 then begin
O0000CO0Q0:=OC000CO0Q0;
OO000CO0Q0;
end;
end;
procedure O0CC0CO0Q0.O0O00CO0Q0(OOO00CO0Q0:Cardinal);
begin
if OOO00CO0Q0<>OOCC0CO0Q0 then begin
OOCC0CO0Q0:=OOO00CO0Q0;
OO000CO0Q0;
end;
end;
procedure O0CC0CO0Q0.OQO00CO0Q0(OCO00CO0Q0:TNotifyEvent);
begin
OCCC0CO0Q0:=OCO00CO0Q0;
OO000CO0Q0;
end;
procedure O0CC0CO0Q0.O0Q00CO0Q0;
begin
if O0000CO0Q0 and Assigned(OCCC0CO0Q0)then
OCCC0CO0Q0(Self);
end;
{$ENDIF}
procedure OCC0CCO0Q0;
begin
if OOQOCCO0Q0<>nil then
Exit;
OQQOCCO0Q0.Acquire;
try
if OOQOCCO0Q0=nil then
OOQOCCO0Q0:=OQCQCCO0Q0.Create;
finally
OQQOCCO0Q0.Release;
end;
end;
procedure O00OCCO0Q0(O0O0CCO0Q0:TThreadMethod);
begin
if OOQOCCO0Q0=nil then
raise Exception.Create(SAsyncEventProcessorNotStarted);
OOQOCCO0Q0.OC00CCO0Q0(O0O0CCO0Q0);
end;
procedure OO0OCCO0Q0(OCO0CCO0Q0:TThreadMethod);
begin
if OOQOCCO0Q0<>nil then
OOQOCCO0Q0.OQO0CCO0Q0(OCO0CCO0Q0);
end;
constructor OQCQCCO0Q0.Create;
{$IFDEF MSWINDOWS}
const
O000CCO0Q0=$A;
var
OO00CCO0Q0:boolean;
{$ENDIF}
begin
inherited;
OQ0CCCO0Q0:=TCriticalSection.Create;
OC0CCCO0Q0:=CreateEvent;
O0OCCCO0Q0:=CreateEvent;
SetLength(OOOCCCO0Q0,32);
O0QCCCO0Q0:=0;
{$IFDEF MSWINDOWS}
if not IsConsole then
OO00CCO0Q0:=True
else
OO00CCO0Q0:=False;
if OO00CCO0Q0 and IsMainThread then begin
OCCQCCO0Q0:=O0CC0CO0Q0.Create(nil);
OCCQCCO0Q0.OQC00CO0Q0:=True;
OCCQCCO0Q0.OCC00CO0Q0:=O000CCO0Q0;
OCCQCCO0Q0.O00O0CO0Q0:=OOCCCCO0Q0;
end
else
{$ENDIF}
O00CCCO0Q0:=OC0OCCO0Q0.Create(Self);
end;
destructor OQCQCCO0Q0.Destroy;
begin
{$IFDEF MSWINDOWS}
OCCQCCO0Q0.Free;
{$ENDIF}
O00CCCO0Q0.Free;
OQ0CCCO0Q0.Free;
OC0CCCO0Q0.Free;
O0OCCCO0Q0.Free;
inherited;
end;
procedure OQCQCCO0Q0.OC00CCO0Q0(O0O0CCO0Q0:TThreadMethod);
var
OOO0CCO0Q0:integer;
begin
if not Assigned(O0O0CCO0Q0)then
Exit;
OQ0CCCO0Q0.Acquire;
try
for OOO0CCO0Q0:=0 to O0QCCCO0Q0-1 do begin
if CompareMethods(OOOCCCO0Q0[OOO0CCO0Q0],TMethod(O0O0CCO0Q0))then
Exit;
end;
if O0QCCCO0Q0>=Length(OOOCCCO0Q0)then
SetLength(OOOCCCO0Q0,O0QCCCO0Q0 shl 1);
OOOCCCO0Q0[O0QCCCO0Q0].Code:=TMethod(O0O0CCO0Q0).Code;
OOOCCCO0Q0[O0QCCCO0Q0].Data:=TMethod(O0O0CCO0Q0).Data;
Inc(O0QCCCO0Q0);
O0OCCCO0Q0.SetEvent;
finally
OQ0CCCO0Q0.Release;
end;
end;
procedure OQCQCCO0Q0.OQO0CCO0Q0(OCO0CCO0Q0:TThreadMethod);
var
O0Q0CCO0Q0:integer;
begin
OQ0CCCO0Q0.Acquire;
try
O0Q0CCO0Q0:=0;
while O0Q0CCO0Q0<O0QCCCO0Q0 do begin
if CompareMethods(OOOCCCO0Q0[O0Q0CCO0Q0],TMethod(OCO0CCO0Q0))then begin
Dec(O0QCCCO0Q0);
if O0Q0CCO0Q0<O0QCCCO0Q0 then
Move(OOOCCCO0Q0[O0Q0CCO0Q0+1],OOOCCCO0Q0[O0Q0CCO0Q0],(O0QCCCO0Q0-O0Q0CCO0Q0)*SizeOf(TMethod));
Break;
end
else
Inc(O0Q0CCO0Q0);
end;
if CompareMethods(OQOCCCO0Q0,TMethod(OCO0CCO0Q0))then begin
if(OCOCCCO0Q0={$IFDEF DARWIN}nil{$ELSE}0{$ENDIF})or(OCOCCCO0Q0<>GetCurrentThreadId)then
if OC0CCCO0Q0.WaitFor(INFINITE)<>wrSignaled then
raise Exception.Create('Timeout expired');
end;
finally
OQ0CCCO0Q0.Release;
end;
end;
procedure OQCQCCO0Q0.OCQCCCO0Q0(O0CCCCO0Q0:boolean);
begin
OQ0CCCO0Q0.Acquire;
try
if O0QCCCO0Q0>0 then begin
OQOCCCO0Q0:=OOOCCCO0Q0[0];
OCOCCCO0Q0:={$IFDEF DARWIN}nil{$ELSE}0{$ENDIF};
Dec(O0QCCCO0Q0);
Move(OOOCCCO0Q0[1],OOOCCCO0Q0[0],O0QCCCO0Q0*SizeOf(TMethod));
OC0CCCO0Q0.ResetEvent;
end
else begin
O0OCCCO0Q0.ResetEvent;
Exit;
end;
finally
OQ0CCCO0Q0.Release;
end;
try
try
if O0CCCCO0Q0 then
SynchronizeWithMainThread(OOQCCCO0Q0)
else
OOQCCCO0Q0;
except
on E:Exception do
if not(E is EAbort)then
if Assigned(ApplicationHandleException)then
ApplicationHandleException(E)
else
ShowException(E,ExceptAddr);
end;
finally
OQOCCCO0Q0.Code:=nil;
OQOCCCO0Q0.Data:=nil;
OCOCCCO0Q0:={$IFDEF DARWIN}nil{$ELSE}0{$ENDIF};
OC0CCCO0Q0.SetEvent;
end;
end;
procedure OQCQCCO0Q0.OOQCCCO0Q0;
var
OQQCCCO0Q0:TThreadMethod;
begin
OQQCCCO0Q0:=TThreadMethod(OQOCCCO0Q0);
if Assigned(OQQCCCO0Q0)then begin
OCOCCCO0Q0:=GetCurrentThreadId;
OQQCCCO0Q0();
end;
end;
procedure OQCQCCO0Q0.OOCCCCO0Q0(OQCCCCO0Q0:TObject);
begin
if OO0CCCO0Q0 then
Exit;
OO0CCCO0Q0:=True;
try
while O0QCCCO0Q0>0 do
OCQCCCO0Q0(False);
finally
OO0CCCO0Q0:=False;
end;
end;
constructor OC0OCCO0Q0.Create(OQQ00CO0Q0:OQCQCCO0Q0);
begin
O0OOCCO0Q0:=OQQ00CO0Q0;
inherited Create(False);
end;
destructor OC0OCCO0Q0.Destroy;
begin
Terminate;
O0OOCCO0Q0.O0OCCCO0Q0.SetEvent;
inherited;
end;
procedure OC0OCCO0Q0.Execute;
begin
while not Terminated do begin
O0OOCCO0Q0.O0OCCCO0Q0.WaitFor(INFINITE);
if not Terminated then
try
O0OOCCO0Q0.OCQCCCO0Q0(True);
except
end;
end;
end;
destructor OOQ0CCO0Q0.Destroy;
begin
if OQQ0CCO0Q0=OOOQO0QOQ0 then
OO0OCCO0Q0(O0C0CCO0Q0);
inherited;
end;
procedure OOQ0CCO0Q0.O0C0CCO0Q0;
begin
try
OCQ0CCO0Q0;
finally
if O0QOCCO0Q0<>nil then
O0QOCCO0Q0.Remove(Self);
{$IFNDEF NEXTGEN}
Free;
{$ENDIF}
end;
end;
procedure OOQ0CCO0Q0.O0C0CCO0Q0(OQC0CCO0Q0:O0QQO0QOQ0);
begin
OQQ0CCO0Q0:=OQC0CCO0Q0;
case OQC0CCO0Q0 of
OCOQO0QOQ0:begin
OCQ0CCO0Q0;
{$IFNDEF NEXTGEN}
Free;
{$ENDIF}
end;
OQOQO0QOQ0:begin
SynchronizeWithMainThread(OCQ0CCO0Q0);
{$IFNDEF NEXTGEN}
Free;
{$ENDIF}
end;
OOOQO0QOQ0:begin
if O0QOCCO0Q0<>nil then
O0QOCCO0Q0.Add(Self);
O00OCCO0Q0(O0C0CCO0Q0);
end;
else
Assert(False);
end;
end;
initialization
O0QOCCO0Q0:=TCRThreadList.Create;
OOQOCCO0Q0:=nil;
OQQOCCO0Q0:=TCriticalSection.Create;
finalization
FreeAndNil(O0QOCCO0Q0);
FreeAndNil(OOQOCCO0Q0);
OQQOCCO0Q0.Free;
end.
