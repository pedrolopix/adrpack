unit uESPEditors;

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

uses Forms, Classes, Windows, SysUtils, DesignEditors, DesignIntf,
     ToolsApi, Menus, Contnrs, ComObj, Graphics;

type
  { TESPDirBrowserStyleProperty }
  TESPDirBrowserStyleProperty = class(TClassProperty)
  private
  protected

  public
    function GetAttributes: TPropertyAttributes; override;
  end;

  { TESPDirectoryOrFileNameProperty }
  TESPDirectoryOrFileNameProperty = class(TStringProperty)
  public
    function GetAttributes: TPropertyAttributes; override;
    procedure Edit; override;
  end;


implementation

uses uESPIDEMenu, cxWebClasses, FileCtrl, Dialogs, TypInfo, Controls;

{ TESPDirBrowserStyleProperty }

function TESPDirBrowserStyleProperty.GetAttributes: TPropertyAttributes;
begin
  result := [paValueList]
end;

procedure TESPDirectoryOrFileNameProperty.Edit;
var propname : string;
    str : string;
    isdirmapping,
    ok : boolean;
begin
  inherited;

  ok := FALSE;
  propname := UpperCase(GetPropInfo^.Name);

  isdirmapping := (Pos('DIR', propname)=Length(propname)-2); // Ends with "Dir"

  str := GetPropValue(GetComponent(0), GetPropInfo^.Name, TRUE);
                     
  if (Pos('PATH', propname)>0) or isdirmapping then begin
    ok := SelectDirectory(str, [sdAllowCreate, sdPerformCreate, sdPrompt], 0);
  end
  else if (Pos('GLYPH', propname)>0) then begin
    ok := PromptForFileName(str, 'Image files (*.bmp;*.jpg;*.png;*.gif;*.jpeg)|*.bmp;*.jpg;*.png;*.gif;*.jpeg|All Files|*.*',
    'gif', 'Select '+propname);
  end;

  if ok then begin

    if not isdirmapping then begin
      if (MessageDlg('Do you want to remove the path reference?', mtConfirmation, [mbNO, mbYes], 0)=mrYes)
        then str := ExtractFileName(str);
    end;

    SetPropValue(GetComponent(0), GetPropInfo^.Name, str);
  end;
end;

function TESPDirectoryOrFileNameProperty.GetAttributes: TPropertyAttributes;
begin
  result := [paDialog];
end;

end.
