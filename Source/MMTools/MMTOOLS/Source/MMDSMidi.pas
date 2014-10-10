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
{=  $Date: 27.01.98 - 19:11:03 $                                        =}
{========================================================================}
unit MMDSMidi;

{$I COMPILER.INC}

interface

uses
    Windows,
    SysUtils,
    Classes,
    Forms,
    ExtCtrls,
    Dialogs,
    MMObj,
    ActiveX,
    ComObj,
    MMSystem,
    MMDMusic,
    MMUtils,
    MMMulDiv,
    MMPCMSup,
    MMDSound,
    MMDSMix,
    MM3D;

type
    EMMDSMidiChannelError = class(Exception);

    {--------------------------------------------------------------------------}
    TMMDSMidiChannel = class(TMMNonVisualComponent)
    private
       FFileName     : string;
       FOpen         : Boolean;
       FPlaying      : Boolean;

       FSoundBuffer  : TMMDSSoundBuffer;
       F3DBuffer     : TMMDS3DBuffer;
       FMixer        : TMMDSWaveMixer;
       FWaveFormat   : TWaveFormatEx;
       FBufferLength : DWORD;

       FIMusic       : IDirectMusic;
       FIPort        : IDirectMusicPort;
       FIPerf        : IDirectMusicPerformance;
       FILoader      : IDirectMusicLoader;
       FIMIDIseg     : IDirectMusicSegment;
       FIMIDISegState: IDirectMusicSegmentState;

       FmtStart      : TMUSIC_TIME;
       FmtOffset     : TMUSIC_TIME;
       FrtStart      : TREFERENCE_TIME;
       FrtOffset     : TREFERENCE_TIME;

       FLoops        : Longint;
       FTimer        : TTimer;
       FOnPlayEnd    : TNotifyEvent;

       procedure SetFileName(aValue: string);
       procedure DoTimer(Sender: TObject);
       function  GetDirectSound: IDirectSound;
       procedure SetMuted(aValue: Boolean);
       function  GetMuted: Boolean;
       procedure SetVolume(aValue: Longint);
       function  GetVolume: Longint;
       procedure SetPanning(aValue: Longint);
       function  GetPanning: Longint;
       procedure Set3DBuffer(Value: TMMDS3DBuffer);

    protected
       procedure Loaded; override;
       procedure Notification(AComponent: TComponent; Operation: TOperation); override;

       property DirectSound: IDirectSound read GetDirectSound;

    public
       constructor Create(aOwner: TComponent); override;
       destructor Destroy; override;

       procedure GetVUMeter(var LeftValue, RightValue, BothValue: integer; Interval: integer);

       function  Open: Boolean;
       function  Play: Boolean;
       procedure Stop;
       procedure Close;

       property IsOpen: Boolean read FOpen;
       property IsPlaying: Boolean read FPlaying;

    published
       property OnPlayEnd: TNotifyEvent read FOnPlayEnd write FOnPlayEnd;

       property Mixer: TMMDSWaveMixer read FMixer write FMixer;
       property FileName: string read FFileName write SetFileName;
       property Loops: Longint read FLoops write FLoops default 0;
       property Muted: Boolean read GetMuted write SetMuted default False;
       property Volume: Longint read GetVolume write SetVolume default 0;
       property Panning: Longint read GetPanning write SetPanning default 0;
       property Sound3D: TMMDS3DBuffer read F3DBuffer write Set3DBuffer;
    end;

implementation

{------------------------------------------------------------------------------}
function CreateDirectMusic(DirectSound: IDirectSound): IDirectMusic;
var
   pMusic: IDirectMusic;
   Res: integer;
begin
   CoInitialize(nil);

   Res := CoCreateInstance(CLSID_DirectMusic,
                           nil,
                           CLSCTX_INPROC,
                           IID_IDirectMusic,
                           pMusic);

   if (Res = S_OK) then
   begin
      if (DirectSound <> nil) then
       	  pMusic.SetDirectSound(DirectSound, 0);
      Result := pMusic;
   end
   else Result := nil
