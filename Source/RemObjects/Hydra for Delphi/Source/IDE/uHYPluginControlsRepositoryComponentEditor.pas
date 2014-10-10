unit uHYPluginControlsRepositoryComponentEditor;

{$INCLUDE 'Hydra.inc'}

interface

uses
  Classes,
  {$IFDEF DELPHI5}DsgnIntf, DMDesigner, {$ELSE}DesignIntf, DesignEditors, {$ENDIF}
  uHYPluginControlsRepositoryEditor, uHYPluginControlsRepository;

type
  { THYPluginControlsRepositoryComponentEditor }
  THYPluginControlsRepositoryComponentEditor = class(TComponentEditor)
  public
    function GetVerbCount: Integer; override;
    procedure ExecuteVerb(Index: Integer); override;
    function GetVerb(Index: Integer): string; override;
  end;

  { THYPluginControlsRepositoryActionsEditor }
  THYPluginControlsRepositoryActionsEditor = class(TComponentProperty)
  public
    function GetAttributes: TPropertyAttributes; override;
    procedure GetValues(Proc: TGetStrProc); override;

  end;

implementation

uses SysUtils, ActnList, Dialogs;

{ THYPluginControlsRepositoryComponentEditor }

procedure THYPluginControlsRepositoryComponentEditor.ExecuteVerb(Index: Integer);
begin
  case Index of
    0:begin
        if assigned(gEditor) and (gEditor.ControlsRepository <> Component) then
          FreeAndNil(gEditor);

        if not assigned(gEditor) then
          gEditor := THYPluginControlsRepositoryEditor.Create(NIL, Component as THYPluginControlsRepository, Designer);

        gEditor.Show();
        gEditor.BringToFront();
      end;
  end;
end;

function THYPluginControlsRepositoryComponentEditor.GetVerb(Index: Integer): string;
begin
  case Index of
    0: result := 'Edit Host Menus and Toolbars';
  end;
end;

function THYPluginControlsRepositoryComponentEditor.GetVerbCount: Integer;
begin
  result := 1
end;

{ THYPluginControlsRepositoryActionsEditor }

function THYPluginControlsRepositoryActionsEditor.GetAttributes: TPropertyAttributes;
begin
  result := [paValueList];
end;

procedure THYPluginControlsRepositoryActionsEditor.GetValues(
  Proc: TGetStrProc);
var i: integer;
begin
  with THYRepositoryCollectionItem(GetComponent(0)).Collection.Repository do begin
    if (Actions=NIL) then Exit;

    for i := 0 to Actions.ActionCount-1 do
      Proc(Actions[i].Name);
  end;
end;

end.
