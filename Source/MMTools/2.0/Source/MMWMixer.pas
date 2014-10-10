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
{=  $Date: 17.09.98 - 22:21:52 $                                        =}
{========================================================================}
unit MMWMixer;

{$I COMPILER.INC}

interface

uses
{$IFDEF WIN32}
    Windows,
{$ELSE}
    WinTypes,
    WinProcs,
{$ENDIF}
    SysUtils,
    Messages,
    Classes,
    Controls,
    MMSystem,
    MMObj,
    MMDSPObj,
    MMUtils,
    MMString,
    MMRegs,
    MMPCMSup,
    MMACMSup,
    MMWaveIO;

const
  {$IFDEF CBUILDER3} {$EXTERNALSYM MAXTRACKS} {$ENDIF}
  MAXTRACKS = 4;

type
  EMMWaveMixerError = class(Exception);

  PBufferItem       = ^TBufferItem;
  TBufferItem       = packed record
      lpData        : PChar;           { buffer to load data             }
      dwBufferLength: Longint;         { the buffer length               }
      dwBytesLoaded : Longint;         { how much is loaded ?            }
  end;

  PBufferPool       = ^TBufferPool;
  TBufferPool       = array[0..0] of PBufferItem;

  PMMMixerTrack     = ^TMMMixerTrack;
  TMMMixerTrack     = packed record
        InPort        : TMMDSPComponent;
        StartPosition : int64;          { start position for this port    }
        StartSamplePos: int64;          { start position in samples       }
        CurPosition   : int64;          { current playback position       }
        Loop          : Boolean;        { loop the input                  }
        LoopCount     : Word;           { number of loops  (0 = infinite) }
        LoopTempCount : integer;        { temp loop counter for playing   }
        Done          : Boolean;        { nomore to read                  }
        Loading       : Boolean;        { do we reading from port ?       }
        bMustConvert  : Boolean;        { the format must be converted    }
        bCanConvert   : Boolean;        { the format can be converted     }
        lpACMConvert  : PACMConvert;    { structure for conversion        }
  end;

  TMMWaveMixerTracks = array[0..MAXTRACKS-1] of TMMMixerTrack;

  TMMMixerNotifyEvent= procedure(Sender: TObject; index: integer) of object;

  {-- TMMWaveMixer ------------------------------------------------------}
  TMMWaveMixer = class(TMMDSPComponent)
  private
    FTracks      : TMMWaveMixerTracks;
    FEnabled     : Boolean;
    FSampleRate  : Longint;       { samplerate 8000..88200               }
    FTimeFormat  : TMMTimeFormats;{ the actual time format for Positions }
    FWaveFormat  : TWaveFormatEx; { internal WaveFormatEx                }
    FBufferPool  : PBufferPool;
    FMixPool     : PMMMixPool;
    FTempBuffer  : PLongint;
    FRealBufSize : Longint;
    FOpen        : Boolean;
    FStarted     : Boolean;
    FUsedTracks  : integer;
    FLocator     : int64;         { current mix/load position            }
    FBPS         : integer;       { bytes per sample for the format      }
    FMaxPlayTime : int64;         { maximal playback time                }
    FOverflow    : Boolean;       { overflow detected                    }
    FVolume      : Longint; { 0 = silence, 16384 = 0 dB, 32768 = +6dB    }
    FPanning     : Longint; { L <-  -16384..0..16384  -> R               }
    FLeftVolume  : Longint;
    FRightVolume : Longint;
    DataSection  : TRtlCriticalSection;{ CriticalSection Object          }
    DataSectionOK: Boolean;        { CriticalSection is prepared         }
    Ftwh         : TMMWaveHdr;

    FOnOpenPort  : TMMMixerNotifyEvent;
    FOnClosePort : TMMMixerNotifyEvent;

    procedure InitCritical;
    procedure EnterCritical;
    procedure LeaveCritical;
    procedure DoneCritical;

    procedure SetVolumeValues(index: integer; aValue: Longint);
    procedure SetMaxPlayTime(aValue: int64);
    function  GetMaxPlayTime: int64;
    procedure SetTimeFormat(aValue: TMMTimeFormats);
    procedure SetInputs(index: integer; aValue: TMMDSPComponent);
    function  GetInputs(index: integer): TMMDSPComponent;
    function  GetTracks(index: integer): PMMMixerTrack;
    procedure SetStartPos(index: integer; aValue: int64);
    function  GetStartPos(index: integer): int64;
    procedure SetLoops(index: integer; aValue: Boolean);
    function  GetLoops(index: integer): Boolean;
    procedure SetLoopCounts(index: integer; aValue: integer);
    function  GetLoopCounts(index: integer): integer;
    procedure SetInputDone(index: integer; aValue: Boolean);
    function  GetInputDone(index: integer): Boolean;
    function  GetInputLoading(index: integer): Boolean;
    function  GetInputPosition(index: integer): int64;
    function  GetMixPosition: int64;
    procedure SetSampleRate(Rate: Longint);
    procedure SetWaveParams;

    function  AllocBuffer(Size: Longint): PBufferItem;
    procedure CreateBuffers;
    procedure FreeBuffers;
    procedure CloseAllTracks;

    procedure FillBuffers(dwSamples: Longint);
    procedure MixBuffers(lpBuffer: PChar; dwLength: Longint);

    procedure OpenPort(aPort: TMMDSPComponent);
    procedure ClosePort(aPort: TMMDSPComponent);
    procedure OpenInput(idx: integer);
    procedure CloseInput(idx: integer);
    function  ReadFromInput(idx: integer; Buffer: PChar; nBytes: Longint): Longint;
    function  IsInputDone(idx: integer): Boolean;

  protected
    function  TimeFormatToSamples(aValue: int64): int64; virtual;
    function  SamplesToTimeFormat(aValue: int64): int64; virtual;
    procedure ChangePWaveFormat(aValue: PWaveFormatEx); override;
    procedure SetPWaveFormat(aValue: PWaveFormatEx); override;
    procedure Opened; override;
    procedure Closed; override;
    procedure Started; override;
    procedure Stopped; override;
    procedure Reseting; override;
    procedure BufferReady(lpwh: PWaveHdr); override;
    procedure BufferLoad(lpwh: PWaveHdr; var MoreBuffers: Boolean); override;
    procedure DeconnectNotification(C: TComponent; Port: TMMPort; PortName: string); override;
    function  CanConnectOutput(aComponent: TComponent): Boolean; override;

  public
    constructor Create(AOwner:TComponent); override;
    destructor  Destroy; override;

    function CanConnectInput1(aComponent: TComponent): Boolean; virtual;
    function CanConnectInput2(aComponent: TComponent): Boolean; virtual;
    function CanConnectInput3(aComponent: TComponent): Boolean; virtual;
    function CanConnectInput4(aComponent: TComponent): Boolean; virtual;

    procedure Open;
    procedure Close;
    procedure Reset;

    { you should not need this !!! }
    property  Tracks[index: integer]: PMMMixerTrack read GetTracks;
    property  Inputs[index: integer]: TMMDSPComponent read GetInputs;

    property  InputDone[index: integer]: Boolean read GetInputDone write SetInputDone;
    property  InputLoading[index: integer]: Boolean read GetInputLoading;
    property  InputPosition[index: integer]: int64 read GetInputPosition;

    property  Overflow: Boolean read FOverflow write FOverflow;
    property  MixPosition: int64 read GetMixPosition;

    property StartPos1: int64 index 0 read GetStartPos write SetStartPos;
    property StartPos2: int64 index 1 read GetStartPos write SetStartPos;
    property StartPos3: int64 index 2 read GetStartPos write SetStartPos;
    property StartPos4: int64 index 3 read GetStartPos write SetStartPos;
    property MaxPlayTime: int64 read GetMaxPlayTime write SetMaxPlayTime;

  published
    property OnOpenPort : TMMMixerNotifyEvent read FOnOpenPort write FOnOpenPort;
    property OnClosePort: TMMMixerNotifyEvent read FOnClosePort write FOnClosePort;

    property TimeFormat: TMMTimeFormats read FTimeFormat write SetTimeFormat default tfMillisecond;

    property Output;
    property Input1: TMMDSPComponent index 0 read GetInputs write SetInputs;
    property Input2: TMMDSPComponent index 1 read GetInputs write SetInputs;
    property Input3: TMMDSPComponent index 2 read GetInputs write SetInputs;
    property Input4: TMMDSPComponent index 3 read GetInputs write SetInputs;

    property Loop1: Boolean index 0 read GetLoops write SetLoops;
    property Loop2: Boolean index 1 read GetLoops write SetLoops;
    property Loop3: Boolean index 2 read GetLoops write SetLoops;
    property Loop4: Boolean index 3 read GetLoops write SetLoops;

    property LoopCount1: integer index 0 read GetLoopCounts write SetLoopCounts;
    property LoopCount2: integer index 1 read GetLoopCounts write SetLoopCounts;
    property LoopCount3: integer index 2 read GetLoopCounts write SetLoopCounts;
    property LoopCount4: integer index 3 read GetLoopCounts write SetLoopCounts;

    property Enabled: Boolean read FEnabled write FEnabled default True;
    property SampleRate: Longint read FSampleRate write SetSampleRate default 44100;
    property Volume: Longint index 0 read FVolume write SetVolumeValues default VOLUMEBASE;
    property Panning: Longint index 1 read FPanning write SetVolumeValues default 0;
  end;

