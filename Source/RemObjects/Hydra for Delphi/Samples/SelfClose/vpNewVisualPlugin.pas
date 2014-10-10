unit vpNewVisualPlugin;

interface

uses
  {vcl:} Windows, Messages, SysUtils, Variants, Classes, Graphics,
Controls, Forms, Dialogs, StdCtrls,
  {Hydra:} uHYVisualPlugin, uHYIntf;

type
  TNewVisualPlugin = class(THYVisualPlugin)
    Button1: TButton;
    procedure Button1Click(Sender: TObject);
  private
  protected
  public
  end;

implementation

uses
  {Hydra:} uHYPluginFactories, uSelfCloseInterfaces,
  hcNewPluginLibraryController;

{$R *.dfm}

procedure Create_NewVisualPlugin(out anInstance: IInterface);
begin
  anInstance := TNewVisualPlugin.Create(NIL);
end;

resourcestring
  sDescription = '';

const
  sRequiredPrivilege = '';
  sUserData = '';

procedure TNewVisualPlugin.Button1Click(Sender: TObject);
begin
  (Host as ICanClosePlugin).CloseMe(GetInstanceID);
end;

//  Action := caNone;
//  PostMessage(Parent.Parent.Handle, UM_CloseMe, Integer(self), 0);

initialization
  THYPluginFactory.Create(HInstance, 'NewVisualPlugin', Create_NewVisualPlugin, TNewVisualPlugin,
                          1, 0, sRequiredPrivilege, sDescription, sUserData);

end.
