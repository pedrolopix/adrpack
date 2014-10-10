unit RemObjects_Synapse_Reg;

{----------------------------------------------------------------------------}
{ RemObjects SDK Library - Synapse Components                                }
{                                                                            }
{ compiler: Delphi 5 and up, Kylix 2 and up                                  }
{ platform: Win32, Linux                                                     }
{                                                                            }
{ (c)opyright RemObjects Software. all rights reserved.                      }
{                                                                            }
{ Using this code requires a valid license of the RemObjects SDK             }
{ which can be obtained at http://www.remobjects.com.                        }
{----------------------------------------------------------------------------}

{$I RemObjects.inc}

interface

procedure Register;

implementation

uses
  {$IFDEF FPC}LResources,{$ENDIF}
  Classes,
  uROSynapseHTTPChannel, uROClasses, uRORes,
  uROSynapseSuperHttpChannel, uIPAsyncSocket,
  uIPAsyncHttpServer, uROIpSuperHttpServer,
  uROIpHttpServer, uROIpTcpServer,
  uROSynapseSuperTCPChannel, uROSynapseSuperTCPServer, uROZeroConf;

{$IFNDEF FPC}
  {$R RemObjects_Synapse_Glyphs.res}
{$ENDIF}
  
procedure Register;
begin
  RegisterComponents(str_ProductName,
                     [TROSynapseHTTPChannel, TROSynapseSuperHTTPChannel, TROIpSuperHTTPServer,
                      TROSynapseSuperTCPServer, TROSynapseSuperTCPChannel, TROIpTCPServer, TROIpHTTPServer,
                      TROZeroConfRegistration, TROZeroConfBrowser]);

end;

{$IFDEF FPC}
initialization
  {$i RemObjects_Synapse_Glyphs.lrs}
{$ENDIF}
end.
 
