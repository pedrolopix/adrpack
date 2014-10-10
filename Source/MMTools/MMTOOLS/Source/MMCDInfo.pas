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
{=  $Date: 22.12.98 - 12:07:52 $                                        =}
{========================================================================}
unit MMCDInfo;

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
    ExtCtrls,
    Forms,
    Dialogs,
{$IFNDEF DELPHI2}
    MMBigIni,
{$ELSE}
    Inifiles,
{$ENDIF}
    MMSystem,
    MPlayer,
    MMObj,
    MMUtils;

type
  TMMCDInfoStr   = String[100];
  PMMCDInfoOrder = ^TMMCDInfoOrder;
  TMMCDInfoOrder = array[0..0] of Byte;

  {-- TMMCDInfo ----------------------------------------------------------}
  TMMCDInfo = class(TMMNonVisualComponent)
  private
    FInterval   : integer;
    FEnabled    : Boolean;
    FDoorOpen   : Boolean;
    FNotReady   : Boolean;
    FIniFileName: TFileName;

    FDisc_ID    : String;
    FEntryType  : Byte;
    FArtist     : TMMCDInfoStr;
    FTitle      : TMMCDInfoStr;
    FNumTracks  : Byte;
    FTracks     : TStringList;
    FOrder      : PMMCDInfoOrder;
    FNumPlay    : Byte;

    FNumdevs    : integer;	     { Num. of cd devices on system   }
    FProductName: String;

    {$IFNDEF DELPHI2}
    FIniFile    : TBigIniFile;
    {$ELSE}
    FIniFile    : TIniFile;
    {$ENDIF}
    FPlayer     : TMediaPlayer;
    FTimer      : TTimer;

    { Events }
    FOnTimer    : TNotifyEvent;
    FOnDoorOpen : TNotifyEvent;
    FOnDoorClose: TNotifyEvent;
    FOnReady    : TNotifyEvent;

    procedure SetProductName(Name: String);
    procedure SetInterval(aValue: integer);
    procedure SetEnabled(aValue: Boolean);
    procedure SetIniFileName(aValue: TFileName);
    procedure SetArtist(aValue: TMMCDInfoStr);
    function  GetArtist: TMMCDInfoStr;
    procedure SetTitle(aValue: TMMCDInfoStr);
    function  GetTitle: TMMCDInfoStr;
    procedure SetTracks(aValue: TStrings);
    function  GetTracks: TStrings;
    procedure SetNumPlay(aValue: Byte);
    function  GetNumPlay: Byte;
    procedure SetPlayOrder(aPosition: Byte; aValue: Byte);
    function  GetPlayOrder(aPosition: Byte): Byte;
    procedure SetDiskID(aValue: string);
    procedure GenerateDiscID;
    procedure CreateNewDisc;
    procedure ParseIniFile;
    function  HasDiskInserted: Boolean;
    procedure TimerExpired(Sender: TObject);

  protected
    procedure Ready; dynamic;
    procedure DoorOpen; dynamic;
    procedure DoorClose; dynamic;
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;

  public
    constructor Create(AOwner:TComponent); override;
    destructor  Destroy; override;

    procedure SaveInfo;
    property  DiscID: string read FDisc_ID write SetDiskID;
    property  Artist: TMMCDInfoStr read GetArtist write SetArtist;
    property  Title: TMMCDInfoStr read GetTitle write SetTitle;
    property  Tracks: TStrings read GetTracks write SetTracks;
    property  NumTracks: Byte read FNumTracks;
    property  NumPlay: Byte read GetNumPlay write SetNumPlay;
    property  PlayOrder[Position: Byte]: Byte read GetPlayOrder write SetPlayOrder;

    property  Numdevs: integer read FNumdevs;

  published
    { Events }
    property OnTimer    : TNotifyEvent read FOnTimer write FOnTimer;
    property OnReady    : TNotifyEvent read FOnReady write FOnReady;
    property OnDoorOpen : TNotifyEvent read FOnDoorOpen write FOnDoorOpen;
    property OnDoorClose: TNotifyEvent read FOnDoorClose write FOnDoorClose;

    property Enabled: Boolean read FEnabled write SetEnabled default True;
    property Interval: integer read FInterval write SetInterval default 500;
    property Player: TMediaPlayer read FPlayer write FPlayer;
    property IniFile: TFileName read FIniFileName write SetIniFileName;
    property ProductName: String read FProductName write SetProductName stored False;
end;

function MSFToFrames(MSF: Longint): Longint;
function TMSF2Second(aTMSF: Longint): Longint;
function MSF2Second(aMSF: Longint): Longint;

