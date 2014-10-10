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
{=  $Date: 11.08.98 - 01:23:42 $                                        =}
{========================================================================}
unit MMEnvelp;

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
  Forms,
  Dialogs,
  MMObj,
  MMDIBCv,
  MMPanel,
  MMUtils,
  MMString,
  MMMulDiv,
  MMMath,
  MMObjLst,
  MMPCMSup,
  MMObsrv;

type
  TMMEnvelopeKind = (ekRectangle, ekCircle, ekOwnerDraw);
  TMMEnvelopeDrawPoint = procedure(Sender: TObject; Canvas: TCanvas;
                                   Rect: TRect; Selected: Boolean) of object;

  TMMEnvelope = class;

  {-- TMMEnvelopePoint --------------------------------------------------}
  TMMEnvelopePoint = class(TObject)
  private
    FSelected: Boolean;
    FX_Value: Longint;
    FY_Value: Longint;
     procedure   Store(S: TStream); virtual;
     procedure   Load(S: TStream); virtual;
    procedure SetSelected(const Value: Boolean);
    procedure SetX_Value(const Value: Longint);
    procedure SetY_Value(const Value: Longint);

  public


     constructor Create;
     constructor CreateEx(X,Y: integer; Sel: Boolean);

     procedure   SetParams(X,Y: integer; Sel: Boolean);
     procedure   Assign(Source: TObject);
  published
     property Selected: Boolean read FSelected write SetSelected;
     property _Selected: Boolean read FSelected write SetSelected;
     property X_Value : Longint read FX_Value write SetX_Value;
     property Y_Value : Longint read FY_Value write SetY_Value;
  end;

  {-- TMMEnvelopePointList ----------------------------------------------}
  TMMEnvelopePointList = class(TObjectList)
  private
    FEnvelope: TMMEnvelope;

    procedure PutPoint(Index: integer; Point: TMMEnvelopePoint);
    function  GetPoint(Index: integer): TMMEnvelopePoint;

  protected
    procedure ReadData(S: TStream); override;
    procedure WriteData(S: TStream); override;

  public
    procedure Assign(Source: TPersistent); override;
    property  Items[Index: integer]: TMMEnvelopePoint read GetPoint write PutPoint; default;
  end;

  {-- TMMEnvelope -------------------------------------------------------}
  TMMEnvelope = class(TMMMarkerPanel)
  private
    FDIBCanvas      : TMMDIBCanvas;
    FPoints         : TMMEnvelopePointList;
    FTempPoint      : TMMEnvelopePoint;
    FKind           : TMMEnvelopeKind;
    FPointSize      : integer;
    FStartIndex     : integer;
    FCurIndex       : integer;
    FUpSelect       : Boolean;
    FShiftBeginX    : Longint; { StartPunkt der MausOperation X values     }
    FShiftBeginY    : Longint; { StartPunkt der MausOperation Y Values     }
    FMinShiftX      : Longint; { max Shiftbereich nach links immer negativ }
    FMaxShiftX      : Longint; { max Shiftbereich nach rechts immer pos.   }
    FMinShiftY      : Longint; { max Shiftbereich nach oben immer negativ  }
    FMaxShiftY      : Longint; { max Shiftbereich nach unten immer pos.    }
    FButton         : TMouseButton;
    FDragOffset     : TPoint;
    FDragRect       : TRect;
    FDragging       : Boolean;
    FMoving         : Boolean;
    FDrawMidLine    : Boolean;
    FMidLineColor   : TColor;
    FLineColor      : TColor;
    FPointColor     : TColor;
    FSelectedColor  : TColor;
    FMoveFirstPoint : Boolean;
    FMoveLastPoint  : Boolean;
    FObservable     : TMMObservable;

    FOnChange       : TNotifyEvent;
    FOnDrawPoint    : TMMEnvelopeDrawPoint;

    procedure SetMovePoints(Index: integer; aValue: Boolean);
    procedure SetKind(aValue: TMMEnvelopeKind);
    procedure SetColors(index: integer; aValue: TColor);
    procedure SetDrawMidLine(aValue: Boolean);
    procedure SetPointSize(aValue: integer);
    procedure SetPoints(aValue: TMMEnvelopePointList);
    function  GetCount: integer;
    function  Get_YValue(X_Value: Longint): Longint;
    function  GetSelected(Index: integer): Boolean;
    procedure SetSelected(Index: integer; aValue: Boolean);
    function  GetSelectedCount: integer;
    procedure CreateInitPoints;
    procedure GetMaxRange(Index: integer; var minX, maxX, minY, maxY: Longint);
    procedure RemapPoints(oldMinX,oldMaxX,oldMinY,oldMaxY: Longint);
    procedure DoChanged(Sender: TObject);
    procedure DrawEnvelopePoints(Canvas: TMMDIBCanvas);
    procedure DrawEnvelope;

  protected
    procedure VLineDoted(aCanvas: TCanvas; x, y1, y2: integer; Clr: TColorRef); override;
    procedure HLineDoted(aCanvas:TCanvas;x1,x2,y:integer;Clr:TColorRef); override;
    procedure MouseDown(Button: TMouseButton; Shift: TShiftState;
                        X, Y: integer); override;
    procedure MouseMove(Shift: TShiftState; X, Y: integer); override;
    procedure MouseUp(Button: TMouseButton; Shift: TShiftState;
                      X, Y: integer); override;
    procedure Paint; override;
    procedure Changed; override;
    procedure RangeChanged; override;
    procedure DrawPoint(Canvas: TCanvas; Rect: TRect; Selected: Boolean); dynamic;

  public
    constructor Create(AOwner: TComponent); override;
    destructor  Destroy; override;

    procedure SetBounds(aLeft, aTop, aWidth, aHeight: integer); override;

    procedure AddObserver(O: TMMObserver);
    procedure RemoveObserver(O: TMMObserver);

    procedure SetRangeAll(MinX, MaxX, MinY, MaxY, YBase: Longint); override;

    { TODO: einige Eigenschaften verstecken }
    procedure Clear;
    procedure Reset;
    function  AddPoint(aPoint: TMMEnvelopePoint; Align: Boolean): Boolean;
    procedure DelPoint(Index: integer);
    function  LocatePoint(X_Value: Longint): integer;
    function  FindPoint(X_Value: Longint): integer;
    function  FindPointAtPos(X, Y: integer): integer;
    function  QueryPoint(Point: TMMEnvelopePoint): Boolean;
    procedure DeleteSelected;
    procedure SelectAll(State: Boolean);
    procedure SelectRange(idxA, idxB: integer; State: Boolean);
    procedure SelectArea(Area: TRect; State: Boolean);
    procedure QueryPolyMove(var minX, maxX, minY, maxY: Longint);
    procedure PolyShift(DiffX, DiffY: Longint);

    procedure Scale(Factor: Float);

    property  Count: integer read GetCount;
    property  YValue[X_Value: Longint]: Longint read Get_YValue;
    property  Select[Index: integer]: Boolean read GetSelected write SetSelected;
    property  CurrentIndex: integer read FCurIndex;
    property  SelectedCount: integer read GetSelectedCount;

  published
    { Events }
    property OnClick;
    property OnDblClick;
    property OnMouseDown;
    property OnMouseMove;
    property OnMouseUp;
    property OnChange: TNotifyEvent read FOnChange write FOnChange;
    property OnDrawPoint: TMMEnvelopeDrawPoint read FOnDrawPoint write FOnDrawPoint;

    property Align;
    property Bevel;
    property Color default clBtnFace;
    property Width default 200;
    property Height default 100;
    property ParentShowHint;
    property ParentColor default False;
    property ShowHint;
    property Visible;
    property Enabled;
    property Kind: TMMEnvelopeKind read FKind write SetKind default ekRectangle;
    property MidLineColor: TColor index 0 read FMidLineColor write SetColors default clBlack;
    property LineColor: TColor index 1 read FLineColor write SetColors default clBlack;
    property PointColor: TColor index 2 read FPointColor write SetColors default clWhite;
    property SelectedColor: TColor index 3 read FSelectedColor write SetColors default clBlack;
    property PointSize: integer read FPointSize write SetPointSize default 6;
    property DrawMidLine: Boolean read FDrawMidLine write SetDrawMidLine default True;
    property MoveFirstPoint: Boolean index 0 read FMoveFirstPoint write SetMovePoints default True;
    property MoveLastPoint: Boolean index 1 read FMoveLastPoint write SetMovePoints default True;
    property Points: TMMEnvelopePointList read FPoints write SetPoints;
  end;

