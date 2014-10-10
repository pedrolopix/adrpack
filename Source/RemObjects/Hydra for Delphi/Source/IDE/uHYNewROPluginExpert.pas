unit uHYNewROPluginExpert;

{----------------------------------------------------------------------------}
{ RemObjects' Hydra - IDE Library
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

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DesignEditors, ToolsAPI, StdCtrls, Buttons, ExtCtrls, uEWOTANewModuleExpert;

type
  THYROPluginExpert = class(TEWNewModuleExpert)
  protected
    procedure Execute; override;
    function LoadGlyph: Cardinal; override;
    function GetInternalIDString: String; override;
    function GetName: String; override;
    function GetPage: String; override;
  end;

implementation

uses uEWOTAWizards, uEWOTAHelpers, uHYIDERes, uHYNewPluginExpert, uROIDETools,
  uHYIDEAdjustPackagesForm, uHYIDETools, uEWOTARepositoryExpert;

{ THYROPluginExpert }

resourcestring
  sConvertedLaunchSB = 'Your Hydra Plugin Module was converted into a RemObjects server.'#13#13+
                       'Would you like to launch ServiceBuilder to define your Service, now?';

  sAlreadyServerLaunchSB = 'Your Hydra Plugin Module is already set up as RemObjects Server.'#13#13+
                           'Would you like to launch ServiceBuilder to define additional Services, now?';

procedure THYROPluginExpert.Execute;
begin
  if (GetPersonality() = sDelphiPersonality) and not CurrentProjectIsHydraModule then begin
    ShowMessage(sNotHydraModule);
    exit;
  end;

  if ConvertProjectToRoServer(CurrentProject()) then begin
    if MessageDlg(sConvertedLaunchSB,mtConfirmation,[mbYes,mbNo],0) = idYes then begin
      LaunchServiceBuilderForCurrentProject('');
    end;
  end
  else begin
    if MessageDlg(sAlreadyServerLaunchSB,mtConfirmation,[mbYes,mbNo],0) = idYes then begin
      LaunchServiceBuilderForCurrentProject('');
    end;
  end;
end;

function THYROPluginExpert.LoadGlyph: Cardinal;
begin
  result := LoadIcon(hInstance,'HydraROPluginWizard');
end;

function THYROPluginExpert.GetInternalIDString: String;
begin
  result := 'RemObjects.Hydra.NewROPluginWizard'
end;

function THYROPluginExpert.GetName: String;
begin
  result := 'RemObjects SDK Service Plugin'
end;

function THYROPluginExpert.GetPage: String;
begin
  result := str_PageName;
end;

initialization
  gNewRoPluginExpert := THYROPluginExpert.Create();
  gEnableRemObjectsSDK := true;
finalization
  gNewRoPluginExpert := nil;
  gEnableRemObjectsSDK := false;
end.



