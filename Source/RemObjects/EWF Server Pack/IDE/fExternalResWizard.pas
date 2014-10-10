unit fExternalResWizard;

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

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ToolsAPI, ComCtrls, ImgList, StdCtrls, ExtCtrls, Buttons;

const
  WebPageModuleClassName = 'TcxWebPageModule';
  WebFramesetClassName = 'TcxWebFramesetModule';
  WebHomeDataModuleClassName = 'TcxWebHomeDataModule';
  ESPSingleBinInterceptorClassName = 'TESPSingleBinInterceptor';

type
  TExternalResForm = class(TForm)
    bbGenerateRC: TBitBtn;
    PageControl: TPageControl;
    tsMain: TTabSheet;
    GroupBox1: TGroupBox;
    eScriptsSource: TEdit;
    eImagesSource: TEdit;
    ImageList: TImageList;
    Label2: TLabel;
    Panel1: TPanel;
    Image1: TImage;
    Label3: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    BitBtn1: TBitBtn;
    procedure bbGenerateRCClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure bbCloseClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
  private
    fProjectDir: string;
    fProject: IOTAProject;

    procedure GetEWFOptions;

    procedure CreateExternalResDirectories(ProjectPath:string);

    procedure AddDevExpressFilesToRC(ProjectPath:string);

  public
    constructor Create(aOwner: TComponent); override;
    destructor Destroy; override;

    class procedure Execute(aOwner: TComponent);
  end;

implementation

uses uESPConsts, uESPIDETools, Registry, INIFiles, ShellAPI, uESPRes;

{$R *.dfm}

{ TSingleBinaryForm }

constructor TExternalResForm.Create(aOwner: TComponent);
begin
  inherited Create(aOwner);

  fProject := CurrentProject;
  if (fProject = nil) then begin
    MessageDlg('No projects are currently open', mtError, [mbOK], 0);
    Abort;
  end
  else begin
    fProjectDir := IncludeTrailingPathDelimiter(ExtractFileDir(fProject.FileName));

    GetEWFOptions();

    {if (ListWebPageModulesAndBuildRC = 0) then begin
      MessageDlg(
        Format('Project %s doesn''t contain any %s', [ExtractFileName(fProject.FileName), WebPageModuleClassName]),
        mtInformation, [mbOK], 0);
      Abort;
    end;}

  end;
end;

destructor TExternalResForm.Destroy;
begin
  inherited;
end;

class procedure TExternalResForm.Execute(aOwner: TComponent);
begin
  with self.Create(aOwner) do try
    ShowModal;
  finally
    Free;
  end;
end;

procedure TExternalResForm.GetEWFOptions;
{$IFDEF ESP17UP}
const KeyName = 'SOFTWARE\Developer Express VCL Products\';
{$ELSE}
const KeyName = 'SOFTWARE\Developer Express Inc\ExpressWeb Framework(Delphi %d)';
{$ENDIF ESP17UP}
var delphiver: integer;
  path: string;
begin
  if (Pos('Delphi 6', Application.MainForm.Caption) > 0)
    then delphiver := 6
  else delphiver := 7;

  with TRegistry.Create do try
    RootKey := HKEY_LOCAL_MACHINE;

{$IFDEF ESP17UP}
    if OpenKey(KeyName, FALSE) then begin
      path := IncludeTrailingPathDelimiter(ReadString('RootDirectory'));
      path := path + 'ExpressWeb FrameWork\';
{$ELSE}
    if OpenKey(Format(keyname, [delphiver]), FALSE) then begin
      path := IncludeTrailingPathDelimiter(ReadString('Path'));
{$ENDIF}
      eScriptsSource.Text := path + 'Client\JS';
      eImagesSource.Text := path + 'Client\Images';
    end
    else begin
      eScriptsSource.Text := 'Unable to locate EWF directory';
      eImagesSource.Text := eScriptsSource.Text;
    end;
  finally
    Free;
  end;
end;


procedure TExternalResForm.bbGenerateRCClick(Sender: TObject);
begin
  CreateExternalResDirectories(ExtractFilePath(fProject.FileName));
  AddDevExpressFilesToRC(ExtractFilePath(fProject.FileName));

  Close();
end;



procedure TExternalResForm.AddDevExpressFilesToRC(ProjectPath:string);
var
  dirinfo: TSearchRec;
  path: string;
begin
  //ToDo: throw an error if the path does not exist!
  if not DirectoryExists(eScriptsSource.Text) then raise
    Exception.CreateFmt('Directory "%s" does not exist', [eScriptsSource.Text]);
  if not DirectoryExists(eImagesSource.Text) then raise
    Exception.CreateFmt('Directory "%s" doe snot exist', [eImagesSource.Text]);


  path := IncludeTrailingPathDelimiter(eScriptsSource.Text) + '*.js';
  if (FindFirst(path, faArchive, dirinfo) = 0) then
    repeat
      CopyFile(PChar(ExtractFilePath(path) + dirinfo.Name),
         PChar(ProjectPath + 'JS\' + dirinfo.Name), True);
    until (FindNext(dirinfo) <> 0);

  path := IncludeTrailingPathDelimiter(eImagesSource.Text) + '*.gif';
  if (FindFirst(path, faArchive, dirinfo) = 0) then
    repeat
      CopyFile(PChar(ExtractFilePath(path) + dirinfo.Name),
         PChar(ProjectPath + 'Images\' + dirinfo.Name), True);
    until (FindNext(dirinfo) <> 0);
end;

const sect_Options = 'Options';
  sect_AdditionalFiles = 'Additional Files';

  id_EWFScriptsDir = 'EWFScriptsDir';
  id_EWFImagesDir = 'EWFImagesDir';


procedure TExternalResForm.FormCreate(Sender: TObject);
begin
  PageControl.ActivePageIndex := 0;
end;

procedure TExternalResForm.bbCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TExternalResForm.BitBtn1Click(Sender: TObject);
begin
  GetEWFOptions;
end;

procedure TExternalResForm.CreateExternalResDirectories(
  ProjectPath: string);
begin
  ForceDirectories(IncludeTrailingPathDelimiter(ProjectPath) + 'JS');
  ForceDirectories(IncludeTrailingPathDelimiter(ProjectPath) + 'Images');
end;

end.