implementation

const
   STREAMKENNUNG : Longint = $00564E45; { 'ENV ' }

{== TMMEnvelopePoint ====================================================}
constructor TMMEnvelopePoint.Create;
begin
   inherited Create;

   X_Value := 0;
   Y_Value := 0;
   Selected := False;
end;

{-- TMMEnvelopePoint ----------------------------------------------------}
constructor TMMEnvelopePoint.CreateEx(X,Y: integer; Sel: Boolean);
begin
   inherited Create;

   X_Value := X;
   Y_Value := Y;
   Selected := Sel;
end;

{-- TMMEnvelopePoint ----------------------------------------------------}
procedure TMMEnvelopePoint.Store(S: TStream);
begin
   S.WriteBuffer(X_Value,SizeOf(X_Value));
   S.WriteBuffer(Y_Value,SizeOf(Y_Value));
   S.WriteBuffer(Selected,SizeOf(Selected));
end;

{-- TMMEnvelopePoint ----------------------------------------------------}
procedure TMMEnvelopePoint.Load(S: TStream);
begin
   S.ReadBuffer(FX_Value,SizeOf(FX_Value));
   S.ReadBuffer(FY_Value,SizeOf(FY_Value));
   S.ReadBuffer(FSelected,SizeOf(FSelected));
end;

{-- TMMEnvelopePoint ----------------------------------------------------}
procedure TMMEnvelopePoint.Assign(Source: TObject);
begin
  if Source is TMMEnvelopePoint then
  begin
     SetParams(TMMEnvelopePoint(Source).X_Value,
               TMMEnvelopePoint(Source).Y_Value,
               TMMEnvelopePoint(Source).Selected);
  end;
end;

{-- TMMEnvelopePoint ----------------------------------------------------}
procedure TMMEnvelopePoint.SetParams(X,Y: integer; Sel: Boolean);
begin
   X_Value := X;
   Y_Value := Y;
   Selected := Sel;
end;

{== TMMEnvelopePointList ================================================}
procedure TMMEnvelopePointList.PutPoint(Index: integer; Point: TMMEnvelopePoint);
begin
   Put(Index, Point);
end;

{-- TMMEnvelopePointList ------------------------------------------------}
function TMMEnvelopePointList.GetPoint(Index: integer): TMMEnvelopePoint;
begin
   Result := TMMEnvelopePoint(Get(Index));
end;

{-- TMMEnvelopePointList ------------------------------------------------}
procedure TMMEnvelopePointList.Assign(Source: TPersistent);
var
   i: integer;
   pt: TMMEnvelopePoint;

begin
   if (Source is TMMEnvelopePointList) or (Source = nil) then
   begin
      BeginUpdate;
      try
         FreeAll;
         if (Source <> nil) then
         for i := 0 to TMMEnvelopePointList(Source).Count-1 do
         begin
            pt := TMMEnvelopePoint.Create;
            pt.Assign(TMMEnvelopePointList(Source)[i]);
            pt.Selected := False;
            AddObject(pt);
         end;
      finally
         EndUpdate;
      end;
      exit;
   end;
   inherited assign(Source);
end;

{-- TMMEnvelopePointList ------------------------------------------------}
procedure TMMEnvelopePointList.ReadData(S: TStream);
Var
   Kennung: Longint;
   ObjCount,
   Index: TOLSize;
   Destroy: Boolean;
   MinX,MaxX,MinY,MaxY: Longint;

