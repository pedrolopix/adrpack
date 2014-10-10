unit uESPService;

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

uses Classes, SvcMgr,
  uESPCore, uESPConfig;

type
  TESPService = class(TService)
  private
    fServer: TESPEWFServer;
    fConfig: TESPConfig;
    procedure SetServer(const Value: TESPEWFServer);
    procedure SetConfig(const Value: TESPConfig);
    procedure ApplyConfig;
  protected
    procedure DoStart; override;
    function DoStop: Boolean; override;
    function DoPause: Boolean; override;
    function DoContinue: Boolean; override;
    procedure Notification(iComponent: TComponent; iOperation: TOperation); override;
  public
    constructor Create(iOwner: TComponent); override;
    destructor Destroy; override;

    procedure LoadConfigFromFile(const iFilename: string = '');
    procedure SaveConfigToFile(const iFilename: string = '');

  published
    property Server: TESPEWFServer read fServer write SetServer;

    { ToDo: if config properties are changed, we must me notified and
            do an ApplyCongfig }
    property Config: TESPConfig read fConfig write SetConfig;
  end;

implementation

uses SysUtils, Dialogs;

{ TESPService }

constructor TESPService.Create(iOwner: TComponent);
begin
  inherited;
  fConfig := TESPConfig.Create();
end;

destructor TESPService.Destroy;
begin
  FreeAndNil(fConfig);
  inherited;
end;

function TESPService.DoContinue: Boolean;
begin
  Result := inherited DoContinue();

  if not Assigned(fServer) then Exit;
  if Result then begin
    ApplyConfig();
    Server.Start();
    Result := Server.Active;
  end;
end;

function TESPService.DoPause: Boolean;
begin
  Result := inherited DoPause();
  if Result then begin
    Server.Stop();
    Result := not Server.Active;
  end;
end;

procedure TESPService.DoStart;
begin
  inherited;
  if not Assigned(fServer) then Exit;
  ApplyConfig();
  Server.Start();
end;

function TESPService.DoStop: Boolean;
begin
  Result := inherited DoStop();

  if not Assigned(fServer) then Exit;
  if Result then begin
    Server.Stop();
    Result := not Server.Active;
  end;
end;

procedure TESPService.LoadConfigFromFile(const iFilename: string = '');
var
  lFilename: string;
begin
  lFilename := iFileName;
  if lFilename = '' then lFilename := ChangeFileExt(GetModuleName(MainInstance), '.ini');
  fConfig.LoadFromFile(lFilename);
  ApplyConfig();
end;

procedure TESPService.SaveConfigToFile(const iFilename: string = '');
var
  lFilename: string;
begin
  lFilename := iFileName;
  if lFilename = '' then lFilename := ChangeFileExt(GetModuleName(MainInstance), '.ini');
  fConfig.SaveToFile(lFilename);
end;

procedure TESPService.ApplyConfig;
var
  lServerWasActive: Boolean;
begin
  if not Assigned(fServer) then Exit;

  lServerWasActive := fServer.Active;
  if lServerWasActive then fServer.Stop();
  try
    fServer.Port := fConfig.Port;
    fServer.EnableLogging := fConfig.EnableLog;
    fServer.Log.FlushAt := fConfig.FlushAt;
  finally
    if lServerWasActive then fServer.Start();
  end;
end;

procedure TESPService.Notification(iComponent: TComponent; iOperation: TOperation);
begin
  inherited;
  if iOperation = opRemove then begin
    if iComponent = Server then Server := nil;
  end;
end;

procedure TESPService.SetConfig(const Value: TESPConfig);
begin
  fConfig.Assign(Value);
  ApplyConfig();
end;

procedure TESPService.SetServer(const Value: TESPEWFServer);
begin
  fServer := Value;
  if Assigned(fServer) then fServer.FreeNotification(self);
end;

end.

