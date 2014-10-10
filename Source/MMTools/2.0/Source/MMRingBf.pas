{========================================================================}
{=                (c) 1995-98 SwiftSoft Ronald Dittrich                 =}
{========================================================================}
{=                          All Rights Reserved                         =}
{========================================================================}
{=  D 01099 Dresden             = Fax.: +49 (0)351-8037944              =}
{=  Loewenstr.7a                = info@swiftsoft.de                     =}
{========================================================================}
{=  Actual versions on http://www.swiftsoft.de/mmtools.html             =}
{========================================================================}
{=  This code is for reference purposes only and may not be copied or   =}
{=  distributed in any format electronic or otherwise except one copy   =}
{=  for backup purposes.                                                =}
{=                                                                      =}
{=  No Delphi Component Kit or Component individually or in a collection=}
{=  subclassed or otherwise from the code in this unit, or associated   =}
{=  .pas, .dfm, .dcu, .asm or .obj files may be sold or distributed     =}
{=  without express permission from SwiftSoft.                          =}
{=                                                                      =}
{=  For more licence informations please refer to the associated        =}
{=  HelpFile.                                                           =}
{========================================================================}
{=  $Date: 09.09.98 - 12:04:56 $                                        =}
{========================================================================}
unit MMRingBf;

{$C FIXED PRELOAD PERMANENT}

{$I COMPILER.INC}

{.$DEFINE _MMDEBUG}

interface

uses
  Windows,
  SysUtils,
  Messages,
  Classes,
  Controls,
  Forms,
  MMSystem,
  MMObj,
  MMDSPObj,
  MMDSPMtr,
  MMUtils,
  MMAlloc,
  MMstring
  {$IFDEF _MMDEBUG}
  ,MMDebug
  {$ENDIF};

{$IFDEF _MMDEBUG}
   const
        DEBUGLEVEL = 0;  { 0,1,2 }
{$ENDIF}

const
  CACHE_PRIORITY   : TThreadPriority = tpHigher;
  SLEEPTIME        : integer = 1;
  MINBUFFERSIZE    = 32;

type
  EMMBufferError = class(Exception);

  PBufferItem    = ^TBufferItem;
  TBufferItem    = record
      lpData     : PChar;
      dwSize     : DWORD;
      dwUser     : DWORD;
      dwFlags    : DWORD;   { set to 1 if this is the last buffer }
  end;

  PBufferPool    = ^TBufferPool;
  TBufferPool    = array[0..0] of PBufferItem;

  TMMRingBuffer  = class;

  {-- TMMQueueThread ----------------------------------------------------}
  TMMQueueThread = class(TMMDSPThread)
  private
     procedure Execute; override;
  end;

  TMMQueueMode   = (qmNone,qmRead,qmWrite,qmDuplex);

  {-- TMMRingBuffer -----------------------------------------------------}
  TMMRingBuffer  = class(TMMDSPComponent)
  private
      FBufferPool  : PBufferPool;   { array of buffers used for queue    }
      FTempBuffer  : PWaveHdr;      { buffer for queue handling          }
      FNumBuffers  : integer;       { number of buffers used for queue   }
      FQueueCount  : integer;       { number of buffers in the queue     }
      FBytesQueued : Longint;       { number of bytes in the queue       }
      FInIndex     : integer;       { index for next push operation      }
      FOutIndex    : integer;       { index for next get operation       }
      FLastIndex   : integer;       { index for last valid get operation }
      FOpen        : Boolean;       { ringbuffer is ready to go now      }
      FStarted     : Boolean;       { flag to check if queue is started  }
      FStopping    : Boolean;       { flag to check if queue is stopping }
      FQueueMode   : TMMQueueMode;  { queue mode for current operation   }
      FLoopRec     : TMMLoopRec;    { record for loop handling           }
      FReadSize    : Longint;       { rounded read size in auto mode     }
      FWriteSize   : Longint;       { rounded write size in auto mode    }
      FEnabled     : Boolean;       { Enable/Disable the Queue           }
      FWaitIfFull  : Boolean;       { wait with new buffers if queue full}
      FLoopIfEmpty : Boolean;       { loop the last buffer if empty      }
      FMainWaiting : Boolean;       { the mainthread is currently waiting}
      FTimeOut     : integer;       { TimeOut value                      }

      FThreadError : Boolean;        { Error in Thread Handler           }
      FQueueThread : TMMQueueThread;{ Thread for buffer handling         }
      DataSection  : TRtlCriticalSection;{ CriticalSection Object        }
      DataSectionOK: Boolean;       { CriticalSection prepared           }
      FGeneralEvent: THandle;       { event for thread notification      }
      FQueueEvent  : THandle;       { event object for notify handling   }
      FDoneEvent   : THandle;       { current queue operation is done    }
      FCloseEvent  : THandle;       { event object to close the thread   }
      FSyncProc    : TThreadMethod;
      FAllocator   : TMMAllocator;

      FOnOverflow      : TNotifyEvent;
      FOnEmpty         : TNotifyEvent;
      FOnFillQueue     : TNotifyEvent;
      FOnFillQueueEnd  : TNotifyEvent;
      FOnFlushQueue    : TNotifyEvent;
      FOnFlushQueueEnd : TNotifyEvent;

      function  GetQueueCount: integer;
      function  GetBytesQueued: Longint;
      function  GetBytesFree: Longint;
      procedure SetNumBuffers(aValue: integer);
      procedure SetQueueMode(aValue: TMMQueueMode);

      function  AllocBuffer: PBufferItem;
      procedure CreateBuffers;
      procedure FreeBuffers;
      procedure FillQueue;
      procedure FlushQueue;

      procedure InitThread;
      procedure DoneThread;

      procedure InitCritical;
      procedure EnterCritical;
      procedure LeaveCritical;
      procedure DoneCritical;
      procedure WaitForDoneEvent(WaitEver: Boolean);

  protected
      procedure SetBufferSize(aValue: Longint); override;
      function  GetBufferSize: Longint; override;

      procedure Opened; override;
      procedure Closed; override;
      procedure Started; override;
      procedure Stopped; override;
      procedure Reseting; override;

      procedure BufferReady(lpwh: PWaveHdr); override;
      procedure BufferLoad(lpwh: PWaveHdr; var MoreBuffers: Boolean); override;

      procedure DoOverflow; dynamic;
      procedure DoEmpty; dynamic;
      procedure DoFillQueue; dynamic;
      procedure DoFillQueueEnd; dynamic;
      procedure DoFlushQueue; dynamic;
      procedure DoFlushQueueEnd; dynamic;

  public
      constructor Create(AOwner: TComponent); override;
      destructor Destroy; override;

      procedure Open;
      procedure Close;
      procedure Flush;
      procedure Clear;

      { maybe you must syncronize anything in the events ? }
      procedure SynchronizeVCL(VCLProc: TThreadMethod);

      function  Empty: Boolean;
      function  Full: Boolean;

      procedure PutBuffer(lpData: PChar; dwSize,dwUser,dwFlags: DWORD);
      procedure GetBuffer(lpData: PChar; var dwSize,dwUser,dwFlags: DWORD);

      function PutBlock(lpData: PChar; dwSize,dwFlags: DWORD): DWORD;
      function GetBlock(lpData: PChar; dwSize: DWORD): DWORD;

      property QueueCount: integer read GetQueueCount;
      property BytesQueued: Longint read GetBytesQueued;
      property BytesFree: Longint read GetBytesFree;

  published
      property OnOverlow: TNotifyEvent read FOnOverflow write FOnOverflow;
      property OnEmpty: TNotifyEvent read FOnEmpty write FOnEmpty;
      property OnFillQueue: TNotifyEvent read FOnFillQueue write FOnFillQueue;
      property OnFillQueueEnd: TNotifyEvent read FOnFillQueueEnd write FOnFillQueueEnd;
      property OnFlushQueue: TNotifyEvent read FOnFlushQueue write FOnFlushQueue;
      property OnFlushQueueEnd: TNotifyEvent read FOnFlushQueueEnd write FOnFlushQueueEnd;
      property OnBufferReady;
      property OnBufferLoad;

      property Input;
      property Output;
      property BufferSize;
      property NumBuffers: integer read FNumBuffers write SetNumBuffers default 20;
      property QueueMode: TMMQueueMode read FQueueMode write SetQueueMode default qmNone;
      property Enabled: Boolean read FEnabled write FEnabled default True;
      property WaitIfFull: Boolean read FWaitIfFull write FWaitIfFull default False;
      property LoopIfEmpty: Boolean read FLoopIfEmpty write FLoopIfEmpty default False;
      property TimeOut: integer read FTimeOut write FTimeOut default 10000;
  end;

implementation

const
     { private flags for queue handling }
     HDR_END  = $0001;  { last header flag }
     HDR_LOOP = $0002;  { looping flag     }

{$IFDEF _MMDEBUG}
{-------------------------------------------------------------------------}
procedure DebugStr(Level: integer; s: String);
var
   found: Boolean;
   ID,i: integer;
begin
   if (s <> ' ') then s := 'Queue: '+s;

   if (ThreadList <> nil) then
   begin
      ID := GetCurrentThreadID;
      Found := False;
      for i := 0 to ThreadList.Count-1 do
      begin
         if TMMDSPThread(ThreadList[i]).ThreadID = ID then
         begin
            s := TMMDSPThread(ThreadList[i]).Owner.ClassName + ' '+s;
            Found := True;
            break;
         end;
      end;
   end;

   if not Found then s := 'MainThread '+s;

   DB_WriteStrLn(Level,s);
end;
{$ENDIF}

{== TMMRingBuffer ========================================================}
constructor TMMRingBuffer.Create(aOwner: TComponent);
begin
   inherited Create(aOwner);

   FBufferPool := nil;
   FTempBuffer := nil;
   FNumBuffers := 20;
   FEnabled    := True;
   FOpen       := False;
   FStarted    := False;
   FStopping   := False;
   FQueueMode  := qmNone;
   FMainWaiting:= False;
   FWaitIfFull := False;
   FLoopIfEmpty:= False;
   FTimeOut    := 10000;

   FAllocator  := TMMAllocator.Create;

   Clear;

   DataSectionOK := False;

   ErrorCode := ComponentRegistered(InitCode, Self, ClassName);
   if (ErrorCode <> 0) then RegisterFailed(InitCode, Self , ClassName);
end;

{-- TMMRingBuffer --------------------------------------------------------}
destructor TMMRingBuffer.Destroy;
begin
   Close;

   if assigned(FAllocator) then FAllocator.Free;

   inherited Destroy;
end;

{-- TMMRingBuffer --------------------------------------------------------}
procedure TMMRingBuffer.SynchronizeVCL(VCLProc: TThreadMethod);
begin
   {$IFDEF _MMDEBUG}
   DebugStr(0,'Enter Sync...');
   {$ENDIF}

   if FMainWaiting then
   begin
      FSyncProc := VCLProc;
      while assigned(FSyncProc) do Sleep(SLEEPTIME);
   end
   else GlobalSynchronize(VCLProc);

   {$IFDEF _MMDEBUG}
   DebugStr(0,'Leave Sync...');
   {$ENDIF}
end;

{-- TMMRingBuffer --------------------------------------------------------}
procedure TMMRingBuffer.InitThread;
begin
   if (FQueueMode in [qmRead,qmWrite]) then
   begin
      EnterCritical;
      try
         FThreadError := False;

         { create event objects }
         FGeneralEvent := CreateEvent(nil, False, False, nil);
         FQueueEvent   := CreateEvent(nil, True, False, nil);
         FDoneEvent    := CreateEvent(nil, False, False, nil);
         FCloseEvent   := CreateEvent(nil, False, False, nil);

         { create the thread }
         FQueueThread := TMMQueueThread.CreateSuspended(Self);
         if (FQueueThread = nil) then
            raise EMMBufferError.Create('RingBuffer:'#10#13+LoadResStr(IDS_THREADERROR));

         FQueueThread.FreeOnTerminate := True;
         FQueueThread.Resume;

         { Wait for it to start... }
         if WaitForSingleObject(FGeneralEvent, 5000) <> WAIT_OBJECT_0 then
            raise EMMBufferError.Create('RingBuffer:'#10#13+LoadResStr(IDS_THREADERROR));

         {$IFDEF _MMDEBUG}
         DebugStr(0,'Thread Started');
         {$ENDIF}

         {$IFDEF TRIAL}
         {$DEFINE _HACK1}
         {$I MMHACK.INC}
         {$ENDIF}

      finally
         LeaveCritical;
      end;
   end;
end;

{-- TMMRingBuffer --------------------------------------------------------}
procedure TMMRingBuffer.DoneThread;
begin
   if (FQueueMode in [qmRead,qmWrite]) and not FThreadError then
   begin
      {$IFDEF _MMDEBUG}
      DebugStr(0,'Shot down Tread');
      {$ENDIF}

      { Wait until the thread is ready with the work }
      WaitForDoneEvent(False);

      { Force the output thread to close... }
      SetEvent(FCloseEvent);

      { ...and wait for it to die }
      WaitForSingleObject(FGeneralEvent, 5000);

      { release events }
      CloseHandle(FGeneralEvent);
      CloseHandle(FQueueEvent);
      CloseHandle(FDoneEvent);
      CloseHandle(FCloseEvent);

      {$IFDEF _MMDEBUG}
      DebugStr(0,'Thread Terminated');
      {$ENDIF}
   end;
end;

{-- TMMRingBuffer --------------------------------------------------------}
procedure TMMRingBuffer.InitCritical;
begin
   if not DataSectionOK then
   begin
      { create critical section object }
      FillChar(DataSection, SizeOf(DataSection), 0);
      InitializeCriticalSection(DataSection);
      DataSectionOK := True;
   end;
end;

{-- TMMRingBuffer --------------------------------------------------------}
procedure TMMRingBuffer.EnterCritical;
begin
   if FOpen and DataSectionOK then EnterCriticalSection(DataSection);
end;

{-- TMMRingBuffer --------------------------------------------------------}
procedure TMMRingBuffer.LeaveCritical;
begin
   if FOpen and DataSectionOK then LeaveCriticalSection(DataSection);
end;

{-- TMMRingBuffer --------------------------------------------------------}
procedure TMMRingBuffer.DoneCritical;
begin
   if DataSectionOK then
   begin
      DataSectionOK := False;
      DeleteCriticalSection(DataSection);
   end;
end;

{-- TMMRingBuffer --------------------------------------------------------}
procedure TMMRingBuffer.WaitForDoneEvent(WaitEver: Boolean);
begin
   if (FQueueMode in [qmRead,qmWrite]) then
   begin
      EnterCritical;

      { wait until the thread is ready with the work }
      if WaitEver or (WaitForSingleObject(FQueueEvent,0) = WAIT_OBJECT_0) then
      begin
         LeaveCritical;

         {$IFDEF _MMDEBUG}
         DebugStr(0,'Wait until thread is ready...');
         {$ENDIF}

         while WaitForSingleObject(FDoneEvent,0) = WAIT_OBJECT_0 do Sleep(SLEEPTIME);

         {$IFDEF _MMDEBUG}
         DebugStr(0,'Thread now ready...');
         {$ENDIF}
      end
      else LeaveCritical;
      ResetEvent(FDoneEvent);
   end;
end;

{-- TMMRingBuffer --------------------------------------------------------}
function TMMRingBuffer.AllocBuffer: PBufferItem;
begin
   if (BufferSize > 0) then
   begin
      Result := FAllocator.AllocBuffer(GHND,SizeOf(TBufferItem)+BufferSize);

      { Data occurs directly after the header }
      Result^.lpData         := PChar(Result) + sizeOf(TBufferItem);
      Result^.dwSize         := 0;
      Result^.dwUser         := 0;
      Result^.dwFlags        := 0;
   end
   else Result := nil;
end;

{-- TMMRingBuffer --------------------------------------------------------}
procedure TMMRingBuffer.CreateBuffers;
var
   i: integer;

begin
   { create the BufferPool itself }
   FBufferPool := FAllocator.AllocBuffer(GHND,FNumBuffers*sizeOf(PBufferItem));
   for i := 0 to FNumBuffers-1 do
   begin
      FBufferPool^[i] := AllocBuffer;
   end;
   if (FQueueMode <> qmNone) then
   begin
      { create the temp buffer }
      FTempBuffer := FAllocator.AllocBuffer(GHND,sizeOf(TMMWaveHdr)+Max(BufferSize,Max(Max(QUEUE_READ_SIZE,QUEUE_WRITE_SIZE),BufferSize)));
      FTempBuffer^.lpData := PChar(FTempBuffer) + sizeOf(TMMWaveHdr);
   end;
   { reset the queue }
   Clear;
   {$IFDEF TRIAL}
   {$DEFINE _HACK2}
   {$I MMHACK.INC}
   {$ENDIF}
end;

{-- TMMRingBuffer --------------------------------------------------------}
procedure TMMRingBuffer.FreeBuffers;
var
   i: integer;
begin
   if (FBufferPool <> nil) then
   begin
      for i := 0 to FNumBuffers-1 do
      begin
         { unlock and free memory for Buffer }
         if FBufferPool^[i] <> nil then
         begin
            FAllocator.FreeBuffer(Pointer(FBufferPool^[i]));
            FBufferPool^[i] := nil;
         end;
      end;
      FAllocator.FreeBuffer(Pointer(FBufferPool));
      FBufferPool := nil;
   end;
   FAllocator.FreeBuffer(Pointer(FTempBuffer));
   { reset the queue }
   Clear;
end;

{-- TMMRingBuffer --------------------------------------------------------}
Procedure TMMRingBuffer.SetNumBuffers(aValue: integer);
begin
   if (aValue <> FNumBuffers) AND (aValue > 1) then
   begin
      if FOpen then
          raise EMMBufferError.Create(LoadResStr(IDS_PROPERTYOPEN));

      FNumBuffers := aValue;
   end;
   {$IFDEF TRIAL}
   {$DEFINE _HACK3}
   {$I MMHACK.INC}
   {$ENDIF}
end;

{-- TMMRingBuffer --------------------------------------------------------}
procedure TMMRingBuffer.SetQueueMode(aValue: TMMQueueMode);
begin
   if (aValue <> FQueueMode) then
   begin
      if FOpen then
          raise EMMBufferError.Create(LoadResStr(IDS_PROPERTYOPEN));

      {$IFNDEF WIN32}
      if aValue in [qmRead,qmWrite] then
      begin
         if (csDesigning in ComponentState) then
            Application.MessageBox('"qmRead" and "qmWrite" is only supported under Win32',
                                   'TMMRingBuffer', MB_OK);
      end;
      {$ENDIF}
      FQueueMode := aValue;
   end;
end;

{-- TMMRingBuffer --------------------------------------------------------}
Procedure TMMRingBuffer.SetBufferSize(aValue: Longint);
begin
   if (aValue <> inherited GetBufferSize) then
   begin
      if FOpen then
          raise EMMBufferError.Create(LoadResStr(IDS_PROPERTYOPEN));

      if assigned(FAllocator) then
         FAllocator.Discard;

      inherited SetBufferSize(Max(aValue,MINBUFFERSIZE));
   end;
end;

{-- TMMRingBuffer --------------------------------------------------------}
function TMMRingBuffer.GetBufferSize: Longint;
begin
   Result := inherited GetBufferSize;
end;

{-- TMMRingBuffer --------------------------------------------------------}
procedure TMMRingBuffer.DoOverflow;
begin
   if assigned(FOnOverflow) then FOnOverflow(Self);
end;

{-- TMMRingBuffer --------------------------------------------------------}
procedure TMMRingBuffer.DoEmpty;
begin
   if assigned(FOnEmpty) then FOnEmpty(Self);
end;

{-- TMMRingBuffer --------------------------------------------------------}
procedure TMMRingBuffer.DoFillQueue;
begin
   if assigned(FOnFillQueue) then FOnFillQueue(Self);
end;

{-- TMMRingBuffer --------------------------------------------------------}
procedure TMMRingBuffer.DoFillQueueEnd;
begin
   if assigned(FOnFillQueueEnd) then FOnFillQueueEnd(Self);
end;

{-- TMMRingBuffer --------------------------------------------------------}
procedure TMMRingBuffer.DoFlushQueue;
begin
   if assigned(FOnFlushQueue) then FOnFlushQueue(Self);
end;

{-- TMMRingBuffer --------------------------------------------------------}
procedure TMMRingBuffer.DoFlushQueueEnd;
begin
   if assigned(FOnFlushQueueEnd) then FOnFlushQueueEnd(Self);
end;

{-- TMMRingBuffer --------------------------------------------------------}
function TMMRingBuffer.Empty: Boolean;
begin
   EnterCritical;
   Result := (FQueueCount = 0);
   LeaveCritical;
end;

{-- TMMRingBuffer -------------------------------------------------------}
function TMMRingBuffer.Full: Boolean;
begin
   EnterCritical;
   Result := (FQueueCount = FNumBuffers);
   LeaveCritical;
end;

{-- TMMRingBuffer --------------------------------------------------------}
function TMMRingBuffer.GetQueueCount: integer;
begin
   { returns the number of bytes in the queue }
   EnterCritical;
   Result := FQueueCount;
   LeaveCritical;
end;

{-- TMMRingBuffer --------------------------------------------------------}
function TMMRingBuffer.GetBytesQueued: Longint;
begin
   { returns the number of bytes in the queue }
   EnterCritical;
   Result := FBytesQueued;
   LeaveCritical;
end;

{-- TMMRingBuffer --------------------------------------------------------}
function TMMRingBuffer.GetBytesFree: Longint;
begin
   { returns the number of bytes which can put in the queue }
   EnterCritical;
   Result := (FNumBuffers-FQueueCount)*BufferSize;
   LeaveCritical;
end;

{-- TMMRingBuffer --------------------------------------------------------}
procedure TMMRingBuffer.Open;
begin
   if not FOpen then
   begin
      {$IFDEF _MMDEBUG}
      DebugStr(0,'Try to open queue...');
      {$ENDIF}

      InitCritical;
      InitThread;
      { round read and write size }
      FReadSize := Max((QUEUE_READ_SIZE div BufferSize)*BufferSize,BufferSize);
      FWriteSize := Max((QUEUE_WRITE_SIZE div BufferSize)*BufferSize,BufferSize);
      CreateBuffers;

      FLoopRec.dwLoop := False;
      FOpen := True;
      FStopping := False;

      {$IFDEF _MMDEBUG}
      DebugStr(0,'Queue is now opened...');
      {$ENDIF}
   end;
end;

{-- TMMRingBuffer --------------------------------------------------------}
procedure TMMRingBuffer.Close;
begin
   if FOpen then
   begin
      {$IFDEF _MMDEBUG}
      DebugStr(0,'Try to close queue...');
      {$ENDIF}

      FStopping := True;

      { Flush the queue }
      Flush;

      { reset the open flag }
      FOpen := False;

      { shot down the thread }
      DoneThread;

      { free the critical section object }
      DoneCritical;

      { release all buffers }
      FreeBuffers;

      {$IFDEF _MMDEBUG}
      DebugStr(0,'Queue is now closed...');
      {$ENDIF}
   end;
end;

{-- TMMRingBuffer --------------------------------------------------------}
procedure TMMRingBuffer.Clear;
begin
   EnterCritical;

   FQueueCount := 0;
   FBytesQueued := 0;
   FInIndex := 0;
   FOutIndex := 0;
   FLastIndex := 0;
   FStarted := False;

   LeaveCritical;
end;

{-- TMMRingBuffer --------------------------------------------------------}
procedure TMMRingBuffer.Flush;
begin
   if FOpen then
   begin
      {$IFDEF _MMDEBUG}
      DebugStr(0,'Try to flush queue...')
      {$ENDIF};

      if (FQueueMode in [qmRead,qmWrite]) then
      begin
         { wait until the thread is ready with the work }
         WaitForDoneEvent(False);

         if (FQueueMode = qmWrite) then
         begin
            { flush the queue }
            FlushQueue;

            { and wait again }
            WaitForDoneEvent(True);
         end;
      end;

      {$IFDEF _MMDEBUG}
      DebugStr(0,'Queue flushed...')
      {$ENDIF};
   end;
   Clear;
end;

{-- TMMRingBuffer --------------------------------------------------------}
procedure TMMRingBuffer.PutBuffer(lpData: PChar; dwSize,dwUser,dwFlags: DWORD);
var
   Size: Longint;
begin
   if FOpen and FEnabled then
   begin
      if not Full or FWaitIfFull then
      begin
         { insert a new buffer in the queue }
         if (lpData = nil) or (dwSize = 0) then exit;

         EnterCritical;
         try
            Size := Min(dwSize,BufferSize);

            { it's time to write the data and is no other write working ? }
            if (FQueueMode = qmWrite) then
            begin
               if (FQueueCount+1 >= FNumBuffers div 2) and
                  (WaitForSingleObject(FQueueEvent,0) <> WAIT_OBJECT_0) then
               begin
                  { reset the done event }
                  ResetEvent(FDoneEvent);
                  SetEvent(FQueueEvent);
               end;

               LeaveCritical;

               if FWaitIfFull then
               begin
                  while Full do Sleep(SLEEPTIME);
               end;

               EnterCritical;
            end;

            GlobalMoveMem(lpData^,FBufferPool^[FInIndex]^.lpData^,Size);
            FBufferPool^[FInIndex]^.dwSize := Size;
            FBufferPool^[FInIndex]^.dwUser := dwUser;
            FBufferPool^[FInIndex]^.dwFlags:= dwFlags;

            FInIndex := (FInIndex+1)mod FNumBuffers;

            inc(FQueueCount);
            inc(FBytesQueued,Size);

         finally
            LeaveCritical;
         end;

         {$IFDEF _MMDEBUG}
         DebugStr(2,'Buffer '+IntToStr(dwUser)+' added to queue')
         {$ENDIF};
      end
      else
      begin
         {$IFDEF _MMDEBUG}
         DebugStr(2,'Overflow, queue is full...')
         {$ENDIF};

         { queue is full, buffer lost }
         DoOverflow;
      end;
   end;
end;

{-- TMMRingBuffer --------------------------------------------------------}
procedure TMMRingBuffer.GetBuffer(lpData: PChar; var dwSize,dwUser,dwFlags: DWORD);
var
   Size,Time: Longint;
   bTimeOut: Boolean;

begin
   if FOpen and (lpData <> nil) and (dwSize > 0) then
   begin
      EnterCritical;
      { it's time to load new data ? }
      if FEnabled and
         (FQueueMode = qmRead) and
         (FQueueCount < FNumBuffers div 2) and
         (WaitForSingleObject(FQueueEvent,0) <> WAIT_OBJECT_0) then
      begin
         { reset the done event }
         ResetEvent(FDoneEvent);
         { set the queue event }
         SetEvent(FQueueEvent);
         LeaveCritical;

         if not FStarted then
         begin
            { wait until the queue is filled with some data }

            Time := TimeGetTime;
            bTimeOut := False;

            if (GetCurrentThreadID = MainThreadID) then FMainWaiting := True;

            while (WaitForSingleObject(FDoneEvent,0) <> WAIT_OBJECT_0) do
            try
               { simulated event synchronization }
               if FMainWaiting and assigned(FSyncProc) then
               begin
                  FSyncProc;
                  FSyncProc := nil;
               end;

               if (TimeGetTime - Time >= TimeOut) then
               begin
                  bTimeOut := True;
                  break;
               end;

               Sleep(SLEEPTIME);

            finally
               FMainWaiting := False;
            end;

            if not bTimeOut and (QueueCount > 0) then
               FStarted := True
            else
            begin
               dwSize := 0;
               exit;
            end;
         end;
      end
      else if (FQueueMode = qmDuplex) and not FStarted then
      begin
         {$IFDEF _MMDEBUG}
         DebugStr(0,'Duplex mode waiting for start...'+IntToStr(FQueueCount))
         {$ENDIF};

         GlobalMoveMem(FTempBuffer^.lpData^,lpData^,dwSize);
         dwUser := 0;
         dwFlags := 0;
         if (FQueueCount > FNumBuffers div 2) then
         begin
            FStarted := True;
            {$IFDEF _MMDEBUG}
            DebugStr(0,'Duplex mode now started...')
            {$ENDIF};
         end;
         LeaveCritical;
         exit;
      end
      else LeaveCritical;

      if not Empty then
      begin
         { returns the next buffer from the queue }
         Size := Min(FBufferPool^[FOutIndex]^.dwSize,dwSize);
         GlobalMoveMem(FBufferPool^[FOutIndex]^.lpData^,lpData^,Size);
         dwSize := Size;
         dwUser := FBufferPool^[FOutIndex]^.dwUser;
         dwFlags:= FBufferPool^[FOutIndex]^.dwFlags;

         EnterCritical;
         try
            if (dwSize < FBufferPool^[FOutIndex]^.dwSize) then
            begin
               dec(FBufferPool^[FOutIndex]^.dwSize,Size);
               GlobalMoveMem(PChar(FBufferPool^[FOutIndex]^.lpData+Size)^,
                             FBufferPool^[FOutIndex]^.lpData^,
                             FBufferPool^[FOutIndex]^.dwSize);
            end
            else
            begin
               FLastIndex := FOutIndex;
               FOutIndex := (FOutIndex+1)mod FNumBuffers;
               dec(FQueueCount);
            end;
            dec(FBytesQueued,Size);

         finally
            LeaveCritical;
         end;

         {$IFDEF _MMDEBUG}
         DebugStr(2,'Buffer '+IntToStr(dwUser)+' removed from queue')
         {$ENDIF};
      end
      else
      begin
         {$IFDEF _MMDEBUG}
         DebugStr(2,'Queue is empty, loop last buffer...')
         {$ENDIF};

         { notify the user }
         DoEmpty;

         { buffer is empty }
         if FLoopIfEmpty or ((PWaveFormat <> nil) and (PWaveFormat^.wFormatTag <> WAVE_FORMAT_PCM)) then
         begin
            { return the last buffer (loop) }
            Size := Min(FBufferPool^[FLastIndex]^.dwSize,dwSize);
            GlobalMoveMem(FBufferPool^[FLastIndex]^.lpData^,lpData^,Size);
            dwSize := Size;
            dwUser := FBufferPool^[FLastIndex]^.dwUser;
            dwFlags:= FBufferPool^[FLastIndex]^.dwFlags;
         end
         else
         begin
            { simply fill the buffer }
            if (PWaveFormat <> nil) and (PWaveFormat^.wBitsPerSample = 8) then
               GlobalFillMem(lpData^,dwSize,128)
            else
               GlobalFillMem(lpData^,dwSize,0);

            dwUser := 0;
            dwFlags:= 0;
         end;
      end;
   end
   else dwSize := 0;
end;

{-- TMMRingBuffer --------------------------------------------------------}
function TMMRingBuffer.PutBlock(lpData: PChar; dwSize,dwFlags: DWORD): DWORD;
var
   Size,Flags: DWORD;

begin
   { puts a block of data with "dwSize" in the queue }
   Result := 0;
   Flags  := 0;
   while (dwSize > 0) do
   begin
      if Full then break;
      Size := Min(dwSize,BufferSize);
      { is this the last buffer ? if so then save the loop field }
      if (dwSize-Size <= 0) then Flags := dwFlags;
      PutBuffer(lpData,Size,0,Flags);
      dec(dwSize,Size);
      inc(lpData,Size);
      inc(Result,Size);
   end
end;

{-- TMMRingBuffer --------------------------------------------------------}
function TMMRingBuffer.GetBlock(lpData: PChar; dwSize: DWORD): DWORD;
var
   Size,Dummy: DWORD;

begin
   { returns a block of data with "dwSize" from the queue }
   Result := 0;
   while (dwSize > 0) do
   begin
      if Empty then break;
      Size := dwSize;
      GetBuffer(lpData,Size,Dummy,Dummy);
      if (Size > 0) then
      begin
         dec(dwSize,Size);
         inc(lpData,Size);
         inc(Result,Size);
      end
      else break;
   end;
end;

{-- TMMRingBuffer --------------------------------------------------------}
procedure TMMRingBuffer.Opened;
begin
   inherited Opened;

   Open;
end;

{-- TMMRingBuffer --------------------------------------------------------}
procedure TMMRingBuffer.Closed;
begin
   {$IFDEF _MMDEBUG}
   DebugStr(0,'Close received...');
   {$ENDIF}

   Close;

   inherited Closed;
end;

{-- TMMRingBuffer --------------------------------------------------------}
procedure TMMRingBuffer.Started;
begin
   FStopping := False;

   {$IFDEF _MMDEBUG}
   DebugStr(0,'Queue started...');
   {$ENDIF}

   inherited Started;
end;

{-- TMMRingBuffer --------------------------------------------------------}
procedure TMMRingBuffer.Stopped;
begin
   {$IFDEF _MMDEBUG}
   DebugStr(0,'Try to stop Queue...');
   {$ENDIF}

   FStarted := False;
   FStopping := True;
   FLoopRec.dwLoop := False;

   { make sure the queue is flushed in write mode }
   Flush;

   {$IFDEF _MMDEBUG}
   DebugStr(0,'Queue stopped...');
   {$ENDIF}

   inherited Stopped;
end;

{-- TMMRingBuffer --------------------------------------------------------}
procedure TMMRingBuffer.Reseting;
begin
   FStarted := False;
   FStopping := True;
   FLoopRec.dwLoop := False;

   { make sure the queue is flushed in write mode }
   Flush;

   Clear;

   FStopping := False;
   
   inherited Reseting;
end;

{-- TMMRingBuffer --------------------------------------------------------}
procedure TMMRingBuffer.BufferReady(lpwh: PWaveHdr);
begin
   if (FQueueMode in [qmWrite,qmDuplex]) then
   begin
      { the input has some data so put in the queue }
      PutBuffer(lpwh^.lpData,lpwh^.dwBytesRecorded,lpwh^.dwUser,0);
   end
   else inherited BufferReady(lpwh)
end;

{-- TMMRingBuffer --------------------------------------------------------}
procedure TMMRingBuffer.BufferLoad(lpwh: PWaveHdr; var MoreBuffers: Boolean);
var
   Flags: DWORD;
begin
   { the Output needs some data, try to get it }
   if (FQueueMode in [qmRead,qmDuplex]) then
   begin
      if FOpen then
      begin
         with PMMWaveHdr(lpwh)^ do
         begin
            if FEnabled or (BytesQueued > 0) or (FQueueMode in [qmDuplex]) then
            begin
               { setup the loop handling }
               if FLoopRec.dwLoop <> LoopRec.dwLoop then
               begin
                  FLoopRec.dwLoop := LoopRec.dwLoop;
                  if FLoopRec.dwLoop then
                  begin
                     FLoopRec.dwLoopCnt    := LoopRec.dwLoopCnt;
                     FLoopRec.dwLoopTmpCnt := LoopRec.dwLoopTmpCnt;
                     FLoopRec.dwLooping    := False;
                  end;
               end;

               wh.dwBytesRecorded := wh.dwBufferLength;
               GetBuffer(wh.lpData,wh.dwBytesRecorded,wh.dwUser,Flags);

               { is looped ? }
               LoopRec.dwLooping := (Flags and HDR_LOOP = HDR_LOOP);

               if (FQueueMode = qmDuplex) then
                   MoreBuffers := True
               else                    { last Block ? }
                   MoreBuffers := not (Flags and HDR_END = HDR_END);
            end
            else inherited BufferLoad(lpwh,MoreBuffers);
         end;
      end;
   end
   else inherited BufferLoad(lpwh,MoreBuffers);
end;

{-- TMMRingBuffer --------------------------------------------------------}
procedure TMMRingBuffer.FillQueue;
var
   MoreBuffers: Boolean;
   Flags: DWORD;

begin
   StartDSPMeter;
   try
      if FOpen and (BytesFree > 0) then
      begin
         DoFillQueue;

         while (BytesFree > 0) and not FStopping do
         begin
            with FTempBuffer^ do
            begin
               dwBufferLength := Min(BytesFree,FReadSize);
               dwBytesRecorded := 0;

               PMMWaveHdr(FTempBuffer)^.LoopRec := FLoopRec;

               MoreBuffers := False;
               inherited BufferLoad(FTempBuffer, MoreBuffers);

               { let other threads have some time }
               Sleep(SLEEPTIME);

               if (dwBytesRecorded <= 0) then
               begin
                  { mark the previous buffer as last and exit }
                  EnterCritical;
                  with FBufferPool^[FLastIndex]^ do dwFlags := dwFlags or HDR_END;
                  LeaveCritical;
                  break;
               end;

               FLoopRec := PMMWaveHdr(FTempBuffer)^.LoopRec;

               Flags := 0;
               if not MoreBuffers then Flags := Flags or HDR_END;
               if FloopRec.dwLooping then Flags := Flags or HDR_LOOP;

               PutBlock(lpData,dwBytesRecorded,FLags);
               FLoopRec.dwLooping    := False;

               if not MoreBuffers or FStopping then break;
            end;
            { let other threads have some time }
            Sleep(SLEEPTIME);
         end;

         DoFillQueueEnd;
      end;

   finally
      ResetEvent(FQueueEvent);
      SetEvent(FDoneEvent);
      StopDSPMeter;
   end;
end;

{-- TMMRingBuffer --------------------------------------------------------}
procedure TMMRingBuffer.FlushQueue;
var
   Size: Longint;
begin
   StartDSPMeter;
   try
      if FOpen and (BytesQueued > 0) then
      begin
         DoFlushQueue;

         while (BytesQueued > 0) do
         begin
            Size := Min(BytesQueued,FWriteSize);
            Size := GetBlock(FTempBuffer^.lpData,Size);

            if (Size <= 0) then break;

            FTempBuffer^.dwBytesRecorded := Size;
            FTempBuffer^.dwBufferLength  := FWriteSize;

            inherited BufferReady(FTempBuffer);

            { let other threads have some time }
            Sleep(SLEEPTIME);
         end;

         DoFlushQueueEnd;
      end;

   finally
      ResetEvent(FQueueEvent);
      SetEvent(FDoneEvent);
      StopDSPMeter;
   end;
end;

{-------------------------------------------------------------------------}
procedure TMMQueueThread.Execute;
var
   Res    : DWORD;
   Handles: array[0..1] of THandle;
   {$IFDEF _MMDEBUG}
   Error  : Longint;
   {$ENDIF}

begin
   with TMMRingBuffer(Owner) do
   try
      Priority := CACHE_PRIORITY;

      { Ready to go, set the general event }
      SetEvent(FGeneralEvent);

      Handles[0] := FCloseEvent;
      Handles[1] := FQueueEvent;

      { Repeat until closed }
      while not Terminated do
      try
         Res := WaitForMultipleObjects(2, @Handles, False, INFINITE);
         case Res of
            WAIT_FAILED:       { Wait failed.  Shouldn't happen. }
            begin
               {$IFDEF _MMDEBUG}
               Error := GetLastError;
               DebugStr(0,'Wait Failed... Error: '+SysErrorMessage(Error));
               {$ENDIF}
            end;
            WAIT_OBJECT_0:     { CloseEvent signaled!            }
            begin
               { Finished here, okay to close device }
               {$IFDEF _MMDEBUG}
               DebugStr(0,'CloseEvent signaled...');
               {$ENDIF}
               exit;
            end;
            WAIT_OBJECT_0+1:    { queue event received.          }
            begin
               if (FQueueMode = qmRead) then
               begin
                  {$IFDEF _MMDEBUG}
                  DebugStr(1,'ReadEvent received...');
                  {$ENDIF}

                  FillQueue;

                  {$IFDEF _MMDEBUG}
                  DebugStr(1,'Reading done...');
                  {$ENDIF}
               end
               else
               begin
                  {$IFDEF _MMDEBUG}
                  DebugStr(1,'WriteEvent received...');
                  {$ENDIF}

                  FlushQueue;

                  {$IFDEF _MMDEBUG}
                  DebugStr(1,'Writing done...');
                  {$ENDIF}
               end;
            end;
         end;

      except
         PulseEvent(FDoneEvent);
         Close;
         FThreadError := True;
         Application.HandleException(nil);
         exit;
      end;

   finally
     SetEvent(FGeneralEvent);

     {$IFDEF _MMDEBUG}
     DebugStr(0,'Exit Thread-Proc');
     {$ENDIF}
   end;
end;

initialization
{$IFDEF _MMDEBUG}
   DB_Level(DEBUGLEVEl);
{$ENDIF}
end.

