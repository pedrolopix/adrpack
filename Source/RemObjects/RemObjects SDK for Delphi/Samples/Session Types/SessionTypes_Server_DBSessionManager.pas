unit SessionTypes_Server_DBSessionManager;

interface

uses
  SysUtils, Classes, uROClient, uROSessions, uRODBSessionManager, DB, ADODB;

type
  TSessionTypes_Server_DBSessionManagerForm = class(TDataModule)
    quClearSessions: TADOQuery;
    ADOConnection: TADOConnection;
    quInsertSession: TADOQuery;
    quDeleteSession: TADOQuery;
    quUpdateSession: TADOQuery;
    quSelectSession: TADOQuery;
    quGetSessionCount: TADOQuery;
    quSelectAllSessions: TADOQuery;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  SessionTypes_Server_DBSessionManagerForm: TSessionTypes_Server_DBSessionManagerForm;

implementation

{$R *.dfm}

end.

