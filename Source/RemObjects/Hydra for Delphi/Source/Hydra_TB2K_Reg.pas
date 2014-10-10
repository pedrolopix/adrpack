unit Hydra_TB2K_Reg;

{----------------------------------------------------------------------------}
{ RemObjects' Hydra - Toolbar 2000 Integration Library
{
{ compiler: Delphi 6 and up, Kylix 3 and up
{ platform: Win32, Linux
{
{ (c)opyright RemObjects Software. all rights reserved.
{
{ Using this code requires a valid license of Hydra
{ which can be obtained at http://www.remobjects.com.
{----------------------------------------------------------------------------}

{$I Hydra.inc}

interface

procedure Register;

implementation

uses Classes, uHYTB2KUI;

procedure Register;
begin
  RegisterComponents('RemObjects Hydra', [THYTB2KMenuController, THYTB2KToolbarController]);
end;


end.
