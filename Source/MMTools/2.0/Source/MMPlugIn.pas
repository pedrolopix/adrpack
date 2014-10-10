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
{=  $Date: 11.04.98 - 04:31:10 $                                        =}
{========================================================================}
unit MMPlugIn;

{$I COMPILER.INC}

{.$DEFINE _MMDEBUG}

interface

uses
{$IFDEF WIN32}
    Windows,
{$ELSE}
    WinTypes,
    WinProcs,
{$ENDIF}
    Messages,
    SysUtils,
    Classes,
    Controls,
    Forms,
    MMSystem,
    MMRegs,
    MMObj,
    MMDSPObj,
    MMUtils,
    MMWaveIO,
    MMPCMSup,
    MMPlgDSP,
    MMPlgVis,
    MMMulDiv,
    MMMath,
    SyncObjs,
    MMFFT
    {$IFDEF _MMDEBUG}
    ,MMDebug
    {$ENDIF}
    ;

const
   {$IFDEF CBUILDER3} {$EXTERNALSYM FFTLen} {$ENDIF}
   FFTLen  = 1024;
   {$IFDEF CBUILDER3} {$EXTERNALSYM TIMEOUT} {$ENDIF}
   TIMEOUT = 5000;

type
   EMMPlugInError = class(Exception);

   {-- TMMDSPPlugin -----------------------------------------------------------}
   TMMDSPPlugin = class(TMMDSPComponent)
   private
      FDataSection   : TMMCriticalSection;
      FEnabled       : Boolean;
      FOpen          : Boolean;
      FStarted       : Boolean;
      FModuleIdx     : integer;
      FDSPPlugIn     : PPlugInDSP;
      FDataSectionOK : Boolean;
      FWaveHdr       : TMMWaveHdr;
      FBytesRead     : Longint;
      FMoreBuffers   : Boolean;
      FDone          : Boolean;

      function  GetLoaded: Boolean;
      function  GetActive: Boolean;
      function  GetNumModules: integer;
      procedure ReadFromInput(lpwh: PWaveHdr; var MoreBuffers: Boolean);

   protected
      procedure ChangeDesigning(aValue: Boolean); override;
      procedure SetPWaveFormat(aValue: PWaveFormatEx); override;
      procedure Opened; override;
      procedure Started; override;
      procedure Stopped; override;
      procedure Reseting; override;
      procedure Closed; override;
      procedure BufferLoad(lpwh: PWaveHdr; var MoreBuffers: Boolean); override;
      procedure BufferReady(lpwh: PWaveHdr); override;

   public
      constructor Create(aOwner: TComponent); override;
      destructor Destroy; override;

      property  PlugIn: PPlugInDSP read FDSPPlugIn;

      function  LoadPlugIn(FileName: TFileName): Boolean;// get all information about the PlugIn
      procedure OpenPlugInEx(Owner: THandle);
      procedure OpenPlugIn;                              // Loads the PlugIn in Memory
      procedure FreePlugIn;                              // remov the PlugIn from Memory


      procedure SelectModule(idx: integer);              // Select a module in the PlugIn
      procedure ConfigModule;                            // configure the module

      procedure ActivateModule;                          // Prepare the Module (maybe show a window)
      procedure ResetModule;                             // Reset the Module
      procedure CloseModule;                             // Close the Module (maybe remove a window)

      property NumModules: integer read GetNumModules;

      property IsLoaded: Boolean read GetLoaded;
      property IsActive: Boolean read GetActive;
      
   published
      property Input;
      property Output;
      property Enabled: Boolean read FEnabled write FEnabled default True;
   end;

   {-- TMMPluginThread --------------------------------------------------------}
   TMMPlugInThread = class(TMMDSPThread)
   private
      procedure SetFPU;
      procedure RestoreFPU;
      procedure Execute; override;
   end;

   PSpectrumData = ^TSpectrumData;
   TSpectrumData = array[0..1,0..575] of integer; { 0=Left;1=Right }
   PWaveFormData = ^TWaveFormData;
   TWaveformData = array[0..1,0..575] of Smallint;{ 0=Left;1=Right }

   TMMVISPlugInDataEvent = procedure(Sender: TObject; lpWaveData: PWaveFormData; lpSpectrumData: PSpectrumData) of object;

   {-- TMMVISPlugin -----------------------------------------------------------}
   TMMVISPlugin = class(TMMDSPComponent)
   private
      FHandle          : THandle;
      FNotifyHandle    : THandle;
      FOpen            : Boolean;
      FStarted         : Boolean;
      FPaused          : Boolean;
      FModuleIndex     : integer;
      FModuleIdx       : integer;
      FVISPlugIn       : PPlugInVIS;
      FInterval        : Integer;
      FEnabled         : Boolean;
      FFileName        : string;

      FpFFT            : PFFTReal;    { the instance for the FFT               }
      FWinBuf          : PIntArray;
      FBuffer          : PChar;
      FBufferBytes     : Longint;
      FWaveBytesDone   : Longint;
      FFFTBytesDone    : Longint;
      FReading         : Boolean;

      FWaveFormData    : TWaveFormData;
      FSpectrumData    : TSpectrumData;

      FPriority        : TThreadPriority;
      FPlugInThread    : TMMPlugInThread;
      FDataSection     : TMMCriticalSection;
      FRenderSection   : TMMCriticalSection;
      FGeneralEvent    : THandle;
      FCloseEvent      : THandle;
      FNotifyEvent     : THandle;
      FRenderEvent     : THandle;
      FOnOpen          : TNotifyEvent;
      FOnClose         : TNotifyEvent;
      FOnData          : TMMVISPlugInDataEvent;
      FOnPlugInActivate: TNotifyEvent;
      FOnPlugInQuit    : TNotifyEvent;

      procedure SetOnData(Event: TMMVISPlugInDataEvent);
      procedure SetEnabled(aValue: Boolean);
      procedure SetPriority(aValue: TThreadPriority);
      function  GetActive: Boolean;
      function  GetLoaded: Boolean;
      function  GetNumModules: integer;
      procedure NotifyHandler(Var Msg: TMessage );

      procedure Init;

      procedure InitThread;
      procedure DoneThread;
      procedure SyncRender;
      procedure Render(TryOnly: Boolean);

   protected
      procedure ChangeDesigning(aValue: Boolean); override;
      procedure SetPWaveFormat(aValue: PWaveFormatEx); override;
      procedure Opened; override;
      procedure Closed; override;
      procedure Started; override;
      procedure Stopped; override;
      procedure Paused; override;
      procedure Restarted; override;
      procedure BufferReady(lpwh: PWaveHdr); override;

   public
      constructor Create(aOwner: TComponent); override;
      destructor  Destroy; override;

      property  PlugIn: PPlugInVIS read FVISPlugIn;

      function  LoadPlugIn(FileName: TFileName): Boolean;// get all information about the PlugIn
      procedure OpenPlugIn;                              // Loads the PlugIn in Memory
      procedure FreePlugIn;                              // remov the PlugIn from Memory

      procedure SelectModule(idx: integer);              // Select a module in the PlugIn
      procedure ConfigModule;                            // configure the module

      procedure ActivateModule;                          // Prepare the Module (maybe show a window)
      procedure CloseModule;                             // Close the Module (maybe remove a window)

      property NumModules: integer read GetNumModules;

      property IsActive: Boolean read GetActive;
      property IsLoaded: Boolean read GetLoaded;

      procedure Trigger;

   published
      property OnOpen : TNotifyEvent read FOnOpen write FOnOpen;
      property OnClose: TNotifyEvent read FOnClose write FOnClose;
      property OnData : TMMVISPlugInDataEvent read FOnData write SetOnData;
      property OnPlugInActivate: TNotifyEvent read FOnPlugInActivate write FOnPlugInActivate;
      property OnPlugInQuit: TNotifyEvent read FOnPlugInQuit write FOnPlugInQuit;

      property Input;
      property Interval: Integer  read FInterval write FInterval default -1;
      property Enabled: Boolean read FEnabled write SetEnabled default True;
      property Priority: TThreadPriority read FPriority write SetPriority default tpNormal;
 end;

