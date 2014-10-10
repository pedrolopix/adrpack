unit fMainForm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ToolWin, ComCtrls, Menus, ActnList, ImgList, Grids, ValEdit,
  uROClient, uHYRODLReader, uHYModuleManager, StdCtrls, ExtCtrls, OleCtrls,
  SHDocVw, Buttons;

type
  TMainForm = class(TForm)
    StatusBar: TStatusBar;
    MainMenu: TMainMenu;
    File1: TMenuItem;
    ToolBar: TToolBar;
    ImageList: TImageList;
    ActionList: TActionList;
    actExit: TAction;
    actOpen: TAction;
    actRefresh: TAction;
    actClose: TAction;
    Close1: TMenuItem;
    Close2: TMenuItem;
    N1: TMenuItem;
    Refresh1: TMenuItem;
    N2: TMenuItem;
    Exit1: TMenuItem;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    ToolButton4: TToolButton;
    ToolButton5: TToolButton;
    ModuleManager: THYModuleManager;
    RODLReader: THYRODLReader;
    OpenDialog: TOpenDialog;
    ToolButton6: TToolButton;
    Panel1: TPanel;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    modFileName: TEdit;
    modName: TEdit;
    modVersion: TEdit;
    modUserData: TEdit;
    Label5: TLabel;
    modPrivilege: TEdit;
    Label6: TLabel;
    modDescription: TMemo;
    pc_Pages: TPageControl;
    tsVisualPlugins: TTabSheet;
    tsNonVisualPlugins: TTabSheet;
    tsServicePlugins: TTabSheet;
    lvVisualPlugins: TListView;
    lvNonVisualPlugins: TListView;
    lvServicePlugins: TListView;
    tsRODL: TTabSheet;
    actTestVisualPlugin: TAction;
    actTestNonVisualPlugin: TAction;
    tsServiceDocs: TTabSheet;
    wbDocumentation: TWebBrowser;
    wbRODL: TWebBrowser;
    Panel2: TPanel;
    Panel3: TPanel;
    BitBtn1: TBitBtn;
    Panel4: TPanel;
    BitBtn2: TBitBtn;
    procedure actExitExecute(Sender: TObject);
    procedure actOpenExecute(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure ModuleManagerAfterLoadModule(Sender: THYModuleManager;
      aModule: THYModule);
    procedure ModuleManagerAfterUnloadModule(Sender: THYModuleManager;
      const aFileName: String);
    procedure actRefreshExecute(Sender: TObject);
    procedure actCloseExecute(Sender: TObject);
    procedure ActionListUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure actTestVisualPluginExecute(Sender: TObject);
    procedure actTestNonVisualPluginExecute(Sender: TObject);
    procedure lvVisualPluginsDblClick(Sender: TObject);
    procedure lvNonVisualPluginsDblClick(Sender: TObject);

  private

  public
    procedure ExploreModule(const aFileName : string);
  end;

var
  MainForm: TMainForm;

implementation

uses
  uHYModuleController, uHYIntf, uHYPluginFactories, TypInfo,
  fPluginTester, fVisualPluginTester, fNonVisualPluginTester;

{$R *.dfm}

procedure TMainForm.actExitExecute(Sender: TObject);
begin
  Close;
end;

procedure TMainForm.actOpenExecute(Sender: TObject);
begin
  if OpenDialog.Execute then begin
    ExploreModule(OpenDialog.FileName);
  end;
end;

procedure SetNodeImage(aNode : TTreeNode; anImageIndex : integer);
begin
  aNode.ImageIndex := anImageIndex;
  aNode.SelectedIndex := anImageIndex;
  aNode.StateIndex := anImageIndex;
end;

procedure TMainForm.ExploreModule(const aFileName: string);
begin
  with ModuleManager do begin
    UnloadModules;

    LoadModule(aFileName);
  end;
end;

procedure TMainForm.FormCreate(Sender: TObject);
begin
  pc_Pages.ActivePageIndex := 0;
  if ParamCount() > 0 then
    ExploreModule(ParamStr(1));
end;

procedure TMainForm.ModuleManagerAfterLoadModule(Sender: THYModuleManager; aModule: THYModule);

  function AddListItem(aPLuginDescriptor : THYPluginDescriptor; aListView : TListView) : TListItem;
  begin
    result := aListView.Items.Add;
    with aPLuginDescriptor do begin
      result.Caption := Name;
      result.SubItems.Add(Format('%d.%d', [MajorVersion, MinorVersion]));
      result.SubItems.Add(Description);
      result.SubItems.Add(RequiredPrivilege);
      result.SubItems.Add(UserData);
    end;
  end;

var i : integer;
    plugindesc : THYPluginDescriptor;
    ss : TStringList;
    xmlfilename : string;
begin
  with aModule, aModule.ModuleController do begin
    modFileName.Text := aModule.FileName;
    modName.Text := Descriptor.Name;
    modDescription.Lines.Text := Descriptor.Description;
    modVersion.Text := Format('%d.%d', [Descriptor.MajorVersion, Descriptor.MinorVersion]);
    modUserData.Text := Descriptor.UserData;
    modPrivilege.Text := Descriptor.RequiredPrivilege;

    // Lists Visual plugins
    lvVisualPlugins.Items.Clear;
    for i := 0 to (FactoryCount-1) do begin
      plugindesc := Factories[i].Descriptor;
      if (plugindesc.PluginType<>ptVisual) then Continue;

      AddListItem(plugindesc, lvVisualPlugins);
    end;
    tsVisualPlugins.Caption := Format('Visual Plugins (%d)', [lvVisualPlugins.Items.Count]);

    // Lists NonVisual plugins
    lvNonVisualPlugins.Items.Clear;
    for i := 0 to (FactoryCount-1) do begin
      plugindesc := Factories[i].Descriptor;
      if (plugindesc.PluginType<>ptNonVisual) then Continue;

      AddListItem(plugindesc, lvNonVisualPlugins);
    end;
    tsNonVisualPlugins.Caption := Format('NonVisual Plugins (%d)', [lvNonVisualPlugins.Items.Count]);

    // Lists Service plugins
    lvServicePlugins.Items.Clear;
    for i := 0 to (FactoryCount-1) do begin
      plugindesc := Factories[i].Descriptor;
      if (plugindesc.PluginType<>ptService) then Continue;

      AddListItem(plugindesc, lvServicePlugins);
    end;
    tsServicePlugins.Caption := Format('Service Plugins (%d)', [lvServicePlugins.Items.Count]);

    // RODL
    ss := TStringList.Create;
    try
      ss.Text := RODLReader.ReadModuleRODL(aModule.Handle);

      if (ss.Text<>'') then begin
        xmlfilename := IncludeTrailingPathDelimiter(ExtractFilePath(Application.ExeName))+'tempRODL.xml';
        ss.SaveToFile(xmlfilename);
        wbRODL.Navigate(xmlfilename);
        tsRODL.Caption := 'RODL';

        ss.Text := RODLReader.Transform(ss.Text);
        xmlfilename := IncludeTrailingPathDelimiter(ExtractFilePath(Application.ExeName))+'tempRODL.html';
        ss.SaveToFile(xmlfilename);
        wbDocumentation.Navigate(xmlfilename);
        tsServiceDocs.Caption := 'RODL Documentation';
      end
      else begin
        tsRODL.Caption := 'RODL (not available)';
        tsServiceDocs.Caption := 'RODL Documentation (not available)';
        wbRODL.Navigate('');
        wbDocumentation.Navigate('');
      end;
    finally
      ss.Free;
    end;
  end;
end;

procedure TMainForm.ModuleManagerAfterUnloadModule(
  Sender: THYModuleManager; const aFileName: String);
begin
  if (csDestroying in ComponentState) then Exit;

  modFileName.Text := '';
  modName.Text := '';
  modDescription.Lines.Text := '';
  modVersion.Text := '';
  modUserData.Text := '';
  modPrivilege.Text := '';

  lvVisualPlugins.Items.Clear;
  tsVisualPlugins.Caption := Format('Visual Plugins', []);

  lvNonVisualPlugins.Items.Clear;
  tsNonVisualPlugins.Caption := Format('NonVisual Plugins', []);

  lvServicePlugins.Items.Clear;
  tsServicePlugins.Caption := Format('Service Plugins', []);

  tsRODL.Caption := 'RODL';
  tsServiceDocs.Caption := 'RODL Documentation';
  wbRODL.Navigate('');
  wbDocumentation.Navigate('');
end;

procedure TMainForm.actRefreshExecute(Sender: TObject);
begin
  if (ModuleManager.ModuleCount=1)
    then ExploreModule(ModuleManager.Modules[0].FileName);
end;

procedure TMainForm.actCloseExecute(Sender: TObject);
begin
  ModuleManager.UnloadModules
end;

procedure TMainForm.ActionListUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  actClose.Enabled := ModuleManager.ModuleCount=1;
  actRefresh.Enabled := ModuleManager.ModuleCount=1;
  actTestVisualPlugin.Enabled := lvVisualPlugins.Selected<>NIL;
  actTestNonVisualPlugin.Enabled := lvNonVisualPlugins.Selected<>NIL;

  Handled := TRUE;
end;

procedure TMainForm.actTestVisualPluginExecute(Sender: TObject);
begin
  TestPlugin(TVisualPluginTester, ModuleManager, lvVisualPlugins.Selected.Caption);
end;

procedure TMainForm.actTestNonVisualPluginExecute(Sender: TObject);
begin
  TestPlugin(TNonVisualPluginTester, ModuleManager, lvNonVisualPlugins.Selected.Caption);
end;

procedure TMainForm.lvVisualPluginsDblClick(Sender: TObject);
begin
  actTestVisualPlugin.Execute
end;

procedure TMainForm.lvNonVisualPluginsDblClick(Sender: TObject);
begin
  actTestNonVisualPlugin.Execute
end;

end.
