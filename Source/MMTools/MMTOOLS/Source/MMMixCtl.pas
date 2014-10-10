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
{=  $Date: 06.03.98 - 18:21:18 $                                        =}
{========================================================================}
unit MMMixCtl;

{$C FIXED PRELOAD PERMANENT}

{$I COMPILER.INC}

{.$DEFINE _MMDEBUG}

interface

uses
{$IFDEF WIN32}
    Windows,
{$ELSE}
    WinTypes,
    WinProcs,
{$ENDIF}
    Forms,
    Messages,
    Classes,
    SysUtils,
    StdCtrls,
    ExtCtrls,
    Controls,
    MMObj,
    MMRegs,
    MMUtils,
    MMMath,
    MMObsrv,
    MMMixer,
    MMSlider,
    MMCCon,
    MMSpin,
    MMPanel,
    MMWheel,
    MMDevice,
    MMMeter,
    MMLevel
    {$IFDEF _MMDEBUG}
    ,MMDebug
    {$ENDIF}
    ;

type
    TMMIdChangedEvent = procedure of object;

    {-- TMMControlLink --------------------------------------------------}
    TMMControlLink  = class(TMMObserver)
    private
        FControl   : TMMCustomMixerControl;
        FOnChange  : TNotifyEvent;
        FOnIdChange: TMMIdChangedEvent;

        procedure SetControl(Value: TMMCustomMixerControl);

    protected
        procedure Notify(Data: TObject); override;

    public
        property Control: TMMCustomMixerControl read FControl write SetControl;
        property OnChange: TNotifyEvent read FOnChange write FOnChange;
        property OnIdChange: TMMIdChangedEvent read FOnIdChange write FOnIdChange;
    end;

{$IFNDEF BUILD_ACTIVEX}
    TMMCaptionLinkComponent = TMMComponent;
{$ELSE}
    TMMCaptionLinkComponent = TWinControl;
{$ENDIF}

    {-- TMMCaptionLink --------------------------------------------------}
    TMMCaptionLink  = class(TMMObserver)
    private
        FComponent : TMMCaptionLinkComponent;
        FItem      : TMMItemIndex;
        FShort     : Boolean;
        FOnChange  : TNotifyEvent;

        procedure SetComponent(Value: TMMCaptionLinkComponent);
        procedure SetItem(Value: TMMItemIndex);
        procedure SetShort(Value: Boolean);
        function  GetTitle: string;
        procedure RemoveObserver;
        procedure AddObserver;

    protected
        procedure Changed; virtual;
        procedure DoChange; dynamic;
        procedure Notify(Data: TObject); override;

    public
        constructor Create;

        property Component: TMMCaptionLinkComponent read FComponent write SetComponent;
        property Item: TMMItemIndex read FItem write SetItem;
        property Short: Boolean read FShort write SetShort;
        property Title: string read GetTitle;
        property OnChange: TNotifyEvent read FOnChange write FOnChange;
    end;

    EMMCaptionLinkError   = class(Exception)
    end;

const
   MaxSteps                  = 32;

var
   MixerSliderControlClasses: TMMControlClasses = [ccFader,ccNumber,ccSlider,ccTime];
   MixerWheelControlClasses : TMMControlClasses = [ccFader,ccNumber,ccSlider,ccTime];
   SwitchControlClasses     : TMMControlClasses = [ccList,ccSwitch];
   ConnectorControlClasses  : TMMControlClasses = [ccFader,ccMeter,ccNumber,ccSlider,ccTime];

type
    {-- TMMCustomMixerSlider --------------------------------------------}
    TMMCustomMixerSlider = class(TMMCustomSlider)
    private
        FLink       : TMMControlLink;
        FStep       : Extended;
        FChannel    : TMMChannel;
        FItem       : TMMItemIndex;
        FEnabled    : Boolean;

        function  GetControl: TMMCustomMixerControl;
        procedure SetControl(Value: TMMCustomMixerControl);
        procedure ControlChange(Sender: TObject);
        procedure Change; override;
        procedure SetupSlider;
        procedure UpdateValue;
        procedure UpdateControl;
        procedure SetChannel(Value: TMMChannel);
        procedure SetItem(Value: TMMItemIndex);
        procedure SetEnabled(Value: Boolean);
    protected
        procedure Loaded; override;
        procedure Notification(AComponent: TComponent; Operation: TOperation); override;
    public
        constructor Create(AOwner: TComponent); override;
        destructor  Destroy; override;
    protected
        property Control: TMMCustomMixerControl read GetControl write SetControl;
        property Channel: TMMChannel read FChannel write SetChannel default chBoth;
        property Item: TMMItemIndex read FItem write SetItem default NoItem;
        property Enabled read FEnabled write SetEnabled default True;
    end;

    {-- TMMMixerSlider --------------------------------------------------}
    TMMMixerSlider  = class(TMMCustomMixerSlider)
    public
        property MinValue;
        property MaxValue;

    published
        property OnEnter;
        property OnExit;
        property OnKeyDown;
        property OnKeyPress;
        property OnKeyUp;
        property OnChange;
        property OnTrack;
        property OnTrackEnd;
        property OnDrawThumb;
        property OnDrawGroove;

        property Control;
        property Channel;
        property Item;
        property Logarithmic;
        property Sensitivity;
        property Enabled;

        property Visible;
        property Color;
        property ParentShowHint;
        property PopupMenu;
        property ShowHint;
        property TabStop;
        property TabOrder;
        property Width;
        property Height;
        property Bevel;
        property Groove;
        property FocusAction;
        property FocusColor;
        property GrooveColor;
        property ThumbColor;
        property DisabledColor;

        property HandCursor;
        property Orientation;
        property GrooveSize;
        property GrooveStyle;
        property ThumbWidth;
        property ThumbHeight;
        property ThumbStyle;

        property Scale;
        property ScalePosition;
        property ScaleDistance;

        property PicLeft;
        property PicRight;
        property Position;

