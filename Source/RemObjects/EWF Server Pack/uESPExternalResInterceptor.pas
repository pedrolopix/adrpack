unit uESPExternalResInterceptor;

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

uses Classes, HTTPApp, uESPInterceptor;

const
  cImagePath = 'Images';
  cJSPath = 'JS';
  cxWebJSScriptVirtualDir = '/ExpressWeb%20Framework/js/';
  cxWebImageVirtualDir = '/ExpressWeb%20Framework/Images/';

type
  { TESPExternalResInterceptor }
  TESPExternalResInterceptor = class(TESPInterceptor)
  private
    fModuleTime: TDateTime;
    FImagePath: string;
    FJSPath: string;
    FHTMLPath: string;
    function GetModuleFileName: string;
  protected
    procedure InternalGetFileStream(aSender: TObject;
      const aFileName: string;
      var aStream: TStream;
      var aOwned: Boolean); override;

    procedure InternalBeforeDispatch(aSender: TObject;
      aRequest: TWebRequest;
      aResponse: TWebResponse;
      var Handled: Boolean); override;

    function GetImagePath: string; virtual;
    procedure SetImagePath(newValue: string); virtual;
    function GetJSPath: string; virtual;
    procedure SetJSPath(newValue: string); virtual;
    function GetHTMLPath: string; virtual;
    procedure SetHTMLPath(newValue: string); virtual;
    function GetValueFromHeader(Header: string; StartToken: string): string;

    //***********************************************
    function ReadMultipartRequest(const Boundary: string;
      ARequest: string; var AHeader: TStrings; var Data: string): string;

  public
    constructor Create(aOwner: TComponent); override;
  published
    property ImagePath: string read GetImagePath write SetImagePath; { Published }
    property JSPath: string read GetJSPath write SetJSPath; { Published }
    property HTMLPath: string read GetHTMLPath write SetHTMLPath; { Published }
  end;

implementation

uses Windows, SysUtils, uESPRes, cxWebPathConst,
  uESPConsts, StrUtils, cxWebModule, IdGlobal;

{ TESPExternalResInterceptor }

function TESPExternalResInterceptor.GetValueFromHeader(Header: string; StartToken: string):
  string;
var
  vHeader, EndToken: string;
  position1, position2: integer;
begin
  vHeader := Header;
  EndToken := '/' + StartToken;
  position1 := Pos(StartToken, vHeader);
  position2 := Pos(EndToken, vHeader);
  Result := Copy(vheader, position1 + (Length(StartToken)), position2 - (position1 +
    length(EndToken) - 1));
end;

function TESPExternalResInterceptor.ReadMultipartRequest(const Boundary: string;
  ARequest: string; var AHeader: TStrings; var Data: string): string;
var
  Req, RHead: string;
  i: Integer;
