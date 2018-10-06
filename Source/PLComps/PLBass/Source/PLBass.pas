unit PLBass;

interface

uses
  Classes, bass, sysutils, controls, Windows,
  Messages, ExtCtrls, Contnrs;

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

  TBassDevice=class(TPersistent)
  private
    FDriver: String;
    FName: String;
    FDefault: Boolean;
    FEnabled: Boolean;
    Finitialized: boolean;
    FDisplayPort: Boolean;
    FHeadPhones: Boolean;
    FLine: Boolean;
    FHandSet: Boolean;
    FMicrophone: Boolean;
    FNetwork: Boolean;
    FSpeakers: Boolean;
    FHeadSet: Boolean;
    FSpdif: Boolean;
    FDigital: Boolean;
    Fhdmi: Boolean;
  public
    constructor Create(AInfo: BASS_DEVICEINFO);
    procedure Fill(AInfo: BASS_DEVICEINFO);
    property Name: String read FName;
    property Driver: String read FDriver;
    property Enabled: Boolean read FEnabled;
    property Default: Boolean read FDefault;
    property Initialized: boolean read Finitialized;
    property Digital: Boolean read FDigital;
    property DisplayPort: Boolean read FDisplayPort;
    property HandSet: Boolean read FHandSet;
    property Hdmi: Boolean read Fhdmi;
    property HeadPhones: Boolean read FHeadPhones;
    property HeadSet: Boolean read FHeadSet;
    property Line: Boolean read FLine;
    property Microphone: Boolean read FMicrophone;
    property Network: Boolean read FNetwork;
    property Spdif: Boolean read FSpdif;
    property Speakers: Boolean read FSpeakers;
  end; 

  TBassDevices=class(TObjectList)
  private
    function GetItem(Index: Integer): TBassDevice;
    procedure SetItem(Index: Integer; const Value: TBassDevice);
  public
    property Items[Index: Integer]: TBassDevice read GetItem write SetItem; default;
  end;

  TPLCustomBass=class(TComponent)
  private
    FDevicesOut: TBassDevices;
    FDevicesIn: TBassDevices;
    FActiveDevice: Cardinal;
    function GetIsInitializated: Boolean;
    procedure SetIsInitializated(const Value: Boolean);
    procedure FillDevices;
    procedure Init;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure InitProxy(proxy: string);
    procedure SelectRecordDevice(ADevice: Cardinal);
    function GetErrorCode: Integer;
    procedure CheckError; overload;
    procedure CheckError(AResult: BOOL); overload;
    procedure CheckInit;
    property IsInitializated: Boolean read GetIsInitializated write SetIsInitializated;
    function GetDeviceInCount: Integer;
    function GetDeviceOutCount: Integer;
    procedure GetDevicesIn(AList: TStrings);
    procedure GetDevicesOut(AList: TStrings);
    procedure GetInputs(ADevice: Cardinal; AList: TStrings);
  end;

  TPLBass=class(TPLCustomBass);

  TPLCustomBassComponent=class(TComponent)
  private
    FPLBass: TPLBass;
    procedure SetBass(const Value: TPLBass);
    function GetBass: TPLBass;
  protected
    procedure CheckError(AResult: BOOL);
    procedure Init; virtual;
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;
  published
    property PLBass:TPLBass read GetBass write SetBass;
  end;

  TPLCustomDeviceComponent=class(TPLCustomBassComponent)
  private
    FDevice: integer;
    procedure SetDevice(const Value: integer);
  protected
    procedure DeviceSelect; virtual;
    procedure DeviceChanged; virtual;
  published
    property Device: integer read FDevice write SetDevice;
  end;

  TPLBassMixer=class(TPLCustomDeviceComponent)
  private
    FLine: integer;
    FLineName: string;
    FVolume: Integer;
    FEnabled: boolean;
    FMaxVolume: Integer;
    procedure SetLine(const Value: integer);
    procedure SetVolume(const Value: Integer);
    procedure SetEnabled(const Value: boolean);
    procedure ValueChanged;
    procedure SetMaxVolume(const Value: Integer);
    property Enabled: boolean read FEnabled write SetEnabled; // not implemented
  protected
    procedure LineChanged;
    procedure DeviceChanged; override;
  public
    constructor Create(AOwner: TComponent); override;
    procedure FadeTo(AVolume, Duration: Integer);
  published
    property Line: integer read FLine write SetLine;
    property LineName: string read FLineName;
    property Volume: Integer read FVolume write SetVolume;
    property MaxVolume: Integer read FMaxVolume write SetMaxVolume;
  end;

  TPLBassMixerRecord=class(TPLBassMixer)
  protected
    procedure DeviceSelect; override;
  end;

  TPLCustomBassPlayer=class(TPLCustomBassComponent)
  private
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
    procedure SetVolume(const Value: Cardinal);
    procedure TimerExecute(Sender:TObject);
    procedure ProcMessage(var Msg: TMessage);
    procedure SetVolumeAmp(const Value: Cardinal);
    procedure SetonTimer(const Value: TNotifyEvent);
  protected
    procedure Init; override;
    procedure InternalStop(ANotify: boolean); virtual;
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



