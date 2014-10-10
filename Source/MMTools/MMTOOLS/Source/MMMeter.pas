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
{=  $Date: 01.09.98 - 16:46:46 $                                        =}
{========================================================================}
Unit MMMeter;

{$C FIXED PRELOAD PERMANENT}

{$I COMPILER.INC}

Interface

Uses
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
    Menus,
    MMSystem,
    MMObj,
    MMTimer,
    MMUtils,
    MMString,
    MMRegs,
    MMPCMSup,
    MMMulDiv,
    MMMath;

const
    {$IFDEF CBUILDER3} {$EXTERNALSYM PEAKTIMERELAPSE} {$ENDIF}
    PEAKTIMERELAPSE = 25;  { Peak timer Timer intervals                   }
    {$IFDEF CBUILDER3} {$EXTERNALSYM MAXDECAYCOUNT} {$ENDIF}
    MAXDECAYCOUNT   = 32;  { Maximum amount of temporal averaging allowed }
    {$IFDEF CBUILDER3} {$EXTERNALSYM VALUERANGE} {$ENDIF}
    VALUERANGE      = 100; { Range for SetValue/GetValue, here 0..100%    }

type
    EMMMeterError = class(Exception);
    { array for uniform decay mode values }
    TDataBuf  = array[0..MAXDECAYCOUNT-1] of Long;

    TMMScaleOrigin = (soInner,soOuter);

    {-- TMMCustomMeter --------------------------------------------------}
    {$IFDEF BUILD_ACTIVEX}
    TMMCustomMeter = class(TMMCustomControl)
    {$ELSE}
    TMMCustomMeter = class(TMMGraphicControl)
    {$ENDIF}
    private
      FTimerID      : Longint;      { timer for peak handling              }
      FEnabled      : Boolean;      { Enable or disable                    }
      FScale1Color  : TColor;       { Farbe für die Punkte im 1. Abschnitt }
      FScale2Color  : TColor;       { Farbe für die Punkte im 2. Abschnitt }
      FScale3Color  : TColor;       { Farbe für die Punkte im 3. Abschnitt }
      FPeakColor    : TColor;       { peak needle color                    }
      FNeedleColor  : TColor;       { the needle color                     }
      FNeedleOffset : integer;      { adjust the needle origin             }
      FNeedleWidth  : integer;      { the width for the needle             }
      FDrawScale    : Boolean;      { draw the scale or not                }
      FScaleOrigin  : TMMScaleOrigin;{ soInner or soOuter                  }
      FScaleHeight1 : integer;      { the height for the short scale lines }
      FScaleHeight2 : integer;      { the height for the large scale lines }
      FScaleAngle   : integer;      { Angle between 45% and 180%           }
      FScaleTicks   : integer;      { number of lines for scale            }
      FLargeTicks   : integer;      { draw every FLargeTicks a large line  }
      FTextTicks    : integer;      { draw every FTextTicks a volume string}
      FTopSpace     : integer;      { room for needle at top               }
      FPoint1       : integer;      { Schwelle von 1. zu 2. Abschnitt %    }
      FPoint2       : integer;      { Schwelle von 2. zu 3. Abschnitt %    }
      FBits         : TMMBits;      { bit8 or bit16                        }
      FChannel      : TMMChannel;   { chBoth, chLeft or chRigth            }
      FMode         : TMMMode;      { mMono or mStereo                     }
      FBytes        : Longint;      { calculated data bytes per meter      }
      FGain         : Integer;      { the linear gain for the pcm data     }
      FSamples      : integer;      { number of samples for calculation    }
      FSensitivy    : integer;      { here starts the display (db) scaling }
      FLogAmp       : Boolean;      { set to True for log-based amp. scale }
      FData         : integer;      { the current data for the meter       }
      FDataBuf      : TDataBuf;     { Memory for averaging mode            }
      FDecay        : integer;      { the current Decay value              }
      FDecayMode    : TMMDecayMode; { indicating decay mode on/off         }
      FDecayFactor  : Float;        { Geometric decay factor               }
      FDecayCount   : integer;      { Temporal averaging parameter         }
      FDecayCntAct  : integer;      { Total num of bins averaged so far    }
      FDecayPtr     : integer;      { Index for averaging buffer location  }
      FLastVal_F    : Float;        { Lastvalue for exp decay mode         }
      FLastVal      : Longint;      { Lastvalue for uniform averaging      }
      FShowPeak     : Boolean;      { Show the peak needle or not          }
      FPeakValue    : integer;      { the actual sample Peak Value         }
      FPeak         : integer;      { the actual Peak Value                }
      FPeakDelay    : integer;      { the delay for the peak               }
      FPeakSpeed    : integer;      { the decrease speed for the peak      }
      FPeakCounter  : integer;      { internal Peak delay counter          }
      FWidth        : integer;      { calculated width without border      }
      FHeight       : integer;      { calculated height without border     }
      FClientRect   : TRect;        { calculated beveled Rect              }
      FRange        : Longint;      { pcm input dynamic range              }
      FRefresh      : Boolean;      { needs the peak a refresh ?           }
      FDCOffsetL    : integer;
      FDCOffsetR    : integer;

      FOffBitmap    : TBitmap;
      FSaveBitmap   : TBitmap;
      FBackBitmap   : TBitmap;

      { Events }
      FOnGainOverflow: TNotifyEvent;
      FOnPcmOverflow : TNotifyEvent;
      FOnPostPaint   : TNotifyEvent;

      procedure ResetDecayBuffers;
      procedure SetBytesPerMeter;
      procedure ComputeNeedleEnd(var pt: TPoint; Value, Radius: integer);
      procedure DrawText;
      procedure DrawBackGround;
      procedure DrawNeedle;
      procedure DrawMeter(FastDraw: Boolean);
      procedure FastDraw;

      procedure CMTextChanged(var Message: TMessage); message CM_TEXTCHANGED;

      procedure SetBackGround(aValue: TBitmap);
      procedure SetEnabled(aValue: Boolean);
      procedure SetColors(Index: Integer; aValue: TColor);
      procedure SetNeedleOffset(aValue: integer);
      procedure SetNeedleWidth(aValue: integer);
      procedure SetScaleOrigin(aValue: TMMScaleOrigin);
      procedure SetScaleHeight(Index: integer; aValue: integer);
      procedure SetScaleAngle(aValue: integer);
      procedure SetScaleTicks(aValue: integer);
      procedure SetLargeTicks(aValue: integer);
      procedure SetTextTicks(aValue: integer);
      procedure SetDrawScale(aValue: Boolean);
      procedure SetTopSpace(aValue: integer);
      procedure SetPoints(Index, aValue: integer);
      procedure SetShowPeak(aValue: Boolean);
      procedure SetPeakDelay(aValue: integer);
      procedure SetPeakSpeed(aValue: integer);
      procedure SetPCMWaveFormat(wf: TPCMWaveFormat);
      function  GetPCMWaveFormat: TPCMWaveFormat;
      procedure SetBits(aValue: TMMBits);
      procedure SetChannel(aValue: TMMChannel);
      procedure SetMode(aValue: TMMMode);
      procedure SetGain(aValue: Integer);
      function  GetGain: integer;
      procedure SetSamples(aValue: integer);
      procedure SetDecayMode(aValue: TMMDecayMode);
      procedure SetDecay(aValue: integer);
      procedure SetSensitivy(aValue: integer);
      procedure SetLogAmp(aValue: Boolean);
      procedure SetValue(aValue: integer);
      function  GetValue: integer;
      procedure SetDCOffset(Index, aValue: integer);
      function  GetDCOffset(Index: integer): integer;

    protected
      procedure ChangeDesigning(aValue: Boolean); override;
      function  GetPalette: HPALETTE; override;
      procedure Paint; override;
      procedure GainOverflow; dynamic;
      procedure PcmOverflow; dynamic;
      procedure SetBounds(aLeft, aTop, aWidth, aHeight: integer); override;
      procedure Changed; override;

    public
      constructor Create(AOwner: TComponent); override;
      destructor  Destroy; override;

      procedure   RefreshPCMData(PCMData: Pointer);
      procedure   SetData(SampleValue: integer);
      procedure   ResetData;
      property    BytesPerMeter: Longint read FBytes;
      property    PCMWaveFormat: TPCMWaveFormat read GetPCMWaveFormat write SetPCMWaveFormat;

      property    Peak: integer read FPeakValue;

    protected
      { Events }
      property OnGainOverflow: TNotifyEvent read FOnGainOverflow write FOnGainOverflow;
      property OnPcmOverflow: TNotifyEvent read FOnPcmOverflow write FOnPcmOverflow;
      property OnPostPaint: TNotifyEvent read FOnPostPaint write FOnPostPaint;

      property ParentColor default False;
      property ParentFont default False;
      property Color default clBlack;
      property Enabled: Boolean read FEnabled write SetEnabled default True;
      property Height default 90;
      property Width default 170;
      Property Scale1Color: TColor index 0 read FScale1Color write SetColors default clGreen;
      Property Scale2Color: TColor index 1 read FScale2Color write SetColors default clYellow;
      Property Scale3Color: TColor index 2 read FScale3Color write SetColors default clRed;
      Property NeedleColor: TColor index 3 read FNeedleColor write SetColors default clWhite;
      Property PeakColor: TColor index 4 read FPeakColor write SetColors default clRed;
      Property NeedleOffset: integer read FNeedleOffset write SetNeedleOffset default 30;
      Property NeedleWidth: integer read FNeedleWidth write SetNeedleWidth default 1;
      Property ScaleOrigin: TMMScaleOrigin read FScaleOrigin write SetScaleOrigin default soInner;
      Property ScaleHeight1: integer index 0 read FScaleHeight1 write SetScaleHeight default 4;
      Property ScaleHeight2: integer index 1 read FScaleHeight2 write SetScaleHeight default 8;
      Property ScaleAngle: integer read FScaleAngle write SetScaleAngle default 90;
      Property ScaleTicks: integer read FScaleTicks write SetScaleTicks default 41;
      Property ScaleTicksEnlargeEvery: integer read FLargeTicks write SetLargeTicks default 4;
      Property ScaleTicksTextEvery: integer read FTextTicks write SetTextTicks default 8;
      Property DrawScale: Boolean read FDrawScale write SetDrawScale default True;
      Property TopSpace: integer read FTopSpace write SetTopSpace default 14;
      Property Point1: integer index 0 Read FPoint1 write SetPoints default 60;
      Property Point2: integer index 1 Read FPoint2 write SetPoints default 80;
      property BitLength: TMMBits read FBits write setBits default b8bit;
      property Channel: TMMChannel read FChannel write setChannel default chBoth;
      property Mode: TMMMode read FMode write SetMode default mMono;
      property Gain: Integer read getGain write setGain default 0;
      property Samples: integer read FSamples write SetSamples default 50;
      property Sensitivy: integer read FSensitivy write SetSensitivy default -50;
      property LogAmp: Boolean read FLogAmp write SetLogAmp default True;
      property DecayMode: TMMDecayMode read FDecayMode write SetDecayMode default dmNone;
      property Decay: integer read FDecay write SetDecay default 1;
      property ShowPeak: Boolean read FShowPeak write SetShowPeak default True;
      property PeakDelay: integer read FPeakDelay write SetPeakDelay default 20;
      property PeakSpeed: integer read FPeakSpeed write SetPeakSpeed default 0;
      property BackGroundDIB: TBitmap read FBackBitmap write SetBackGround;
      property Value: integer read GetValue write SetValue stored False default 0;
      property DCOffsetL: integer index 0 read GetDCOffset write SetDCOffset default 0;
      property DCOffsetR: integer index 1 read GetDCOffset write SetDCOffset default 0;
    end;

    TMMMeter = class(TMMCustomMeter)
    published
      { Events }
      property OnClick;
      property OnDblClick;
      property OnMouseDown;
      property OnMouseMove;
      property OnMouseUp;
      property OnDragDrop;
      property OnDragOver;
      property OnEndDrag;
      property OnStartDrag;
      property OnGainOverflow;
      property OnPcmOverflow;
      property OnPostPaint;

      property Align;
      property Bevel;
      property ParentShowHint;
      property ParentColor;
      property ParentFont;
      property PopupMenu;
      property ShowHint;
      property Visible;
      property Color;
      property Caption;
      property Font;
      property Enabled;
      property Height;
      property Width;
      Property Scale1Color;
      Property Scale2Color;
      Property Scale3Color;
      Property NeedleColor;
      Property PeakColor;
      Property NeedleOffset;
      Property NeedleWidth;
      Property ScaleOrigin;
      Property ScaleHeight1;
      Property ScaleHeight2;
      Property ScaleAngle;
      Property ScaleTicks;
      Property ScaleTicksEnlargeEvery;
      Property ScaleTicksTextEvery;
      Property DrawScale;
      Property TopSpace;
      Property Point1;
      Property Point2;
      property BitLength;
      property Channel;
      property Mode;
      property Gain;
      property Samples;
      property Sensitivy;
      property LogAmp;
      property DecayMode;
      property Decay;
      property ShowPeak;
      property PeakSpeed;
      property PeakDelay;
      property BackGroundDIB;
      property Value;
      property DCOffsetL;
      property DCOffsetR;
    end;