implementation

uses MMString;

const
  INI_ARTIST    = 'artist';
  INI_ENTRYTYPE = 'EntryType';
  INI_TITLE     = 'title';
  INI_NUMTRACKS = 'numtracks';
  INI_ORDER     = 'order';
  INI_NUMPLAY   = 'numplay';

{-------------------------------------------------------------------------}
function MSFToFrames(MSF: Longint): Longint;
begin
     Result := MCI_MSF_FRAME(MSF);
     Result := Result + 75 * MCI_MSF_SECOND(MSF);
     Result := Result + 75 * 60 * MCI_MSF_MINUTE(MSF);
end;

{-------------------------------------------------------------------------}
function TMSF2Second(aTMSF: Longint): Longint;
begin
     Result := MCI_TMSF_Minute(aTMSF)*60+MCI_TMSF_Second(aTMSF);
end;

{-------------------------------------------------------------------------}
function MSF2Second(aMSF: Longint): Longint;
begin
     Result := MCI_MSF_Minute(aMSF)*60+MCI_MSF_Second(aMSF);
end;

{-- TMMCDInfo ------------------------------------------------------------}
constructor TMMCDInfo.Create(AOwner: TComponent);
var
   Buf: array[0..MAX_PATH] of Char;
begin
     inherited Create(AOwner);

     FInterval := 500;
     FEnabled := True;
     FNotReady := True;
     FDoorOpen := False;

     FIniFileName := '';
     FOrder := Nil;
     FIniFile := Nil;
     FTimer := Nil;
     FPlayer := Nil;
     FDisc_ID := LoadResStr(IDS_CDNODISC);

     GetWindowsDirectory(Buf, sizeOf(Buf)-1);
     IniFile := CheckPath(StrPas(Buf),True)+'cdplayer.ini';

     (*FNumDevs := CDAudioGetNumDevs;
     FProductName := CDAudioGetINSTALLName(1);*)

     if Not (csDesigning in ComponentState) then
     begin
          FTracks := TStringList.Create;
          FTimer := TTimer.Create(Self);
          FTimer.OnTimer := TimerExpired;
          FTimer.Interval := FInterval;
          FTimer.Enabled := FEnabled;
     end;

     ErrorCode := ComponentRegistered(InitCode, Self, ClassName);
     if (ErrorCode <> 0) then RegisterFailed(InitCode, Self , ClassName);
end;

{-- TMMCDInfo ------------------------------------------------------------}
destructor TMMCDInfo.Destroy;
begin
     if Not (csDesigning in ComponentState) then
     begin
          if (FOrder <> Nil) then GlobalFreePtr(FOrder);
          FTimer.Free;
          FTracks.Free;
          FIniFile.Free;
     end;
     inherited destroy;
end;

{-- TMMCDInfo ------------------------------------------------------------}
procedure TMMCDInfo.Notification(AComponent: TComponent; Operation: TOperation);
begin
   inherited Notification(AComponent, Operation);
   if (Operation = opRemove) and (AComponent = FPlayer) then
      FPlayer := Nil;
end;

{-- TMMCDInfo ------------------------------------------------------------}
procedure TMMCDInfo.SetProductName(Name: String);
begin
     { Dummy };
end;

{-- TMMCDInfo ------------------------------------------------------------}
procedure TMMCDInfo.Ready;
begin
     FNotReady := False;
     if assigned(FOnReady) then FOnReady(Self);
end;

{-- TMMCDInfo ------------------------------------------------------------}
procedure TMMCDInfo.DoorOpen;
begin
     FDoorOpen := True;
     FNotReady := True;
     if assigned(FOnDoorOpen) then FOnDoorOpen(Self);
end;

{-- TMMCDInfo ------------------------------------------------------------}
procedure TMMCDInfo.DoorClose;
begin
     FDoorOpen := False;
     if assigned(FOnDoorClose) then FOnDoorClose(Self);
end;

{-- TMMCDInfo ------------------------------------------------------------}
procedure TMMCDInfo.TimerExpired(Sender: TObject);
Var
   aMode: TMPModes;

begin
   if assigned(FPlayer) And (FPlayer.DeviceID <> 0) then
   begin
      aMode := FPlayer.Mode;

      if (aMode = mpOpen) AND (Not FDoorOpen) then DoorOpen
      else if (aMode <> mpOpen) AND (FDoorOpen) then DoorClose;

      if FNotReady then
      begin
         if HasDiskInserted then
         begin
            GenerateDiscID;       { calc the disc id }
            ParseIniFile;         { search the disc  }
            Ready;
         end
         else
         begin
            FDisc_ID := LoadResStr(IDS_CDNODISC);
         end;
      end;
   end;

   if assigned(FOnTimer) then FOnTimer(Self);
