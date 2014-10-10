unit uDSDebugServerHelpers;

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

{$IFDEF DEBUG_GRAPHICS}
{$IFDEF MSWINDOWS}
uses
  Graphics;
{$ENDIF}
{$IFDEF LINUX}
uses
  QGraphics;
{$ENDIF}
{$ENDIF DEBUG_GRAPHICS}

function GetModule: string;
function GetModuleNameAndPath: string;
function GetMachine: string;
function GetProject: string;

{ from eStrings.pas }
function TrueFalseString(iValue: boolean): string;
function HexLongword(iLongword: longword): string; overload;
function HexLongword(iPointer: pointer): string; overload;
function HexString(iData: pointer; iSize: longword): string;

{ from eImages }
{$IFDEF DEBUG_GRAPHICS}
function SaveGraphicToString(iGraphic: TGraphic): string;
{$ENDIF DEBUG_GRAPHICS}

implementation

uses
  SysUtils, Classes,
  {$IFDEF MSWINDOWS}Windows{$ENDIF MSWINDOWS}
  {$IFDEF LINUX}Libc{$ENDIF LINUX};

{$IFDEF MSWINDOWS}

function GetModuleName(iModule: THandle): string;
var
  Buffer: array[0..261] of Char;
begin
  SetString(result, Buffer, GetModuleFileName(iModule, Buffer, SizeOf(Buffer)));
  result := LowerCase(ExtractFileName(result));
end;
{$ENDIF}

function GetProject: string;
begin
  result := GetModuleName(MainInstance);
  result := LowerCase(ExtractFileName(result));
end;

function GetModule: string;
begin
  result := GetModuleName(HInstance);
  result := LowerCase(ExtractFileName(result));
end;

function GetModuleNameAndPath: string;
begin
  result := GetModuleName(HInstance);
end;

function GetMachine: string;
{$IFDEF LINUX}
const
  MAX_COMPUTERNAME_LENGTH = 255;
  {$ENDIF}
var
  Name: array[0..MAX_COMPUTERNAME_LENGTH] of char;
  Size: longword;
begin
  Size := MAX_COMPUTERNAME_LENGTH + 1;
  {$IFDEF MSWINDOWS}
  if GetComputerName(@Name, Size) then
    {$ENDIF MSWINDOWS}
    {$IFDEF LINUX}
    if gethostname(@Name, Size) = 0 then
      {$ENDIF LINUX}
      result := LowerCase(StrPas(Name))
    else
      result := ''
end;

{ Helper functions from eStrings.pas }

function TrueFalseString(iValue:boolean):string;
begin
  case iValue of
    true:result := 'true';
    else result := 'false';
  end;
end;

function HexByte(iByte:byte):shortstring;
const h : string[16] = '0123456789abcdef';
begin
 result[0]:=#2;
 result[1]:=h[iByte shr 4  +1];
 result[2]:=H[iByte and $f  +1];
end;

function HexWord(iWord:word):string;
begin
  result := HexByte(iWord shr 8)+HexByte(iWord and $ff);
end;

function HexLongword(iLongword:longword):string;
begin
 result := HexWord(iLongword shr 16)+HexWord(iLongword and $FFFF);
end;

function HexLongword(iPointer:pointer):string;
begin
 result := HexWord(longword(iPointer) shr 16)+HexWord(longword(iPointer) and $FFFF);
end;

function HexString(iData:pointer; iSize:longword):string;
var i:longword;
begin
  result := '';
  if iSize = 0 then
    exit;
  for i := 0 to iSize-1 do begin
    result := result+HexByte(pByte(iData)^);
    inc(longword(iData));
  end;
end;

{ from eImages }

{$IFDEF DEBUG_GRAPHICS}
function SaveGraphicToString(iGraphic: TGraphic): string;
var
  Stream: TStringStream;
begin
  Stream := TStringStream.Create('');
  try
    iGraphic.SaveToStream(Stream);
    result := Stream.DataString;
  finally
    Stream.Free;
  end;
end;
{$ENDIF DEBUG_GRAPHICS}

end.