Implementation

{------------------------------------------------------------------------}
procedure TimeCallBack(uTimerID,dwUser: Longint); export;
begin
  if (dwUser <> 0) then
  with TMMMeter(dwUser) do
  begin
     if (FPeak > 0 ) then
     begin
        dec(FPeakCounter);
        if FPeakCounter <= 0 then
        begin
           if (FPeakSpeed = 0) then
           begin
              FPeak := FData;                  { clear the peak hold value }
              FPeakCounter := 0;
           end
           else
           begin
              FPeak := Max(FPeak-500,FData);          { dec the peak value }
              FPeakCounter := FPeakSpeed;
           end;
           FRefresh := True;
        end;
     end;
  end;
end;

{== TMMCustomMeter ======================================================}
constructor TMMCustomMeter.Create(AOwner: TComponent);
begin
   inherited Create(AOwner);

   FBackBitmap := TBitmap.Create;
   FOffBitmap  := TBitmap.Create;
   FSaveBitmap := TBitmap.Create;

   FTimerID := 0;
   FRange := $7FFF;                                { 32768 - 16 bit (abs) }
   FEnabled := True;
   FScale1Color := clGreen;
   FScale2Color := clYellow;
   FScale3Color := clRed;
   FPeakColor := clRed;
   FNeedleColor := clWhite;
   FNeedleOffset:= 30;
   FNeedleWidth := 1;
   FScaleOrigin := soInner;
   FScaleHeight1 := 4;
   FScaleHeight2 := 8;
   FScaleAngle := 90;
   FScaleTicks := 41;
   FLargeTicks := 4;
   FTextTicks := 8;
   FDrawScale := True;
   FTopSpace := 14;
   FBits := b8Bit;
   FChannel := chBoth;
   FMode := mMono;
   FShowPeak := True;
   FPeakValue := 0;
   FPeakDelay := 20;
   FPeakSpeed := 0;
   FPeakCounter := 0;
   FPeak := 0;
   FData := 0;
   FDecay := 1;
   FDecayMode := dmNone;
   FDecayFactor := 0.0001;
   FDecayCount := 1;
   FDecayCntAct := 0;
   FDecayPtr := 0;
   FGain := 8;                                    { no Gain = 8 div 8 = 1 }
   FSamples := 50;
   FPoint1 := 60;
   FPoint2 := 80;
   FSensitivy := -50;
   FLogAmp := True;
   FDCOffsetL := 0;
   FDCOffsetR := 0;
   Height := 90;
   Width := 170;
   Color := clBlack;
   Caption := 'dB';
   SetBytesPerMeter;
   ParentFont := False;
   Font.Color := clSilver;
   Font.Style := [fsBold];

   if not (csDesigning in ComponentState) then
   begin
      { create the peak timer }
      FTimerID := MMTimeSetEvent(25, False, TimeCallBack, Longint(Self));
   end;

   ErrorCode := ComponentRegistered(InitCode, Self, ClassName);
   if (ErrorCode <> 0) then RegisterFailed(InitCode, Self , ClassName);
