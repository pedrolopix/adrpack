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
{=  $Date: 04.11.98 - 00:51:59 $                                        =}
{========================================================================}
unit MMScroll;

{$I COMPILER.INC}

interface

uses
{$IFDEF WIN32}
  Windows,
{$ELSE}
  WinProcs,
  WinTypes,
{$ENDIF}
  SysUtils,
  Messages,
  Classes,
  Graphics,
  Controls,
  ExtCtrls,
  MMObj,
  MMUtils,
  MMString,
  MMMulDiv;

type
  TMMScrollPanelKind   = (spHorizontal, spVertical);
  TMMScrollShiftKind   = (sknone, skleft, skright, skboth, skJump);
  TMMScrollChangeEvent = procedure(Sender : TObject; Min, Max : longint) of object;

  {-- TMMScrollPanel ----------------------------------------------------}
  TMMScrollPanel = class(TMMGraphicControl)
  private
    FRangeMin      : Longint;
    FRangeMax      : Longint;
    FSliderMin     : Longint;
    FSliderMax     : Longint;
    FSizeable      : Boolean;
    FSliderColor   : TColor;
    FSliderDown    : Boolean;
    FLastLoc       : integer;
    FLocator       : Longint;
    FLocColor      : TColor;
    FSliderLight   : TColor;
    FSliderShadow  : TColor;
    FKind          : TMMScrollPanelKind;
    FShiftOffset   : Longint;
    FShift         : TMMScrollShiftKind;
    FLastMin,
    FLastMax       : Longint;

    FOnTrack       : TMMScrollChangeEvent; { action: slider was moved       }
    FOnTrackSize   : TMMScrollChangeEvent; { action: slider was resized     }
    FOnTrackEnd    : TMMScrollChangeEvent; { action: any action is done     }

    procedure SetRangeMin(Value: Longint);
    procedure SetRangeMax(Value: Longint);
    procedure SetSliderMin(Value: Longint);
    procedure SetSliderMax(Value: Longint);
    procedure SetSliderBoth(Min, Max: Longint);   { fuer Aufrufe von innen }
    procedure SetSliderDown(Value: Boolean);
    procedure SetSliderColor(Value: TColor);
    procedure SetSliderLight(Value: TColor);
    procedure SetSliderShadow(Value: TColor);
    procedure SetLocator(Value : Longint);
    procedure SetLocColor(Value : TColor);
    procedure SetKind(Value: TMMScrollPanelKind);
    property  SliderDown: Boolean read FSliderDown write SetSliderDown;
    function  PixelTo_X(X,Y: integer): Longint;
    function  X_ToPixel(X_Value: Longint): integer;
    function  MouseAction(X, Y: integer): TMMScrollShiftKind;
    procedure Pixel(var PixMin, PixMax: integer);
    procedure DrawLocator(aCanvas: TCanvas; var LastLoc: integer);
    procedure CMTextChanged(var Message: TMessage); message CM_TEXTCHANGED;

  protected
    procedure Track; dynamic;
    procedure TrackEnd; dynamic;
    procedure DblClick; override;
    procedure MouseDown(Button: TMouseButton; Shift: TShiftState;
                        X,Y: integer); override;
    procedure MouseUp(Button : TMouseButton; Shift: TShiftState;
                      X,Y: integer); override;
    procedure MouseMove(Shift: TShiftState; X,Y: integer); override;

  public
    constructor Create(AOwner : TComponent); override;
    destructor Destroy; override;
    procedure Paint; override;

    procedure SetSliderAll(Min, Max: Longint);
    procedure SetRangeAll(Min, Max: Longint);

  published
    property OnTrack: TMMScrollChangeEvent read FOnTrack write FOnTrack;
    property OnTrackEnd: TMMScrollChangeEvent read FOnTrackEnd write FOnTrackend;
    property OnTrackSize: TMMScrollChangeEvent read FOnTrackSize write FOnTrackSize;

    property Align;
    property Bevel;
    property Color;
    property Enabled;
    property Font;
    property ShowHint;
    property Visible;
    property Width default 100;
    property Height default 22;
    property Caption;
    property ParentFont;
    property ParentColor;
    property ParentShowHint;
    property Kind: TMMScrollPanelKind read FKind write SetKind default spHorizontal;
    property RangeMin: Longint read FRangeMin write SetRangeMin default 0;
    property RangeMax: Longint read FRangeMax write SetRangeMax default 1000;
    property Sizeable: Boolean read FSizeable write FSizeable default True;
    property SliderMin: Longint read FSliderMin write SetSliderMin default 200;
    property SliderMax: Longint read FSliderMax write SetSliderMax default 500;
    property Locator: Longint read FLocator write SetLocator default -1;
    property LocatorColor: TColor read FLocColor write SetLocColor default clYellow;
    property SliderColor: TColor read FSliderColor write SetSliderColor default clBtnFace;
    property SliderLight: TColor read FSliderLight write SetSliderLight default clBtnHighLight;
    property SliderShadow: TColor read FSliderShadow write SetSliderShadow default clBlack;
  end;

