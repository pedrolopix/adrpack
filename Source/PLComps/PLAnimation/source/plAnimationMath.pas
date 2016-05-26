unit plAnimationMath;

interface

uses
  classes, ExtCtrls, Contnrs, windows;

const
  DefaultAniFrameRate = 60;

type
  TAnimateFloatEvent= procedure(Sender: TObject; value: single) of Object;
  TAnimationType = (atIn, atOut, atInOut);

  TInterpolationType = (Linear, Quadratic, Cubic, Quartic, Quintic, Sinusoidal, Exponential, Circular, Elastic, Back, Bounce);
 
{ TAnimation }
  TAnimation=class;

  TAnimationCustom=class
  private
    FAnimation: TAnimation; 
    FRunning: Boolean;
    FPause: Boolean;
    procedure SetPause(const Value: Boolean);
    procedure SetRunning(const Value: Boolean);
  protected
    FDuration: Single;
    FDelayTime: Single;
    FInterpolation: TInterpolationType;
    FType: TAnimationType;
    FDelay: Single;
    FInverse: Boolean;
    FTime: Single;
    FLoop: boolean;
    FAutoReverse: boolean;
    FTickCount: Integer;
    procedure ProcessTick(time, deltaTime: Single);
  protected
    procedure FirstFrame; virtual;
    procedure ProcessAnimation; virtual;
    procedure DoStart; virtual;
    procedure DoProcess; virtual;
    procedure DoFinish; virtual;
  public
    constructor Create(AAnimation: TAnimation; ADuration: Single = 0.2; ADelay: Single = 0.0; AType: TAnimationType = atIn; AInterpolation: TInterpolationType = Linear);
    procedure Start;
    procedure Stop;
    property Running: Boolean read FRunning write SetRunning;
    property Pause: Boolean read FPause write SetPause;
    property Loop: Boolean read FLoop write FLoop;
    property Inverse: Boolean read FInverse write FInverse;
    property AutoReverse: boolean read FAutoReverse write FAutoReverse;
    property AnimationType: TAnimationType read FType write FType;
    property Duration: Single read FDuration write FDuration;
    property Interpolation: TInterpolationType read FInterpolation write FInterpolation;
  end;

  TAnimationFloat=class(TAnimationCustom)
  private
    FValue: Single;
    FStartValue: Single;
    FStopValue: Single;
    FOnProcess: TAnimateFloatEvent;
    procedure SetOnProcess(const Value: TAnimateFloatEvent);
    function NormalizedTime: Single;
  protected
    procedure DoProcess; override;
    procedure ProcessAnimation; override;
    procedure FirstFrame; override;
  public
    constructor Create(AAnimation: TAnimation; const AStartValue, AStopValue: Single; ADuration: Single = 0.2; ADelay: Single = 0.0; AType: TAnimationType = atIn; AInterpolation: TInterpolationType = Linear);
    property OnProcess: TAnimateFloatEvent read FOnProcess write SetOnProcess;
    property Value: Single read FValue write FValue;
    property StartValue: Single read FStartValue write FStartValue;
    property StopValue: Single read FStopValue write FStopValue;
  end;

  TAnimation = class(TComponent)
  private
    FAniFrameRate: Integer;
    FDeltaTime: Extended;
    FTime: Extended;
    FTimer: TTimer;
    FAniList: TObjectList;
    FRunCount: Integer;
    procedure OneStep;
  protected
    procedure OnTimer(Sender: TObject);
    procedure Start(AAnimation: TAnimationCustom);
    procedure Stop(AAnimation: TAnimationCustom);
  public
    constructor Create(AOwner: TComponent); override;
    function AnimateFloat(const AStartValue: Single=0; AStopValue: Single=0; ADuration: Single = 0.2;
           ADelay: Single = 0.0; AType: TAnimationType = atIn; AInterpolation: TInterpolationType = Linear): TAnimationFloat;
    destructor Destroy; override;
  end;

