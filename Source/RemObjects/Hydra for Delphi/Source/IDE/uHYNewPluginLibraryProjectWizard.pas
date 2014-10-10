unit uHYNewPluginLibraryProjectWizard;

{$INCLUDE Hydra.inc}
interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ComCtrls, ExtCtrls, uHYNewProjectWizard;

type
  THYNewPluginLibraryProjectWizardForm = class(THYNewProjectWizardForm)
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    ts_Controller: TTabSheet;
    Label14: TLabel;
    Label15: TLabel;
    ed_ControllerName: TEdit;
    Label16: TLabel;
    ts_FriendlyName: TTabSheet;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    ed_FriendlyName: TEdit;
    Label20: TLabel;
    Label21: TLabel;
    ed_UnitName: TEdit;
    lbl_ControllerExtension: TLabel;
    ts_Privilege: TTabSheet;
    Label23: TLabel;
    ed_MajorVersion: TEdit;
    Label25: TLabel;
    ed_MinorVersion: TEdit;
    Label24: TLabel;
    ts_Description: TTabSheet;
    ed_Description: TMemo;
    Label28: TLabel;
    ed_Privilege: TEdit;
    Label29: TLabel;
    Label30: TLabel;
    Label31: TLabel;
    Label27: TLabel;
    Label26: TLabel;
    Label32: TLabel;
    cb_Advanced: TCheckBox;
    procedure cb_AdvancedClick(Sender: TObject);
    procedure ed_ControllerNameChange(Sender: TObject);
    procedure ed_FriendlyNameChange(Sender: TObject);
    procedure ed_UnitNameChange(Sender: TObject);
    procedure ed_MajorVersionKeyPress(Sender: TObject; var Key: Char);
    procedure FormShow(Sender: TObject);
  private
    fUnitNameChanged: boolean;
    procedure CheckController;
  protected
    procedure OnEnterPage(aPage: TTabSheet; aMovingForward: boolean); override;
    procedure OnLeavePage(aPage: TTabSheet; aMovingForward: boolean); override;
  end;

var
  HYNewPluginLibraryProjectWizardForm: THYNewPluginLibraryProjectWizardForm;

implementation

uses
  ToolsAPI,
  uHYIDETools, uHYWizard;

{$R *.dfm}

{ THYNewPluginLibraryProjectWizardForm }

procedure THYNewPluginLibraryProjectWizardForm.OnEnterPage(aPage: TTabSheet; aMovingForward: boolean);
begin
  inherited;
  if aPage = ts_Controller then begin
    if aMovingForward and (ed_ControllerName.Text = '') then begin
      ed_ControllerName.Text := Values.Values['ProjectName']+'Controller';
      fUnitNameChanged := false;
    end;
    ActiveControl := ed_ControllerName;
    {$IFDEF BDS}
    if ProjectPersonality <> sDelphiPersonality then
      cb_Advanced.Visible := false;
    {$ENDIF}
  end
  else if aPage = ts_FriendlyName then begin
    if aMovingForward and (ed_FriendlyName.Text = '') then begin
      ed_FriendlyName.Text := Values.Values['ProjectName']+'.Library';
    end;
    ActiveControl := ed_FriendlyName;
  end
  else if aPage = ts_Privilege then begin
    ActiveControl := ed_Privilege;
  end
  else if aPage = ts_Description then begin
    ActiveControl := ed_Description;
  end
end;

procedure THYNewPluginLibraryProjectWizardForm.OnLeavePage(aPage: TTabSheet; aMovingForward: boolean);
begin
  inherited;
  if aPage = ts_Controller then begin
    if aMovingForward and (ed_ControllerName.Text <> '') then begin
      Values.Values['ControllerName'] := ed_ControllerName.Text;
      Values.Values['ControllerClassName'] := 'T'+ed_ControllerName.Text;
      Values.Values['ControllerUnitName'] := ed_UnitName.Text;
    end;
    cb_AdvancedClick(nil);
  end
  else if aPage = ts_FriendlyName then begin
    if aMovingForward then begin
      Values.Values['FriendlyName'] := ed_FriendlyName.Text;
      Values.Values['MajorVersion'] := ed_MajorVersion.Text;
      Values.Values['MinorVersion'] := ed_MinorVersion.Text;
    end;
  end
  else if aPage = ts_Privilege then begin
    if aMovingForward then begin
      Values.Values['Privilege'] := CleanPascalString(ed_Privilege.Text);
    end;
  end
  else if aPage = ts_Description then begin
    if aMovingForward then begin
      Values.Values['Description'] := CleanPascalString(ed_Description.Text);
    end;
  end
end;

procedure THYNewPluginLibraryProjectWizardForm.cb_AdvancedClick(Sender: TObject);
begin
  inherited;
  if cb_Advanced.Checked then begin
    NextPage := 3
  end
  else begin
    Values.Values['FriendlyName'] := Values.Values['ProjectName']+'.Library';
    Values.Values['MajorVersion'] := '1';
    Values.Values['MinorVersion'] := '0';
    Values.Values['Privilege'] := QuotedStr(EmptyStr);
    Values.Values['Description'] := QuotedStr(EmptyStr);
    NextPage := 6;
  end;
end;

procedure THYNewPluginLibraryProjectWizardForm.ed_ControllerNameChange(Sender: TObject);
begin
  inherited;
  if not fUnitNameChanged then begin
    ed_UnitName.Text := 'hc'+ed_ControllerName.Text;
    fUnitNameChanged := false;
  end;
  CheckController();
end;

procedure THYNewPluginLibraryProjectWizardForm.ed_UnitNameChange( Sender: TObject);
begin
  inherited;
  fUnitNameChanged := true;
  CheckController();
end;

procedure THYNewPluginLibraryProjectWizardForm.FormShow(Sender: TObject);
begin
  inherited;
  lbl_ControllerExtension.Caption := FixFileExtension(lbl_ControllerExtension.Caption, ProjectPersonality)
end;

procedure THYNewPluginLibraryProjectWizardForm.CheckController;
begin
  btn_Next.Enabled := (ed_ControllerName.Text <> '') and
                      (ed_UnitName.Text <> '') and
                      (ed_ControllerName.Text <> ed_UnitName.Text);

end;

procedure THYNewPluginLibraryProjectWizardForm.ed_FriendlyNameChange(Sender: TObject);
begin
  inherited;
  btn_Next.Enabled := ed_FriendlyName.Text <> '';
end;

procedure THYNewPluginLibraryProjectWizardForm.ed_MajorVersionKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  {$IFDEF DELPHI2009UP}
  if not CharInSet(Key, [#8, '0'..'9']) then Key := #0;
  {$ELSE}
  if not (Key in [#8, '0'..'9']) then Key := #0;
  {$ENDIF}
end;

end.