end;

{-- TMMCustomMeter ------------------------------------------------------}
Destructor TMMCustomMeter.Destroy;
begin
   if not (csDesigning in ComponentState) then
   begin
      { destroy the peak timer }
      MMTimeKillEvent(FTimerID);
   end;

   FSaveBitmap.Free;
   FOffBitmap.Free;
   FBackBitmap.Free;

   inherited Destroy;
end;

{-- TMMCustomMeter ------------------------------------------------------}
procedure TMMCustomMeter.ChangeDesigning(aValue: Boolean);
begin
   inherited ChangeDesigning(aValue);

   if not (csDesigning in ComponentState) then
   begin
      { create the peak timer }
      if FTimerID = 0 then
         FTimerID := MMTimeSetEvent(25, False, TimeCallBack, Longint(Self));
   end;
end;

{-- TMMCustomMeter ------------------------------------------------------}
procedure TMMCustomMeter.SetBackGround(aValue: TBitmap);
begin
   FBackBitmap.Assign(aValue);
   Invalidate;
end;

{-- TMMCustomMeter ------------------------------------------------------}
procedure TMMCustomMeter.GainOverflow;
begin
   if Assigned(FOnGainOverflow) then FOnGainOverflow(Self);
end;

{-- TMMCustomMeter ------------------------------------------------------}
procedure TMMCustomMeter.PcmOverflow;
begin
   if Assigned(FOnPcmOverflow) then FOnPcmOverflow(Self);
