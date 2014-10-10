unit uESPServiceTools;

{----------------------------------------------------------------------------}
{ RemObjects EWF Server Pack 2.0 - Core Library
{
{ compiler: Delphi 6 and up
{ platform: Win32
{
{ (c)opyright RemObjects Software. All rights reserved.
{
{ Using this code requires a valid license of RemObjects EWF Server Pack 2.0
{ which can be obtained at http://www.remobjects.com.
{----------------------------------------------------------------------------}

{$INCLUDE EWFServerPack.inc}

interface

uses
  SysUtils, Classes, Windows, SvcMgr, WinSvc;

type
  TESPService = class(TService)
  private
  protected
    procedure Start(Sender: TService; var Started: boolean);
    procedure Stop(Sender: TService; var Stopped: boolean);

    procedure Execute(Sender: TService);
  public
    function GetServiceController: TServiceController; override;

    constructor CreateNew(AOwner: TComponent; Dummy: integer = 0); override;

    procedure CreateForm(InstanceClass: TComponentClass; var Reference);
    procedure Run;
  published
  end;

function ESPStartService(DisplayName: string): Boolean;
function ESPIsService: boolean;

var
  ESPService: TESPService;

implementation

var
  FIsService: boolean;
  FServiceName: string;
  FDisplayName: string;

procedure ServiceController(CtrlCode: dword); stdcall;
begin
  ESPService.Controller(CtrlCode);
end;

function TESPService.GetServiceController: TServiceController;
begin
  result := ServiceController;
end;

procedure TESPService.CreateForm(InstanceClass: TComponentClass; var Reference);
begin
  SvcMgr.Application.CreateForm(InstanceClass, Reference);
end;

procedure TESPService.Run;
begin
  SvcMgr.Application.Run;
end;

constructor TESPService.CreateNew(AOwner: TComponent; Dummy: integer);
begin
  inherited;
  AllowPause := False;
  Interactive := True;
  DisplayName := FDisplayName;
  Name := FServiceName;
  OnStart := Start;
  OnStop := Stop;
end;

procedure TESPService.Start(Sender: TService; var Started: boolean);
begin
  Started := True;
end;

procedure TESPService.Execute(Sender: TService);
begin
  while not Terminated do
    ServiceThread.ProcessRequests(True);
end;

procedure TESPService.Stop(Sender: TService; var Stopped: boolean);
begin
  Stopped := True;
end;

function ESPIsService: boolean;
begin
  Result := FIsService;
end;

function ESPStartService(DisplayName: string): Boolean;
var
  Mgr, Svc: Integer;
  UserName, ServiceStartName: string;
  Config: Pointer;
  Size: DWord;
  n: integer;
begin
  FDisplayName := DisplayName;
  FServiceName := DisplayName;

  for n := 1 to Length(FServiceName) do
    if FServiceName[n] = ' ' then
      FServiceName[n] := '_';

  FIsService := FindCmdLineSwitch('install', ['-', '\', '/'], True) or
    FindCmdLineSwitch('uninstall', ['-', '\', '/'], True);

  if FIsService then
  begin
    SvcMgr.Application.Initialize;
    ESPService := TESPService.CreateNew(SvcMgr.Application, 0);
    Result := True;
    Exit;
  end;

  Mgr := OpenSCManager(nil, nil, SC_MANAGER_ALL_ACCESS);
  if Mgr <> 0 then
  begin
    Svc := OpenService(Mgr, PChar(FServiceName), SERVICE_ALL_ACCESS);
    FIsService := Svc <> 0;
    if FIsService then
    begin
      QueryServiceConfig(Svc, nil, 0, Size);
      Config := AllocMem(Size);
      try
        QueryServiceConfig(Svc, Config, Size, Size);
        ServiceStartName := PQueryServiceConfig(Config)^.lpServiceStartName;
        if CompareText(ServiceStartName, 'LocalSystem') = 0 then
          ServiceStartName := 'SYSTEM';
      finally
        Dispose(Config);
      end;
      CloseServiceHandle(Svc);
    end;
    CloseServiceHandle(Mgr);
  end;

  if FIsService then
  begin
    Size := 256;
    SetLength(UserName, Size);
    GetUserName(PChar(UserName), Size);
    SetLength(UserName, StrLen(PChar(UserName)));
    FIsService := CompareText(UserName, ServiceStartName) = 0;
  end;

  Result := FIsService;

  if FIsService then
  begin
    SvcMgr.Application.Initialize;
    ESPService := TESPService.CreateNew(SvcMgr.Application, 0);
  end;
end;

end.

