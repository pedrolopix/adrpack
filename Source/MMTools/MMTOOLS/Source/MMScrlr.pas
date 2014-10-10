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
{=  $Date: 06.09.98 - 14:39:46 $                                        =}
{========================================================================}
unit MMScrlr;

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
    Classes,
    Controls,
    Graphics,
    Forms,
    Messages,
    MMSystem,
    MMObj,
    MMUtils,
    MMDIBCv,
    MMTimer;

type
    TMMDrawBackGround   = procedure(Sender: TObject; DIB: TMMDIBCanvas; Rect: TRect) of object;
    TMMEndNotifyEvent   = procedure(Sender: TObject; var Reset: Boolean) of object;
    TMMHorizPos         = (hpLeftLeft,hpLeftRight,hpCenter,hpRightLeft,hpRightRight,hpUser);
    TMMVertPos          = (vpTopTop,vpTopBottom,vpCenter,vpBottomTop,vpBottomBottom,vpUser);

const
    {$IFDEF CBUILDER3} {$EXTERNALSYM defAutoSize } {$ENDIF}
    defAutoSize     = True;
    {$IFDEF CBUILDER3} {$EXTERNALSYM defAlignment } {$ENDIF}
    defAlignment    = taCenter;
    {$IFDEF CBUILDER3} {$EXTERNALSYM defAutoScroll } {$ENDIF}
    defAutoScroll   = False;
    {$IFDEF CBUILDER3} {$EXTERNALSYM defScrollSpeed } {$ENDIF}
    defScrollSpeed  = 100;
    {$IFDEF CBUILDER3} {$EXTERNALSYM defScrollStepX } {$ENDIF}
    defScrollStepX  = 0;
    {$IFDEF CBUILDER3} {$EXTERNALSYM defScrollStepY } {$ENDIF}
    defScrollStepY  = 0;
    {$IFDEF CBUILDER3} {$EXTERNALSYM defHorizStart } {$ENDIF}
    defHorizStart   = hpCenter;
    {$IFDEF CBUILDER3} {$EXTERNALSYM defHorizEnd } {$ENDIF}
    defHorizEnd     = hpCenter;
    {$IFDEF CBUILDER3} {$EXTERNALSYM defVertStart } {$ENDIF}
    defVertStart    = vpCenter;
    {$IFDEF CBUILDER3} {$EXTERNALSYM defVertEnd } {$ENDIF}
    defVertEnd      = vpCenter;
    {$IFDEF CBUILDER3} {$EXTERNALSYM defWidth } {$ENDIF}
    defWidth        = 100;
    {$IFDEF CBUILDER3} {$EXTERNALSYM defHeight } {$ENDIF}
    defHeight       = 100;