begin
  Result := '';
  AHeader.Clear;
  Data := '';
  if (Pos(Boundary, ARequest) < Pos(Boundary + '--', ARequest))
    and (Pos(Boundary, ARequest) = 1) then begin
    Delete(ARequest, 1, Length(Boundary) + 2);
    Req := Copy(ARequest, 1, Pos(Boundary, ARequest) - 3);
    Delete(ARequest, 1, Length(Req) + 2);
    RHead := Copy(Req, 1, Pos(#13#10#13#10, Req) - 1);
    Delete(Req, 1, Length(RHead) + 4);
    AHeader.Text := RHead;
    for i := 0 to AHeader.Count - 1 do
      if Pos(':', AHeader.Strings[i]) > 0 then
        AHeader.Strings[i] := Trim(Copy(AHeader.Strings[i], 1,
          Pos(':', AHeader.Strings[i]) - 1)) + '=' + Trim(Copy(AHeader.Strings[i],
          Pos(':', AHeader.Strings[i]) + 1, Length(AHeader.Strings[i]) -
          Pos(':', AHeader.Strings[i])));
    Data := Req;
    Result := ARequest;
  end
end;

constructor TESPExternalResInterceptor.Create(aOwner: TComponent);
begin
  inherited;

  fModuleTime := Now;
  // This is to cheat the Last-Modified time stamp for internal resources

  FImagePath := cImagePath;
  FJSPath := cJSPath;
end;

function TESPExternalResInterceptor.GetModuleFileName: string;
var
  Buffer: array[0..MAX_PATH] of Char;
begin
  SetString(Result, Buffer, Windows.GetModuleFileName(HInstance,
    Buffer, SizeOf(Buffer)));
end;

procedure TESPExternalResInterceptor.InternalBeforeDispatch(aSender: TObject;
  aRequest: TWebRequest; aResponse: TWebResponse; var Handled: Boolean);
const
  maxReadBlockSize = 8192;
var
  sRemoteDir: string;
  sLocalDir: string;
  AllowDownload: boolean;
  ReadSubDirs: boolean;
  sRootDir: string;
  iImagePath: string;
  iJSPath: string;
  iHTMLPath: string;
  sExt: string;
  sFile: string;
  aStream: TStream;
  //*****************************
  WebMod :  TcxCustomWebHomeDataModule;
  Boundary, BufferStr, AllContent: string;
  Header: TStrings;
  ByteToRead, ReadedBytes, RSize: Integer;
  Buffer: PChar;
  uploadPath, SRedirect, ERedirect: string;
  Data: string;
  HList: TStrings;
  OutStream: TFileStream;

begin
  aStream := nil;
  iImagePath :=
    IncludeTrailingPathDelimiter(IncludeTrailingPathDelimiter(ExtractFilePath(GetModuleFileName))
    + FImagePath);
  iJSPath :=
    IncludeTrailingPathDelimiter(IncludeTrailingPathDelimiter(ExtractFilePath(GetModuleFileName))
    + FJSPath);
  iHTMLPath :=
    IncludeTrailingPathDelimiter(IncludeTrailingPathDelimiter(ExtractFilePath(GetModuleFileName))
    + FHTMLPath);

  sExt := Uppercase(ExtractFileExt(aRequest.PathInfo));

  aResponse.LastModified := fModuleTime;
  sFile := aRequest.PathInfo;

  while (Pos('/', sFile) > 0) do
    System.Delete(sFile, 1, Pos('/', sFile));

  {Uploader Starts Here}

  if (Pos('multipart/form-data', LowerCase(aRequest.ContentType)) > 0) and
    (Pos('boundary', LowerCase(aRequest.ContentType)) > 0) then begin
    HANDLED := True;

    UploadPath := GetValueFromHeader(aRequest.Content, 'ESPUPDIR') + '\';
    SRedirect := GetValueFromHeader(aRequest.Content, 'SPAGE');
    ERedirect := GetValueFromHeader(aRequest.Content, 'EPAGE');
    //UploadPath := 'C:\';

    Header := TStringList.Create;
    try
      ExtractHeaderFields([';'], [' '], PChar(aRequest.ContentType), Header, False, False);
      Boundary := Header.Values['boundary'];
    finally
      Header.Free;
    end;

    AllContent := aRequest.Content;
    ByteToRead := aRequest.ContentLength - Length(AllContent);
    try
      while ByteToRead > 0 do begin
        RSize := MaxReadBlockSize;
        if RSize > ByteToRead then
          RSize := ByteToRead;
        GetMem(Buffer, RSize);
        try
          ReadedBytes := aRequest.ReadClient(Buffer^, RSize);
          SetString(BufferStr, Buffer, ReadedBytes);
          AllContent := AllContent + BufferStr;
        finally
          FreeMem(Buffer, RSize);
        end;
        ByteToRead := aRequest.ContentLength - Length(AllContent);
      end;

      {aResponse.Content := aResponse.Content + Format('ContentType = %s<br>' +
        'ContentLength = %d<br>Readed Bytes = %d<br>Boundary = %s<hr>',
        [aRequest.ContentType, aRequest.ContentLength, Length(AllContent),
        boundary]); }

    except
      on E: Exception do
        aResponse.Content := aResponse.Content + '<p>' + E.Message;
    end;
    aResponse.Content := aResponse.Content +
      '<div id="UploadLayer" style="position:absolute; left:51px; top:29px; width:457px; height:71px; z-index:1" align="middle">' +
      '<table width="100%" border="0" height="67">' +
      '<tr>' +
      '<td height="27"> Upload Finished</td>' +
      '</tr>' +
      '<tr>' +
      '<td>';

    if aRequest.ContentLength = Length(AllContent) then
      while Length(AllContent) > Length('--' + Boundary + '--' + #13#10) do begin
        Header := TStringList.Create;
        HList := TStringList.Create;
        try
          AllContent := ReadMultipartRequest('--' + Boundary, AllContent,
            Header, Data);
          ExtractHeaderFields([';'], [' '],
            PChar(Header.Values['Content-Disposition']), HList, False, True);
          if (Header.Values['Content-Type'] <> '') and (Data <> '') then begin
            OutStream := TFileStream.Create(UploadPath +
              ExtractFileName(HList.Values['filename']), fmCreate);
            try
              try
                OutStream.WriteBuffer(Pointer(Data)^, Length(Data));
                aResponse.Content := aResponse.Content +
                  Format('<p>File <b>%s</b> successfully saved.</td></tr>',
                  [ExtractFileName(HList.Values['filename'])]);
              except
                aResponse.Content := aResponse.Content +
                  Format('<p>The file <b>%s</b> </b>could not</b> be saved.</td></tr>',
                  [UploadPath +
                  ExtractFileName(HList.Values['filename'])]);
              end;
            finally
              OutStream.Free;
            end
          end
          else
            aResponse.Content := aResponse.Content + '</table></div>';
        finally
          Header.Free;
          HList.Free;
        end;
      end;
    Handled := False;
      if (SRedirect <> '') and (Pos('could not', aResponse.Content) = 0) then
    begin
      aResponse.Content := '';
      WebMod := cxWebModule.TcxCustomWebHomeDataModule(Self.Owner);
      WebMod.RedirectToPage(SRedirect, '');
    end
  else if ERedirect <> '' then
    begin
      aResponse.Content := '';
      WebMod := cxWebModule.TcxCustomWebHomeDataModule(Self.Owner);
      WebMod.RedirectToPage(ERedirect, '')
   end;

    Exit;
  end;
  //else
  //aResponse.Content := 'Sorry, that is not a valid content.';

   // end;
//******************************************************************************

  if (Length(sExt) > 1) then {//a file!?} begin

    sRemoteDir := Copy(aRequest.PathInfo, 1,
      (Length(aRequest.PathInfo) - Length(sFile)));
    if assigned(VDirectoryMapper) then
      sLocalDir := VDirectoryMapper.RemoteDirToLocalDir(sRemoteDir);

    if sLocalDir <> '' then
      sFile := sLocalDir + sFile
    else
      if (sExt = '.JS') then
        sFile := iJSPath + sFile
      else if ((sExt = '.HTM') or (sExt = '.HTML')) then
        sFile := iHTMLPath + sFile
      else
        sFile := iImagePath + sFile;

    aStream := TFileStream.Create(sFile, fmOpenRead or fmShareDenyWrite);
  end
  else begin //no extension and Param=File=... -> Download Request
    if assigned(DirectoryMapper) and (aRequest.QueryFields.Values['File'] <> '') then begin
      sRemoteDir := ExtractFilePath(aRequest.QueryFields.Values['File']);
      sFile := ExtractFileName(aRequest.QueryFields.Values['File']);

      if DirectoryMapper.DirIsMapped(sRemoteDir, sRootDir, ReadSubDirs, AllowDownload) then
        sLocalDir := DirectoryMapper.RemoteDirToLocalDir(sRemoteDir);
      if AllowDownload and (DirectoryExists(sLocalDir)) then begin
        aResponse.SetCustomHeader('Content-Disposition', 'filename=' + sFile);
        aResponse.ContentType := IdGlobal.GetMIMETypeFromFile(sFile);

        sFile := sLocalDir + sFile;
        //+ fmShareDenyWrite for Multiple Downloadings
        aStream := TFileStream.Create(sFile, fmOpenRead or fmShareDenyWrite);
      end;
    end
    else begin
      cxWebJSScriptPath := aRequest.ScriptName + cxWebJSScriptVirtualDir;
      cxWebImagePath := aRequest.ScriptName + cxWebImageVirtualDir;
      Handled := FALSE;
      Exit;
    end;
  end;

  aResponse.ContentStream := aStream;

  //Session.UpdateResponse(aResponse);
  aResponse.SendResponse;

  Handled := TRUE;
end;

procedure TESPExternalResInterceptor.InternalGetFileStream(aSender: TObject;
  const aFileName: string; var aStream: TStream; var aOwned: Boolean);
var
  sRemoteDir, sLocalDir: string;
  filename: string;
  aFilePath: string;
begin
  aStream := nil;

//  sRemoteDir := Copy(aFileName, 1,
//    (Length(aRequest.PathInfo) - Length(sFile)));
//  if assigned(VDirectoryMapper) then
//    sLocalDir := VDirectoryMapper.RemoteDirToLocalDir(sRemoteDir);
//
//  if sLocalDir <> '' then
//    filename := sLocalDir + aFileName
//  else
  begin
    aFilePath :=
      IncludeTrailingPathDelimiter(IncludeTrailingPathDelimiter(ExtractFilePath(GetModuleFileName))
      + FHTMLPath);

    filename := aFilePath + aFileName;
  end;

  aStream := TFileStream.Create(filename, fmOpenRead);
  aOwned := True;
end;

function TESPExternalResInterceptor.GetHTMLPath: string;
begin

  GetHTMLPath := FHTMLPath;
end;

function TESPExternalResInterceptor.GetImagePath: string;
begin

  GetImagePath := FImagePath;
end;

function TESPExternalResInterceptor.GetJSPath: string;
begin

  GetJSPath := FJSPath;
end;

procedure TESPExternalResInterceptor.SetHTMLPath(newValue: string);
begin
  if FHTMLPath <> newValue then begin
    FHTMLPath := newValue;

  end;
end;

procedure TESPExternalResInterceptor.SetImagePath(newValue: string);
begin
  if FImagePath <> newValue then begin
    FImagePath := newValue;

  end;
end;

procedure TESPExternalResInterceptor.SetJSPath(newValue: string);
begin
  if FJSPath <> newValue then begin
    FJSPath := newValue;

  end;
end;

end.

