unit EWFServerPack_Indy_Reg;

{----------------------------------------------------------------------------}
{ RemObjects EWF Server Pack 2.0 - Indy Library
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

procedure Register;

implementation

uses Classes, uESPCore, uESPConsts, uESPIndyDispatch;

procedure Register;
begin
  RegisterComponents(ProductNameStr, [TESPIndyHTTPServer]);
end;

end.
