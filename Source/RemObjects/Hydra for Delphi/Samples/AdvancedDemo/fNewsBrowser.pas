unit fNewsBrowser;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uHYVisualPlugin, StdCtrls, ActnList, uHYActions,
  StdActns, ExtCtrls, OleCtrls, SHDocVw, ImgList, Buttons;

type
  TNewsGroupInfo = record
    Name,
    URL : string;
  end;

const
  NewsgroupInfos : array[0..1] of TNewsGroupInfo = (
    (Name:'Hardware, software, consumer info...'; URL:'http://groups.google.com/groups?group=comp&hl=en'),
    (Name:'Business products, services, reviews...'; URL:'http://groups.google.com/groups?group=biz&hl=en'));

type
  { TNewsBrowser }
  TNewsBrowser = class(THYVisualPlugin)
    Panel1: TPanel;
    BrowserPanel: TPanel;
    cbNewsGroups: TComboBox;
    bLoad: TBitBtn;
    ActionList1: TActionList;
    actLoad: THYHydraAction;
    ImageList1: TImageList;
    procedure HYVisualPluginCreate(Sender: TObject);
    procedure actLoadExecute(Sender: TObject);
    procedure HYVisualPluginDestroy(Sender: TObject);
  private
    fWebBrowser : TWebBrowser;
  protected
  public
  end;

implementation

uses
  uHYPluginFactories, uHYIntf, ActiveX, mcModuleController;

{$R *.dfm}

procedure Create_NewsBrowser(out anInstance: IInterface);
begin
  anInstance := TNewsBrowser.Create(Application);
end;

procedure TNewsBrowser.HYVisualPluginCreate(Sender: TObject);
var i : integer;
begin
  for i := 0 to High(NewsgroupInfos) do
    cbNewsGroups.Items.Add(NewsgroupInfos[i].Name);

  cbNewsGroups.ItemIndex := 0;

  // OLE controls need to have CoInitialize called before being instantiated
  CoInitialize(NIL);

  // Somehow TWebBrowser raises the exception " "Could not obtain OLE control window handle." if
  // dropped on the form during design time. This approach prevents the exception and shows how to control
  // properties such as Align at runtime
  
  fWebBrowser := TWebBrowser.Create(Self);
  TWInControl(fWebBrowser).Parent := BrowserPanel;
  fWebBrowser.Align := alClient;
end;

procedure TNewsBrowser.HYVisualPluginDestroy(Sender: TObject);
begin
  // Destroys the OLE control
  fWebBrowser.Free;

  // Properly notifies COM to un-initialize itself
  CoUninitialize;
end;

procedure TNewsBrowser.actLoadExecute(Sender: TObject);
begin
  fWebBrowser.Navigate(NewsgroupInfos[cbNewsGroups.ItemIndex].URL);
end;

initialization
  THYPluginFactory.Create(HInstance, 'News Browser', Create_NewsBrowser, TNewsBrowser)

end.
