unit uESPPluginControls;

interface

uses
  SysUtils, Classes, cxWebControls, cxWebRender;

type

  TESPPluginControl = class;

  TESPParameterItem = class(TCollectionItem)
  private
    FName : string;
    FValue : string;
    function GetParameterList : TESPPluginControl;

  protected
    property ParameterList: TESPPluginControl read GetParameterList;

  published
    property Name : string read FName write FName;
    property Value : string read FValue write FValue;

  end;

  TESPParameters = class(TCollection)
  private
    FParameterList: TESPPluginControl;
    function GetParameter(Index: integer) : TESPParameterItem;
    procedure SetParameter(Index: integer; Value: TESPParameterItem);

  public
    constructor Create(AComponent: TESPPluginControl);
    function Add : TESPParameterItem;
    property Parameters[Index: integer] : TESPParameterItem
      read GetParameter write SetParameter; default;

  end;

  TESPAlignment = (walLeft, walCenter, walRight);

  TESPHTMLTagApplet = class(TcxHTMLTag)
  public
    class function Name: string; override;

  end;

  TESPPluginControl = class(TcxWebControl)
  private
    FAlignment : TESPAlignment;
    FHSpace : integer;
    FVSpace : integer;
    FParameters: TESPParameters;
    procedure SetAlignment(Const Value: TESPAlignment);
    procedure SetParameters(Value: TESPParameters);
    function SetClassId : string;

  protected
    procedure RegisterRenderers; override;

  published
    property Parameters : TESPParameters
      read FParameters write SetParameters;
    property Align : TESPAlignment read FAlignment write SetAlignment;
    property HSpace : integer read FHSpace write FHSpace;
    property VSpace : integer read FVSpace write FVSpace;
    property Height;
    property Width;
    property Hint;
    property Visible;
    property Tag;

  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;

  end;

  TESPJavaApplet = class(TESPPluginControl)
  private
    FArchive : string;
    FCode : string;
    FCodeBase : string;

  protected
    procedure RegisterRenderers; override;

  published
    property Archive : string read FArchive write FArchive;
    property Code : string read FCode write FCode;
    property CodeBase : string read FCodebase write FCodebase;

  end;

  TESPActiveXControl = class(TESPPluginControl)
  private
    FCodeBase : string;
    FClassId : string;
    function GetClassId : string;

  protected
    procedure RegisterRenderers; override;

  public
    constructor Create(AOwner: TComponent); override;

  published
    property ClassId : string read GetClassId write FClassId;
    property CodeBase : string read FCodebase write FCodebase;

  end;

  TESPFlashControl = class(TESPPluginControl)
  private
    FClassId : string;
    FCodebase : string;
    FSrc : string;
    function GetClassId : string;

  protected
    procedure RegisterRenderers; override;

  public
    constructor Create(AOwner: TComponent); override;

  published
    property ClassId : string read GetClassId write FClassId;
    property CodeBase : string read FCodebase write FCodebase;
    property Src : string read FSrc write FSrc;

  end;

  TESPPluginControlRenderer = class(TcxWebControlRenderer)
  private
    function GetPluginControl : TESPPluginControl;
    property WebPlugin : TESPPluginControl
      read GetPluginControl;

  protected
    procedure WritePluginBeginTag; virtual; abstract;
    procedure WritePluginAttributes; virtual; abstract;
    procedure WritePluginEndTag; virtual; abstract;
    procedure WriteWidth; virtual;
    procedure WriteHeight; virtual;
    procedure WriteHSpace; virtual;
    procedure WriteVSpace; virtual;
    procedure WriteParameters; virtual;

  public
    procedure WriteHTML; override;

  end;

  TESPJavaAppletRenderer = class(TESPPluginControlRenderer)
  private
    function GetJavaAppletControl : TESPJavaApplet;
    property WebPlugin : TESPJavaApplet
      read GetJavaAppletControl;

  protected
    procedure WritePluginBeginTag; override;
    procedure WritePluginAttributes; override;
    procedure WritePluginEndTag; override;
    procedure WriteCode; virtual;
    procedure WriteCodeBase; virtual;
    procedure WriteArchive; virtual;
    procedure WriteAlignment; virtual;

  end;

  TESPActiveXControlRenderer = class(TESPPluginControlRenderer)
  private
    function GetActiveXControl : TESPActiveXControl;
    property WebPlugin : TESPActiveXControl
      read GetActiveXControl;

  protected
    procedure WritePluginBeginTag; override;
    procedure WritePluginAttributes; override;
    procedure WritePluginEndTag; override;
    procedure WriteClassId; virtual;
    procedure WriteCodeBase; virtual;
    procedure WriteAlignment; virtual;

  end;

  TESPFlashControlRenderer = class(TESPPluginControlRenderer)
  private
    function GetFlashControl : TESPFlashControl;
    property WebPlugin : TESPFlashControl
      read GetFlashControl;

  protected
    procedure WritePluginBeginTag; override;
    procedure WritePluginAttributes; override;
    procedure WritePluginEndTag; override;
    procedure WriteEmbedTag; virtual;
    procedure WriteClassid; virtual;
    procedure WriteCodeBase; virtual;
    procedure WriteSrc; virtual;

  public
    procedure WriteHTML; override;  

  end;

