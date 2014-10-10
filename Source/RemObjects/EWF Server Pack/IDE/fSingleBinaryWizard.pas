unit fSingleBinaryWizard;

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
  TSingleBinaryForm = class(TForm)
    bbGenerateRC: TBitBtn;
    PageControl: TPageControl;
    tsMain: TTabSheet;
    tsAdditionalFiles: TTabSheet;
    ListView: TListView;
    GroupBox1: TGroupBox;
    eScriptsSource: TEdit;
    eImagesSource: TEdit;
    ImageList: TImageList;
    AdditionalFiles: TListView;
    bbAdd: TBitBtn;
    bbRemove: TBitBtn;
    OpenDialog: TOpenDialog;
    bbClose: TBitBtn;
    Label1: TLabel;
    Label2: TLabel;
    bbCompile: TBitBtn;
    Panel1: TPanel;
    Image1: TImage;
    Label3: TLabel;
    Panel2: TPanel;
    Image2: TImage;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    stModuleCount: TLabel;
    TabSheet1: TTabSheet;
    Image3: TImage;
    Label8: TLabel;
    lbl_Url: TLabel;
    Label9: TLabel;
    BitBtn1: TBitBtn;
    procedure bbGenerateRCClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure bbAddClick(Sender: TObject);
    procedure bbRemoveClick(Sender: TObject);
    procedure bbCloseClick(Sender: TObject);
    procedure bbCompileClick(Sender: TObject);
    procedure lbl_UrlClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
  private
    fRCText: TStringList;
    fProjectDir: string;
    fProject: IOTAProject;

    function ListWebPageModulesAndBuildRC: integer;
    procedure GetEWFOptions;

    procedure AddDevExpressFilesToRC;
    procedure AddWebPageModulesToRC;
    procedure AddAdditionalFilesToRC;

    procedure AdjustGenerateButton;

    procedure LoadOptions;
    procedure SaveOptions;
    procedure AdaptProjectSource;
    function AdjustFileName(const aFileName: string): string;

  public
    constructor Create(aOwner: TComponent); override;
    destructor Destroy; override;

    class procedure Execute(aOwner: TComponent);
  end;

implementation

uses uESPConsts, uESPIDETools, Registry, INIFiles, ShellAPI, uESPRes;

{$R *.dfm}

{ TSingleBinaryForm }

constructor TSingleBinaryForm.Create(aOwner: TComponent);
begin
  inherited Create(aOwner);

  fProject := CurrentProject;
  if (fProject = nil) then begin
    MessageDlg('No projects are currently open', mtError, [mbOK], 0);
    Abort;
  end
  else begin
    fProjectDir := IncludeTrailingPathDelimiter(ExtractFileDir(fProject.FileName));

    fRCText := TStringList.Create;

    if (ListWebPageModulesAndBuildRC = 0) then begin
      MessageDlg(
        Format('Project %s doesn''t contain any %s', [ExtractFileName(fProject.FileName), WebPageModuleClassName]),
        mtInformation, [mbOK], 0);
      Abort;
    end;

    AdjustGenerateButton;
    LoadOptions;
  end;
end;

destructor TSingleBinaryForm.Destroy;
begin
  fRCText.Free;
  SaveOptions;

  inherited;
end;

procedure TSingleBinaryForm.GetEWFOptions;
{$IFDEF ESP17UP}
const KeyName = 'SOFTWARE\Developer Express VCL Products\';
{$ELSE}
const KeyName = 'SOFTWARE\Developer Express Inc\ExpressWeb Framework(Delphi %d)';
{$ENDIF}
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

function TSingleBinaryForm.ListWebPageModulesAndBuildRC: integer;
var i: integer;
  prj: IOTAProject;
  module: IOTAModuleInfo;
begin
  result := 0;

  fRCText.Clear;

  prj := fProject;
  if not Assigned(prj) then Exit;

  ListView.Items.Clear;

  for i := 0 to (prj.GetModuleCount - 1) do begin
    module := prj.GetModule(i);

    // TODO: I am not checking for inherited!!!
    if (CompareStr(module.DesignClass, WebPageModuleClassName) = 0) or
      (CompareStr(module.DesignClass, WebFramesetClassName) = 0) then
      with ListView.Items.Add do begin
        Caption := module.FormName;
        ImageIndex := Ord(integer(FileExists(ChangeFileExt(module.FileName, '.html'))));
        StateIndex := ImageIndex;
        SubItems.Add(module.FileName);

        Inc(result);
      end;
  end;

  stModuleCount.Caption := IntToStr(ListView.Items.Count) + ' modules found.';
end;

procedure TSingleBinaryForm.bbGenerateRCClick(Sender: TObject);
var rcname: string;
    //text : textfile;
    //i : integer;
begin
  rcname := ExtractFilePath(fProject.FileName) + ESPRCFileName;

  fRCText.Clear;

  AddWebPageModulesToRC;
  AddDevExpressFilesToRC;
  AddAdditionalFilesToRC;

  fRCText.SaveToFile(rcname);

  AdaptProjectSource;

  AdjustGenerateButton;