end;

{------------------------------------------------------------------------------}
function CreatePerformance(pMusic: IDirectMusic; DirectSound: IDirectSound): IDirectMusicPerformance;
var
   fAutoDownload: BOOL;
   pPerf: IDirectMusicPerformance;
begin
   Result := nil;

   if (DirectSound = nil) then pMusic := nil;
       
   if CoCreateInstance(CLSID_DirectMusicPerformance,
                       nil,
                       CLSCTX_INPROC,
                       IID_IDirectMusicPerformance,
                       pPerf) = S_OK then
   begin
      if pPerf.Init(@pMusic,DirectSound,0) = S_OK then
      begin
         // Turn autodownloading on
         fAutoDownload := True;
         if pPerf.SetGlobalParam(GUID_PerfAutoDownload, @fAutoDownload,sizeOf(fAutoDownload)) = S_OK then
            Result := pPerf;
      end;
   end;
end;

{------------------------------------------------------------------------------}
function CreateMusicPort(pMusic: IDirectMusic): IDirectMusicPort;
var
   guidPort: TGUID;
   pPort: IDirectMusicPort;
   dmPortParams: TDMUS_PORTPARAMS;
   dmPortCaps: TDMUS_PORTCAPS;
   i: integer;
begin
   pPort := nil;

   // First, try the default port
   if pMusic.GetDefaultPort(guidPort) = S_OK then
   begin
      FillChar(dmPortParams, sizeOf(TDMUS_PORTPARAMS), 0);

      dmPortParams.dwSize          := sizeOf(TDMUS_PORTPARAMS);
      dmPortParams.dwChannelGroups := 1;
      dmPortParams.dwValidParams   := DMUS_PORTPARAMS_CHANNELGROUPS;

      // Create the default port and check the capabilities
      if pMusic.CreatePort(guidPort, dmPortParams, pPort, nil) = S_OK then
      begin
         FillChar(dmPortCaps, sizeOf(TDMUS_PORTCAPS), 0);

         dmPortCaps.dwSize := sizeOf(TDMUS_PORTCAPS);
	 if pPort.GetCaps(dmPortCaps) = S_OK then
         begin
	    if (dmPortCaps.dwClass <> DMUS_PC_OUTPUTCLASS) or
               (dmPortCaps.dwFlags and DMUS_PC_DLS = 0) or
               (dmPortCaps.dwFlags and DMUS_PC_DIRECTSOUND = 0) then
            begin
               pPort := nil;
            end;
         end;
      end;

      // If the default port doesn't handle the capabilities we need,
      // then enumerate all ports until we find one that does.
      if (pPort = nil) then
      begin
         i := 0;
         while True do
         begin
            FillChar(dmPortCaps, sizeOf(TDMUS_PORTCAPS), 0);

            dmPortCaps.dwSize := sizeOf(TDMUS_PORTCAPS);
            if pMusic.EnumPort(i, dmPortCaps) = S_OK then
            begin
               if (dmPortCaps.dwClass = DMUS_PC_OUTPUTCLASS) and
                  (dmPortCaps.dwFlags and DMUS_PC_DLS <> 0) and
                  (dmPortCaps.dwFlags and DMUS_PC_DIRECTSOUND <> 0) then
               begin
                  CopyMemory(@guidPort, @dmPortCaps.guidPort, sizeOf(TGUID));

             	  FillChar(dmPortParams, sizeOf(TDMUS_PORTPARAMS), 0);

                  dmPortParams.dwSize          := sizeOf(TDMUS_PORTPARAMS);
                  dmPortParams.dwChannelGroups := 1;
	          dmPortParams.dwValidParams   := DMUS_PORTPARAMS_CHANNELGROUPS;

		  if pMusic.CreatePort(guidPort, dmPortParams, pPort,nil) = S_OK then
                  begin
                     break;
                  end;
               end;
            end
            else break;
            inc(i);
         end;
      end;
   end;
   Result := pPort;
end;

