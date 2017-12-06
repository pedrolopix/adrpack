unit PiscaLabel;

interface

uses
  Classes, StdCtrls, UITypes, ExtCtrls;

Type
  TPiscaLabelStatus=(laOff, laOn, laBlink);

  TPiscaLabel=Class(TCustomLabel)
  private
    FTimer: TTimer;
    FColorbkOff: TColor;
    FColorChOff: TColor;
    FStatus: TPiscaLabelStatus;
    FColorbkOn: TColor;
    FColorChOn: TColor;
    FIsOn: Boolean;
    procedure SetBlinkRate(const Value: Integer);
    procedure SetColorbkOff(const Value: TColor);
    procedure SetColorbkOn(const Value: TColor);
    procedure SetColorChOff(const Value: TColor);
    procedure SetColorChOn(const Value: TColor);
    procedure SetStatus(const Value: TPiscaLabelStatus);
    function GetBlinkRate: Integer;
  protected
    procedure OnTimer(Sender: TObject);
    procedure UpdateLabel;
  public
    constructor Create(Owner: TComponent); override;
    destructor Destroy; override;
  published
    property ColorbkOn: TColor read FColorbkOn write SetColorbkOn;
    property ColorbkOff: TColor read FColorbkOff write SetColorbkOff;
    property ColorChOn: TColor read FColorChOn write SetColorChOn;
    property ColorChOff: TColor read FColorChOff write SetColorChOff;
    property BlinkRate: Integer read GetBlinkRate write SetBlinkRate;
    property Status : TPiscaLabelStatus read FStatus write SetStatus;

    property Align;
    property Alignment;
    property Anchors;
    property AutoSize;
    property BiDiMode;
    property Caption;
    property Color nodefault;
    property Constraints;
    property DragCursor;
    property DragKind;
    property DragMode;
    property EllipsisPosition;
    property Enabled;
    property FocusControl;
    property Font;
    property GlowSize; // Windows Vista only
    property ParentBiDiMode;
    property ParentColor;
    property ParentFont;
    property ParentShowHint;
    property PopupMenu;
    property ShowAccelChar;
    property ShowHint;
    property Touch;
    property Transparent;
    property Layout;
    property Visible;
    property WordWrap;
    property StyleElements;
    property OnClick;
    property OnContextPopup;
    property OnDblClick;
    property OnDragDrop;
    property OnDragOver;
    property OnEndDock;
    property OnEndDrag;
    property OnGesture;
    property OnMouseActivate;
    property OnMouseDown;
    property OnMouseMove;
    property OnMouseUp;
    property OnMouseEnter;
    property OnMouseLeave;
    property OnStartDock;
    property OnStartDrag;
  End;

implementation

uses
  Graphics;

{ TPiscaLabel }

constructor TPiscaLabel.Create(Owner: TComponent);
begin
  inherited;
  FTimer:= TTimer.Create(nil);
  FTimer.OnTimer := OnTimer;
  FTimer.Enabled := false;
  FColorbkOff := clBtnFace;
  FColorbkOn := clBtnFace;
  FColorChOn := clRed;

end;

destructor TPiscaLabel.Destroy;
begin
  FTimer.free;
  inherited;
end;

function TPiscaLabel.GetBlinkRate: Integer;
begin
  result:= FTimer.Interval;
end;

procedure TPiscaLabel.OnTimer(Sender: TObject);
begin
  FIsOn:= not FIsOn;
  UpdateLabel;
end;

procedure TPiscaLabel.SetBlinkRate(const Value: Integer);
begin
  FTimer.Interval := Value;
end;

procedure TPiscaLabel.SetColorbkOff(const Value: TColor);
begin
  FColorbkOff := Value;
end;

procedure TPiscaLabel.SetColorbkOn(const Value: TColor);
begin
  FColorbkOn := Value;
end;

procedure TPiscaLabel.SetColorChOff(const Value: TColor);
begin
  FColorChOff := Value;
end;

procedure TPiscaLabel.SetColorChOn(const Value: TColor);
begin
  FColorChOn := Value;
end;

procedure TPiscaLabel.SetStatus(const Value: TPiscaLabelStatus);
begin
  FStatus := Value;
  UpdateLabel;
  FIsOn := Value = laOn;
  UpdateLabel;
  FTimer.Enabled := Value = laBlink;
end;

procedure TPiscaLabel.UpdateLabel;
begin
  if FIsOn then
  begin
    Color := ColorbkOn;
    Font.Color := ColorChOn;
  end else
  begin
    Color := ColorbkOff;
    Font.Color := ColorChOff;
  end;
end;

end.
