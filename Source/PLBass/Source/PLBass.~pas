unit PLBass;

interface

uses
  Classes, bass, sysutils, controls, Windows,
  Messages, ExtCtrls ;

const
  MaxVolume = 10000;
  MaxAmpVolume = 100;
  FadeInOutMSDefault = 1000;
  WM_SlideEnded  = WM_USER + 123;

type
  TState=(sStopped, sStopping, sStartPlay, sPlaying, sRetryPlay);

  TQuietEvent=procedure(sender: TObject; quiet:Boolean) of object;
  TLevelEvent=procedure(sender: TObject; Left,Right:word) of object;

  TSlideSyncParam = record
     MsgHandle : THandle;
     NextAction : DWORD;
  end;
  EBass=Exception;

  TStreamInfo = record
     FileName : string;
     FileSize : DWORD;        // File size in byte
     SampleRate : DWORD;      // Sampling rate in Hz
     BitRate : DWORD;         // Bit Rate in KBPS
     BitsPerSample : Word;    // Bits per sample
     Duration : DWORD;        // playback duration in mili second
     Channels : Word;         // 1- Mono, 2 - Stereo
     Format   : DWORD;        // Stream format   // * Added at Ver 1.44
     Title : string;
     Artist : string;
     Album : string;
     Year : string;
     Genre : string;
     GenreID : byte;
     Track : byte;
     Comment : string;
  end;

  TPLCustomBass=class(TComponent)
  private
    function GetIsInitializated: Boolean;
    procedure SetIsInitializated(const Value: Boolean);

  protected
  public
    procedure InitProxy(proxy: string);
    procedure Init;
    function GetErrorCode: Integer;
    procedure CheckInit;
    property IsInitializated: Boolean read GetIsInitializated write SetIsInitializated;
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
  end;
  
  TPLBass=class(TPLCustomBass);

  TPLCustomBassPlayer=class(TComponent)
  private
    FPLBass: TPLBass;
    FChannel: Cardinal;
    FState: TState;
    FIsMute: Boolean;
    FAttribSliding: Boolean;
    FVolume  : Cardinal;
    FMessageHandle : THandle;
    FHSlideSync    : HSYNC;
    FSlideSyncParam: TSlideSyncParam;
    FTimer : TTimer;
    FQuietCount: Integer;
    FIsQuiet: Boolean;
    FFadeInOutMS: DWORD;
    FAudioInfo : TStreamInfo;
    FOnStop: TNotifyEvent;
    FOnPlay: TNotifyEvent;
    FOnQuiet: TQuietEvent;
    FVolumeAmp: Cardinal;
    FOnLevel: TLevelEvent;
    FPlayStop: TDateTime;
    FonTimer: TNotifyEvent;
    procedure SetBass(const Value: TPLBass);
    function GetBass: TPLBass;
    procedure SetVolume(const Value: Cardinal);
    procedure TimerExecute(Sender:TObject);
    procedure ProcMessage(var Msg: TMessage);
    procedure SetVolumeAmp(const Value: Cardinal);
    procedure SetonTimer(const Value: TNotifyEvent);
  protected
    procedure Init;
    procedure InternalStop(ANotify: boolean); virtual;
    procedure Notification(AComponent: TComponent; Operation: TOperation);  override;
    procedure Timer; virtual;
    procedure CheckQuiet;
    procedure DoQuited; virtual;
    procedure DoOnLevel;
    procedure Error(msg:string);
  public
    constructor Create(AOwner: TComponent); override;
    procedure Restart;
    procedure Stop(FadeInOutMS: DWORD; ANotify: boolean); overload;
    procedure Stop(ANotify: boolean=true); overload; virtual;
    procedure Play; virtual;
    procedure MuteState(AMuteState: boolean; FadeInOutMS: DWORD); overload;
    procedure MuteState(AMuteState: boolean); overload;
    procedure CheckBass;
    destructor Destroy; override;
    property Channel: Cardinal read FChannel write FChannel;
    property State: TState read FState write FState;
  published
    property PLBass:TPLBass read GetBass write SetBass;
    property IsMute: Boolean read FIsMute;
    property Volume: Cardinal read FVolume write SetVolume;
    property VolumeAmp: Cardinal read FVolumeAmp write SetVolumeAmp;
    property IsQuiet: Boolean read FIsQuiet;
    property FadeInOutMS: DWORD read FFadeInOutMS write FFadeInOutMS default FadeInOutMSDefault;
    property AudioInfo : TStreamInfo read FAudioInfo;
    property OnStop: TNotifyEvent read FOnStop write FOnStop;
    property OnPlay: TNotifyEvent read FOnPlay write FOnPlay;
    property OnQuiet: TQuietEvent read FOnQuiet write FOnQuiet;
    property OnLevel: TLevelEvent read FOnLevel write FOnLevel;
    property onTimer: TNotifyEvent read FonTimer write SetonTimer;
  end;

  TPLBassStream=class(TPLCustomBassPlayer)
  private
    FUrl: string;
    FProxy: string;
    FIsLoaded: Boolean;
    FWakeOnSound: Boolean;
    FWakeOnBuffer: Boolean;
    FOnLoad: TNotifyEvent;
    FOnLoading: TNotifyEvent;
    FRetryOnFail: boolean;
    FRetryAfterMs: Integer;
    FPlayRetryBegin: TDateTime;
    FPlayBegin: TDateTime;
    FRetryQuitMs: Integer;
    FisRetring: Boolean;
    procedure SetProxy(const Value: string);
    function OpenURL(URL: string): boolean;
    procedure SetUrl(const Value: string);
    procedure GetMetaData(var StreamInfo: TStreamInfo);
    procedure SetRetryAfterMs(const Value: Integer);
    procedure SetRetryOnFail(const Value: boolean);
    procedure SetRetryQuitMs(const Value: Integer);
  protected
    procedure InternalStop(ANotify: boolean); Override;
    procedure Timer; override;
    procedure DoQuited; override;
    procedure RetryPlay;
  public
    constructor Create(AOwner: TComponent); override;
    procedure Play; override;
    procedure PlayOnSound;
    procedure PlayOnBuffer;
    procedure Load;
    function GetBufferProgress: DWORD;
    function IsValidURL(URL : string) : boolean;
    function MilisecondsToRetry: integer;
    function MilisecondsToStop: integer;
    property IsLoaded:Boolean read FIsLoaded write FIsLoaded;
  published
    property Url: string read FUrl write SetUrl;
    property Proxy: string read FProxy write SetProxy;
    property OnLoad:TNotifyEvent read FOnLoad write FOnLoad;
    property OnLoading:TNotifyEvent read FOnLoading write FOnLoading;
    property RetryOnFail: boolean read FRetryOnFail write SetRetryOnFail;
    property RetryAfterMs: Integer read FRetryAfterMs write SetRetryAfterMs;
    property RetryQuitMs: Integer read FRetryQuitMs write SetRetryQuitMs;
  end;

  function DateTimeToMs(ADateTime: TDateTime): comp;
  function SpanMiliseconds(ANow, AThen: TDateTime): comp;