type
    {-- TMMCustomScroller --------------------------------------------------}
    TMMCustomScroller   = class(TMMDIBGraphicControl)
    private
        FHandle          : THandle;
        FLastTime        : Longint;
        FAutoScroll      : Boolean;
        FTimerId         : LongInt;
        FScrollSpeed     : Integer;
        FScrollStepX     : Integer;
        FScrollStepY     : Integer;
        FStartPosX       : Integer;
        FStartPosY       : Integer;
        FEndPosX         : Integer;
        FEndPosY         : Integer;
        FHorizStart      : TMMHorizPos;
        FHorizEnd        : TMMHorizPos;
        FVertStart       : TMMVertPos;
        FVertEnd         : TMMVertPos;
        FText            : TStringList;
        FTextHeight      : integer;
        FTextWidth       : integer;
        FAutoSize        : Boolean;
        FScrollPosX      : Integer;
        FScrollPosY      : Integer;
        FAlignment       : TAlignment;
        FClientRect      : TRect;
        FOnBeginX        : TNotifyEvent;
        FOnBeginY        : TNotifyEvent;
        FOnEndX          : TMMEndNotifyEvent;
        FOnEndY          : TMMEndNotifyEvent;
        FOnStep          : TNotifyEvent;
        FOnDrawBackGround: TMMDrawBackGround;

        FTempAutoScroll  : Boolean;
        FInUpdate        : Boolean;
        FMessageDone     : Boolean;

        procedure SetText(Value: TStrings);
        function  GetText : TStrings;
        procedure TextChanged(Sender: TObject);
        procedure SetAutoSize(Value: Boolean);
        procedure SetScrollPos(Index: Integer; Value: Integer);
        function  StoreScrollPos(Index: Integer): Boolean;
        function  GetTextHeight: Integer;
        function  GetTextWidth: Integer;
        procedure SetAlignment(Value: TAlignment);
        procedure SetAutoScroll(Value: Boolean);
        procedure SetScrollSpeed(Value: Integer);
        procedure SetScrollStep(Index: Integer; Value: Integer);
        procedure SetStartPos(Index: Integer; Value: Integer);
        procedure SetEndPos(Index: Integer; Value: Integer);
        function  GetStartPos(Index: Integer): Integer;
        function  GetEndPos(Index: Integer): Integer;
        function  StoreStartPos(Index: Integer): Boolean;
        function  StoreEndPos(Index: Integer): Boolean;
        procedure SetHorizStart(Value: TMMHorizPos);
        procedure SetHorizEnd(Value: TMMHorizPos);
        procedure SetVertStart(Value: TMMVertPos);
        procedure SetVertEnd(Value: TMMVertPos);
        procedure TimerProc(var Msg: TMessage);
        procedure CMFontChanged(var Message: TMessage); message CM_FONTCHANGED;
        procedure UpdateControl;
        procedure UpdateFont;

    protected
        procedure Changed; override;
        procedure SetBounds(ALeft, ATop, AWidth, AHeight: Integer);override;
        procedure Loaded; override;
        procedure DoAutoSize;
        procedure Paint; override;

        procedure DrawText;
        procedure DrawScroller(Back: Boolean);

        procedure BeginScroll(Index: Integer); virtual;
        procedure DoBegin(Index: Integer); dynamic;
        function  EndScroll(Index: Integer) : Boolean; virtual;
        function  DoEnd(Index: Integer): Boolean; dynamic;
        procedure StepScroll; virtual;
        procedure DoStep; dynamic;

        function HorizPos(Pos: TMMHorizPos; Pix: Integer): Integer;
        function VertPos(Pos: TMMVertPos; Pix: Integer): Integer;

    public
        constructor Create(AOwner: TComponent); override;
        destructor  Destroy; override;

        procedure DrawBackGround; override;
        procedure UpdateScrollPos;
        procedure ResetScrollPos;

    protected
        property OnDrawBackGround: TMMDrawBackGround read FOnDrawBackGround write FOnDrawBackGround;
        property OnBeginX: TNotifyEvent read FOnBeginX write FOnBeginX;
        property OnBeginY: TNotifyEvent read FOnBeginY write FOnBeginY;
        property OnEndX: TMMEndNotifyEvent read FOnEndX write FOnEndX;
        property OnEndY: TMMEndNotifyEvent read FOnEndY write FOnEndY;
        property OnStep: TNotifyEvent read FOnStep write FOnStep;

        property TextHeight: integer read FTextHeight;
        property TextWidth: integer read FTextWidth;

        property Width default defWidth;
        property Height default defHeight;

        property AutoSize: Boolean read FAutoSize write SetAutoSize default defAutoSize;
        property Text: TStrings read GetText write SetText;
        property ScrollPosX: Integer index 0 read FScrollPosX write SetScrollPos stored StoreScrollPos;
        property ScrollPosY: Integer index 1 read FScrollPosY write SetScrollPos stored StoreScrollPos;
        property Alignment: TAlignment read FAlignment write SetAlignment default defAlignment;
        property AutoScroll: Boolean read FAutoScroll write SetAutoScroll default defAutoScroll;
        property ScrollSpeed: Integer read FScrollSpeed write SetScrollSpeed default defScrollSpeed;
        property ScrollStepX: Integer index 0 read FScrollStepX write SetScrollStep default defScrollStepX;
        property ScrollStepY: Integer index 1 read FScrollStepY write SetScrollStep default defScrollStepY;
        property StartPosX: Integer index 0 read GetStartPos write SetStartPos stored StoreStartPos;
        property StartPosY: Integer index 1 read GetStartPos write SetStartPos stored StoreStartPos;
        property EndPosX: Integer index 0 read GetEndPos write SetEndPos stored StoreEndPos;
        property EndPosY: Integer index 1 read GetEndPos write SetEndPos stored StoreEndPos;
        property HorizStart: TMMHorizPos read FHorizStart write SetHorizStart default defHorizStart;
        property HorizEnd: TMMHorizPos read FHorizEnd write SetHorizEnd default defHorizEnd;
        property VertStart: TMMVertPos read FVertStart write SetVertStart default defVertStart;
        property VertEnd: TMMVertPos read FVertEnd write SetVertEnd default defVertEnd;
    end;

    {-- TMMScroller --------------------------------------------------------}
    TMMScroller = class(TMMCustomScroller)
    public
        property TextHeight;
        property TextWidth;
    published
        property OnClick;
        property OnDblClick;
        property OnMouseDown;
        property OnMouseMove;
        property OnMouseUp;

        property OnBeginX;
        property OnBeginY;
        property OnEndX;
        property OnEndY;
        property OnStep;
        property OnDrawBackGround;

        property Bevel;
        property UseBackGroundDIB;
        property BackGroundDIB;
        property PaletteRealize;
        property PaletteMapped;

        property Left;
        property Top;
        property Align;
        property Width;
        property Height;
        property Visible;
        property Enabled;

        property Alignment;
        property Font;
        property ParentFont;
        property AutoSize;
        property Text;
        property Color;
        property ParentColor;
        property ShowHint;
        property ParentShowHint;

        property ScrollPosX;
        property ScrollPosY;

        property AutoScroll;
        property ScrollSpeed;
        property ScrollStepX;
        property ScrollStepY;
        property StartPosX;
        property StartPosY;
        property EndPosX;
        property EndPosY;
        property HorizStart;
        property HorizEnd;
        property VertStart;
        property VertEnd;
    end;