begin
   BeginUpdate;
   try
      S.ReadBuffer(Kennung,sizeOf(STREAMKENNUNG));
      if (Kennung <> STREAMKENNUNG) then
         raise EStreamError.Create('Invalid Object stream');
      FreeAll;
      { load stream items }
      S.ReadBuffer(Destroy,SizeOf(Destroy));
      DestroyObjects := Destroy;

      S.ReadBuffer(MinX,SizeOf(MinX));
      S.ReadBuffer(MaxX,SizeOf(MaxX));
      S.ReadBuffer(MinY,SizeOf(MinY));
      S.ReadBuffer(MaxY,SizeOf(MaxY));

      S.ReadBuffer(ObjCount,SizeOf(Objcount));  { Read in Object count }
      { make sure we have not to much points and load only our limit }
      ObjCount := Min(ObjCount,(FEnvelope.RangeMaxX-FEnvelope.RangeMinX)+1);
      if Capacity-Count < ObjCount then Capacity := Count+ObjCount;

      { Read in Object Count }
      for Index := 0 to ObjCount-1 do
      begin
          AddObject(ReadObjectFromStream(S));
          TMMEnvelopePoint(Items[Index]).Selected := False;
      end;

      FEnvelope.RemapPoints(MinX,MaxX,MinY,MaxY);

   finally
      EndUpdate;
   end;
end;

{-- TMMEnvelopePointList ------------------------------------------------}
procedure TMMEnvelopePointList.WriteData(S: TStream);
var
   Index,
   ObjCount: TOlSize;
   Destroy: Boolean;
   Value: Longint;

begin
   { Write list to Stream }
   S.WriteBuffer(STREAMKENNUNG,SizeOf(STREAMKENNUNG));
   Destroy := DestroyObjects;
   S.WriteBuffer(Destroy,SizeOf(Destroy));

   Value := FEnvelope.RangeMinX;
   S.WriteBuffer(Value, SizeOf(Value));
   Value := FEnvelope.RangeMaxX;
   S.WriteBuffer(Value, SizeOf(Value));
   Value := FEnvelope.RangeMinY;
   S.WriteBuffer(Value, SizeOf(Value));
   Value := FEnvelope.RangeMaxY;
   S.WriteBuffer(Value, SizeOf(Value));

   ObjCount := Count;
   S.WriteBuffer(ObjCount,SizeOf(ObjCount));
   for Index := 0 to Count-1 do
       WriteObjectToStream(Items[Index],S);
end;

{== TMMEnvelope =========================================================}
constructor TMMEnvelope.Create(AOwner: TComponent);
begin
   inherited Create(AOwner);

   FObservable := TMMObservable.Create;

   FDIBCanvas := TMMDIBCanvas.Create(Self);
   FDIBCanvas.SetBounds(0,0,Width,Height);

   FPoints := TMMEnvelopePointList.Create;
   FPoints.OnChange := DoChanged;
   FPoints.FEnvelope := Self;

   FTempPoint :=  TMMEnvelopePoint.Create;

   FMoveFirstPoint := True;
   FMoveLastPoint := True;
   FKind     := ekRectangle;
   FDragging := False;
   FMoving   := False;
   FUpSelect := False;
   FStartIndex := 0;
   FCurIndex := -1;
   FDrawMidLine := True;
   FMidLineColor := clBlack;
   FLineColor := clBlack;
   FPointColor := clWhite;
   FSelectedColor := clBlack;
   FPointSize := 6;

   Width := 200;
   Height := 100;
   Color := clBtnFace;

   CreateInitPoints;

   ErrorCode := ComponentRegistered(InitCode, Self, ClassName);
   if (ErrorCode <> 0) then RegisterFailed(InitCode, Self , ClassName);
end;

{-- TMMEnvelope ---------------------------------------------------------}
destructor TMMEnvelope.Destroy;
begin
   FDIBCanvas.Free;
   FPoints.Free;
   FTempPoint.Free;

   FObservable.Free;
   FObservable:= nil;

   inherited Destroy;
end;

{-- TMMEnvelope ---------------------------------------------------------}
procedure TMMEnvelope.AddObserver(O: TMMObserver);
begin
   FObservable.AddObserver(O);
end;

{-- TMMEnvelope ---------------------------------------------------------}
procedure TMMEnvelope.RemoveObserver(O: TMMObserver);
begin
   if (FObservable <> nil) then
       FObservable.RemoveObserver(O);
end;

{-- TMMEnvelope ---------------------------------------------------------}
procedure TMMEnvelope.SetBounds(aLeft, aTop, aWidth, aHeight: integer);
var
  W, H: Integer;

begin
   W := Width;
   H := Height;
   inherited SetBounds(aLeft, aTop, aWidth, aHeight);

   if ((W <> Width) or (H <> Height)) and
      (Width > 0) and (Height > 0) and (FDIBCanvas <> nil) then
   begin
      FDIBCanvas.SetBounds(0,0,Width,Height);
      Invalidate;
   end;
end;

{-- TMMEnvelope ---------------------------------------------------------}
procedure TMMEnvelope.SetPoints(aValue: TMMEnvelopePointList);
begin
   if (aValue <> FPoints) then FPoints.Assign(aValue);
end;

{-- TMMEnvelope ---------------------------------------------------------}
procedure TMMEnvelope.DoChanged(Sender: TObject);
begin
   Changed;
end;

{-- TMMEnvelope ---------------------------------------------------------}
procedure TMMEnvelope.Changed;
begin
   inherited Changed;

   if not (csReading in ComponentState) and
      not (csLoading in ComponentState) then
   begin

      { go trough the list and notify }
      FObservable.NotifyObservers(Self);

      if assigned(FOnChange) then FOnChange(Self);
   end;
end;

{-- TMMEnvelope ---------------------------------------------------------}
procedure TMMEnvelope.SetRangeAll(MinX, MaxX, MinY, MaxY, YBase: Longint);
var
   oldMinX,oldMaxX,oldMinY,oldMaxY: Longint;

begin
   if (MinX > MaxX) then SwapLong(MinX, MaxX);
   if (MinY > MaxY) then SwapLong(MinY, MaxY);

   if (MinX <> RangeMinX) or (MaxX <> RangeMaxX) or
      (MinY <> RangeMinY) or (MaxY <> RangeMaxY) or
      (YBase <> BaseY) then
   begin
      oldMinX := RangeMinX;
      oldMaxX := RangeMaxX;
      oldMinY := RangeMinY;
      oldMaxY := RangeMaxY;

      inherited SetRangeAll(MinX,MaxX,MinY,MaxY,YBase);

      RemapPoints(oldMinX,oldMaxX,oldMinY,oldMaxY);
      Invalidate;
   end;
