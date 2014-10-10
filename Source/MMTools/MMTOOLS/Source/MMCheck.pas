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
{=  $Date: 31.03.98 - 17:56:55 $                                        =}
{========================================================================}
unit MMCheck;

{$I COMPILER.INC}

interface

uses
    Windows,
    Messages,
    SysUtils,
    Classes,
    Graphics,
    Controls,
    Forms,
    Dialogs,
    StdCtrls,
    Buttons,
    MMObj,
    MMUtils,
    MMBmpLst,
    MMObsrv;

type
  TMargin = 1..25;

  TMMFontStyle = class(TPersistent)
  private
    FColor : TColor;
    FStyle : TFontStyles;
    FParent: TControl;

    procedure SetColor(Value: TColor);
    procedure SetStyle(Value: TFontStyles);

  public
    property Parent: TControl read FParent write FParent;

  published
    property Color: TColor read FColor write SetColor;
    property Style: TFontStyles read FStyle write SetStyle;
  end;

  {-- TMMBitmapRadioButton ----------------------------------------------------}
  TMMBitmapRadioButton = class(TMMCustomBitmapListControl)
  private
    FFontActive       : TMMFontStyle;
    FFontInActive     : TMMFontStyle;
    FAlignment        : TLeftRight;

    FSaveBitmap       : TBitmap;
    FNumGlyphs        : TNumGlyphs;
    FMargin           : TMargin;

    FChecked          : Boolean;
    FHasMouse         : Boolean;
    FMouseIsDown      : Boolean;
    FMouseOver        : Boolean;

    procedure SetAlignment(aValue: TLeftRight);
    procedure SetChecked(aValue: boolean);
    procedure SetMargin(aValue: TMargin);
    procedure SetNumGlyphs(aValue: TNumGlyphs);
    function  GetSrcRect(index: integer): TRect;
    procedure DetectNumGlyphs;
    procedure PaintControl(Canvas: TCanvas);
    procedure Redraw;

    procedure WMMouseMove(var Message: TWMMouseMove); message WM_MOUSEMOVE;
    procedure CMDialogChar(var Message: TCMDialogChar); message CM_DIALOGCHAR;
    procedure CMEnabledChanged(var Message: TWMNoParams); message CM_ENABLEDCHANGED;
    procedure CMMouseEnter(var Message: TMessage); message CM_MOUSEENTER;
    procedure CMMouseLeave(var Message: TMessage); message CM_MOUSELEAVE;
    procedure CMTextChanged(var Message: TWMNoParams); message CM_TEXTCHANGED;
    procedure CMVisibleChanged(var Message: TWMNoParams); message CM_VISIBLECHANGED;
    procedure CNCommand(var Message: TWMCommand); message CN_COMMAND;

  protected
    procedure Click; override;
    procedure DblClick; override;
    procedure MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer); override;
    procedure MouseUp(Button: TMouseButton; Shift: TShiftState; X, Y: Integer); override;
    procedure SetBounds(ALeft, ATop, AWidth, AHeight: Integer); override;
    procedure Paint; override;
    procedure BitmapChanged; override;

  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;

  published
    property OnClick;
    property OnDblClick;
    property OnDragDrop;
    property OnDragOver;
    property OnEndDrag;
    property OnMouseDown;
    property OnMouseMove;
    property OnMouseUp;
    property OnStartDrag;

    property Caption;
    property Color;
    property DragCursor;
    property DragMode;
    property Enabled;
    property Font;
    property ParentColor;
    property ParentFont;
    property ParentShowHint;
    property PopupMenu;
    property ShowHint;
    property Visible;

    property Transparent default True;
    property TransparentColor;
    property TransparentMode;
    property BitmapList;
    property BitmapIndex;

    property AllowMouseOver: Boolean read FMouseOver write FMouseOver default False;
    property FontActive: TMMFontStyle read FFontActive write FFontActive;
    property FontInactive: TMMFontStyle read FFontInactive write FFontInactive;
    property Alignment: TLeftRight read FAlignment write SetAlignment default taLeftJustify;
    property Checked: boolean read FChecked write SetChecked default false;
    property Margin: TMargin read FMargin write SetMargin default 7;
    property NumGlyphs: TNumGlyphs read FNumGlyphs write SetNumGlyphs default 4;
  end;

  {-- TMMBitmapCheckBox -------------------------------------------------------}
  TMMBitmapCheckBox = class(TMMCustomBitmapListControl)
  private
    FFontActive       : TMMFontStyle;
    FFontInActive     : TMMFontStyle;
    FAlignment        : TLeftRight;
    FAllowGrayed      : Boolean;
    FState            : TCheckBoxState;
    FSaveBitmap       : TBitmap;

    FNumGlyphs        : TNumGlyphs;
    FMargin           : TMargin;

    FChecked          : Boolean;
    FHasMouse         : Boolean;
    FMouseIsDown      : Boolean;
    FMouseOver        : Boolean;

    procedure SetAlignment(aValue: TLeftRight);
    procedure SetAllowGrayed(aValue: Boolean);
    procedure SetChecked(aValue: Boolean);
    procedure SetState(aValue: TCheckBoxState);

    procedure SetMargin(aValue: TMargin);
    procedure SetNumGlyphs(aValue: TNumGlyphs);
    function  GetSrcRect(index: integer): TRect;
    procedure DetectNumGlyphs;
    procedure PaintControl(Canvas: TCanvas);
    procedure Redraw;

    procedure WMMouseMove(var Message: TWMMouseMove); message WM_MOUSEMOVE;
    procedure CMDialogChar(var Message: TCMDialogChar); message CM_DIALOGCHAR;
    procedure CMEnabledChanged(var Message: TWMNoParams); message CM_ENABLEDCHANGED;
    procedure CMMouseEnter(var Message: TMessage); message CM_MOUSEENTER;
    procedure CMMouseLeave(var Message: TMessage); message CM_MOUSELEAVE;
    procedure CMTextChanged(var Message: TWMNoParams); message CM_TEXTCHANGED;
    procedure CMVisibleChanged(var Message: TWMNoParams); message CM_VISIBLECHANGED;
    procedure CNCommand(var Message: TWMCommand); message CN_COMMAND;

  protected
    procedure Click; override;
    procedure DblClick; override;
    procedure MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer); override;
    procedure MouseUp(Button: TMouseButton; Shift: TShiftState; X, Y: Integer); override;
    procedure SetBounds(ALeft, ATop, AWidth, AHeight: Integer); override;
    procedure Paint; override;
    procedure BitmapChanged; override;

  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;

  published
    property OnClick;
    property OnDragDrop;
    property OnDragOver;
    property OnEndDrag;
    property OnMouseDown;
    property OnMouseMove;
    property OnMouseUp;
    property OnStartDrag;

    property Caption;
    property Color;
    property DragCursor;
    property DragMode;
    property Enabled;
    property Font;
    property Hint;
    property ParentColor;
    property ParentFont;
    property ParentShowHint;
    property PopupMenu;
    property ShowHint;
    property Visible;

    property Transparent default True;
    property TransparentColor;
    property TransparentMode;
    property BitmapList;
    property BitmapIndex;

    property AllowMouseOver: Boolean read FMouseOver write FMouseOver default False;
    property FontActive: TMMFontStyle read FFontActive write FFontActive;
    property FontInactive: TMMFontStyle read FFontInactive write FFontInactive;
    property Alignment: TLeftRight read FAlignment write SetAlignment default taLeftJustify;
    property AllowGrayed: Boolean read FAllowGrayed write SetAllowGrayed default False;
    property Checked: Boolean read FChecked write SetChecked default False;
    property State: TCheckBoxState read FState write SetState default cbUnchecked;
    property Margin: TMargin read FMargin write SetMargin default 7;
    property NumGlyphs: TNumGlyphs read FNumGlyphs write SetNumGlyphs default 4;
  end;