{------------------------------------------------------------------------------}
function CreateLoader: IDirectMusicLoader;
var
   pLoader: IDirectMusicLoader;
begin
   if CoCreateInstance(CLSID_DirectMusicLoader,
                       nil,
                       CLSCTX_INPROC,
                       IID_IDirectMusicLoader,
                       pLoader) <> S_OK then
      Result := nil
   else
      Result := pLoader;
end;

{------------------------------------------------------------------------------}
function LoadSegment(pLoader: IDirectMusicLoader; FName: string): IDirectMusicSegment;
var
   ObjDesc: TDMUS_OBJECTDESC;
   pSeg: IDirectMusicSegment;

begin
   Result := nil;

   FillChar(ObjDesc,sizeOf(ObjDesc),0);
   ObjDesc.dwSize := sizeof(ObjDesc);
   ObjDesc.guidClass := CLSID_DirectMusicSegment;
   StringToWideChar(FName,ObjDesc.wszFileName,sizeOf(ObjDesc.wszFileName)div 2);
   ObjDesc.dwValidData := DMUS_OBJ_CLASS or DMUS_OBJ_FILENAME or DMUS_OBJ_FULLPATH;

   if pLoader.GetObject(@ObjDesc,IID_IDirectMusicSegment, pSeg) = S_OK then
      Result := pSeg
end;

{==============================================================================}
constructor TMMDSMidiChannel.Create(aOwner: TComponent);
begin
   inherited Create(aOwner);

   FMixer := nil;

   if _WinNT3_ then
      raise EMMDSWaveMixError.Create(LoadResStr(IDS_DSNOTSUPPORTED));

   if not LoadDSoundDLL then
      raise EMMDSWaveMixError.Create(LoadResStr(IDS_DLLERROR)+' DSOUND.DLL...');

   FSoundBuffer := TMMDSSoundBuffer.Create;
   FSoundBuffer.FOwned := True;

   F3DBuffer      := TMMDS3DBuffer.Create((aOwner <> nil) and (csLoading in aOwner.ComponentState));

   FFileName      := '';
   FOpen          := False;
   FPlaying       := False;
   FLoops         := 0;

   FIMusic        := nil;
   FIPort         := nil;
   FIPerf         := nil;
   FILoader       := nil;
   FIMIDIseg      := nil;
   FIMIDISegState := nil;

   FmtStart       := 0;
   FmtOffset      := 0;
   FrtStart       := 0;
   FrtOffset      := 0;

   FTimer         := TTimer.Create(Self);
   FTimer.Enabled := False;
   FTimer.OnTimer := DoTimer;
   FTimer.Interval:= 250;

   ErrorCode := ComponentRegistered(InitCode, Self, ClassName);
   if (ErrorCode <> 0) then RegisterFailed(InitCode, Self , ClassName);
end;

{------------------------------------------------------------------------------}
destructor TMMDSMidiChannel.Destroy;
begin
   Close;

   if FMixer <> nil then FMixer.Close;

   F3DBuffer.Free;

   inherited Destroy;
end;

{------------------------------------------------------------------------------}
procedure TMMDSMidiChannel.Loaded;
begin
   inherited Loaded;

   with Sound3D do
   if MM3DVectorEqual(ConeOrientation.AsVector,ZeroVector) then
      ConeOrientation.AsVector := MM3DVector(defConeOrientX,defConeOrientY,defConeOrientZ);
end;

{------------------------------------------------------------------------------}
procedure TMMDSMidiChannel.Notification(AComponent: TComponent; Operation: TOperation);
begin
   inherited Notification(AComponent, Operation);

   if (Operation = opRemove) and (AComponent = FMixer) then FMixer := nil;
end;

{------------------------------------------------------------------------------}
procedure TMMDSMidiChannel.Set3DBuffer(Value: TMMDS3DBuffer);
begin
    F3DBuffer.Assign(Value);
end;

{------------------------------------------------------------------------------}
function TMMDSMidiChannel.GetDirectSound: IDirectSound;
begin
   Result := nil;

   if (FMixer <> nil) then
   begin
      Result := FMixer.DirectSound;
   end;