procedure Register;

implementation

{$R MMPLUGIN.D32}

procedure Register;
begin
   RegisterComponents('MMDSP',[TMMDSPPlugIn,TMMVISPlugIn]);
end;

const
   CM_VISPLUGIN_ENABLE     = WM_USER+100;
   CM_VISPLUGIN_LOAD       = WM_USER+101;
   CM_VISPLUGIN_OPEN       = WM_USER+102;
   CM_VISPLUGIN_FREE       = WM_USER+103;
   CM_VISPLUGIN_ACTIVATE   = WM_USER+104;
   CM_VISPLUGIN_CLOSE      = WM_USER+105;

   CM_VISPLUGIN_ONACTIVATE = WM_USER+106;
   CM_VISPLUGIN_ONCLOSE    = WM_USER+107;

{== TMMDSPPlugin ============================================================}
constructor TMMDSPPlugin.Create(aOwner: TComponent);
begin
   inherited Create(aOwner);

   FEnabled      := True;
   FOpen         := False;
   FStarted      := False;
   FModuleIdx    := 0;
   FDSPPlugIn    := nil;
   FDataSectionOK:= False;

   if not (csDesigning in ComponentState) then
   begin
      FDataSection := TMMCriticalSection.Create;
      FDataSectionOK := True;
   end;
end;

{-- TMMDSPPlugin ------------------------------------------------------------}
destructor TMMDSPPlugin.Destroy;
begin
   if FDataSectionOK then
   begin
      FreePlugIn;
      FDataSection.Free;
   end;

   inherited Destroy;
end;

{-- TMMDSPPlugin ------------------------------------------------------------}
procedure TMMDSPPlugIn.ChangeDesigning(aValue: Boolean);
begin
   inherited ChangeDesigning(aValue);

   if not (csDesigning in ComponentState) then
   begin
      FDataSection := TMMCriticalSection.Create;
      FDataSectionOK := True;
   end;
end;

{-- TMMDSPPlugin ------------------------------------------------------------}
procedure TMMDSPPlugin.SetPWaveFormat(aValue: PWaveFormatEx);
begin
   if (aValue <> nil) then
   begin
      if not (csDesigning in ComponentState) then
         if not pcmIsValidFormat(aValue) or (aValue.wBitsPerSample <> 16) then
            raise EMMPluginError.Create(LoadResStr(IDS_INVALIDFORMAT));
   end;

   inherited SetPWaveFormat(aValue);
end;

{-- TMMDSPPlugin ------------------------------------------------------------}
procedure TMMDSPPlugin.Opened;
begin
   inherited Opened;

   if not FOpen then
   begin
      if pcmIsValidFormat(PWaveFormat) and (PWaveFormat^.wBitsPerSample = 16) then
      begin
         FWaveHdr.wh.dwBufferLength := BufferSize;
         FWaveHdr.wh.lpData := GlobalAllocMem(2*BufferSize);

         FOpen := True;

         OpenPlugIn;
      end;
   end;
end;

{-- TMMDSPPlugin ------------------------------------------------------------}
procedure TMMDSPPlugin.Closed;
begin
   if FOpen then
   begin
      FOpen := False;

      GlobalFreeMem(Pointer(FWaveHdr.wh.lpData));
   end;

   inherited Closed;
end;

{-- TMMDSPPlugin ------------------------------------------------------------}
procedure TMMDSPPlugin.Started;
begin
   if not FStarted then
   begin
      ResetModule;
      FStarted     := True;
   end;

   inherited Started;
end;

{-- TMMDSPPlugin ------------------------------------------------------------}
procedure TMMDSPPlugin.Stopped;
begin
   if FStarted then
   begin
      FStarted := False;
   end;

   inherited Stopped;
end;

{-- TMMDSPPlugin ------------------------------------------------------------}
procedure TMMDSPPlugin.Reseting;
begin
   ResetModule;

   inherited Reseting;
end;

{-- TMMDSPPlugin ------------------------------------------------------------}
function TMMDSPPlugin.GetLoaded: Boolean;
begin
   Result := (FDSPPlugIn <> nil);
end;

{-- TMMDSPPlugin ------------------------------------------------------------}
function TMMDSPPlugin.GetActive: Boolean;
begin
   Result := IsLoaded and FDSPPlugIn.Modules[FModuleIdx].Active;
end;

{-- TMMDSPPlugin ------------------------------------------------------------}
function TMMDSPPlugin.LoadPlugIn(FileName: TFileName): Boolean;
begin
   FDataSection.Enter;
   try
      FreePlugIn;
      FDSPPlugIn := ReadPlugInDSP(FileName);
   finally
      FDataSection.Leave;
      Result := (FDSPPlugIn <> nil);
   end;