implementation

{$IFDEF BUILD_ACTIVEX}
uses AxCtrls, AxCtrlsUtil;
{$ENDIF}

{== TMMFontStyle ==============================================================}
procedure TMMFontStyle.SetColor(value: TColor);
begin
  if (Value <> FColor) then
  begin
    FColor := Value;
    Parent.Repaint;
  end;
end;

{-- TMMFontStyle --------------------------------------------------------}
procedure TMMFontStyle.SetStyle(Value: TFontStyles);
begin
   if (Value <> FStyle) then
   begin
      FStyle := Value;
      Parent.Repaint;
   end;
end;

{== TMMBitmapRadioButton ======================================================}
constructor TMMBitmapRadioButton.Create(AOwner: TComponent);
begin
   inherited Create(AOwner);

   if not (csDesigning in ComponentState) then
     ControlStyle := ControlStyle + [csSetCaption];

   ControlStyle   := ControlStyle - [csOpaque];

   FFontActive          := TMMFontStyle.Create;
   FFontActive.Parent   := Self;
   FFontActive.Color    := clRed;
   FFontActive.Style    := [];

   FFontInactive        := TMMFontStyle.Create;
   FFontInactive.Parent := Self;
   FFontInactive.Color  := clBlack;
   FFontInactive.Style  := [];

   FSaveBitmap          := TBitmap.Create;
   FAlignment           := taLeftJustify;
   FChecked             := False;
   FMargin              := 7;
   FNumGlyphs           := 4;
   FMouseOver           := False;
   Transparent          := True;

   SetBounds(0,0,100,17);

   ErrorCode := ComponentRegistered(InitCode, Self, ClassName);
   if (ErrorCode <> 0) then RegisterFailed(InitCode, Self , ClassName);
