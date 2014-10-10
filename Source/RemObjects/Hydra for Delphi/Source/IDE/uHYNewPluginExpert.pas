unit uHYNewPluginExpert;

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
  Dialogs, ToolsAPI, StdCtrls, Buttons, ExtCtrls, uEWOTANewModuleExpert;

type
  THYNewPluginExpert = class(TEWNewModuleExpert)
  protected
    procedure Execute; override;
    function LoadGlyph: Cardinal; override;
    function GetInternalIDString: String; override;
    function GetName: String; override;
    function GetPage: String; override;
  end;

var
  gNewRoPluginExpert: IOTAWizard;

resourcestring
  sNotHydraModule = 'The current project is not a Hydra Module.'#13+
                    'Plugins can only be added to Hydra Module projects.'#13#13+
                    'To start a new plugin, select the New Hydra Module Wizard.';

implementation

uses Registry, uEWOTAWizards, uEWOTAHelpers, uHYIDERes, uHYNewPluginWizard,
  uHYWizard, uHYIDETools, uHYIDEAdjustPackagesForm, uEWOTARepositoryExpert;

{ THYNewPluginExpert }

procedure THYNewPluginExpert.Execute;
var
  lTemplateName: String;
begin
  if (GetPersonality() = sDelphiPersonality) and not CurrentProjectIsHydraModule then begin
    ShowMessage(sNotHydraModule);
    exit;
  end;

  with THYNewPluginWizardForm.Create(Application) do try

    // For now, no RO plugins in .NET projects
    EnableRemoteServicePlugin := Assigned(gNewRoPluginExpert) and (GetPersonality() = sDelphiPersonality);

    // .NET projects will need namespace
    Values.Values['Namespace'] := CurrentProject.GetProjectOptions.Values['DefaultNamespace'];

    if Execute() then begin

      if GetPersonality() = sDelphiPersonality then begin
        if Values.Values['PluginType'] = 'RemoteService' then begin
          if THYAdjustPackagesForm.Execute(Application,false,true) then
            (gNewRoPluginExpert as IOTAWizard).Execute();
          exit;
        end
        else begin
          if THYAdjustPackagesForm.Execute(Application) then begin
            lTemplateName := Values.Values['PluginType']+'Plugin';
            CreateNewModuleFromTemplateFile(FixFileExtension(GetHydraTemplateDir(GetPersonality())+'New'+lTemplateName+'.pas', GetPersonality()),
                                            FixFileExtension(lTemplateName+'.pas', GetPersonality()),
                                            'THY'+lTemplateName, Values);
          end;
        end;
      end
      else begin
        lTemplateName := Values.Values['PluginType']+'Plugin';
        CreateNewModuleFromTemplateFile(FixFileExtension(GetHydraTemplateDir(GetPersonality())+'New'+lTemplateName+'.pas', GetPersonality()),
                                       FixFileExtension(lTemplateName+'.pas', GetPersonality()),
                                       lTemplateName, Values);
      end;


    end;
  finally
    Free();
  end;
end;


function THYNewPluginExpert.LoadGlyph: Cardinal;
begin
  result := LoadIcon(hInstance,'HydraPluginWizard');
end;

function THYNewPluginExpert.GetInternalIDString: String;
begin
  result := 'RemObjects.Hydra.NewPluginWizard'
end;

function THYNewPluginExpert.GetName: String;
begin
  result := 'Hydra Plugin'
end;

function THYNewPluginExpert.GetPage: String;
begin
  result := str_PageName;
end;

end.

