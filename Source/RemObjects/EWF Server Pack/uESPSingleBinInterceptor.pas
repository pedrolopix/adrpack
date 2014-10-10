unit uESPSingleBinInterceptor;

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

type { TESPSingleBinInterceptor }
  TOnLoadResource=Procedure(Sender:TObject;Var FileName:String) of Object;


  TESPSingleBinInterceptor = class(TESPInterceptor)
  private
    fModuleTime: TDateTime;
    FOnLoadResource: TOnLoadResource;
    procedure SetOnLoadResource(const Value: TOnLoadResource);
    //function GetModuleFileName: string;
  protected
    procedure InternalGetFileStream(aSender: TObject;
      const aFileName: string;
      var aStream: TStream;
      var aOwned: Boolean); override;

    procedure InternalBeforeDispatch(aSender: TObject;
      aRequest: TWebRequest;
      aResponse: TWebResponse;
      var Handled: Boolean); override;
  public
    constructor Create(aOwner: TComponent); override;

     Published
       property OnLoadResource:TOnLoadResource read FOnLoadResource write SetOnLoadResource;
  end;

implementation

uses Windows, SysUtils, uESPRes, cxWebPathConst;

{ TESPSingleBinInterceptor }

constructor TESPSingleBinInterceptor.Create(aOwner: TComponent);
begin
  inherited;

  fModuleTime := Now;
  // This is to cheat the Last-Modified time stamp for internal resources
end;

{function TESPSingleBinInterceptor.GetModuleFileName: string;
var
  Buffer: array[0..MAX_PATH] of Char;
begin
  SetString(Result, Buffer, Windows.GetModuleFileName(HInstance,
    Buffer, SizeOf(Buffer)));
end;}

procedure TESPSingleBinInterceptor.InternalBeforeDispatch(aSender: TObject;
  aRequest: TWebRequest; aResponse: TWebResponse; var Handled: Boolean);
var
  sExt: string;
  sFile: string;
  aStream: TStream;
begin
  //aStream := nil;
  try
  sExt := Uppercase(ExtractFileExt(aRequest.PathInfo));

  aResponse.LastModified := fModuleTime;
  sFile := aRequest.PathInfo;

  while (Pos('/', sFile) > 0) do
    System.Delete(sFile, 1, Pos('/', sFile));
  sFile := FixEWFFileName(sFile);
  // StringReplace(sFile, '.2.', '_2.', [rfReplaceAll]); // EWF 1.2 fix. Unfortunately DevExpress changed the name format so this is now necessary

  System.Delete(sFile, pos('.', sFile), length(sFile)); // strip extension

  if (Length(sExt) > 1) then begin
    // Get the resource with that name and extension. The user has to made sure
    // to include all files in the module AND use paths such as ISAPI.dll/MyImage.png
    // Failiing to do so will result in IIS handling the file request and not finding it

    aResponse.ContentType := ExtToContentType(sExt);
    aStream := TResourceStream.Create(HInstance, sFile, PChar(Copy(sExt, 2,Length(sExt))));

  end
  else begin
    cxWebJSScriptPath := aRequest.ScriptName + '/ExpressWeb%20Framework/js/';
    cxWebImagePath := aRequest.ScriptName + '/ExpressWeb%20Framework/Images/';
    Handled := FALSE;
    Exit;
  end;

  aResponse.ContentStream := aStream;
  Handled := TRUE;
  except
    Handled := TRUE;
    aResponse.ContentStream := nil;
  //abafa
  end;


end;

procedure TESPSingleBinInterceptor.InternalGetFileStream(aSender: TObject;
  const aFileName: string; var aStream: TStream; var aOwned: Boolean);
var
  filename: string;
begin
  aStream := nil;

  filename := aFileName;
  if Assigned(FOnLoadResource) then   FOnLoadResource(self,filename);
  System.Delete(filename, Pos('.', filename), Length(filename)); // Stips exitension
  aStream := TResourceStream.Create(HInstance, filename, 'HTML');
  aOwned := TRUE; // The stream is freed up by the caller
end;

procedure TESPSingleBinInterceptor.SetOnLoadResource(
  const Value: TOnLoadResource);
begin
  FOnLoadResource := Value;
end;

end.
