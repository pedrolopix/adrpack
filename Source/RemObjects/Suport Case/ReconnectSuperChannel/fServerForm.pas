unit fServerForm;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls,
  uROClient, uROPoweredByRemObjectsButton, uROClientIntf, uROServer,
  uROBinMessage, uROSuperTCPServer, uROEventRepository, uROSessions,
  uROSynapseSuperTCPServer;

type
  TServerForm = class(TForm)
    RoPoweredByRemObjectsButton1: TRoPoweredByRemObjectsButton;
    ROMessage: TROBinMessage;
    ROServerSuperTCP: TROSuperTCPServer;
    ROInMemoryEventRepository: TROInMemoryEventRepository;
    ROEventSessionManager1: TROEventSessionManager;
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  ServerForm: TServerForm;

implementation


{$R *.dfm}

procedure TServerForm.FormCreate(Sender: TObject);
begin
  ROServerSuperTCP.Active := true;
  ROServerSuperTCP.ThreadPool.MaxQueue := $FFFFF;

  //ROSynapseSuperTCPServer.Active := true;
end;

end.
