unit uESPAboutForm;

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
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls;

type
  TAboutForm = class(TForm)
    Image1: TImage;
    Label1: TLabel;
    lbl_Url: TLabel;
    Button1: TButton;
    lbl_Version: TLabel;
    Label2: TLabel;
    procedure OnCloseClick(Sender: TObject);
    procedure Label4Click(Sender: TObject);
    procedure Label5Click(Sender: TObject);
    procedure lbl_UrlClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  AboutForm: TAboutForm;

implementation

uses ShellAPI;

{$R *.dfm}

type
  TVersion = record
    Major, Minor, Release, Build: word;
  end;

function GetFileVersion(iFileName: string): TVersion;
var
  whocares: dword;
  Size: dword;
  Data: pointer;
  FixedData: pVSFixedFileInfo;
begin
  Size := GetFileVersionInfoSize(pChar(iFileName), whocares);
  if Size > 0 then begin
    GetMem(Data, Size);
    try
      if GetFileVersionInfo(pChar(iFileName), 0, Size, Data) then begin
        Size := sizeof(TVSFixedFileInfo);
        if VerQueryValue(Data, '\', pointer(FixedData), Size) then begin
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

function GetModuleName: string;
var
  Buffer: array[0..MAX_PATH] of Char;
begin
  SetString(result, Buffer, GetModuleFileName(HInstance, Buffer, MAX_PATH));
end;

function VersionStringLong: string;
var
  Version: TVersion;
begin
  Version := GetFileVersion(GetModuleName());
  result := IntToStr(Version.Major) + '.' + IntToStr(Version.Minor) + '.' +
    IntToStr(Version.Release) + '.' + IntToStr(Version.Build) {+'.'+
  FormatDateTime('yymmdd', CompileTime);}
end;

procedure TAboutForm.OnCloseClick(Sender: TObject);
begin
  Close();
end;

procedure TAboutForm.Label4Click(Sender: TObject);
begin
  ShellExecute(Handle, 'open', 'mailto:alef@remobjects.com', nil, nil, SW_SHOWNORMAL);
end;

procedure TAboutForm.Label5Click(Sender: TObject);
begin
  ShellExecute(Handle, 'open', 'mailto:mh@remobjects.com', nil, nil, SW_SHOWNORMAL);
end;

procedure TAboutForm.lbl_UrlClick(Sender: TObject);
begin
  ShellExecute(Handle, 'open', pChar(lbl_Url.Caption), nil, nil, SW_SHOWNORMAL);
end;

procedure TAboutForm.FormCreate(Sender: TObject);
begin
  lbl_Version.Caption := VersionStringLong();
end;

procedure TAboutForm.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

end.

