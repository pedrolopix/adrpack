unit fVisualPlugin;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uHYVisualPlugin, StdCtrls, ActnList, uHYActions,
  StdActns;

type
  { TVisualForm }
  TVisualPlugin = class(THYVisualPlugin)
    ListBox: TListBox;
    Button1: TButton;
    Button2: TButton;
    ActionList: TActionList;
    actAdd: THYHydraAction;
    actDelete: THYHydraAction;
    eText: TEdit;
    procedure actAddExecute(Sender: TObject);
    procedure actDeleteExecute(Sender: TObject);
  private
  protected
  public
  end;

implementation

uses
  uHYPluginFactories, uHYIntf, uApplicationPrivileges;

{$R *.dfm}

procedure Create_VisualPlugin(out anInstance: IInterface);
begin
  anInstance := TVisualPlugin.Create(NIL);
end;

procedure TVisualPlugin.actAddExecute(Sender: TObject);
begin
  ListBox.Items.Add(eText.Text)
end;

procedure TVisualPlugin.actDeleteExecute(Sender: TObject);
begin
  if ListBox.Count > 0
    then ListBox.Items.Delete(ListBox.ItemIndex)
end;

initialization
  THYPluginFactory.Create(HInstance, 'MyFirstSecurePlugin',
    Create_VisualPlugin,
    TVisualPlugin,
    1,
    0,
    priv_View);

end.
