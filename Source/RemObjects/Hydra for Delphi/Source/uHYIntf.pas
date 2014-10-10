unit uHYIntf;

{$INCLUDE Hydra.inc}

interface

uses
  {$IFDEF MSWINDOWS}
  Classes, Controls, ActnList, ImgList, Graphics, Forms;
  {$ENDIF MSWINDOWS}
  {$IFDEF LINUX}
  Classes, QControls, QActnList, QImgList, QGraphics, QForms;
  {$ENDIF LINUX}

type
  { Misc. }
  THYPluginType = (ptNonVisual, ptVisual, ptService, ptUnknown);
  IHYPlugin = interface;

  THYReferenceCountOperation = (rcoAddRef, rcoReleaseRef);
  THYReferenceCountChangeEvent = procedure(Sender: TObject; NewReferenceCount: integer; Operation: THYReferenceCountOperation) of object;

  { THYBaseDescriptor }
  THYBaseDescriptor = class(TPersistent)
  private
    fName: string;
    fMajorVersion: integer;
    fMinorVersion: integer;
    fDescription: string;
    fUserData: string;
    fRequiredPrivilege: string;

  public
    constructor Create; overload;
    constructor Create(const aName: string;
                       aMajorVersion, aMinorVersion: integer;
                       const aRequiredPrivilege, aDescription, aUserData: string); overload;

    destructor Destroy; override;

    procedure Assign(Source: TPersistent); override;

  published
    property Name: string read fName write fName;
    property MajorVersion: integer read fMajorVersion write fMajorVersion;
    property MinorVersion: integer read fMinorVersion write fMinorVersion;
    property Description: string read fDescription write fDescription;
    property UserData: string read fUserData write fUserData;
    property RequiredPrivilege: string read fRequiredPrivilege write fRequiredPrivilege;
  end;

  { IHYObjectReference }
  IHYObjectReference = interface
  ['{80BA0799-D1A0-4875-9CA0-15AF1F10CCE7}']
    function GetRefObject: TObject;

    procedure SetProperty(const aName: string; const aPropertyValue: variant);
    function GetProperty(const aName: string): variant;

    procedure DestroyObject;

    property RefObject: TObject read GetRefObject;
    property Properties[const aName: string]: variant read GetProperty write SetProperty;
  end;

  { IHYUpdateableController }
  IHYUpdateableController = interface
  ['{50D81625-41A8-4AAC-8F96-F8CBDD91AFA4}']
    function GetIsUpdating: boolean;

    procedure BeginUpdate(const aGUID: TGUID);
    procedure EndUpdate(const aGUID: TGUID);
    procedure DeleteUpdates(const aGUID: TGUID);

    function GetUpdateCount(const aGUID: TGUID): integer;

    procedure AddReference(const anItem: IHYObjectReference);

    property IsUpdating: boolean read GetIsUpdating;
  end;

  { IHYControl }
  IHYControl = interface(IHYObjectReference)
  ['{5E69BBED-4666-480D-88DD-C793C10AA7A1}']
    function GetAction: TBasicAction;
    procedure SetAction(Value: TBasicAction);
    function GetCaption: string;
    procedure SetCaption(const Value: string);
    function GetIndex: integer;

    property Caption: string read GetCaption write SetCaption;
    property Action: TBasicAction read GetAction write SetAction;
    property Index: integer read GetIndex;
  end;

  { IHYSubImageList }
  IHYSubImageList = interface
  ['{5EC5C656-F453-4FBD-AD42-9B7D3D5872D4}']
    function GetImages: TCustomImageList;
    procedure SetImages(Value : TCustomImageList);

    property Images: TCustomImageList read GetImages write SetImages;
  end;

  { IHYImage }
  IHYImage = interface
  ['{6DA88B7F-B513-4A45-AB59-9BED35A5598A}']
    function GetImage: TBitmap;
    
    property Image: TBitmap read GetImage;
  end;

  { IHYMenuItem }
  IHYMenuItem = interface(IHYControl)
  ['{CBDFFE7A-5F69-46C1-B0C7-687D41D2EC11}']
    function GetItems(Index: integer): IHYMenuItem;
    function GetCount: integer;

    function Insert(anIndex: integer; anAction: TBasicAction): IHYMenuItem; overload;
    function Insert(anIndex: integer; const aCaption: string): IHYMenuItem; overload;
    function Add(anAction: TBasicAction): IHYMenuItem; overload;
    function Add(const aCaption: string): IHYMenuItem; overload;

    function InsertMenu(anIndex: integer; const aCaption: string): IHYMenuItem;
    function AddMenu(const aCaption: string): IHYMenuItem;

    function InsertSeparator(anIndex: integer): IHYMenuItem;
    function AddSeparator: IHYMenuItem;

    procedure Delete(Index: integer);

    function FindMenuItem(const aCaption: string): IHYMenuItem;
    function MenuItemByCaption(const aCaption: string): IHYMenuItem;

    property Items[Index: integer]: IHYMenuItem read GetItems; default;
    property Count: integer read GetCount;
  end;

  { IHYMenuController }
  IHYMenuController = interface(IHYUpdateableController)
  ['{EC0FC315-7AD9-4B2E-8CD0-17726319AA7E}']
    function GetItems: IHYMenuItem;

    property Items: IHYMenuItem read GetItems;
  end;

  { IHYToolbarItem }
  IHYToolbarItem = interface(IHYControl)
  ['{745E9DC0-3DA1-4517-8657-2016EEE33480}']
  end;

  { IHYToolbar }
  IHYToolbar = interface(IHYObjectReference)
  ['{0BEFBFB0-C4A0-492D-96C8-B102181A6F93}']
    function GetRow: integer;
    procedure SetRow(Value: integer);

    function GetLeft: integer;
    procedure SetLeft(Value: integer);

    function GetTop: integer;
    procedure SetTop(Value: integer);

    function GetDockable: boolean;

    function GetShowHint: boolean;
    procedure SetShowHint(Value: boolean);

    function GetItems(Index: integer): IHYToolbarItem;
    function GetCount: integer;
    function GetIsModifying: boolean;

    function Insert(anIndex: integer; anAction: TBasicAction): IHYToolbarItem;
    function Add(anAction: TBasicAction): IHYToolbarItem;
    
    procedure InsertSeparator(anIndex: integer);
    procedure AddSeparator;

    procedure BeginModify;
    procedure EndModify;

    property Items[Index: integer]: IHYToolbarItem read GetItems; default;
    property Count: integer read GetCount;

    property IsModifying: boolean read GetIsModifying;

    property Row: integer read GetRow write SetRow;
    property Left: integer read GetLeft write SetLeft;
    property Top: integer read GetTop write SetTop;

    property Dockable: boolean read GetDockable;
    property ShowHint: boolean read GetShowHint write SetShowHint;
  end;

  { IHYToolbarController }
  IHYToolbarController = interface(IHYUpdateableController)
  ['{3CD82C84-97EF-48DC-BD82-004B77973877}']
    function GetItems(Index: integer): IHYToolbar;
    function GetCount: integer;

    function Insert(const aName: string; anIndex: integer): IHYToolbar;
    function Add(const aName: string): IHYToolbar;

    property Items[Index: integer]: IHYToolbar read GetItems; default;
    property Count: integer read GetCount;
  end;

  { IHYHost }
  IHYHost = interface
  ['{2862E2A4-F1BA-40D3-A9FA-AEE0B18123C0}']
    function GetHostParameters: TStrings;
    procedure SetHostParameters(Value : TStrings);

    function GetInstanceCount: integer;
    function GetInstances(Index: integer): IHYPLugin;

    function GetToolbarController: IHYToolbarController;
    function GetMenuController: IHYMenuController;

    function GetForm: TForm;

    procedure SendMessage(const Sender: IHYPLugin; aMessageID: integer; const aMessageData: pointer); {$IFDEF DELPHI6UP}deprecated;{$ENDIF}

    property HostParameters: TStrings read GetHostParameters write SetHostParameters;

    { Plugin instances }
    property Instances[Index: integer]: IHYPLugin read GetInstances;
    property InstanceCount: integer read GetInstanceCount;

    { User interface }
    property ToolbarController: IHYToolbarController read GetToolbarController;
    property MenuController: IHYMenuController read GetMenuController;
    property Form: TForm read GetForm;
  end;

  { IHYHostAware }
  IHYHostAware = interface
  ['{C43FD40D-2E4F-4AAF-A027-4B2A7D2A2171}']
    function GetHostParameters: TStrings;
    procedure SetHostParameters(Value : TStrings);
    procedure SetHost(const Value: IHYHost);
    function GetHost: IHYHost;

    property Host: IHYHost read GetHost write SetHost;
    property HostParameters: TStrings read GetHostParameters write SetHostParameters;
  end;

  THYHostSetEvent = procedure(const Sender: IHYHostAware; const aHost: IHYHost) of object;
  THYHostParametersChangeEvent = procedure(const aHost: IHYHost; aParameters: TStrings) of object;

  { IHYModuleController }
  IHYModuleController = interface(IHYHostAware)
  ['{F1AABC9C-C23D-4EEE-85AA-9B4BB1CD6AA9}']
  end;

  { IHYHostAware }
  IHYPlugin = interface(IHYHostAware)
  ['{9EF37076-CAA4-4C71-8EF4-590B0A3A718B}']
    function GetInstanceID: integer;

    function GetObject: TObject;
    function GetPluginActions: TActionList;

    property InstanceID: integer read GetInstanceID;
    property PluginActions: TActionList read GetPluginActions;
  end;

  { IHYVisualPlugin }
  IHYVisualPlugin = interface(IHYPlugin)
  ['{CF712FAF-8E6E-4055-90F4-51AE27AA1EC3}']
    function GetVisible: boolean;
    procedure SetVisible(Value: boolean);

    procedure ShowParented(aParent: TWinControl);

    procedure Hide;
    procedure Show;

    property Visible: boolean read GetVisible write SetVisible;
  end;

  { IHYNonVisualPlugin }
  IHYNonVisualPlugin = interface(IHYPlugin)
  ['{939E27F7-8052-444F-BA2A-76F4AD1C6784}']
    procedure Start;
    procedure Stop;
    procedure Pause;
    procedure Resume;
    procedure ResetRefCount;
    procedure MyFree;
  end;

  { IHYServicePlugin }
  IHYServicePlugin = interface(IHYPlugin)
  ['{F5159282-B34D-45C5-BB39-23DA4869E769}']
  end;

