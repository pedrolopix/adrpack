unit uESPRes;

{----------------------------------------------------------------------------}
{ RemObjects EWF Server Pack 2.0 - Core Library
{
{ compiler: Delphi 6 and up
{ platform: Win32
{
{ (c)opyright RemObjects Software. All rights reserved.
{
{ Using this code requires a valid license of RemObjects EWF Server Pack 2.0
{ which can be obtained at http://www.remobjects.com.
{----------------------------------------------------------------------------}

{$INCLUDE EWFServerPack.inc}

interface

const
  str_Author = 'RemObjects Software, Inc.';
  str_ProductName = 'EWF Server Pack';
  str_Page = 'ExpressWeb Framework';

  InvalidEWFSuffixes: array[0..3] of string = ('2.', '5.', '6.', '7.');

function FixEWFFileName(const FileName: string): string;

implementation

uses SysUtils, Dialogs;

function FixEWFFileName(const FileName: string): string;
var
  i: integer;
begin
  result := ChangeFileExt(FileName,'');
  result := StringReplace(result, '.', '_', [rfReplaceAll]); // EWF 1.2/1.5 fix
  //MessageDlg(FileName+'->'+result, mtInformation, [mbOK], 0);
//  for i := 0 to High(InvalidEWFSuffixes) do
//    result := StringReplace(FileName, '.' + InvalidEWFSuffixes[i], '_' + InvalidEWFSuffixes[i], [rfReplaceAll]); // EWF 1.2/1.5 fix
end;

end.