procedure TPLCustomBass.CheckError;
var
  error: Integer;
begin
  error:= GetErrorCode;
  case error of
    BASS_OK :; // no errros
    BASS_ERROR_INIT : raise exception.CreateFmt('Not initializated',[]);
    BASS_ERROR_ALREADY : raise exception.CreateFmt('already initializated',[]);
  else
    raise exception.CreateFmt('bass error %d',[error]);
  end;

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
  FDevicesOut:= TBassDevices.Create(true);
  FDevicesIn:= TBassDevices.Create(true);
  FHandle:= (AOwner as TWinControl).Handle;
  Init;
  FillDevices;
end;

destructor TPLCustomBass.Destroy;
begin
  FDevicesOut.Free;
  FDevicesIn.Free;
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
    Channel := BASS_StreamCreateURL((pWideChar(FUrl)), 0, OpenFlag, nil, nil);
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
  inherited;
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

procedure TPLCustomBass.SelectRecordDevice(ADevice: Cardinal);
begin
  if FActiveDevice=ADevice then exit;
  if not FDevicesIn[ADevice].Initialized then
  begin
    CheckError(BASS_RecordInit(ADevice));
    FDevicesIn[ADevice].FInitialized:= true;
  end;
  CheckError(BASS_RecordSetDevice(ADevice));
  FActiveDevice:=ADevice;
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

procedure TPLCustomBassComponent.SetBass(const Value: TPLBass);
begin
  FPLBass := Value;
  init;
end;

procedure TPLCustomBassComponent.Notification(AComponent: TComponent;
  Operation: TOperation);
begin
  inherited;
  if Operation=opRemove then
  begin
    if AComponent=FPLBass then FPLBass:=nil;
  end;
end;

function TPLCustomBassComponent.GetBass: TPLBass;
begin
//  CheckBass;
  Result:= FPLBass;
end;


procedure TPLCustomBassComponent.Init;
begin

end;

function TPLCustomBass.GetDeviceInCount: Integer;
begin
  result:= FDevicesIn.Count;
end;

function TPLCustomBass.GetDeviceOutCount: Integer;
begin
  result:= FDevicesOut.Count;
end;

procedure TPLCustomBass.GetDevicesIn(AList: TStrings);
var
  i: Integer;
begin
  AList.Clear;
  for i:=0 to FDevicesIn.count-1 do
  begin
    AList.AddObject(FDevicesIn[i].Name, FDevicesIn[i]);
  end;
end;

procedure TPLCustomBass.GetDevicesOut(AList: TStrings);
var
  i: Integer;
begin
  AList.Clear;
  for i:=0 to FDevicesOut.count-1 do
  begin
    AList.AddObject(FDevicesOut[i].Name, FDevicesOut[i]);
  end;
end;

procedure TPLCustomBass.GetInputs(ADevice: Cardinal; AList: TStrings);
var
  i: Integer;
  name: String;
begin
  AList.Clear;
  SelectRecordDevice(ADevice);
  i:= -1;
  name:= BASS_RecordGetInputName(i);
  while name<>'' do
  begin
    AList.add(name);
    inc(i);
    name:= BASS_RecordGetInputName(i); 
  end;
end;

procedure TPLCustomBass.FillDevices;
var
  ret: BOOL;
  info: BASS_DEVICEINFO;
  i: cardinal;
begin
  inherited;
  FDevicesIn.Clear;
  FDevicesOut.Clear;
  i:= 0;
  ret:= BASS_GetDeviceInfo(i, info);
  while ret do
  begin
    FDevicesOut.Add(TBassDevice.Create(info));
    i:= i +1;
    ret:= BASS_GetDeviceInfo(i, info);
  end;
  i:=0;
  ret:= BASS_RecordGetDeviceInfo(i, info);
  while ret do
  begin
    FDevicesIn.Add(TBassDevice.Create(info));
    i:= i +1;
    ret:= BASS_RecordGetDeviceInfo(i, info);
  end;
end;

procedure TPLCustomBass.CheckError(AResult: BOOL);
begin
  if not AResult then
  begin
    CheckError;
  end;
end;

{ TBassDevice }

constructor TBassDevice.Create(AInfo: BASS_DEVICEINFO);
begin
  fill(Ainfo);
end;