end;

{------------------------------------------------------------------------------}
procedure TMMDSMidiChannel.SetFileName(aValue: string);
begin
   if (aValue <> FFileName) then
   begin
      FFileName := aValue;
      Close;
   end;
end;

{------------------------------------------------------------------------------}
function TMMDSMidiChannel.Open: Boolean;
var
   S: string;
   wfxsize: DWORD;

begin
   Result := False;
   if not FOpen and (FFileName <> '') then
   begin
      try
         if (FMixer <> nil) then FMixer.Open;

         // DirectMusic initialization
         FIMusic := CreateDirectMusic(DirectSound);
         if (FIMusic <> nil) then
         begin
            FIPerf := CreatePerformance(FIMusic,DirectSound);
            if (FIPerf <> nil) then
            begin
               FIPort := CreateMusicPort(FIMusic);

               FIPerf.AddPort(FIPort);
               if (FIPort <> nil) and (FMixer <> nil) then
               begin
                   FIPerf.AssignPChannelBlock(0, FIPort, 1);
                   wfxsize := sizeOf(FWaveFormat);
                   if FIPort.GetFormat(@FWaveFormat,wfxsize, FBufferLength) = S_OK then
                   begin
                      FMixer.CreateSoundBuffer(@FWaveFormat, FBufferLength, FSoundBuffer, False);
                      FIPort.SetDirectSound(DirectSound,FSoundBuffer.SoundBuffer);
                   end;
                   // Activate the synthesizer port
	           FIPort.Activate(True);
               end;

               FILoader := CreateLoader;
               if (FILoader <> nil) then
               begin
                  FIMIDIseg := LoadSegment(FILoader,FFileName);
                  if (FIMIDIseg <> nil) then
                  begin
                     S := UpperCase(ExtractFileExt(FFileName));
                     if (S = '.MID') or (S = '.RMI') then
                     begin
                        FIMIDIseg.SetParam(GUID_StandardMIDIFile,$FFFFFFFF, 0, 0, Pointer(FIPerf));
                     end;
                     FIMIDIseg.SetParam(GUID_Download, $FFFFFFFF, 0, 0, Pointer(FIPerf));
                     Result := True;
                  end;
               end;
            end;
         end;

      finally
         if not Result then
         begin
            FIMIDIseg  := nil;
            FILoader   := nil;
            FIPerf     := nil;
            FIPort     := nil;
            FIMusic    := nil;
         end
         else FOpen := True;
      end;
   end;
end;

{------------------------------------------------------------------------------}
procedure TMMDSMidiChannel.Close;
begin
   if FOpen then
   begin
      Stop;
      FOpen     := False;

      if (FMixer <> nil) then FMixer.ClearBuffer(FSoundBuffer);

      if (FIMusic <> nil) then FIMusic.Activate(False);

      if (FIPerf <> nil) then FIPerf.CloseDown;

      FIPort    := nil;
      FIPerf    := nil;
      FIMIDIseg := nil;
      FILoader  := nil;
      FIMusic   := nil;

      CoUninitialize;
   end;
end;

{------------------------------------------------------------------------------}
function TMMDSMidiChannel.Play: Boolean;
begin
   Result := False;
   if not FOpen then Open;
   if FOpen and not FPlaying then
   begin
      if (FIPerf <> nil) then
      begin
         if (FLoops < 0) then FLoops := 0;
         FIMIDISeg.SetRepeats(FLoops);
         if FIPerf.PlaySegment(FIMIDISeg, DMUS_SEGF_BEAT, 0, nil) = S_OK then
         begin
            Result   := True;
            FPlaying := True;
            FTimer.Enabled := True;
         end;
      end;
   end;
end;

{------------------------------------------------------------------------------}
procedure TMMDSMidiChannel.Stop;
begin
   if FPlaying then
   begin
      FIPerf.Stop(nil, nil, 0, 0);
      FPlaying := False;
      FTimer.Enabled := False;
      if not (csDestroying in ComponentState) and
         assigned(FOnplayEnd) then FOnPlayEnd(Self);
   end;