implementation

const
     Griff = 4;
     MinPixel = 15;

{== TMMScrollPanel ======================================================}
constructor TMMScrollPanel.Create(AOwner: TComponent);
begin
   inherited Create(AOwner);

   ControlStyle := ControlStyle - [csSetCaption];

   Bevel.BorderSpace := 1;
   Bevel.BorderSpaceColor := clBtnFace;

   Caption := '';
   FRangeMin := 0;
   FRangeMax := 1000;
   FSliderMin := 200;
   FSliderMax := 500;
   FKind := spHorizontal;
   FLastLoc := -1;
   FLocator := -1;
   FLocColor := clYellow;
   FSliderColor := clBtnFace;
   FSliderLight := clBtnHighLight;
   FSliderShadow:= clBlack;
   FShift := sknone;
   FSizeable := True;
   Width := 100;
   Height := 22;

   ErrorCode := ComponentRegistered(InitCode, Self, ClassName);
   if (ErrorCode <> 0) then RegisterFailed(InitCode, Self , ClassName);
end;

{-- TMMScrollPanel ------------------------------------------------------}
destructor TMMScrollPanel.Destroy;
begin

   inherited destroy;
end;

{-- TMMScrollPanel ------------------------------------------------------}
function TMMScrollPanel.X_ToPixel(X_Value: longint): integer;
begin
   if FKind = spHorizontal then
      Result := Limit(BevelExtend+MulDiv32(X_Value-FRangeMin,(Width-2*BevelExtend)-1,FRangeMax-FRangeMin),-32700,32700)
   else
      Result := Limit(BevelExtend+MulDiv32(X_Value-FRangeMin,(Height-2*BevelExtend)-1,FRangeMax-FRangeMin),-32700,32700);
end;

{bekommt X,Y , damit FKind intern berücksichtigt werden kann}
{-- TMMScrollPanel ------------------------------------------------------}
function TMMScrollPanel.PixelTo_X(X,Y: integer): Longint;
begin
   if FKind = spHorizontal then
      Result := MulDiv32(X-BevelExtend,FRangeMax-FRangeMin,(Width-2*BevelExtend)-1)+FRangeMin
   else
      Result := MulDiv32(Y-BevelExtend,FRangeMax-FRangeMin,(Height-2*BevelExtend)-1)+FRangeMin;
end;

{-- TMMScrollPanel ------------------------------------------------------}
procedure TMMScrollPanel.SetSliderDown(Value: Boolean);
begin
   if Value <> FSliderDown then
   begin
      FSliderDown := Value;
      Invalidate;
   end;
end;

{-- TMMScrollPanel ------------------------------------------------------}
procedure TMMScrollPanel.SetRangeMin(Value: Longint);
begin
   SetRangeAll(Value, FRangeMax);
end;

{-- TMMScrollPanel ------------------------------------------------------}
procedure TMMScrollPanel.SetRangeMax(Value: Longint);
begin
   SetRangeAll(FRangeMin, Value);
end;

{-- TMMScrollPanel ------------------------------------------------------}
procedure TMMScrollPanel.SetRangeAll(Min, Max: Longint);
begin
   if Min > Max then SwapLong(Min, Max);
   if (Min <> FRangeMin) or (Max <> FRangeMax) then
   begin
      FRangeMin := Min;
      FRangeMax := Max;
      SetSliderAll(MMUtils.Max(FSliderMin,FRangeMin),
                   MMUtils.Min(FSliderMax,FRangeMax));
      Invalidate;
   end;
   {$IFDEF WIN32}
   {$IFDEF TRIAL}
   {$DEFINE _HACK1}
   {$I MMHACK.INC}
   {$ENDIF}
   {$ENDIF}
