unit Hydra_Core_Reg;

{----------------------------------------------------------------------------}
{ RemObjects' Hydra - Core Library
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

{$R Hydra_Core_Glyphs.res}

procedure Register;

implementation

uses
  Classes, uHYModuleManager, uHYUserProfile, uHYStdVCLUI, 
  uHYPluginControlsRepository, uHYFileUtils;

procedure Register;
begin
  RegisterComponents('RemObjects Hydra', [THYModuleManager, THYUserProfile, THYStdVCLMenuController,
                               THYStdVCLToolbarController, THYPluginControlsRepository, THYDirectoryManager]);
end;

end.
