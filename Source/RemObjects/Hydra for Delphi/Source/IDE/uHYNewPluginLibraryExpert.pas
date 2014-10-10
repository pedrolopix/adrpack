unit uHYNewPluginLibraryExpert;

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
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms,
  Dialogs, ToolsAPI, StdCtrls, Buttons, ExtCtrls, uEWOTANewProjectExpert;

type
  THYNewPluginLibraryExpert = class(TEWNewProjectExpert)
  public
    procedure Execute; override;
    function GetComment: String; override;
    function LoadGlyph: Cardinal; override;
    function GetInternalIDString: String; override;
    function GetName: String; override;
    function GetPage: String; override;
  end;

implementation

uses
  uEWOTAWizards, uEWOTAHelpers, uHYIDERes, uEWOTARepositoryExpert,
  uHYNewModuleControllerExpert, uHYNewPluginExpert, uHYIDETools,
  uHYNewPluginLibraryProjectWizard;

{ THYNewPluginLibraryExpert }

procedure THYNewPluginLibraryExpert.Execute;
var
  lProject:IOTAProject;
  {I: Integer;
  n:TOTAOptionNameArray;
  s:string;}
begin

  with THYNewPluginLibraryProjectWizardForm.Create(Application) do try
    ProjectPersonality := GetPersonality();
    Values.Values['TemplatePath'] := FixFileExtension(GetHydraTemplateDir(GetPersonality())+'PluginModule\$(ProjectName).dpr', GetPersonality());
    if Execute() then begin
      lProject := CreateNewProjectFromTemplateFolder(Values.Values['TemplatePath'],Values.Values['ProjectPath'],Values);

      if Assigned(lProject) then begin
        CurrentProjectGroup.ActiveProject := lProject;
        (THYNewPluginExpert.Create(GetPersonality()) as IOTAWizard).Execute();
      end;
    end;
  finally
    Free();
  end;
end;

function THYNewPluginLibraryExpert.GetComment: String;
begin

end;

function THYNewPluginLibraryExpert.LoadGlyph: Cardinal;
begin
  result := LoadIcon(hInstance,'HydraPluginLibraryWizard');
end;

function THYNewPluginLibraryExpert.GetInternalIDString: String;
begin
  result := 'RemObjects.Hydra.NewHydraModule'
end;

function THYNewPluginLibraryExpert.GetName: String;
begin
  result := 'Plugin Module'
end;

function THYNewPluginLibraryExpert.GetPage: String;
begin
  result := str_PageName;
end;

end.

