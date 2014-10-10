unit MegaDemoISAPIMain;

interface

uses
  SysUtils, Classes, HTTPApp, uROClient, uROClientIntf, uROBINMessage,
  uROSOAPMessage, uROServer, uROWebBrokerServer, uROPostMessage,
  uROXmlRpcMessage, uROEncryptionEnvelope, uROServerMultiMessage;

type                                
  TMegaDemoISAPIMainForm = class(TWebModule)
    WebBrokerServer: TROWebBrokerServer;
    ROAESEncryptionEnvelope: TROAESEncryptionEnvelope;
    ROServerMultiMessage: TROServerMultiMessage;
    ROPostMessage: TROPostMessage;
    ROBINMessage: TROBinMessage;
    ROSOAPMessage: TROSOAPMessage;
    ROXmlRpcMessage: TROXmlRpcMessage;
  private

  public

  end;

var
  MegaDemoISAPIMainForm: TMegaDemoISAPIMainForm;

implementation

{$R *.DFM}

end.
