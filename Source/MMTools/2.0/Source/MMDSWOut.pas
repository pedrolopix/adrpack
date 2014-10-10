{========================================================================}
{=                (c) 1995-98 SwiftSoft Ronald Dittrich                 =}
{========================================================================}
{=                          All Rights Reserved                         =}
{========================================================================}
{=  D 01099 Dresden             = Fax.: +49(0)351-8037944               =}
{=  Loewenstr.7a                = info@swiftsoft.de                     =}
{========================================================================}
{=  Actual versions on http://www.swiftsoft.de/index.html               =}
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
{=  $Date: 05.11.98 - 17:23:30 $                                        =}
{========================================================================}
unit MMDSWOut;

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
  Dialogs,
  MMSystem,
  MMObj,
  MMUtils,
  MMDSPObj,
  MMDSPMtr,
  MMRegs,
  MMWaveIO,
  MMDSound,
  MMDSystm
  {$IFDEF _MMDEBUG}
  ,MMDebug
  {$ENDIF};

{$IFDEF _MMDEBUG}
   {$DEFINE NUMERATE}
   const
        DEBUGLEVEL = 0; { 0,1,2 }
{$ENDIF}

const
  {$IFDEF CBUILDER3} {$EXTERNALSYM MAXERRORLENGTH} {$ENDIF}
  MAXERRORLENGTH     = 255;
  {$IFDEF CBUILDER3} {$EXTERNALSYM MAXOUTBUFFERS} {$ENDIF}
  MAXOUTBUFFERS      = 500;
  {$IFDEF CBUILDER3} {$EXTERNALSYM MINBUFFERSIZE} {$ENDIF}
  MINBUFFERSIZE      = 256;
  FIX_BUFFERS        : Boolean = True;
  DSWAVEOUT_PRIORITY : TThreadPriority = tpHigher;

type
  EMMDSWaveOutError    = class(Exception);
  TMMDSWaveOutStates   = (dssClose, dssOpen, dssPlay, dssPause);
  TMMDSWaveOutState    = set of TMMDSWaveOutStates;
  { Pointers to waveOut headers }
  TMMDSWaveOutHdrs     = array[0..MAXOUTBUFFERS-1] of PWaveHdr;

  TMMDSWaveOut = class;
  {-- TMMDSWaveOutThread ------------------------------------------------}
  TMMDSWaveOutThread = class(TMMDSPThread)
  private
     procedure Execute; override;
  end;

  {-- TMMDSWAVEOUT ------------------------------------------------------}
  TMMDSWaveOut = class(TMMCustomWaveOutComponent)
  private
    FHandle        : THandle;          { handle used for callback window    }
    FDevices       : TList;            { device list for all devices        }
    FDeviceID      : TMMDeviceID;      { DSWAVEOUT device ID                }
    FHDSWaveOut    : HWaveOut;         { Handle to output device            }
    FState         : TMMDSWaveOutState;{ Current device state               }
    FDSWaveOutHdrs : TMMDSWaveOutHdrs; { WaveOut Headers and Buffers        }
    FBufferOutIdx  : integer;          { the current Out Header/BufferIndex }
    FBufferInIdx   : integer;          { the current In Header/BufferIndex  }
    FCallbackMode  : TMMCBMode;        { use Window or Callback function    }
    FError         : integer;          { Last DSWaveOut Error               }
    FProductName   : String;
    FInHandler     : integer;          { marks that we in any event handler }
    FStarted       : Boolean;          { device is now started              }
    FStopIt        : Boolean;          { we should stop playing if possible }
    FCloseIt       : Boolean;          { we should close device if possible }
    FStopping      : Boolean;          { we actually stop the device        }
    FClosing       : Boolean;          { we actually close the device       }
    FReseting      : Boolean;          { we actually reseting the device    }
    FMoreBuffers   : Boolean;          { more buffers to write ?            }
    FLooping       : Boolean;          { loop playing or not                }
    FLoopCount     : Word;             { number of loops                    }
    FLoopTempCount : integer;          { temp loop counter for playing      }
    FLoopPos       : Longint;          { adjust for loop ang GetPosition    }
    FOldPosition   : Longint;          { the old play position before pause }
    FBytesPlayed   : Longint;          { total bytes we have realy played   }
    FNumBuffers    : integer;          { number of buffers for queue        }
    FBuffersUsed   : integer;          { the real buffers we have in use    }
    FBufferCounter : integer;          { buffer counter for buffers in use  }

    FTimeFormat    : TMMTimeFormats;   { the actual time format for Position}
    FVolume        : Longint;          { the actual volume                  }
    FPan           : Longint;          { the actual pan                     }
    FRate          : Longint;          { the actual playbackrate            }

    FThreadError   : Boolean;          { Error in Thread Handler            }
    FOutThread     : TMMDSWaveOutThread;{ Output Thread for callback handling}
    DataSection    : TRtlCriticalSection;{ CriticalSection Object           }
    DataSectionOK  : Boolean;          { CriticalSection is prepared        }
    FOutEvent      : THandle;          { event object for notify handling   }
    FCloseEvent    : THandle;          { event object to close the device   }
    FResetEvent    : THandle;          { event object to reset the device   }

    { Events }
    FOnError       : TNotifyEvent;     { Error occured                      }
    FOnBufferFilled: TMMBufferEvent;   { Wave buffer filled event           }
    FOnLooping     : TNotifyEvent;     { Wave was at end and is looped      }
    FOnOpen        : TNotifyEvent;     { Wave Device succ. opened           }
    FOnStart       : TNotifyEvent;     { Wave Device succ. started          }
    FOnPause       : TNotifyEvent;     { Wave Device succ. paused           }
    FOnRestart     : TNotifyEvent;     { Wave Device succ. restarted        }
    FOnStop        : TNotifyEvent;     { Wave Device succ. stopped          }
    FOnClose       : TNotifyEvent;     { Wave Device succ. closed           }

    function  GetNumDevs: integer;
    function  GetDevices(Index: integer): PDSDRIVERDESC;
    procedure SetTimeFormat(aValue: TMMTimeFormats);
    procedure SetLooping(aValue: Boolean);
    procedure SetLoopCount(aValue: Word);
    function  GetSamplePosition: Longint;
    procedure SetVolume(aValue: Longint);
    function  GetVolume: Longint;
    procedure SetPan(aValue: Longint);
    function  GetPan: Longint;
    procedure SetRate(aValue: Longint);
    function  GetRate: Longint;
    procedure DSWaveOutHandler(VAR Msg: TMessage);
    procedure AllocWaveHeader(VAR lpWaveHdr: PWaveHdr);
    procedure FreeWaveHeaders;
    procedure PrepareWaveHeader(lpWaveHdr: PWaveHdr);
    procedure UnPrepareWaveHeaders;
    function  LoadWaveHeader(lpWaveHdr: PWaveHdr): Longint;
    procedure QueueWaveHeader(lpWaveHdr: PWaveHdr);
    procedure ProcessWaveHeader(lpWaveHdr: PWaveHdr);

    procedure InitThread;
    procedure DoneThread;
    procedure CloseEvents;

    procedure InitCritical;
    procedure EnterCritical;
    procedure LeaveCritical;
    procedure DoneCritical;

    procedure DoOpened;
    procedure DoClosed;
    procedure DoStarted;
    procedure DoPaused;
    procedure DoRestarted;
    procedure DoStopped;
    procedure DoBufferFilled(lpwh: PWaveHdr);
    procedure DoBufferReady(lpwh: PWaveHdr);

  protected
    procedure SetPWaveFormat(aValue: PWaveFormatEx); override;
    procedure SetBufferSize(aValue: Longint); override;
    function  GetBufferSize: Longint; override;
    procedure SetNumBuffers(aValue: integer); override;
    function  GetNumBuffers: integer; override;
    procedure SetDeviceID(aValue: TMMDeviceID); override;
    function  GetDeviceID: TMMDeviceID; override;
    procedure SetProductName(aValue: string); override;
    function  GetProductName: string; override;
    procedure SetCallBackMode(aValue: TMMCBMode); override;
    function  GetCallBackMode: TMMCBMode; override;
    function  GetPosition: MM_int64; override;

    procedure Error(Msg: string); virtual;

    procedure Opened; override;
    procedure Started; override;
    procedure Paused; override;
    procedure Restarted; override;
    procedure Stopped; override;
    procedure Closed; override;
    procedure BufferReady(lpwh: PWaveHdr); override;
    procedure BufferLoad(lpwh: PWaveHdr; var MoreBuffers: Boolean); override;

  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    
    procedure Open; override;
    procedure Close; override;
    procedure Reset; override;
    procedure Start; override;
    procedure Pause; override;
    procedure Restart; override;
    procedure Stop; override;

    function  QueryDevice(DeviceID: TMMDeviceID; pwfx: PWaveFormatEx): Boolean;

    { maybe you must syncronize anything if UseThread = True ? }
    procedure SynchronizeVCL(VCLProc: TThreadMethod);

    property Handle: HWaveOut read FHDSWaveOut;
    property Numdevs: integer read GetNumdevs;
    property Devices[Index: integer]: PDSDRIVERDESC read GetDevices;
    property State: TMMDSWaveOutState read FState;
    property BytesPlayed: Longint read FBytesPlayed;
    property Position: MM_int64 read GetPosition;
    property Volume: Longint read GetVolume write SetVolume;
    property Panning: Longint read GetPan write SetPan;
    property Frequency: Longint read GetRate write SetRate;
    property BufferIndex: integer read FBufferOutIdx;
    {$IFNDEF CBUILDER3}
    property WaveHdrs: TMMDSWaveOutHdrs read FDSWaveOutHdrs;
    {$ENDIf}

  published
    { Events }
    property OnError: TNotifyEvent read FOnError write FOnError;
    property OnOpen: TNotifyEvent read FOnOpen write FOnOpen;
    property OnStart: TNotifyEvent read FOnStart write FOnStart;
    property OnPause: TNotifyEvent read FOnPause write FOnPause;
    property OnRestart: TNotifyEvent read FOnRestart write FOnRestart;
    property OnStop: TNotifyEvent read FOnStop write FOnStop;
    property OnClose: TNotifyEvent read FOnClose write FOnClose;
    property OnLooping: TNotifyEvent read FOnLooping write FOnLooping;
    property OnBufferFilled: TMMBufferEvent read FOnBufferFilled write FOnBufferFilled;
    property OnBufferLoad;
    property OnBufferReady;

    property Input;
    property Output;
    property BufferSize;
    property NumBuffers;
    property DeviceID;
    property ProductName;
    property CallBackMode;
    property TimeFormat: TMMTimeFormats read FTimeFormat write SetTimeFormat default tfByte;
    property Looping: Boolean read FLooping write SetLooping default False;
    property LoopCount: Word read FLoopCount write SetLoopCount default 0;
  end;

implementation

const
     MM_WOM_STOP  = MM_USER+1;

procedure DSWaveOutFunc(hWaveOut:HWaveOut;wMsg:UINT;dwInstance,dwParam1,dwParam2:Longint);
stdcall;forward;

{$IFDEF _MMDEBUG}
{-------------------------------------------------------------------------}
procedure DebugStr(Level: integer; s: String);
begin
   if (s <> ' ') then s := 'DSWaveOut: '+s;
   DB_WriteStrLn(Level,s);
end;
{$ENDIF}

{-- TMMDSWaveOut --------------------------------------------------------}
constructor TMMDSWaveOut.Create(AOwner: TComponent);
begin
   inherited Create(AOwner);

   { Set defaults }
   FHDSWaveOut := 0;
   FState := [dssClose];
   FError := 0;
   FNumBuffers := 10;
   FProductName := '';
   FTimeFormat := tfByte;
   FBytesPlayed := 0;
   FMoreBuffers := False;
   FVolume := 0;
   FPan := 0;
   FRate := 0;
   FLooping := False;
   FLoopCount := 0;
   FCallBackMode := cmWindow;
   FClosing := False;
   FReseting := False;
   FStopping := False;

   FBufferOutIdx := 0;
   FBufferInIdx := 0;
   {clear all pointers to Nil }
   FillChar(FDSWaveOutHdrs, sizeOf(TMMDSWaveOutHdrs), 0);

   DataSectionOK := False;
   
   if _WinNT3_ then
      raise EMMDSWaveOutError.Create(LoadResStr(IDS_DSNOTSUPPORTED));

   if not LoadDSoundDLL then
      raise EMMDSWaveOutError.Create(LoadResStr(IDS_DLLERROR));

   FDevices := TList.Create;

   DirectSoundEnumerate(DriverEnumerate, FDevices);

   SetDeviceID(0);

   ErrorCode := ComponentRegistered(InitCode, Self, ClassName);
   if (ErrorCode <> 0) then RegisterFailed(InitCode, Self , ClassName);
end;

{-- TMMDSWaveOut --------------------------------------------------------}
destructor TMMDSWaveOut.Destroy;
begin
   { Close the device if it's open }
   if (FHDSWaveOut <> 0) then Close;

   { Destroy the window for callback notification }
   if (FHandle <> 0) then DeallocateHwnd(FHandle);

   { free the device list }
   if (FDevices <> nil) then
   begin
      FreeDriverList(FDevices);
      FDevices.Free;
   end;
   
   inherited Destroy;
end;

{-- TMMDSWaveOut --------------------------------------------------------}
procedure TMMDSWaveOut.Error(Msg: String);
begin
   if assigned(FOnError) then FOnError(Self);

   raise EMMDSWaveOutError.Create(Msg);
end;

{-- TMMDSWaveOut --------------------------------------------------------}
{ Allocate memory for the WaveOut header and buffer }
procedure TMMDSWaveOut.AllocWaveHeader(VAR lpWaveHdr: PWaveHdr);
begin
   if (lpWaveHdr = Nil) then
   begin
      { set up a wave header for playing and lock. }
      lpWaveHdr := GlobalAllocPtr(GPTR OR GMEM_SHARE, SizeOf(TMMWAVEHDR) + BufferSize);
      if lpWaveHdr = NIL then
         Error(LoadResStr(IDS_HEADERMEMERROR));

      { Data occurs directly after the header }
      lpWaveHdr^.lpData         := PChar(lpWaveHdr) + sizeOf(TMMWaveHdr);
      lpWaveHdr^.dwBufferLength := BufferSize;
      lpWaveHdr^.dwBytesRecorded:= 0;
      lpWaveHdr^.dwFlags        := 0;
      lpWaveHdr^.dwLoops        := 0;
      lpWaveHdr^.dwUser         := 0;
      lpWaveHdr^.lpNext         := nil;
    end;
end;

{-- TMMDSWaveOut --------------------------------------------------------}
procedure TMMDSWaveOut.FreeWaveHeaders;
Var
   i: integer;

begin
   for i := 0 to FNumBuffers-1 do
   begin
      { unlock and free memory for WaveOutHdr }
      if FDSWaveOutHdrs[i] <> NIL then
      begin
         if GlobalFreePtr(FDSWaveOutHdrs[i]) <> 0 then
            Error(LoadResStr(IDS_HEADERFREEERROR));

         FDSWaveOutHdrs[i] := Nil;
      end;
   end;
end;

{-- TMMDSWaveOut --------------------------------------------------------}
procedure TMMDSWaveOut.SetLooping(aValue: Boolean);
begin
   if (aValue <> FLooping) then
   begin
      FLooping := aValue;
      FLoopTempCount := FLoopCount;
   end;
end;

{-- TMMDSWaveOut --------------------------------------------------------}
procedure TMMDSWaveOut.SetLoopCount(aValue: Word);
begin
   if (aValue <> FLoopCount) then
   begin
      FLoopCount := aValue;
      FLoopTempCount := FLoopCount;
   end;
end;

{-- TMMDSWaveOut --------------------------------------------------------}
function TMMDSWaveOut.GetDevices(Index: integer): PDSDRIVERDESC;
begin
   if Index < NumDevs then
      Result := PDSDRIVERDESC(FDevices.Items[Index])
   else Result := nil;
end;

{-- TMMDSWaveOut --------------------------------------------------------}
function TMMDSWaveOut.GetNumDevs: integer;
begin
   Result := FDevices.Count;
end;

{-- TMMDSWaveOut --------------------------------------------------------}
Procedure TMMDSWaveOut.SetDeviceID(aValue: TMMDeviceID);
begin
   if (dssOpen in FState) then
      Error(LoadResStr(IDS_PROPERTYOPEN));

   FProductName := LoadResStr(IDS_DSNODEVICE);

   if (NumDevs > 0) and (aValue >= 0) and (aValue < NumDevs) then
   begin
      FProductName := Devices[aValue]^.Description;
   end;

   { set the new device }
   FDeviceID := aValue;
   if (FDeviceID >= NumDevs) or (FDeviceID < 0) then
      FDeviceID := InvalidID;
end;

{-- TMMDSWaveOut --------------------------------------------------------}
function TMMDSWaveOut.GetDeviceID: TMMDeviceID;
begin
   Result := FDeviceID;
end;

{-- TMMDSWaveOut --------------------------------------------------------}
procedure TMMDSWaveOut.SetProductName(aValue: String);
begin
   ;
end;

{-- TMMDSWaveOut --------------------------------------------------------}
function TMMDSWaveOut.GetProductName: String;
begin
   Result := FProductName;
end;

{-- TMMDSWaveOut --------------------------------------------------------}
function TMMDSWaveOut.QueryDevice(DeviceID: TMMDeviceID; pwfx: PWaveFormatEx): Boolean;
Var
   aHandle: HWaveOut;

begin
   if (DeviceID < NumDevs) and (DeviceID >= 0) and (pwfx <> nil) then
   begin
      { now query Wave output device. }
      Result := DSWaveOutOpen(@aHandle,
                              Integer(Devices[DeviceID].lpGUID),
                              Pointer(pwfx),
                              0, 0,
                              WAVE_FORMAT_QUERY) = 0;
   end
   else Result := False;
end;

{-- TMMDSWaveOut --------------------------------------------------------}
procedure TMMDSWaveOut.SetTimeFormat(aValue: TMMTimeFormats);
begin
   if (aValue <> FTimeFormat) then
   begin
      FTimeFormat := aValue;
   end;
end;

{-- TMMDSWaveOut --------------------------------------------------------}
function TMMDSWaveOut.GetSamplePosition: Longint;
Var
   MMTime: TMMTime;

begin
   Result := 0;
   if (dssOpen in FState) then
   begin
      MMTime.wType := Time_Samples;
      FError := DSWaveOutGetPosition(FHDSWaveOut, @MMTime, SizeOf(TMMTime));
      if FError <> 0 then
         Error('DSWaveOutGetPosition:'#10#13+LoadResStr(IDS_POSITIONERROR));

      Result := MMTime.Sample;
   end;
end;

{-- TMMDSWaveOut ----------------------------------------------------------}
function TMMDSWaveOut.GetPosition: MM_int64;
Var
   Samples: Longint;

begin
   Result := 0;
   EnterCritical;
   try
      if (dssOpen in FState) and (PWaveFormat <> Nil) and not FClosing  then
      begin
         { adjust if Looped or FullDuplex }
         Samples := (GetSamplePosition+FOldPosition)-FLoopPos;

         case FTimeFormat of
           tfMilliSecond: Result := wioSamplesToTime(PWaveFormat,Samples);
           tfByte       : Result := wioSamplesToBytes(PWaveFormat,Samples);
           tfSample     : Result := Samples;
         end;
      end;

   finally
      LeaveCritical;
   end;
end;

{-- TMMDSWaveOut --------------------------------------------------------}
procedure TMMDSWaveOut.SetVolume(aValue: Longint);
begin
   if (aValue <> FVolume) then
   begin
      FVolume := MinMax(aValue,DSBVOLUME_MIN,DSBVOLUME_MAX);
      if (dssOpen in FState) then
         DSWaveOutSetVolume(FHDSWaveOut, FVolume);
   end;
end;

{-- TMMDSWaveOut --------------------------------------------------------}
function TMMDSWaveOut.GetVolume: Longint;
begin
   if (dssOpen in FState) then
      DSWaveOutGetVolume(FHDSWaveOut, @FVolume);

   Result := FVolume;
end;

{-- TMMDSWaveOut --------------------------------------------------------}
procedure TMMDSWaveOut.SetPan(aValue: Longint);
begin
   if (aValue <> FPan) then
   begin
      FPan := MinMax(aValue,DSBPAN_LEFT,DSBPAN_RIGHT);
      if (dssOpen in FState) then
         DSWaveOutSetPan(FHDSWaveOut, FPan);
   end;
end;

{-- TMMDSWaveOut --------------------------------------------------------}
function TMMDSWaveOut.GetPan: Longint;
begin
   if (dssOpen in FState) then
      DSWaveOutGetPan(FHDSWaveOut, @FPan);

   Result := FPan;
end;

{-- TMMDSWaveOut --------------------------------------------------------}
procedure TMMDSWaveOut.SetRate(aValue: Longint);
begin
   if (aValue <> FRate) then
   begin
      FRate := Min(aValue,DSBFREQUENCY_MAX);
      if (dssOpen in FState) then
         DSWaveOutSetPlayBackRate(FHDSWaveOut, FRate);
   end;
end;

{-- TMMDSWaveOut --------------------------------------------------------}
function TMMDSWaveOut.GetRate: Longint;
begin
   if (dssOpen in FState) then
      DSWaveOutGetPlayBackRate(FHDSWaveOut, @FRate);

   Result := FRate;
end;

{-- TMMDSWaveOut --------------------------------------------------------}
Procedure TMMDSWaveOut.SetCallBackMode(aValue: TMMCBMode);
begin
   if (dssOpen in FState) then
      Error(LoadResStr(IDS_PROPERTYOPEN));

   if (aValue <> FCallBackMode) then
   begin
      if (aValue = cmCallBack) then
      begin
         Application.MessageBox('"CallBacks" are not supported with DirectSound',
                                'TMMDSWaveOut', MB_OK);
         exit;
      end;
      FCallBackMode := aValue;
   end;
end;

{-- TMMDSWaveOut --------------------------------------------------------}
function TMMDSWaveOut.GetCallBackMode: TMMCBMode;
begin
   Result := FCallbackMode;
end;

{-- TMMDSWaveOut --------------------------------------------------------}
Procedure TMMDSWaveOut.SetNumBuffers(aValue: integer);
begin
   if (aValue <> FNumBuffers) AND (aValue > 1) AND (aValue <= MAXOUTBUFFERS) then
   begin
      if (dssOpen in FState) then
         Error(LoadResStr(IDS_PROPERTYOPEN));

      FNumBuffers := Min(aValue,MAXOUTBUFFERS);
   end;
end;

{-- TMMDSWaveOut --------------------------------------------------------}
function TMMDSWaveOut.GetNumBuffers: integer;
begin
   Result := FNumBuffers;
end;

{-- TMMDSWaveOut --------------------------------------------------------}
Procedure TMMDSWaveOut.SetPWaveFormat(aValue: PWaveFormatEx);
begin
   { stop and close the device }
   Close;
   inherited SetPWaveFormat(aValue);
end;

{-- TMMDSWaveOut --------------------------------------------------------}
Procedure TMMDSWaveOut.SetBufferSize(aValue: Longint);
begin
   if (aValue <> inherited GetBufferSize) then
   begin
      if (dssOpen in FState) then
         Error(LoadResStr(IDS_PROPERTYOPEN));

      inherited SetBufferSize(Max(aValue,MINBUFFERSIZE));
   end;
end;

{-- TMMDSWaveOut --------------------------------------------------------}
function TMMDSWaveOut.GetBufferSize: Longint;
begin
   Result := inherited GetBufferSize;
end;

{-- TMMDSWaveOut --------------------------------------------------------}
Procedure TMMDSWaveOut.PrepareWaveHeader(lpWaveHdr: PWaveHdr);
begin
   if lpWaveHdr <> Nil then
   begin
      { Prepare waveform header for playing }
      FError := DSWaveOutPrepareHeader(FHDSWaveOut,
                                       lpWaveHdr,
                                       sizeOf(TWaveHdr));
      if FError <> 0 then
         Error('DSWaveOutPrepareHeader:'#10#13+LoadResStr(IDS_PREPAREERROR));
   end;
end;

{-- TMMDSWaveOut --------------------------------------------------------}
Procedure TMMDSWaveOut.UnPrepareWaveHeaders;
Var
   i: integer;
   TimeOut: Longint;

begin
   {$IFDEF _MMDEBUG}
   DebugStr(1,' ');
   {$ENDIF}

   for i := 0 to FBuffersUsed-1 do
   begin
      if (FDSWaveOutHdrs[i] <> Nil) then
      begin
         TimeOut := 65000;
         { wait until the buffer is marked as done }
         repeat
             dec(TimeOut);
         until (FDSWaveOutHdrs[i]^.dwFlags and WHDR_DONE = WHDR_DONE) or (TimeOut = 0);

         { mark buffer as done }
         if (TimeOut = 0) then FDSWaveOutHdrs[i]^.dwFlags := WHDR_DONE;

         { unprepare buffer }
         FError := DSWaveOutUnprepareHeader(FHDSWaveOut,
                                            FDSWaveOutHdrs[i],
                                            sizeOf(TWAVEHDR));
         if FError <> 0 then
            Error('DSWaveOutUnprepareHeader:'#10#13+LoadResStr(IDS_UNPREPAREERROR));

         {$IFDEF _MMDEBUG}
         DebugStr(1,'UnprepareHeader '+IntToStr(i));
         {$ENDIF}
      end;
   end;

   {$IFDEF _MMDEBUG}
   DebugStr(1,' ');
   {$ENDIF}
end;

{-- TMMDSWaveOut --------------------------------------------------------}
Function TMMDSWaveOut.LoadWaveHeader(lpWaveHdr: PWaveHdr): Longint;
begin
   FMoreBuffers := False;
   try
      BufferLoad(lpWaveHdr, FMoreBuffers);
   except
      Result := 0;
      raise;
   end;
   Result := lpWaveHdr^.dwBytesRecorded;
   if Result <= 0 then FMoreBuffers := False;
end;

{-- TMMDSWaveOut --------------------------------------------------------}
procedure TMMDSWaveOut.QueueWaveHeader(lpWaveHdr: PWaveHdr);
begin
   { this is the chance to modify the data in the buffer !!! }
   DoBufferFilled(lpWaveHdr);

   if not FStopping then
   begin
      { reset flags field (remove WHDR_DONE attribute) }
      lpWaveHdr^.dwFlags := WHDR_PREPARED;

      { now queue the buffer for output }
      FError := DSWaveOutWrite(FHDSWaveOut,
                               lpWaveHdr,
                                SizeOf(TWAVEHDR));
      if FError <> 0 then
         Error('DSWaveOutWrite:'#10#13+LoadResStr(IDS_WRITEERROR));

      inc(FBufferCounter);

      {$IFDEF _MMDEBUG}
      DebugStr(2,'Wave-Header '+IntToStr(lpWaveHdr^.dwUser)+' queued');
      {$ENDIF}
   end;
end;

{-- TMMDSWaveOut --------------------------------------------------------}
procedure TMMDSWaveOut.SynchronizeVCL(VCLProc: TThreadMethod);
begin
   if (FCallBackMode = cmThread) and (FOutEvent <> 0) then
   begin
      FOutThread.Synchronize(VCLProc);
   end
   else VCLProc;
end;

{-- TMMDSWaveOut --------------------------------------------------------}
procedure TMMDSWaveOut.InitThread;
begin
   if (FCallBackMode = cmThread) then
   begin
      EnterCritical;
      try
        FThreadError := False;

        { create event objects }
        FOutEvent   := CreateEvent(nil, False, False, nil);
        FCloseEvent := CreateEvent(nil, False, False, nil);
        FResetEvent := CreateEvent(nil, True, False, nil);


        { create the output thread }
        FOutThread := TMMDSWaveOutThread.CreateSuspended(Self);
        if (FOutThread = nil) then
            Error('DSWaveOut:'#10#13+LoadResStr(IDS_THREADERROR));

        FOutThread.FreeOnTerminate := True;
        FOutThread.Resume;

        { Wait for it to start... }
        if WaitForSingleObject(FOutEvent, 1000) <> WAIT_OBJECT_0 then
           Error('DSWaveOut:'#10#13+LoadResStr(IDS_THREADERROR));

        {$IFDEF _MMDEBUG}
        DebugStr(0,'Thread Started');
        {$ENDIF}

      finally
        LeaveCritical;
      end;
   end;
end;

{-- TMMDSWaveOut --------------------------------------------------------}
procedure TMMDSWaveOut.DoneThread;
begin
   if (FCallBackMode = cmThread) and not FThreadError then
   begin
      { Force the output thread to close... }
      SetEvent(FCloseEvent);

      { ...and wait for it to die }
      WaitForSingleObject(FOutEvent, 5000);

      { close all events and remove critical section }
      CloseEvents;

      {$IFDEF _MMDEBUG}
      DebugStr(0,'Thread Terminated');
      {$ENDIF}
   end;
end;

{-- TMMDSWaveOut --------------------------------------------------------}
procedure TMMDSWaveOut.CloseEvents;
begin
   { release events }
   CloseHandle(FOutEvent);
   CloseHandle(FCloseEvent);
   CloseHandle(FResetEvent);

   { Free the critical section }
   DoneCritical;
end;

{-- TMMDSWaveOut --------------------------------------------------------}
procedure TMMDSWaveOut.InitCritical;
begin
   { create critical section object }
   FillChar(DataSection, SizeOf(DataSection), 0);
   InitializeCriticalSection(DataSection);
   DataSectionOK := True;
end;

{-- TMMDSWaveOut --------------------------------------------------------}
procedure TMMDSWaveOut.EnterCritical;
begin
   if DataSectionOK then
      EnterCriticalSection(DataSection);
end;

{-- TMMDSWaveOut --------------------------------------------------------}
procedure TMMDSWaveOut.LeaveCritical;
begin
   if DataSectionOK then
      LeaveCriticalSection(DataSection);
end;

{-- TMMDSWaveOut --------------------------------------------------------}
procedure TMMDSWaveOut.DoneCritical;
begin
   if DataSectionOK then
   begin
      DataSectionOK := False;
      DeleteCriticalSection(DataSection);
   end;
end;

{-- TMMDSWaveOut --------------------------------------------------------}
Procedure TMMDSWaveOut.Open;
var
   Timeout: integer;
begin
   if (NumDevs = 0) then
      Error(LoadResStr(IDS_DSNODEVICE));

   if (DeviceID = InvalidID) then
       Error(LoadResStr(IDS_INVALIDDEVICEID));

   if (PWaveFormat = nil) then
      Error(LoadResStr(IDS_NOFORMAT));

   if (dssOpen in FState) then Close;

   if (Not(dssOpen in FState)) and not FClosing then
   begin
      {$IFDEF _MMDEBUG}
      DB_Clear;
      {$ENDIF}

      FClosing := False;
      FReseting := False;
      FStopping := False;
      try
         if not QueryDevice(FDeviceID, PWaveFormat) then
            Error('DSWaveOutOpen:'#10#13+LoadResStr(IDS_CANTPLAY));

         { Create the window for callback notification }
         if (FHandle = 0) then FHandle := AllocateHwnd(DSWaveOutHandler);

         FHDSWaveOut := 0;
         FCloseIt := False;

         inherited Opened;

         {$IFDEF _MMDEBUG}
         DebugStr(0,'Try to open device...');
         {$ENDIF}

{$IFDEF BUILD_ACTIVEX}
         DSSetHWND(0, ParentWindow);
{$ELSE}
         if (Owner <> nil) then
         begin
            if (Owner is TForm) then
                DSSetHWND(0, TForm(Owner).Handle)
            else if (Owner.Owner <> nil) then
                DSSetHWND(0, TForm(Owner.Owner).Handle);
         end;
{$ENDIF}
         { create critical section object }
         InitCritical;

         if (FCallBackMode = cmThread) then InitThread;

         { now open Wave output device. }
         FError := DSWaveOutOpen(@FHDSWaveOut,
                                 integer(Devices[DeviceId].lpGUID),
                                 Pointer(PWaveFormat),
                                 Longint(@DSWaveOutFunc),
                                 Longint(Self),
                                 DS_NEEDVOLUME or DS_NEEDPAN or DS_NEEDFREQ or
                                 CALLBACK_FUNCTION);
         if (FError <> 0) then
	     Error('DSWaveOutOpen:'#10#13+LoadResStr(IDS_OPENERROR));

         FError := DSCreatePrimaryBuffer(FHDSWaveOut, PWaveFormat);
         if (FError <> 0) then
	     Error('DSWaveOutOpen:'#10#13+LoadResStr(IDS_PRIMARYERROR));

         { set the initial volume }
         FError := DSWaveOutSetVolume(FHDSWaveOut, FVolume);
         if (FError <> 0) then
	     Error('DSWaveOutSetVolume:'#10#13+LoadResStr(IDS_VOLUMEERROR));

         { set the initial pan }
         FError := DSWaveOutSetPan(FHDSWaveOut, FPan);
         if (FError <> 0) then
	     Error('DSWaveOutSetPan:'#10#13+LoadResStr(IDS_PANERROR));

         { set the initial frequency to FPWaveFormats }
         //FRate := 0;
         FError := DSWaveOutSetPlayBackRate(FHDSWaveOut, FRate);
         if (FError <> 0) then
	     Error('DSWaveOutSetPlayBackRate:'#10#13+LoadResStr(IDS_RATEERROR));

         TimeOut := 100;
         { wait until the device returns its status }
         repeat
             Delay(10,False);
             dec(TimeOut);
         until (dssOpen in FState) or (TimeOut <= 0);

         if (TimeOut <= 0) then
	     Error('DSWaveOutOpen:'#10#13+LoadResStr(IDS_CANTOPENDEVICE));

         DoOpened;

      except
         if assigned(FOnError) then FOnError(Self);
         FState := [dssOpen];
         Close;
         FState := [dssClose];
         raise;
      end;
   end;
end;

{-- TMMDSWaveOut --------------------------------------------------------}
Procedure TMMDSWaveOut.Close;
var
   TimeOut: integer;
begin
   if (dssOpen in FState) and (not FClosing or FCloseIt) then
   try
      FClosing := True;

      { stop playing }
      if (dssPlay in FState) or (dssPause in FState) then Stop;

      { Close the device (finally!) }
      if FStopIt then FCloseIt := True
      else
      begin
         FCloseIt := False;

         if (FHDSWaveOut <> 0) then
         begin
            {$IFDEF _MMDEBUG}
            if (FInHandler > 0) then
               DebugStr(0,'Try to close device (while in Handler)...')
            else
               DebugStr(0,'Try to close device...');
            {$ENDIF}

            FError := DSWaveOutClose(FHDSWaveOut);
            if FError <> 0 then
               Error('DSWaveOutClose:'#10#13+LoadResStr(IDS_CLOSEERROR));

            TimeOut := 100;
            { wait until the device returns its status }
            repeat
               Delay(10,False);
               dec(TimeOut);
            until (dssClose in FState) or (TimeOut <= 0);

         end
         else
         begin
            FState := [dssClose];
         end;

         inherited Closed;

         if (FCallBackMode = cmThread) then
             { shot down the thread }
             DoneThread;

         DoClosed;

         if (TimeOut <= 0) then
     	     Error('DSWaveOutOpen:'#10#13+LoadResStr(IDS_CANTCLOSEDEVICE));
      end;

   except
      FClosing := False;
   end;
end;

{-- TMMDSWaveOut --------------------------------------------------------}
Procedure TMMDSWaveOut.Reset;
var
   i: integer;
   TimeOut: Longint;
   Msg: TMsg;

begin
   if ((dssPlay in FState) or (dssPause in FState)) and not FReseting then
   begin
      try
         FReseting := True;

         if not (dssPause in FState) then
         begin
            FError := DSWaveOutPause(FHDSWaveOut);
            if FError <> 0 then
               Error('DSWaveOutPause:'#10#13+LoadResStr(IDS_PAUSEERROR));
         end;

         if (FCallBackMode = cmWindow) then
            { remove all pending Messages from the queue }
            while PeekMessage(Msg, FHandle, MM_WOM_DONE, MM_WOM_DONE, PM_REMOVE) do
         {$IFDEF WIN32}
         else if (FCallBackMode = cmThread) then
         begin
            { remove all pending messages from threads queue }
            SetEvent(FResetEvent);
            { Wait for it to reset... }
            while WaitForSingleObject(FResetEvent, 0) = WAIT_OBJECT_0 do;
         end;
         {$ENDIF};

         FError := DSWaveOutReset(FHDSWaveOut);
         if FError > 0 then
            Error('DSWaveOutReset:'#10#13+LoadResStr(IDS_RESETERROR));

         TimeOut := 100;
         repeat
             Delay(10,False);
             dec(TimeOut);
         until not FReseting or (TimeOut <= 0);

         FBufferInIdx := 0;
         FBufferOutIdx := 0;
         FBufferCounter := 0;
         FOldPosition := 0;
         FLoopPos := 0;

         { notify all other components }
         Reseting;

         FMoreBuffers := True;

         { Load the number of buffers required }
         i := 0;
         while (i < FNumBuffers) and FMoreBuffers do
         begin
            { fill the buffer and send to driver }
            if LoadWaveHeader(FDSWaveOutHdrs[i]) > 0 then
               QueueWaveHeader(FDSWaveOutHdrs[i])
            else break;
            inc(i);
         end;
         FBuffersUsed := i;

         { start the buffers playing (unpause) }
         if not (dssPause in FState) then
         begin
            FError := DSWaveOutRestart(FHDSWaveOut);
            if FError <> 0 then
               Error('DSWaveOutRestart:'#10#13+LoadResStr(IDS_RESTARTERROR));
         end;

         if FBuffersUsed = 0 then Stop;

      except
        if assigned(FOnError) then FOnError(Self);
        Close;
        raise;
      end;
   end;
end;

{-- TMMDSWaveOut --------------------------------------------------------}
Procedure TMMDSWaveOut.Start;
Var
   oldCursor: TCursor;
   i: integer;

begin
   try
      if not (dssOpen in FState) then Open;

      if (dssOpen in FState) and not (dssPlay in FState) then
      begin
         { setup for playing }

         { reset the total bytes played counter }
         FBytesPlayed := 0;
         FOldPosition := 0;
         FLoopPos := 0;
         FLoopTempCount := FLoopCount;
         FInHandler := 0;
         FStarted := False;
         FStopIt := False;
         FReseting := False;
         FStopping := False;
         FBufferInIdx := 0;
         FBufferOutIdx := 0;
         FBufferCounter := 0;

         { change the cursor to HourGlass }
         oldCursor := Screen.Cursor;
         if (BufferSize * NumBuffers > 100000) then
             Screen.Cursor := crHourGlass;
         try
            {$IFDEF _MMDEBUG}
            DebugStr(0,'Try to start device...');
            {$ENDIF}

            { pause the output so the buffers won't play until we tell it to }
            FError := DSWaveOutPause(FHDSWaveOut);
            if FError <> 0 then
               Error('DSWaveOutPause:'#10#13+LoadResStr(IDS_PAUSEERROR));

            { now notify all other components }
            inherited Started;

            FMoreBuffers := True;

            i := 0; { Load the number of buffers required }
            while (i < FNumBuffers) and FMoreBuffers do
            begin
               { create the waveOut header and buffer }
               AllocWaveHeader(FDSWaveOutHdrs[i]);

               {$IFDEF NUMERATE}
               FDSWaveOutHdrs[i]^.dwUser := i;
               {$ENDIF}

               { prepare the waveform header for playing }
               PrepareWaveHeader(FDSWaveOutHdrs[i]);

               { fill the buffer and send to driver }
               if LoadWaveHeader(FDSWaveOutHdrs[i]) > 0 then
                  QueueWaveHeader(FDSWaveOutHdrs[i])
               else break;
               inc(i);
            end;
            FBuffersUsed := i;

            FState := FState + [dssPlay];

         finally
            Screen.Cursor := oldCursor;
         end;

         DoStarted;
      end;

   except
      if assigned(FOnError) then FOnError(Self);
      FState := FState + [dssPlay];
      Close;
      FState := [dssClose];
      raise;
   end;
end;

{-- TMMDSWaveOut --------------------------------------------------------}
procedure TMMDSWaveOut.Pause;
begin
   try
      if not (dssOpen in FState) then Open;

      if (dssOpen in FState) and (not (dssPause in FState)) then
      begin
         if (dssPlay in FState) then
         try
            EnterCritical;

            {$IFDEF _MMDEBUG}
            DebugStr(0,'Try to pause device...');
            {$ENDIF}

            FError := DSWaveOutPause(FHDSWaveOut);
            if FError <> 0 then
               Error('DSWaveOutPause:'#10#13+LoadResStr(IDS_PAUSEERROR));

            FState := FState + [dssPause];

            if FFullDuplex then
            begin
               inc(FOldPosition, GetSamplePosition);

               FReseting := True;
               FError := DSWaveOutReset(FHDSWaveOut);
               if FError > 0 then
                  Error('DSWaveOutReset:'#10#13+LoadResStr(IDS_RESETERROR));

               FBufferInIdx := 0;
               FBufferOutIdx := 0;
               { ev. warten bis alle puffer zurück ! Oder in Restart ? }
            end;

         finally
            LeaveCritical;
         end;

         DoPaused;
      end;

   except
      if assigned(FOnError) then FOnError(Self);
      Close;
      raise;
   end;
end;

{-- TMMDSWaveOut --------------------------------------------------------}
procedure TMMDSWaveOut.Restart;
begin
   try
      if (dssPlay in FState) and (dssPause in FState) then
      begin
         FReseting := False;

         {$IFDEF _MMDEBUG}
         DebugStr(0,'Try to restart device...');
         {$ENDIF}

         FError := DSWaveOutRestart(FHDSWaveOut);
         if FError <> 0 then
            Error('DSWaveOutRestart:'#10#13+LoadResStr(IDS_RESTARTERROR));

         DoRestarted;
      end;

   except
      if assigned(FOnError) then FOnError(Self);
      Close;
      raise;
   end;
end;

{-- TMMDSWaveOut --------------------------------------------------------}
procedure TMMDSWaveOut.Stop;
begin
   if (dssPlay in FState) OR (dssPause in FState) then
   begin
      try
         EnterCritical;
         try
            FStopping := True;
            FReseting := True;

            {$IFDEF _MMDEBUG}
            if (FInHandler > 0) then
               DebugStr(0,'Try to stop device (while in Handler)...')
            else
               DebugStr(0,'Try to stop device...');
            {$ENDIF}

            FError := DSWaveOutReset(FHDSWaveOut);
            if FError > 0 then
               Error('DSWaveOutReset:'#10#13+LoadResStr(IDS_RESETERROR));

         finally
            LeaveCritical;
         end;

         DoStopped;

      except
        if assigned(FOnError) then FOnError(Self);
        Close;
        raise;
      end;
   end;
end;

{-- TMMDSWaveOut --------------------------------------------------------}
procedure TMMDSWaveOut.Opened;
begin
   Open;
end;

{-- TMMDSWaveOut --------------------------------------------------------}
procedure TMMDSWaveOut.Closed;
begin
   Close;
end;

{-- TMMDSWaveOut --------------------------------------------------------}
procedure TMMDSWaveOut.Started;
begin
   Start;
end;

{-- TMMDSWaveOut --------------------------------------------------------}
procedure TMMDSWaveOut.Paused;
begin
   Pause;
end;

{-- TMMDSWaveOut --------------------------------------------------------}
procedure TMMDSWaveOut.Restarted;
begin
   Restart;
end;

{-- TMMDSWaveOut --------------------------------------------------------}
procedure TMMDSWaveOut.Stopped;
begin
   Stop;
end;

{-- TMMDSWaveOut --------------------------------------------------------}
procedure TMMDSWaveOut.DoOpened;
begin
   {$IFDEF _MMDEBUG}
   DebugStr(0,'Device is now open...');
   {$ENDIF}

   if Assigned(FOnOpen) then FOnOpen(Self);
end;

{-- TMMDSWaveOut --------------------------------------------------------}
procedure TMMDSWaveOut.DoClosed;
begin
   FHDSWaveOut := 0;

   {$IFDEF _MMDEBUG}
   DebugStr(0,'Device is now closed...');
   {$ENDIF}

   FClosing := False;

   if not (csDestroying in ComponentState) then
      if Assigned(FOnClose) then FOnClose(Self);
end;

{-- TMMDSWaveOut --------------------------------------------------------}
procedure TMMDSWaveOut.DoStarted;
begin
   if (FBuffersUsed > 0) then
   begin

      if not (dssPause in FState) then
      begin
         { start the buffers playing (unpause) }
         FError := DSWaveOutRestart(FHDSWaveOut);
         if FError <> 0 then
            Error('DSWaveOutRestart:'#10#13+LoadResStr(IDS_RESTARTERROR));
      end;

      {$IFDEF _MMDEBUG}
      DebugStr(0,'Device is now started...');
      {$ENDIF}

      InitDSPMeter;

      if Assigned(FOnStart) then FOnStart(Self);
   end
   else
   try
      inherited Stopped;
      Error('DSWaveOutStarted:'#10#13+LoadResStr(IDS_STARTERROR));
   finally
      Close;
   end;
end;

{-- TMMDSWaveOut --------------------------------------------------------}
procedure TMMDSWaveOut.DoPaused;
begin
   FState := FState + [dssPause];

   inherited Paused;

   {$IFDEF _MMDEBUG}
   DebugStr(0,'Device is now paused...');
   {$ENDIF}

   if Assigned(FOnPause) then FOnPause(Self);
end;

{-- TMMDSWaveOut --------------------------------------------------------}
procedure TMMDSWaveOut.DoRestarted;
begin
   FState := FState - [dssPause];

   inherited Restarted;

   {$IFDEF _MMDEBUG}
   DebugStr(0,'Device is now restarted...');
   {$ENDIF}

   if Assigned(FOnRestart) then FOnRestart(Self);
end;

{-- TMMDSWaveOut --------------------------------------------------------}
procedure TMMDSWaveOut.DoStopped;
var
   TimeOut: Longint;
begin
   if (dssPlay in FState) or (dssPause in FState) then
   begin
      if (FInHandler > 0) then FStopIt := True
      else
      begin
         FState := FState - [dssPlay,dssPause];

         DoneDSPMeter;

         TimeOut := TimeGetTime;
         repeat
         until (FBufferCounter = 0) or (TimeGetTime-TimeOut > 500);

         { notify all other components }
         inherited Stopped;

         { unprepare wave headers }
         UnPrepareWaveHeaders;

         { free header memory and remove }
         FreeWaveHeaders;

         FBuffersUsed := 0;
         FBufferCounter := 0;
         FBufferInIdx := 0;
         FBufferOutIdx := 0;

         FStopIt := False;

         {$IFDEF _MMDEBUG}
         DebugStr(0,'Device is now stopped...');
         {$ENDIF}

         if not (csDestroying in ComponentState) then
            if Assigned(FOnStop) then FOnStop(Self);

         if FCloseIt then Close;
      end;
   end;
end;

{-- TMMDSWaveOut --------------------------------------------------------}
procedure TMMDSWaveOut.DoBufferFilled(lpwh: PWaveHdr);
begin
   if assigned(FOnBufferFilled) then FOnBufferFilled(Self, lpwh);
end;

{-- TMMDSWaveOut --------------------------------------------------------}
procedure TMMDSWaveOut.BufferLoad(lpwh: PWaveHdr; var MoreBuffers: Boolean);
begin
   StartDSPMeter;
   try
      with PMMWaveHdr(lpwh)^ do
      begin
         wh.dwBufferLength := BufferSize;
         wh.dwBytesRecorded := 0;
         LoopRec.dwLoop := FLooping;
         if FLooping then
         begin
            LoopRec.dwLoopCnt    := FLoopCount;
            LoopRec.dwLoopTmpCnt := FLoopTempCount;
            LoopRec.dwLooping    := False;
         end;

         inherited BufferLoad(lpwh, MoreBuffers);

         wh.dwBufferLength := wh.dwBytesRecorded;

         if FLooping then FLoopTempCount := LoopRec.dwLoopTmpCnt;
      end;

   finally
      StopDSPMeter;
   end;
end;

{-- TMMDSWaveOut --------------------------------------------------------}
procedure TMMDSWaveOut.BufferReady(lpwh: PWaveHdr);
begin
end;

{-- TMMDSWaveOut --------------------------------------------------------}
procedure TMMDSWaveOut.DoBufferReady(lpwh: PWaveHdr);
begin
   { buffer has returned from driver, notify the other components }
   StartDSPMeter;
   try
      inc(FBufferOutIdx);
      if FBufferOutIdx >= FBuffersUsed then FBufferOutIdx := 0;

      { we use a trick here and point to the current header which is playing }
      lpwh^.lpNext := FDSWaveOutHdrs[FBufferOutIdx];

      inherited BufferReady(lpwh);

   finally
      StopDSPMeter;
   end;
end;

{-- TMMDSWaveOut ---------------------------------------------------------}
procedure TMMDSWaveOut.ProcessWaveHeader(lpWaveHdr: PWaveHdr);
begin
   if (dssPlay in FState) and not FReseting and not FStopping then
   begin
      inc(FInHandler);
      try
         { some drivers, for example the SB return the buffers }
         { in bad order, so wee can try to fix this            }
         if FIX_BUFFERS then
            lpWaveHdr := FDSWaveOutHdrs[FBufferOutIdx];

         {$IFDEF _MMDEBUG}
         DebugStr(2,'Buffer '+IntToStr(lpWaveHdr^.dwUser)+' returned');
         {$ENDIF}

         EnterCritical;
         inc(FBytesPlayed, lpWaveHdr^.dwBufferLength);
         LeaveCritical;

         try
            DoBufferReady(lpWaveHdr);

            if FMoreBuffers and not FStopIt then
            begin
               { file restarted ? }
               if FLooping and PMMWaveHdr(lpWaveHdr)^.LoopRec.dwLooping then
               begin
                  { adjust GetPosition }
                  EnterCritical;
                  FLoopPos := GetSamplePosition;
                  PMMWaveHdr(lpWaveHdr)^.LoopRec.dwLooping := False;
                  LeaveCritical;
                  if assigned(FOnLooping) then FOnLooping(Self);
               end;

               { send the next buffer to the driver }
               if (LoadWaveHeader(lpWaveHdr) <= 0) and not FStopIt  then
                  Error(LoadResStr(IDS_FILLERROR));

               if not FStopIt then QueueWaveHeader(lpWaveHdr);
            end;

         except
            if assigned(FOnError) then FOnError(Self);
            raise;
         end;

      finally
         dec(FInHandler);
         { can we stop it ? }
         if (FInHandler = 0) then  { no more buffers, stop }
             if FStopIt or (FBufferCounter = 0) then
             begin
                FStopping := True;

                {$IFDEF _MMDEBUG}
                DebugStr(0,'Stop Message posted...');
                {$ENDIF}

                { pause the device first so it stops playing }
                { some cards play the last buffer looped ! }
                FError := DSWaveOutPause(FHDSWaveOut);
                if FError <> 0 then
                   Error('DSWaveOutPause:'#10#13+LoadResStr(IDS_PAUSEERROR));

                PostMessage(FHandle,MM_WOM_STOP,FHDSWaveOut,0);
             end;
      end;
   end;
end;

{-- TMMDSWaveOut --------------------------------------------------------}
procedure TMMDSWaveOut.DSWaveOutHandler(Var Msg: TMessage );
begin
  with Msg do
  try
      if (wParam = FHDSWaveOut) then
      case msg of
         MM_WOM_DONE: begin
     	   	         { done playing queued wave buffer... }
                         ProcessWaveHeader(PWaveHdr(lparam));
                         exit;
                      end;
         MM_WOM_STOP: begin
                         {$IFDEF _MMDEBUG}
                         DebugStr(0,'Stop message received...');
                         {$ENDIF}

                         { should stop the device }
                         Stop;
                         exit;
                      end;
      end;
      Result := DefWindowProc(FHandle, Msg, wParam, lParam);

  except
     if assigned(FOnError) then FOnError(Self);
     Close;
     Application.HandleException(Self);
  end;
end;

{-- DSWaveOutFunc -------------------------------------------------------}
procedure DSWaveOutFunc(hWaveOut:HWaveOut;wMsg:UINT;dwInstance,dwParam1,dwParam2:Longint);
begin
   if (dwInstance <> 0) then
   with TMMDSWaveOut(dwInstance) do
   try
      case wMsg of
         WOM_OPEN :
         begin
            { device is now open }
            FState := [dssOpen];
         end;
         WOM_CLOSE:
         begin
            { device is now closed }
            FState := [dssClose];
         end;
         WOM_DONE :
         begin
            { device has returnded a buffer }
            dec(FBufferCounter);
            if FReseting then
            begin
               if FBufferCounter = 0 then FReseting := False;
            end
            else if not FStopping then
            case FCallBackMode of
                cmCallBack: ProcessWaveHeader(PWaveHdr(dwparam1));
                  cmWindow: PostMessage(FHandle,MM_WOM_DONE,hWaveOut,dwParam1);
                {$IFDEF WIN32}
                  cmThread: PostThreadMessage(FOutThread.ThreadID,MM_WOM_DONE,hWaveOut,dwParam1);
                {$ENDIF}
            end;
         end;
      end;

   except
      Close;
      Application.HandleException(TMMDSWaveOut(dwInstance));
   end;
end;

{-------------------------------------------------------------------------}
procedure TMMDSWaveOutThread.Execute;
{- Wait for and process output messages }
var
   Res  : DWORD;
   Msg  : TMsg;
   {$IFDEF _MMDEBUG}
   _Error: DWORD;
   {$ENDIF}
   Handles: array[0..1] of THandle;

begin
   with TMMDSWaveOut(Owner) do
   try
      Priority := DSWAVEOUT_PRIORITY;

      Handles[0] := FCloseEvent;
      Handles[1] := FResetEvent;

      { Ready to go, set the output event }
      SetEvent(FOutEvent);

      { Repeat until device is closed }
      while not Terminated do
      try
         if not PeekMessage(msg, 0, 0, 0, PM_REMOVE) then
         begin
            Res := MsgWaitForMultipleObjects(2, Handles, False,
                                             INFINITE, QS_ALLEVENTS);
            case Res of
                WAIT_FAILED:       { Wait failed.  Shouldn't happen. }
                begin
                   {$IFDEF _MMDEBUG}
                   _Error := GetLastError;
                   DebugStr(0,'Wait Failed... Error: '+SysErrorMessage(_Error));
                   {$ENDIF}

                   Continue;
                end;
                WAIT_OBJECT_0:     { CloseEvent signaled!            }
                begin
                   {$IFDEF _MMDEBUG}
                   DebugStr(0,'CloseEvent signaled...');
                   {$ENDIF}

                   { Finished here, okay to close device }
                   exit;
                end;
                WAIT_OBJECT_0+1:   { ResetEvent signaled!            }
                begin
                   {$IFDEF _MMDEBUG}
                   DebugStr(0,'ResetEvent signaled...');
                   {$ENDIF}

                   { remove all pending Messages from the queue }
                   while PeekMessage(Msg, 0, MM_WOM_DONE, MM_WOM_DONE, PM_REMOVE) do;
                   ResetEvent(FResetEvent);

                   Continue;
                end;
                WAIT_OBJECT_0+2:    { New message was received.      }
                begin
                   {$IFDEF _MMDEBUG}
                   DebugStr(2,'WaveOut message reveived...');
                   {$ENDIF}

                   { Get the message that woke us up by looping again.}
                   Continue;
                end;
            end;
         end;

         { Process the message. }
         with msg do
         begin
            if (wParam = FHDSWaveOut) and (message = MM_WOM_DONE) then
  	    begin          { done playing queued wave buffer... }
               if not FStopping then ProcessWaveHeader(PWaveHdr(lparam));
            end
            else
            begin
               {$IFDEF _MMDEBUG}
               DebugStr(0,'Unknown message received...');
               {$ENDIF}

               TranslateMessage(Msg);
               DispatchMessage(msg);
            end;
         end;

      except
         FThreadError := True;
         Application.HandleException(nil);

         if (FHDSWaveOut <> 0) then
         begin
            FClosing := True;
            Stop;
            DSWaveOutClose(FHDSWaveOut);
            DoClosed;
            CloseEvents;
         end;
         exit;
      end;

   finally
     {$IFDEF _MMDEBUG}
     DebugStr(0,'Exit Thread-Proc');
     {$ENDIF}

     SetEvent(FOutEvent);
   end;
end;

{$IFDEF _MMDEBUG}
initialization
   DB_Level(DEBUGLEVEl);
{$ENDIF}
end.