implementation

const
   MM_TIMER = MM_USER+1;

{== TMMCustomScroller ==================================================}
procedure TimeCallback(uTimerID, dwUser: Longint); export;
begin
   if dwUser <> 0 then
   with TMMCustomScroller(dwUser) do
   begin
      if Enabled and not (csDestroying in ComponentState) then
      begin
         if FMessageDone then
         begin
            FMessageDone := False;
            PostMessage(FHandle,MM_TIMER,0,dwUser);
         end;
      end;
   end;
end;

{-- TMMCustomScroller --------------------------------------------------}
constructor TMMCustomScroller.Create(AOwner: TComponent);
begin
   inherited Create(AOwner);

   FText           := TStringList.Create;
   FText.OnChange  := TextChanged;
   FTextWidth      := 0;
   FTextHeight     := 0;
   FAutoSize       := defAutoSize;
   FAlignment      := defAlignment;
   FScrollSpeed    := defScrollSpeed;
   FLastTime       := 0;
   Width           := defWidth;
   Height          := defHeight;

   FAutoScroll     := defAutoScroll;
   FScrollStepX    := defScrollStepX;
   FScrollStepY    := defScrollStepY;
   FHorizStart     := defHorizStart;
   FVertStart      := defVertStart;
   FHorizEnd       := defHorizEnd;
   FVertEnd        := defVertEnd;
   FMessageDone    := True;

   {$IFDEF BUILD_ACTIVEX}
   Color           := clBtnFace;
   {$ENDIF}

   FHandle         := AllocateHWND(TimerProc);
   FTimerId        := MMTimeSetEvent(FScrollSpeed,True,TimeCallback,LongInt(Self));

   ErrorCode := ComponentRegistered(InitCode, Self, ClassName);
   if (ErrorCode <> 0) then RegisterFailed(InitCode, Self , ClassName);
end;

{-- TMMCustomScroller --------------------------------------------------}
destructor  TMMCustomScroller.Destroy;
var
   Msg: TMsg;

begin
   if (FTimerId <> 0) then
      MMTimeKillEvent(FTimerId);

   if (FHandle <> 0) then
   begin
       { remove pending messages }
       while PeekMessage(Msg, FHandle, MM_TIMER, MM_TIMER, PM_REMOVE) do;
       DeAllocateHWND(FHandle);
   end;

   FText.Free;
   inherited Destroy;
end;

{-- TMMCustomScroller --------------------------------------------------}
procedure TMMCustomScroller.TimerProc(var Msg: TMessage);
var
   NewTime: Longint;
begin
   with Msg do
   try
      if (Msg = MM_TIMER) and (lParam = Longint(Self)) then
      begin
         if not FInUpdate then
         begin
            NewTime := TimeGetTime;
            if (NewTime - FLastTime) >= FScrollSpeed then
                UpdateScrollPos;
            FLastTime := NewTime;
         end;
         FMessageDone := True;
      end;

      Result := DefWindowProc(FHandle, Msg, wParam, lParam);
   except
      Application.HandleException(Self);
   end;