end;

{-- TMMCDInfo ------------------------------------------------------------}
procedure TMMCDInfo.SetInterval(aValue: integer);
begin
     if (aValue <> FInterval) then
     begin
          FInterval := aValue;
          if Not (csDesigning in ComponentState) then
             FTimer.Interval := FInterval;
     end;

   {$IFDEF WIN32}
   {$IFDEF TRIAL}
   {$DEFINE _HACK1}
   {$I MMHACK.INC}
   {$ENDIF}
   {$ENDIF}
end;

{-- TMMCDInfo ------------------------------------------------------------}
procedure TMMCDInfo.SetEnabled(aValue: Boolean);
begin
     if (aValue <> FEnabled) then
     begin
          FEnabled := aValue;
          if Not (csDesigning in ComponentState) then
             FTimer.Enabled := FEnabled;
     end;
end;

{-- TMMCDInfo ------------------------------------------------------------}
procedure TMMCDInfo.SetIniFileName(aValue: TFileName);
Var
   aBuf: array[0..MAX_PATH] of Char;
   aName,aPath: string;
begin
     aName := ExtractFileName(aValue);
     aPath := ExtractFilePath(aValue);
     if (aValue <> FIniFileName) and (aName <> '') then
     begin
          if (aPath = '') then
          begin
             GetWindowsDirectory(aBuf,sizeOf(aBuf)-1);
             aPath := CheckPath(StrPas(aBuf),True);
          end;
          FIniFileName := aPath+aName;
          if Not (csDesigning in ComponentState) then
          begin
             FIniFile.Free;
             {$IFNDEF DELPHI2}
             FIniFile := TBigIniFile.Create(FIniFileName);
             {$ELSE}
             FIniFile := TIniFile.Create(FIniFileName);
             {$ENDIF}
             CreateNewDisc;
          end;
     end;

   {$IFDEF WIN32}
   {$IFDEF TRIAL}
   {$DEFINE _HACK2}
   {$I MMHACK.INC}
   {$ENDIF}
   {$ENDIF}
end;

