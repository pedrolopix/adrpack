unit fMiniWebBrowser;

interface

uses
  {vcl:} Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls,
  {Hydra:} uHYVisualPlugin, uHYIntf, OleCtrls, SHDocVw, ActnList, uHYUserInterface,
  uHYActions, ImgList, ExtCtrls, Buttons;

const
  // Needed to group all the controls this plugin builds
  TextEditorUpdate : TGUID = '{6513A5C3-2EEF-4CAF-A43D-42A89C18EEF7}';

type
  TMiniWebBrowser = class(THYVisualPlugin)
    ImageList: TImageList;
    ActionList: TActionList;
    pBrowserControls: TPanel;
    pBrowserPanel: TPanel;
    WebBrowser: TWebBrowser;
    actHome: TAction;
    actStop: TAction;
    Label1: TLabel;
    cbURLs: TComboBox;
    actRefresh: TAction;
    actBack: TAction;
    actForward: TAction;
    procedure HYVisualPluginSetHost(const Sender: IHYHostAware;
      const aHost: IHYHost);
    procedure HYVisualPluginDestroy(Sender: TObject);
    procedure actHomeExecute(Sender: TObject);
    procedure actStopExecute(Sender: TObject);
    procedure cbURLsClick(Sender: TObject);
    procedure cbURLsKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure HYVisualPluginCreate(Sender: TObject);
    procedure actRefreshExecute(Sender: TObject);
    procedure actForwardExecute(Sender: TObject);
    procedure actBackExecute(Sender: TObject);
    procedure WebBrowserBeforeNavigate2(Sender: TObject;
      const pDisp: IDispatch; var URL, Flags, TargetFrameName, PostData,
      Headers: OleVariant; var Cancel: WordBool);
  private
    fHistoryIndex: Integer;
    fHistoryList: TStringList;
    fUpdateCombo: Boolean;
    procedure FindAddress;
  protected
  public
    constructor Create(aOwner : TComponent); override;
    destructor Destroy; override;
  end;

implementation

uses
  {Hydra:} uHYPluginFactories, ComObj, ActiveX;

{$R *.dfm}

procedure Create_MiniWebBrowser(out anInstance: IInterface);
begin
  anInstance := TMiniWebBrowser.Create(NIL);
end;

resourcestring
  sDescription = 'Minimalistic Web Browser';

const
  sRequiredPrivilege = '';
  sUserData = '';

constructor TMiniWebBrowser.Create(aOwner: TComponent);
begin
  CoInitialize(NIL); // This is for the TWebBrowser control. Not required by Hydra itself
  inherited;
end;

destructor TMiniWebBrowser.Destroy;
begin
  inherited;
  CoUninitialize; // This is for the TWebBrowser control. Not required by Hydra itself
end;

procedure TMiniWebBrowser.HYVisualPluginSetHost(const Sender: IHYHostAware;
  const aHost: IHYHost);
var browsermenu : IHYMenuItem;
    browsertoolbar : IHYToolbar;
    subimages : IHYSubImageList;
begin
  { In this plugin we build the menu and the toolbar manually }
  { Menu }
  if (aHost.MenuController<>NIL) then
    with aHost.MenuController do try
      BeginUpdate(TextEditorUpdate);

      browsermenu := Items.InsertMenu(1, 'Browse');
      if Supports(browsermenu, IHYSubImageList, subimages)
        then subimages.Images := ImageList;

      browsermenu.Add(actHome);
      browsermenu.AddSeparator;
      browsermenu.Add(actBack);
      browsermenu.Add(actForward);
      browsermenu.AddSeparator;
      browsermenu.Add(actStop);
    finally
      EndUpdate(TextEditorUpdate);
    end;

  { Toolbar }
  if (aHost.ToolbarController<>NIL) then
    with aHost.ToolbarController do try
      BeginUpdate(TextEditorUpdate);

      browsertoolbar := Add('My New Bar');
      if Supports(browsertoolbar, IHYSubImageList, subimages)
        then subimages.Images := ImageList;

      browsertoolbar.BeginModify;
      try
        browsertoolbar.Row := 1;
        browsertoolbar.Left := 100;
        browsertoolbar.ShowHint := True;

        browsertoolbar.Add(actBack);
        browsertoolbar.Add(actForward);
        browsertoolbar.Add(actStop);
        browsertoolbar.Add(actRefresh);
        browsertoolbar.Add(actHome);
      finally
        browsertoolbar.EndModify;
      end;
    finally
      EndUpdate(TextEditorUpdate);
    end;
