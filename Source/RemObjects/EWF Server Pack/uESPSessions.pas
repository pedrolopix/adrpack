unit uESPSessions;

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

uses Classes, SysUtils, SyncObjs;

type {  Misc }
  TSessionID = string;

  TESPSession = class;
  TESPSessionClass = class of TESPSession;

  EInvalidSession = class(Exception);

  PVariantItem = ^TVariantItem;
  TVariantItem = record
    Name: string;
    Value: Variant;
  end;

  { TESPVariantList }
  TESPVariantList = class(TList)
  private
    function GetNames(Index: integer): string;
    function GetValues(const aName: string): Variant;
    procedure SetValues(const aName: string; const Value: Variant);
    function GetItems(Index: integer): PVariantItem;

  protected
  public
    constructor Create;
    destructor Destroy; override;

    procedure Add(const aName: string; const aValue: Variant);
    procedure Delete(const aName: string);
    function IndexOfName(const aName: string): integer;

    property Values[const aName: string]: Variant read GetValues write SetValues; default;
    property Names[Index: integer]: string read GetNames;
    property Items[Index: integer]: PVariantItem read GetItems;
  end;

  { TESPSession }
  TESPSession = class(TInterfacedObject)
  private
    fValues: TESPVariantList;
    fCreated,
      fLastAccessed: TDateTime;
    fID: TSessionID;

    function GetCount: integer;
    function GetNames(Index: integer): string;

  protected
    function GetValues(const aName: string): Variant;
    procedure SetValues(const aName: string; const aValue: Variant);

  public
    constructor Create(const anID: TSessionID = ''); virtual;

    destructor Destroy; override;

    property ID: TSessionID read fID;
    property Created: TDateTime read fCreated write fCreated;
    property LastAccessed: TDateTime read fLastAccessed write fLastAccessed;
    property Values[const aName: string]: Variant read GetValues write SetValues;
    property Count: integer read GetCount;
    property Names[Index: integer]: string read GetNames;
  end;

  { TESPSessionManagerBroker }

  TValidateSessionEvent = procedure(aSession: TESPSession; var IsValid: boolean) of object;
  TSessionEvent = procedure(aSession: TESPSession) of object;
  TSessionIDEvent = procedure(const aSessionID: TSessionID) of object;

  TESPSessionManager = class(TComponent)
  private
    fOnAfterCreateSession: TSessionEvent;
    fOnBeforeDeleteSession: TSessionIDEvent;
    fOnValidateSession: TValidateSessionEvent;
    fOnBeforeSaveSession: TSessionEvent;

  protected
    function DoCreateSession(const anID: TSessionID = ''): TESPSession; virtual;
    procedure DoDeleteSession(const anID: TSessionID); virtual; abstract;
    function DoLoadSession(const aSessionID: TSessionID): TESPSession; virtual; abstract;
    procedure DoSaveSession(const aSession: TESPSession); virtual; abstract;

  public
    constructor Create(aOwner: TComponent); override;
    destructor Destroy; override;

    function CreateSession(const anID: TSessionID = ''): TESPSession;
    procedure DeleteSession(const anID: TSessionID);
    function LoadSession(const aSessionID: TSessionID): TESPSession;
    procedure SaveSession(aSession: TESPSession);

  published
    property OnAfterCreateSession: TSessionEvent read fOnAfterCreateSession write fOnAfterCreateSession;
    property OnBeforeDeleteSession: TSessionIDEvent read fOnBeforeDeleteSession write fOnBeforeDeleteSession;
    property OnValidateSession: TValidateSessionEvent read fOnValidateSession write fOnValidateSession;
    property OnBeforeSaveSession: TSessionEvent read fOnBeforeSaveSession write fOnBeforeSaveSession;
  end;

implementation

uses uESPSessionsRes;

var
  _StorageCritical: TCriticalSection;

  { TESPVariantList }

procedure TESPVariantList.Add(const aName: string; const aValue: Variant);
var
  item: PVariantItem;
begin
  New(Item);
  inherited Add(item);

  item^.Name := aName;
  item^.Value := aValue;
end;