function InterpolateSingle(const Start, Stop, t: Single): Single;
function InterpolateLinear(t, B, C, D: Single): Single;
function InterpolateSine(t, B, C, D: Single; AType: TAnimationType): Single;
function InterpolateQuint(t, B, C, D: Single; AType: TAnimationType): Single;
function InterpolateQuart(t, B, C, D: Single; AType: TAnimationType): Single;
function InterpolateQuad(t, B, C, D: Single; AType: TAnimationType): Single;
function InterpolateExpo(t, B, C, D: Single; AType: TAnimationType): Single;
function InterpolateElastic(t, B, C, D, A, P: Single; AType: TAnimationType): Single;
function InterpolateCubic(t, B, C, D: Single; AType: TAnimationType): Single;
function InterpolateCirc(t, B, C, D: Single; AType: TAnimationType): Single;
function InterpolateBounce(t, B, C, D: Single; AType: TAnimationType): Single;
function InterpolateBack(t, B, C, D, S: Single; AType: TAnimationType): Single;

implementation

uses math;

function InterpolateSingle(const Start, Stop, t: Single): Single;
begin
  Result := Start + (Stop - Start) * t;
end;


function InterpolateBack(t, B, C, D, S: Single; AType: TAnimationType): Single;
begin
  Result := 0;
  case AType of
    atIn:
      begin
        if S = 0 then
          S := 1.70158;
        t := t / D;
        Result := C * t * t * ((S + 1) * t - S) + B;
      end;
    atOut:
      begin
        if S = 0 then
          S := 1.70158;
        t := t / D - 1;
        Result := C * (t * t * ((S + 1) * t + S) + 1) + B;
      end;
    atInOut:
      begin
        if S = 0 then
          S := 1.70158;
        t := t / (D / 2);
        if t < 1 then
        begin
          S := S * 1.525;
          Result := C / 2 * (t * t * ((S + 1) * t - S)) + B;
        end
        else
        begin
          t := t - 2;
          S := S * 1.525;
          Result := C / 2 * (t * t * ((S + 1) * t + S) + 2) + B;
        end;
      end;
  end;
end;

function InterpolateBounce(t, B, C, D: Single; AType: TAnimationType): Single;
  function _EaseOut(t, B, C, D: Single): Single;
  begin
    t := t / D;
    if t < 1 / 2.75 then
    begin
      Result := C * (7.5625 * t * t) + B;
    end
    else if t < 2 / 2.72 then
    begin
      t := t - (1.5 / 2.75);
      Result := C * (7.5625 * t * t + 0.75) + B;
    end
    else if t < 2.5 / 2.75 then
    begin
      t := t - (2.25 / 2.75);
      Result := C * (7.5625 * t * t + 0.9375) + B;
    end
    else
    begin
      t := t - (2.625 / 2.75);
      Result := C * (7.5625 * t * t + 0.984375) + B;
    end;
  end;
  function _EaseIn(t, B, C, D: Single): Single;
  begin
    Result := C - _EaseOut(D - t, 0, C, D) + B;
  end;

begin
  Result := 0;
  case AType of
    atIn:
      begin
        Result := _EaseIn(t, B, C, D);
      end;
    atOut:
      begin
        Result := _EaseOut(t, B, C, D);
      end;
    atInOut:
      begin
        if t < D / 2 then
          Result := _EaseIn(t * 2, 0, C, D) * 0.5 + B
        else
          Result := _EaseOut(t * 2 - D, 0, C, D) * 0.5 + C * 0.5 + B;
      end;
  end;
end;