end;

procedure TSingleBinaryForm.AdaptProjectSource;
const CompileQuestion = 'Do you want to compile your project now?';
var clause, source, msg: string;
  compile: boolean;
  prj: IOTAProject;
    {c, x,}i, m: integer;
  moduleinfo: IOTAModuleInfo;
  module: IOTAModule;
  editor: IOTAEditor;
  formeditor: IOTAFormEditor;
  dlgtype: TMsgDlgType;
begin
  dlgtype := mtInformation;

  // Adds the RC to the DPR
  source := ReadModuleSource(fProject);
  clause := Format('{$R ''%s'' ''%s''}', [ESPRESFileName, ESPRCFileName]);

  if (Pos(UpperCase(clause), UpperCase(source)) = 0) then begin
    clause := #13#10 + clause + '// This resource has been added by the RemObjects EWF Server pack. Do not remove!' + #13#10;

    Insert(clause, source, Pos(';', source) + 3);

    WriteModuleSource(fProject, source);

    msg := 'Your project source has been updated to link the specified resources.' + #13#10;
  end
  else msg := 'Resource file updated.' + #13#10;

  // Adds the TESPSingleBinaryNotifier to the main home datamodule
  prj := fProject;
  for i := 0 to (prj.GetModuleCount - 1) do begin
    moduleinfo := prj.GetModule(i);

    // TODO: I am not checking for inherited!!!
    if (moduleinfo.DesignClass = WebHomeDataModuleClassName) then begin
      module := moduleinfo.OpenModule;
      //moduleinfo.OpenModule;

      for m := 0 to (module.GetModuleFileCount - 1) do begin
        editor := module.GetModuleFileEditor(m);
        editor.Show; // Has to show them otherwise CreateComponent GPFs!!!

        if (editor.QueryInterface(IOTAFormEditor, formeditor) = S_OK) then begin
          try
            BringToFront;
            formeditor.CreateComponent(formeditor.GetRootComponent, ESPSingleBinInterceptorClassName, 20, 20, 0, 0);
            msg := msg + 'A ' + ESPSingleBinInterceptorClassName + ' has been added to ' + moduleinfo.Name + #13#10;
          except
            on E: ESPInterceptorAlreadyPresent do ;
            on E: Exception do begin
              dlgtype := mtError;
              msg := '"' + E.Message + '"' + #13#13 +
                'error occourred when trying to add a ' + ESPSingleBinInterceptorClassName + ' to ' + moduleinfo.Name + #13#10;
            end;
          end;
          Break;
        end
      end;
    end;
  end;

  // Notfies the user
  msg := msg + CompileQuestion;

  compile := (MessageDlg(msg, dlgtype, [mbYes, mbNo], 0) = mrYes);
  if compile then bbCompile.Click;
end;

procedure TSingleBinaryForm.AddWebPageModulesToRC;
var i: integer;
  fname: string;
begin
  for i := 0 to (ListView.Items.Count - 1) do begin
    fname := ListView.Items[i].SubItems[0];

    fRCText.Add(Format('%s HTML "%s"',
      [ChangeFileExt(ExtractFileName(fname), ''), AdjustFileName(ChangeFileExt(fname, '.html'))]));
  end;
end;

procedure TSingleBinaryForm.AddDevExpressFilesToRC;
var dirinfo: TSearchRec;
    //resname,
  fname, path: string;
    //: integer;
begin
  //ToDo: throw an error if the path does not exist!
  if not DirectoryExists(eScriptsSource.Text) then raise
    Exception.CreateFmt('Directory "%s" does not exist', [eScriptsSource.Text]);
  if not DirectoryExists(eImagesSource.Text) then raise
    Exception.CreateFmt('Directory "%s" doe snot exist', [eImagesSource.Text]);


  path := IncludeTrailingPathDelimiter(eScriptsSource.Text) + '*.js';
  if (FindFirst(path, faArchive, dirinfo) = 0) then repeat
      fname := FixEWFFileName(dirinfo.Name);

      fRCText.Add(Format('%s JS "%s"',
        [ChangeFileExt(fname, ''), ExtractFilePath(path) + dirinfo.Name]));
    until (FindNext(dirinfo) <> 0);

  path := IncludeTrailingPathDelimiter(eImagesSource.Text) + '*.gif';
  if (FindFirst(path, faArchive, dirinfo) = 0) then repeat
      fRCText.Add(Format('%s GIF "%s"',
        [ChangeFileExt(dirinfo.Name, ''), ExtractFilePath(path) + dirinfo.Name]));
    until (FindNext(dirinfo) <> 0);
end;

const sect_Options = 'Options';
  sect_AdditionalFiles = 'Additional Files';

  id_EWFScriptsDir = 'EWFScriptsDir';
  id_EWFImagesDir = 'EWFImagesDir';

procedure TSingleBinaryForm.LoadOptions;
var prj: IOTAProject;
  optname: string;
  ss: TStringList;
  i: integer;
