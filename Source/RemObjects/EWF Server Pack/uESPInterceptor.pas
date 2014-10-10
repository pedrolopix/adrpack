unit uESPInterceptor;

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

uses Classes, HTTPApp, cxWebAppSrv, cxWebModule,
  Windows,
  SysUtils,
  Messages,
  Menus,
  Graphics,
  Controls,
  Forms,
  Dialogs,
  uESPDirMapper,
  uESPVirtualDirMapper;

type { TESPInterceptor }
  TESPInterceptor = class(TComponent)
  private
    FDirectoryMapper: TESPDirMapper;
    FVDirectoryMapper: TESPVirtualDirMapper;
    fUserBeforeDispatch: THTTPMethodEvent;
    fUserGetFileStream: TcxWebGetFileStreamEvent;
    fAlreadySet,
      fEnabled: boolean;

    function GetWebHodeDataModule: TcxWebHomeDataModule;
    procedure SetEnabled(const Value: boolean);

    procedure SetDirectoryMapper(newValue: TESPDirMapper);
    procedure SetVDirectoryMapper(newValue: TESPVirtualDirMapper);
  protected
    // Internals
    procedure DoGetFileStream(aSender: TObject;
      const aFileName: string;
      var aStream: TStream;
      var aOwned: Boolean);

    procedure DoBeforeDispatch(aSender: TObject;
      aRequest: TWebRequest;
      aResponse: TWebResponse;
      var Handled: Boolean);

    // For descendats to override (!!! THEY MUST BE OVERRIDDEN !!!)
    procedure InternalGetFileStream(aSender: TObject;
      const aFileName: string;
      var aStream: TStream;
      var aOwned: Boolean); virtual; abstract;

    procedure InternalBeforeDispatch(aSender: TObject;
      aRequest: TWebRequest;
      aResponse: TWebResponse;
      var Handled: Boolean); virtual; abstract;

    property WebHomeDataModule: TcxWebHomeDataModule read GetWebHodeDataModule;

    procedure Notification(AComponent: TComponent; Operation: TOperation); override;
  public
    constructor Create(aOwner: TComponent); override;
    destructor Destroy; override;

  published
    property Enabled: boolean read fEnabled write SetEnabled;
    property DirectoryMapper: TESPDirMapper read FDirectoryMapper
      write SetDirectoryMapper;
    property VDirectoryMapper: TESPVirtualDirMapper read FVDirectoryMapper
      write SetVDirectoryMapper;
  end;

function ExtToContentType(const Extension: string): string;

implementation

uses uESPConsts, WebCntxt;

