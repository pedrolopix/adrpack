unit fHostForm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, StdCtrls, uHYIntf, uCustomInterfaces, uHYModuleManager;

type
  TForm1 = class(TForm, IMessageBroadcaster)
    bLoad: TButton;
    bUnload: TButton;
    HostPanel1: TPanel;
    ModuleManager: THYModuleManager;
    HostPanel2: TPanel;
    procedure bLoadClick(Sender: TObject);
    procedure bUnloadClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormDestroy(Sender: TObject);
  private
    fPluginForms : TInterfaceList;

    procedure SwitchButtons;
    function GetMessageReceiver(Index: integer): IMessageReceiver;
    function GetMessageReceiverCount: integer;

  protected
    procedure ReleaseInstances;

    { IMessageBroadcaster }
    procedure BroadCastMessage(aSenderID : integer; const aMessageText : string);

  public
    property MessageReceiver[Index : integer] : IMessageReceiver read GetMessageReceiver;
    property MessageReceiverCount : integer read GetMessageReceiverCount;
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}
procedure TForm1.FormCreate(Sender: TObject);
begin
  SwitchButtons;

  fPluginForms := TInterfaceList.Create;
end;

procedure TForm1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  // Makes sure the references to the plugins are released
  ReleaseInstances;
end;

procedure TForm1.ReleaseInstances;
begin
  fPluginForms.Clear;
end;

procedure TForm1.bLoadClick(Sender: TObject);
var intfinstance : IInterface;
begin
  with ModuleManager do begin
    // Loads the module
    LoadModule('VisualModule.dll');

    // Creates two instances of the visual plugin and stores them in a list
    CreateInstance('MessageReceiverPlugin', intfinstance); // See the initialization part of the unit fVisualPlugin.pas
    fPluginForms.Add(intfinstance);

    CreateInstance('MessageReceiverPlugin', intfinstance); // See the initialization part of the unit fVisualPlugin.pas
    fPluginForms.Add(intfinstance);

    // Displays them
    MessageReceiver[0].ShowParented(HostPanel1);
    MessageReceiver[1].ShowParented(HostPanel2);
  end;

  SwitchButtons;
end;

procedure TForm1.bUnloadClick(Sender: TObject);
begin
  // Releases the reference to the plugin (equivalent to "fPluginForm := NIL")
  ReleaseInstances;

  // Unloads the module
  ModuleManager.UnloadModule(0);

  SwitchButtons;
end;

procedure TForm1.SwitchButtons;
begin
  bLoad.Enabled := ModuleManager.ModuleCount=0;
  bUnload.Enabled := not bLoad.Enabled;
end;

procedure TForm1.BroadCastMessage(aSenderID: integer;
  const aMessageText: string);
var i : integer;
begin
  for i := 0 to (MessageReceiverCount-1) do
    if (MessageReceiver[i].InstanceID<>aSenderID)
      then MessageReceiver[i].GetMessage(aSenderID, aMessageText);
end;

function TForm1.GetMessageReceiver(Index: integer): IMessageReceiver;
begin
  result := fPluginForms[Index] as IMessageReceiver;
end;

function TForm1.GetMessageReceiverCount: integer;
begin
  result := fPluginForms.Count
end;

procedure TForm1.FormDestroy(Sender: TObject);
begin
  fPluginForms.Free;
end;

end.