implementation

uses
  {$IFDEF Hydra_Trial}Dialogs,{$ENDIF Hydra_Trial}
  {$IFDEF MSWINDOWS}Windows,{$ENDIF} SysUtils, uHYRes;

{ THYBaseDescriptor }

constructor THYBaseDescriptor.Create;
begin
  inherited Create;
end;

constructor THYBaseDescriptor.Create(const aName: string;
                       aMajorVersion, aMinorVersion: integer;
                       const aRequiredPrivilege, aDescription, aUserData: string);
begin
  inherited Create;

  fRequiredPrivilege := aRequiredPrivilege;
  fName:= aName;
  fMajorVersion:= aMajorVersion;
  fMinorVersion:= aMinorVersion;
  fDescription:= aDescription;
  fUserData := aUserData; 
end;

destructor THYBaseDescriptor.Destroy;
begin
  inherited;
end;

procedure THYBaseDescriptor.Assign(Source: TPersistent);
var src: THYBaseDescriptor;
begin
  if (Source is THYBaseDescriptor) then begin
    src := THYBaseDescriptor(Source);

    Name := src.Name;
    MajorVersion := src.MajorVersion;
    MinorVersion := src.MinorVersion;
    Description := src.Description;
    RequiredPrivilege := src.RequiredPrivilege;
  end
  else inherited;
end;

{$IFDEF Hydra_Trial}
{$INCLUDE Hydra_Trial.inc}
{$ENDIF Hydra_Trial}
end.