function InterpolateCirc(t, B, C, D: Single; AType: TAnimationType): Single;
begin
  Result := 0;
  case AType of
    AtIn:
      begin
        t := t / D;
        Result := -C * (Sqrt(1 - t * t) - 1) + B;
      end;
    atOut:
      begin
        t := t / D - 1;
        Result := C * Sqrt(1 - t * t) + B;
      end;
    atInOut:
      begin
        t := t / (D / 2);
        if t < 1 then
          Result := -C / 2 * (Sqrt(1 - t * t) - 1) + B
        else
        begin
          t := t - 2;
          Result := C / 2 * (Sqrt(1 - t * t) + 1) + B;
        end;
      end;
  end;
end;

function InterpolateCubic(t, B, C, D: Single; AType: TAnimationType): Single;
begin
  Result := 0;
  case AType of
    atIn:
      begin
        t := t / D;
        Result := C * t * t * t + B;
      end;
    atOut:
      begin
        t := t / D - 1;
        Result := C * (t * t * t + 1) + B;
      end;
    atInOut:
      begin
        t := t / (D / 2);
        if t < 1 then
          Result := C / 2 * t * t * t + B
        else
        begin
          t := t - 2;
          Result := C / 2 * (t * t * t + 2) + B;
        end;
      end;
  end;
end;

function InterpolateElastic(t, B, C, D, A, P: Single; AType: TAnimationType): Single;
var
  S: Single;
begin
  Result := 0;
  case AType of
    atIn:
      begin
        if t = 0 then
        begin
          Result := B;
          Exit;
        end;
        t := t / D;
        if t = 1 then
        begin
          Result := B + C;
          Exit;
        end;
        if P = 0 then
          P := D * 0.3;
        if (A = 0) or (A < Abs(C)) then
        begin
          A := C;
          S := P / 4;
        end
        else
        begin
          S := P / (2 * Pi) * ArcSin((C / A));
        end;
        t := t - 1;
        Result := -(A * Power(2, (10 * t)) * Sin((t * D - S) * (2 * Pi) / P)) + B;
      end;
    atOut:
      begin
        if t = 0 then
        begin
          Result := B;
          Exit;
        end;
        t := t / D;
        if t = 1 then
        begin
          Result := B + C;
          Exit;
        end;
        if P = 0 then
          P := D * 0.3;
        if (A = 0) or (A < Abs(C)) then
        begin
          A := C;
          S := P / 4;
        end
        else
        begin
          S := P / (2 * Pi) * ArcSin((C / A));
        end;
        Result := A * Power(2, (-10 * t)) * Sin((t * D - S) * (2 * Pi) / P) + C + B;
      end;
    atInOut:
      begin
        if t = 0 then
        begin
          Result := B;
          Exit;
        end;
        t := t / (D / 2);
        if t = 2 then
        begin
          Result := B + C;
          Exit;
        end;
        if P = 0 then
          P := D * (0.3 * 1.5);
        if (A = 0) or (A < Abs(C)) then
        begin
          A := C;
          S := P / 4;
        end
        else
        begin
          S := P / (2 * Pi) * ArcSin((C / A));
        end;

        if t < 1 then
        begin
          t := t - 1;
          Result := -0.5 * (A * Power(2, (10 * t)) * Sin((t * D - S) * (2 * Pi) / P)) + B;
        end
        else
        begin
          t := t - 1;
          Result := A * Power(2, (-10 * t)) * Sin((t * D - S) * (2 * Pi) / P) * 0.5 + C + B;
        end;
      end;
  end;
end;

function InterpolateExpo(t, B, C, D: Single; AType: TAnimationType): Single;
begin
  Result := 0;
  case AType of
    atIn:
      begin
        If t = 0 Then
          Result := B
        else
          Result := C * Power(2, (10 * (t / D - 1))) + B;
      end;
    atOut:
      begin
        If t = D then
          Result := B + C
        else
          Result := C * (-Power(2, (-10 * t / D)) + 1) + B;
      end;
    atInOut:
      begin
        if t = 0 then
        begin
          Result := B;
          Exit;
        end;
        if t = D then
        begin
          Result := B + C;
          Exit;
        end;
        t := t / (D / 2);
        if t < 1 then
          Result := C / 2 * Power(2, (10 * (t - 1))) + B
        else
        begin
          t := t - 1;
          Result := C / 2 * (-Power(2, (-10 * t)) + 2) + B;
        end;
      end;
  end;
