unit uDSDebugServerTypes;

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

{$I DebugServer.inc}

interface

const
  TYPE_PLAIN: TGuid = '{00000000-0000-0000-0000-000000000000}';
  TYPE_STRINGLIST: TGuid = '{7A4C3A4D-E810-433A-B9AF-B7B3472FADB2}';
  TYPE_HEXDUMP: TGuid = '{D1660645-9ED2-4FFE-8F86-9B824534813D}';
  TYPE_XML: TGuid = '{877B0D78-3D5B-4BB9-8791-F9158341306D}';
  TYPE_EXCEPTION: TGuid = '{49381BE9-7026-4468-999D-B27B34BC9600}';
  TYPE_ENTERMETHOD: TGuid = '{1088C395-5244-4348-891E-124A7F2115A3}';
  TYPE_EXITMETHOD: TGuid = '{E2949966-15F0-4E83-948F-1D01984CBE4C}';
  TYPE_GRAPHICSTR: TGuid = '{6E353F94-42FB-4CB3-9237-E508780BE53A}';
  TYPE_SEPARATOR: TGuid = '{D745C64A-05B0-4DA4-9AF1-D0EE9E2A9E3B}';
  TYPE_GRAPHICRAW: TGuid = '{CBDDAF98-BD18-4A63-B881-24D2A090C111}';

  HEADER_LEGACY = #$02;
  FOOTER_LEGACY = #$03'CODE';
  HEADER_VER03 = #$03'DSV3';

  BLOCK_SEPARATOR = #$00;
  BLOCK_CHECKSUM = #$01;
  BLOCK_ANSI = #$02;
  BLOCK_UNICODE = #$03;
  BLOCK_GUID = #$04;
  BLOCK_RAW = #$05;

type
  TDSStrings = array of widestring;

  TDSByteArray = array of byte;

  TBinaryType = (btBytes, btString, btWideString);

  IDSBinary = interface(IInterface)
    function getAsString: string;
    function getAsWideString: widestring;
    function getBytes: TDSByteArray;
    procedure setAsString(const Value: string);
    procedure setAsWideString(const Value: widestring);
    procedure setBytes(const Value: TDSByteArray);

    function GetType : TBinaryType;

    property BinaryType: TBinaryType read GetType;

    property Bytes: TDSByteArray read getBytes write setBytes;
    property AsString: string read getAsString write setAsString;
    property AsWideString: widestring read getAsWideString write setAsWideString;
  end;

implementation

end.