end;

{-- TMMDSPPlugin ------------------------------------------------------------}
procedure TMMDSPPlugin.OpenPlugInEx(Owner: THandle);
begin
   if IsLoaded and not FDSPPlugIn.Open then
   begin
      FDataSection.Enter;
      try
         if not OpenPlugInDSP(FDSPPlugIn,Owner) then
            raise EMMPlugInError.Create('Unable to open Module');
      finally
         FDataSection.Leave;
      end;
   end;
end;

{-- TMMDSPPlugin ------------------------------------------------------------}
procedure TMMDSPPlugin.OpenPlugIn;
var
   Hwnd: Thandle;
begin
   {$IFDEF BUILD_ACTIVEX}
   Hwnd := ParentWindow;
   {$ELSE}
   Hwnd := GetParentForm(TControl(Self.Owner)).Handle;
  {$ENDIF}
  OpenPlugInEx(Hwnd);
end;

{-- TMMDSPPlugin ------------------------------------------------------------}
procedure TMMDSPPlugin.FreePlugIn;
begin
   FDataSection.Enter;
   try
      FreePlugInDSP(FDSPPlugIn);
   finally
      FDataSection.Leave;
   end;
end;

{-- TMMDSPPlugin ------------------------------------------------------------}
procedure TMMDSPPlugIn.SelectModule(idx: integer);
begin
   if IsLoaded and (idx < FDSPPlugIn.NumModules) then
   begin
      FModuleIdx := idx;
   end
   else raise EMMPlugInError.Create('Invalid Module index');
end;

{-- TMMDSPPlugin ------------------------------------------------------------}
function TMMDSPPlugIn.GetNumModules: integer;
begin
   if IsLoaded then
      Result := FDSPPlugIn.NumModules
   else
      Result := 0;
end;

{-- TMMDSPPlugin ------------------------------------------------------------}
procedure TMMDSPPlugIn.ConfigModule;
begin
   if IsLoaded and (FModuleIdx < FDSPPlugIn.NumModules) then
   begin
      ConfigPlugInDSPModule(FDSPPlugIn.Modules[FModuleIdx]);
   end;
end;

{-- TMMDSPPlugin ------------------------------------------------------------}
procedure TMMDSPPlugin.ActivateModule;
begin
   if IsLoaded and (FModuleIdx < FDSPPlugIn.NumModules) then
   begin
      FDataSection.Enter;
      try
         OpenPlugIn;
         if not InitPlugInDSPModule(FDSPPlugIn.Modules[FModuleIdx], PWaveFormat, BufferSize) then
            raise EMMPlugInError.Create('Unable to initialise Module');
         ResetModule;
      finally
         FDataSection.Leave;
      end;
   end;
end;

{-- TMMDSPPlugin ------------------------------------------------------------}
procedure TMMDSPPlugin.ResetModule;
begin
   if IsLoaded and (FModuleIdx < FDSPPlugIn.NumModules) and IsActive then
   begin
      FDataSection.Enter;
      try
         FWaveHdr.wh.dwBytesRecorded := 0;
         FWaveHdr.LoopRec.dwLooping  := False;
         FBytesRead                  := 0;
         FDone                       := False;

         if not RestartPlugInDSPModule(FDSPPlugIn.Modules[FModuleIdx], PWaveFormat, BufferSize) then
            raise EMMPlugInError.Create('Unable to restart Module');
      finally
         FDataSection.Leave;
      end;
   end;
end;

{-- TMMDSPPlugin ------------------------------------------------------------}
procedure TMMDSPPlugin.CloseModule;
begin
   if IsLoaded and (FModuleIdx < FDSPPlugIn.NumModules) then
   begin
      FDataSection.Enter;
      try
         QuitPlugInDSPModule(FDSPPlugIn.Modules[FModuleIdx]);
      finally
         FDataSection.Leave;
      end;
   end;
end;

{-- TMMDSPPlugin ------------------------------------------------------------}
procedure TMMDSPPlugIn.ReadFromInput(lpwh: PWaveHdr; var MoreBuffers: Boolean);
label _Again;
var
   nRead,nDstBytes,nSrcBytes,n: Longint;

begin
   lpwh^.dwBytesRecorded := 0;
   if (Input <> nil) then
   with FWaveHdr.wh do
   begin
      nDstBytes := lpwh^.dwBufferlength;
      nRead := 0;
_Again:
      nSrcBytes := dwBytesRecorded - FBytesRead;
      if (nSrcBytes > 0) then
      begin
         n := Min(nSrcBytes,nDstBytes);
         Move((FWaveHdr.wh.lpData+FBytesRead)^,(lpwh^.lpData+nRead)^,n);
         dec(nDstBytes,n);
         inc(FBytesRead,n);
         inc(nRead,n);
      end;

      { do we need more data ? }
      if (nDstBytes > 0) and not FDone then
      begin
         while not FDone do
         begin
            dwBytesRecorded := 0;

            if FWaveHdr.LoopRec.dwLooping then
            begin
               PMMWaveHdr(lpwh)^.LoopRec.dwLooping := True;
               PMMWaveHdr(lpwh)^.LoopRec.dwLoopTmpCnt := FWaveHdr.LoopRec.dwLoopTmpCnt;
               FWaveHdr.LoopRec.dwLooping := False;
            end;

            FWaveHdr.LoopRec.dwLoop := PMMWaveHdr(lpwh)^.LoopRec.dwLoop;
            if FWaveHdr.LoopRec.dwLoop then
            begin
               FWaveHdr.LoopRec.dwLoopCnt    := PMMWaveHdr(lpwh)^.LoopRec.dwLoopCnt;
               FWaveHdr.LoopRec.dwLoopTmpCnt := PMMWaveHdr(lpwh)^.LoopRec.dwLoopTmpCnt;
               FWaveHdr.LoopRec.dwLooping    := False;
            end;

            Set8087CW(Default8087CW);
            asm
               wait
            end;

            FMoreBuffers := False;
            inherited BufferLoad(@FWaveHdr,FMoreBuffers);

            if not FMoreBuffers or (dwBytesRecorded <= 0) then FDone := True;

            if (dwBytesRecorded > 0) then
            begin
               dwBytesRecorded := ModifySamplesPlugInDSP(FDSPPlugIn.Modules[FModuleIdx],
                                                         Pointer(lpData),
                                                         dwBytesRecorded,
                                                         PWaveFormat);
            end;

            FBytesRead := 0;

            if (dwBytesRecorded > 0) then goto _Again;
         end;
      end;
      MoreBuffers := FMoreBuffers or (dwBytesRecorded-FBytesRead > 0);
      lpwh^.dwBytesRecorded := nRead;
   end;
