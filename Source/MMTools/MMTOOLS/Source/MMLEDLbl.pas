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
{=  $Date: 05.09.98 - 23:38:57 $                                        =}
{========================================================================}
Unit MMLEDLbl;

{ these font resources are available: }
{ 'FONT_11X13' }
{ 'FONT_16X20' }

{====- 22-03-99 :  added by Laurent TAUPIN cutmaster@fearlesss.com : -===}
{====- FONT_11X13_BOLD : a small bold font, more readable...         -===}
{====- Create "full cars" font including lowercase & other cars      -===}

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
    ExtCtrls,
    Menus,
    MMObj,
    MMUtils,
    MMString;

type
    TMMLEDFontSize =(fs11x13,fs16x20,fs11x13_bold);

    TMMLabelDrawEvent = procedure(Sender: TObject; aBitmap: TBitmap; aRect: TRect) of object;

    {-- TMMLEDLabel ------------------------------------------------------}
    TMMLEDLABEL = class(TMMGraphicControl)
    private
       FRC_CharWidth : integer;         { the width of one digit          }
       FRC_CharHeight: integer;         { added : height of chars         }
       FSize         : TMMLEDFontSize;
       FBevelExtend  : integer;         { the bevel width for one side    }
       FAlignment    : TAlignment;
       FAutoSize     : Boolean;
       FDrawInactive : Boolean;
       FInactiveColor: TColor;
       FLEDColor     : TColor;
       FLEDSpace     : integer;
       FNumChars     : integer;
       FBitmap       : TBitmap;
       FDoubleBitmap : TBitmap;
       FAutoScroll   : Boolean;
       FDoubleBuffer : Boolean;
       FTag2         : integer;
       FTimer        : TTimer;
       FSpeed        : integer;
       FStartStep    : integer;
       FCurStep      : integer;
       FOnBegin,
       FOnStep,
       FOnEnd        : TNotifyEvent;
       FOnDrawBitmap : TMMLabelDrawEvent;

       procedure LoadNewResource;
       procedure AdjustSize(Var W, H: integer);
       procedure AdjustBounds;
       procedure DrawLabel;
       procedure SetAutoSize(aValue: Boolean);
       procedure SetAlignment(aValue: TAlignment);
       procedure SetDrawInactive(aValue: Boolean);
       procedure SetLEDColor(aColor: TColor);
       procedure SetInactiveColor(aColor: TColor);
       procedure SetLEDSpace(aValue: integer);
       procedure SetSize(aValue: TMMLEDFontSize);
       procedure SetNumChars(aValue: integer);
       procedure SetCurStep(aValue: integer);
       procedure SetStartStep(aValue: integer);
       procedure SetSpeed(aValue: integer);
       procedure SetAutoScroll(aValue: Boolean);
       procedure SetDoubleBuffer(Value: Boolean);
       procedure CMTextChanged(var Message: TMessage); message CM_TEXTCHANGED;
       procedure CMColorChanged(var Message: TMessage); message CM_COLORCHANGED;
       {$IFDEF BUILD_ACTIVEX}
       procedure WMSize(var Message: TWMSize); message WM_SIZE;
       {$ENDIF}

    protected
       procedure Paint; override;
       procedure Loaded; override;
       procedure TimerTick(Sender: TObject);
       procedure SetBounds(aLeft, aTop, aWidth, aHeight: integer); override;
       procedure Changed; override;
    public
       constructor Create (AOwner: TComponent); override;
       destructor  Destroy; override;

       procedure Start;
       procedure Stop;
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
       property OnBegin: TNotifyEvent read FOnBegin write FOnBegin;
       property OnStep: TNotifyEvent read FOnStep write FOnStep;
       property OnEnd: TNotifyEvent read FOnEnd write FOnEnd;
       property OnDrawBitmap: TMMLabelDrawEvent read FOnDrawBitmap write FOnDrawBitmap;

       property Align;
       property Caption;
       property Color default clBlack;
       property ParentShowHint;
       property ParentColor;
       property PopupMenu;
       property ShowHint;
       property Visible;
       property Width default 11;
       property Height default 13;
       property AutoSize: Boolean read FAutoSize write SetAutoSize default True;
       property Alignment: TAlignment read FAlignment write SetAlignment default taLeftJustify;
       property Enabled;
       property FontSize: TMMLEDFontSize read FSize write SetSize default fs16X20;
       property DrawInactive: Boolean read FDrawInactive write SetDrawInactive default True;
       property InactiveColor: TColor read FInactiveColor write SetInactiveColor default clGreen;
       property LEDColor: TColor read FLEDColor write SetLEDColor default clLime;
       property NumChars: integer read FNumChars write SetNumChars default 12;
       property LEDSpace: integer read FLEDSpace write SetLEDSpace default 1;
       property ScrollSpeed: integer read FSpeed write SetSpeed default 100;
       property StartStep: integer read FStartStep write SetStartStep default 0;
       property CurrentStep: integer read FCurStep write SetCurStep default 0;
       property AutoScroll: Boolean read FAutoScroll write SetAutoScroll default False;
       property DoubleBuffer: Boolean read FDoubleBuffer write SetDoubleBuffer default False;
       property Tag2: integer read FTag2 write FTag2;
       property Bevel;
    end;

