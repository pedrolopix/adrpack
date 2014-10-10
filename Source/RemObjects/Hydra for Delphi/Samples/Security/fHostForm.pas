unit fHostForm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uHYUserProfile, uHYModuleManager, ActnList, Menus, ComCtrls,
  ExtCtrls, uHYIntf;

type
  THostForm = class(TForm)
    MainMenu: TMainMenu;
    File1: TMenuItem;
    Logout1: TMenuItem;
    N1: TMenuItem;
    Exit1: TMenuItem;
    ActionList: TActionList;
    actLogout: TAction;
    actExit: TAction;
    StatusBar: TStatusBar;
    MainPanel: TPanel;
    ModuleManager: THYModuleManager;
    procedure actLogoutExecute(Sender: TObject);
    procedure actExitExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormHide(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    fEditForm : IHYVisualPlugin;

  public

  end;

var
  HostForm: THostForm;

implementation

uses dmMainData;

{$R *.dfm}

procedure THostForm.actExitExecute(Sender: TObject);
begin
  Close;
end;

procedure THostForm.actLogoutExecute(Sender: TObject);
begin
  MainData.DoLogin;
end;

procedure THostForm.FormShow(Sender: TObject);
var intfinstance : IInterface;
begin
  // The names of the modules to load were assigned at design-time
  // See property ModuleManager.ModulesToLoad
  ModuleManager.LoadModules;

  ModuleManager.CreateInstance('MyFirstSecurePlugin', intfinstance);

  fEditForm := intfinstance as IHYVisualPlugin;
  fEditForm.ShowParented(MainPanel);
end;

procedure THostForm.FormHide(Sender: TObject);
begin
  fEditForm := NIL;

  ModuleManager.UnloadModules;
end;

procedure THostForm.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  fEditForm := NIL;

  ModuleManager.UnloadModules;
end;

end.
