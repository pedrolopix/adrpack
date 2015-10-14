unit uROCOMInit;
{----------------------------------------------------------------------------}
{ RemObjects SDK Library - Core Library                                      }
{                                                                            }
{ (c)opyright RemObjects Software. all rights reserved.                      }
{                                                                            }
{ Using this code requires a valid license of the RemObjects SDK             }
{ which can be obtained at http://www.remobjects.com.                        }
{----------------------------------------------------------------------------}

{$I RemObjects.inc}

interface

implementation

{$IFDEF MSWINDOWS}
uses
  {$IFDEF DELPHIXE2UP}
    Winapi.ActiveX;
  {$ELSE}
    ActiveX;
  {$ENDIF}

initialization
  CoInitializeEx(nil,COINIT_MULTITHREADED);

finalization
  CoUninitialize;
{$ENDIF}

end.
