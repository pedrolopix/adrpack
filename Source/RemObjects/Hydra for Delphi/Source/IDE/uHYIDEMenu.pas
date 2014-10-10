unit uHYIDEMenu;

{$I Hydra.inc}

interface

uses
  {$IFDEF DELPHI5}DsgnIntf, {$ENDIF}
  {$IFDEF DELPHI6UP}DesignIntf, DesignEditors, {$ENDIF}
  Classes, Windows, SysUtils, Forms, Menus, Contnrs, ComObj, ToolsApi, Graphics,
  uEWMenuManager;

type
  { THYMenuWizard }
  THYMenuWizard = class(TInterfacedObject, IOTAWizard, IOTANotifier)
  private
    fHYMenu: TEWMenu;

  protected
    { Misc }
    procedure CreateMenuItems;
    procedure OnAdjustPackages(Sender: TObject);
    procedure OnImportAssemblies(Sender: TObject);
    procedure OnDownloadLicense(Sender: TObject);
    {$IFDEF BDS}
    procedure OnImportDelphiCode(Sender: TObject);
    {$ENDIF}

    procedure OnMenuPopup(Sender: TObject);

    { IOTANotifier}
    procedure AfterSave;
    procedure BeforeSave;
    procedure Destroyed;
    procedure Execute;
    procedure Modified;

    { IOTAWizard }
    function GetState: TWizardState;
    function GetIDString: string;
    function GetName: string;

  public

    constructor Create;
    destructor Destroy; override;
  end;

procedure Register;

implementation

uses
  ShellAPI, Controls, Registry, Dialogs,
  uEWOTAHelpers, uHYIDEData, uHYIDEAdjustPackagesForm,
  uHYIDEImportDotNetAssembliesForm, uHYIDEManagedInterfaces, uHYIDETools;

{$R Resources.BDS.res}