implementation

uses TypInfo;

const
     ACM_CONVERT_SIZE = 8192;
     {$IFDEF DELPHI4}
     MIX_MAX_INT64    = High(Int64) div 10;
    {$ELSE}
     MIX_MAX_INT64    = 922337203685477580.0;
    {$ENDIF}

{== TMMWaveMixer ==============================================================}
constructor TMMWaveMixer.Create(AOwner: TComponent);
begin
   inherited Create(AOwner);

   FillChar(FTracks,sizeOf(FTracks),0);

   FEnabled      := True;
   FSampleRate   := 44100;
   FTimeFormat   := tfMillisecond;
   FBufferPool   := nil;
   FMixPool      := nil;
   FTempBuffer   := nil;
   FOpen         := False;
   FStarted      := False;
   FUsedTracks   := 0;
   FOverflow     := False;
   FMaxPlayTime  := MIX_MAX_INT64;
   FLeftVolume   := VOLUMEBASE;
   FRightVolume  := VOLUMEBASE;
   FVolume       := VOLUMEBASE;
   FPanning      := 0;
   DataSectionOK := False;
   SetWaveParams;

   ErrorCode := ComponentRegistered(InitCode, Self, ClassName);
   if (ErrorCode <> 0) then RegisterFailed(InitCode, Self , ClassName);