end;

{-- TMMBitmapRadioButton ------------------------------------------------------}
destructor TMMBitmapRadioButton.Destroy;
begin
   FSaveBitmap.Free;
   FSaveBitmap := nil;

   FFontActive.Free;
   FFontInActive.Free;

   inherited Destroy;
end;

{-- TMMBitmapRadioButton ------------------------------------------------------}
procedure TMMBitmapRadioButton.BitmapChanged;
begin
   DetectNumGlyphs;
end;

{-- TMMBitmapRadioButton ------------------------------------------------------}
procedure TMMBitmapRadioButton.DetectNumGlyphs;
begin
   if (csLoading in ComponentState) or
      (csReading in ComponentState) or
      (csDestroying in ComponentState) then exit;

   if BitmapValid then
   with Bitmap do
   begin
      if (FNumGlyphs = 1) and (Width mod Height = 0) then
      begin
         FNumGlyphs := Width div Height;
         if FNumGlyphs > 4 then FNumGlyphs := 1;
      end;
   end;
   Repaint;
end;

{-- TMMBitmapRadioButton ------------------------------------------------------}
procedure TMMBitmapRadioButton.SetBounds(aLeft, aTop, aWidth, aHeight: Integer);
begin
   if (Width <> aWidth) or (Height <> aHeight) and (FSaveBitmap <> nil) then
   begin
      FSaveBitmap.Width  := aWidth;
      FSaveBitmap.Height := 2*aHeight;
   end;

   inherited SetBounds(aLeft, aTop, aWidth, aHeight);
end;

{-- TMMBitmapRadioButton ------------------------------------------------------}
procedure TMMBitmapRadioButton.Redraw;
begin
   if (csDesigning in ComponentState) then Repaint
   else
   begin
      { first copy the background to our bitmap }
      FSaveBitmap.Canvas.CopyRect(Rect(0,0,Width,Height),
                                  FSaveBitmap.Canvas,
                                  Rect(0,Height,Width,2*Height));
      { now draw the button to the bitmap }
      PaintControl(FSaveBitmap.Canvas);
      { copy to screen }
      Canvas.Draw(0,0,FSaveBitmap);
   end;
end;

{-- TMMBitmapRadioButton ------------------------------------------------------}
procedure TMMBitmapRadioButton.SetAlignment(aValue: TLeftRight);
begin
   if (aValue <> FAlignment) then
   begin
      FAlignment := aValue;
      Redraw;
   end;
end;

{-- TMMBitmapRadioButton ------------------------------------------------------}
procedure TMMBitmapRadioButton.SetChecked(aValue: Boolean);

{$IFNDEF BUILD_ACTIVEX}
  procedure TurnSiblingsOff;
  var
     I: Integer;
     Sibling: TControl;
  begin
     if Parent <> nil then
     with Parent do
     for i := 0 to ControlCount - 1 do
     begin
        Sibling := Controls[I];
        if (Sibling <> Self) and (Sibling is TMMBitmapRadioButton) then
            TMMBitmapRadioButton(Sibling).SetChecked(False);
     end;
  end;
{$ELSE}
  procedure TurnSiblingsOff;
  var
    ControlX, C: TMMActiveXControl;
    Dispatcher: TMMDispatcher;
    i: Integer;
  begin
    ControlX := MMActiveXControls.ControlsByDelphiControl[Self];
    Dispatcher := MMActiveXControls.DispatcherOfControl(ControlX);
    if not Assigned(ControlX) or not Assigned(Dispatcher) then
      exit;
    for i := 0 to Dispatcher.List.Count-1 do
    begin
      C := TMMActiveXControl(Dispatcher.List[i]);
      if (C <> ControlX) and (C.Control is TMMBitmapRadioButton) then
        TMMBitmapRadioButton(C.Control).Checked := False;
    end;
  end;
{$ENDIF}

