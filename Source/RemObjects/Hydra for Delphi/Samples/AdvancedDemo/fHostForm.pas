unit fHostForm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, StdCtrls, uHYIntf, ComCtrls,
  Buttons, uHYModuleController, ActnList, ToolWin, Menus, ImgList,
  uHYModuleManager;

type
  THostForm = class(TForm)
    StatusBar1: TStatusBar;
    MainMenu: TMainMenu;
    File1: TMenuItem;
    TreeView: TTreeView;
    Splitter1: TSplitter;
    MainPanel: TPanel;
    ModuleManager: THYModuleManager;
    ActionList: TActionList;
    actExit: TAction;
    Exit1: TMenuItem;
    ImageList: TImageList;
    miPlugin: TMenuItem;
    procedure FormCreate(Sender: TObject);
    procedure actExitExecute(Sender: TObject);
    procedure TreeViewDblClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    fCurrentForm : IHYVisualPlugin;

    procedure ReleaseForm;
    procedure LoadLocalModules;

  public
  end;

var
  HostForm: THostForm;

implementation

uses
  uHYPluginFactories;

{$R *.dfm}

procedure THostForm.FormCreate(Sender: TObject);
begin
  LoadLocalModules;
end;

procedure THostForm.LoadLocalModules;
var i, x : integer;
    //node,
    parentnode: TTreeNode;
    controller : THYModuleController;
    plugindescriptor : THYPLuginDescriptor;
begin
  TreeView.Items.BeginUpdate;
  with ModuleManager do try
    // Clears everything
    ReleaseForm;

    UnloadModules;
    TreeView.Items.Clear;

    // Loads the modules in the directory
    LoadModules('*.dll');

    // Builds then treeview
    for i := 0 to (ModuleCount-1) do begin
      controller := Modules[i].ModuleController;

      parentnode := TreeView.Items.AddChildObject(NIL, controller.Descriptor.Name, controller);

      for x := 0 to (controller.PluginDescriptorCount-1) do begin
        plugindescriptor := controller.PluginDescriptors[x];

        //node :=
        TreeView.Items.AddChildObject(parentnode,
                                      plugindescriptor.Name,
                                      plugindescriptor);
      end;
    end;
  finally
    TreeView.FullExpand;
    TreeView.Items.EndUpdate;
  end;
end;

procedure THostForm.ReleaseForm;
begin
  ModuleManager.ReleaseInstance(fCurrentForm);
end;

procedure THostForm.actExitExecute(Sender: TObject);
begin
  Close;
end;

procedure THostForm.TreeViewDblClick(Sender: TObject);
var plugindesc : THYPluginDescriptor;
    menuitem : TMenuItem;
    pluginactions : TActionList;
    i : integer;
begin
  with TreeView do begin
    if (Selected=NIL) or (Selected.Parent=NIL) then Exit;

    plugindesc := THYPluginDescriptor(Selected.Data);

    ModuleManager.CreateVisualPlugin(plugindesc.Name, fCurrentForm);
    fCurrentForm.ShowParented(MainPanel);

    // Builds menu items and toolbuttons
    pluginactions := fCurrentForm.PluginActions;
    if (pluginactions=NIL) then Exit;

    MainMenu.Images.Clear;
    MainMenu.Images.AddImages(pluginactions.Images);

    for i := 0 to pluginactions.ActionCount-1 do begin
      menuitem := TMenuItem.Create(TComponent(fCurrentForm.GetObject));
      menuitem.Action := pluginactions[i];
      miPlugin.Add(menuitem);
    end;
  end;
end;

procedure THostForm.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  ReleaseForm;
end;

end.