end;

{-- TMMCustomMeter ------------------------------------------------------}
procedure TMMCustomMeter.ResetDecayBuffers;
var
   i: integer;

begin
   FDecayPtr := 0;
   FDecayCntAct := 0;      { Restart the count of number of samples taken }
   FLastVal := 0;
   FLastVal_F := 0;
   for i := 0 to MAXDECAYCOUNT-1 do FDataBuf[i] := 0;
end;

{-- TMMCustomMeter ------------------------------------------------------}
procedure TMMCustomMeter.ResetData;
begin
   FPeakValue := 0;
   FPeak := 0;
   FPeakCounter := 0;
   FData := 0;
   ResetDecayBuffers;
   Refresh;
end;

{-- TMMCustomMeter ------------------------------------------------------}
procedure TMMCustomMeter.SetDecayMode(aValue: TMMDecayMode);
begin
   { Select averaging mode }
   if (aValue <> FDecayMode) then
   begin
      FDecayMode := aValue;
      { Re-initialize the buffers }
      ResetDecayBuffers;
   end;
end;

{-- TMMCustomMeter ------------------------------------------------------}
procedure TMMCustomMeter.SetDecay(aValue: integer);
var
   i: integer;

begin
   aValue := MinMax(aValue,1,16);
   if (aValue <> FDecay) then
   begin
      FDecay := aValue;

      { factor for stepUp and exponential averaging }
      FDecayFactor := 0.0001;
      for i := 0 to FDecay-1 do
          FDecayFactor := sqrt(FDecayFactor);

      { counter for uniform averaging }
      FDecayCount := MinMax(2*(aValue-1),1,MaxDecayCount);

      { Re-initialize the buffers for uniform averaging }
      if (FDecayMode = dmUniform) then ResetDecayBuffers;
   end;
   {$IFDEF WIN32}
   {$IFDEF TRIAL}
   {$DEFINE _HACK1}
   {$I MMHACK.INC}
   {$ENDIF}
   {$ENDIF}
end;

{-- TMMCustomMeter ------------------------------------------------------}
procedure TMMCustomMeter.SetShowPeak(aValue: Boolean);
begin
   if (aValue <> FShowPeak) then
   begin
      FShowPeak := aValue;
      FPeakCounter := 0;
      if FShowPeak then
         MMTimeResumeEvent(FTimerID)
      else
         MMTimeSuspendEvent(FTimerID);
      Invalidate;
   end;
end;

{-- TMMCustomMeter ------------------------------------------------------}
procedure TMMCustomMeter.SetPeakDelay(aValue: integer);
begin
   aValue := MinMax(aValue, 0, 50);
   if (aValue <> FPeakDelay) then
   begin
      FPeakDelay := aValue;
      FPeakCounter := 0;
      Invalidate;
   end;
end;

{-- TMMCustomMeter ------------------------------------------------------}
procedure TMMCustomMeter.SetPeakSpeed(aValue: integer);
begin
   aValue := MinMax(aValue, 0, 50);
   if (aValue <> FPeakSpeed) then
   begin
      FPeakSpeed := aValue;
      FPeakCounter := 0;
      Invalidate;
   end;
end;

{-- TMMCustomMeter ------------------------------------------------------}
procedure TMMCustomMeter.SetEnabled(aValue: Boolean);
begin
   if (aValue <> FEnabled) then
   begin
      FEnabled := aValue;
      { inherited Enabled := Value }
      if (not FEnabled) then
      begin
         ResetData;
         MMTimeSuspendEvent(FTimerID);
      end
      else
      begin
         ResetData;
         MMTimeResumeEvent(FTimerID);
      end;
      Invalidate;
   end;
end;

{-- TMMCustomMeter ------------------------------------------------------}
procedure TMMCustomMeter.SetBounds(aLeft, aTop, aWidth, aHeight: integer);
begin
   inherited SetBounds(aLeft, aTop, aWidth, aHeight);
   Changed;
end;

{-- TMMCustomMeter ------------------------------------------------------}
procedure TMMCustomMeter.Changed;
begin
   FClientRect := BeveledRect;
   FWidth  := FClientRect.Right - FClientRect.Left;
   FHeight := FClientRect.Bottom - FClientRect.Top;

   FSaveBitmap.Width := Max(FWidth,0);
   FSaveBitmap.Height := Max(FHeight,0);
   FOffBitmap.Width := Max(FWidth,0);
   FOffBitmap.Height := Max(FHeight,0);

   ResetData;

   inherited Changed;
end;

{-- TMMCustomMeter ------------------------------------------------------}
Procedure TMMCustomMeter.SetBytesPerMeter;
begin
   FBytes := (Ord(FBits)+1) * (Ord(FMode)+1) * FSamples;
end;

