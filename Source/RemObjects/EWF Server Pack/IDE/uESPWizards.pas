unit uESPWizards;

{----------------------------------------------------------------------------}
{ RemObjects EWF Server Pack 2.0 - IDE Integration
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

uses Classes, Windows, SysUtils, DesignEditors, DesignIntf,
  ToolsApi, Dialogs;

const
  dVCL = 'dfm';

type
  { IOTARepositoryWizard60 }
  IOTARepositoryWizard60 = interface(IOTARepositoryWizard)
    ['{D0A5CB95-8A0F-43FD-89E6-C7C567220E18}']
    function GetDesigner: string;
  end;

  { TESPWinExeWizard }
  TESPWinExeWizard = class(TNotifierObject,
      IOTAWizard,
      IOTARepositoryWizard,
      IOTARepositoryWizard60,
      IOTAProjectWizard)
  protected
    { support for IOTAWizard }
    function GetIDString: string;
    function GetName: string;
    function GetState: TWizardState;
    procedure Execute;
    { support for IOTARepositoryWizard }
    function GetAuthor: string;
    function GetComment: string;
    function GetPage: string;
    function GetGlyph: Cardinal;
    { support for IOTARepositoryWizard60 }
    function GetDesigner: string;
  end;

function GetDllPath: string;
  
procedure Register;

implementation

uses ComObj, Controls, fNewWinEXEWizard, uESPIDEMenu, fExternalResWizard,
  fSingleBinaryWizard, Forms;

{$R ESPWinExeWizard.res}

procedure Register;
begin
  RegisterPackageWizard(TESPWinExeWizard.Create as IOTAProjectWizard);
end;

function ReplaceCTRLStrings(ProjectOptions: TProjectOptions; const someText: string): string;
var
  guid: TGUID;
begin
  CreateGUID(guid);

  result := StringReplace(someText, '$PRJNAME', ProjectOptions.ProjectName, [rfReplaceAll, rfIgnoreCase]);
  result := StringReplace(result, '$NEWID', GUIDToString(guid), [rfReplaceAll, rfIgnoreCase]);
  result := StringReplace(result, '$SRVCLSNAME', ProjectOptions.ServerClassName, [rfReplaceAll, rfIgnoreCase]);

  result := StringReplace(result, '$DMFILENAME', ProjectOptions.DMFileName, [rfReplaceAll, rfIgnoreCase]);
  result := StringReplace(result, '$DMCLSNAME', ProjectOptions.DMClassName, [rfReplaceAll, rfIgnoreCase]);
  result := StringReplace(result, '$WHMFILENAME', ProjectOptions.WHMFileName, [rfReplaceAll, rfIgnoreCase]);
  result := StringReplace(result, '$WHMCLSNAME', ProjectOptions.WHMClassName, [rfReplaceAll, rfIgnoreCase]);
  result := StringReplace(result, '$DEFPAGEFILENAME', ProjectOptions.DefPageFileName, [rfReplaceAll, rfIgnoreCase]);
  result := StringReplace(result, '$DEFPAGECLSNAME', ProjectOptions.DefPageClassName, [rfReplaceAll, rfIgnoreCase]);
end;

function GetDllPath: string;
var
  TheFileName: array[0..MAX_PATH] of char;
begin
  FillChar(TheFileName, SizeOf(TheFileName), #0);
  GetModuleFileName(hInstance, TheFileName, sizeof(TheFileName));
  Result := ExtractFilePath(TheFileName);
end;


procedure CreateProject(ProjectOptions: TProjectOptions);
const
  FilesToParse: array[0..3] of string = ('.dfm', '.pas', '.dpr', '.html');

  procedure ParseAndCopyFile(const SourceName, DestName: string);
  var
    i: integer;
    dname, ext, filecontents: string;
    ss: TStringList;
  begin
    ss := TStringList.Create;

    dname := ReplaceCTRLStrings(ProjectOptions, DestName);

    try
      ext := ExtractFileExt(SourceName);
      for i := 0 to High(FilesToParse) do
        if (CompareText(ext, FilesToParse[i]) = 0) then begin
          ss.LoadFromFile(SourceName);
          filecontents := ss.Text;

          // Replaces macro symbols
          filecontents := ReplaceCTRLStrings(ProjectOptions, filecontents);

          // Saves the new file
          ss.Text := filecontents;
          ss.SaveToFile(dname);

          Exit;
        end;

      CopyFile(PChar(SourceName), PChar(dname), FALSE);
    finally
      ss.Free;
    end;
  end;

const
  TemplateFolders: array[boolean] of string = ('ExternalResServer', 'EmbeddedResServer');

var
  dirinfo: TSearchRec;
  targetdir,
    sourcedir: string;
begin
  sourcedir := IncludeTrailingPathDelimiter(ExtractFilePath(GetDllPath));
  Delete(sourcedir, Length(sourcedir) - 6, MaxInt);

  sourcedir := IncludeTrailingPathDelimiter(sourcedir) + Format('Templates\%s\', [TemplateFolders[ProjectOptions.EmbeddResources]]);
  targetdir := IncludeTrailingPathDelimiter(ProjectOptions.ProjectDir);

  if not DirectoryExists(sourcedir) then begin
    MessageDlg('Cannot find template directory ' + sourcedir, mtError, [mbOK], 0);
    Abort;
  end;

  if not ForceDirectories(targetdir) then begin
    MessageDlg('Cannot create directory ' + targetdir, mtError, [mbOK], 0);
    Exit;
  end;

  if (FindFirst(sourcedir + '*.*', faArchive, dirinfo) = 0) then try
    repeat

      if FileExists(targetdir + dirinfo.Name) and
        (MessageDlg('File ' + dirinfo.Name + ' already exists. Overwrite?', mtWarning, [mbYes, mbNo], 0) <> mrYes) then Continue;

      ParseAndCopyFile(sourcedir + dirinfo.Name, targetdir + dirinfo.Name);

    until (FindNext(dirinfo) <> 0);
  finally
    FindClose(dirinfo);
  end;
end;

{ TESPWinExeWizard }

procedure TESPWinExeWizard.Execute;
begin
  with TNewWinEXEWizard.Create(nil) do try

    if (ShowModal = mrOK) then begin
      CreateProject(ProjectOptions);
      with ProjectOptions do begin
        with (BorlandIDEServices as IOTAActionServices) do begin
          OpenProject(ProjectDir + ProjectName + '.dpr', FALSE);
          OpenFile(ProjectDir + DMFileName + '.pas');
          OpenFile(ProjectDir + WHMFileName + '.pas');
          OpenFile(ProjectDir + DefPageFileName + '.pas');

          if EmbeddResources then begin
            TSingleBinaryForm.Execute(Application);
          end
          else begin
            TExternalResForm.Execute(Application);
          end
        end;
      end;
    end;
  finally
    Free;
  end;
end;

function TESPWinExeWizard.GetAuthor: string;
begin
  Result := 'RemObjects Software, Inc.';
end;

function TESPWinExeWizard.GetComment: string;
begin
  Result := '';
end;

function TESPWinExeWizard.GetDesigner: string;
begin
  Result := dVCL;
end;

function TESPWinExeWizard.GetGlyph: Cardinal;
begin
  Result := LoadIcon(hInstance, 'TESPWinExeWizard'); { do not localize }
end;

function TESPWinExeWizard.GetIDString: string;
begin
  Result := '{3BDB1C76-DF0B-46B5-B14C-8652534AB98C}'
end;

function TESPWinExeWizard.GetName: string;
begin
  Result := 'RemObjects ESP Application';
end;

function TESPWinExeWizard.GetPage: string;
begin
  Result := 'EWF Server Pack';
end;

function TESPWinExeWizard.GetState: TWizardState;
begin
  Result := [];
end;

end.