end;

{------------------------------------------------------------------------------}
procedure TMMDSMidiChannel.DoTimer(Sender: TObject);
begin
   if FOpen and FPlaying and FTimer.Enabled then
   begin
      if (FIPerf.IsPlaying(FIMIDISeg,nil) <> S_OK) then
      begin
         Stop;
      end;
   end;
end;

{------------------------------------------------------------------------------}
procedure TMMDSMidiChannel.SetVolume(aValue: Longint);
begin
   FSoundBuffer.Volume := aValue;
end;

{------------------------------------------------------------------------------}
function TMMDSMidiChannel.GetVolume: Longint;
begin
   Result := FSoundBuffer.Volume;
end;

{------------------------------------------------------------------------------}
procedure TMMDSMidiChannel.SetPanning(aValue: Longint);
begin
   FSoundBuffer.Panning := aValue;
end;

{------------------------------------------------------------------------------}
function TMMDSMidiChannel.GetPanning: Longint;
begin
   Result := FSoundBuffer.Panning;
end;

{------------------------------------------------------------------------------}
procedure TMMDSMidiChannel.SetMuted(aValue: Boolean);
begin
   FSoundBuffer.Muted := aValue;
end;

{------------------------------------------------------------------------------}
function TMMDSMidiChannel.GetMuted: Boolean;
begin
   Result := FSoundBuffer.Muted;
end;

{------------------------------------------------------------------------------}
procedure TMMDSMidiChannel.GetVUMeter(var LeftValue, RightValue, BothValue: integer; Interval: integer);
var
   dwPlayPos,dwLen1,dwLen2: DWORD;
   lpWrite1,lpWrite2: PChar;
   PeakLeft,PeakRight: Smallint;
   PeakLeft2,PeakRight2: Smallint;
   VolLeft,VolRight: Longint;

begin
   LeftValue  := 0;
   RightValue := 0;
   BothValue  := 0;

   if (FFileName <> '') and (FSoundBuffer.SoundBuffer <> nil) and
      IsPlaying and {TODO: not Paused and }not Muted then
   begin
      PeakLeft := -1;
      PeakRight:= -1;

      dwPlayPos := FSoundBuffer.Position;

      { lock the buffer }
      if FSoundBuffer.SoundBuffer.Lock(dwPlayPos, 4412, lpWrite1, dwLen1, lpWrite2, dwLen2, 0) = DS_OK then
      begin
         pcmFindPeak(@FWaveFormat, lpWrite1, dwLen1, PeakLeft, PeakRight);

         if (dwLen2 > 0) then
         begin
            pcmFindPeak(@FWaveFormat, lpWrite2, dwLen2, PeakLeft2, PeakRight2);
            if abs(PeakLeft2) > abs(PeakLeft) then PeakLeft := PeakLeft2;
            if abs(PeakRight2) > abs(PeakRight) then PeakRight := PeakRight2;
         end;

         { unlock the buffer }
         FSoundBuffer.Soundbuffer.Unlock(lpWrite1, dwLen1, lpWrite2, dwLen2);
      end;

      if (PeakLeft <> -1) and (PeakRight <> -1) then
      begin
         if (FWaveFormat.wBitsPerSample = 8) then
         begin
            PeakLeft := (PeakLeft -128)*255;
            PeakRight:= (PeakRight-128)*255;
         end;

         CalcVolume(2*VOLUMEBASE,
                    DBToVolume(Volume/100,VOLUMEBASE),
                    RangeScale(Panning, DSBPAN_LEFT, DSBPAN_RIGHT, -32768, 32768),
                    VolLeft,VolRight);

         LeftValue := MulDiv(PeakLeft,VolLeft,VOLUMEBASE);
         RightValue := MulDiv(PeakRight,VolRight,VOLUMEBASE);

         if (abs(LeftValue) > abs(RightValue)) then
             BothValue := LeftValue
         else
             BothValue := RightValue;
      end;
   end;
end;

end.