{-- TMMCustomMeter ------------------------------------------------------}
procedure TMMCustomMeter.SetSamples(aValue: integer);
begin
   aValue := Max(aValue, 1);
   if (aValue <> FSamples) then
   begin
      FSamples := aValue;
      SetBytesPerMeter;
   end;
   {$IFDEF WIN32}
   {$IFDEF TRIAL}
   {$DEFINE _HACK2}
   {$I MMHACK.INC}
   {$ENDIF}
   {$ENDIF}
end;

{-- TMMCustomMeter ------------------------------------------------------}
Procedure TMMCustomMeter.SetPCMWaveFormat(wf: TPCMWaveFormat);
var
   pwfx: PWaveFormatEx;

begin
   pwfx := @wf;
   if not pcmIsValidFormat(pwfx) then
      raise EMMMeterError.Create(LoadResStr(IDS_INVALIDFORMAT));

   BitLength := TMMBits(pwfx^.wBitsPerSample div 8 - 1);
   Mode := TMMMode(pwfx^.nChannels-1);
end;

{-- TMMCustomMeter ------------------------------------------------------}
function TMMCustomMeter.GetPCMWaveFormat: TPCMWaveFormat;
var
   wfx: TWaveFormatEx;

begin
   pcmBuildWaveHeader(@wfx, (Ord(FBits)+1)*8, Ord(FMode)+1, 11025);
   Result := PPCMWaveFormat(@wfx)^;
end;

{-- TMMCustomMeter ------------------------------------------------------}
Procedure TMMCustomMeter.SetBits(aValue: TMMBits);
begin
   if (aValue <> FBits) then
   begin
      FBits := aValue;
      SetBytesPerMeter;
      Invalidate;
   end;
end;

{-- TMMCustomMeter ------------------------------------------------------}
Procedure TMMCustomMeter.SetChannel(aValue: TMMChannel);
begin
   if (aValue <> FChannel) then
   begin
      FChannel := aValue;
      SetBytesPerMeter;
      Invalidate;
   end;
   {$IFDEF WIN32}
   {$IFDEF TRIAL}
   {$DEFINE _HACK3}
   {$I MMHACK.INC}
   {$ENDIF}
   {$ENDIF}
end;

{-- TMMCustomMeter ------------------------------------------------------}
Procedure TMMCustomMeter.SetMode(aValue: TMMMode);
begin
   if (aValue <> FMode) then
   begin
      FMode := aValue;
      SetBytesPerMeter;
      Invalidate;
   end;
end;

{-- TMMCustomMeter ------------------------------------------------------}
Procedure TMMCustomMeter.SetGain(aValue: Integer);
begin
   if (aValue <> FGain-8) AND (aValue >= -8) AND (aValue <= 32) then
   begin
      FGain := aValue + 8;
      Invalidate;
   end;
end;

{-- TMMCustomMeter ------------------------------------------------------}
Function TMMCustomMeter.GetGain: Integer;
begin
   Result := FGain - 8;
end;

{-- TMMCustomMeter ------------------------------------------------------}
Procedure TMMCustomMeter.SetPoints(Index, aValue: integer);
begin
   aValue := MinMax(aValue, 1, 100);
   case Index of
     0: if FPoint1 = aValue then exit else FPoint1 := aValue;
     1: if FPoint2 = aValue then exit else FPoint2 := aValue;
   end;
   Invalidate;
end;

{-- TMMCustomMeter ------------------------------------------------------}
procedure TMMCustomMeter.SetColors(Index:Integer; aValue: TColor);
begin
   case Index of
      0: if FScale1Color = aValue then exit else FScale1Color := aValue;
      1: if FScale2Color = aValue then exit else FScale2Color := aValue;
      2: if FScale3Color = aValue then exit else FScale3Color := aValue;
      3: if FNeedleColor = aValue then exit else FNeedleColor := aValue;
      4: if FPeakColor = aValue then exit else FPeakColor := aValue;
   end;
   Invalidate;
end;

{-- TMMCustomMeter ------------------------------------------------------}
Procedure TMMCustomMeter.SetNeedleOffset(aValue: integer);
begin
   if (aValue <> FNeedleOffset) then
   begin
      FNeedleOffset := Max(aValue,0);
      Invalidate;
   end;
end;

{-- TMMCustomMeter ------------------------------------------------------}
Procedure TMMCustomMeter.SetNeedleWidth(aValue: integer);
begin
   if (aValue <> FNeedleWidth) then
   begin
      FNeedleWidth := Max(aValue,0);
      Invalidate;
   end;
end;

{-- TMMCustomMeter ------------------------------------------------------}
Procedure TMMCustomMeter.SetScaleOrigin(aValue: TMMScaleOrigin);
begin
   if (aValue <> FScaleOrigin) then
   begin
      FScaleOrigin := aValue;
      Invalidate;
   end;
end;

{-- TMMCustomMeter ------------------------------------------------------}
Procedure TMMCustomMeter.SetScaleHeight(Index: integer; aValue: integer);
begin
   aValue := Max(aValue,0);
   case Index of
      0: if FScaleHeight1 = aValue then exit else FScaleHeight1 := aValue;
      1: if FScaleHeight2 = aValue then exit else FScaleHeight2 := aValue;
   end;
   Invalidate;
end;

{-- TMMCustomMeter ------------------------------------------------------}
procedure TMMCustomMeter.SetScaleTicks(aValue: integer);
begin
   if (aValue <> FScaleTicks) then
   begin
      FScaleTicks := aValue;
      Invalidate;
   end;
end;

