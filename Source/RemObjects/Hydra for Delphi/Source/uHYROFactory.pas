unit uHYROFactory;

interface

uses
  uHYIntf, uHYPluginFactories, uROServerIntf, uROServer;

type
  THYServicePluginFactory = class(THYPluginFactory)
  private
    fROFactory: IROClassFactory;

  protected

  public
    constructor Create(ModuleInstance: Cardinal;
                       const aRemObjectsClassFactory: IROClassFactory;
                       aMajorVersion: integer = 1;
                       aMinorVersion: integer = 0;
                       const aDescription: string = '';
                       const aUserData: string = '');
    destructor Destroy; override;

    procedure CreateInstance(const aHost: IHYHost; out anInstance: IInterface); override;
  end;

  THYUnmanagedServicePluginDescriptor = class(THYUnmanagedPluginDescriptor)
  public
    constructor Create(aRemObjectsClassFactory: IROClassFactory;
                       aMajorVersion, aMinorVersion: integer;
                       const aDescription, aUserData: string);
    function CheckPluginInterface(const anIID: TGUID): boolean; override;
    function CheckPluginType(const aType: string): WordBool; override;
  end;

  THYROFactory = THYServicePluginFactory; // for v2.0 code compatibility

implementation

uses
  SysUtils;

{ THYROFactory }

constructor THYServicePluginFactory.Create(ModuleInstance: Cardinal;
  const aRemObjectsClassFactory: IROClassFactory; aMajorVersion,
  aMinorVersion: integer; const aDescription,
  aUserData: string);
begin
  fROFactory := aRemObjectsClassFactory;

  inherited Create(ModuleInstance, fROFactory.InterfaceName,
    nil, THYUnmanagedServicePluginDescriptor.Create(fROFactory, aMajorVersion, aMinorVersion, aDescription, aUserData));
end;

destructor THYServicePluginFactory.Destroy;
begin
  UnRegisterClassFactory(fROFactory);
  fROFactory := NIL;
  inherited;
end;

procedure THYServicePluginFactory.CreateInstance(const aHost: IHYHost; out anInstance: IInterface);
begin
  raise Exception.Create('Cannot create instances of RemObjects SDK Service Plugins.')
end;

{ THYUnmanagedServicePluginDescriptor }

function THYUnmanagedServicePluginDescriptor.CheckPluginType(const aType: string): WordBool;
begin
  result := LowerCase(aType) = 'service;'
end;

constructor THYUnmanagedServicePluginDescriptor.Create(
  aRemObjectsClassFactory: IROClassFactory; aMajorVersion,
  aMinorVersion: integer; const aDescription,
  aUserData: string);
begin
  inherited Create(nil, aRemObjectsClassFactory.InterfaceName, aMajorVersion, aMinorVersion, '', aDescription, aUserData);
end;

function THYUnmanagedServicePluginDescriptor.CheckPluginInterface(const anIID: TGUID): boolean;
begin
  result := false;
end;

end.