end;

{-- TMMCustomScroller --------------------------------------------------}
procedure TMMCustomScroller.SetText(Value : TStrings);
begin
   FText.Assign(Value);
end;

{-- TMMCustomScroller --------------------------------------------------}
function TMMCustomScroller.GetText : TStrings;
begin
   Result := FText;
end;

{-- TMMCustomScroller --------------------------------------------------}
procedure TMMCustomScroller.TextChanged(Sender: TObject);
begin
   UpdateFont;
   ResetScrollPos;
end;

{-- TMMCustomScroller --------------------------------------------------}
procedure TMMCustomScroller.CMFontChanged(var Message: TMessage);
begin
   UpdateFont;
end;

{-- TMMCustomScroller --------------------------------------------------}
procedure TMMCustomScroller.UpdateFont;
const
   Aligns: array[TAlignment] of UINT =
                (TA_TOP + TA_LEFT, TA_TOP + TA_RIGHT, TA_TOP + TA_CENTER);
begin
   DIBCanvas.Font := Self.Font;
   SetTextAlign(DIBCanvas.Handle,Aligns[Alignment]);
   FTextHeight := GetTextHeight;
   FTextWidth  := GetTextWidth;
end;

{-- TMMCustomScroller --------------------------------------------------}
procedure TMMCustomScroller.UpdateControl;
var
   AWidth : Integer;
   AHeight: Integer;

begin
   FClientRect := BeveledRect;
   AWidth      := Max(FClientRect.Right - FClientRect.Left,4);
   AHeight     := Max(FClientRect.Bottom - FClientRect.Top,4);
   DIBCanvas.SetBounds(0,0,AWidth,AHeight);
   UpdateFont;
   Invalidate;
end;

{-- TMMCustomScroller --------------------------------------------------}
procedure TMMCustomScroller.SetAlignment(Value: TAlignment);
begin
   if FAlignment <> Value then
   begin
      FAlignment := Value;
      UpdateFont;
      Invalidate;
   end;
end;

{-- TMMCustomScroller --------------------------------------------------}
procedure TMMCustomScroller.Changed;
begin
   UpdateControl;
end;

{-- TMMCustomScroller --------------------------------------------------}
procedure TMMCustomScroller.SetBounds(ALeft, ATop, AWidth, AHeight: Integer);
begin
   inherited SetBounds(ALeft,ATop,AWidth,AHeight);
   UpdateControl;
end;

{-- TMMCustomScroller --------------------------------------------------}
procedure TMMCustomScroller.Loaded;
begin
   if AutoSize then DoAutoSize;

   inherited Loaded;

   AutoScroll := FTempAutoScroll;
end;

{-- TMMCustomScroller --------------------------------------------------}
procedure TMMCustomScroller.SetAutoSize(Value: Boolean);
begin
   if FAutoSize <> Value then
   begin
      FAutoSize := Value;
      if Value then
         DoAutoSize;
   end;
end;

{-- TMMCustomScroller --------------------------------------------------}
procedure TMMCustomScroller.DoAutoSize;
begin
   if not BackGroundDIB.Empty then
      SetBounds(Left,Top,BackgroundDIB.Width+2*BevelExtend,BackgroundDIB.Height+2*BevelExtend);
end;

{-- TMMCustomScroller --------------------------------------------------}
procedure TMMCustomScroller.Paint;
begin
   DrawScroller(True);
end;

{-- TMMCustomScroller --------------------------------------------------}
procedure TMMCustomScroller.DrawScroller(Back: Boolean);
var
   R: TRect;
begin
   if Back then
      R := Bevel.PaintBevel(Canvas,ClientRect, True)
   else
      R := FClientRect;

   DIBCanvas.DIB_InitDrawing;

   DrawBackground;                                 { draw the background }
   DrawText;

   DIBCanvas.DIB_BitBlt(Canvas.Handle,R,0,0);           { copy to screen }
   DIBCanvas.DIB_DoneDrawing;
end;

{-- TMMCustomScroller --------------------------------------------------}
procedure TMMCustomScroller.DrawBackGround;
begin
   if assigned(FOnDrawBackGround) then
      FOnDrawBackGround(Self,DIBCanvas,FClientRect)
   else
      inherited;
