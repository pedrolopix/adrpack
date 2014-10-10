unit uHYIDEData;

{$INCLUDE Hydra.inc}

interface

uses
  SysUtils, Classes, ImgList, Controls, Forms, Dialogs,
  uHYModuleManager, uHYIDEManagedInterfaces;

type
  THYIDEData = class(TDataModule)
    iml_Actions: TImageList;
    ModuleManager: THYModuleManager;
    dlg_OpenPas: TOpenDialog;
  private
    fPluginsLoaded: boolean;
  public
    procedure LoadPluginsIfNeeded;
    function GetDotNetToDelphiConverter: IHYConvertDotNetToDelphi;
    function GetDelphiToDotNetConverter: IHYConvertDelphiToDotNetUI;
    function GetLicenseManagement: IHYLicenseManagement;
    class function HasDotNetSupport: boolean;
  end;

var
  HYIDEData: THYIDEData;

implementation
                                                     
uses
  {$IFDEF DELPHI5}uHYD5Helpers,{$ENDIF} uHYIDETools;

{$R *.dfm}

function THYIDEData.GetDelphiToDotNetConverter: IHYConvertDelphiToDotNetUI;
begin
  LoadPluginsIfNeeded();
  result := ModuleManager.CreateInstance('RemObjects.Hydra.IDE.Convert.Converter') as IHYConvertDelphiToDotNetUI;
end;

function THYIDEData.GetDotNetToDelphiConverter: IHYConvertDotNetToDelphi;
begin
  LoadPluginsIfNeeded();
  result := ModuleManager.CreateInstance('RemObjects.Hydra.IDE.Convert.Converter') as IHYConvertDotNetToDelphi;
end;

function THYIDEData.GetLicenseManagement: IHYLicenseManagement;
begin
  LoadPluginsIfNeeded();
  result := ModuleManager.CreateInstance('RemObjects.Hydra.IDE.Licenses.LicenseManagement') as IHYLicenseManagement;
end;

class function THYIDEData.HasDotNetSupport: boolean;
begin
  result := FileExists(IncludeTrailingPathDelimiter(GetHydraNetBaseDir)+'Bin\IDE\RemObjects.Hydra.IDE.Plugins.dll');
end;

procedure THYIDEData.LoadPluginsIfNeeded;
begin
  if fPluginsLoaded then exit;
  ModuleManager.LoadModule(IncludeTrailingPathDelimiter(GetHydraNetBaseDir)+'Bin\IDE\RemObjects.Hydra.IDE.Plugins.dll');
  fPluginsLoaded := true;
end;

initialization
  HYIDEData := THYIDEData.Create(nil);
finalization
  FreeAndNil(HYIDEData);
end.
