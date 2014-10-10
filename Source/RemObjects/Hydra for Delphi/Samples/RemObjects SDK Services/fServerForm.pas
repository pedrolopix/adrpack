unit fServerForm;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls,
  uROClient, uROPoweredByRemObjectsButton, uROClientIntf, uROServer,
  uROBinMessage, uROIndyHTTPServer,  uROIndyTCPServer,
  uHYModuleManager, Buttons,  uHYLocalService,
  uHYRODLReader, OleCtrls, SHDocVw, ExtCtrls, ComCtrls, uROSOAPMessage,
  uRORemoteService;

type
  TServerForm = class(TForm)
    RoPoweredByRemObjectsButton1: TRoPoweredByRemObjectsButton;
    BINMessage: TROBinMessage;
    ROServer: TROIndyHTTPServer;
    ModuleManager: THYModuleManager;
    svcMainService: THYLocalService;
    RODLReader: THYRODLReader;
    Memo: TMemo;
    StatusBar1: TStatusBar;
    SOAPMessage: TROSOAPMessage;
    svcHydraService: THYLocalService;
    GroupBox1: TGroupBox;
    bInvokeLocalService: TBitBtn;
    bInvokeHydraService: TBitBtn;
    GroupBox2: TGroupBox;
    bLoadRODL: TBitBtn;
    bLoadWSDL: TBitBtn;
    GroupBox3: TGroupBox;
    lbServiceCount: TLabel;
    Button2: TBitBtn;
    ListBox1: TListBox;
    GroupBox4: TGroupBox;
    Button1: TButton;
    procedure FormCreate(Sender: TObject);
    procedure bInvokeLocalServiceClick(Sender: TObject);
    procedure bLoadRODLClick(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure ModuleManagerAfterLoadModule(Sender: THYModuleManager;
      aModule: THYModule);
    procedure ModuleManagerAfterUnloadModule(Sender: THYModuleManager;
      const aFileName: String);
    procedure bInvokeHydraServiceClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure ROServerGetRODLReader(Sender: TROServer;
      var aRODLReader: TROCustomRODLReader);
  private
    procedure DisplayServiceCount;
  public
    constructor Create(aOwner : TComponent); override;
    destructor Destroy; override;
  end;

var
  ServerForm: TServerForm;

implementation

{ !!!! See note about including HydraLibrary_Intf.pas in the method bInvokeHydraServiceClick below }

uses ShellAPI, uHYIntf, uRORes, BaseLibrary_Intf, uHYEnumProcs, uRODL,
     HydraLibrary_Intf;

{$R *.dfm}

constructor TServerForm.Create(aOwner: TComponent);
begin
  inherited;
end;

destructor TServerForm.Destroy;
begin
  inherited;
end;

procedure TServerForm.FormCreate(Sender: TObject);
begin
  ROServer.Active := true;
end;

procedure TServerForm.bInvokeLocalServiceClick(Sender: TObject);
var mainsvc : IMainService;
begin
  try
    mainsvc := (svcMainService as IMainService);
    ShowMessage('The result is '+IntToStr(mainsvc.Sum(1,2)));
  finally
    if svcMainService.HoldsInstance
      then svcMainService.ReleaseInstance;
  end;
end;

procedure TServerForm.bInvokeHydraServiceClick(Sender: TObject);
var hydrasvc : IHydraService;
begin
{
  You usually wouldn't include Intf units of server plugins into the main server executable
  because you simply don't have this information available yet (=the plugins would be usually
  developed after the main server is complete and you don't want to have static references to
  plugin types inside a module host).

  In this example we instead referenced the unit HydraLibrary_Intf.pas for the purpose of testing
  THYLocalService against dynamically loaded plugins.
}

  try
    hydrasvc := (svcHydraService as IHydraService);
    ShowMessage(hydrasvc.GetRandomSentence);
  finally
    if svcHydraService.HoldsInstance
      then svcHydraService.ReleaseInstance;
  end;
end;


procedure TServerForm.bLoadRODLClick(Sender: TObject);
var ms : TMemoryStream;
    filename : string;
    moduleinfo : IROModuleInfo;
    format : TDataFormat;
begin
  ms := TMemoryStream.Create;
  try
    if (Sender=bLoadRODL)
      then moduleinfo := BINMessage as IROModuleInfo
      else moduleinfo := SOAPMessage as IROModuleInfo;

    moduleinfo.GetModuleInfo(ms, NIL, format);

    filename := ChangeFileExt(Application.ExeName, '.xml');
    ms.SaveToFile(filename);

    ms.Position := 0;
    Memo.Lines.LoadFromStream(ms);

    ShowMessage('Saved to '+filename);

  finally
    ms.Free;
    moduleinfo := NIL;
  end;
end;


procedure TServerForm.Button2Click(Sender: TObject);
begin
  with ModuleManager do
    if ModuleCount>0
      then UnloadModules
      else LoadModules('*.dll');
end;

procedure TServerForm.DisplayServiceCount;
var i, cnt : integer;
begin
  if (csDestroying in ComponentState) then Exit;

  ListBox1.Items.Clear;

  cnt := 0;
  with ModuleManager do
    for i := 0 to (PluginDescriptorCount-1) do
      if (PluginDescriptors[i].PluginType=ptService) then begin
        Inc(cnt);
        ListBox1.Items.Add(PluginDescriptors[i].Name)
      end;

  lbServiceCount.Caption := IntToStr(cnt)+' Dynamic Services Loaded';
end;

procedure TServerForm.ModuleManagerAfterLoadModule(
  Sender: THYModuleManager; aModule: THYModule);
begin
  DisplayServiceCount;
end;

procedure TServerForm.ModuleManagerAfterUnloadModule(
  Sender: THYModuleManager; const aFileName: String);
begin
  DisplayServiceCount;
end;

procedure TServerForm.Button1Click(Sender: TObject);
var lib : TRODLLibrary;
    i, x : integer;
    defaultintf : TRODLServiceInterface;
begin
  Memo.Lines.Clear;

  RODLReader.ReadFullRODL(lib);
  try
    for i := 0 to (lib.ServiceCount-1) do begin
      Memo.Lines.Add(lib.Services[i].Info.Name);

      defaultintf := lib.Services[i].Items[0];

      for x := 0 to (defaultintf.Count-1) do
        Memo.Lines.Add('----> '+defaultintf.Items[x].Info.Name);
    end;
  finally
    lib.Free;
  end;
end;

procedure TServerForm.ROServerGetRODLReader(Sender: TROServer;
  var aRODLReader: TROCustomRODLReader);
begin
  aRODLReader := RODLReader;
end;

end.
