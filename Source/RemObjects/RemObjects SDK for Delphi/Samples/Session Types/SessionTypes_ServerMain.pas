unit SessionTypes_ServerMain;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, uROPoweredByRemObjectsButton, SyncObjs, ExtCtrls,
  uROSuperTCPServer, uROClient, uROServer, uROBinMessage,
  uROMasterServerSessionManager, uROSessions,
  uRODBSessionManager, SessionTypes_Server_DBSessionManager,
  uROIndyTCPChannel;
type
  TSessionTypes_ServerMainForm = class(TForm)
    ROPoweredByRemObjectsButton1: TROPoweredByRemObjectsButton;
    Memo: TMemo;
    rgSessions: TRadioGroup;
    ROBinMessage: TROBinMessage;
    ROServer: TROSuperTcpServer;
    EventSessionManager: TROEventSessionManager;
    InMemorySessionManager: TROInMemorySessionManager;
    MasterServerSessionManager: TROMasterServerSessionManager;
    RODBSessionManager: TRODBSessionManager;
    infotext: TLabel;
    ROIndyTCPChannel: TROIndyTCPChannel;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure SessionManagerSessionCreated(const aSession: TROSession);
    procedure SessionManagerSessionDeleted(const aSessionID: TGUID; IsExpired: Boolean);
    procedure EventSessionManagerReleaseSession(var aSession: TROSession; NewSession: Boolean);
    function EventSessionManagerGetSessionCount(SessionManager: TROCustomSessionManager): Integer;
    procedure EventSessionManagerDeleteSession(const aSessionID: TGUID; IsExpired: Boolean);
    procedure EventSessionManagerClearSessions(SessionManager: TROCustomSessionManager; OnlyExpired: Boolean);
    procedure rgSessionsClick(Sender: TObject);
    procedure EventSessionManagerFindSession(const aSessionID: TGUID;
      out aSession: TROSession);
    procedure MasterServerSessionManagerException(aSessionID: TGUID;
      anException: Exception; var aRetry: Boolean);
    procedure RODBSessionManagerException(aSessionID: TGUID;
      anException: Exception; var aRetry: Boolean);
  private
    CriticalSection: TCriticalSection;
    EventSessionList: TStringList;
    function GetSessionManager: TROCustomSessionManager;
  public
    { Public declarations }
    procedure Log(Astr: string);
  published
    property _SessionManager: TROCustomSessionManager read GetSessionManager;
  end;

var
  SessionTypes_ServerMainForm: TSessionTypes_ServerMainForm;

implementation
uses Inifiles;
{$R *.dfm}

{ TSessionTypes_ServerMainForm }

procedure TSessionTypes_ServerMainForm.Log(Astr: string);
begin
  if CriticalSection = nil then exit;
  CriticalSection.Enter;
  try
    if AStr = '' then
      Memo.Lines.Add('')
    else
      Memo.Lines.Add(DateTimetoStr(Now) + ': ' + Astr);
  finally
    CriticalSection.Leave;
  end;
end;

procedure TSessionTypes_ServerMainForm.FormCreate(Sender: TObject);
begin
  CriticalSection := TCriticalSection.Create;
  ROServer.Active := True;
  // init Event manager

  EventSessionList := TStringList.Create;
  EventSessionList.Duplicates := dupError;
  EventSessionList.Sorted := TRUE;

  rgSessionsClick(rgSessions);
end;

procedure TSessionTypes_ServerMainForm.FormDestroy(Sender: TObject);
begin
  // we should manually clear sessions for TROEventSessionManager
  EventSessionManager.ClearSessions(False);
  CriticalSection.Free;
  CriticalSection:=nil;
  EventSessionList.Free;
end;

function TSessionTypes_ServerMainForm.GetSessionManager: TROCustomSessionManager;
begin
  case rgSessions.ItemIndex of
    1: Result := MasterServerSessionManager;
    2: Result := EventSessionManager;
    3: Result := RODBSessionManager;
  else
    { 0:} Result := InMemorySessionManager;
  end;
end;

procedure TSessionTypes_ServerMainForm.SessionManagerSessionCreated(
  const aSession: TROSession);
begin
  Log(rgSessions.Items[rgSessions.ItemIndex] + ': Session ' + GUIDToString(aSession.SessionID) + ' created!');
end;

procedure TSessionTypes_ServerMainForm.SessionManagerSessionDeleted(
  const aSessionID: TGUID; IsExpired: Boolean);
begin
  if (csDestroying in ComponentState) then Exit; // See destructor
  Log(rgSessions.Items[rgSessions.ItemIndex] + ': Session ' + GUIDToString(aSessionID) + ' has been closed');
  Log('');
end;

procedure TSessionTypes_ServerMainForm.EventSessionManagerReleaseSession(
  var aSession: TROSession; NewSession: Boolean);
