unit uESPWebFileUpload;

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
  SysUtils, Classes,
  {$IFDEF VCL}
  Graphics,
  {$ENDIF}
  Windows, cxWebClasses, cxWebStdCtrls,
  cxWebIntf;

type

  TESPWebFileUpload = class(TcxWebFormControl)
  private
    fLabelCaption: string;
    fSuccessfullPage: string;
    fErrorPage: string;
    fUploadDIR: string;
    fInputWidth: Integer;
    FAutoSize: Boolean;
  protected
    function RunTime: Boolean;
    procedure SetAutoSize(Value: Boolean);
    function GetUploadDir: string;
    procedure RegisterRenderers; override;
    procedure UpdateDesignerContext; override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
  published
    property AutoSize: Boolean read FAutoSize write SetAutoSize default True;
    property LabelCaption: string read fLabelCaption write fLabelCaption;
    property SuccessfullPage: string read fSuccessfullPage write fSuccessfullPage;
    property ErrorPage: string read fErrorPage write fErrorPage;
    property UploadDIR: string read GetUploadDIR write fUploadDIR;
    property FileInputWidth: Integer read fInputWidth write fInputWidth;
  end;

  TcxCustomWebFileUploadRenderer = class(TcxWebFormControlRenderer)
  private
    function GetWebFileUpload: TESPWebFileUpload;
  protected
    function FileUploader: TESPWebFileUpload;
  public
    procedure WriteHTML; override;
    procedure WriteOutOfFormHTML; override;
    property WebFileUpload: TESPWebFileUpload read GetWebFileUpload;
  published

  end;

implementation

uses
  cxWebRender, WebCntxt;

{ TcxCustomWebFileUploadRenderer }

function TcxCustomWebFileUploadRenderer.FileUploader: TESPWebFileUpload;
begin
  Result := Component as TESPWebFileUpload;
end;

function TcxCustomWebFileUploadRenderer.GetWebFileUpload: TESPWebFileUpload;
begin
  Result := Component as TESPWebFileUpload;
end;