end;

{-- TMMDSPPlugin ------------------------------------------------------------}
procedure TMMDSPPlugin.BufferLoad(lpwh: PWaveHdr; var MoreBuffers: Boolean);
begin
   FDataSection.Enter;
   try
      if Enabled and FOpen and IsLoaded then
      begin
         ReadFromInput(lpwh,MoreBuffers);
      end
      else inherited BufferLoad(lpwh, MoreBuffers);

   finally
      FDataSection.Leave;
   end;
end;

{-- TMMDSPPlugin ------------------------------------------------------------}
procedure TMMDSPPlugin.BufferReady(lpwh: PWaveHdr);
begin
   FDataSection.Enter;
   try
      if Enabled and FOpen and IsLoaded then
      begin
         lpwh.dwBytesRecorded := ModifySamplesPlugInDSP(FDSPPlugIn.Modules[FModuleIdx],
                                                        Pointer(lpwh.lpData),
                                                        lpwh.dwBytesRecorded,
                                                        PWaveFormat);
      end;

   finally
      FDataSection.Leave;
   end;

   inherited BufferReady(lpwh);
end;

{== TMMVISPlugIn ============================================================}
constructor TMMVISPlugIn.Create(aOwner: TComponent);
begin
   inherited Create(aOwner);

   FHandle      := 0;
   FPlugInThread:= nil;
   FEnabled     := True;
   FOpen        := False;
   FStarted     := False;
   FModuleIdx   := 0;
   FModuleIndex := 0;
   FVISPlugIn   := nil;
   FInterval    := -1;
   FBuffer      := nil;
   FBufferBytes := 0;
   FPriority    := tpNormal;
   FOnData      := nil;

   FDataSection  := TMMCriticalSection.Create;
   FRenderSection:= TMMCriticalSection.Create;

   if not (csDesigning in ComponentState) then
   begin
      FHandle := GetParentForm(TControl(Self.Owner)).Handle;
   end;
end;

{-- TMMVISPlugIn ------------------------------------------------------------}
destructor TMMVISPlugIn.Destroy;
begin
   FOnPlugInActivate := nil;
   FOnPlugInQuit     := nil;

   if (FNotifyHandle <> 0) then
   begin
      SetCallback(FVISPlugIn,nil,0);
      FreePlugIn;
      DoneThread;
      DoneRealFFT(FpFFT);
      GlobalFreeMem(Pointer(FWinBuf));

      DeallocateHwnd(FNotifyHandle);
      FNotifyHandle := 0;
   end;

   FDataSection.Free;
   FRenderSection.Free;

   inherited Destroy;
end;

{-- TMMVISPlugIn ------------------------------------------------------------}
procedure TMMVISPlugIn.ChangeDesigning(aValue: Boolean);
begin
   inherited ChangeDesigning(aValue);

   if not (csDesigning in ComponentState) then
   begin
      {$IFDEF BUILD_ACTIVEX}
      FHandle := ParentWindow;
      {$ELSE}
      FHandle := GetParentForm(TControl(Self.Owner)).Handle;
      {$ENDIF}
   end;
end;

{-- TMMVISPlugIn ------------------------------------------------------------}
procedure TMMVISPlugIn.Init;
begin
   if (FNotifyHandle = 0) then
   begin
      FNotifyHandle := AllocateHwnd(NotifyHandler);
      FpFFT   := InitRealFFT(Trunc(Log2(FFTLen)));
      FWinBuf := GlobalAllocMem(FFTLen * sizeOf(Integer));
      GenWindowTableInt(FWinBuf,1,Trunc(Log2(FFTLen)));
      InitThread;
   end;
end;

{-- TMMVISPlugIn ------------------------------------------------------------}
procedure TMMVISPlugIn.InitThread;
begin
   { create event objects }
   FGeneralEvent := CreateEvent(nil, False, False, nil);
   FCloseEvent   := CreateEvent(nil, False, False, nil);
   FNotifyEvent  := CreateEvent(nil, False, False, nil);
   FRenderEvent  := CreateEvent(nil, False, False, nil);

   { create the output thread }
   FPlugInThread := TMMPlugInThread.CreateSuspended(Self);
   if (FPlugInThread = nil) then
       raise EMMPlugInError.Create(LoadResStr(IDS_THREADERROR));

   FPluginThread.FreeOnTerminate := True;
   FPlugInThread.Resume;

   { Wait for it to start... }
   if WaitForSingleObject(FGeneralEvent, TIMEOUT) <> WAIT_OBJECT_0 then
      raise EMMPlugInError.Create(LoadResStr(IDS_THREADERROR));
end;

{-- TMMVISPlugIn ------------------------------------------------------------}
procedure TMMVISPlugIn.DoneThread;
begin
   if (FGeneralEvent <> 0) then
   begin
      { Force the output thread to close... }
      SetEvent(FCloseEvent);

      { ...and wait for it to die }
      WaitForSingleObject(FGeneralEvent, TIMEOUT);

      { release events }
      CloseHandle(FGeneralEvent);
      CloseHandle(FCloseEvent);
      CloseHandle(FNotifyEvent);
      CloseHandle(FRenderEvent);
      FGeneralEvent := 0;
      FCloseEvent   := 0;
      FNotifyEvent  := 0;
      FRenderEvent  := 0;
   end;
end;

{-- TMMVISPlugIn ------------------------------------------------------------}
procedure TMMVISPlugIn.SetOnData(Event: TMMVISPlugInDataEvent);
begin
   FOnData := Event;
   if assigned(FOnData) and (FPlugInThread <> nil) then
       PostThreadMessage(FPlugInThread.ThreadID,CM_VISPLUGIN_ENABLE, 0, 0);
end;

{-- TMMVISPlugIn ------------------------------------------------------------}
procedure TMMVISPlugIn.SetPWaveFormat(aValue: PWaveFormatEx);
begin
   if (aValue <> nil) then
   begin
      if not pcmIsValidFormat(aValue) or (aValue.wBitsPerSample <> 16) then
         raise EMMPluginError.Create(LoadResStr(IDS_INVALIDFORMAT));
   end;

   inherited SetPWaveFormat(aValue);