implementation

var
    FIsInitializated: Boolean;
    FHandle: THandle;

function DateTimeToMs(ADateTime: TDateTime): comp;
var
  ts: TTimeStamp;
begin
  TS := DateTimeToTimeStamp(ADateTime);
  result := TimeStampToMSecs(TS);
end;

function SpanMiliseconds(ANow, AThen: TDateTime): comp;
begin
  result:= Abs(DateTimeToMs(ANow)-DateTimeToMs(AThen));
end;

{ TCustomBass }

procedure SlideEndSync(SyncHandle : HSYNC; Channel, data : DWORD; user : pointer); stdcall;
var
   PSlideSyncParam : ^TSlideSyncParam;
begin
   PSlideSyncParam := user;
   PostMessage(PSlideSyncParam^.MsgHandle, WM_SlideEnded, PSlideSyncParam^.NextAction, 0);
end;



procedure TPLCustomBass.CheckInit;
begin
  if not FIsInitializated then
  begin
    raise EBass.Create('Não inicializado'); 
  end; 
end;

constructor TPLCustomBass.Create(AOwner: TComponent);
begin
  IsInitializated:= False;
  inherited;
  FHandle:= (AOwner as TWinControl).Handle;
  Init;
end;

destructor TPLCustomBass.Destroy;
begin
  BASS_Free;
  inherited;
end;

function TPLCustomBass.GetErrorCode: Integer;
begin
  Result:=BASS_ErrorGetCode();
end;

function TPLCustomBass.GetIsInitializated: Boolean;
begin
  result:= FIsInitializated;
end;

