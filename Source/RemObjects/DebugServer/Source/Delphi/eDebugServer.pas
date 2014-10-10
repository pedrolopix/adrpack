{$I DebugServer.inc}

unit eDebugServer {$IFDEF VER140UP}deprecated{$ENDIF};

{----------------------------------------------------------------------------}
{ RemObjects DebugServer Core Library                                        }
{                                                                            }
{ compiler: Delphi 3 and up, Kylix 1 and up                                  }
{ platform: Win32, Linux                                                     }
{                                                                            }
{ (c)opyright elitedevelopments software. all rights reserved.               }
{ (c)opyright RemObjects Software. all rights reserved.                      }
{                                                                            }
{ Using this code requires a valid license of RemObjects DebugServer         }
{ which can be obtained at http://www.remobjects.com.                        }
{----------------------------------------------------------------------------}

interface

uses
  uDSDebugServer;

function DebugServer: TDSDebugServer;

implementation

function DebugServer: TDSDebugServer;
begin
  result := uDSDebugServer.DebugServer;
end;

end.