end;

{-- TMMVISPlugIn ------------------------------------------------------------}
procedure TMMVISPlugIn.Opened;
begin
   if not FOpen then
   begin
      if pcmIsValidFormat(PWaveFormat) and (PWaveFormat^.wBitsPerSample = 16) then
      begin
         FBuffer       := GlobalAllocMem(3*BufferSize);
         FBufferBytes  := 0;
         FWaveBytesDone:= 0;
         FFFTBytesDone := 0;
         FReading      := False;
         FOpen         := True;

         OpenPlugIn;

         if IsLoaded and (FVISPlugIn.Modules[FModuleIdx].ModuleData <> nil) then
         with FVISPlugIn.Modules[FModuleIdx].ModuleData^ do
         begin
            sRate := PWaveFormat^.nSamplesPerSec;
            nCh   := PWaveFormat^.nChannels;
         end;

         if assigned(FOnOpen) then FOnOpen(Self);
      end;
   end;

   inherited Opened;
end;

{-- TMMVISPlugIn ------------------------------------------------------------}
procedure TMMVISPlugIn.Closed;
begin
   if FOpen then
   begin
      FDataSection.Enter;
      try
         FOpen := False;
         GlobalFreeMem(Pointer(FBuffer));
      finally
         FDataSection.Leave;
      end;
      if assigned(FOnClose) then FOnClose(Self);
   end;

   inherited Closed;
end;

{-- TMMVISPlugIn ------------------------------------------------------------}
procedure TMMVISPlugIn.Started;
begin
   if FOpen and not FStarted then
   begin
      FStarted := True;
   end;

   inherited Started;
end;

{-- TMMVISPlugIn ------------------------------------------------------------}
procedure TMMVISPlugIn.Stopped;
begin
   if FOpen and FStarted then
   begin
      FBufferBytes := 0;
      FStarted := False;
   end;

   inherited Stopped;
end;

{-- TMMVISPlugIn ------------------------------------------------------------}
procedure TMMVISPlugIn.Paused;
begin
   if FOpen and FStarted and not FPaused then
   begin
      FBufferBytes := 0;
      FPaused := True;
   end;

   inherited Paused;
end;

{-- TMMVISPlugIn ------------------------------------------------------------}
procedure TMMVISPlugIn.Restarted;
begin
   if FOpen and FStarted and FPaused then
   begin
      FPaused := False;
   end;

   inherited Restarted;
end;

{-- TMMVISPlugIn ------------------------------------------------------------}
function TMMVISPlugin.GetActive: Boolean;
begin
   Result := IsLoaded and FVISPlugIn.Modules[FModuleIdx].Active;
end;

{-- TMMVISPlugIn ------------------------------------------------------------}
function TMMVISPlugin.GetLoaded: Boolean;
begin
   Result := (FVISPlugIn <> nil);
end;

{-- TMMVISPlugIn ------------------------------------------------------------}
function TMMVISPlugIn.LoadPlugIn(FileName: TFileName): Boolean;
begin
   {$IFDEF _MMDEBUG}
   DB_WriteStrLn(0,'Load Module...');
   {$ENDIF}

   Init;

   FFileName := FileName;
   ResetEvent(FNotifyEvent);
   PostThreadMessage(FPlugInThread.ThreadID,CM_VISPLUGIN_LOAD,0,0);
   while (WaitForSingleObject(FNotifyEvent,0) <> WAIT_OBJECT_0) do WinYield(FHandle);

   {$IFDEF _MMDEBUG}
   DB_WriteStrLn(0,'Module loaded...');
   DB_WriteStrLn(0,'----------------');
   {$ENDIF}

   Result := (FVISPlugIn <> nil);
end;

{-- TMMVISPlugIn ------------------------------------------------------------}
procedure TMMVISPlugIn.OpenPlugIn;
begin
   if IsLoaded then
   begin
      {$IFDEF _MMDEBUG}
      DB_WriteStrLn(0,'Open Module...');
      {$ENDIF}

      ResetEvent(FNotifyEvent);
      PostThreadMessage(FPlugInThread.ThreadID,CM_VISPLUGIN_OPEN,0,0);
      while (WaitForSingleObject(FNotifyEvent,0) <> WAIT_OBJECT_0) do WinYield(FHandle);

      {$IFDEF _MMDEBUG}
      DB_WriteStrLn(0,'Module open...');
      DB_WriteStrLn(0,'----------------');
      {$ENDIF}
   end;
end;

{-- TMMVISPlugIn ------------------------------------------------------------}
procedure TMMVISPlugIn.FreePlugIn;
begin
   if IsLoaded then
   begin
      {$IFDEF _MMDEBUG}
      DB_WriteStrLn(0,'Free Module...');
      {$ENDIF}

      ResetEvent(FNotifyEvent);
      PostThreadMessage(FPlugInThread.ThreadID,CM_VISPLUGIN_FREE,0,0);
      while (WaitForSingleObject(FNotifyEvent,0) <> WAIT_OBJECT_0) do WinYield(FHandle);

      {$IFDEF _MMDEBUG}
      DB_WriteStrLn(0,'Module free...');
      DB_WriteStrLn(0,'----------------');
      {$ENDIF}
   end;
end;

{-- TMMVISPlugIn ------------------------------------------------------------}
procedure TMMVISPlugIn.SelectModule(idx: integer);
begin
   if IsLoaded and (idx < FVISPlugIn.NumModules) then
   begin
      FModuleIndex := idx;
   end
   else raise EMMPlugInError.Create('Invalid Module index');
end;

{-- TMMVISPlugIn ------------------------------------------------------------}
function TMMVISPlugIn.GetNumModules: integer;
begin
   if IsLoaded then
      Result := FVISPlugIn.NumModules
   else
      Result := 0;
end;

{-- TMMVISPlugIn ------------------------------------------------------------}
procedure TMMVISPlugIn.ConfigModule;
begin
   if IsLoaded and (FModuleIdx < FVISPlugIn.NumModules) then
   begin
      ConfigPlugInVISModule(FVISPlugIn.Modules[FModuleIdx]);
   end;
end;