implementation

uses
  ActiveX;

var
 clsid : TGUID;

{ TecWebParameterItem }

function TESPParameterItem.GetParameterList: TESPPluginControl;
begin
  Result := TESPParameters(Collection).FParameterList
end;

{ TESPParameters }

function TESPParameters.Add: TESPParameterItem;
begin
  Result := TESPParameterItem(inherited Add);
end;

constructor TESPParameters.Create(AComponent: TESPPluginControl);
begin
  inherited Create(TESPParameterItem);
  FParameterList := AComponent;
end;

function TESPParameters.GetParameter(Index: integer): TESPParameterItem;
begin
  Result := TESPParameterItem(inherited Items[Index]);
end;

procedure TESPParameters.SetParameter(Index: integer;
  Value: TESPParameterItem);
begin
  Parameters[Index].Assign(Value);
end;

{ TESPHTMLTagApplet }

class function TESPHTMLTagApplet.Name: string;
begin
  Result := 'Applet';
end;

{ TESPPluginControl }

constructor TESPPluginControl.Create(AOwner: TComponent);
const
  HEIGHT_WIDTH = 100; SPACE = 0;
begin
  inherited Create(AOwner);
  FParameters := TESPParameters.Create(Self);
  FAlignment := walCenter;
  Height := HEIGHT_WIDTH;
  Width := HEIGHT_WIDTH;
  HSpace := SPACE;
  VSPace := SPACE;
end;

destructor TESPPluginControl.Destroy;
begin
  FParameters.Free;
  inherited Destroy;
end;

procedure TESPPluginControl.RegisterRenderers;
begin
  WebRenderHelper.RegisterRenderer(TESPPluginControlRenderer);
end;

procedure TESPPluginControl.SetAlignment(Const Value: TESPAlignment);
begin
  FAlignment := Value;
end;

function TESPPluginControl.SetClassId : string;
begin
  CoCreateGUID(clsid);
  Result := Copy(GUIDToString(clsid), 2, 36);
end;

procedure TESPPluginControl.SetParameters(Value: TESPParameters);
begin
  FParameters.Assign(Value);
end;

{ TESPJavaApplet }

procedure TESPJavaApplet.RegisterRenderers;
begin
  WebRenderHelper.RegisterRenderer(TESPJavaAppletRenderer);
end;

{ TESPActiveXControl }

constructor TESPActiveXControl.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FClassId := SetClassId;
end;

function TESPActiveXControl.GetClassId : string;
begin
  Result := FClassId;