end;

{-- TMMCustomScroller --------------------------------------------------}
procedure TMMCustomScroller.DrawText;
var
   i       : integer;
   Y       : integer;
   X       : integer;
   R       : TRect;
   AWidth  : integer;
   TH      : integer;
   DC      : HDC;
   {$IFNDEF WIN32}
   Buf     : array[0..255] of Char;
   {$ENDIF}

begin
   with DIBCanvas do
   begin
      AWidth      := FTextWidth;
      Brush.Style := bsClear;
      i           := 0;
      Y           := FScrollPosY;
      X           := 0;
      TH          := TextHeight('A');

      case Alignment of
         taLeftJustify   : X := 0;
         taRightJustify  : X := AWidth;
         taCenter        : X := AWidth div 2;
      end;

      {$IFDEF WIN32}
      GDIFlush;
      {$ENDIF}

      DC := DIBCanvas.Handle;

      while i < FText.Count do
      begin
         R := Bounds(FScrollPosX,Y,AWidth,TH);
         if RectVisible(DC,R) then
         {$IFDEF WIN32}
            ExtTextOut(DC, X+FScrollPosX, Y, ETO_CLIPPED, @R, PChar(FText[i]),Length(FText[i]),nil);
         {$ELSE}
            ExtTextOut(DC, X+FScrollPosX, Y, ETO_CLIPPED, @R, StrPCopy(Buf,FText[i]),Length(FText[i]),nil);
         {$ENDIF}


         Inc(Y,R.Bottom-R.Top);
         Inc(i);
      end;

      {$IFDEF WIN32}
      GDIFlush;
      {$ENDIF}
   end;
end;

{-- TMMCustomScroller --------------------------------------------------}
procedure TMMCustomScroller.SetScrollPos(Index: Integer; Value: Integer);
begin
   case Index of
      0 : begin
            Value := MinMax(Value,StartPosX,Max(StartPosX,EndPosX));
            if Value <> FScrollPosX then
                FScrollPosX := Value
            else
                Exit;
          end;
      1 : begin
            Value := MinMax(Value,StartPosY,Max(StartPosY,EndPosY));
            if Value <> FScrollPosY then
                FScrollPosY := Value
            else
                Exit;
          end;
   end;

   if not FInUpdate then
      if not (csLoading in ComponentState) then
         Invalidate;
end;

{-- TMMCustomScroller --------------------------------------------------}
function TMMCustomScroller.StoreScrollPos(Index: Integer): Boolean;
begin
   Result := True;
   if AutoScroll then
      Result := False
   else
   begin
      case Index of
         0 : Result := FScrollPosX <> 0;
         1 : Result := FScrollPosY <> 0;
      end;
   end;
end;

{-- TMMCustomScroller --------------------------------------------------}
function TMMCustomScroller.GetTextHeight : Integer;
var
   i: Integer;
begin
   Result := 0;
   Canvas.Font := Font;
   for i := 0 to FText.Count - 1 do
       Result := Result + Canvas.TextHeight('A');
end;

{-- TMMCustomScroller --------------------------------------------------}
function TMMCustomScroller.GetTextWidth : Integer;
var
   i: Integer;
begin
   Result := 0;
   Canvas.Font := Font;
   for i := 0 to FText.Count - 1 do
       Result := Max(Result,Canvas.TextWidth(FText[i]));
end;

{-- TMMCustomScroller --------------------------------------------------}
procedure TMMCustomScroller.BeginScroll(Index: Integer);
begin
   DoBegin(Index);
end;

{-- TMMCustomScroller --------------------------------------------------}
procedure TMMCustomScroller.DoBegin(Index: Integer);
begin
   case Index of
     0 : if Assigned(FOnBeginX) then FOnBeginX(Self);
     1 : if Assigned(FOnBeginY) then FOnBeginY(Self);
   end;
end;

{-- TMMCustomScroller --------------------------------------------------}
function TMMCustomScroller.EndScroll(Index: Integer) : Boolean;
begin
   Result := DoEnd(Index);
end;

{-- TMMCustomScroller --------------------------------------------------}
function TMMCustomScroller.DoEnd(Index: Integer) : Boolean;
begin
   Result := True;
   case Index of
      0 : if Assigned(FOnEndX) then FOnEndX(Self,Result);
      1 : if Assigned(FOnEndY) then FOnEndY(Self,Result);
   end;
