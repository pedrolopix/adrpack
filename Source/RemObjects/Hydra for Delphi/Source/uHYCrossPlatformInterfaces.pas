unit uHYCrossPlatformInterfaces;

{ This unit has been automatically created by Hydra. Any changes in this unit might be lost in automatic updates }

interface

uses
  uHYCLRmscorlib_TLB;

type
  IHYCrossPlatformVisualPlugin = interface;
  IHYCrossPlatformNonVisualPlugin = interface;
  IHYCrossPlatformModuleController = interface;
  IHYCrossPlatformHost = interface;
  IHYCrossPlatformInterface = interface;
  IHYCrossPlatformPlugin = interface;

  // Original Name: RemObjects.Hydra.CrossPlatform.IHYCrossPlatformInterface
  IHYCrossPlatformInterface = interface(IDispatch)
  ['{244c2436-050e-4a63-a0b0-a025dbecfa16}']
    // IHYCrossPlatformInterface must remain empty and may not implement any members
  end;

  // Original Name: RemObjects.Hydra.CrossPlatform.IHYCrossPlatformStringList
  IHYCrossPlatformStringList = interface(IHYCrossPlatformInterface)
  ['{db4051fb-6a49-4ca6-920d-42234e1f578f}']
    procedure Add(const aString: WideString); safecall;
    procedure Insert(aIndex: LongInt; const aString: WideString); safecall;
    procedure Remove(aIndex: LongInt); safecall;
    function get_Count: LongInt; safecall;
    function get_Strings(aIndex: LongInt): WideString; safecall;
    procedure set_Strings(aIndex: LongInt; const value: WideString); safecall;
    property Count: LongInt read get_Count;
  end;

  // Original Name: RemObjects.Hydra.CrossPlatform.IHYCrossPlatformHost
  IHYCrossPlatformHost = interface(IHYCrossPlatformInterface)
  ['{c518de62-cedf-47e7-8267-669885ae0949}']
  end;

  // Original Name: RemObjects.Hydra.CrossPlatform.IHYCrossPlatformWrapper
  IHYCrossPlatformWrapper = interface(IHYCrossPlatformInterface)
  ['{13ffb588-663e-4b8a-b81b-811ef2e056ed}']
    procedure CreateInternalInstance(const aPluginType: _Type); safecall;
  end;

  // Original Name: RemObjects.Hydra.CrossPlatform.IHYCrossPlatformPluginDescriptor
  IHYCrossPlatformPluginDescriptor = interface(IHYCrossPlatformInterface)
  ['{de5b5054-ea99-43b3-ac37-46cb98747ed7}']
    function CheckPluginInterface(const aInterface: TGuid): WordBool; safecall;
    function CheckPluginType(const aType: WideString): WordBool; safecall;
    function get_Name: WideString; safecall;
    function get_UserData: WideString; safecall;
    property Name: WideString read get_Name;
    property UserData: WideString read get_UserData;
  end;

  // Original Name: RemObjects.Hydra.CrossPlatform.IHYCrossPlatformModule
  IHYCrossPlatformModule = interface(IHYCrossPlatformInterface)
  ['{52cea3a5-7aaf-4bfa-97e4-7e77a9e086f6}']
    function CreateInstance(const aPluginName: WideString): IHYCrossPlatformPlugin; safecall;
    function GetModuleController: IHYCrossPlatformModuleController; safecall;
    function get_PluginCount: LongInt; safecall;
    function get_Plugin(aIndex: LongInt): IHYCrossPlatformPluginDescriptor; safecall;
    property PluginCount: LongInt read get_PluginCount;
  end;

  // Original Name: RemObjects.Hydra.CrossPlatform.IHYCrossPlatformPlugin
  IHYCrossPlatformPlugin = interface(IHYCrossPlatformInterface)
  ['{092f6e96-04bf-43b6-b400-b6f3fccb5472}']
    function get_Host: IHYCrossPlatformHost; safecall;
    procedure set_Host(const value: IHYCrossPlatformHost); safecall;
    property Host: IHYCrossPlatformHost read get_Host write set_Host;
  end;

  // Original Name: RemObjects.Hydra.CrossPlatform.IHYCrossPlatformVisualPlugin
  IHYCrossPlatformVisualPlugin = interface(IHYCrossPlatformInterface)
  ['{a8f3d290-7f65-476f-b5d8-427b5f6d6a3b}']
    procedure ShowParented(aParentHandle: Integer); safecall;
    procedure SetSize(aWidth: LongInt; aHeight: LongInt); safecall;
    procedure Hide; safecall;
    procedure Show; safecall;
    function HandleKeyboardAccelerator(const aChar: Word): WordBool; safecall;
    function GetDialogCode: LongInt; safecall;
    function GetHandle: LongInt; safecall;
    function ProcessTabKey(const aForward: WordBool): WordBool; safecall;
    function get_Visible: WordBool; safecall;
    procedure set_Visible(value: WordBool); safecall;
    property Visible: WordBool read get_Visible write set_Visible;
  end;

  // Original Name: RemObjects.Hydra.CrossPlatform.IHYCrossPlatformNonVisualPlugin
  IHYCrossPlatformNonVisualPlugin = interface(IHYCrossPlatformInterface)
  ['{45076085-e147-4fef-8fb9-2da3bc22aef2}']
    procedure Start; safecall;
    procedure Stop; safecall;
    procedure Pause; safecall;
    procedure Resume; safecall;
  end;

  // Original Name: RemObjects.Hydra.CrossPlatform.IHYCrossPlatformModuleController
  IHYCrossPlatformModuleController = interface(IHYCrossPlatformInterface)
  ['{65ad4b74-55e9-4a3e-9cde-3730a939c075}']
    function GetSmallImages: Integer; safecall;
    function GetLargeImages: Integer; safecall;
    function get_Host: IHYCrossPlatformHost; safecall;
    procedure set_Host(const value: IHYCrossPlatformHost); safecall;
    property Host: IHYCrossPlatformHost read get_Host write set_Host;
  end;

  // Original Name: RemObjects.Hydra.CrossPlatform.IHYCrossPlatformActions
  IHYCrossPlatformActions = interface(IHYCrossPlatformInterface)
  ['{c2fa49b7-6bf1-4883-abb4-5afe3c925a32}']
    function GetActionImages: LongInt; safecall;
    procedure InvokeAction(const aActionName: WideString); safecall;
    function get_ActionDefintions: WideString; safecall;
    property ActionDefintions: WideString read get_ActionDefintions;
  end;

implementation

end.