{-- TMMVISPlugIn ------------------------------------------------------------}
procedure TMMVISPlugIn.ActivateModule;
begin
   if IsLoaded then
   begin
      {$IFDEF _MMDEBUG}
      DB_WriteStrLn(0,'Activate Module...');
      {$ENDIF}

      ResetEvent(FNotifyEvent);
      PostThreadMessage(FPlugInThread.ThreadID,CM_VISPLUGIN_ACTIVATE, 0, 0);
      while (WaitForSingleObject(FNotifyEvent,0) <> WAIT_OBJECT_0) do WinYield(FHandle);

      {$IFDEF _MMDEBUG}
      DB_WriteStrLn(0,'Module Activated...');
      DB_WriteStrLn(0,'----------------');
      {$ENDIF}
   end;
end;

{-- TMMVISPlugIn ------------------------------------------------------------}
procedure TMMVISPlugIn.CloseModule;
begin
   if IsLoaded and (FModuleIdx < FVISPlugIn.NumModules) then
   begin
      {$IFDEF _MMDEBUG}
      DB_WriteStrLn(0,'Close Module...');
      {$ENDIF}

      ResetEvent(FNotifyEvent);
      PostThreadMessage(FPlugInThread.ThreadID,CM_VISPLUGIN_CLOSE, 0, 0);
      while (WaitForSingleObject(FNotifyEvent,0) <> WAIT_OBJECT_0) do WinYield(FHandle);

      if assigned(FOnPlugInQuit) then FOnPlugInQuit(Self);

      {$IFDEF _MMDEBUG}
      DB_WriteStrLn(0,'Module closed...');
      DB_WriteStrLn(0,'----------------');
      {$ENDIF}
   end;
end;

{-- TMMVISPlugIn ------------------------------------------------------------}
procedure TMMVISPlugIn.SetEnabled(aValue: Boolean);
begin
   if (aValue <> FEnabled) then
   begin
      FEnabled := aValue;
      if (FPlugInThread <> nil) then
          PostThreadMessage(FPlugInThread.ThreadID,CM_VISPLUGIN_ENABLE, 0, 0);
   end;
end;

{-- TMMVISPlugIn ------------------------------------------------------------}
procedure TMMVISPlugIn.SetPriority(aValue: TThreadPriority);
begin
   if (aValue <> FPriority) then
   begin
      FPriority := aValue;
      if (FPlugInThread <> nil) then
      begin
         FPlugInThread.Priority := FPriority;
      end;
   end;
end;

{-- TMMVISPlugIn ------------------------------------------------------------}
procedure TMMVISPlugIn.BufferReady(lpwh: PWaveHdr);
var
   nBytes,TotalBytes: Longint;
   Time: Longint;
begin
   if FEnabled and FOpen and (IsLoaded or assigned(FOnData)) then
   begin
      FDataSection.Enter;
      try
         TotalBytes := FBufferBytes;

         if (PMMWaveHdr(lpwh)^.lpNext = nil) then
         begin
            if (TotalBytes >= 2*BufferSize) then
            begin
               GlobalMoveMem((FBuffer+BufferSize)^,FBuffer^,BufferSize);
               dec(TotalBytes,BufferSize);
            end;
         end
         else TotalBytes := 0;

         nBytes := Min(lpwh^.dwBytesRecorded,BufferSize);
         GlobalMoveMem(lpwh^.lpData^,(FBuffer+TotalBytes)^,nBytes);
         inc(TotalBytes,nBytes);

         if (PMMWaveHdr(lpwh)^.lpNext <> nil) then
         begin
            nBytes := Min(PMMWaveHdr(lpwh)^.lpNext^.dwBytesRecorded,BufferSize);
            GlobalMoveMem(PMMWaveHdr(lpwh)^.lpNext^.lpData^,(FBuffer+TotalBytes)^,nBytes);
            inc(TotalBytes,nBytes);
         end;

         FBufferBytes   := TotalBytes;
         FWaveBytesDone := 0;
         FFFTBytesDone  := 0;
      finally
         FDataSection.Leave;
      end;
   end;

   inherited BufferReady(lpwh);
end;

{-------------------------------------------------------------------------}
procedure TMMVISPlugIn.SyncRender;
begin
   FOnData(Self,@FWaveFormData,@FSpectrumData);
end;

{-------------------------------------------------------------------------}
procedure TMMVISPlugIn.Trigger;
begin
   if (FRenderEvent <> 0) then
       SetEvent(FRenderEvent);
end;

{-------------------------------------------------------------------------}
procedure TMMVISPlugIn.Render(TryOnly: Boolean);
var
   i,nCh,nChDst,ch: integer;
   lpWaveFormData: PWaveFormData;
   lpSpectrumData: PSpectrumData;
   lpWaveFormDataShort: PWaveFormDataShort;
   lpSpectrumDataShort: PSpectrumDataShort;
   pS: PSmallArray;
   pF: PFloatArray;
   re,im,a2: Float;
   fTempL,fTempR: array[0..FFTLen] of Float;
   Ready,Fill: Boolean;
   InternalMode,DoEnter: Boolean;

