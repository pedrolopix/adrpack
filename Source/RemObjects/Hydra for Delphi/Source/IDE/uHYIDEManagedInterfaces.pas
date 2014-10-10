unit uHYIDEManagedInterfaces;

interface

uses
  uHYCrossPlatformInterfaces;

type
  IHYConvertDotNetToDelphi = interface;

  // Original Name: RemObjects.Hydra.IDE.Convert.IHYConvertDotNetToDelphi
  IHYConvertDotNetToDelphi = interface(IHYCrossPlatformInterface)
  ['{634a9159-84ef-4a4d-91e4-70573732f397}']
    function GetAssemblyInterfaceList(const aName: WideString; const aReferenceSearchPath: WideString): WideString; safecall;
    function GetAssemblyInterfaceWarnings(const aName: WideString; const aReferenceSearchPath: WideString): WideString; safecall;
    function GetUnitNameFromAssemblyName(aName: WideString): WideString; safecall;
    function ConvertAssembly(const aName: WideString; const aInterfaceList: WideString; const aReferenceSearchPath: WideString): WideString; safecall;
  end;

  // Original Name: RemObjects.Hydra.IDE.Convert.IHYConvertDelphiToDotNetUI
  IHYConvertDelphiToDotNetUI = interface(IHYCrossPlatformInterface)
  ['{814215f0-6d3e-4bac-9281-c4df3c91f64b}']
    function ConvertUnit(const aUnitName: WideString; const aTargetNamespace: WideString; const aLanguage: WideString): WideString; safecall;
  end;

  // Original Name: RemObjects.Hydra.IDE.IHYLicenseManagement
  IHYLicenseManagement = interface(IHYCrossPlatformInterface)
  ['{a04839b3-3028-4e52-9029-7fce9fb7c35b}']
    procedure ShowLicenseDownloadDialog; safecall;
    function IsTrial: WordBool; safecall;
  end;

implementation

end.