{ !!! Please check this out: probably these properties are likely
      to appear in VCL version too }
{$IFDEF BUILD_ACTIVEX}
        property LineSize;
        property PageSize;
        property ThumbBorder;
        property ThumbCursor;
{$ENDIF}
    end;

    {-- TMMCustomMixerWheel ---------------------------------------------}
    TMMCustomMixerWheel = class(TMMCustomWheel)
    private
        FLink       : TMMControlLink;
        FStep       : Extended;
        FChannel    : TMMChannel;
        FItem       : TMMItemIndex;
        FEnabled    : Boolean;

        function  GetControl: TMMCustomMixerControl;
        procedure SetControl(Value: TMMCustomMixerControl);
        procedure ControlChange(Sender: TObject);
        procedure Change; override;
        procedure SetupWheel;
        procedure UpdateValue;
        procedure UpdateControl;
        procedure SetChannel(Value: TMMChannel);
        procedure SetItem(Value: TMMItemIndex);
        procedure SetEnabled(Value: Boolean);
    protected
        procedure Loaded; override;
        procedure Notification(AComponent: TComponent; Operation: TOperation); override;
    public
        constructor Create(AOwner: TComponent); override;
        destructor  Destroy; override;
    protected
        property Control: TMMCustomMixerControl read GetControl write SetControl;
        property Channel: TMMChannel read FChannel write SetChannel default chBoth;
        property Item: TMMItemIndex read FItem write SetItem default NoItem;
        property Enabled read FEnabled write SetEnabled default True;
    end;

    {-- TMMMixerWheel ---------------------------------------------------}
    TMMMixerWheel = class(TMMCustomMixerWheel)
    public
        property MinValue;
        property MaxValue;

    published
        property Control;
        property Channel;
        property Item;
        property Enabled;

        property OnEnter;
        property OnExit;
        property OnKeyDown;
        property OnKeyPress;
        property OnKeyUp;
        property OnChange;
        property OnDrawHandle;

        property Bevel;
        property Visible;
        property Color;
        property ParentShowHint;
        property PopupMenu;
        property ShowHint;
        property TabStop default True;
        property TabOrder;
        property Width;
        property Height;
        property AutoSize;
        property BackBmp;
        property StartAngle;
        property EndAngle;
        property HandleColor;
        property FocusedColor;
        property UpDown;
        property ScrollSize;
        property LineStep;
        property PageStep;
        property FocusAction;
        property Scale;
        property Radius;
        property HandleStyle;
        property HandleSize;
        property HandleMargin;
        property FrameSpace;
        property ScaleMargin;
        property Value;
    end;

    {-- TMMCustomMixerCheckBox ------------------------------------------}
    TMMCustomMixerCheckBox  = class(TCustomCheckBox)
    private
        FLink         : TMMControlLink;
        FChannel      : TMMChannel;
        FItem         : TMMItemIndex;
        FAutoCap      : Boolean;
        FShort        : Boolean;
        FItemLine     : TMMAudioLine;
        FItemObserver : TMMObserver;
        FEnabled      : Boolean;

        function  GetControl: TMMCustomMixerControl;
        procedure SetControl(Value: TMMCustomMixerControl);
        procedure ControlChange(Sender: TObject);
        procedure SetupCheck;
        procedure UpdateValue;
        procedure UpdateControl;
        procedure SetChannel(Value: TMMChannel);
        procedure SetItem(Value: TMMItemIndex);
        procedure SetAutoCap(Value: Boolean);
        procedure SetShort(Value: Boolean);
        procedure SetItemLine(Value: TMMAudioLine);
        procedure ItemNotify(Sender, Data: TObject);
        function  StoreItem: Boolean;
        function  StoreCaption: Boolean;
        procedure SetEnabled(Value: Boolean);

    protected
        procedure Click; override;
        procedure Loaded; override;
        procedure Notification(AComponent: TComponent; Operation: TOperation); override;

    public
        constructor Create(AOwner: TComponent); override;
        destructor  Destroy; override;

    protected
        property Control: TMMCustomMixerControl read GetControl write SetControl;
        property Channel: TMMChannel read FChannel write SetChannel default chBoth;
        property Item: TMMItemIndex read FItem write SetItem stored StoreItem;
        property AutoCaption: Boolean read FAutoCap write SetAutoCap default True;
        property Short: Boolean read FShort write SetShort default True;
        property ItemLine: TMMAudioLine read FItemLine write SetItemLine;
        property Enabled read FEnabled write SetEnabled default True;
        property Caption stored StoreCaption;
    end;

    {-- TMMMixerCheckBox ------------------------------------------------}
    TMMMixerCheckBox  = class(TMMCustomMixerCheckBox)
    published
        property OnDragDrop;
        property OnDragOver;
        property OnEndDrag;
        property OnEnter;
        property OnExit;
        property OnKeyDown;
        property OnKeyPress;
        property OnKeyUp;
        property OnMouseDown;
        property OnMouseMove;
        property OnMouseUp;
        property OnStartDrag;
        property OnClick;

        property Control;
        property Channel;
        property Item;
        property AutoCaption;
        property Short;
        property ItemLine;
        property Enabled;
        property Caption;

        property Alignment;
        property Color;
        property Ctl3D;
        property DragCursor;
        property DragMode;
        property Font;
        property ParentColor;
        property ParentCtl3D;
        property ParentFont;
        property ParentShowHint;
        property PopupMenu;
        property ShowHint;
        property TabOrder;
        property TabStop;
        property Visible;
        property Checked;
    end;

    {-- TMMCustomMixerConnector -----------------------------------------}
    TMMCustomMixerConnector = class(TMMCustomLevelConnector)
    private
        FLink       : TMMControlLink;
        FStep       : Extended;
        FItem       : TMMItemIndex;
        FOnChange   : TNotifyEvent;
        FAbsolute   : Boolean;
        FAdjust     : integer;

        function  GetControl: TMMCustomMixerControl;
        procedure SetControl(Value: TMMCustomMixerControl);
        procedure ControlChange(Sender: TObject);
        procedure SetItem(Value: TMMItemIndex);
    protected
        procedure Changed; virtual;
        procedure DoChange; dynamic;
        procedure SetupConnector; override;
        procedure GetLevelValues(var LeftValue, RightValue, BothValue: integer); override;
        procedure Notification(AComponent: TComponent; Operation: TOperation); override;
    public
        constructor Create(AOwner: TComponent); override;
        destructor  Destroy; override;
    protected
        property Control: TMMCustomMixerControl read GetControl write SetControl;
        property Item: TMMItemIndex read FItem write SetItem default NoItem;
        property OnChange: TNotifyEvent read FOnChange write FOnChange;
    end;

    {-- TMMMixerConnector -----------------------------------------------}
    TMMMixerConnector = class(TMMCustomMixerConnector)
    published
        property OnChange;

        property Control;
        property Level1;
        property Level2;
        property Meter1;
        property Meter2;
        property AutoTrigger;
        property Interval;
        property Item;
        property Enabled;
    end;