end;

function InterpolateLinear(t, B, C, D: Single): Single;
begin
  Result := C * t / D + B;
end;

function InterpolateQuad(t, B, C, D: Single; AType: TAnimationType): Single;
begin
  Result := 0;
  case AType of
    atIn:
      begin
        t := t / D;
        Result := C * t * t + B;
      end;
    atOut:
      begin
        t := t / D;
        Result := -C * t * (t - 2) + B;
      end;
    atInOut:
      begin
        t := t / (D / 2);

        if t < 1 then
          Result := C / 2 * t * t + B
        else
        begin
          t := t - 1;
          Result := -C / 2 * (t * (t - 2) - 1) + B;
        end;
      end;
  end;
end;

function InterpolateQuart(t, B, C, D: Single; AType: TAnimationType): Single;
begin
  Result := 0;
  case AType of
    atIn:
      begin
        t := t / D;
        Result := C * t * t * t * t + B;
      end;
    atOut:
      begin
        t := t / D - 1;
        Result := -C * (t * t * t * t - 1) + B;
      end;
    atInOut:
      begin
        t := t / (D / 2);
        if t < 1 then
          Result := C / 2 * t * t * t * t + B
        else
        begin
          t := t - 2;
          Result := -C / 2 * (t * t * t * t - 2) + B;
        end;
      end;
  end;
end;

function InterpolateQuint(t, B, C, D: Single; AType: TAnimationType): Single;
begin
  Result := 0;
  case AType of
    atIn:
      begin
        t := t / D;
        Result := C * t * t * t * t * t + B;
      end;
    atOut:
      begin
        t := t / D - 1;
        Result := C * (t * t * t * t * t + 1) + B;
      end;
    atInOut:
      begin
        t := t / (D / 2);
        if t < 1 then
          Result := C / 2 * t * t * t * t * t + B
        else
        begin
          t := t - 2;
          Result := C / 2 * (t * t * t * t * t + 2) + B;
        end;
      end;
  end;
end;

function InterpolateSine(t, B, C, D: Single; AType: TAnimationType): Single;
begin
  Result := 0;
  case AType of
    atIn:
      begin
        Result := -C * Cos(t / D * (Pi / 2)) + C + B;
      end;
    atOut:
      begin
        Result := C * Sin(t / D * (Pi / 2)) + B;
      end;
    atInOut:
      begin
        Result := -C / 2 * (Cos(Pi * t / D) - 1) + B;
      end;
  end;
end;

{ TAnimation }

function TAnimation.AnimateFloat(const AStartValue: Single=0; AStopValue: Single=0; ADuration: Single = 0.2;
           ADelay: Single = 0.0; AType: TAnimationType = atIn; AInterpolation: TInterpolationType = Linear): TAnimationFloat;
begin
  Result:= TAnimationFloat.Create(self, AStartValue, AStopValue, ADuration, ADelay, AType, AInterpolation);
  FAniList.add(result);
end;

constructor TAnimation.Create(AOwner: TComponent);
begin
  inherited;
  FRunCount:= 0;
  FTime:= GetTickCount / 1000;
  FTimer:= TTimer.Create(self);
  FTimer.Interval := 1;
  FTimer.OnTimer := onTimer;
  FAniList:= TObjectList.Create(false);
  FTimer.Enabled:= false;
end;

destructor TAnimation.Destroy;
begin
  FTimer.free;
  FAniList.free;
  inherited;
end;

procedure TAnimation.OnTimer(Sender: TObject);
var
  i: Integer;