implementation

{$IFDEF WIN32}
  {$R MMLABEL.D32}
{$ELSE}
  {$R MMLABEL.D16}
{$ENDIF}

const
     RC_NumChars   = 126;      { number of chars in the resource file     }
     RC_MinChar    = Ord(' ');
     RC_MiddleEnd  = Ord('^');
     RC_MiddleStart= Ord('_');
     RC_MaxChar    = Ord('ù');    // ascii 157



{== TMMLEDLabel ==========================================================}
constructor TMMLedLabel.Create (AOwner: TComponent);
begin
     FDoubleBitmap := nil;
     FBitmap := TBitmap.Create;
     FRC_CharWidth := 11;

     inherited Create(AOwner);

     FAutoScroll := False;
     FSpeed := 100;
     FStartStep := 0;
     FCurStep := 0;
     FTimer := TTimer.Create(Self);
     with FTimer do
     begin
        Enabled := False;
        OnTimer := TimerTick;
        Interval := FSpeed;
     end;

     Width := 11;
     Height := 13;
     Bevel.BorderSpace := 2;
     FSize := fs16x20;
     FAutoSize := True;
     FAlignment := taLeftJustify;
     NumChars := 11;
     FDrawInactive := True;
     FInactiveColor := clGreen;
     FLEDSpace := 1;
     Color := clBlack;
     LEDColor := clLime;
     FDoubleBuffer := False;

     ErrorCode := ComponentRegistered(InitCode, Self, ClassName);
     if (ErrorCode <> 0) then RegisterFailed(InitCode, Self , ClassName);
end;

{-- TMMLEDLabel ----------------------------------------------------------}
destructor TMMLedLabel.Destroy;
begin
     FTimer.Free;
     FBitmap.Free;
     if (FDoubleBitmap <> nil) then
     begin
        FDoubleBitmap.Free;
        FDoubleBitmap := nil;
     end;

     inherited Destroy;
end;

{-- TMMLEDLabel ----------------------------------------------------------}
procedure TMMLEDLabel.TimerTick(Sender: TObject);
begin
     if not FTimer.Enabled then exit;
     inc(FCurStep);
     if Visible or (csDesigning in ComponentState) then DrawLabel;
     if (FCurStep >= Length(Caption)) then
     begin
          if FAutoScroll then FCurStep := FStartStep
          else FTimer.Enabled := False;
          if Assigned(FOnEnd) then FOnEnd(Self);
     end
     else if Assigned(FOnStep) then FOnStep(Self);
end;

{-- TMMLEDLabel ----------------------------------------------------------}
procedure TMMLEDLabel.SetAutoScroll;
begin
   if (aValue <> FAutoScroll) then
   begin
      FAutoScroll := aValue;
      if FAutoScroll then
         Start
      else
         Stop;
      //FCurStep := FStartStep;
      Invalidate;
   end;
   {$IFDEF WIN32}
   {$IFDEF TRIAL}
   {$DEFINE _HACK1}
   {$I MMHACK.INC}
   {$ENDIF}
   {$ENDIF}
end;