{$IFNDEF BUILD_ACTIVEX}
    TMMMixerLabelConnector_DestinationObject = TControl;
{$ELSE}
    TMMMixerLabelConnector_DestinationObject = HWND;
{$ENDIF}

    {-- TMMMixerLabelConnector ------------------------------------------}
    TMMMixerLabelConnector = class(TMMNonVisualComponent)
    private
        FCaptionLink: TMMCaptionLink;
        FDest       : TMMMixerLabelConnector_DestinationObject;
        FAllCaps    : Boolean;
        FOnChange   : TNotifyEvent;

        procedure CaptionChanged(Sender: TObject);
        function  GetSource: TMMCaptionLinkComponent;
        procedure SetSource(Value: TMMCaptionLinkComponent);
        function  GetItem: TMMItemIndex;
        procedure SetItem(Value: TMMItemIndex);
        function  GetShort: Boolean;
        procedure SetShort(Value: Boolean);
        procedure SetDest(Value: TMMMixerLabelConnector_DestinationObject);
        function  GetTitle: string;
        procedure SetAllCaps(Value: Boolean);
    protected
        procedure Notification(AComponent: TComponent; Operation: TOperation); override;
        procedure UpdateLabel;
        procedure Loaded; override;
        procedure Changed; virtual;
        procedure DoChange; dynamic;
    public
        constructor Create(AOwner: TComponent); override;
        destructor  Destroy; override;

        property Title: string read GetTitle;
    published
        property Source: TMMCaptionLinkComponent read GetSource write SetSource;
        property Item: TMMItemIndex read GetItem write SetItem default NoItem;
        property Short: Boolean read GetShort write SetShort default False;
        property Destination: TMMMixerLabelConnector_DestinationObject read FDest write SetDest;
        property AllCaps: Boolean read FAllCaps write SetAllCaps default False;
        property OnChange: TNotifyEvent read FOnChange write FOnChange;
    end;

    {-- TMMDeviceSpin ---------------------------------------------------}
    TMMDeviceSpin   = class(TMMCustomSpinButton)
    private
        FDevice         : TMMCustomAudioDevice;
        FEnabled        : Boolean;
        FObserver       : TMMObserver;
        FCanUpdate      : Boolean;
        FIncludeMapper  : Boolean;

        procedure SetDevice(Value: TMMCustomAudioDevice);
        procedure DeviceNotify(Sender, Data: TObject);
        procedure SetEnabled(Value: Boolean);
        procedure SetInclMapper(Value: Boolean);

    protected
        procedure Notification(AComponent: TComponent; Operation: TOperation); override;
        procedure UpdateSpin;
        procedure Change; override;
        procedure Loaded; override;

    public
        constructor Create(AOwner: TComponent); override;
        destructor  Destroy; override;
    published
        property Enabled: Boolean read FEnabled write SetEnabled default True;
        property Device: TMMCustomAudioDevice read FDevice write SetDevice;
        property IncludeMapper: Boolean read FIncludeMapper write SetInclMapper default True;

        property OnChange;
        property OnDownClick;
        property OnUpClick;

        property Bevel;
        property DownGlyph;
        property DownNumGlyphs;
        property FocusColor;
        property FocusControl;
        property ParentShowHint;
        property PopupMenu;
        property ShowHint;
        property TabStop;
        property TabOrder;
        property UpGlyph;
        property UpNumGlyphs;
        property Visible;
        property Width;
        property Height;
        property ButtonFace;
        property MiddleButton;
        property Value;
    end;

    {-- TMMCustomDeviceComboBox --------------------------------------------}
    TMMCustomDeviceComboBox = class(TCustomComboBox)
    private
        FDevice         : TMMCustomAudioDevice;
        FEnabled        : Boolean;
        FObserver       : TMMObserver;
        FCanUpdate      : Boolean;
        FIncludeMapper  : Boolean;

        procedure SetDevice(Value: TMMCustomAudioDevice);
        procedure DeviceNotify(Sender, Data: TObject);
        procedure SetEnabled(Value: Boolean);
        procedure SetInclMapper(Value: Boolean);

    protected
        procedure Notification(AComponent: TComponent; Operation: TOperation); override;
        procedure UpdateCombo;
        procedure Loaded; override;
        procedure Change; override;
    public
        constructor Create(AOwner: TComponent); override;
        destructor  Destroy; override;
    protected
        property Device: TMMCustomAudioDevice read FDevice write SetDevice;
        property Enabled: Boolean read FEnabled write SetEnabled default True;
        property IncludeMapper: Boolean read FIncludeMapper write SetInclMapper default True;
    end;

    {-- TMMDeviceComboBox --------------------------------------------------}
    TMMDeviceComboBox = class(TMMCustomDeviceComboBox)
    published
        property OnChange;
        property OnClick;
        property OnDblClick;
        property OnDragDrop;
        property OnDragOver;
        property OnDrawItem;
        property OnDropDown;
        property OnEndDrag;
        property OnEnter;
        property OnExit;
        property OnKeyDown;
        property OnKeyPress;
        property OnKeyUp;
        property OnMeasureItem;
        property OnStartDrag;

        property Device;
        property Enabled;
        property IncludeMapper;

        property Color;
        property Ctl3D;
        property DragMode;
        property DragCursor;
        property DropDownCount;
        property Font;
        property ItemHeight;
        property ItemIndex;
        property MaxLength;
        property ParentColor;
        property ParentCtl3D;
        property ParentFont;
        property ParentShowHint;
        property PopupMenu;
        property ShowHint;
        property Sorted;
        property TabOrder;
        property TabStop;
        property Visible;
{$IFDEF BUILD_ACTIVEX}
        property Text stored False;
{$ENDIF}
    end;

    {-- EMMMixerControlsError ----------------------------------------------}
    EMMMixerControlsError   = class(Exception)
    end;

function ReadOk(Control: TMMCustomMixerControl; Item: TMMItemIndex): Boolean;
function WriteOk(Control: TMMCustomMixerControl; Item: TMMItemIndex): Boolean;

{=======================================================================}
implementation
{=======================================================================}

uses
    TypInfo,
    MMDesign;

{-----------------------------------------------------------------------}
function ReadOk(Control: TMMCustomMixerControl; Item: TMMItemIndex): Boolean;
var
    Multiple: Boolean;
begin
    Result := False;
    if (Control <> nil) and Control.Available then
    begin
        Multiple := cfMultiple in Control.ControlInfo.Flags;
        if Multiple then
            Result := InRange(Item,0,Control.Items-1)
        else
            Result := Item = NoItem;
    end;
end;

{-----------------------------------------------------------------------}
function WriteOk(Control: TMMCustomMixerControl; Item: TMMItemIndex): Boolean;
begin
    Result := ReadOk(Control,Item) and Control.CanModify;
end;

{== TMMControlLink =====================================================}
procedure TMMControlLink.SetControl(Value: TMMCustomMixerControl);
begin
   if Value <> FControl then
   begin
      if FControl <> nil then
         FControl.RemoveObserver(Self);

      FControl:= Value;

      if FControl <> nil then
         FControl.AddObserver(Self);
   end;
end;

{-- TMMControlLink -----------------------------------------------------}
procedure TMMControlLink.Notify(Data: TObject);
begin
   if Data is TMMControlChange then
   begin
      if Assigned(FOnChange) then FOnChange(Control)
   end
   else if Data is TMMControlIdChange then
   begin
      if Assigned(FOnIdChange) then FOnIdChange;
   end;
end;

{== TMMCaptionLink ======================================================}
constructor TMMCaptionLink.Create;
begin
   inherited Create;

   FItem := NoItem;
end;

{-- TMMCaptionLink ------------------------------------------------------}
procedure TMMCaptionLink.SetComponent(Value: TMMCaptionLinkComponent);
begin
   if Value <> nil then
      if not ((Value is TMMCustomAudioDevice) or
              (Value is TMMAudioLine) or
              (Value is TMMCustomMixerControl)) then
         { TODO: Should be resource id }
         raise EMMCaptionLinkError.Create('Device, Line or Control supported only');

   if Value <> FComponent then
   begin
      if FComponent <> nil then
         RemoveObserver;
      FComponent := Value;
      if FComponent <> nil then
         AddObserver;
   end;
end;

{-- TMMCaptionLink -----------------------------------------------------}
procedure TMMCaptionLink.RemoveObserver;
begin
   if FComponent is TMMCustomAudioDevice then
      (FComponent as TMMCustomAudioDevice).RemoveObserver(Self);
   if FComponent is TMMAudioLine then
      (FComponent as TMMAudioLine).RemoveObserver(Self);
   if FComponent is TMMCustomMixerControl then
      (FComponent as TMMCustomMixerControl).RemoveObserver(Self);
end;

{-- TMMCaptionLink -----------------------------------------------------}
procedure TMMCaptionLink.AddObserver;
begin
   if FComponent is TMMCustomAudioDevice then
      (FComponent as TMMCustomAudioDevice).AddObserver(Self);
   if FComponent is TMMAudioLine then
      (FComponent as TMMAudioLine).AddObserver(Self);
   if FComponent is TMMCustomMixerControl then
      (FComponent as TMMCustomMixerControl).AddObserver(Self);
end;

{-- TMMCaptionLink -----------------------------------------------------}
procedure TMMCaptionLink.SetItem(Value: TMMItemIndex);
begin
   if Value <> FItem then
   begin
      FItem:= Value;
      Changed;
   end;