end;

{-- TMMScrollPanel ------------------------------------------------------}
procedure TMMScrollPanel.SetSliderMin(Value: Longint);
begin
   SetSliderAll(Value,FSliderMax);
end;

{-- TMMScrollPanel ------------------------------------------------------}
procedure TMMScrollPanel.SetSliderMax(Value: Longint);
begin
   SetSliderAll(FSliderMin,Value);
end;

{-- TMMScrollPanel ------------------------------------------------------}
procedure TMMScrollPanel.SetSliderAll(Min, Max: Longint);
begin
   if (Min <> FSliderMin) or (Max <> FSliderMax) then
   begin
      SetSliderBoth(Min, Max);
      TrackEnd;
   end;
end;

{-- TMMScrollPanel ------------------------------------------------------}
procedure TMMScrollPanel.SetSliderBoth(Min, Max: Longint);
begin
   { waehrend Tracking }
   if Min > Max then SwapLong(Min, Max);
   if Min = Max then
   begin
      if Max = FRangeMax then Dec(Max)
      else inc(Min);
   end;

   if (Min <> FSliderMin) or (Max <> FSliderMax) then
   begin
      FSliderMax := Limit(Max, FRangeMin, FRangeMax);
      FSliderMin := Limit(Min, FRangeMin, FRangeMax);
      Refresh;
   end;
end;

{-- TMMScrollPanel ------------------------------------------------------}
procedure TMMScrollPanel.SetKind(Value: TMMScrollPanelKind);
var
   Temp: integer;

begin
   if Value <> FKind then
   begin
      FKind := Value;
      if ((FKind = spHorizontal) and (Height > Width)) or
         ((FKind = spVertical) and (Height < Width)) then
      begin
         Temp := Width;
         Width := Height;                        { swap Width and Height }
         Height := Temp;
      end;
      Invalidate;
   end;
   {$IFDEF WIN32}
   {$IFDEF TRIAL}
   {$DEFINE _HACK2}
   {$I MMHACK.INC}
   {$ENDIF}
   {$ENDIF}
end;

{-- TMMScrollPanel ------------------------------------------------------}
procedure TMMScrollPanel.SetLocColor(Value: TColor);
begin
   if (Value <> FLocColor) then
   begin
      FLocColor := Value;
      Invalidate;
   end;
end;

{-- TMMScrollPanel ------------------------------------------------------}
procedure TMMScrollPanel.SetSliderColor(Value: TColor);
begin
   if Value <> FSliderColor then
   begin
      FSliderColor := Value;
      Invalidate;
   end;
end;

{-- TMMScrollPanel ------------------------------------------------------}
procedure TMMScrollPanel.SetSliderLight(Value: TColor);
begin
   if Value <> FSliderLight then
   begin
      FSliderLight := Value;
      Invalidate;
   end;
end;

{-- TMMScrollPanel ------------------------------------------------------}
procedure TMMScrollPanel.SetSliderShadow(Value: TColor);
begin
   if Value <> FSliderShadow then
   begin
      FSliderShadow := Value;
      Invalidate;
   end;
end;

{-- TMMScrollPanel ------------------------------------------------------}
procedure TMMScrollPanel.Pixel(var PixMin, PixMax: integer);
var
   VirtualPixel : integer;

begin
   PixMin := X_ToPixel(FSliderMin);
   PixMax := X_ToPixel(FSliderMax);
   VirtualPixel := PixMax - PixMin;
   if VirtualPixel >= MinPixel then exit;        { Breite ist o.k. }

   PixMin := Limit(PixMin-(MinPixel-VirtualPixel) div 2,
             X_ToPixel(FRangeMin),X_ToPixel(FRangeMax)-MinPixel);
   PixMax := Limit(PixMax+(MinPixel-VirtualPixel) div 2,
             X_ToPixel(FRangeMin)+MinPixel,X_ToPixel(FRangeMax));
end;

{-- TMMScrollPanel ------------------------------------------------------}
procedure TMMScrollPanel.Track;
begin
   if not (csLoading in ComponentState) and
      not (csReading in ComponentState) then
   begin
      if (FShift = skLeft) or (FShift = skRight) then
      begin
         if Assigned(FOnTrackSize) then FOnTrackSize(Self,SliderMin,SliderMax);
      end
      else
         if Assigned(FOnTrack) then FOnTrack(Self,SliderMin,SliderMax);
      end;