var
  id: string;
begin
  inherited;
  if NewSession then begin
    id := GUIDToString(aSession.SessionID);
    EventSessionList.AddObject(id, aSession);
  end;
end;

function TSessionTypes_ServerMainForm.EventSessionManagerGetSessionCount(
  SessionManager: TROCustomSessionManager): Integer;
begin
  result := EventSessionList.Count;
end;


procedure TSessionTypes_ServerMainForm.EventSessionManagerDeleteSession(
  const aSessionID: TGUID; IsExpired: Boolean);
var
  idx: integer;
begin
  idx := EventSessionList.IndexOf(GUIDToString(aSessionID));
  if (idx >= 0) then begin
    EventSessionList.Objects[idx].Free;
    EventSessionList.Delete(idx);
  end;
end;

procedure TSessionTypes_ServerMainForm.EventSessionManagerClearSessions(
  SessionManager: TROCustomSessionManager; OnlyExpired: Boolean);
var
  i: integer;
  lSessionID: TGUID;
begin
  if OnlyExpired then begin
    for i := (EventSessionList.Count - 1) downto 0 do
      if EventSessionManager.CheckSessionIsExpired(TROSession(EventSessionList.Objects[i])) then begin
        lSessionID := TROSession(EventSessionList.Objects[i]).SessionID;
        EventSessionManager.DeleteSession(lSessionID, TRUE);
      end;
  end
  else
    for i := (EventSessionList.Count - 1) downto 0 do begin
      lSessionID := TROSession(EventSessionList.Objects[i]).SessionID;
      EventSessionManager.DeleteSession(lSessionID, FALSE);
    end;
end;

procedure TSessionTypes_ServerMainForm.rgSessionsClick(Sender: TObject);

  procedure SetupDBSession;
  begin
    // init RODBSessionManager
    with RODBSessionManager do 
      if InsertDataset = nil then begin
        InsertDataset := SessionTypes_Server_DBSessionManagerForm.quInsertSession;
        DeleteDataset := SessionTypes_Server_DBSessionManagerForm.quDeleteSession;
        UpdateDataset := SessionTypes_Server_DBSessionManagerForm.quUpdateSession;
        SelectDataset := SessionTypes_Server_DBSessionManagerForm.quSelectSession;
        GetCountDataset := SessionTypes_Server_DBSessionManagerForm.quGetSessionCount;
        ClearSessionsDataset := SessionTypes_Server_DBSessionManagerForm.quClearSessions;
      end;
  end;

begin
  case rgSessions.ItemIndex of
    1 {MasterServerSessionManager}: begin
        infotext.Caption :=
          'Stores session data in a precompiled mini database server provided with' +
          'RemObjects SDK (the Master Server). Provides the same benefits ' +
          'as the database session managers, without the need to manually maintain a ' +
          'database or database server.' + sLineBreak +
          'Demands started ''...\RemObjects SDK for Delphi\Bin\ROMasterServer.exe''';
      end;
    2 {EventSessionManager}:
      infotext.Caption :=
        'Provides an easy way to use custom code to manually store and retrieve session data.';
    3 {RODBSessionManager}: begin
        infotext.Caption :=
          'Stores session data in a database table accessible via ADO.NET, a Delphi TDataSet ' +
          'component. This allows sharing of session data between servers and keeps session ' +
          'information persisted across server restarts.';
        SetupDBSession;
      end;
  else
    {0}{InMemorySessionManager}
    infotext.Caption :=
      'Stores session data in local memory within the application server. ' +
      'This provides fast access, but does not persist session ' +
      'information when the server is restarted. Also, common session ' +
      'data cannot be shared by a server farm.';
  end;
end;

procedure TSessionTypes_ServerMainForm.EventSessionManagerFindSession(
  const aSessionID: TGUID; out aSession: TROSession);
var
  idx: integer;
begin
  aSession := nil;
  idx := EventSessionList.IndexOf(GUIDToString(aSessionID));
  if (idx >= 0) then aSession := TROSession(EventSessionList.Objects[idx]);
  if (aSession <> nil) then aSession.LastAccessed := Now;
end;

procedure TSessionTypes_ServerMainForm.MasterServerSessionManagerException(
  aSessionID: TGUID; anException: Exception; var aRetry: Boolean);
begin
 aRetry:=False;
 Raise Exception.Create('Error connecting to MasterServer. Please run the MasterServer before attempting to store session data in the MasterServerSessionManager.');
end;

procedure TSessionTypes_ServerMainForm.RODBSessionManagerException(
  aSessionID: TGUID; anException: Exception; var aRetry: Boolean);
begin
 aRetry:=False;
 Raise Exception.Create('Error connecting to MSSQL server.');
end;

end.