end;

procedure TESPActiveXControl.RegisterRenderers;
begin
  WebRenderHelper.RegisterRenderer(TESPActiveXControlRenderer);
end;

{ TESPFlashControl }

constructor TESPFlashControl.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);;
  FClassId := SetClassId;
end;

function TESPFlashControl.GetClassId: string;
begin
  Result := FClassId;
end;

procedure TESPFlashControl.RegisterRenderers;
begin
  WebRenderHelper.RegisterRenderer(TESPFlashControlRenderer);
end;

{ TESPPluginControlRenderer }

function TESPPluginControlRenderer.GetPluginControl: TESPPluginControl;
begin
  Result := Component as TESPPluginControl;
end;


procedure TESPPluginControlRenderer.WriteHTML;
begin
  WritePluginBeginTag;
  WriteId;
  WritePluginAttributes;
  WritePosition;
  WriteEvents;
  WriteHint;
  WriteHeight;
  WriteWidth;
  WriteHSpace;
  WriteVSpace;
  WriteZIndex;
  WriteParameters;
  WritePluginEndTag;
end;


procedure TESPPluginControlRenderer.WriteHeight;
begin
  HTMLTextBuilder.WriteAttribute(aHeight, IntToStr(WebControl.Height));
end;

procedure TESPPluginControlRenderer.WriteHSpace;
begin
  HTMLTextBuilder.WriteAttribute(aHSpace, IntToStr(WebPlugin.HSpace));
end;

procedure TESPPluginControlRenderer.WriteParameters;
const
  PARAM_FORMAT = '<param name="%s" value="%s">';
var
  i : integer;
begin
  for i := 0 to WebPlugin.Parameters.Count - 1 do
  begin
    HTMLTextBuilder.WriteText(Format(PARAM_FORMAT,
      [WebPlugin.Parameters[i].Name, WebPlugin.Parameters[i].Value]));
  end;
end;

procedure TESPPluginControlRenderer.WriteVSpace;
begin
  HTMLTextBuilder.WriteAttribute(aVSpace, IntToStr(WebPlugin.VSpace));
end;

procedure TESPPluginControlRenderer.WriteWidth;
begin
  HTMLTextBuilder.WriteAttribute(aWidth, IntToStr(WebControl.Width));
end;

{ TESPJavaAppletRenderer }

function TESPJavaAppletRenderer.GetJavaAppletControl: TESPJavaApplet;
begin
  Result := Component as TESPJavaApplet;
end;

procedure TESPJavaAppletRenderer.WriteAlignment;
begin
  case WebPlugin.Align of
    walLeft : HTMLTextBuilder.WriteUnknownAttribute('Align', 'Left');
    walCenter : HTMLTextBuilder.WriteUnknownAttribute('Align', 'Center');
    walRight : HTMLTextBuilder.WriteUnknownAttribute('Align', 'Right');
  end;
end;

procedure TESPJavaAppletRenderer.WriteArchive;
begin
  HTMLTextBuilder.WriteUnknownAttribute('Archive', WebPlugin.Archive);
end;

procedure TESPJavaAppletRenderer.WriteCode;
begin
  HTMLTextBuilder.WriteUnknownAttribute('Code', WebPlugin.Code);
end;

procedure TESPJavaAppletRenderer.WriteCodeBase;
begin
  HTMLTextBuilder.WriteUnknownAttribute('CodeBase', WebPlugin.CodeBase);
end;

procedure TESPJavaAppletRenderer.WritePluginAttributes;
begin
  WriteCode;
  WriteCodeBase;
  WriteArchive;
  WriteAlignment;
end;

procedure TESPJavaAppletRenderer.WritePluginBeginTag;
begin
  HTMLTextBuilder.WriteBeginTag(TESPHTMLTagApplet, true);
end;

procedure TESPJavaAppletRenderer.WritePluginEndTag;
begin
  HTMLTextBuilder.WriteEndTag(TESPHTMLTagApplet);