end;

{-- TMMEnvelope ---------------------------------------------------------}
procedure TMMEnvelope.RemapPoints(oldMinX,oldMaxX,oldMinY,oldMaxY: Longint);
var
   i: integer;

begin
   if Count > 0 then
   for i := 0 to Count-1 do
   begin
      with Points[i] do
      begin
         if (i = 0) then
            X_Value := RangeMinX
         else if (i = Count-1) then
            X_Value := RangeMaxX
         else
            X_Value := Limit(MulDiv32(X_Value-oldMinX,RangeMaxX-RangeMinX,oldMaxX-oldMinX)+RangeMinX,RangeMinX,RangeMaxX);
         Y_Value := Limit(MulDiv32(Y_Value-oldMinY,RangeMaxY-RangeMinY,oldMaxY-oldMinY)+RangeMinY,RangeMinY,RangeMaxY);
      end;
      Changed;
   end;
end;

{-- TMMEnvelope ---------------------------------------------------------}
procedure TMMEnvelope.Scale(Factor: Float);
var
   i: integer;
   von, bis: integer;
   FactorMin, FactorMax: Float;
   Lim1, Lim2: Float;

begin
   FactorMin := -MaxLongint;
   FactorMax := +MaxLongint;

   von := ord(not FMoveFirstPoint);
   bis := Count-(1+ord(not FMoveLastPoint));
   for i := von to bis do
   if Points[i].Y_Value <> 0 then
   begin
      Lim1 := RangeMinY / Points[i].Y_Value;
      Lim2 := RangeMaxY / Points[i].Y_Value;
      FactorMax := LimitR(FactorMax, Lim1, Lim2);
      FactorMin := LimitR(FactorMin, Lim1, Lim2);
   end;

   Factor := LimitR(Factor, FactorMin, FactorMax);

   if (Factor <> 1.0) then
   begin
      for i := von to bis do
          Points[i].Y_Value := Round(Factor * Points[i].Y_Value);
      Changed;
   end;
end;

{-- TMMEnvelope ---------------------------------------------------------}
function TMMEnvelope.GetCount: integer;
begin
   Result := FPoints.Count;
end;

{-- TMMEnvelope ---------------------------------------------------------}
procedure TMMEnvelope.CreateInitPoints;
begin
   FTempPoint.X_Value := RangeMinX;
   FTempPoint.Y_Value := BaseY;
   FTempPoint.Selected := False;
   AddPoint(FTempPoint,False);

   FTempPoint.X_Value := RangeMaxX;
   FTempPoint.Y_Value := BaseY;
   FTempPoint.Selected := False;
   AddPoint(FTempPoint,False);
   {$IFDEF WIN32}
   {$IFDEF TRIAL}
   {$DEFINE _HACK1}
   {$I MMHACK.INC}
   {$ENDIF}
   {$ENDIF}
end;

{-- TMMEnvelope ---------------------------------------------------------}
{ AddPoint fügt einen Punkt in die Liste ein, AddPoint erzeugt eine Kopie}
function TMMEnvelope.AddPoint(aPoint: TMMEnvelopePoint; Align: Boolean): Boolean;
var
  i: integer;
  NewPoint: TMMEnvelopePoint;

begin
   Result := False;
   if QueryPoint(aPoint) then   { passt hier Punkt ueberhaupt hin ? }
   begin
      NewPoint := TMMEnvelopePoint.Create;
      NewPoint.Assign(aPoint);

      i := LocatePoint(NewPoint.X_Value);
      if (i < 1) or (i >= Count) then Points.AddObject(NewPoint)
      else
      begin
         { neuen Punkt genau auf Linie zwischen zwei Punken einfügen }
         if Align then
         with NewPoint do
         begin
            { Stefans Dreisatz oder weiß der Geier :-)     }
            { A := 1.Punkt B = 2.Punkt C = neuer (X) Punkt }
            { CY := (CX-AX) * (BY-AY) div (BX-AX) + AY     }
            Y_Value := (MulDiv32(X_Value - Points[i-1].X_Value,
                               Points[i].Y_Value - Points[i-1].Y_Value,
                               Points[i].X_Value - Points[i-1].X_Value)
                             + Points[i-1].Y_Value);
         end;
         Points.Insert(i, NewPoint);
      end;
      Result := True;
   end;
   {$IFDEF WIN32}
   {$IFDEF TRIAL}
   {$DEFINE _HACK2}
   {$I MMHACK.INC}
   {$ENDIF}
   {$ENDIF}
end;

{-- TMMEnvelope ---------------------------------------------------------}
{ Entfernt einen Punkt komplett aus der Liste                            }
procedure TMMEnvelope.DelPoint(Index: integer);
begin
   if (Index > 0) and (Index < Count-1) then
   begin
      Points.FreeAt(Index);
      Points.Pack;
   end;
end;

{-- TMMEnvelope ---------------------------------------------------------}
procedure TMMEnvelope.Clear;
var
   i: integer;

begin
   Points.BeginUpdate;
   try
      if Count > 2 then for i := Count-2 downTo 1 do Points.FreeAt(i);
      Points.Pack;
   finally
      Points.EndUpdate;
   end;
   Reset;
end;

{-- TMMEnvelope ---------------------------------------------------------}
procedure TMMEnvelope.Reset;
var
   i: integer;

begin
   if Count > 0 then for i := 0 to Count-1 do Points[i].Y_Value := BaseY;
   Changed;
end;

{-- TMMEnvelope ---------------------------------------------------------}
{ LocatePoint gibt den Index des ersten Points, der rechts von Time liegt,
  zurueck. Ist die Liste leer: -1 , gibt es kein rechtes Element mehr: Count(!) }
function TMMEnvelope.LocatePoint(X_Value: Longint): integer; {index d. Nachfolgers}
var
   L, H : integer;

