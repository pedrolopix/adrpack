unit Hydra_DX_Reg;

{----------------------------------------------------------------------------}
{ RemObjects' Hydra - Developer Express Intergration Library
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

uses Classes, uHYDXUI;

procedure Register;
begin
  RegisterComponents('RemObjects Hydra', [THYDXMenuController, THYDXToolbarController]);
end;

end.