constructor TESPVariantList.Create;
begin
  inherited;
end;

procedure TESPVariantList.Delete(const aName: string);
var
  idx: integer;
begin
  idx := IndexOfName(aName);

  Dispose(PVariantItem(inherited Items[idx]));

  inherited Delete(idx);
end;

destructor TESPVariantList.Destroy;
var
  i: integer;
begin
  for i := 0 to (Count - 1) do
    Dispose(PVariantItem(inherited Items[i]));

  inherited;
end;

function TESPVariantList.GetItems(Index: integer): PVariantItem;
begin
  result := PVariantItem(inherited Items[Index]);
end;

function TESPVariantList.GetNames(Index: integer): string;
begin
  result := PVariantItem(inherited Items[Index])^.Name
end;

function TESPVariantList.GetValues(const aName: string): Variant;
var
  idx: integer;
begin
  idx := IndexOfName(aName);
  if (idx >= 0) then
    result := PVariantItem(inherited Items[idx])^.Value
  else
    result := '';
end;

function TESPVariantList.IndexOfName(const aName: string): integer;
var
  i: integer;
begin
  result := -1;

  for i := 0 to (Count - 1) do
    if (CompareText(PVariantItem(inherited Items[i])^.Name, aName) = 0) then begin
      result := i;
      Break;
    end;
end;

procedure TESPVariantList.SetValues(const aName: string;
  const Value: Variant);
var
  idx: integer;
begin
  idx := IndexOfName(aName);
  if (idx >= 0) then
    PVariantItem(inherited Items[idx])^.Value := Value
  else
    Add(aName, Value);
end;

{ TESPSession }

constructor TESPSession.Create(const anID: TSessionID = '');
var
  gid: TGUID;
begin
  fValues := TESPVariantList.Create;

  fCreated := Now;
  fLastAccessed := fCreated;

  if (anID <> '') then
    fID := anID
  else begin
    CreateGUID(gid);
    fID := GUIDToString(gid);
  end;
end;

destructor TESPSession.Destroy;
begin
  fValues.Free;

  inherited;
end;

function TESPSession.GetCount: integer;
begin
  result := fValues.Count
end;

function TESPSession.GetNames(Index: integer): string;
begin
  result := fValues.Names[Index]
end;

function TESPSession.GetValues(const aName: string): Variant;
begin
  result := fValues[aName]
end;

procedure TESPSession.SetValues(const aName: string; const aValue: Variant);
begin
  fValues[aName] := aValue
end;

{ TESPSessionManager }

constructor TESPSessionManager.Create(aOwner: TComponent);
begin
  inherited;
end;

destructor TESPSessionManager.Destroy;
begin
  inherited;
end;

function TESPSessionManager.CreateSession(const anID: TSessionID = ''): TESPSession;
begin
  _StorageCritical.Acquire;
  try
    result := DoCreateSession(anId);

    if Assigned(fOnAfterCreateSession) then fOnAfterCreateSession(result);
  finally
    _StorageCritical.Release;
  end;
end;

procedure TESPSessionManager.DeleteSession(const anID: TSessionID);
//var session : TESPSession;
begin
  _StorageCritical.Acquire;
  try
    if Assigned(fOnBeforeDeleteSession) then fOnBeforeDeleteSession(anID);

    DoDeleteSession(anID);
  finally
    _StorageCritical.Release;
  end;
end;

function TESPSessionManager.LoadSession(
  const aSessionID: TSessionID): TESPSession;
begin
  result := DoLoadSession(aSessionID);
end;

procedure TESPSessionManager.SaveSession(aSession: TESPSession);
begin
  // This should not be a problem with multiple threads since the idea is
  // each thread gets his own session

  if Assigned(fOnBeforeSaveSession) then fOnBeforeSaveSession(aSession);

  DoSaveSession(aSession);
end;

function TESPSessionManager.DoCreateSession(
  const anID: TSessionID): TESPSession;
begin
  result := TESPSession.Create(anID);
end;

initialization
  _StorageCritical := TCriticalSection.Create;

finalization
  FreeAndNIL(_StorageCritical);

end.

