unit uESPServerForm;

{----------------------------------------------------------------------------}
{ RemObjects EWF Server Pack 2.0 - Core Library
{
{ compiler: Delphi 6 and up
{ platform: Win32
{
{ (c)opyright RemObjects Software. All rights reserved.
{
{ Using this code requires a valid license of RemObjects EWF Server Pack 2.0
{ which can be obtained at http://www.remobjects.com.
{----------------------------------------------------------------------------}

{$INCLUDE EWFServerPack.inc}

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ImgList, ActnList, Menus, IdBaseComponent, IdComponent,
  IdTCPServer, IdCustomHTTPServer, ComCtrls, ToolWin,
  StdCtrls, HTTPApp, uESPCore, IdHTTPServer, uESPLog, ShellAPI, uESPConfig,
  uESPUtils;

const
  Title = 'My ExpressWeb Framework Application Server';

  msg_CanCloseWhenActive = 'Server is active. Are you sure you want to close the application?';
  msg_SaveSettings = 'Do you want to save your server''s settings?';

  WM_ICONTRAY = WM_USER + 1; // User-defined message

type
  TESPServerForm = class(TForm)
    MainMenu: TMainMenu;
    mnuFile: TMenuItem;
    ActionList: TActionList;
    ActionImages: TImageList;
    StatusBar: TStatusBar;
    actConfigure: TAction;
    actStart: TAction;
    actStop: TAction;
    mnuServer: TMenuItem;
    miStartStop: TMenuItem;
    N1: TMenuItem;
    ConfigureServer1: TMenuItem;
    mnuHelp: TMenuItem;
    actAbout: TAction;
    About1: TMenuItem;
    actExit: TAction;
    Exit1: TMenuItem;
    ToolBar: TToolBar;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    tbStartStop: TToolButton;
    ToolButton5: TToolButton;
    ToolButton6: TToolButton;
    ToolButton7: TToolButton;
    ToolButton8: TToolButton;
    actSessions: TAction;
    ViewLog1: TMenuItem;
    actMinimize: TAction;
    actMaximize: TAction;
    ToolButton11: TToolButton;
    ToolButton12: TToolButton;
    Maximize1: TMenuItem;
    PopupMenu: TPopupMenu;
    miPopStartStop: TMenuItem;
    Maximize2: TMenuItem;
    N4: TMenuItem;
    N5: TMenuItem;
    Exit2: TMenuItem;
    N6: TMenuItem;
    Exit3: TMenuItem;
    N7: TMenuItem;
    Exit4: TMenuItem;
    Minimize1: TMenuItem;
    TrayIcons: TImageList;
    ListViewImages: TImageList;
    N8: TMenuItem;
    N9: TMenuItem;
    actShowLog: TAction;
    tbShowLog: TToolButton;
    ToolButton13: TToolButton;
    mnuBrowsers: TMenuItem;
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    ListView: TListView;
    stLogCaption: TStaticText;
    TabSheet2: TTabSheet;
    ListHits: TListView;
    procedure actAboutExecute(Sender: TObject);
    procedure actConfigureExecute(Sender: TObject);
    procedure actStartExecute(Sender: TObject);
    procedure actStopExecute(Sender: TObject);
    procedure actExitExecute(Sender: TObject);
    procedure actLaunchBrowserExecute(Sender: TObject);
    procedure actMinimizeExecute(Sender: TObject);
    procedure actMaximizeExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormHide(Sender: TObject);
    procedure actShowLogExecute(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);

  private
    fServer: TESPEWFServer;
    fTrayIconData: TNotifyIconData;
    fConfig: TESPConfig;
    fBrowsers: TBrowserInfoArray;

    procedure LoadConfig;
    procedure SaveConfig;
    procedure ApplyConfig;

    procedure ESPServerServerStarted(Sender: TObject);
    //procedure ESPLog1Flush(Sender: TObject);
    procedure ESPIndyHTTPServerInternalLogNewItem(anItem: TESPLogItem);

    procedure UpdateTrayAndForm(FirstTime: boolean = FALSE);

    procedure DisplayHint(Sender: TObject);

    procedure TrayMessage(var Msg: TMessage); message WM_ICONTRAY;
    procedure SetServer(const Value: TESPEWFServer);

    procedure CreateBrowsersMenu;

  public
    constructor Create(aOwner: TComponent); override;
    destructor Destroy; override;

    property Config: TESPConfig read fConfig;
    property Server: TESPEWFServer read fServer write SetServer;
  end;

var
  ESPServerForm: TESPServerForm;

implementation

uses uESPConsts, uESPConfigureForm, WebReq, uESPAboutForm;

{$R *.dfm}

constructor TESPServerForm.Create(aOwner: TComponent);
begin
  inherited;

  CreateBrowsersMenu;
  Server := nil;

  LoadConfig;

  Application.OnHint := DisplayHint;

  with fTrayIconData do begin
    cbSize := SizeOf(fTrayIconData);
    Wnd := Handle;
    uID := 0;
    uFlags := NIF_MESSAGE + NIF_ICON + NIF_TIP;
    uCallbackMessage := WM_ICONTRAY;

    UpdateTrayAndForm(TRUE);
  end;
end;

destructor TESPServerForm.Destroy;
begin
  Shell_NotifyIcon(NIM_DELETE, @fTrayIconData);

  fConfig.Free;

  inherited;
end;

procedure TESPServerForm.UpdateTrayAndForm(FirstTime: boolean = FALSE);
var
  icon: TIcon;
  index: integer;
begin
  index := Ord(Assigned(Server) and (Server.Active));

  // Caption and application's title
  if Assigned(Server) and fServer.Active then
    Caption := Title + ' - (' + IntToStr(Server.Port) + ')'
  else
    Caption := Title;

  Application.Title := Caption;

  // Tray icon
  icon := TIcon.Create;
  TrayIcons.GetIcon(index, icon);

  with fTrayIconData do begin
    hIcon := icon.Handle;
    StrPCopy(szTip, Caption);
  end;

  if not FirstTime then
    Shell_NotifyIcon(NIM_Modify, @fTrayIconData)
  else
    Shell_NotifyIcon(NIM_ADD, @fTrayIconData);

  // Actions
  actStart.Enabled := Assigned(Server) and not Server.Active;
  actStop.Enabled := Assigned(Server) and Server.Active;
  actConfigure.Enabled := Assigned(Server) and not Server.Active;
  actSessions.Enabled := Assigned(Server);
  //actLaunchBrowser.Enabled := Assigned(Server) and fServer.Active;
  actShowLog.Enabled := Assigned(Server) and fServer.Active;
end;

procedure TESPServerForm.TrayMessage(var Msg: TMessage);
var
  p: TPoint;
begin
  case Msg.lParam of
    WM_LBUTTONDBLCLK: actMaximize.Execute;
    WM_RBUTTONDOWN: begin
        GetCursorPos(p);
        PopUpMenu.Popup(p.x, p.y);
        PostMessage(Handle, WM_NULL, 0, 0);
      end;
  end;
end;

procedure TESPServerForm.DisplayHint(Sender: TObject);
begin
  StatusBar.SimpleText := GetLongHint(Application.Hint);
end;

procedure TESPServerForm.actAboutExecute(Sender: TObject);
begin
  TAboutForm.Create(nil).ShowModal;
end;

procedure TESPServerForm.actConfigureExecute(Sender: TObject);
begin
  with TESPConfigureForm.Create(fConfig) do try
    if (ShowModal = mrOK) and fConfig.Changed then ApplyConfig;
  finally
    Free;
  end;
end;

procedure TESPServerForm.actStartExecute(Sender: TObject);
begin
  Server.Start;

  if Server.Active then begin
    miStartStop.Action := actStop;
    miPopStartStop.Action := actStop;
    tbStartStop.Action := actStop;
  end;
end;

procedure TESPServerForm.actStopExecute(Sender: TObject);
begin
  Server.Stop;

  if not Server.Active then begin
    miStartStop.Action := actStart;
    miPopStartStop.Action := actStart;
    tbStartStop.Action := actStart;
  end;
end;

procedure TESPServerForm.actExitExecute(Sender: TObject);
begin
  Close;
end;

procedure TESPServerForm.actLaunchBrowserExecute(Sender: TObject);
begin
  if not Server.Active then actStart.Execute;

  with fBrowsers[TComponent(Sender).Tag] do
    Server.LaunchSelectedBrowser(IncludeTrailingBackslash(Directory) + EXEName);
end;

procedure TESPServerForm.actMinimizeExecute(Sender: TObject);
begin
  Hide;
end;

procedure TESPServerForm.actMaximizeExecute(Sender: TObject);
begin
  Show;
end;

procedure TESPServerForm.FormShow(Sender: TObject);
begin
  actMaximize.Visible := FALSE;
  actMinimize.Visible := TRUE;
end;

procedure TESPServerForm.FormHide(Sender: TObject);
begin
  actMaximize.Visible := TRUE;
  actMinimize.Visible := FALSE;
end;

procedure TESPServerForm.ESPServerServerStarted(Sender: TObject);
begin
  UpdateTrayAndForm;
end;

procedure TESPServerForm.SetServer(const Value: TESPEWFServer);
begin
  fServer := Value;

  if Assigned(fServer) then begin
    ApplyConfig;

    fServer.OnServerStarted := ESPServerServerStarted;
    fServer.OnServerStopped := ESPServerServerStarted;
    fServer.Log.OnNewItem := ESPIndyHTTPServerInternalLogNewItem;
  end;

  UpdateTrayAndForm;
end;

{procedure TESPServerForm.ESPLog1Flush(Sender: TObject);
begin
  ListView.Items.Clear;
end;}

procedure TESPServerForm.ESPIndyHTTPServerInternalLogNewItem(
  anItem: TESPLogItem);
var
HitsItem  : TListItem;
HitsValue : Integer;
begin
  if not actShowLog.Checked then Exit;

  with ListView.Items.Add do begin
    ImageIndex := Ord(anItem.LogType);
    StateIndex := Ord(anItem.LogType);

    Caption := TimeToStr(anItem.TimeStamp);
    SubItems.Add(anItem.Source);
    SubItems.Add(anItem.Details);
  end;

  
    //Skip if it is a File or Server Message, we want just Pages
    if Pos('/',anItem.Details) = 0 then Exit;
    if Uppercase(ExtractFileExt(anItem.Details))  <> '' then exit;   

    HitsItem :=ListHits.FindCaption(0,anItem.Details,False,False,True);
    if HitsItem <> nil then
    begin
       HitsValue := StrToInt(ListHits.Items[HitsItem.Index].SubItems.Strings[0]);
       ListHits.Items[HitsItem.Index].SubItems.Strings[0] := IntToStr(HitsValue +1)
    end else
    begin
       with ListHits.Items.Add do begin
            Caption := anItem.Details;
            Subitems.Add('1');
       end;
    end;
    
end;

procedure TESPServerForm.LoadConfig;
begin
  if (fConfig = nil) then fConfig := TESPConfig.Create;
  fConfig.LoadFromFile(ChangeFileExt(Application.ExeName, '.ini'));
end;

procedure TESPServerForm.SaveConfig;
begin
  if not fConfig.Changed then Exit;
  fConfig.SaveToFile(ChangeFileExt(Application.ExeName, '.ini'));
end;

procedure TESPServerForm.ApplyConfig;
begin
  if not Assigned(fServer) then Exit;

  if fServer.Active then fServer.Stop;

  fServer.Port := fConfig.Port;
  fServer.EnableLogging := fConfig.EnableLog;
  fServer.Log.FlushAt := fConfig.FlushAt;

  SaveConfig;
end;

procedure TESPServerForm.actShowLogExecute(Sender: TObject);
begin
  actShowLog.Checked := actShowLog.Checked xor TRUE;
end;

procedure TESPServerForm.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  CanClose := TRUE;
  //  if Assigned(Server) and Server.Active then
  //    CanClose := MessageDlg(msg_CanCloseWhenActive, mtWarning, [mbYes, mbNo], 0)=mrYes;

  if CanClose and fConfig.Changed then begin
    if (MessageDlg(msg_SaveSettings, mtConfirmation, [mbYes, mbNo], 0) = mrYes) then SaveConfig;
  end;
end;

procedure TESPServerForm.CreateBrowsersMenu;
var
  left, i: integer;
  lastbt: TBrowserType;
  act: TAction;
  mnu: TMenuItem;
  tb: TToolButton;
begin
  FindBrowsers(fBrowsers);

  left := tbShowLog.Left + tbShowLog.Width;
  lastbt := btIE;

  for i := 0 to High(fBrowsers) do begin
    act := TAction.create(ActionList);
    act.Caption := fBrowsers[i].Name;
    act.OnExecute := actLaunchBrowserExecute;
    act.ImageIndex := 10 + Ord(fBrowsers[i].BrowserType);
    act.Hint := 'Launch ' + fBrowsers[i].Name;
    ;
    act.Tag := i;

    if (lastbt <> fBrowsers[i].BrowserType) then begin
      mnu := TMenuItem.Create(MainMenu);
      mnu.Caption := '-';
      mnuBrowsers.Add(mnu);
    end;
    lastbt := fBrowsers[i].BrowserType;

    mnu := TMenuItem.Create(MainMenu);
    mnu.Action := act;
    mnuBrowsers.Add(mnu);

    tb := TToolButton.Create(ToolBar);
    tb.Left := left;
    Inc(left, tb.Width);
    tb.Action := act;
    tb.Parent := ToolBar
  end;
end;

end.

