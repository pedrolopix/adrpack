unit uEWAbout;

{$I Everwood.inc}
interface

uses
  {$IFDEF FPC}LCLIntf, LResources,{$ENDIF}
  {$IFDEF MSWINDOWS}Windows,{$ENDIF}
  SysUtils, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls;

type

  { TAboutForm }

  TAboutForm = class(TForm)
    Image1: TImage;
    Label1: TLabel;
    Label3: TLabel;
    btn_Cancel: TButton;
    lbl_Version: TLabel;
    Label7: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure OnCloseClick(Sender: TObject);
    procedure Label3Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

function VersionBuildNo(iInstance:THandle):integer;

var
  AboutForm: TAboutForm;
  sVersionName : string = '';

implementation


{$IFDEF FPC}
uses uEWTools;
{$ELSE}
uses ShellAPI;
{$ENDIF}

{$IFNDEF FPC}
  {$R *.dfm}
{$ENDIF}

{$IFNDEF FPC}
type TVersion = record
       Major,Minor,Release,Build:word;
     end;

function GetFileVersion(iFileName:string):TVersion;
var whocares:dword;
    Size:dword;
    Data:pointer;
    FixedData:pVSFixedFileInfo;
begin
  {$IFDEF FPC}
  Data := nil;
  FixedData := nil;
  whocares := 0;
  {$ENDIF}
  Size := GetFileVersionInfoSize(pChar(iFileName), whocares);
  if Size > 0 then begin
    GetMem(Data,Size);
    try
      if GetFileVersionInfo(pChar(iFileName),0,Size,Data) then begin
        Size := sizeof(TVSFixedFileInfo);
        if VerQueryValue(Data,'\',pointer(FixedData),Size) then begin
          result.Major := HiWord(FixedData^.dwFileVersionMS);
          result.Minor := LoWord(FixedData^.dwFileVersionMS);
          result.Release := HiWord(FixedData^.dwFileVersionLS);
          result.Build := LoWord(FixedData^.dwFileVersionLS);
        end;
      end;
    finally
      FreeMem(Data);
    end;
  end;
end;

function GetModuleName(iInstance:THandle):string;
var Buffer: array[0..MAX_PATH] of Char;
begin
  SetString(result, Buffer, GetModuleFileName(iInstance, Buffer, MAX_PATH));
end;

function VersionStringLong:string;
var Version:TVersion;
begin
  Version := GetFileVersion(GetModuleName(hInstance));
  result := IntToStr(Version.Major)+'.'+IntToStr(Version.Minor)+'.'+
            IntToStr(Version.Release)+'.'+IntToStr(Version.Build){+'.'+
            FormatDateTime('yymmdd', CompileTime);}
end;

function VersionBuildNo(iInstance:THandle):integer;
var Version:TVersion;
begin
  Version := GetFileVersion(GetModuleName(iInstance));
  result := Version.Build;
end;

{$ELSE}
function VersionBuildNo(iInstance:THandle):integer;
begin
  Result := 0;
end;
{$ENDIF}

procedure TAboutForm.OnCloseClick(Sender: TObject);
begin
  Close();
end;

procedure TAboutForm.FormCreate(Sender: TObject);
begin
  {$IFDEF FPC}
  // hide lbl_version: we can't correctly detect version!
  lbl_Version.Visible:= False;
  {$ELSE}
  lbl_Version.Caption := 'Version '+VersionStringLong();
  if sVersionName <> '' then
    lbl_Version.Caption := sVersionName+' - '+lbl_Version.Caption;
  {$ENDIF}
  btn_Cancel.Left := Width + 10;
end;

procedure TAboutForm.Label3Click(Sender: TObject);
begin
  {$IFDEF FPC}
  RO_ShellExecute
  {$ELSE}
  ShellExecute
  {$ENDIF}
  (Handle,'open','http://www.remobjects.com',nil,nil,SW_SHOWNORMAL);
end;

{$IFDEF FPC}
initialization
  {$i uEWAbout.lrs}
{$ENDIF FPC}
end.