{type MIMEType = record
       ContentType,
       Extentsion : string;
     end;

const MIMETypes : array[0..100] of TMIMEType = (
        application/octet-stream           bin,class,dms,exe,sea
        application/pdf                    pdf
        application/postscript             ai,eps,ps
        application/rtf                    rtf
        application/x-cdlink               vcd
        application/x-excel                xls
        application/x-gtar                 gtar
        application/x-gzip                 gz
        application/x-httpd-cgi            cgi
        application/x-javascript           js,ls,mocha
        application/x-lzh                  lha,lzh
        application/x-pointplus            css
        application/x-shockwave-flash      swf
        application/x-tar                  tar,tgz
        application/zip                    zip
        audio/midi                         kar,mid,midi
        audio/mpeg                         mp2,mp3,mpga
        audio/x-pn-realaudio               ra,ram,rm
        audio/x-pn-realaudio-plugin        rpm
        audio/x-wav                        wav
        image/gif                          gif
        image/jpeg                         jpe,jpeg,jpg
        image/png                          png
        image/tiff                         tif,tiff
        image/bitmap                       bmp
        text/html                          htm,html
        text/plain                         txt
        video/mpeg                         mpe,mpeg,mpg
        video/quicktime                    mov,qt
        video/vnd.vivo                     viv,vivo
        video/x-msvideo                    avi
        x-world/x-vrml                     vrml,wrl}

function ExtToContentType(const Extension: string): string;
var
  sExt: string;
begin
  sExt := UpperCase(Extension);

  // This might need to be extended in the future
  if (sExt = '.JS') then
    result := 'application/x-javascript'
  else if (sExt = '.GIF') then
    result := 'image/gif'
  else if ((sExt = '.JPG') or ((sExt = '.JPEG'))) then
    result := 'image/jpeg'
  else if (sExt = '.PNG') then
    result := 'image/png'
  else if (sExt = '.ICO') then
    result := 'image/x-icon'
  else
    result := 'application/octet-stream';
end;

{ TESPInterceptor }

constructor TESPInterceptor.Create(aOwner: TComponent);
var
  i: integer;
begin
  inherited;

  fEnabled := TRUE;
  fAlreadySet := FALSE;

  if not (aOwner is TcxWebHomeDataModule) then raise Exception.Create(ClassName + ' can only be owned by a TcxWebHomeDataModule');

  for i := 0 to (Owner.ComponentCount - 1) do
    if (Owner.Components[i] is TESPInterceptor) and (Owner.Components[i] <> Self) then
      raise ESPInterceptorAlreadyPresent.Create('You can only have one ' + ClassName +
        ' at a time');
end;

destructor TESPInterceptor.Destroy;
begin
  inherited;
end;

procedure TESPInterceptor.Notification(AComponent: TComponent; Operation: TOperation);
begin
  inherited Notification(AComponent, Operation);
  if Operation = opRemove then begin
    if AComponent = FDirectoryMapper then
      FDirectoryMapper := nil;

    if AComponent = FVDirectoryMapper then
      FVDirectoryMapper := nil;
  end;
end; { Notification }

procedure TESPInterceptor.DoBeforeDispatch(aSender: TObject;
  aRequest: TWebRequest; aResponse: TWebResponse; var Handled: Boolean);
begin
  if Assigned(fUserBeforeDispatch) then fUserBeforeDispatch(aSender, aRequest, aResponse, Handled);

  if not Handled then InternalBeforeDispatch(aSender, aRequest, aResponse, Handled);
end;

procedure TESPInterceptor.DoGetFileStream(aSender: TObject;
  const aFileName: string; var aStream: TStream; var aOwned: Boolean);
begin
  if Assigned(fUserGetFileStream) then fUserGetFileStream(aSender, aFileName, aStream, aOwned);

  if (aStream = nil) then InternalGetFileStream(aSender, aFileName, aStream, aOwned);
end;

function TESPInterceptor.GetWebHodeDataModule: TcxWebHomeDataModule;
begin
  result := TcxWebHomeDataModule(Owner);
end;

procedure TESPInterceptor.SetEnabled(const Value: boolean);
//var whdm : TcxWebHomeDataModule;
begin
  fEnabled := Value;

  if not (csDesigning in ComponentState) then begin
    if Value then begin
      // Hooks the new event handlers
      if Assigned(WebHomeDataModule.OnBeforeDispatch) then fUserBeforeDispatch := WebHomeDataModule.OnBeforeDispatch;

      WebHomeDataModule.OnBeforeDispatch := DoBeforeDispatch;

      if Assigned(WebHomeDataModule.OnGetFileStream) then
        fUserGetFileStream := WebHomeDataModule.OnGetFileStream;

      WebHomeDataModule.OnGetFileStream := DoGetFileStream;
    end

    else begin
      // Restores event handlers
      WebHomeDataModule.OnBeforeDispatch := fUserBeforeDispatch;
      WebHomeDataModule.OnGetFileStream := fUserGetFileStream;
    end;
  end;
end;

procedure TESPInterceptor.SetDirectoryMapper(newValue: TESPDirMapper);
begin
  if FDirectoryMapper <> newValue then begin
    FDirectoryMapper := newValue;
    if newValue <> nil then
      newValue.FreeNotification(Self);
  end;
end; { SetDirectoryBrower }

procedure TESPInterceptor.SetVDirectoryMapper(newValue: TESPVirtualDirMapper);
begin
  if FVDirectoryMapper <> newValue then begin
    FVDirectoryMapper := newValue;
    if newValue <> nil then
      newValue.FreeNotification(Self);
  end;
end;

end.