begin
   try
      Ready := False;
      Fill  := True;

      if TryOnly then
      begin
         DoEnter := FRenderSection.TryEnter;
      end
      else
      begin
         FRenderSection.Enter;
         DoEnter := True;
      end;

      if DoEnter then
      try
         FDataSection.Enter;
         try
            FReading := True;
            if assigned(FOnData) or (IsLoaded and (FVISPlugIn^.Modules[FModuleIdx].ModuleData <> nil)) then
            begin
               InternalMode := (FVisPlugIn = nil) or (FVISPlugIn^.Modules[FModuleIdx].ModuleData = nil);

               lpWaveFormData := @FWaveFormData[0,0];
               lpSpectrumData := @FSpectrumData[0,0];

               if FOpen and FStarted and not FPaused and (FBuffer <> nil) and (FBufferBytes >= 2*BufferSize) then
               begin
                  nCh := PWaveFormat.nChannels;
                  if (FBufferBytes-FWaveBytesDone >= 2*nCh*576) then
                  begin
                     pS := Pointer(FBuffer+FWaveBytesDone);
                     for ch := 0 to nCh-1 do
                     begin
                        for i := 0 to 576-1 do
                            lpWaveFormData[ch,i] := pS^[nCh*i];
                        inc(PChar(pS),2);
                     end;
                     if (nCh = 1) then
                        for i := 0 to 576-1 do
                           lpWaveFormData[1,i] := lpWaveFormData[0,i];

                     inc(FWaveBytesDone,2*nCh*576);
                  end;

                  if InternalMode then
                     nChDst := 1
                  else
                     nChDst := nCh;

                  if (FBufferBytes-FFFTBytesDone >= 2*nCh*FFTlen) then
                  begin
                     pS := Pointer(FBuffer+FFFTBytesDone);

                     if not InternalMode then
                     begin
                        for ch := 0 to nCh-1 do
                        begin
                           if ch = 0 then
                              pF := @fTempL
                           else
                              pF := @fTempR;

                           for i := 0 to FFTLen-1 do
                               pF[i] := MulDiv32(pS^[nCh*i],FWinBuf^[i],32768);

                           inc(PChar(pS),2);
                        end;
                     end
                     else
                     begin
                        pF := @fTempL;
                        for i := 0 to FFTLen-1 do
                            pF[i] := MulDiv32((pS^[nCh*i]+pS^[nCh*i+1])div 2,FWinBuf^[i],32768);
                     end;

                     FReading := False;

                     for ch := 0 to nChDst-1 do
                     begin
                        if ch = 0 then
                           pF := @fTempL
                        else
                           pF := @fTempR;

                        { calc the FFT }
                        DoRealFFT(FpFFT,pF,1);

                        for i := 0 to FFTLen div 2-1 do
                        begin
                           { Compute the magnitude }
                           re := pF[i+i]/(FFTLen div 2);
                           im := pF[i+i+1]/(FFTLen div 2);
                           a2 := re*re+im*im;

                           { Watch for possible overflow }
                           if a2 < 0 then a2 := 0;
                           lpSpectrumData[ch,i] := Round(sqrt(a2)*16);
                        end;
                     end;

                     if (nCh = 1) then
                         for i := 0 to FFTLen div 2-1 do
                             lpSpectrumData[1,i] := lpSpectrumData[0,i];

                     inc(FFFTBytesDone,2*nCh*(FFTLen div 2));
                  end;

                  Fill := False;
               end;

               if Fill then
               begin
                  GlobalFillMem(lpWaveFormData^,sizeOf(lpWaveFormData^),0);
                  GlobalFillMem(lpSpectrumData^,sizeOf(lpSpectrumData^),0);
               end;

               Ready := True;
            end;

         finally
            FReading := False;
            FDataSection.Leave;
         end;

         if Ready then
         begin
            if not TryOnly and assigned(FOnData) then
               GlobalSynchronize(SyncRender);

            if not InternalMode and IsLoaded and
               (FVISPlugIn^.Modules[FModuleIdx].ModuleData <> nil) and
               (FVISPlugIn^.Modules[FModuleIdx].Active) then
            begin
               lpWaveFormDataShort := @FVISPlugIn^.Modules[FModuleIdx].ModuleData.WaveFormData[0,0];
               lpSpectrumDataShort := @FVISPlugIn^.Modules[FModuleIdx].ModuleData.SpectrumData[0,0];
               for i := 0 to 576-1 do
               begin
                  lpWaveFormDataShort[0,i] := lpWaveFormData[0,i] div 256;
                  lpWaveFormDataShort[1,i] := lpWaveFormData[1,i] div 256;
                  lpSpectrumDataShort[0,i] := lpSpectrumData[0,i] div 256;
                  lpSpectrumDataShort[1,i] := lpSpectrumData[1,i] div 256;
               end;

               if not RenderPlugInVISModule(FVISPlugIn.Modules[FModuleIdx]) then
                  ClosePlugInVIS(FVISPlugIn);
            end;
         end;

      finally
         FRenderSection.Leave;
      end;

   except
      // no exception here please...
   end;
end;

{-------------------------------------------------------------------------}
procedure TMMVISPlugIn.NotifyHandler(Var Msg: TMessage );
begin
  with Msg do
  try
     if (wParam = Longint(Self)) then
     case Msg of
       CM_VISPLUGIN_ONACTIVATE:
       begin
          if assigned(FOnPlugInActivate) then
             FOnPlugInActivate(Self);
       end;
       CM_VISPLUGIN_ONCLOSE:
       begin
          if assigned(FOnPlugInQuit) then
             FOnPlugInQuit(Self);
       end;
     end;
  except
     Application.HandleException(Self);
  end;
end;

{-------------------------------------------------------------------------}
procedure PlugInCallBack(User: Longint; aAction: TPlugInCBAction); stdcall;
begin
   with TMMVISPlugIn(User) do
   begin
      if not (csDestroying in ComponentState) then
      case aAction of
         paActivate: if assigned(FOnPlugInActivate) then
                        PostMessage(TMMVISPlugIn(User).FNotifyHandle,CM_VISPLUGIN_ONACTIVATE,User,0);
             paQuit: if assigned(FOnPlugInQuit) then
                        PostMessage(TMMVISPlugIn(User).FNotifyHandle,CM_VISPLUGIN_ONCLOSE,User,0);
      end;
   end;
end;

{-------------------------------------------------------------------------}
procedure TMMPlugInThread.SetFPU;
var
  Flags: Word;
begin
   asm
      mov    ax, $133F
      mov    Flags, ax
      fldcw  Flags
      fwait
   end;
end;

{-------------------------------------------------------------------------}
procedure TMMPlugInThread.RestoreFPU;
var
  Flags: Word;
begin
   asm
      mov    ax, $1332
      mov    Flags, ax
      fldcw  Flags
      fwait
   end;
end;

{-------------------------------------------------------------------------}
procedure TMMPlugInThread.Execute;
{- Wait for and process messages }
var
   Res  : DWORD;
   Msg  : TMsg;
   Time : integer;
   Handles: array[0..2] of THandle;

