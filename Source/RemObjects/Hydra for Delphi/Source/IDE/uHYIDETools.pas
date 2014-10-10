unit uHYIDETools;

{$I Hydra.inc}

interface

uses
  Classes;

function CurrentProjectIsHydraModule: boolean;

function GetHydraNetBaseDir: string;
function GetHydraDelphiBaseDir: string;
function GetHydraTemplateDir(aPersonality: string): string;
function FixFileExtension(const aFilename, aPersonality: string): string;

procedure LoadFolderHistoryList(aList: TStrings);
procedure UpdateFolderHistoryList(aFolder: string);

implementation

uses
  {$IFDEF DELPHI5}uHYD5Helpers,{$ENDIF}
  SysUtils, Registry, Windows, uEWOTAHelpers, ToolsAPI, Dialogs;

const
  KEY_HYDRA_FOR_DOTNET = 'Software\RemObjects\Hydra for .NET';
  KEY_HYDRA_FOR_DELPHI = 'Software\RemObjects\Hydra for Delphi';

  MAX_FOLDER_HISTORY = 10;

function CurrentProjectIsHydraModule: boolean;
var
  lSource: string;
begin
  result := FALSE;
  if (CurrentProject<>NIL) then begin
    lSource := UpperCase(ReadModuleSource(CurrentProject));
    result := Pos('{#HYDRAMODULE}', lSource)>0;
  end;
end;

function GetHydraDllPath: String;
var TheFileName: array[0..MAX_PATH] of char;
begin
  FillChar(TheFileName, SizeOf(TheFileName), #0);
  {$IFDEF KYLIX}System.{$ENDIF}GetModuleFileName(hInstance, TheFileName, sizeof(TheFileName));
  Result := ExtractFilePath(TheFileName);
end;

function ReadRegistryValue(aBaseKey:HKEY; aPath:string; aName:string; aDefault:string=''):string;
begin
  with TRegistry.Create(KEY_READ) do try
    RootKey := aBaseKey;
    if OpenKey(aPath, False) then
      if ValueExists(aName) then
        result := ReadString(aName)
      else
        result := aDefault;
  finally
    Free;
  end;
end;

function GetHydraNetBaseDir: string;
begin
  result := ReadRegistryValue(HKEY_CURRENT_USER, KEY_HYDRA_FOR_DOTNET, 'InstallDir','');
end;

function GetHydraDelphiBaseDir: string;
begin
  result := ReadRegistryValue(HKEY_CURRENT_USER, KEY_HYDRA_FOR_DELPHI, 'InstallDir','');
end;

function GetHydraTemplateDir(aPersonality: string): string;
begin
  result := IncludeTrailingPathDelimiter(GetHydraDelphiBaseDir) + 'Templates\BDS\';
  {$IFDEF BDS3UP}
  if aPersonality = sDelphiPersonality then
    result := result+'Delphi'
  else if aPersonality = sDelphiDotNetPersonality then
    result := result+'Delphi for .NET'
  else if aPersonality = sCSharpPersonality then
    result := result+'C#'
  else if aPersonality = sVBPersonality then
    result := result+'VB'
  //else if aPersonality = sCBuilderPersonality then
    //result := result+'BCB'
  else
    raise Exception.Create('Unsupportyed personality '+aPersonality);
  {$ELSE}
  result := result+'Delphi';
  {$ENDIF BDS3UP}
  result := IncludeTrailingPathDelimiter(result);
end;

function FixFileExtension(const aFilename, aPersonality: string): string;
var
  lExtension: string;
begin
  lExtension := ExtractFileExt(aFilename);
  {$IFDEF BDS3UP}
  if lExtension = '.pas' then begin
    if aPersonality = sCSharpPersonality then
      lExtension := '.cs'
    else if aPersonality = sVBPersonality then
      lExtension := '.vb'
    else if aPersonality = sCBuilderPersonality then
      lExtension := '.cpp';
  end
  else if lExtension = '.dpr' then begin
    lExtension := '.bdsproj'
  end;
  {$ENDIF BDS3UP}
  result := ChangeFileExt(aFilename, lExtension);
end;

procedure LoadFolderHistoryList(aList: TStrings);
var
  i: Integer;
  s: string;
begin
  aList.Clear;
  with TRegistry.Create do try
    if not OpenKey(KEY_HYDRA_FOR_DELPHI + '\Folder History', False) then
      Exit;
    for i := 0 to MAX_FOLDER_HISTORY - 1 do begin
      s := ReadString('Folder_' + IntToStr(i));
      if s <> '' then aList.Add(s);
    end;
  finally
    Free;
  end;
end;

procedure UpdateFolderHistoryList(aFolder: string);
var
  i: Integer;
  HistoryList: TStrings;
begin
  HistoryList := TStringList.Create;
  try
    LoadFolderHistoryList(HistoryList);

    with HistoryList do begin
      i := IndexOf(aFolder);
      case i of
        -1: begin
            if Count >= MAX_FOLDER_HISTORY then
              Delete(Count - 1);
            Insert(0, aFolder);
          end;
        0: { noop }
        else begin
            Delete(i);
            Insert(0, aFolder);
          end;
      end;
    end;

    with TRegistry.Create do try
      if not OpenKey(KEY_HYDRA_FOR_DELPHI + '\Folder History', True) then
        Exit;
      for i := 0 to HistoryList.Count - 1 do
        WriteString('Folder_' + IntToStr(i), HistoryList.Strings[i]);
    finally
      Free;
    end;

  finally
    FreeAndNil(HistoryList);
  end;
end;

end.
 