{-- TMMCustomMeter ------------------------------------------------------}
procedure TMMCustomMeter.SetLargeTicks(aValue: integer);
begin
   if (aValue <> FLargeTicks) then
   begin
      FLargeTicks := aValue;
      Invalidate;
   end;
end;

{-- TMMCustomMeter ------------------------------------------------------}
procedure TMMCustomMeter.SetTextTicks(aValue: integer);
begin
   if (aValue <> FTextTicks) then
   begin
      FTextTicks := aValue;
      Invalidate;
   end;
end;

{-- TMMCustomMeter ------------------------------------------------------}
Procedure TMMCustomMeter.SetScaleAngle(aValue: integer);
begin
   if (aValue <> FScaleAngle) then
   begin
      FScaleAngle := MinMax(aValue, 45, 180);
      Invalidate;
   end;
end;

{-- TMMCustomMeter ------------------------------------------------------}
Procedure TMMCustomMeter.SetDrawScale(aValue: Boolean);
begin
   if (aValue <> FDrawScale) then
   begin
      FDrawScale := aValue;
      Invalidate;
   end;
end;

{-- TMMCustomMeter ------------------------------------------------------}
Procedure TMMCustomMeter.SetTopSpace(aValue: integer);
begin
   if (aValue <> FTopSpace) then
   begin
      FTopSpace := aValue;
      Invalidate;
   end;
end;

{-- TMMCustomMeter ------------------------------------------------------}
procedure TMMCustomMeter.SetSensitivy(aValue: integer);
begin
   aValue := MinMax(aValue, -90, -9);
   if (aValue <> FSensitivy) then
   begin
      FSensitivy := aValue;
      Invalidate;
   end;
end;

{-- TMMCustomMeter ------------------------------------------------------}
procedure TMMCustomMeter.SetLogAmp(aValue: Boolean);
begin
   if (aValue <> FLogAmp) then
   begin
      FLogAmp := aValue;
      Invalidate;
   end;
end;

{-- TMMCustomMeter ------------------------------------------------------}
procedure TMMCustomMeter.SetDCOffset(Index,aValue: Integer);
begin
   case Index of
      0: if FDCOffsetL = aValue then exit else FDCOffsetL := -aValue;
      1: if FDCOffsetR = aValue then exit else FDCOffsetR := -aValue;
   end;
end;

{-- TMMCustomMeter ------------------------------------------------------}
function TMMCustomMeter.GetDCOffset(Index: Integer): integer;
begin
   case Index of
      0: Result := -FDCOffsetL;
      1: Result := -FDCOffsetR;
    else Result := 0; 
   end;
end;

{-- TMMCustomMeter ------------------------------------------------------}
Procedure TMMCustomMeter.RefreshPCMData(PCMData: Pointer);
Var
   i: integer;
   ReIndex: integer;
   BestValue, Value, DCOffs: integer;

Begin
   if FEnabled AND Visible then
   begin
      BestValue := 0;
      ReIndex := Ord(FChannel)-1;
      if (FBits = b8bit) then
         if (FMode = mMono) then
         for i := 0 to FSamples-1 do
         begin
            Value := ABS((PByteArray(PCMData)^[i]+FDCOffsetL-128) shl 8);
            if (Value > BestValue) then BestValue := Value;
         end
         else if (FChannel = chBoth) then
         for i := 0 to FSamples-1 do
         begin
            Value := ABS(((Word(PByteArray(PCMData)^[i+i]+FDCOffsetL)+PByteArray(PCMData)^[i+i+1]+FDCOffsetR)div 2-128) shl 8);
            if (Value > BestValue) then BestValue := Value;
         end
         else
         begin
            if (FChannel = chLeft) then
                DCOffs := FDCOffsetL
            else
                DCOffs := FDCOffsetR;

            for i := 0 to FSamples-1 do
            begin
               Value := ABS((PByteArray(PCMData)^[i+i+ReIndex]+DCOffs-128) shl 8);
               if (Value > BestValue) then BestValue := Value;
            end;
         end
      else
         if (FMode = mMono) then
         for i := 0 to FSamples-1 do
         begin
            Value := ABS(PSmallArray(PCMData)^[i]+FDCOffsetL);
            if (Value > BestValue) then BestValue := Value;
         end
         else if (FChannel = chBoth) then
         for i := 0 to FSamples-1 do
         begin
            Value := ABS((Long(PSmallArray(PCMData)^[i+i]+FDCOffsetL)+PSmallArray(PCMData)^[i+i+1]+FDCOffsetR)div 2);
            if (Value > BestValue) then BestValue := Value;
         end
         else
         begin
            if (FChannel = chLeft) then
                DCOffs := FDCOffsetL
            else
                DCOffs := FDCOffsetR;

            for i := 0 to FSamples-1 do
            begin
               Value := ABS(PSmallArray(PCMData)^[i+i+ReIndex]+DCOffs);
               if (Value > BestValue) then BestValue := Value;
            end;
         end;

      if (BestValue >= FRange) then PcmOverflow;

      SetData(BestValue);
   end;
end;

{-- TMMCustomMeter ------------------------------------------------------}
procedure TMMCustomMeter.SetData(SampleValue: integer);
var
   dbValue: Float;