end;

{-- TMMCaptionLink -----------------------------------------------------}
procedure TMMCaptionLink.SetShort(Value: Boolean);
begin
   if Value <> FShort then
   begin
      FShort:= Value;
      Changed;
   end;
end;

{-- TMMCaptionLink -----------------------------------------------------}
function TMMCaptionLink.GetTitle: string;
begin
   if FComponent is TMMCustomAudioDevice then
      Result:= (FComponent as TMMCustomAudioDevice).DeviceCaps.ProductName
   else if FComponent is TMMAudioLine then
        with FComponent as TMMAudioLine do
            if Short then
                Result:= LineInfo.ShortName
            else
                Result:= LineInfo.Name
    else if FComponent is TMMCustomMixerControl then
        with FComponent as TMMCustomMixerControl do
            if (FItem <> NoItem) and (cfMultiple in ControlInfo.Flags) then
                if InRange(FItem,0,ControlInfo.MultipleItems-1) then
                    Result:= ItemInfo[FItem].Name
                else
                    Result:= 'Invalid item'
            else if Short then
                Result:= ControlInfo.ShortName
            else
                Result:= ControlInfo.Name
    else
        Result:= 'Not connected';
end;

{-- TMMCaptionLink -----------------------------------------------------}
procedure TMMCaptionLink.Changed;
begin
   DoChange;
end;

{-- TMMCaptionLink -----------------------------------------------------}
procedure TMMCaptionLink.DoChange;
begin
   if Assigned(FOnChange) then
      FOnChange(Self);
end;

{-- TMMCaptionLink -----------------------------------------------------}
procedure TMMCaptionLink.Notify(Data: TObject);
begin
   Changed;
end;

{== TMMCustomMixerSlider ===============================================}
constructor TMMCustomMixerSlider.Create(AOwner: TComponent);
begin
   inherited Create(AOwner);

   FLink              := TMMControlLink.Create;
   FLink.OnChange     := ControlChange;
   FLink.OnIdChange   := UpdateControl;
   FChannel           := chBoth;
   FItem              := NoItem;
   FEnabled           := True;

   inherited Enabled  := False;
end;

{-- TMMCustomMixerSlider -----------------------------------------------}
destructor TMMCustomMixerSlider.Destroy;
begin
   FLink.Free;
   FLink := nil;

   inherited Destroy;
end;

{-- TMMCustomMixerSlider -----------------------------------------------}
procedure TMMCustomMixerSlider.ControlChange(Sender: TObject);
begin
   UpdateControl;
end;

{-- TMMCustomMixerSlider -----------------------------------------------}
function TMMCustomMixerSlider.GetControl: TMMCustomMixerControl;
begin
   if FLink = nil then
      Result := nil
   else
      Result := FLink.Control;
end;

{-- TMMCustomMixerSlider -----------------------------------------------}
procedure TMMCustomMixerSlider.SetControl(Value: TMMCustomMixerControl);
begin
   if Value <> nil then
      if not (Value.ControlClass in MixerSliderControlClasses) then
         { TODO: Should be resource id }
         raise EMMMixerControlsError.Create('Invalid control class');

   if FLink.Control <> Value then
   begin
      FLink.Control:= Value;
      if Value <> nil then
         Value.FreeNotification(Self);
      UpdateControl;
   end;
end;

{-- TMMCustomMixerSlider -----------------------------------------------}
procedure TMMCustomMixerSlider.SetupSlider;
var
   Min, Max: Integer;
   Steps   : Integer;
begin
   if (FLink <> nil) and (Control <> nil) and not (csDestroying in ComponentState) then
   begin
      inherited Enabled := FEnabled and WriteOk(Control,FItem);

      FLink.Lock;
      try
          if inherited Enabled then
          begin
              Min    := Control.ControlInfo.MinValue;
              Max    := Control.ControlInfo.MaxValue;
              Steps  := Control.ControlInfo.Steps;
              if Steps = 0 then
                 Steps:= MaxSteps;
              FStep  := (Max - Min) / Steps;
              MinValue:= 0;
              if FStep <> 0 then
                 MaxValue:= Trunc((Max - Min) / FStep)
              else
                 MaxValue:= 1;
          end
          else
          begin
              MinValue := 0;
              MaxValue := 2;
              FStep    := 1;
          end;
      finally
          FLink.Unlock;
      end;
   end
   else inherited Enabled := False;
end;

{-- TMMCustomMixerSlider -----------------------------------------------}
procedure TMMCustomMixerSlider.SetEnabled(Value: Boolean);
begin
   if FEnabled <> Value then
   begin
      FEnabled:= Value;
      UpdateControl;
   end;
end;

{-- TMMCustomMixerSlider -----------------------------------------------}
procedure TMMCustomMixerSlider.Loaded;
begin
   inherited Loaded;

   UpdateControl;
end;

{-- TMMCustomMixerSlider -----------------------------------------------}
procedure TMMCustomMixerSlider.Notification(AComponent: TComponent; Operation: TOperation);
begin
   inherited Notification(AComponent,Operation);
   if Operation = opRemove then
      if AComponent = Control then
         Control:= nil;
end;

{-- TMMCustomMixerSlider -----------------------------------------------}
procedure TMMCustomMixerSlider.UpdateValue;
begin
   if (csDestroying in ComponentState) then
       Exit;
   FLink.Lock;
   try
      if ReadOk(Control,FItem) and (FStep <> 0) and (MaxValue > MinValue) and Enabled then
      begin
         Position:= Round((Control.GetChannelSigned(FChannel,FItem)-Control.ControlInfo.MinValue)/FStep);
      end
      else Position:= Max(MinValue,(MinValue+MaxValue) div 2);

   finally
      FLink.UnLock;
   end;
end;

{-- TMMCustomMixerSlider -----------------------------------------------}
procedure TMMCustomMixerSlider.Change;
begin
   if (FLink <> nil) and not FLink.Locked then
   begin
      FLink.Lock;
      try
         if Control <> nil then
         begin
            if cfDisabled in Control.ControlInfo.Flags then
               UpdateValue
            else
                if WriteOk(Control,FItem) then
                 with Control do
                      SetChannelSigned(FChannel,FItem,Round(Position*FStep+ControlInfo.MinValue));
         end;

      finally
         FLink.Unlock;
      end;
   end;

   inherited;
end;

{-- TMMCustomMixerSlider -----------------------------------------------}
procedure TMMCustomMixerSlider.UpdateControl;
begin
   SetupSlider;
   UpdateValue;
end;

{-- TMMCustomMixerSlider -----------------------------------------------}
procedure TMMCustomMixerSlider.SetChannel(Value: TMMChannel);
begin
   if Value <> FChannel then
   begin
      FChannel:= Value;
      UpdateControl;
   end;
end;

{-- TMMCustomMixerSlider -----------------------------------------------}
procedure TMMCustomMixerSlider.SetItem(Value: TMMItemIndex);
begin
   if Value <> FItem then
   begin
      FItem:= Value;
      UpdateControl;
   end;
end;

{== TMMCustomMixerWheel ================================================}
constructor TMMCustomMixerWheel.Create(AOwner: TComponent);
begin
   inherited Create(AOwner);

   FLink              := TMMControlLink.Create;
   FLink.OnChange     := ControlChange;
   FLink.OnIdChange   := UpdateControl;
   FChannel           := chBoth;
   FItem              := NoItem;
   FEnabled           := True;

   inherited Enabled  := False;