{-- TMMLEDLabel ----------------------------------------------------------}
procedure TMMLEDLabel.Start;
begin
     if FTimer.Enabled then exit;
     if (FCurStep > Length(Caption)) then FCurStep := FStartStep;
     if Alignment <> taLeftJustify then Alignment := taLeftJustify;
     if Assigned(FOnBegin) then FOnBegin(Self);
     FTimer.Enabled := True;
end;

{-- TMMLEDLabel ----------------------------------------------------------}
procedure TMMLEDLabel.Stop;
begin
     FTimer.Enabled := False;
end;

{-- TMMLEDLabel ----------------------------------------------------------}
procedure TMMLEDLabel.SetCurStep(aValue: integer);
begin
     if (FCurStep <> aValue) AND (aValue >= 0) AND (aValue <= Length(Caption)) then
     begin
          FCurStep := aValue;
          Invalidate;
     end;
end;

{-- TMMLEDLabel ----------------------------------------------------------}
procedure TMMLEDLabel.SetStartStep(aValue: integer);
begin
     if (FStartStep <> aValue) AND (aValue >= 0) AND (aValue <= Length(Caption)) then
     begin
          FStartStep := aValue;
          FCurStep := aValue;
          Invalidate;
     end;
end;

{-- TMMLEDLabel ----------------------------------------------------------}
procedure TMMLEDLabel.SetBounds(aLeft, aTop, aWidth, aHeight: integer);
Var
   W, H: integer;

begin
     W := aWidth;
     H := aHeight;
     AdjustSize(W,H);

     if ((Width <> W) or (Height <> H)) and (FDoubleBitmap <> nil) then
     begin
        FDoubleBitmap.Width  := W-2*FBevelExtend;
        FDoubleBitmap.Height := H-2*FBevelExtend;
     end;

     inherited SetBounds(aLeft, aTop, W, H);
end;

{-- TMMLEDLabel ----------------------------------------------------------}
procedure TMMLEDLabel.AdjustSize(Var W, H: integer);
begin
     if (csLoading in ComponentState) or (csReading in ComponentState) then exit;
     FBevelExtend := BevelExtend;
     if FAutoSize then FNumChars := Length(Caption)
     else FNumChars := (W - 2 * FBevelExtend + (FLEDSpace-1)) div (FRC_CharWidth + FLEDSpace-1);

     if (Align <> alTop) and (Align <> alBottom) then
        W := 2 * FBevelExtend + FNumChars * (FRC_CharWidth + FLEDSpace-1)-(FLEDSpace-1);

     H := 2 * FBevelExtend + FRC_CharHeight;
end;

{-- TMMLEDLabel ----------------------------------------------------------}
procedure TMMLEDLabel.AdjustBounds;
Var
   W, H: integer;

begin
     W := Width;
     H := Height;
     AdjustSize(W, H);
     if (W <> Width) or (H <> Height) then
        inherited SetBounds(Left, Top, W, H)
     else Invalidate;
end;

{$IFDEF BUILD_ACTIVEX}
{-- TMMLEDLabel ----------------------------------------------------------}
procedure TMMLEDLabel.WMSize(var Message: TWMSize);
begin
   inherited;

   AdjustBounds;
end;
{$ENDIF}

{-- TMMLEDLabel ----------------------------------------------------------}
procedure TMMLEDLabel.Changed;
begin
     AdjustBounds;
end;

{-- TMMLEDLabel ----------------------------------------------------------}
procedure TMMLEDLabel.SetAutoSize(aValue: Boolean);
begin
   if (FAutoSize <> aValue) then
   begin
      FAutoSize := aValue;
      AdjustBounds;
   end;
   {$IFDEF WIN32}
   {$IFDEF TRIAL}
   {$DEFINE _HACK2}
   {$I MMHACK.INC}
   {$ENDIF}
   {$ENDIF}
end;

{-- TMMLEDLabel ----------------------------------------------------------}
procedure TMMLEDLabel.SetAlignment(aValue: TAlignment);
begin
     if FAlignment <> aValue then
     begin
          FAlignment := aValue;
          Invalidate;
     end;
end;

