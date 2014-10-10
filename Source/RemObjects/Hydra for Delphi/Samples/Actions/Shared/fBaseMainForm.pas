unit fBaseMainForm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uHYModuleManager, uHYIntf, ComCtrls, ToolWin, Menus, uHYUserInterface,
  ActnList, ImgList, ExtCtrls, StdCtrls;

type
  TBaseMainForm = class(TForm)
    ModuleManager: THYModuleManager;
    ActionList: TActionList;
    actExit: TAction;
    ImageList: TImageList;
    actSupport: TAction;
    actLoadPlugin: TAction;
    pPluginHost: TPanel;
    procedure actExitExecute(Sender: TObject);
    procedure actSupportExecute(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure actLoadPluginExecute(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
  private
    { Private declarations }
    fVisualPlugin: IHYVisualPlugin;

  protected
    { To be overridden }
    procedure AddPluginName(const aName : string); virtual; abstract;
    function GetSelectedPluginName : string; virtual; abstract;

  public
    { Public declarations }
  end;

var
  BaseMainForm: TBaseMainForm;

implementation

uses
  ShellAPI;

{$R *.dfm}


procedure TBaseMainForm.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  CanClose := TRUE;
  fVisualPlugin := NIL; // Always clean up your plugin references before the app closes !!!
end;

procedure TBaseMainForm.actExitExecute(Sender: TObject);
begin
  Close;
end;

procedure TBaseMainForm.actSupportExecute(Sender: TObject);
begin
  ShellExecute(0,'open','http://www.remobjects.com/page.asp?id={4F8F0CBD-3AA3-429E-80DD-DE03D653AE64}',nil,nil,SW_SHOWNORMAL);
end;

procedure TBaseMainForm.FormCreate(Sender: TObject);
var
  lSearch: TSearchRec;
  lOk: integer;
  i: integer;
  lPath: string;

begin
  // load all modules in the application's folder
  lPath := ExtractFilePath(Application.ExeName);
  lOk := FindFirst(lPath + '*.dll', faAnyFile, lSearch);
  while lOk = 0 do begin
    ModuleManager.TryLoadModule(lPath + lSearch.Name);
    lOk := FindNext(lSearch);
  end;

  // Lists all the plugins contained in the loaded module(s)
  with ModuleManager do begin
    for i := 0 to (PluginDescriptorCount-1) do begin
      with PluginDescriptors[i] do
        AddPluginName(Format('%s (%s)', [Description, Name]));
    end;
  end;
end;

procedure TBaseMainForm.actLoadPluginExecute(Sender: TObject);
var pluginname : string;
begin
  // Destroyes the previously loaded plugin (if any)
  fVisualPlugin := NIL;

  // Extracts the plugin name from the combo box
  if (GetSelectedPluginName='')
    then raise Exception.Create('Select a plugin from the drop down first');

  pluginname := Copy(GetSelectedPluginName, Pos('(', GetSelectedPluginName)+1, MaxInt);
  Delete(pluginname, Length(pluginname), 1);

  // Loads the plugin and displays it in the panel
  ModuleManager.CreateVisualPlugin(pluginname, fVisualPlugin, pPluginHost);
end;

end.
