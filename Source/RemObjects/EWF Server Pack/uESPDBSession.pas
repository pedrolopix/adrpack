unit uESPDBSession;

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

uses Classes, Contnrs, uESPSessions, DB;

const
  // These can be customized
  tn_SessionsTableName: string = 'Sessions';

  fn_SessionID: string = 'SessionID';
  fn_Created: string = 'Created';
  fn_LastAccessed: string = 'LastAccessed';
  fn_Data: string = 'Data';

type { TESPDBSessionManager }
  TESPDBSessionManager = class(TESPSessionManager)
  private
    fSessionsTableName: string;
    fDateTimeFormat: string;

  protected
    // Internals
    procedure ExecuteSQLCommand(const aSQLCommand: string); virtual; abstract;
    function OpenDataset(const aSQLCommand: string): TDataset; virtual; abstract;

    // TESPSessionManager
    function DoCreateSession(const anID: TSessionID = ''): TESPSession; override;
    procedure DoDeleteSession(const anID: TSessionID); override;
    function DoLoadSession(const aSessionID: TSessionID): TESPSession; override;
    procedure DoSaveSession(const aSession: TESPSession); override;

  public
    constructor Create(aOwner: TComponent); override;

  published
    property SessionsTableName: string read fSessionsTableName write fSessionsTableName;
    property DateTimeFormat: string read fDateTimeFormat write fDateTimeFormat;
  end;

implementation

uses Variants, SysUtils, uESPSessionsRes;

{ TESPDBSessionManager }

constructor TESPDBSessionManager.Create(aOwner: TComponent);
begin
  inherited;

  fSessionsTableName := tn_SessionsTableName;
end;

function TESPDBSessionManager.DoCreateSession(
  const anID: TSessionID): TESPSession;
var
  sql: string;
begin
  try
    sql := Format('INSERT INTO %s(%s, %s, %s) VALUES(''%s'', ''%s'', ''%s'')',
      [tn_SessionsTableName, fn_SessionID, fn_Created, fn_LastAccessed,
      anID,
        FormatDateTime(fDateTimeFormat, Now),
        FormatDateTime(fDateTimeFormat, Now)]);
    ExecuteSQLCommand(sql);
  finally
    result := inherited DoCreateSession(anID)
  end;
end;

procedure TESPDBSessionManager.DoDeleteSession(
  const anID: TSessionID);
var
  sql: string;
begin
  sql := Format('DELETE FROM %s WHERE %s=''%s''', [tn_SessionsTableName, fn_SessionID, anID]);

  ExecuteSQLCommand(sql);
end;

function TESPDBSessionManager.DoLoadSession(const aSessionID: TSessionID): TESPSession;
var
  ds: TDataset;
  ss: TStringList;
  sql: string;
  i: integer;
begin
  result := nil;
  ss := nil;

  try
    sql := Format('SELECT %s, %s, %s, %s FROM %s WHERE %s=''%s''',
      [fn_SessionID, fn_Created, fn_LastAccessed, fn_Data, tn_SessionsTableName, fn_SessionID, aSessionID]);

    ds := OpenDataset(sql);
    if not (ds.RecordCount = 1) then raise Exception.CreateFmt(err_InvalidSession, [aSessionID]);

    result := TESPSession.Create(aSessionID);
    ss := TStringList.Create;

    with result do begin
      Created := ds.FieldByName(fn_Created).AsDateTime;
      LastAccessed := ds.FieldByName(fn_LastAccessed).AsDateTime;
      ss.Text := ds.FieldByName(fn_Data).AsString;

      for i := 0 to ss.Count - 1 do
        Values[ss.Names[i]] := ss.Values[ss.Names[i]];
    end;
  finally
    ss.Free;
  end;
end;

procedure TESPDBSessionManager.DoSaveSession(const aSession: TESPSession);
var //ds  : TDataset;
  ss: TStringList;
  sql: string;
  i: integer;
begin
  ss := TStringList.Create;
  try
    for i := 0 to aSession.Count - 1 do
      ss.Add(Format('%s=%s', [aSession.Names[i], aSession.Values[aSession.Names[i]]]));

    sql := Format('UPDATE %s SET %s=''%s'', %s=''%s'' WHERE %s=''%s''',
      [tn_SessionsTableName,
      fn_LastAccessed,
        FormatDateTime(fDateTimeFormat, aSession.LastAccessed),
        fn_Data,
        ss.Text,
        fn_SessionID,
        aSession.ID]);

    ExecuteSQLCommand(sql);
  finally
    ss.Free;
  end;
end;

end.