end;

{-- TMMWaveMixer --------------------------------------------------------------}
destructor TMMWaveMixer.Destroy;
begin
   Close;

   Input1 := nil;
   Input2 := nil;
   Input3 := nil;
   Input4 := nil;

   inherited Destroy;
end;

{-- TMMWaveMixer --------------------------------------------------------------}
procedure TMMWaveMixer.InitCritical;
begin
   { create critical section object }
   FillChar(DataSection, SizeOf(DataSection), 0);
   InitializeCriticalSection(DataSection);
   DataSectionOK := True;
end;

{-- TMMWaveMixer --------------------------------------------------------------}
procedure TMMWaveMixer.EnterCritical;
begin
   if DataSectionOK then
      EnterCriticalSection(DataSection);
end;

{-- TMMWaveMixer --------------------------------------------------------------}
procedure TMMWaveMixer.LeaveCritical;
begin
   if DataSectionOK then
      LeaveCriticalSection(DataSection);
end;

{-- TMMWaveMixer --------------------------------------------------------------}
procedure TMMWaveMixer.DoneCritical;
begin
   if DataSectionOK then
   begin
      DataSectionOK := False;
      DeleteCriticalSection(DataSection);
   end;
end;

{-- TMMWaveMixer --------------------------------------------------------------}
procedure TMMWaveMixer.ChangePWaveFormat(aValue: PWaveFormatEx);
begin
   // do nothing here, we don't use the WaveFormat from the left side
end;

{-- TMMWaveMixer --------------------------------------------------------------}
Procedure TMMWaveMixer.SetPWaveFormat(aValue: PWaveFormatEx);
begin
   if (aValue <> nil) then
   begin
      if not (csDesigning in ComponentState) then
         if not pcmIsValidFormat(aValue) then
            raise EMMWaveMixerError.Create(LoadResStr(IDS_INVALIDFORMAT));

      SampleRate := aValue^.nSamplesPerSec;
   end;

   inherited SetPWaveFormat(aValue);

   if (PWaveFormat <> nil) then
       FBPS := wioBytesPerSample(PWaveFormat);
end;

{-- TMMWaveMixer --------------------------------------------------------------}
procedure TMMWaveMixer.SetWaveParams;
begin
   pcmBuildWaveHeader(@FWaveFormat,16,2,FSampleRate);
   PWaveFormat := @FWaveFormat;
end;

{-- TMMWaveMixer --------------------------------------------------------------}
Procedure TMMWaveMixer.SetSampleRate(Rate: Longint);
begin
     if (Rate <> SampleRate) then
     begin
        FSampleRate := MinMax(Rate,8000,100000);
        SetWaveParams;
     end;
end;

{-- TMMWaveMixer --------------------------------------------------------------}
procedure TMMWaveMixer.DeconnectNotification(C: TComponent; Port: TMMPort; PortName: string);
var
   PropInfo: PPropInfo;
   i: integer;
begin
   if (Port = poOutput) then
   begin
      for i := 0 to MAXTRACKS-1 do
      if (FTracks[i].InPort = C) and (FInpPropName = PortName) then
      begin
         PropInfo := GetPropInfo(C.ClassInfo, FInpPropName);
         if (PropInfo <> nil) and (GetOrdProp(C,PropInfo) = Longint(Self)) then
         begin
            CloseInput(i);
            FTracks[i].InPort := nil;
         end;
      end;
   end;

   inherited DeconnectNotification(C,Port,PortName);
end;

{-- TMMWaveMixer --------------------------------------------------------------}
function TMMWaveMixer.CanConnectOutput(aComponent: TComponent): Boolean;
var
   i: integer;