procedure RegisterAboutInfo;
begin
  {$IFDEF BDS}
  {$IFDEF BDS3}
  SplashScreenServices.AddPluginBitmap('RemObjects Hydra 3.0', LoadBitmap(HInstance, 'SPLASH2005'));
  {$ELSE}
    {$IFDEF BDS4}
      SplashScreenServices.AddPluginBitmap('RemObjects Hydra 3.0', LoadBitmap(HInstance, 'SPLASH2006'));
    {$ELSE}  
      SplashScreenServices.AddPluginBitmap('RemObjects Hydra 3.0', LoadBitmap(HInstance, 'SPLASH2007'));
    {$ENDIF}
  {$ENDIF}
  (BorlandIDEServices as IOTAAboutBoxServices).AddPluginInfo('RemObjects Hydra 3.0', 'RemObjects Hydra 3.0.'#13#10'Copyright 2002-2008 RemObjects Software, LLC.'#13#10'All rights reserved.'#13#10'http://www.remobjects.com/hy.', LoadBitmap(HInstance, 'ABOUT'));
  {$ENDIF BDS}
end;

procedure Register;
begin
  RegisterAboutInfo;
  RegisterPackageWizard(THYMenuWizard.Create);
end;

{ THYMenuWizard }

constructor THYMenuWizard.Create;
begin
  inherited Create;
  CreateMenuItems;
end;

destructor THYMenuWizard.Destroy;
begin
  if Assigned(fHYMenu) then begin
    MenuManager.DestroyMenu(fHYMenu);
  end;
  FreeAndNil(fHYMenu);
end;

function THYMenuWizard.GetIDString: string;
begin
  Result := 'RemObejcts.Hydra.MenuWizard'
end;

function THYMenuWizard.GetName: string;
begin
  Result := GetIDString;
end;

// The following are stubs that Delphi never calls.
procedure THYMenuWizard.AfterSave;
begin
end;

procedure THYMenuWizard.BeforeSave;
begin
end;

procedure THYMenuWizard.Destroyed;
begin
end;

procedure THYMenuWizard.Execute;
begin
end;

function THYMenuWizard.GetState: TWizardState;
begin
  Result := [];
end;

procedure THYMenuWizard.Modified;
begin
end;

procedure THYMenuWizard.CreateMenuItems;
var
  lItem     : TEWMenuItem;
  lCaption: string;
begin

  lCaption := 'H&ydra';
  with TRegistry.Create(KEY_READ) do try
    RootKey := HKEY_CURRENT_USER;
    if OpenKey('\Software\RemObjects\Hydra for Delphi\IDE Integration', False) then
      if ValueExists('Menu Caption') then
        lCaption := ReadString('Menu Caption');
  finally
    Free;
  end;

  fHYMenu := MenuManager.CreateMenu(lCaption);
  fHYMenu.OnPopup := OnMenuPopup;

  if HYIDEData.HasDotNetSupport then begin
    lItem := fHYMenu.CreateMenuItem('Import Interfaces from .NET Assemblies', -1, [pDelphiWin32]);
    lItem.MenuItem.OnClick := OnImportAssemblies;
    lItem.SetGlyph(HYIDEData.iml_Actions, 1);

    {$IFDEF BDS}
    lItem := fHYMenu.CreateMenuItem('Import Interfaces from Delphi/Win32 unit', -1, [pDelphiDotNet, pCSharpDotNet, pVisualBasicDotNet]);
    lItem.MenuItem.OnClick := OnImportDelphiCode;
    lItem.SetGlyph(HYIDEData.iml_Actions, 1);
    {$ENDIF}

    fHYMenu.CreateMenuItem('-', -1, [pDelphiWin32]);
  end;

  lItem := fHYMenu.CreateMenuItem('Hydra Package Settings', -1, [pDelphiWin32]);
  lItem.MenuItem.OnClick := OnAdjustPackages;
  lItem.SetGlyph(HYIDEData.iml_Actions, 0);

  if HYIDEData.HasDotNetSupport then begin
    fHYMenu.CreateMenuItem('-', -1, [pDelphiWin32]);

    lItem := fHYMenu.CreateMenuItem('Download Hydra License', -1, [pDelphiDotNet, pCSharpDotNet, pVisualBasicDotNet, pDelphiWin32]);
    lItem.MenuItem.OnClick := OnDownloadLicense;
    lItem.SetGlyph(HYIDEData.iml_Actions, 2);
  end;
end;

procedure THYMenuWizard.OnAdjustPackages(Sender: TObject);
begin
  if CurrentProject <> nil then
    THYADjustPackagesForm.Execute(Application,true);
end;

procedure THYMenuWizard.OnDownloadLicense(Sender: TObject);
begin
  HYIDEData.GetLicenseManagement.ShowLicenseDownloadDialog();
end;

procedure THYMenuWizard.OnImportAssemblies(Sender: TObject);
begin
  if CurrentProject <> nil then
    THYIDEImportDotNetAssembliesForm.Execute(Application);
end;

{$IFDEF BDS}
procedure THYMenuWizard.OnImportDelphiCode(Sender: TObject);
var
  lConverter: IHYConvertDelphiToDotNetUI;
  lCode: string;
begin
  if CurrentProject <> nil then begin
    if HYIDEData.dlg_OpenPas.Execute() then begin
      lConverter := HYIDEData.GetDelphiToDotNetConverter();
      lCode := lConverter.ConvertUnit(HYIDEData.dlg_OpenPas.FileName, CurrentProject.GetProjectOptions.Values['DefaultNamespace'], LanguageFromPersonalityEx(CurrentProject));

      if lCode <> '' then begin
        AddOrReplaceNamedModule(CurrentProject, ExtractFileName(FixFileExtension(ChangeFileExt(HYIDEData.dlg_OpenPas.FileName,'_Import.pas'), CurrentProject.Personality)), lCode);
      end;

    end;
  end;
end;
{$ENDIF}

procedure THYMenuWizard.OnMenuPopup(Sender: TObject);
begin

end;

end.
