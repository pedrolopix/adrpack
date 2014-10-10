unit RemObjects_Core_Reg;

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

uses
  {$IFDEF FPC}
  LResources,
  {$ENDIF}
  Classes,
  uRORes,
  uROSOAPMessage,
  uROXmlRpcMessage,
  uROServerMultiMessage,
  uRODynamicRequest,
  {$IFNDEF FPC}
  {$IFDEF MSWINDOWS}
  uROWinMessageChannel,
  uROWinMessageServer,
  uROWinInetHttpChannel,
  {$ENDIF MSWINDOWS}
  {$ENDIF FPC}
  {$IFDEF MSWINDOWS}
  uRODLLChannel,
  uRONamedPipeChannel, uRONamedPipeServer,
  {$ENDIF MSWINDOWS}
  uROBinMessage,
  uROPostMessage,
  {$IF defined(VER140UP) OR defined(FPC)}
  uROSessions,
  uRORemoteService,
  {$IFEND}
  uROPoweredByRemObjectsButton,
  uROEventRepository,
  uRODBSessionManager,uRODBEventRepository,
  uROMasterServerSessionManager,
  uROMasterServerEventRepository,
  {$IFDEF RemObjects_UseEncryption}
  uROEncryptionEnvelope,
  {$ENDIF}
  uROLocalChannel,
  uROLocalServer,
  uROJSONMessage,
  uROOlympiaSessionManager,
  uROOlympiaEventRepository;

{$IFNDEF FPC}
  {$R RemObjects_Core_Glyphs.res}
{$ENDIF}

procedure Register;
begin
  RegisterComponents(str_ProductName,
                     [TROBinMessage,
                      TROPostMessage,
                      TROSoapMessage,
                      TROXmlRpcMessage,
                      TROJSONMessage,
                      TROServerMultiMessage,
                      TRODynamicRequest,

                      {$IFNDEF FPC}
                        {$IFDEF MSWINDOWS}
                          TROWinInetHTTPChannel,
                          TROWinMessageChannel, TROWinMessageServer,
                        {$ENDIF MSWINDOWS}
                      {$ENDIF FPC}

                      {$IFDEF MSWINDOWS}
                        TROLocalChannel, TROLocalServer,
                        TRODLLChannel,
                        TRONamedPipeChannel, TRONamedPipeServer,
                      {$ENDIF MSWINDOWS}                    

                      {$IF defined(VER140UP) OR defined(FPC)}
                        TROEventSessionManager,
                        TROInMemorySessionManager,
                        TRORemoteService,
                      {$IFEND}

                      TRODBSessionManager, TRODBEventRepository,

                      TROPoweredByRemObjectsButton,
                      TROInMemoryEventRepository,
                      TROEventReceiver,
                      TROMasterServerSessionManager,
                      {$IFDEF RemObjects_UseEncryption}
                      TROEncryptionEnvelope, TROAESEncryptionEnvelope,
                      {$ENDIF RemObjects_UseEncryption}
                      TROMasterServerEventRepository,
                      TRODesigntimeCall,
                      TROOlympiaSessionManager,
                      TROOlympiaEventRepository]);
end;

{$IFDEF FPC}
initialization
  {$i RemObjects_Core_Glyphs.lrs}
{$ENDIF}
end.