procedure TPLCustomBass.Init;
begin
  if FIsInitializated then exit;
  if (HIWORD(BASS_GetVersion) <> BASSVERSION) then
  begin
    raise EBass.Create('Biblioteca BASS.DLL com uma versão errada. versão requerida: '+BASSVERSIONTEXT);
  end;
  if (not BASS_Init(-1, 44100, 0, FHandle, nil)) then
  begin
    //raise EBass.Create('impossível iniciar placa de som');
  end;
  BASS_SetConfig(BASS_CONFIG_NET_PLAYLIST, 1); // enable playlist processing
  BASS_SetConfig(BASS_CONFIG_NET_PREBUF, 0); // minimize automatic pre-buffering, so we can do it (and display it) instead

  FIsInitializated:= True;
end;

procedure TPLCustomBass.InitProxy(proxy: string);
begin
  CheckInit;
  BASS_SetConfigPtr(BASS_CONFIG_NET_PROXY, @proxy[1]); // setup proxy server location
end;

procedure TPLBassStream.GetMetaData(var StreamInfo : TStreamInfo);
var
  meta : PAnsiChar;
  p: Integer;
begin
  // get the broadcast name and bitrate
  meta := BASS_ChannelGetTags(Channel, BASS_TAG_ICY);
  if (meta = nil) then
    meta := BASS_ChannelGetTags(Channel, BASS_TAG_HTTP); // no ICY tags, try HTTP
  if (meta <> nil) then
    while (meta^ <> #0) do
    begin
      if (Copy(meta, 1, 9) = 'icy-name:') then
        StreamInfo.Title := Copy(meta, 10, MaxInt)
      else if (Copy(meta, 1, 7) = 'icy-br:') then
         StreamInfo.BitRate:= StrToInt(Copy(meta, 8, MaxInt));
      meta := meta + Length(meta) + 1;
    end;


  meta := BASS_ChannelGetTags(Channel, BASS_TAG_META);
  if (meta <> nil) then
  begin
    p := Pos('StreamTitle=', String(AnsiString(meta)));
    if (p = 0) then
      Exit;
    p := p + 13;
    StreamInfo.Title := AnsiString(Copy(meta, p, Pos(';', String(meta)) - p - 1));
  end;
end;

function TPLBassStream.OpenURL(URL : string) : boolean;
var
  Ext: string;
  OpenFlag : DWORD;
begin
  if trim(URL)='' then
  begin
    Result:=False;
    Exit;
  end;
  CheckBass;
  
  Ext := UpperCase(ExtractFileExt(URL));
  FUrl:=Url;
  OpenFlag:= 0;
  {$IFDEF UNICODE}
    Channel := BASS_StreamCreateURL(ToPMultiByte(pWideChar(FUrl)), 0, OpenFlag, nil, nil);
  {$ELSE}
    Channel := BASS_StreamCreateURL(PChar(FUrl), 0, OpenFlag, nil, nil);
  {$ENDIF}
  if Channel = 0 then
  begin
    Error(Format('Erro (%d)',[PLBass.GetErrorCode()]));
    result:= false;
    Exit;
  end;
  result:= True;
end;

function TPLBassStream.IsValidURL(URL: string): boolean;
begin
  result := OpenURL(URL);
end;

function TPLBassStream.GetBufferProgress : DWORD;  // get downloaded bytes
var
  Len: Cardinal; 
begin
  result := 0;
 // if not IsLoaded then Exit;
  len := BASS_StreamGetFilePosition(FChannel, BASS_FILEPOS_END);
  if (len = DW_Error) then
       exit; // something's gone wrong! (eg. BASS_Free called)

   result := (BASS_StreamGetFilePosition(FChannel, BASS_FILEPOS_DOWNLOAD) -
       BASS_StreamGetFilePosition(FChannel, BASS_FILEPOS_CURRENT)) * 100 div len;
end;

procedure TPLBassStream.Load;
begin
  if isLoaded then exit;
  isLoaded:= OpenURL(FUrl);
  if isLoaded then
  begin
    GetMetaData(FAudioInfo);
    if Assigned(FOnLoad) then FOnLoad(self);
  end else
  begin
    Error(Format('problemas a abrir url %s',[url]));
  end;
end;

procedure TPLBassStream.SetProxy(const Value: string);
begin
  if not SameText(FProxy,Value) then
  begin
    CheckBass;
    PLBass.InitProxy(FProxy);
    FProxy := Value;
  end;  
end;

{ TPLBass }

procedure TPLCustomBassPlayer.CheckBass;
begin
  if not Assigned(FPLBass) then
  begin
    raise EBass.Create('Bass component não assignado');
  end;
  FPLBass.CheckInit;
end;

constructor TPLCustomBassPlayer.Create(AOwner: TComponent);
begin
  inherited;
  FState:= sStopped;
  FIsQuiet:= true;
  FQuietCount:=0;
  FFadeInOutMS:= FadeInOutMSDefault;
  FChannel:=0;
  FIsMute:= False;
  FAttribSliding:= False;
  FHSlideSync:=0;
  FVolume := MaxVolume;
  FVolumeAmp:= MaxAmpVolume div 2;


  if not (csDesigning in ComponentState) then
  begin
    FMessageHandle := AllocateHWnd(ProcMessage);
   //  MessageHandle := MakeObjectInstance(ProcMessage);
    // DataReadyMsg := registerWindowMessage('WM_BASSSendingData');
    FSlideSyncParam.MsgHandle:= FMessageHandle;
    
    FTimer := TTimer.Create(Self);
    FTimer.Interval:=100;
    FTimer.OnTimer:=TimerExecute;
    FTimer.Enabled:= True;
  end;
end;

procedure TPLCustomBassPlayer.SetBass(const Value: TPLBass);
begin
  FPLBass := Value;
  Init;
end;

procedure TPLCustomBassPlayer.Notification(AComponent: TComponent;
  Operation: TOperation);
begin
  inherited;
  if Operation=opRemove then
  begin
    if AComponent=FPLBass then FPLBass:=nil;
  end;
end;

procedure TPLCustomBassPlayer.Stop(FadeInOutMS: DWORD; ANotify: boolean);
begin
  if (FState=sStopped) then exit;
  if (FChannel <> 0) and (FadeInOutMS >= 50) and (FState<> sStopping) then
  begin
     FState:= sStopping;
     FPlayStop:= now;
     FAttribSliding := true;
     BASS_ChannelSlideAttribute(FChannel, BASS_ATTRIB_VOL, 0, FadeInOutMS);
     FSlideSyncParam.NextAction := 2;  // 2 : Stop
     FHSlideSync := BASS_ChannelSetSync(FChannel, BASS_SYNC_SLIDE, 0, @SlideEndSync, @FSlideSyncParam);
  end else
  begin
    InternalStop(ANotify);
  end;

end;

procedure TPLCustomBassPlayer.InternalStop(ANotify: boolean);
begin
  if State=sStopped then exit;
  FState:= sStopped;
  BASS_ChannelStop(FChannel);
  if ANotify then
    if Assigned(FOnStop) then FOnStop(self);
end;

constructor TPLBassStream.Create(AOwner: TComponent);
begin
  inherited;
  FWakeOnSound:= False;
  FWakeOnBuffer:= False;
  FRetryOnFail:= True;
  FRetryAfterMs:= 1000;
  FRetryQuitMs := 1000*60*3; // 3 minutos
  FState := sStopped;
end;

function TPLCustomBassPlayer.GetBass: TPLBass;
begin
//  CheckBass;
  Result:= FPLBass;
end;

procedure TPLCustomBassPlayer.Play;
begin
  CheckBass;
  if State=sStopped then
  begin
    Restart;
    Exit;
  end;
  if BASS_ChannelPlay(FChannel, FALSE) then
  begin
    FState:= sPlaying;
    if Assigned(FOnPlay) then FOnPlay(self);
  end;
end;

procedure TPLCustomBassPlayer.Restart;
begin
  BASS_ChannelPlay(FChannel, True);
  FState:= sPlaying;
end;


procedure TPLBassStream.Play;
begin
  InternalStop(false);
  State:=sStartPlay;
  Load;
  if not isLoaded then
  begin
    DoQuited;
    exit;
  end;
  inherited Play;
  FisRetring:= false;
end;

procedure TPLBassStream.SetUrl(const Value: string);
begin
  if not SameText(FUrl,Value) then
  begin
    Stop(0, false);
    FUrl := Value;
  end;
end;

procedure TPLCustomBassPlayer.ProcMessage(var Msg: TMessage);
begin
   case Msg.Msg of
        WM_SlideEnded    :
          begin
             if Msg.WParam = 0 then    // Mute
             begin
               BASS_SetConfig(BASS_CONFIG_GVOL_MUSIC, 0);
               BASS_SetConfig(BASS_CONFIG_GVOL_STREAM, 0);
             end else
             if Msg.WParam = 2 then    // Stop
             begin
                InternalStop(true);
             end;
             FAttribSliding := false;
             if FHSlideSync <> 0 then
             begin
               BASS_ChannelRemoveSync(FChannel, FHSlideSync);
               FHSlideSync := 0;
             end;
           end;
        WM_QueryEndSession :
          begin

          end;
    end;
end;




procedure TPLCustomBassPlayer.MuteState(AMuteState : boolean; FadeInOutMS : DWORD);  // ** New at Ver 2.01
begin
   if FAttribSliding then
      exit;

   if AMuteState <> FIsMute then
   begin
      FIsMute := AMuteState;
      if FIsMute then
      begin
         if (FChannel <> 0) and (FadeInOutMS >= 50) then
         begin
            FAttribSliding := true;
            BASS_ChannelSlideAttribute(FChannel, BASS_ATTRIB_VOL, 0, FadeInOutMS);
            FSlideSyncParam.NextAction := 0;  // 0 : Mute
            FHSlideSync := BASS_ChannelSetSync(FChannel, BASS_SYNC_SLIDE, 0, @SlideEndSync, @FSlideSyncParam);
         end else
         begin
            BASS_SetConfig(BASS_CONFIG_GVOL_MUSIC, 0);
            BASS_SetConfig(BASS_CONFIG_GVOL_STREAM, 0);
            BASS_ChannelSetAttribute(FChannel, BASS_ATTRIB_VOL, 0);
         end;
      end else
      begin
         BASS_SetConfig(BASS_CONFIG_GVOL_MUSIC, FVolume * 39);
         BASS_SetConfig(BASS_CONFIG_GVOL_STREAM, FVolume * 39);
         if (FChannel <> 0) and (FadeInOutMS >= 50)then
         begin
            FAttribSliding := true;
            BASS_ChannelSetAttribute(FChannel, BASS_ATTRIB_VOL, 0);
            BASS_ChannelSlideAttribute(FChannel, BASS_ATTRIB_VOL, 1, FadeInOutMS);
            FSlideSyncParam.NextAction := 1;  // 1 : Restore
            FHSlideSync := BASS_ChannelSetSync(FChannel, BASS_SYNC_SLIDE, 0, @SlideEndSync, @FSlideSyncParam);
         end else
            BASS_ChannelSetAttribute(FChannel, BASS_ATTRIB_VOL, 1);
      end;
   end;
end;

procedure TPLCustomBassPlayer.SetVolume(const Value: Cardinal);
begin

  if Value > MaxVolume then
     FVolume := MaxVolume
  else
    FVolume := Value;

  if not FisMute then
  begin
     BASS_SetConfig(BASS_CONFIG_GVOL_MUSIC, FVolume);
     BASS_SetConfig(BASS_CONFIG_GVOL_STREAM, FVolume);
  end;

  FVolume := Value;
end;

destructor TPLCustomBassPlayer.Destroy;
begin
   if FMessageHandle <> 0 then     
   begin
      DeallocateHWnd(FMessageHandle);
    //  FreeObjectInstance(MessageHandle);
   end;
  inherited;
end;

procedure TPLBassStream.InternalStop(ANotify: boolean);
begin
  if Anotify then FisRetring:= false;
  IsLoaded:= False;
  BASS_StreamFree(FChannel);
  inherited InternalStop(ANotify);
end;

procedure TPLCustomBassPlayer.CheckQuiet;
var
  w:word;
begin
  if (Channel=0) then
  begin
    if not FIsQuiet then
    begin
      if Assigned(OnQuiet) then OnQuiet(Self, true);
    end;
    FIsQuiet  := True;
    FQuietCount := 0; // not quiet
    exit;
  end;
  w:= LOWORD(BASS_ChannelGetLevel(Channel));

  if  (w< 500) or (w=65535) then
  begin // check if it's quiet
    inc(FQuietCount);
    if (FQuietCount > 40) and (FQuietCount and 16 > 0) then
    begin // it's been quiet for over a second
     DoQuited;
     if not FIsQuiet then
     begin
       if Assigned(OnQuiet) then OnQuiet(Self,true);
     end;
     FIsQuiet:=True;
    end;
  end
  else
  begin
    if FIsQuiet then
      if Assigned(OnQuiet) then OnQuiet(Self,false);

    FIsQuiet  := False;
    FQuietCount := 0; // not quiet
  end;
end;

procedure TPLCustomBassPlayer.TimerExecute(Sender: TObject);
begin
  Timer;
end;

procedure TPLBassStream.PlayOnSound;
begin
  MuteState(True,0);
  FWakeOnSound:= True;
  Play;  
end;

procedure TPLCustomBassPlayer.Timer;
begin
  if (State=sPlaying) then
  begin
    CheckQuiet;
    DoOnLevel;
  end;

  if (State=sStopping) and (SpanMiliseconds(now, FPlayStop)>FFadeInOutMS) then
  begin
    InternalStop(true);
  end;

  if Assigned(FOnTimer) then FOnTimer(self);

end;

procedure TPLBassStream.Timer;
begin
  inherited;
  if (State=sStopped) and (IsLoaded) and FWakeOnBuffer and (GetBufferProgress>75) then
  begin
    PlayOnSound;
    FWakeOnBuffer:= False;
  end;

  if (State=sPlaying) and (not ISQuiet) and IsMute and FWakeOnSound  then
  begin
    FWakeOnSound:= False;
    MuteState(False,FFadeInOutMS);
  end;

//  if (State=sRetryPlay) and (not ISQuiet) then
//  begin
//    state:= sPlaying;
//  end;
  if (State=sRetryPlay) and (MilisecondsToStop<=0) then
  begin
     Stop(true);
  end else
  if (State=sRetryPlay) and (MilisecondsToRetry<=0) then
  begin
    Play;
  end;

  if IsLoaded and (State=sStopped) then
    if Assigned(FOnLoading) then FOnLoading(Self);
end;

procedure TPLBassStream.PlayOnBuffer;
begin
  FWakeOnBuffer:=True;
  Load;
end;

procedure TPLCustomBassPlayer.MuteState(AMuteState: boolean);
begin
 MuteState(AMuteState,FFadeInOutMS);
end;

procedure TPLCustomBassPlayer.Stop(ANotify: boolean);
begin
  Stop(FadeInOutMS, ANotify);
end;

procedure TPLCustomBassPlayer.Init;
begin
  Volume:=  FVolume;
end;

procedure TPLCustomBassPlayer.Error(msg: string);
begin

end;

procedure TPLCustomBassPlayer.SetVolumeAmp(const Value: Cardinal);
begin
  FVolumeAmp := Value;
  BASS_ChannelSetAttribute(Channel,BASS_ATTRIB_MUSIC_VOL_CHAN, FVolumeAmp);
end;

procedure TPLCustomBassPlayer.DoOnLevel;
var
   level, left, right: DWORD;
begin
  if Assigned(FonLevel) then
  begin
    if (State=sPlaying) then
    begin
      level:=BASS_ChannelGetLevel(channel);
      left:=LOWORD(level); // the left level
      right:=HIWORD(level); // the right level
      FOnLevel(self, left, right);
    end else
    begin
      FOnLevel(self, 0, 0);
    end;
  end;
end;

procedure TPLCustomBass.SetIsInitializated(const Value: Boolean);
begin
   FIsInitializated:= Value;
end;


procedure TPLBassStream.SetRetryAfterMs(const Value: Integer);
begin
  FRetryAfterMs := Value;
end;

procedure TPLBassStream.SetRetryOnFail(const Value: boolean);
begin
  FRetryOnFail := Value;
end;

procedure TPLBassStream.SetRetryQuitMs(const Value: Integer);
begin
  FRetryQuitMs := Value;
end;

procedure TPLCustomBassPlayer.SetonTimer(const Value: TNotifyEvent);
begin
  FonTimer := Value;
end;

procedure TPLCustomBassPlayer.DoQuited;
begin
  
end;

procedure TPLBassStream.DoQuited;
begin
  inherited DoQuited;
  RetryPlay;
  if Assigned(OnQuiet) then OnQuiet(Self,IsQuiet);
end;

procedure TPLBassStream.RetryPlay;
begin
  if not (FState in [sRetryPlay, sPlaying, sStartPlay]) then exit;
  if not FRetryOnFail then exit;
  if not  FisRetring then
  begin
    FPlayBegin:= Now;
    FisRetring:= true;
  end;
  FPlayRetryBegin:= now;
  FState:= sRetryPlay;
end;

function TPLBassStream.MilisecondsToRetry: integer;
begin
  if (state=sRetryPlay) then
  begin
    result:= FRetryAfterMs- trunc(SpanMiliseconds(now, FPlayRetryBegin));
  end else
    result:=-1;
end;


function TPLBassStream.MilisecondsToStop: integer;
begin
  if (state=sRetryPlay) then
  begin
    result:=  FRetryQuitMs- trunc(SpanMiliseconds(now, FPlayBegin));
  end else
    result:=-1;
end;

end.
