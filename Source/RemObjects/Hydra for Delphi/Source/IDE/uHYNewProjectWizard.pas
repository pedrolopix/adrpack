unit uHYNewProjectWizard;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  StdCtrls, Buttons, ComCtrls, ExtCtrls, uHYWizard;

type
  THYNewProjectWizardForm = class(THYWizardForm)
    ts_Destination: TTabSheet;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    lbl_ProjectExtension: TLabel;
    btn_Browse: TBitBtn;
    ed_ProjectName: TEdit;
    ed_ProjectFolder: TComboBox;
    procedure FormShow(Sender: TObject);    
    procedure OnDestinationChanged(Sender: TObject);
    procedure btn_BrowseClick(Sender: TObject);
  private
    procedure CheckDestination;
  protected
    procedure OnEnterPage(aPage:TTabSheet; aMovingForward:boolean); override;
    procedure OnLeavePage(aPage:TTabSheet; aMovingForward:boolean); override;
  end;

var
  HYNewProjectWizardForm: THYNewProjectWizardForm;

implementation

uses
  FileCtrl, uHYIDETools, uEWHelpers;

{$R *.dfm}

{ THYNewProjectWizardForm }

procedure THYNewProjectWizardForm.OnEnterPage(aPage: TTabSheet;
  aMovingForward: boolean);
begin
  inherited;
  if aPage = ts_Destination then begin
    btn_Back.Enabled := false;
    CheckDestination();
    ActiveControl := ed_ProjectFolder;
  end;
end;

procedure THYNewProjectWizardForm.OnLeavePage(aPage: TTabSheet;
  aMovingForward: boolean);
begin
  inherited;
  if aPage = ts_Destination then begin
    if aMovingForward then
      ForceDirectories(ed_ProjectFolder.Text);
    Values.Values['ProjectName'] := ed_ProjectName.Text;
    Values.Values['ProjectFolder'] := ed_ProjectFolder.Text;
    Values.Values['ProjectPath'] := IncludeTrailingBackslash(ed_ProjectFolder.Text)+ed_ProjectName.Text+'.dpr';
    UpdateFolderHistoryList(ed_ProjectFolder.Text);
  end
end;

procedure THYNewProjectWizardForm.CheckDestination;
begin
  if ed_ProjectName.Text = '' then begin
    btn_Next.Enabled := false;
    exit;
  end;

  if ed_ProjectFolder.Text <> '' then begin
    btn_Next.Enabled := true;
  end
  else begin
    btn_Next.Enabled := false;
  end;
end;

procedure THYNewProjectWizardForm.FormShow(Sender: TObject);
begin
  inherited;
  lbl_ProjectExtension.Caption := FixFileExtension(lbl_ProjectExtension.Caption, ProjectPersonality);
  LoadFolderHistoryList(ed_ProjectFolder.Items);
end;

procedure THYNewProjectWizardForm.OnDestinationChanged(Sender: TObject);
begin
  CheckDestination();
end;

procedure THYNewProjectWizardForm.btn_BrowseClick(Sender: TObject);
var
  lFolder: string;
begin
  lFolder := ed_ProjectFolder.Text;
  if SelectDirectory(Application.Handle, 'Select the folder where you would like the new project to be created:', '', lFolder) then
    ed_ProjectFolder.Text := lFolder;
  CheckDestination();
end;

end.