end;

procedure TMiniWebBrowser.HYVisualPluginDestroy(Sender: TObject);
begin
  if (Host.MenuController <> nil) then
    Host.MenuController.DeleteUpdates(TextEditorUpdate);
  if (Host.ToolbarController <> nil) then
    Host.ToolbarController.DeleteUpdates(TextEditorUpdate);
  fHistoryList.Free;
end;

procedure TMiniWebBrowser.actHomeExecute(Sender: TObject);
begin
  cbURLs.Text := 'http://www.remobjects.com';
  FindAddress;
end;

procedure TMiniWebBrowser.actStopExecute(Sender: TObject);
begin
  WebBrowser.Stop;
end;

procedure TMiniWebBrowser.cbURLsClick(Sender: TObject);
begin
  FindAddress;
end;

procedure TMiniWebBrowser.FindAddress;
var
  Flags: OLEVariant;
begin
  Flags := 0;
  fUpdateCombo := True;
  WebBrowser.Navigate(WideString(cbUrls.Text), Flags, Flags, Flags, Flags);
end;

procedure TMiniWebBrowser.cbURLsKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
    FindAddress;
end;

procedure TMiniWebBrowser.HYVisualPluginCreate(Sender: TObject);
begin
  fHistoryIndex := -1;
  fHistoryList := TStringList.Create;
  actHome.Execute;
end;

procedure TMiniWebBrowser.actRefreshExecute(Sender: TObject);
begin
  FindAddress;
end;

procedure TMiniWebBrowser.actBackExecute(Sender: TObject);
begin
  if fHistoryIndex > 0 then begin
    cbURLs.Text := fHistoryList[fHistoryIndex - 1];
    FindAddress;
  end;
end;

procedure TMiniWebBrowser.actForwardExecute(Sender: TObject);
begin
  if fHistoryIndex < fHistoryList.Count - 1 then begin
    cbURLs.Text := fHistoryList[fHistoryIndex + 1];
    FindAddress;
  end;
end;

procedure TMiniWebBrowser.WebBrowserBeforeNavigate2(Sender: TObject;
  const pDisp: IDispatch; var URL, Flags, TargetFrameName, PostData,
  Headers: OleVariant; var Cancel: WordBool);
var
  NewIndex: Integer;
begin
  NewIndex := fHistoryList.IndexOf(URL);
  if NewIndex = -1 then
  begin
    if (fHistoryIndex >= 0) and (fHistoryIndex < fHistoryList.Count - 1) then
      while fHistoryList.Count > fHistoryIndex do
        fHistoryList.Delete(fHistoryIndex);
    fHistoryIndex := fHistoryList.Add(URL);
  end
  else
    fHistoryIndex := NewIndex;
  if fUpdateCombo then
  begin
    fUpdateCombo := False;
    NewIndex := cbURLs.Items.IndexOf(URL);
    if NewIndex = -1 then
      cbURLs.Items.Insert(0, URL)
    else
      cbURLs.Items.Move(NewIndex, 0);
  end;
  cbURLs.Text := URL;
end;

initialization
  THYPluginFactory.Create(HInstance, 'MiniWebBrowser', Create_MiniWebBrowser, TMiniWebBrowser,
                          1, 0, sRequiredPrivilege, sDescription, sUserData);

end.