end;

{-- TMMCustomMixerWheel ------------------------------------------------}
destructor TMMCustomMixerWheel.Destroy;
begin
   FLink.Free;

   inherited Destroy;
end;

{-- TMMCustomMixerWheel -----------------------------------------------}
procedure TMMCustomMixerWheel.ControlChange(Sender: TObject);
begin
   UpdateControl;
end;

{-- TMMCustomMixerWheel -----------------------------------------------}
function TMMCustomMixerWheel.GetControl: TMMCustomMixerControl;
begin
   Result := FLink.Control;
end;

{-- TMMCustomMixerWheel -----------------------------------------------}
procedure TMMCustomMixerWheel.SetControl(Value: TMMCustomMixerControl);
begin
   if Value <> nil then
      if not (Value.ControlClass in MixerWheelControlClasses) then
         { TODO: Should be resource id }
         raise EMMMixerControlsError.Create('Invalid control class');

   if FLink.Control <> Value then
   begin
      FLink.Control:= Value;
      if Value <> nil then
         Value.FreeNotification(Self);
      UpdateControl;
   end;
end;

{-- TMMCustomMixerWheel -----------------------------------------------}
procedure TMMCustomMixerWheel.SetupWheel;
var
   Min, Max: Integer;
   Steps   : Integer;
begin
   if Control <> nil then
   begin
      inherited Enabled := FEnabled and WriteOk(Control,FItem);
      Min    := Control.ControlInfo.MinValue;
      Max    := Control.ControlInfo.MaxValue;
      Steps  := Control.ControlInfo.Steps;
      if Steps = 0 then
         Steps:= MaxSteps;
      FStep  := (Max - Min) / Steps;
      MinValue:= 0;
      if FStep <> 0 then
         MaxValue:= Trunc((Max - Min) / FStep)
      else
         MaxValue:= 1;
   end
   else inherited Enabled := False;
end;

{-- TMMCustomMixerWheel -----------------------------------------------}
procedure TMMCustomMixerWheel.SetEnabled(Value: Boolean);
begin
   if FEnabled <> Value then
   begin
      FEnabled:= Value;
      UpdateControl;
   end;
end;

{-- TMMCustomMixerWheel -----------------------------------------------}
procedure TMMCustomMixerWheel.Loaded;
begin
   inherited Loaded;

   UpdateControl;
end;

{-- TMMCustomMixerWheel -----------------------------------------------}
procedure TMMCustomMixerWheel.Notification(AComponent: TComponent; Operation: TOperation);
begin
   inherited Notification(AComponent,Operation);
   if Operation = opRemove then
      if AComponent = Control then
         Control:= nil;
end;

{-- TMMCustomMixerWheel -----------------------------------------------}
procedure TMMCustomMixerWheel.UpdateValue;
var
   Pos: Extended;
begin
   FLink.Lock;
   try
      if ReadOk(Control,FItem) and (FStep <> 0) and (MaxValue > MinValue) then
      begin
         Pos    := (Control.GetChannelSigned(FChannel,FItem)-Control.ControlInfo.MinValue)/FStep;
         Value  := Round(Pos);
      end
      else Value := 0

   finally
      FLink.UnLock;
   end;
end;

{-- TMMCustomMixerWheel -----------------------------------------------}
procedure TMMCustomMixerWheel.Change;
begin
   if not FLink.Locked then
   begin
      FLink.Lock;
      try
         if (FLink <> nil) and (Control <> nil) then
         begin
            if cfDisabled in Control.ControlInfo.Flags then
               UpdateValue
            else
               with Control do
               SetChannelSigned(FChannel,FItem,Round(Value*FStep+ControlInfo.MinValue));
         end;

      finally
         FLink.Unlock;
      end;
   end;

   inherited;
end;

{-- TMMCustomMixerWheel -----------------------------------------------}
procedure TMMCustomMixerWheel.UpdateControl;
begin
   SetupWheel;
   UpdateValue;
end;

{-- TMMCustomMixerWheel -----------------------------------------------}
procedure TMMCustomMixerWheel.SetChannel(Value: TMMChannel);
begin
   if Value <> FChannel then
   begin
      FChannel:= Value;
      UpdateControl;
   end;
end;

{-- TMMCustomMixerWheel -----------------------------------------------}
procedure TMMCustomMixerWheel.SetItem(Value: TMMItemIndex);
begin
   if Value <> FItem then
   begin
      FItem:= Value;
      UpdateControl;
   end;
end;

{== TMMCustomMixerCheckBox =============================================}
constructor TMMCustomMixerCheckBox.Create(AOwner: TComponent);
begin
   inherited Create(AOwner);

   FLink                    := TMMControlLink.Create;
   FLink.OnChange           := ControlChange;
   FLink.OnIdChange         := UpdateControl;
   FChannel                 := chBoth;
   FItem                    := NoItem;
   FAutoCap                 := True;
   FShort                   := True;
   FItemObserver            := TMMObserver.Create;
   FItemObserver.OnNotify   := ItemNotify;
   FEnabled                 := True;

   inherited Enabled        := False;
end;

{-- TMMCustomMixerCheckBox ---------------------------------------------}
destructor TMMCustomMixerCheckBox.Destroy;
begin
   FLink.Free;
   FItemObserver.Free;

   inherited Destroy;
end;

{-- TMMCustomMixerCheckBox ---------------------------------------------}
procedure TMMCustomMixerCheckBox.SetEnabled(Value: Boolean);
begin
   if Value <> FEnabled then
   begin
      FEnabled := Value;
      UpdateControl;
   end;
end;

{-- TMMCustomMixerCheckBox ---------------------------------------------}
function TMMCustomMixerCheckBox.GetControl: TMMCustomMixerControl;
begin
   Result := FLink.Control;
end;

{-- TMMCustomMixerCheckBox ---------------------------------------------}
procedure TMMCustomMixerCheckBox.SetControl(Value: TMMCustomMixerControl);
begin
   if Value <> nil then
      if not (Value.ControlClass in SwitchControlClasses) then
         { TODO: Should be resource id }
         raise EMMMixerControlsError.Create('Invalid control class');

   if FLink.Control <> Value then
   begin
      FLink.Control:= Value;
      if Value <> nil then
         Value.FreeNotification(Self);
      UpdateControl;
   end;
end;

{-- TMMCustomMixerCheckBox ---------------------------------------------}
procedure TMMCustomMixerCheckBox.SetItemLine(Value: TMMAudioLine);
begin
    if FItemLine <> Value then
    begin
        if FItemLine <> nil then
            FItemLine.RemoveObserver(FItemObserver);
        FItemLine := Value;
        if FItemLine <> nil then
        begin
            FItemLine.AddObserver(FItemObserver);
            FItemLine.FreeNotification(Self);
        end;
        UpdateControl;
    end;
end;

{-- TMMCustomMixerCheckBox ---------------------------------------------}
procedure TMMCustomMixerCheckBox.ItemNotify(Sender, Data: TObject);
begin
    if (Data = nil) or (Data is TMMLineIdChange) then
        UpdateControl;
end;

{-- TMMCustomMixerCheckBox ---------------------------------------------}
function  TMMCustomMixerCheckBox.StoreItem: Boolean;
begin
    Result := (FItemLine = nil) and (FItem <> NoItem);
end;

{-- TMMCustomMixerCheckBox ---------------------------------------------}
procedure TMMCustomMixerCheckBox.SetAutoCap(Value: Boolean);
begin
   if Value <> FAutoCap then
   begin
      FAutoCap:= Value;
      UpdateControl;
   end;