{-- TMMLEDLabel ----------------------------------------------------------}
procedure TMMLEDLabel.SetNumChars(aValue: integer);
begin
   if (FNumChars <> aValue) then
   begin
      FNumChars := aValue;
      AdjustBounds;
   end;
   {$IFDEF WIN32}
   {$IFDEF TRIAL}
   {$DEFINE _HACK3}
   {$I MMHACK.INC}
   {$ENDIF}
   {$ENDIF}
end;

{-- TMMLEDLabel ----------------------------------------------------------}
procedure TMMLEDLabel.SetLEDSpace(aValue: integer);
begin
     if (FLEDSpace <> aValue) AND (aValue > 0) then
     begin
          FLEDSpace := aValue;
          AdjustBounds;
     end;
end;

{-- TMMLEDLabel ----------------------------------------------------------}
procedure TMMLEDLabel.SetSpeed(aValue: integer);
begin
     if (FSpeed <> aValue) then
     begin
          FSpeed := aValue;
          if FTimer <> Nil then FTimer.Interval := FSpeed;
     end;
end;

{-- TMMLEDLabel ----------------------------------------------------------}
procedure TMMLEDLabel.SetSize(aValue: TMMLEDFontSize);
begin
     if (FSize <> aValue) then
     begin
          FSize := aValue;
          LoadNewResource;
          Invalidate;
     end;
end;

{-- TMMLEDLabel ----------------------------------------------------------}
procedure TMMLEDLabel.LoadNewResource;
Var
   Str1: array[0..80] of Char;

begin
     case FSize of
        fs11x13      : StrCopy(str1, 'FONT_11X13');
        fs16x20      : StrCopy(str1, 'FONT_16X20');
        fs11x13_bold : StrCopy(str1, 'FONT_11X13_BOLD');
     end;

     FBitmap.Handle := LoadBitmap(HInstance, Str1);
     FRC_CharWidth  := FBitmap.Width div (RC_NumChars div 2);
     FRC_CharHeight := (FBitmap.Height-2) div 2;
     AdjustBounds;                      { adjust to the new bitmap height }

     { Change the black/white resource to a colored bitmap }
     ChangeColors(FBitmap,FDrawInactive,FLEDColor,FInactiveColor,Color);
end;

{-- TMMLEDLabel ----------------------------------------------------------}
procedure TMMLedLabel.SetDrawInactive(aValue: Boolean);
begin
     if (FDrawInactive <> aValue) then
     begin
          FDrawInactive := aValue;
          LoadNewResource;
          Invalidate;
     end;
end;

{-- TMMLEDDigit ----------------------------------------------------------}
procedure TMMLEDLabel.CMColorChanged(var Message: TMessage);
begin
     LoadNewResource;
     Invalidate;
end;

{-- TMMLEDDigit ----------------------------------------------------------}
procedure TMMLedLabel.SetLEDColor(aColor: TColor);
begin
     if (aColor <> FLEDColor) then
     begin
          FLEDColor := aColor;
          LoadNewResource;
          Invalidate;
     end;
end;

{-- TMMLEDDigit ----------------------------------------------------------}
procedure TMMLedLabel.SetInactiveColor(aColor: TColor);
begin
     if (aColor <> FInactiveColor) then
     begin
          FInactiveColor := aColor;
          LoadNewResource;
          Invalidate;
     end;
end;

{-- TMMLEDLabel ----------------------------------------------------------}
procedure TMMLEDLabel.SetDoubleBuffer(Value: Boolean);
begin
   if (Value <> FDoubleBuffer) or (Value and (FDoubleBitmap = nil)) then
   begin
      FDoubleBuffer := Value;

      if not FDoubleBuffer then
      begin
         if (FDoubleBitmap <> nil) then
         begin
            FDoubleBitmap.Free;
            FDoubleBitmap := nil;
            Repaint;
         end;
      end
      else if not (csDesigning in ComponentState) and
              not (csReading in ComponentState) and
              not (csLoading in ComponentState) then
      begin
         if (FDoubleBitmap = nil) then
         begin
            FDoubleBitmap := TBitmap.Create;
            FDoubleBitmap.Width  := Width-2*FBevelExtend;
            FDoubleBitmap.Height := Height-2*FBevelExtend;
            Repaint;
         end;
      end;
   end;
end;

{-- TMMLEDLabel ----------------------------------------------------------}
procedure TMMLEDLabel.CMTextChanged(var Message: TMessage);
begin
     AdjustBounds;
     Invalidate;
