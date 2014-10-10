unit uHYROIntf;

interface

uses
  uHYIntf, uROClient;

const
  EmptyGUID: TGUID = '{00000000-0000-0000-0000-000000000000}';

type
  { IHYRemObjectsHost }
  IHYRemObjectsHost = interface
  ['{1D414671-2AAB-4535-BBE7-47C1539988FD}']
    function GetROChannel: TROTransportChannel;
    function GetROMessage: TROMessage;
    function GetClientID: TGUID;

    property ROMessage: TROMessage read GetROMessage;
    property ROChannel: TROTransportChannel read GetROChannel;
    property ClientID: TGUID read GetClientID;
  end;

implementation

end.