end;

{-- TMMCustomMixerCheckBox ---------------------------------------------}
procedure TMMCustomMixerCheckBox.SetShort(Value: Boolean);
begin
   if Value <> FShort then
   begin
      FShort:= Value;
      UpdateControl;
   end;
end;

{-- TMMCustomMixerCheckBox ---------------------------------------------}
function TMMCustomMixerCheckBox.StoreCaption: Boolean;
begin
   Result:= not AutoCaption;
end;

{-- TMMCustomMixerCheckBox ---------------------------------------------}
procedure TMMCustomMixerCheckBox.ControlChange(Sender: TObject);
begin
   UpdateControl;
end;

{-- TMMCustomMixerCheckBox ---------------------------------------------}
procedure TMMCustomMixerCheckBox.SetupCheck;
begin
   if Control <> nil then
   begin
      if (Control <> nil) and (FItemLine <> nil) then
        FItem := Control.GetItemForLine(FItemLine);

      inherited Enabled:= FEnabled and WriteOk(Control,FItem);

      if inherited Enabled and AutoCaption then
         if FItem <> NoItem then
            Caption := Control.ItemInfo[FItem].Name
         else if Short then
            Caption := Control.ControlInfo.ShortName
         else
            Caption := Control.ControlInfo.Name
   end
   else inherited Enabled := False;
end;

{-- TMMCustomMixerCheckBox ---------------------------------------------}
procedure TMMCustomMixerCheckBox.UpdateValue;
begin
   if ReadOk(Control,FItem) then
   begin
      FLink.Lock;
      try
         Checked:= Control.GetChannelBoolean(FChannel,FItem);
      finally
         FLink.Unlock;
      end;
   end;
end;

{-- TMMCustomMixerCheckBox ---------------------------------------------}
procedure TMMCustomMixerCheckBox.Loaded;
begin
   inherited Loaded;

   UpdateControl;
end;

{-- TMMCustomMixerCheckBox ---------------------------------------------}
procedure TMMCustomMixerCheckBox.Notification(AComponent: TComponent; Operation: TOperation);
begin
   inherited Notification(AComponent,Operation);

   if Operation = opRemove then
      if AComponent = Control then
         Control:= nil;
end;

{-- TMMCustomMixerCheckBox ---------------------------------------------}
procedure TMMCustomMixerCheckBox.Click;
begin
   if not FLink.Locked then
   begin
      FLink.Lock;
      try
         if inherited Enabled then
            Control.SetChannelBoolean(FChannel,FItem,Checked)
         else
            UpdateControl;
      finally
         FLink.Unlock;
      end;
   end;
   inherited;
end;

{-- TMMCustomMixerCheckBox ---------------------------------------------}
procedure TMMCustomMixerCheckBox.UpdateControl;
begin
   SetupCheck;
   UpdateValue;
end;

{-- TMMCustomMixerCheckBox ---------------------------------------------}
procedure TMMCustomMixerCheckBox.SetChannel(Value: TMMChannel);
begin
   if FChannel <> Value then
   begin
      FChannel:= Value;
      UpdateControl;
   end;
end;

{-- TMMCustomMixerCheckBox ---------------------------------------------}
procedure TMMCustomMixerCheckBox.SetItem(Value: TMMItemIndex);
begin
   if FItem <> Value then
   begin
      FItem:= Value;
      UpdateControl;
   end;
end;

{== TMMCustomMixerConnector ============================================}
constructor TMMCustomMixerConnector.Create(AOwner: TComponent);
begin
   inherited Create(AOwner);

   FAbsolute       := True;
   FLink           := TMMControlLink.Create;
   FLink.OnChange  := ControlChange;
   FLink.OnIdChange:= UpdateControl;
   FItem           := NoItem;
end;

{-- TMMCustomMixerConnector --------------------------------------------}
destructor TMMCustomMixerConnector.Destroy;
begin
    FLink.Free;

    inherited Destroy;
end;

{-- TMMCustomMixerConnector --------------------------------------------}
function TMMCustomMixerConnector.GetControl: TMMCustomMixerControl;
begin
   Result := FLink.Control;
end;

{-- TMMCustomMixerConnector --------------------------------------------}
procedure TMMCustomMixerConnector.SetControl(Value: TMMCustomMixerControl);
begin
   if Value <> nil then
      if not (Value.ControlClass in ConnectorControlClasses) then
         { TODO: Should be resource id }
         raise EMMMixerControlsError.Create('Invalid control class');

   if FLink.Control <> Value then
   begin
      FLink.Control:= Value;
      if Value <> nil then
         Value.FreeNotification(Self);
      UpdateControl;
   end;
end;

{-- TMMCustomMixerConnector --------------------------------------------}
procedure TMMCustomMixerConnector.ControlChange(Sender: TObject);
begin
   UpdateControl;
end;

{-- TMMCustomMixerConnector --------------------------------------------}
procedure TMMCustomMixerConnector.SetupConnector;

    function Enable(Value: Boolean): Boolean;
    begin
       if assigned(Meter1) then TMMMeter(Meter1).Enabled := Value;
       if assigned(Meter2) then TMMMeter(Meter2).Enabled := Value;
       if assigned(Level1) then TMMLevel(Level1).Enabled := Value;
       if assigned(Level2) then TMMLevel(Level2).Enabled := Value;
       Result:= Value;
    end;
var
    MaxVal: Integer;
begin
   FStep:= 0;
   if Control = nil then Enable(False)
   else
   begin
      if Enable(Enabled and ReadOk(Control,FItem)) then
      with Control.ControlInfo do
      begin
         FAbsolute := True;
         if Control.ValidMixer then
            if (Control.Mixer.DeviceCaps.ManufacturerID = MM_ANTEX) then
                FAbsolute := False;

         if FAbsolute then
            MaxVal := Max(Abs(MinValue),Abs(MaxValue))
         else
         begin
            MaxVal := MaxValue-MinValue;

            if (MinValue < 0) then
                FAdjust := -MinValue
            else
                FAdjust := 0;
         end;

         if MaxVal <> 0 then
            FStep  := 32768 / MaxVal
         else
            FStep  := 0;

         {$IFDEF _MMDEBUG}
         DB_WriteStrLn(0,'MinValue: '+IntToStr(MinValue));
         DB_WriteStrLn(0,'MaxValue: '+IntToStr(MaxValue));
         DB_WriteStrLn(0,'Step: '+FloatToStr(FStep));
         DB_WriteStrLn(0,'HasMixer: '+IntToStr(Ord(Control.ValidMixer)));
         {$ENDIF}
      end;
   end;

   inherited;
end;

{-- TMMCustomMixerConnector --------------------------------------------}
procedure TMMCustomMixerConnector.Notification(AComponent: TComponent; Operation: TOperation);
begin
   inherited Notification(AComponent,Operation);

   if Operation = opRemove then
      if AComponent = Control then
         Control := nil;
end;

{-- TMMCustomMixerConnector --------------------------------------------}
procedure TMMCustomMixerConnector.SetItem(Value: TMMItemIndex);
begin
   if FItem <> Value then
   begin
      FItem:= Value;
      UpdateControl;
   end;
end;

{-- TMMCustomMixerConnector --------------------------------------------}
procedure TMMCustomMixerConnector.GetLevelValues(var LeftValue, RightValue, BothValue: integer);
var
   Curr: TMMCurrentValue;

