unit uHYNewPluginWizard;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms,
  Dialogs, uHYWizard, StdCtrls, Buttons, ComCtrls, ExtCtrls;

type
  THYNewPluginWizardForm = class(THYWizardForm)
    Label13: TLabel;
    ts_Name: TTabSheet;
    ts_Privilege: TTabSheet;
    Label17: TLabel;
    Label18: TLabel;
    Label20: TLabel;
    Label19: TLabel;
    ed_Name: TEdit;
    Label24: TLabel;
    ed_MajorVersion: TEdit;
    ed_MinorVersion: TEdit;
    Label25: TLabel;
    Label23: TLabel;
    Label26: TLabel;
    Label28: TLabel;
    ed_Privilege: TEdit;
    Label29: TLabel;
    ts_Description: TTabSheet;
    Label30: TLabel;
    Label31: TLabel;
    ed_Description: TMemo;
    Label27: TLabel;
    ts_UserData: TTabSheet;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    ed_UserData: TEdit;
    Label10: TLabel;
    ts_Type: TTabSheet;
    rb_NonVisualPlugin: TRadioButton;
    Label11: TLabel;
    rb_VisualPlugin: TRadioButton;
    Label12: TLabel;
    rb_RemoteServicePlugin: TRadioButton;
    lbl_RemoteServicePlugin: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    lbl_RemoteServicePlugin2: TLabel;
    cb_Advanced: TCheckBox;
    procedure cb_AdvancedClick(Sender: TObject);
  private
    procedure SetEnableRemoteServicePlugin(const Value: boolean);
    { Private declarations }
  protected
    procedure OnEnterPage(aPage: TTabSheet; aMovingForward: boolean); override;
    procedure OnLeavePage(aPage: TTabSheet; aMovingForward: boolean); override;
  public
    property EnableRemoteServicePlugin:boolean write SetEnableRemoteServicePlugin;
  end;

var
  HYNewPluginWizardForm: THYNewPluginWizardForm;

implementation

uses
  ToolsAPI;

{$R *.dfm}

{ THYWizardForm1 }

procedure THYNewPluginWizardForm.cb_AdvancedClick(Sender: TObject);
begin
  inherited;
  if cb_Advanced.Checked then begin
    NextPage := 3
  end
  else begin
    Values.Values['Privilege'] := QuotedStr(EmptyStr);
    Values.Values['UserData'] := QuotedStr(EmptyStr);
    Values.Values['Description'] := QuotedStr(EmptyStr);
    NextPage := 6;
  end;
end;

procedure THYNewPluginWizardForm.OnEnterPage(aPage: TTabSheet;
  aMovingForward: boolean);
begin
  inherited;
  if aPage = ts_Type then begin
    ActiveControl := rb_NonVisualPlugin;
  end
  else if aPage = ts_Name then begin
    if ed_Name.Text = '' then begin
      ed_Name.Text := 'New'+Values.Values['PluginType']+'Plugin';
    end;
    ActiveControl := ed_Name;
    {$IFDEF BDS}
    if ProjectPersonality <> sDelphiPersonality then
      cb_Advanced.Visible := false;
    {$ENDIF}
  end
  else if aPage = ts_Privilege then begin
    ActiveControl := ed_Privilege;
  end
  else if aPage = ts_UserData then begin
    ActiveControl := ed_UserData;
  end
  else if aPage = ts_Description then begin
    ActiveControl := ed_Description
  end
end;

procedure THYNewPluginWizardForm.OnLeavePage(aPage: TTabSheet;
  aMovingForward: boolean);
begin
  inherited;
  if aPage = ts_Type then begin
    if rb_NonVisualPlugin.Checked then begin
      Values.Values['PluginType'] := 'NonVisual';
    end
    else if rb_VisualPlugin.Checked then begin
      Values.Values['PluginType'] := 'Visual';
    end
    else if rb_RemoteServicePlugin.Checked then begin
      Values.Values['PluginType'] := 'RemoteService';
      NextPage := ts_Finish.PageIndex;
    end
  end
  else if aPage = ts_Name then begin
    if aMovingForward then begin
      Values.Values['PluginName'] := ed_Name.Text;
      Values.Values['PluginClass'] := 'T'+ed_Name.Text;
      Values.Values['MajorVersion'] := ed_MajorVersion.Text;
      Values.Values['MinorVersion'] := ed_MinorVersion.Text;
    end;
    cb_AdvancedClick(nil);
  end
  else if aPage = ts_Privilege then begin
    if aMovingForward then begin
      Values.Values['Privilege'] := CleanPascalString(ed_Privilege.Text);
    end;
  end
  else if aPage = ts_UserData then begin
    if aMovingForward then begin
      Values.Values['UserData'] := CleanPascalString(ed_UserData.Text);
    end;
  end
  else if aPage = ts_Description then begin
    if aMovingForward then begin
      Values.Values['Description'] := CleanPascalString(ed_Description.Text);
    end;
  end
end;

procedure THYNewPluginWizardForm.SetEnableRemoteServicePlugin(const Value: boolean);
begin
  rb_RemoteServicePlugin.Enabled := Value;
  lbl_RemoteServicePlugin.Enabled := Value;
  lbl_RemoteServicePlugin2.Enabled := Value;
  lbl_RemoteServicePlugin2.Visible := not Value;
end;

end.
