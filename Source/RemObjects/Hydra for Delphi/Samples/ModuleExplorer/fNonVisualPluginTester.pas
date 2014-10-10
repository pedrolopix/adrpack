unit fNonVisualPluginTester;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, fPluginTester, StdCtrls, ExtCtrls, Buttons, uHYIntf, uHYModuleManager, ActnList,
  ImgList;

type
  TNonVisualPluginTester = class(TPluginTester)
    ActionList: TActionList;
    actCreateNonVisualPlugin: TAction;
    actDestroyNonVisualPlugin: TAction;
    actStart: TAction;
    actStop: TAction;
    actPause: TAction;
    actResume: TAction;
    BitBtn2: TBitBtn;
    BitBtn3: TBitBtn;
    BitBtn4: TBitBtn;
    BitBtn5: TBitBtn;
    BitBtn6: TBitBtn;
    BitBtn7: TBitBtn;
    ImageList: TImageList;
    Memo: TMemo;
    procedure actCreateNonVisualPluginExecute(Sender: TObject);
    procedure actDestroyNonVisualPluginExecute(Sender: TObject);
    procedure actStartExecute(Sender: TObject);
    procedure actStopExecute(Sender: TObject);
    procedure actPauseExecute(Sender: TObject);
    procedure actResumeExecute(Sender: TObject);
    procedure ActionListUpdate(Action: TBasicAction; var Handled: Boolean);
  private
    fNonVisualPlugin : IHYNonVisualPlugin;
    procedure OnPluginMessage(const Sender: IHYPlugin; aMessageID: Integer;
      const aMessageData: Pointer);

  public
    constructor Create(aModuleManager : THYModuleManager; const aPluginName : string); override;
    destructor Destroy; override;
  end;

var
  NonVisualPluginTester: TNonVisualPluginTester;

implementation

{$R *.dfm}

{ TNonVisualPluginTester }

constructor TNonVisualPluginTester.Create(aModuleManager: THYModuleManager;
  const aPluginName: string);
begin
  inherited;

  ModuleManager.OnPluginMessage := OnPluginMessage;
end;

destructor TNonVisualPluginTester.Destroy;
begin
  fNonVisualPlugin := NIL;
  ModuleManager.OnPluginMessage := NIL;

  inherited;
end;

procedure TNonVisualPluginTester.actCreateNonVisualPluginExecute(
  Sender: TObject);
begin
  inherited;
  ModuleManager.CreateNonVisualPlugin(PluginName, fNonVisualPlugin);
  actStart.Enabled := true;
  actStop.Enabled := false;
  actPause.Enabled := false;
  BitBtn7.Enabled := false;
end;

procedure TNonVisualPluginTester.actDestroyNonVisualPluginExecute(
  Sender: TObject);
begin
  inherited;
  fNonVisualPlugin := NIL;
  actStart.Enabled := false;
  actStop.Enabled := false;
  actPause.Enabled := false;
  BitBtn7.Enabled := false;
end;

procedure TNonVisualPluginTester.actStartExecute(Sender: TObject);
begin
  inherited;
  fNonVisualPlugin.Start();
  actStart.Enabled := false;
  actStop.Enabled := true;
  actPause.Enabled := true;
  actResume.Enabled := false;
end;

procedure TNonVisualPluginTester.actStopExecute(Sender: TObject);
begin
  inherited;
  fNonVisualPlugin.Stop();
  actStart.Enabled := true;
  actStop.Enabled := false;
  actPause.Enabled := false;
  actResume.Enabled := false;
end;

procedure TNonVisualPluginTester.actPauseExecute(Sender: TObject);
begin
  inherited;
  fNonVisualPlugin.Pause();
  actPause.Enabled := false;
  actResume.Enabled := true;
end;

procedure TNonVisualPluginTester.actResumeExecute(Sender: TObject);
begin
  inherited;
  fNonVisualPlugin.Resume();
  actPause.Enabled := true;
  actResume.Enabled := false;
end;

procedure TNonVisualPluginTester.ActionListUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  inherited;

  actCreateNonVisualPlugin.Enabled := fNonVisualPlugin=NIL;
  actDestroyNonVisualPlugin.Enabled := fNonVisualPlugin<>NIL;

  {actStart.Enabled := fNonVisualPlugin<>NIL;
  actStop.Enabled := fNonVisualPlugin<>NIL;
  actPause.Enabled := fNonVisualPlugin<>NIL;
  actResume.Enabled := fNonVisualPlugin<>NIL;}

  Handled := TRUE;
end;

procedure TNonVisualPluginTester.OnPluginMessage(const Sender: IHYPlugin;
  aMessageID: Integer; const aMessageData: Pointer);
var s : string;
begin
  if (aMessageData<>NIL)
    then s := string(aMessageData)
    else s := '<NULL DATA>';

  Memo.Lines.Add(Format('[%s] %d > %s', [TimeToStr(Now), aMessageID, s]))
end;

end.
