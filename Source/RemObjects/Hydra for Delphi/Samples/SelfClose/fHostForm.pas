unit fHostForm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, StdCtrls, Buttons, uHYModuleManager, uHYIntf, uSelfCloseInterfaces;

type
  TForm1 = class(TForm, ICanClosePlugin)
    bbCreatePlugin: TBitBtn;
    bbDestroyAll: TBitBtn;
    Panel1: TPanel;
    ModuleManager: THYModuleManager;
    Panel2: TPanel;
    Panel3: TPanel;
    Timer: TTimer;
    procedure bbCreatePluginClick(Sender: TObject);
    procedure bbDestroyAllClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure TimerTimer(Sender: TObject);
  private
    fVisualPlugins: TInterfaceList;
    fCloseMeID : integer;

    function GetPluginCount: integer;
    procedure SetCloseMeID(const Value: integer);

  protected
    { ICanClosePlugin }
    procedure CloseMe(anInstanceID : integer);

    procedure CloseAll;

  public
    property PluginCount : integer read GetPluginCount;
    property CloseMeID : integer read fCloseMeID write SetCloseMeID;
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}
procedure TForm1.bbCreatePluginClick(Sender: TObject);
const DLLName = 'NewPluginLibrary.dll';
var module : THYModule;
    tempvar : IHYVisualPlugin;
    targetpanel : TPanel;
    i : integer;
begin
  // Creates at max 3 plugins, which is enough for this demo
  if (PluginCount>0) then begin
    MessageDlg('Some plugins are still active. Destroy them all first', mtError, [mbOK], 0);
    Exit;
  end;

  // Loads the DLL (if not loaded) and creates the instance of the plugin
  with ModuleManager do begin
    module := FindModule(DLLName);
    if (module=NIL) then LoadModule(DLLName);

    for i := 1 to 3 do begin
      CreateVisualPlugin('NewVisualPlugin', tempvar);

      // Finds the right panel and shows the plugin
      targetpanel := Self.FindComponent('Panel'+IntToStr(i)) as TPanel;
      tempvar.ShowParented(targetpanel);

      // Finally adds the instance to the list, to keep it "alive"
      fVisualPlugins.Add(tempvar);
    end;
  end;
end;

procedure TForm1.bbDestroyAllClick(Sender: TObject);
begin
  CloseAll;
end;

procedure TForm1.CloseAll;
var i : integer;
    instance : IInterface;
begin
  for i := PluginCount - 1 downto 0 do begin
    instance := fVisualPlugins.Items[i];
    fVisualPlugins.Delete(i);

    ModuleManager.ReleaseInstance(instance);
  end;
  
  ModuleManager.UnloadModules;
end;

procedure TForm1.CloseMe(anInstanceID : integer);
begin
  CloseMeID := anInstanceID; // This starts the timer and defers the closing for 100ms
end;

procedure TForm1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  CloseAll;

  FreeAndNIL(fVisualPlugins);
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  fVisualPlugins := TInterfaceList.Create;
end;

function TForm1.GetPluginCount: integer;
begin
  result := fVisualPlugins.Count;
end;

procedure TForm1.TimerTimer(Sender: TObject);
var i: integer;
    instance : IHYVisualPlugin;
begin
  { This has to be executed using a timer because the code in the
    event handler for the button "Close Me" is not funnly executed yet.
    If the code below would execute BEFORE the end of the plugin's code,
    the plugin object would be freed at the time the call returns to the plugin,
    thus raising all sort of errors, including the "Abstract Error" mentioned
    a few times in the newsgroups }

  for i := PluginCount - 1 downto 0 do begin
    instance := fVisualPlugins.Items[i] as IHYVisualPlugin;
    if (fCloseMeID=instance.InstanceID) then begin
      ModuleManager.ReleaseInstance(instance);
      fVisualPlugins.Delete(i);
      Break;
    end
  end;

  instance := NIL;

  fCloseMeID := 0;
  Timer.Enabled := FALSE;
end;

procedure TForm1.SetCloseMeID(const Value: integer);
begin
  if not (Value>0) then Exit;
  fCloseMeID := Value;
  Timer.Enabled := TRUE;
end;

end.
