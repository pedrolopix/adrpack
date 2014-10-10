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
{=  $Date: 05.11.98 - 23:05:51 $                                        =}
{========================================================================}
unit MMWave;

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
    Graphics,
    Controls,
    Forms,
    Dialogs,
    MMSystem,
    MMUtils,
    MMObj,
    MMString,
    MMObsrv,
    MMDSPObj,
    MMRegs,
    MMRIFF,
    MMWaveIO,
    MMPCMSup,
    MMFade,
    MMPanel,
    MMDIB,
    MMCutLst;

type
  EMMWaveError    = class(Exception);
  TMMPlayMode     = (pmSync, pmAsync, pmLoop);
  TMMWaveProgress = procedure(Sender: TObject; CurByte, NumBytes: Longint;
                              Var Cancel: Boolean) of Object;

  {-- TMMWave ------------------------------------------------------------}
  TMMWave = class(TMMObject)
  private
    FMemoryWave   : TMemoryStream;
    FPWaveIOCB    : PWAVEIOCB;
    FFileName     : TFileName;
    FFileMustExist: Boolean;        { create new file or not              }
    FIOBufSize    : Longint;        { file IO buffersize                  }
    FTimeFormat   : TMMTimeFormats; { the actual time format for Position }
    FStartPos     : Longint;
    FEndPos       : Longint;
    FPosition     : Longint;
    FBytesLeft    : Longint;
    FTotalBytes   : Longint;
    FCutList      : TMMCutList;
    FRegions      : TMMCutList;
    FCurRegion    : integer;
    FRegionLeft   : Longint;
    FOpen         : Boolean;
    FNoChange     : Boolean;
    FNeedChange   : Boolean;
    FPlayFadeList : TMMFadeList;
    FIgnoreFades  : Boolean;
    FObservable   : TMMObservable;
    FOnProgress   : TMMWaveProgress;

    procedure SetDummy(aValue: Longint);
    function  GetEmpty: Boolean;
    function  GetFileSize: LongInt;
    function  GetDataSize: LongInt;
    function  GetDataOffset: Longint;
    procedure SetFormatTag(aValue: Word);
    function  GetFormatTag: Word;
    procedure SetFormatString(aValue: String);
    function  GetFormatString: String;
    procedure SetBits(aValue: Word);
    function  GetBits: Word;
    procedure SetMode(aValue: TMMMode);
    function  GetMode: TMMMode;
    function  GetSampleRate: Longint;
    procedure SetFileMustExist(aValue: Boolean);
    procedure SetTimeFormat(aValue: TMMTimeFormats);
    procedure SetIOBufSize(aValue: Longint);
    procedure SetStartPos(aPosition: Longint);
    function  GetStartPos: Longint;
    procedure SetEndPos(aPosition: Longint);
    function  GetEndPos: Longint;
    function  GetPosition: Longint;
    function  GetBytesLeft: Longint;
    function  GetLength: Longint;
    function  GetLengthBytes: Longint;
    function  GetLengthSamples: Longint;
    procedure SetPWaveFormat(lpwfx: PWaveFormatEx);
    procedure SetPWaveIOCB(lpWaveIO: PWaveIOCB);
    procedure FreeWaveIOCB(Var lpwio: PWAVEIOCB);
    procedure ClearWave;
    function  GetStreamWaveIOCB(Stream: TMemoryStream; Var lpwio: PWAVEIOCB): Word;
    function  GetPWaveData: Pointer;
    procedure SetIgnoreFades(aValue: Boolean);

  protected
    function  ReadInternal(Buffer: PChar; NumBytes: Longint): Longint; virtual;
    function  GetPWaveFormat: PWaveFormatEx; virtual;
    procedure SetPosition(aPosition: Longint); virtual;
    function  SamplesToBytes(Samples: Longint): Longint; virtual;
    function  BytesToSamples(Bytes: Longint): Longint; virtual;
    function  RealSamplesToSamples(aValue: Longint): Longint; virtual;
    function  SamplesToRealSamples(aValue: Longint): Longint; virtual;
    function  SamplesToTimeFormat(Samples: Longint): Longint; virtual;
    function  TimeFormatToSamples(aValue: Longint): Longint; virtual;
    procedure SetCutList(aValue: TMMCutList); virtual;
    procedure SetFileName(aValue: TFileName); virtual;
    procedure Changed; override;
    procedure DefineProperties(Filer: TFiler); override;
    procedure ReadData(Stream: TStream); virtual;
    procedure WriteData(Stream: TStream); virtual;
    procedure InitPlayFadeList(Playing: Boolean); virtual;
    property  PlayFadeList: TMMFadeList read FPlayFadeList write FPlayFadeList;

  public
    { internal use but must be public, don't touch this }
    procedure Progress(CurByte, NumBytes: Longint; Var Cancel: Boolean); dynamic;
    procedure InitRegionList;
    property  Regions: TMMCutList read FRegions;
    property  CutList: TMMCutList read FCutList write SetCutList;

    procedure AddObserver(O: TMMObserver);
    procedure RemoveObserver(O: TMMObserver);

    constructor Create; virtual;
    destructor  Destroy; override;

    function    IsMemWave: Boolean;

    procedure   Assign(Source: TPersistent); override;
    procedure   FreeWave;

    function    PlaySound(aValue: TMMPlayMode): Boolean;
    procedure   StopSound;

    procedure   LoadFromStream(Stream: TStream); virtual;
    procedure   SaveToStream(Stream: TStream); virtual;

    procedure   LoadFromFile(const FileName: TFileName);
    procedure   SaveToFile(const Filename: TFileName);

    procedure   ImportFromRaw(const FileName: TFileName; BitLength,
                              Channels, SampleRate: Cardinal);

    property    IsOpen: Boolean read FOpen;
    
    procedure   OpenFile; virtual;
    procedure   CloseFile; virtual;
    procedure   ResetFile; virtual;
    procedure   CreateFile(const FileName: TFileName; pwfx: PWaveFormatEx);
    {$IFDEF BCB}
    procedure   CreateFileC(const FileName: TFileName; pwfx: PWaveFormatEx);
    {$ENDIF}
    procedure   ConvertFile(const FileName: TFileName; pwfxDst: PWaveFormatEx);

    function    GetInfoChunk(fcc: String): String;
    procedure   SetInfoChunk(fcc, Text: String);
    procedure   SetDispChunk(Text: string; aBitmap: TBitmap);

    function    ReadDataBytes(Buffer: PChar; NumBytes: Longint): Longint;
    function    ReadDataSamples(Buffer: PChar; NumSamples: Longint): Longint;
    function    WriteDataBytes(Buffer: PChar; NumBytes: Longint): Longint;
    function    WriteDataSamples(Buffer: PChar; NumSamples: Longint): Longint;

    property    StartPos: Longint read GetStartPos write SetStartPos;
    property    EndPos: Longint read GetEndPos write SetEndPos;
    property    Position: Longint read GetPosition write SetPosition;

    property    Length: Longint read GetLength;
    property    LengthBytes: Longint read GetLengthBytes;
    property    LengthSamples: Longint read GetLengthSamples;

    property    Empty: Boolean read GetEmpty;
    property    PWaveFormat: PWaveFormatEx read GetPWaveFormat write SetPWaveFormat;
    property    PWaveIOInfo: PWaveIOCB read FPWAVEIOCB write SetPWaveIOCB;
    property    PWaveData: Pointer read GetPWaveData;
    property    BytesLeft: Longint read GetBytesLeft;
    property    DataOffset: Longint read GetDataOffset;
    property    IgnoreFades: Boolean read FIgnoreFades write SetIgnoreFades default False;

  published
    property OnProgress: TMMWaveProgress read FOnProgress write FOnProgress;
    property TimeFormat: TMMTimeFormats read FTimeFormat write SetTimeFormat default tfSample;
    property FileMustExist: Boolean read FFileMustExist write SetFileMustExist default True; { must come before FileName ! }
    property FileName: TFileName read FFileName write SetFileName;
    property BitLength: Word read GetBits write SetBits stored False;
    property Mode: TMMMode read GetMode write SetMode stored False;
    property FormatTag: Word read GetFormatTag write SetFormatTag stored False;
    property FormatString: String read GetFormatString write SetFormatString stored False;
    property SampleRate: Longint read GetSampleRate write SetDummy stored False;
    property FileSize: LongInt read GetFileSize write SetDummy stored False;
    property DataSize: Longint read GetDataSize write SetDummy stored False;
    property IOBufferSize: Longint read FIOBufSize write SetIOBufSize default 32768;
  end;

  {-- TMMCustomWaveFile --------------------------------------------------}
  TMMCustomWaveFile = class(TMMDSPComponent)
  private
    FWave        : TMMWave;
    FOldStart    : Longint;
    FSilence     : SmallInt;      { silence value 0 or 128               }
    FEnabled     : Boolean;
    FOpen        : Boolean;
    FStarted     : Boolean;
    FOverwrite   : Boolean;
    FObserver    : TMMObserver;

    FOnOpen      : TNotifyEvent;  { wave succ openend                    }
    FOnClose     : TNotifyEvent;  { wave succ closed (disk full ?)       }
    FOnChange    : TNotifyEvent;
    FOnChanged   : TNotifyEvent;
    FOnLooping   : TNotifyEvent;  { Wave was at end and is looped        }

    procedure SetWave(aValue: TMMWave);
    procedure WaveChanged(Sender, Data: TObject);

  protected
    procedure SetWaveEx(aValue: TMMWave);
    procedure DoChanged; dynamic;
    procedure DoOpen; dynamic;
    procedure DoClose; dynamic;

    procedure SetPWaveFormat(aValue: PWaveFormatEx); override;

  public
    procedure Opened; override;
    procedure Closed; override;
    procedure Reseting; override;
    procedure Started; override;
    procedure Stopped; override;
    procedure BufferReady(lpwh: PWaveHdr); override;
    procedure BufferLoad(lpwh: PWaveHdr; var MoreBuffers: Boolean); override;

    constructor Create(AOwner: TComponent); override;
    destructor  Destroy; override;

    procedure LoadFromFile(const FileName: String);
    procedure SaveToFile(const FileName: String);

    function  PlaySound(aValue: TMMPlayMode): Boolean;
    procedure StopSound;

  protected
    property OnOpen: TNotifyEvent read FOnOpen write FOnOpen;
    property OnClose: TNotifyEvent read FOnClose write FOnClose;
    property OnChange: TNotifyEvent read FOnChange write FOnChange;
    property OnChanged: TNotifyEvent read FonChanged write FOnChanged;
    property OnLooping: TNotifyEvent read FOnLooping write FOnLooping;

    property Enabled: Boolean read FEnabled write FEnabled default True;
    property OverwriteExisting: Boolean read FOverwrite write FOverwrite default True;
  published
    property Wave: TMMWave read FWave write SetWave;
  end;

  {-- TMMWaveFile --------------------------------------------------------}
  TMMWaveFile = class(TMMCustomWaveFile)
  published
    property OnOpen;
    property OnClose;
    property OnChange;
    property OnChanged;
    property OnLooping;

    property Input;
    property Output;
    property Enabled;
    property OverwriteExisting;
  end;

  {-- TMMCustomMemoryWave ------------------------------------------------}
  TMMCustomMemoryWave = class(TMMCustomWaveFile)
  public
    constructor Create(AOwner: TComponent); override;
    destructor  Destroy; override;
  end;

  {-- TMMMemoryWave ------------------------------------------------------}
  TMMMemoryWave = class(TMMCustomMemoryWave)
  published
    property OnOpen;
    property OnClose;
    property OnChange;
    property OnChanged;
    property OnLooping;

    property Output;
    property Enabled;
  end;

  { TODO: ableiten von TMMCustomMarkerPanel und verschiedene Eigenschaften veröffentlichen }
  {-- TMMCustomWaveEditor ------------------------------------------------}
  TMMCustomWaveEditor = class(TMMMarkerPanel)
  protected
    function  GetWave: TMMWave; virtual; abstract;
  public
    property Wave: TMMWave read GetWave;
  end;

implementation

{== TMMWave ==============================================================}
constructor TMMWave.Create;
begin
   inherited Create;

   FMemoryWave := nil;
   FPWaveIOCB := nil;
   FFileName := '';
   FFileMustExist:= True;
   FTimeFormat := tfSample;
   FIOBufSize := 32768;
   FStartPos := 0;
   FEndPos := 0;
   FPosition := 0;
   FBytesLeft := 0;
   FTotalBytes := 0;
   FOpen := False;
   FNoChange := False;
   FNeedChange := False;
   FCutList := nil;
   FPlayFadeList:= nil;
   FIgnoreFades := False;
   FRegions := TMMCutList.Create;
   FObservable := TMMObservable.Create;
end;

{-- TMMWave --------------------------------------------------------------}
Destructor TMMWave.Destroy;
begin
   { free the wave }
   ClearWave;

   FRegions.Free;

   if (FPlayFadeList <> nil) then FPlayFadeList.Free;

   FObservable.Free;
   FObservable:= nil;

   inherited Destroy;
end;

{-- TMMWave --------------------------------------------------------------}
procedure TMMWave.AddObserver(O: TMMObserver);
begin
   FObservable.AddObserver(O);
end;

{-- TMMWave --------------------------------------------------------------}
procedure TMMWave.RemoveObserver(O: TMMObserver);
begin
   if (FObservable <> nil) then
       FObservable.RemoveObserver(O);
end;

{-- TMMWave --------------------------------------------------------------}
procedure TMMWave.SetCutList(aValue: TMMCutList);
begin
   FCutList := aValue;
   InitRegionList;
end;

{-- TMMWave --------------------------------------------------------------}
procedure TMMWave.InitRegionList;
var
   Region: TMMCutRegion;
   i: integer;
   SPos,EPos,Start, Length: Longint;
begin
   FRegions.Clear;

   if (PWaveFormat = nil) then exit;

   SPos := RealSamplesToSamples(FStartPos);
   EPos := RealSamplesToSamples(FEndPos);

   Region.dwLoops := 0;

   if (FCutList <> nil) and (FCutList.Count > 0) then
   begin
      i := 0;
      while (i < FCutList.Count) and
            (FCutList[i].dwStartPos+FCutList[i].dwLength < SPos) do inc(i);

      if (i >= FCutList.Count) or (SPos < FCutList[i].dwStartPos) then
         Start := SPos
      else
         Start := Max(SPos, FCutList[i].dwStartPos+FCutList[i].dwLength);

      while i <= FCutList.Count do
      begin
         if (i < FCutList.Count) and (EPos > FCutList[i].dwStartPos) then
            Length := FCutList[i].dwStartPos-Start
         else
         begin
            if (i >= FCutList.Count) or (EPos < FCutList[i].dwStartPos) then
                Length := EPos-Start
            else
              Length := FCutList[i].dwStartPos-Start;
            i := FCutList.Count;
         end;

         if (Length > 0) then
         begin
            Region.dwStartPos      := Start;
            Region.dwLength        := Length;
            Region.dwStartPosBytes := SamplesToBytes(Start);
            Region.dwLengthBytes   := SamplesToBytes(Length);
            FRegions.AddRegion(Region);
         end;
         if (i < FCutList.Count) then
            Start := FCutList[i].dwStartPos+FCutList[i].dwLength;

         inc(i);
      end;

      if (FRegions.Count = 0) then
      begin
         Region.dwStartPos      := Start;
         Region.dwLength        := 0;
         Region.dwStartPosBytes := SamplesToBytes(Start);
         Region.dwLengthBytes   := 0;
         FRegions.AddRegion(Region);
      end;
   end
   else
   begin
      Region.dwStartPos      := SPos;
      Region.dwLength        := EPos-SPos;
      Region.dwStartPosBytes := SamplesToBytes(Region.dwStartPos);
      Region.dwLengthBytes   := SamplesToBytes(Region.dwLength);
      FRegions.AddRegion(Region);
   end;
end;

{-- TMMWave --------------------------------------------------------------}
procedure TMMWave.InitPlayFadeList(Playing: Boolean);
begin
end;

{-- TMMWave --------------------------------------------------------------}
procedure TMMWave.SetIgnoreFades(aValue: Boolean);
begin
   if (aValue <> FIgnoreFades) then
   begin
      if FOpen then
         raise EMMWaveError.Create('Change to property while file was open');
      FIgnoreFades := aValue;
   end;
end;

{-- TMMWave --------------------------------------------------------------}
procedure TMMWave.Progress(CurByte, NumBytes: Longint; Var Cancel: Boolean);
begin
   if assigned(FOnProgress) then
      FOnProgress(Self,CurByte, NumBytes, Cancel);
end;

{-- TMMWave --------------------------------------------------------------}
function TMMWave.SamplesToBytes(Samples: Longint): Longint;
begin
   Result := 0;
   if (PWaveFormat <> Nil) then
   begin
      Result := wioSamplesToBytes(PWaveFormat,Samples);
   end;
end;

{-- TMMWave --------------------------------------------------------------}
function TMMWave.BytesToSamples(Bytes: Longint): Longint;
begin
   Result := 0;
   if (PWaveFormat <> Nil) then
   begin
      Result := wioBytesToSamples(PWaveFormat,Bytes);
   end;
end;

{-- TMMWave --------------------------------------------------------------}
function TMMWave.RealSamplesToSamples(aValue: Longint): Longint;
begin
   Result := aValue;
end;

{-- TMMWave --------------------------------------------------------------}
function TMMWave.SamplesToRealSamples(aValue: Longint): Longint;
begin
   Result := aValue;
end;

{-- TMMWave --------------------------------------------------------------}
function TMMWave.SamplesToTimeFormat(Samples: Longint): Longint;
begin
   Result := 0;
   if (PWaveFormat <> Nil) then
   begin
      case FTimeFormat of
        tfMilliSecond: Result := wioSamplesToTime(PWaveFormat, Samples);
        tfByte       : Result := wioSamplesToBytes(PWaveFormat, Samples);
        tfSample     : Result := Samples;
      end;
   end;
end;

{-- TMMWave --------------------------------------------------------------}
function TMMWave.TimeFormatToSamples(aValue: Longint): Longint;
begin
   Result := 0;
   if (PWaveFormat <> Nil) then
   begin
      case FTimeFormat of
        tfMilliSecond: Result := wioTimeToSamples(PWaveFormat, aValue);
        tfByte       : Result := wioBytesToSamples(PWaveFormat, aValue);
        tfSample     : Result := aValue;
      end;
   end;
end;

{-- TMMWave --------------------------------------------------------------}
procedure TMMWave.FreeWave;
begin
   if (FFileName <> '') or (FPWaveIOCB <> nil) or
      ((FMemoryWave <> nil) and (FMemoryWave.Size > 0)) then
   begin
      ClearWave;
      Changed;
   end;
end;

{-- TMMWave --------------------------------------------------------------}
procedure TMMWave.ClearWave;
begin
   { if a Wave is actually Playing - stop it }
   StopSound;

   { if a Wave is open close it }
   CloseFile;

   { clear the filename }
   FFileName := '';

   { free the wave info }
   FreeWaveIOCB(FPWaveIOCB);

   FRegions.Clear;
   FStartPos := 0;
   FEndPos := 0;
   FPosition := 0;
   FBytesLeft := 0;
   FTotalBytes := 0;

   { clear a MemoryWave }
   if (FMemoryWave <> nil) then FMemoryWave.Clear;
end;

{-- TMMWave --------------------------------------------------------------}
function TMMWave.GetStreamWaveIOCB(Stream: TMemoryStream; Var lpwio: PWAVEIOCB): Word;
begin
   try
      Result := wioBuildFileInfoFromMem(lpwio,Stream.Memory,Stream.Size);
   except
      raise EMMWaveError.Create(LoadResStr(IDS_WFREADERROR));
   end;
end;

{-- TMMWave --------------------------------------------------------------}
procedure TMMWave.FreeWaveIOCB(Var lpwio: PWAVEIOCB);
begin
   if (lpwio <> Nil) then wioFreeFileInfo(lpwio);
end;

{-- TMMWave --------------------------------------------------------------}
procedure TMMWave.Changed;
begin
   if not FNoChange then
   begin
      FNeedChange := False;

      inherited Changed;

      { go trough the list and notify }
      FObservable.NotifyObservers(Self);
   end
   else FNeedChange := True;
end;

{-- TMMWave --------------------------------------------------------------}
procedure TMMWave.Assign(Source: TPersistent);
begin
   if (Source = Nil) or (Source is TMMWave) then
   begin
      if (Source <> Nil) then
      begin
         ClearWave;
         FileMustExist := TMMWave(Source).FileMustExist;

         {$IFDEF WIN32}
         {$IFDEF TRIAL}
         {$DEFINE _HACK1}
         {$I MMHACK.INC}
         {$ENDIF}
         {$ENDIF}

         FNoChange := True;
         try
            if (FMemoryWave <> nil) then
            begin
               if (TMMWave(Source).FMemoryWave = nil) then
               begin
                  if TMMWave(Source).FileName <> '' then
                     FileName := TMMWave(Source).FileName
                  else
                  begin
                     Changed;
                  end;
               end
               else if not TMMWave(Source).Empty then
                    LoadFromStream(TMMWave(Source).FMemoryWave);
            end
            else
            begin
               if (TMMWave(Source).FMemoryWave <> nil) then
                   inherited Assign(Source);

               if TMMWave(Source).FileName <> '' then
                  FileName := TMMWave(Source).FileName
               else if TMMWave(Source).PWaveFormat <> nil then
                  PWaveFormat := TMMWave(Source).PWaveFormat
               else
               begin
                  Changed;
               end;
            end;

            TimeFormat := TMMWave(Source).TimeFormat;
            FStartPos := TMMWave(Source).FStartPos;
            FEndPos := TMMWave(Source).FEndPos;
            FPosition := TMMWave(Source).FPosition;
            IOBufferSize := TMMWave(Source).IOBufferSize;
            CutList := TMMWave(Source).CutList;

         finally
            FNoChange := False;
            if FNeedChange then Changed;
         end;
      end
      else
      begin
         FreeWave;
         CutList := nil;
      end;
   end
   else inherited Assign(Source);
end;

{-- TMMWave --------------------------------------------------------------}
procedure TMMWave.LoadFromStream(Stream: TStream);
var
  {$IFDEF WIN32}
//  ms: TMemoryStatus;
  {$ENDIF}
  OldCursor: TCursor;
  WaveStream: TMemoryStream;
  lpwio: PWAVEIOCB;

begin
    lpwio := Nil;
    if (FMemoryWave <> nil) then
    begin
       WaveStream := TMemoryStream.Create;
       try
          OldCursor := Screen.Cursor;
          if (Stream.Size > 500000) then Screen.Cursor := crHourGlass;
          try
           (*  {$IFDEF WIN32}
             ms.dwLength:=SizeOf(TMemoryStatus);
             GlobalMemoryStatus(MS);
             if (ms.dwAvailPhys < Stream.Size) then
             {$ELSE}
             if (GetFreeSpace(0) < Stream.Size) then
             {$ENDIF}
                OutOfMemoryError;
             *)

             WaveStream.SetSize(Stream.Size);
             Stream.Position := 0;
             Stream.ReadBuffer(WaveStream.Memory^, Stream.Size);
             if GetStreamWaveIOCB(WaveStream, lpwio) <> 0 then
                raise EMMWaveError.Create(LoadResStr(IDS_WFREADERROR));

             ClearWave;
             FMemoryWave.Free;
             FMemoryWave:= WaveStream;
             FPWaveIOCB := lpwIO;
             FStartPos  := lpwIO^.dwFirstSample;
             FEndPos    := lpwIO^.dwLastSample;
             FBytesLeft := lpwIO^.dwBytesLeft;
             FPosition   := 0;
             InitRegionList;
             Changed;

          finally
             Screen.Cursor := OldCursor;
          end;

       except
          FreeWaveIOCB(lpwio);
          WaveStream.Free;
          raise;
       end;
    end;
end;

{-- TMMWave --------------------------------------------------------------}
procedure TMMWave.SaveToStream(Stream: TStream);
begin
   if (FMemoryWave <> nil) and (FMemoryWave.Size > 0) then
   begin
      Screen.Cursor := crHourGlass;
      try
         Stream.WriteBuffer(FMemoryWave.Memory^, FMemoryWave.Size);
      finally
         Screen.Cursor := crDefault;
      end;
   end;
end;

{-- TMMWave --------------------------------------------------------------}
procedure TMMWave.ReadData(Stream: TStream);
begin
   LoadFromStream(Stream);
end;

{-- TMMWave --------------------------------------------------------------}
procedure TMMWave.WriteData(Stream: TStream);
begin
   SaveToStream(Stream);
end;

{-- TMMWave --------------------------------------------------------------}
procedure TMMWave.DefineProperties(Filer: TFiler);
begin
   Filer.DefineBinaryProperty('Data', ReadData, WriteData, (FMemoryWave <> nil) and not Empty);
end;

{-- TMMWave --------------------------------------------------------------}
function TMMWave.IsMemWave: Boolean;
begin
   Result := (FMemoryWave <> nil);
end;

{-- TMMWave --------------------------------------------------------------}
function TMMWave.GetPWaveData: Pointer;
begin
   Result := nil;
   if (FMemoryWave <> nil) then
   begin
      if (FMemoryWave.Memory <> nil) and (FPWaveIOCB <> nil) then
          Result := (PChar(FMemoryWave.Memory) + FPWaveIOCB^.dwDataOffset);
   end
   else raise EMMWaveError.Create(LoadResStr(IDS_NOMEMWAVE));
end;

{-- TMMWave --------------------------------------------------------------}
function TMMWave.GetEmpty: Boolean;
begin
   Result := DataSize = 0;
end;

{-- TMMWave --------------------------------------------------------------}
function TMMWave.GetPWaveFormat: PWaveFormatEx;
begin
     Result := Nil;
     if (FPWAVEIOCB <> Nil) then
     begin
        Result := @FPWAVEIOCB^.wfx;
     end;
end;

{-- TMMWave --------------------------------------------------------------}
procedure TMMWave.SetPWaveFormat(lpwfx: PWaveFormatEx);
var
   lpWaveIO: PWaveIOCB;

begin
   if (lpwfx <> Nil) then
   begin
      if wioCreateFileInfo(lpWaveIO, lpwfx) = 0 then
      try
         PWaveIOInfo := lpWaveIO;
      except
         FreeWaveIOCB(lpWaveIO);
         raise;
      end;
   end;
end;

{-- TMMWave --------------------------------------------------------------}
procedure TMMWave.SetPWaveIOCB(lpWaveIO: PWaveIOCB);
begin
   if (FMemoryWave <> nil) then
      raise EMMWaveError.Create(LoadResStr(IDS_WFMEMFILEERROR));

   if (lpWaveIO <> FPWaveIOCB) then
   begin
      ClearWave;

      FPWaveIOCB := lpWaveIO;
      FStartPos  := lpWaveIO^.dwFirstSample;
      FEndPos    := lpWaveIO^.dwLastSample;
      FBytesLeft := lpWaveIO^.dwBytesLeft;
      FPosition  := lpWaveIO^.dwPosition;
      if (lpWaveIO^.dwFlags = RAW_FILE) then FFileName := StrPas(lpWaveIO^.lpFilePath);
      InitRegionList;

      Changed;
   end;
end;

{-- TMMWave --------------------------------------------------------------}
function TMMWave.GetInfoChunk(fcc: String): String;
var
   pi: PInfoData;
   aBuf: array[0..4] of Char;
   lpStr: PChar;

begin
   Result := '';
   if (FPWAVEIOCB <> Nil) then
   with FPWaveIOCB^ do
   begin
      { first search the Chunk to modify }
      pi := RiffFindPIINFO(lpInfo, mmioStringToFOURCC(StrPCopy(aBuf,fcc),0));
      if (pi = nil) then
         raise EMMWaveError.CreateFmt(LoadResStr(IDS_WFCHUNKNOTFOUND),[fcc]);

      if (pi^.lpText <> Nil) then
         { Modified text }
         lpstr := pi^.lpText
      else if (pi^.dwINFOOffset <> 0) then
         { default text }
         lpstr := (lpInfo^.lpChunk+pI^.dwINFOOffset)
      else
         { no text }
         lpstr := Nil;

      if (lpstr <> Nil) then Result := StrPas(lpStr);
   end;
end;

{-- TMMWave --------------------------------------------------------------}
procedure TMMWave.SetInfoChunk(fcc, Text: String);
var
   pi: PInfoData;
   aBuf: array[0..4] of Char;
   aStr: PChar;

begin
   if (FPWAVEIOCB <> Nil) then
   with FPWaveIOCB^ do
   begin
      { first search the Chunk to modify }
      pi := RiffFindPIINFO(lpInfo, mmioStringToFOURCC(StrPCopy(aBuf,fcc),0));
      if (pi = nil) then
         raise EMMWaveError.CreateFmt(LoadResStr(IDS_WFCHUNKNOTFOUND),[fcc]);

      { the new text MUST allocated with GlobalAlloc }
      aStr := GlobalAllocMem(System.Length(Text)+1);

      { now set the text to the chunk }
      {$IFDEF WIN32}
      RiffModifyINFO(lpInfo, pi, CHUNK_MODIFIED, 0, StrCopy(aStr,PChar(Text)));
      {$ELSE}
      RiffModifyINFO(lpInfo, pi, CHUNK_MODIFIED, 0, StrPCopy(aStr,Text));
      {$ENDIF}
   end;
end;

{-- TMMWave --------------------------------------------------------------}
procedure TMMWave.SetDispChunk(Text: String; aBitmap: TBitmap);
var
   pd    : PDISP;
   lpDIB : PDIB;
   lpText: PChar;

begin
   if (FPWAVEIOCB <> Nil) then
   with FPWaveIOCB^ do
   begin
      lpDIB := nil;
      
      if (aBitmap <> nil) then
      begin
         pd := lpDisp^.pHead;
         while pd <> nil do
         begin
            if (pd^.cfid = CF_DIB) then break;
                pd := pd^.pNext;
         end;

         if (pd <> nil) then
         begin
            RiffModifyDISP(lpDisp, pd, CHUNK_MODIFIED, PChar(lpDIB));
         end
         else
         begin
            pd := RiffCreateDISP(CHUNK_MODIFIED, CF_DIB, nil, PChar(lpDIB));
            RiffInsertDISP(lpDisp, pd);
         end;
      end;

      if (Text <> '') then
      begin
         pd := lpDisp^.pHead;
         while pd <> nil do
         begin
            if (pd^.cfid = CF_TEXT) then break;
            pd := pd^.pNext;
         end;

         lpText := GlobalAllocMem(System.Length(Text)+1);
         StrPCopy(lpText, Text);

         if (pd <> nil) then
         begin
            RiffModifyDISP(lpDisp, pd, CHUNK_MODIFIED, lpText);
         end
         else if (lpText^ <> #0) then
         begin
            pd := RiffCreateDISP(CHUNK_MODIFIED, CF_TEXT, nil, lpText);
            RiffInsertDISP(lpDisp,pd);
         end;
      end;
    end;
end;

{-- TMMWave --------------------------------------------------------------}
procedure TMMWave.SetFileMustExist(aValue: Boolean);
begin
   if (aValue <> FFileMustExist) and (FMemoryWave = nil) then
   begin
      FFileMustExist := aValue;
   end;
end;

{-- TMMWave --------------------------------------------------------------}
procedure TMMWave.SetBits(aValue: Word);
begin;
   { Dummy }
end;

{-- TMMWave --------------------------------------------------------------}
function TMMWave.GetBits: Word;
begin
   Result := 0;
   if (PWaveFormat <> Nil) then
   begin
      Result := PWaveFormat^.wBitsPerSample;
   end;
end;

{-- TMMWave --------------------------------------------------------------}
procedure TMMWave.SetMode(aValue: TMMMode);
begin;
   { Dummy }
end;

{-- TMMWave --------------------------------------------------------------}
function TMMWave.GetMode: TMMMode;
begin
   Result := mMono;
   if (PWaveFormat <> Nil) then
   begin
      if PWaveFormat^.nChannels = 2 then Result := mStereo;
   end;
   {$IFDEF WIN32}
   {$IFDEF TRIAL}
   {$DEFINE _HACK2}
   {$I MMHACK.INC}
   {$ENDIF}
   {$ENDIF}
end;

{-- TMMWave --------------------------------------------------------------}
procedure TMMWave.SetFormatTag(aValue: Word);
begin;
   { Dummy }
end;

{-- TMMWave --------------------------------------------------------------}
function TMMWave.GetFormatTag: Word;
begin
   Result := 0;
   if (PWaveFormat <> Nil) then
   begin
      Result := PWaveFormat^.wFormatTag;
   end;
end;

{-- TMMWave --------------------------------------------------------------}
procedure TMMWave.SetFormatString(aValue: String);
begin;
   { Dummy }
end;

{-- TMMWave --------------------------------------------------------------}
function TMMWave.GetFormatString: String;
begin
   Result := LoadResStr(IDS_WAVEUNKNOWN);
   if (PWaveFormat <> Nil) then
   begin
      wioGetFormatName(PWaveFormat, Result);
   end;
end;

{-- TMMWave --------------------------------------------------------------}
procedure TMMWave.SetDummy(aValue: Longint);
begin;
end;

{-- TMMWave --------------------------------------------------------------}
function TMMWave.GetSampleRate: Longint;
begin
   Result := 11025;
   if (PWaveFormat <> Nil) then
   begin
      Result := PWaveFormat^.nSamplesPerSec;
   end;
end;

{-- TMMWave --------------------------------------------------------------}
function TMMWave.GetFileSize: LongInt;
begin
   Result := 0;
   if (FPWAVEIOCB <> Nil) then
   begin
      Result := FPWAVEIOCB^.dwFileSize;
   end;
end;

{-- TMMWave --------------------------------------------------------------}
function TMMWave.GetDataSize: LongInt;
begin
   Result := 0;
   if (FPWAVEIOCB <> Nil) then
   begin
      Result := SamplesToTimeFormat(FPWAVEIOCB^.dwDataSamples);
   end;
end;

{-- TMMWave --------------------------------------------------------------}
function TMMWave.GetDataOffset: LongInt;
begin
   if (FPWAVEIOCB <> Nil) then
      Result := FPWAVEIOCB^.dwDataOffset
   else
      Result := 0;
end;

{-- TMMWave --------------------------------------------------------------}
procedure TMMWave.SetFileName(aValue: TFileName);
var
   Stream: TFileStream;
   aBuf  : PChar;
   lpwio : PWAVEIOCB;

begin
   aValue := ExpandUNCFileName(aValue);
   aBuf := StrAlloc(System.Length(aValue)+1);
   try
      StrPCopy(aBuf, aValue);
      if (FMemoryWave <> nil) then
      begin
         if (aValue <> '') then
         try
            Stream := TFileStream.Create(aValue, fmOpenRead or fmShareDenyNone);
            try
               LoadFromStream(Stream);
            finally
               Stream.Free;
            end;

         except
            on EMMWaveError do
            begin
               if wioFileExists(aBuf) and not wioIsWaveFile(FileName, RIFF_FILE) then
                  raise EMMWaveError.Create(LoadResStr(IDS_WFINVALIDFILE))
               else
                  raise EMMWaveError.Create(LoadResStr(IDS_WFREADERROR))
            end
            else raise;
         end;
      end
      else
      begin
         if (aValue <> FFileName) or (MMUtils.GetFileSize(aValue) <> FileSize) then
         begin
            if (aValue = '') then
            begin
               FreeWave;
            end
            else
            begin
               if wioFileExists(aBuf) and
                  (wioReadFileInfo(lpwio, aBuf,mmioFOURCC('W', 'A', 'V', 'E'),RIFF_FILE) = 0) then
               begin
                  ClearWave;
                  FPWaveIOCB := lpwio;
                  FStartPos  := lpwio^.dwFirstSample;
                  FEndPos    := lpwio^.dwLastSample;
                  FPosition  := lpwio^.dwPosition;
                  FBytesLeft := lpwio^.dwBytesLeft;
                  FFileName  := aValue;
                  InitRegionList;
                  Changed;
               end
               else
               begin
                  if not wioFileExists(aBuf) and not FFileMustExist then
                  begin
                     ClearWave;
                     FFileName := aValue;
                     Changed;
                  end
                  else if wioFileExists(aBuf) and not wioIsWaveFile(FileName, RIFF_FILE) then
                     raise EMMWaveError.Create(LoadResStr(IDS_WFINVALIDFILE))
                  else
                     raise EMMWaveError.Create(LoadResStr(IDS_WFREADERROR))
               end;
            end;
         end;
      end;

   finally
      StrDispose(aBuf);
   end;

   {$IFDEF WIN32}
   {$IFDEF TRIAL}
   {$DEFINE _HACK2}
   {$I MMHACK.INC}
   {$ENDIF}
   {$ENDIF}
end;

{-- TMMWave --------------------------------------------------------------}
procedure TMMWave.LoadFromFile(const Filename: TFileName);
begin
   SetFileName(FileName);
end;

{-- TMMWave --------------------------------------------------------------}
procedure TMMWave.ImportFromRaw(const FileName: TFileName; BitLength,
                                Channels, SampleRate: Cardinal);
Label ERROR_IMPORT;
Var
   FHandle: THandle;
   aResult: Boolean;
   Cancel: Boolean;
   DestFile: PChar;
   lpwioDst: PWAVEIOCB;
   wfx: TWaveFormatEx;
   BufSize: Longint;
   pBuf: PChar;
   CurByte, NumBytes, NumRead: DWORD;

begin
   aResult := False;
   Cancel := False;

   if (FileName = '') or
      ((BitLength <> 8) and (BitLength <> 16)) or
      ((Channels < 1) and (Channels > 2)) then
      raise EMMWaveError.Create(LoadResStr(IDS_WFINVALIDPARAMS));

   pcmBuildWaveHeader(@wfx, BitLength, Channels, SampleRate);

   pBuf := nil;
   lpwioDst := nil;
   DestFile := StrAlloc(MAX_PATH+1);

   { open the source file }
   FHandle := FileOpen(FileName, fmOpenRead or fmShareDenyNone);
   if (Longint(FHandle) < 0) then
      goto ERROR_IMPORT;

   { set the bytes we have to convert }
   NumBytes := MMUtils.GetFileSize(FileName);
   if (NumBytes <= 0) then
      goto ERROR_IMPORT;

   { create the dest. WAVEIOINFO }
   if wioCreateFileInfo(lpwioDst, @wfx) <> 0 then
      goto ERROR_IMPORT;

   { first create a file name for the destination file }
   StrPCopy(DestFile, ChangeFileExt(ExpandUNCFileName(FileName),'.WAV'));

   { write the new Header to disc }
   if wioWriteFileInfo(lpwioDst, DestFile) <> 0 then
      goto ERROR_IMPORT;

   { compute source bytes to read (round down to nearest }
   { block for one second of data)                       }
   with wfx do
   BufSize := nAvgBytesPerSec-(nAvgBytesPerSec mod nBlockAlign);

   { allocate the buffer for reading/converting data }
   pBuf := GlobalAllocMem(BufSize);
   if (pBuf = Nil) then goto ERROR_IMPORT;

   CurByte := 0;
   while CurByte < NumBytes do
   begin
      { read the data to convert }
      NumRead := min(BufSize, NumBytes - CurByte);
      NumRead := FileRead(FHandle, pBuf^, NumRead);
      if (NumRead <= 0) then break;

      inc(CurByte, NumRead);

      { have we space on the drive ? }
      if not GetDiskFree(DestFile,NumRead+DWORD(IOBufferSize)+10240) then
         goto ERROR_IMPORT;

      { write the data out as we go... }
      if wioWaveWriteData(lpwioDst, pBuf, NumRead) <> NumRead then
         goto ERROR_IMPORT;

      { let the user have some time }
      Application.ProcessMessages;
      Progress(CurByte, NumBytes, Cancel);
      if Cancel then goto ERROR_IMPORT;
   end;

   { close new file }
   wioWaveClose(lpwioDst);

   { set the FileName }
   Self.FileName := StrPas(DestFile);

   aResult := True;

ERROR_IMPORT:

   FileClose(FHandle);
   wioWaveClose(lpwioDst);
   wioFreeFileInfo(lpwioDst);
   GlobalFreeMem(Pointer(pBuf));
   StrDispose(DestFile);
   if not aResult then
      if not Cancel then
         raise EMMWaveError.Create(LoadResStr(IDS_WFIMPORTERROR))
      else
         raise EMMWaveError.Create(LoadResStr(IDS_WFIMPORTABORTED));
end;

{-- TMMWave --------------------------------------------------------------}
Procedure TMMWave.SetIOBufSize(aValue: Longint);
begin
   if (aValue <> FIOBufSize) then
   begin
      FIOBufSize := Max(aValue,8192);

      if (FPWAVEIOCB <> Nil) then
         if FPWAVEIOCB^.hmmio <> 0 then
            if wioSetIOBufferSize(FPWAVEIOCB,FIOBufSize) <> 0 then
               raise EMMWaveError.Create(LoadResStr(IDS_WFIOBUFERROR));
   end;
end;

{-- TMMWave --------------------------------------------------------------}
Procedure TMMWave.OpenFile;
begin
   if (FPWAVEIOCB <> Nil) then
   begin
      if wioWaveOpen(FPWAVEIOCB) <> 0 then
         raise EMMWaveError.Create(LoadResStr(IDS_WFOPENERROR));

      if wioSetIOBufferSize(FPWAVEIOCB,FIOBufSize) <> 0 then
         raise EMMWaveError.Create(LoadResStr(IDS_WFIOBUFERROR));

      { build the region list }
      InitRegionList;

      { build the fade list }
      InitPlayFadeList(False);

      FOpen := True;

      { update the position }
      Position := GetPosition;
   end;
end;

{-- TMMWave --------------------------------------------------------------}
procedure TMMWave.CloseFile;
begin
   if (FPWAVEIOCB <> Nil) then wioWaveClose(FPWAVEIOCB);
   FOpen := False;
   FPosition := 0;
   FBytesLeft := 0;
end;

{-- TMMWave --------------------------------------------------------------}
procedure TMMWave.ResetFile;
begin
end;

{-- TMMWave --------------------------------------------------------------}
function TMMWave.GetBytesLeft: LongInt;
begin
   Result := FBytesLeft;
end;

{$IFDEF BCB}
{-- TMMWave --------------------------------------------------------------}
procedure TMMWave.CreateFileC(const FileName: TFileName; pwfx: PWaveFormatEx);
begin
   { bug fix for C++ Builder }
   CreateFile(FileName,pwfx);
end;
{$ENDIF}

{-- TMMWave --------------------------------------------------------------}
{ TODO: Exceptions und bessere Fehlermeldungen, FreeSpace testen !!!!     }
procedure TMMWave.CreateFile(const FileName: TFileName; pwfx: PWaveFormatEx);
Label ERROR_CREATE;
Var
   aResult : Boolean;
   DestFile: PChar;
   lpwioDst: PWaveIOCB;

begin
   aResult := False;

   if (FMemoryWave <> nil) then
      raise EMMWaveError.Create(LoadResStr(IDS_WFMEMFILEERROR));

   if (pwfx = Nil) or (FileName = '') then exit;

   DestFile := StrAlloc(MAX_PATH+1);
   StrPCopy(DestFile, ExpandUNCFileName(FileName));

   if not wioGetFullPathName(DestFile) then
      goto ERROR_CREATE;

   { delete the real destination file (if exits) }
   if wioFileExists(DestFile) then wioFileDelete(DestFile);

   { create the header for the new file }
   if wioCreateFileInfo(lpwioDst, pwfx) <> 0 then
      goto ERROR_CREATE;

   { write the new Header to disc }
   if wioWriteFileInfo(lpwioDst, DestFile) <> 0 then
      goto ERROR_CREATE;

   { set the structure }
   PWaveIOInfo := lpwioDst;

   if (FMemoryWave = nil) then
      { set the FileName }
      FFileName := StrPas(DestFile);

   if wioSetIOBufferSize(FPWAVEIOCB,FIOBufSize) <> 0 then
      raise EMMWaveError.Create(LoadResStr(IDS_WFIOBUFERROR));

   aResult := True;

ERROR_CREATE:

   StrDispose(DestFile);
   if not aResult then
   begin
      wioWaveClose(lpwioDst);
      wioFreeFileInfo(lpwioDst);
      raise EMMWaveError.Create(LoadResStr(IDS_WFCREATEERROR));
   end;
end;

{-- TMMWave --------------------------------------------------------------}
procedure TMMWave.SaveToFile(const Filename: TFileName);
Label ERROR_SAVE;
Var
   Result : Boolean;
   Cancel: Boolean;
   TmpFile, DestFile: PChar;
   lpwioDst: PWAVEIOCB;
   pData: PChar;
   BufSize, CurByte, NumBytes, NumRead: DWORD;

begin
   Result := False;
   Cancel := False;
   if (FPWAVEIOCB = Nil) or (FileName = '') then
      raise EMMWaveError.Create(LoadResStr(IDS_WFINVALIDPARAMS));

   pData := nil;
   lpwioDst := nil;
   TmpFile := StrAlloc(MAX_PATH+1);
   DestFile := StrAlloc(MAX_PATH+1);

   { open the source file and set position to 0 }
   Position := 0;
   OpenFile;

   { how many bytes we have to save }
   NumBytes := BytesLeft;

   { create the dest. WAVEIOINFO }
   if wioCreateFileInfo(lpwioDst, PWaveFormat) <> 0 then
      goto ERROR_SAVE;

   { copy all known chunks to the destination }
   if wioCopyFileInfo(lpwioDst, FPWaveIOCB) <> 0 then
      goto ERROR_SAVE;

   {$IFDEF WIN32}
   {$IFDEF TRIAL}
   {$DEFINE _HACK3}
   {$I MMHACK.INC}
   {$ENDIF}
   {$ENDIF}

   { first create a temporary file for the destination file }
   StrPCopy(TmpFile, ExpandUNCFileName(FileName));
   if Not wioFileCreateTemp(TmpFile) then
      goto ERROR_SAVE;

   { write the new Header to disc }
   if wioWriteFileInfo(lpwioDst, TmpFile) <> 0 then
      goto ERROR_SAVE;

   { compute source bytes to read (round down to nearest }
   { block for one second of data)                       }
   with PWaveFormat^ do
   BufSize := nAvgBytesPerSec-(nAvgBytesPerSec mod nBlockAlign);

   { allocate the data buffer for reading/writing data }
   pData := GlobalAllocMem(BufSize);
   if (pData = Nil) then goto ERROR_SAVE;

   CurByte := 0;
   while CurByte < NumBytes do
   begin
      { read the data }
      NumRead := min(BufSize, NumBytes - CurByte);
      NumRead := ReadDataBytes(pData, NumRead);
      if (NumRead <= 0) then break;

      inc(CurByte, NumRead);

      { have we space on the drive ? }
      if not GetDiskFree(TmpFile, NumRead+DWORD(IOBufferSize)+10240) then
         goto ERROR_SAVE;

      { write the data out as we go... }
      if wioWaveWriteData(lpwioDst, pData, NumRead) <> NumRead then
         goto ERROR_SAVE;

      { let the user have some time }
      Application.ProcessMessages;
      Progress(CurByte, NumBytes, Cancel);
      if Cancel then goto ERROR_SAVE;
   end;

   { close source and temp file }
   CloseFile;
   wioWaveClose(lpwioDst);

   StrPCopy(DestFile, ExpandUNCFileName(FileName));

   { delete the real destination file (if exits) }
   if wioFileExists(DestFile) then wioFileDelete(DestFile);

   { rename the temp file to the destination file }
   if mmioRename(TmpFile, DestFile, Nil, 0) <> 0 then
      goto ERROR_SAVE;

   Result := True;

ERROR_SAVE:

   GlobalFreeMem(Pointer(pData));
   CloseFile;
   wioWaveClose(lpwioDst);
   wioFreeFileInfo(lpwioDst);
   { make sure we delete the temp file }
   if wioFileExists(TmpFile) then wioFileDelete(TmpFile);
   StrDispose(TmpFile);
   StrDispose(DestFile);
   if not Result then
      if not Cancel then
         raise EMMWaveError.Create(LoadResStr(IDS_WFSAVEERROR))
      else
         raise EMMWaveError.Create(LoadResStr(IDS_WFSAVEABORTED))
end;

{-- TMMWave --------------------------------------------------------------}
{ TODO: Exceptions und bessere Fehlermeldungen, FreeSpace testen !!!!     }
procedure TMMWave.ConvertFile(const FileName: TFileName; pwfxDst: PWaveFormatEx);
Label ERROR_CONVERT;
Var
   aResult: Boolean;
   Cancel: Boolean;
   TmpFile, DestFile: PChar;
   lpwioDst: PWAVEIOCB;
   pwfDst: PPCMWaveFormat;
   SrcBufSize, DstBufSize: Longint;
   pSrc, pDst: PChar;
   CurByte, NumBytes, NumRead: DWORD;

begin
   aResult := False;
   Cancel := False;

   if (FPWAVEIOCB = Nil) or (pwfxDst = Nil) or (FileName = '') then
      raise EMMWaveError.Create(LoadResStr(IDS_WFINVALIDPARAMS));

   pwfDst := PPCMWaveFormat(pwfxDst);

   if Not pcmIsValidFormat(PWaveFormatEx(PWaveFormat)) or
      Not pcmIsValidFormat(PWaveFormatEx(pwfDst)) then
      raise EMMWaveError.Create(LoadResStr(IDS_WFCONVERTINVALID));

   pSrc := nil;
   pDst := nil;
   lpwioDst := nil;
   TmpFile := StrAlloc(MAX_PATH+1);
   DestFile := StrAlloc(MAX_PATH+1);

   { open the source file and set position to 0 }
   Position := 0;
   OpenFile;

   { set the bytes we have to convert }
   NumBytes := BytesLeft;

   { create the dest. WAVEIOINFO }
   if wioCreateFileInfo(lpwioDst, PWaveFormatEx(pwfDst)) <> 0 then
      goto ERROR_CONVERT;

   { copy all known chunks to the destination }
   if wioCopyFileInfo(lpwioDst, FPWaveIOCB) <> 0 then
      goto ERROR_CONVERT;

   { first create a temporary file for the destination file }
   StrPCopy(TmpFile, ExpandUNCFileName(FileName));
   if Not wioFileCreateTemp(TmpFile) then
      goto ERROR_CONVERT;

   { write the new Header to disc }
   if wioWriteFileInfo(lpwioDst, TmpFile) <> 0 then
      goto ERROR_CONVERT;

{$IFDEF WIN32}
   { compute source bytes to read (round down to nearest }
   { block for one second of data)                       }
   with PWaveFormat^ do
   SrcBufSize := nAvgBytesPerSec-(nAvgBytesPerSec mod nBlockAlign);
{$ELSE}
   { make sure the DstBufSize can not exceed 64 K ! }
   SrcBufSize := Min($FF0, NumBytes * 4 div 4);
{$ENDIF}
   DstBufSize := pcmConvertSizeOutputData(pwfDst, PPCMWaveFormat(PWaveFormat), SrcBufSize);

   { allocate the src and dst buffers for reading/converting data }
   pSrc := GlobalAllocMem(SrcBufSize);
   if (pSrc = Nil) then goto ERROR_CONVERT;
   pDst := GlobalAllocMem(DstBufSize);
   if (pDst = Nil) then goto ERROR_CONVERT;

   CurByte := 0;
   while CurByte < NumBytes do
   begin
      { read the data to convert }
      NumRead := min(SrcBufSize, NumBytes - CurByte);
      NumRead := ReadDataBytes(pSrc, NumRead);
      if (NumRead <= 0) then break;

      inc(CurByte, NumRead);

      { convert data }
      NumRead := pcmConvert(pwfDst, pDst, PPCMWaveFormat(PWaveFormat), pSrc, NumRead);
      if (NumRead <= 0) then break;

      { have we space on the drive ? }
      if not GetDiskFree(TmpFile, NumRead+DWORD(IOBufferSize)+10240) then
         goto ERROR_CONVERT;

      { write the data out as we go... }
      if wioWaveWriteData(lpwioDst, pDst, NumRead) <> NumRead then
         goto ERROR_CONVERT;

      { let the user have some time }
      Application.ProcessMessages;
      Progress(CurByte, NumBytes, Cancel);
      if Cancel then goto ERROR_CONVERT;
   end;

   { close source and temp file }
   CloseFile;
   wioWaveClose(lpwioDst);

   StrPCopy(DestFile, ExpandUNCFileName(FileName));

   { delete the real destination file (if exits) }
   if wioFileExists(DestFile) then wioFileDelete(DestFile);

   { rename the temp file to the destination file }
   if mmioRename(TmpFile, DestFile, Nil, 0) <> 0 then
      goto ERROR_CONVERT;

   aResult := True;

ERROR_CONVERT:

   CloseFile;
   wioWaveClose(lpwioDst);
   wioFreeFileInfo(lpwioDst);
   GlobalFreeMem(Pointer(pSrc));
   GlobalFreeMem(Pointer(pDst));
   { make sure we delete the temp file }
   if wioFileExists(TmpFile) then wioFileDelete(TmpFile);
   StrDispose(TmpFile);
   StrDispose(DestFile);
   if not aResult then
      if not Cancel then
         raise EMMWaveError.Create(LoadResStr(IDS_WFCONVERTERROR))
      else
         raise EMMWaveError.Create(LoadResStr(IDS_WFCONVERTABORTED));
end;

{-- TMMWave --------------------------------------------------------------}
procedure TMMWave.SetTimeFormat(aValue: TMMTimeFormats);
begin
   if (aValue <> FTimeFormat) then
   begin
      FTimeFormat := aValue;
      InitRegionList;
   end;
end;

{-- TMMWave --------------------------------------------------------------}
procedure TMMWave.SetStartPos(aPosition: Longint);
begin
   if (FPWAVEIOCB <> Nil) then
   begin
      FStartPos := MinMax(TimeFormatToSamples(aPosition),0,FEndPos);
      InitRegionList;
   end;
end;

{-- TMMWave --------------------------------------------------------------}
function TMMWave.GetStartPos: Longint;
begin
   if (FPWAVEIOCB <> Nil) then
       Result := SamplesToTimeFormat(FStartPos)
   else
       Result := -1;
end;

{-- TMMWave --------------------------------------------------------------}
procedure TMMWave.SetEndPos(aPosition: Longint);
begin
   if (FPWAVEIOCB <> Nil) then
   with FPWAVEIOCB^ do
   begin
      FEndPos := MinMax(TimeFormatToSamples(aPosition),FStartPos,dwDataSamples);
      InitRegionList;
   end;
end;

{-- TMMWave --------------------------------------------------------------}
function TMMWave.GetEndPos: Longint;
begin
   if (FPWAVEIOCB <> Nil) then
      Result := SamplesToTimeFormat(FEndPos)
   else
      Result := -1;
end;

{-- TMMWave --------------------------------------------------------------}
procedure TMMWave.SetPosition(aPosition: Longint);
var
   SampleCount,aPos: Longint;
   i: integer;
begin
   if (FPWAVEIOCB <> Nil) then
   with FPWAVEIOCB^ do
   begin
      FPosition := TimeFormatToSamples(aPosition);
      if FOpen then
      begin
         aPos := MinMax(RealSamplesToSamples(FPosition),0,LengthSamples);

         { set the bytes to play }
         FTotalBytes:= LengthBytes;
         FBytesLeft := FTotalBytes - SamplesToBytes(aPos);
         FCurRegion := -1;
         FRegionLeft:= -1;

         InitPlayFadeList(True); { reset fade params }

         i := 0;
         SampleCount := 0;
         while (i < FRegions.Count) do
         begin
            inc(SampleCount,FRegions[i].dwLength);
            if (SampleCount >= aPos) then
            begin
               aPosition := FRegions[i].dwStartPos + (FRegions[i].dwLength-(SampleCount-aPos));
               if wioWaveSetPosition(FPWAVEIOCB, SamplesToRealSamples(aPosition)) <> 0 then
                  if wioWaveSetPosition(FPWAVEIOCB, SamplesToRealSamples(aPosition)) <> 0 then
                     raise EMMWaveError.Create(LoadResStr(IDS_WFSEEKERROR));

               FRegionLeft := SamplesToBytes(SampleCount-aPos);
               FCurRegion := i;
               exit;
            end;
            inc(i);
         end;
         raise EMMWaveError.Create(LoadResStr(IDS_WFSEEKERROR));
      end;
   end;
end;

{-- TMMWave --------------------------------------------------------------}
function TMMWave.GetPosition: Longint;
begin
   Result := -1;
   if (FPWAVEIOCB <> Nil) then
   with FPWaveIOCB^ do
   begin
      Result := SamplesToTimeFormat(FPosition);
   end;
end;

{-- TMMWave --------------------------------------------------------------}
function TMMWave.GetLengthSamples: Longint;
var
   i: integer;
begin
   Result := 0;
   if (FPWAVEIOCB <> Nil) then
   begin
      if (FRegions.Count = 0) then
      begin
         Result := RealSamplesToSamples(FEndPos-FStartPos);
      end
      else
      begin
         Result := 0;
         for i := 0 to FRegions.Count-1 do inc(Result,FRegions[i].dwLength);
      end;
   end;
end;

{-- TMMWave --------------------------------------------------------------}
function TMMWave.GetLengthBytes: Longint;
begin
   Result := SamplesToBytes(LengthSamples);
end;

{-- TMMWave --------------------------------------------------------------}
function TMMWave.GetLength: Longint;
begin
   Result := SamplesToTimeFormat(LengthSamples);
end;

{-- TMMWave --------------------------------------------------------------}
function TMMWave.ReadInternal(Buffer: PChar; NumBytes: Longint): Longint;
begin
   Result := wioWaveReadData(FPWaveIOCB, Buffer, NumBytes);
end;

{-- TMMWave --------------------------------------------------------------}
function TMMWave.ReadDataBytes(Buffer: PChar; NumBytes: Longint): Longint;
var
   nBytes,nRead,Res: Longint;
begin
   Result := -1;
   if (FPWAVEIOCB <> Nil) and (FBytesLeft > 0) then
   begin
      nRead := 0;
      NumBytes := Min(NumBytes,FBytesLeft);
      while (NumBytes > 0) do
      begin
         if (FRegionLeft > 0) then
         begin
            nBytes := Min(NumBytes,FRegionLeft);
            Res := ReadInternal(Buffer+nRead, nBytes);
            if (Res <= 0) then break;
            dec(NumBytes,Res);
            inc(nRead, Res);
            dec(FRegionLeft, Res);
         end
         else if (FCurRegion < FRegions.Count-1) then
         begin
            inc(FCurRegion);
            FRegionLeft := FRegions[FCurRegion].dwLengthBytes;
            wioWaveSetPosition(FPWAVEIOCB, SamplesToRealSamples(FRegions[FCurRegion].dwStartPos));
         end
         else
         begin
            { should not happen, however, no more data to read }
            FBytesLeft := 0;
            break;
         end;
      end;
      Result := nRead;
      if (Result > 0) then
      begin
         if (FPlayFadeList <> nil) and (FPlayFadeList.Count > 1) and not FIgnoreFades then
         begin
            if (PWaveFormat.wFormatTag = WAVE_FORMAT_PCM) then
            begin
               pcmVolumeFade(PWaveFormat,Buffer, Result, FPlayFadeList);
            end;
         end;
         dec(FBytesLeft, Result);
         FPosition := SamplesToRealSamples(BytesToSamples(FTotalBytes - FBytesLeft));
      end
      else
      begin
         Result := 4;
         PLongint(Buffer)^ := 0;
         FBytesLeft := 0;
         FRegionLeft := 0;
         FPosition := Length;
      end;
   end;
end;

{-- TMMWave --------------------------------------------------------------}
function TMMWave.ReadDataSamples(Buffer: PChar; NumSamples: Longint): Longint;
var
   nBytes: Longint;
begin
   Result := -1;
   if (FPWAVEIOCB <> Nil) then
   begin
      nBytes := SamplesToBytes(NumSamples);
      nBytes := ReadDataBytes(Buffer,nBytes);
      if (nBytes > 0) then
          Result := BytesToSamples(nBytes);
   end;
end;

{-- TMMWave --------------------------------------------------------------}
function TMMWave.WriteDataBytes(Buffer: PChar; NumBytes: Longint): Longint;
begin
   Result := -1;

   if (FMemoryWave <> nil) then
      raise EMMWaveError.Create(LoadResStr(IDS_WFMEMFILEERROR));

   if (FPWAVEIOCB <> Nil) then
   with FPWAVEIOCB^ do
   begin
      Result := wioWaveWriteData(FPWaveIOCB, Buffer, NumBytes);
      FEndPos := dwLastSample;
      InitRegionList;
   end;
end;

{-- TMMWave --------------------------------------------------------------}
function TMMWave.WriteDataSamples(Buffer: PChar; NumSamples: Longint): Longint;
begin
   Result := -1;

   if (FMemoryWave <> nil) then
      raise EMMWaveError.Create(LoadResStr(IDS_WFMEMFILEERROR));

   if (FPWAVEIOCB <> Nil) then
   with FPWAVEIOCB^ do
   begin
      Result := wioWaveWriteSamples(FPWaveIOCB, Buffer, NumSamples);
      FEndPos := dwLastSample;
      InitRegionList;
   end;
end;

{-- TMMWave --------------------------------------------------------------}
function TMMWave.PlaySound(aValue: TMMPlayMode): Boolean;
Var
   aBuf: PChar;
   uFlags: Word;

begin
   Result := False;
   case aValue of
      pmSync : uFlags := SND_SYNC OR SND_NoDefault;
      pmASync: uFlags := SND_ASYNC OR SND_NoDefault;
      pmLoop : uFlags := SND_ASYNC OR SND_LOOP OR SND_NoDefault;
     else uFlags := 0;
   end;

   if (Not Empty) then
   begin
      if (FMemoryWave <> nil) then
      begin
         uFlags := uFlags OR SND_MEMORY;
         Result := SndPlaySound(FMemoryWave.Memory, uFlags)
      end
      else
      begin
         aBuf := StrAlloc(System.Length(FFileName)+1);
         try
            StrPCopy(aBuf, FFileName);
            Result := SndPlaySound(aBuf, uFlags);
         finally
            StrDispose(aBuf);
         end;
      end;
   end;
 end;

{-- TMMWave --------------------------------------------------------------}
Procedure TMMWave.StopSound;
Var
   uFlags: Word;

begin
   uFlags := 0;
   if (FMemoryWave <> nil) then uFlags := SND_MEMORY;
   SndPlaySound(nil, uFlags);
end;

{== TMMCustomWaveFile ====================================================}
constructor TMMCustomWaveFile.Create(aOwner: TComponent);
begin
   inherited Create(aOwner);

   FObserver := TMMObserver.Create;
   FObserver.OnNotify := WaveChanged;

   SetWaveEx(TMMWave.Create);

   FEnabled  := True;
   FOpen     := False;
   FStarted  := False;
   FSilence  := 128;
   FOverwrite:= True;

   ErrorCode := ComponentRegistered(InitCode, Self, ClassName);
   if (ErrorCode <> 0) then RegisterFailed(InitCode, Self , ClassName);
end;

{-- TMMCustomWaveFile ----------------------------------------------------}
Destructor TMMCustomWaveFile.Destroy;
begin
   Closed;

   FWave.OnChange := nil;

   SetWaveEx(nil);

   FObserver.Free;

   inherited Destroy;
end;

{-- TMMCustomWaveFile ----------------------------------------------------}
procedure TMMCustomWaveFile.DoOpen;
begin
   if assigned(FOnOpen) then FOnOpen(Self);
end;

{-- TMMCustomWaveFile ----------------------------------------------------}
procedure TMMCustomWaveFile.DoClose;
begin
   if assigned(FOnClose) then FOnClose(Self);
end;

{-- TMMCustomWaveFile ----------------------------------------------------}
procedure TMMCustomWaveFile.SetWave(aValue: TMMWave);
begin
   if (aValue <> FWave) then FWave.assign(aValue);
end;

{-- TMMCustomWaveFile ----------------------------------------------------}
procedure TMMCustomWaveFile.SetWaveEx(aValue: TMMWave);
begin
   if (aValue <> FWave) then
   begin
      if (FWave <> nil) then
      begin
         FWave.RemoveObserver(FObserver);
         FWave.Free;
      end;
      FWave := aValue;
      if (FWave <> nil) then FWave.AddObserver(FObserver);
   end;
end;

{-- TMMCustomWaveFile ----------------------------------------------------}
procedure TMMCustomWaveFile.LoadFromFile(const Filename: string);
begin
   FWave.LoadFromFile(FileName);
end;

{-- TMMCustomWaveFile ----------------------------------------------------}
procedure TMMCustomWaveFile.SaveToFile(const Filename: string);
begin
   FWave.SaveToFile(FileName);
end;

{-- TMMCustomWaveFile ----------------------------------------------------}
function TMMCustomWaveFile.PlaySound(aValue: TMMPlayMode): Boolean;
begin
   Result := FWave.PlaySound(aValue);
end;

{-- TMMCustomWaveFile ----------------------------------------------------}
procedure TMMCustomWaveFile.StopSound;
begin
   FWave.StopSound;
end;

{-- TMMCustomWaveFile ----------------------------------------------------}
procedure TMMCustomWaveFile.DoChanged;
begin
   if assigned(FOnChange) then FOnChange(Self);
   try
      { when we would create a new file we use the previous wave format }
      if not FWave.FileMustExist and (FWave.PWaveFormat = nil) then exit;

      { Set the new pWaveFormat }
      PWaveFormat := FWave.PWaveFormat;

   finally
      if assigned(FOnChanged) then FOnChanged(Self);
   end;
end;

{-- TMMCustomWaveFile ----------------------------------------------------}
procedure TMMCustomWaveFile.WaveChanged(Sender, Data: TObject);
begin
   DoChanged;
end;

{-- TMMCustomWaveFile ----------------------------------------------------}
procedure TMMCustomWaveFile.SetPWaveFormat(aValue: PWaveFormatEx);
begin
   inherited SetPWaveFormat(aValue);

   if (PWaveFormat <> nil) and
      (PWaveFormat^.wFormatTag = WAVE_FORMAT_PCM) and (PWaveFormat^.wBitsPerSample = 8) then
      FSilence := 128
   else
      FSilence := 0;
end;

{-- TMMCustomWaveFile ----------------------------------------------------}
procedure TMMCustomWaveFile.Opened;
begin
   inherited Opened;

   if not FOpen then
   begin
      if (Input <> nil) then
      begin{ we are a Output port }

         { make sure we have the right WaveFormat }
         PWaveFormat := Input.PWaveFormat;

         { we should save anything to the file, create it }
         if (PWaveFormat <> nil) and (Wave.FFileName <> '') then
         begin
            if not FOverWrite and not Wave.Empty then
               Wave.OpenFile
            else
                Wave.CreateFile(Wave.FFileName, PWaveFormat);
            FOpen := True;
         end;
      end
      else
      begin{ we are the Input Data port }

         { if we have a WaveFile then open the file for reading }
         if (not Wave.Empty) then
         begin
            Wave.OpenFile;
            FOldStart := Wave.Position;
            FOpen := True;
         end;
      end;

      { this can occur in a different thread, so we must synchronize }
      if FOpen and assigned(FOnOpen) then
      {$IFNDEF BUILD_ACTIVEX}
         GlobalSynchronize(DoOpen);
      {$ELSE}
         DoOpen;
      {$ENDIF}
   end;
end;

{-- TMMCustomWaveFile ----------------------------------------------------}
procedure TMMCustomWaveFile.Started;
begin
   inherited Started;

   if not FStarted and FOpen then
   begin
      FStarted := True;
      if (Input = nil) then
          Wave.Position := FOldStart;
      Wave.InitPlayFadeList(False);
   end;
end;

{-- TMMCustomWaveFile ----------------------------------------------------}
procedure TMMCustomWaveFile.Stopped;
begin
   if FOpen and FStarted then
   begin
      FStarted := False;
      if (Wave.PlayFadeList <> nil) then Wave.PlayFadeList.Clear;
   end;

   inherited Stopped;
end;

{-- TMMCustomWaveFile ----------------------------------------------------}
procedure TMMCustomWaveFile.Reseting;
begin
   inherited Reseting;

   if FStarted and FOpen then
   begin
      Wave.ResetFile;
   end;
end;

{-- TMMCustomWaveFile ----------------------------------------------------}
procedure TMMCustomWaveFile.Closed;
const
     Dummy: Longint = 0;

begin
   if FOpen then
   begin
      Stopped;
      if (Input <> nil) then
      begin
         if (Wave.FFileName <> '') and (PWaveFormat <> nil) then
            { a empty wave is not valid, write 4 byte to the file }
            if (Wave.DataSize = 0) then
               Wave.WriteDataBytes(@Dummy, sizeOf(Dummy));
      end;
      Wave.CloseFile;
      FOpen := False;

      { this can occur in a different thread, so we must synchronize }
      if assigned(FOnClose) then
      {$IFNDEF BUILD_ACTIVEX}
         GlobalSynchronize(DoClose);
      {$ELSE}
         DoClose;
      {$ENDIF}
    end;

   inherited Closed;
end;

{-- TMMCustomWaveFile ----------------------------------------------------}
procedure TMMCustomWaveFile.BufferReady(lpwh: PWaveHdr);
begin
   if FStarted and Enabled and (Input <> nil) then
   begin
      { save the data to file (if any) }
      if (Wave.FFileName <> '') and (lpwh^.dwBytesRecorded > 0) then
      begin
         if not GetDiskFree(Wave.FFileName,
                           lpwh^.dwBytesRecorded+DWORD(Wave.IOBufferSize)+10240) or
           (Wave.WriteDataBytes(lpwh^.lpData, lpwh^.dwBytesRecorded) <= 0) then
         begin
            Closed;
         end;
      end;
   end;

   inherited BufferReady(lpwh);
end;

{-- TMMCustomWaveFile ----------------------------------------------------}
procedure TMMCustomWaveFile.BufferLoad(lpwh: PWaveHdr; var MoreBuffers: Boolean);
begin
   if (Input <> nil) then
   begin
      inherited BufferLoad(lpwh, MoreBuffers);

      { save the data to file (if any) }
      if FStarted and FEnabled and (Wave.FFileName <> '') and (lpwh^.dwBytesRecorded > 0) then
      begin
         if not GetDiskFree(Wave.FFileName,
                            lpwh^.dwBytesRecorded+DWORD(Wave.IOBufferSize)+10240) or
            (Wave.WriteDataBytes(lpwh^.lpData, lpwh^.dwBytesRecorded) <= 0) then
         begin
            Closed;
         end;
      end;
   end
   else
   begin
      if not Wave.Empty and FStarted and Enabled then
      begin
         { read the data from the file... (if any !!!) }
         lpwh^.dwBytesRecorded := Max(Wave.ReadDataBytes(lpwh^.lpData, lpwh^.dwBufferLength),0);

         if lpwh^.dwBytesRecorded > 0 then
         with PMMWaveHdr(lpwh)^ do
         begin
            if (Wave.BytesLeft <= 0) then
            begin
               if LoopRec.dwLoop then
               with LoopRec do
               begin
                  if (dwLoopCnt > 0) then dec(dwLoopTmpCnt);
                  if (dwLoopCnt = 0) or (dwLoopTmpCnt >= 0) then
                  begin
                     Wave.Position := 0;      { restart the file }
                     Wave.ResetFile;
                     if assigned(FOnLooping) then FOnLooping(Self);
                     MoreBuffers := True;
                     dwLooping := True;
                  end;
               end;
            end
            else MoreBuffers := True;
         end;
      end
      else if not Wave.Empty then
      begin
         GlobalFillMem(lpwh^.lpData^, lpwh^.dwBufferLength, FSilence);
         lpwh^.dwBytesRecorded := lpwh^.dwBufferLength;
         MoreBuffers := True;
      end
      else lpwh^.dwBytesRecorded := 0;
   end;
end;

{== TMMCustomMemoryWave ==================================================}
constructor TMMCustomMemoryWave.Create(aOwner:TComponent);
begin
   inherited Create(aOwner);

   FWave.FMemoryWave := TMemoryStream.Create;
end;

{-- TMMCustomMemoryWave --------------------------------------------------}
destructor TMMCustomMemoryWave.Destroy;
begin
   { free the wave }
   FWave.ClearWave;
   FWave.FMemoryWave.Free;
   FWave.FMemoryWave := nil;

   inherited Destroy;
end;

end.
