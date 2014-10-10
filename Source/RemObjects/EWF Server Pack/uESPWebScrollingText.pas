unit uESPWebScrollingText;

{----------------------------------------------------------------------------}
{ RemObjects EWF Server Pack 2.0 - Core Library
{
{ compiler: Delphi 6 and up
{ platform: Win32
{
{ (c)opyright RemObjects Software. All rights reserved.
{
{ Using this code requires a valid license of RemObjects EWF Server Pack 2.0
{ which can be obtained at http://www.remobjects.com.
{----------------------------------------------------------------------------}

{$INCLUDE EWFServerPack.inc}

interface

uses
  Windows, SysUtils, Classes, cxWebClasses, cxWebStdCtrls;

type
  TESPWebScrollingText = class;

  {Renderer}
  TcxCustomWebScrollingTextRenderer = class(TcxWebFormControlRenderer)
  private
    function GetWebScrollingText: TESPWebScrollingText;
  protected
    function ScrollingText: TESPWebScrollingText;
  public
    procedure WriteHTML; override;
    property WebScrollingText: TESPWebScrollingText read GetWebScrollingText;

  published

  end;

  {Behaviors}
  TuESPWebScrollingTextBehavior = (bhAlternate, bhScroll, bhSlide);
  TuESPWebScrollingTextDirection = (drLeft, drRight);

  TESPWebScrollingText = class(TcxWebFormControl)
  private
    FAutoSize: Boolean;
    fText: string;
    procedure SetText(Value: string);
    procedure SetAutoSize(Value: Boolean);
  protected

    {Register renderers }
    procedure RegisterRenderers; override;
  private
    FBehavior: TuESPWebScrollingTextBehavior;
    FDirection: TuESPWebScrollingTextDirection;
    FScrollAmount: Integer;
    FScrollDelay: Integer;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
  published
    property Height;
    property Width;
    property Styles;
    property Text: string read FText write SetText;
    property ScrollAmount: Integer read FScrollAmount write FScrollAmount default 5;
    property ScrollDelay: Integer read FScrollDelay write FScrollDelay default 5;
    property Behavior: TuESPWebScrollingTextBehavior read FBehavior write FBehavior;
    property Direction: TuESPWebScrollingTextDirection read FDirection write FDirection;
    property AutoSize: Boolean read FAutoSize write SetAutoSize default True;
  end;

implementation

uses
  cxWebRender, WebCntxt;

{ TcxCustomWebFileUploadRenderer }

function TcxCustomWebScrollingTextRenderer.GetWebScrollingText: TESPWebScrollingText;
begin
  Result := Component as TESPWebScrollingText;
end;

function TcxCustomWebScrollingTextRenderer.ScrollingText: TESPWebScrollingText;
begin
  Result := Component as TESPWebScrollingText;
end;

procedure TcxCustomWebScrollingTextRenderer.WriteHTML;
begin
  HTMLTextBuilder.WriteBeginTag(TcxHTMLTagDiv);
  if not WebScrollingText.AutoSize then
    HTMLTextBuilder.WriteStyleAttribute(saOverflow, 'hidden');
    
  HTMLTextBuilder.WriteBeginTag(TcxHTMLTagMarquee);
  WriteID;
  WriteDefaultStyle;
  WriteEvents;
  WriteHint;
  WriteAttributes;
  WriteZIndex;
  WriteSize;
  WritePosition;
  WriteStyleAttributes;
  if not WebScrollingText.AutoSize then
    HTMLTextBuilder.WriteStyleAttribute(saOverflow, 'hidden');
  
  if WebScrollingText.FBehavior = bhAlternate then
    HTMLTextBuilder.WriteUnknownAttribute('BEHAVIOR=ALTERNATE');
  if WebScrollingText.FBehavior = bhScroll then
    HTMLTextBuilder.WriteUnknownAttribute('BEHAVIOR=SCROLL');
  if WebScrollingText.FBehavior = bhSlide then
    HTMLTextBuilder.WriteUnknownAttribute('BEHAVIOR=SLIDE');

  if WebScrollingText.FDirection = drRight then
    HTMLTextBuilder.WriteUnknownAttribute('DIRECTION=RIGHT')
  else
    HTMLTextBuilder.WriteUnknownAttribute('DIRECTION=LEFT');

  if WebScrollingText.ScrollAmount <> 0 then
    HTMLTextBuilder.WriteUnknownAttribute('scrollAmount=' + IntToStr(WebScrollingText.ScrollAmount))
  else
    HTMLTextBuilder.WriteUnknownAttribute('scrollAmount=5');

  if WebScrollingText.ScrollDelay <> 0 then
    HTMLTextBuilder.WriteUnknownAttribute('scrollDelay=' + IntToStr(WebScrollingText.ScrollDelay))
  else
    HTMLTextBuilder.WriteUnknownAttribute('scrollDelay=5');

  HTMLTextBuilder.WriteText(WebScrollingText.Text, False, False);
  HTMLTextBuilder.WriteEndTag(TcxHTMLTagMarquee);
  HTMLTextBuilder.WriteEndTag(TcxHTMLTagDiv);

end;

{ TESPWebScrollingText }

constructor TESPWebScrollingText.Create(AOwner: TComponent);
{ Creates an object of type TESPWebScrollingText, and initializes properties. }
begin
  inherited Create(AOwner);
  FAutoSize := True;
  FBehavior := bhAlternate;
  FDirection := drLeft;
  FText := 'ESPWebScrollingText';
  Width := 200;
  Height := 40;
end; { Create }

destructor TESPWebScrollingText.Destroy;
begin
  inherited;
end;

procedure TESPWebScrollingText.SetAutoSize(Value: Boolean);
begin
  if FAutoSize <> Value then begin
    FAutoSize := Value;
    AdjustBounds;
    UpdateDesignerContext;
  end;
end;

procedure TESPWebScrollingText.SetText(Value: string);
begin
  if FText <> Value then begin
    FText := Value;
    AdjustBounds;
    UpdateDesignerContext;
  end;
end;

procedure TESPWebScrollingText.RegisterRenderers;
begin
  WebRenderHelper.RegisterRenderer(TcxCustomWebScrollingTextRenderer);
end;

end.

