unit fHostForm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, StdCtrls, uHYIntf, uHYModuleManager;

type
  TForm1 = class(TForm)
    bLoad: TButton;
    bUnload: TButton;
    ModuleManager: THYModuleManager;
    bStart: TButton;
    bStop: TButton;
    bPause: TButton;
    bResume: TButton;
    Memo: TMemo;
    procedure bLoadClick(Sender: TObject);
    procedure bUnloadClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure ModuleManagerPluginMessage(const Sender: IHYPlugin;
      aMessageID: Integer; const aMessageData: Pointer);
    procedure bStartClick(Sender: TObject);
    procedure bStopClick(Sender: TObject);
    procedure bPauseClick(Sender: TObject);
    procedure bResumeClick(Sender: TObject);
  private
    fNonVisualPlugin : IHYNonVisualPlugin;

    procedure SwitchButtons;
  public

  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}
procedure TForm1.FormCreate(Sender: TObject);
begin
  SwitchButtons;
end;

procedure TForm1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  // Makes sure the reference to the pluing is released so that the DLL
  // can unload successfully

  ModuleManager.ReleaseInstance(fNonVisualPlugin);
end;

procedure TForm1.bLoadClick(Sender: TObject);
var intfinstance : IInterface;
begin
  with ModuleManager do begin
    // Loads the module
    LoadModule('NonVisualModule.dll');

    // Creates an instance of the visual plugin
    CreateInstance('MyFirstNonVisualPlugin', intfinstance); // See the initialization part of the unit fVisualPlugin.pas

    // Displays it
    fNonVisualPlugin := intfinstance as IHYNonVisualPlugin;

    if (MessageDlg('Start the plugin?', mtConfirmation, [mbYes, mbNo], 0)=mrYes)
      then fNonVisualPlugin.Start;
  end;

  SwitchButtons;
end;

procedure TForm1.bUnloadClick(Sender: TObject);
begin
  // Releases the reference to the plugin (equivalent to "fNonVisualPlugin := NIL")
  ModuleManager.ReleaseInstance(fNonVisualPlugin);

  // Unloads the module
  ModuleManager.UnloadModule(0);

  SwitchButtons;
end;

procedure TForm1.SwitchButtons;
begin
  bLoad.Enabled := ModuleManager.ModuleCount=0;
  bUnload.Enabled := not bLoad.Enabled;

  bStart.Enabled := bUnload.Enabled;
  bStop.Enabled := bUnload.Enabled;
  bResume.Enabled := bUnload.Enabled;
  bPause.Enabled := bUnload.Enabled;
end;

procedure TForm1.ModuleManagerPluginMessage(const Sender: IHYPlugin;
  aMessageID: Integer; const aMessageData: Pointer);
begin
  Memo.Lines.Add(Format('The plugin sent message %d with the text "%s"', [aMessageID, string(aMessageData)]))
end;

procedure TForm1.bStartClick(Sender: TObject);
begin
  fNonVisualPlugin.Start;
end;

procedure TForm1.bStopClick(Sender: TObject);
begin
  fNonVisualPlugin.Stop;
end;

procedure TForm1.bPauseClick(Sender: TObject);
begin
  fNonVisualPlugin.Pause;
end;

procedure TForm1.bResumeClick(Sender: TObject);
begin
  fNonVisualPlugin.Resume;
end;

end.