begin
   if (FChecked <> aValue) then
   begin
      FChecked := aValue;
      if aValue then TurnSiblingsOff;
      Redraw;
   end;
end;

{-- TMMBitmapRadioButton ------------------------------------------------------}
function TMMBitmapRadioButton.GetSrcRect(index: integer): TRect;
begin
   index := Min(index,FNumGlyphs);
   Result.Left := index * (Bitmap.Width div FNumGlyphs);
   Result.Top := 0;
   Result.Right := (index+1) * (Bitmap.Width div FNumGlyphs);
   Result.Bottom := Bitmap.Height;
end;

{-- TMMBitmapRadioButton ------------------------------------------------------}
procedure TMMBitmapRadioButton.SetMargin(aValue: TMargin);
begin
   if (aValue <> FMargin) then
   begin
      FMargin := aValue;
      Redraw;
   end;
end;

{-- TMMBitmapRadioButton ------------------------------------------------------}
procedure TMMBitmapRadioButton.SetNumGlyphs(aValue: TNumGlyphs);
begin
   if (aValue <> FNumGlyphs) then
   begin
      FNumGlyphs := MinMax(aValue,1,4);
      Redraw;
   end;
end;

{-- TMMBitmapRadioButton ------------------------------------------------------}
procedure TMMBitmapRadioButton.WMMouseMove(var Message: TWMMouseMove);
var
   CurrentPoint: TPoint;
begin
   CurrentPoint.X := Message.XPos;
   CurrentPoint.Y := Message.YPos;
   if FMouseOver and not FHasMouse and PtInRect(GetClientRect, CurrentPoint) then
   begin
      FHasMouse := True;
      Redraw;
   end;

   inherited;
end;

{-- TMMBitmapRadioButton ------------------------------------------------------}
procedure TMMBitmapRadioButton.CMDialogChar(var Message: TCMDialogChar);
begin
   with Message do
   if IsAccel(CharCode, Caption) and Enabled then
   begin
      Click;
      Result := 1;
   end
   else inherited;
end;

{-- TMMBitmapRadioButton ------------------------------------------------------}
procedure TMMBitmapRadioButton.CMEnabledChanged(var Message: TWmNoParams);
begin
   inherited;
   Repaint;
end;

{-- TMMBitmapRadioButton ------------------------------------------------------}
procedure TMMBitmapRadioButton.CMMouseEnter(var Message: TMessage);
begin
   inherited;
   if Enabled and AllowMouseOver then
   begin
      FHasMouse := True;
      Redraw;
    end;
end;

{-- TMMBitmapRadioButton ------------------------------------------------------}
procedure TMMBitmapRadioButton.CMMouseLeave(var Message: TMessage);
begin
   inherited;
   if Enabled and AllowMouseOver then
   begin
      FHasMouse := False;
      Redraw;
   end;
end;

{-- TMMBitmapRadioButton ------------------------------------------------------}
procedure TMMBitmapRadioButton.CMTextChanged(var Message: TWmNoParams);
begin
   inherited;

   Redraw;
end;

{-- TMMBitmapRadioButton ------------------------------------------------------}
procedure TMMBitmapRadioButton.CMVisibleChanged(var Message: TWmNoParams);
begin
   inherited;
   Repaint;
end;

{-- TMMBitmapRadioButton ------------------------------------------------------}
procedure TMMBitmapRadioButton.CNCommand(var Message: TWMCommand);
begin
   if Message.NotifyCode = BN_CLICKED then Click;
end;

{-- TMMBitmapRadioButton ------------------------------------------------------}
procedure TMMBitmapRadioButton.Click;
begin
   inherited Click;
   Checked := True;
end;

{-- TMMBitmapRadioButton ------------------------------------------------------}
procedure TMMBitmapRadioButton.DblClick;
begin
   inherited DblClick;
   Click;
end;

{-- TMMBitmapRadioButton ------------------------------------------------------}
procedure TMMBitmapRadioButton.MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
   if (Button = mbLeft) and Enabled then
   begin
      FMouseIsDown := True;
      Redraw;
      inherited MouseDown(Button, Shift, X, Y);
   end;