{-- TMMCDInfo ------------------------------------------------------------}
function TMMCDInfo.HasDiskInserted: Boolean;
const
{$IFNDEF WIN32}
     { MCI extensions for CD audio devices }
     { flags for the dwItem field of the MCI_STATUS_PARMS parameter block }
     MCI_CDA_STATUS_TYPE_TRACK = $00004001;
     { flags for the dwReturn field of MCI_STATUS_PARMS parameter block }
     { MCI_STATUS command, (dwItem == MCI_CDA_STATUS_TYPE_TRACK) }
     MCI_CDA_TRACK_AUDIO = (MCI_CD_OFFSET + 0);
     MCI_CDA_TRACK_OTHER = (MCI_CD_OFFSET + 1);
{$ELSE}
     { flags for the dwItem field of the MCI_STATUS_PARMS parameter block }
     { BUGBUG: Borland has it not right declared !!! :-(                     }
     MCI_CDA_STATUS_TYPE_TRACK = $00004001;
{$ENDIF}

Var
  StatusParm: TMCI_Status_Parms;
  Flags     : LongInt;

begin
     Result := False;
     if assigned(FPlayer) And (FPlayer.DeviceID <> 0) then
     begin
          Flags := MCI_STATUS_ITEM;
          FillChar(StatusParm, SizeOf(TMCI_Status_Parms), 0);
          StatusParm.dwItem := MCI_STATUS_MEDIA_PRESENT;
          mciSendCommand(FPlayer.DeviceID, MCI_STATUS, Flags, Longint(@StatusParm));
          Result := (StatusParm.dwReturn > 0);

          if Result then
          {$IFNDEF WIN32}
          if _Win9x_ or _WinNT3_ or _WinNT4_ then
          {$ENDIF}
          begin
               Flags := MCI_STATUS_ITEM  OR MCI_Track;
               FillChar(StatusParm, SizeOf(TMCI_Status_Parms), 0);
               StatusParm.dwItem := MCI_CDA_STATUS_TYPE_TRACK;
               StatusParm.dwTrack := 1;
               mciSendCommand(FPlayer.DeviceID, MCI_STATUS, Flags, Longint(@StatusParm));
               Result := (StatusParm.dwReturn = MCI_CDA_TRACK_AUDIO);
          end;
     end;
end;

{-- TMMCDInfo ------------------------------------------------------------}
procedure TMMCDInfo.GenerateDiscID;
Var
   i        : integer;
   oldTime  : TMPTimeFormats;
   TrackPos : Longint;
   Result   : Longint;

begin
    { Result is our ID number }
    Result := 0;
    if assigned(FPlayer) And (FPlayer.DeviceID <> 0) then
    begin
        { save the current TimeFormat }
        oldTime := FPlayer.TimeFormat;

        { Set the time format to MSF. }
        FPlayer.TimeFormat := tfMSF;

        { here's the beef. }
        for i := 1 to FPlayer.Tracks do
        begin
            { get the starting position of each track. }
            TrackPos := FPlayer.TrackPosition[i];

  	    { Several macros used in an unorthodox method, }
            { to generate a quasi-random number            }
            inc(Result, MCI_MAKE_MSF(MCI_MSF_FRAME(TrackPos),
                                     MCI_MSF_SECOND(TrackPos),
                                     MCI_MSF_MINUTE(TrackPos)));
        end;

        { If the number of tracks is less than three, }
        { you need to add the disc length in frames   }
        if (FPlayer.Tracks < 3) then inc(Result, MSFToFrames(FPlayer.Length));

        { restore the old TimeFormat }
        FPlayer.TimeFormat := oldTime;

        { convert to hex string }
        FDisc_ID := Format('%x', [Result]);
    end;
end;

{-- TMMCDInfo ------------------------------------------------------------}
procedure TMMCDInfo.SetDiskID(aValue: string);
begin
   if (aValue <> '') then
   begin
      if (aValue <> FDisc_ID) then
      begin
         FDisc_ID := aValue;
         ParseIniFile;         { search the disc  }
      end;
   end
   else
   begin
      FDisc_ID := LoadResStr(IDS_CDNODISC);
   end;
end;

{-- TMMCDInfo ------------------------------------------------------------}
procedure TMMCDInfo.CreateNewDisc;
var
   i: integer;
begin
    if assigned(FPlayer) And (FPlayer.DeviceID <> 0) then
    begin
         FEntryType := 1;
         FArtist    := LoadResStr(IDS_CDARTIST);
         FTitle     := LoadResStr(IDS_CDTITLE);
         FNumTracks := FPlayer.Tracks;
         NumPlay := FNumTracks;
         FTracks.Clear;

         for i := 0 to FNumTracks-1 do
         begin
              FTracks.Add(LoadResStr(IDS_CDTRACK) + ' ' + IntToStr(i+1));
              FOrder^[i] := i;
         end;
     end
     else if (FTracks <> nil) then
     begin
        FEntryType := 1;
        FArtist    := LoadResStr(IDS_CDARTIST);
        FTitle     := LoadResStr(IDS_CDTITLE);
        FNumTracks := 0;
        NumPlay    := 0;
        FTracks.Clear;
     end;
end;

{-- TMMCDInfo ------------------------------------------------------------}
procedure TMMCDInfo.ParseIniFile;
Var
   aStr: String;
   i: integer;

begin
     if assigned(FIniFile) then
     with FIniFile do
     begin
          CreateNewDisc;

          {$IFDEF WIN32}
          {$IFDEF TRIAL}
          {$DEFINE _HACK3}
          {$I MMHACK.INC}
          {$ENDIF}
          {$ENDIF}

          i := ReadInteger(FDisc_ID, INI_ENTRYTYPE, 1);
          { is the disc allready in list ? }
          if (i = 1) then
          begin
               FEntryType := i;
               FArtist := ReadString(FDisc_ID, INI_ARTIST, FArtist);
               FTitle  := ReadString(FDisc_ID, INI_TITLE, FTitle);

               FNumTracks := ReadInteger(FDisc_ID, INI_NUMTRACKS, FNumTracks);
               for i := 0 to FNumTracks-1 do
               begin
                  if (i < FTracks.Count) then
                      aStr := FTracks[i]
                  else
                      aStr := LoadResStr(IDS_CDTRACK) + ' ' + IntToStr(i+1);

                  aStr := ReadString(FDisc_ID, IntToStr(i), aStr);

                  if (i < FTracks.Count) then
                      FTracks[i] := aStr
                  else
                      Ftracks.Add(aStr);
               end;
               NumPlay := ReadInteger(FDisc_ID, INI_NUMPLAY, FNumPlay);
               aStr := ReadString(FDisc_ID, INI_ORDER, '');
               if aStr <> '' then
               begin
                  aStr := aStr + ' ';
                  for i := 0 to FNumPlay-1 do
                  begin
                       try
                          FOrder^[i] := StrToInt(Copy(aStr,1,Pos(' ',aStr)-1));
                          Delete(aStr, 1, Pos(' ',aStr));
                       except
                          On Exception do FOrder^[i] := i;
                       end;

                       if (FOrder^[i] < 0) or (FOrder^[i] > FNumTracks) then
                          FOrder^[i] := i;
                  end;
               end;
          end;
     end;
end;

{-- TMMCDInfo ------------------------------------------------------------}
procedure TMMCDInfo.SaveInfo;
Var
   i: integer;
   SaveTracks: Boolean;
   aStr: String;

begin
     if assigned(FIniFile) And (FDisc_ID <> LoadResStr(IDS_CDNODISC)) then
     with FIniFile do
     begin
          EraseSection(FDisc_ID);

          WriteInteger(FDisc_ID, INI_ENTRYTYPE, FEntryType);
          WriteString(FDisc_ID, INI_ARTIST, FArtist);
          WriteString(FDisc_ID, INI_TITLE, FTitle);
          WriteInteger(FDisc_ID, INI_NUMTRACKS, FNumTracks);

          SaveTracks := False;
          for i := 0 to FNumTracks-1 do
              if FTracks[i] <> LoadResStr(IDS_CDTRACK) + ' ' + IntToStr(i+1) then
              begin
                   SaveTracks := True;
                   break;
              end;

          if SaveTracks then
               for i := 0 to FNumTracks-1 do
               begin
                   aStr := FTracks[i];
                   WriteString(FDisc_ID, IntToStr(i), aStr);
               end;

          aStr := '';
          for i := 0 to FNumPlay-1 do
              aStr := aStr + IntToStr(FOrder^[i]) + ' ';

          WriteString(FDisc_ID, INI_ORDER, aStr);
          WriteInteger(FDisc_ID, INI_NUMPLAY, FNumPlay);
     end;
end;

{-- TMMCDInfo ------------------------------------------------------------}
procedure TMMCDInfo.SetArtist(aValue: TMMCDInfoStr);
begin
     if (aValue <> FArtist) then
        FArtist := aValue;
end;

{-- TMMCDInfo ------------------------------------------------------------}
function TMMCDInfo.GetArtist: TMMCDInfoStr;
begin
     Result := FArtist;
end;

{-- TMMCDInfo ------------------------------------------------------------}
procedure TMMCDInfo.SetTitle(aValue: TMMCDInfoStr);
begin
     if (aValue <> FTitle) then
        FTitle := aValue;
end;

{-- TMMCDInfo ------------------------------------------------------------}
function TMMCDInfo.GetTitle: TMMCDInfoStr;
begin
     Result := FTitle;
end;

{-- TMMCDInfo ------------------------------------------------------------}
procedure TMMCDInfo.SetTracks(aValue: TStrings);
begin
     if (aValue <> FTracks) then
     begin
          FTracks.assign(aValue);
     end;
end;

{-- TMMCDInfo ------------------------------------------------------------}
function TMMCDInfo.GetTracks: TStrings;
begin
     Result := FTracks;
end;

{-- TMMCDInfo ------------------------------------------------------------}
procedure TMMCDInfo.SetNumPlay(aValue: Byte);
begin
     if (aValue <> FNumPlay) then
     begin
          FNumPlay := aValue;
          if (FOrder <> Nil) then
          begin
             GLobalFreePtr(FOrder);
             FOrder := Nil;
          end;
          if (FNumPlay > 0) then
             FOrder := GlobalAllocPtr(GHND, FNumPlay * sizeOf(Byte));
     end;
end;

{-- TMMCDInfo ------------------------------------------------------------}
function TMMCDInfo.GetNumPlay: Byte;
begin
     Result := FNumPlay;
end;

{-- TMMCDInfo ------------------------------------------------------------}
procedure TMMCDInfo.SetPlayOrder(aPosition: Byte; aValue: Byte);
begin
     if (aValue <> FOrder^[aPosition]) and (aPosition < FNumPlay) then
        FOrder^[aPosition] := aValue;
end;

{-- TMMCDInfo ------------------------------------------------------------}
function TMMCDInfo.GetPlayOrder(aPosition: Byte): Byte;
begin
     Result := 0;
     if (FNumPlay > 0) And (aPosition < FNumPlay) then
        Result := FOrder^[aPosition];
end;

end.