begin
   SampleValue := abs(SampleValue);

   FPeakValue := SampleValue;

   if (SampleValue = 0) and (FData = 0) and not FRefresh then exit;

   if (FDecayMode <> dmNone) then
   begin
      inc(FDecayPtr);
      inc(FDecayCntAct);
      if (FDecayPtr >= FDecayCount) then FDecayPtr := 0;
      if (FDecayCntAct > FDecayCount) then FDecayCntAct := FDecayCount;

      { In decay mode, need to average the value }
      case Ord(FDecayMode) of
        1: begin
              FLastVal_F := FLastVal_F * FDecayFactor;
              if (SampleValue >= FLastVal_F) then FLastVal_F := SampleValue
              else SampleValue := Trunc(FLastVal_F);
           end;
        2: begin
	      FLastVal_F := FLastVal_F*FDecayFactor+(1-FDecayFactor)*SampleValue;
	      SampleValue := Floor(FLastVal_F);
           end;
        3: begin
              FLastVal := FLastVal + (SampleValue-FDataBuf[FDecayPtr]);
              FDataBuf[FDecayPtr] := SampleValue;
              SampleValue := FLastVal div FDecayCntAct;
           end;
      end;
   end;

   if FLogAmp then
   begin
      { add the gain and calc the actual db value }
      dbValue := Log10(MaxR(MulDiv32(SampleValue,FGain,8)/FRange,0.00001))*20;
      { now the scaling }
      SampleValue := Max(Round((dbValue-FSensitivy)*FRange/-FSensitivy),0);
   end
   else
   begin
      { calc the low limit (Sensivity(db) to sample value }
      dbValue := FRange/pow(10,-FSensitivy/20);
      { now the scaling }
      SampleValue := Max(Round((MulDiv32(SampleValue,FGain,8)-dbValue)*FRange/(FRange-dbValue)),0);
   end;

   if (SampleValue >= FRange) then
   begin
      GainOverflow;
      SampleValue := FRange;
   end;

   if (SampleValue > FPeak) AND FShowPeak then
   begin
      FRefresh := True;
      FPeak := SampleValue;                         {start a new peak timer }
      FPeakCounter := 2*FPeakDelay+1;
   end;

   if (SampleValue <> FData) or FRefresh then
   begin
      FRefresh := False;
      FData := SampleValue;
      if FEnabled and Visible then
         FastDraw;
   end;
end;

{-- TMMCustomMeter ------------------------------------------------------}
procedure TMMCustomMeter.SetValue(aValue: integer);
begin
   SetData(Round(MinMax(aValue,0,100)*FRange/100));
end;

{-- TMMCustomMeter ------------------------------------------------------}
function TMMCustomMeter.GetValue: integer;
begin
   if FData = 0 then
      Result := 0
   else if not FLogAmp then
      Result := Round(FData * VALUERANGE / FRange)
   else
      Result := Round(pow(10,(FSensitivy-FSensitivy*FData/FRange)/20)
                          * 8 / FGain * VALUERANGE);
end;

{-- TMMCustomMeter ------------------------------------------------------}
procedure TMMCustomMeter.CMTextChanged(var Message: TMessage);
begin
   Invalidate;
end;

{-- TMMCustomMeter ------------------------------------------------------}
function TMMCustomMeter.GetPalette: HPALETTE;
begin
   if not FBackBitmap.Empty then Result := FBackBitmap.Palette
   else Result := 0;
end;

{-- TMMCustomMeter ------------------------------------------------------}
procedure TMMCustomMeter.DrawText;
var
   aRect: TRect;
   FontHeight: Integer;
   Text: PChar;

begin
   with FOffBitmap.Canvas do
   begin
      if (Caption <> '') then
      begin
         Text := StrAlloc(Length(Caption)+1);
         try
            StrPCopy(Text, Caption);
            Brush.Style := bsClear;
            Font := Self.Font;
            FontHeight := TextHeight('W');
            with aRect do
            begin
               Left := 0;
               Right := FWidth;
               Bottom := FHeight - FHeight div 16;
               Top := Bottom - FontHeight;
            end;
{$IFDEF WIN32}
            Windows.DrawText(Handle, Text, StrLen(Text), aRect, (DT_EXPANDTABS or
                             DT_VCENTER or DT_CENTER));
{$ELSE}
            WinProcs.DrawText(Handle, Text, StrLen(Text), aRect, (DT_EXPANDTABS or
                              DT_VCENTER or DT_CENTER));
{$ENDIF}
         finally
            StrDispose(Text);
         end;
      end;
   end;
end;

{-- TMMCustomMeter ------------------------------------------------------}
procedure TMMCustomMeter.ComputeNeedleEnd(var pt: TPoint; Value, Radius: integer);
var
   Angle, StartAngle, EndAngle: Float;

begin
   StartAngle := M_Pi * (180 - FScaleAngle) / 360;
   EndAngle := M_Pi - StartAngle;
   Angle := StartAngle + (EndAngle-StartAngle) * Value / FRange;
   pt.X := FWidth div 2 - Round(Radius*Cos(Angle));
   pt.Y := FHeight + FNeedleOffSet - Round(Radius*Sin(Angle));
end;

{-- TMMCustomMeter ------------------------------------------------------}
procedure TMMCustomMeter.DrawBackGround;
var
   Radius, i: integer;
   ptStart,ptEnd: TPoint;
   CurValue: integer;
   Volume: integer;
   dbValue: Float;

begin
   with FOffBitmap.Canvas do
   begin
      if not FBackBitmap.Empty then
      begin
         StretchDraw(Rect(0,0,FWidth,FHeight), FBackBitmap);
      end
      else
      begin
         { clear background }
         Brush.Color := Color;
         FillRect(Rect(0,0,FWidth,FHeight));
      end;

      if FDrawScale then
      begin
         { Draw the scale }
         Radius := FHeight + FNeedleOffset - FTopSpace;
         Pen.Width := 1;
         Brush.Style := bsClear;
         Font.Name := 'Small Fonts';
         Font.Size := 6;
         Font.Color := Self.Font.Color;
         Font.Style := [];
         if FScaleTicks > 1 then
         for i := 0 to FScaleTicks-1 do
         begin
            CurValue := MulDiv32(FRange,i,FScaleTicks-1);

            if FScaleOrigin = soInner then
            begin
               if (FLargeTicks=0)or(i=FScaleTicks-1)or(i mod FLargeTicks=0) then
                   ComputeNeedleEnd(ptStart, CurValue, Radius-2)
               else
                   ComputeNeedleEnd(ptStart, CurValue, (Radius-2)-FScaleHeight2+FScaleHeight1);

               ComputeNeedleEnd(ptEnd, CurValue, (Radius-2)-FScaleHeight2);
            end
            else
            begin
               ComputeNeedleEnd(ptStart, CurValue, (Radius-2));

               if (FLargeTicks=0)or(i=FScaleTicks-1)or(i mod FLargeTicks=0) then
                   ComputeNeedleEnd(ptEnd, CurValue, (Radius-2)-FScaleHeight2)
               else
                   ComputeNeedleEnd(ptEnd, CurValue, (Radius-2)-FScaleHeight2+FScaleHeight1);
            end;

            if (CurValue > FPoint2*FRange/100) then Pen.Color := FScale3Color
            else if (CurValue > FPoint1*FRange/100) then Pen.Color := FScale2Color
            else Pen.Color := FScale1Color;

            MoveTo(ptStart.X, ptStart.Y);
            LineTo(ptEnd.X, ptEnd.Y);

            if (FTextTicks > 0) and (i mod FTextTicks=0) then
            begin
               ComputeNeedleEnd(ptEnd, CurValue, Radius-2);

               if FLogAmp then
               begin
                  Volume := Muldiv32(FScaleTicks-1-i,FSensitivy,FScaleTicks-1)
               end
               else
               begin
                  dbValue := FRange/pow(10,-FSensitivy/20);
                  Volume := Round(Log10(((i*(FRange-dbValue)/(FScaleTicks-1))+dbValue)/FRange)*20)
               end;

               TextOut(ptEnd.X-(TextWidth(IntToStr(Volume))-TextWidth(IntToStr(abs(Volume)))div 2)+1,
                       ptEnd.Y-TextHeight('0')-3,IntToStr(Volume));
            end;
         end;
      end;
   end;
end;

{-- TMMCustomMeter ------------------------------------------------------}
procedure TMMCustomMeter.DrawNeedle;
var
   ptEnd: TPoint;
   Radius : integer;

begin
   with FOffBitmap.Canvas do
   begin
      Radius := FHeight + FNeedleOffset - FTopSpace;
      if FShowPeak then
      begin
         { Compute the new peak needle position }
         ComputeNeedleEnd(ptEnd, FPeak, Radius);

         { Draw the peak needle }
         Pen.Color := FPeakColor;
         Pen.Width := FNeedleWidth;
         MoveTo(FWidth div 2, FHeight + FNeedleOffset);
         LineTo(ptEnd.X, ptEnd.Y);
      end;

      { Compute the new needle position }
      ComputeNeedleEnd(ptEnd, FData, Radius);

      { Draw the scale needle }
      Pen.Color := FNeedleColor;
      Pen.Width := FNeedleWidth;
      MoveTo(FWidth div 2, FHeight + FNeedleOffset);
      LineTo(ptEnd.X, ptEnd.Y);
   end;
end;

{-- TMMCustomMeter ------------------------------------------------------}
procedure TMMCustomMeter.DrawMeter(FastDraw: Boolean);
begin
   if not FastDraw then
   begin                           { Clear DIB background or draw bitmap }
      DrawBackGround;
                                                      { draw the caption }
      DrawText;
      FSaveBitmap.Canvas.Draw(0,0,FOffBitmap);         { save background }
   end
   else
   begin
      FOffBitmap.Canvas.Draw(0,0,FSaveBitmap);      { restore background }
   end;

   DrawNeedle;                                        { draw the needles }
                                                        { copy to screen }
   Canvas.CopyRect(BeveledRect,FOffBitmap.Canvas, Rect(0,0,FWidth,FHeight));

   if assigned(FOnPostPaint) then FOnPostPaint(Self);
end;

{-- TMMCustomMeter ------------------------------------------------------}
Procedure TMMCustomMeter.Paint;
begin
   { draw the bevel }
   Bevel.PaintBevel(Canvas,ClientRect,True);
   { and now the meter }
   DrawMeter(False);

   {$IFDEF BUILD_ACTIVEX}
   if Selected then
   begin
      Canvas.Brush.Style := bsClear;
      Canvas.Pen.Color   := clRed;
      Canvas.Rectangle(0,0,Width,Height);
      Canvas.Brush.Style := bsSolid;
   end;
   {$ENDIF}
end;

{-- TMMCustomMeter ------------------------------------------------------}
procedure TMMCustomMeter.FastDraw;
var
  DC: HDC;
  Control: TWinControl;

begin
   {$IFDEF BUILD_ACTIVEX}
   Control := Self;
   {$ELSE}
   Control := Parent;
   {$ENDIF}

   if Visible and (Control <> nil) and Control.HandleAllocated then
   begin
      DC := GetDC(Control.Handle);
      try
        {$IFNDEF BUILD_ACTIVEX}
        if RectVisible(DC, Rect(Left, Top, Left + Width, Top + Height)) then
        begin
           MoveWindowOrg(DC, Left, Top);
           IntersectClipRect(DC, 0, 0, Width, Height);
        {$ELSE}
        if RectVisible(DC, Rect(0, 0, Width, Height)) then
        begin
        {$ENDIF}
           Canvas.Handle := DC;
           DrawMeter(True);
        end;

      finally
        Canvas.Handle := 0;
        ReleaseDC(Control.Handle, DC);
      end;
  end;
end;

end.

