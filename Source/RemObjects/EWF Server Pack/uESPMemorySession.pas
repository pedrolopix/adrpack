unit uESPMemorySession;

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

uses Classes, Contnrs, uESPSessions;

type { TESPMemorySessionManager }
  TESPMemorySessionManager = class(TESPSessionManager)
  private
  protected
    function DoCreateSession(const anID: TSessionID = ''): TESPSession; override;
    procedure DoDeleteSession(const anID: TSessionID); override;
    function DoLoadSession(const aSessionID: TSessionID): TESPSession; override;
    procedure DoSaveSession(const aSession: TESPSession); override;

  end;

implementation

uses SysUtils;

type { TMemorySessionList }
  TMemorySessionList = class(TObjectList)
  private

  protected
    function CreateSession(const anID: TSessionID = ''): TESPSession;
    procedure DeleteSession(const anID: TSessionID);
    function GetSession(const aSessionID: TSessionID): TESPSession;

  public
  end;

var
  _MemorySessions: TMemorySessionList;

  { TMemorySessionList }

function TMemorySessionList.GetSession(const aSessionID: TSessionID): TESPSession;
var
  i: integer;
begin
  result := nil;

  for i := 0 to (Count - 1) do
    if (CompareText(TESPSession(Items[i]).ID, aSessionID) = 0) then begin
      result := TESPSession(Items[i]);
      Exit;
    end;
end;

procedure TMemorySessionList.DeleteSession(const anID: TSessionID);
var
  sess: TESPSession;
begin
  sess := GetSession(anID);
  if (sess <> nil) then Remove(sess);
end;

function TMemorySessionList.CreateSession(const anID: TSessionID = ''): TESPSession;
begin
  result := TESPSession.Create(anID);
  Add(result)
end;

{ TESPMemorySessionManager }

function TESPMemorySessionManager.DoCreateSession(
  const anID: TSessionID): TESPSession;
begin
  result := inherited DoCreateSession(anID);
  _MemorySessions.Add(result)
end;

procedure TESPMemorySessionManager.DoDeleteSession(const anID: TSessionID);
var
  sess: TESPSession;
begin
  sess := _MemorySessions.GetSession(anID);
  if (sess <> nil) then _MemorySessions.Remove(sess);
end;

function TESPMemorySessionManager.DoLoadSession(
  const aSessionID: TSessionID): TESPSession;
begin
  result := _MemorySessions.GetSession(aSessionID);
end;

procedure TESPMemorySessionManager.DoSaveSession(
  const aSession: TESPSession);
begin
  // Does nothing. It's implicit
end;

initialization
  _MemorySessions := TMemorySessionList.Create;

finalization
  FreeAndNIL(_MemorySessions);

end.