begin
   with TMMVISPlugIn(Owner) do
   try
      Self.Priority := FPriority;

      Handles[0] := FCloseEvent;
      Handles[1] := FRenderEvent;

      { make sure we have a message queue... }
      PeekMessage(Msg, 0, 0, 0, PM_NOREMOVE);

      { Ready to go, set the output event }
      SetEvent(FGeneralEvent);

      while not Terminated do
      begin
         try
            if not PeekMessage(Msg, 0, 0, 0, PM_REMOVE) then
            begin
               if FEnabled and assigned(Input) and
                  (assigned(FOnData) or ((FVISPlugIn <> nil) and (FVISPlugIn.Modules[FModuleIdx].Active))) then
               begin
                  if (FInterval >= 0) or (FVISPlugIn = nil) or not FVISPlugIn.Modules[FModuleIdx].Active then
                  begin
                     if assigned(FOnData) and (FVISPlugIn = nil) and (FInterval < 0) then
                         Time := 25
                     else
                         Time := Interval;
                  end
                  else
                      Time := FVISPlugIn.Modules[FModuleIdx].ModuleData.delayMs;

                  if (Time < 0) then Time  := 0;
                  if (Time > 50) then Time := 20;
               end
               else
                   Time := INFINITE;

               Res := MsgWaitForMultipleObjects(2, Handles, False, Time, QS_ALLINPUT);
               case Res of
                  WAIT_FAILED:       { Wait failed. Should not happen. }
                  begin
                     Continue;
                  end;
                  WAIT_TIMEOUT,       { TimeOut. Render a Frame. }
                  WAIT_OBJECT_0+1:    { Render Event received.      }
                  begin
                     Render(False);
                     Continue;
                  end;
                  WAIT_OBJECT_0:     { CloseEvent signaled!            }
                  begin
                     { Finished here, okay to close }
                     {$IFDEF _MMDEBUG}
                     DB_WriteStrLn(0,'Terminate received...');
                     {$ENDIF}
                     exit;
                  end;
                  WAIT_OBJECT_0+2:    { New message was received.      }
                  begin
                     { Get the message that woke us up by looping again.}
                     Continue;
                  end;
               end;
            end;

            { Process the message. }
            with msg do
            begin
               if ((Message >= CM_VISPLUGIN_ENABLE) and (Message <= CM_VISPLUGIN_CLOSE)) or
                   (Message = WM_QUIT) then
               begin
                  FDataSection.Enter;
                  try
                     case Message of
                       WM_QUIT:
                       begin
                          {$IFDEF _MMDEBUG}
                          DB_WriteStrLn(0,'WM_QUIT received...');
                          {$ENDIF}

                          if IsLoaded and FVISPlugIn.Modules[FModuleIdx].Active then
                          begin
                             ClosePlugInVIS(FVISPlugIn);

                            {$IFDEF _MMDEBUG}
                            DB_WriteStrLn(0,'Module closed...');
                            DB_WriteStrLn(0,'----------------');
                            {$ENDIF}
                          end;
                       end;
                       CM_VISPLUGIN_ENABLE:
                       begin
                          {$IFDEF _MMDEBUG}
                          DB_WriteStrLn(0,'Enabled received...');
                          {$ENDIF}

                          // Do nothing...
                       end;
                       CM_VISPLUGIN_LOAD:
                       try
                          {$IFDEF _MMDEBUG}
                          DB_WriteStrLn(0,'Load received...');
                          {$ENDIF}
                          FreePlugInVIS(FVISPlugIn);
                          FVISPlugIn := ReadPlugInVIS(FFileName);
                       finally
                          {$IFDEF _MMDEBUG}
                          DB_WriteStrLn(0,'Setting Event!');
                          {$ENDIF}
                          SetEvent(FNotifyEvent);
                       end;

                       CM_VISPLUGIN_OPEN:
                       try
                          {$IFDEF _MMDEBUG}
                          DB_WriteStrLn(0,'Open received...');
                          {$ENDIF}
                          if not OpenPlugInVIS(FVISPlugIn,FHandle) then
                             raise EMMPlugInError.Create('Unable to open Module');

                          SetCallback(FVISPlugIn,PlugInCallBack,Longint(Self.Owner));

                       finally
                          {$IFDEF _MMDEBUG}
                          DB_WriteStrLn(0,'Setting Event!');
                          {$ENDIF}
                          SetEvent(FNotifyEvent);
                       end;

                       CM_VISPLUGIN_FREE:
                       try
                          {$IFDEF _MMDEBUG}
                          DB_WriteStrLn(0,'Free received...');
                          {$ENDIF}
                          FreePlugInVIS(FVISPlugIn);

                       finally
                          {$IFDEF _MMDEBUG}
                          DB_WriteStrLn(0,'Setting Event!');
                          {$ENDIF}
                          SetEvent(FNotifyEvent);
                       end;

                       CM_VISPLUGIN_ACTIVATE:
                       try
                          {$IFDEF _MMDEBUG}
                          DB_WriteStrLn(0,'Activate Received...');
                          {$ENDIF}
                          if (FModuleIndex <> FModuleIdx) then
                              QuitPlugInVISModule(FVISPlugIn.Modules[FModuleIdx]);

                          FModuleIdx := FModuleIndex;

                          SetFPU;

                          if not OpenPlugInVIS(FVISPlugIn,FHandle) then
                             QuitPlugInVISModule(FVISPlugIn.Modules[FModuleIdx])
                          else if not InitPlugInVISModule(FVISPlugIn.Modules[FModuleIdx], PWaveFormat) then
                             QuitPlugInVISModule(FVISPlugIn.Modules[FModuleIdx]);

                       finally
                          {$IFDEF _MMDEBUG}
                          DB_WriteStrLn(0,'Setting Event!');
                          {$ENDIF}
                          SetEvent(FNotifyEvent);
                       end;

                       CM_VISPLUGIN_CLOSE:
                       try
                          {$IFDEF _MMDEBUG}
                          DB_WriteStrLn(0,'Close received...');
                          {$ENDIF}
                          QuitPlugInVISModule(FVISPlugIn.Modules[FModuleIdx]);

                       finally
                          {$IFDEF _MMDEBUG}
                          DB_WriteStrLn(0,'Setting Event!');
                          {$ENDIF}
                          SetEvent(FNotifyEvent);
                       end;
                     end;

                  finally
                     FDataSection.Leave;
                     Msg.Message := 0;
                  end;
               end
               else
               begin
                  {$IFDEF _MMDEBUG}
                  DB_WriteStrLn(0,'Message: '+IntToStr(Msg.Message));
                  {$ENDIF}

                  { Unknown message received }
                  TranslateMessage(Msg);
                  DispatchMessage(Msg);
               end;
            end;

         except
            Application.HandleException(nil);
         end;
      end;

   finally
     SetEvent(FGeneralEvent);
     {$IFDEF _MMDEBUG}
     DB_WriteStrLn(0,'Thread terminated.');
     {$ENDIF}
   end;
end;

end.

