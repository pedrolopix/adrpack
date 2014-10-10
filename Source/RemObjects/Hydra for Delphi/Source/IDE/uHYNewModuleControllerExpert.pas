unit uHYNewModuleControllerExpert;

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
  {$IFDEF DELPHI5}DsgnIntf, {$ENDIF}
  {$IFDEF DELPHI6UP}DesignEditors, {$ENDIF}
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ToolsAPI, StdCtrls, Buttons, ExtCtrls, uEWOTANewModuleExpert;

type
  THYNewModuleControllerExpert = class(TEWNewModuleExpert)
  public
    procedure Execute; override;
    function GetComment: String; override;
    function LoadGlyph: Cardinal; override;
    function GetInternalIDString: String; override;
    function GetName: String; override;
    function GetPage: String; override;


  end;

implementation

uses uEWOTAWizards, uEWOTAHelpers, uHYIDERes, uHYNewPluginExpert, uHYIDETools;

{ THYNewModuleControllerExpert }

procedure THYNewModuleControllerExpert.Execute;
begin
  CreateNewModuleFromTemplateFile(GetHydraTemplateDir(GetPersonality())+'NewModuleController.pas',
    FixFileExtension('ModuleController.pas', GetPersonality()), 'THYModuleController');
end;

function THYNewModuleControllerExpert.GetComment: String;
begin

end;

function THYNewModuleControllerExpert.LoadGlyph: Cardinal;
begin
  result := LoadIcon(hInstance,'HydraModuleControllerWizard');
end;

function THYNewModuleControllerExpert.GetInternalIDString: String;
begin
  result := 'RemObjects.Hydra.ModuleController'
end;

function THYNewModuleControllerExpert.GetName: String;
begin
  result := 'Hydra Module Controller'
end;

function THYNewModuleControllerExpert.GetPage: String;
begin
  result := str_PageName;
end;

end.
 