procedure TcxCustomWebFileUploadRenderer.WriteOutOfFormHTML;
begin

  if WebFileUpload.RunTime then begin

    HTMLTextBuilder.WriteBeginTag(TcxHTMLTagDiv);

    WriteID;
    WriteEvents;
    WriteHint;
    WriteAttributes;
    WriteZIndex;
    WriteSize;
    WritePosition;

    if not WebFileUpload.AutoSize then
    HTMLTextBuilder.WriteStyleAttribute(saOverflow, 'hidden');

    HTMLTextBuilder.WriteStyleAttribute(saposition, 'absolute');
    HTMLTextBuilder.WriteStyleAttribute(saLeft, IntToStr(WebFileUpload.Left));
    HTMLTextBuilder.WriteStyleAttribute(saTop, IntToStr(WebFileUpload.Top));
    HTMLTextBuilder.WriteStyleAttribute(saWidth, IntToStr(WebFileUpload.Width));
    HTMLTextBuilder.WriteStyleAttribute(saHeight, IntToStr(WebFileUpload.Height));
    HTMLTextBuilder.WriteStyleAttribute(saZIndex, IntToStr(WebFileUpload.ZIndex));

    HTMLTextBuilder.WriteBeginTag(TcxHTMLTagForm);
    HTMLTextBuilder.WriteAttribute(aName, 'ESPUploadForm');
    HTMLTextBuilder.WriteAttribute(aMethod, 'POST');
    HTMLTextBuilder.WriteAttribute(aEnctype, 'multipart/form-data');

    HTMLTextBuilder.WriteSingleTag(TcxHTMLTagInput);
    HTMLTextBuilder.WriteAttribute(aType, 'hidden');
    HTMLTextBuilder.WriteAttribute(aName, 'LocalDir');

    HTMLTextBuilder.WriteAttribute(aValue, 'ESPUPDIR' + WebFileUpload.fUploadDIR +
      '/ESPUPDIR');

    if WebFileUpload.SuccessfullPage <> '' then begin
      HTMLTextBuilder.WriteSingleTag(TcxHTMLTagInput);
      HTMLTextBuilder.WriteAttribute(aType, 'hidden');
      HTMLTextBuilder.WriteAttribute(aName, 'RSPage');
      HTMLTextBuilder.WriteAttribute(aValue, 'SPAGE' + WebFileUpload.SuccessfullPage +
        '/SPAGE');
    end;

    if WebFileUpload.ErrorPage <> '' then begin
      HTMLTextBuilder.WriteSingleTag(TcxHTMLTagInput);
      HTMLTextBuilder.WriteAttribute(aType, 'hidden');
      HTMLTextBuilder.WriteAttribute(aName, 'REPage');
      HTMLTextBuilder.WriteAttribute(aValue, 'EPAGE' + WebFileUpload.ErrorPage + '/EPAGE');
    end;

    HTMLTextBuilder.WriteSingleTag(TcxHTMLTagInput);
    HTMLTextBuilder.WriteAttribute(aType, 'hidden');
    HTMLTextBuilder.WriteAttribute(aName, 'DirAction');
    HTMLTextBuilder.WriteAttribute(aValue, 'Upload');

    HTMLTextBuilder.WriteBeginTag(TcxHTMLTagTable);
    HTMLTextBuilder.WriteBeginTag(TcxHTMLTagTr);

    if WebFileUpload.fLabelCaption <> '' then begin
      HTMLTextBuilder.WriteBeginTag(TcxHTMLTagTd, True, True);
      HTMLTextBuilder.WriteAttribute(aWidth, '10%');
      WriteID;
      WriteDefaultStyle;
      WriteEvents;
      WriteHint;
      WriteAttributes;
      WriteZIndex;
      WriteSize;
      WriteStyleAttributes;
      HTMLTextBuilder.WriteText(WebFileUpload.fLabelCaption, True, False);
      HTMLTextBuilder.WriteEndTag(TcxHTMLTagTd, True, True);
    end;

    HTMLTextBuilder.WriteBeginTag(TcxHTMLTagTd, True, True);
    HTMLTextBuilder.WriteAttribute(aWidth, '29%');
    HTMLTextBuilder.WriteSingleTag(TcxHTMLTagInput);
    HTMLTextBuilder.WriteAttribute(aName, 'file1');
    HTMLTextBuilder.WriteAttribute(aType, 'file');
    if WebFileUpload.fInputWidth = 0 then
      HTMLTextBuilder.WriteAttribute(aSize, '40')
    else
      HTMLTextBuilder.WriteAttribute(aSize, IntToStr(WebFileUpload.fInputWidth));
    WriteEnabled;
    WriteDefaultStyle;
    WriteAttributes;
    WriteZIndex;
    WriteStyleAttributes;
    WriteEnabled;
    HTMLTextBuilder.WriteEndTag(TcxHTMLTagTd, True, True);

    HTMLTextBuilder.WriteBeginTag(TcxHTMLTagTd, True, True);
    HTMLTextBuilder.WriteAttribute(aWidth, '61%');
    HTMLTextBuilder.WriteSingleTag(TcxHTMLTagInput);
    HTMLTextBuilder.WriteAttribute(aType, 'submit');
    HTMLTextBuilder.WriteAttribute(aName, 'Upload');
    HTMLTextBuilder.WriteAttribute(aValue, 'Upload');
    WriteEnabled;
    WriteDefaultStyle;
    WriteAttributes;
    WriteZIndex;
    WriteStyleAttributes;

    if not WebFileUpload.AutoSize then
    HTMLTextBuilder.WriteStyleAttribute(saOverflow, 'hidden');

    HTMLTextBuilder.WriteEndTag(TcxHTMLTagTd, True, True);
    HTMLTextBuilder.WriteEndTag(TcxHTMLTagTr);
    HTMLTextBuilder.WriteEndTag(TcxHTMLTagTable);
    HTMLTextBuilder.WriteEndTag(TcxHTMLTagForm);
    HTMLTextBuilder.WriteEndTag(TcxHTMLTagDiv);

  end;

end;