begin
   Result := False;
   if (aComponent <> Self) and (aComponent is TMMDSPComponent) and
      (GetPropInfo(TMMDSPComponent(aComponent).ClassInfo, 'Input') <> nil) then
   begin
      Result := True;

      { don't allow ring connection }
      i := 0;
      while i < MAXTRACKS do
      begin
         if (FTracks[i].InPort <> nil) and not FTracks[i].InPort.CanConnectOutput(aComponent) then
         begin
            Result := False;
            exit;
         end;
         inc(i);
      end;
   end;
end;

{-- TMMWaveMixer --------------------------------------------------------------}
function TMMWaveMixer.CanConnectInput1(aComponent: TComponent): Boolean;
begin
   Result := False;
   if (aComponent <> Self) and (aComponent is TMMDSPComponent) and
      (aComponent <> Input2) and (aComponent <> Input3) and (aComponent <> Input4) and
      (GetPropInfo(TMMDSPComponent(aComponent).ClassInfo, 'Output') <> nil) then
   begin
      { don't allow ring connection }
      if (Output <> nil) then
          Result := Output.CanConnectInput(aComponent)
      else
          Result := True;
   end;
end;

{-- TMMWaveMixer --------------------------------------------------------------}
function TMMWaveMixer.CanConnectInput2(aComponent: TComponent): Boolean;
begin
   Result := False;
   if (aComponent <> Self) and (aComponent is TMMDSPComponent) and
      (aComponent <> Input1) and (aComponent <> Input3) and (aComponent <> Input4) and
      (GetPropInfo(TMMDSPComponent(aComponent).ClassInfo, 'Output') <> nil) then
   begin
      { don't allow ring connection }
      if (Output <> nil) then
          Result := Output.CanConnectInput(aComponent)
      else
          Result := True;
   end;
end;

{-- TMMWaveMixer --------------------------------------------------------------}
function TMMWaveMixer.CanConnectInput3(aComponent: TComponent): Boolean;
begin
   Result := False;
   if (aComponent <> Self) and (aComponent is TMMDSPComponent) and
      (aComponent <> Input1) and (aComponent <> Input2) and (aComponent <> Input4) and
      (GetPropInfo(TMMDSPComponent(aComponent).ClassInfo, 'Output') <> nil) then
   begin
      { don't allow ring connection }
      if (Output <> nil) then
          Result := Output.CanConnectInput(aComponent)
      else
          Result := True;
   end;
end;

{-- TMMWaveMixer --------------------------------------------------------------}
function TMMWaveMixer.CanConnectInput4(aComponent: TComponent): Boolean;
begin
   Result := False;
   if (aComponent <> Self) and (aComponent is TMMDSPComponent) and
      (aComponent <> Input1) and (aComponent <> Input2) and (aComponent <> Input3) and
      (GetPropInfo(TMMDSPComponent(aComponent).ClassInfo, 'Output') <> nil) then
   begin
      { don't allow ring connection }
      if (Output <> nil) then
          Result := Output.CanConnectInput(aComponent)
      else
          Result := True;
   end;
end;

{-- TMMWaveMixer --------------------------------------------------------------}
function TMMWaveMixer.TimeFormatToSamples(aValue: int64): int64;
begin
   Result := 0;
   if (PWaveFormat <> Nil) then
   begin
      case FTimeFormat of
        tfMilliSecond: Result := wioTimeToSamples64(PWaveFormat, aValue);
        tfByte       : Result := wioBytesToSamples64(PWaveFormat, aValue);
        tfSample     : Result := aValue;
      end;
   end;
end;

{-- TMMWaveMixer --------------------------------------------------------------}
function TMMWaveMixer.SamplesToTimeFormat(aValue: int64): int64;
begin
   Result := 0;
   if (PWaveFormat <> Nil) then
   begin
      case FTimeFormat of
        tfMilliSecond: Result := wioSamplesToTime64(PWaveFormat, aValue);
        tfByte       : Result := wioSamplesToBytes64(PWaveFormat, aValue);
        tfSample     : Result := aValue;
      end;
   end;
end;

{-- TMMWaveMixer --------------------------------------------------------------}
procedure TMMWaveMixer.SetTimeFormat(aValue: TMMTimeFormats);
begin
   if (aValue <> FTimeFormat) then FTimeFormat := aValue;
end;

{-- TMMWaveMixer --------------------------------------------------------------}
procedure TMMWaveMixer.SetInputs(index: integer; aValue: TMMDSPComponent);

   procedure SetPort(idx: integer; PortName: string; C: TMMDSPComponent);
   type
      TCheckProc = function(aComponent: TComponent): Boolean of object;
   var
      CheckProc: TCheckProc;
   begin
      case index of
          0: CheckProc := CanConnectInput1;
          1: CheckProc := CanConnectInput2;
          2: CheckProc := CanConnectInput3;
          3: CheckProc := CanConnectInput4;
      end;

      with FTracks[idx] do
      if (C <> InPort) and ((C = nil) or CheckProc(C)) then
      begin
         CloseInput(idx);

         if (InPort <> nil) then
         begin
            GlobalDeconnectNotification(Self,poInput,PortName);
            InPort       := nil;
            FInpPropName := '';
         end;

         if (C <> nil) then
         begin
            GlobalDeconnectNotification(C,poOutput,'Output');
            InPort       := C;
            FInpPropName := 'Output';
            InPort.SetOutputPort(Self,PortName);
            if FOpen and (StartSamplePos < FLocator) then Done := False;
         end;
      end;
   end;

begin
   SetPort(index,'Input'+IntToStr(index+1),aValue);
   {$IFDEF WIN32}
   {$IFDEF TRIAL}
   {$DEFINE _HACK1}
   {$I MMHACK.INC}
   {$ENDIF}
   {$ENDIF}
end;

{-- TMMWaveMixer --------------------------------------------------------------}
function TMMWaveMixer.GetTracks(index: integer): PMMMixerTrack;
begin
   Result := @FTracks[index];
end;

{-- TMMWaveMixer --------------------------------------------------------------}
function TMMWaveMixer.GetInputs(index: integer): TMMDSPComponent;
begin
   Result := FTracks[index].InPort;
end;

{-- TMMWaveMixer --------------------------------------------------------------}
procedure TMMWaveMixer.SetStartPos(index: integer; aValue: int64);

   procedure SetPosition(var aTrack: TMMMixerTrack; aValue: int64);
   begin
      if (aTrack.StartPosition <> aValue) then
      begin
         aTrack.StartPosition := aValue;
         aTrack.StartSamplePos:= TimeFormatToSamples(aValue);
         if FOpen and (aTrack.StartSamplePos <= FLocator) then aTrack.Done := False;
      end;
   end;

begin
   SetPosition(FTracks[index],Min64(aValue,SamplesToTimeFormat(MIX_MAX_INT64)));
   {$IFDEF WIN32}
   {$IFDEF TRIAL}
   {$DEFINE _HACK2}
   {$I MMHACK.INC}
   {$ENDIF}
   {$ENDIF}
end;

{-- TMMWaveMixer --------------------------------------------------------------}
function TMMWaveMixer.GetStartPos(index: integer): int64;
begin
   Result := 0;
   if (FTracks[index].InPort <> nil) then
      Result := FTracks[index].StartPosition;
end;

{-- TMMWaveMixer --------------------------------------------------------------}
procedure TMMWaveMixer.SetLoops(index: integer; aValue: Boolean);

   procedure SetLoop(var aTrack: TMMMixerTrack; aValue: Boolean);
   begin
      if (aTrack.Loop <> aValue) then
      begin
         aTrack.Loop := aValue;
         aTrack.LoopTempCount := aTrack.LoopCount;
         if FOpen and (aTrack.StartSamplePos <= FLocator) then aTrack.Done := False;
      end;
   end;

begin
   SetLoop(FTracks[index],aValue);
   {$IFDEF WIN32}
   {$IFDEF TRIAL}
   {$DEFINE _HACK3}
   {$I MMHACK.INC}
   {$ENDIF}
   {$ENDIF}
end;

{-- TMMWaveMixer --------------------------------------------------------------}
function TMMWaveMixer.GetLoops(index: integer): Boolean;
begin
   Result := False;
   if (FTracks[index].InPort <> nil) then
      Result := FTracks[index].Loop;
end;

{-- TMMWaveMixer --------------------------------------------------------------}
procedure TMMWaveMixer.SetLoopCounts(index: integer; aValue: integer);

   procedure SetLoopCount(var aTrack: TMMMixerTrack; aValue: integer);
   begin
      if (aTrack.LoopCount <> aValue) then
      begin
         aTrack.LoopCount := aValue;
         aTrack.LoopTempCount := aValue;
      end;
   end;

begin
   SetLoopCount(FTracks[index],aValue);
end;

{-- TMMWaveMixer --------------------------------------------------------------}
function TMMWaveMixer.GetLoopCounts(index: integer): integer;
begin
   Result := 0;
   if (FTracks[index].InPort <> nil) then
      Result := FTracks[index].LoopCount;
end;

{-- TMMWaveMixer --------------------------------------------------------------}
function TMMWaveMixer.GetMixPosition: int64;
begin
   Result := 0;
   if FOpen and FStarted then
      Result := SamplesToTimeFormat(FLocator);
end;

{-- TMMWaveMixer --------------------------------------------------------------}
procedure TMMWaveMixer.SetMaxPlayTime(aValue: int64);
begin
   FMaxPlayTime := TimeFormatToSamples(Min64(aValue,SamplesToTimeFormat(MIX_MAX_INT64)));
end;

{-- TMMWaveMixer --------------------------------------------------------------}
function TMMWaveMixer.GetMaxPlayTime: int64;
begin
   Result := SamplesToTimeFormat(FMaxPlayTime);
end;

{-- TMMWaveMixer --------------------------------------------------------------}
procedure TMMWaveMixer.SetVolumeValues(index: integer; aValue: Longint);
begin
   case index of
      0: if (FVolume  = aValue) then exit else FVolume := aValue;
      1: if (FPanning = aValue) then exit else FPanning:= aValue;
   end;
   CalcVolume(VOLUMEBASE, FVolume, FPanning, FLeftVolume, FRightVolume);
end;

{-- TMMWaveMixer --------------------------------------------------------------}
function TMMWaveMixer.AllocBuffer(Size: Longint): PBufferItem;
begin
   Result := GlobalAllocMem(SizeOf(TBufferItem)+Size);

   Result^.lpData := PChar(Result)+sizeOf(TBufferItem);
   Result^.dwBufferLength := Size;
   Result^.dwBytesLoaded  := 0;
end;

{-- TMMWaveMixer --------------------------------------------------------------}
procedure TMMWaveMixer.CreateBuffers;
var
   i: integer;

begin
   FRealBufSize := Max(QUEUE_READ_SIZE,BufferSize);

   { create the MixPool }
   FMixPool := pcmAllocMixPool(MAXTRACKS);

   { create the Temp Buffer }
   FTempBuffer := GlobalAllocMem(2*FRealBufSize);

   { create the BufferPool }
   FBufferPool := GlobalAllocMem(MAXTRACKS*sizeOf(PBufferItem));
   for i := 0 to MAXTRACKS-1 do
   begin
      FBufferPool^[i] := AllocBuffer(FRealBufSize);
   end;
end;

{-- TMMWaveMixer --------------------------------------------------------------}
procedure TMMWaveMixer.FreeBuffers;
var
   i: integer;
begin
   if (FBufferPool <> nil) then
   begin
      for i := 0 to MAXTRACKS-1 do
      begin
         { unlock and free memory for Buffer }
         GlobalFreeMem(Pointer(FBufferPool^[i]));
      end;
      GlobalFreeMem(Pointer(FBufferPool));
   end;
   GlobalFreeMem(Pointer(FMixPool));
   GlobalFreeMem(Pointer(FTempBuffer));
end;

{-- TMMWaveMixer --------------------------------------------------------------}
procedure TMMWaveMixer.CloseAllTracks;
var
   i: integer;

begin
   { close all controls }
   for i := 0 to MAXTRACKS-1 do
   begin
      CloseInput(i);
   end;
end;

{-- TMMWaveMixer --------------------------------------------------------------}
procedure TMMWaveMixer.Open;
begin
   if not FOpen then
   begin
      CreateBuffers;

      { create a critical section }
      InitCritical;

      FOpen     := True;
      FStarted  := False;
      FOverflow := False;
   end;
end;

{-- TMMWaveMixer --------------------------------------------------------------}
procedure TMMWaveMixer.Close;
begin
   if FOpen then
   begin
      { reset the open flag }
      FOpen := False;
      { make sure all samples closed }
      CloseAllTracks;
      { release all buffers }
      FreeBuffers;
      { release the critical section }
      DoneCritical;
   end;
end;

{-- TMMWaveMixer --------------------------------------------------------------}
procedure TMMWaveMixer.Reset;
var
   i: integer;
begin
   if FOpen then
   begin
      { make sure all samples closed }
      CloseAllTracks;

      FOverflow := False;
      FLocator  := 0;

      for i := 0 to MAXTRACKS-1 do
      begin
         FTracks[i].Done := False;
      end;
   end;
end;

{-- TMMWaveMixer --------------------------------------------------------------}
procedure TMMWaveMixer.Opened;
begin
   inherited Opened;

   Open;
end;

{-- TMMWaveMixer --------------------------------------------------------------}
procedure TMMWaveMixer.Closed;
begin
   Close;

   inherited Closed;
end;

{-- TMMWaveMixer --------------------------------------------------------------}
procedure TMMWaveMixer.Started;
var
   i: integer;
begin
   inherited Started;

   Reset;

   FStarted := True;
end;

{-- TMMWaveMixer --------------------------------------------------------------}
procedure TMMWaveMixer.Stopped;
begin
   if FStarted then
   begin
      EnterCritical;
      try
         FStarted := False;

         { make sure all samples closed }
         CloseAllTracks;

      finally
         LeaveCritical;
      end;
   end;

   inherited Stopped;
end;

{-- TMMWaveMixer --------------------------------------------------------------}
procedure TMMWaveMixer.Reseting;
begin
   Reset;

   inherited Reseting;
end;
{-- TMMWaveMixer --------------------------------------------------------------}
procedure TMMWaveMixer.SetInputDone(index: integer; aValue: Boolean);
begin
   if (index >= 0) and (index < MAXTRACKS) then
   begin
      if (FTracks[index].InPort <> nil) then
      begin
         EnterCritical;
         try
            if aValue then CloseInput(index);
            FTracks[index].Done := aValue;
         finally
            LeaveCritical;
         end;
      end;
   end;
end;

{-- TMMWaveMixer --------------------------------------------------------------}
function TMMWaveMixer.GetInputDone(index: integer): Boolean;
begin
   Result := True;
   if (index >= 0) and (index < MAXTRACKS) then
   begin
      Result := (FTracks[Index].InPort <> nil) and IsInputDone(index);
   end;
end;

{-- TMMWaveMixer --------------------------------------------------------------}
function TMMWaveMixer.GetInputLoading(index: integer): Boolean;
begin
   Result := False;
   if (index >= 0) and (index < MAXTRACKS) then
   begin
      Result := (FTracks[Index].InPort <> nil) and FTracks[index].Loading;
   end;
end;

{-- TMMWaveMixer --------------------------------------------------------------}
function TMMWaveMixer.GetInputPosition(index: integer): int64;
begin
   Result := 0;
   if (index >= 0) and (index < MAXTRACKS) then
   begin
      if (FTracks[Index].InPort <> nil) then
          Result := SamplesToTimeFormat(FTracks[index].CurPosition);
   end;
end;

{-- TMMWaveMixer --------------------------------------------------------------}
procedure TMMWaveMixer.BufferReady(lpwh: PWaveHdr);
begin
end;

{-- TMMWaveMixer --------------------------------------------------------------}
procedure TMMWaveMixer.BufferLoad(lpwh: PWaveHdr; var MoreBuffers: Boolean);
var
   nBytes,nSamples: Longint;
begin
   nSamples := lpwh^.dwBufferLength div FBPS;
   if (nSamples > (FMaxPlayTime-FLocator)) then
      nSamples := {$IFNDEF DELPHI4}Trunc{$ENDIF}(FMaxPlaytime-FLocator);
   if (nSamples < 0) then
       nSamples := 1;

   nBytes := nSamples * FBPS;

   { neue Daten laden und mischen }
   FillBuffers(nSamples);
   MixBuffers(lpwh^.lpData,nBytes);
   lpwh^.dwBytesRecorded := nBytes;

   FLocator := FLocator + nSamples;

   if (Flocator >= FMaxPlayTime) and FStarted then
   with PMMWaveHdr(lpwh)^ do
   begin
      if LoopRec.dwLoop then
      with LoopRec do
      begin
         if (dwLoopCnt > 0) then dec(dwLoopTmpCnt);
         if (dwLoopCnt = 0) or (dwLoopTmpCnt >= 0) then
         begin
            { restart the playing }
            CloseAllTracks;
            FLocator := 0;

            MoreBuffers := True;
            dwLooping := True;
         end;
      end;
   end
   else MoreBuffers := True;
end;

{-- TMMWaveMixer --------------------------------------------------------------}
procedure TMMWaveMixer.OpenPort(aPort: TMMDSPComponent);
var
   Current: TMMDSPComponent;
begin
   if (aPort = nil) then exit;

   { search the first component }
   Current := aPort;
   while (Current.Input <> nil) do
   begin
      Current := Current.Input;

      { if we have a preloader it is the first component for us }
      if Current.FPreloaded then break;
   end;

   { no go trough all components and notify }
   repeat
      if not (Current is TMMCustomSoundComponent) then
      begin
         Current.BufferSize := BufferSize;
         Current.Opened;
         Current.Started;
      end;
      Current := Current.Output;
   until (Current = nil) or (Current = Self);
end;

{-- TMMWaveMixer --------------------------------------------------------------}
procedure TMMWaveMixer.ClosePort(aPort: TMMDSPComponent);
var
   Current: TMMDSPComponent;
begin
   if (aPort = nil) then exit;

   { search the first component }
   Current := aPort;
   while (Current.Input <> nil) do Current := Current.Input;

   { no go trough all components and notify }
   repeat
      if not (Current is TMMCustomSoundComponent) then
      begin
         Current.Stopped;
         Current.Closed;
      end;
      Current := Current.Output;
   until (Current = nil) or (Current = Self);
end;

{-- TMMWaveMixer --------------------------------------------------------------}
procedure TMMWaveMixer.OpenInput(idx: integer);
var
   cvtSize: Longint;

begin
   if (FTracks[idx].Inport <> nil) then
   with FTracks[idx] do
   begin
      CurPosition   := 0;
      Done          := False;
      bMustConvert  := False;
      bCanConvert   := False;
      lpACMConvert  := nil;

      if acmMustConvert(InPort.PWaveFormat,Self.PWaveFormat) then
      begin
         bMustConvert := True;
         if acmQueryConvert(InPort.PWaveFormat,Self.PWaveFormat,True) then
         begin
            CvtSize := Min(ACM_CONVERT_SIZE,FRealBufSize);
            lpACMConvert  := acmBeginConvert(InPort.PWaveFormat,Self.PWaveFormat,
                                             PChar(FTempBuffer),CvtSize,True);
             bCanConvert := (lpACMConvert <> nil);
         end;

         if not bCanConvert then
         begin
            CloseInput(idx);
            exit;
         end;
      end;

      { open the port }
      OpenPort(InPort);
   end;
end;

{-- TMMWaveMixer --------------------------------------------------------------}
procedure TMMWaveMixer.CloseInput(idx: integer);
begin
   with FTracks[idx] do
   begin
      if (InPort <> nil) then
      begin
         Done := True;
         ClosePort(InPort);
         acmDoneConvert(lpACMConvert);

         if Loading then
         begin
            Loading := False;
            if assigned(FOnClosePort) then FOnClosePort(Self,idx);
         end;
      end;
   end;
end;

{-- TMMWaveMixer --------------------------------------------------------------}
function TMMWaveMixer.ReadFromInput(idx: integer; Buffer: PChar; nBytes: Longint): Longint;
Label CopyData;
var
   nRead: Longint;
   MoreBuffers: Boolean;
begin
   { read Data }
   Result := 0;
   if (FTracks[idx].InPort <> nil) then
   with FTracks[idx] do
   begin
      if bMustConvert then
      begin
         if bCanConvert and (lpACMConvert <> nil) then
         begin
            with lpACMConvert^ do
            begin
CopyData:
               { get some data from the conversion buffer }
               if (dwBytesConverted-dwBytesRead > 0) then
               begin
                  nRead := Min(dwBytesConverted-dwBytesRead,nBytes);
                  GlobalMoveMem((lpDstBuffer+dwBytesRead)^,(Buffer+Result)^,nRead);
                  dec(nBytes,nRead);
                  inc(dwBytesRead,nRead);
                  inc(Result,nRead);
               end;

               { do we need more data ? }
               if (nBytes > 0) and not Done then
               begin
                  FillChar(Ftwh,sizeOf(Ftwh),0);

                  Ftwh.wh.lpData := lpSrcBuffer;
                  Ftwh.wh.dwBufferLength := dwSrcBufferSize;
                  Ftwh.LoopRec.dwLoop := Loop;
                  if Loop then
                  begin
                     Ftwh.LoopRec.dwLoopCnt    := LoopCount;
                     Ftwh.LoopRec.dwLoopTmpCnt := LoopTempCount;
                     Ftwh.LoopRec.dwLooping    := False;
                  end;

                  MoreBuffers := False;
                  InPort.BufferLoad(@Ftwh,MoreBuffers);

                  if Loop then LoopTempCount := Ftwh.LoopRec.dwLoopTmpCnt;

                  nRead := Ftwh.wh.dwBytesRecorded;

                  if not MoreBuffers or (nRead <= 0) then Done := True;

                  if (nRead > 0) then
                  begin
                     if acmDoConvert(lpACMConvert,nRead) <= 0 then
                     begin
                        bCanConvert := False;
                        Done        := True;
                        exit;
                     end;

                     if not Loading then
                     begin
                        Loading := True;
                        if assigned(FOnOpenPort) then FOnOpenPort(Self,idx);
                     end;

                     goto CopyData;
                  end;
               end;
            end;
         end
         else
         begin
            Done   := True;
            Result := 0;
         end;
      end
      else if not Done then
      begin
         FillChar(Ftwh.wh,sizeOf(Ftwh),0);
         MoreBuffers := False;

         Ftwh.wh.lpData := Buffer;
         Ftwh.wh.dwBufferLength := nBytes;
         Ftwh.LoopRec.dwLoop := Loop;
         if Loop then
         begin
            Ftwh.LoopRec.dwLoopCnt    := LoopCount;
            Ftwh.LoopRec.dwLoopTmpCnt := LoopTempCount;
            Ftwh.LoopRec.dwLooping    := False;
         end;

         InPort.BufferLoad(@Ftwh,MoreBuffers);

         if Loop then LoopTempCount := Ftwh.LoopRec.dwLoopTmpCnt;

         nRead := Ftwh.wh.dwBytesRecorded;

         if not MoreBuffers or (nRead <= 0) then Done := True
         else if not Loading then
         begin
            Loading := True;
            if assigned(FOnOpenPort) then FOnOpenPort(Self,idx);
         end;

         inc(Result,nRead);
      end;
   end;
end;

{-- TMMWaveMixer --------------------------------------------------------------}
function TMMWaveMixer.IsInputDone(idx: integer): Boolean;
begin
   with FTracks[idx] do
   begin
      Result := Done and
                ((lpACMConvert = nil) or
                (lpACMConvert^.dwBytesConverted-lpACMConvert^.dwBytesRead = 0));
   end;
end;

{-- TMMWaveMixer --------------------------------------------------------------}
procedure TMMWaveMixer.FillBuffers(dwSamples: Longint);
var
   i: integer;
   BufferPos: Longint;
   nRead,nFill: Longint;
   Buffer: PChar;
   n: int64;
begin
   i := 0;
   while FStarted and FOpen and (i < MAXTRACKS) do
   begin
      EnterCritical;
      try
         Buffer := FBufferPool^[i]^.lpData;
         BufferPos := 0;
         with FTracks[i] do
         begin
            if (InPort <> nil) then
            with InPort do
            begin
               if not IsOpen then
               begin
                  { must the sample now opened ? }
                  if (FLocator+dwSamples >= StartSamplePos) and not Done then
                  begin
                     { ev.Anfang des Buffers mit 0 füllen }
                     n := (StartSamplePos-FLocator)*FBPS - BufferPos;
                     if (n > 0) then
                     begin
                        nFill := {$IFNDEF DELPHI4}Trunc{$ENDIF}(n);
                        GlobalFillMem(Buffer^, nFill,0);
                        inc(Buffer, nFill);
                        inc(BufferPos, nFill);
                     end;
                     OpenInput(i);
                  end;
               end;

               if isOpen then
               begin
                  { Daten lesen }
                  nRead := ReadFromInput(i, Buffer, Max(dwSamples*FBPS-BufferPos,0));
                  { wurden Daten gelesen ? }
                  if (nRead > 0) then
                  begin
                     inc(Buffer, nRead);
                     inc(BufferPos, nRead);
                     CurPosition := CurPosition + (nRead div FBPS);
                  end;

                  { wenn File am Ende, dann File schließen }
                  if IsInputDone(i) then
                  begin
                     CloseInput(i);
                  end;
               end;

               if (BufferPos > 0) then
               begin
                  { ev. restlichen Puffer mit 0 füllen }
                  nFill := dwSamples*FBPS - BufferPos;
                  if (nFill > 0) then
                  begin
                     GlobalFillMem(Buffer^, nFill, 0);
                     inc(BufferPos, nFill);
                  end;
               end;
            end;
         end;

         { gelesene Bytes merken }
         FBufferPool^[i]^.dwBytesLoaded := BufferPos;
         inc(i);

      finally
         LeaveCritical;
      end;

      { let other threads have some time }
      Sleep(1);
   end;
end;

{-- TMMWaveMixer --------------------------------------------------------------}
procedure TMMWaveMixer.MixBuffers(lpBuffer: PChar; dwLength: Longint);
var
   i,nMixChannels: integer;

begin
   if not FOpen or not FStarted then exit;

   { sort out the buffers which contain realy data }
   nMixChannels := 0;
   for i := 0 to MAXTRACKS-1 do
   begin
      if (FBufferPool^[i]^.dwBytesLoaded > 0) then
      begin
         { point to this buffer }
         FMixPool^.lpBuffers[nMixChannels] := FBufferPool^[i]^.lpData;
         inc(nMixChannels);
      end;
   end;

   FMixPool^.dwLeftVolume := FLeftVolume;
   FMixPool^.dwRightVolume:= FRightVolume;

   { mix the buffers or fill with zero if no data }
   if pcmMixIt16(lpBuffer,FTempBuffer,FMixPool,nMixChannels,dwLength) then
      FOverflow := True;
end;

end.
