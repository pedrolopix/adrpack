unit uESPIDETools;

{----------------------------------------------------------------------------}
{ RemObjects EWF Server Pack 2.0 - IDE Integration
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

uses ToolsAPI;

const MaxSourceSize = 10000;

{ Misc }
function IsEWFProject(out IsSingleBin : boolean) : boolean;

{ Source access helpers }
function ReadModuleSource(const aModule: IOTAModule) : string;
procedure WriteModuleSource(const aModule: IOTAModule; const Source  : string);

{ Service access helpers  }
function ModuleServices : IOTAModuleServices;
function CurrentProject : IOTAProject;
function MessageServices: IOTAMessageServices;
function Services : IOTAServices;
function ActionServices : IOTAActionServices;

implementation

uses SysUtils, uESPConsts;

{ Misc }
function IsEWFProject(out IsSingleBin : boolean) : boolean;
var src : string;
begin
  src := UpperCase(ReadModuleSource(CurrentProject));
  result := (Pos(UpperCase('TcxWebHomeDataModule'), src)>0);

  IsSingleBin := (Pos(UpperCase(ESPRCFileName), src)>0) and (Pos(UpperCase(ESPRESFileName), src)>0);
end;

{ Source access helpers }
function ReadModuleSource(const aModule: IOTAModule) : string;
var l, i : integer;
    editor : IOTASourceEditor;
    reader : IOTAEditReader;
begin
  result := '';
  with aModule do
    for i := 0 to GetModuleFileCount-1 do begin
      if Supports(GetModuleFileEditor(i), IOTASourceEditor, editor) then begin
        // TODO: find a way not to depend on files smaller than 10k... I only use this for DPRs so it's fine for now
        SetLength(result, MaxSourceSize);
        //l := 0; to remove warning

        reader := editor.CreateReader;
        l := reader.GetText(0, @result[1], MaxSourceSize);
        reader := NIL;

        SetLength(result, l);
        Exit;
      end;
    end;
end;

procedure WriteModuleSource(const aModule: IOTAModule; const Source  : string);
var i : integer;
    editor : IOTASourceEditor;
    writer : IOTAEditWriter;
begin
  with aModule do
    for i := 0 to GetModuleFileCount-1 do begin
      if Supports(GetModuleFileEditor(i), IOTASourceEditor, editor) then begin
        writer := editor.CreateWriter;
        writer.DeleteTo(MaxInt);
        writer.Insert(PChar(Source));
        writer := NIL;
      end;
    end;
end;

{ Service access helpers }
function ModuleServices : IOTAModuleServices;
begin
  result := (BorlandIDEServices as IOTAModuleServices);
end;

function CurrentProject : IOTAProject;
var services: IOTAModuleServices;
    module: IOTAModule;
    project: IOTAProject;
    projectgroup: IOTAProjectGroup;
    multipleprojects: Boolean;
    i: Integer;
begin
  result := NIL;

  multipleprojects := False;
  services := ModuleServices;

  if (services=NIL) then Exit;

  for I := 0 to (services.ModuleCount-1) do begin
    module := services.Modules[I];
    if (module.QueryInterface(IOTAProjectGroup, ProjectGroup) = S_OK) then begin
      result := ProjectGroup.ActiveProject;
      Exit;
    end

    else if module.QueryInterface(IOTAProject, Project) = S_OK then begin
      if (result=NIL)
        then result := Project // Found the first project, so save it
        else multipleprojects := True; // It doesn't look good, but keep searching for a project group
    end;
  end;

  if multipleprojects then result := nil;
end;

function MessageServices: IOTAMessageServices;
begin
  result := (BorlandIDEServices as IOTAMessageServices);
end;

function Services : IOTAServices;
begin
  result := (BorlandIDEServices as IOTAServices);
end;

function ActionServices : IOTAActionServices;
begin
  result := (BorlandIDEServices as IOTAActionServices)
end;

end.