procedure TcxCustomWebFileUploadRenderer.WriteHTML;
begin

  if not WebFileUpload.RunTime then begin

    HTMLTextBuilder.WriteBeginTag(TcxHTMLTagDiv);

    WriteID;
    WriteEvents;
    WriteHint;
    WriteAttributes;
    WriteZIndex;
    WriteSize;
    WritePosition;
    if not WebFileUpload.AutoSize then
    HTMLTextBuilder.WriteStyleAttribute(saOverflow, 'hidden');

    HTMLTextBuilder.WriteStyleAttribute(saLeft, IntToStr(WebFileUpload.Left));
    HTMLTextBuilder.WriteStyleAttribute(saTop, IntToStr(WebFileUpload.Top));
    HTMLTextBuilder.WriteStyleAttribute(saWidth, IntToStr(WebFileUpload.Width));
    HTMLTextBuilder.WriteStyleAttribute(saHeight, IntToStr(WebFileUpload.Height));
    HTMLTextBuilder.WriteStyleAttribute(saZIndex, IntToStr(WebFileUpload.ZIndex));

    HTMLTextBuilder.WriteBeginTag(TcxHTMLTagForm);
    HTMLTextBuilder.WriteAttribute(aName, 'ESPUploadForm');
    HTMLTextBuilder.WriteAttribute(aMethod, 'POST');
    HTMLTextBuilder.WriteAttribute(aEnctype, 'multipart/form-data');

    HTMLTextBuilder.WriteSingleTag(TcxHTMLTagInput);
    HTMLTextBuilder.WriteAttribute(aType, 'hidden');
    HTMLTextBuilder.WriteAttribute(aName, 'LocalDir');

    HTMLTextBuilder.WriteAttribute(aValue, 'ESPUPDIR' + WebFileUpload.fUploadDIR +
      '/ESPUPDIR');

    if WebFileUpload.SuccessfullPage <> '' then begin
      HTMLTextBuilder.WriteSingleTag(TcxHTMLTagInput);
      HTMLTextBuilder.WriteAttribute(aType, 'hidden');
      HTMLTextBuilder.WriteAttribute(aName, 'RSPage');
      HTMLTextBuilder.WriteAttribute(aValue, 'SPAGE' + WebFileUpload.SuccessfullPage +
        '/SPAGE');
    end;

    if WebFileUpload.ErrorPage <> '' then begin
      HTMLTextBuilder.WriteSingleTag(TcxHTMLTagInput);
      HTMLTextBuilder.WriteAttribute(aType, 'hidden');
      HTMLTextBuilder.WriteAttribute(aName, 'REPage');
      HTMLTextBuilder.WriteAttribute(aValue, 'EPAGE' + WebFileUpload.ErrorPage + '/EPAGE');
    end;

    HTMLTextBuilder.WriteSingleTag(TcxHTMLTagInput);
    HTMLTextBuilder.WriteAttribute(aType, 'hidden');
    HTMLTextBuilder.WriteAttribute(aName, 'DirAction');
    HTMLTextBuilder.WriteAttribute(aValue, 'Upload');

    HTMLTextBuilder.WriteBeginTag(TcxHTMLTagTable);
    HTMLTextBuilder.WriteBeginTag(TcxHTMLTagTr);

    if WebFileUpload.fLabelCaption <> '' then begin
      HTMLTextBuilder.WriteBeginTag(TcxHTMLTagTd, True, True);
      HTMLTextBuilder.WriteAttribute(aWidth, '10%');
      WriteID;
      WriteDefaultStyle;
      WriteEvents;
      WriteHint;
      WriteAttributes;
      WriteZIndex;
      WriteSize;
      WriteStyleAttributes;
      HTMLTextBuilder.WriteText(WebFileUpload.fLabelCaption, True, False);
      HTMLTextBuilder.WriteEndTag(TcxHTMLTagTd, True, True);
    end;

    HTMLTextBuilder.WriteBeginTag(TcxHTMLTagTd, True, True);
    HTMLTextBuilder.WriteAttribute(aWidth, '29%');
    HTMLTextBuilder.WriteSingleTag(TcxHTMLTagInput);
    HTMLTextBuilder.WriteAttribute(aName, 'file1');
    HTMLTextBuilder.WriteAttribute(aType, 'file');
    if WebFileUpload.fInputWidth = 0 then
      HTMLTextBuilder.WriteAttribute(aSize, '40')
    else
      HTMLTextBuilder.WriteAttribute(aSize, IntToStr(WebFileUpload.fInputWidth));
    WriteEnabled;
    WriteDefaultStyle;
    WriteAttributes;
    WriteZIndex;
    WriteStyleAttributes;
    HTMLTextBuilder.WriteEndTag(TcxHTMLTagTd, True, True);

    HTMLTextBuilder.WriteBeginTag(TcxHTMLTagTd, True, True);
    HTMLTextBuilder.WriteAttribute(aWidth, '61%');
    HTMLTextBuilder.WriteSingleTag(TcxHTMLTagInput);
    HTMLTextBuilder.WriteAttribute(aType, 'submit');
    HTMLTextBuilder.WriteAttribute(aName, 'Upload');
    HTMLTextBuilder.WriteAttribute(aValue, 'Upload');
    WriteEnabled;
    WriteDefaultStyle;
    WriteAttributes;
    WriteZIndex;
    WriteStyleAttributes;

    if not WebFileUpload.AutoSize then
    HTMLTextBuilder.WriteStyleAttribute(saOverflow, 'hidden');

    HTMLTextBuilder.WriteEndTag(TcxHTMLTagTd, True, True);
    HTMLTextBuilder.WriteEndTag(TcxHTMLTagTr);
    HTMLTextBuilder.WriteEndTag(TcxHTMLTagTable);
    HTMLTextBuilder.WriteEndTag(TcxHTMLTagForm);
    HTMLTextBuilder.WriteEndTag(TcxHTMLTagDiv);

  end;

end;

{Uploader}

constructor TESPWebFileUpload.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FAutoSize := True;
  Width := 460;
  Height := 30;
end;

destructor TESPWebFileUpload.Destroy;
begin
  inherited;
end;

procedure TESPWebFileUpload.SetAutoSize(Value: Boolean);
begin
  if FAutoSize <> Value then begin
    FAutoSize := Value;
    AdjustBounds;
    UpdateDesignerContext;
  end;
end;

procedure TESPWebFileUpload.UpdateDesignerContext;
begin
  if AutoSize then
  begin
    Height := 30;
    Width := 460;
  end;
  inherited UpdateDesignerContext;
end;

function TESPWebFileUpload.RunTime: Boolean;
{ Returns true if it's run-time when called. }
begin
  RunTime := not (csDesigning in ComponentState);
end;

procedure TESPWebFileUpload.RegisterRenderers;
begin
  WebRenderHelper.RegisterRenderer(TcxCustomWebFileUploadRenderer);
end;

function TESPWebFileUpload.GetUploadDir: string;
begin
  result := FUploadDir;
end;

end.

