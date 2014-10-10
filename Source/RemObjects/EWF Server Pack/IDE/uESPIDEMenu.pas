unit uESPIDEMenu;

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
  { TESPMenuWizard }
  TESPMenuWizard = class(TInterfacedObject, IOTAWizard, IOTANotifier)
  private
    fESPMenu,
    fESPMenuColorForm,
    fESPSeparator,
    fESPSeparator2,
    fESPSeparator3 : TMenuItem;

  protected
    { Misc }
    procedure CreateMenuItems;
    procedure OnSingleBinaryWizardClick(Sender: TObject);
    procedure OnColorFormClick(Sender: TObject);

    { IOTANotifier}
    procedure AfterSave;
    procedure BeforeSave;
    procedure Destroyed;
    procedure Execute;
    procedure Modified;

    { IOTAWizard }
    function GetState: TWizardState;
    function GetIDString: string;
    function GetName: string;

  public

    constructor Create;
    destructor Destroy; override;
  end;

procedure Register;

var ESPSingleBinMenu : TMenuItem;

implementation

uses ShellAPI, Controls, Dialogs, fSingleBinaryWizard, uESPIDETools, uESPColorForm,
  uESPWizards;

var notifieridx : integer;

procedure Register;
begin
  RegisterPackageWizard(TESPMenuWizard.Create);
end;

procedure RemoveNotifier;
begin
  if (notifieridx<>-1)
    then Services.RemoveNotifier(notifieridx);
end;

{ TESPMenuWizard }

constructor TESPMenuWizard.Create;
begin
  inherited Create;

  ESPSingleBinMenu := NIL;
  CreateMenuItems;
end;

destructor TESPMenuWizard.Destroy;
begin
  FreeAndNil(fESPMenu);
  FreeAndNil(fESPMenuColorForm);
  FreeAndNil(fESPSeparator);
  FreeAndNil(fESPSeparator2);
  FreeAndNil(fESPSeparator3);
  ESPSingleBinMenu := NIL;

  inherited;
end;

function TESPMenuWizard.GetIDString: string;
begin
  Result := '{FC4A7D08-3F1C-4B1A-9FE5-FDA549DD98DB}';
end;

function TESPMenuWizard.GetName: string;
begin
  Result := 'ESPMenuWizard';
end;

// The following are stubs that Delphi never calls.
procedure TESPMenuWizard.AfterSave;
begin
end;

procedure TESPMenuWizard.BeforeSave;
begin
end;

procedure TESPMenuWizard.Destroyed;
begin
end;

procedure TESPMenuWizard.Execute;
begin
end;

function TESPMenuWizard.GetState: TWizardState;
begin
  Result := [];
end;

procedure TESPMenuWizard.Modified;
begin
end;

procedure TESPMenuWizard.CreateMenuItems;
var
  mainmenu : TMainMenu;
  lMenu : TMenuItem;
  i: Integer;
begin
  mainmenu := (BorlandIDEServices as INTAServices).MainMenu;
  for i := 0 to (mainmenu.Items.Count-1) do
    //if (Pos('&P', mainmenu.Items[i].Caption)>0) then begin // Project menu
    if (mainmenu.Items[i].Name = 'ProjectMenu') then begin // Project menu
      lMenu := mainmenu.Items[i];

      fESPSeparator := TMenuItem.Create(nil);
      fESPSeparator.Caption := '-';
      //lMenu.Insert(i2+1, fESPSeparator);
      lMenu.Add(fESPSeparator);

      fESPMenu := TMenuItem.Create(nil);
      fESPMenu.Caption := 'ESP Single &Binary Wizard...';
      fESPMenu.OnClick := OnSingleBinaryWizardClick;
      //lMenu.Insert(i2+2, fESPMenu);
      lMenu.Add(fESPMenu);

      ESPSingleBinMenu := fESPMenu;
    end
    else if (mainmenu.Items[i].Name = 'ToolsMenu') then begin // Project menu
      lMenu := mainmenu.Items[i];

      fESPSeparator2 := TMenuItem.Create(nil);
      fESPSeparator2.Caption := '-';
      lMenu.Insert(5,fESPSeparator2);

      fESPMenuColorForm := TMenuItem.Create(nil);
      fESPMenuColorForm.Caption := 'ESP Color Utility';
      fESPMenuColorForm.OnClick := OnColorFormClick;
      lMenu.Insert(5,fESPMenuColorForm);

      fESPSeparator3 := TMenuItem.Create(nil);
      fESPSeparator3.Caption := '-';
      lMenu.Insert(5,fESPSeparator3);
    end;
end;

procedure TESPMenuWizard.OnSingleBinaryWizardClick(Sender: TObject);
begin
  with TSingleBinaryForm.Create(Application) do try
    ShowModal;
  finally
    Free;
  end;
end;

function GetBinDir: string;
begin
  result := ExtractFilePath(GetDllPath);
  result := IncludeTrailingBackslash(Copy(result,1,Length(result)-7))+'Bin\';
end;

procedure TESPMenuWizard.OnColorFormClick(Sender: TObject);
begin
  ShellExecute(Application.Handle,'open',pChar(GetBinDir()+'ColorPicker.exe'),nil,nil,SW_SHOWNORMAL);
end;


end.