begin
  prj := fProject;
  optname := ChangeFileExt(prj.FileName, '.eps');

  ss := nil;

  if not FileExists(optname) then GetEWFOptions
  else with TINIFile.Create(optname) do try
      eScriptsSource.Text := ReadString(sect_Options, id_EWFScriptsDir, '');
      eImagesSource.Text := ReadString(sect_Options, id_EWFImagesDir, '');

      ss := TStringList.Create;

      ReadSectionValues(sect_AdditionalFiles, ss);

      for i := 0 to (ss.Count - 1) do
        with AdditionalFiles.Items.Add do begin
          Caption := ss.Names[i];
          Checked := ss.Values[ss.Names[i]] = '1';
        end;

    finally
      ss.Free;
      Free;
    end;

  if (eScriptsSource.Text = '') or (eImagesSource.Text = '')
    then GetEWFOptions;
end;

procedure TSingleBinaryForm.SaveOptions;
var prj: IOTAProject;
  optname: string;
  i: integer;
begin
  if (fProject = nil) then Exit;

  prj := fProject;
  optname := ChangeFileExt(prj.FileName, '.eps');

  with TINIFile.Create(optname) do try
    WriteString(sect_Options, id_EWFScriptsDir, eScriptsSource.Text);
    WriteString(sect_Options, id_EWFImagesDir, eImagesSource.Text);

    EraseSection(sect_AdditionalFiles);
    for i := 0 to (AdditionalFiles.Items.Count - 1) do
      with AdditionalFiles.Items[i] do
        WriteBool(sect_AdditionalFiles, Caption, Checked);

  finally
    Free;
  end;
end;

procedure TSingleBinaryForm.FormCreate(Sender: TObject);
begin
  PageControl.ActivePageIndex := 0;
end;

procedure TSingleBinaryForm.bbAddClick(Sender: TObject);
var i: integer;
begin
  with OpenDialog do
    if Execute then begin
      for i := 0 to (Files.Count - 1) do
        with AdditionalFiles.Items.Add do begin
          Caption := AdjustFileName(Files[i]);
          Checked := TRUE;
        end;
    end;
end;

procedure TSingleBinaryForm.bbRemoveClick(Sender: TObject);
//var i : integer;
begin
  if (AdditionalFiles.SelCount = 0) or
    (MessageDlg('Are you sure you want to remove the selected item{(s)?', mtWarning, [mbYes, mbNo], 0) <> mrYes)
    then Exit;

  AdditionalFiles.DeleteSelected;
end;

function TSingleBinaryForm.AdjustFileName(const aFileName: string): string;
begin
  {if (Pos(dprdir, fullpath)=1)
    then System.Delete(fullpath, 1, Length(dprdir))
              else fullpath := ExtractRelativePath(dprdir, fullpath);}
  result := ExtractRelativePath(fProjectDir, aFileName);
end;

procedure TSingleBinaryForm.AddAdditionalFilesToRC;
var i: integer;
  onlyfilename, fname, ext: string;
begin
  with AdditionalFiles do
    for i := 0 to (Items.Count - 1) do
      with AdditionalFiles.Items[i] do
        if Checked then begin
          fname := ExtractFileName(Caption);

          onlyfilename := ChangeFileExt(fname, '');

          ext := UpperCase(ExtractFileExt(fname));
          if (Pos('.', ext) = 1) then begin
            System.Delete(ext, 1, 1);

            fRCText.Add(Format('%s %s "%s"', [onlyfilename, ext, AdjustFileName(Caption)]));
          end;
        end;
end;

procedure TSingleBinaryForm.bbCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TSingleBinaryForm.bbCompileClick(Sender: TObject);
begin
  Close();
  (fProject as IOTAProjectBuilder).BuildProject(cmOTAMake, TRUE, TRUE);
end;

procedure TSingleBinaryForm.AdjustGenerateButton;
var singlebin: boolean;
begin
  if IsEWFProject(singlebin) then begin
    if not singlebin
      then bbGenerateRC.Caption := 'Convert to Single &Binary'
    else bbGenerateRC.Caption := '&Update binary resources';
  end;
end;

procedure TSingleBinaryForm.lbl_UrlClick(Sender: TObject);
begin
  ShellExecute(Handle, 'open', pChar(lbl_Url.Caption), nil, nil, SW_SHOWNORMAL);
end;

procedure TSingleBinaryForm.BitBtn1Click(Sender: TObject);
begin
  GetEWFOptions;
end;

class procedure TSingleBinaryForm.Execute(aOwner: TComponent);
begin
  with self.Create(aOwner) do try
    ShowModal;
  finally
    Free;
  end;
end;

end.

// This page lists all the web page modules included in your EWF project and lets you specify the source of the EWF's JS and GIF files. After you press "Make Single Binary" the project will be adapted to be a single binary file containing all required files.
// This page allows you to include any extra files your application requires to run (i.e. JPGs, CSS or additional HTML files)