end;

{-- TMMBitmapRadioButton ------------------------------------------------------}
procedure TMMBitmapRadioButton.MouseUp(Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
   if (Button = mbLeft) and Enabled then
   begin
      FMouseIsDown := False;
      Redraw;
      inherited MouseUp(Button, Shift, X, Y);
   end;
end;

{-- TMMBitmapRadioButton ------------------------------------------------------}
procedure TMMBitmapRadioButton.PaintControl(Canvas: TCanvas);
var
   SrcRect, DstRect, CaptRect: TRect;
   GlyphWidth, GlyphHeight: integer;
   uFormat: UINT;
begin
   if BitmapValid then
   begin
      if Enabled then
         if FChecked then
            SrcRect := GetSrcRect(1)
         else
            SrcRect := GetSrcRect(0)
      else
         SrcRect := GetSrcRect(2);

      GlyphWidth  := Bitmap.Width div NumGlyphs;
      GlyphHeight := Bitmap.Height;

      case Alignment of
          taLeftJustify  : begin
                              DstRect := Rect(1,
                                              (Height div 2) - (GlyphHeight div 2)-1,
                                              1+GlyphWidth,
                                              (Height div 2) - (GlyphHeight div 2)+GlyphHeight-1);
                           end;
          taRightJustify : begin
                              DstRect := Rect(ClientWidth-GlyphWidth-1,
                                              (Height div 2)-(GlyphHeight div 2)-1,
                                              ClientWidth-1,
                                              (Height div 2)-(GlyphHeight div 2)+GlyphHeight-1);
                           end;
      end;

      with Canvas do
      begin
         IntersectClipRect(Canvas.Handle,0,0,Width,Height);

         if not Transparent then
         begin
            Brush.Color := Color;
            Brush.Style := bsSolid;
            FillRect(ClientRect);
         end;

         DrawTransparentBitmapEx(Canvas.Handle, Bitmap.Handle,
                                 DstRect.Left, DstRect.Top,
                                 SrcRect,
                                 GetTransparentColor);

         Font.Assign(Self.Font);

         if FHasMouse then
         begin
            Font.Style := FFontActive.Style;
            Font.Color := FFontActive.Color;
         end
         else
         begin
            Font.Style := FFontInactive.Style;
            Font.Color := FFontInactive.Color;
         end;

         case Alignment of
             taLeftJustify  : CaptRect := Rect((GlyphWidth)+Margin,0,
                                                ClientWidth-1, ClientHeight-1);
             taRightJustify : CaptRect := Rect(1, 0,
                                               ClientWidth-((GlyphWidth)+Margin),
                                               ClientHeight-1);
         end;
         uFormat := DT_SINGLELINE or DT_END_ELLIPSIS or DT_VCENTER;

         Brush.Style := bsClear;

         if not Enabled then
         begin
            OffsetRect(CaptRect, 1, 1);
            Font.Color := clBtnHighlight;
            DrawText(Handle, PChar(Caption), Length(Caption), CaptRect, uFormat);
            OffsetRect(CaptRect, -1, -1);
            Font.Color := clBtnShadow;
         end;
         DrawText(Handle, PChar(Caption), Length(Caption), CaptRect, uFormat);

         Brush.Style := bsSolid;
      end;
   end
   else
   begin
      with Canvas do
      begin
         Font        := Self.Font;
         Font.Color  := clBlack;
         Brush.Style := bsClear;
         Pen.Style   := psDot;
         TextOut((ClientRect.Right-TextWidth(Caption)) div 2,(ClientRect.Bottom-TextHeight(Caption)) div 2,Caption);
         Rectangle(ClientRect.Left,ClientRect.Top,ClientRect.Right,ClientRect.Bottom);
      end;
   end;
end;

{-- TMMBitmapRadioButton ------------------------------------------------------}
procedure TMMBitmapRadioButton.Paint;
begin
   if (FSaveBitmap <> nil) then
   begin
      { save the actual background }
      FSaveBitmap.Canvas.CopyRect(Rect(0,Height,Width,2*Height),Canvas,ClientRect);

      PaintControl(Canvas);
   end;
end;

{== TMMBitmapCheckBox =========================================================}
constructor TMMBitmapCheckBox.Create(aOwner: TComponent);
begin
   inherited Create(AOwner);

   if not (csDesigning in ComponentState) then
      ControlStyle := ControlStyle + [csSetCaption];

   ControlStyle := ControlStyle - [csOpaque];

   FFontActive          := TMMFontStyle.Create;
   FFontActive.Parent   := Self;
   FFontActive.Color    := clRed;
   FFontActive.Style    := [];

   FFontInactive        := TMMFontStyle.Create;
   FFontInactive.Parent := Self;
   FFontInactive.Color  := clBlack;
   FFontInactive.Style  := [];

   FSaveBitmap          := TBitmap.Create;
   FAlignment           := taLeftJustify;
   FAllowGrayed         := False;
   FChecked             := False;
   FState               := cbUnchecked;
   FMargin              := 7;
   FNumGlyphs           := 4;
   FMouseOver           := False;
   Transparent          := True;

   SetBounds(0,0,100,17);

   ErrorCode := ComponentRegistered(InitCode, Self, ClassName);
   if (ErrorCode <> 0) then RegisterFailed(InitCode, Self , ClassName);
end;

{-- TMMBitmapCheckBox ---------------------------------------------------------}
destructor TMMBitmapCheckBox.Destroy;
begin
   FSaveBitmap.Free;
   FSaveBitmap := nil;

   FFontActive.Free;
   FFontInActive.Free;

   inherited Destroy;
end;

{-- TMMBitmapCheckBox ---------------------------------------------------------}
procedure TMMBitmapCheckBox.BitmapChanged;
begin
   DetectNumGlyphs;
end;

{-- TMMBitmapCheckBox ---------------------------------------------------------}
procedure TMMBitmapCheckBox.DetectNumGlyphs;
begin
   if (csLoading in ComponentState) or
      (csReading in ComponentState) or
      (csDestroying in ComponentState) then exit;

   if BitmapValid then
   with Bitmap do
   begin
      if (FNumGlyphs = 1) and (Width mod Height = 0) then
      begin
         FNumGlyphs := Width div Height;
         if FNumGlyphs > 4 then FNumGlyphs := 1;
      end;
   end;
   Repaint;
end;

{-- TMMBitmapCheckBox ---------------------------------------------------------}
procedure TMMBitmapCheckBox.SetBounds(aLeft, aTop, aWidth, aHeight: Integer);
begin
   if (Width <> aWidth) or (Height <> aHeight) and (FSaveBitmap <> nil) then
   begin
      FSaveBitmap.Width  := aWidth;
      FSaveBitmap.Height := 2*aHeight;
   end;

   inherited SetBounds(aLeft, aTop, aWidth, aHeight);
end;

{-- TMMBitmapCheckBox ---------------------------------------------------------}
procedure TMMBitmapCheckBox.Redraw;
begin
   if (csDesigning in ComponentState) then Repaint
   else
   begin
      { first copy the background to our bitmap }
      FSaveBitmap.Canvas.CopyRect(Rect(0,0,Width,Height),
                                  FSaveBitmap.Canvas,
                                  Rect(0,Height,Width,2*Height));
      { now draw the button to the bitmap }
      PaintControl(FSaveBitmap.Canvas);
      { copy to screen }
      Canvas.Draw(0,0,FSaveBitmap);
   end;
end;

{-- TMMBitmapCheckBox ---------------------------------------------------------}
procedure TMMBitmapCheckBox.SetAlignment(aValue: TLeftRight);
begin
   if (aValue <> FAlignment) then
   begin
      FAlignment := aValue;
      Redraw;
   end;
end;

{-- TMMBitmapCheckBox ---------------------------------------------------------}
procedure TMMBitmapCheckBox.SetAllowGrayed(aValue: Boolean);
begin
   if (aValue <> FAllowGrayed) then
   begin
      FAllowGrayed := aValue;
      if not aValue then State := cbUnchecked;
   end;
end;

{-- TMMBitmapCheckBox ---------------------------------------------------------}
procedure TMMBitmapCheckBox.SetChecked(aValue: Boolean);
begin
   if (aValue <> FChecked) and Enabled then
   begin
      FChecked := aValue;
      if aValue then FState := cbChecked else FState := cbUnchecked;
      Redraw;
   end;
end;

{-- TMMBitmapCheckBox ---------------------------------------------------------}
procedure TMMBitmapCheckBox.SetState(aValue: TCheckBoxState);
begin
   if (aValue = cbGrayed) and not FAllowGrayed then Exit;
   if (aValue <> FState) and Enabled then
   begin
      FState := aValue;
      FChecked := FState = cbChecked;
      Redraw;
   end;
end;

{-- TMMBitmapCheckBox ---------------------------------------------------------}
function TMMBitmapCheckBox.GetSrcRect(index: integer): TRect;
begin
   index := Min(index, FNumGlyphs);
   Result.Left := index * (Bitmap.Width div FNumGlyphs);
   Result.Top := 0;
   Result.Right := (index+1) * (Bitmap.Width div FNumGlyphs);
   Result.Bottom := Bitmap.Height;
end;

{-- TMMBitmapCheckBox ---------------------------------------------------------}
procedure TMMBitmapCheckBox.SetMargin(aValue: TMargin);
begin
   if (aValue <> FMargin) then
   begin
      FMargin := aValue;
      Redraw;
   end;
end;

{-- TMMBitmapCheckBox ---------------------------------------------------------}
procedure TMMBitmapCheckBox.SetNumGlyphs(aValue: TNumGlyphs);
begin
   if (aValue <> FNumGlyphs) then
   begin
      FNumGlyphs := MinMax(aValue,1,4);
      Redraw;
   end;
end;

{-- TMMBitmapCheckBox ---------------------------------------------------------}
procedure TMMBitmapCheckBox.WMMouseMove(var Message: TWMMouseMove);
var
   CurrentPoint: TPoint;
begin
   CurrentPoint.X := Message.XPos;
   CurrentPoint.Y := Message.YPos;
   if FMouseOver and not FHasMouse and PtInRect(GetClientRect, CurrentPoint) then
   begin
      FHasMouse := True;
      Redraw;
   end;
   inherited;
end;

{-- TMMBitmapCheckBox ---------------------------------------------------------}
procedure TMMBitmapCheckBox.CMDialogChar(var Message: TCMDialogChar);
begin
   with Message do
   if IsAccel(CharCode, Caption) and Enabled then
   begin
      Click;
      Result := 1;
   end
   else inherited;
end;

{-- TMMBitmapCheckBox ---------------------------------------------------------}
procedure TMMBitmapCheckBox.CMEnabledChanged(var Message: TWmNoParams);
begin
   inherited;
   Repaint;
end;

{-- TMMBitmapCheckBox ---------------------------------------------------------}
procedure TMMBitmapCheckBox.CMMouseEnter(var Message: TMessage);
begin
   inherited;
   if Enabled and AllowMouseOver  then
   begin
      FHasMouse := True;
      Redraw;
   end;
end;

{-- TMMBitmapCheckBox ---------------------------------------------------------}
procedure TMMBitmapCheckBox.CMMouseLeave(var Message: TMessage);
begin
   inherited;
   if Enabled and AllowMouseOver then
   begin
      FHasMouse := False;
      Redraw;
   end;
end;

{-- TMMBitmapCheckBox ---------------------------------------------------------}
procedure TMMBitmapCheckBox.CMTextChanged(var Message: TWmNoParams);
begin
   inherited;

   Redraw;
end;

{-- TMMBitmapCheckBox ---------------------------------------------------------}
procedure TMMBitmapCheckBox.CMVisibleChanged(var Message: TWmNoParams);
begin
   inherited;
   Repaint;
end;

{-- TMMBitmapCheckBox ---------------------------------------------------------}
procedure TMMBitmapCheckBox.CNCommand(var Message: TWMCommand);
begin
   if Message.NotifyCode = BN_CLICKED then Click;
end;

{-- TMMBitmapCheckBox ---------------------------------------------------------}
procedure TMMBitmapCheckBox.Click;
begin
   inherited Click;

   if AllowGrayed then
   case FState of
      cbUnchecked : FState := cbGrayed;
      cbGrayed    : FState := cbChecked;
      cbChecked   : FState := cbUnchecked;
   end
   else case FState of
      cbUnchecked : FState := cbChecked;
      cbChecked   : FState := cbUnchecked;
   end;
   Redraw;
end;

{-- TMMBitmapCheckBox ---------------------------------------------------------}
procedure TMMBitmapCheckBox.DblClick;
begin
   inherited DblClick;
   Click;
end;

{-- TMMBitmapCheckBox ---------------------------------------------------------}
procedure TMMBitmapCheckBox.MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
   if (Button = mbLeft) and Enabled then
   begin
      FMouseIsDown := True;
      Redraw;
      inherited MouseDown(Button, Shift, X, Y);
   end;
end;

{-- TMMBitmapCheckBox ---------------------------------------------------------}
procedure TMMBitmapCheckBox.MouseUp(Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
   if (Button = mbLeft) and Enabled then
   begin
      FMouseIsDown := False;
      Redraw;
      inherited MouseUp(Button, Shift, X, Y);
   end;
end;

{-- TMMBitmapCheckBox ---------------------------------------------------------}
procedure TMMBitmapCheckBox.PaintControl;
var
   SrcRect, DstRect, CaptRect: TRect;
   GlyphWidth, GlyphHeight: integer;
   uFormat: UINT;

begin
   if BitmapValid then
   begin
      if Enabled then
      begin
         case FState of
            cbUnchecked : SrcRect := GetSrcRect(0);
            cbChecked   : SrcRect := GetSrcRect(1);
            cbGrayed    : SrcRect := GetSrcRect(3);
         end;
      end
      else SrcRect := GetSrcRect(2);

      GlyphWidth  := Bitmap.Width div FNumGlyphs;
      GlyphHeight := Bitmap.Height;

      case Alignment of
          taLeftJustify  : begin
                              DstRect := Rect(1,
                                              (Height div 2)-(GlyphHeight div 2)-1,
                                              1+GlyphWidth,
                                              (Height div 2)-(GlyphHeight div 2)+GlyphHeight-1);
                           end;
          taRightJustify : begin
                              DstRect := Rect(ClientWidth-GlyphWidth-1,
                                              (Height div 2)-(GlyphHeight div 2)-1,
                                              ClientWidth-1,
                                              (Height div 2)-(GlyphHeight div 2)+GlyphHeight-1);
                           end;
      end;

      with Canvas do
      begin
         IntersectClipRect(Canvas.Handle,0,0,Width,Height);

         if not Transparent then
         begin
            Brush.Color := Color;
            Brush.Style := bsSolid;
            FillRect(ClientRect);
         end;

         DrawTransparentBitmapEx(Canvas.Handle, Bitmap.Handle,
                                 DstRect.Left, DstRect.Top,
                                 SrcRect,
                                 GetTransparentColor);

         case Alignment of
           taLeftJustify  : CaptRect := Rect((GlyphWidth)+Margin, 0,
                                              ClientWidth-1, ClientHeight-1);
           taRightJustify : CaptRect := Rect(1, 0,
                                             ClientWidth-((GlyphWidth)+Margin),
                                             ClientHeight-1);
         end;
         uFormat := DT_SINGLELINE or DT_END_ELLIPSIS or DT_VCENTER;

         Font := Self.Font;

         if FHasMouse then
         begin
            Font.Style := FontActive.Style;
            Font.Color := FontActive.Color;
         end
         else
         begin
            Font.Style := FontInactive.Style;
            Font.Color := FontInactive.Color;
         end;

         Brush.Style := bsClear;

         if not Enabled then
         begin
            OffsetRect(CaptRect, 1, 1);
            Font.Color := clBtnHighlight;
            DrawText(Handle, PChar(Caption), Length(Caption), CaptRect, uFormat);
            OffsetRect(CaptRect, -1, -1);
            Font.Color := clBtnShadow;
         end;
         DrawText(Handle, PChar(Caption), Length(Caption), CaptRect, uFormat);

         Brush.Style := bsSolid;
      end;
   end
   else
   begin
      with Canvas do
      begin
         Font := Self.Font;
         Font.Color := clBlack;
         Brush.Style := bsClear;
         Pen.Style   := psDot;
         TextOut((ClientRect.Right-TextWidth(Caption)) div 2,(ClientRect.Bottom-TextHeight(Caption)) div 2,Caption);
         Canvas.Rectangle(ClientRect.Left,ClientRect.Top,ClientRect.Right,ClientRect.Bottom);
         Brush.Style := bsSolid;
         Pen.Style := psSolid;
      end;
   end;
end;

{-- TMMBitmapCheckBox ---------------------------------------------------------}
procedure TMMBitmapCheckBox.Paint;
begin
   if (FSaveBitmap <> nil) then
   begin
      { save the actual background }
      FSaveBitmap.Canvas.CopyRect(Rect(0,Height,Width,2*Height),Canvas,ClientRect);

      PaintControl(Canvas);
   end;
end;

end.
