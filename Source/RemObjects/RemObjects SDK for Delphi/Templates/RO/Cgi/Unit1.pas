unit Unit1;

interface

uses
  SysUtils, Classes, HTTPApp, uROClient, 
  uROClientIntf, $MESSAGEUNIT, uROServer, $SERVERUNIT;

type
  TWebModule1 = class(TWebModule)
    ROMessage: TRO$MSGCLSNAME;
    ROServer: TRO$SRVCLSNAME;
  private

  public

  end;

var
  WebModule1: TWebModule1;

implementation

{$R *.DFM}

end.