begin
  OneStep;
  if FAniFrameRate < 80 then
    FAniFrameRate := 80;

  FTimer.Interval := Trunc(1000 / FAniFrameRate / 10) * 10;
  if (FTimer.Interval <= 0) then FTimer.Interval := 1;
end;

procedure TAnimation.OneStep;
var
  I: Integer;
  NewTime: Extended;
  Ani: TAnimationCustom;
begin
  NewTime := GetTickCount / 1000;
  FDeltaTime := NewTime - FTime;
  FTime := NewTime;
  if FDeltaTime <= 0 then
    Exit;
  if FAniList.Count > 0 then
  begin
    I := FAniList.Count - 1;
    while I >= 0 do
    begin
      Ani:= TAnimationCustom(FAniList[I]);
      if Ani.Running then
      begin
        Ani.ProcessTick(FTime, FDeltaTime);
      end;
      dec(I);
      if I >= FAniList.Count then
        I := FAniList.Count - 1;
    end;
  end;
end;

procedure TAnimation.Start(AAnimation: TAnimationCustom);
begin
  Inc(FRunCount);
  if FRunCount=1 then
  begin
   FTimer.Enabled := True;
  end;
end;

procedure TAnimation.Stop(AAnimation: TAnimationCustom);
begin
  dec(FRunCount);
  if FRunCount<=0 then
  begin
    FTimer.Enabled := false;
  end;
end;

{ TAnimationCustom }

constructor TAnimationCustom.Create(AAnimation: TAnimation; ADuration: Single; ADelay: Single;
  AType: TAnimationType; AInterpolation: TInterpolationType);
begin
  FDuration:= ADuration;
  FDelay:= ADelay;
  FType:= AType;
  FInterpolation:= AInterpolation;
  FAnimation:= AAnimation;
end;

procedure TAnimationCustom.DoFinish;
begin
  FAnimation.Stop(self);
end;

procedure TAnimationCustom.DoProcess;
begin

end;


procedure TAnimationCustom.DoStart;
begin
  if not FRunning then
  begin
    FRunning := true;
    FAnimation.Start(self);
  end;
end;

procedure TAnimationCustom.FirstFrame;
begin

end;

procedure TAnimationCustom.ProcessAnimation;
begin

end;

procedure TAnimationCustom.ProcessTick(time, deltaTime: Single);
begin
  inherited;
  if (not Running) or Pause then
    Exit;

  if (FDelay > 0) and (FDelayTime <> 0) then
  begin
    if FDelayTime > 0 then
    begin
      FDelayTime := FDelayTime - deltaTime;
      if FDelayTime <= 0 then
      begin
        FDelayTime := 0;
        if FInverse then
          FTime := FDuration
        else
          FTime := 0;
        FirstFrame;
        ProcessAnimation;
        DoProcess;
      end;
    end;
    Exit;
  end;

  if FInverse then
    FTime := FTime - deltaTime
  else
    FTime := FTime + deltaTime;
  if FTime >= FDuration then
  begin
    FTime := FDuration;
    if FLoop then
    begin
      if FAutoReverse then
      begin
        FInverse := True;
        FTime := FDuration;
      end
      else
        FTime := 0;
    end
    else
      if FAutoReverse and (FTickCount = 0) then
      begin
        Inc(FTickCount);
        FInverse := True;
        FTime := FDuration;
      end
      else
        FRunning := False;
  end
  else if FTime <= 0 then
  begin
    FTime := 0;
    if FLoop then
    begin
      if FAutoReverse then
      begin
        FInverse := False;
        FTime := 0;
      end
      else
        FTime := FDuration;
    end
    else
      if FAutoReverse and (FTickCount = 0) then
      begin
        Inc(FTickCount);
        FInverse := False;
        FTime := 0;
      end
      else
        FRunning := False;
  end;

  ProcessAnimation;
  DoProcess;

  if not FRunning then
  begin