end;

{-- TMMLEDLabel ----------------------------------------------------------}
procedure TMMLEDLabel.DrawLabel;
Var
   i: integer;
   BitmapOfs: integer;
   PosY: integer;
   str1: String;
   ch1: Byte;
   MemDC,DC: HDC;
   oldBitmap: HBitmap;
   Control: TWinControl;

   function MapChar(Ch: Char): integer;
   begin
      case Ch of
          'ƒ','‰': Result := 135;
          '÷','ˆ': Result := 140;
          '‹','¸': Result := 137;
              'ﬂ': Result := 149;
              '±': Result := 150;
        else Result := Ord(Ch);
      end;
   end;

begin
     MemDC := CreateCompatibleDC(0);
     oldBitmap := SelectObject(MemDC, FBitmap.Handle);
     case FAlignment of
        taLeftJustify : begin
                             str1 := Copy(Caption, FCurStep+1, FNumChars);
                             str1 := PadRight(str1, ' ', FNumChars);
                        end;
        taRightJustify: begin
                             str1 := Copy(Caption, Length(Caption)-FNumChars+1, FNumChars);
                             str1 := PadLeft(str1, ' ', FNumChars);
                        end;
        taCenter:       begin
                             str1 := Copy(Caption, (Length(Caption)-FNumChars) div 2+1, FNumChars);
                             str1 := PadEnds(str1, ' ', FNumChars);
                        end;
     end;

     for i := 0 to FNumChars-1 do
     begin
          ch1 := MapChar(str1[i+1]);
          Case ch1 of
            RC_MinChar..RC_MiddleEnd :
            begin
              BitMapOfs := FRC_CharWidth* (Ch1-RC_MinChar);
              PosY:=0;
            end;
            RC_MiddleStart..RC_MaxChar :
            begin
              BitMapOfs := FRC_CharWidth* (Ch1-RC_MiddleStart);
              PosY:=FRC_CharHeight+2;
            end
            else
            begin
               BitMapOfs := 0;
               PosY := 0;
            end;
          end;

          if (FDoubleBitmap <> nil) then
          begin
             BitBlt(FDoubleBitmap.Canvas.Handle,
                    FBevelExtend + i * (FRC_CharWidth + FLEDSpace-1), FBevelExtend,
                    FRC_CharWidth,
                    FRC_CharHeight,
                    MemDC,
                    BitmapOfs, PosY,
                    SRCCOPY);
          end
          else
          begin
             BitBlt(Canvas.Handle,
                    FBevelExtend + i * (FRC_CharWidth + FLEDSpace-1), FBevelExtend,
                    FRC_CharWidth,
                    FRC_CharHeight,
                    MemDC,
                    BitmapOfs, PosY,
                    SRCCOPY);
          end;
     end;
     SelectObject(MemDC, oldBitmap);
     DeleteDC(MemDC);

     if (FDoubleBitmap <> nil) then
     begin
        {$IFDEF BUILD_ACTIVEX}
        Control := Self;
        {$ELSE}
        Control := Parent;
        {$ENDIF}

        DC := GetDC(Control.Handle);
        try
           {$IFDEF DELPHI3}
           Canvas.Lock;
           {$ENDIF}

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

              if assigned(FOnDrawBitmap) then
                 FOnDrawBitmap(Self,FDoubleBitmap,BeveledRect)
              else
                 Canvas.Draw(FBevelExtend,FBevelExtend,FDoubleBitmap);
           end;

        finally
           Canvas.Handle := 0;
           ReleaseDC(Control.Handle, DC);
           {$IFDEF DELPHI3}
           Canvas.Unlock;
           {$ENDIF}
        end;
     end;
end;

{-- TMMLEDLabel ----------------------------------------------------------}
procedure TMMLedLabel.Loaded;
begin
     inherited Loaded;
     AdjustBounds;
     SetDoubleBuffer(FDoubleBuffer);
end;

{-- TMMLEDLabel ----------------------------------------------------------}
procedure TMMLEDLabel.Paint;
begin
     inherited Paint;                                    { draw the bevel }
     DrawLabel;                                    { draw the label chars }
end;

end.

