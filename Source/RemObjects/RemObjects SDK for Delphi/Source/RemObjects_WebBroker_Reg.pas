unit RemObjects_WebBroker_Reg;
{----------------------------------------------------------------------------}
{ RemObjects SDK Library - Core Library                                      }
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
{$R RemObjects_WebBroker_Glyphs.res}

interface

procedure Register;

implementation

uses Classes,
     {$IFDEF BDS}DesignIntf,{$ENDIF}
     uRORes, uROWebBrokerServer;

procedure Register;
begin
  {$IFDEF BDS}
  ForceDemandLoadState(dlDisable);
  {$ENDIF}
  RegisterComponents(str_ProductName,
                     [TROWebBrokerServer]);


end;

end.
