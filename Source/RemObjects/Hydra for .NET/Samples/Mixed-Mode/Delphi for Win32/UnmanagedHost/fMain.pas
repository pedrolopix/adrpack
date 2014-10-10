unit fMain;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls,
  uHYModuleManager, uHYIntf, uHYInterfaceHelpers,
  ManagedSharedCode_Import;

type
  TMainForm = class(TForm, IDispatch, IHostSample)
    HYModuleManager1: THYModuleManager;
    pnl_Host: TPanel;
    lb_Plugins: TListBox;
    Button1: TButton;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure Button1Click(Sender: TObject);
    procedure lb_PluginsDblClick(Sender: TObject);
  private
    fCurrentPlugin: IHYPlugin;

    { IDispatch }
    // because all crossplatform interfaces descent from IDispatch,
    // we need to implem,ent IDispatch for IHostSample to work.
    // It will never be used, so we can just use the THYFakeIDispatch
    // helper class for this.
    fFakeIDispatch: THYFakeIDispatch;
    property FakeIDispatch: THYFakeIDispatch read fFakeIDispatch implements IDispatch;

    { IHostSample }
    procedure SetHostCaption(const aCaption: WideString); safecall;

  public
  end;

var
  MainForm: TMainForm;

implementation

uses
  uHYCLRHelpers, uHYCrossPlatformInterfaces;

{$R *.dfm}

procedure TMainForm.Button1Click(Sender: TObject);
begin
  ShowMessage('This is a test');
end;

procedure TMainForm.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  // free the loaded plugin before the form (and the module manager)
  // gets disposed, unloading the plugin modules
  fCurrentPlugin := nil;
end;

procedure TMainForm.FormCreate(Sender: TObject);
var
  lSearch: TSearchRec;
  lOk: integer;
  i: integer;
begin
  // load all modules in the application's folder
  lOk := FindFirst(ExtractFilePath(Application.ExeName)+'*PluginModule.dll',faAnyFile, lSearch);
  while lOk = 0 do begin
    HYModuleManager1.TryLoadModule(lSearch.Name);
    lOk := FindNext(lSearch);
  end;

  // populate the lisbox with the names of all plugins
  for i := 0 to HYModuleManager1.PluginDescriptorCount-1 do begin
    lb_Plugins.Items.Add(HYModuleManager1.PluginDescriptors[i].Name);
  end;
end;

procedure TMainForm.lb_PluginsDblClick(Sender: TObject);
begin
 if lb_Plugins.ItemIndex = -1 then exit;

 // release previsuly loaded plugin
 fCurrentPlugin := nil;

 // create the new plugin based on what's selected in the list
 fCurrentPlugin := HYModuleManager1.CreateInstance(lb_Plugins.Items[lb_Plugins.ItemIndex]) as IHYPlugin;

 if Supports(fCurrentPlugin, IHYVisualPlugin) then
    (fCurrentPlugin as IHYVisualPlugin).ShowParented(pnl_Host);

  if Supports(fCurrentPlugin, IHYNonVisualPlugin) then
    (fCurrentPlugin as IHYNonVisualPlugin).Start();
end;

procedure TMainForm.SetHostCaption(const aCaption: WideString);
begin
  Caption := aCaption;
end;

end.