end;

{-- TMMCustomScroller --------------------------------------------------}
procedure TMMCustomScroller.StepScroll;
begin
   DoStep;
end;

{-- TMMCustomScroller --------------------------------------------------}
procedure TMMCustomScroller.DoStep;
begin
   if Assigned(FOnStep) then FOnStep(Self);
end;

{-- TMMCustomScroller --------------------------------------------------}
procedure TMMCustomScroller.SetAutoScroll(Value: Boolean);
begin
   if csLoading in ComponentState then
      FTempAutoScroll := Value
   else if FAutoScroll <> Value then
   begin
      FAutoScroll := Value;
      if Value then
      begin
         ResetScrollPos;
         MMTimeSetInterval(FTimerId,FScrollSpeed);
         MMTimeResumeEvent(FTimerId);
      end
      else MMTimeSuspendEvent(FTimerId);
   end;
end;

{-- TMMCustomScroller --------------------------------------------------}
procedure TMMCustomScroller.SetScrollSpeed(Value: Integer);
begin
   Value := MinMax(Value,TIMERELAPSE,MaxInt);
   if FScrollSpeed <> Value then
   begin
      FScrollSpeed := (Value div TIMERELAPSE) * TIMERELAPSE;
      if AutoScroll then
         MMTimeSetInterval(FTimerId,FScrollSpeed);
   end;
end;

{-- TMMCustomScroller --------------------------------------------------}
procedure TMMCustomScroller.SetScrollStep(Index: Integer; Value: Integer);
begin
   case Index of
      0 : if FScrollStepX <> Value then FScrollStepX := Value else Exit;
      1 : if FScrollStepY <> Value then FScrollStepY := Value else Exit;
   end;
end;

{-- TMMCustomScroller --------------------------------------------------}
procedure TMMCustomScroller.SetStartPos(Index: Integer; Value: Integer);
begin
   case Index of
      0 : if FStartPosX <> Value then begin FStartPosX := Value; HorizStart := hpUser; end else Exit;
      1 : if FStartPosY <> Value then begin FStartPosY := Value; VertStart := vpUser; end else Exit;
   end;
   ResetScrollPos;
end;

{-- TMMCustomScroller --------------------------------------------------}
procedure TMMCustomScroller.SetEndPos(Index: Integer; Value: Integer);
begin
   case Index of
      0 : if FEndPosX <> Value then begin FEndPosX := Value; HorizEnd := hpUser; end else Exit;
      1 : if FEndPosY <> Value then begin FEndPosY := Value; VertEnd := vpUser; end else Exit;
   end;
   ResetScrollPos;
end;

{-- TMMCustomScroller --------------------------------------------------}
function TMMCustomScroller.HorizPos(Pos: TMMHorizPos; Pix: Integer): Integer;
var
    W : Integer;
begin
    W := FClientRect.Right - FClientRect.Left;
    case Pos of
        hpLeftLeft  : Result := -TextWidth;
        hpLeftRight : Result := 0;
        hpRightLeft : Result := W - TextWidth;
        hpRightRight: Result := W;
        hpCenter    : Result := (W - TextWidth) div 2;
    else
        Result := Pix;
    end;
    Result := Result;
end;

{-- TMMCustomScroller --------------------------------------------------}
function TMMCustomScroller.VertPos(Pos: TMMVertPos; Pix: Integer): Integer;
var
    H : Integer;
begin
    H := FClientRect.Bottom - FClientRect.Top;
    case Pos of
        vpTopTop        : Result := -TextHeight;
        vpTopBottom     : Result := 0;
        vpBottomTop     : Result := H - TextHeight;
        vpBottomBottom  : Result := H;
        vpCenter        : Result := (H - TextHeight) div 2;
    else
        Result := Pix;
    end;
    Result := Result;
end;

{-- TMMCustomScroller --------------------------------------------------}
function TMMCustomScroller.GetStartPos(Index: Integer): Integer;
begin
   if Index = 0 then
      Result := HorizPos(HorizStart,FStartPosX)
   else
      Result := VertPos(VertStart,FStartPosY);
end;

