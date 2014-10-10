unit uHYIDEAdjustPackagesForm;

{$INCLUDE Hydra.inc}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls;

type
  THYAdjustPackagesForm = class(TForm)
    Bevel1: TBevel;
    Panel1: TPanel;
    Image1: TImage;
    Label1: TLabel;
    Label2: TLabel;
    ed_Packages: TEdit;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    Label4: TLabel;
    Label5: TLabel;
    rb_Core: TRadioButton;
    rb_RemObjects: TRadioButton;
    rb_Custom: TRadioButton;
    rb_None: TRadioButton;
    Label6: TLabel;
    lbl_RemObjects: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure rb_CoreClick(Sender: TObject);
    procedure rb_RemObjectsClick(Sender: TObject);
    procedure rb_CustomClick(Sender: TObject);
    procedure rb_NoneClick(Sender: TObject);
  private
    { Private declarations }
  public
    class function Execute(aOwner: TComponent; aForce:boolean=false; aDefaultToRemObjects: boolean=false):boolean;
  end;

var
  HYAdjustPackagesForm: THYAdjustPackagesForm;

var
  gEnableRemObjectsSDK: boolean;
  sHydraCore, sRemObjectsCore, sCorePackages, sRemObjectsPackages: string;

implementation

uses
  {$IFDEF DELPHI5}uHYD5Helpers,{$ENDIF} uEWOTAHelpers;

{$R *.dfm}

procedure THYAdjustPackagesForm.FormCreate(Sender: TObject);
begin
  lbl_RemObjects.Enabled := gEnableRemObjectsSDK;
  rb_RemObjects.Enabled := gEnableRemObjectsSDK;
end;

procedure THYAdjustPackagesForm.rb_CoreClick(Sender: TObject);
begin
  ed_Packages.Enabled := false;
  ed_Packages.Text := sCorePackages;
end;

procedure THYAdjustPackagesForm.rb_RemObjectsClick(Sender: TObject);
begin
  ed_Packages.Enabled := false;
  ed_Packages.Text := sRemObjectsPackages;
end;

procedure THYAdjustPackagesForm.rb_CustomClick(Sender: TObject);
begin
  ed_Packages.Enabled := true;
end;

procedure THYAdjustPackagesForm.rb_NoneClick(Sender: TObject);
begin
  ed_Packages.Enabled := false;
  ed_Packages.Text := '';
end;

class function THYAdjustPackagesForm.Execute(aOwner: TComponent; aForce:boolean=false; aDefaultToRemObjects: boolean=false): boolean;

  function RequiredPackagesNeeded: Boolean;
  begin
    with TStringList.Create do try;
      Delimiter := ';';
      DelimitedText := CurrentProject.GetProjectOptions.Values['Packages'];
      {$IFDEF DELPHI5}
      if IndexOf('vcl50') < 0 then Append('vcl50');
      {$ELSE}
      CaseSensitive := False;
      if IndexOf('vcl') < 0 then Append('vcl');
      if IndexOf('rtl') < 0 then Append('rtl');
      {$ENDIF}
      if IndexOf(sHydraCore) < 0 then Append(sHydraCore);
      if aDefaultToRemObjects then
        if IndexOf(sRemObjectsCore) < 0 then Append(sRemObjectsCore);
      Result := DelimitedText <> CurrentProject.GetProjectOptions.Values['Packages'];
      if Result then
        CurrentProject.GetProjectOptions.Values['Packages'] := DelimitedText;
    finally
      Free;
    end;
  end;

begin
  result := true; { in case settings are alright and exit early }

  if not aForce then begin
    CurrentProject.GetProjectOptions.Values['UsePackages'] := True;
    if not RequiredPackagesNeeded then Exit;
  end;

  with self.Create(aOwner) do try

    ed_Packages.Text := CurrentProject.GetProjectOptions.Values['Packages'];

    { Set dialog based on current settings }
    if not CurrentProject.GetProjectOptions.Values['UsePackages'] then begin
      rb_None.Checked := true;
    end
    else if SameText(ed_Packages.Text, sCorePackages) then begin
      if (not aDefaultToRemObjects) then begin
        rb_Core.Checked := true;
      end
      else begin
        rb_RemObjects.Checked := true;
      end;
    end
    else if SameText(ed_Packages.Text, sRemObjectsPackages) then begin
      rb_RemObjects.Checked := true;
    end
    else begin
      rb_Custom.Checked := true;
    end;

    result := ShowModal() = idOk;
    if result then begin
      if rb_None.Checked then begin
        CurrentProject.GetProjectOptions.Values['UsePackages'] := False;
        CurrentProject.GetProjectOptions.Values['Packages'] := '';
      end
      else begin
        CurrentProject.GetProjectOptions.Values['UsePackages'] := True;
        CurrentProject.GetProjectOptions.Values['Packages'] := ed_Packages.Text;
      end;
    end;
  finally
    Free();
  end;
end;

initialization
  sHydraCore := 'Hydra_Core_D' + IntToStr(GetDelphiVersion);
  sRemObjectsCore := 'RemObjects_Core_D' + IntToStr(GetDelphiVersion);

  {$IFDEF DELPHI5}
  sCorePackages := 'vcl50;' + sHydraCore;
  {$ELSE}
  sCorePackages := 'vcl;rtl;' + sHydraCore;
  {$ENDIF}
  sRemObjectsPackages := sCorePackages + ';' + sRemObjectsCore;

end.