end;

{-- TMMScrollPanel ------------------------------------------------------}
procedure TMMScrollPanel.TrackEnd;
begin
   if not (csLoading in ComponentState) and
      not (csReading in ComponentState) then
      if Assigned(FOnTrackEnd) then FOnTrackEnd(Self,SliderMin,SliderMax);
end;

{-- TMMScrollPanel ------------------------------------------------------}
procedure TMMScrollPanel.SetLocator(Value: Longint);
begin
   if (Value <> FLocator) then
   begin
      FLocator := Value;
      if (X_ToPixel(FLocator) <> FLastLoc) then
      begin
         DrawLocator(Canvas, FLastLoc);
      end;
   end;
end;

{-- TMMScrollPanel ------------------------------------------------------}
function TMMScrollPanel.MouseAction(X, Y: integer): TMMScrollShiftKind;
var
   PixMin, PixMax : integer;
begin
   Pixel(PixMin, PixMax);
   if FKind = spVertical then
     X := Y;
   if inrange(X, PixMin, PixMin+Griff) and FSizeable then
      Result := skLeft
   else if inrange(X, PixMax-Griff, PixMax) and FSizeable then
      Result := skRight
   else if inrange(X, PixMin, PixMax) then
      Result := skBoth
   else if inRange(X,X_ToPixel(FRangeMin),X_ToPixel(FRangeMax)) then
      Result := skJump
   else
      Result := skNone;
end;

{-- TMMScrollPanel ------------------------------------------------------}
procedure TMMScrollPanel.MouseDown(Button: TMouseButton; Shift: TShiftState; X,Y : integer);
begin
   if (Button <> mbLeft) or (ssDouble in Shift) then exit;
   FShift := MouseAction(X, Y);
   if FShift = skRight then
      FShiftOffset := FSliderMax-PixelTo_X(X,Y)
   else
      FShiftOffset := PixelTo_X(X,Y)-FSliderMin;

   if (FShift = skBoth) and ((SliderMin > RangeMin) or (SliderMax < RangeMax)) then
      SliderDown := True
   else if FShift = skJump then
   begin
      SetSliderAll(limit(PixelTo_X(X, Y) - (FSliderMax-FSliderMin) div 2,
                   FRangeMin, FRangeMax - (FSliderMax - FSliderMin)),
                   limit(PixelTo_X(X, Y) + (FSliderMax-FSliderMin) div 2,
                   FRangeMin + (FSliderMax - FSliderMin), FRangeMax));
   end;

   inherited MouseDown(Button, Shift, X,Y);
end;


{-- TMMScrollPanel ------------------------------------------------------}
procedure TMMScrollPanel.MouseMove(Shift: TShiftState; X,Y: integer);
var
   xv, mi, ma : longint;

begin
   case MouseAction(X,Y) of
      skLeft,
      skRight:
      begin
         if FKind = spHorizontal then Cursor := crSizeWE
         else Cursor := crSizeNS;
      end;
     else Cursor := crDefault;
   end;

   xv := Max(PixelTo_X(MinPixel,MinPixel) - PixelTo_X(0,0),1);

   if FShift = skBoth then
   begin
      mi := limit(PixelTo_X(X,Y)-FShiftOffset,FRangeMin, FRangeMax-FSliderMax+FSliderMin);
      ma := mi + FSliderMax-FSliderMin;
      SetSliderBoth(mi, ma);
      Track;
   end
   else if FShift = skLeft then
   begin
      SetSliderBoth(Limit(PixelTo_X(X,Y)-FShiftOffset, FRangeMin,
                    FSliderMax - xv), FSliderMax);
      Track;
   end
   else if FShift = skRight then
   begin
      SetSliderBoth(FSliderMin, Limit(PixelTo_X(X,Y)+FShiftOffset,
                    FSliderMin + xv, FRangeMax));
      Track;
   end;

   inherited MouseMove(Shift, X, Y);
end;

{-- TMMScrollPanel ------------------------------------------------------}
procedure TMMScrollPanel.MouseUp(Button : TMouseButton; Shift: TShiftState; X,Y : integer);
begin
   if Button = mbLeft then
   begin
      FShift := sknone;
      SliderDown := false;
      TrackEnd;
   end;

   inherited MouseUp(Button, Shift, X,Y);