{-- TMMCustomScroller --------------------------------------------------}
function TMMCustomScroller.GetEndPos(Index: Integer): Integer;
begin
   if Index = 0 then
      Result := HorizPos(HorizEnd,FEndPosX)
   else
      Result := VertPos(VertEnd,FEndPosY);
end;

{-- TMMCustomScroller --------------------------------------------------}
function TMMCustomScroller.StoreStartPos(Index: Integer): Boolean;
begin
   Result := False;
   if ((Index = 0) and (HorizStart <> hpUser)) or
      ((Index = 1) and (VertStart <> vpUser)) then Exit;
   Result := True;
end;

{-- TMMCustomScroller --------------------------------------------------}
function TMMCustomScroller.StoreEndPos(Index: Integer): Boolean;
begin
   Result := False;
   if ((Index = 0) and (HorizEnd <> hpUser)) or
      ((Index = 1) and (VertEnd <> vpUser)) then Exit;
   Result := True;
end;

{-- TMMCustomScroller --------------------------------------------------}
procedure TMMCustomScroller.SetHorizStart(Value: TMMHorizPos);
begin
   if Value <> FHorizStart then
   begin
      FHorizStart := Value;
      ResetSCrollPos;
   end;
end;

{-- TMMCustomScroller --------------------------------------------------}
procedure TMMCustomScroller.SetVertStart(Value: TMMVertPos);
begin
   if Value <> FVertStart then
   begin
      FVertStart := Value;
      ResetScrollPos;
   end;
end;

{-- TMMCustomScroller --------------------------------------------------}
procedure TMMCustomScroller.SetHorizEnd(Value: TMMHorizPos);
begin
   if Value <> FHorizEnd then
   begin
      FHorizEnd := Value;
      ResetScrollPos;
   end;
end;

{-- TMMCustomScroller --------------------------------------------------}
procedure TMMCustomScroller.SetVertEnd(Value: TMMVertPos);
begin
   if Value <> FVertEnd then
   begin
      FVertEnd := Value;
      ResetScrollPos;
   end;
end;

{-- TMMCustomScroller --------------------------------------------------}
procedure TMMCustomScroller.UpdateScrollPos;
var
   PrevPosX, PrevPosY : Integer;
   ScrollX, ScrollY   : Boolean;

begin
   FInUpdate := True;
   try
      ScrollX := (ScrollStepX <> 0) and (EndPosX > StartPosX);
      ScrollY := (ScrollStepY <> 0) and (EndPosY > StartPosY);
      PrevPosX := ScrollPosX;
      PrevPosY := ScrollPosY;
      
      if ScrollX then
         { Check for begin }
         if ((ScrollStepX > 0) and (ScrollPosX = StartPosX)) or
            ((ScrollStepX < 0) and (ScrollPosX = EndPosX)) then
              BeginScroll(0);

      if ScrollY then
         if ((ScrollStepY > 0) and (ScrollPosY = StartPosY)) or
            ((ScrollStepY < 0) and (ScrollPosY = EndPosY)) then
              BeginScroll(1);

      if ScrollX then ScrollPosX := ScrollPosX + ScrollStepX;
      if ScrollY then ScrollPosY := ScrollPosY + ScrollStepY;

      StepScroll;

      if ScrollX then
         if ((ScrollStepX > 0) and (ScrollPosX = EndPosX)) or
            ((ScrollStepX < 0) and (ScrollPosX = StartPosX)) then
         begin
            if EndScroll(0) then
               if ScrollPosX = EndPosX then
                  ScrollPosX := StartPosX
               else
                  ScrollPosX := EndPosX
         end;

      if ScrollY then
         if ((ScrollStepY > 0) and (ScrollPosY = EndPosY)) or
            ((ScrollStepY < 0) and (ScrollPosY = StartPosY)) then
            if EndScroll(1) then
               ResetScrollPos;

   finally
      FInUpdate := False;
   end;

   if (ScrollPosX <> PrevPosX) or (ScrollPosY <> PrevPosY) then
       FastDraw(DrawScroller,False);
end;

{-- TMMCustomScroller --------------------------------------------------}
procedure TMMCustomScroller.ResetScrollPos;
begin
   if ScrollStepX < 0 then
      ScrollPosX := EndPosX
   else
      ScrollPosX := StartPosX;

   if ScrollStepY < 0 then
      ScrollPosY := EndPosY
   else
      ScrollPosY := StartPosY;
end;

end.