end;

{ TESPActiveXControlRenderer }

function TESPActiveXControlRenderer.GetActiveXControl: TESPActiveXControl;
begin
  Result := Component as TESPActiveXControl;
end;

procedure TESPActiveXControlRenderer.WriteAlignment;
begin
  case WebPlugin.Align of
    walLeft : HTMLTextBuilder.WriteUnknownAttribute('Align', 'Left');
    walCenter : HTMLTextBuilder.WriteUnknownAttribute('Align', 'Center');
    walRight : HTMLTextBuilder.WriteUnknownAttribute('Align', 'Right');
  end;
end;

procedure TESPActiveXControlRenderer.WriteClassId;
begin
  HTMLTextBuilder.WriteUnknownAttribute('ClassId','clsid:'+WebPlugin.ClassId);
end;

procedure TESPActiveXControlRenderer.WriteCodeBase;
begin
  HTMLTextBuilder.WriteUnknownAttribute('CodeBase', WebPlugin.CodeBase);
end;

procedure TESPActiveXControlRenderer.WritePluginAttributes;
begin
  WriteClassId;
  WriteCodeBase;
  WriteAlignment;
end;

procedure TESPActiveXControlRenderer.WritePluginBeginTag;
begin
  HTMLTextBuilder.WriteBeginTag(TcxHTMLTagObject, true);
end;

procedure TESPActiveXControlRenderer.WritePluginEndTag;
begin
  HTMLTextBuilder.WriteEndTag(TcxHTMLTagObject);
end;

{ TESPFlashControlRenderer }

function TESPFlashControlRenderer.GetFlashControl: TESPFlashControl;
begin
  Result := Component as TESPFlashControl;
end;

procedure TESPFlashControlRenderer.WriteClassid;
begin
  HTMLTextBuilder.WriteUnknownAttribute('ClassId', 'clsid:'+WebPlugin.ClassId);
end;

procedure TESPFlashControlRenderer.WriteCodeBase;
begin
  HTMLTextBuilder.WriteUnknownAttribute('CodeBase', WebPlugin.CodeBase);
end;

procedure TESPFlashControlRenderer.WriteEmbedTag;
const
  PLUGIN_PAGE = 'http://www.macromedia.com/go/getflashplayer';
  PLUGIN_TYPE = 'application/x-Flash-flash';
begin
  HTMLTextBuilder.WriteBeginTag(TcxHTMLTagEmbed);
  WriteSrc;
  HTMLTextBuilder.WriteUnknownAttribute('PluginsPage', PLUGIN_PAGE);
  HTMLTextBuilder.WriteUnknownAttribute('Type', PLUGIN_TYPE);
  WriteHeight;
  WriteWidth;  
  HTMLTextBuilder.WriteEndTag(TcxHTMLTagEmbed);
end;

procedure TESPFlashControlRenderer.WriteHTML;
begin
  WritePluginBeginTag;
  WriteId;
  WritePluginAttributes;
  WritePosition;
  WriteEvents;
  WriteHint;
  WriteHSpace;
  WriteVSpace;
  WriteZIndex;
  WriteParameters;
  WriteEmbedTag;
  WritePluginEndTag;
end;

procedure TESPFlashControlRenderer.WritePluginAttributes;
begin
  WriteClassId;
  WriteCodeBase;
end;

procedure TESPFlashControlRenderer.WritePluginBeginTag;
begin
  HTMLTextBuilder.WriteBeginTag(TcxHTMLTagObject, true);
end;

procedure TESPFlashControlRenderer.WritePluginEndTag;
begin
  HTMLTextBuilder.WriteEndTag(TcxHTMLTagObject);
end;

procedure TESPFlashControlRenderer.WriteSrc;
begin
  HTMLTextBuilder.WriteAttribute(aSrc, WebPlugin.Src);
end;


end.