end;

{-- TMMScrollPanel ------------------------------------------------------}
procedure TMMScrollPanel.DblClick;
var
   aPos : TPoint;

begin
   if FSizeable then
   begin
      GetCursorPos(aPos);
      aPos := ScreenToClient(aPos);
      if Mouseaction(aPos.X, aPos.Y) = skBoth then
      begin
         if (SliderMin=FRangeMin) and (SliderMax=FRangeMax) then
         begin
            if (FLastMin<>0) or (FlastMax<>0) then
            begin
               SetSliderAll(FlastMin,FLastMax);
               FlastMin := 0; FLastMax := 0;
            end;
         end
         else
         begin
            FLastmin := FSliderMin; FLastMax := FSliderMax;
            SetSliderAll(FRangeMin, FRangeMax);
         end;
      end;
   end;

   inherited DblClick;

   {$IFDEF WIN32}
   {$IFDEF TRIAL}
   {$DEFINE _HACK3}
   {$I MMHACK.INC}
   {$ENDIF}
   {$ENDIF}
end;

{-- TMMScrollPanel ------------------------------------------------------}
procedure TMMScrollPanel.DrawLocator(aCanvas: TCanvas; var LastLoc: integer);
var
   Loc: integer;

begin
   if not (csDesigning in ComponentState) and not Visible then exit;

   if (FLocator >= 0) then
       Loc := X_ToPixel(FLocator)
   else
       Loc := FLocator;

   with aCanvas do
   begin
      Pen.Width := 1;
      Pen.Mode := pmXor;
      Pen.Color := FLocColor;
      { alten Locator löschen }
      if (LastLoc <> -1) then
      begin
         if FKind = spHorizontal then
         begin
            MoveTo(LastLoc,BevelExtend+1);
            LineTo(LastLoc,Height-(BevelExtend+1));
         end
         else
         begin
            MoveTo(BevelExtend+1,LastLoc);
            LineTo(Width-(BevelExtend+1),LastLoc);
         end;
      end;

      if inRange(Loc,BevelExtend,Width-BevelExtend-1) then
      begin
         { neuen Locator zeicnen }
         if FKind = spHorizontal then
         begin
            MoveTo(Loc,BevelExtend+1);
            LineTo(Loc,Height-(BevelExtend+1));
         end
         else
         begin
            MoveTo(BevelExtend+1,Loc);
            LineTo(Width-(BevelExtend+1),Loc);
         end;
         LastLoc := Loc;
      end
      else LastLoc := -1;
      Pen.Mode := pmCopy;
   end;
end;

{-- TMMScrollPanel ------------------------------------------------------}
procedure TMMScrollPanel.CMTextChanged(var Message: TMessage);
begin
   Invalidate;
end;

{-- TMMScrollPanel ------------------------------------------------------}
procedure TMMScrollPanel.Paint;
var
   R : TRect;
   Pixmax, Pixmin : integer;
   tlen: integer;


begin
   { draw the Bevel }
   R := Bevel.PaintBevel(Canvas, ClientRect, True);
   with Canvas do
   begin
      Brush.Color := Color;
      Brush.Style := bsSolid;
      FillRect(R);

      Pixel(PixMin, PixMax);
      if FKind = spHorizontal then
         R := Rect(PixMin,BevelExtend,PixMax+1,Height-BevelExtend)
      else
         R := Rect(BevelExtend,PixMin,Width-BevelExtend,PixMax+1);

      Pen.Mode := pmCopy;
      Pen.Width := 1;
      if SliderDown then
         Frame3D(Canvas,R,FSliderShadow,FSliderLight,1)
      else
         Frame3D(Canvas,R,FSliderLight,FSliderShadow,1);
      Brush.Color := FSliderColor;
      FillRect(R);

      if (Caption <> '') and (FKind = spHorizontal) then
      begin
         Font := Self.Font;
         tlen := TextWidth(Caption);
         if tlen < PixMax-PixMin-4 then
            TextOut(PixMin + (PixMax-PixMin-tlen) div 2,
                    (Height-TextHeight(Caption)) div 2, Caption);
      end;

      FLastLoc := -1;
      DrawLocator(Canvas,FLastLoc);
   end;
end;

end.