begin
   if Count = 0 then
   begin
      Result := -1;
   end
   else if Points[Count-1].X_Value < X_Value then
   begin
      Result := Count;
   end
   else
   begin
      L := 0;
      H := Count-1;
      Result := H shr 1;
      while L < H do
      begin
         if Points[Result].X_Value <= X_Value then
            L := Result+1
         else
            H := Result;
         Result := (L + H) shr 1;
     end;
   end;
end;

{-- TMMEnvelope ---------------------------------------------------------}
{ FindPoint gibt genau den Index des Punktes zurueck, oder -1 }
function TMMEnvelope.FindPoint(X_Value: Longint): integer;
var
  i : integer;

begin
   Result := -1;
   i := LocatePoint(X_Value);
   if (i > 0) and (i <= Count) then
   begin
      if X_Value = Points[i-1].X_Value then
      begin
         Result := i-1;
      end;
   end;
end;

{-- TMMEnvelope ---------------------------------------------------------}
{ FindPointAtPos gibt den Index des Punktes zurueck der im Bereich
  von X und Y liegt, oder -1 }
function TMMEnvelope.FindPointAtPos(X, Y: integer): integer;
var
  von, bis,
  X2,Y2,
  Value,MinValue: Longint;
  i: integer;

begin
   Result := -1;
   von := Max(LocatePoint(DispMinX-1)-2,0);  { first point }
   bis := Min(LocatePoint(DispMaxX),Count-1);{ last point  }
   MinValue := MMAXLONG;
   if FKind = ekCircle then
   begin
      for i := von to bis do           { search next Point }
      begin
         X2 := X_ToPixel(Points[i].X_Value);
         Y2 := Y_ToPixel(Points[i].Y_Value);

         { Stefan's Satz des Pythagoras :-) }
         Value := ((X - X2) * (X - X2)) + ((Y - Y2) * (Y - Y2));
         if Value < MinValue then
         begin
            MinValue := Value;
            Result := i;
         end;
      end;
      { near enough at point ? }
      if MinValue >= (FPointSize*FPointSize)div 4 then Result := -1;
   end
   else  { if Kind = ekRectangle or ekOwnerdraw }
   begin
      for i := von to bis do
      begin
         X2 := X_ToPixel(Points[i].X_Value);
         Y2 := Y_ToPixel(Points[i].Y_Value);

         if inMinMax(X, X2 - FPointSize div 2, X2 + FPointSize div 2) and
            inMinMax(Y, Y2 - FPointSize div 2, Y2 + FPointSize div 2) then
         begin
            { nur die Punkt innerhalb des Rectangle interessieren }
            { Abstand zum Zentrum berechnen ( Quadrat davon )     }
            Value := ((X - X2) * (X - X2)) + ((Y - Y2) * (Y - Y2));
            if Value < MinValue then
            begin
               MinValue := Value;
               Result := i;
            end;
         end;
      end;
   end;
end;

{-- TMMEnvelope ---------------------------------------------------------}
{ QueryPoint sagt, ob dieser punkt eingefuegt werden kann.                    }
function TMMEnvelope.QueryPoint(Point: TMMEnvelopePoint): Boolean;
var
   i: integer;

begin
   Result := True;
   if (Count >= 2) then
   for i := 0 to Count-1 do
   begin
      if ((i = 0) and (Point.X_Value <= Points[i].X_Value)) or
         ((i = Count-1) and (Point.X_Value >= Points[i].X_Value)) or
         (Points[i].X_Value = Point.X_Value) then
      begin
         Result := False;
         exit;
      end;
   end;
end;

{-- TMMEnvelope ---------------------------------------------------------}
function TMMEnvelope.Get_YValue(X_Value: Longint): Longint;
var
   i: integer;

begin
   i := LocatePoint(MinMax(X_Value,RangeMinX,RangeMaxX));
   { A := 1.Punkt B = 2.Punkt C = neuer (X) Punkt }
   { CY := (CX-AX) * (BY-AY) div (BX-AX) + AY     }
   Result :=  Points[i-1].Y_Value +
               MulDiv32(X_Value - Points[i-1].X_Value,
                       Points[i].Y_Value - Points[i-1].Y_Value,
                       Points[i].X_Value - Points[i-1].X_Value);
end;

{-- TMMEnvelope ---------------------------------------------------------}
function TMMEnvelope.GetSelected(Index: integer): Boolean;
begin
   Result := False;
   if Count > 0 then
      if inRange(Index, 0, Count-1) then
         Result := Points[Index].Selected;
end;

{-- TMMEnvelope ---------------------------------------------------------}
procedure TMMEnvelope.SetSelected(Index: integer; aValue: Boolean);
begin
   if Count > 0 then
   begin
      if inRange(Index,ord(not FMoveFirstPoint),Count-(1+ord(not FMoveLastPoint))) then
      with Points[Index] do
      if Selected <> aValue then
      begin
         Selected := aValue;
         Invalidate;
     end;
   end;
end;

{ Alles wird selektiert oder deselektiert }
{-- TMMEnvelope ---------------------------------------------------------}
procedure TMMEnvelope.SelectAll(State: Boolean);
begin
   SelectRange(0,Count-1,State);
end;

{ von IdxA bis IdxB wird selektiert oder deselektiert }
{-- TMMEnvelope ---------------------------------------------------------}
procedure TMMEnvelope.SelectRange(idxA, idxB: integer; State: Boolean);
var
   i: integer;

begin
   if Count > 0 then
   begin
      if idxA > idxB then SwapInt(idxA, idxB);

      idxA := Limit(idxA, ord(not FMoveFirstPoint), idxB);
      idxB := Limit(idxB, idxA, Count-(1+ord(not FMoveLastPoint)));

      for i := idxA to idxB do
      begin
         with Points[i] do
         if Selected <> State then
         begin
            Selected := State;
         end;
      end;
      Invalidate;
   end;
end;

{ Select all Points in Range (Pixel!) }
{-- TMMEnvelope ---------------------------------------------------------}
procedure TMMEnvelope.SelectArea(Area: TRect; State: Boolean);
var
   i, von, bis: integer;

begin
   with Area do
   begin
      von := LocatePoint(PixelTo_X(Left));
      bis := LocatePoint(PixelTo_X(Right));

      if von > bis then SwapInt(von,bis);

      von := Max(von-1,ord(not FMoveFirstPoint));
      bis := Min(bis+1,Count-(1+ord(not FMoveLastPoint)));

      {$IFDEF WIN32}
      {$IFDEF TRIAL}
      {$DEFINE _HACK3}
      {$I MMHACK.INC}
      {$ENDIF}
      {$ENDIF}

      for i := von to bis do
      begin
         with Points[i] do
         if inRange(X_ToPixel(X_Value), Left, Right) and
            inRange(Y_ToPixel(Y_Value), Top, Bottom) then
         begin
            if Selected <> State then
            begin
               Selected := State;
            end;
         end;
      end;
      Invalidate;
   end;
end;

{-- TMMEnvelope ---------------------------------------------------------}
function TMMEnvelope.GetSelectedCount: integer;
var
   i: integer;

begin
   Result := 0;
   for i := 0 to Count-1 do if Points[i].Selected then inc(Result);
end;

{-- TMMEnvelope ---------------------------------------------------------}
procedure TMMEnvelope.DeleteSelected;
var
   i: integer;

begin
   if Count > 0 then
   begin
      for i := Count-1 downto 0 do if Select[i] then DelPoint(i);
   end;
end;

{ GetMaxRange schraenkt den Bereich evtl. so ein, falls Points[Index]
 das erfordert. }
{-- TMMEnvelope ---------------------------------------------------------}
procedure TMMEnvelope.GetMaxRange(Index: integer; var minX, maxX, minY, maxY: Longint);
begin
   if (Index >= 0) and (Index <= Count-1) then
   begin
      minY := Limit(minY, RangeMinY - Points[Index].Y_Value, 0);
      maxY := Limit(maxY, RangeMaxY - Points[Index].Y_Value, 0);

      if (Index = 0) then
      begin
         minX := Limit(minX, -Points[Index].X_Value, 0);
         maxX := Limit(maxX, Points[Index].X_Value, 0);
      end
      else if (Index = Count-1) then
      begin
         minX := Limit(minX, Points[Index].X_Value, 0);
         maxX := Limit(maxX, -Points[Index].X_Value, 0);
      end
      else
      begin
         if Select[Index-1] <> Select[Index] then
            minX := Limit(minX, (Points[Index-1].X_Value+1)-Points[Index].X_Value,0);

         if Select[Index+1] <> Select[Index] then
            maxX := Limit(maxX, Points[Index+1].X_Value-(Points[Index].X_Value+1),0);
      end;
   end;
end;

{ Findet die maximal bzw. minimal Grenzen beim bewegen von mehreren Punkten }
{-- TMMEnvelope ---------------------------------------------------------}
procedure TMMEnvelope.QueryPolyMove(var minX, maxX, minY, maxY: Longint);
var
   i : integer;

begin
   if Count > 0 then
   begin
      for i := 0 to Count-1 do
      begin
         if Select[i] then GetMaxRange(i, minX, maxX, minY, maxY);
      end;
   end;
end;

{-- TMMEnvelope ---------------------------------------------------------}
procedure TMMEnvelope.PolyShift(DiffX, DiffY: Longint);
var
   i : integer;

begin
   for i := 0 to Count-1 do
   begin
      if Select[i] then
      with Points[i] do
      begin
         X_Value:= X_Value + DiffX;
         Y_Value := Y_Value + DiffY;
      end;
   end;
   Invalidate;
end;

{-- TMMEnvelope ---------------------------------------------------------}
procedure TMMEnvelope.SetKind(aValue: TMMEnvelopeKind);
begin
   if (aValue <> FKind) then
   begin
      FKind := aValue;
      Invalidate;
   end;
end;

{-- TMMEnvelope ---------------------------------------------------------}
procedure TMMEnvelope.SetColors(index: integer; aValue: TColor);
begin
   case Index of
        0: if FMidLineColor = aValue then exit else FMidLineColor := aValue;
        1: if FLineColor = aValue then exit else FLineColor := aValue;
        2: if FPointColor = aValue then exit else FPointColor := aValue;
        3: if FSelectedColor = aValue then exit else FSelectedColor := aValue;
   end;
   Invalidate;
end;

{-- TMMEnvelope ---------------------------------------------------------}
procedure TMMEnvelope.SetDrawMidLine(aValue: Boolean);
begin
   if (aValue <> FDrawMidLine) then
   begin
      FDrawMidLine := aValue;
      Invalidate;
   end;
end;

{-- TMMEnvelope ---------------------------------------------------------}
procedure TMMEnvelope.SetPointSize(aValue: integer);
begin
   if (aValue <> FPointSize) then
   begin
      FPointSize := MinMax(aValue and $FFFE,4,20);
      Invalidate;
   end;
end;

{-- TMMEnvelope ---------------------------------------------------------}
procedure TMMEnvelope.SetMovePoints(index: integer; aValue: Boolean);
begin
   case Index of
        0: if FMoveFirstPoint = aValue then exit else FMoveFirstPoint := aValue;
        1: if FMoveLastPoint = aValue then exit else FMoveLastPoint := aValue;
   end;
end;

{-- TMMEnvelope ---------------------------------------------------------}
procedure TMMEnvelope.MouseDown(Button: TMouseButton; Shift: TShiftState;
                                X, Y: integer);
begin
   if not Locked and not FDragging then
   begin
      FButton := Button;
      MouseCapture := True;
      FDragRect:= ScreenRect(Rect(0,0,Width+1,Height+1));
      InflateRect(FDragRect, -BevelExtend, -BevelExtend);
      ClipCursor(@FDragRect);

      if (Button = mbLeft) then
      begin
         FCurIndex := FindPointAtPos(X,Y);
         if not inRange(FCurIndex, 0, Count-1) then
         begin
            { click outside point }
            if (ssDouble in Shift) then
            with FTempPoint do
            begin
               if UseMarkers and CorralLocator and
                  not inRange(PixelTo_X(X),MarkerA,MarkerB) then exit;

               { DoubleClick: insert point }
               TrackBegin;

               X_Value := PixelTo_X(X);
               Y_Value := PixelTo_Y(Y);
               Selected := False;
               AddPoint(FTempPoint, (ssShift in Shift) or (ssCtrl in Shift));
            end
            else
            begin
               { draw Rubberband }
               FDragging := True;
               FDragOffset := Point(X, Y);
               FDragRect := Rect(X, Y, X, Y);
            end;
            SelectAll(False);
            Update;
            exit;
         end
         else
         begin
            if ((FCurIndex = 0) and not FMoveFirstPoint) or
               ((FCurIndex = Count-1) and not FMoveLastPoint) or
                (UseMarkers and CorralLocator and not inRange(PixelTo_X(X),MarkerA,MarkerB)) then
                 exit;
         end;

         { click inside point }
         if (ssDouble in Shift) then
         begin
            { DoubleClick: delete point }
            if inRange(FCurIndex, 1, Count-2) then
            begin
               TrackBegin;
               DelPoint(FCurIndex);
               FCurIndex := -1;
               Update;
            end;
            exit;
         end
         else if (ssShift in Shift) then
         begin
            { Select from - to }
            SelectAll(False);
            SelectRange(FStartIndex, FCurIndex, True);
         end
         else
         begin
            FStartIndex := FCurIndex;
            if (ssCtrl in Shift) then
            begin
               { select to group }
               Select[FCurIndex] := not Select[FCurIndex];
            end
            else
            begin
               { select one point or start shift point }
               if Select[FCurIndex] then
               begin
                  FUpSelect := True;
               end
               else
               begin
                  SelectAll(False);
                  Select[FCurIndex] := True;
               end;
            end;
         end;

         Update;
         FDragging := True;
         FMoving := True;

         { first allow full shiftrange }
         FMinShiftX := -MaxLongint;
         FMaxShiftX := +MaxLongint;
         FMinShiftY := -MaxLongint;
         FMaxShiftY := +MaxLongint;

         { shift startpoints }
         FShiftBeginX := Points[FCurIndex].X_Value;
         FShiftBeginY := Points[FCurIndex].Y_Value;

         { now calc shift range }
         QueryPolyMove(FMinShiftX, FMaxShiftX, FMinShiftY, FMaxShiftY);

         { set Locator }
         LocatorChanged(PixelTo_X(X));
      end
      else if (Button = mbRight) then
      begin
         { draw rubberband }
         FDragging := True;
         FDragOffset := Point(X, Y);
         exit;
      end;
   end;

   inherited MouseDown(Button, Shift, X, Y);
end;

{-- TMMEnvelope ---------------------------------------------------------}
procedure TMMEnvelope.MouseMove(Shift: TShiftState; X, Y: integer);
var
   NewPos,DiffX, DiffY: Longint;
   SearchRect: TRect;
   PS,InfX, InfY: integer;

begin
   if not Locked and FDragging then
   begin
      if (FButton = mbLeft) and FMoving then
      begin
         FUpSelect := False;

         if UseMarkers and CorralLocator then
            X := X_ToPixel(Limit(PixelTo_X(X),MarkerA,MarkerB))
         else
            X := X_ToPixel(Limit(PixelTo_X(X),RangeMinX,RangeMaxX));

         if (ssShift in Shift) then DiffX := 0
         else
         begin
            isGridX(X,NewPos);
            DiffX := Limit(NewPos-FShiftBeginX, FMinShiftX, FMaxShiftX);
         end;

         if (ssCtrl in Shift) then DiffY := 0
         else
         begin
            isGridY(Y,NewPos);
            DiffY := Limit(NewPos-FShiftBeginY, FMinShiftY, FMaxShiftY);
         end;

         PolyShift(DiffX,DiffY);
         Update;

         FShiftBeginX := FShiftBeginX + DiffX;
         FMinShiftX := FMinShiftX - DiffX;
         FMaxShiftX := FMaxShiftX - DiffX;

         FShiftBeginY := FShiftBeginY + DiffY;
         FMinShiftY := FMinShiftY - DiffY;
         FMaxShiftY := FMaxShiftY - DiffY;

         inherited MouseMove(Shift, X, Y);
      end
      else if (FButton = mbLeft) or (FButton = mbRight) then
      begin
         FDragRect := Rect(FDragOffset.X, FDragOffset.Y, X, Y);
         SearchRect := FDragRect;
         with SearchRect do
         begin
            PS := FPointSize div 2;
            if (Right >= Left) then infX := PS
            else infX := -PS;
            if (Bottom >= Top) then infY := PS
            else infY := -PS;
         end;
         InflateRect(SearchRect,InfX,InfY);
         SelectAll(False);
         SelectArea(SearchRect,True);
         Update;
      end;
   end
   else if not Locked then
   begin
      inherited MouseMove(Shift, X, Y);

      if inRange(FindPointAtPos(X,Y), 0, Count-1) then
         Cursor := crsHand1
      else
         Cursor := crsArrSelect;
   end
   else inherited MouseMove(Shift, X, Y);
end;

{-- TMMEnvelope ---------------------------------------------------------}
procedure TMMEnvelope.MouseUp(Button: TMouseButton; Shift: TShiftState;
                              X, Y: integer);
begin
   if not Locked and (Button = FButton) then
   begin
      MouseCapture := False;
      ClipCursor(nil);
      if (Button = mbLeft) and FMoving then
      begin
         if FUpSelect then
         begin
            SelectAll(False);
            Select[FCurIndex] := True;
            FUpSelect := False;
         end;

         if FDragging then
         begin
            FDragging := False;
            FMoving := False;
            PolyShift(0,0);
            Changed;
         end;
      end
      else if (Button = mbLeft) or (Button = mbRight) and FDragging then
      begin
         FDragging := False;
         Invalidate;
         TrackEnd;
         exit;
      end;
   end;

   inherited MouseUp(Button, Shift, X, Y);
end;

{-- TMMEnvelope ---------------------------------------------------------}
procedure TMMEnvelope.RangeChanged;
begin
   if not (csLoading in ComponentState) and assigned(OnRangeChanged) then
      OnRangeChanged(Self, DispMinX, DispMaxX);

   DrawEnvelope;
end;

{-- TMMEnvelope ---------------------------------------------------------}
procedure TMMEnvelope.DrawPoint(Canvas: TCanvas; Rect: TRect; Selected: Boolean);
begin
   if assigned(FOnDrawPoint) then
      FOnDrawPoint(Self, Canvas, Rect, Selected);
end;

{-- TMMEnvelope ---------------------------------------------------------}
procedure TMMEnvelope.VLineDoted(aCanvas: TCanvas; x, y1, y2:integer; Clr: TColorRef);
begin
   if (aCanvas is TMMDIBCanvas) then
   with TMMDIBCanvas(aCanvas) do
   begin
      DIB_SetColorRef(Clr);
      DIB_VLineDoted(X,Y1,Y2,2);
   end
   else inherited;
end;

{-- TMMEnvelope ---------------------------------------------------------}
procedure TMMEnvelope.HLineDoted(aCanvas: TCanvas; x1, x2, y:integer; Clr: TColorRef);
begin
   if (aCanvas is TMMDIBCanvas) then
   with TMMDIBCanvas(aCanvas) do
   begin
      DIB_SetColorRef(Clr);
      DIB_HLineDoted(X1,X2,Y,2);
   end
   else inherited;
end;

{-- TMMEnvelope ---------------------------------------------------------}
procedure TMMEnvelope.DrawEnvelopePoints(Canvas: TMMDIBCanvas);

Label Again;

var
   von, bis, i: integer;
   PS, X, Y: integer;
   State: Boolean;

begin
   with Canvas do
   begin
      { clear background }
      DIB_SetTColor(Color);
      DIB_FillRect(ClientRect);

      { draw the base line }
      if FDrawMidLine then
      begin
         DIB_SetTColor(FMidLineColor);
         DIB_HLineDoted(BevelExtend,Width-BevelExtend,Y_ToPixel(BaseY),2);
      end;

      DrawGridsX(Canvas,DispMinX,DispMaxX);
      DrawGridsY(Canvas,DispMinY,DispMaxY);

      DIB_SetTColor(FLineColor);

      von := LocatePoint(DispMinX-1)-2; { first point to draw }
      bis := LocatePoint(DispMaxX);     { last point to draw  }

      if (von <= bis) and (Count > 0) then
      begin
         X := -100;
         Y := -100;
         DIB_MoveTo(X,Y);
         for i := von to bis do
         if inRange(i, 0, Count-1) then
         with Points[i] do
         begin
            X := X_ToPixel(X_Value);
            Y := Y_ToPixel(Y_Value);
            DIB_LineTo(X,Y);
         end;

         PS := FPointSize div 2;
         State:= False;
Again:
         for i := von to bis do
         if inRange(i, 0, Count-1) then
         with Points[i] do
         begin
            if Selected = State then
            begin
               X := X_ToPixel(X_Value);
               Y := Y_ToPixel(Y_Value);
               if (FKind = ekOwnerDraw) then
               begin
                 {$IFDEF WIN32}
                 GDIFlush;
                 {$ENDIF}
                 DrawPoint(Canvas,
                           Rect(X-PS, Y-PS, X+PS+1, Y+PS+1),Selected);
               end
               else
               begin
                  if Selected then
                  begin
                     DIB_SetTColor(FSelectedColor);
                     case FKind of
                       ekRectangle: DIB_FillRect(Rect(X-PS, Y-PS, X+PS+1, Y+PS+1));
                          ekCircle: DIB_FillEllipse(X, Y, PS, PS);
                     end;
                  end
                  else
                  begin
                     case FKind of
                       ekRectangle:
                       begin
                          DIB_SetTColor(FPointColor);
                          DIB_FillRect(Rect(X-PS, Y-PS, X+PS+1, Y+PS+1));
                          DIB_SetTColor(FLineColor);
                          DIB_Rectangle(X-PS, Y-PS, X+PS+1, Y+PS+1);
                       end;
                       ekCircle:
                       begin
                          DIB_SetTColor(FPointColor);
                          DIB_FillEllipse(X, Y, PS, PS);
                          DIB_SetTColor(FLineColor);
                          DIB_Ellipse(X, Y, 0,360,PS, PS);
                       end;
                     end;
                  end;
               end;
            end;
         end;
         if State = False then
         begin
            State := True;
            goto Again;
         end;
      end;

      {$IFDEF WIN32}
      GDIFlush;
      {$ENDIF}
   end;
end;

{-- TMMEnvelope ---------------------------------------------------------}
procedure TMMEnvelope.DrawEnvelope;
begin
   with FDIBCanvas do
   begin
      DIB_InitDrawing;

      { draw the Envelope }
      DrawEnvelopePoints(FDIBCanvas);

      { draw Bevel }
      Bevel.PaintBevel(FDIBCanvas, ClientRect, True);

      { draw rubberband }
      if FDragging and not FMoving then
      with FDragRect do
      begin
         if Right < Left then SwapInt(Right,Left);
         if Bottom < Top then SwapInt(Bottom,Top);
         FDIBCanvas.Brush.Color := clWhite;
         {$IFDEF WIN32}
         Windows.DrawFocusRect(FDIBCanvas.Handle, FDragRect)
         {$ELSE}
         WinProcs.DrawFocusRect(FDIBCanvas.Handle, FDragRect)
         {$ENDIF}
      end;

      { alle Marker zeichnen }
      if DrawSolid then
         DrawAllMarkers(FDIBCanvas);

      { copy to screen }
      DIB_BitBlt(Canvas.Handle,ClientRect,0,0);
      DIB_DoneDrawing;
   end;

   { alle Marker zeichnen }
   if not DrawSolid then DrawAllMarkers(Canvas);
end;

{-- TMMEnvelope ---------------------------------------------------------}
procedure TMMEnvelope.Paint;
begin
   DrawEnvelope;
end;

procedure TMMEnvelopePoint.SetSelected(const Value: Boolean);
begin
  FSelected := Value;
end;

procedure TMMEnvelopePoint.SetX_Value(const Value: Longint);
begin
  FX_Value := Value;
end;

procedure TMMEnvelopePoint.SetY_Value(const Value: Longint);
begin
  FY_Value := Value;
end;

Initialization
   { register point class for streaming ! }
   DoRegisterClass(@TMMEnvelopePoint.Load,
                   @TMMEnvelopePoint.Store,
                   TMMEnvelopePoint);
end.

