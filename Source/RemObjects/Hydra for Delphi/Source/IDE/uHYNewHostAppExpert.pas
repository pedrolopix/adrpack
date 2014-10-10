unit uHYNewHostAppExpert;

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
  ToolsAPI, StdCtrls, Buttons, ExtCtrls, uEWOTANewProjectExpert;

type
  THYNewHostAppExpert = class(TEWNewProjectExpert)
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
  uHYNewHostAppProjectWizard, uHYIDEAdjustPackagesForm;

{ THYNewHostAppExpert }

procedure THYNewHostAppExpert.Execute;
var
  lProject:IOTAProject;
  {I: Integer;
  n:TOTAOptionNameArray;
  s:string;}
begin

  with THYNewHostAppProjectWizardForm.Create(Application) do try
    Values.Values['TemplatePath'] := GetHydraTemplateDir(GetPersonality())+'NewHostApp\$(ProjectName).dpr';
    if Execute() then begin
      lProject := CreateNewProjectFromTemplateFolder(Values.Values['TemplatePath'],Values.Values['ProjectPath'],Values);

      if Assigned(lProject) then begin
        CurrentProjectGroup.ActiveProject := lProject;
        THYAdjustPackagesForm.Execute(Application);
      end;
    end;
  finally
    Free();
  end;
end;

function THYNewHostAppExpert.GetComment: String;
begin

end;

function THYNewHostAppExpert.LoadGlyph: Cardinal;
begin
  result := LoadIcon(hInstance,'HydraHostAppWizard');
end;

function THYNewHostAppExpert.GetInternalIDString: String;
begin
  result := 'RemObjects.Hydra.NewHostApp'
end;

function THYNewHostAppExpert.GetName: String;
begin
  result := 'Host Application'
end;

function THYNewHostAppExpert.GetPage: String;
begin
  result := str_PageName;
end;

end.