//    if Assigned(AniThread) then
//      TAniThread(AniThread).RemoveAnimation(Self);
    DoFinish;
  end;
end;

procedure TAnimationCustom.SetPause(const Value: Boolean);
begin
  FPause := Value;
end;

procedure TAnimationCustom.SetRunning(const Value: Boolean);
begin
  FRunning := Value;
end;

procedure TAnimationCustom.Start;
begin
  DoStart;
  if not FLoop then
    FTickCount := 0;
    
  if (Abs(FDuration) < 0.001)  then
  begin
    { immediate animation }
    FDelayTime := 0;
    if FInverse then
    begin
      FTime := 0;
      FDuration := 1;
    end
    else
    begin
      FTime := 1;
      FDuration := 1;
    end;
    FRunning := True;
    ProcessAnimation;
    DoProcess;
    FRunning := False;
    FTime := 0;
    FDuration := 0.00001;
    DoFinish;
  end
  else
  begin
    FDelayTime := FDelay;
    FRunning := True;
    if FInverse then
      FTime := FDuration
    else
      FTime := 0;
    if FDelay = 0 then
    begin
      FirstFrame;
      ProcessAnimation;
      DoProcess;
    end;
  end;
end;

procedure TAnimationCustom.Stop;
begin
  if not FRunning then
    Exit;

//  if Assigned(AniThread) then
//    TAniThread(AniThread).RemoveAnimation(Self);

  if FInverse then
    FTime := 0
  else
    FTime := FDuration;
  ProcessAnimation;
  DoProcess;
  FRunning := False;
  DoFinish;
end;

{ TAnimationFloat }

constructor TAnimationFloat.Create(AAnimation: TAnimation; const AStartValue, AStopValue: Single;
  ADuration: Single; ADelay: Single; AType: TAnimationType;
  AInterpolation: TInterpolationType);
begin
  FValue:= AStartValue;
  FStartValue:= AStartValue;
  FStopValue := AStopValue;
  inherited Create(AAnimation, ADuration, ADelay, AType, AInterpolation);
end;

procedure TAnimationFloat.DoProcess;
begin
  inherited;
  if Assigned(FOnProcess) then FOnProcess(self, FValue);
end;

procedure TAnimationFloat.FirstFrame;
begin
  inherited;
  FStartValue:= FValue;
end;

function TAnimationFloat.NormalizedTime: Single;
begin
  Result := 0;
  if (FDuration > 0) and (FDelayTime <= 0) then
  begin
    case FInterpolation of
      Linear:
        Result := InterpolateLinear(FTime, 0, 1, FDuration);
      Quadratic:
        Result := InterpolateQuad(FTime, 0, 1, FDuration, FType);
      Cubic:
        Result := InterpolateCubic(FTime, 0, 1, FDuration, FType);
      Quartic:
        Result := InterpolateQuart(FTime, 0, 1, FDuration, FType);
      Quintic:
        Result := InterpolateQuint(FTime, 0, 1, FDuration, FType);
      Sinusoidal:
        Result := InterpolateSine(FTime, 0, 1, FDuration, FType);
      Exponential:
        Result := InterpolateExpo(FTime, 0, 1, FDuration, FType);
      Circular:
        Result := InterpolateCirc(FTime, 0, 1, FDuration, FType);
      Elastic:
        Result := InterpolateElastic(FTime, 0, 1, FDuration, 0, 0, FType);
      Back:
        Result := InterpolateBack(FTime, 0, 1, FDuration, 0, FType);
      Bounce:
        Result := InterpolateBounce(FTime, 0, 1, FDuration, FType);
    end;
  end;
end;


procedure TAnimationFloat.ProcessAnimation;
begin
  inherited;
  FValue:= InterpolateSingle(FStartValue, FStopValue, NormalizedTime);
end;

procedure TAnimationFloat.SetOnProcess(const Value: TAnimateFloatEvent);
begin
  FOnProcess := Value;
end;

end.

