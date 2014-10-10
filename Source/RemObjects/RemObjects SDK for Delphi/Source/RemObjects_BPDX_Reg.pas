unit RemObjects_BPDX_Reg;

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

interface

procedure Register;

implementation

uses {$IFDEF FPC} LResources, {$ENDIF}
     uRORes, Classes, uROClasses,
     {$IFDEF BDS}DesignIntf,{$ENDIF}
     {$IFDEF REMOBJECTS_DEPRECATED_BPDX_CLIENTS}
     uROBPDXTCPChannel, uROBPDXHTTPChannel,
     {$ENDIF REMOBJECTS_DEPRECATED_BPDX_CLIENTS}
     uROBPDXHTTPServer, uROBPDXTCPServer;

{$IFNDEF FPC}
  {$R RemObjects_Bpdx_Glyphs.res}
{$ENDIF FPC}

procedure Register;
begin
  {$IFDEF BDS}
  ForceDemandLoadState(dlDisable);
  {$ENDIF}
  RegisterComponents(str_ProductName,
    [{$IFDEF REMOBJECTS_DEPRECATED_BPDX_CLIENTS}
     TROBPDXTCPChannel, TROBPDXHTTPChannel,
     {$ENDIF REMOBJECTS_DEPRECATED_BPDX_CLIENTS}
     TROBPDXTCPServer, TROBPDXHTTPServer]);
end;

{$IFDEF FPC}
initialization
  {$I RemObjects_BPDX_Glyphs.lrs}
{$ENDIF FPC}  
end.
