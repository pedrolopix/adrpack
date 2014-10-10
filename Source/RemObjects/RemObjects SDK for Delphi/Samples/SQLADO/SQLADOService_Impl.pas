unit SQLADOService_Impl;

interface

uses Classes, uROClientIntf, uROServer, uROServerIntf, SQLADOLibrary_Intf, ADODB26_TLB;

type
   TSQLADOService = class(TRORemotable, ISQLADOService)
   private
     fConnection : _Connection;
    function GetConnection: _Connection;

   protected
      function ExecuteQuery(const SQLCommand: String; out RecordAffected: Integer): string;
   public
     constructor Create; override;
     destructor Destroy; override;

     property Connection : _Connection read GetConnection;
   end;

implementation

uses ActiveX, SQLADOLibrary_Invk, uADOLib, uROClassFactories, SQLADOServerMain;

procedure Create_SQLADOService(out anInstance : IUnknown);
begin
  anInstance := TSQLADOService.Create;
end;

constructor TSQLADOService.Create;
begin
  inherited;

  fConnection := NIL; // We will only create it when really needed
end;

destructor TSQLADOService.Destroy;
begin
  if (fConnection<>NIL) then begin
    CloseConnection(fConnection);
    CoUninitialize;
  end;
  inherited;
end;

function TSQLADOService.ExecuteQuery(const SQLCommand: String; out RecordAffected: Integer): string;
var rs : _Recordset;
begin
  result := OpenXMLRecordset(Connection, SQLCommand, [], TRUE);
end;

function TSQLADOService.GetConnection: _Connection;
begin
  if (fConnection=NIL) then begin
    CoInitialize(NIL);
    OpenConnection(SQLADOServerMainForm.ConnectionString, '', '', fConnection);
  end;

  result := fConnection;
end;

initialization
  TROPooledClassFactory.Create('SQLADOService', Create_SQLADOService, TSQLADOService_Invoker, 4);

finalization

end.