procedure TBassDevice.Fill(AInfo: BASS_DEVICEINFO);
begin
  FName:= AInfo.name;
  FDriver := AInfo.driver;
  FDefault:= (Ainfo.flags and BASS_DEVICE_DEFAULT) = BASS_DEVICE_DEFAULT;
  FEnabled:= (Ainfo.flags and BASS_DEVICE_ENABLED) = BASS_DEVICE_ENABLED;

  //Finitialized:= (Ainfo.flags and BASS_DEVICE_INIT) = BASS_DEVICE_INIT;
  FDisplayPort:= (Ainfo.flags and BASS_DEVICE_TYPE_MASK) = BASS_DEVICE_TYPE_DISPLAYPORT ;
  FHeadPhones:= (Ainfo.flags and BASS_DEVICE_TYPE_MASK) = BASS_DEVICE_TYPE_HEADPHONES;
  FLine:= (Ainfo.flags and BASS_DEVICE_TYPE_MASK ) = BASS_DEVICE_TYPE_LINE;
  FHandSet:= (Ainfo.flags and BASS_DEVICE_TYPE_MASK) = BASS_DEVICE_TYPE_HANDSET;
  FMicrophone:= (Ainfo.flags and BASS_DEVICE_TYPE_MASK) = BASS_DEVICE_TYPE_MICROPHONE;
  FNetwork:= (Ainfo.flags and BASS_DEVICE_TYPE_MASK) = BASS_DEVICE_TYPE_NETWORK;
  FSpeakers:= (Ainfo.flags and BASS_DEVICE_TYPE_MASK) = BASS_DEVICE_TYPE_SPEAKERS;
  FHeadSet:= (Ainfo.flags and BASS_DEVICE_TYPE_MASK) = BASS_DEVICE_TYPE_HEADSET;
  FSpdif:= (Ainfo.flags and BASS_DEVICE_TYPE_MASK) = BASS_DEVICE_TYPE_SPDIF;
  FDigital:= (Ainfo.flags and BASS_DEVICE_TYPE_MASK ) = BASS_DEVICE_TYPE_DIGITAL;
  Fhdmi:= (Ainfo.flags and BASS_DEVICE_TYPE_MASK) = BASS_DEVICE_TYPE_HDMI;
end;

{ TPLCustomDeviceComponent }

procedure TPLCustomDeviceComponent.DeviceChanged;
begin

end;

procedure TPLCustomDeviceComponent.DeviceSelect;
begin

end;

procedure TPLCustomDeviceComponent.SetDevice(const Value: integer);
begin
  if FDevice<>Value then
  begin
    FDevice := Value;
    DeviceSelect;
    DeviceChanged;
  end;
end;

{ TPLBassMixerRecord }

procedure TPLBassMixerRecord.DeviceSelect;
begin
  inherited;
  if csReading in ComponentState then exit;
  PLBass.SelectRecordDevice(Device);
end;

procedure TPLCustomBassComponent.CheckError(AResult: BOOL);
begin
  PLBass.CheckError(AResult);
end;

{ TBassDevices }

function TBassDevices.GetItem(Index: Integer): TBassDevice;
begin
  result:= TBassDevice(inherited GetItem(index));
end;

procedure TBassDevices.SetItem(Index: Integer; const Value: TBassDevice);
begin
  inherited SetItem(Index, value);
end;

{ TPLBassMixer }

constructor TPLBassMixer.Create(AOwner: TComponent);
begin
  inherited;
  FMaxVolume:= 1000;
end;

procedure TPLBassMixer.DeviceChanged;
begin
  inherited;
  LineChanged;
end;

procedure TPLBassMixer.FadeTo(AVolume, Duration: Integer);
begin
  //
end;

procedure TPLBassMixer.LineChanged;
var
  flag: DWORD;
  v: Single;
begin
  if csReading in ComponentState then exit;
  DeviceSelect;
  FLineName  := BASS_RecordGetInputName(FLine);
  if FLineName<>'' then
  begin
    flag:= BASS_RecordGetInput(FLine, v);
    FVolume := trunc(v * FMaxVolume);
  end;
end;

procedure TPLBassMixer.SetEnabled(const Value: boolean);
begin
  FEnabled := Value;
  ValueChanged;
end;

procedure TPLBassMixer.SetLine(const Value: integer);
begin
  if FLine<>Value then
  begin
    FLine:= Value;
    LineChanged;
  end;
end;

procedure TPLBassMixer.SetMaxVolume(const Value: Integer);
begin
  if Value=0 then exit;
  FMaxVolume := Value;
end;

procedure TPLBassMixer.ValueChanged;
var
  v: Single;
begin
  DeviceSelect;
  v:= FVolume / FMaxVolume;
  BASS_RecordSetInput(FLine, 0, v);
end;

procedure TPLBassMixer.SetVolume(const Value: Integer);
begin
  FVolume := Value;
  ValueChanged;
end;

end.