begin
   LeftValue  := 0;
   RightValue := 0;
   BothValue  := 0;

   if not (csLoading in ComponentState) and
      not (csReading in ComponentState) and
           ReadOk(Control,FItem) then
   begin
      Curr[chLeft]  := Control.GetChannelSigned(chLeft,FItem);
      Curr[chRight] := Control.GetChannelSigned(chRight,FItem);
      Curr[chBoth]  := Control.GetChannelSigned(chBoth,FItem);

      if FStep <> 0 then
      begin
         {$IFDEF _MMDEBUG}
         DB_WriteStrLn(0,'Left Value: '+IntToStr(Curr[chLeft]));
         DB_WriteStrLn(0,'Right Value: '+IntToStr(Curr[chRight]));
         DB_WriteStrLn(0,'Both Value: '+IntToStr(Curr[chBoth]));
         {$ENDIF}

         if FAbsolute then
         begin
            LeftValue := Round(Abs(Curr[chLeft]) * FStep);
            RightValue:= Round(Abs(Curr[chRight]) * FStep);
            BothValue := Round(Abs(Curr[chBoth]) * FStep);
         end
         else
         begin
            LeftValue := Round((Curr[chLeft]+FAdjust) * FStep);
            RightValue:= Round((Curr[chRight]+FAdjust) * FStep);
            BothValue := Round((Curr[chBoth]+FAdjust) * FStep);
         end;

         {$IFDEF _MMDEBUG}
         DB_WriteStrLn(0,'Left Level: '+IntToStr(LeftValue));
         DB_WriteStrLn(0,'Right Level: '+IntToStr(RightValue));
         DB_WriteStrLn(0,'Both Level: '+IntToStr(BothValue));
         {$ENDIF}
      end;

      if not FPrevValid or not GlobalCmpMem(Curr, FPrev, SizeOf(Curr)) then
         Changed;

      FPrev       := Curr;
      FPrevValid  := True;
   end;
end;

{-- TMMCustomMixerConnector --------------------------------------------}
procedure TMMCustomMixerConnector.Changed;
begin
   DoChange;
end;

{-- TMMCustomMixerConnector --------------------------------------------}
procedure TMMCustomMixerConnector.DoChange;
begin
   if Assigned(FOnChange) then
      FOnChange(Self);
end;

{== TMMMixerLabelConnector =============================================}
constructor TMMMixerLabelConnector.Create(AOwner: TComponent);
begin
   inherited   Create(AOwner);

   FCaptionLink          := TMMCaptionLink.Create;
   FCaptionLink.OnChange := CaptionChanged;
end;

{-- TMMMixerLabelConnector ---------------------------------------------}
destructor TMMMixerLabelConnector.Destroy;
begin
   FCaptionLink.Free;

   inherited Destroy;
end;

{-- TMMMixerLabelConnector ---------------------------------------------}
procedure TMMMixerLabelConnector.CaptionChanged(Sender: TObject);
begin
   UpdateLabel;
end;

{-- TMMMixerLabelConnector ---------------------------------------------}
procedure TMMMixerLabelConnector.SetSource(Value: TMMCaptionLinkComponent);
begin
   if FCaptionLink.Component <> Value then
   begin
      FCaptionLink.Component:= Value;
      if Value <> nil then
         Value.FreeNotification(Self);
      UpdateLabel;
   end;
end;

{-- TMMMixerLabelConnector ---------------------------------------------}
function TMMMixerLabelConnector.GetSource: TMMCaptionLinkComponent;
begin
   Result := FCaptionLink.Component;
end;

{-- TMMMixerLabelConnector ---------------------------------------------}
procedure TMMMixerLabelConnector.SetItem(Value: TMMItemIndex);
begin
   if FCaptionLink.Item <> Value then
   begin
      FCaptionLink.Item := Value;
      UpdateLabel;
   end;
end;

{-- TMMMixerLabelConnector ---------------------------------------------}
function TMMMixerLabelConnector.GetItem: TMMItemIndex;
begin
   Result := FCaptionLink.Item;
end;

{-- TMMMixerLabelConnector ---------------------------------------------}
procedure TMMMixerLabelConnector.Notification(AComponent: TComponent; Operation: TOperation);
begin
   inherited Notification(AComponent,Operation);

   if Operation = opRemove then
   begin
      if Source = AComponent then
         Source     := nil;
{$IFNDEF BUILD_ACTIVEX}
      if Destination = AComponent then
         Destination:= nil;
{$ENDIF}
   end;
end;

{-- TMMMixerLabelConnector ---------------------------------------------}
function TMMMixerLabelConnector.GetTitle: string;
begin
   Result:= FCaptionLink.Title;
   if FAllCaps then
      Result:= AnsiUpperCase(Result);
end;

{-- TMMMixerLabelConnector ---------------------------------------------}
procedure TMMMixerLabelConnector.SetAllCaps(Value: Boolean);
begin
   if Value <> FAllCaps then
   begin
      FAllCaps:= Value;
      UpdateLabel;
   end;
end;

{-----------------------------------------------------------------------}
procedure SetCaption(C: TControl; const S: string);
begin
   SetStrProp(C,GetPropInfo(C.ClassInfo,'Caption'),S);
end;

{-- TMMMixerLabelConnector ---------------------------------------------}
procedure TMMMixerLabelConnector.UpdateLabel;
begin
   if csLoading in ComponentState then
      Exit;

{$IFNDEF BUILD_ACTIVEX}
   if (FDest <> nil) then
       SetCaption(FDest,Title);
{$ELSE}
   if FDest <> 0 then
     SetWindowText(FDest, PChar(Title));
{$ENDIF}

   Changed;
end;

{-- TMMMixerLabelConnector ---------------------------------------------}
procedure TMMMixerLabelConnector.Loaded;
begin
   inherited Loaded;

   UpdateLabel;
end;

{-- TMMMixerLabelConnector ---------------------------------------------}
procedure TMMMixerLabelConnector.SetShort(Value: Boolean);
begin
   if FCaptionLink.Short <> Value then
   begin
      FCaptionLink.Short := Value;
      UpdateLabel;
   end;
end;

{-- TMMMixerLabelConnector ---------------------------------------------}
function TMMMixerLabelConnector.GetShort: Boolean;
begin
   Result := FCaptionLink.Short;
end;

{-- TMMMixerLabelConnector ---------------------------------------------}
procedure TMMMixerLabelConnector.Changed;
begin
   DoChange;
end;

{-- TMMMixerLabelConnector ---------------------------------------------}
procedure TMMMixerLabelConnector.DoChange;
begin
   if Assigned(FOnChange) then FOnChange(Self);
end;

{-- TMMMixerLabelConnector ---------------------------------------------}
procedure TMMMixerLabelConnector.SetDest(Value: TMMMixerLabelConnector_DestinationObject);
begin
{$IFNDEF BUILD_ACTIVEX}
   if (Value <> nil) and (GetPropInfo(Value.ClassInfo,'Caption') = nil) then
      { TODO: Should be resource id }
      raise EMMMixerControlsError.Create('Destination has not Caption property');

   if Value <> FDest then
   begin
      FDest  := Value;
      if Value <> nil then
         Value.FreeNotification(Self);
      UpdateLabel;
   end;
{$ELSE}
   if Value <> FDest then
   begin
      FDest  := Value;
      UpdateLabel;
   end;
{$ENDIF}
end;

