unit fHostForm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uHYModuleManager, uHYROModuleManager, StdCtrls, Buttons,
  ExtCtrls, uROWinInetHttpChannel, uROClient,
  uROBINMessage, uHYIntf,  uRORemoteService;

type
  THostForm = class(TForm)
    ROModuleManager: THYROModuleManager;
    pnlHost: TPanel;
    btnLoadPlugin: TBitBtn;
    btnUnloadPlugin: TBitBtn;
    BinMessage: TROBinMessage;
    HTTPChannel: TROWinInetHTTPChannel;
    btnCallSumLocally: TButton;
    RemoteService: TRORemoteService;
    Bevel: TBevel;
    procedure btnLoadPluginClick(Sender: TObject);
    procedure btnUnloadPluginClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCallSumLocallyClick(Sender: TObject);
  private
    fVisualPlugin : IHYVisualPlugin;
  public

  end;

var
  HostForm: THostForm;

implementation

uses MegaDemoLibrary_Intf;

{$R *.dfm}

procedure THostForm.btnLoadPluginClick(Sender: TObject);
const
  PLUGIN_NAME = 'ROPlugin.dll';
begin
  fVisualPlugin := nil;
  with ROModuleManager do begin
    if FindModule(PLUGIN_NAME) = nil then
      LoadModule(PLUGIN_NAME);
    CreateVisualPlugin('MegaDemoClientForm', fVisualPlugin);
    fVisualPlugin.ShowParented(pnlHost);
  end;
end;

procedure THostForm.btnUnloadPluginClick(Sender: TObject);
begin
  fVisualPlugin := nil;
  ROModuleManager.UnloadModules;
end;

procedure THostForm.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  ROModuleManager.ReleaseInstance(fVisualPlugin);
end;

procedure THostForm.btnCallSumLocallyClick(Sender: TObject);
var
  A, B: Integer;
begin
  A := Random(10) + 1;
  B := Random(10) + 1;
  ShowMessage(IntToStr(A) + ' + ' + IntToStr(B) + ' = ' +
    IntToStr((RemoteService as IMegaDemoService).Sum(a, b)));
end;

end.