{== TMMDeviceSpin ======================================================}
constructor TMMDeviceSpin.Create(AOwner: TComponent);
begin
    inherited Create(AOwner);

    MinValue           := 0;
    FEnabled           := True;
    inherited Enabled  := False;
    FCanUpdate         := True;
    FIncludeMapper     := True;
    FObserver          := TMMObserver.Create;
    FObserver.OnNotify := DeviceNotify;
end;

{-- TMMDeviceSpin ------------------------------------------------------}
destructor TMMDeviceSpin.Destroy;
begin
   FObserver.Free;

   inherited Destroy;
end;

{-- TMMDeviceSpin ------------------------------------------------------}
procedure TMMDeviceSpin.SetDevice(Value: TMMCustomAudioDevice);
begin
   if FDevice <> Value then
   begin
      if FDevice <> nil then
         FDevice.RemoveObserver(FObserver);
      FDevice:= Value;
      if FDevice <> nil then
      begin
         FDevice.AddObserver(FObserver);
         FDevice.FreeNotification(Self);
      end;
      UpdateSpin;
   end;
end;

{-- TMMDeviceSpin ------------------------------------------------------}
procedure TMMDeviceSpin.SetEnabled(Value: Boolean);
begin
   if FEnabled <> Value then
   begin
      FEnabled:= Value;
      UpdateSpin;
   end;
end;

{-- TMMDeviceSpin ------------------------------------------------------}
procedure TMMDeviceSpin.DeviceNotify(Sender, Data: TObject);
begin
   UpdateSpin;
end;

{-- TMMDeviceSpin ------------------------------------------------------}
procedure TMMDeviceSpin.Notification(AComponent: TComponent; Operation: TOperation);
begin
   inherited Notification(AComponent,Operation);
   if Operation = opRemove then
      if AComponent = FDevice then
         Device:= nil;
end;

{-- TMMDeviceSpin ------------------------------------------------------}
procedure TMMDeviceSpin.UpdateSpin;
begin
   if (csLoading in ComponentState) or not FCanUpdate then
      Exit;

   inherited Enabled := FEnabled and (Device <> nil);

   if (Device <> nil) then
   with Device do
   begin
      if IncludeMapper and Device.Mapper then
      begin
        MaxValue := Device.DeviceCount;
        if Device.DeviceId = MapperId then
            Value := 0
        else
            Value := Device.DeviceId + 1;
      end
      else
      begin
        MaxValue := Device.DeviceCount-1;
        { TODO: Possible error if IncludeMapper = false, Device.Mapper = True and DeviceId = MapperId... }
        Value := Device.DeviceID;
      end;
   end
   else MaxValue := 0;

   if MaxValue = 0 then
      inherited Enabled := False;
end;

{-- TMMDeviceSpin ------------------------------------------------------}
procedure TMMDeviceSpin.SetInclMapper(Value: Boolean);
begin
    if Value <> FIncludeMapper then
    begin
        FIncludeMapper := Value;
        UpdateSpin;
    end;
end;

{-- TMMDeviceSpin ------------------------------------------------------}
procedure TMMDeviceSpin.Change;
begin
   FCanUpdate := False;

   if (Device <> nil) then
    if IncludeMapper and Device.Mapper then
       if Value = 0 then
        Device.DeviceId := MapperId
       else
        Device.DeviceId := Value - 1
    else
       Device.DeviceId := Value;

   FCanUpdate := True;

   inherited Change;
end;

{-- TMMDeviceSpin ------------------------------------------------------}
procedure TMMDeviceSpin.Loaded;
begin
   inherited Loaded;

   UpdateSpin;
end;

{== TMMCustomDeviceComboBox ============================================}
constructor TMMCustomDeviceComboBox.Create(AOwner: TComponent);
begin
   inherited Create(AOwner);
{$IFDEF BUILD_ACTIVEX}
   ControlStyle := ControlStyle - [csReflector];
{$ENDIF}
   FObserver          := TMMObserver.Create;
   FObserver.OnNotify := DeviceNotify;
   Style              := csDropDownList;
   FEnabled           := True;
   FCanUpdate         := True;
   FIncludeMapper     := True;

   inherited Enabled  := False;
end;

{-- TMMCustomDeviceComboBox --------------------------------------------}
destructor  TMMCustomDeviceComboBox.Destroy;
begin
   FObserver.Free;

   inherited Destroy;
end;

{-- TMMCustomDeviceComboBox --------------------------------------------}
procedure   TMMCustomDeviceComboBox.SetDevice(Value: TMMCustomAudioDevice);
begin
   if FDevice <> Value then
   begin
      if FDevice <> nil then
         FDevice.RemoveObserver(FObserver);
      FDevice:= Value;
      if FDevice <> nil then
      begin
         FDevice.AddObserver(FObserver);
         FDevice.FreeNotification(Self);
      end;
      UpdateCombo;
   end;
end;

{-- TMMCustomDeviceComboBox --------------------------------------------}
procedure TMMCustomDeviceComboBox.DeviceNotify(Sender, Data: TObject);
begin
   UpdateCombo;
end;

{-- TMMCustomDeviceComboBox --------------------------------------------}
procedure TMMCustomDeviceComboBox.SetInclMapper(Value: Boolean);
begin
    if Value <> FIncludeMapper then
    begin
        FIncludeMapper := Value;
        UpdateCombo;
    end;
end;

{-- TMMCustomDeviceComboBox --------------------------------------------}
procedure TMMCustomDeviceComboBox.Change;
begin
   inherited Change;

   FCanUpdate := False;

   if (Device <> nil) and (ItemIndex <> -1) then
       if IncludeMapper and Device.Mapper then
        if ItemIndex = 0 then
            Device.DeviceId := MapperId
        else
            Device.DeviceId := ItemIndex - 1
       else
        Device.DeviceId := ItemIndex;

   FCanUpdate := True;
end;

{-- TMMCustomDeviceComboBox --------------------------------------------}
procedure TMMCustomDeviceComboBox.Notification(AComponent: TComponent; Operation: TOperation);
begin
   inherited Notification(AComponent,Operation);

   if Operation = opRemove then
      if AComponent = FDevice then
         Device := nil;
end;

{-- TMMCustomDeviceComboBox --------------------------------------------}
procedure TMMCustomDeviceComboBox.UpdateCombo;

    procedure FillItems;
    begin
       Device.GetDeviceList(Items,IncludeMapper);
    end;

begin
   if (csLoading in ComponentState) or not FCanUpdate then
      Exit;

   inherited Enabled := FEnabled and (Device <> nil);

   Items.Clear;

   if inherited Enabled then FillItems;

   if Device <> nil then
    if IncludeMapper and Device.Mapper then
        if Device.DeviceId = MapperId then
            ItemIndex := 0
        else
            ItemIndex := Device.DeviceId + 1
    else
      { TODO: Possible error same as above }
      ItemIndex:= Device.DeviceId
   else
      ItemIndex:= -1;

   inherited Enabled := Items.Count >= 1;
                                  // ^ absence of this was bug or feature?
                                  // (Roman)
end;

{-- TMMCustomDeviceComboBox --------------------------------------------}
procedure TMMCustomDeviceComboBox.Loaded;
begin
   inherited Loaded;

   UpdateCombo;
end;

{-- TMMCustomDeviceComboBox --------------------------------------------}
procedure TMMCustomDeviceComboBox.SetEnabled(Value: Boolean);
begin
   if FEnabled <> Value then
   begin
      FEnabled:= Value;
      UpdateCombo;
   end;
end;

end.




